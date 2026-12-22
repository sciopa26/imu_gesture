#!/usr/bin/env python3
"""Definitive IMU Hand-Gesture Recognition Pipeline (fs = 50 Hz).

Implements the full SDU Mini Project workflow (CNN vs SNN, FIR vs IIR vs raw):
  1. Causal FPGA-representative fixed-point (or float64) FIR & IIR filtering
     with per-channel cutoffs, Welch PSD attenuation, group delay, transient,
     stability, SQNR verification, and quantized ROM coefficient export.
  2. Reproducible 6-channel IMU or 2D-PCA accelerometer dataset building with
     identical recording splits across FIR/IIR/unfilt, train-only z-score
     normalization, physics-aware augmentation, and causal signed delta-threshold
     spike encoding (with optional validation-only delta-threshold sweep).
  3. 1D-CNN and 1D-SNN (TemporalLIF1D / StaticLIF + Fast-Sigmoid surrogate)
     training with overfitting-penalized checkpoint selection and early stopping.
  4. Full 18-combination (2 models x 3 train filters x 3 test filters) held-out
     evaluation with repeated timing breakdown, macro-F1, worst-class recall,
     idle false-alarm analysis, compute cost estimation, optional post-training
     weight quantization verification, CSV/JSON reports, and Matplotlib plots.

Usage examples:
  python pipeline.py raw_train raw_test
  python pipeline.py raw_train raw_test --features pca2d
  python pipeline.py raw_train raw_test --features both --max-epochs 25
  python pipeline.py raw_train raw_test --filter
  python pipeline.py raw_train raw_test --train --sweep-delta 0.15 0.25 0.40
  python pipeline.py filtered_train filtered_test --train --test
"""
from __future__ import annotations

import argparse
from dataclasses import dataclass
import json
from pathlib import Path
import time
from typing import Any

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from scipy.signal import butter, firwin, freqz, lfilter, sos2zpk, sosfilt, sosfreqz, welch
from scipy.spatial.transform import Rotation
import torch
import torch.nn as nn
from torch.utils.data import DataLoader, TensorDataset

# ==========================================
# GLOBAL CONFIGURATION (NOMINAL fs = 50 Hz)
# ==========================================
DEFAULT_FS = 50.0
TIME_COL = "t"
ACC_COLS = ["ax", "ay", "az"]
GYRO_COLS = ["wx", "wy", "wz"]
FEATURE_COLS_6CH = ACC_COLS + GYRO_COLS
FEATURE_COLS_PCA2D = ["pc1", "pc2"]
ALL_COLS = [TIME_COL] + FEATURE_COLS_6CH

CATEGORIES = ["FIR", "IIR", "unfilt"]
MODELS = ["cnn", "snn"]
EXPECTED_CLASSES = ["circle", "square", "inf", "straight_line", "none"]

# Canonical class folder aliases (English and Italian variants)
CLASS_FOLDER_ALIASES: dict[str, list[str]] = {
    "circle": ["circle", "circles", "cerchio", "cerchi"],
    "square": ["square", "squares", "quadrato", "quadrati"],
    "inf": ["inf", "infinity", "infinito"],
    "triangle": ["triangle", "triangles", "tri", "triangolo", "triangoli"],
    "straight_line": ["straight_line", "straight", "line", "linea", "retta", "stroke"],
    "none": ["none", "no_gesture", "idle", "null", "unknown", "nessuno", "fermo"],
}
# Legacy fallback: treat 'tri'/'triangle' as 'straight_line' only when no separate triangle class exists
STRAIGHT_TRI_FALLBACK = ["tri", "triangle", "triangles", "triangolo", "triangoli"]
IDLE_CLASS_NAMES = {"none", "no_gesture", "idle", "null", "nessuno", "fermo"}

# Per-channel cutoffs [Hz] ordered as [ax, ay, az, wx, wy, wz]
# lf = high-pass cutoff, hf = low-pass cutoff; None (or <= 0) disables the cut
DEFAULT_LF: list[float | None] = [0.2, 0.2, 0.2, None, None, None]
DEFAULT_HF: list[float | None] = [3.0, 3.0, 3.0, None, None, None]

DEFAULT_FIR_TAPS = 21
DEFAULT_IIR_ORDER = 4

# Default FPGA fixed-point formats (signed two's complement)
# Q5.10 input/output covers [-32, +32); Q2.13 coeffs cover [-4, +4) including |a1|, |b1| > 2
DEFAULT_X_BITS = 16
DEFAULT_X_FRAC = 10
DEFAULT_C_BITS = 16
DEFAULT_C_FRAC = 13
DEFAULT_S_BITS = 24
DEFAULT_S_FRAC = 16
DEFAULT_ACC_BITS = 48

# Windowing, preprocessing, and augmentation defaults
DEFAULT_SEQ_LEN = 64            # 1.28 s nominal window at 50 Hz (power of 2 for pooling)
ACC_THRESH = 0.8                # [m/s^2] linear acceleration threshold for optional idle trimming
GYRO_THRESH = 0.5               # [rad/s] angular velocity threshold for optional idle trimming
EDGE_MARGIN_SAMPLES = 2         # Context samples kept around active motion
MIN_DURATION = 0.3              # [s] minimum valid gesture duration

INCLUDE_ORIGINAL = True
AUGMENT_EVAL_SET = False
ENABLE_JITTER = True
ENABLE_SCALING = True
ENABLE_ROTATION = True
MAX_ROTATION_DEG = 12.0         # [deg]
ENABLE_TIME_WARP = True
TIME_WARP_STRENGTH = 0.25       # Must stay < 1.0 to preserve monotonicity
ENABLE_REVERSE = True
REVERSE_PROB = 0.5

DEFAULT_AUG_PER_SEGMENT = 20
DEFAULT_ACC_NOISE_STD = 0.2
DEFAULT_GYRO_NOISE_STD = 0.1
DEFAULT_SCALE_RANGE = (0.8, 1.5)

DEFAULT_TRAIN_RATIO = 0.70
DEFAULT_SEED = 42

# Shared backbone for a fair 6-channel vs 2D-PCA and CNN vs SNN comparison
CONV_BLOCKS = [
    {"filters": 16, "kernel_size": 5, "pool_size": 2},
    {"filters": 32, "kernel_size": 3, "pool_size": 2},
    {"filters": 64, "kernel_size": 3, "pool_size": 1},
]
USE_BATCH_NORM = True
USE_GLOBAL_AVG_POOL = True
DENSE_UNITS = 32
DROPOUT_RATE = 0.3

BATCH_SIZE = 32
LEARNING_RATE = 1e-3
DEFAULT_MAX_EPOCHS = 20
DEFAULT_PATIENCE = 10
OVERFIT_PENALTY = 0.5

# SNN defaults (signed delta encoding + subtractive-reset LIF)
DEFAULT_DELTA_THRESH = 0.25
LIF_BETA = 0.85
LIF_V_TH = 1.0
SURROGATE_SLOPE = 10.0
DENSE_LIF_STEPS = 8

DEFAULT_WORK_DIR = Path("pipeline_out")


# ==========================================
# DATA CLASSES
# ==========================================
@dataclass(frozen=True)
class FixedPointConfig:
    mode: str             # "fxp" or "float"
    x_bits: int
    x_frac: int
    c_bits: int
    c_frac: int
    s_bits: int
    s_frac: int
    acc_bits: int
    rounding: str         # "round" (half-up) or "trunc" (floor shift)
    overflow: str         # "saturate" or "wrap"

    @property
    def x_q_label(self) -> str:
        return f"Q{self.x_bits - 1 - self.x_frac}.{self.x_frac} ({self.x_bits}b)"

    @property
    def c_q_label(self) -> str:
        return f"Q{self.c_bits - 1 - self.c_frac}.{self.c_frac} ({self.c_bits}b)"

    @property
    def s_q_label(self) -> str:
        return f"Q{self.s_bits - 1 - self.s_frac}.{self.s_frac} ({self.s_bits}b)"


@dataclass
class ChannelFilterSpec:
    col: str
    mode: str | None
    low_hz: float | None
    high_hz: float | None
    b_fir: np.ndarray | None
    b_fir_q: np.ndarray | None
    sos_iir: np.ndarray | None
    sos_iir_q: np.ndarray | None
    fir_taps: int = 0
    fir_l1: float = 1.0
    fir_max_coeff: float = 0.0
    fir_coeff_sat: int = 0
    fir_delay_samples: float = 0.0
    fir_dc_db: float = 0.0
    fir_stop_db: float = 0.0
    iir_sections: int = 0
    iir_max_coeff: float = 0.0
    iir_coeff_sat: int = 0
    iir_float_max_pole: float = 0.0
    iir_fxp_max_pole: float = 0.0
    iir_fxp_stable: bool = True
    iir_delay_samples: float = 0.0
    iir_dc_db: float = 0.0
    iir_stop_db: float = 0.0


# ==========================================
# STANDALONE SPIKE ENCODING
# ==========================================
def batch_encode_delta_spikes(
    x_batch: np.ndarray, delta_thresh: float = DEFAULT_DELTA_THRESH
) -> np.ndarray:
    """Causal signed step-tracking delta-threshold encoder for arbitrary channels.

    Input shape : (B, C, T)
    Output shape: (B, 2*C, T) ordered as [ON_0..ON_{C-1}, OFF_0..OFF_{C-1}]
    Baseline is initialized to the first sample per channel in each window so
    startup DC offset does not trigger spurious spikes at t=0.
    """
    x = np.asarray(x_batch, dtype=np.float32)
    if x.ndim != 3:
        raise ValueError(f"Expected 3D input (B, C, T) for delta encoding, got shape {x.shape}")
    if delta_thresh <= 0.0:
        raise ValueError(f"delta_thresh must be > 0, got {delta_thresh}")

    bsz, ch, steps = x.shape
    on_spk = np.zeros((bsz, ch, steps), dtype=np.float32)
    off_spk = np.zeros((bsz, ch, steps), dtype=np.float32)

    if steps > 1:
        ref = x[:, :, 0].copy()
        for t in range(1, steps):
            diff = x[:, :, t] - ref
            pos = diff >= delta_thresh
            neg = diff <= -delta_thresh
            if np.any(pos):
                on_spk[:, :, t][pos] = 1.0
                # Step-tracking update preserves cumulative magnitude changes
                steps_pos = np.floor(diff[pos] / delta_thresh)
                ref[pos] += steps_pos * delta_thresh
            if np.any(neg):
                off_spk[:, :, t][neg] = 1.0
                steps_neg = np.ceil(diff[neg] / delta_thresh)
                ref[neg] += steps_neg * delta_thresh

    return np.concatenate([on_spk, off_spk], axis=1)


# ==========================================
# CSV I/O & RESAMPLING
# ==========================================
def load_imu_csv(csv_path: Path, required_cols: list[str] = ALL_COLS) -> pd.DataFrame:
    """Load a semicolon-separated phyphox CSV handling dot or comma decimals."""
    df = pd.read_csv(csv_path, sep=";", comment="#")
    df = df.dropna(axis=1, how="all")
    df.columns = [c.strip() for c in df.columns]

    if "time" in df.columns and TIME_COL not in df.columns:
        df = df.rename(columns={"time": TIME_COL})

    missing = [c for c in required_cols if c not in df.columns]
    if missing:
        raise ValueError(f"Missing columns {missing} in '{csv_path.name}'")

    df = df[required_cols].copy()
    for col in required_cols:
        if df[col].dtype == object:
            df[col] = df[col].str.replace(",", ".", regex=False)
        df[col] = pd.to_numeric(df[col], errors="coerce")

    df = df.dropna().reset_index(drop=True)
    if len(df) < 2:
        raise ValueError(f"Not enough valid samples in '{csv_path.name}'")
    return df


def save_imu_csv(csv_path: Path, df: pd.DataFrame) -> None:
    """Save IMU data in semicolon-separated decimal-dot format."""
    csv_path.parent.mkdir(parents=True, exist_ok=True)
    df.to_csv(csv_path, sep=";", decimal=".", index=False, float_format="%.6f")


def estimate_fs(t: np.ndarray) -> float:
    """Estimate sampling frequency [Hz] from the median positive timestamp delta."""
    diffs = np.diff(t)
    diffs = diffs[diffs > 0.0]
    if len(diffs) == 0:
        raise ValueError("Timestamps must be strictly increasing")
    return 1.0 / float(np.median(diffs))


def resample_uniform(df: pd.DataFrame, fs: float) -> pd.DataFrame:
    """Linearly resample IMU channels onto a uniform 1/fs grid matching a clocked ODR."""
    t = df[TIME_COL].to_numpy(dtype=np.float64)
    dt = 1.0 / fs
    t_uniform = np.arange(t[0], t[-1] + 0.5 * dt, dt)
    if len(t_uniform) < 2:
        return df.copy()

    out = pd.DataFrame({TIME_COL: t_uniform})
    for col in df.columns:
        if col == TIME_COL:
            continue
        out[col] = np.interp(t_uniform, t, df[col].to_numpy(dtype=np.float64))
    return out


def trim_idle_edges_df(df: pd.DataFrame, acc_cols: list[str], gyro_cols: list[str] | None) -> pd.DataFrame:
    """Trim leading and trailing idle samples based on acceleration/gyro magnitude."""
    a_norm = np.linalg.norm(df[acc_cols].to_numpy(dtype=np.float64), axis=1)
    active_mask = a_norm > ACC_THRESH
    if gyro_cols and all(c in df.columns for c in gyro_cols):
        w_norm = np.linalg.norm(df[gyro_cols].to_numpy(dtype=np.float64), axis=1)
        active_mask = active_mask | (w_norm > GYRO_THRESH)

    active_idx = np.where(active_mask)[0]
    if len(active_idx) >= 2:
        start_idx = max(0, int(active_idx[0]) - EDGE_MARGIN_SAMPLES)
        end_idx = min(len(df), int(active_idx[-1]) + EDGE_MARGIN_SAMPLES + 1)
        return df.iloc[start_idx:end_idx].reset_index(drop=True)
    return df


def list_csv_files(folder: Path) -> list[Path]:
    return sorted(p for p in folder.iterdir() if p.is_file() and p.suffix.lower() == ".csv")


def has_category_dirs(root: Path) -> bool:
    if not root.is_dir():
        return False
    names = {p.name.lower() for p in root.iterdir() if p.is_dir()}
    return all(cat.lower() in names for cat in CATEGORIES)


def resolve_category_dirs(root: Path) -> dict[str, Path]:
    if not root.is_dir():
        raise FileNotFoundError(f"Directory not found: '{root}'")
    available = {p.name.lower(): p for p in root.iterdir() if p.is_dir()}
    missing = [cat for cat in CATEGORIES if cat.lower() not in available]
    if missing:
        raise FileNotFoundError(
            f"Missing category folder(s) {missing} under '{root}'. Expected {CATEGORIES}."
        )
    return {cat: available[cat.lower()] for cat in CATEGORIES}


def _strip_dataset_suffix(name: str) -> str:
    clean = name.strip().lower()
    for suffix in ("_test", "_val", "_train", "_augmented", "_data"):
        if clean.endswith(suffix):
            clean = clean[: -len(suffix)]
    return clean


def canonicalize_folder_name(folder_name: str, allow_tri_as_straight: bool = True) -> str:
    clean = _strip_dataset_suffix(folder_name)
    for canonical, aliases in CLASS_FOLDER_ALIASES.items():
        if clean in {a.lower() for a in aliases}:
            if canonical == "triangle" and allow_tri_as_straight:
                return "straight_line"
            return canonical
    if allow_tri_as_straight and clean in STRAIGHT_TRI_FALLBACK:
        return "straight_line"
    return clean


def discover_classes(category_dir: Path, explicit_classes: list[str] | None = None) -> list[str]:
    """Determine canonical gesture class names from a category directory."""
    if explicit_classes:
        return [c.strip().lower() for c in explicit_classes]

    subdirs = [p.name for p in sorted(category_dir.iterdir()) if p.is_dir()]
    if not subdirs:
        return list(EXPECTED_CLASSES)

    cleaned = {_strip_dataset_suffix(name) for name in subdirs}
    has_tri = any(name in STRAIGHT_TRI_FALLBACK for name in cleaned)
    has_line = any(name in CLASS_FOLDER_ALIASES["straight_line"] for name in cleaned)
    allow_tri_as_straight = not (has_tri and has_line)

    mapped = {canonicalize_folder_name(name, allow_tri_as_straight) for name in subdirs}
    ordered = [c for c in EXPECTED_CLASSES if c in mapped]
    extras = sorted(mapped - set(ordered))
    return ordered + extras


def resolve_class_csv_map(
    category_dir: Path, class_names: list[str]
) -> dict[str, dict[str, Path]]:
    """Map each canonical class name to {relative_recording_id: csv_path}."""
    subdirs = {p.name.lower(): p for p in category_dir.iterdir() if p.is_dir()}
    root_csvs = list_csv_files(category_dir)
    has_separate_triangle = "triangle" in class_names and "straight_line" in class_names

    resolved: dict[str, dict[str, Path]] = {}
    for cls in class_names:
        candidates = [cls.lower()]
        for a in CLASS_FOLDER_ALIASES.get(cls.lower(), []):
            candidates.append(a.lower())
        if cls.lower() == "straight_line" and not has_separate_triangle:
            candidates.extend(STRAIGHT_TRI_FALLBACK)
        candidates = list(dict.fromkeys(candidates))

        matched_dirs = [subdirs[c] for c in candidates if c in subdirs]
        files: list[Path] = []
        if matched_dirs:
            for d in matched_dirs:
                files.extend(list_csv_files(d))
        else:
            files = [
                p for p in root_csvs
                if any(
                    p.stem.lower() == c
                    or p.stem.lower().startswith((f"{c}_", f"{c}-"))
                    or (p.stem.lower().startswith(c) and p.stem[len(c):].isdigit())
                    for c in candidates
                )
            ]

        file_map: dict[str, Path] = {}
        for p in sorted(set(files)):
            # Key by stem to match the exact same recording across FIR/IIR/unfilt
            file_map[p.stem] = p
        resolved[cls] = file_map

    return resolved


def resolve_label(folder_name: str, class_names: list[str]) -> int | None:
    lower_classes = [c.lower() for c in class_names]
    has_separate_triangle = "triangle" in lower_classes and "straight_line" in lower_classes
    clean = _strip_dataset_suffix(folder_name)
    if clean in lower_classes:
        return lower_classes.index(clean)

    canon = canonicalize_folder_name(clean, allow_tri_as_straight=not has_separate_triangle)
    if canon in lower_classes:
        return lower_classes.index(canon)
    return None


# ==========================================
# FIXED-POINT ARITHMETIC & FILTER BANK
# ==========================================
def wrap_signed(val: int, bits: int) -> int:
    mask = (1 << bits) - 1
    half = 1 << (bits - 1)
    v = val & mask
    return v - (1 << bits) if v >= half else v


def right_shift(val: int, shift: int, rounding: str) -> int:
    if shift <= 0:
        return val << (-shift)
    if rounding == "round":
        return (val + (1 << (shift - 1))) >> shift
    return val >> shift


def min_signed_bits(max_abs: int) -> int:
    return 1 if max_abs <= 0 else int(max_abs).bit_length() + 1


def quantize_coeffs_1d(arr: np.ndarray, bits: int, frac: int) -> tuple[np.ndarray, int]:
    lo = -(1 << (bits - 1))
    hi = (1 << (bits - 1)) - 1
    raw = np.round(arr * (1 << frac)).astype(np.int64)
    sat = int(np.sum((raw < lo) | (raw > hi)))
    return np.clip(raw, lo, hi), sat


def resolve_filter_spec(
    low_hz: float | None, high_hz: float | None, fs: float
) -> tuple[str | None, float | list[float] | None]:
    nyq = 0.5 * fs
    has_low = low_hz is not None and low_hz > 0.0
    has_high = high_hz is not None and high_hz > 0.0

    if not has_low and not has_high:
        return None, None
    if has_low and low_hz >= nyq:
        raise ValueError(f"High-pass cutoff {low_hz} Hz >= Nyquist ({nyq:.2f} Hz)")
    if has_high and high_hz >= nyq:
        raise ValueError(f"Low-pass cutoff {high_hz} Hz >= Nyquist ({nyq:.2f} Hz)")
    if has_low and has_high:
        if low_hz >= high_hz:
            raise ValueError(f"Expected lf < hf, got {low_hz} >= {high_hz}")
        return "bandpass", [low_hz, high_hz]
    return ("highpass", low_hz) if has_low else ("lowpass", high_hz)


def balance_sos_gain(
    sos: np.ndarray, fs: float, mode: str, cutoff: float | list[float]
) -> np.ndarray:
    if mode == "lowpass":
        f_ref = 0.0
    elif mode == "highpass":
        f_ref = 0.5 * fs
    else:
        assert isinstance(cutoff, list)
        f_ref = float(np.sqrt(cutoff[0] * cutoff[1]))

    out = sos.copy()
    for i in range(out.shape[0]):
        _, h = sosfreqz(out[i : i + 1], worN=[f_ref], fs=fs)
        mag = float(np.abs(h[0]))
        if mag > 1e-12:
            out[i, :3] /= mag
    return out


def compute_iir_passband_delay(sos: np.ndarray, fs: float, mode: str, cutoff: float | list[float]) -> float:
    """Estimate median passband group delay in samples from unwrapped phase derivative."""
    freqs = np.linspace(0.05, 0.49 * fs, 1024)
    w, h = sosfreqz(sos, worN=freqs, fs=fs)
    phase = np.unwrap(np.angle(h))
    gd = -np.gradient(phase, 2.0 * np.pi * w / fs)
    if mode == "lowpass":
        assert isinstance(cutoff, float)
        mask = w <= cutoff
    elif mode == "highpass":
        assert isinstance(cutoff, float)
        mask = w >= cutoff
    else:
        assert isinstance(cutoff, list)
        mask = (w >= cutoff[0]) & (w <= cutoff[1])
    if not np.any(mask):
        return float(np.median(gd))
    return float(np.median(gd[mask]))


def build_filter_bank(
    fs: float,
    low_cutoffs: list[float | None],
    high_cutoffs: list[float | None],
    fir_taps: int,
    iir_order: int,
    fx_cfg: FixedPointConfig,
) -> list[ChannelFilterSpec]:
    """Design one fixed filter bank at nominal fs matching hardcoded FPGA ROM coefficients."""
    if len(low_cutoffs) != len(FEATURE_COLS_6CH) or len(high_cutoffs) != len(FEATURE_COLS_6CH):
        raise ValueError(f"lf and hf must have length {len(FEATURE_COLS_6CH)}")

    taps = fir_taps if fir_taps % 2 == 1 else fir_taps + 1
    bank: list[ChannelFilterSpec] = []

    for col, low_hz, high_hz in zip(FEATURE_COLS_6CH, low_cutoffs, high_cutoffs):
        mode, cutoff = resolve_filter_spec(low_hz, high_hz, fs)
        if mode is None or cutoff is None:
            bank.append(ChannelFilterSpec(col, None, None, None, None, None, None, None))
            continue

        b_fir = firwin(taps, cutoff=cutoff, fs=fs, pass_zero=mode, window="hamming")
        sos_raw = butter(iir_order, Wn=cutoff, btype=mode, fs=fs, output="sos")
        sos_iir = balance_sos_gain(sos_raw, fs, mode, cutoff)

        b_fir_q, fir_sat = quantize_coeffs_1d(b_fir, fx_cfg.c_bits, fx_cfg.c_frac)
        sos_q = np.zeros_like(sos_iir, dtype=np.int64)
        sos_sat = 0
        stored_idx = [0, 1, 2, 4, 5]  # a0 is implicitly 1.0 in Direct-Form-I hardware
        for s_idx in range(sos_iir.shape[0]):
            q_vals, sat = quantize_coeffs_1d(
                sos_iir[s_idx, stored_idx], fx_cfg.c_bits, fx_cfg.c_frac
            )
            sos_q[s_idx, stored_idx] = q_vals
            sos_q[s_idx, 3] = 1 << fx_cfg.c_frac
            sos_sat += sat

        _, poles_f, _ = sos2zpk(sos_iir)
        sos_q_float = sos_q.astype(np.float64) / float(1 << fx_cfg.c_frac)
        _, poles_q, _ = sos2zpk(sos_q_float)

        # Evaluate DC (0 Hz) and upper stopband (0.4 * fs) theoretical gains
        stop_f = min(0.45 * fs, max(10.0, (high_hz * 3.0 if high_hz else 10.0)))
        eval_freqs = np.array([0.0, stop_f])
        b_eval = b_fir_q.astype(np.float64) / float(1 << fx_cfg.c_frac) if fx_cfg.mode == "fxp" else b_fir
        sos_eval = sos_q_float if fx_cfg.mode == "fxp" else sos_iir
        _, hf_resp = freqz(b_eval, worN=eval_freqs, fs=fs)
        _, hi_resp = sosfreqz(sos_eval, worN=eval_freqs, fs=fs)
        fir_dc_db, fir_stop_db = (20.0 * np.log10(np.maximum(np.abs(hf_resp), 1e-12))).tolist()
        iir_dc_db, iir_stop_db = (20.0 * np.log10(np.maximum(np.abs(hi_resp), 1e-12))).tolist()

        bank.append(
            ChannelFilterSpec(
                col=col,
                mode=mode,
                low_hz=low_hz,
                high_hz=high_hz,
                b_fir=b_fir,
                b_fir_q=b_fir_q,
                sos_iir=sos_iir,
                sos_iir_q=sos_q,
                fir_taps=taps,
                fir_l1=float(np.sum(np.abs(b_fir))),
                fir_max_coeff=float(np.max(np.abs(b_fir))),
                fir_coeff_sat=fir_sat,
                fir_delay_samples=0.5 * (taps - 1),
                fir_dc_db=float(fir_dc_db),
                fir_stop_db=float(fir_stop_db),
                iir_sections=int(sos_iir.shape[0]),
                iir_max_coeff=float(np.max(np.abs(sos_iir[:, stored_idx]))),
                iir_coeff_sat=sos_sat,
                iir_float_max_pole=float(np.max(np.abs(poles_f))),
                iir_fxp_max_pole=float(np.max(np.abs(poles_q))),
                iir_fxp_stable=bool(np.all(np.abs(poles_q) < 1.0)),
                iir_delay_samples=compute_iir_passband_delay(sos_eval, fs, mode, cutoff),
                iir_dc_db=float(iir_dc_db),
                iir_stop_db=float(iir_stop_db),
            )
        )
    return bank


def new_stats() -> dict[str, float | int]:
    return {
        "in_sat": 0,
        "state_sat": 0,
        "out_sat": 0,
        "acc_ovf": 0,
        "max_abs_acc": 0,
        "ref_sq": 0.0,
        "err_sq": 0.0,
        "max_err": 0.0,
        "raw_hf_pow": 0.0,
        "filt_hf_pow": 0.0,
        "raw_lf_pow": 0.0,
        "filt_lf_pow": 0.0,
        "transient_rms_sum": 0.0,
        "steady_rms_sum": 0.0,
        "file_count": 0,
    }


def merge_stats(dst: dict[str, float | int], src: dict[str, float | int]) -> None:
    for k in ("in_sat", "state_sat", "out_sat", "acc_ovf", "file_count"):
        dst[k] = int(dst[k]) + int(src[k])
    dst["max_abs_acc"] = max(int(dst["max_abs_acc"]), int(src["max_abs_acc"]))
    dst["max_err"] = max(float(dst["max_err"]), float(src["max_err"]))
    for k in (
        "ref_sq", "err_sq", "raw_hf_pow", "filt_hf_pow",
        "raw_lf_pow", "filt_lf_pow", "transient_rms_sum", "steady_rms_sum",
    ):
        dst[k] = float(dst[k]) + float(src[k])


def quantize_bypass_fxp(
    x: np.ndarray, fx_cfg: FixedPointConfig
) -> tuple[np.ndarray, dict[str, float | int]]:
    scale_x = float(1 << fx_cfg.x_frac)
    lo_x = -(1 << (fx_cfg.x_bits - 1))
    hi_x = (1 << (fx_cfg.x_bits - 1)) - 1
    out = np.empty(len(x), dtype=np.float64)
    st = new_stats()

    for i, sample in enumerate(x):
        x_raw = int(round(float(sample) * scale_x))
        if x_raw < lo_x or x_raw > hi_x:
            st["in_sat"] += 1
            x_q = (
                (lo_x if x_raw < lo_x else hi_x)
                if fx_cfg.overflow == "saturate"
                else wrap_signed(x_raw, fx_cfg.x_bits)
            )
        else:
            x_q = x_raw
        out[i] = x_q / scale_x
    return out, st


def fir_fxp_stream(
    x: np.ndarray, b_q: np.ndarray, fx_cfg: FixedPointConfig
) -> tuple[np.ndarray, dict[str, float | int]]:
    """Causal sample-by-sample fixed-point FIR with zero-initialized shift register."""
    scale_x = float(1 << fx_cfg.x_frac)
    taps = [int(v) for v in b_q]
    n_taps = len(taps)
    delay = [0] * n_taps

    lo_x = -(1 << (fx_cfg.x_bits - 1))
    hi_x = (1 << (fx_cfg.x_bits - 1)) - 1
    lo_a = -(1 << (fx_cfg.acc_bits - 1))
    hi_a = (1 << (fx_cfg.acc_bits - 1)) - 1

    out = np.empty(len(x), dtype=np.float64)
    st = new_stats()

    for i, sample in enumerate(x):
        x_raw = int(round(float(sample) * scale_x))
        if x_raw < lo_x or x_raw > hi_x:
            st["in_sat"] += 1
            x_q = (
                (lo_x if x_raw < lo_x else hi_x)
                if fx_cfg.overflow == "saturate"
                else wrap_signed(x_raw, fx_cfg.x_bits)
            )
        else:
            x_q = x_raw

        for k in range(n_taps - 1, 0, -1):
            delay[k] = delay[k - 1]
        delay[0] = x_q

        acc = 0
        for k in range(n_taps):
            acc += taps[k] * delay[k]
            aa = abs(acc)
            if aa > st["max_abs_acc"]:
                st["max_abs_acc"] = aa
            if acc < lo_a or acc > hi_a:
                st["acc_ovf"] += 1
                acc = (
                    (lo_a if acc < lo_a else hi_a)
                    if fx_cfg.overflow == "saturate"
                    else wrap_signed(acc, fx_cfg.acc_bits)
                )

        y_raw = right_shift(acc, fx_cfg.c_frac, fx_cfg.rounding)
        if y_raw < lo_x or y_raw > hi_x:
            st["out_sat"] += 1
            y_q = (
                (lo_x if y_raw < lo_x else hi_x)
                if fx_cfg.overflow == "saturate"
                else wrap_signed(y_raw, fx_cfg.x_bits)
            )
        else:
            y_q = y_raw
        out[i] = y_q / scale_x

    return out, st


def iir_sos_fxp_stream(
    x: np.ndarray, sos_q: np.ndarray, fx_cfg: FixedPointConfig
) -> tuple[np.ndarray, dict[str, float | int]]:
    """Causal sample-by-sample fixed-point Direct-Form-I SOS IIR with zero-initialized states."""
    scale_x = float(1 << fx_cfg.x_frac)
    shift_in = fx_cfg.s_frac - fx_cfg.x_frac

    lo_x = -(1 << (fx_cfg.x_bits - 1))
    hi_x = (1 << (fx_cfg.x_bits - 1)) - 1
    lo_s = -(1 << (fx_cfg.s_bits - 1))
    hi_s = (1 << (fx_cfg.s_bits - 1)) - 1
    lo_a = -(1 << (fx_cfg.acc_bits - 1))
    hi_a = (1 << (fx_cfg.acc_bits - 1)) - 1

    sections = [[int(v) for v in sec] for sec in sos_q]
    states = [[0, 0, 0, 0] for _ in sections]  # [x1, x2, y1, y2]

    out = np.empty(len(x), dtype=np.float64)
    st = new_stats()

    for i, sample in enumerate(x):
        x_raw = int(round(float(sample) * scale_x))
        if x_raw < lo_x or x_raw > hi_x:
            st["in_sat"] += 1
            x_q = (
                (lo_x if x_raw < lo_x else hi_x)
                if fx_cfg.overflow == "saturate"
                else wrap_signed(x_raw, fx_cfg.x_bits)
            )
        else:
            x_q = x_raw

        sig = (
            x_q << shift_in
            if shift_in >= 0
            else right_shift(x_q, -shift_in, fx_cfg.rounding)
        )
        if sig < lo_s or sig > hi_s:
            st["state_sat"] += 1
            sig = (
                (lo_s if sig < lo_s else hi_s)
                if fx_cfg.overflow == "saturate"
                else wrap_signed(sig, fx_cfg.s_bits)
            )

        for idx, (b0, b1, b2, _a0, a1, a2) in enumerate(sections):
            x1, x2, y1, y2 = states[idx]
            acc = 0
            for term in (b0 * sig, b1 * x1, b2 * x2, -a1 * y1, -a2 * y2):
                acc += term
                aa = abs(acc)
                if aa > st["max_abs_acc"]:
                    st["max_abs_acc"] = aa
                if acc < lo_a or acc > hi_a:
                    st["acc_ovf"] += 1
                    acc = (
                        (lo_a if acc < lo_a else hi_a)
                        if fx_cfg.overflow == "saturate"
                        else wrap_signed(acc, fx_cfg.acc_bits)
                    )

            y_raw = right_shift(acc, fx_cfg.c_frac, fx_cfg.rounding)
            if y_raw < lo_s or y_raw > hi_s:
                st["state_sat"] += 1
                y_q = (
                    (lo_s if y_raw < lo_s else hi_s)
                    if fx_cfg.overflow == "saturate"
                    else wrap_signed(y_raw, fx_cfg.s_bits)
                )
            else:
                y_q = y_raw

            states[idx] = [sig, x1, y_q, y1]
            sig = y_q

        out_raw = (
            right_shift(sig, shift_in, fx_cfg.rounding)
            if shift_in >= 0
            else (sig << (-shift_in))
        )
        if out_raw < lo_x or out_raw > hi_x:
            st["out_sat"] += 1
            out_q = (
                (lo_x if out_raw < lo_x else hi_x)
                if fx_cfg.overflow == "saturate"
                else wrap_signed(out_raw, fx_cfg.x_bits)
            )
        else:
            out_q = out_raw
        out[i] = out_q / scale_x

    return out, st


def accumulate_band_and_transient_metrics(
    raw: np.ndarray,
    filt: np.ndarray,
    spec: ChannelFilterSpec,
    fs: float,
    st: dict[str, float | int],
) -> None:
    """Measure stopband/drift PSD attenuation (no noise-free ref) and startup transient."""
    n = len(raw)
    if n >= 8:
        nperseg = min(n, 64)
        f_r, p_r = welch(raw, fs=fs, nperseg=nperseg)
        _, p_f = welch(filt, fs=fs, nperseg=nperseg)
        if spec.high_hz is not None and spec.high_hz > 0.0:
            hf_mask = f_r >= spec.high_hz
            if np.any(hf_mask):
                st["raw_hf_pow"] = float(st["raw_hf_pow"]) + float(np.trapezoid(p_r[hf_mask], f_r[hf_mask]) if hasattr(np, "trapezoid") else np.trapz(p_r[hf_mask], f_r[hf_mask]))
                st["filt_hf_pow"] = float(st["filt_hf_pow"]) + float(np.trapezoid(p_f[hf_mask], f_r[hf_mask]) if hasattr(np, "trapezoid") else np.trapz(p_f[hf_mask], f_r[hf_mask]))
        if spec.low_hz is not None and spec.low_hz > 0.0:
            lf_mask = f_r <= spec.low_hz
            if np.any(lf_mask):
                st["raw_lf_pow"] = float(st["raw_lf_pow"]) + float(np.trapezoid(p_r[lf_mask], f_r[lf_mask]) if hasattr(np, "trapezoid") else np.trapz(p_r[lf_mask], f_r[lf_mask]))
                st["filt_lf_pow"] = float(st["filt_lf_pow"]) + float(np.trapezoid(p_f[lf_mask], f_r[lf_mask]) if hasattr(np, "trapezoid") else np.trapz(p_f[lf_mask], f_r[lf_mask]))

    win = min(max(4, spec.fir_taps if spec.fir_taps > 0 else 16), max(4, n // 2))
    if n > win:
        st["transient_rms_sum"] = float(st["transient_rms_sum"]) + float(np.sqrt(np.mean(filt[:win] ** 2)))
        st["steady_rms_sum"] = float(st["steady_rms_sum"]) + float(np.sqrt(np.mean(filt[win:] ** 2)))
        st["file_count"] = int(st["file_count"]) + 1


def filter_dataframe(
    df: pd.DataFrame,
    bank: list[ChannelFilterSpec],
    filter_type: str,
    fx_cfg: FixedPointConfig,
    fs: float,
) -> tuple[pd.DataFrame, dict[str, dict[str, float | int]]]:
    out = df.copy()
    ch_stats: dict[str, dict[str, float | int]] = {}

    for spec in bank:
        sig = df[spec.col].to_numpy(dtype=np.float64)
        if spec.mode is None:
            if fx_cfg.mode == "fxp":
                y, st = quantize_bypass_fxp(sig, fx_cfg)
            else:
                y, st = sig.copy(), new_stats()
            out[spec.col] = y
            ch_stats[spec.col] = st
            continue

        if filter_type == "fir":
            assert spec.b_fir is not None and spec.b_fir_q is not None
            y_ref = lfilter(spec.b_fir, [1.0], sig)
            if fx_cfg.mode == "fxp":
                y, st = fir_fxp_stream(sig, spec.b_fir_q, fx_cfg)
            else:
                y, st = y_ref, new_stats()
        elif filter_type == "iir":
            assert spec.sos_iir is not None and spec.sos_iir_q is not None
            y_ref = sosfilt(spec.sos_iir, sig)
            if fx_cfg.mode == "fxp":
                y, st = iir_sos_fxp_stream(sig, spec.sos_iir_q, fx_cfg)
            else:
                y, st = y_ref, new_stats()
        else:
            raise ValueError(f"Unsupported filter type: {filter_type}")

        if fx_cfg.mode == "fxp":
            err = y_ref - y
            st["ref_sq"] = float(np.sum(y_ref ** 2))
            st["err_sq"] = float(np.sum(err ** 2))
            st["max_err"] = float(np.max(np.abs(err)))

        accumulate_band_and_transient_metrics(sig, y, spec, fs, st)
        out[spec.col] = y
        ch_stats[spec.col] = st

    return out, ch_stats


def _db_ratio(num: float, den: float) -> float | None:
    if num <= 0.0:
        return None
    return float(10.0 * np.log10((num + 1e-18) / (den + 1e-18)))


def export_filter_artifacts(
    bank: list[ChannelFilterSpec],
    fir_totals: dict[str, dict[str, float | int]],
    iir_totals: dict[str, dict[str, float | int]],
    fx_cfg: FixedPointConfig,
    nominal_fs: float,
    reports_dir: Path,
    sample_trace: dict[str, np.ndarray] | None,
    make_plots: bool,
) -> None:
    reports_dir.mkdir(parents=True, exist_ok=True)

    # 1. FPGA ROM coefficient export
    coeff_doc: dict[str, Any] = {
        "nominal_fs_hz": nominal_fs,
        "arithmetic_mode": fx_cfg.mode,
        "formats": {
            "x_bits": fx_cfg.x_bits, "x_frac": fx_cfg.x_frac, "x_q": fx_cfg.x_q_label,
            "c_bits": fx_cfg.c_bits, "c_frac": fx_cfg.c_frac, "c_q": fx_cfg.c_q_label,
            "s_bits": fx_cfg.s_bits, "s_frac": fx_cfg.s_frac, "s_q": fx_cfg.s_q_label,
            "acc_bits": fx_cfg.acc_bits, "rounding": fx_cfg.rounding, "overflow": fx_cfg.overflow,
        },
        "channels": {},
    }
    rows: list[dict[str, Any]] = []

    print(f"\nFPGA Filter Summary (nominal fs = {nominal_fs:.2f} Hz, mode = {fx_cfg.mode})")
    if fx_cfg.mode == "fxp":
        print(
            f"  Formats: x={fx_cfg.x_q_label} | c={fx_cfg.c_q_label} | "
            f"state={fx_cfg.s_q_label} | acc={fx_cfg.acc_bits}b | "
            f"round={fx_cfg.rounding} | overflow={fx_cfg.overflow}"
        )

    for spec in bank:
        if spec.mode is None:
            coeff_doc["channels"][spec.col] = {"mode": "bypass"}
            print(f"  [{spec.col}] bypass")
            continue

        fst = fir_totals[spec.col]
        ist = iir_totals[spec.col]
        f_sqnr = _db_ratio(float(fst["ref_sq"]), float(fst["err_sq"])) if fx_cfg.mode == "fxp" else None
        i_sqnr = _db_ratio(float(ist["ref_sq"]), float(ist["err_sq"])) if fx_cfg.mode == "fxp" else None
        f_hf_att = _db_ratio(float(fst["raw_hf_pow"]), float(fst["filt_hf_pow"]))
        i_hf_att = _db_ratio(float(ist["raw_hf_pow"]), float(ist["filt_hf_pow"]))
        f_lf_att = _db_ratio(float(fst["raw_lf_pow"]), float(fst["filt_lf_pow"]))
        i_lf_att = _db_ratio(float(ist["raw_lf_pow"]), float(ist["filt_lf_pow"]))
        f_acc_b = min_signed_bits(int(fst["max_abs_acc"]))
        i_acc_b = min_signed_bits(int(ist["max_abs_acc"]))

        f_delay_ms = 1000.0 * spec.fir_delay_samples / nominal_fs
        i_delay_ms = 1000.0 * spec.iir_delay_samples / nominal_fs
        f_macs = spec.fir_taps
        i_macs = spec.iir_sections * 5  # b0, b1, b2, -a1, -a2 per Direct-Form-I biquad

        f_tr_ratio = (
            float(fst["transient_rms_sum"]) / max(1e-12, float(fst["steady_rms_sum"]))
            if int(fst["file_count"]) > 0 else None
        )
        i_tr_ratio = (
            float(ist["transient_rms_sum"]) / max(1e-12, float(ist["steady_rms_sum"]))
            if int(ist["file_count"]) > 0 else None
        )

        coeff_doc["channels"][spec.col] = {
            "mode": spec.mode,
            "lf_hz": spec.low_hz,
            "hf_hz": spec.high_hz,
            "fir": {
                "taps": spec.fir_taps,
                "b_float": spec.b_fir.tolist() if spec.b_fir is not None else [],
                "b_q": spec.b_fir_q.tolist() if spec.b_fir_q is not None else [],
                "l1_norm": spec.fir_l1,
                "coeff_sat": spec.fir_coeff_sat,
                "macs_per_sample": f_macs,
                "state_regs": spec.fir_taps - 1,
                "delay_samples": spec.fir_delay_samples,
                "delay_ms": f_delay_ms,
            },
            "iir": {
                "sections": spec.iir_sections,
                "sos_float": spec.sos_iir.tolist() if spec.sos_iir is not None else [],
                "sos_q": spec.sos_iir_q.tolist() if spec.sos_iir_q is not None else [],
                "coeff_sat": spec.iir_coeff_sat,
                "max_pole_float": spec.iir_float_max_pole,
                "max_pole_fxp": spec.iir_fxp_max_pole,
                "stable_fxp": spec.iir_fxp_stable,
                "macs_per_sample": i_macs,
                "state_regs": spec.iir_sections * 4,
                "delay_samples": spec.iir_delay_samples,
                "delay_ms": i_delay_ms,
            },
        }

        for ftype, st, sqnr, hf_att, lf_att, acc_b, d_samp, d_ms, macs, sregs, tr_r, dc_db, stop_db in (
            ("FIR", fst, f_sqnr, f_hf_att, f_lf_att, f_acc_b, spec.fir_delay_samples, f_delay_ms, f_macs, spec.fir_taps - 1, f_tr_ratio, spec.fir_dc_db, spec.fir_stop_db),
            ("IIR", ist, i_sqnr, i_hf_att, i_lf_att, i_acc_b, spec.iir_delay_samples, i_delay_ms, i_macs, spec.iir_sections * 4, i_tr_ratio, spec.iir_dc_db, spec.iir_stop_db),
        ):
            rows.append({
                "channel": spec.col,
                "filter": ftype,
                "mode": spec.mode,
                "lf_hz": spec.low_hz,
                "hf_hz": spec.high_hz,
                "sqnr_db": round(sqnr, 2) if sqnr is not None else None,
                "max_fxp_err": round(float(st["max_err"]), 6) if fx_cfg.mode == "fxp" else 0.0,
                "acc_bits_used": acc_b,
                "acc_ovf": int(st["acc_ovf"]),
                "in_sat": int(st["in_sat"]),
                "state_sat": int(st["state_sat"]),
                "out_sat": int(st["out_sat"]),
                "coeff_sat": spec.fir_coeff_sat if ftype == "FIR" else spec.iir_coeff_sat,
                "stable_fxp": True if ftype == "FIR" else spec.iir_fxp_stable,
                "max_pole_fxp": 0.0 if ftype == "FIR" else round(spec.iir_fxp_max_pole, 6),
                "dc_gain_db": round(dc_db, 2),
                "stopband_gain_db": round(stop_db, 2),
                "measured_hf_atten_db": round(hf_att, 2) if hf_att is not None else None,
                "measured_lf_atten_db": round(lf_att, 2) if lf_att is not None else None,
                "delay_samples": round(d_samp, 2),
                "delay_ms": round(d_ms, 2),
                "transient_to_steady_rms": round(tr_r, 3) if tr_r is not None else None,
                "macs_per_sample": macs,
                "state_regs": sregs,
            })

        f_sqnr_s = f"{f_sqnr:5.1f} dB" if f_sqnr is not None else "n/a"
        i_sqnr_s = f"{i_sqnr:5.1f} dB" if i_sqnr is not None else "n/a"
        f_hf_s = f"{f_hf_att:5.1f} dB" if f_hf_att is not None else "n/a"
        i_hf_s = f"{i_hf_att:5.1f} dB" if i_hf_att is not None else "n/a"
        print(
            f"  [{spec.col}] {spec.mode:<8} lf={spec.low_hz} hf={spec.high_hz}\n"
            f"       FIR ({spec.fir_taps}t): MACs={f_macs} regs={spec.fir_taps - 1} delay={f_delay_ms:.0f}ms "
            f"DC={spec.fir_dc_db:+.1f}dB HF_att={f_hf_s} | SQNR={f_sqnr_s} acc={f_acc_b}b "
            f"ovf={fst['acc_ovf']} sat={fst['in_sat']}/{fst['out_sat']}\n"
            f"       IIR ({spec.iir_sections}s): MACs={i_macs} regs={spec.iir_sections * 4} delay={i_delay_ms:.0f}ms "
            f"DC={spec.iir_dc_db:+.1f}dB HF_att={i_hf_s} | max|p|={spec.iir_float_max_pole:.5f}->{spec.iir_fxp_max_pole:.5f} "
            f"stable={spec.iir_fxp_stable} SQNR={i_sqnr_s} acc={i_acc_b}b ovf={ist['acc_ovf']} "
            f"sat={ist['in_sat']}/{ist['state_sat']}/{ist['out_sat']}"
        )
        if spec.low_hz is not None and spec.fir_dc_db > -3.0:
            print(
                f"       [INFO] {spec.col}: FIR with {spec.fir_taps} taps at {nominal_fs:.0f} Hz "
                f"has DC gain {spec.fir_dc_db:+.1f} dB (increase --fir-taps to sharpen {spec.low_hz} Hz HPF)."
            )
        if fx_cfg.mode == "fxp" and not spec.iir_fxp_stable:
            print(f"       [WARN] {spec.col}: quantized IIR is UNSTABLE (|p| >= 1.0)!")
        if fx_cfg.mode == "fxp" and (spec.fir_coeff_sat > 0 or spec.iir_coeff_sat > 0):
            print(f"       [WARN] {spec.col}: coefficient saturation detected; lower --c-frac or widen --c-bits.")

    (reports_dir / "fpga_filter_coefficients.json").write_text(json.dumps(coeff_doc, indent=2), encoding="utf-8")
    (reports_dir / "filter_analysis.json").write_text(json.dumps(rows, indent=2), encoding="utf-8")
    if rows:
        pd.DataFrame(rows).to_csv(reports_dir / "filter_analysis.csv", index=False)

    if make_plots:
        plot_filter_diagnostics(bank, nominal_fs, fx_cfg, sample_trace, reports_dir / "filter_traces_and_responses.png")


def plot_filter_diagnostics(
    bank: list[ChannelFilterSpec],
    fs: float,
    fx_cfg: FixedPointConfig,
    sample_trace: dict[str, np.ndarray] | None,
    out_path: Path,
) -> None:
    active_specs = [s for s in bank if s.mode is not None]
    if not active_specs:
        return
    spec = active_specs[0]
    freqs = np.linspace(0.01, 0.495 * fs, 1024)

    b_eval = spec.b_fir_q.astype(np.float64) / float(1 << fx_cfg.c_frac) if fx_cfg.mode == "fxp" else spec.b_fir
    sos_eval = spec.sos_iir_q.astype(np.float64) / float(1 << fx_cfg.c_frac) if fx_cfg.mode == "fxp" else spec.sos_iir
    _, h_fir = freqz(b_eval, worN=freqs, fs=fs)
    _, h_iir = sosfreqz(sos_eval, worN=freqs, fs=fs)

    ncols = 3 if sample_trace is not None else 2
    fig, axes = plt.subplots(1, ncols, figsize=(5.2 * ncols, 4.0))

    axes[0].plot(freqs, 20.0 * np.log10(np.maximum(np.abs(h_fir), 1e-6)), label=f"FIR ({spec.fir_taps}t)")
    axes[0].plot(freqs, 20.0 * np.log10(np.maximum(np.abs(h_iir), 1e-6)), label=f"IIR ({spec.iir_sections}s)")
    if spec.low_hz:
        axes[0].axvline(spec.low_hz, color="gray", ls="--", lw=0.8)
    if spec.high_hz:
        axes[0].axvline(spec.high_hz, color="gray", ls="--", lw=0.8)
    axes[0].set_title(f"Magnitude Response ({spec.col}, {fx_cfg.mode})")
    axes[0].set_xlabel("Frequency [Hz]")
    axes[0].set_ylabel("Magnitude [dB]")
    axes[0].set_ylim(-80, 5)
    axes[0].grid(True, alpha=0.3)
    axes[0].legend()

    fir_gd = np.full_like(freqs, spec.fir_delay_samples)
    iir_phase = np.unwrap(np.angle(h_iir))
    iir_gd = -np.gradient(iir_phase, 2.0 * np.pi * freqs / fs)
    axes[1].plot(freqs, fir_gd, label="FIR")
    axes[1].plot(freqs, iir_gd, label="IIR")
    axes[1].set_title(f"Group Delay ({spec.col})")
    axes[1].set_xlabel("Frequency [Hz]")
    axes[1].set_ylabel("Delay [samples]")
    axes[1].grid(True, alpha=0.3)
    axes[1].legend()

    if sample_trace is not None:
        t = sample_trace["t"] - sample_trace["t"][0]
        axes[2].plot(t, sample_trace["unfilt"], label="unfilt", alpha=0.6, lw=1.0)
        axes[2].plot(t, sample_trace["FIR"], label="FIR", lw=1.2)
        axes[2].plot(t, sample_trace["IIR"], label="IIR", lw=1.2)
        axes[2].set_title(f"Sample Trace ({sample_trace['col']})")
        axes[2].set_xlabel("Time [s]")
        axes[2].set_ylabel("Value")
        axes[2].grid(True, alpha=0.3)
        axes[2].legend()

    fig.tight_layout()
    fig.savefig(out_path, dpi=150)
    plt.close(fig)


def run_filtering_split(
    raw_dir: Path,
    out_root: Path,
    bank: list[ChannelFilterSpec],
    fx_cfg: FixedPointConfig,
    nominal_fs: float,
    do_resample: bool,
    totals_fir: dict[str, dict[str, float | int]],
    totals_iir: dict[str, dict[str, float | int]],
    capture_trace: bool = False,
) -> tuple[int, int, dict[str, np.ndarray] | None]:
    if has_category_dirs(raw_dir):
        raise ValueError(
            f"Input directory '{raw_dir}' already contains {CATEGORIES} subdirectories. "
            "Pass raw dataset folders when using --filter, or omit --filter."
        )

    csv_files = sorted(p for p in raw_dir.rglob("*") if p.is_file() and p.suffix.lower() == ".csv")
    if not csv_files:
        raise ValueError(f"No CSV files found under '{raw_dir}'")

    fir_root = out_root / "FIR"
    iir_root = out_root / "IIR"
    unfilt_root = out_root / "unfilt"
    processed = 0
    skipped = 0
    sample_trace: dict[str, np.ndarray] | None = None
    first_active_col = next((s.col for s in bank if s.mode is not None), None)

    for csv_path in csv_files:
        rel_path = csv_path.relative_to(raw_dir)
        try:
            df = load_imu_csv(csv_path, ALL_COLS)
            file_fs = estimate_fs(df[TIME_COL].to_numpy(dtype=np.float64))
        except ValueError as exc:
            print(f"[SKIP] {rel_path}: {exc}")
            skipped += 1
            continue

        if abs(file_fs - nominal_fs) / nominal_fs > 0.05:
            print(
                f"[WARN] {rel_path}: measured fs={file_fs:.2f} Hz deviates >5% from nominal {nominal_fs:.2f} Hz"
                + (" (resampling to uniform grid)" if do_resample else "")
            )

        df_in = resample_uniform(df, nominal_fs) if do_resample else df
        df_fir, fst = filter_dataframe(df_in, bank, "fir", fx_cfg, nominal_fs)
        df_iir, ist = filter_dataframe(df_in, bank, "iir", fx_cfg, nominal_fs)

        for col in FEATURE_COLS_6CH:
            merge_stats(totals_fir[col], fst[col])
            merge_stats(totals_iir[col], ist[col])

        save_imu_csv(unfilt_root / rel_path, df_in)
        save_imu_csv(fir_root / rel_path, df_fir)
        save_imu_csv(iir_root / rel_path, df_iir)

        if capture_trace and sample_trace is None and first_active_col is not None and len(df_in) >= 20:
            sample_trace = {
                "col": first_active_col,
                "t": df_in[TIME_COL].to_numpy(dtype=np.float64),
                "unfilt": df_in[first_active_col].to_numpy(dtype=np.float64),
                "FIR": df_fir[first_active_col].to_numpy(dtype=np.float64),
                "IIR": df_iir[first_active_col].to_numpy(dtype=np.float64),
            }
        processed += 1

    print(f"Filtered '{raw_dir}' -> '{out_root}' ({processed} file(s), {skipped} skipped).")
    return processed, skipped, sample_trace


# ==========================================
# FEATURE PROJECTION & AUGMENTATION
# ==========================================
def project_acc_to_2d_plane(acc_seq: np.ndarray) -> np.ndarray:
    """Center 3D acceleration (T, 3) and project onto top-2 PCA motion plane -> (2, T)."""
    acc_centered = acc_seq - acc_seq.mean(axis=0, keepdims=True)
    _, _, vt = np.linalg.svd(acc_centered, full_matrices=False)
    basis = vt[:2].T.copy()

    # Deterministic eigenvector sign: make the largest-magnitude component positive
    for k in range(2):
        pivot = int(np.argmax(np.abs(basis[:, k])))
        if basis[pivot, k] < 0.0:
            basis[:, k] = -basis[:, k]

    return (acc_centered @ basis).T.astype(np.float32)


def dataframe_to_tensor(df: pd.DataFrame, seq_len: int, feature_mode: str) -> np.ndarray | None:
    if len(df) < 2:
        return None
    u_orig = np.linspace(0.0, 1.0, len(df))
    u_target = np.linspace(0.0, 1.0, seq_len)

    if feature_mode == "pca2d":
        if not all(c in df.columns for c in ACC_COLS):
            return None
        raw = df[ACC_COLS].to_numpy(dtype=np.float32)
        resampled = np.stack([np.interp(u_target, u_orig, raw[:, c]) for c in range(3)], axis=1)
        return project_acc_to_2d_plane(resampled)

    if not all(c in df.columns for c in FEATURE_COLS_6CH):
        return None
    raw = df[FEATURE_COLS_6CH].to_numpy(dtype=np.float32)
    resampled = np.stack([np.interp(u_target, u_orig, raw[:, c]) for c in range(raw.shape[1])], axis=0)
    return resampled.astype(np.float32)


def augment_dataframe(
    df: pd.DataFrame,
    rng: np.random.Generator,
    feature_mode: str,
    aug_per_segment: int,  # kept outside for loop symmetry
    is_idle_class: bool,
    acc_noise_std: float = DEFAULT_ACC_NOISE_STD,
    gyro_noise_std: float = DEFAULT_GYRO_NOISE_STD,
    scale_range: tuple[float, float] = DEFAULT_SCALE_RANGE,
) -> pd.DataFrame:
    """Apply direction reversal, monotonic time-warp, 3D rotation, scaling, and jitter."""
    del aug_per_segment
    aug = df.copy()
    n = len(aug)
    use_gyro = feature_mode == "6ch"
    cols_active = FEATURE_COLS_6CH if use_gyro else ACC_COLS

    # Under time reversal, linear acceleration keeps its sign while angular velocity flips sign
    if ENABLE_REVERSE and not is_idle_class and rng.random() < REVERSE_PROB:
        aug[ACC_COLS] = aug[ACC_COLS].to_numpy()[::-1].copy()
        if use_gyro:
            aug[GYRO_COLS] = -aug[GYRO_COLS].to_numpy()[::-1].copy()

    if ENABLE_TIME_WARP and n > 3:
        u = np.linspace(0.0, 1.0, n)
        k = int(rng.choice([1, 2]))
        phase = float(rng.uniform(0.0, 2.0 * np.pi))
        amp = float(rng.uniform(0.05, TIME_WARP_STRENGTH)) / (2.0 * np.pi * k)
        u_warped = u + amp * (np.sin(2.0 * np.pi * k * u + phase) - np.sin(phase))
        for col in cols_active:
            aug[col] = np.interp(u_warped, u, aug[col].to_numpy())

    # Rotate in 3D BEFORE PCA projection so 2D plane features generalize across orientations
    if ENABLE_ROTATION:
        angles = rng.uniform(-MAX_ROTATION_DEG, MAX_ROTATION_DEG, size=3)
        rot_mat = Rotation.from_euler("xyz", angles, degrees=True).as_matrix()
        aug[ACC_COLS] = aug[ACC_COLS].to_numpy() @ rot_mat.T
        if use_gyro:
            aug[GYRO_COLS] = aug[GYRO_COLS].to_numpy() @ rot_mat.T

    if ENABLE_SCALING:
        scale = float(rng.uniform(0.5, 1.0) if is_idle_class else rng.uniform(*scale_range))
        aug[ACC_COLS] = aug[ACC_COLS].to_numpy() * scale
        if use_gyro:
            aug[GYRO_COLS] = aug[GYRO_COLS].to_numpy() * scale

    if ENABLE_JITTER:
        nf = 0.5 if is_idle_class else 1.0
        aug[ACC_COLS] = aug[ACC_COLS].to_numpy() + rng.normal(0.0, acc_noise_std * nf, size=(n, 3))
        if use_gyro:
            aug[GYRO_COLS] = aug[GYRO_COLS].to_numpy() + rng.normal(0.0, gyro_noise_std * nf, size=(n, 3))

    return aug


# ==========================================
# MODEL ARCHITECTURES
# ==========================================
class FlexibleCNN1D(nn.Module):
    def __init__(
        self,
        in_channels: int,
        seq_len: int,
        num_classes: int,
        conv_blocks: list[dict] = CONV_BLOCKS,
        dense_units: int = DENSE_UNITS,
        use_batch_norm: bool = USE_BATCH_NORM,
        use_global_avg_pool: bool = USE_GLOBAL_AVG_POOL,
        dropout_rate: float = DROPOUT_RATE,
    ):
        super().__init__()
        layers: list[nn.Module] = []
        current_channels = in_channels
        for block in conv_blocks:
            out_ch = block["filters"]
            k_size = block["kernel_size"]
            pool = block.get("pool_size", 1)
            layers.append(nn.Conv1d(current_channels, out_ch, kernel_size=k_size, padding=k_size // 2))
            if use_batch_norm:
                layers.append(nn.BatchNorm1d(out_ch))
            layers.append(nn.ReLU())
            if pool > 1:
                layers.append(nn.MaxPool1d(kernel_size=pool))
            current_channels = out_ch
        if use_global_avg_pool:
            layers.append(nn.AdaptiveAvgPool1d(1))
        self.features = nn.Sequential(*layers)

        with torch.no_grad():
            flat_dim = self.features(torch.zeros(1, in_channels, seq_len)).view(1, -1).shape[1]

        head: list[nn.Module] = [nn.Flatten(), nn.Dropout(dropout_rate)]
        if dense_units > 0:
            head.extend([
                nn.Linear(flat_dim, dense_units),
                nn.ReLU(),
                nn.Dropout(dropout_rate),
                nn.Linear(dense_units, num_classes),
            ])
        else:
            head.append(nn.Linear(flat_dim, num_classes))
        self.classifier = nn.Sequential(*head)

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        return self.classifier(self.features(x))


class SpikeSurrogate(torch.autograd.Function):
    """Heaviside step forward with Fast-Sigmoid surrogate derivative backward."""

    @staticmethod
    def forward(ctx, mem_minus_th: torch.Tensor, slope: float = SURROGATE_SLOPE):
        ctx.save_for_backward(mem_minus_th)
        ctx.slope = slope
        return (mem_minus_th >= 0.0).to(mem_minus_th.dtype)

    @staticmethod
    def backward(ctx, grad_output: torch.Tensor):
        (mem_minus_th,) = ctx.saved_tensors
        grad = grad_output / (1.0 + (ctx.slope * mem_minus_th).abs()).pow(2)
        return grad, None


class TemporalLIF1D(nn.Module):
    """Leaky Integrate-and-Fire layer for 1D sequences (B, C, T) with subtractive reset."""

    def __init__(self, beta: float = LIF_BETA, v_th: float = LIF_V_TH, slope: float = SURROGATE_SLOPE):
        super().__init__()
        self.beta = beta
        self.v_th = v_th
        self.slope = slope

    def forward(self, current_seq: torch.Tensor) -> torch.Tensor:
        bsz, channels, steps = current_seq.shape
        mem = torch.zeros((bsz, channels), dtype=current_seq.dtype, device=current_seq.device)
        spikes = []
        for t in range(steps):
            mem = self.beta * mem + current_seq[:, :, t]
            if self.training:
                spk = SpikeSurrogate.apply(mem - self.v_th, self.slope)
            else:
                spk = (mem >= self.v_th).to(current_seq.dtype)
            mem = mem - spk * self.v_th
            spikes.append(spk)
        return torch.stack(spikes, dim=2)


class StaticLIF(nn.Module):
    """Rate-coded dense LIF layer with subtractive reset."""

    def __init__(
        self,
        beta: float = LIF_BETA,
        v_th: float = LIF_V_TH,
        slope: float = SURROGATE_SLOPE,
        steps: int = DENSE_LIF_STEPS,
    ):
        super().__init__()
        self.beta = beta
        self.v_th = v_th
        self.slope = slope
        self.steps = steps

    def forward(self, current: torch.Tensor) -> torch.Tensor:
        mem = torch.zeros_like(current)
        spk_sum = torch.zeros_like(current)
        for _ in range(self.steps):
            mem = self.beta * mem + current
            if self.training:
                spk = SpikeSurrogate.apply(mem - self.v_th, self.slope)
            else:
                spk = (mem >= self.v_th).to(current.dtype)
            mem = mem - spk * self.v_th
            spk_sum = spk_sum + spk
        return spk_sum / float(self.steps)


class SpikingCNN1D(nn.Module):
    def __init__(
        self,
        in_channels: int,
        seq_len: int,
        num_classes: int,
        conv_blocks: list[dict] = CONV_BLOCKS,
        lif_beta: float = LIF_BETA,
        lif_v_th: float = LIF_V_TH,
        dense_lif_steps: int = DENSE_LIF_STEPS,
        dense_units: int = DENSE_UNITS,
        use_batch_norm: bool = USE_BATCH_NORM,
        dropout_rate: float = DROPOUT_RATE,
    ):
        super().__init__()
        layers: list[nn.Module] = []
        current_channels = in_channels
        for block in conv_blocks:
            out_ch = block["filters"]
            k_size = block["kernel_size"]
            pool = block.get("pool_size", 1)
            layers.append(nn.Conv1d(current_channels, out_ch, kernel_size=k_size, padding=k_size // 2))
            if use_batch_norm:
                layers.append(nn.BatchNorm1d(out_ch))
            layers.append(TemporalLIF1D(beta=lif_beta, v_th=lif_v_th, slope=SURROGATE_SLOPE))
            if pool > 1:
                layers.append(nn.MaxPool1d(kernel_size=pool))
            current_channels = out_ch
        layers.append(nn.AdaptiveAvgPool1d(1))
        self.features = nn.Sequential(*layers)

        with torch.no_grad():
            flat_dim = self.features(torch.zeros(1, in_channels, seq_len)).view(1, -1).shape[1]

        head: list[nn.Module] = [nn.Flatten(), nn.Dropout(dropout_rate)]
        if dense_units > 0:
            head.extend([
                nn.Linear(flat_dim, dense_units),
                StaticLIF(beta=lif_beta, v_th=lif_v_th, slope=SURROGATE_SLOPE, steps=dense_lif_steps),
                nn.Dropout(dropout_rate),
                nn.Linear(dense_units, num_classes),
            ])
        else:
            head.append(nn.Linear(flat_dim, num_classes))
        self.classifier = nn.Sequential(*head)

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        return self.classifier(self.features(x))


def estimate_model_cost(
    model: nn.Module,
    in_channels: int,
    seq_len: int,
    is_snn: bool,
    avg_spike_rate: float | None = None,
) -> dict[str, Any]:
    """Estimate parameter count, memory footprint, and MACs/SOPs per inference window."""
    params = sum(p.numel() for p in model.parameters())
    conv_macs = 0
    linear_macs = 0
    x = torch.zeros(1, in_channels, seq_len)
    model_eval = model.eval()
    device = next(model.parameters()).device
    x = x.to(device)

    hooks = []

    def conv_hook(mod: nn.Conv1d, inp, out):
        nonlocal conv_macs
        # out shape: (1, C_out, L_out)
        conv_macs += int(out.shape[1] * out.shape[2] * mod.in_channels * mod.kernel_size[0] // mod.groups)

    def lin_hook(mod: nn.Linear, inp, out):
        nonlocal linear_macs
        linear_macs += int(mod.in_features * mod.out_features)

    for m in model_eval.modules():
        if isinstance(m, nn.Conv1d):
            hooks.append(m.register_forward_hook(conv_hook))
        elif isinstance(m, nn.Linear):
            hooks.append(m.register_forward_hook(lin_hook))

    with torch.no_grad():
        _ = model_eval(x)
    for h in hooks:
        h.remove()

    total_macs = conv_macs + linear_macs
    info: dict[str, Any] = {
        "params": int(params),
        "weight_bytes_fp32": int(params * 4),
        "weight_bytes_q16": int(params * 2),
        "weight_bytes_q8": int(params),
        "conv_macs": int(conv_macs),
        "linear_macs": int(linear_macs),
        "total_dense_macs": int(total_macs),
    }
    if is_snn and avg_spike_rate is not None:
        info["est_active_sops"] = int(round(total_macs * avg_spike_rate))
    return info


# ==========================================
# DATASET SPLITTING & TRAINING
# ==========================================
def build_shared_splits(
    category_dirs: dict[str, Path],
    class_names: list[str],
    feature_mode: str,
    trim_idle_edges: bool,
    train_ratio: float,
    seed: int,
) -> tuple[dict[str, dict[str, list[pd.DataFrame]]], dict[str, dict[str, list[pd.DataFrame]]]]:
    """Load valid recordings shared across FIR/IIR/unfilt and split identically once."""
    required_cols = [TIME_COL] + (ACC_COLS if feature_mode == "pca2d" else FEATURE_COLS_6CH)
    cat_maps = {cat: resolve_class_csv_map(category_dirs[cat], class_names) for cat in CATEGORIES}

    rng = np.random.default_rng(seed)
    train_data: dict[str, dict[str, list[pd.DataFrame]]] = {cat: {} for cat in CATEGORIES}
    eval_data: dict[str, dict[str, list[pd.DataFrame]]] = {cat: {} for cat in CATEGORIES}

    for cls in class_names:
        is_idle = cls.lower() in IDLE_CLASS_NAMES
        shared_ids = sorted(
            set.intersection(*(set(cat_maps[cat][cls].keys()) for cat in CATEGORIES))
        )
        valid_ids: list[str] = []
        loaded: dict[str, dict[str, pd.DataFrame]] = {cat: {} for cat in CATEGORIES}

        for rec_id in shared_ids:
            ok = True
            per_cat: dict[str, pd.DataFrame] = {}
            for cat in CATEGORIES:
                try:
                    df = load_imu_csv(cat_maps[cat][cls][rec_id], required_cols)
                    if trim_idle_edges and not is_idle:
                        df = trim_idle_edges_df(df, ACC_COLS, GYRO_COLS if feature_mode == "6ch" else None)
                    duration = float(df[TIME_COL].iloc[-1] - df[TIME_COL].iloc[0])
                    if len(df) < 2 or duration < MIN_DURATION:
                        ok = False
                        break
                    per_cat[cat] = df
                except ValueError:
                    ok = False
                    break
            if ok:
                valid_ids.append(rec_id)
                for cat in CATEGORIES:
                    loaded[cat][rec_id] = per_cat[cat]

        if len(valid_ids) < 2:
            raise ValueError(
                f"Class '{cls}' yielded only {len(valid_ids)} shared valid recording(s) across {CATEGORIES}. "
                "Check thresholds, MIN_DURATION, and matching filenames."
            )

        perm = rng.permutation(len(valid_ids))
        split_idx = max(1, min(len(valid_ids) - 1, int(len(valid_ids) * train_ratio)))
        train_ids = [valid_ids[i] for i in perm[:split_idx]]
        eval_ids = [valid_ids[i] for i in perm[split_idx:]]

        for cat in CATEGORIES:
            train_data[cat][cls] = [loaded[cat][rid] for rid in train_ids]
            eval_data[cat][cls] = [loaded[cat][rid] for rid in eval_ids]

        print(
            f"  [Split] {cls:<14} shared_valid={len(valid_ids):2d} | "
            f"train={len(train_ids):2d} | val={len(eval_ids):2d}"
        )

    return train_data, eval_data


def materialize_tensors(
    train_segs_by_cls: dict[str, list[pd.DataFrame]],
    eval_segs_by_cls: dict[str, list[pd.DataFrame]],
    class_names: list[str],
    feature_mode: str,
    seq_len: int,
    aug_per_segment: int,
    rng: np.random.Generator,
    encode_spikes: bool,
    delta_thresh: float,
):
    X_train_list, y_train_list = [], []
    X_eval_list, y_eval_list = [], []

    for label_idx, cls in enumerate(class_names):
        is_idle = cls.lower() in IDLE_CLASS_NAMES
        for seg_df in train_segs_by_cls[cls]:
            if INCLUDE_ORIGINAL:
                t_orig = dataframe_to_tensor(seg_df, seq_len, feature_mode)
                if t_orig is not None:
                    X_train_list.append(t_orig)
                    y_train_list.append(label_idx)
            for _ in range(aug_per_segment):
                aug_df = augment_dataframe(seg_df, rng, feature_mode, aug_per_segment, is_idle)
                t_aug = dataframe_to_tensor(aug_df, seq_len, feature_mode)
                if t_aug is not None:
                    X_train_list.append(t_aug)
                    y_train_list.append(label_idx)

        for seg_df in eval_segs_by_cls[cls]:
            t_ev = dataframe_to_tensor(seg_df, seq_len, feature_mode)
            if t_ev is not None:
                X_eval_list.append(t_ev)
                y_eval_list.append(label_idx)
            if AUGMENT_EVAL_SET:
                for _ in range(aug_per_segment):
                    aug_ev = augment_dataframe(seg_df, rng, feature_mode, aug_per_segment, is_idle)
                    t_aug_ev = dataframe_to_tensor(aug_ev, seq_len, feature_mode)
                    if t_aug_ev is not None:
                        X_eval_list.append(t_aug_ev)
                        y_eval_list.append(label_idx)

    X_train = np.stack(X_train_list, axis=0)
    y_train = np.array(y_train_list, dtype=np.int64)
    X_eval = np.stack(X_eval_list, axis=0)
    y_eval = np.array(y_eval_list, dtype=np.int64)

    # Fit z-score normalization on training data only
    mean = X_train.mean(axis=(0, 2), keepdims=True)
    std = X_train.std(axis=(0, 2), keepdims=True) + 1e-8
    X_train = (X_train - mean) / std
    X_eval = (X_eval - mean) / std

    spike_densities: dict[str, float] = {}
    if encode_spikes:
        X_train = batch_encode_delta_spikes(X_train, delta_thresh=delta_thresh)
        X_eval = batch_encode_delta_spikes(X_eval, delta_thresh=delta_thresh)
        for label_idx, cls in enumerate(class_names):
            spike_densities[cls] = float(X_train[y_train == label_idx].mean() * 100.0)

    return X_train, y_train, X_eval, y_eval, mean, std, spike_densities


def evaluate_loader(model: nn.Module, loader: DataLoader, device: torch.device):
    model.eval()
    correct, total = 0, 0
    all_preds, all_targets = [], []
    with torch.no_grad():
        for xb, yb in loader:
            xb, yb = xb.to(device), yb.to(device)
            preds = model(xb).argmax(dim=1)
            correct += int((preds == yb).sum().item())
            total += int(yb.size(0))
            all_preds.append(preds.cpu().numpy())
            all_targets.append(yb.cpu().numpy())
    acc = 100.0 * correct / max(1, total)
    return acc, np.concatenate(all_targets), np.concatenate(all_preds)


def compute_classification_metrics(
    cm: np.ndarray, class_names: list[str]
) -> dict[str, Any]:
    num_classes = len(class_names)
    per_class: dict[str, dict[str, float]] = {}
    recalls = []
    f1s = []
    for i, name in enumerate(class_names):
        tp = float(cm[i, i])
        row_sum = float(cm[i].sum())
        col_sum = float(cm[:, i].sum())
        prec = tp / col_sum if col_sum > 0 else 0.0
        rec = tp / row_sum if row_sum > 0 else 0.0
        f1 = (2.0 * prec * rec / (prec + rec)) if (prec + rec) > 0 else 0.0
        per_class[name] = {
            "precision_pct": 100.0 * prec,
            "recall_pct": 100.0 * rec,
            "f1_pct": 100.0 * f1,
            "support": int(row_sum),
        }
        if row_sum > 0:
            recalls.append(100.0 * rec)
            f1s.append(100.0 * f1)

    overall_acc = 100.0 * float(np.trace(cm)) / max(1.0, float(cm.sum()))
    idle_metrics = None
    idle_idx = next((i for i, n in enumerate(class_names) if n.lower() in IDLE_CLASS_NAMES), None)
    if idle_idx is not None:
        true_idle = float(cm[idle_idx].sum())
        idle_fa = float(true_idle - cm[idle_idx, idle_idx])
        active_total = float(cm.sum() - true_idle)
        missed_active = float(cm[:, idle_idx].sum() - cm[idle_idx, idle_idx])
        idle_metrics = {
            "idle_class": class_names[idle_idx],
            "idle_false_alarm_pct": 100.0 * idle_fa / true_idle if true_idle > 0 else None,
            "missed_gesture_pct": 100.0 * missed_active / active_total if active_total > 0 else None,
        }

    return {
        "overall_acc_pct": overall_acc,
        "macro_f1_pct": float(np.mean(f1s)) if f1s else 0.0,
        "worst_class_recall_pct": float(np.min(recalls)) if recalls else 0.0,
        "per_class": per_class,
        "idle": idle_metrics,
    }


def print_confusion_matrix(cm: np.ndarray, class_names: list[str], title: str) -> None:
    print(f"\n  --- {title} ---")
    col_w = max(14, max(len(c) for c in class_names) + 2)
    corner = "True \\ Pred"
    header = f"  {corner:<{col_w}}" + "".join(f"{c:>{col_w}}" for c in class_names) + f"{'Acc %':>{col_w}}"
    print(header)
    print("  " + "-" * (len(header) - 2))
    for i, name in enumerate(class_names):
        row_sum = int(cm[i].sum())
        row_acc = 100.0 * cm[i, i] / max(1, row_sum)
        print(
            f"  {name:<{col_w}}"
            + "".join(f"{int(cm[i, j]):>{col_w}}" for j in range(len(class_names)))
            + f"{row_acc:>{col_w - 1}.1f}%"
        )
    print("  " + "-" * (len(header) - 2))


def train_single_model(
    model_kind: str,
    category: str,
    feature_mode: str,
    train_segs: dict[str, list[pd.DataFrame]],
    eval_segs: dict[str, list[pd.DataFrame]],
    class_names: list[str],
    out_path: Path,
    seq_len: int,
    aug_per_segment: int,
    max_epochs: int,
    patience: int,
    seed: int,
    delta_thresh: float,
    nominal_fs: float,
    trim_idle_edges: bool,
    device: torch.device,
    verbose: bool = True,
) -> dict[str, Any]:
    is_snn = model_kind == "snn"
    torch.manual_seed(seed)
    np.random.seed(seed)
    rng = np.random.default_rng(seed)

    feature_cols = FEATURE_COLS_PCA2D if feature_mode == "pca2d" else FEATURE_COLS_6CH
    in_channels = len(feature_cols)
    in_spike_channels = in_channels * 2

    if verbose:
        print(f"\n{'=' * 70}")
        print(
            f"TRAINING {model_kind.upper()} ({feature_mode}) | Category: {category} | "
            f"Max Epochs: {max_epochs} -> {out_path.name}"
        )
        print(f"{'=' * 70}")

    X_train, y_train, X_eval, y_eval, mean, std, spike_densities = materialize_tensors(
        train_segs, eval_segs, class_names, feature_mode, seq_len,
        aug_per_segment, rng, encode_spikes=is_snn, delta_thresh=delta_thresh,
    )
    if verbose:
        print(f"    Input shape: {tuple(X_train.shape[1:])} | Train: {len(X_train)} | Val: {len(X_eval)}")
        if spike_densities:
            dens_str = ", ".join(f"{k}={v:.1f}%" for k, v in spike_densities.items())
            print(f"    Delta={delta_thresh:.3f} spike density: {dens_str}")

    train_loader = DataLoader(
        TensorDataset(torch.from_numpy(X_train), torch.from_numpy(y_train)),
        batch_size=BATCH_SIZE, shuffle=True,
    )
    eval_loader = DataLoader(
        TensorDataset(torch.from_numpy(X_eval), torch.from_numpy(y_eval)),
        batch_size=BATCH_SIZE, shuffle=False,
    )

    if is_snn:
        model: nn.Module = SpikingCNN1D(in_spike_channels, seq_len, len(class_names)).to(device)
        avg_spk = float(X_train.mean())
    else:
        model = FlexibleCNN1D(in_channels, seq_len, len(class_names)).to(device)
        avg_spk = None

    criterion = nn.CrossEntropyLoss()
    optimizer = torch.optim.Adam(model.parameters(), lr=LEARNING_RATE)

    train_acc_hist: list[float] = []
    eval_acc_hist: list[float] = []
    best_score = -float("inf")
    best_epoch = 0
    best_train_acc = 0.0
    best_state = None
    no_improve = 0
    t_start = time.perf_counter()

    for epoch in range(1, max_epochs + 1):
        model.train()
        running_loss = 0.0
        train_correct, train_total = 0, 0

        for xb, yb in train_loader:
            xb, yb = xb.to(device), yb.to(device)
            optimizer.zero_grad()
            logits = model(xb)
            loss = criterion(logits, yb)
            loss.backward()
            optimizer.step()
            running_loss += float(loss.item()) * int(yb.size(0))
            train_correct += int((logits.argmax(dim=1) == yb).sum().item())
            train_total += int(yb.size(0))

        train_loss = running_loss / max(1, train_total)
        train_acc = 100.0 * train_correct / max(1, train_total)
        eval_acc, _, _ = evaluate_loader(model, eval_loader, device)

        train_acc_hist.append(train_acc)
        eval_acc_hist.append(eval_acc)

        gap = max(0.0, train_acc - eval_acc)
        score = min(train_acc, eval_acc) - OVERFIT_PENALTY * gap

        improved = score > best_score + 1e-6
        if improved:
            best_score = float(score)
            best_epoch = epoch
            best_train_acc = float(train_acc)
            best_state = {k: v.detach().cpu().clone() for k, v in model.state_dict().items()}
            no_improve = 0
        else:
            no_improve += 1

        if verbose:
            print(
                f"    Epoch {epoch:02d}/{max_epochs:02d} | Loss: {train_loss:.4f} | "
                f"Train: {train_acc:6.2f}% | Val: {eval_acc:6.2f}% | "
                f"Score: {score:6.2f}{' *' if improved else ''}",
                flush=True,
            )

        if patience > 0 and no_improve >= patience:
            if verbose:
                print(f"    [EARLY STOP] No improvement for {patience} epoch(s) (best: {best_epoch}).")
            break

    train_time_s = time.perf_counter() - t_start
    if best_state is not None:
        model.load_state_dict(best_state)

    final_eval_acc, y_true, y_pred = evaluate_loader(model, eval_loader, device)
    cm = np.zeros((len(class_names), len(class_names)), dtype=int)
    for t, p in zip(y_true, y_pred):
        cm[int(t), int(p)] += 1
    metrics = compute_classification_metrics(cm, class_names)
    cost = estimate_model_cost(model, in_spike_channels if is_snn else in_channels, seq_len, is_snn, avg_spk)

    if verbose:
        print_confusion_matrix(
            cm, class_names, f"{model_kind.upper()} ({feature_mode}, {category}) Val [ep {best_epoch}]"
        )
        print(
            f"    Overall Val Acc: {final_eval_acc:.2f}% | Macro-F1: {metrics['macro_f1_pct']:.2f}% | "
            f"Params: {cost['params']} | Time: {train_time_s:.1f}s"
        )

    checkpoint: dict[str, Any] = {
        "model_type": "SpikingCNN1D" if is_snn else "FlexibleCNN1D",
        "category": category,
        "projection": "pca_2d_acc" if feature_mode == "pca2d" else "imu_6ch",
        "source_cols": ACC_COLS if feature_mode == "pca2d" else FEATURE_COLS_6CH,
        "state_dict": model.state_dict(),
        "class_names": class_names,
        "feature_cols": feature_cols,
        "seq_len": seq_len,
        "nominal_fs": nominal_fs,
        "trim_idle_edges": trim_idle_edges,
        "conv_blocks": CONV_BLOCKS,
        "norm_mean": mean,
        "norm_std": std,
        "max_epochs": max_epochs,
        "best_epoch": best_epoch,
        "best_score": best_score,
        "best_train_accuracy": best_train_acc,
        "eval_accuracy": float(final_eval_acc),
        "val_macro_f1": metrics["macro_f1_pct"],
        "per_class_accuracy": {k: v["recall_pct"] for k, v in metrics["per_class"].items()},
        "train_acc_history": train_acc_hist,
        "eval_acc_history": eval_acc_hist,
        "model_cost": cost,
        "train_time_s": train_time_s,
    }
    if is_snn:
        checkpoint.update({
            "in_spike_channels": in_spike_channels,
            "delta_thresh": delta_thresh,
            "lif_beta": LIF_BETA,
            "lif_v_th": LIF_V_TH,
            "dense_lif_steps": DENSE_LIF_STEPS,
            "train_spike_rate_pct": float(avg_spk * 100.0) if avg_spk is not None else 0.0,
        })

    out_path.parent.mkdir(parents=True, exist_ok=True)
    torch.save(checkpoint, out_path)
    if verbose:
        print(f"  [SAVED] {out_path}")

    return {
        "model": model_kind.upper(),
        "feature_mode": feature_mode,
        "category": category,
        "best_epoch": best_epoch,
        "train_acc_pct": round(best_train_acc, 2),
        "val_acc_pct": round(float(final_eval_acc), 2),
        "val_macro_f1_pct": round(metrics["macro_f1_pct"], 2),
        "score": round(best_score, 2),
        "delta_thresh": delta_thresh if is_snn else None,
        "train_spike_pct": round(float(avg_spk * 100.0), 2) if avg_spk is not None else None,
        "params": cost["params"],
        "dense_macs": cost["total_dense_macs"],
        "est_active_sops": cost.get("est_active_sops"),
        "train_time_s": round(train_time_s, 2),
        "weight_file": out_path.name,
        "train_acc_history": train_acc_hist,
        "eval_acc_history": eval_acc_hist,
    }


def run_delta_sweep(
    candidates: list[float],
    category: str,
    feature_mode: str,
    train_segs: dict[str, list[pd.DataFrame]],
    eval_segs: dict[str, list[pd.DataFrame]],
    class_names: list[str],
    seq_len: int,
    aug_per_segment: int,
    max_epochs: int,
    patience: int,
    seed: int,
    nominal_fs: float,
    trim_idle_edges: bool,
    device: torch.device,
    tmp_path: Path,
) -> tuple[float, list[dict[str, Any]]]:
    """Validation-only delta-threshold trade-off sweep (no test data touched)."""
    print(f"\n--- SNN DELTA-THRESHOLD SWEEP (Val-only on '{category}', {feature_mode}) ---")
    results = []
    best_delta = candidates[0]
    best_score = -float("inf")
    for d in candidates:
        res = train_single_model(
            model_kind="snn", category=category, feature_mode=feature_mode,
            train_segs=train_segs, eval_segs=eval_segs, class_names=class_names,
            out_path=tmp_path, seq_len=seq_len, aug_per_segment=aug_per_segment,
            max_epochs=max_epochs, patience=patience, seed=seed, delta_thresh=d,
            nominal_fs=nominal_fs, trim_idle_edges=trim_idle_edges, device=device, verbose=False,
        )
        print(
            f"  delta={d:.3f} | val_acc={res['val_acc_pct']:6.2f}% | score={res['score']:6.2f} | "
            f"spikes={res['train_spike_pct']:5.2f}% | est_SOPs={res['est_active_sops']}"
        )
        results.append({k: v for k, v in res.items() if not k.endswith("_history")})
        if res["score"] > best_score:
            best_score = res["score"]
            best_delta = d
    if tmp_path.exists():
        tmp_path.unlink()
    print(f"  -> Selected delta_thresh = {best_delta:.3f} (best val score = {best_score:.2f})")
    return best_delta, results


# ==========================================
# EVALUATION, QUANTIZATION CHECK & REPORTING
# ==========================================
def load_checkpoint_bundle(weight_path: Path, model_kind: str, device: torch.device) -> dict[str, Any]:
    ckpt = torch.load(weight_path, map_location=device, weights_only=False)
    state_dict = ckpt["state_dict"]
    class_names = list(ckpt["class_names"])
    feature_cols = list(ckpt["feature_cols"])
    in_channels = len(feature_cols)
    seq_len = int(ckpt["seq_len"])
    conv_blocks = ckpt["conv_blocks"]
    projection = ckpt.get("projection", "pca_2d_acc" if in_channels == 2 else "imu_6ch")
    source_cols = list(ckpt.get("source_cols", ACC_COLS if projection == "pca_2d_acc" else feature_cols))

    use_bn = any(k.endswith(".running_mean") for k in state_dict)
    dense_units = int(state_dict["classifier.2.weight"].shape[0]) if "classifier.5.weight" in state_dict else 0
    flat_dim = int(state_dict["classifier.2.weight"].shape[1])

    delta_thresh = None
    if model_kind == "snn":
        if ckpt.get("model_type") != "SpikingCNN1D":
            raise ValueError(f"Expected SpikingCNN1D in '{weight_path}', got {ckpt.get('model_type')!r}")
        in_spike_channels = int(ckpt.get("in_spike_channels", in_channels * 2))
        delta_thresh = float(ckpt["delta_thresh"])
        model: nn.Module = SpikingCNN1D(
            in_channels=in_spike_channels, seq_len=seq_len, num_classes=len(class_names),
            conv_blocks=conv_blocks, lif_beta=float(ckpt["lif_beta"]),
            lif_v_th=float(ckpt["lif_v_th"]), dense_lif_steps=int(ckpt["dense_lif_steps"]),
            dense_units=dense_units, use_batch_norm=use_bn,
        ).to(device)
    else:
        if ckpt.get("model_type") == "SpikingCNN1D":
            raise ValueError(f"Expected CNN checkpoint in '{weight_path}', found SpikingCNN1D")
        use_gap = flat_dim == conv_blocks[-1]["filters"]
        model = FlexibleCNN1D(
            in_channels=in_channels, seq_len=seq_len, num_classes=len(class_names),
            conv_blocks=conv_blocks, dense_units=dense_units,
            use_batch_norm=use_bn, use_global_avg_pool=use_gap,
        ).to(device)

    model.load_state_dict(state_dict)
    model.eval()

    return {
        "model": model,
        "model_kind": model_kind,
        "projection": projection,
        "class_names": class_names,
        "feature_cols": feature_cols,
        "source_cols": source_cols,
        "seq_len": seq_len,
        "trim_idle_edges": bool(ckpt.get("trim_idle_edges", False)),
        "norm_mean": np.asarray(ckpt["norm_mean"], dtype=np.float32).reshape(1, in_channels, 1),
        "norm_std": np.asarray(ckpt["norm_std"], dtype=np.float32).reshape(1, in_channels, 1),
        "delta_thresh": delta_thresh,
        "model_cost": ckpt.get("model_cost", {}),
    }


def make_quantized_model_copy(model: nn.Module, bits: int, frac: int, device: torch.device) -> nn.Module:
    """Create a deep-copied model with Conv1d/Linear parameters uniformly quantized to signed Q-format."""
    import copy
    q_model = copy.deepcopy(model).to(device)
    scale = float(1 << frac)
    lo = float(-(1 << (bits - 1)))
    hi = float((1 << (bits - 1)) - 1)
    with torch.no_grad():
        for name, param in q_model.named_parameters():
            if param.ndim >= 2 or name.endswith(".bias"):
                q = torch.clamp(torch.round(param * scale), lo, hi) / scale
                param.copy_(q)
    q_model.eval()
    return q_model


def load_test_sample(
    csv_path: Path, bundle: dict[str, Any], is_idle_class: bool, trim_override: bool | None
) -> tuple[np.ndarray, float] | None:
    """Load, optionally trim, resample, and (for pca2d) project a test CSV."""
    use_trim = bundle["trim_idle_edges"] if trim_override is None else trim_override
    is_pca = bundle["projection"] == "pca_2d_acc"
    req_cols = list(bundle["source_cols"])
    if use_trim and TIME_COL not in req_cols:
        req_cols = [TIME_COL] + req_cols

    try:
        df = load_imu_csv(csv_path, req_cols)
    except ValueError:
        return None

    if use_trim and not is_idle_class:
        df = trim_idle_edges_df(df, ACC_COLS, None if is_pca else GYRO_COLS)
        if len(df) < 2:
            return None

    raw = df[bundle["source_cols"]].to_numpy(dtype=np.float32)
    u_orig = np.linspace(0.0, 1.0, len(raw))
    u_target = np.linspace(0.0, 1.0, bundle["seq_len"])

    if is_pca:
        resampled = np.stack([np.interp(u_target, u_orig, raw[:, c]) for c in range(3)], axis=1)
        t0 = time.perf_counter()
        projected = project_acc_to_2d_plane(resampled)
        proj_us = (time.perf_counter() - t0) * 1e6
        return projected[np.newaxis, :, :], proj_us

    resampled = np.stack([np.interp(u_target, u_orig, raw[:, c]) for c in range(raw.shape[1])], axis=0).astype(np.float32)
    return resampled[np.newaxis, :, :], 0.0


def predict_timed(
    bundle: dict[str, Any],
    sample_batch: np.ndarray,
    proj_us: float,
    device: torch.device,
    timing_runs: int,
) -> tuple[int, np.ndarray, dict[str, float], float | None]:
    x_norm = (sample_batch - bundle["norm_mean"]) / bundle["norm_std"]
    is_snn = bundle["model_kind"] == "snn"
    spike_pct: float | None = None

    # One warmup pass to avoid first-call overhead skewing timings
    if is_snn:
        x_spk_warm = batch_encode_delta_spikes(x_norm, delta_thresh=bundle["delta_thresh"])
        spike_pct = float(x_spk_warm.mean() * 100.0)
        x_t_warm = torch.from_numpy(x_spk_warm).to(device)
    else:
        x_t_warm = torch.from_numpy(x_norm).to(device)
    with torch.no_grad():
        logits_t = bundle["model"](x_t_warm)
    logits = logits_t.squeeze(0).cpu().numpy()
    pred = int(np.argmax(logits))

    enc_us_list, fwd_us_list = [], []
    for _ in range(max(1, timing_runs)):
        if is_snn:
            te0 = time.perf_counter()
            x_spk = batch_encode_delta_spikes(x_norm, delta_thresh=bundle["delta_thresh"])
            te1 = time.perf_counter()
            enc_us_list.append((te1 - te0) * 1e6)
            x_tensor = torch.from_numpy(x_spk).to(device)
        else:
            enc_us_list.append(0.0)
            x_tensor = torch.from_numpy(x_norm).to(device)

        tf0 = time.perf_counter()
        with torch.no_grad():
            _ = bundle["model"](x_tensor)
        if device.type == "cuda":
            torch.cuda.synchronize()
        tf1 = time.perf_counter()
        fwd_us_list.append((tf1 - tf0) * 1e6)

    enc_us = float(np.median(enc_us_list))
    fwd_us = float(np.median(fwd_us_list))
    timing = {
        "prep_pca_us": float(proj_us),
        "encode_us": enc_us,
        "forward_us": fwd_us,
        "total_us": float(proj_us + enc_us + fwd_us),
    }
    return pred, logits, timing, spike_pct


def evaluate_pair(
    bundle: dict[str, Any],
    train_cat: str,
    test_cat: str,
    data_dir: Path,
    device: torch.device,
    timing_runs: int,
    trim_override: bool | None,
    q_models: dict[str, nn.Module] | None = None,
) -> dict[str, Any]:
    class_names = bundle["class_names"]
    subfolders = sorted(p for p in data_dir.iterdir() if p.is_dir())
    if not subfolders:
        raise ValueError(f"No class subfolders found inside '{data_dir}'")

    cm = np.zeros((len(class_names), len(class_names)), dtype=int)
    t_prep, t_enc, t_fwd, t_tot = [], [], [], []
    spikes_all: list[float] = []
    q_stats = {label: {"correct": 0, "agree": 0} for label in (q_models or {})}
    total, correct, matched_folders = 0, 0, 0

    for folder in subfolders:
        true_label = resolve_label(folder.name, class_names)
        if true_label is None:
            continue
        matched_folders += 1
        is_idle = class_names[true_label].lower() in IDLE_CLASS_NAMES

        for csv_path in list_csv_files(folder):
            loaded = load_test_sample(csv_path, bundle, is_idle, trim_override)
            if loaded is None:
                continue
            sample_batch, proj_us = loaded
            pred, _, timing, spk_pct = predict_timed(bundle, sample_batch, proj_us, device, timing_runs)

            t_prep.append(timing["prep_pca_us"])
            t_enc.append(timing["encode_us"])
            t_fwd.append(timing["forward_us"])
            t_tot.append(timing["total_us"])
            if spk_pct is not None:
                spikes_all.append(spk_pct)

            if q_models:
                x_norm = (sample_batch - bundle["norm_mean"]) / bundle["norm_std"]
                x_in = (
                    batch_encode_delta_spikes(x_norm, delta_thresh=bundle["delta_thresh"])
                    if bundle["model_kind"] == "snn" else x_norm
                )
                xt = torch.from_numpy(x_in).to(device)
                with torch.no_grad():
                    for label, qm in q_models.items():
                        qp = int(qm(xt).argmax(dim=1).item())
                        if qp == true_label:
                            q_stats[label]["correct"] += 1
                        if qp == pred:
                            q_stats[label]["agree"] += 1

            cm[true_label, pred] += 1
            total += 1
            if pred == true_label:
                correct += 1

    if matched_folders == 0 or total == 0:
        raise ValueError(f"No valid matching test samples in '{data_dir}' for classes {class_names}")

    metrics = compute_classification_metrics(cm, class_names)
    model_label = bundle["model_kind"].upper()
    print_confusion_matrix(cm, class_names, f"{model_label} | Train={train_cat} -> Test={test_cat}")
    idle_note = ""
    if metrics["idle"] and metrics["idle"]["idle_false_alarm_pct"] is not None:
        idle_note = f" | Idle FA={metrics['idle']['idle_false_alarm_pct']:.1f}%"
    print(
        f"  Acc={metrics['overall_acc_pct']:.2f}% ({correct}/{total}) | "
        f"Macro-F1={metrics['macro_f1_pct']:.2f}% | WorstRec={metrics['worst_class_recall_pct']:.1f}% | "
        f"TotLat={np.mean(t_tot):.1f}+/-{np.std(t_tot):.1f} us (p95={np.percentile(t_tot, 95):.1f}){idle_note}"
    )

    q_summary = {
        label: {
            "acc_pct": round(100.0 * st["correct"] / total, 2),
            "agreement_pct": round(100.0 * st["agree"] / total, 2),
        }
        for label, st in q_stats.items()
    }

    return {
        "model": model_label,
        "train_cat": train_cat,
        "test_cat": test_cat,
        "total": total,
        "correct": correct,
        "accuracy_pct": round(metrics["overall_acc_pct"], 2),
        "macro_f1_pct": round(metrics["macro_f1_pct"], 2),
        "worst_class_recall_pct": round(metrics["worst_class_recall_pct"], 2),
        "prep_pca_mean_us": round(float(np.mean(t_prep)), 2),
        "encode_mean_us": round(float(np.mean(t_enc)), 2),
        "forward_mean_us": round(float(np.mean(t_fwd)), 2),
        "total_mean_us": round(float(np.mean(t_tot)), 2),
        "total_std_us": round(float(np.std(t_tot)), 2),
        "total_median_us": round(float(np.median(t_tot)), 2),
        "total_p95_us": round(float(np.percentile(t_tot, 95)), 2),
        "timing_runs_per_sample": max(1, timing_runs),
        "mean_spike_pct": round(float(np.mean(spikes_all)), 2) if spikes_all else None,
        "idle_metrics": metrics["idle"],
        "per_class": metrics["per_class"],
        "confusion_matrix": cm.tolist(),
        "class_names": class_names,
        "quant_check": q_summary,
    }


def export_training_plots(
    train_results: list[dict[str, Any]], out_path: Path, title_suffix: str
) -> None:
    fig, axes = plt.subplots(2, 3, figsize=(13.5, 7.2), sharex=True, sharey=True)
    for row_idx, model_name in enumerate(("CNN", "SNN")):
        for col_idx, cat in enumerate(CATEGORIES):
            ax = axes[row_idx, col_idx]
            match = next((r for r in train_results if r["model"] == model_name and r["category"] == cat), None)
            if match is None:
                ax.set_axis_off()
                continue
            ep = np.arange(1, len(match["train_acc_history"]) + 1)
            ax.plot(ep, match["train_acc_history"], label="Train")
            ax.plot(ep, match["eval_acc_history"], label="Val")
            ax.axvline(match["best_epoch"], color="gray", ls="--", lw=0.9, label=f"Best ({match['best_epoch']})")
            ax.set_title(f"{model_name} - {cat} ({title_suffix})")
            ax.set_ylim(0, 105)
            ax.grid(True, alpha=0.3)
            if col_idx == 0:
                ax.set_ylabel("Accuracy [%]")
            if row_idx == 1:
                ax.set_xlabel("Epoch")
            if row_idx == 0 and col_idx == 0:
                ax.legend(fontsize=8)
    fig.tight_layout()
    fig.savefig(out_path, dpi=150)
    plt.close(fig)


def export_eval_plots(results: list[dict[str, Any]], reports_dir: Path, feature_mode: str) -> None:
    # 1. Side-by-side 3x3 accuracy heatmaps
    fig, axes = plt.subplots(1, 2, figsize=(10.0, 4.3))
    for idx, model_label in enumerate(("CNN", "SNN")):
        mat = np.zeros((len(CATEGORIES), len(CATEGORIES)), dtype=np.float64)
        for r in results:
            if r["model"] == model_label:
                mat[CATEGORIES.index(r["train_cat"]), CATEGORIES.index(r["test_cat"])] = r["accuracy_pct"]
        ax = axes[idx]
        im = ax.imshow(mat, vmin=0, vmax=100, cmap="YlGnBu")
        ax.set_xticks(range(len(CATEGORIES)), CATEGORIES)
        ax.set_yticks(range(len(CATEGORIES)), CATEGORIES)
        ax.set_xlabel("Test Filter")
        ax.set_ylabel("Train Filter")
        ax.set_title(f"{model_label} Accuracy [%] ({feature_mode})")
        for i in range(len(CATEGORIES)):
            for j in range(len(CATEGORIES)):
                color = "white" if mat[i, j] > 65 else "black"
                ax.text(j, i, f"{mat[i, j]:.1f}%", ha="center", va="center", color=color, fontsize=9)
        fig.colorbar(im, ax=ax, fraction=0.046, pad=0.04)
    fig.tight_layout()
    fig.savefig(reports_dir / f"accuracy_heatmaps_{feature_mode}.png", dpi=150)
    plt.close(fig)

    # 2. Matched-condition confusion matrices (FIR->FIR, IIR->IIR, unfilt->unfilt)
    fig, axes = plt.subplots(2, 3, figsize=(14.0, 8.2))
    for r_idx, model_label in enumerate(("CNN", "SNN")):
        for c_idx, cat in enumerate(CATEGORIES):
            ax = axes[r_idx, c_idx]
            match = next((r for r in results if r["model"] == model_label and r["train_cat"] == cat and r["test_cat"] == cat), None)
            if match is None:
                ax.set_axis_off()
                continue
            cm = np.asarray(match["confusion_matrix"], dtype=float)
            cnames = match["class_names"]
            im = ax.imshow(cm, cmap="Blues")
            ax.set_xticks(range(len(cnames)), cnames, rotation=30, ha="right", fontsize=8)
            ax.set_yticks(range(len(cnames)), cnames, fontsize=8)
            ax.set_title(f"{model_label}: {cat}->{cat} ({match['accuracy_pct']:.1f}%)")
            thresh = cm.max() * 0.5 if cm.max() > 0 else 0.5
            for i in range(len(cnames)):
                for j in range(len(cnames)):
                    ax.text(j, i, str(int(cm[i, j])), ha="center", va="center",
                            color="white" if cm[i, j] > thresh else "black", fontsize=8)
            if c_idx == 0:
                ax.set_ylabel("True")
            if r_idx == 1:
                ax.set_xlabel("Predicted")
    fig.tight_layout()
    fig.savefig(reports_dir / f"confusion_matrices_matched_{feature_mode}.png", dpi=150)
    plt.close(fig)


def run_feature_pipeline(
    feature_mode: str,
    train_cat_dirs: dict[str, Path] | None,
    test_cat_dirs: dict[str, Path] | None,
    work_dir: Path,
    reports_dir: Path,
    do_train: bool,
    do_test: bool,
    args: argparse.Namespace,
    device: torch.device,
) -> None:
    weight_dir = work_dir / ("weight_2ch" if feature_mode == "pca2d" else "weight")
    print(f"\n{'#' * 78}")
    print(f"FEATURE PIPELINE: {feature_mode.upper()} | Weights dir: {weight_dir}")
    print(f"{'#' * 78}")

    if do_train:
        assert train_cat_dirs is not None
        explicit_cls = args.classes if args.classes else None
        class_names = discover_classes(train_cat_dirs["unfilt"], explicit_cls)
        print(f"Discovered classes ({len(class_names)}): {class_names}")

        train_splits, eval_splits = build_shared_splits(
            train_cat_dirs, class_names, feature_mode, args.trim_idle_edges,
            args.train_ratio, args.seed,
        )

        selected_delta = args.delta_thresh
        sweep_log: list[dict[str, Any]] = []
        if args.sweep_delta:
            selected_delta, sweep_log = run_delta_sweep(
                args.sweep_delta, "FIR", feature_mode,
                train_splits["FIR"], eval_splits["FIR"], class_names,
                args.seq_len, args.aug_per_segment, args.max_epochs,
                args.patience, args.seed, args.fs, args.trim_idle_edges,
                device, weight_dir / "_tmp_sweep_snn",
            )
            (reports_dir / f"snn_delta_sweep_{feature_mode}.json").write_text(
                json.dumps({"selected_delta": selected_delta, "runs": sweep_log}, indent=2),
                encoding="utf-8",
            )

        train_results = []
        for cat in CATEGORIES:
            for model_kind in MODELS:
                wpath = weight_dir / f"weight_{model_kind}_{cat}"
                res = train_single_model(
                    model_kind=model_kind, category=cat, feature_mode=feature_mode,
                    train_segs=train_splits[cat], eval_segs=eval_splits[cat],
                    class_names=class_names, out_path=wpath, seq_len=args.seq_len,
                    aug_per_segment=args.aug_per_segment, max_epochs=args.max_epochs,
                    patience=args.patience, seed=args.seed, delta_thresh=selected_delta,
                    nominal_fs=args.fs, trim_idle_edges=args.trim_idle_edges,
                    device=device, verbose=True,
                )
                train_results.append(res)

        clean_train_rows = [{k: v for k, v in r.items() if not k.endswith("_history")} for r in train_results]
        pd.DataFrame(clean_train_rows).to_csv(reports_dir / f"training_summary_{feature_mode}.csv", index=False)
        if not args.no_plots:
            export_training_plots(train_results, reports_dir / f"training_curves_{feature_mode}.png", feature_mode)

        print(f"\n--- TRAINING SUMMARY ({feature_mode}) ---")
        print(pd.DataFrame(clean_train_rows)[
            ["model", "category", "best_epoch", "train_acc_pct", "val_acc_pct", "val_macro_f1_pct", "score", "train_spike_pct", "params"]
        ].to_string(index=False))

    if do_test:
        assert test_cat_dirs is not None
        eval_results: list[dict[str, Any]] = []
        for model_kind in MODELS:
            for train_cat in CATEGORIES:
                wpath = weight_dir / f"weight_{model_kind}_{train_cat}"
                if not wpath.is_file():
                    raise FileNotFoundError(f"Missing weight file: '{wpath}'. Run with --train first.")
                bundle = load_checkpoint_bundle(wpath, model_kind, device)
                q_models = None
                if args.check_fxp_weights:
                    q_models = {
                        "Q4.11_16b": make_quantized_model_copy(bundle["model"], 16, 11, device),
                        "Q2.5_8b": make_quantized_model_copy(bundle["model"], 8, 5, device),
                    }
                for test_cat in CATEGORIES:
                    res = evaluate_pair(
                        bundle, train_cat, test_cat, test_cat_dirs[test_cat],
                        device, args.timing_runs,
                        trim_override=True if args.trim_idle_edges else None,
                        q_models=q_models,
                    )
                    eval_results.append(res)

        flat_rows = []
        cm_rows = []
        for r in eval_results:
            flat = {
                "model": r["model"],
                "train_cat": r["train_cat"],
                "test_cat": r["test_cat"],
                "correct": r["correct"],
                "total": r["total"],
                "accuracy_pct": r["accuracy_pct"],
                "macro_f1_pct": r["macro_f1_pct"],
                "worst_class_recall_pct": r["worst_class_recall_pct"],
                "prep_pca_mean_us": r["prep_pca_mean_us"],
                "encode_mean_us": r["encode_mean_us"],
                "forward_mean_us": r["forward_mean_us"],
                "total_mean_us": r["total_mean_us"],
                "total_std_us": r["total_std_us"],
                "total_p95_us": r["total_p95_us"],
                "mean_spike_pct": r["mean_spike_pct"],
                "idle_false_alarm_pct": r["idle_metrics"]["idle_false_alarm_pct"] if r["idle_metrics"] else None,
                "missed_gesture_pct": r["idle_metrics"]["missed_gesture_pct"] if r["idle_metrics"] else None,
            }
            if r["quant_check"]:
                for qk, qv in r["quant_check"].items():
                    flat[f"{qk}_acc_pct"] = qv["acc_pct"]
                    flat[f"{qk}_agree_pct"] = qv["agreement_pct"]
            flat_rows.append(flat)

            for i, tn in enumerate(r["class_names"]):
                row = {"model": r["model"], "train_cat": r["train_cat"], "test_cat": r["test_cat"], "true_class": tn}
                for j, pn in enumerate(r["class_names"]):
                    row[pn] = r["confusion_matrix"][i][j]
                cm_rows.append(row)

        df_eval = pd.DataFrame(flat_rows)
        df_eval.to_csv(reports_dir / f"evaluation_summary_{feature_mode}.csv", index=False)
        pd.DataFrame(cm_rows).to_csv(reports_dir / f"confusion_matrices_{feature_mode}.csv", index=False)
        (reports_dir / f"evaluation_details_{feature_mode}.json").write_text(
            json.dumps(eval_results, indent=2), encoding="utf-8"
        )

        # Export 3x3 train-vs-test grids
        grid_rows = []
        for model_label in ("CNN", "SNN"):
            corner_lbl = "Train \\ Test"
            print(f"\n--- {model_label} ({feature_mode}) ACCURACY GRID ({corner_lbl}) ---")
            print(f"{corner_lbl:<14}" + "".join(f"{c:>12}" for c in CATEGORIES))
            print("-" * 50)
            for tc in CATEGORIES:
                vals = [
                    next(r["accuracy_pct"] for r in eval_results if r["model"] == model_label and r["train_cat"] == tc and r["test_cat"] == ec)
                    for ec in CATEGORIES
                ]
                print(f"{tc:<14}" + "".join(f"{v:>11.2f}%" for v in vals))
                grid_rows.append({"model": model_label, "train_cat": tc, **dict(zip(CATEGORIES, vals))})
        pd.DataFrame(grid_rows).to_csv(reports_dir / f"accuracy_grid_{feature_mode}.csv", index=False)

        print(f"\n--- BEST COMBINATIONS ({feature_mode}) ---")
        for model_label in ("CNN", "SNN"):
            subset = [r for r in eval_results if r["model"] == model_label]
            max_acc = max(r["accuracy_pct"] for r in subset)
            winners = sorted(
                [r for r in subset if np.isclose(r["accuracy_pct"], max_acc, atol=1e-9)],
                key=lambda r: (-r["macro_f1_pct"], r["total_mean_us"]),
            )
            w = winners[0]
            tie_txt = f" (tied with {len(winners) - 1} other(s))" if len(winners) > 1 else ""
            spk_txt = f" | Spikes={w['mean_spike_pct']:.2f}%" if w["mean_spike_pct"] is not None else ""
            print(
                f"  Best {model_label}: {w['train_cat']} -> {w['test_cat']}{tie_txt} | "
                f"Acc={w['accuracy_pct']:.2f}% | Macro-F1={w['macro_f1_pct']:.2f}% | "
                f"Lat={w['total_mean_us']:.1f} us{spk_txt}"
            )

        if not args.no_plots:
            export_eval_plots(eval_results, reports_dir, feature_mode)


# ==========================================
# CLI
# ==========================================
def parse_cutoff_arg(value: str) -> float | None:
    if value.strip().lower() in {"none", "off", "-"}:
        return None
    freq = float(value)
    return None if freq <= 0.0 else freq


def build_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(
        description="Unified 50 Hz IMU Gesture Recognition Pipeline (FIR/IIR/raw x CNN/SNN)."
    )
    p.add_argument("train_dir", type=Path, help="Raw or pre-filtered training directory")
    p.add_argument("test_dir", type=Path, help="Raw or pre-filtered test directory")
    p.add_argument("-o", "--work-dir", type=Path, default=DEFAULT_WORK_DIR, help="Output root directory")

    # Stage selection (if none set, runs filter (if raw), train, and test)
    p.add_argument("--filter", action="store_true", help="Run causal FIR/IIR filtering stage")
    p.add_argument("--train", action="store_true", help="Run CNN & SNN training stage")
    p.add_argument("--test", action="store_true", help="Run 18-combination held-out test stage")

    # Feature mode
    p.add_argument(
        "--features", choices=("6ch", "pca2d", "both"), default="6ch",
        help="Input representation: 6ch IMU, 2D-PCA accelerometer, or both (default: 6ch)",
    )
    p.add_argument("--classes", nargs="+", default=None, help="Optional explicit class names")

    # Filter parameters (default nominal fs = 50 Hz)
    p.add_argument("--fs", type=float, default=DEFAULT_FS, help="Nominal sampling rate [Hz] (default: 50.0)")
    p.add_argument("--no-resample", action="store_true", help="Skip resampling onto uniform 1/fs grid")
    p.add_argument("--lf", nargs=6, type=parse_cutoff_arg, default=DEFAULT_LF,
                   metavar=("AX", "AY", "AZ", "WX", "WY", "WZ"), help="Per-channel HPF cutoffs [Hz]")
    p.add_argument("--hf", nargs=6, type=parse_cutoff_arg, default=DEFAULT_HF,
                   metavar=("AX", "AY", "AZ", "WX", "WY", "WZ"), help="Per-channel LPF cutoffs [Hz]")
    p.add_argument("--fir-taps", type=int, default=DEFAULT_FIR_TAPS)
    p.add_argument("--iir-order", type=int, default=DEFAULT_IIR_ORDER)
    p.add_argument("--mode", choices=("fxp", "float"), default="fxp")
    p.add_argument("--x-bits", type=int, default=DEFAULT_X_BITS)
    p.add_argument("--x-frac", type=int, default=DEFAULT_X_FRAC)
    p.add_argument("--c-bits", type=int, default=DEFAULT_C_BITS)
    p.add_argument("--c-frac", type=int, default=DEFAULT_C_FRAC)
    p.add_argument("--s-bits", type=int, default=DEFAULT_S_BITS)
    p.add_argument("--s-frac", type=int, default=DEFAULT_S_FRAC)
    p.add_argument("--acc-bits", type=int, default=DEFAULT_ACC_BITS)
    p.add_argument("--rounding", choices=("round", "trunc"), default="round")
    p.add_argument("--overflow", choices=("saturate", "wrap"), default="saturate")

    # Training & SNN parameters
    p.add_argument("--seq-len", type=int, default=DEFAULT_SEQ_LEN, help="Window length in samples (default: 64)")
    p.add_argument("--trim-idle-edges", action="store_true", help="Trim idle edges identically in train/val/test")
    p.add_argument("--aug-per-segment", type=int, default=DEFAULT_AUG_PER_SEGMENT)
    p.add_argument("--train-ratio", type=float, default=DEFAULT_TRAIN_RATIO)
    p.add_argument("--max-epochs", type=int, default=DEFAULT_MAX_EPOCHS)
    p.add_argument("--patience", type=int, default=DEFAULT_PATIENCE)
    p.add_argument("--seed", type=int, default=DEFAULT_SEED)
    p.add_argument("--delta-thresh", type=float, default=DEFAULT_DELTA_THRESH)
    p.add_argument("--sweep-delta", nargs="+", type=float, default=None,
                   help="Optional val-only SNN delta threshold sweep candidates")

    # Evaluation & reporting
    p.add_argument("--timing-runs", type=int, default=5, help="Repeated timing passes per test sample")
    p.add_argument("--check-fxp-weights", action="store_true",
                   help="Verify post-training quantized weights (Q4.11 & Q2.5) against float32")
    p.add_argument("--no-plots", action="store_true", help="Disable PNG chart export")
    return p


def main() -> None:
    args = build_parser().parse_args()

    if args.fs <= 0.0:
        raise ValueError("--fs must be > 0")
    if args.seq_len < 8:
        raise ValueError("--seq-len must be >= 8")
    if args.x_bits < 2 or not (0 <= args.x_frac < args.x_bits - 1):
        raise ValueError("Invalid signal Q-format (--x-bits / --x-frac)")
    if args.c_bits < 3 or not (0 <= args.c_frac < args.c_bits - 1):
        raise ValueError("Invalid coefficient Q-format (--c-bits / --c-frac)")
    if args.s_bits < 2 or not (0 <= args.s_frac < args.s_bits - 1):
        raise ValueError("Invalid state Q-format (--s-bits / --s-frac)")
    if args.acc_bits < 16:
        raise ValueError("--acc-bits must be >= 16")
    if not (0.1 < args.train_ratio < 0.99):
        raise ValueError("--train-ratio must be in (0.1, 0.99)")

    explicit_stage = args.filter or args.train or args.test
    if explicit_stage:
        do_filter, do_train, do_test = args.filter, args.train, args.test
    else:
        do_filter = not (has_category_dirs(args.train_dir) and has_category_dirs(args.test_dir))
        do_train = True
        do_test = True

    work_dir = args.work_dir.resolve()
    reports_dir = work_dir / "reports"
    reports_dir.mkdir(parents=True, exist_ok=True)
    filt_train_root = work_dir / "train_filtered"
    filt_test_root = work_dir / "test_filtered"

    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    print(f"Device       : {device}")
    print(f"Nominal fs   : {args.fs:.2f} Hz (uniform resample={'OFF' if args.no_resample else 'ON'})")
    print(f"Work dir     : {work_dir}")
    print(f"Stages       : filter={do_filter} | train={do_train} | test={do_test}")
    print(f"Features     : {args.features} | seq_len={args.seq_len} ({args.seq_len / args.fs:.2f} s @ {args.fs:.0f} Hz)")

    # Step 1: Filtering
    if do_filter:
        fx_cfg = FixedPointConfig(
            mode=args.mode, x_bits=args.x_bits, x_frac=args.x_frac,
            c_bits=args.c_bits, c_frac=args.c_frac, s_bits=args.s_bits,
            s_frac=args.s_frac, acc_bits=args.acc_bits,
            rounding=args.rounding, overflow=args.overflow,
        )
        bank = build_filter_bank(args.fs, args.lf, args.hf, args.fir_taps, args.iir_order, fx_cfg)
        fir_totals = {col: new_stats() for col in FEATURE_COLS_6CH}
        iir_totals = {col: new_stats() for col in FEATURE_COLS_6CH}

        _, _, sample_trace = run_filtering_split(
            args.train_dir.resolve(), filt_train_root, bank, fx_cfg, args.fs,
            do_resample=not args.no_resample, totals_fir=fir_totals,
            totals_iir=iir_totals, capture_trace=True,
        )
        run_filtering_split(
            args.test_dir.resolve(), filt_test_root, bank, fx_cfg, args.fs,
            do_resample=not args.no_resample, totals_fir=fir_totals,
            totals_iir=iir_totals, capture_trace=False,
        )
        export_filter_artifacts(
            bank, fir_totals, iir_totals, fx_cfg, args.fs,
            reports_dir, sample_trace, make_plots=not args.no_plots,
        )

    # Locate filtered folders for training / evaluation
    train_cat_dirs = None
    if do_train:
        if do_filter:
            train_cat_dirs = resolve_category_dirs(filt_train_root)
        elif has_category_dirs(args.train_dir):
            train_cat_dirs = resolve_category_dirs(args.train_dir.resolve())
        elif has_category_dirs(filt_train_root):
            train_cat_dirs = resolve_category_dirs(filt_train_root)
        else:
            raise FileNotFoundError(
                f"Neither '{args.train_dir}' nor '{filt_train_root}' contains {CATEGORIES}. Run with --filter first."
            )

    test_cat_dirs = None
    if do_test:
        if do_filter:
            test_cat_dirs = resolve_category_dirs(filt_test_root)
        elif has_category_dirs(args.test_dir):
            test_cat_dirs = resolve_category_dirs(args.test_dir.resolve())
        elif has_category_dirs(filt_test_root):
            test_cat_dirs = resolve_category_dirs(filt_test_root)
        else:
            raise FileNotFoundError(
                f"Neither '{args.test_dir}' nor '{filt_test_root}' contains {CATEGORIES}. Run with --filter first."
            )

    # Save run manifest for reproducibility
    manifest = {
        "nominal_fs_hz": args.fs,
        "resample_uniform": not args.no_resample,
        "seq_len": args.seq_len,
        "window_duration_s": args.seq_len / args.fs,
        "features": args.features,
        "lf_hz": args.lf,
        "hf_hz": args.hf,
        "fir_taps": args.fir_taps,
        "iir_order": args.iir_order,
        "filter_mode": args.mode,
        "trim_idle_edges": args.trim_idle_edges,
        "train_ratio": args.train_ratio,
        "seed": args.seed,
        "delta_thresh": args.delta_thresh,
        "lif_beta": LIF_BETA,
        "lif_v_th": LIF_V_TH,
        "dense_lif_steps": DENSE_LIF_STEPS,
    }
    (reports_dir / "run_manifest.json").write_text(json.dumps(manifest, indent=2), encoding="utf-8")

    # Steps 2-4: Train & Evaluate requested feature representation(s)
    modes = ["6ch", "pca2d"] if args.features == "both" else [args.features]
    for fmode in modes:
        run_feature_pipeline(
            fmode, train_cat_dirs, test_cat_dirs, work_dir, reports_dir,
            do_train, do_test, args, device,
        )

    print(f"\nDone. Reports saved under '{reports_dir}'.")


if __name__ == "__main__":
    main()

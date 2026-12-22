#!/usr/bin/env python3
from __future__ import annotations

import argparse
from dataclasses import dataclass
from pathlib import Path

import numpy as np
import pandas as pd
from scipy.signal import butter, firwin, lfilter, sos2zpk, sosfilt, sosfreqz

TIME_COL = "t"
ACC_COLS = ["ax", "ay", "az"]
GYRO_COLS = ["wx", "wy", "wz"]
FEATURE_COLS = ACC_COLS + GYRO_COLS
ALL_COLS = [TIME_COL] + FEATURE_COLS

# Per-channel cutoffs [Hz] ordered as [ax, ay, az, wx, wy, wz]
# lf = high-pass cutoff, hf = low-pass cutoff; None (or <= 0) disables the cut
lf: list[float | None] = [0.2, 0.2, 0.2, None, None, None]
hf: list[float | None] = [3.0, 3.0, 3.0, None, None, None]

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


@dataclass(frozen=True)
class FixedPointConfig:
    mode: str             # "fxp" or "float"
    x_bits: int           # Input/output word width
    x_frac: int           # Input/output fractional bits
    c_bits: int           # Coefficient word width
    c_frac: int           # Coefficient fractional bits
    s_bits: int           # Internal IIR state word width
    s_frac: int           # Internal IIR state fractional bits
    acc_bits: int         # MAC accumulator word width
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
    fir_l1: float = 1.0
    fir_max_coeff: float = 0.0
    fir_coeff_sat: int = 0
    iir_sections: int = 0
    iir_max_coeff: float = 0.0
    iir_coeff_sat: int = 0
    iir_float_max_pole: float = 0.0
    iir_fxp_max_pole: float = 0.0
    iir_fxp_stable: bool = True


def load_imu_csv(csv_path: Path) -> pd.DataFrame:
    """Load a phyphox CSV (t;ax;ay;az;wx;wy;wz) handling dot or comma decimals."""
    df = pd.read_csv(csv_path, sep=";", comment="#")
    df = df.dropna(axis=1, how="all")
    df.columns = [c.strip() for c in df.columns]

    if "time" in df.columns and TIME_COL not in df.columns:
        df = df.rename(columns={"time": TIME_COL})

    missing = [c for c in ALL_COLS if c not in df.columns]
    if missing:
        raise ValueError(f"Missing columns {missing}")

    df = df[ALL_COLS].copy()
    for col in ALL_COLS:
        if df[col].dtype == object:
            df[col] = df[col].str.replace(",", ".", regex=False)
        df[col] = pd.to_numeric(df[col], errors="coerce")

    df = df.dropna().reset_index(drop=True)
    if len(df) < 2:
        raise ValueError("Not enough valid samples")
    return df


def save_imu_csv(csv_path: Path, df: pd.DataFrame) -> None:
    """Save filtered IMU data using the original semicolon-separated format."""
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
    """Linearly resample IMU channels onto a fixed-rate grid matching a clocked FPGA ODR."""
    t = df[TIME_COL].to_numpy(dtype=np.float64)
    dt = 1.0 / fs
    t_uniform = np.arange(t[0], t[-1] + 0.5 * dt, dt)
    if len(t_uniform) < 2:
        return df.copy()

    out = pd.DataFrame({TIME_COL: t_uniform})
    for col in FEATURE_COLS:
        out[col] = np.interp(t_uniform, t, df[col].to_numpy(dtype=np.float64))
    return out


def wrap_signed(val: int, bits: int) -> int:
    """Wrap an integer into signed two's-complement range for the given bit width."""
    mask = (1 << bits) - 1
    half = 1 << (bits - 1)
    v = val & mask
    return v - (1 << bits) if v >= half else v


def right_shift(val: int, shift: int, rounding: str) -> int:
    """Scale down a fixed-point integer using half-up rounding or arithmetic floor truncation."""
    if shift <= 0:
        return val << (-shift)
    if rounding == "round":
        return (val + (1 << (shift - 1))) >> shift
    return val >> shift


def min_signed_bits(max_abs: int) -> int:
    """Return a conservative signed bit width capable of representing [-max_abs, +max_abs]."""
    return 1 if max_abs <= 0 else int(max_abs).bit_length() + 1


def quantize_coeffs_1d(arr: np.ndarray, bits: int, frac: int) -> tuple[np.ndarray, int]:
    """Quantize floating-point coefficients to signed integers with saturation counting."""
    lo = -(1 << (bits - 1))
    hi = (1 << (bits - 1)) - 1
    raw = np.round(arr * (1 << frac)).astype(np.int64)
    sat = int(np.sum((raw < lo) | (raw > hi)))
    return np.clip(raw, lo, hi), sat


def resolve_filter_spec(
    low_hz: float | None, high_hz: float | None, fs: float
) -> tuple[str | None, float | list[float] | None]:
    """Return (mode, cutoff) for high-pass, low-pass, or band-pass filtering."""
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
    """Distribute gain evenly across SOS sections at the passband reference frequency."""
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


def build_filter_bank(
    fs: float,
    low_cutoffs: list[float | None],
    high_cutoffs: list[float | None],
    fir_taps: int,
    iir_order: int,
    fx_cfg: FixedPointConfig,
) -> list[ChannelFilterSpec]:
    """Design one fixed filter bank at nominal fs (matches hardcoded FPGA ROM coefficients)."""
    if len(low_cutoffs) != len(FEATURE_COLS) or len(high_cutoffs) != len(FEATURE_COLS):
        raise ValueError(f"lf and hf must have length {len(FEATURE_COLS)}")

    taps = fir_taps if fir_taps % 2 == 1 else fir_taps + 1
    bank: list[ChannelFilterSpec] = []

    for col, low_hz, high_hz in zip(FEATURE_COLS, low_cutoffs, high_cutoffs):
        mode, cutoff = resolve_filter_spec(low_hz, high_hz, fs)
        if mode is None or cutoff is None:
            bank.append(ChannelFilterSpec(col, None, None, None, None, None, None, None))
            continue

        b_fir = firwin(taps, cutoff=cutoff, fs=fs, pass_zero=mode, window="hamming")
        sos_raw = butter(iir_order, Wn=cutoff, btype=mode, fs=fs, output="sos")
        sos_iir = balance_sos_gain(sos_raw, fs, mode, cutoff)

        b_fir_q, fir_sat = quantize_coeffs_1d(b_fir, fx_cfg.c_bits, fx_cfg.c_frac)

        # Quantize only b0, b1, b2, a1, a2; a0 is implicitly 1.0 in Direct-Form-I hardware
        sos_q = np.zeros_like(sos_iir, dtype=np.int64)
        sos_sat = 0
        stored_idx = [0, 1, 2, 4, 5]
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
                fir_l1=float(np.sum(np.abs(b_fir))),
                fir_max_coeff=float(np.max(np.abs(b_fir))),
                fir_coeff_sat=fir_sat,
                iir_sections=int(sos_iir.shape[0]),
                iir_max_coeff=float(np.max(np.abs(sos_iir[:, stored_idx]))),
                iir_coeff_sat=sos_sat,
                iir_float_max_pole=float(np.max(np.abs(poles_f))),
                iir_fxp_max_pole=float(np.max(np.abs(poles_q))),
                iir_fxp_stable=bool(np.all(np.abs(poles_q) < 1.0)),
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
    }


def merge_stats(dst: dict[str, float | int], src: dict[str, float | int]) -> None:
    dst["in_sat"] += src["in_sat"]
    dst["state_sat"] += src["state_sat"]
    dst["out_sat"] += src["out_sat"]
    dst["acc_ovf"] += src["acc_ovf"]
    dst["max_abs_acc"] = max(int(dst["max_abs_acc"]), int(src["max_abs_acc"]))
    dst["ref_sq"] += src["ref_sq"]
    dst["err_sq"] += src["err_sq"]
    dst["max_err"] = max(float(dst["max_err"]), float(src["max_err"]))


def quantize_bypass_fxp(
    x: np.ndarray, fx_cfg: FixedPointConfig
) -> tuple[np.ndarray, dict[str, float | int]]:
    """Quantize a bypassed channel to the FPGA input Q-format."""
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
    """Causal sample-by-sample fixed-point FIR using a zero-initialized shift register."""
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
    """Causal sample-by-sample fixed-point Direct-Form-I SOS IIR with extended state precision."""
    scale_x = float(1 << fx_cfg.x_frac)
    shift_in = fx_cfg.s_frac - fx_cfg.x_frac

    lo_x = -(1 << (fx_cfg.x_bits - 1))
    hi_x = (1 << (fx_cfg.x_bits - 1)) - 1
    lo_s = -(1 << (fx_cfg.s_bits - 1))
    hi_s = (1 << (fx_cfg.s_bits - 1)) - 1
    lo_a = -(1 << (fx_cfg.acc_bits - 1))
    hi_a = (1 << (fx_cfg.acc_bits - 1)) - 1

    sections = [[int(v) for v in sec] for sec in sos_q]
    # Per-biquad delay registers: [x1, x2, y1, y2] initialized to zero
    states = [[0, 0, 0, 0] for _ in sections]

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


def filter_dataframe(
    df: pd.DataFrame,
    bank: list[ChannelFilterSpec],
    filter_type: str,
    fx_cfg: FixedPointConfig,
) -> tuple[pd.DataFrame, dict[str, dict[str, float | int]]]:
    """Filter all IMU channels causally using the precomputed FPGA filter bank."""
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
            st["ref_sq"] = float(np.sum(y_ref**2))
            st["err_sq"] = float(np.sum(err**2))
            st["max_err"] = float(np.max(np.abs(err)))

        out[spec.col] = y
        ch_stats[spec.col] = st

    return out, ch_stats


def parse_cutoff_arg(value: str) -> float | None:
    """Parse a cutoff frequency CLI argument; 'none' or values <= 0 disable the cut."""
    if value.strip().lower() in {"none", "off", "-"}:
        return None
    freq = float(value)
    return None if freq <= 0.0 else freq


def format_sqnr(st: dict[str, float | int]) -> str:
    if st["ref_sq"] <= 0.0:
        return "n/a"
    sqnr = 10.0 * np.log10((float(st["ref_sq"]) + 1e-18) / (float(st["err_sq"]) + 1e-18))
    return f"{sqnr:5.1f} dB"


def print_fpga_report(
    bank: list[ChannelFilterSpec],
    fir_totals: dict[str, dict[str, float | int]],
    iir_totals: dict[str, dict[str, float | int]],
    fx_cfg: FixedPointConfig,
    nominal_fs: float,
) -> None:
    print(f"\nFPGA Filter Summary (nominal fs = {nominal_fs:.2f} Hz, mode = {fx_cfg.mode})")
    if fx_cfg.mode == "fxp":
        print(
            f"  Formats  : x={fx_cfg.x_q_label} | c={fx_cfg.c_q_label} | "
            f"state={fx_cfg.s_q_label} | acc={fx_cfg.acc_bits}b | "
            f"round={fx_cfg.rounding} | overflow={fx_cfg.overflow}"
        )

    for spec in bank:
        if spec.mode is None:
            print(f"  [{spec.col}] bypass (input quantized only in fxp mode)")
            continue
        fst = fir_totals[spec.col]
        ist = iir_totals[spec.col]
        f_acc_b = min_signed_bits(int(fst["max_abs_acc"]))
        i_acc_b = min_signed_bits(int(ist["max_abs_acc"]))
        print(
            f"  [{spec.col}] {spec.mode:<8} lf={spec.low_hz} hf={spec.high_hz}\n"
            f"       FIR: L1={spec.fir_l1:.3f} max|b|={spec.fir_max_coeff:.4f} "
            f"c_sat={spec.fir_coeff_sat} | SQNR={format_sqnr(fst)} "
            f"acc_used={f_acc_b}b ovf={fst['acc_ovf']} "
            f"sat(in/out)={fst['in_sat']}/{fst['out_sat']}\n"
            f"       IIR: sec={spec.iir_sections} max|c|={spec.iir_max_coeff:.4f} "
            f"c_sat={spec.iir_coeff_sat} max|p|={spec.iir_float_max_pole:.5f}->"
            f"{spec.iir_fxp_max_pole:.5f} stable={spec.iir_fxp_stable} | "
            f"SQNR={format_sqnr(ist)} acc_used={i_acc_b}b ovf={ist['acc_ovf']} "
            f"sat(in/st/out)={ist['in_sat']}/{ist['state_sat']}/{ist['out_sat']}"
        )
        if fx_cfg.mode == "fxp" and not spec.iir_fxp_stable:
            print(f"       [WARN] {spec.col}: quantized IIR is UNSTABLE (|p| >= 1.0)!")
        if fx_cfg.mode == "fxp" and (spec.fir_coeff_sat > 0 or spec.iir_coeff_sat > 0):
            print(f"       [WARN] {spec.col}: coefficient saturation detected; lower --c-frac or widen --c-bits.")


def main() -> None:
    parser = argparse.ArgumentParser(
        description=(
            "Mirror a gesture dataset into causal FPGA-representative FIR and IIR folders "
            "using per-channel high-pass (lf) and low-pass (hf) cutoffs."
        )
    )
    parser.add_argument("input_dir", type=Path, help="Input root folder (e.g., train)")
    parser.add_argument(
        "-o", "--output-dir",
        type=Path,
        default=None,
        help="Output root folder (default: <input_dir>_filtered)",
    )
    parser.add_argument(
        "--lf",
        nargs=len(FEATURE_COLS),
        type=parse_cutoff_arg,
        default=lf,
        metavar=("AX", "AY", "AZ", "WX", "WY", "WZ"),
        help="Per-channel high-pass cutoffs in Hz ('none' or 0 to disable)",
    )
    parser.add_argument(
        "--hf",
        nargs=len(FEATURE_COLS),
        type=parse_cutoff_arg,
        default=hf,
        metavar=("AX", "AY", "AZ", "WX", "WY", "WZ"),
        help="Per-channel low-pass cutoffs in Hz ('none' or 0 to disable)",
    )
    parser.add_argument(
        "--fir-taps",
        type=int,
        default=DEFAULT_FIR_TAPS,
        help=f"Odd number of FIR taps (default: {DEFAULT_FIR_TAPS})",
    )
    parser.add_argument(
        "--iir-order",
        type=int,
        default=DEFAULT_IIR_ORDER,
        help=f"Butterworth IIR filter order (default: {DEFAULT_IIR_ORDER})",
    )
    parser.add_argument(
        "--fs",
        type=float,
        default=None,
        help="Fixed nominal sampling rate [Hz] for FPGA coefficients (default: dataset median)",
    )
    parser.add_argument(
        "--resample",
        action="store_true",
        help="Resample each CSV onto a uniform 1/fs grid before causal streaming",
    )
    parser.add_argument(
        "--mode",
        choices=("fxp", "float"),
        default="fxp",
        help="Arithmetic mode: bit-accurate fixed-point or causal float64 (default: fxp)",
    )
    parser.add_argument("--x-bits", type=int, default=DEFAULT_X_BITS)
    parser.add_argument("--x-frac", type=int, default=DEFAULT_X_FRAC)
    parser.add_argument("--c-bits", type=int, default=DEFAULT_C_BITS)
    parser.add_argument("--c-frac", type=int, default=DEFAULT_C_FRAC)
    parser.add_argument("--s-bits", type=int, default=DEFAULT_S_BITS)
    parser.add_argument("--s-frac", type=int, default=DEFAULT_S_FRAC)
    parser.add_argument("--acc-bits", type=int, default=DEFAULT_ACC_BITS)
    parser.add_argument("--rounding", choices=("round", "trunc"), default="round")
    parser.add_argument("--overflow", choices=("saturate", "wrap"), default="saturate")
    args = parser.parse_args()

    if len(args.lf) != len(FEATURE_COLS) or len(args.hf) != len(FEATURE_COLS):
        raise ValueError(f"lf and hf must have length {len(FEATURE_COLS)}")
    if args.x_bits < 2 or not (0 <= args.x_frac < args.x_bits - 1):
        raise ValueError("Invalid signal Q-format (--x-bits / --x-frac)")
    if args.c_bits < 3 or not (0 <= args.c_frac < args.c_bits - 1):
        raise ValueError("Invalid coefficient Q-format (--c-bits / --c-frac)")
    if args.s_bits < 2 or not (0 <= args.s_frac < args.s_bits - 1):
        raise ValueError("Invalid state Q-format (--s-bits / --s-frac)")
    if args.acc_bits < 16:
        raise ValueError("--acc-bits must be >= 16")
    if args.fs is not None and args.fs <= 0.0:
        raise ValueError("--fs must be > 0")

    fx_cfg = FixedPointConfig(
        mode=args.mode,
        x_bits=args.x_bits,
        x_frac=args.x_frac,
        c_bits=args.c_bits,
        c_frac=args.c_frac,
        s_bits=args.s_bits,
        s_frac=args.s_frac,
        acc_bits=args.acc_bits,
        rounding=args.rounding,
        overflow=args.overflow,
    )

    in_dir = args.input_dir.resolve()
    if not in_dir.is_dir():
        raise FileNotFoundError(f"Input directory not found: '{in_dir}'")

    out_root = (
        args.output_dir.resolve()
        if args.output_dir is not None
        else in_dir.parent / f"{in_dir.name}_filtered"
    )
    fir_root = out_root / "FIR"
    iir_root = out_root / "IIR"

    csv_files = sorted(
        p for p in in_dir.rglob("*") if p.is_file() and p.suffix.lower() == ".csv"
    )
    if not csv_files:
        raise ValueError(f"No CSV files found under '{in_dir}'")

    loaded: list[tuple[Path, pd.DataFrame, float]] = []
    skipped = 0
    for csv_path in csv_files:
        rel_path = csv_path.relative_to(in_dir)
        try:
            df = load_imu_csv(csv_path)
            loaded.append((rel_path, df, estimate_fs(df[TIME_COL].to_numpy())))
        except ValueError as exc:
            print(f"[SKIP] {rel_path}: {exc}")
            skipped += 1

    if not loaded:
        raise ValueError("No valid CSV files available after loading.")

    nominal_fs = (
        float(args.fs)
        if args.fs is not None
        else float(np.median([file_fs for _, _, file_fs in loaded]))
    )
    # Build one fixed coefficient set shared across the entire dataset (as in FPGA ROM)
    bank = build_filter_bank(
        nominal_fs, args.lf, args.hf, args.fir_taps, args.iir_order, fx_cfg
    )

    fir_totals = {col: new_stats() for col in FEATURE_COLS}
    iir_totals = {col: new_stats() for col in FEATURE_COLS}
    processed = 0

    for rel_path, df, file_fs in loaded:
        if abs(file_fs - nominal_fs) / nominal_fs > 0.05:
            print(f"[WARN] {rel_path}: fs={file_fs:.2f} Hz deviates >5% from nominal {nominal_fs:.2f} Hz")

        df_in = resample_uniform(df, nominal_fs) if args.resample else df
        df_fir, fst = filter_dataframe(df_in, bank, "fir", fx_cfg)
        df_iir, ist = filter_dataframe(df_in, bank, "iir", fx_cfg)

        for col in FEATURE_COLS:
            merge_stats(fir_totals[col], fst[col])
            merge_stats(iir_totals[col], ist[col])

        save_imu_csv(fir_root / rel_path, df_fir)
        save_imu_csv(iir_root / rel_path, df_iir)
        processed += 1

    print(f"Done: {processed} file(s) filtered, {skipped} skipped.")
    print(f"  FIR -> {fir_root}")
    print(f"  IIR -> {iir_root}")
    print_fpga_report(bank, fir_totals, iir_totals, fx_cfg, nominal_fs)


if __name__ == "__main__":
    main()

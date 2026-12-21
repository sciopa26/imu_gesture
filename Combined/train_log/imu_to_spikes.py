#!/usr/bin/env python3

import argparse
from pathlib import Path
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt

EXPECTED_CLASSES = ["square", "circle", "inf", "straight_line", "none"]
CLASS_FOLDER_ALIASES = {
    "straight_line": ["straight_line", "tri", "line"],
    "none": ["none", "no_gesture", "idle"],
}

TIME_COL = "t"
FEATURE_COLS = ["ax", "ay", "az", "wx", "wy", "wz"]
SPIKE_CHANNEL_NAMES = [
    "ax+", "ax-", "ay+", "ay-", "az+", "az-",
    "wx+", "wx-", "wy+", "wy-", "wz+", "wz-",
]
SEQ_LEN = 64
DEFAULT_DELTA_THRESH = 0.35


def encode_delta_spikes(
    seq_6xT: np.ndarray,
    delta_thresh: np.ndarray | float = DEFAULT_DELTA_THRESH,
) -> np.ndarray:
    """
    Convert a standardized 6-axis IMU sequence (6, T) into 12 binary ON/OFF spike
    trains (12, T) in {0.0, 1.0} using temporal delta-modulation (send-on-delta).
    """
    c_in, t_len = seq_6xT.shape
    if np.ndim(delta_thresh) == 0:
        thresh = np.full(c_in, float(delta_thresh), dtype=np.float32)
    else:
        thresh = np.asarray(delta_thresh, dtype=np.float32).reshape(c_in)

    spikes = np.zeros((c_in * 2, t_len), dtype=np.float32)
    ref = seq_6xT[:, 0].copy()

    for t in range(1, t_len):
        diff = seq_6xT[:, t] - ref
        on_mask = diff >= thresh
        off_mask = diff <= -thresh

        spikes[0::2, t] = on_mask.astype(np.float32)
        spikes[1::2, t] = off_mask.astype(np.float32)

        ref = np.where(on_mask, ref + thresh, ref)
        ref = np.where(off_mask, ref - thresh, ref)

    return spikes


def batch_encode_delta_spikes(
    sequences_Nx6xT: np.ndarray,
    delta_thresh: np.ndarray | float = DEFAULT_DELTA_THRESH,
) -> np.ndarray:
    """Vectorized batch wrapper converting (N, 6, T) continuous arrays into (N, 12, T) spikes."""
    return np.stack(
        [encode_delta_spikes(seq, delta_thresh) for seq in sequences_Nx6xT],
        axis=0,
    )


def load_and_resample_csv(csv_path: Path, seq_len: int = SEQ_LEN) -> np.ndarray | None:
    """Read a phyphox CSV (t;ax;ay;az;wx;wy;wz) and linearly resample to (6, seq_len)."""
    df = pd.read_csv(csv_path, sep=";", decimal=".", comment="#").dropna(axis=1, how="all")
    if len(df) < 2 or not all(col in df.columns for col in FEATURE_COLS):
        return None

    raw = df[FEATURE_COLS].to_numpy(dtype=np.float32)
    u_orig = np.linspace(0.0, 1.0, len(raw))
    u_tgt = np.linspace(0.0, 1.0, seq_len)

    return np.stack(
        [np.interp(u_tgt, u_orig, raw[:, c]) for c in range(len(FEATURE_COLS))],
        axis=0,
    ).astype(np.float32)

def load_and_resample_csv(csv_path: Path, seq_len: int = SEQ_LEN) -> np.ndarray | None:
    """Read a phyphox CSV (t;ax;ay;az;wx;wy;wz) and linearly resample to (6, seq_len)."""
    df = pd.read_csv(csv_path, sep=";", decimal=".", comment="#").dropna(axis=1, how="all")
    df.columns = [c.strip() for c in df.columns]

    missing_cols = [col for col in FEATURE_COLS if col not in df.columns]
    if missing_cols:
        print(f"  [SKIP] {csv_path.name}: missing columns {missing_cols} (found: {list(df.columns)})")
        return None

    if len(df) < 2:
        print(f"  [SKIP] {csv_path.name}: fewer than 2 rows ({len(df)})")
        return None

    raw = df[FEATURE_COLS].to_numpy(dtype=np.float32)
    u_orig = np.linspace(0.0, 1.0, len(raw))
    u_tgt = np.linspace(0.0, 1.0, seq_len)

    return np.stack(
        [np.interp(u_tgt, u_orig, raw[:, c]) for c in range(len(FEATURE_COLS))],
        axis=0,
    ).astype(np.float32)

def plot_spike_raster(spikes_12xT: np.ndarray, title: str) -> None:
    """Plot a 12-channel ON/OFF binary spike raster diagram."""
    fig, ax = plt.subplots(figsize=(9, 4))
    ch_idx, t_idx = np.where(spikes_12xT > 0.5)
    colors = ["tab:blue" if c % 2 == 0 else "tab:orange" for c in ch_idx]

    ax.scatter(t_idx, ch_idx, c=colors, marker="|", s=90, linewidths=1.5)
    ax.set_yticks(range(len(SPIKE_CHANNEL_NAMES)))
    ax.set_yticklabels(SPIKE_CHANNEL_NAMES)
    ax.set_xlim(-1, spikes_12xT.shape[1])
    ax.set_ylim(-0.5, len(SPIKE_CHANNEL_NAMES) - 0.5)
    ax.invert_yaxis()
    ax.set_xlabel("Timestep (0..63)")
    ax.set_title(f"{title} | Mean firing rate: {spikes_12xT.mean() * 100:.1f}%")
    ax.grid(True, axis="x", linestyle="--", alpha=0.4)
    plt.tight_layout()
    plt.show()


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Convert raw 6-axis IMU CSV dataset into 12-channel ON/OFF binary spike trains."
    )
    parser.add_argument("data_dir", help="Root folder containing class subfolders")
    parser.add_argument("--thresh", type=float, default=DEFAULT_DELTA_THRESH, help="Delta-modulation threshold")
    parser.add_argument("--out-npz", default="spikes_dataset.npz", help="Output .npz path")
    parser.add_argument("--plot", action="store_true", help="Show one sample spike raster per class")
    args = parser.parse_args()

    root = Path(args.data_dir)
    X_raw, y_list = [], []

    for label_idx, cls_name in enumerate(EXPECTED_CLASSES):
        candidates = CLASS_FOLDER_ALIASES.get(cls_name, [cls_name])
        cls_dir = next((root / c for c in candidates if (root / c).is_dir()), None)
        if cls_dir is None:
            raise FileNotFoundError(f"Missing folder for class '{cls_name}' under '{root}'")

        for csv_path in sorted(cls_dir.glob("*.csv")):
            seq = load_and_resample_csv(csv_path, SEQ_LEN)
            if seq is not None:
                X_raw.append(seq)
                y_list.append(label_idx)

    X_raw_arr = np.stack(X_raw, axis=0)
    y_arr = np.array(y_list, dtype=np.int64)

    mean = X_raw_arr.mean(axis=(0, 2), keepdims=True)
    std = X_raw_arr.std(axis=(0, 2), keepdims=True) + 1e-8
    X_norm = (X_raw_arr - mean) / std
    X_spikes = batch_encode_delta_spikes(X_norm, delta_thresh=args.thresh)

    for label_idx, cls_name in enumerate(EXPECTED_CLASSES):
        cls_spikes = X_spikes[y_arr == label_idx]
        print(f"[{cls_name:<13}] Samples: {len(cls_spikes):3d} | Mean firing rate: {cls_spikes.mean() * 100:5.2f}%")
        if args.plot and len(cls_spikes) > 0:
            plot_spike_raster(cls_spikes[0], f"Spike Raster: {cls_name}")

    np.savez_compressed(
        args.out_npz,
        X_spikes=X_spikes.astype(np.uint8),
        y=y_arr,
        class_names=np.array(EXPECTED_CLASSES),
        norm_mean=mean,
        norm_std=std,
        delta_thresh=np.float32(args.thresh),
    )
    print(f"Saved binary spike dataset to '{args.out_npz}'.")


if __name__ == "__main__":
    main()
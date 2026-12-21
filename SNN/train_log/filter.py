#!/usr/bin/env python3

import argparse
from pathlib import Path

import numpy as np
import pandas as pd
from scipy.signal import butter, filtfilt, firwin, sosfiltfilt

TIME_COL = "t"
ACC_COLS = ["ax", "ay", "az"]
GYRO_COLS = ["wx", "wy", "wz"]
ALL_COLS = [TIME_COL] + ACC_COLS + GYRO_COLS

DEFAULT_CUTOFF_HZ = 5.0
DEFAULT_FIR_TAPS = 21
DEFAULT_IIR_ORDER = 4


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
        df[col] = df[col].astype(np.float64)

    if len(df) < 2:
        raise ValueError("Not enough samples")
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


def apply_fir_lowpass(sig: np.ndarray, fs: float, cutoff_hz: float, numtaps: int) -> np.ndarray:
    """Apply a zero-phase Hamming-windowed FIR low-pass filter to a 1D signal."""
    if cutoff_hz >= 0.5 * fs:
        raise ValueError(f"Cutoff {cutoff_hz} Hz >= Nyquist ({0.5 * fs:.2f} Hz)")
    taps = numtaps if numtaps % 2 == 1 else numtaps + 1
    b = firwin(taps, cutoff=cutoff_hz, fs=fs, pass_zero="lowpass", window="hamming")
    padlen = max(0, min(3 * len(b), len(sig) - 1))
    if padlen == 0:
        return sig.copy()
    # TODO: Replace filtfilt with causal lfilter if you want to test real-time delay
    return filtfilt(b, [1.0], sig, padlen=padlen)


def apply_iir_lowpass(sig: np.ndarray, fs: float, cutoff_hz: float, order: int) -> np.ndarray:
    """Apply a zero-phase Butterworth IIR low-pass filter (SOS form) to a 1D signal."""
    if cutoff_hz >= 0.5 * fs:
        raise ValueError(f"Cutoff {cutoff_hz} Hz >= Nyquist ({0.5 * fs:.2f} Hz)")
    sos = butter(order, Wn=cutoff_hz, btype="lowpass", fs=fs, output="sos")
    ntaps = 2 * sos.shape[0] + 1
    padlen = max(0, min(3 * ntaps, len(sig) - 1))
    if padlen == 0:
        return sig.copy()
    # TODO: Replace sosfiltfilt with sosfilt to evaluate causal streaming behavior
    return sosfiltfilt(sos, sig, padlen=padlen)


def filter_dataframe(
    df: pd.DataFrame,
    fs: float,
    cutoff_hz: float,
    filter_type: str,
    fir_taps: int,
    iir_order: int,
) -> pd.DataFrame:
    """Filter accelerometer channels (ax, ay, az) while leaving t and gyro untouched."""
    out = df.copy()
    for col in ACC_COLS:
        sig = df[col].to_numpy(dtype=np.float64)
        if filter_type == "fir":
            out[col] = apply_fir_lowpass(sig, fs, cutoff_hz, fir_taps)
        elif filter_type == "iir":
            out[col] = apply_iir_lowpass(sig, fs, cutoff_hz, iir_order)
        else:
            raise ValueError(f"Unsupported filter type: {filter_type}")
    return out


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Mirror a gesture dataset into FIR and IIR 5 Hz low-pass filtered folders (accelerometers only)."
    )
    parser.add_argument("input_dir", type=Path, help="Input root folder (e.g., train)")
    parser.add_argument(
        "-o", "--output-dir",
        type=Path,
        default=None,
        help="Output root folder (default: <input_dir>_filtered)",
    )
    parser.add_argument(
        "-c", "--cutoff",
        type=float,
        default=DEFAULT_CUTOFF_HZ,
        help=f"Low-pass cutoff frequency in Hz (default: {DEFAULT_CUTOFF_HZ})",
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
    args = parser.parse_args()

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

    processed = 0
    skipped = 0

    for csv_path in csv_files:
        rel_path = csv_path.relative_to(in_dir)
        try:
            df = load_imu_csv(csv_path)
            # TODO: Resample onto a uniform time grid before filtering if polling jitter is high
            fs = estimate_fs(df[TIME_COL].to_numpy())

            df_fir = filter_dataframe(df, fs, args.cutoff, "fir", args.fir_taps, args.iir_order)
            df_iir = filter_dataframe(df, fs, args.cutoff, "iir", args.fir_taps, args.iir_order)

            save_imu_csv(fir_root / rel_path, df_fir)
            save_imu_csv(iir_root / rel_path, df_iir)
            processed += 1
        except ValueError as exc:
            print(f"[SKIP] {rel_path}: {exc}")
            skipped += 1

    print(f"Done: {processed} file(s) filtered, {skipped} skipped.")
    print(f"  FIR -> {fir_root}")
    print(f"  IIR -> {iir_root}")


if __name__ == "__main__":
    main()
#!/usr/bin/env python3

import argparse
from pathlib import Path

import numpy as np
import pandas as pd
from scipy.signal import butter, filtfilt, firwin, sosfiltfilt

TIME_COL = "t"
ACC_COLS = ["ax", "ay", "az"]
GYRO_COLS = ["wx", "wy", "wz"]
FEATURE_COLS = ACC_COLS + GYRO_COLS
ALL_COLS = [TIME_COL] + FEATURE_COLS

# Per-channel cutoffs [Hz] ordered as [ax, ay, az, wx, wy, wz]
# lf = high-pass cutoff, hf = low-pass cutoff; None (or <= 0) disables the cut
lf: list[float | None] = [0.2, 0.2, 0.2, None, None, None]
hf: list[float | None] = [3.0, 3.0, 3.0, 5.0, 5.0, 5.0]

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


def apply_fir_filter(
    sig: np.ndarray,
    fs: float,
    low_hz: float | None,
    high_hz: float | None,
    numtaps: int,
) -> np.ndarray:
    """Apply a zero-phase Hamming-windowed FIR LP/HP/BP filter to a 1D signal."""
    mode, cutoff = resolve_filter_spec(low_hz, high_hz, fs)
    if mode is None:
        return sig.copy()
    taps = numtaps if numtaps % 2 == 1 else numtaps + 1
    b = firwin(taps, cutoff=cutoff, fs=fs, pass_zero=mode, window="hamming")
    padlen = max(0, min(3 * len(b), len(sig) - 1))
    if padlen == 0:
        return sig.copy()
    # TODO: Replace filtfilt with causal lfilter if you want to test real-time delay
    return filtfilt(b, [1.0], sig, padlen=padlen)


def apply_iir_filter(
    sig: np.ndarray,
    fs: float,
    low_hz: float | None,
    high_hz: float | None,
    order: int,
) -> np.ndarray:
    """Apply a zero-phase Butterworth IIR LP/HP/BP filter (SOS form) to a 1D signal."""
    mode, cutoff = resolve_filter_spec(low_hz, high_hz, fs)
    if mode is None:
        return sig.copy()
    sos = butter(order, Wn=cutoff, btype=mode, fs=fs, output="sos")
    ntaps = 2 * sos.shape[0] + 1
    padlen = max(0, min(3 * ntaps, len(sig) - 1))
    if padlen == 0:
        return sig.copy()
    # TODO: Replace sosfiltfilt with sosfilt to evaluate causal streaming behavior
    return sosfiltfilt(sos, sig, padlen=padlen)


def filter_dataframe(
    df: pd.DataFrame,
    fs: float,
    low_cutoffs: list[float | None],
    high_cutoffs: list[float | None],
    filter_type: str,
    fir_taps: int,
    iir_order: int,
) -> pd.DataFrame:
    """Filter each IMU channel using its corresponding lf/hf cutoff frequencies."""
    if len(low_cutoffs) != len(FEATURE_COLS) or len(high_cutoffs) != len(FEATURE_COLS):
        raise ValueError(f"lf and hf must have length {len(FEATURE_COLS)}")

    out = df.copy()
    for col, low_hz, high_hz in zip(FEATURE_COLS, low_cutoffs, high_cutoffs):
        sig = df[col].to_numpy(dtype=np.float64)
        if filter_type == "fir":
            out[col] = apply_fir_filter(sig, fs, low_hz, high_hz, fir_taps)
        elif filter_type == "iir":
            out[col] = apply_iir_filter(sig, fs, low_hz, high_hz, iir_order)
        else:
            raise ValueError(f"Unsupported filter type: {filter_type}")
    return out


def parse_cutoff_arg(value: str) -> float | None:
    """Parse a cutoff frequency CLI argument; 'none' or values <= 0 disable the cut."""
    if value.strip().lower() in {"none", "off", "-"}:
        return None
    freq = float(value)
    return None if freq <= 0.0 else freq


def main() -> None:
    parser = argparse.ArgumentParser(
        description=(
            "Mirror a gesture dataset into FIR and IIR filtered folders using "
            "per-channel high-pass (lf) and low-pass (hf) cutoffs."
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
        help="Per-channel high-pass cutoffs in Hz (use 'none' or 0 to disable)",
    )
    parser.add_argument(
        "--hf",
        nargs=len(FEATURE_COLS),
        type=parse_cutoff_arg,
        default=hf,
        metavar=("AX", "AY", "AZ", "WX", "WY", "WZ"),
        help="Per-channel low-pass cutoffs in Hz (use 'none' or 0 to disable)",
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

    if len(args.lf) != len(FEATURE_COLS) or len(args.hf) != len(FEATURE_COLS):
        raise ValueError(
            f"lf and hf must contain exactly {len(FEATURE_COLS)} entries "
            f"({', '.join(FEATURE_COLS)})"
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

    processed = 0
    skipped = 0

    for csv_path in csv_files:
        rel_path = csv_path.relative_to(in_dir)
        try:
            df = load_imu_csv(csv_path)
            # TODO: Resample onto a uniform time grid before filtering if polling jitter is high
            fs = estimate_fs(df[TIME_COL].to_numpy())

            df_fir = filter_dataframe(
                df, fs, args.lf, args.hf, "fir", args.fir_taps, args.iir_order
            )
            df_iir = filter_dataframe(
                df, fs, args.lf, args.hf, "iir", args.fir_taps, args.iir_order
            )

            save_imu_csv(fir_root / rel_path, df_fir)
            save_imu_csv(iir_root / rel_path, df_iir)
            processed += 1
        except ValueError as exc:
            print(f"[SKIP] {rel_path}: {exc}")
            skipped += 1

    print(f"Done: {processed} file(s) filtered, {skipped} skipped.")
    print(f"  lf (HP): {args.lf}")
    print(f"  hf (LP): {args.hf}")
    print(f"  FIR -> {fir_root}")
    print(f"  IIR -> {iir_root}")


if __name__ == "__main__":
    main()
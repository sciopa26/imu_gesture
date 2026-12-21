#!/usr/bin/env python3

import argparse
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
import pandas as pd

TIME_COL = "t"
FEATURE_COLS = ["ax", "ay", "az", "wx", "wy", "wz"]


def load_imu_csv(csv_path: Path) -> pd.DataFrame:
    """Load a phyphox CSV (t;ax;ay;az;wx;wy;wz) handling dot or comma decimals."""
    df = pd.read_csv(csv_path, sep=";", comment="#")
    df = df.dropna(axis=1, how="all")
    df.columns = [c.strip() for c in df.columns]

    if "time" in df.columns and TIME_COL not in df.columns:
        df = df.rename(columns={"time": TIME_COL})

    required = [TIME_COL] + FEATURE_COLS
    missing = [c for c in required if c not in df.columns]
    if missing:
        raise ValueError(f"Missing columns {missing} in '{csv_path}'")

    df = df[required].copy()
    for col in required:
        if df[col].dtype == object:
            df[col] = df[col].str.replace(",", ".", regex=False)
        df[col] = df[col].astype(np.float64)

    if len(df) < 2:
        raise ValueError(f"Not enough samples in '{csv_path}'")
    return df


def compute_channel_fft(
    df: pd.DataFrame,
) -> tuple[np.ndarray, dict[str, np.ndarray], float]:
    """Compute single-sided FFT amplitude spectra for all 6 IMU channels."""
    t = df[TIME_COL].to_numpy()
    dt = float(np.median(np.diff(t)))
    if dt <= 0.0:
        raise ValueError("Timestamps must be strictly increasing.")

    # TODO: Resample onto a uniform time grid before FFT if phyphox polling introduces jitter,
    #       and apply a window (e.g., np.hanning(n)) to reduce spectral leakage.
    n = len(t)
    freqs = np.fft.rfftfreq(n, d=dt)
    spectra: dict[str, np.ndarray] = {}

    for col in FEATURE_COLS:
        sig = df[col].to_numpy()
        sig = sig - np.mean(sig)  # Remove DC offset
        mag = np.abs(np.fft.rfft(sig)) * (2.0 / n)
        if n % 2 == 0:
            mag[-1] *= 0.5
        spectra[col] = mag

    return freqs, spectra, 1.0 / dt


def plot_spectra(
    freqs: np.ndarray, spectra: dict[str, np.ndarray], title: str
) -> None:
    """Plot the FFT amplitude spectra of the 6 channels in a 2x3 grid."""
    fig, axes = plt.subplots(2, 3, figsize=(12, 6), sharex=True)
    fig.suptitle(title, fontsize=12)

    for ax, col in zip(axes.flat, FEATURE_COLS):
        ax.plot(freqs, spectra[col], lw=1.5)
        ax.set_title(col)
        ax.set_xlabel("Frequency [Hz]")
        ax.set_ylabel("Amplitude")
        # Show x-axis ticks on all subplots while keeping sharex=True for synced zoom
        ax.tick_params(axis="x", labelbottom=True)
        ax.minorticks_on()
        ax.grid(True, which="major", linestyle="--", alpha=0.6)
        ax.grid(True, which="minor", linestyle=":", alpha=0.3)

    plt.tight_layout()
    plt.show()


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Compute and plot the FFT of the 6 IMU channels from a CSV file."
    )
    parser.add_argument("csv_path", type=Path, help="Path to the IMU CSV file")
    args = parser.parse_args()

    df = load_imu_csv(args.csv_path)
    freqs, spectra, fs = compute_channel_fft(df)

    print(f"File: {args.csv_path.name} | samples={len(df)} | fs≈{fs:.2f} Hz")
    for col in FEATURE_COLS:
        mag = spectra[col]
        if len(mag) > 1:
            peak_idx = int(np.argmax(mag[1:])) + 1
            print(f"  {col}: peak={freqs[peak_idx]:6.2f} Hz (amp={mag[peak_idx]:.3f})")

    # TODO: Optionally export freqs and spectra to CSV or compare multiple gesture classes
    plot_spectra(freqs, spectra, f"FFT - {args.csv_path.name} (fs≈{fs:.1f} Hz)")


if __name__ == "__main__":
    main()
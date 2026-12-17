import argparse
import os
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from scipy.ndimage import binary_opening, binary_closing
from scipy.integrate import cumulative_trapezoid
from scipy.signal import detrend


def process_imu_circles(
    csv_path: str,
    output_dir: str = "segments",
    acc_thresh: float = 0.8,
    gyro_thresh: float = 0.5,
    min_trigger_delay: float = 0.15,
    min_duration: float = 0.5,
    gap_tolerance: float = 0.2,
):
    # Load Physics Toolbox CSV skipping '#' metadata comments
    df = pd.read_csv(csv_path, sep=";", decimal=",", comment="#")
    df = df.dropna(axis=1, how="all")
    os.makedirs(output_dir, exist_ok=True)

    # Compute L2 norms of linear acceleration and angular velocity
    a_norm = np.linalg.norm(df[["ax", "ay", "az"]].to_numpy(), axis=1)
    w_norm = np.linalg.norm(df[["wx", "wy", "wz"]].to_numpy(), axis=1)

    # Detect active motion samples
    active = (a_norm > acc_thresh) | (w_norm > gyro_thresh)

    # Estimate sampling period
    dt = np.median(np.diff(df["time"]))

    # Discard short noise spikes below min_trigger_delay before bridging gaps
    trigger_samples = max(1, int(min_trigger_delay / dt))
    active = binary_opening(active, structure=np.ones(trigger_samples))

    # Bridge brief pauses inside a single valid gesture
    gap_samples = max(1, int(gap_tolerance / dt))
    active = binary_closing(active, structure=np.ones(gap_samples))

    # Extract start and end indices of contiguous active intervals
    padded = np.pad(active.astype(int), (1, 1), constant_values=0)
    diffs = np.diff(padded)
    starts = np.where(diffs == 1)[0]
    ends = np.where(diffs == -1)[0]

    segments = []
    for s, e in zip(starts, ends):
        duration = df["time"].iloc[e - 1] - df["time"].iloc[s]
        if duration >= min_duration:
            seg_df = df.iloc[s:e].copy()
            segments.append(seg_df)

            # Export each realization preserving the original CSV formatting
            out_file = os.path.join(output_dir, f"circle_{len(segments):02d}.csv")
            seg_df.to_csv(out_file, sep=";", decimal=",", index=False)

    print(f"Extracted {len(segments)} segments into '{output_dir}/'.")
    if not segments:
        return

    # Plot 3D integrated trajectories in a subplot grid
    n = len(segments)
    cols = min(3, n)
    rows = int(np.ceil(n / cols))
    fig = plt.figure(figsize=(5 * cols, 4 * rows))

    for idx, seg in enumerate(segments):
        t = seg["time"].to_numpy()
        acc = seg[["ax", "ay", "az"]].to_numpy()

        # Remove mean bias and double-integrate with linear velocity detrending
        acc_unbiased = acc - np.mean(acc, axis=0)
        vel = cumulative_trapezoid(acc_unbiased, t, axis=0, initial=0.0)
        vel_clean = detrend(vel, axis=0, type="linear")
        pos = cumulative_trapezoid(vel_clean, t, axis=0, initial=0.0)

        ax = fig.add_subplot(rows, cols, idx + 1, projection="3d")
        ax.plot(pos[:, 0], pos[:, 1], pos[:, 2], lw=2)
        ax.scatter(pos[0, 0], pos[0, 1], pos[0, 2], color="green", s=30, label="Start")
        ax.set_title(f"Circle {idx + 1} ({t[-1] - t[0]:.2f} s)")
        ax.set_xlabel("X [m]")
        ax.set_ylabel("Y [m]")
        ax.set_zlabel("Z [m]")

    plt.tight_layout()
    plt.show()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Segment IMU gestures from CSV.")
    parser.add_argument("csv_path", help="Path to input CSV file")
    parser.add_argument(
        "-o", "--output-dir", default="segments", help="Directory for output CSV segments"
    )
    parser.add_argument(
        "-d",
        "--trigger-delay",
        type=float,
        default=0.15,
        help="Minimum continuous time [s] above threshold to trigger detection",
    )
    parser.add_argument(
        "--min-duration",
        type=float,
        default=0.5,
        help="Minimum total duration [s] of a valid gesture",
    )
    args = parser.parse_args()

    process_imu_circles(
        args.csv_path,
        output_dir=args.output_dir,
        min_trigger_delay=args.trigger_delay,
        min_duration=args.min_duration,
    )
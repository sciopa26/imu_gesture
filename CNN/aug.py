import argparse
from pathlib import Path
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from matplotlib.widgets import Button
from scipy.spatial.transform import Rotation
from scipy.integrate import cumulative_trapezoid
from scipy.signal import detrend

# ==========================================
# DATA AUGMENTATION & VISUALIZATION PARAMETERS
# ==========================================
AUGMENTATIONS_PER_FILE = 10   # Synthetic variations generated per input CSV
INCLUDE_ORIGINAL = True       # Also copy original files into the output folder
RANDOM_SEED = 42
BATCH_SIZE = 30               # Number of random trajectories shown per page

# 1. Jittering (sensor thermal noise)
ENABLE_JITTER = True
ACC_NOISE_STD = 0.05          # [m/s^2]
GYRO_NOISE_STD = 0.02         # [rad/s]

# 2. Amplitude Scaling (gesture size variation)
ENABLE_SCALING = True
SCALE_RANGE = (0.85, 1.15)    # Multiplicative factor range

# 3. 3D Rotation (hand grip / tilt variation)
ENABLE_ROTATION = True
MAX_ROTATION_DEG = 12.0       # Max random rotation angle per axis [degrees]

# 4. Non-linear Time Warping (execution rhythm variation)
ENABLE_TIME_WARP = True
TIME_WARP_STRENGTH = 0.25     # Must be < 1.0 to preserve monotonicity
# ==========================================

GRAVITY_COLS = ["gFx", "gFy", "gFz"]
ACC_COLS = ["ax", "ay", "az"]
GYRO_COLS = ["wx", "wy", "wz"]


def augment_dataframe(df: pd.DataFrame, rng: np.random.Generator) -> pd.DataFrame:
    aug = df.copy()
    n = len(aug)

    # 1. Non-linear time warping across all sensor channels
    if ENABLE_TIME_WARP and n > 3:
        u = np.linspace(0.0, 1.0, n)
        k = rng.choice([1, 2])
        phase = rng.uniform(0.0, 2.0 * np.pi)
        amp = rng.uniform(0.05, TIME_WARP_STRENGTH) / (2.0 * np.pi * k)
        u_warped = u + amp * (np.sin(2.0 * np.pi * k * u + phase) - np.sin(phase))

        sensor_cols = [c for c in aug.columns if c != "time"]
        for col in sensor_cols:
            aug[col] = np.interp(u_warped, u, aug[col].to_numpy())

    # 2. Coherent 3D rotation applied to gravity, linear acceleration, and gyro
    if ENABLE_ROTATION:
        angles = rng.uniform(-MAX_ROTATION_DEG, MAX_ROTATION_DEG, size=3)
        rot_mat = Rotation.from_euler("xyz", angles, degrees=True).as_matrix()
        for cols in (GRAVITY_COLS, ACC_COLS, GYRO_COLS):
            if all(c in aug.columns for c in cols):
                aug[cols] = aug[cols].to_numpy() @ rot_mat.T

    # 3. Amplitude scaling (only dynamic signals, keeping gravity magnitude intact)
    if ENABLE_SCALING:
        scale = rng.uniform(*SCALE_RANGE)
        for cols in (ACC_COLS, GYRO_COLS):
            if all(c in aug.columns for c in cols):
                aug[cols] = aug[cols].to_numpy() * scale

    # 4. Additive Gaussian jitter
    if ENABLE_JITTER:
        if all(c in aug.columns for c in ACC_COLS):
            aug[ACC_COLS] += rng.normal(0.0, ACC_NOISE_STD, size=(n, 3))
        if all(c in aug.columns for c in GYRO_COLS):
            aug[GYRO_COLS] += rng.normal(0.0, GYRO_NOISE_STD, size=(n, 3))

    return aug


def compute_3d_trajectory(df: pd.DataFrame) -> np.ndarray:
    t = df["time"].to_numpy()
    acc = df[ACC_COLS].to_numpy()
    acc_unbiased = acc - np.mean(acc, axis=0)
    vel = cumulative_trapezoid(acc_unbiased, t, axis=0, initial=0.0)
    vel_clean = detrend(vel, axis=0, type="linear")
    return cumulative_trapezoid(vel_clean, t, axis=0, initial=0.0)


def visualize_paginated_trajectories(file_paths: list[Path], rng: np.random.Generator):
    if not file_paths:
        return

    shuffled_files = list(rng.permutation(file_paths))
    total = len(shuffled_files)
    cols = 6
    rows = int(np.ceil(BATCH_SIZE / cols))

    fig = plt.figure(figsize=(16, 9.5))
    plt.subplots_adjust(left=0.03, right=0.97, top=0.92, bottom=0.10, wspace=0.15, hspace=0.28)

    state = {"idx": 0, "axes": []}

    # Create bottom navigation button
    btn_ax = fig.add_axes([0.42, 0.02, 0.16, 0.045])
    next_btn = Button(btn_ax, f"Prossimi {BATCH_SIZE} →")

    def render_next_batch(_event=None):
        start = state["idx"]
        if start >= total:
            return

        # Clear previous subplot axes
        for ax in state["axes"]:
            fig.delaxes(ax)
        state["axes"].clear()

        end = min(start + BATCH_SIZE, total)
        batch = shuffled_files[start:end]
        fig.suptitle(f"Traiettorie 3D casuali: {start + 1}–{end} di {total}", fontsize=13)

        for i, path in enumerate(batch):
            df = pd.read_csv(path, sep=";", decimal=",")
            pos = compute_3d_trajectory(df)

            ax = fig.add_subplot(rows, cols, i + 1, projection="3d")
            ax.plot(pos[:, 0], pos[:, 1], pos[:, 2], lw=1.6)
            ax.scatter(pos[0, 0], pos[0, 1], pos[0, 2], color="green", s=20)
            ax.set_title(path.name, fontsize=8, pad=2)
            ax.set_xticklabels([])
            ax.set_yticklabels([])
            ax.set_zticklabels([])
            state["axes"].append(ax)

        state["idx"] = end
        if state["idx"] >= total:
            next_btn.label.set_text("Tutti i dati mostrati")
            next_btn.set_active(False)
            next_btn.color = "0.85"

        fig.canvas.draw_idle()

    next_btn.on_clicked(render_next_batch)
    render_next_batch()
    plt.show()


def augment_dataset(input_dir: str):
    in_path = Path(input_dir)
    if not in_path.is_dir():
        raise FileNotFoundError(f"Input directory not found: {in_path}")

    out_path = in_path.parent / f"{in_path.name}_augmented"
    out_path.mkdir(parents=True, exist_ok=True)

    csv_files = sorted(in_path.glob("*.csv"))
    rng = np.random.default_rng(RANDOM_SEED)
    generated_files = []
    counter = 1

    for file_path in csv_files:
        df = pd.read_csv(file_path, sep=";", decimal=",", comment="#")
        df = df.dropna(axis=1, how="all")

        if INCLUDE_ORIGINAL:
            dest = out_path / f"{counter:04d}.csv"
            df.to_csv(dest, sep=";", decimal=",", index=False)
            generated_files.append(dest)
            counter += 1

        for _ in range(AUGMENTATIONS_PER_FILE):
            aug_df = augment_dataframe(df, rng)
            dest = out_path / f"{counter:04d}.csv"
            aug_df.to_csv(dest, sep=";", decimal=",", index=False)
            generated_files.append(dest)
            counter += 1

    print(f"Generated {len(generated_files)} files in '{out_path}'.")
    visualize_paginated_trajectories(generated_files, rng)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Augment and inspect IMU CSV dataset.")
    parser.add_argument("input_dir", help="Path to the input folder containing CSV files")
    args = parser.parse_args()

    augment_dataset(args.input_dir)
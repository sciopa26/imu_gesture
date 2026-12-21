import argparse
from pathlib import Path
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from scipy.integrate import cumulative_trapezoid
from scipy.signal import detrend
from scipy.spatial.transform import Rotation
import torch
import torch.nn as nn
from torch.utils.data import TensorDataset, DataLoader

# ==========================================
# 1. PREPROCESSING & EDGE TRIMMING PARAMETERS
# ==========================================
TRIM_IDLE_EDGES = False          # Trim stationary lead-in/lead-out samples (skipped for 'none')
ACC_THRESH = 0.8                # [m/s^2] linear acceleration threshold
GYRO_THRESH = 0.5               # [rad/s] angular velocity threshold
EDGE_MARGIN_SAMPLES = 2         # Extra context samples kept before/after active motion
MIN_DURATION = 0.3              # [s] minimum valid gesture duration

# ==========================================
# 2. DATA AUGMENTATION PARAMETERS
# ==========================================
AUGMENTATIONS_PER_SEGMENT = 40  # Synthetic variations generated per training gesture
INCLUDE_ORIGINAL = True         # Keep unaugmented gestures in training set
AUGMENT_EVAL_SET = False        # Keep evaluation set strictly on unseen real gestures

ENABLE_JITTER = True
ACC_NOISE_STD = 0.2             # [m/s^2]
GYRO_NOISE_STD = 0.1           # [rad/s]

ENABLE_SCALING = True
SCALE_RANGE = (0.8, 1.5)

ENABLE_ROTATION = True
MAX_ROTATION_DEG = 12.0         # [degrees]

ENABLE_TIME_WARP = True
TIME_WARP_STRENGTH = 0.25       # Must be < 1.0 to preserve monotonicity

# ==========================================
# 3. CNN-1D & TRAINING PARAMETERS
# ==========================================
EXPECTED_CLASSES = ["square", "circle", "inf", "straight_line", "none"]
CLASS_FOLDER_ALIASES = {
    "straight_line": ["straight_line", "tri", "line"],
    "none": ["none", "no_gesture", "idle"],
}

SEQ_LEN = 64
TIME_COL = "t"
FEATURE_COLS = ["ax", "ay", "az", "wx", "wy", "wz"]
ACC_COLS = ["ax", "ay", "az"]
GYRO_COLS = ["wx", "wy", "wz"]

TRAIN_RATIO = 0.70
RANDOM_SEED = 42

CONV_BLOCKS = [
    {"filters": 16, "kernel_size": 5, "pool_size": 2},
    {"filters": 32, "kernel_size": 3, "pool_size": 2},
    {"filters": 64, "kernel_size": 3, "pool_size": 1},
]
USE_BATCH_NORM = True
USE_GLOBAL_AVG_POOL = True
DENSE_UNITS = 32
DROPOUT_RATE = 0.3

DEFAULT_EPOCHS = 20
BATCH_SIZE = 32
LEARNING_RATE = 1e-3
WEIGHT_OUTPUT_PATH = "weight"
WORK_DIR = Path("processed_dataset")


# ==========================================
# CSV LOADING & VISUALIZATION MODULE
# ==========================================
def load_gesture_csv(csv_path: Path, is_idle_class: bool = False) -> pd.DataFrame | None:
    """Load a single pre-segmented phyphox CSV (t;ax;ay;az;wx;wy;wz with dot decimals)."""
    df = pd.read_csv(csv_path, sep=";", decimal=".", comment="#")
    df = df.dropna(axis=1, how="all")
    df.columns = [c.strip() for c in df.columns]

    if "time" in df.columns and TIME_COL not in df.columns:
        df = df.rename(columns={"time": TIME_COL})

    required_cols = [TIME_COL] + FEATURE_COLS
    if len(df) < 2 or not all(col in df.columns for col in required_cols):
        return None

    df = df[required_cols].astype(np.float64)

    # Preserve stationary recordings intact for the 'none' class
    if TRIM_IDLE_EDGES and not is_idle_class:
        a_norm = np.linalg.norm(df[ACC_COLS].to_numpy(), axis=1)
        w_norm = np.linalg.norm(df[GYRO_COLS].to_numpy(), axis=1)
        active_idx = np.where((a_norm > ACC_THRESH) | (w_norm > GYRO_THRESH))[0]
        if len(active_idx) >= 2:
            start_idx = max(0, int(active_idx[0]) - EDGE_MARGIN_SAMPLES)
            end_idx = min(len(df), int(active_idx[-1]) + EDGE_MARGIN_SAMPLES + 1)
            df = df.iloc[start_idx:end_idx].reset_index(drop=True)

    if len(df) < 2:
        return None

    duration = float(df[TIME_COL].iloc[-1] - df[TIME_COL].iloc[0])
    if duration < MIN_DURATION:
        return None

    return df


def plot_segmented_trajectories(segments: list[pd.DataFrame], class_name: str):
    """Plot 3D double-integrated trajectories for all realizations of a class."""
    if not segments:
        return

    n = len(segments)
    cols = min(3, n)
    rows = int(np.ceil(n / cols))
    fig = plt.figure(figsize=(5 * cols, 4 * rows))
    fig.suptitle(f"Traiettorie acquisite: {class_name} ({n} realizzazioni)", fontsize=13)

    for idx, seg in enumerate(segments):
        t = seg[TIME_COL].to_numpy()
        acc = seg[ACC_COLS].to_numpy()

        # Remove mean bias and double-integrate with linear velocity detrending
        acc_unbiased = acc - np.mean(acc, axis=0)
        vel = cumulative_trapezoid(acc_unbiased, t, axis=0, initial=0.0)
        vel_clean = detrend(vel, axis=0, type="linear")
        pos = cumulative_trapezoid(vel_clean, t, axis=0, initial=0.0)

        ax = fig.add_subplot(rows, cols, idx + 1, projection="3d")
        ax.plot(pos[:, 0], pos[:, 1], pos[:, 2], lw=2)
        ax.scatter(pos[0, 0], pos[0, 1], pos[0, 2], color="green", s=30, label="Start")
        ax.set_title(f"{class_name} {idx + 1} ({t[-1] - t[0]:.2f} s)")
        ax.set_xlabel("X [m]")
        ax.set_ylabel("Y [m]")
        ax.set_zlabel("Z [m]")

    plt.tight_layout()
    plt.show()


# ==========================================
# AUGMENTATION MODULE
# ==========================================
def augment_dataframe(df: pd.DataFrame, rng: np.random.Generator, is_idle_class: bool = False) -> pd.DataFrame:
    """Apply time-warping, 3D rotation, scaling, and Gaussian jitter to an IMU segment."""
    aug = df.copy()
    n = len(aug)

    if ENABLE_TIME_WARP and n > 3:
        u = np.linspace(0.0, 1.0, n)
        k = rng.choice([1, 2])
        phase = rng.uniform(0.0, 2.0 * np.pi)
        amp = rng.uniform(0.05, TIME_WARP_STRENGTH) / (2.0 * np.pi * k)
        u_warped = u + amp * (np.sin(2.0 * np.pi * k * u + phase) - np.sin(phase))

        for col in FEATURE_COLS:
            aug[col] = np.interp(u_warped, u, aug[col].to_numpy())

    if ENABLE_ROTATION:
        angles = rng.uniform(-MAX_ROTATION_DEG, MAX_ROTATION_DEG, size=3)
        rot_mat = Rotation.from_euler("xyz", angles, degrees=True).as_matrix()
        for cols in (ACC_COLS, GYRO_COLS):
            aug[cols] = aug[cols].to_numpy() @ rot_mat.T

    # Keep idle amplitude bounded <= 1.0 so 'none' never mimics active gestures
    if ENABLE_SCALING:
        scale = rng.uniform(0.5, 1.0) if is_idle_class else rng.uniform(*SCALE_RANGE)
        for cols in (ACC_COLS, GYRO_COLS):
            aug[cols] = aug[cols].to_numpy() * scale

    if ENABLE_JITTER:
        noise_factor = 0.5 if is_idle_class else 1.0
        aug[ACC_COLS] += rng.normal(0.0, ACC_NOISE_STD * noise_factor, size=(n, 3))
        aug[GYRO_COLS] += rng.normal(0.0, GYRO_NOISE_STD * noise_factor, size=(n, 3))

    return aug


def dataframe_to_tensor(df: pd.DataFrame, seq_len: int) -> np.ndarray | None:
    """Resample an IMU DataFrame to shape (channels, seq_len)."""
    if len(df) < 2 or not all(col in df.columns for col in FEATURE_COLS):
        return None

    raw = df[FEATURE_COLS].to_numpy(dtype=np.float32)
    u_orig = np.linspace(0.0, 1.0, len(raw))
    u_target = np.linspace(0.0, 1.0, seq_len)

    resampled = np.stack(
        [np.interp(u_target, u_orig, raw[:, c]) for c in range(raw.shape[1])],
        axis=0,
    )
    return resampled.astype(np.float32)


# ==========================================
# MODEL & TRAINING MODULE
# ==========================================
class FlexibleCNN1D(nn.Module):
    def __init__(self, in_channels: int, seq_len: int, num_classes: int):
        super().__init__()
        layers = []
        current_channels = in_channels

        for block in CONV_BLOCKS:
            out_ch = block["filters"]
            k_size = block["kernel_size"]
            pool = block.get("pool_size", 1)

            layers.append(
                nn.Conv1d(current_channels, out_ch, kernel_size=k_size, padding=k_size // 2)
            )
            if USE_BATCH_NORM:
                layers.append(nn.BatchNorm1d(out_ch))
            layers.append(nn.ReLU())

            if pool > 1:
                layers.append(nn.MaxPool1d(kernel_size=pool))

            current_channels = out_ch

        if USE_GLOBAL_AVG_POOL:
            layers.append(nn.AdaptiveAvgPool1d(1))

        self.features = nn.Sequential(*layers)

        with torch.no_grad():
            dummy = torch.zeros(1, in_channels, seq_len)
            flat_dim = self.features(dummy).view(1, -1).shape[1]

        head = [nn.Flatten(), nn.Dropout(DROPOUT_RATE)]
        if DENSE_UNITS > 0:
            head.extend([
                nn.Linear(flat_dim, DENSE_UNITS),
                nn.ReLU(),
                nn.Dropout(DROPOUT_RATE),
                nn.Linear(DENSE_UNITS, num_classes),
            ])
        else:
            head.append(nn.Linear(flat_dim, num_classes))

        self.classifier = nn.Sequential(*head)

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        return self.classifier(self.features(x))


def list_csv_files(folder: Path) -> list[Path]:
    return sorted(p for p in folder.iterdir() if p.is_file() and p.suffix.lower() == ".csv")


def resolve_class_csv_files(raw_paths: list[str]) -> dict[str, list[Path]]:
    """Resolve root dataset folder or class folders into {class_name: [csv_paths]}."""
    paths = [Path(p) for p in raw_paths]
    resolved: dict[str, list[Path]] = {}

    alias_to_canonical = {}
    for canonical in EXPECTED_CLASSES:
        for alias in CLASS_FOLDER_ALIASES.get(canonical, [canonical]):
            alias_to_canonical[alias.lower()] = canonical

    if len(paths) == 1 and paths[0].is_dir():
        root_dir = paths[0]
        for cls in EXPECTED_CLASSES:
            candidates = CLASS_FOLDER_ALIASES.get(cls, [cls])
            cls_dir = next((root_dir / c for c in candidates if (root_dir / c).is_dir()), None)
            if cls_dir is None:
                raise FileNotFoundError(f"Missing class directory for '{cls}' under '{root_dir}'")
            resolved[cls] = list_csv_files(cls_dir)
    else:
        for p in paths:
            if not p.is_dir():
                raise FileNotFoundError(f"Class directory not found: {p}")
            canonical = alias_to_canonical.get(p.name.lower())
            if canonical is None:
                raise ValueError(f"Unexpected folder '{p.name}'. Expected one of {EXPECTED_CLASSES}.")
            resolved[canonical] = list_csv_files(p)

    missing = [cls for cls in EXPECTED_CLASSES if cls not in resolved]
    if missing:
        raise FileNotFoundError(f"Missing directories for classes: {missing}")

    for cls in EXPECTED_CLASSES:
        if len(resolved[cls]) < 2:
            raise FileNotFoundError(f"Expected at least 2 CSV files in '{cls}', found {len(resolved[cls])}.")

    return {cls: resolved[cls] for cls in EXPECTED_CLASSES}


def build_datasets(class_files: dict[str, list[Path]], rng: np.random.Generator, save_intermediates: bool = True):
    """Load pre-segmented CSVs, visualize 3D trajectories, split 70/30, augment training split, and standardize."""
    X_train_list, y_train_list = [], []
    X_eval_list, y_eval_list = [], []
    class_names = list(class_files.keys())

    for label_idx, (cls_name, csv_list) in enumerate(class_files.items()):
        is_idle = (cls_name == "none")
        segments = []
        for csv_path in csv_list:
            seg = load_gesture_csv(csv_path, is_idle_class=is_idle)
            if seg is not None:
                segments.append(seg)
            else:
                print(f"  [!] Skipped invalid or too short file: {csv_path}")

        if len(segments) < 2:
            raise ValueError(
                f"Class '{cls_name}' yielded only {len(segments)} valid gesture(s). "
                f"Check ACC_THRESH / GYRO_THRESH / MIN_DURATION."
            )

        #plot_segmented_trajectories(segments, cls_name)

        # Stratified 70/30 split on real realizations BEFORE augmentation
        indices = rng.permutation(len(segments))
        split_idx = max(1, min(len(segments) - 1, int(len(segments) * TRAIN_RATIO)))
        train_segs = [segments[i] for i in indices[:split_idx]]
        eval_segs = [segments[i] for i in indices[split_idx:]]

        if save_intermediates:
            seg_dir = WORK_DIR / cls_name / "segments"
            aug_dir = WORK_DIR / cls_name / "augmented"
            seg_dir.mkdir(parents=True, exist_ok=True)
            aug_dir.mkdir(parents=True, exist_ok=True)
            for idx, seg_df in enumerate(segments, start=1):
                seg_df.to_csv(seg_dir / f"{cls_name}_{idx:02d}.csv", sep=";", decimal=".", index=False)

        # Build training set with augmentation
        aug_counter = 1
        for seg_df in train_segs:
            if INCLUDE_ORIGINAL:
                t_orig = dataframe_to_tensor(seg_df, SEQ_LEN)
                if t_orig is not None:
                    X_train_list.append(t_orig)
                    y_train_list.append(label_idx)
                if save_intermediates:
                    seg_df.to_csv(aug_dir / f"{aug_counter:04d}.csv", sep=";", decimal=".", index=False)
                    aug_counter += 1

            for _ in range(AUGMENTATIONS_PER_SEGMENT):
                aug_df = augment_dataframe(seg_df, rng, is_idle_class=is_idle)
                t_aug = dataframe_to_tensor(aug_df, SEQ_LEN)
                if t_aug is not None:
                    X_train_list.append(t_aug)
                    y_train_list.append(label_idx)
                if save_intermediates:
                    aug_df.to_csv(aug_dir / f"{aug_counter:04d}.csv", sep=";", decimal=".", index=False)
                    aug_counter += 1

        # Build evaluation set
        for seg_df in eval_segs:
            t_eval = dataframe_to_tensor(seg_df, SEQ_LEN)
            if t_eval is not None:
                X_eval_list.append(t_eval)
                y_eval_list.append(label_idx)
            if AUGMENT_EVAL_SET:
                for _ in range(AUGMENTATIONS_PER_SEGMENT):
                    aug_eval = augment_dataframe(seg_df, rng, is_idle_class=is_idle)
                    t_aug_eval = dataframe_to_tensor(aug_eval, SEQ_LEN)
                    if t_aug_eval is not None:
                        X_eval_list.append(t_aug_eval)
                        y_eval_list.append(label_idx)

        print(
            f"[{cls_name:<13}] File validi: {len(segments):2d} -> "
            f"Train reali: {len(train_segs):2d} (espansi a {sum(y == label_idx for y in y_train_list)}) | "
            f"Eval reali: {len(eval_segs):2d}"
        )

    X_train = np.stack(X_train_list, axis=0)
    y_train = np.array(y_train_list, dtype=np.int64)
    X_eval = np.stack(X_eval_list, axis=0)
    y_eval = np.array(y_eval_list, dtype=np.int64)

    mean = X_train.mean(axis=(0, 2), keepdims=True)
    std = X_train.std(axis=(0, 2), keepdims=True) + 1e-8
    X_train = (X_train - mean) / std
    X_eval = (X_eval - mean) / std

    return X_train, y_train, X_eval, y_eval, class_names, mean, std


def evaluate(model: nn.Module, loader: DataLoader, device: torch.device):
    model.eval()
    correct, total = 0, 0
    all_preds, all_targets = [], []

    with torch.no_grad():
        for xb, yb in loader:
            xb, yb = xb.to(device), yb.to(device)
            logits = model(xb)
            preds = logits.argmax(dim=1)
            correct += (preds == yb).sum().item()
            total += yb.size(0)
            all_preds.append(preds.cpu().numpy())
            all_targets.append(yb.cpu().numpy())

    acc = 100.0 * correct / max(1, total)
    return acc, np.concatenate(all_targets), np.concatenate(all_preds)


def print_confusion_matrix(y_true: np.ndarray, y_pred: np.ndarray, class_names: list[str]) -> dict[str, float]:
    num_classes = len(class_names)
    cm = np.zeros((num_classes, num_classes), dtype=int)
    for t, p in zip(y_true, y_pred):
        cm[t, p] += 1

    print("\n=== MATRICE DI ACCURATEZZA PER CLASSE (EVALUATION SET) ===")
    col_width = max(14, max(len(c) for c in class_names) + 2)
    header = f"{'Reale \\ Pred':<{col_width}}" + "".join(f"{c:>{col_width}}" for c in class_names) + f"{'Acc %':>{col_width}}"
    print(header)
    print("-" * len(header))

    per_class_acc = {}
    for i, name in enumerate(class_names):
        row_sum = cm[i].sum()
        row_acc = 100.0 * cm[i, i] / max(1, row_sum)
        per_class_acc[name] = float(row_acc)
        row_str = f"{name:<{col_width}}" + "".join(f"{cm[i, j]:>{col_width}}" for j in range(num_classes)) + f"{row_acc:>{col_width - 1}.1f}%"
        print(row_str)

    overall_acc = 100.0 * np.trace(cm) / max(1, cm.sum())
    print("-" * len(header))
    print(f"Accuratezza totale Evaluation: {overall_acc:.2f}%\n")
    return per_class_acc


def plot_accuracy_history(train_acc: list[float], eval_acc: list[float]):
    epochs = range(1, len(train_acc) + 1)
    plt.figure(figsize=(8, 5))
    plt.plot(epochs, train_acc, label="Train Accuracy", marker="o", markersize=4, lw=2)
    plt.plot(epochs, eval_acc, label="Evaluation Accuracy", marker="s", markersize=4, lw=2)
    plt.title("CNN-1D Train vs Evaluation Accuracy (5 Classes)")
    plt.xlabel("Epoch")
    plt.ylabel("Accuracy (%)")
    plt.ylim(0, 105)
    plt.grid(True, linestyle="--", alpha=0.6)
    plt.legend(loc="lower right")
    plt.tight_layout()
    plt.show()


def main():
    parser = argparse.ArgumentParser(
        description="5-class IMU gesture loading, 3D trajectory visualization, augmentation, and 1D-CNN training."
    )
    parser.add_argument(
        "inputs",
        nargs="+",
        help="Root dataset folder containing square/circle/inf/straight_line/none subfolders, optionally followed by epochs",
    )
    parser.add_argument(
        "-e",
        "--epochs",
        type=int,
        default=None,
        help=f"Number of training epochs (default: {DEFAULT_EPOCHS})",
    )
    parser.add_argument(
        "-o",
        "--output-weights",
        default=WEIGHT_OUTPUT_PATH,
        help=f"Output file path for trained weights (default: '{WEIGHT_OUTPUT_PATH}')",
    )
    args = parser.parse_args()

    raw_inputs = list(args.inputs)
    epochs = args.epochs
    if epochs is None and raw_inputs[-1].isdigit():
        epochs = int(raw_inputs.pop())
    if epochs is None:
        epochs = DEFAULT_EPOCHS

    torch.manual_seed(RANDOM_SEED)
    rng = np.random.default_rng(RANDOM_SEED)
    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")

    class_files = resolve_class_csv_files(raw_inputs)
    print("=== CARICAMENTO E DATA AUGMENTATION (5 CLASSI) ===")
    X_train, y_train, X_eval, y_eval, class_names, mean, std = build_datasets(class_files, rng)
    print(f"\nTotale Train: {len(X_train)} | Totale Evaluation: {len(X_eval)} | Epoche: {epochs}\n")

    train_loader = DataLoader(
        TensorDataset(torch.from_numpy(X_train), torch.from_numpy(y_train)),
        batch_size=BATCH_SIZE,
        shuffle=True,
    )
    eval_loader = DataLoader(
        TensorDataset(torch.from_numpy(X_eval), torch.from_numpy(y_eval)),
        batch_size=BATCH_SIZE,
        shuffle=False,
    )

    model = FlexibleCNN1D(
        in_channels=len(FEATURE_COLS),
        seq_len=SEQ_LEN,
        num_classes=len(class_names),
    ).to(device)

    criterion = nn.CrossEntropyLoss()
    optimizer = torch.optim.Adam(model.parameters(), lr=LEARNING_RATE)

    train_acc_history = []
    eval_acc_history = []

    print("=== ADDESTRAMENTO CNN-1D ===")
    for epoch in range(1, epochs + 1):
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

            running_loss += loss.item() * yb.size(0)
            train_correct += (logits.argmax(dim=1) == yb).sum().item()
            train_total += yb.size(0)

        train_loss = running_loss / train_total
        train_acc = 100.0 * train_correct / train_total
        eval_acc, _, _ = evaluate(model, eval_loader, device)

        train_acc_history.append(train_acc)
        eval_acc_history.append(eval_acc)

        print(
            f"Epoch {epoch:02d}/{epochs:02d} | "
            f"Loss: {train_loss:.4f} | "
            f"Train Acc: {train_acc:6.2f}% | "
            f"Eval Acc: {eval_acc:6.2f}%",
            flush=True,
        )

    final_eval_acc, y_true, y_pred = evaluate(model, eval_loader, device)
    per_class_acc = print_confusion_matrix(y_true, y_pred, class_names)

    torch.save(
        {
            "state_dict": model.state_dict(),
            "class_names": class_names,
            "feature_cols": FEATURE_COLS,
            "seq_len": SEQ_LEN,
            "conv_blocks": CONV_BLOCKS,
            "norm_mean": mean,
            "norm_std": std,
            "eval_accuracy": final_eval_acc,
            "per_class_accuracy": per_class_acc,
            "train_acc_history": train_acc_history,
            "eval_acc_history": eval_acc_history,
        },
        args.output_weights,
    )
    print(f"Pesi e metriche salvati in '{args.output_weights}'.")

    plot_accuracy_history(train_acc_history, eval_acc_history)


if __name__ == "__main__":
    main()

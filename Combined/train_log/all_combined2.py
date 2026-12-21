#!/usr/bin/env python3

import argparse
from pathlib import Path

import numpy as np
import pandas as pd
from scipy.spatial.transform import Rotation
import torch
import torch.nn as nn
from torch.utils.data import DataLoader, TensorDataset

from imu_to_spikes import (
    CLASS_FOLDER_ALIASES,
    DEFAULT_DELTA_THRESH,
    EXPECTED_CLASSES,
    SEQ_LEN,
    TIME_COL,
    batch_encode_delta_spikes,
)

# ==========================================
# GLOBAL CONFIGURATION (2D PCA ACCELEROMETER)
# ==========================================
CATEGORIES = ["FIR", "IIR", "unfilt"]
ACC_COLS = ["ax", "ay", "az"]
FEATURE_COLS = ["pc1", "pc2"]               # Projected accelerometer channels on dominant plane
IN_CHANNELS = len(FEATURE_COLS)             # 2 continuous channels
IN_SPIKE_CHANNELS = IN_CHANNELS * 2         # 4 ON/OFF spike channels

# Shared alias mapping so 'straight' and 'straight_line' resolve identically
EXTRA_FOLDER_ALIASES = {
    "straight": ["straight", "straight_line", "line", "tri"],
    "straight_line": ["straight_line", "straight", "line", "tri"],
    "none": ["none", "no_gesture", "idle"],
}

ACC_THRESH = 0.8                # [m/s^2] linear acceleration threshold for idle-edge trimming
EDGE_MARGIN_SAMPLES = 2         # Extra context samples kept before/after active motion
MIN_DURATION = 0.3              # [s] minimum valid gesture duration

INCLUDE_ORIGINAL = True
AUGMENT_EVAL_SET = False
ENABLE_JITTER = True
ENABLE_SCALING = True
ENABLE_ROTATION = True
MAX_ROTATION_DEG = 12.0         # [degrees]
ENABLE_TIME_WARP = True
TIME_WARP_STRENGTH = 0.25       # Must be < 1.0 to preserve monotonicity
ENABLE_REVERSE = True
REVERSE_PROB = 0.5              # Probability of reversing gesture direction

TRAIN_RATIO = 0.70
RANDOM_SEED = 42

# Same backbone as all_combined.py for a direct 6ch vs 2ch comparison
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

MAX_EPOCHS = 30                 # Upper bound; best train/eval checkpoint is exported
EARLY_STOP_PATIENCE = 8         # Stop early if score does not improve (0 disables)
OVERFIT_PENALTY = 0.5           # Penalty weight on max(0, train_acc - eval_acc)

LIF_BETA = 0.85                 # Membrane potential decay factor per timestep
LIF_V_TH = 1.0                  # Firing threshold
SURROGATE_SLOPE = 10.0          # Fast-sigmoid surrogate gradient slope
DENSE_LIF_STEPS = 8             # Integration ticks for the dense LIF layer
DELTA_THRESH = DEFAULT_DELTA_THRESH

# Shared augmentation parameters for both CNN and SNN (matched with all_combined.py)
SHARED_AUG_CONFIG = {
    "augmentations_per_segment": 30,
    "acc_noise_std": 0.2,
    "scale_range": (0.8, 1.5),
}

CNN_CONFIG = {
    "trim_idle_edges": False,
    **SHARED_AUG_CONFIG,
}

SNN_CONFIG = {
    "trim_idle_edges": True,
    **SHARED_AUG_CONFIG,
}

DEFAULT_WEIGHT_DIR = Path("weight_2ch")


# ==========================================
# CSV LOADING, AUGMENTATION & 2D PROJECTION
# ==========================================
def load_gesture_csv(
    csv_path: Path, trim_idle_edges: bool, is_idle_class: bool = False
) -> pd.DataFrame | None:
    """Load time and 3-axis accelerometer columns (t;ax;ay;az) from a phyphox CSV."""
    df = pd.read_csv(csv_path, sep=";", comment="#")
    df = df.dropna(axis=1, how="all")
    df.columns = [c.strip() for c in df.columns]

    if "time" in df.columns and TIME_COL not in df.columns:
        df = df.rename(columns={"time": TIME_COL})

    required_cols = [TIME_COL] + ACC_COLS
    if len(df) < 2 or not all(col in df.columns for col in required_cols):
        return None

    df = df[required_cols].copy()
    for col in required_cols:
        if df[col].dtype == object:
            df[col] = df[col].str.replace(",", ".", regex=False)
        df[col] = pd.to_numeric(df[col], errors="coerce")

    df = df.dropna().reset_index(drop=True)
    if len(df) < 2:
        return None

    # Keep stationary recordings intact for the 'none' class
    if trim_idle_edges and not is_idle_class:
        a_norm = np.linalg.norm(df[ACC_COLS].to_numpy(), axis=1)
        active_idx = np.where(a_norm > ACC_THRESH)[0]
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


def augment_dataframe(
    df: pd.DataFrame, rng: np.random.Generator, cfg: dict, is_idle_class: bool = False
) -> pd.DataFrame:
    """Apply direction reversal, time-warping, 3D rotation, scaling, and jitter."""
    aug = df.copy()
    n = len(aug)

    # Reverse trajectory direction (e.g., clockwise <-> counterclockwise)
    # Linear acceleration keeps its sign under time reversal
    if ENABLE_REVERSE and not is_idle_class and rng.random() < REVERSE_PROB:
        aug[ACC_COLS] = aug[ACC_COLS].to_numpy()[::-1].copy()

    if ENABLE_TIME_WARP and n > 3:
        u = np.linspace(0.0, 1.0, n)
        k = rng.choice([1, 2])
        phase = rng.uniform(0.0, 2.0 * np.pi)
        amp = rng.uniform(0.05, TIME_WARP_STRENGTH) / (2.0 * np.pi * k)
        u_warped = u + amp * (np.sin(2.0 * np.pi * k * u + phase) - np.sin(phase))

        for col in ACC_COLS:
            aug[col] = np.interp(u_warped, u, aug[col].to_numpy())

    # Apply 3D rotation BEFORE PCA so projection learns orientation-independent plane features
    if ENABLE_ROTATION:
        angles = rng.uniform(-MAX_ROTATION_DEG, MAX_ROTATION_DEG, size=3)
        rot_mat = Rotation.from_euler("xyz", angles, degrees=True).as_matrix()
        aug[ACC_COLS] = aug[ACC_COLS].to_numpy() @ rot_mat.T

    # Keep idle scaling <= 1.0 so 'none' never mimics active gestures
    if ENABLE_SCALING:
        scale = rng.uniform(0.5, 1.0) if is_idle_class else rng.uniform(*cfg["scale_range"])
        aug[ACC_COLS] = aug[ACC_COLS].to_numpy() * scale

    if ENABLE_JITTER:
        noise_factor = 0.5 if is_idle_class else 1.0
        aug[ACC_COLS] = aug[ACC_COLS].to_numpy() + rng.normal(
            0.0, cfg["acc_noise_std"] * noise_factor, size=(n, 3)
        )

    return aug


def project_acc_to_2d_plane(acc_seq: np.ndarray) -> np.ndarray:
    """Center 3D acceleration (T, 3) and project onto its top-2 PCA motion plane -> (2, T)."""
    acc_centered = acc_seq - acc_seq.mean(axis=0, keepdims=True)
    _, _, vt = np.linalg.svd(acc_centered, full_matrices=False)
    basis = vt[:2].T.copy()  # Shape: (3, 2)

    # Deterministic axis orientation: force the largest-magnitude component of each eigenvector positive
    for k in range(2):
        pivot = int(np.argmax(np.abs(basis[:, k])))
        if basis[pivot, k] < 0.0:
            basis[:, k] = -basis[:, k]

    projected = acc_centered @ basis  # Shape: (T, 2)
    return projected.T.astype(np.float32)


def dataframe_to_projected_tensor(df: pd.DataFrame, seq_len: int) -> np.ndarray | None:
    """Resample 3D acceleration to uniform seq_len steps, then project onto the 2D motion plane."""
    if len(df) < 2 or not all(col in df.columns for col in ACC_COLS):
        return None

    raw = df[ACC_COLS].to_numpy(dtype=np.float32)
    u_orig = np.linspace(0.0, 1.0, len(raw))
    u_target = np.linspace(0.0, 1.0, seq_len)

    resampled = np.stack(
        [np.interp(u_target, u_orig, raw[:, c]) for c in range(3)],
        axis=1,
    )  # Shape: (seq_len, 3)
    return project_acc_to_2d_plane(resampled)


def list_csv_files(folder: Path) -> list[Path]:
    return sorted(p for p in folder.iterdir() if p.is_file() and p.suffix.lower() == ".csv")


def resolve_category_dirs(train_root: Path) -> dict[str, Path]:
    """Locate FIR, IIR, and unfilt subdirectories under train_root (case-insensitive)."""
    if not train_root.is_dir():
        raise FileNotFoundError(f"Training root directory not found: '{train_root}'")

    available = {p.name.lower(): p for p in train_root.iterdir() if p.is_dir()}
    resolved: dict[str, Path] = {}
    missing = []

    for cat in CATEGORIES:
        match = available.get(cat.lower())
        if match is None:
            missing.append(cat)
        else:
            resolved[cat] = match

    if missing:
        raise FileNotFoundError(
            f"Missing category folder(s) {missing} under '{train_root}'. "
            f"Expected {CATEGORIES}."
        )
    return resolved


def resolve_class_csv_files(category_dir: Path) -> dict[str, list[Path]]:
    """Resolve gesture class folders (or matching CSV files directly in category_dir)."""
    resolved: dict[str, list[Path]] = {}
    subdirs = {p.name.lower(): p for p in category_dir.iterdir() if p.is_dir()}
    root_csvs = list_csv_files(category_dir)

    for cls in EXPECTED_CLASSES:
        candidates = [
            c.lower()
            for c in dict.fromkeys(
                list(CLASS_FOLDER_ALIASES.get(cls, [cls]))
                + EXTRA_FOLDER_ALIASES.get(cls, [])
            )
        ]
        matched_dirs = [subdirs[c] for c in candidates if c in subdirs]
        files: list[Path] = []
        if matched_dirs:
            for cls_dir in matched_dirs:
                files.extend(list_csv_files(cls_dir))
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

        files = sorted(set(files))
        if len(files) < 2:
            raise FileNotFoundError(
                f"Expected at least 2 CSV files for '{cls}' in '{category_dir}', found {len(files)}"
            )
        resolved[cls] = files

    return resolved


# ==========================================
# MODEL ARCHITECTURES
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
    """Leaky Integrate-and-Fire layer for 1D sequences (B, C, T)."""

    def __init__(self, beta: float = LIF_BETA, v_th: float = LIF_V_TH, slope: float = SURROGATE_SLOPE):
        super().__init__()
        self.beta = beta
        self.v_th = v_th
        self.slope = slope

    def forward(self, current_seq: torch.Tensor) -> torch.Tensor:
        batch_size, channels, steps = current_seq.shape
        mem = torch.zeros((batch_size, channels), dtype=current_seq.dtype, device=current_seq.device)
        spikes = []

        for t in range(steps):
            mem = self.beta * mem + current_seq[:, :, t]
            spk = SpikeSurrogate.apply(mem - self.v_th, self.slope)
            mem = mem - spk * self.v_th  # Subtractive reset (matches HLS fixed-point logic)
            spikes.append(spk)

        return torch.stack(spikes, dim=2)


class StaticLIF(nn.Module):
    """Leaky Integrate-and-Fire layer for dense rate-coded features (B, F)."""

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
            spk = SpikeSurrogate.apply(mem - self.v_th, self.slope)
            mem = mem - spk * self.v_th
            spk_sum = spk_sum + spk

        return spk_sum / float(self.steps)


class SpikingCNN1D(nn.Module):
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
            layers.append(TemporalLIF1D(beta=LIF_BETA, v_th=LIF_V_TH, slope=SURROGATE_SLOPE))

            if pool > 1:
                layers.append(nn.MaxPool1d(kernel_size=pool))

            current_channels = out_ch

        layers.append(nn.AdaptiveAvgPool1d(1))
        self.features = nn.Sequential(*layers)

        with torch.no_grad():
            dummy = torch.zeros(1, in_channels, seq_len)
            flat_dim = self.features(dummy).view(1, -1).shape[1]

        head = [nn.Flatten(), nn.Dropout(DROPOUT_RATE)]
        if DENSE_UNITS > 0:
            head.extend([
                nn.Linear(flat_dim, DENSE_UNITS),
                StaticLIF(beta=LIF_BETA, v_th=LIF_V_TH, slope=SURROGATE_SLOPE, steps=DENSE_LIF_STEPS),
                nn.Dropout(DROPOUT_RATE),
                nn.Linear(DENSE_UNITS, num_classes),
            ])
        else:
            head.append(nn.Linear(flat_dim, num_classes))

        self.classifier = nn.Sequential(*head)

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        return self.classifier(self.features(x))


# ==========================================
# DATASET BUILDING & TRAINING
# ==========================================
def build_datasets(
    class_files: dict[str, list[Path]],
    cfg: dict,
    rng: np.random.Generator,
    encode_spikes: bool,
):
    """Load CSVs, split 70/30 before augmentation, project to 2D PCA plane, and standardize."""
    X_train_list, y_train_list = [], []
    X_eval_list, y_eval_list = [], []
    class_names = list(class_files.keys())

    for label_idx, (cls_name, csv_list) in enumerate(class_files.items()):
        is_idle = cls_name.lower() in {"none", "no_gesture", "idle"}
        segments = []
        for csv_path in csv_list:
            seg = load_gesture_csv(
                csv_path,
                trim_idle_edges=cfg["trim_idle_edges"],
                is_idle_class=is_idle,
            )
            if seg is not None:
                segments.append(seg)
            else:
                print(f"    [!] Skipped invalid or too short file: {csv_path.name}")

        if len(segments) < 2:
            raise ValueError(
                f"Class '{cls_name}' yielded only {len(segments)} valid clip(s). "
                f"Check ACC_THRESH and MIN_DURATION."
            )

        # Stratified 70/30 split on real recordings BEFORE augmentation
        indices = rng.permutation(len(segments))
        split_idx = max(1, min(len(segments) - 1, int(len(segments) * TRAIN_RATIO)))
        train_segs = [segments[i] for i in indices[:split_idx]]
        eval_segs = [segments[i] for i in indices[split_idx:]]

        for seg_df in train_segs:
            if INCLUDE_ORIGINAL:
                t_orig = dataframe_to_projected_tensor(seg_df, SEQ_LEN)
                if t_orig is not None:
                    X_train_list.append(t_orig)
                    y_train_list.append(label_idx)

            for _ in range(cfg["augmentations_per_segment"]):
                aug_df = augment_dataframe(seg_df, rng, cfg, is_idle_class=is_idle)
                t_aug = dataframe_to_projected_tensor(aug_df, SEQ_LEN)
                if t_aug is not None:
                    X_train_list.append(t_aug)
                    y_train_list.append(label_idx)

        for seg_df in eval_segs:
            t_eval = dataframe_to_projected_tensor(seg_df, SEQ_LEN)
            if t_eval is not None:
                X_eval_list.append(t_eval)
                y_eval_list.append(label_idx)
            if AUGMENT_EVAL_SET:
                for _ in range(cfg["augmentations_per_segment"]):
                    aug_eval = augment_dataframe(seg_df, rng, cfg, is_idle_class=is_idle)
                    t_aug_eval = dataframe_to_projected_tensor(aug_eval, SEQ_LEN)
                    if t_aug_eval is not None:
                        X_eval_list.append(t_aug_eval)
                        y_eval_list.append(label_idx)

        train_cls_count = sum(y == label_idx for y in y_train_list)
        print(
            f"    [{cls_name:<13}] Valid: {len(segments):2d} | "
            f"Train: {len(train_segs):2d} (aug -> {train_cls_count:4d}) | "
            f"Eval: {len(eval_segs):2d}"
        )

    X_train = np.stack(X_train_list, axis=0)
    y_train = np.array(y_train_list, dtype=np.int64)
    X_eval = np.stack(X_eval_list, axis=0)
    y_eval = np.array(y_eval_list, dtype=np.int64)

    mean = X_train.mean(axis=(0, 2), keepdims=True)
    std = X_train.std(axis=(0, 2), keepdims=True) + 1e-8
    X_train = (X_train - mean) / std
    X_eval = (X_eval - mean) / std

    if encode_spikes:
        X_train = np.asarray(batch_encode_delta_spikes(X_train, delta_thresh=DELTA_THRESH), dtype=np.float32)
        X_eval = np.asarray(batch_encode_delta_spikes(X_eval, delta_thresh=DELTA_THRESH), dtype=np.float32)
        if X_train.shape[1] != IN_SPIKE_CHANNELS:
            raise ValueError(
                f"Expected {IN_SPIKE_CHANNELS} spike channels from batch_encode_delta_spikes, "
                f"got {X_train.shape[1]}. Verify imu_to_spikes.py handles arbitrary channel counts."
            )
        for label_idx, cls_name in enumerate(class_names):
            rate = X_train[y_train == label_idx].mean() * 100.0
            print(f"    -> Spike density [{cls_name:<13}]: {rate:5.2f}%")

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


def compute_per_class_accuracy(
    y_true: np.ndarray, y_pred: np.ndarray, class_names: list[str]
) -> tuple[np.ndarray, dict[str, float]]:
    num_classes = len(class_names)
    cm = np.zeros((num_classes, num_classes), dtype=int)
    for t, p in zip(y_true, y_pred):
        cm[t, p] += 1

    per_class_acc = {
        name: float(100.0 * cm[i, i] / max(1, cm[i].sum()))
        for i, name in enumerate(class_names)
    }
    return cm, per_class_acc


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
        row_str = (
            f"  {name:<{col_w}}"
            + "".join(f"{int(cm[i, j]):>{col_w}}" for j in range(len(class_names)))
            + f"{row_acc:>{col_w - 1}.1f}%"
        )
        print(row_str)

    overall_acc = 100.0 * np.trace(cm) / max(1, cm.sum())
    print("  " + "-" * (len(header) - 2))
    print(f"  Overall Eval Accuracy: {overall_acc:.2f}%")


def train_single_model(
    model_kind: str,
    category: str,
    class_files: dict[str, list[Path]],
    out_path: Path,
    max_epochs: int,
    seed: int,
    device: torch.device,
) -> tuple[float, float, int, float]:
    """Train a 2ch CNN or 4ch SNN up to max_epochs and save the best train/eval checkpoint."""
    is_snn = (model_kind == "snn")
    cfg = SNN_CONFIG if is_snn else CNN_CONFIG

    # Reset seeds per run for reproducible, comparable splits across models/categories
    torch.manual_seed(seed)
    rng = np.random.default_rng(seed)

    print(f"\n{'=' * 65}")
    print(
        f"TRAINING {model_kind.upper()} (2D PCA) | Category: {category} | "
        f"Max Epochs: {max_epochs} -> {out_path.name}"
    )
    print(f"{'=' * 65}")

    X_train, y_train, X_eval, y_eval, class_names, mean, std = build_datasets(
        class_files, cfg, rng, encode_spikes=is_snn
    )
    print(f"    Input shape: {tuple(X_train.shape[1:])} | Train: {len(X_train)} | Eval: {len(X_eval)}")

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

    if is_snn:
        model = SpikingCNN1D(IN_SPIKE_CHANNELS, SEQ_LEN, len(class_names)).to(device)
    else:
        model = FlexibleCNN1D(IN_CHANNELS, SEQ_LEN, len(class_names)).to(device)

    criterion = nn.CrossEntropyLoss()
    optimizer = torch.optim.Adam(model.parameters(), lr=LEARNING_RATE)

    train_acc_history = []
    eval_acc_history = []

    best_score = -float("inf")
    best_epoch = 0
    best_train_acc = 0.0
    best_state = None
    epochs_no_improve = 0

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

            running_loss += loss.item() * yb.size(0)
            train_correct += (logits.argmax(dim=1) == yb).sum().item()
            train_total += yb.size(0)

        train_loss = running_loss / train_total
        train_acc = 100.0 * train_correct / train_total
        eval_acc, _, _ = evaluate(model, eval_loader, device)

        train_acc_history.append(train_acc)
        eval_acc_history.append(eval_acc)

        # Balance train and eval accuracy while penalizing overfitting gap
        gap = max(0.0, train_acc - eval_acc)
        score = min(train_acc, eval_acc) - OVERFIT_PENALTY * gap

        improved = score > best_score + 1e-6
        if improved:
            best_score = float(score)
            best_epoch = epoch
            best_train_acc = float(train_acc)
            best_state = {k: v.detach().cpu().clone() for k, v in model.state_dict().items()}
            epochs_no_improve = 0
        else:
            epochs_no_improve += 1

        print(
            f"    Epoch {epoch:02d}/{max_epochs:02d} | "
            f"Loss: {train_loss:.4f} | "
            f"Train: {train_acc:6.2f}% | "
            f"Eval: {eval_acc:6.2f}% | "
            f"Score: {score:6.2f}{' *' if improved else ''}",
            flush=True,
        )

        if EARLY_STOP_PATIENCE > 0 and epochs_no_improve >= EARLY_STOP_PATIENCE:
            print(
                f"    [EARLY STOP] No improvement for {EARLY_STOP_PATIENCE} epoch(s) "
                f"(best epoch: {best_epoch})."
            )
            break

    # Restore best checkpoint before computing final validation metrics and saving
    if best_state is not None:
        model.load_state_dict(best_state)

    final_eval_acc, y_true, y_pred = evaluate(model, eval_loader, device)
    cm, per_class_acc = compute_per_class_accuracy(y_true, y_pred, class_names)
    print_confusion_matrix(
        cm,
        class_names,
        f"{model_kind.upper()} 2D-PCA ({category}) Validation Matrix [best epoch {best_epoch}]",
    )

    checkpoint = {
        "model_type": "SpikingCNN1D" if is_snn else "FlexibleCNN1D",
        "category": category,
        "projection": "pca_2d_acc",
        "source_cols": ACC_COLS,
        "state_dict": model.state_dict(),
        "class_names": class_names,
        "feature_cols": FEATURE_COLS,
        "seq_len": SEQ_LEN,
        "conv_blocks": CONV_BLOCKS,
        "norm_mean": mean,
        "norm_std": std,
        "max_epochs": max_epochs,
        "best_epoch": best_epoch,
        "best_score": best_score,
        "best_train_accuracy": best_train_acc,
        "eval_accuracy": float(final_eval_acc),
        "per_class_accuracy": per_class_acc,
        "train_acc_history": train_acc_history,
        "eval_acc_history": eval_acc_history,
    }
    if is_snn:
        checkpoint.update({
            "in_spike_channels": IN_SPIKE_CHANNELS,
            "delta_thresh": DELTA_THRESH,
            "lif_beta": LIF_BETA,
            "lif_v_th": LIF_V_TH,
            "dense_lif_steps": DENSE_LIF_STEPS,
        })

    torch.save(checkpoint, out_path)
    print(
        f"  [SAVED] {out_path} "
        f"(best epoch {best_epoch} | train {best_train_acc:.2f}% | "
        f"eval {final_eval_acc:.2f}% | score {best_score:.2f})"
    )
    return float(final_eval_acc), best_train_acc, best_epoch, best_score


def main() -> None:
    parser = argparse.ArgumentParser(
        description=(
            "Train 2-channel PCA-projected accelerometer 1D-CNN and 1D-SNN models "
            "on FIR, IIR, and unfilt datasets."
        )
    )
    parser.add_argument(
        "train_dir",
        type=Path,
        help="Root training folder containing FIR, IIR, and unfilt subdirectories",
    )
    parser.add_argument(
        "-o", "--output-dir",
        type=Path,
        default=DEFAULT_WEIGHT_DIR,
        help=f"Directory to store the 6 trained weight files (default: '{DEFAULT_WEIGHT_DIR}')",
    )
    parser.add_argument(
        "--max-epochs",
        type=int,
        default=MAX_EPOCHS,
        help=f"Maximum number of epochs for both CNN and SNN (default: {MAX_EPOCHS})",
    )
    parser.add_argument(
        "--seed",
        type=int,
        default=RANDOM_SEED,
        help=f"Random seed for splits and training (default: {RANDOM_SEED})",
    )
    args = parser.parse_args()

    if args.max_epochs < 1:
        raise ValueError("--max-epochs must be >= 1")

    category_dirs = resolve_category_dirs(args.train_dir)
    args.output_dir.mkdir(parents=True, exist_ok=True)
    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")

    print(f"Device       : {device}")
    print(f"Mode         : 2D PCA accelerometer projection ({ACC_COLS} -> {FEATURE_COLS})")
    print(f"Train root   : {args.train_dir.resolve()}")
    print(f"Output dir   : {args.output_dir.resolve()}")
    print(f"Categories   : {CATEGORIES}")
    print(f"Max epochs   : {args.max_epochs} (patience={EARLY_STOP_PATIENCE})")

    summary: list[tuple[str, str, int, float, float, float, str]] = []

    for cat in CATEGORIES:
        class_files = resolve_class_csv_files(category_dirs[cat])
        for model_kind in ("cnn", "snn"):
            weight_file = args.output_dir / f"weight_{model_kind}_{cat}"
            eval_acc, train_acc, best_ep, best_score = train_single_model(
                model_kind=model_kind,
                category=cat,
                class_files=class_files,
                out_path=weight_file,
                max_epochs=args.max_epochs,
                seed=args.seed,
                device=device,
            )
            summary.append(
                (model_kind.upper(), cat, best_ep, train_acc, eval_acc, best_score, weight_file.name)
            )

    print(f"\n{'=' * 78}")
    print("TRAINING SUMMARY - 2D PCA ACCELEROMETER (BEST TRAIN/EVAL CHECKPOINT)")
    print(f"{'=' * 78}")
    print(
        f"{'Model':<7} {'Category':<9} {'Best Ep':>7} {'Train Acc':>10} "
        f"{'Eval Acc':>10} {'Score':>8}   {'Saved File'}"
    )
    print("-" * 78)
    for model_name, cat, best_ep, tr_acc, ev_acc, score, fname in summary:
        print(
            f"{model_name:<7} {cat:<9} {best_ep:>7d} {tr_acc:>9.2f}% "
            f"{ev_acc:>9.2f}% {score:>8.2f}   {fname}"
        )
    print("-" * 78)


if __name__ == "__main__":
    main()
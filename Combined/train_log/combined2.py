#!/usr/bin/env python3

import argparse
from pathlib import Path
import time

import numpy as np
import torch
import torch.nn as nn

from imu_to_spikes import CLASS_FOLDER_ALIASES, batch_encode_delta_spikes

CATEGORIES = ["FIR", "IIR", "unfilt"]
MODELS = ["cnn", "snn"]
ACC_COLS = ["ax", "ay", "az"]

EXTRA_CLASS_ALIASES = {
    "square": {"square", "squares", "quadrato", "quadrati"},
    "circle": {"circle", "circles", "cerchio", "cerchi"},
    "inf": {"inf", "infinity", "infinito"},
    "straight_line": {
        "straight_line", "straight", "line", "linea", "retta",
        "tri", "triangle", "triangles", "triangolo", "triangoli",
    },
    "straight": {
        "straight", "straight_line", "line", "linea", "retta",
        "tri", "triangle", "triangles", "triangolo", "triangoli",
    },
    "none": {"none", "no_gesture", "idle", "null", "unknown", "nessuno", "fermo"},
}


# ==========================================
# MODEL ARCHITECTURES (INFERENCE)
# ==========================================
class FlexibleCNN1D(nn.Module):
    """Standalone copy of the 1D-CNN architecture used during training."""

    def __init__(
        self,
        in_channels: int,
        seq_len: int,
        num_classes: int,
        conv_blocks: list[dict],
        dense_units: int = 32,
        use_batch_norm: bool = True,
        use_global_avg_pool: bool = True,
        dropout_rate: float = 0.3,
    ):
        super().__init__()
        layers = []
        current_channels = in_channels

        for block in conv_blocks:
            out_ch = block["filters"]
            k_size = block["kernel_size"]
            pool = block.get("pool_size", 1)

            layers.append(
                nn.Conv1d(current_channels, out_ch, kernel_size=k_size, padding=k_size // 2)
            )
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
            dummy = torch.zeros(1, in_channels, seq_len)
            flat_dim = self.features(dummy).view(1, -1).shape[1]

        head = [nn.Flatten(), nn.Dropout(dropout_rate)]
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


class TemporalLIF1D(nn.Module):
    """Inference-only Leaky Integrate-and-Fire layer for 1D sequences (B, C, T)."""

    def __init__(self, beta: float = 0.85, v_th: float = 1.0):
        super().__init__()
        self.beta = beta
        self.v_th = v_th

    def forward(self, current_seq: torch.Tensor) -> torch.Tensor:
        batch_size, channels, steps = current_seq.shape
        mem = torch.zeros((batch_size, channels), dtype=current_seq.dtype, device=current_seq.device)
        spikes = []

        for t in range(steps):
            mem = self.beta * mem + current_seq[:, :, t]
            spk = (mem >= self.v_th).to(current_seq.dtype)
            mem = mem - spk * self.v_th
            spikes.append(spk)

        return torch.stack(spikes, dim=2)


class StaticLIF(nn.Module):
    """Inference-only Leaky Integrate-and-Fire layer for dense rate-coded features (B, F)."""

    def __init__(self, beta: float = 0.85, v_th: float = 1.0, steps: int = 8):
        super().__init__()
        self.beta = beta
        self.v_th = v_th
        self.steps = steps

    def forward(self, current: torch.Tensor) -> torch.Tensor:
        mem = torch.zeros_like(current)
        spk_sum = torch.zeros_like(current)

        for _ in range(self.steps):
            mem = self.beta * mem + current
            spk = (mem >= self.v_th).to(current.dtype)
            mem = mem - spk * self.v_th
            spk_sum = spk_sum + spk

        return spk_sum / float(self.steps)


class SpikingCNN1D(nn.Module):
    """Standalone copy of the 1D-SNN architecture used during training."""

    def __init__(
        self,
        in_channels: int,
        seq_len: int,
        num_classes: int,
        conv_blocks: list[dict],
        lif_beta: float = 0.85,
        lif_v_th: float = 1.0,
        dense_lif_steps: int = 8,
        dense_units: int = 32,
        use_batch_norm: bool = True,
        dropout_rate: float = 0.3,
    ):
        super().__init__()
        layers = []
        current_channels = in_channels

        for block in conv_blocks:
            out_ch = block["filters"]
            k_size = block["kernel_size"]
            pool = block.get("pool_size", 1)

            layers.append(
                nn.Conv1d(current_channels, out_ch, kernel_size=k_size, padding=k_size // 2)
            )
            if use_batch_norm:
                layers.append(nn.BatchNorm1d(out_ch))
            layers.append(TemporalLIF1D(beta=lif_beta, v_th=lif_v_th))

            if pool > 1:
                layers.append(nn.MaxPool1d(kernel_size=pool))

            current_channels = out_ch

        layers.append(nn.AdaptiveAvgPool1d(1))
        self.features = nn.Sequential(*layers)

        with torch.no_grad():
            dummy = torch.zeros(1, in_channels, seq_len)
            flat_dim = self.features(dummy).view(1, -1).shape[1]

        head = [nn.Flatten(), nn.Dropout(dropout_rate)]
        if dense_units > 0:
            head.extend([
                nn.Linear(flat_dim, dense_units),
                StaticLIF(beta=lif_beta, v_th=lif_v_th, steps=dense_lif_steps),
                nn.Dropout(dropout_rate),
                nn.Linear(dense_units, num_classes),
            ])
        else:
            head.append(nn.Linear(flat_dim, num_classes))

        self.classifier = nn.Sequential(*head)

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        return self.classifier(self.features(x))


# ==========================================
# CHECKPOINT, PROJECTION & DATA LOADING
# ==========================================
def load_checkpoint_bundle(weight_path: Path, model_kind: str, device: torch.device) -> dict:
    """Load a 2D-PCA CNN or SNN checkpoint along with normalization and LIF metadata."""
    ckpt = torch.load(weight_path, map_location=device, weights_only=False)
    if ckpt.get("projection") != "pca_2d_acc":
        raise ValueError(
            f"Expected 2D-PCA checkpoint ('pca_2d_acc') in '{weight_path}', "
            f"got projection={ckpt.get('projection')!r}."
        )

    state_dict = ckpt["state_dict"]
    class_names = list(ckpt["class_names"])
    source_cols = list(ckpt.get("source_cols", ACC_COLS))
    feature_cols = list(ckpt["feature_cols"])
    in_channels = len(feature_cols)
    if in_channels != 2:
        raise ValueError(f"Expected 2 projected channels in '{weight_path}', got {in_channels}.")

    seq_len = int(ckpt["seq_len"])
    conv_blocks = ckpt["conv_blocks"]

    use_bn = any(k.endswith(".running_mean") for k in state_dict)
    dense_units = int(state_dict["classifier.2.weight"].shape[0]) if "classifier.5.weight" in state_dict else 0
    flat_dim = int(state_dict["classifier.2.weight"].shape[1])

    delta_thresh = None
    if model_kind == "snn":
        if ckpt.get("model_type") != "SpikingCNN1D":
            raise ValueError(
                f"Expected SpikingCNN1D checkpoint in '{weight_path}', "
                f"got model_type={ckpt.get('model_type')!r}."
            )
        in_spike_channels = int(ckpt.get("in_spike_channels", in_channels * 2))
        delta_thresh = float(ckpt["delta_thresh"])
        model = SpikingCNN1D(
            in_channels=in_spike_channels,
            seq_len=seq_len,
            num_classes=len(class_names),
            conv_blocks=conv_blocks,
            lif_beta=float(ckpt["lif_beta"]),
            lif_v_th=float(ckpt["lif_v_th"]),
            dense_lif_steps=int(ckpt["dense_lif_steps"]),
            dense_units=dense_units,
            use_batch_norm=use_bn,
        ).to(device)
    else:
        if ckpt.get("model_type") == "SpikingCNN1D":
            raise ValueError(f"Expected CNN checkpoint in '{weight_path}', found SpikingCNN1D.")
        use_gap = flat_dim == conv_blocks[-1]["filters"]
        model = FlexibleCNN1D(
            in_channels=in_channels,
            seq_len=seq_len,
            num_classes=len(class_names),
            conv_blocks=conv_blocks,
            dense_units=dense_units,
            use_batch_norm=use_bn,
            use_global_avg_pool=use_gap,
        ).to(device)

    model.load_state_dict(state_dict)
    model.eval()

    norm_mean = np.asarray(ckpt["norm_mean"], dtype=np.float32).reshape(1, in_channels, 1)
    norm_std = np.asarray(ckpt["norm_std"], dtype=np.float32).reshape(1, in_channels, 1)

    return {
        "model": model,
        "model_kind": model_kind,
        "class_names": class_names,
        "source_cols": source_cols,
        "seq_len": seq_len,
        "norm_mean": norm_mean,
        "norm_std": norm_std,
        "delta_thresh": delta_thresh,
    }


def resolve_category_dirs(test_root: Path) -> dict[str, Path]:
    """Locate FIR, IIR, and unfilt subdirectories under test_root (case-insensitive)."""
    if not test_root.is_dir():
        raise FileNotFoundError(f"Test root directory not found: '{test_root}'")

    available = {p.name.lower(): p for p in test_root.iterdir() if p.is_dir()}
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
            f"Missing test category folder(s) {missing} under '{test_root}'. "
            f"Expected {CATEGORIES}."
        )
    return resolved


def find_weight_file(weights_dir: Path, model_kind: str, category: str) -> Path:
    """Find weight_{model_kind}_{category} inside weights_dir (case-insensitive)."""
    if not weights_dir.is_dir():
        raise FileNotFoundError(f"Weights directory not found: '{weights_dir}'")

    exact = weights_dir / f"weight_{model_kind}_{category}"
    if exact.is_file():
        return exact

    target_lower = f"weight_{model_kind}_{category}".lower()
    for p in weights_dir.iterdir():
        if not p.is_file():
            continue
        if p.name.lower() == target_lower or p.stem.lower() == target_lower:
            return p

    raise FileNotFoundError(
        f"Missing weight file 'weight_{model_kind}_{category}' in '{weights_dir}'."
    )


def project_acc_to_2d_plane(acc_seq: np.ndarray) -> np.ndarray:
    """Center 3D acceleration (T, 3) and project onto its top-2 PCA motion plane -> (2, T)."""
    acc_centered = acc_seq - acc_seq.mean(axis=0, keepdims=True)
    _, _, vt = np.linalg.svd(acc_centered, full_matrices=False)
    basis = vt[:2].T.copy()

    for k in range(2):
        pivot = int(np.argmax(np.abs(basis[:, k])))
        if basis[pivot, k] < 0.0:
            basis[:, k] = -basis[:, k]

    projected = acc_centered @ basis
    return projected.T.astype(np.float32)


def load_csv_projected_tensor(
    csv_path: Path, source_cols: list[str], seq_len: int
) -> tuple[np.ndarray, float] | None:
    """Load 3D accelerometer CSV, resample to seq_len, project to 2D plane -> ((1, 2, T), proj_time_us)."""
    rows: list[list[float]] = []
    col_indices: list[int] | None = None

    with csv_path.open("r", encoding="utf-8", errors="replace", newline="") as f:
        for raw_line in f:
            line = raw_line.strip()
            if not line or line.startswith("#"):
                continue

            parts = [p.strip() for p in line.split(";")]
            if col_indices is None:
                if not all(col in parts for col in source_cols):
                    return None
                col_indices = [parts.index(col) for col in source_cols]
                continue

            if len(parts) <= max(col_indices):
                continue

            try:
                vals = [float(parts[i].replace(",", ".")) for i in col_indices]
            except ValueError:
                continue
            rows.append(vals)

    if len(rows) < 2:
        return None

    # TODO: Optionally apply idle-edge trimming before resampling (skip for 'none')
    #       to mirror SNN training preprocessing on un-trimmed test CSVs.
    raw = np.asarray(rows, dtype=np.float32)
    u_orig = np.linspace(0.0, 1.0, len(raw))
    u_target = np.linspace(0.0, 1.0, seq_len)
    resampled = np.stack(
        [np.interp(u_target, u_orig, raw[:, c]) for c in range(3)],
        axis=1,
    )

    t0 = time.perf_counter()
    projected = project_acc_to_2d_plane(resampled)
    proj_us = (time.perf_counter() - t0) * 1e6
    return projected[np.newaxis, :, :], proj_us


def resolve_label(folder_name: str, class_names: list[str]) -> int | None:
    """Map a dataset subfolder name to its index in class_names."""
    clean = folder_name.strip().lower()
    for suffix in ("_test", "_val", "_augmented", "_data"):
        if clean.endswith(suffix):
            clean = clean[: -len(suffix)]

    lower_classes = [c.lower() for c in class_names]
    if clean in lower_classes:
        return lower_classes.index(clean)

    for source_aliases in (CLASS_FOLDER_ALIASES, EXTRA_CLASS_ALIASES):
        for canonical, aliases in source_aliases.items():
            lower_aliases = {a.lower() for a in aliases}
            if clean in lower_aliases and canonical.lower() in lower_classes:
                return lower_classes.index(canonical.lower())

    return None


# ==========================================
# INFERENCE & REPORTING
# ==========================================
def predict_sample(
    bundle: dict, sample_batch: np.ndarray, proj_us: float, device: torch.device
) -> tuple[int, float, float | None]:
    """Run local 2ch CNN or 4ch-spike SNN inference; returns (pred_id, total_latency_us, spike_pct_or_None)."""
    x_norm = (sample_batch - bundle["norm_mean"]) / bundle["norm_std"]
    spike_pct: float | None = None

    t0 = time.perf_counter()
    if bundle["model_kind"] == "snn":
        x_spk = np.asarray(
            batch_encode_delta_spikes(x_norm, delta_thresh=bundle["delta_thresh"]),
            dtype=np.float32,
        )
        spike_pct = float(x_spk.mean() * 100.0)
        x_tensor = torch.from_numpy(x_spk).to(device)
    else:
        x_tensor = torch.from_numpy(x_norm).to(device)

    with torch.no_grad():
        logits_tensor = bundle["model"](x_tensor)
    t1 = time.perf_counter()

    logits = logits_tensor.squeeze(0).cpu().numpy()
    pred = int(np.argmax(logits))
    # Include PCA projection overhead in latency to compare fairly against 6-channel models
    total_latency_us = proj_us + (t1 - t0) * 1e6
    return pred, total_latency_us, spike_pct


def print_confusion_matrix(cm: np.ndarray, class_names: list[str], title: str) -> None:
    """Print confusion matrix counts and per-class accuracy."""
    print(f"\n=== CONFUSION MATRIX: {title} ===")
    col_w = max(14, max(len(c) for c in class_names) + 2)
    corner = "True \\ Pred"
    header = f"{corner:<{col_w}}" + "".join(f"{c:>{col_w}}" for c in class_names) + f"{'Acc %':>{col_w}}"
    print(header)
    print("-" * len(header))

    for i, name in enumerate(class_names):
        row_sum = int(cm[i].sum())
        row_acc = 100.0 * cm[i, i] / max(1, row_sum)
        row_str = (
            f"{name:<{col_w}}"
            + "".join(f"{int(cm[i, j]):>{col_w}}" for j in range(len(class_names)))
            + f"{row_acc:>{col_w - 1}.1f}%"
        )
        print(row_str)

    print("-" * len(header))


def evaluate_pair(
    bundle: dict, train_cat: str, test_cat: str, data_dir: Path, device: torch.device
) -> dict:
    """Evaluate one 2D-PCA checkpoint against one test category directory."""
    class_names = bundle["class_names"]
    subfolders = sorted(p for p in data_dir.iterdir() if p.is_dir())
    if not subfolders:
        raise ValueError(f"No class subfolders found inside '{data_dir}'")

    cm = np.zeros((len(class_names), len(class_names)), dtype=int)
    latencies_us: list[float] = []
    spikes_all: list[float] = []
    total = 0
    correct = 0
    matched_folders = 0

    model_label = bundle["model_kind"].upper()
    print(f"\n{'=' * 78}")
    print(f"EVALUATING {model_label} (2D PCA) | Train: {train_cat} -> Test: {test_cat} | Dir: {data_dir}")
    print(f"{'=' * 78}")

    for folder in subfolders:
        true_label = resolve_label(folder.name, class_names)
        if true_label is None:
            print(f"[SKIP] Unrecognized folder '{folder.name}'")
            continue

        matched_folders += 1
        csv_files = sorted(p for p in folder.iterdir() if p.is_file() and p.suffix.lower() == ".csv")
        folder_total = 0
        folder_correct = 0
        folder_spikes: list[float] = []

        for csv_path in csv_files:
            loaded = load_csv_projected_tensor(csv_path, bundle["source_cols"], bundle["seq_len"])
            if loaded is None:
                continue

            sample_batch, proj_us = loaded
            pred, latency_us, spike_pct = predict_sample(bundle, sample_batch, proj_us, device)
            latencies_us.append(latency_us)
            if spike_pct is not None:
                spikes_all.append(spike_pct)
                folder_spikes.append(spike_pct)

            total += 1
            folder_total += 1
            cm[true_label, pred] += 1
            if pred == true_label:
                correct += 1
                folder_correct += 1

        acc = 100.0 * folder_correct / folder_total if folder_total > 0 else 0.0
        extra = f" | spikes={np.mean(folder_spikes):5.2f}%" if folder_spikes else ""
        print(
            f"Folder '{folder.name:<15}' ({class_names[true_label]:<13}): "
            f"{folder_correct}/{folder_total} ({acc:.2f}%){extra}"
        )

    if matched_folders == 0:
        raise ValueError(f"No subfolders in '{data_dir}' matched classes {class_names}")

    overall_acc = 100.0 * correct / max(1, total)
    mean_lat = float(np.mean(latencies_us)) if latencies_us else 0.0
    mean_spk = float(np.mean(spikes_all)) if spikes_all else None

    print(
        f"Total samples : {total} | Correct: {correct} | "
        f"Accuracy: {overall_acc:.2f}% | Mean latency (incl. PCA): {mean_lat:.1f} us"
    )
    print_confusion_matrix(cm, class_names, f"{model_label} 2D-PCA | Train={train_cat} -> Test={test_cat}")

    return {
        "model": model_label,
        "train_cat": train_cat,
        "test_cat": test_cat,
        "total": total,
        "correct": correct,
        "accuracy": overall_acc,
        "mean_latency_us": mean_lat,
        "mean_spike_pct": mean_spk,
    }


def print_accuracy_grid(results: list[dict], model_label: str) -> None:
    """Print a 3x3 accuracy grid (train category rows vs test category columns)."""
    lookup = {
        (r["train_cat"], r["test_cat"]): r["accuracy"]
        for r in results
        if r["model"] == model_label
    }
    col_w = 12
    corner = "Train \\ Test"
    print(f"\n--- {model_label} 2D-PCA ACCURACY MATRIX (Train vs Test) ---")
    header = f"{corner:<{col_w + 2}}" + "".join(f"{cat:>{col_w}}" for cat in CATEGORIES)
    print(header)
    print("-" * len(header))
    for train_cat in CATEGORIES:
        row = f"{train_cat:<{col_w + 2}}" + "".join(
            f"{lookup[(train_cat, test_cat)]:>{col_w - 1}.2f}%" for test_cat in CATEGORIES
        )
        print(row)


def report_best_combinations(results: list[dict]) -> None:
    """Print the best (train, test) combination for CNN and SNN (flagging exact ties)."""
    print(f"\n{'=' * 78}")
    print("BEST COMBINATIONS (2D PCA ACCELEROMETER)")
    print(f"{'=' * 78}")
    for model_label in ("CNN", "SNN"):
        subset = [r for r in results if r["model"] == model_label]
        max_acc = max(r["accuracy"] for r in subset)
        winners = [r for r in subset if np.isclose(r["accuracy"], max_acc, atol=1e-9)]
        winners.sort(key=lambda r: r["mean_latency_us"])

        if len(winners) == 1:
            w = winners[0]
            spk_note = f" | Spikes: {w['mean_spike_pct']:.2f}%" if w["mean_spike_pct"] is not None else ""
            print(
                f"Best {model_label}: Train={w['train_cat']} -> Test={w['test_cat']} | "
                f"Acc: {w['accuracy']:.2f}% ({w['correct']}/{w['total']}) | "
                f"Lat: {w['mean_latency_us']:.1f} us{spk_note}"
            )
        else:
            pairs = ", ".join(
                f"({w['train_cat']} -> {w['test_cat']}, {w['mean_latency_us']:.1f} us)"
                for w in winners
            )
            print(f"Best {model_label} (tied at {max_acc:.2f}%): {pairs}")
    # TODO: Add macro-F1 / worst-class recall tie-breaking and optionally compare against
    #       the 6-channel results from combined_test.py.


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Evaluate all (train_cat, test_cat) combinations for 2D-PCA CNN and SNN checkpoints."
    )
    parser.add_argument(
        "weights_dir",
        type=Path,
        help="Folder containing 2D-PCA weight_cnn_{FIR,IIR,unfilt} and weight_snn_{FIR,IIR,unfilt}",
    )
    parser.add_argument(
        "test_dir",
        type=Path,
        help="Root test folder containing FIR, IIR, and unfilt subdirectories",
    )
    args = parser.parse_args()

    category_dirs = resolve_category_dirs(args.test_dir)
    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")

    print(f"Device      : {device}")
    print(f"Mode        : 2D PCA accelerometer projection ({ACC_COLS} -> 2 ch)")
    print(f"Weights dir : {args.weights_dir.resolve()}")
    print(f"Test root   : {args.test_dir.resolve()}")

    results: list[dict] = []

    for model_kind in MODELS:
        for train_cat in CATEGORIES:
            weight_path = find_weight_file(args.weights_dir, model_kind, train_cat)
            bundle = load_checkpoint_bundle(weight_path, model_kind, device)
            for test_cat in CATEGORIES:
                res = evaluate_pair(bundle, train_cat, test_cat, category_dirs[test_cat], device)
                results.append(res)

    print(f"\n{'=' * 78}")
    print(f"FULL COMPARISON SUMMARY - 2D PCA ({len(results)} MODEL/TRAIN/TEST COMBINATIONS)")
    print(f"{'=' * 78}")
    print(
        f"{'Model':<6} {'Train':<8} {'Test':<8} {'Correct':>10} "
        f"{'Accuracy':>10} {'Mean Lat (us)':>15} {'Spikes %':>10}"
    )
    print("-" * 78)
    for r in results:
        spk_str = f"{r['mean_spike_pct']:>9.2f}%" if r["mean_spike_pct"] is not None else f"{'N/A':>10}"
        ratio_str = f"{r['correct']}/{r['total']}"
        print(
            f"{r['model']:<6} {r['train_cat']:<8} {r['test_cat']:<8} {ratio_str:>10} "
            f"{r['accuracy']:>9.2f}% {r['mean_latency_us']:>14.1f} {spk_str}"
        )
    print("-" * 78)

    for model_label in ("CNN", "SNN"):
        print_accuracy_grid(results, model_label)

    report_best_combinations(results)


if __name__ == "__main__":
    main()
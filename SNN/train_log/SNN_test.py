#!/usr/bin/env python3

import argparse
from pathlib import Path
import time

import numpy as np
import torch
import torch.nn as nn

from imu_to_spikes import CLASS_FOLDER_ALIASES, batch_encode_delta_spikes

EXTRA_CLASS_ALIASES = {
    "square": {"square", "squares", "quadrato", "quadrati"},
    "circle": {"circle", "circles", "cerchio", "cerchi"},
    "inf": {"inf", "infinity", "infinito"},
    "straight_line": {
        "straight_line", "straight", "line", "linea", "retta",
        "tri", "triangle", "triangles", "triangolo", "triangoli",
    },
    "none": {"none", "no_gesture", "idle", "null", "unknown", "nessuno", "fermo"},
}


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
            mem = mem - spk * self.v_th  # Subtractive reset (matches training and HLS)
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


def load_snn_checkpoint(
    weight_path: Path, device: torch.device
) -> tuple[nn.Module, list[str], list[str], int, np.ndarray, np.ndarray, float]:
    """Load trained 1D-SNN weights, LIF parameters, and preprocessing metadata."""
    ckpt = torch.load(weight_path, map_location=device, weights_only=False)
    model_type = ckpt.get("model_type")
    if model_type is not None and model_type != "SpikingCNN1D":
        raise ValueError(f"Expected 'SpikingCNN1D' checkpoint, got '{model_type}'.")

    state_dict = ckpt["state_dict"]
    class_names = list(ckpt["class_names"])
    feature_cols = list(ckpt["feature_cols"])
    in_channels = len(feature_cols)
    in_spike_channels = int(ckpt.get("in_spike_channels", in_channels * 2))
    seq_len = int(ckpt["seq_len"])
    conv_blocks = ckpt["conv_blocks"]

    lif_beta = float(ckpt["lif_beta"])
    lif_v_th = float(ckpt["lif_v_th"])
    dense_lif_steps = int(ckpt["dense_lif_steps"])
    delta_thresh = float(ckpt["delta_thresh"])

    # Infer BatchNorm and dense head layout directly from state_dict keys and shapes
    use_bn = any(k.endswith(".running_mean") for k in state_dict)
    dense_units = int(state_dict["classifier.2.weight"].shape[0]) if "classifier.5.weight" in state_dict else 0

    model = SpikingCNN1D(
        in_channels=in_spike_channels,
        seq_len=seq_len,
        num_classes=len(class_names),
        conv_blocks=conv_blocks,
        lif_beta=lif_beta,
        lif_v_th=lif_v_th,
        dense_lif_steps=dense_lif_steps,
        dense_units=dense_units,
        use_batch_norm=use_bn,
    ).to(device)
    model.load_state_dict(state_dict)
    model.eval()

    norm_mean = np.asarray(ckpt["norm_mean"], dtype=np.float32).reshape(1, in_channels, 1)
    norm_std = np.asarray(ckpt["norm_std"], dtype=np.float32).reshape(1, in_channels, 1)
    return model, class_names, feature_cols, seq_len, norm_mean, norm_std, delta_thresh


def resample_array(raw: np.ndarray, seq_len: int) -> np.ndarray:
    """Linearly resample an (N, C) array to shape (1, C, seq_len)."""
    u_orig = np.linspace(0.0, 1.0, len(raw))
    u_target = np.linspace(0.0, 1.0, seq_len)

    resampled = np.stack(
        [np.interp(u_target, u_orig, raw[:, c]) for c in range(raw.shape[1])],
        axis=0,
    ).astype(np.float32)

    return resampled[np.newaxis, :, :]


def rows_to_tensor(rows: list[list[float]], in_channels: int, seq_len: int) -> np.ndarray:
    """Resample [t, ax, ay, az, wx, wy, wz] rows to shape (1, in_channels, seq_len)."""
    raw = np.asarray(rows, dtype=np.float32)[:, 1:1 + in_channels]
    return resample_array(raw, seq_len)


def load_csv_tensor(csv_path: Path, feature_cols: list[str], seq_len: int) -> np.ndarray | None:
    """Load a semicolon-separated IMU CSV ('.' or ',' decimals) and resample to (1, C, seq_len)."""
    rows: list[list[float]] = []
    col_indices: list[int] | None = None

    with csv_path.open("r", encoding="utf-8", errors="replace", newline="") as f:
        for raw_line in f:
            line = raw_line.strip()
            if not line or line.startswith("#"):
                continue

            parts = [p.strip() for p in line.split(";")]
            if col_indices is None:
                if not all(col in parts for col in feature_cols):
                    return None
                col_indices = [parts.index(col) for col in feature_cols]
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
    #       to match the preprocessing used during training.
    raw = np.asarray(rows, dtype=np.float32)
    return resample_array(raw, seq_len)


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


def predict_local(
    model: nn.Module,
    sample_batch: np.ndarray,
    norm_mean: np.ndarray,
    norm_std: np.ndarray,
    delta_thresh: float,
    device: torch.device,
) -> tuple[int, float, np.ndarray, float]:
    """Standardize, delta-encode into spikes, run SNN forward pass, and return metrics."""
    x_norm = (sample_batch - norm_mean) / norm_std

    # Measure both spike encoding and SNN inference (matches the FPGA pipeline)
    t0 = time.perf_counter()
    x_spk = np.asarray(
        batch_encode_delta_spikes(x_norm, delta_thresh=delta_thresh),
        dtype=np.float32,
    )
    x_tensor = torch.from_numpy(x_spk).to(device)
    with torch.no_grad():
        logits_tensor = model(x_tensor)
    t1 = time.perf_counter()

    logits = logits_tensor.squeeze(0).cpu().numpy()
    pred = int(np.argmax(logits))
    time_us = (t1 - t0) * 1e6
    spike_pct = float(x_spk.mean() * 100.0)
    return pred, time_us, logits, spike_pct


def format_logits(logits: np.ndarray, class_names: list[str]) -> str:
    """Format class logits as a readable single-line string."""
    return " | ".join(
        f"{name}: {float(val):+.3f}" for name, val in zip(class_names, logits)
    )


def print_confusion_matrix(cm: np.ndarray, class_names: list[str]) -> None:
    """Print confusion matrix counts and per-class accuracy."""
    print("\n=== MATRICE DI CONFUSIONE (LOCAL SNN PYTORCH TEST) ===")
    col_w = max(14, max(len(c) for c in class_names) + 2)
    header = f"{'Reale \\ Pred':<{col_w}}" + "".join(f"{c:>{col_w}}" for c in class_names) + f"{'Acc %':>{col_w}}"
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


def evaluate_directory(
    data_dir: Path,
    model: nn.Module,
    class_names: list[str],
    feature_cols: list[str],
    seq_len: int,
    norm_mean: np.ndarray,
    norm_std: np.ndarray,
    delta_thresh: float,
    device: torch.device,
) -> None:
    """Evaluate all labeled CSV subfolders under data_dir and print the confusion matrix."""
    if not data_dir.is_dir():
        raise FileNotFoundError(f"Dataset directory not found: '{data_dir}'")

    subfolders = sorted(p for p in data_dir.iterdir() if p.is_dir())
    if not subfolders:
        raise ValueError(f"No class subfolders found inside '{data_dir}'")

    cm = np.zeros((len(class_names), len(class_names)), dtype=int)
    latencies_us: list[float] = []
    total = 0
    correct = 0
    matched_folders = 0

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
            sample_batch = load_csv_tensor(csv_path, feature_cols, seq_len)
            if sample_batch is None:
                continue

            pred, time_us, _, spike_pct = predict_local(
                model, sample_batch, norm_mean, norm_std, delta_thresh, device
            )
            latencies_us.append(time_us)
            folder_spikes.append(spike_pct)

            total += 1
            folder_total += 1
            cm[true_label, pred] += 1
            if pred == true_label:
                correct += 1
                folder_correct += 1

        acc = 100.0 * folder_correct / folder_total if folder_total > 0 else 0.0
        avg_spk = float(np.mean(folder_spikes)) if folder_spikes else 0.0
        print(
            f"Folder '{folder.name:<15}' ({class_names[true_label]:<13}): "
            f"{folder_correct}/{folder_total} ({acc:.2f}%) | spikes={avg_spk:5.2f}%"
        )

    if matched_folders == 0:
        raise ValueError(f"No subfolders matched model classes {class_names}")

    print("\n=====================================")
    print(" RISULTATI FINALI SNN PYTORCH")
    print("=====================================")
    print(f"Totale campioni : {total}")
    print(f"Corretti        : {correct}")
    if total > 0:
        print(f"Accuratezza     : {100.0 * correct / total:.2f}%")
        print(
            f"Latenza PC      : media {np.mean(latencies_us):.1f} us "
            f"(min {np.min(latencies_us):.1f} us, max {np.max(latencies_us):.1f} us)"
        )

    print_confusion_matrix(cm, class_names)


def run_live_mode(
    url_arg: str | None,
    model: nn.Module,
    class_names: list[str],
    in_channels: int,
    seq_len: int,
    norm_mean: np.ndarray,
    norm_std: np.ndarray,
    delta_thresh: float,
    device: torch.device,
) -> None:
    """Run interactive ENTER-triggered live testing via phyphox."""
    from train_log import DEFAULT_URL, PhyphoxRecorder

    url = url_arg or DEFAULT_URL
    recorder = PhyphoxRecorder(url)
    recorder.start_background_poll()

    print(f"Listening on {url} (local PC SNN inference, no FPGA/UART)")
    print("Make sure PLAY is active in phyphox. Press Ctrl+C to quit.\n")

    try:
        while True:
            input("Press ENTER to START recording...")
            recorder.begin_gesture()
            t0 = time.monotonic()

            input("  >>> RECORDING... Press ENTER to STOP and run local SNN.")
            rows = recorder.end_gesture()
            elapsed = time.monotonic() - t0

            if len(rows) < 2:
                print("  [!] Too few samples captured. Retry.\n")
                continue

            sample_batch = rows_to_tensor(rows, in_channels, seq_len)
            pred, time_us, logits, spike_pct = predict_local(
                model, sample_batch, norm_mean, norm_std, delta_thresh, device
            )

            label = class_names[pred] if 0 <= pred < len(class_names) else f"unknown({pred})"
            sorted_logits = np.sort(logits)
            margin = float(sorted_logits[-1] - sorted_logits[-2]) if len(sorted_logits) >= 2 else 0.0

            print(
                f"  [RESULT] {label:<13} (id={pred}) | "
                f"margin={margin:.3f} | spikes={spike_pct:5.2f}% | "
                f"{len(rows)} samples ({elapsed:.2f}s) | PC: {time_us:.1f} us"
            )
            print(f"  [LOGITS] {format_logits(logits, class_names)}\n")

    except KeyboardInterrupt:
        print("\nExiting local SNN live tester.")
    finally:
        recorder.stop_background_poll()


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Local 1D-SNN tester: evaluate a dataset folder or run live phyphox inference."
    )
    parser.add_argument("weights", help="Path to SNN PyTorch checkpoint file")
    parser.add_argument(
        "data_dir",
        nargs="?",
        default=None,
        help="Optional root dataset folder with class subfolders to compute confusion matrix",
    )
    parser.add_argument(
        "-u", "--url",
        default=None,
        help="phyphox URL for live mode (defaults to train_log.DEFAULT_URL)",
    )
    args = parser.parse_args()

    weight_path = Path(args.weights)
    if not weight_path.is_file():
        raise FileNotFoundError(f"Checkpoint file not found: '{weight_path}'")

    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    model, class_names, feature_cols, seq_len, norm_mean, norm_std, delta_thresh = load_snn_checkpoint(
        weight_path, device
    )
    print(
        f"Loaded '{weight_path}' on {device} | classes={class_names} | "
        f"input=({len(feature_cols)}, {seq_len}) | delta_thresh={delta_thresh}"
    )

    if args.data_dir is not None:
        evaluate_directory(
            Path(args.data_dir), model, class_names, feature_cols, seq_len, norm_mean, norm_std, delta_thresh, device
        )
    else:
        run_live_mode(
            args.url, model, class_names, len(feature_cols), seq_len, norm_mean, norm_std, delta_thresh, device
        )


if __name__ == "__main__":
    main()
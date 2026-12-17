import argparse
from pathlib import Path
import numpy as np
import pandas as pd
import torch
import torch.nn as nn

# Bilingual aliases to map subfolder names to training class names automatically
CLASS_ALIASES = {
    "circle": {"circle", "circles", "cerchio", "cerchi"},
    "square": {"square", "squares", "quadrato", "quadrati"},
    "triangle": {"tri", "triangle", "triangles", "triangolo", "triangoli"},
    "infinity": {"inf", "infinity", "infinito"},
}


class FlexibleCNN1D(nn.Module):
    def __init__(
        self,
        in_channels: int,
        seq_len: int,
        num_classes: int,
        conv_blocks: list[dict],
        use_batch_norm: bool = True,
        use_global_avg_pool: bool = True,
        dense_units: int = 32,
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

        head = [nn.Flatten(), nn.Dropout(0.0)]
        if dense_units > 0:
            head.extend([
                nn.Linear(flat_dim, dense_units),
                nn.ReLU(),
                nn.Dropout(0.0),
                nn.Linear(dense_units, num_classes),
            ])
        else:
            head.append(nn.Linear(flat_dim, num_classes))

        self.classifier = nn.Sequential(*head)

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        return self.classifier(self.features(x))


def infer_architecture_flags(state_dict: dict, conv_blocks: list[dict]):
    """Infer BatchNorm, GAP, and Dense configuration directly from state_dict keys."""
    use_bn = any("running_mean" in k for k in state_dict.keys())
    first_linear_w = state_dict["classifier.2.weight"]
    last_conv_filters = conv_blocks[-1]["filters"]
    use_gap = first_linear_w.shape[1] == last_conv_filters
    dense_units = first_linear_w.shape[0] if "classifier.5.weight" in state_dict else 0
    return use_bn, use_gap, dense_units


def load_and_resample_csv(file_path: Path, seq_len: int, feature_cols: list[str]) -> np.ndarray | None:
    df = pd.read_csv(file_path, sep=";", decimal=",", comment="#")
    df = df.dropna(axis=1, how="all")

    if len(df) < 2 or not all(col in df.columns for col in feature_cols):
        return None

    raw = df[feature_cols].to_numpy(dtype=np.float32)
    u_orig = np.linspace(0.0, 1.0, len(raw))
    u_target = np.linspace(0.0, 1.0, seq_len)

    resampled = np.stack(
        [np.interp(u_target, u_orig, raw[:, c]) for c in range(raw.shape[1])],
        axis=0,
    )
    return resampled.astype(np.float32)


def resolve_label(folder_name: str, class_names: list[str]) -> int:
    """Match a subfolder name (e.g. 'inf', 'tri_test') to its index in class_names."""
    clean_name = folder_name.lower()
    for suffix in ("_test", "_val", "_augmented", "_data"):
        clean_name = clean_name.replace(suffix, "")

    for idx, cls in enumerate(class_names):
        cls_low = cls.lower()
        if clean_name == cls_low or clean_name in cls_low or cls_low in clean_name:
            return idx

    for alias_group in CLASS_ALIASES.values():
        if clean_name in alias_group:
            for idx, cls in enumerate(class_names):
                if cls.lower() in alias_group:
                    return idx

    raise ValueError(
        f"Cannot match folder '{folder_name}' to trained classes {class_names}."
    )


def print_confusion_matrix(y_true: np.ndarray, y_pred: np.ndarray, class_names: list[str]):
    num_classes = len(class_names)
    cm = np.zeros((num_classes, num_classes), dtype=int)
    for t, p in zip(y_true, y_pred):
        cm[t, p] += 1

    print("\n=== MATRICE DI CONFUSIONE (TEST ESTERNO) ===")
    col_width = max(12, max(len(c) for c in class_names) + 2)
    header = f"{'Reale \\ Pred':<{col_width}}" + "".join(f"{c:>{col_width}}" for c in class_names) + f"{'Acc %':>{col_width}}"
    print(header)
    print("-" * len(header))

    for i, name in enumerate(class_names):
        row_sum = cm[i].sum()
        row_acc = 100.0 * cm[i, i] / max(1, row_sum)
        row_str = f"{name:<{col_width}}" + "".join(f"{cm[i, j]:>{col_width}}" for j in range(num_classes)) + f"{row_acc:>{col_width - 1}.1f}%"
        print(row_str)

    print("-" * len(header))


def main():
    parser = argparse.ArgumentParser(description="Evaluate trained 1D-CNN weights on 4-class test data.")
    parser.add_argument("-w", "--weights", default="weight", help="Path to the exported weight file")
    parser.add_argument(
        "data_dir",
        nargs="?",
        default="dati",
        help="Root folder containing the 4 category subfolders (default: 'dati')",
    )
    args = parser.parse_args()

    root_dir = Path(args.data_dir)
    if not root_dir.is_dir():
        raise FileNotFoundError(f"Root test directory not found: '{root_dir}'")

    subfolders = sorted([p for p in root_dir.iterdir() if p.is_dir()])
    if not subfolders:
        raise ValueError(f"No category subfolders found inside '{root_dir}'.")

    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    checkpoint = torch.load(args.weights, map_location=device, weights_only=False)

    class_names = checkpoint["class_names"]
    feature_cols = checkpoint["feature_cols"]
    seq_len = checkpoint["seq_len"]
    conv_blocks = checkpoint["conv_blocks"]
    norm_mean = checkpoint["norm_mean"]
    norm_std = checkpoint["norm_std"]
    state_dict = checkpoint["state_dict"]

    use_bn, use_gap, dense_units = infer_architecture_flags(state_dict, conv_blocks)
    model = FlexibleCNN1D(
        in_channels=len(feature_cols),
        seq_len=seq_len,
        num_classes=len(class_names),
        conv_blocks=conv_blocks,
        use_batch_norm=use_bn,
        use_global_avg_pool=use_gap,
        dense_units=dense_units,
    ).to(device)
    model.load_state_dict(state_dict)
    model.eval()

    all_true, all_pred = [], []
    misclassified = []

    print(f"Modello caricato da '{args.weights}' | Classi: {class_names}\n")

    for folder in subfolders:
        true_idx = resolve_label(folder.name, class_names)

        samples, file_names = [], []
        for csv_file in sorted(folder.glob("*.csv")):
            tensor_sample = load_and_resample_csv(csv_file, seq_len, feature_cols)
            if tensor_sample is not None:
                samples.append(tensor_sample)
                file_names.append(csv_file.name)

        if not samples:
            print(f"[WARNING] Nessun CSV valido trovato in '{folder}'.")
            continue

        X = (np.stack(samples, axis=0) - norm_mean) / norm_std
        with torch.no_grad():
            logits = model(torch.from_numpy(X).to(device))
            probs = torch.softmax(logits, dim=1).cpu().numpy()
            preds = probs.argmax(axis=1)

        correct = int((preds == true_idx).sum())
        total = len(preds)
        acc = 100.0 * correct / total
        print(f"Cartella '{folder.name}' (label: {class_names[true_idx]}): {correct}/{total} corrette ({acc:.2f}%)")

        for fname, pred_idx, prob_vec in zip(file_names, preds, probs):
            all_true.append(true_idx)
            all_pred.append(pred_idx)
            if pred_idx != true_idx:
                misclassified.append((folder.name, fname, class_names[true_idx], class_names[pred_idx], prob_vec[pred_idx] * 100.0))

    if not all_true:
        return

    y_true = np.array(all_true)
    y_pred = np.array(all_pred)
    total_correct = int((y_true == y_pred).sum())
    total_samples = len(y_true)

    print(f"\nTotale complessivo: {total_correct}/{total_samples} corrette ({100.0 * total_correct / total_samples:.2f}%)")
    print_confusion_matrix(y_true, y_pred, class_names)

    if misclassified:
        print("\n=== FILE CLASSIFICATI ERRONEAMENTE ===")
        for folder_name, fname, t_lbl, p_lbl, conf in misclassified:
            print(f" - {folder_name}/{fname}: Reale='{t_lbl}' | Predetto='{p_lbl}' (confidenza: {conf:.1f}%)")


if __name__ == "__main__":
    main()
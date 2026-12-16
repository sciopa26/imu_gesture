import argparse
from pathlib import Path
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import torch
import torch.nn as nn
from torch.utils.data import TensorDataset, DataLoader

# ==========================================
# DATASET & PREPROCESSING PARAMETERS
# ==========================================
SEQ_LEN = 64                                            # Fixed resampled sequence length
FEATURE_COLS = ["ax", "ay", "az", "wx", "wy", "wz"]     # IMU channels fed to the CNN
TRAIN_RATIO = 0.70                                      # 70% train, 30% test split
RANDOM_SEED = 42

# ==========================================
# 1D-CNN ARCHITECTURE (EASILY MODIFIABLE)
# ==========================================
CONV_BLOCKS = [
    {"filters": 16, "kernel_size": 5, "pool_size": 2},
    {"filters": 32, "kernel_size": 3, "pool_size": 2},
    {"filters": 64, "kernel_size": 3, "pool_size": 1},
]
USE_BATCH_NORM = True           # Can be folded into Conv1D weights for FPGA inference
USE_GLOBAL_AVG_POOL = True      # Reduces parameters compared to standard Flatten
DENSE_UNITS = 32                # Set to 0 to connect pooling directly to output layer
DROPOUT_RATE = 0.3

# ==========================================
# TRAINING PARAMETERS
# ==========================================
EPOCHS = 40
BATCH_SIZE = 32
LEARNING_RATE = 1e-3
WEIGHT_OUTPUT_PATH = "weight"


class FlexibleCNN1D(nn.Module):
    def __init__(self, in_channels: int, seq_len: int, num_classes: int):
        super().__init__()
        layers = []
        current_channels = in_channels

        # Build convolutional feature extractor from CONV_BLOCKS config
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

        # Infer flattened feature dimension automatically via dummy pass
        with torch.no_grad():
            dummy = torch.zeros(1, in_channels, seq_len)
            flat_dim = self.features(dummy).view(1, -1).shape[1]

        # Build classification head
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
        x = self.features(x)
        return self.classifier(x)


def load_and_resample_csv(file_path: Path, seq_len: int, feature_cols: list[str]) -> np.ndarray | None:
    df = pd.read_csv(file_path, sep=";", decimal=",", comment="#")
    df = df.dropna(axis=1, how="all")

    if len(df) < 2 or not all(col in df.columns for col in feature_cols):
        return None

    raw = df[feature_cols].to_numpy(dtype=np.float32)
    u_orig = np.linspace(0.0, 1.0, len(raw))
    u_target = np.linspace(0.0, 1.0, seq_len)

    # Interpolate each channel to fixed seq_len -> shape: (channels, seq_len)
    resampled = np.stack(
        [np.interp(u_target, u_orig, raw[:, c]) for c in range(raw.shape[1])],
        axis=0,
    )
    return resampled.astype(np.float32)


def load_dataset(folder_paths: list[Path], rng: np.random.Generator):
    X_train_list, y_train_list = [], []
    X_test_list, y_test_list = [], []
    class_names = []

    for label_idx, folder in enumerate(folder_paths):
        if not folder.is_dir():
            raise FileNotFoundError(f"Dataset folder not found: {folder}")

        class_name = folder.name.replace("_augmented", "")
        class_names.append(class_name)

        samples = []
        for csv_file in sorted(folder.glob("*.csv")):
            tensor_sample = load_and_resample_csv(csv_file, SEQ_LEN, FEATURE_COLS)
            if tensor_sample is not None:
                samples.append(tensor_sample)

        if not samples:
            raise ValueError(f"No valid CSV files found in {folder}")

        # Stratified 70/30 split per class
        indices = rng.permutation(len(samples))
        split_idx = int(len(samples) * TRAIN_RATIO)

        train_samples = [samples[i] for i in indices[:split_idx]]
        test_samples = [samples[i] for i in indices[split_idx:]]

        X_train_list.extend(train_samples)
        y_train_list.extend([label_idx] * len(train_samples))
        X_test_list.extend(test_samples)
        y_test_list.extend([label_idx] * len(test_samples))

    X_train = np.stack(X_train_list, axis=0)
    y_train = np.array(y_train_list, dtype=np.int64)
    X_test = np.stack(X_test_list, axis=0)
    y_test = np.array(y_test_list, dtype=np.int64)

    # Channel-wise Z-score standardization fitted strictly on training data
    mean = X_train.mean(axis=(0, 2), keepdims=True)
    std = X_train.std(axis=(0, 2), keepdims=True) + 1e-8
    X_train = (X_train - mean) / std
    X_test = (X_test - mean) / std

    return X_train, y_train, X_test, y_test, class_names, mean, std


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


def print_confusion_matrix(y_true: np.ndarray, y_pred: np.ndarray, class_names: list[str]):
    num_classes = len(class_names)
    cm = np.zeros((num_classes, num_classes), dtype=int)
    for t, p in zip(y_true, y_pred):
        cm[t, p] += 1

    print("\n=== MATRICE DI ACCURATEZZA (CONFUSION MATRIX - TEST SET) ===")
    col_width = max(12, max(len(c) for c in class_names) + 2)
    header = f"{'Reale \\ Pred':<{col_width}}" + "".join(f"{c:>{col_width}}" for c in class_names) + f"{'Acc %':>{col_width}}"
    print(header)
    print("-" * len(header))

    for i, name in enumerate(class_names):
        row_sum = cm[i].sum()
        row_acc = 100.0 * cm[i, i] / max(1, row_sum)
        row_str = f"{name:<{col_width}}" + "".join(f"{cm[i, j]:>{col_width}}" for j in range(num_classes)) + f"{row_acc:>{col_width - 1}.1f}%"
        print(row_str)

    overall_acc = 100.0 * np.trace(cm) / max(1, cm.sum())
    print("-" * len(header))
    print(f"Accuratezza totale sul Test Set: {overall_acc:.2f}%\n")


def plot_accuracy_history(train_acc: list[float], test_acc: list[float]):
    epochs = range(1, len(train_acc) + 1)
    plt.figure(figsize=(8, 5))
    plt.plot(epochs, train_acc, label="Train Accuracy", marker="o", markersize=4, lw=2)
    plt.plot(epochs, test_acc, label="Test Accuracy", marker="s", markersize=4, lw=2)
    plt.title("Accuracy vs Epochs")
    plt.xlabel("Epoch")
    plt.ylabel("Accuracy (%)")
    plt.ylim(0, 105)
    plt.grid(True, linestyle="--", alpha=0.6)
    plt.legend(loc="lower right")
    plt.tight_layout()
    plt.show()


def main():
    parser = argparse.ArgumentParser(description="Train a configurable 1D-CNN on IMU gesture folders.")
    parser.add_argument("folders", nargs="+", help="Paths to the class folders (e.g. cerchi_augmented quadrati_augmented)")
    args = parser.parse_args()

    torch.manual_seed(RANDOM_SEED)
    rng = np.random.default_rng(RANDOM_SEED)
    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")

    folder_paths = [Path(p) for p in args.folders]
    X_train, y_train, X_test, y_test, class_names, mean, std = load_dataset(folder_paths, rng)

    print(f"Classi rilevate: {class_names}")
    print(f"Campioni Train (70%): {len(X_train)} | Campioni Test (30%): {len(X_test)}\n")

    train_loader = DataLoader(
        TensorDataset(torch.from_numpy(X_train), torch.from_numpy(y_train)),
        batch_size=BATCH_SIZE,
        shuffle=True,
    )
    test_loader = DataLoader(
        TensorDataset(torch.from_numpy(X_test), torch.from_numpy(y_test)),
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
    test_acc_history = []

    # Real-time training loop
    for epoch in range(1, EPOCHS + 1):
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
        test_acc, _, _ = evaluate(model, test_loader, device)

        train_acc_history.append(train_acc)
        test_acc_history.append(test_acc)

        print(
            f"Epoch {epoch:02d}/{EPOCHS:02d} | "
            f"Loss: {train_loss:.4f} | "
            f"Train Acc: {train_acc:6.2f}% | "
            f"Test Acc: {test_acc:6.2f}%",
            flush=True,
        )

    # Final evaluation and confusion matrix
    _, y_true, y_pred = evaluate(model, test_loader, device)
    print_confusion_matrix(y_true, y_pred, class_names)

    # Export weights and preprocessing metadata to 'weight'
    torch.save(
        {
            "state_dict": model.state_dict(),
            "class_names": class_names,
            "feature_cols": FEATURE_COLS,
            "seq_len": SEQ_LEN,
            "conv_blocks": CONV_BLOCKS,
            "norm_mean": mean,
            "norm_std": std,
        },
        WEIGHT_OUTPUT_PATH,
    )
    print(f"Pesi esportati correttamente nel file '{WEIGHT_OUTPUT_PATH}'.")

    # Display accuracy curve
    plot_accuracy_history(train_acc_history, test_acc_history)


if __name__ == "__main__":
    main()
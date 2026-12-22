#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
import shutil
import subprocess
import sys
import time
from pathlib import Path

import numpy as np
import torch
from torch.utils.data import DataLoader, TensorDataset

from all_combined import (
    CATEGORIES,
    CONV_BLOCKS,
    DENSE_LIF_STEPS,
    FEATURE_COLS,
    IN_SPIKE_CHANNELS,
    LIF_BETA,
    LIF_V_TH,
    SEQ_LEN,
    FlexibleCNN1D,
    SpikingCNN1D,
    compute_per_class_accuracy,
    dataframe_to_tensor,
    evaluate,
    load_gesture_csv,
    resolve_category_dirs,
    resolve_class_csv_files,
)
from imu_to_spikes import batch_encode_delta_spikes


def copy_raw_to_unfilt(src_dir: Path, dst_root: Path) -> None:
    """Mirror raw CSV folders into <dst_root>/unfilt so all_combined.py finds all 3 categories."""
    unfilt_dir = dst_root / "unfilt"
    if unfilt_dir.exists():
        shutil.rmtree(unfilt_dir)
    unfilt_dir.mkdir(parents=True, exist_ok=True)
    for csv_path in sorted(src_dir.rglob("*")):
        if csv_path.is_file() and csv_path.suffix.lower() == ".csv":
            rel = csv_path.relative_to(src_dir)
            target = unfilt_dir / rel
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(csv_path, target)


def run_filter_step(
    raw_dir: Path,
    filtered_root: Path,
    fs: float | None,
    resample: bool,
    mode: str,
) -> None:
    """Run causal FPGA-representative FIR/IIR filtering and copy raw data into unfilt/."""
    cmd = [
        sys.executable,
        "filter.py",
        str(raw_dir),
        "-o",
        str(filtered_root),
        "--mode",
        mode,
    ]
    if fs is not None:
        cmd.extend(["--fs", str(fs)])
    if resample:
        cmd.append("--resample")

    print(f"\n[FILT] Running: {' '.join(cmd)}")
    subprocess.run(cmd, check=True)
    print(f"[FILT] Copying raw dataset into {filtered_root / 'unfilt'}")
    copy_raw_to_unfilt(raw_dir, filtered_root)


def run_train_step(
    train_filtered_root: Path,
    weight_dir: Path,
    max_epochs: int,
    seed: int,
) -> None:
    """Train all 6 models (CNN/SNN x FIR/IIR/unfilt) using all_combined.py."""
    cmd = [
        sys.executable,
        "all_combined.py",
        str(train_filtered_root),
        "-o",
        str(weight_dir),
        "--max-epochs",
        str(max_epochs),
        "--seed",
        str(seed),
    ]
    print(f"\n[TRAIN] Running: {' '.join(cmd)}")
    subprocess.run(cmd, check=True)


def build_test_tensors(
    class_files: dict[str, list[Path]],
    class_names: list[str],
    mean: np.ndarray,
    std: np.ndarray,
    trim_idle_edges: bool,
) -> tuple[np.ndarray, np.ndarray]:
    """Load and standardize held-out test CSVs using training normalization statistics."""
    X_list: list[np.ndarray] = []
    y_list: list[int] = []

    for label_idx, cls_name in enumerate(class_names):
        is_idle = cls_name.lower() in {"none", "no_gesture", "idle"}
        for csv_path in class_files[cls_name]:
            df = load_gesture_csv(
                csv_path, trim_idle_edges=trim_idle_edges, is_idle_class=is_idle
            )
            if df is None:
                continue
            tensor = dataframe_to_tensor(df, SEQ_LEN)
            if tensor is None:
                continue
            X_list.append(tensor)
            y_list.append(label_idx)

    X = np.stack(X_list, axis=0)
    y = np.array(y_list, dtype=np.int64)
    X = (X - mean) / std
    return X.astype(np.float32), y


def run_test_step(
    test_filtered_root: Path,
    weight_dir: Path,
    results_csv: Path,
) -> None:
    """Evaluate all 6 saved checkpoints on the held-out filtered test sets and write CSV."""
    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    category_dirs = resolve_category_dirs(test_filtered_root)
    rows: list[dict[str, object]] = []

    print(f"\n{'=' * 78}")
    print(f"HELD-OUT TEST EVALUATION | Device: {device}")
    print(f"{'=' * 78}")
    print(
        f"{'Model':<6} {'Filter':<8} {'Best Ep':>7} {'Eval %':>8} "
        f"{'Test %':>8} {'Spike %':>8} {'Lat ms':>8} {'Samples':>8}"
    )
    print("-" * 78)

    for cat in CATEGORIES:
        class_files = resolve_class_csv_files(category_dirs[cat])
        for model_kind in ("cnn", "snn"):
            weight_path = weight_dir / f"weight_{model_kind}_{cat}"
            if not weight_path.is_file():
                print(f"[SKIP] Missing checkpoint: {weight_path}")
                continue

            ckpt = torch.load(weight_path, map_location=device, weights_only=False)
            class_names = ckpt["class_names"]
            mean = np.asarray(ckpt["norm_mean"], dtype=np.float32)
            std = np.asarray(ckpt["norm_std"], dtype=np.float32)
            is_snn = model_kind == "snn"

            X_test, y_test = build_test_tensors(
                class_files=class_files,
                class_names=class_names,
                mean=mean,
                std=std,
                trim_idle_edges=is_snn,
            )

            spike_density = float("nan")
            if is_snn:
                delta_thresh = float(ckpt.get("delta_thresh", 0.5))
                X_test = np.asarray(
                    batch_encode_delta_spikes(X_test, delta_thresh=delta_thresh),
                    dtype=np.float32,
                )
                spike_density = float(X_test.mean() * 100.0)
                model = SpikingCNN1D(
                    ckpt.get("in_spike_channels", IN_SPIKE_CHANNELS),
                    ckpt.get("seq_len", SEQ_LEN),
                    len(class_names),
                ).to(device)
            else:
                model = FlexibleCNN1D(
                    len(ckpt.get("feature_cols", FEATURE_COLS)),
                    ckpt.get("seq_len", SEQ_LEN),
                    len(class_names),
                ).to(device)

            model.load_state_dict(ckpt["state_dict"])
            loader = DataLoader(
                TensorDataset(torch.from_numpy(X_test), torch.from_numpy(y_test)),
                batch_size=32,
                shuffle=False,
            )

            t0 = time.perf_counter()
            test_acc, y_true, y_pred = evaluate(model, loader, device)
            elapsed_ms = (time.perf_counter() - t0) * 1000.0
            lat_per_sample_ms = elapsed_ms / max(1, len(X_test))

            _, per_class = compute_per_class_accuracy(y_true, y_pred, class_names)
            best_ep = int(ckpt.get("best_epoch", 0))
            val_acc = float(ckpt.get("eval_accuracy", float("nan")))

            spike_str = f"{spike_density:7.2f}%" if is_snn else f"{'n/a':>8}"
            print(
                f"{model_kind.upper():<6} {cat:<8} {best_ep:>7d} {val_acc:>7.2f}% "
                f"{test_acc:>7.2f}% {spike_str} {lat_per_sample_ms:>7.3f} {len(X_test):>8d}"
            )

            row: dict[str, object] = {
                "model": model_kind.upper(),
                "filter": cat,
                "best_epoch": best_ep,
                "train_acc_pct": round(float(ckpt.get("best_train_accuracy", float("nan"))), 2),
                "val_acc_pct": round(val_acc, 2),
                "test_acc_pct": round(float(test_acc), 2),
                "spike_density_pct": round(spike_density, 2) if is_snn else "",
                "latency_ms_per_sample": round(lat_per_sample_ms, 4),
                "num_test_samples": len(X_test),
                "checkpoint_file": weight_path.name,
            }
            for cls_name, cls_acc in per_class.items():
                row[f"acc_{cls_name}_pct"] = round(cls_acc, 2)
            rows.append(row)

    print("-" * 78)

    if rows:
        results_csv.parent.mkdir(parents=True, exist_ok=True)
        fieldnames = list(rows[0].keys())
        with results_csv.open("w", newline="", encoding="utf-8") as f:
            writer = csv.DictWriter(f, fieldnames=fieldnames)
            writer.writeheader()
            writer.writerows(rows)
        print(f"[SAVED] Results CSV -> {results_csv.resolve()}")


def main() -> None:
    parser = argparse.ArgumentParser(
        description="End-to-end IMU gesture pipeline: filter (-filt), train (-train), test (-test)."
    )
    parser.add_argument("train_dir", type=Path, help="Raw (unfiltered) training directory")
    parser.add_argument("test_dir", type=Path, help="Raw (unfiltered) test directory")
    parser.add_argument("-filt", "--filt", action="store_true", help="Run filtering step")
    parser.add_argument("-train", "--train", action="store_true", help="Run training step")
    parser.add_argument("-test", "--test", action="store_true", help="Run test step")
    parser.add_argument(
        "--work-dir",
        type=Path,
        default=Path("pipeline_data"),
        help="Folder for filtered train/test datasets (default: pipeline_data)",
    )
    parser.add_argument(
        "--weight-dir",
        type=Path,
        default=Path("weight"),
        help="Folder for saved checkpoints (default: weight)",
    )
    parser.add_argument(
        "--results-csv",
        type=Path,
        default=Path("results_summary.csv"),
        help="Output CSV file for test metrics (default: results_summary.csv)",
    )
    parser.add_argument("--max-epochs", type=int, default=30)
    parser.add_argument("--seed", type=int, default=42)
    parser.add_argument("--fs", type=float, default=None, help="Fixed sampling rate [Hz]")
    parser.add_argument("--resample", action="store_true", help="Resample to uniform 1/fs")
    parser.add_argument("--mode", choices=("fxp", "float"), default="fxp")
    args = parser.parse_args()

    # If no task flag is provided, run all three steps
    run_all = not (args.filt or args.train or args.test)
    do_filt = args.filt or run_all
    do_train = args.train or run_all
    do_test = args.test or run_all

    train_filt_root = args.work_dir / "train_filtered"
    test_filt_root = args.work_dir / "test_filtered"

    if do_filt:
        run_filter_step(args.train_dir, train_filt_root, args.fs, args.resample, args.mode)
        run_filter_step(args.test_dir, test_filt_root, args.fs, args.resample, args.mode)

    if do_train:
        run_train_step(train_filt_root, args.weight_dir, args.max_epochs, args.seed)

    if do_test:
        run_test_step(test_filt_root, args.weight_dir, args.results_csv)


if __name__ == "__main__":
    main()

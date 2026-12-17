#!/usr/bin/env python3

import argparse
from pathlib import Path
import struct
import time

import numpy as np
import pandas as pd
import serial

# ============================================================
# CONFIGURATION
# ============================================================
DEFAULT_ROOT = Path("/home/daniele/Documents/embedded_systems/imu_gesture/SNN/train_log/test")
SERIAL_PORT = "/dev/ttyUSB1"
BAUD_RATE = 921600

IN_CHANNELS = 6
SEQ_LEN = 64
N_FLOATS = IN_CHANNELS * SEQ_LEN
TX_BYTES = N_FLOATS * 4          # 384 float32 = 1536 bytes (PS normalizes, FPGA encodes spikes)

FRAME_START = b"\xA6\x6A"
REPLY_START = 0xA5
REPLY_END = 0x5A

CLASS_NAMES = ["square", "circle", "inf", "straight_line", "none"]
FEATURE_COLS = ["ax", "ay", "az", "wx", "wy", "wz"]
ACC_COLS = ["ax", "ay", "az"]
GYRO_COLS = ["wx", "wy", "wz"]

# Edge trimming thresholds (must match train_snn.py; skipped for 'none')
TRIM_IDLE_EDGES = True
ACC_THRESH = 0.8
GYRO_THRESH = 0.5
EDGE_MARGIN_SAMPLES = 2

CLASS_ALIASES = {
    0: {"square", "squares", "quadrato", "quadrati"},
    1: {"circle", "circles", "cerchio", "cerchi"},
    2: {"inf", "infinity", "infinito"},
    3: {"straight_line", "line", "tri", "triangle", "triangles", "triangolo", "triangoli"},
    4: {"none", "no_gesture", "idle", "nessuno", "fermo"},
}


# ============================================================
# CSV PREPROCESSING (Channel-first 6x64 float32)
# ============================================================
def load_and_resample_csv(file_path: Path, is_idle_class: bool = False) -> np.ndarray | None:
    df = pd.read_csv(file_path, sep=";", comment="#").dropna(axis=1, how="all")
    df.columns = [c.strip() for c in df.columns]

    if len(df) < 2 or not all(col in df.columns for col in FEATURE_COLS):
        return None

    # Support both '.' (phyphox recorder) and ',' (Physics Toolbox) decimal separators
    for col in FEATURE_COLS:
        df[col] = (
            df[col]
            .astype(str)
            .str.strip()
            .str.replace(",", ".", regex=False)
            .astype(np.float32)
        )

    if TRIM_IDLE_EDGES and not is_idle_class:
        a_norm = np.linalg.norm(df[ACC_COLS].to_numpy(), axis=1)
        w_norm = np.linalg.norm(df[GYRO_COLS].to_numpy(), axis=1)
        active_idx = np.where((a_norm > ACC_THRESH) | (w_norm > GYRO_THRESH))[0]
        if len(active_idx) >= 2:
            start_idx = max(0, int(active_idx[0]) - EDGE_MARGIN_SAMPLES)
            end_idx = min(len(df), int(active_idx[-1]) + EDGE_MARGIN_SAMPLES + 1)
            df = df.iloc[start_idx:end_idx]

    if len(df) < 2:
        return None

    raw = df[FEATURE_COLS].to_numpy(dtype=np.float32)
    u_orig = np.linspace(0.0, 1.0, len(raw))
    u_target = np.linspace(0.0, 1.0, SEQ_LEN)

    resampled = np.stack(
        [np.interp(u_target, u_orig, raw[:, c]) for c in range(IN_CHANNELS)],
        axis=0,
    ).astype(np.float32)

    return resampled.reshape(-1)


def resolve_label(folder_name: str) -> int:
    clean = folder_name.lower()
    for suffix in ("_test", "_val", "_augmented", "_data"):
        clean = clean.replace(suffix, "")

    for idx, aliases in CLASS_ALIASES.items():
        if clean in aliases:
            return idx

    raise ValueError(f"Cannot map folder '{folder_name}' to {CLASS_NAMES}")


# ============================================================
# UART COMMUNICATION
# ============================================================
def send_series_and_get_prediction(ser: serial.Serial, sample_vec: np.ndarray) -> tuple[int, int]:
    payload = sample_vec.astype("<f4", copy=False).tobytes(order="C")
    if len(payload) != TX_BYTES:
        raise RuntimeError(f"Invalid payload size: {len(payload)} != {TX_BYTES}")

    packet = FRAME_START + struct.pack("<H", len(payload)) + payload

    ser.reset_input_buffer()
    ser.write(packet)
    ser.flush()

    # Wait for reply start byte 0xA5
    deadline = time.time() + 5.0
    found_start = False
    while time.time() < deadline:
        b = ser.read(1)
        if b and b[0] == REPLY_START:
            found_start = True
            break

    if not found_start:
        raise RuntimeError("Timeout waiting for FPGA reply start (0xA5)")

    pred_byte = ser.read(1)
    time_bytes = ser.read(4)
    end_byte = ser.read(1)

    if len(pred_byte) != 1 or len(time_bytes) != 4 or len(end_byte) != 1:
        raise RuntimeError("Incomplete FPGA reply")

    if end_byte[0] != REPLY_END:
        raise RuntimeError(f"Bad FPGA reply end byte: {end_byte!r}")

    pred = pred_byte[0]
    time_us = struct.unpack("<I", time_bytes)[0]
    return pred, time_us


# ============================================================
# REPORTING
# ============================================================
def print_confusion_matrix(cm: np.ndarray):
    print("\n=== MATRICE DI CONFUSIONE 5x5 (FPGA SNN UART HARDWARE TEST) ===")
    col_w = 15
    header = f"{'Reale \\ Pred':<{col_w}}" + "".join(f"{c:>{col_w}}" for c in CLASS_NAMES) + f"{'Acc %':>{col_w}}"
    print(header)
    print("-" * len(header))

    for i, name in enumerate(CLASS_NAMES):
        row_sum = cm[i].sum()
        row_acc = 100.0 * cm[i, i] / max(1, row_sum)
        row_str = (
            f"{name:<{col_w}}"
            + "".join(f"{cm[i, j]:>{col_w}}" for j in range(len(CLASS_NAMES)))
            + f"{row_acc:>{col_w - 1}.1f}%"
        )
        print(row_str)

    print("-" * len(header))


def main():
    parser = argparse.ArgumentParser(description="Send 5-class IMU test CSVs over UART to Pynq-Z2 SNN FPGA.")
    parser.add_argument("data_dir", nargs="?", default=str(DEFAULT_ROOT), help="Root folder with 5 class subfolders")
    parser.add_argument("-p", "--port", default=SERIAL_PORT, help=f"Serial port (default: {SERIAL_PORT})")
    parser.add_argument("-b", "--baud", type=int, default=BAUD_RATE, help=f"Baud rate (default: {BAUD_RATE})")
    args = parser.parse_args()

    root_dir = Path(args.data_dir)
    if not root_dir.is_dir():
        raise FileNotFoundError(f"Dataset directory not found: '{root_dir}'")

    subfolders = sorted([p for p in root_dir.iterdir() if p.is_dir()])
    if not subfolders:
        raise ValueError(f"No subfolders found inside '{root_dir}'")

    ser = serial.Serial(
        port=args.port,
        baudrate=args.baud,
        timeout=5,
        write_timeout=5,
        xonxoff=False,
        rtscts=False,
        dsrdtr=False,
    )
    time.sleep(0.2)
    ser.reset_input_buffer()
    ser.reset_output_buffer()

    total = 0
    correct = 0
    latencies_us = []
    confusion = np.zeros((len(CLASS_NAMES), len(CLASS_NAMES)), dtype=int)

    try:
        for folder in subfolders:
            true_label = resolve_label(folder.name)
            is_idle = (true_label == 4)
            csv_files = sorted(p for p in folder.iterdir() if p.is_file() and p.suffix.lower() == ".csv")
            folder_total = 0
            folder_correct = 0

            for csv_path in csv_files:
                sample_vec = load_and_resample_csv(csv_path, is_idle_class=is_idle)
                if sample_vec is None:
                    continue

                pred, time_us = send_series_and_get_prediction(ser, sample_vec)
                latencies_us.append(time_us)

                total += 1
                folder_total += 1
                if 0 <= pred < len(CLASS_NAMES):
                    confusion[true_label, pred] += 1
                if pred == true_label:
                    correct += 1
                    folder_correct += 1

            acc = (100.0 * folder_correct / folder_total) if folder_total > 0 else 0.0
            print(
                f"Cartella '{folder.name:<13}' ({CLASS_NAMES[true_label]:<13}): "
                f"{folder_correct}/{folder_total} ({acc:.2f}%)"
            )

    finally:
        ser.close()

    print("\n=====================================")
    print(" RISULTATI FINALI FPGA SNN")
    print("=====================================")
    print(f"Totale campioni : {total}")
    print(f"Corretti        : {correct}")
    if total > 0:
        print(f"Accuratezza     : {100.0 * correct / total:.2f}%")
        print(f"Latenza FPGA    : media {np.mean(latencies_us):.1f} us (min {np.min(latencies_us)} us, max {np.max(latencies_us)} us)")

    print_confusion_matrix(confusion)


if __name__ == "__main__":
    main()
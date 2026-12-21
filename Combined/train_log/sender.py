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
DEFAULT_ROOT = Path("/home/daniele/Documents/embedded_systems/imu_gesture/train/train_log/test")
SERIAL_PORT = "/dev/ttyUSB1"
BAUD_RATE = 921600

IN_CHANNELS = 6
SEQ_LEN = 64
N_FLOATS = IN_CHANNELS * SEQ_LEN
TX_BYTES = N_FLOATS * 4          # 384 float32 = 1536 bytes

FRAME_START = b"\xA6\x6A"
REPLY_START = 0xA5
REPLY_END = 0x5A

CLASS_NAMES = ["square", "circle", "inf", "straight_line", "none"]
N_CLASSES = len(CLASS_NAMES)
REPLY_BODY_BYTES = 1 + 4 + (N_CLASSES * 2) + 1  # pred + time_us + 5x int16 + end byte (16 bytes)

FEATURE_COLS = ["ax", "ay", "az", "wx", "wy", "wz"]

CLASS_ALIASES = {
    0: {"square", "squares", "quadrato", "quadrati"},
    1: {"circle", "circles", "cerchio", "cerchi"},
    2: {"inf", "infinity", "infinito"},
    3: {"straight_line", "straight", "line", "linea", "retta"},
    4: {"none", "idle", "null", "unknown", "nessuno"},
}


# ============================================================
# CSV PREPROCESSING (Channel-first 6x64 float32)
# ============================================================
def load_and_resample_csv(file_path: Path) -> np.ndarray | None:
    df = pd.read_csv(file_path, sep=";", decimal=",", comment="#")
    df = df.dropna(axis=1, how="all")

    if len(df) < 2 or not all(col in df.columns for col in FEATURE_COLS):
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
def send_series_and_get_prediction(
    ser: serial.Serial, sample_vec: np.ndarray
) -> tuple[int, int, np.ndarray]:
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

    # Read remaining 16 bytes: <pred u8><time_us u32 LE><5x logit i16 LE><0x5A>
    body = bytearray()
    while len(body) < REPLY_BODY_BYTES and time.time() < deadline:
        chunk = ser.read(REPLY_BODY_BYTES - len(body))
        if chunk:
            body.extend(chunk)

    if len(body) != REPLY_BODY_BYTES:
        raise RuntimeError(f"Incomplete FPGA reply: {len(body)}/{REPLY_BODY_BYTES} bytes")

    if body[-1] != REPLY_END:
        raise RuntimeError(f"Bad FPGA reply end byte: {body[-1]:#x}")

    pred, time_us, *raw_logits = struct.unpack(f"<BI{N_CLASSES}h", body[:-1])
    logits = np.asarray(raw_logits, dtype=np.float32) / 256.0  # Convert Q8.8 to float
    return pred, time_us, logits


# ============================================================
# REPORTING
# ============================================================
def print_confusion_matrix(cm: np.ndarray):
    print("\n=== MATRICE DI CONFUSIONE (FPGA UART HARDWARE TEST) ===")
    col_w = 14
    header = f"{'Reale \\ Pred':<{col_w}}" + "".join(f"{c:>{col_w}}" for c in CLASS_NAMES) + f"{'Acc %':>{col_w}}"
    print(header)
    print("-" * len(header))

    for i, name in enumerate(CLASS_NAMES):
        row_sum = cm[i].sum()
        row_acc = 100.0 * cm[i, i] / max(1, row_sum)
        row_str = (
            f"{name:<{col_w}}"
            + "".join(f"{cm[i, j]:>{col_w}}" for j in range(N_CLASSES))
            + f"{row_acc:>{col_w - 1}.1f}%"
        )
        print(row_str)

    print("-" * len(header))


def main():
    parser = argparse.ArgumentParser(description="Send 5-class IMU test CSVs over UART to Pynq-Z2 FPGA.")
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
    confusion = np.zeros((N_CLASSES, N_CLASSES), dtype=int)

    try:
        for folder in subfolders:
            true_label = resolve_label(folder.name)
            csv_files = sorted(folder.glob("*.csv"))
            folder_total = 0
            folder_correct = 0

            for csv_path in csv_files:
                sample_vec = load_and_resample_csv(csv_path)
                if sample_vec is None:
                    continue

                pred, time_us, logits = send_series_and_get_prediction(ser, sample_vec)
                latencies_us.append(time_us)

                logits_str = ", ".join(f"{name}:{val:+.3f}" for name, val in zip(CLASS_NAMES, logits))
                pred_name = CLASS_NAMES[pred] if 0 <= pred < N_CLASSES else f"id_{pred}"
                print(f"  {csv_path.name:<22} -> pred={pred_name:<13} | {time_us:5d} us | [{logits_str}]")

                total += 1
                folder_total += 1
                if 0 <= pred < N_CLASSES:
                    confusion[true_label, pred] += 1
                if pred == true_label:
                    correct += 1
                    folder_correct += 1

            acc = (100.0 * folder_correct / folder_total) if folder_total > 0 else 0.0
            print(f"Cartella '{folder.name:<13}' ({CLASS_NAMES[true_label]:<13}): {folder_correct}/{folder_total} ({acc:.2f}%)\n")

    finally:
        ser.close()

    print("=====================================")
    print(" RISULTATI FINALI FPGA")
    print("=====================================")
    print(f"Totale campioni : {total}")
    print(f"Corretti        : {correct}")
    if total > 0:
        print(f"Accuratezza     : {100.0 * correct / total:.2f}%")
        print(f"Latenza FPGA    : media {np.mean(latencies_us):.1f} us (min {np.min(latencies_us)} us, max {np.max(latencies_us)} us)")

    print_confusion_matrix(confusion)


if __name__ == "__main__":
    main()
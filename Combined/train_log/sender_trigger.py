#!/usr/bin/env python3

import argparse
import csv
from pathlib import Path
import time

import numpy as np
import serial

from sender import (
    BAUD_RATE,
    IN_CHANNELS,
    SEQ_LEN,
    SERIAL_PORT,
    send_series_and_get_prediction,
)
from train_log import DEFAULT_URL, PhyphoxRecorder

CLASS_NAMES = ["square", "circle", "inf", "straight_line", "none"]
TEST_DIR = Path("test")


def setup_test_dirs(base_dir: Path = TEST_DIR) -> None:
    """Create the test directory and one subfolder per class."""
    for name in CLASS_NAMES:
        (base_dir / name).mkdir(parents=True, exist_ok=True)


def save_capture(rows: list[list[float]], target_class: str, base_dir: Path = TEST_DIR) -> Path:
    """Save raw IMU rows as a CSV named <folder>_XX.csv inside the target class folder."""
    class_dir = base_dir / target_class
    existing = list(class_dir.glob(f"{target_class}_*.csv"))

    next_idx = 1
    if existing:
        indices = []
        for p in existing:
            suffix = p.stem.split("_")[-1]
            if suffix.isdigit():
                indices.append(int(suffix))
        if indices:
            next_idx = max(indices) + 1

    out_path = class_dir / f"{target_class}_{next_idx:02d}.csv"

    with out_path.open("w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(["t", "ax", "ay", "az", "wx", "wy", "wz"])
        writer.writerows(rows)

    return out_path


def resolve_class_input(user_input: str) -> str | None:
    """Parse user input as either a class name or its integer index."""
    cleaned = user_input.strip().lower()
    if cleaned in CLASS_NAMES:
        return cleaned
    if cleaned.isdigit():
        idx = int(cleaned)
        if 0 <= idx < len(CLASS_NAMES):
            return CLASS_NAMES[idx]
    return None


def rows_to_sample_vec(rows: list[list[float]]) -> np.ndarray:
    """Resample [t, ax, ay, az, wx, wy, wz] rows to flat channel-first (6 * 64) float32."""
    raw = np.asarray(rows, dtype=np.float32)[:, 1:7]
    u_orig = np.linspace(0.0, 1.0, len(raw))
    u_target = np.linspace(0.0, 1.0, SEQ_LEN)

    resampled = np.stack(
        [np.interp(u_target, u_orig, raw[:, c]) for c in range(IN_CHANNELS)],
        axis=0,
    ).astype(np.float32)

    return resampled.reshape(-1)


def format_logits(logits: np.ndarray) -> str:
    """Format class logits as a readable single-line string."""
    return " | ".join(
        f"{name}: {float(val):+.3f}" for name, val in zip(CLASS_NAMES, logits)
    )


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Manual ENTER-triggered live IMU sender with 5-class logits readout."
    )
    parser.add_argument("-u", "--url", default=DEFAULT_URL, help=f"phyphox URL (default: {DEFAULT_URL})")
    parser.add_argument("-p", "--port", default=SERIAL_PORT, help=f"Serial port (default: {SERIAL_PORT})")
    parser.add_argument("-b", "--baud", type=int, default=BAUD_RATE, help=f"Baud rate (default: {BAUD_RATE})")
    args = parser.parse_args()

    setup_test_dirs(TEST_DIR)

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

    recorder = PhyphoxRecorder(args.url)
    recorder.start_background_poll()

    print(f"Listening on {args.url} -> FPGA {args.port} ({args.baud} baud)")
    print(f"Saving recordings under: {TEST_DIR.resolve()}")
    print("Classes:", ", ".join(f"{i}={name}" for i, name in enumerate(CLASS_NAMES)))
    print("Make sure PLAY is active in phyphox. Press Ctrl+C to quit.\n")

    try:
        skip_start_prompt = False
        while True:
            if not skip_start_prompt:
                input("Press ENTER to START recording...")
            skip_start_prompt = False

            recorder.begin_gesture()
            t0 = time.monotonic()

            input("  >>> RECORDING... Press ENTER to STOP and send to FPGA.")
            rows = recorder.end_gesture()
            elapsed = time.monotonic() - t0

            if len(rows) < 2:
                print("  [!] Too few samples captured. Retry.\n")
                continue

            sample_vec = rows_to_sample_vec(rows)

            try:
                pred, time_us, logits = send_series_and_get_prediction(ser, sample_vec)
            except (RuntimeError, serial.SerialException) as exc:
                print(f"  [!] UART error: {exc}\n")
                continue

            label = CLASS_NAMES[pred] if 0 <= pred < len(CLASS_NAMES) else f"unknown({pred})"
            argmax_id = int(np.argmax(logits))
            sorted_logits = np.sort(logits)
            margin = float(sorted_logits[-1] - sorted_logits[-2]) if len(sorted_logits) >= 2 else 0.0
            mismatch_flag = " [MISMATCH]" if argmax_id != pred else ""

            print(
                f"  [RESULT] {label:<13} (id={pred}, argmax={argmax_id}{mismatch_flag}) | "
                f"margin={margin:.3f} | {len(rows)} samples ({elapsed:.2f}s) | FPGA: {time_us} us"
            )
            print(f"  [LOGITS] {format_logits(logits)}")

            while True:
                choice = input(
                    "  [SAVE] Type folder/id if wrong, or press ENTER if correct to start next run: "
                ).strip()

                if choice == "":
                    if label in CLASS_NAMES:
                        saved_path = save_capture(rows, label, TEST_DIR)
                        print(f"  [SAVED] Correct -> {saved_path}\n")
                    else:
                        print("  [!] Unknown predicted class, not saved.\n")
                    skip_start_prompt = True
                    break

                corrected = resolve_class_input(choice)
                if corrected is not None:
                    saved_path = save_capture(rows, corrected, TEST_DIR)
                    print(f"  [SAVED] Corrected -> {saved_path}\n")
                    break

                print(f"  [!] Invalid class '{choice}'. Valid: {', '.join(CLASS_NAMES)} (or 0-{len(CLASS_NAMES)-1}).")

    except KeyboardInterrupt:
        print("\nExiting manual live sender.")
    finally:
        recorder.stop_background_poll()
        ser.close()


if __name__ == "__main__":
    main()
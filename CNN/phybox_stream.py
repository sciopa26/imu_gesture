#!/usr/bin/env python3

import struct
import time
import numpy as np
import requests
import serial

PHYPHOX_URL = "http://192.168.1.46:8080"  # Replace with the IP shown in phyphox
SERIAL_PORT = "/dev/ttyUSB1"
BAUD_RATE = 921600

CHANNELS = ["ax", "ay", "az", "wx", "wy", "wz"]
ALL_KEYS = ["t"] + CHANNELS
CLASS_NAMES = ["square", "circle", "inf", "tri"]

SAMPLE_HEADER = b"\xA6\x6A"
REPLY_START = 0xA5
REPLY_END = 0x5A


def check_ps_replies(ser: serial.Serial) -> None:
    """Non-blocking check for 7-byte prediction frames sent back by the PS."""
    while ser.in_waiting >= 7:
        if ser.read(1)[0] != REPLY_START:
            continue
        payload = ser.read(6)
        if len(payload) == 6 and payload[5] == REPLY_END:
            pred = payload[0]
            lat_us = struct.unpack("<I", payload[1:5])[0]
            label = CLASS_NAMES[pred] if pred < len(CLASS_NAMES) else f"unknown({pred})"
            print(f"\n[FPGA] Predicted: {label:<6} | Inference latency: {lat_us} us")


def main() -> None:
    session = requests.Session()
    ser = serial.Serial(SERIAL_PORT, BAUD_RATE, timeout=0.1)
    last_t: float | None = None

    print(f"Streaming {PHYPHOX_URL} -> {SERIAL_PORT} ({BAUD_RATE} baud)...")

    try:
        while True:
            query = (
                "&".join(f"{k}=full" for k in ALL_KEYS)
                if last_t is None
                else "&".join(f"{k}={last_t}|t" for k in ALL_KEYS)
            )
            resp = session.get(f"{PHYPHOX_URL}/get?{query}", timeout=1.0).json()
            buffers = resp.get("buffer", {})

            if any(k not in buffers for k in ALL_KEYS):
                time.sleep(0.05)
                continue

            min_len = min(len(buffers[k]["buffer"]) for k in ALL_KEYS)
            if min_len == 0:
                check_ps_replies(ser)
                time.sleep(0.01)
                continue

            # Anchor timestamp cursor on first poll without flushing stale history
            if last_t is None:
                last_t = float(buffers["t"]["buffer"][min_len - 1])
                continue

            chunk = np.column_stack([buffers[k]["buffer"][:min_len] for k in ALL_KEYS])
            last_t = float(chunk[-1, 0])

            # Forward each 6-axis sample as a 26-byte frame
            for row in chunk:
                samples_f32 = row[1:7].astype("<f4")
                ser.write(SAMPLE_HEADER + samples_f32.tobytes())
            ser.flush()

            check_ps_replies(ser)
            time.sleep(0.015)

    except KeyboardInterrupt:
        print("\nStream stopped.")
    finally:
        ser.close()


if __name__ == "__main__":
    main()
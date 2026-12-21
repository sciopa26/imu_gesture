#!/usr/bin/env python3

import argparse
from pathlib import Path
import re
import threading
import time

import numpy as np
import requests

DEFAULT_URL = "http://192.168.1.46:8080"  # Replace with the IP shown in phyphox
CHANNELS = ["ax", "ay", "az", "wx", "wy", "wz"]
ALL_KEYS = ["t"] + CHANNELS


def get_next_index(out_dir: Path, class_name: str) -> int:
    """Return max numeric suffix + 1 for existing '<class_name>_<N>.csv' files."""
    pattern = re.compile(rf"^{re.escape(class_name)}_(\d+)\.csv$", re.IGNORECASE)
    max_idx = 0
    for f in out_dir.iterdir():
        if not f.is_file():
            continue
        m = pattern.match(f.name)
        if m:
            max_idx = max(max_idx, int(m.group(1)))
    return max_idx + 1


def save_csv(file_path: Path, rows: list[list[float]]) -> None:
    with file_path.open("w", encoding="utf-8") as f:
        f.write("t;ax;ay;az;wx;wy;wz\n")
        for r in rows:
            f.write(
                f"{r[0]:.6f};{r[1]:.6f};{r[2]:.6f};{r[3]:.6f};"
                f"{r[4]:.6f};{r[5]:.6f};{r[6]:.6f}\n"
            )


class PhyphoxRecorder:
    def __init__(self, base_url: str):
        self.base_url = base_url.rstrip("/")
        self.session = requests.Session()
        self.lock = threading.Lock()
        self.is_recording = False
        self.stop_event = threading.Event()
        self.recorded_rows: list[list[float]] = []
        self.last_t: float | None = None
        self.thread = threading.Thread(target=self._poll_loop, daemon=True)

    def start_background_poll(self) -> None:
        self.thread.start()

    def stop_background_poll(self) -> None:
        self.stop_event.set()
        self.thread.join(timeout=2.0)

    def begin_gesture(self) -> None:
        with self.lock:
            self.recorded_rows.clear()
            self.is_recording = True

    def end_gesture(self) -> list[list[float]]:
        with self.lock:
            self.is_recording = False
            return list(self.recorded_rows)

    def _poll_loop(self) -> None:
        while not self.stop_event.is_set():
            try:
                if self.last_t is None:
                    query = "&".join(f"{k}=full" for k in ALL_KEYS)
                else:
                    query = "&".join(f"{k}={self.last_t}|t" for k in ALL_KEYS)

                resp = self.session.get(
                    f"{self.base_url}/get?{query}", timeout=1.0
                ).json()
                buffers = resp.get("buffer", {})

                if any(k not in buffers for k in ALL_KEYS):
                    time.sleep(0.1)
                    continue

                min_len = min(len(buffers[k]["buffer"]) for k in ALL_KEYS)
                if min_len == 0:
                    time.sleep(0.02)
                    continue

                # Anchor timestamp on first valid poll without saving old buffer history
                if self.last_t is None:
                    self.last_t = float(buffers["t"]["buffer"][min_len - 1])
                    time.sleep(0.02)
                    continue

                chunk = np.column_stack(
                    [buffers[k]["buffer"][:min_len] for k in ALL_KEYS]
                )
                self.last_t = float(chunk[-1, 0])

                with self.lock:
                    if self.is_recording:
                        self.recorded_rows.extend(chunk.tolist())

            except requests.RequestException:
                # Ignore transient network hiccups while waiting
                time.sleep(0.1)

            time.sleep(0.015)  # ~33 Hz polling rate

    def last_k_samples(self, k: int) -> list[list[float]]:
        with self.lock:
            return list(self.recorded_rows[-k:])

def main() -> None:
    parser = argparse.ArgumentParser(
        description="Interactive gesture CSV recorder from phyphox over USB."
    )
    parser.add_argument(
        "class_name",
        help="Gesture class name or folder path (e.g., square, dataset/square)",
    )
    parser.add_argument(
        "-u", "--url",
        default=DEFAULT_URL,
        help=f"phyphox remote access URL (default: {DEFAULT_URL})",
    )
    args = parser.parse_args()

    out_dir = Path(args.class_name.strip())
    class_name = out_dir.resolve().name
    folder_existed = out_dir.exists()
    out_dir.mkdir(parents=True, exist_ok=True)

    # TODO: If you also store CSVs with a different prefix or zero-padding width
    #       (e.g., '_001.csv'), extend get_next_index() to parse that format too.
    file_idx = get_next_index(out_dir, class_name)
    status = "existing folder" if folder_existed else "new folder"

    recorder = PhyphoxRecorder(args.url)
    recorder.start_background_poll()

    print(f"Target folder : '{out_dir.resolve()}' ({status}, starting at #{file_idx:02d})")
    print(f"phyphox URL   : {args.url}")
    print("Make sure PLAY is active in phyphox. Press Ctrl+C to quit.\n")

    try:
        while True:
            input(f"[{class_name}_{file_idx:02d}.csv] Press ENTER to START recording...")
            recorder.begin_gesture()
            t0 = time.monotonic()

            input("  >>> RECORDING... Press ENTER to STOP and save.")
            rows = recorder.end_gesture()
            elapsed = time.monotonic() - t0

            if len(rows) < 2:
                print(
                    "  [!] Too few samples captured. Check that phyphox is playing and retry.\n"
                )
                continue

            out_file = out_dir / f"{class_name}_{file_idx:02d}.csv"
            save_csv(out_file, rows)
            print(
                f"  [OK] Saved '{out_file}' ({len(rows)} samples, {elapsed:.2f}s)\n"
            )
            file_idx += 1

    except KeyboardInterrupt:
        print("\nExiting recorder.")
    finally:
        recorder.stop_background_poll()


if __name__ == "__main__":
    main()
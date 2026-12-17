#!/usr/bin/env python3

import argparse
from collections import Counter, deque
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
from train_log import (
    DEFAULT_URL,
    PhyphoxRecorder,
    get_next_index,
    save_csv,
)

# ============================================================
# MULTI-SCALE SLIDING WINDOW & VOTING PARAMETERS
# ============================================================
SCALES = {
    "short": 50,   # ~0.75 s at 50 Hz (e.g., straight_line)
    "mid": 80,     # ~1.60 s at 50 Hz (e.g., circle, square)
    "long": 135,   # ~2.70 s at 50 Hz (e.g., inf)
}
MIN_VOTES_BY_SCALE = {
    "short": 2,
    "mid": 3,
    "long": 3,
}
MAX_WINDOW = max(SCALES.values())

HOP_SAMPLES = 8             # Stride between consecutive multi-scale evaluations
VOTE_WINDOW = 4             # Rolling prediction buffer length per scale
IDLE_CLASS_ID = 4           # Index of 'none' in CLASS_NAMES
EDGE_RATIO = 0.30           # Fraction of window checked at start/end for motion
SPAN_GYRO_THRESH = 0.35     # [rad/s] minimum mean gyro activity at boundaries
TAIL_MOTION_SAMPLES = 8     # Trailing samples checked to detect ongoing motion
COOLDOWN_S = 0.60           # Refractory period after a confirmed gesture
POLL_INTERVAL_S = 0.015

CLASS_NAMES = ["square", "circle", "inf", "straight_line", "none"]
DEFAULT_SAVE_DIR = Path("live_captures_v2")


def drain_new_rows(recorder: PhyphoxRecorder) -> list[list[float]]:
    """Atomically fetch and clear newly arrived samples from the background poller."""
    with recorder.lock:
        rows = list(recorder.recorded_rows)
        recorder.recorded_rows.clear()
    return rows


def rows_to_sample_vec(rows: list[list[float]]) -> np.ndarray:
    """Resample [t, ax, ay, az, wx, wy, wz] rows into a flat (6 * 64) float32 vector."""
    raw = np.asarray(rows, dtype=np.float32)[:, 1:7]
    u_orig = np.linspace(0.0, 1.0, len(raw))
    u_target = np.linspace(0.0, 1.0, SEQ_LEN)

    resampled = np.stack(
        [np.interp(u_target, u_orig, raw[:, c]) for c in range(IN_CHANNELS)],
        axis=0,
    ).astype(np.float32)

    return resampled.reshape(-1)


def is_currently_moving(ring_buf: deque[list[float]], tail_samples: int = TAIL_MOTION_SAMPLES) -> bool:
    """Return True if angular velocity in the latest tail samples exceeds threshold."""
    recent = list(ring_buf)[-tail_samples:]
    if len(recent) < 3:
        return False
    gyro = np.abs(np.asarray(recent, dtype=np.float32)[:, 4:7])
    return bool(np.max(np.mean(gyro, axis=0)) > SPAN_GYRO_THRESH)


def window_spans_gesture(window_rows: list[list[float]]) -> bool:
    """Verify that motion is present near both the start and end of the window."""
    gyro = np.abs(np.asarray(window_rows, dtype=np.float32)[:, 4:7])
    edge_len = max(3, int(len(gyro) * EDGE_RATIO))
    head_active = np.max(np.mean(gyro[:edge_len], axis=0)) > SPAN_GYRO_THRESH
    tail_active = np.max(np.mean(gyro[-edge_len:], axis=0)) > SPAN_GYRO_THRESH
    return bool(head_active and tail_active)


class MultiScaleVoter:
    """Evaluates nested window lengths and arbitrates from longest to shortest scale."""

    def __init__(self, vote_window: int = VOTE_WINDOW):
        self.votes = {name: deque(maxlen=vote_window) for name in SCALES}
        self.last_valid_window: dict[str, list[list[float]]] = {}

    def reset(self) -> None:
        for q in self.votes.values():
            q.clear()
        self.last_valid_window.clear()

    def update(
        self, ring_buf: deque[list[float]], infer_fn
    ) -> tuple[str, int, int, list[list[float]]] | None:
        """Run FPGA inference across eligible scales and return winning scale and class."""
        buf_list = list(ring_buf)
        last_lat = 0

        for name, w_len in SCALES.items():
            if len(buf_list) < w_len:
                continue

            sub_window = buf_list[-w_len:]
            if not window_spans_gesture(sub_window):
                self.votes[name].append(IDLE_CLASS_ID)
                continue

            pred, last_lat = infer_fn(sub_window)
            self.votes[name].append(pred)
            self.last_valid_window[name] = sub_window

        still_moving = is_currently_moving(ring_buf)

        # Coarse-to-fine arbitration: prioritize longer scales over shorter sub-gestures
        for name in ("long", "mid", "short"):
            active = [p for p in self.votes[name] if p != IDLE_CLASS_ID and 0 <= p < len(CLASS_NAMES)]
            if not active:
                continue

            top_pred, count = Counter(active).most_common(1)[0]
            if count >= MIN_VOTES_BY_SCALE[name]:
                # Hold shorter scales while motion continues so mid/long gestures can complete
                if name in ("short", "mid") and still_moving:
                    continue

                winning_window = self.last_valid_window.get(name, buf_list[-SCALES[name]:])
                self.reset()
                return name, top_pred, last_lat, winning_window

        return None


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Live IMU gesture sender v2 (Multi-Scale Sliding Window + Majority Voting)."
    )
    parser.add_argument("-u", "--url", default=DEFAULT_URL, help=f"phyphox URL (default: {DEFAULT_URL})")
    parser.add_argument("-p", "--port", default=SERIAL_PORT, help=f"Serial port (default: {SERIAL_PORT})")
    parser.add_argument("-b", "--baud", type=int, default=BAUD_RATE, help=f"Baud rate (default: {BAUD_RATE})")
    parser.add_argument("-o", "--out-dir", default=str(DEFAULT_SAVE_DIR), help="Directory for saved CSVs")
    args = parser.parse_args()

    out_dir = Path(args.out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    file_idx = get_next_index(out_dir, "gesture")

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
    recorder.begin_gesture()

    ring_buf: deque[list[float]] = deque(maxlen=MAX_WINDOW)
    voter = MultiScaleVoter(vote_window=VOTE_WINDOW)
    samples_since_hop = 0
    cooldown_until = 0.0

    def infer_window(window_rows: list[list[float]]) -> tuple[int, int]:
        sample_vec = rows_to_sample_vec(window_rows)
        return send_series_and_get_prediction(ser, sample_vec)

    print(
        f"[V2 Multi-Scale] Listening on {args.url} -> FPGA {args.port} "
        f"(scales={SCALES}, hop={HOP_SAMPLES})\n"
    )

    try:
        while True:
            new_rows = drain_new_rows(recorder)
            now = time.monotonic()

            if now < cooldown_until:
                time.sleep(POLL_INTERVAL_S)
                continue

            for row in new_rows:
                ring_buf.append(row)
                samples_since_hop += 1

                if len(ring_buf) < SCALES["short"] or samples_since_hop < HOP_SAMPLES:
                    continue

                samples_since_hop = 0
                result = voter.update(ring_buf, infer_window)

                if result is not None:
                    win_scale, top_pred, time_us, winning_rows = result
                    label = CLASS_NAMES[top_pred]
                    csv_path = out_dir / f"gesture_{file_idx:03d}.csv"
                    save_csv(csv_path, winning_rows)
                    file_idx += 1

                    print(
                        f"[CONFIRMED] Class: {label:<13} | Scale: {win_scale:<5} ({len(winning_rows):3d} smp) | "
                        f"FPGA: {time_us} us | Saved: {csv_path.name}\n"
                    )

                    ring_buf.clear()
                    samples_since_hop = 0
                    cooldown_until = time.monotonic() + COOLDOWN_S
                    drain_new_rows(recorder)
                    break

            time.sleep(POLL_INTERVAL_S)

    except KeyboardInterrupt:
        print("\nStopping live sender v2.")
    finally:
        recorder.stop_background_poll()
        ser.close()


if __name__ == "__main__":
    main()
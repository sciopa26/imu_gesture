import time
from pathlib import Path
import numpy as np
import requests

PHYPHOX_URL = "http://192.168.1.46:8080"  # Replace with the IP shown in phyphox
OUT_CSV = Path("live_imu_log.csv")
CHANNELS = ["ax", "ay", "az", "wx", "wy", "wz"]
ALL_KEYS = ["t"] + CHANNELS

session = requests.Session()


def poll_incremental(last_t: float | None) -> tuple[np.ndarray, float | None]:
    if last_t is None:
        query = "&".join(f"{k}=full" for k in ALL_KEYS)
    else:
        query = "&".join(f"{k}={last_t}|t" for k in ALL_KEYS)

    resp = session.get(f"{PHYPHOX_URL}/get?{query}", timeout=1.0).json()
    buffers = resp.get("buffer", {})

    if any(k not in buffers for k in ALL_KEYS):
        raise RuntimeError(f"Missing keys in phyphox experiment: {list(buffers.keys())}")

    min_len = min(len(buffers[k]["buffer"]) for k in ALL_KEYS)
    if min_len == 0:
        return np.empty((0, len(ALL_KEYS)), dtype=np.float64), last_t

    # On first connection, anchor cursor to current timestamp without dumping old history
    if last_t is None:
        return np.empty((0, len(ALL_KEYS)), dtype=np.float64), float(buffers["t"]["buffer"][min_len - 1])

    rows = np.column_stack([buffers[k]["buffer"][:min_len] for k in ALL_KEYS])
    new_last_t = float(rows[-1, 0])
    return rows, new_last_t


def main():
    last_t = None
    total_saved = 0

    with OUT_CSV.open("w", encoding="utf-8") as f:
        f.write("t;ax;ay;az;wx;wy;wz\n")
        f.flush()
        print(f"Connected to {PHYPHOX_URL}. Press PLAY in phyphox to stream into '{OUT_CSV}'...")

        try:
            while True:
                rows, last_t = poll_incremental(last_t)
                if len(rows) > 0:
                    for r in rows:
                        f.write(
                            f"{r[0]:.6f};{r[1]:.6f};{r[2]:.6f};{r[3]:.6f};"
                            f"{r[4]:.6f};{r[5]:.6f};{r[6]:.6f}\n"
                        )
                    f.flush()
                    total_saved += len(rows)
                    print(
                        f"Saved: {total_saved:5d} | t={rows[-1, 0]:6.2f}s | "
                        f"ax={rows[-1, 1]:+6.2f} wz={rows[-1, 6]:+6.2f}",
                        end="\r",
                    )
                time.sleep(0.05)
        except KeyboardInterrupt:
            print(f"\nStopped. Total samples saved in '{OUT_CSV}': {total_saved}")


if __name__ == "__main__":
    main()
import numpy as np
import pandas as pd
import torch

CSV_PATH = "/home/daniele/Documents/embedded_systems/imu_gesture/train/test/circle/circle_01.csv"  # Cambia con qualsiasi file di test
WEIGHT_PATH = "weight"
OUT_TXT = "sample_q8_8.txt"
FEATURE_COLS = ["ax", "ay", "az", "wx", "wy", "wz"]
SEQ_LEN = 64

ckpt = torch.load(WEIGHT_PATH, map_location="cpu", weights_only=False)
mean = ckpt["norm_mean"].reshape(-1)
inv_std = (1.0 / ckpt["norm_std"]).reshape(-1)

df = pd.read_csv(CSV_PATH, sep=";", decimal=",", comment="#").dropna(axis=1, how="all")
raw = df[FEATURE_COLS].to_numpy(dtype=np.float32)

u_orig = np.linspace(0.0, 1.0, len(raw))
u_target = np.linspace(0.0, 1.0, SEQ_LEN)

with open(OUT_TXT, "w") as f:
    for c in range(len(FEATURE_COLS)):
        interp_c = np.interp(u_target, u_orig, raw[:, c])
        z_c = (interp_c - mean[c]) * inv_std[c]
        q8_8 = np.clip(np.round(z_c * 256.0), -32768, 32767).astype(np.int16)
        for val in q8_8:
            f.write(f"{int(val) & 0xFFFF:04X}\n")

print(f"Salvati 384 campioni Q8.8 in '{OUT_TXT}'.")
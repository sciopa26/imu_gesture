#!/usr/bin/env python3

import numpy as np
import torch

WEIGHT_PATH = "train_log/snn_weight"
HEADER_OUT = "imu_snn_weights_data.h"


def format_c_array(name: str, arr: np.ndarray, c_type: str = "data_t") -> str:
    flat = arr.flatten()
    if c_type == "int":
        values = ", ".join(f"{int(v)}" for v in flat)
    else:
        values = ", ".join(f"{v:.8f}f" for v in flat)
    dims = "".join(f"[{d}]" for d in arr.shape)
    return f"const {c_type} {name}{dims} = {{{values}}};\n\n"


def fold_conv_bn(conv_w, conv_b, bn_w, bn_b, bn_mean, bn_var, eps=1e-5):
    scale = bn_w / np.sqrt(bn_var + eps)
    folded_w = conv_w * scale[:, None, None]
    folded_b = (conv_b - bn_mean) * scale + bn_b
    return folded_w, folded_b


def main():
    ckpt = torch.load(WEIGHT_PATH, map_location="cpu", weights_only=False)
    sd = {k: v.numpy() for k, v in ckpt["state_dict"].items()}

    mean = ckpt["norm_mean"].reshape(-1)
    inv_std = (1.0 / ckpt["norm_std"]).reshape(-1)
    delta_thresh = np.array([ckpt.get("delta_thresh", 0.35)], dtype=np.float32)
    lif_beta = np.array([ckpt.get("lif_beta", 0.85)], dtype=np.float32)
    lif_v_th = np.array([ckpt.get("lif_v_th", 1.0)], dtype=np.float32)
    dense_steps = int(ckpt.get("dense_lif_steps", 8))
    class_names = ckpt.get("class_names", ["square", "circle", "inf", "straight_line", "none"])

    # Fold BatchNorm1d parameters into Conv1d weights and biases
    c1_w, c1_b = fold_conv_bn(
        sd["features.0.weight"], sd["features.0.bias"],
        sd["features.1.weight"], sd["features.1.bias"],
        sd["features.1.running_mean"], sd["features.1.running_var"],
    )
    c2_w, c2_b = fold_conv_bn(
        sd["features.4.weight"], sd["features.4.bias"],
        sd["features.5.weight"], sd["features.5.bias"],
        sd["features.5.running_mean"], sd["features.5.running_var"],
    )
    c3_w, c3_b = fold_conv_bn(
        sd["features.8.weight"], sd["features.8.bias"],
        sd["features.9.weight"], sd["features.9.bias"],
        sd["features.9.running_mean"], sd["features.9.running_var"],
    )

    # Dense classifier weights (classifier.2 = Linear(64->32), classifier.5 = Linear(32->5))
    fc1_w, fc1_b = sd["classifier.2.weight"], sd["classifier.2.bias"]
    fc2_w, fc2_b = sd["classifier.5.weight"], sd["classifier.5.bias"]

    with open(HEADER_OUT, "w") as f:
        f.write("#ifndef IMU_SNN_WEIGHTS_DATA_H\n#define IMU_SNN_WEIGHTS_DATA_H\n\n")
        f.write('#include "imu_snn_weights.h"\n\n')
        f.write(f"// Classes ({len(class_names)}): {', '.join(class_names)}\n")
        f.write(f"static const int DENSE_LIF_STEPS = {dense_steps};\n\n")
        f.write("namespace weights {\n\n")
        f.write(format_c_array("NORM_MEAN", mean))
        f.write(format_c_array("NORM_INV_STD", inv_std))
        f.write(format_c_array("DELTA_THRESH", delta_thresh))
        f.write(format_c_array("LIF_BETA", lif_beta))
        f.write(format_c_array("LIF_V_TH", lif_v_th))
        f.write(format_c_array("CONV1_W", c1_w))
        f.write(format_c_array("CONV1_B", c1_b))
        f.write(format_c_array("CONV2_W", c2_w))
        f.write(format_c_array("CONV2_B", c2_b))
        f.write(format_c_array("CONV3_W", c3_w))
        f.write(format_c_array("CONV3_B", c3_b))
        f.write(format_c_array("FC1_W", fc1_w))
        f.write(format_c_array("FC1_B", fc1_b))
        f.write(format_c_array("FC2_W", fc2_w))
        f.write(format_c_array("FC2_B", fc2_b))
        f.write("} // namespace weights\n\n")
        f.write("#endif // IMU_SNN_WEIGHTS_DATA_H\n")

    print(f"Exported SNN folded weights ({len(class_names)} classes) to '{HEADER_OUT}'.")


if __name__ == "__main__":
    main()

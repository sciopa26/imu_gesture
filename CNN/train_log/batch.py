import argparse
from pathlib import Path
import numpy as np
import torch

DEFAULT_WEIGHT_PATH = "weight"
DEFAULT_HEADER_OUT = "imu_cnn_weights_data.h"
EXPECTED_NUM_CLASSES = 5


def format_c_array(name: str, arr: np.ndarray) -> str:
    flat = arr.flatten()
    values = ", ".join(f"{v:.8f}f" for v in flat)
    dims = "".join(f"[{d}]" for d in arr.shape)
    return f"const data_t {name}{dims} = {{{values}}};\n\n"


def fold_conv_bn(conv_w, conv_b, bn_w, bn_b, bn_mean, bn_var, eps=1e-5):
    scale = bn_w / np.sqrt(bn_var + eps)
    folded_w = conv_w * scale[:, None, None]
    folded_b = (conv_b - bn_mean) * scale + bn_b
    return folded_w, folded_b


def main():
    parser = argparse.ArgumentParser(
        description="Fold BatchNorm1d parameters and export 5-class 1D-CNN weights to HLS C header."
    )
    parser.add_argument(
        "-w", "--weights",
        default=DEFAULT_WEIGHT_PATH,
        help=f"Input PyTorch checkpoint path (default: '{DEFAULT_WEIGHT_PATH}')",
    )
    parser.add_argument(
        "-o", "--output",
        default=DEFAULT_HEADER_OUT,
        help=f"Output HLS header path (default: '{DEFAULT_HEADER_OUT}')",
    )
    args = parser.parse_args()

    ckpt = torch.load(args.weights, map_location="cpu", weights_only=False)
    sd = {k: v.numpy() for k, v in ckpt["state_dict"].items()}

    class_names = ckpt.get(
        "class_names", ["square", "circle", "inf", "straight_line", "none"]
    )
    mean = ckpt["norm_mean"].reshape(-1)
    inv_std = (1.0 / ckpt["norm_std"]).reshape(-1)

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

    fc1_w, fc1_b = sd["classifier.2.weight"], sd["classifier.2.bias"]
    fc2_w, fc2_b = sd["classifier.5.weight"], sd["classifier.5.bias"]

    if fc2_w.shape[0] != EXPECTED_NUM_CLASSES:
        raise ValueError(
            f"Expected {EXPECTED_NUM_CLASSES} output classes in FC2_W, got {fc2_w.shape[0]}."
        )

    out_path = Path(args.output)
    out_path.parent.mkdir(parents=True, exist_ok=True)

    with out_path.open("w", encoding="utf-8") as f:
        f.write("#ifndef IMU_CNN_WEIGHTS_DATA_H\n#define IMU_CNN_WEIGHTS_DATA_H\n\n")
        f.write('#include "imu_cnn_weights.h"\n\n')
        f.write(f"// Classes ({len(class_names)}): {', '.join(class_names)}\n\n")
        f.write("namespace weights {\n\n")
        f.write(format_c_array("NORM_MEAN", mean))
        f.write(format_c_array("NORM_INV_STD", inv_std))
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
        f.write("#endif // IMU_CNN_WEIGHTS_DATA_H\n")

    print(f"Exported {len(class_names)}-class weights to '{out_path}'.\n")
    print("// Copy these into helloworld.c:")
    print(f"static const float NORM_MEAN[6]    = {{{', '.join(f'{v:.8f}f' for v in mean)}}};")
    print(f"static const float NORM_INV_STD[6] = {{{', '.join(f'{v:.8f}f' for v in inv_std)}}};")


if __name__ == "__main__":
    main()

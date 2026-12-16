import torch

ckpt = torch.load("weight", map_location="cpu", weights_only=False)
mean = ckpt["norm_mean"].reshape(-1)
inv_std = (1.0 / ckpt["norm_std"]).reshape(-1)

print("static const float NORM_MEAN[6]    = {" + ", ".join(f"{v:.8f}f" for v in mean) + "};")
print("static const float NORM_INV_STD[6] = {" + ", ".join(f"{v:.8f}f" for v in inv_std) + "};")
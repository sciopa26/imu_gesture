#!/usr/bin/env python3
"""
Manim Community Edition animations for the 2D-PCA IMU Gesture Recognition pipeline
(PCA projection, CNN, SNN, and Pynq-Z2 hardware-in-the-loop setup).

Driven by real CSV samples loaded via the CSV_PATH environment variable
(falls back to a synthetic gesture if CSV_PATH is unset or missing).
CNN/SNN forward passes run in NumPy with deterministic demo weights.

Uses Text (Pango) instead of MathTex so no LaTeX installation is required.
Example renders:
    CSV_PATH=/path/to/square_01.csv manim -pql animation.py PCAToTwoChannelsScene
    CSV_PATH=/path/to/square_01.csv manim -pql animation.py CNN2ChannelScene
    CSV_PATH=/path/to/square_01.csv manim -pql animation.py SNN2ChannelScene
    manim -pql animation.py PynqSetupScene
"""

import os
from pathlib import Path
from manim import *
import numpy as np


# ==========================================
# GLOBAL STYLE & PIPELINE CONSTANTS
# ==========================================
BG_COLOR = "#0B0E14"
CLASSES = ["square", "circle", "inf", "straight", "none"]
PLOT_X_LEN = 8.8
PLOT_CENTER_X = 0.30
CH_COLORS = [YELLOW, ORANGE, TEAL_B]
SPIKE_IN_COLORS = [GREEN_B, RED_B, GREEN_C, RED_C]


# ==========================================
# CSV LOADING, PCA & NUMPY FORWARD HELPERS
# ==========================================
def load_csv_acc(csv_path: str | None) -> tuple[np.ndarray, str]:
    """Load 3-axis accelerometer data (N, 3) from CSV, or return a synthetic fallback."""
    if csv_path and Path(csv_path).is_file():
        with open(csv_path, "r", encoding="utf-8", errors="ignore") as f:
            lines = [ln.strip() for ln in f if ln.strip()]
        if not lines:
            raise ValueError(f"Empty CSV file: {csv_path}")

        delim = ";" if lines[0].count(";") >= lines[0].count(",") else ","
        first_tokens = lines[0].split(delim)
        try:
            [float(tok) for tok in first_tokens]
            skiprows = 0
        except ValueError:
            skiprows = 1

        raw = np.loadtxt(csv_path, delimiter=delim, skiprows=skiprows)
        if raw.ndim == 1:
            raw = raw.reshape(1, -1)
        # phyphox/filtered format: [time, ax, ay, az, wx, wy, wz]
        acc = raw[:, 1:4] if raw.shape[1] >= 4 else raw[:, :3]
        print(f"[INFO] Loaded {csv_path} | delim='{delim}' | raw_shape={raw.shape}")
        return acc.astype(float), Path(csv_path).name

    # Fallback synthetic square-like gesture if CSV_PATH is unset/missing
    t = np.linspace(0.0, 1.0, 200)
    seg = np.clip((t * 4).astype(int), 0, 3)
    pulse = np.sin(np.pi * (t * 4 - seg))
    ax = np.where(seg == 0, 0.35 * pulse, np.where(seg == 2, -0.35 * pulse, 0.0))
    ay = np.where(seg == 1, 0.35 * pulse, np.where(seg == 3, -0.35 * pulse, 0.0))
    az = np.random.default_rng(1).normal(0.0, 0.02, len(t))
    acc = np.stack([ax, ay, az], axis=1)
    print(f"[WARN] CSV_PATH not found ({csv_path!r}); using synthetic fallback.")
    return acc.astype(float), "synthetic_fallback"


def compute_pca_2d(acc: np.ndarray, target_len: int = 64) -> tuple[np.ndarray, np.ndarray, np.ndarray, np.ndarray]:
    """Center (N, 3) acceleration, compute SVD basis (v1, v2, v3), and resample 2D projection."""
    centered = acc - acc.mean(axis=0, keepdims=True)
    _, _, vt = np.linalg.svd(centered, full_matrices=False)
    v1, v2, v3 = vt[0].copy(), vt[1].copy(), vt[2].copy()
    for vec in (v1, v2):
        pivot = int(np.argmax(np.abs(vec)))
        if vec[pivot] < 0:
            vec *= -1.0

    proj = centered @ np.stack([v1, v2], axis=1)  # (N, 2)
    t_old = np.linspace(0.0, 1.0, len(proj))
    t_new = np.linspace(0.0, 1.0, target_len)
    pc1 = np.interp(t_new, t_old, proj[:, 0])
    pc2 = np.interp(t_new, t_old, proj[:, 1])
    x = np.stack([pc1, pc2], axis=0)
    peak = max(float(np.max(np.abs(x))), 1e-6)
    return 1.6 * x / peak, v1, v2, v3


def load_csv_pca_2d(csv_path: str | None, target_len: int = 64) -> tuple[np.ndarray, str]:
    """Load CSV accelerometer data and return scaled (2, target_len) PCA channels + badge label."""
    acc, name = load_csv_acc(csv_path)
    x_2d, _, _, _ = compute_pca_2d(acc, target_len=target_len)
    return x_2d, f"{name} ({len(acc)} -> {target_len} samples)"


def conv1d_same(x: np.ndarray, w: np.ndarray, b: np.ndarray) -> np.ndarray:
    """Compute 1D convolution with same-length zero padding: x=(Cin, T), w=(Cout, Cin, K)."""
    _, t_len = x.shape
    c_out, _, k = w.shape
    pad = k // 2
    xp = np.pad(x, ((0, 0), (pad, pad)), mode="constant")
    y = np.zeros((c_out, t_len), dtype=float)
    for t in range(t_len):
        y[:, t] = np.tensordot(w, xp[:, t : t + k], axes=([1, 2], [0, 1])) + b
    return y


def batchnorm_1d_demo(y: np.ndarray, gamma: float = 0.7, beta: float = 0.1) -> np.ndarray:
    """Per-channel standardization mirroring BatchNorm1d."""
    mean = y.mean(axis=1, keepdims=True)
    std = y.std(axis=1, keepdims=True) + 1e-5
    return gamma * (y - mean) / std + beta


def relu(x: np.ndarray) -> np.ndarray:
    return np.maximum(0.0, x)


def maxpool1d_2(x: np.ndarray) -> np.ndarray:
    c, t_len = x.shape
    return x.reshape(c, t_len // 2, 2).max(axis=2)


def softmax(logits: np.ndarray) -> np.ndarray:
    shifted = logits - np.max(logits)
    exp_l = np.exp(shifted)
    return exp_l / np.sum(exp_l)


def delta_encode(x: np.ndarray, threshold: float) -> np.ndarray:
    """Convert 2 continuous channels into 4 ON/OFF spike channels [pc1+, pc1-, pc2+, pc2-]."""
    d = np.diff(x, axis=1, prepend=x[:, :1])
    s = np.zeros((4, x.shape[1]), dtype=float)
    s[0] = (d[0] >= threshold).astype(float)
    s[1] = (d[0] <= -threshold).astype(float)
    s[2] = (d[1] >= threshold).astype(float)
    s[3] = (d[1] <= -threshold).astype(float)
    return s


def temporal_lif(cur: np.ndarray, beta: float = 0.80, v_th: float = 1.0) -> tuple[np.ndarray, np.ndarray]:
    """Run Temporal LIF with subtractive reset along the time axis."""
    c, t_len = cur.shape
    mem = np.zeros(c, dtype=float)
    spk = np.zeros((c, t_len), dtype=float)
    mem_pre = np.zeros((c, t_len), dtype=float)
    for t in range(t_len):
        mem = beta * mem + cur[:, t]
        mem_pre[:, t] = mem
        fired = (mem >= v_th).astype(float)
        spk[:, t] = fired
        mem = mem - fired * v_th
    return spk, mem_pre


def static_lif(x_vec: np.ndarray, steps: int = 8, beta: float = 0.85, v_th: float = 1.0) -> np.ndarray:
    """Run Static LIF for `steps` iterations and return normalized spike counts."""
    mem = np.zeros_like(x_vec)
    cnt = np.zeros_like(x_vec)
    for _ in range(steps):
        mem = beta * mem + x_vec
        fired = (mem >= v_th).astype(float)
        cnt += fired
        mem = mem - fired * v_th
    return cnt / float(steps)


def run_cnn_forward(x: np.ndarray) -> dict:
    """Deterministic NumPy forward pass matching the 2-channel 1D-CNN topology."""
    rng = np.random.default_rng(7)
    w1 = rng.normal(0.0, 0.55, (16, 2, 5))
    w2 = rng.normal(0.0, 0.35, (32, 16, 3))
    w3 = rng.normal(0.0, 0.25, (64, 32, 3))
    wd1 = rng.normal(0.0, 0.25, (32, 64))
    wd2 = rng.normal(0.0, 0.55, (5, 32))

    c1 = relu(batchnorm_1d_demo(conv1d_same(x, w1, np.zeros(16)), gamma=0.85, beta=0.20))
    p1 = maxpool1d_2(c1)
    c2 = relu(batchnorm_1d_demo(conv1d_same(p1, w2, np.zeros(32)), gamma=0.85, beta=0.20))
    p2 = maxpool1d_2(c2)
    c3 = relu(batchnorm_1d_demo(conv1d_same(p2, w3, np.zeros(64)), gamma=0.85, beta=0.20))
    gap = c3.mean(axis=1)
    dense32 = relu(wd1 @ gap + 0.15)
    logits = wd2 @ dense32
    probs = softmax(logits)
    return {
        "x": x,
        "c1": c1, "p1": p1,
        "c2": c2, "p2": p2,
        "c3": c3,
        "gap": gap, "dense32": dense32,
        "logits": logits, "probs": probs,
    }


def run_snn_forward(x: np.ndarray) -> dict:
    """Deterministic NumPy forward pass matching Delta Encoder + 2-ch SpikingCNN1D."""
    diffs = np.diff(x, axis=1, prepend=x[:, :1])
    delta_th = float(np.clip(0.80 * np.std(diffs), 0.10, 0.25))
    sp0 = delta_encode(x, delta_th)

    rng = np.random.default_rng(11)
    w1 = rng.normal(0.0, 0.50, (16, 4, 5))
    w2 = rng.normal(0.0, 0.40, (32, 16, 3))
    w3 = rng.normal(0.0, 0.35, (64, 32, 3))
    wd1 = rng.normal(0.0, 0.50, (32, 64))
    wd2 = rng.normal(0.0, 0.65, (5, 32))

    cur1 = batchnorm_1d_demo(conv1d_same(sp0, w1, np.zeros(16)), gamma=0.55, beta=0.14)
    sc1, m1 = temporal_lif(cur1, beta=0.80, v_th=1.0)
    sp1 = maxpool1d_2(sc1)

    cur2 = batchnorm_1d_demo(conv1d_same(sp1, w2, np.zeros(32)), gamma=0.55, beta=0.14)
    sc2, m2 = temporal_lif(cur2, beta=0.80, v_th=1.0)
    sp2 = maxpool1d_2(sc2)

    cur3 = batchnorm_1d_demo(conv1d_same(sp2, w3, np.zeros(64)), gamma=0.55, beta=0.14)
    sc3, m3 = temporal_lif(cur3, beta=0.80, v_th=1.0)

    gap = sc3.mean(axis=1)
    z_d1 = wd1 @ gap
    z_d1 = 0.45 * (z_d1 - z_d1.mean()) / (z_d1.std() + 1e-5) + 0.18
    dense32 = static_lif(z_d1, steps=8, beta=0.85, v_th=1.0)
    logits = wd2 @ dense32
    probs = softmax(logits)
    return {
        "x": x, "delta_th": delta_th, "sp0": sp0,
        "sc1": sc1, "m1": m1, "sp1": sp1,
        "sc2": sc2, "m2": m2, "sp2": sp2,
        "sc3": sc3, "m3": m3,
        "gap": gap, "dense32": dense32,
        "logits": logits, "probs": probs,
    }


# ==========================================
# SHARED VISUAL HELPERS
# ==========================================
def make_box(
    label: str,
    width: float,
    height: float,
    color=BLUE,
    fill_opacity: float = 0.22,
    font_size: int = 18,
    text_color=WHITE,
    corner_radius: float = 0.12,
) -> VGroup:
    """Create a labeled rounded rectangle block."""
    rect = RoundedRectangle(
        corner_radius=corner_radius,
        width=width,
        height=height,
        stroke_color=color,
        stroke_width=2.5,
        fill_color=color,
        fill_opacity=fill_opacity,
    )
    txt = Text(label, font_size=font_size, color=text_color, line_spacing=1.1)
    if txt.width > width - 0.18:
        txt.scale_to_fit_width(width - 0.18)
    if txt.height > height - 0.14:
        txt.scale_to_fit_height(height - 0.14)
    txt.move_to(rect.get_center())
    return VGroup(rect, txt)


def make_wave_plot(
    values: np.ndarray,
    x_length: float,
    y_length: float,
    color,
    label_text: str,
    y_lim: float = 2.0,
) -> tuple[VGroup, Axes]:
    """Create a compact 1D signal plot with a left-side channel label."""
    axes = Axes(
        x_range=[0, len(values) - 1, max(1, (len(values) - 1) // 4)],
        y_range=[-y_lim, y_lim, y_lim],
        x_length=x_length,
        y_length=y_length,
        tips=False,
        axis_config={"color": GREY_C, "stroke_width": 1.5, "include_ticks": False},
    )
    pts = [axes.c2p(i, float(v)) for i, v in enumerate(values)]
    curve = VMobject(color=color, stroke_width=2.6)
    curve.set_points_as_corners(pts)
    lbl = Text(label_text, font_size=16, color=color).next_to(axes, LEFT, buff=0.14)
    return VGroup(axes, curve, lbl), axes


def build_header(title_text: str, src_label: str) -> VGroup:
    """Create non-overlapping left title and right source badge."""
    title = Text(title_text, font_size=24, color=WHITE).to_corner(UL, buff=0.25)
    src_badge = Text(f"{src_label}  |  demo weights", font_size=13, color=GREY_B)
    if src_badge.width > 5.2:
        src_badge.scale_to_fit_width(5.2)
    src_badge.to_corner(UR, buff=0.28)
    src_badge.set_y(title.get_y())
    return VGroup(title, src_badge)


def build_progress_bar(stages: list[str], active_idx: int) -> VGroup:
    """Create a compact horizontal pipeline progress bar near the top of the frame."""
    items = VGroup()
    for idx, name in enumerate(stages):
        is_active = idx == active_idx
        is_done = idx < active_idx
        col = GREEN_B if is_active else (TEAL_C if is_done else GREY_D)
        fill_op = 0.35 if is_active else (0.16 if is_done else 0.08)
        rect = RoundedRectangle(
            corner_radius=0.07,
            width=1.42,
            height=0.38,
            stroke_color=col,
            stroke_width=2.2 if is_active else 1.2,
            fill_color=col,
            fill_opacity=fill_op,
        )
        txt = Text(name, font_size=13, color=WHITE if is_active else GREY_A)
        if txt.width > 1.28:
            txt.scale_to_fit_width(1.28)
        txt.move_to(rect.get_center())
        items.add(VGroup(rect, txt))
    items.arrange(RIGHT, buff=0.14).move_to(np.array([0.0, 2.86, 0.0]))
    return items


def build_wave_band(
    signals: np.ndarray,
    row_labels: list[str],
    colors: list,
    center_y: float,
    height: float = 1.82,
    y_bounds: tuple[float, float] | None = None,
    right_tag: str = "",
) -> dict:
    """Create a multi-channel Axes band with precomputed vertex lists."""
    t_len = signals.shape[1]
    if y_bounds is None:
        lo = float(np.min(signals))
        hi = float(np.max(signals))
        pad = max(0.15, 0.15 * (hi - lo))
        y_min = min(0.0, lo) - pad if lo >= -0.05 else lo - pad
        y_max = max(0.4, hi + pad)
    else:
        y_min, y_max = y_bounds

    axes = Axes(
        x_range=[0, max(1, t_len - 1), max(1, t_len // 4)],
        y_range=[y_min, y_max, max(0.5, (y_max - y_min) / 2.0)],
        x_length=PLOT_X_LEN,
        y_length=height,
        tips=False,
        axis_config={"color": GREY_C, "stroke_width": 1.4, "include_ticks": False},
    ).move_to(np.array([PLOT_CENTER_X, center_y, 0.0]))

    zero_line = DashedLine(
        axes.c2p(0, 0), axes.c2p(max(1, t_len - 1), 0),
        color=GREY_D, stroke_width=1.0, dash_length=0.08,
    )

    curves, pts_list = [], []
    for ch_idx in range(signals.shape[0]):
        pts = [axes.c2p(t, float(signals[ch_idx, t])) for t in range(t_len)]
        curve = VMobject(color=colors[ch_idx % len(colors)], stroke_width=2.4)
        curve.set_points_as_corners(pts)
        curves.append(curve)
        pts_list.append(pts)

    label_grp = VGroup(*[
        Text(lbl, font_size=14, color=colors[i % len(colors)])
        for i, lbl in enumerate(row_labels)
    ]).arrange(DOWN, aligned_edge=RIGHT, buff=0.10)
    label_grp.next_to(axes, LEFT, buff=0.20)

    group = VGroup(axes, zero_line, label_grp, *curves)
    if right_tag:
        group.add(Text(right_tag, font_size=14, color=GREY_A).next_to(axes, RIGHT, buff=0.20))

    return {
        "group": group,
        "axes": axes,
        "curves": curves,
        "pts_list": pts_list,
        "t_len": t_len,
        "height": height,
    }


def build_raster_band(
    spikes: np.ndarray,
    row_labels: list[str],
    colors: list,
    center_y: float,
    height: float = 1.80,
    right_tag: str = "",
    start_hidden: bool = False,
) -> dict:
    """Create a binary spike raster band indexed by time step for O(1) reveal during sweeps."""
    n_rows, t_len = spikes.shape
    bg = Rectangle(
        width=PLOT_X_LEN,
        height=height,
        stroke_color=GREY_C,
        stroke_width=1.4,
        fill_color=GREY_E,
        fill_opacity=0.12,
    ).move_to(np.array([PLOT_CENTER_X, center_y, 0.0]))

    x_left = bg.get_left()[0] + 0.12
    x_right = bg.get_right()[0] - 0.12
    y_top = bg.get_top()[1] - height * 0.18
    y_bot = bg.get_bottom()[1] + height * 0.18
    row_ys = np.linspace(y_top, y_bot, n_rows) if n_rows > 1 else np.array([center_y])
    tick_half = min(0.18, (height / max(1, n_rows)) * 0.34)

    baselines, labels, all_ticks = VGroup(), VGroup(), VGroup()
    ticks_by_t = [[] for _ in range(t_len)]

    for r in range(n_rows):
        col = colors[r % len(colors)]
        ry = float(row_ys[r])
        baselines.add(Line(np.array([x_left, ry, 0.0]), np.array([x_right, ry, 0.0]), color=GREY_D, stroke_width=0.9))
        lbl = Text(row_labels[r], font_size=14, color=col)
        lbl.next_to(np.array([bg.get_left()[0], ry, 0.0]), LEFT, buff=0.18)
        labels.add(lbl)
        for t in range(t_len):
            if spikes[r, t] > 0.5:
                xp = float(np.interp(t, [0, max(1, t_len - 1)], [x_left, x_right]))
                tick = Line(
                    np.array([xp, ry - tick_half, 0.0]),
                    np.array([xp, ry + tick_half, 0.0]),
                    color=col,
                    stroke_width=2.6,
                    stroke_opacity=0.0 if start_hidden else 1.0,
                )
                ticks_by_t[t].append(tick)
                all_ticks.add(tick)

    group = VGroup(bg, baselines, labels, all_ticks)
    if right_tag:
        group.add(Text(right_tag, font_size=14, color=GREY_A).next_to(bg, RIGHT, buff=0.20))

    return {
        "group": group,
        "x_left": x_left,
        "x_right": x_right,
        "t_len": t_len,
        "ticks_by_t": ticks_by_t,
    }


def make_kernel_window(
    x_left: float,
    x_right: float,
    t_len: int,
    k: int,
    center_y: float,
    height: float,
    color=GREEN_B,
) -> Rectangle:
    """Create a sliding convolution window sized to k timesteps."""
    step_w = (x_right - x_left) / max(1, t_len - 1)
    win_w = max(0.18, k * step_w)
    return Rectangle(
        width=win_w,
        height=height + 0.14,
        stroke_color=color,
        stroke_width=2.5,
        fill_color=color,
        fill_opacity=0.16,
    ).move_to(np.array([x_left, center_y, 0.0]))


def animate_final_classifier(
    scene: Scene,
    gap_vals: np.ndarray,
    dense_vals: np.ndarray,
    probs: np.ndarray,
    gap_label: str,
    dense_label: str,
):
    """Animate GAP -> Dense(32) -> Dense(5) softmax bars and highlight the top class."""
    n_gap = min(24, len(gap_vals))
    n_d = min(16, len(dense_vals))
    gap_norm = gap_vals[:n_gap] / max(float(np.max(np.abs(gap_vals[:n_gap]))), 1e-6)
    d_norm = dense_vals[:n_d] / max(float(np.max(np.abs(dense_vals[:n_d]))), 1e-6)

    def make_bar_col(vals, width, color, title_str):
        bars = VGroup()
        for v in vals:
            bg_b = Rectangle(width=width, height=0.09, stroke_width=0.6, stroke_color=GREY_D, fill_opacity=0.10)
            fill_w = max(0.03, width * float(np.clip(v, 0.0, 1.0)))
            fg_b = Rectangle(width=fill_w, height=0.09, stroke_width=0, fill_color=color, fill_opacity=0.88)
            fg_b.align_to(bg_b, LEFT)
            bars.add(VGroup(bg_b, fg_b))
        bars.arrange(DOWN, buff=0.05)
        cap = Text(title_str, font_size=15, color=color).next_to(bars, UP, buff=0.18)
        return VGroup(bars, cap)

    col_gap = make_bar_col(gap_norm, 1.45, GREEN_C, gap_label).move_to(np.array([-4.1, -0.25, 0.0]))
    col_dense = make_bar_col(d_norm, 1.45, PURPLE_B, dense_label).move_to(np.array([-0.55, -0.25, 0.0]))

    winner = int(np.argmax(probs))
    prob_rows = VGroup()
    for idx, (cls_name, p) in enumerate(zip(CLASSES, probs)):
        is_win = idx == winner
        col = GREEN_B if is_win else GREY_C
        name_txt = Text(cls_name, font_size=18, color=col)
        bar_bg = Rectangle(width=2.1, height=0.34, stroke_color=GREY_D, stroke_width=1.2, fill_opacity=0.12)
        bar_fg = Rectangle(
            width=max(0.04, 2.1 * float(p)),
            height=0.34,
            stroke_width=0,
            fill_color=col,
            fill_opacity=0.92,
        ).align_to(bar_bg, LEFT)
        pct_txt = Text(f"{p * 100:.1f}%", font_size=16, color=col)
        prob_rows.add(VGroup(name_txt, VGroup(bar_bg, bar_fg), pct_txt).arrange(RIGHT, buff=0.14))
    prob_rows.arrange(DOWN, aligned_edge=RIGHT, buff=0.22).move_to(np.array([3.65, -0.25, 0.0]))
    out_cap = Text("Dense(5) + Softmax", font_size=16, color=GREEN_B).next_to(prob_rows, UP, buff=0.20)

    a1 = Arrow(col_gap.get_right(), col_dense.get_left(), buff=0.15, color=GREY_B, stroke_width=2.4)
    a2 = Arrow(col_dense.get_right(), prob_rows.get_left(), buff=0.18, color=GREY_B, stroke_width=2.4)

    scene.play(FadeIn(col_gap, shift=RIGHT * 0.2), run_time=0.6)
    scene.play(GrowArrow(a1), FadeIn(col_dense, shift=RIGHT * 0.2), run_time=0.7)
    scene.play(GrowArrow(a2), FadeIn(out_cap), LaggedStart(*[FadeIn(r) for r in prob_rows], lag_ratio=0.10), run_time=0.9)
    scene.play(Indicate(prob_rows[winner], color=GREEN_B, scale_factor=1.08), run_time=0.9)

    note = Text(
        f"Estimated class (demo weights): '{CLASSES[winner]}' ({probs[winner] * 100:.1f}%)",
        font_size=20,
        color=GREEN_B,
    ).to_edge(DOWN, buff=0.32)
    scene.play(FadeIn(note), run_time=0.4)
    scene.wait(1.8)


# ==========================================
# SCENE 1: 6 CHANNELS -> 2 CHANNELS VIA PCA
# ==========================================
class PCAToTwoChannelsScene(ThreeDScene):
    def construct(self):
        self.camera.background_color = BG_COLOR

        # Load real CSV acceleration if CSV_PATH is provided
        acc_all, src_name = load_csv_acc(os.environ.get("CSV_PATH"))
        x_2d, v1, v2, v3 = compute_pca_2d(acc_all, target_len=64)

        title = Text("From 6 IMU Channels to 2 PCA Channels", font_size=30, color=WHITE)
        title.to_edge(UP, buff=0.32)
        src_badge = Text(src_name, font_size=14, color=GREY_B).next_to(title, DOWN, buff=0.08)
        self.add_fixed_in_frame_mobjects(title, src_badge)

        # Step 1: 6 raw channels (3 accelerometer kept, 3 gyroscope discarded)
        ch_specs = [
            ("ax  (kept)", BLUE_C),
            ("ay  (kept)", TEAL_C),
            ("az  (kept)", GREEN_C),
            ("wx  (dropped)", GREY_B),
            ("wy  (dropped)", GREY_B),
            ("wz  (dropped)", GREY_B),
        ]
        rows = VGroup(*[
            make_box(name, width=2.8, height=0.56, color=col, font_size=18)
            for name, col in ch_specs
        ]).arrange(DOWN, buff=0.16).move_to(ORIGIN + DOWN * 0.30)

        subtitle_1 = Text(
            "Step 1: Drop gyroscope (wx, wy, wz) - keep acceleration (ax, ay, az)",
            font_size=21,
            color=YELLOW_B,
        ).to_edge(DOWN, buff=0.35)

        self.add_fixed_in_frame_mobjects(rows, subtitle_1)
        self.wait(1.0)

        # Strike through and dim gyro channels
        crosses = VGroup(*[
            Line(rows[i].get_left(), rows[i].get_right(), color=RED, stroke_width=3.5)
            for i in range(3, 6)
        ])
        self.add_fixed_in_frame_mobjects(crosses)
        self.play(
            *[Create(c) for c in crosses],
            *[rows[i].animate.set_opacity(0.28) for i in range(3, 6)],
            run_time=0.9,
        )
        self.wait(0.8)
        self.play(FadeOut(rows), FadeOut(crosses), FadeOut(subtitle_1), run_time=0.6)

        # Step 2: 3D gesture trajectory -> Center -> SVD plane
        self.set_camera_orientation(phi=64 * DEGREES, theta=-48 * DEGREES)

        axes_3d = ThreeDAxes(
            x_range=[-3, 3, 1],
            y_range=[-3, 3, 1],
            z_range=[-2.5, 2.5, 1],
            x_length=6.0,
            y_length=6.0,
            z_length=4.2,
        )
        self.play(Create(axes_3d), run_time=0.8)

        # Subsample 3D cloud for responsive Cairo rendering and scale to fit ThreeDAxes
        max_dots = 60
        if len(acc_all) > max_dots:
            sub_idx = np.linspace(0, len(acc_all) - 1, max_dots, dtype=int)
            acc_sub = acc_all[sub_idx]
        else:
            acc_sub = acc_all

        acc_sub_centered = acc_sub - acc_all.mean(axis=0, keepdims=True)
        scale_3d = 2.1 / max(float(np.max(np.abs(acc_sub_centered))), 1e-6)
        pts_raw = np.clip(acc_sub * scale_3d, -2.6, 2.6)
        pts_centered = acc_sub_centered * scale_3d

        dots_raw = VGroup(*[
            Dot3D(axes_3d.c2p(*p), radius=0.055, color=BLUE_B) for p in pts_raw
        ])
        subtitle_2 = Text(
            "Step 2: 3D acceleration samples (ax, ay, az) -> Center at origin",
            font_size=21,
            color=YELLOW_B,
        ).to_edge(DOWN, buff=0.35)
        self.add_fixed_in_frame_mobjects(subtitle_2)
        self.play(LaggedStart(*[FadeIn(d) for d in dots_raw], lag_ratio=0.02), run_time=1.0)

        # Animate centering shift
        self.play(
            *[dots_raw[i].animate.move_to(axes_3d.c2p(*pts_centered[i])) for i in range(len(pts_centered))],
            run_time=1.1,
        )
        self.play(FadeOut(subtitle_2), run_time=0.3)

        # Step 3: Dominant 2D plane + eigenvectors (pc1, pc2) and dropped normal (v3)
        subtitle_3 = Text(
            "Step 3: SVD finds dominant plane (v1, v2); orthogonal axis v3 is discarded",
            font_size=20,
            color=YELLOW_B,
        ).to_edge(DOWN, buff=0.35)
        self.add_fixed_in_frame_mobjects(subtitle_3)

        s1, s2 = 2.6, 1.9
        corners = [
            axes_3d.c2p(*(s1 * v1 + s2 * v2)),
            axes_3d.c2p(*(-s1 * v1 + s2 * v2)),
            axes_3d.c2p(*(-s1 * v1 - s2 * v2)),
            axes_3d.c2p(*(s1 * v1 - s2 * v2)),
        ]
        plane = Polygon(
            *corners,
            fill_color=TEAL,
            fill_opacity=0.22,
            stroke_color=TEAL_B,
            stroke_width=2.0,
        )
        origin_pt = axes_3d.c2p(0, 0, 0)
        arrow_v1 = Arrow3D(origin_pt, axes_3d.c2p(*(2.3 * v1)), color=YELLOW)
        arrow_v2 = Arrow3D(origin_pt, axes_3d.c2p(*(1.7 * v2)), color=ORANGE)
        line_v3 = DashedLine(
            axes_3d.c2p(*(-1.3 * v3)),
            axes_3d.c2p(*(1.3 * v3)),
            color=RED,
            stroke_width=2.5,
        )
        legend = VGroup(
            Text("Yellow: pc1 (v1 - max variance)", font_size=17, color=YELLOW),
            Text("Orange: pc2 (v2 - 2nd variance)", font_size=17, color=ORANGE),
            Text("Red dashed: v3 (noise / dropped)", font_size=17, color=RED_B),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.08).to_corner(UL, buff=0.45).shift(DOWN * 0.85)
        self.add_fixed_in_frame_mobjects(legend)

        self.play(FadeIn(plane), FadeIn(arrow_v1), FadeIn(arrow_v2), Create(line_v3), run_time=1.3)

        # Project points orthogonally onto the 2D plane spanned by (v1, v2)
        proj_2d = pts_centered @ np.stack([v1, v2], axis=1)
        pts_on_plane = proj_2d @ np.stack([v1, v2], axis=0)
        self.play(
            *[
                dots_raw[i].animate.move_to(axes_3d.c2p(*pts_on_plane[i])).set_color(GREEN_B)
                for i in range(len(pts_on_plane))
            ],
            run_time=1.2,
        )

        # Orbit briefly to show the flattened plane geometry clearly
        self.begin_ambient_camera_rotation(rate=0.35)
        self.wait(2.2)
        self.stop_ambient_camera_rotation()

        # Transition to final 2D projected waveforms (pc1, pc2)
        self.play(
            FadeOut(axes_3d),
            FadeOut(dots_raw),
            FadeOut(plane),
            FadeOut(arrow_v1),
            FadeOut(arrow_v2),
            FadeOut(line_v3),
            FadeOut(legend),
            FadeOut(subtitle_3),
            run_time=0.8,
        )

        y_lim = max(1.9, float(np.max(np.abs(x_2d))) * 1.15)
        plot1, _ = make_wave_plot(x_2d[0], 7.6, 1.8, YELLOW, "pc1 (64)", y_lim=y_lim)
        plot2, _ = make_wave_plot(x_2d[1], 7.6, 1.8, ORANGE, "pc2 (64)", y_lim=y_lim)
        plots = VGroup(plot1, plot2).arrange(DOWN, buff=0.55).move_to(ORIGIN + DOWN * 0.20)
        final_note = Text(
            "Output tensor: (2, 64) -> 66% fewer input channels for CNN / SNN",
            font_size=21,
            color=GREEN_B,
        ).to_edge(DOWN, buff=0.4)

        self.add_fixed_in_frame_mobjects(plots, final_note)
        self.wait(2.2)


# ==========================================
# SCENE 2: 1D-CNN SLIDING WINDOW ON REAL CSV
# ==========================================
class CNN2ChannelScene(Scene):
    def construct(self):
        self.camera.background_color = BG_COLOR
        x_2d, src_label = load_csv_pca_2d(os.environ.get("CSV_PATH"), target_len=64)
        out = run_cnn_forward(x_2d)

        stages = ["Input (2,64)", "Conv1 k=5", "Conv2 k=3", "Conv3 k=3", "GAP + Dense"]
        header = build_header("1D-CNN Forward Pass (2 PCA Channels)", src_label)
        self.play(Write(header[0]), FadeIn(header[1]), run_time=0.6)

        def run_conv_stage(
            stage_idx: int,
            in_data: np.ndarray,
            in_labels: list[str],
            in_colors: list,
            in_tag: str,
            conv_data: np.ndarray,
            conv_tag: str,
            kernel_size: int,
            caption_text: str,
            pooled_data: np.ndarray | None = None,
            pooled_tag: str = "",
            sweep_time: float = 2.6,
        ):
            prog = build_progress_bar(stages, stage_idx)
            # Show the 3 channels with highest variance for clarity
            out_idx = np.argsort(-np.var(conv_data, axis=1))[:3]
            out_labels = [f"ch{i}" for i in out_idx]

            in_band = build_wave_band(in_data, in_labels, in_colors, center_y=1.18, height=1.82, right_tag=in_tag)
            out_band = build_wave_band(conv_data[out_idx], out_labels, CH_COLORS, center_y=-1.68, height=1.82, right_tag=conv_tag)
            for c in out_band["curves"]:
                c.set_points_as_corners([c.get_start(), c.get_start()])

            cap = Text(caption_text, font_size=18, color=YELLOW_B).to_edge(DOWN, buff=0.30)
            mid_arrow = Arrow(
                np.array([PLOT_CENTER_X, 0.22, 0.0]),
                np.array([PLOT_CENTER_X, -0.72, 0.0]),
                buff=0.04, color=GREEN_B, stroke_width=2.6,
            )
            k_lbl = Text(f"Conv1D k={kernel_size} + BN + ReLU", font_size=15, color=GREEN_B).next_to(mid_arrow, RIGHT, buff=0.14)

            self.play(FadeIn(prog), FadeIn(in_band["group"]), FadeIn(out_band["group"]), FadeIn(cap), run_time=0.65)
            self.play(GrowArrow(mid_arrow), FadeIn(k_lbl), run_time=0.4)

            t_len = in_band["t_len"]
            x_left = in_band["axes"].c2p(0, 0)[0]
            x_right = in_band["axes"].c2p(max(1, t_len - 1), 0)[0]
            win = make_kernel_window(x_left, x_right, t_len, kernel_size, center_y=1.18, height=in_band["height"], color=GREEN_B)
            out_cursor = DashedLine(
                np.array([x_left, -1.68 + 0.92, 0.0]),
                np.array([x_left, -1.68 - 0.92, 0.0]),
                color=GREEN_B, stroke_width=1.8,
            )
            self.play(FadeIn(win), FadeIn(out_cursor), run_time=0.25)

            def sweep_update(_mob, alpha: float):
                idx = int(np.clip(round(alpha * (t_len - 1)), 0, t_len - 1))
                x_pos = float(np.interp(idx, [0, max(1, t_len - 1)], [x_left, x_right]))
                win.move_to(np.array([x_pos, 1.18, 0.0]))
                out_cursor.move_to(np.array([x_pos, -1.68, 0.0]))
                for ch_i, curve in enumerate(out_band["curves"]):
                    pts = out_band["pts_list"][ch_i][: idx + 1]
                    if len(pts) < 2:
                        pts = [pts[0], pts[0]]
                    curve.set_points_as_corners(pts)

            self.play(UpdateFromAlphaFunc(out_cursor, sweep_update, run_time=sweep_time, rate_func=linear))
            self.play(FadeOut(win), FadeOut(out_cursor), run_time=0.25)

            if pooled_data is not None:
                p_band = build_wave_band(pooled_data[out_idx], out_labels, CH_COLORS, center_y=-1.68, height=1.82, right_tag=pooled_tag)
                p_cap = Text(
                    f"MaxPool1D(2): time axis shrinks {t_len} -> {t_len // 2}",
                    font_size=18, color=TEAL_B,
                ).to_edge(DOWN, buff=0.30)
                self.play(FadeOut(cap), FadeIn(p_cap), ReplacementTransform(out_band["group"], p_band["group"]), run_time=0.95)
                self.wait(0.35)
                self.play(
                    FadeOut(prog), FadeOut(in_band["group"]), FadeOut(mid_arrow),
                    FadeOut(k_lbl), FadeOut(p_cap), FadeOut(p_band["group"]),
                    run_time=0.45,
                )
            else:
                self.wait(0.35)
                self.play(
                    FadeOut(prog), FadeOut(in_band["group"]), FadeOut(mid_arrow),
                    FadeOut(k_lbl), FadeOut(cap), FadeOut(out_band["group"]),
                    run_time=0.45,
                )
            return out_idx

        idx1 = run_conv_stage(
            1, out["x"], ["pc1", "pc2"], [YELLOW, ORANGE], "Input\n(2, 64)",
            out["c1"], "Conv1\n(16, 64)", 5,
            "Layer 1: k=5 window slides across (pc1, pc2) computing weighted sums + ReLU",
            pooled_data=out["p1"], pooled_tag="Pool/2\n(16, 32)", sweep_time=2.8,
        )
        idx2 = run_conv_stage(
            2, out["p1"][idx1], [f"ch{i}" for i in idx1], CH_COLORS, "3 of 16\n(16, 32)",
            out["c2"], "Conv2\n(32, 32)", 3,
            "Layer 2: k=3 window combines Layer 1 feature maps along T=32",
            pooled_data=out["p2"], pooled_tag="Pool/2\n(32, 16)", sweep_time=2.2,
        )
        run_conv_stage(
            3, out["p2"][idx2], [f"ch{i}" for i in idx2], CH_COLORS, "3 of 32\n(32, 16)",
            out["c3"], "Conv3\n(64, 16)", 3,
            "Layer 3: k=3 window extracts high-level temporal features (T=16)",
            pooled_data=None, sweep_time=1.8,
        )

        self.play(FadeIn(build_progress_bar(stages, 4)), run_time=0.4)
        animate_final_classifier(self, out["gap"], out["dense32"], out["probs"], "GAP (64,)", "Dense 32")


# ==========================================
# SCENE 3: 1D-SNN WITH DELTA SPIKE ENCODER
# ==========================================
class SNN2ChannelScene(Scene):
    def construct(self):
        self.camera.background_color = BG_COLOR
        x_2d, src_label = load_csv_pca_2d(os.environ.get("CSV_PATH"), target_len=64)
        out = run_snn_forward(x_2d)

        stages = ["Spike Enc", "SNN1 k=5", "SNN2 k=3", "SNN3 k=3", "GAP + LIF"]
        header = build_header("1D-SNN Forward Pass (Delta Encoder + LIF)", src_label)
        self.play(Write(header[0]), FadeIn(header[1]), run_time=0.6)

        # ----- STEP 0: DELTA SPIKE ENCODER (2 PCA -> 4 ON/OFF SPIKE CHANNELS) -----
        prog0 = build_progress_bar(stages, 0)
        in_band = build_wave_band(out["x"], ["pc1", "pc2"], [YELLOW, ORANGE], center_y=1.18, height=1.82, right_tag="PCA\n(2, 64)")
        raster0 = build_raster_band(
            out["sp0"], ["pc1+", "pc1-", "pc2+", "pc2-"], SPIKE_IN_COLORS,
            center_y=-1.68, height=1.86, right_tag="Spikes\n(4, 64)", start_hidden=True,
        )
        mid_arrow = Arrow(
            np.array([PLOT_CENTER_X, 0.22, 0.0]),
            np.array([PLOT_CENTER_X, -0.72, 0.0]),
            buff=0.04, color=TEAL_B, stroke_width=2.6,
        )
        enc_lbl = Text(f"Delta Encoder  |dx| >= {out['delta_th']:.2f}", font_size=15, color=TEAL_B).next_to(mid_arrow, RIGHT, buff=0.14)
        cap0 = Text("Step 0: Rising slope emits ON spike (green); falling slope emits OFF spike (red)", font_size=17, color=YELLOW_B).to_edge(DOWN, buff=0.30)

        self.play(FadeIn(prog0), FadeIn(in_band["group"]), FadeIn(raster0["group"]), FadeIn(cap0), run_time=0.65)
        self.play(GrowArrow(mid_arrow), FadeIn(enc_lbl), run_time=0.35)

        t_len0 = out["x"].shape[1]
        x_l0 = in_band["axes"].c2p(0, 0)[0]
        x_r0 = in_band["axes"].c2p(t_len0 - 1, 0)[0]
        scan_win = make_kernel_window(x_l0, x_r0, t_len0, 2, center_y=1.18, height=in_band["height"], color=TEAL_B)
        out_line = DashedLine(
            np.array([x_l0, -1.68 + 0.94, 0.0]),
            np.array([x_l0, -1.68 - 0.94, 0.0]),
            color=TEAL_B, stroke_width=1.8,
        )
        self.play(FadeIn(scan_win), FadeIn(out_line), run_time=0.2)

        revealed0 = [-1]

        def enc_update(_mob, alpha: float):
            idx = int(np.clip(round(alpha * (t_len0 - 1)), 0, t_len0 - 1))
            xp = float(np.interp(idx, [0, t_len0 - 1], [x_l0, x_r0]))
            scan_win.move_to(np.array([xp, 1.18, 0.0]))
            out_line.move_to(np.array([xp, -1.68, 0.0]))
            while revealed0[0] < idx:
                revealed0[0] += 1
                for tick in raster0["ticks_by_t"][revealed0[0]]:
                    tick.set_stroke(opacity=1.0)

        self.play(UpdateFromAlphaFunc(out_line, enc_update, run_time=2.8, rate_func=linear))
        self.wait(0.4)
        self.play(
            FadeOut(prog0), FadeOut(in_band["group"]), FadeOut(raster0["group"]),
            FadeOut(mid_arrow), FadeOut(enc_lbl), FadeOut(cap0),
            FadeOut(scan_win), FadeOut(out_line),
            run_time=0.45,
        )

        # ----- STEPS 1..3: CONV1D + TEMPORAL LIF + POOL/2 -----
        def run_snn_stage(
            stage_idx: int,
            in_spikes: np.ndarray,
            in_labels: list[str],
            in_colors: list,
            in_tag: str,
            out_spikes: np.ndarray,
            out_mem_pre: np.ndarray,
            out_tag: str,
            kernel_size: int,
            caption_text: str,
            pooled_spikes: np.ndarray | None = None,
            pooled_tag: str = "",
            sweep_time: float = 2.6,
        ):
            prog = build_progress_bar(stages, stage_idx)
            # Pick 3 channels with moderate spike density for readability
            counts = out_spikes.sum(axis=1)
            target_c = max(2.0, 0.22 * out_spikes.shape[1])
            vis_idx = np.argsort(np.abs(counts - target_c))[:3]
            mem_ch = int(vis_idx[0])

            in_band_r = build_raster_band(
                in_spikes, in_labels, in_colors,
                center_y=1.32, height=1.55, right_tag=in_tag, start_hidden=False,
            )

            t_len = out_spikes.shape[1]
            v_xs, v_ys = [], []
            for t in range(t_len):
                v_xs.append(float(t))
                v_ys.append(float(out_mem_pre[mem_ch, t]))
                if out_spikes[mem_ch, t] > 0.5:
                    v_xs.append(float(t) + 0.08)
                    v_ys.append(float(out_mem_pre[mem_ch, t] - 1.0))

            v_min = min(-0.6, float(min(v_ys)) - 0.15)
            v_max = max(1.35, float(max(v_ys)) + 0.15)
            mem_axes = Axes(
                x_range=[0, max(1, t_len - 1), max(1, t_len // 4)],
                y_range=[v_min, v_max, 1.0],
                x_length=PLOT_X_LEN,
                y_length=1.08,
                tips=False,
                axis_config={"color": GREY_C, "stroke_width": 1.2, "include_ticks": False},
            ).move_to(np.array([PLOT_CENTER_X, -0.45, 0.0]))
            th_line = DashedLine(
                mem_axes.c2p(0, 1.0), mem_axes.c2p(max(1, t_len - 1), 1.0),
                color=RED_B, stroke_width=1.6, dash_length=0.08,
            )
            th_lbl = Text("V_th=1", font_size=13, color=RED_B).next_to(th_line, RIGHT, buff=0.14)
            mem_lbl = Text(f"V_mem\nch{mem_ch}", font_size=13, color=BLUE_B).next_to(mem_axes, LEFT, buff=0.18)
            mem_pts = [mem_axes.c2p(vx, vy) for vx, vy in zip(v_xs, v_ys)]
            mem_curve = VMobject(color=BLUE_B, stroke_width=2.2)
            mem_curve.set_points_as_corners([mem_pts[0], mem_pts[0]])
            mem_group = VGroup(mem_axes, th_line, th_lbl, mem_lbl, mem_curve)

            out_band_r = build_raster_band(
                out_spikes[vis_idx], [f"ch{i}" for i in vis_idx], CH_COLORS,
                center_y=-2.02, height=1.28, right_tag=out_tag, start_hidden=True,
            )

            cap = Text(caption_text, font_size=17, color=YELLOW_B).to_edge(DOWN, buff=0.28)
            self.play(
                FadeIn(prog), FadeIn(in_band_r["group"]),
                FadeIn(mem_group), FadeIn(out_band_r["group"]), FadeIn(cap),
                run_time=0.65,
            )

            x_l, x_r = in_band_r["x_left"], in_band_r["x_right"]
            win = make_kernel_window(x_l, x_r, t_len, kernel_size, center_y=1.32, height=1.55, color=GREEN_B)
            cursor = DashedLine(
                np.array([x_l, 0.15, 0.0]), np.array([x_l, -2.68, 0.0]),
                color=GREEN_B, stroke_width=1.6,
            )
            self.play(FadeIn(win), FadeIn(cursor), run_time=0.2)

            revealed = [-1]

            def sweep_snn(_mob, alpha: float):
                idx = int(np.clip(round(alpha * (t_len - 1)), 0, t_len - 1))
                xp = float(np.interp(idx, [0, max(1, t_len - 1)], [x_l, x_r]))
                win.move_to(np.array([xp, 1.32, 0.0]))
                cursor.move_to(np.array([xp, -1.26, 0.0]))
                pts = [p for vx, p in zip(v_xs, mem_pts) if vx <= idx + 0.1]
                if len(pts) < 2:
                    pts = [mem_pts[0], mem_pts[0]]
                mem_curve.set_points_as_corners(pts)
                while revealed[0] < idx:
                    revealed[0] += 1
                    for tick in out_band_r["ticks_by_t"][revealed[0]]:
                        tick.set_stroke(opacity=1.0)

            self.play(UpdateFromAlphaFunc(cursor, sweep_snn, run_time=sweep_time, rate_func=linear))
            self.play(FadeOut(win), FadeOut(cursor), run_time=0.2)

            if pooled_spikes is not None:
                p_band = build_raster_band(
                    pooled_spikes[vis_idx], [f"ch{i}" for i in vis_idx], CH_COLORS,
                    center_y=-2.02, height=1.28, right_tag=pooled_tag, start_hidden=False,
                )
                p_cap = Text(
                    f"MaxPool1D(2) on spikes: time axis shrinks {t_len} -> {t_len // 2}",
                    font_size=17, color=TEAL_B,
                ).to_edge(DOWN, buff=0.28)
                self.play(FadeOut(cap), FadeIn(p_cap), ReplacementTransform(out_band_r["group"], p_band["group"]), run_time=0.9)
                self.wait(0.35)
                self.play(
                    FadeOut(prog), FadeOut(in_band_r["group"]), FadeOut(mem_group),
                    FadeOut(p_band["group"]), FadeOut(p_cap),
                    run_time=0.45,
                )
            else:
                self.wait(0.35)
                self.play(
                    FadeOut(prog), FadeOut(in_band_r["group"]), FadeOut(mem_group),
                    FadeOut(out_band_r["group"]), FadeOut(cap),
                    run_time=0.45,
                )
            return vis_idx

        idx1 = run_snn_stage(
            1, out["sp0"], ["pc1+", "pc1-", "pc2+", "pc2-"], SPIKE_IN_COLORS, "Spikes\n(4, 64)",
            out["sc1"], out["m1"], "SNN1\n(16, 64)", 5,
            "Layer 1: k=5 window integrates input spikes into V_mem; crossing V_th emits a spike",
            pooled_spikes=out["sp1"], pooled_tag="Pool/2\n(16, 32)", sweep_time=2.8,
        )
        idx2 = run_snn_stage(
            2, out["sp1"][idx1], [f"ch{i}" for i in idx1], CH_COLORS, "3 of 16\n(16, 32)",
            out["sc2"], out["m2"], "SNN2\n(32, 32)", 3,
            "Layer 2: k=3 window integrates Layer 1 binary spikes (T=32)",
            pooled_spikes=out["sp2"], pooled_tag="Pool/2\n(32, 16)", sweep_time=2.2,
        )
        run_snn_stage(
            3, out["sp2"][idx2], [f"ch{i}" for i in idx2], CH_COLORS, "3 of 32\n(32, 16)",
            out["sc3"], out["m3"], "SNN3\n(64, 16)", 3,
            "Layer 3: k=3 window produces final sparse spike maps (T=16)",
            pooled_spikes=None, sweep_time=1.8,
        )

        self.play(FadeIn(build_progress_bar(stages, 4)), run_time=0.4)
        animate_final_classifier(self, out["gap"], out["dense32"], out["probs"], "GAP rate (64,)", "StaticLIF(8)")


# ==========================================
# SCENE 4: HARDWARE-IN-THE-LOOP SETUP (PYNQ)
# ==========================================
class PynqSetupScene(Scene):
    def construct(self):
        self.camera.background_color = BG_COLOR

        title = Text("Hardware-in-the-Loop Setup (Smartphone -> PC -> Pynq-Z2)", font_size=29, color=WHITE)
        title.to_edge(UP, buff=0.3)
        self.play(Write(title), run_time=0.7)

        # Smartphone (phyphox)
        phone_body = RoundedRectangle(
            corner_radius=0.2, width=1.4, height=2.55,
            stroke_color=BLUE_B, stroke_width=3.0, fill_color=BLUE_E, fill_opacity=0.25
        ).move_to(np.array([-5.45, 0.25, 0.0]))
        phone_lbl = Text("Smartphone\n(phyphox)\nIMU", font_size=16, color=WHITE, line_spacing=1.1).move_to(phone_body)
        phone = VGroup(phone_body, phone_lbl)

        # PC Host
        pc_box = make_box("PC\nPython Host\n(Forward /\nDisplay)", 2.1, 2.05, color=TEAL_B, font_size=17)
        pc_box.move_to(np.array([-2.55, 0.25, 0.0]))

        # Pynq-Z2 SoC boundary
        pynq_frame = RoundedRectangle(
            corner_radius=0.2, width=6.3, height=4.15,
            stroke_color=ORANGE, stroke_width=2.5, fill_color=ORANGE, fill_opacity=0.06
        ).move_to(np.array([2.9, 0.25, 0.0]))
        pynq_tag = Text("Pynq-Z2 SoC", font_size=19, color=ORANGE).next_to(pynq_frame.get_top(), DOWN, buff=0.14)

        ps_box = make_box("PS\nARM CPU\n(Cortex-A9)", 2.3, 1.32, color=YELLOW_C, font_size=16)
        ps_box.move_to(np.array([1.25, 1.12, 0.0]))

        pl_box = make_box("PL / FPGA\nCNN / SNN IP\n(Inference)", 2.3, 1.32, color=GREEN_C, font_size=16)
        pl_box.move_to(np.array([1.25, -0.78, 0.0]))

        ddr_rect = RoundedRectangle(
            corner_radius=0.12, width=2.1, height=3.22,
            stroke_color=PURPLE_B, stroke_width=2.5, fill_color=PURPLE_E, fill_opacity=0.22
        ).move_to(np.array([4.65, 0.17, 0.0]))
        ddr_title = Text("DDR RAM", font_size=18, color=PURPLE_B).next_to(ddr_rect.get_top(), DOWN, buff=0.16)
        slot_in = make_box("Input Buffer\n(IMU Tensor)", 1.78, 0.92, color=BLUE_C, font_size=14)
        slot_in.move_to(np.array([4.65, 0.62, 0.0]))
        slot_out = make_box("Output Slot\n(Class / Logits)", 1.78, 0.92, color=GREEN_B, font_size=14)
        slot_out.move_to(np.array([4.65, -0.62, 0.0]))
        ddr_grp = VGroup(ddr_rect, ddr_title, slot_in, slot_out)

        # Static bus/link lines
        link_wifi = Arrow(phone.get_right(), pc_box.get_left(), buff=0.06, color=GREY_B, stroke_width=2.4)
        lbl_wifi = Text("Wi-Fi\nHTTP", font_size=14, color=BLUE_B).next_to(link_wifi, UP, buff=0.1)

        link_uart_tx = Arrow(
            np.array([pc_box.get_right()[0], 0.95, 0.0]),
            np.array([ps_box.get_left()[0], 0.95, 0.0]),
            buff=0.06, color=GREY_B, stroke_width=2.3,
        )
        link_uart_rx = Arrow(
            np.array([ps_box.get_left()[0], 1.32, 0.0]),
            np.array([pc_box.get_right()[0], 1.32, 0.0]),
            buff=0.06, color=GREY_B, stroke_width=2.3,
        )
        lbl_uart = Text("UART\n921600", font_size=14, color=TEAL_B).next_to(link_uart_rx, UP, buff=0.1)

        axi_ps_in = Line(np.array([ps_box.get_right()[0], 1.12, 0.0]), np.array([slot_in.get_left()[0], 0.80, 0.0]), color=GREY_B, stroke_width=2.2)
        axi_ps_out = Line(np.array([ps_box.get_right()[0], 0.85, 0.0]), np.array([slot_out.get_left()[0], -0.45, 0.0]), color=GREY_B, stroke_width=2.2)
        axi_pl_in = Line(np.array([pl_box.get_right()[0], -0.60, 0.0]), np.array([slot_in.get_left()[0], 0.45, 0.0]), color=GREY_B, stroke_width=2.2)
        axi_pl_out = Line(np.array([pl_box.get_right()[0], -0.92, 0.0]), np.array([slot_out.get_left()[0], -0.78, 0.0]), color=GREY_B, stroke_width=2.2)
        lbl_axi = Text("AXI", font_size=15, color=PURPLE_B).move_to(np.array([3.0, 1.55, 0.0]))

        # Draw hardware topology
        self.play(
            FadeIn(phone), FadeIn(pc_box),
            FadeIn(pynq_frame), FadeIn(pynq_tag),
            FadeIn(ps_box), FadeIn(pl_box), FadeIn(ddr_grp),
            run_time=1.1,
        )
        self.play(
            GrowArrow(link_wifi), FadeIn(lbl_wifi),
            GrowArrow(link_uart_tx), GrowArrow(link_uart_rx), FadeIn(lbl_uart),
            Create(axi_ps_in), Create(axi_ps_out), Create(axi_pl_in), Create(axi_pl_out), FadeIn(lbl_axi),
            run_time=0.9,
        )

        current_cap = None

        def show_step(text: str, color=YELLOW_B):
            nonlocal current_cap
            new_cap = Text(text, font_size=21, color=color).to_edge(DOWN, buff=0.35)
            if current_cap is not None:
                self.play(FadeOut(current_cap), run_time=0.15)
            self.play(FadeIn(new_cap), run_time=0.25)
            current_cap = new_cap

        def send_packet(start, end, color, run_time=0.75):
            pkt = Dot(point=start, radius=0.11, color=color)
            self.play(pkt.animate.move_to(end), run_time=run_time)
            self.remove(pkt)

        # Step 1: Smartphone -> PC
        show_step("1. Smartphone streams IMU samples to PC over Wi-Fi (phyphox)")
        send_packet(phone.get_right(), pc_box.get_left(), BLUE_B)

        # Step 2: PC -> Pynq PS
        show_step("2. PC forwards sample buffer to Pynq PS via UART (921600 baud)")
        send_packet(np.array([pc_box.get_right()[0], 0.95, 0.0]), np.array([ps_box.get_left()[0], 0.95, 0.0]), TEAL_B)

        # Step 3: PS writes input buffer into DDR RAM
        show_step("3. PS writes input tensor into shared DDR RAM [Input Buffer]")
        send_packet(np.array([ps_box.get_right()[0], 1.12, 0.0]), np.array([slot_in.get_left()[0], 0.80, 0.0]), YELLOW)
        self.play(Indicate(slot_in[0], color=BLUE_B, scale_factor=1.06), run_time=0.5)

        # Step 4: FPGA reads input buffer from DDR RAM
        show_step("4. FPGA accelerator (PL) reads input tensor from DDR RAM via AXI")
        send_packet(np.array([slot_in.get_left()[0], 0.45, 0.0]), np.array([pl_box.get_right()[0], -0.60, 0.0]), BLUE_C)

        # Step 5: Hardware inference inside FPGA
        show_step("5. FPGA executes hardware CNN / SNN inference", color=GREEN_B)
        self.play(
            Indicate(pl_box[0], color=GREEN_B, scale_factor=1.08),
            pl_box[0].animate.set_fill(GREEN, opacity=0.48),
            run_time=0.75,
        )
        self.play(pl_box[0].animate.set_fill(GREEN_C, opacity=0.22), run_time=0.45)

        # Step 6: FPGA writes result into DDR RAM
        show_step("6. FPGA writes predicted logits/class into DDR RAM [Output Slot]")
        send_packet(np.array([pl_box.get_right()[0], -0.92, 0.0]), np.array([slot_out.get_left()[0], -0.78, 0.0]), GREEN_B)
        self.play(Indicate(slot_out[0], color=GREEN_B, scale_factor=1.06), run_time=0.5)

        # Step 7: PS reads result from DDR RAM
        show_step("7. PS reads inference result from DDR RAM via AXI")
        send_packet(np.array([slot_out.get_left()[0], -0.45, 0.0]), np.array([ps_box.get_right()[0], 0.85, 0.0]), YELLOW)

        # Step 8: PS sends classification back to PC
        show_step("8. PS sends result back to PC over UART -> Predicted: 'circle'", color=GREEN_B)
        send_packet(np.array([ps_box.get_left()[0], 1.32, 0.0]), np.array([pc_box.get_right()[0], 1.32, 0.0]), GREEN_B)
        self.play(Indicate(pc_box[0], color=GREEN_B, scale_factor=1.06), run_time=0.6)
        self.wait(1.8)
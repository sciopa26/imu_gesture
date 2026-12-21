#!/usr/bin/env python3
"""
Standalone Manim Community Edition scene: 2-channel 1D-CNN forward pass
rendered with pixel-square heatmap cells and live step-by-step kernel math.

Usage:
    CSV_PATH=/path/to/square_01.csv manim -pql scene_cnn.py CNN2ChannelScene
"""

import os
from pathlib import Path
from manim import *
import numpy as np


# ==========================================
# GLOBAL STYLE & TIMING
# ==========================================
BG_COLOR = "#0B0E14"
CLASSES = ["square", "circle", "inf", "straight", "none"]
CH_COLORS = [YELLOW, ORANGE, TEAL_B]
# Global pacing factor (>1.25 slows all transitions relative to fast sweep defaults)
SLOW = 1.30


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
        acc = raw[:, 1:4] if raw.shape[1] >= 4 else raw[:, :3]
        print(f"[INFO] Loaded {csv_path} | delim='{delim}' | raw_shape={raw.shape}")
        return acc.astype(float), Path(csv_path).name

    t = np.linspace(0.0, 1.0, 200)
    seg = np.clip((t * 4).astype(int), 0, 3)
    pulse = np.sin(np.pi * (t * 4 - seg))
    ax = np.where(seg == 0, 0.35 * pulse, np.where(seg == 2, -0.35 * pulse, 0.0))
    ay = np.where(seg == 1, 0.35 * pulse, np.where(seg == 3, -0.35 * pulse, 0.0))
    az = np.random.default_rng(1).normal(0.0, 0.02, len(t))
    acc = np.stack([ax, ay, az], axis=1)
    print(f"[WARN] CSV_PATH not found ({csv_path!r}); using synthetic fallback.")
    return acc.astype(float), "synthetic_fallback"


def load_csv_pca_2d(csv_path: str | None, target_len: int = 64) -> tuple[np.ndarray, str]:
    """Load CSV accelerometer data and return scaled (2, target_len) PCA channels + badge text."""
    acc, name = load_csv_acc(csv_path)
    centered = acc - acc.mean(axis=0, keepdims=True)
    _, _, vt = np.linalg.svd(centered, full_matrices=False)
    v1, v2 = vt[0].copy(), vt[1].copy()
    for vec in (v1, v2):
        pivot = int(np.argmax(np.abs(vec)))
        if vec[pivot] < 0:
            vec *= -1.0

    proj = centered @ np.stack([v1, v2], axis=1)
    t_old = np.linspace(0.0, 1.0, len(proj))
    t_new = np.linspace(0.0, 1.0, target_len)
    pc1 = np.interp(t_new, t_old, proj[:, 0])
    pc2 = np.interp(t_new, t_old, proj[:, 1])
    x = np.stack([pc1, pc2], axis=0)
    peak = max(float(np.max(np.abs(x))), 1e-6)
    return 1.6 * x / peak, f"{name} ({len(acc)} → {target_len})"


def conv1d_same_with_pad(x: np.ndarray, w: np.ndarray) -> tuple[np.ndarray, np.ndarray]:
    """Compute same-padded 1D convolution and return (output, padded_input)."""
    _, t_len = x.shape
    c_out, _, k = w.shape
    pad = k // 2
    xp = np.pad(x, ((0, 0), (pad, pad)), mode="constant")
    y = np.zeros((c_out, t_len), dtype=float)
    for ti in range(t_len):
        y[:, ti] = np.tensordot(w, xp[:, ti : ti + k], axes=([1, 2], [0, 1]))
    return y, xp


def bn_1d_with_stats(y: np.ndarray, gamma: float = 0.85, beta: float = 0.20) -> tuple[np.ndarray, np.ndarray, np.ndarray]:
    """Per-channel standardization mirroring BatchNorm1d; returns (bn, mean, std)."""
    mean = y.mean(axis=1, keepdims=True)
    std = y.std(axis=1, keepdims=True) + 1e-5
    bn = gamma * (y - mean) / std + beta
    return bn, mean.ravel(), std.ravel()


def relu(x: np.ndarray) -> np.ndarray:
    return np.maximum(0.0, x)


def maxpool1d_2(x: np.ndarray) -> np.ndarray:
    c, t_len = x.shape
    return x.reshape(c, t_len // 2, 2).max(axis=2)


def softmax(logits: np.ndarray) -> np.ndarray:
    shifted = logits - np.max(logits)
    exp_l = np.exp(shifted)
    return exp_l / np.sum(exp_l)


def run_cnn_forward(x: np.ndarray) -> dict:
    """Deterministic NumPy forward pass matching the 2-channel 1D-CNN topology."""
    rng = np.random.default_rng(7)
    w1 = rng.normal(0.0, 0.55, (16, 2, 5))
    w2 = rng.normal(0.0, 0.35, (32, 16, 3))
    w3 = rng.normal(0.0, 0.25, (64, 32, 3))
    wd1 = rng.normal(0.0, 0.25, (32, 64))
    wd2 = rng.normal(0.0, 0.55, (5, 32))

    raw1, xp1 = conv1d_same_with_pad(x, w1)
    bn1, m1, s1 = bn_1d_with_stats(raw1, gamma=0.85, beta=0.20)
    c1 = relu(bn1)
    p1 = maxpool1d_2(c1)

    raw2, xp2 = conv1d_same_with_pad(p1, w2)
    bn2, m2, s2 = bn_1d_with_stats(raw2, gamma=0.85, beta=0.20)
    c2 = relu(bn2)
    p2 = maxpool1d_2(c2)

    raw3, xp3 = conv1d_same_with_pad(p2, w3)
    bn3, m3, s3 = bn_1d_with_stats(raw3, gamma=0.85, beta=0.20)
    c3 = relu(bn3)

    gap = c3.mean(axis=1)
    dense32 = relu(wd1 @ gap + 0.15)
    logits = wd2 @ dense32
    probs = softmax(logits)
    return {
        "x": x,
        "w1": w1, "xp1": xp1, "raw1": raw1, "bn1": bn1, "m1": m1, "s1": s1, "c1": c1, "p1": p1,
        "w2": w2, "xp2": xp2, "raw2": raw2, "bn2": bn2, "m2": m2, "s2": s2, "c2": c2, "p2": p2,
        "w3": w3, "xp3": xp3, "raw3": raw3, "bn3": bn3, "m3": m3, "s3": s3, "c3": c3,
        "gap": gap, "dense32": dense32, "logits": logits, "probs": probs,
    }


def pick_conv1_slice(x: np.ndarray, bn1: np.ndarray, n_out: int = 8) -> tuple[int, int]:
    """Choose an even starting index and output filter showing both active and ReLU-clipped values."""
    best_score = -1.0
    best_t0, best_f = 4, 0
    for t0 in range(2, x.shape[1] - n_out - 2, 2):
        for f in range(bn1.shape[0]):
            sl = bn1[f, t0 : t0 + n_out]
            if int((sl > 0.10).sum()) >= 2 and int((sl < -0.05).sum()) >= 2:
                score = float(np.var(x[:, t0 : t0 + n_out]) * np.std(sl))
                if score > best_score:
                    best_score = score
                    best_t0, best_f = t0, f
    return best_t0, best_f


# ==========================================
# PIXEL-CELL VISUAL HELPERS
# ==========================================
def value_to_fill(val: float, vmax: float, relu_mode: bool = False) -> tuple[str, float]:
    """Map a scalar tensor entry to a dark-mode heatmap fill color and opacity."""
    scale = max(float(vmax), 1e-6)
    norm = float(np.clip(val / scale, -1.0, 1.0))
    if relu_mode:
        if val <= 1e-6:
            return "#181E29", 0.90
        return interpolate_color(BLUE_E, GREEN_B, float(np.clip(val / scale, 0.0, 1.0))), 0.85
    # Convert hex string to ManimColor for interpolate_color
    base_color = ManimColor("#1C2536")
    if norm >= 0:
        return interpolate_color(base_color, TEAL_C, norm), 0.85
    return interpolate_color(base_color, RED_C, -norm), 0.85


def fmt_val(val: float, signed: bool = True) -> str:
    return f"{val:+.2f}" if signed else f"{val:.2f}"


def make_cell(
    val: float | None,
    width: float,
    height: float,
    vmax: float,
    signed: bool = True,
    relu_mode: bool = False,
    is_pad: bool = False,
    stroke_color=GREY_C,
    stroke_width: float = 1.2,
    font_size: int = 12,
    text_override: str | None = None,
) -> VGroup:
    """Create a single pixel square containing its numeric value."""
    if val is None:
        fill_col, fill_op = "#121722", 0.85
        txt_str = "?"
        txt_col = GREY_C
    elif is_pad:
        fill_col, fill_op = "#11161F", 0.85
        txt_str = "0.00"
        txt_col = GREY_B
    else:
        fill_col, fill_op = value_to_fill(val, vmax, relu_mode=relu_mode)
        txt_str = text_override if text_override is not None else fmt_val(val, signed=signed)
        txt_col = WHITE if abs(val) > 0.05 * vmax or not relu_mode else GREY_B

    rect = Rectangle(
        width=width,
        height=height,
        stroke_color=GREY_D if is_pad else stroke_color,
        stroke_width=stroke_width,
        fill_color=fill_col,
        fill_opacity=fill_op,
    )
    txt = Text(txt_str, font_size=font_size, color=txt_col)
    max_w = width - 0.10
    max_h = height - 0.10
    if txt.width > max_w:
        txt.scale_to_fit_width(max_w)
    if txt.height > max_h:
        txt.scale_to_fit_height(max_h)
    txt.move_to(rect.get_center())
    return VGroup(rect, txt)


def make_grid(
    mat: np.ndarray,
    cell_w: float,
    cell_h: float,
    vmax: float,
    signed: bool = True,
    relu_mode: bool = False,
    pad_cols: set[int] | None = None,
    stroke_color=GREY_C,
    stroke_width: float = 1.2,
    font_size: int = 12,
) -> tuple[VGroup, list[list[VGroup]]]:
    """Create a 2D pixel grid of VGroup cells; returns (group, cells[row][col])."""
    rows, cols = mat.shape
    pad_cols = pad_cols or set()
    grp = VGroup()
    cells: list[list[VGroup]] = []
    for r in range(rows):
        row_cells: list[VGroup] = []
        for c in range(cols):
            cell = make_cell(
                float(mat[r, c]),
                cell_w,
                cell_h,
                vmax=vmax,
                signed=signed,
                relu_mode=relu_mode,
                is_pad=(c in pad_cols),
                stroke_color=stroke_color,
                stroke_width=stroke_width,
                font_size=font_size,
            )
            cell.move_to(np.array([(c - (cols - 1) / 2.0) * cell_w, ((rows - 1) / 2.0 - r) * cell_h, 0.0]))
            grp.add(cell)
            row_cells.append(cell)
        cells.append(row_cells)
    return grp, cells


def make_badge(text: str, color=TEAL_B) -> VGroup:
    lbl = Text(text, font_size=12, color=GREY_A)
    if lbl.width > 4.6:
        lbl.scale_to_fit_width(4.6)
    bg = RoundedRectangle(
        corner_radius=0.08,
        width=lbl.width + 0.22,
        height=lbl.height + 0.14,
        stroke_color=color,
        stroke_width=1.2,
        fill_color="#111827",
        fill_opacity=0.88,
    )
    lbl.move_to(bg)
    return VGroup(bg, lbl)


def make_progress_bar(active_idx: int) -> VGroup:
    labels = ["Input (2,64)", "Conv1 k=5", "Conv2 k=3", "Conv3 k=3", "GAP + Dense"]
    pills = VGroup()
    for i, name in enumerate(labels):
        active = (i == active_idx)
        done = (i < active_idx)
        color = GREEN_B if active else (TEAL_C if done else GREY_D)
        txt = Text(name, font_size=12, color=WHITE if active else (GREY_A if done else GREY_B))
        pill = RoundedRectangle(
            corner_radius=0.08,
            width=txt.width + 0.26,
            height=0.32,
            stroke_color=color,
            stroke_width=2.0 if active else 1.0,
            fill_color=color,
            fill_opacity=0.25 if active else (0.10 if done else 0.04),
        )
        txt.move_to(pill)
        pills.add(VGroup(pill, txt))
    pills.arrange(RIGHT, buff=0.18).move_to(np.array([0.0, 3.00, 0.0]))
    return pills


def make_formula_bar(text_parts: list[tuple[str, str]], y: float = -0.82, width: float = 11.2) -> VGroup:
    """Build a dark rounded bar displaying highlighted inline calculation terms."""
    bg = RoundedRectangle(
        corner_radius=0.10,
        width=width,
        height=0.46,
        stroke_color=GREY_C,
        stroke_width=1.3,
        fill_color="#111827",
        fill_opacity=0.92,
    ).move_to(np.array([0.0, y, 0.0]))
    items = VGroup(*[Text(s, font_size=14, color=col) for s, col in text_parts]).arrange(RIGHT, buff=0.22)
    if items.width > width - 0.36:
        items.scale_to_fit_width(width - 0.36)
    items.move_to(bg)
    return VGroup(bg, items)


def make_prob_rows(probs: np.ndarray, top_idx: int) -> VGroup:
    rows = VGroup()
    bar_max_w = 2.8
    for i, (cls_name, p) in enumerate(zip(CLASSES, probs)):
        is_win = (i == top_idx)
        col = GREEN_B if is_win else BLUE_C
        name_txt = Text(cls_name, font_size=16, color=GREEN_B if is_win else GREY_A)
        bg_bar = Rectangle(width=bar_max_w, height=0.30, stroke_color=GREY_D, stroke_width=1.0, fill_color="#161C27", fill_opacity=0.9)
        fill_w = max(0.03, float(p) * bar_max_w)
        fg_bar = Rectangle(width=fill_w, height=0.30, stroke_width=0, fill_color=col, fill_opacity=0.90)
        fg_bar.align_to(bg_bar, LEFT)
        pct_txt = Text(f"{100.0 * p:5.1f}%", font_size=15, color=GREEN_B if is_win else WHITE)
        name_box = Rectangle(width=1.25, height=0.30, stroke_opacity=0, fill_opacity=0)
        name_txt.move_to(name_box.get_right() + LEFT * (name_txt.width / 2.0 + 0.05))
        row = VGroup(name_box, name_txt, bg_bar, fg_bar, pct_txt)
        bg_bar.next_to(name_box, RIGHT, buff=0.14)
        fg_bar.align_to(bg_bar, LEFT)
        fg_bar.move_to(np.array([fg_bar.get_center()[0], bg_bar.get_center()[1], 0.0]))
        pct_txt.next_to(bg_bar, RIGHT, buff=0.14)
        rows.add(row)
    rows.arrange(DOWN, buff=0.22, aligned_edge=LEFT)
    return rows


# ==========================================
# SCENE: PIXEL-SQUARE 1D-CNN FORWARD PASS
# ==========================================
class CNN2ChannelScene(Scene):
    def swap_progress(self, old_bar: VGroup, new_idx: int) -> VGroup:
        new_bar = make_progress_bar(new_idx)
        self.play(ReplacementTransform(old_bar, new_bar), run_time=0.45 * SLOW)
        return new_bar

    def set_caption(self, old_cap: Text | None, msg: str, color=GREY_B) -> Text:
        new_cap = Text(msg, font_size=14, color=color).to_edge(DOWN, buff=0.22)
        if new_cap.width > 13.0:
            new_cap.scale_to_fit_width(13.0)
        if old_cap is not None:
            self.play(FadeOut(old_cap), FadeIn(new_cap), run_time=0.35 * SLOW)
        else:
            self.play(FadeIn(new_cap), run_time=0.35 * SLOW)
        return new_cap

    def run_maxpool_row(
        self,
        src_cells: list[VGroup],
        pool_vals: np.ndarray,
        vmax: float,
        y_pool: float,
        cell_w: float,
        cell_h: float,
        left_label: str,
        right_label: str,
        cap_ref: list[Text | None],
    ) -> VGroup:
        """Animate a sliding 1x2 MaxPool window directly below src_cells."""
        n_pairs = len(pool_vals)
        pool_grp = VGroup()
        pool_cells: list[VGroup] = []
        for m in range(n_pairs):
            c_left = src_cells[2 * m]
            c_right = src_cells[2 * m + 1]
            mid_x = 0.5 * (c_left.get_center()[0] + c_right.get_center()[0])
            empty = make_cell(None, cell_w * 1.15, cell_h, vmax=vmax, relu_mode=True, font_size=12)
            empty.move_to(np.array([mid_x, y_pool, 0.0]))
            pool_grp.add(empty)
            pool_cells.append(empty)

        p_lbl = Text(left_label, font_size=14, color=TEAL_B).next_to(pool_cells[0], LEFT, buff=0.28)
        p_lbl.move_to(np.array([p_lbl.get_center()[0], y_pool, 0.0]))
        p_tag = Text(right_label, font_size=12, color=GREY_B).next_to(pool_cells[-1], RIGHT, buff=0.28)
        p_tag.move_to(np.array([p_tag.get_center()[0], y_pool, 0.0]))
        pool_grp.add(p_lbl, p_tag)

        self.play(FadeIn(pool_grp), run_time=0.55 * SLOW)
        cap_ref[0] = self.set_caption(cap_ref[0], "MaxPool1D(2): keep the largest pixel in each adjacent pair", TEAL_B)

        # Slide 1x2 pooling window across pairs
        pair_w = (src_cells[1].get_center()[0] - src_cells[0].get_center()[0]) + cell_w + 0.06
        pwin = Rectangle(
            width=pair_w,
            height=cell_h + 0.08,
            stroke_color=YELLOW,
            stroke_width=3.0,
            fill_color=YELLOW,
            fill_opacity=0.14,
        )
        pwin.move_to(0.5 * (src_cells[0].get_center() + src_cells[1].get_center()))
        self.play(Create(pwin), run_time=0.40 * SLOW)

        for m in range(n_pairs):
            c_left = src_cells[2 * m]
            c_right = src_cells[2 * m + 1]
            target_pos = 0.5 * (c_left.get_center() + c_right.get_center())
            if m > 0:
                self.play(pwin.animate.move_to(target_pos), run_time=0.48 * SLOW)
            filled = make_cell(
                float(pool_vals[m]),
                cell_w * 1.15,
                cell_h,
                vmax=vmax,
                signed=False,
                relu_mode=True,
                stroke_color=YELLOW,
                stroke_width=1.8,
                font_size=12,
            ).move_to(pool_cells[m].get_center())
            arrow = Arrow(
                pwin.get_bottom(),
                filled.get_top(),
                buff=0.04,
                stroke_width=2.2,
                tip_length=0.12,
                color=YELLOW,
            )
            self.play(GrowArrow(arrow), Transform(pool_cells[m], filled), run_time=0.52 * SLOW)
            self.play(FadeOut(arrow), run_time=0.20 * SLOW)

        self.play(FadeOut(pwin), run_time=0.30 * SLOW)
        return pool_grp

    def construct(self):
        self.camera.background_color = BG_COLOR

        x_2d, badge_txt = load_csv_pca_2d(os.getenv("CSV_PATH"), target_len=64)
        data = run_cnn_forward(x_2d)

        title = Text("1D-CNN Forward Pass (Pixel-by-Pixel Kernel Math)", font_size=22, color=WHITE).to_corner(UL, buff=0.28)
        badge = make_badge(badge_txt).to_corner(UR, buff=0.28)
        prog = make_progress_bar(0)
        self.add(title, badge, prog)

        cap_ref: list[Text | None] = [None]

        # ------------------------------------------------------------------
        # BEAT 0: Full (2, 64) waveforms -> select active 8-output window
        # ------------------------------------------------------------------
        t0_1, f1_star = pick_conv1_slice(x_2d, data["bn1"], n_out=8)
        n_out1 = 8
        n_in1 = n_out1 + 4  # k=5 needs +/-2 halo -> 12 columns

        ax1 = Axes(
            x_range=[0, 63, 16], y_range=[-1.9, 1.9, 1.0], x_length=9.2, y_length=1.55,
            axis_config={"stroke_color": GREY_C, "stroke_width": 1.3, "include_tip": False},
        ).move_to(np.array([0.45, 1.05, 0.0]))
        ax2 = Axes(
            x_range=[0, 63, 16], y_range=[-1.9, 1.9, 1.0], x_length=9.2, y_length=1.55,
            axis_config={"stroke_color": GREY_C, "stroke_width": 1.3, "include_tip": False},
        ).move_to(np.array([0.45, -1.00, 0.0]))
        lbl1 = Text("PC1", font_size=18, color=YELLOW).next_to(ax1, LEFT, buff=0.35)
        lbl2 = Text("PC2", font_size=18, color=ORANGE).next_to(ax2, LEFT, buff=0.35)
        g1 = ax1.plot_line_graph(np.arange(64), x_2d[0], line_color=YELLOW, add_vertex_dots=False, stroke_width=2.6)
        g2 = ax2.plot_line_graph(np.arange(64), x_2d[1], line_color=ORANGE, add_vertex_dots=False, stroke_width=2.6)

        self.play(FadeIn(ax1), FadeIn(lbl1), Create(g1["line_graph"]), FadeIn(ax2), FadeIn(lbl2), Create(g2["line_graph"]), run_time=1.35 * SLOW)
        cap_ref[0] = self.set_caption(cap_ref[0], "Input tensor (2, 64) from PCA — zoom into an active slice of 12 samples", GREY_A)

        slice_lo = max(0, t0_1 - 2)
        slice_hi = min(63, t0_1 + n_out1 + 1)
        x_lo = ax1.c2p(slice_lo, 0)[0]
        x_hi = ax1.c2p(slice_hi, 0)[0]
        sel_rect = Rectangle(
            width=max(0.4, x_hi - x_lo),
            height=3.85,
            stroke_color=GREEN_B,
            stroke_width=2.6,
            fill_color=GREEN_B,
            fill_opacity=0.14,
        ).move_to(np.array([0.5 * (x_lo + x_hi), 0.02, 0.0]))
        sel_lbl = Text(f"Slice t = {t0_1-2}..{t0_1+9}", font_size=13, color=GREEN_B).next_to(sel_rect, UP, buff=0.10)
        self.play(Create(sel_rect), FadeIn(sel_lbl), run_time=0.95 * SLOW)
        self.wait(0.85 * SLOW)

        self.play(FadeOut(ax1), FadeOut(ax2), FadeOut(lbl1), FadeOut(lbl2), FadeOut(g1["line_graph"]), FadeOut(g2["line_graph"]), FadeOut(sel_rect), FadeOut(sel_lbl), run_time=0.70 * SLOW)

        # ------------------------------------------------------------------
        # BEAT 1: CONV1 (k=5) — EXACT 2x5 PIXEL-BY-PIXEL CONVOLUTION
        # ------------------------------------------------------------------
        prog = self.swap_progress(prog, 1)

        in1_patch = data["xp1"][:, t0_1 : t0_1 + n_in1]  # pad=2 aligns xp1[:, t0_1:t0_1+12] with t0_1-2..t0_1+9
        pad_cols1 = {c for c in range(n_in1) if (t0_1 - 2 + c) < 0 or (t0_1 - 2 + c) >= 64}
        w1_star = data["w1"][f1_star]  # shape (2, 5)
        raw1_sl = data["raw1"][f1_star, t0_1 : t0_1 + n_out1]
        bn1_sl = data["bn1"][f1_star, t0_1 : t0_1 + n_out1]
        out1_sl = data["c1"][f1_star, t0_1 : t0_1 + n_out1]
        pool1_sl = data["p1"][f1_star, t0_1 // 2 : t0_1 // 2 + n_out1 // 2]

        vmax_x = max(float(np.max(np.abs(in1_patch))), 1e-6)
        vmax_w1 = max(float(np.max(np.abs(w1_star))), 1e-6)
        vmax_o1 = max(float(np.max(out1_sl)), 0.5)

        cw1, ch1 = 0.66, 0.54
        in1_y = 1.88
        in1_grid, in1_cells = make_grid(in1_patch, cw1, ch1, vmax=vmax_x, pad_cols=pad_cols1, font_size=11)
        in1_grid.move_to(np.array([0.0, in1_y, 0.0]))

        # Column index ticks above input grid
        col_ticks = VGroup()
        for c in range(n_in1):
            t_idx = t0_1 - 2 + c
            tk = Text("pad" if c in pad_cols1 else f"t{t_idx}", font_size=10, color=GREY_C)
            tk.move_to(np.array([in1_cells[0][c].get_center()[0], in1_y + ch1 + 0.16, 0.0]))
            col_ticks.add(tk)

        r_lbls1 = VGroup(
            Text("PC1", font_size=14, color=YELLOW).next_to(in1_cells[0][0], LEFT, buff=0.25),
            Text("PC2", font_size=14, color=ORANGE).next_to(in1_cells[1][0], LEFT, buff=0.25),
        )
        in1_tag = Text("Input patch\n(2 × 12 of 64)", font_size=12, color=GREY_B).next_to(in1_grid, RIGHT, buff=0.28)

        # Kernel frame spanning 2x5 on input grid
        win1 = Rectangle(
            width=5 * cw1 + 0.07,
            height=2 * ch1 + 0.07,
            stroke_color=GREEN_B,
            stroke_width=3.2,
            fill_color=GREEN_B,
            fill_opacity=0.10,
        ).move_to(np.array([in1_cells[0][2].get_center()[0], in1_y, 0.0]))

        # Output row aligned directly below window centers (input cols 2..9)
        out1_y = -1.78
        out1_cells: list[VGroup] = []
        out1_grp = VGroup()
        for pos in range(n_out1):
            cell_x = in1_cells[0][pos + 2].get_center()[0]
            empty = make_cell(None, cw1, ch1, vmax=vmax_o1, relu_mode=True, font_size=11)
            empty.move_to(np.array([cell_x, out1_y, 0.0]))
            out1_cells.append(empty)
            out1_grp.add(empty)
        out1_lbl = Text(f"ch{f1_star}", font_size=14, color=GREEN_B).next_to(out1_cells[0], LEFT, buff=0.25)
        out1_tag = Text("Conv1 out\n(1 of 16 ch)", font_size=12, color=GREY_B).next_to(out1_cells[-1], RIGHT, buff=0.28)
        out1_grp.add(out1_lbl, out1_tag)

        # Middle element-wise calculation panel: [Window x] × [Kernel w] = [Products x·w]
        mid_y = 0.22
        mcw, mch = 0.56, 0.45
        w_grid, _ = make_grid(w1_star, mcw, mch, vmax=vmax_w1, stroke_color=BLUE_B, stroke_width=1.4, font_size=10)
        w_grid.move_to(np.array([0.0, mid_y, 0.0]))
        x_cap = Text("Window x (2×5)", font_size=12, color=YELLOW).move_to(np.array([-3.45, mid_y + mch + 0.22, 0.0]))
        w_cap = Text(f"Kernel w (ch{f1_star})", font_size=12, color=BLUE_B).move_to(np.array([0.0, mid_y + mch + 0.22, 0.0]))
        p_cap = Text("Products  x · w", font_size=12, color=TEAL_B).move_to(np.array([3.45, mid_y + mch + 0.22, 0.0]))
        sym_mul = Text("×", font_size=26, color=WHITE).move_to(np.array([-1.73, mid_y, 0.0]))
        sym_eq = Text("=", font_size=26, color=WHITE).move_to(np.array([1.73, mid_y, 0.0]))

        # Placeholder grids replaced on every step
        x_cur_grid, _ = make_grid(in1_patch[:, 0:5], mcw, mch, vmax=vmax_x, stroke_color=GREEN_B, stroke_width=1.4, font_size=10)
        x_cur_grid.move_to(np.array([-3.45, mid_y, 0.0]))
        prod0 = in1_patch[:, 0:5] * w1_star
        vmax_p1 = max(float(np.max(np.abs(w1_star)) * vmax_x), 1e-6)
        p_cur_grid, p_cur_cells = make_grid(prod0, mcw, mch, vmax=vmax_p1, stroke_color=TEAL_B, stroke_width=1.4, font_size=10)
        p_cur_grid.move_to(np.array([3.45, mid_y, 0.0]))

        self.play(
            FadeIn(in1_grid), FadeIn(col_ticks), FadeIn(r_lbls1), FadeIn(in1_tag),
            FadeIn(out1_grp),
            run_time=1.0 * SLOW,
        )
        self.play(
            Create(win1),
            FadeIn(w_grid), FadeIn(x_cap), FadeIn(w_cap), FadeIn(p_cap), FadeIn(sym_mul), FadeIn(sym_eq),
            run_time=0.9 * SLOW,
        )
        cap_ref[0] = self.set_caption(
            cap_ref[0],
            f"Same 2×5 kernel slides step by step: dot product → BatchNorm → ReLU writes each output pixel",
            GREY_A,
        )

        # Slide kernel step-by-step across all 8 positions
        formula_bar: VGroup | None = None
        for pos in range(n_out1):
            patch = in1_patch[:, pos : pos + 5]
            prods = patch * w1_star
            dot_val = float(raw1_sl[pos])
            bn_val = float(bn1_sl[pos])
            rl_val = float(out1_sl[pos])
            clipped = bn_val <= 1e-6

            center_x = in1_cells[0][pos + 2].get_center()[0]
            new_x_grid, _ = make_grid(patch, mcw, mch, vmax=vmax_x, stroke_color=GREEN_B, stroke_width=1.4, font_size=10)
            new_x_grid.move_to(np.array([-3.45, mid_y, 0.0]))
            new_p_grid, new_p_cells = make_grid(prods, mcw, mch, vmax=vmax_p1, stroke_color=TEAL_B, stroke_width=1.4, font_size=10)
            new_p_grid.move_to(np.array([3.45, mid_y, 0.0]))

            new_bar = make_formula_bar([
                (f"t={t0_1 + pos}:", GREY_B),
                (f"Σ(x·w) = {dot_val:+.2f}", TEAL_B),
                ("→", GREY_B),
                (f"BN = {bn_val:+.2f}", BLUE_B),
                ("→", GREY_B),
                (f"ReLU = {rl_val:.2f}" + ("  (clip)" if clipped else ""), RED_B if clipped else GREEN_B),
            ])
            filled_out = make_cell(
                rl_val, cw1, ch1, vmax=vmax_o1, signed=False, relu_mode=True,
                stroke_color=RED_B if clipped else GREEN_B, stroke_width=2.0, font_size=11,
            ).move_to(out1_cells[pos].get_center())

            drop_arrow = Arrow(
                np.array([center_x, new_bar.get_bottom()[1] - 0.03, 0.0]),
                filled_out.get_top() + UP * 0.02,
                buff=0.02, stroke_width=2.2, tip_length=0.13, color=RED_B if clipped else GREEN_B,
            )

            if pos == 0:
                # Extra detailed first step: copy patch, reveal products cell by cell, sum, write pixel
                self.play(FadeIn(new_x_grid), run_time=0.65 * SLOW)
                flat_p0 = new_p_cells[0] + new_p_cells[1]
                self.play(
                    LaggedStart(*[FadeIn(c, scale=0.8) for c in flat_p0], lag_ratio=0.12),
                    run_time=1.35 * SLOW,
                )
                self.remove(*flat_p0)
                self.add(new_p_grid)
                self.play(FadeIn(new_bar), run_time=0.65 * SLOW)
                self.play(GrowArrow(drop_arrow), Transform(out1_cells[pos], filled_out), run_time=0.75 * SLOW)
                self.play(FadeOut(drop_arrow), run_time=0.25 * SLOW)
                x_cur_grid, p_cur_grid, formula_bar = new_x_grid, new_p_grid, new_bar
                self.wait(0.35 * SLOW)
            elif pos < 3:
                # Steps 1 & 2: clear deliberate pace showing every intermediate grid
                self.play(win1.animate.move_to(np.array([center_x, in1_y, 0.0])), run_time=0.65 * SLOW)
                self.play(ReplacementTransform(x_cur_grid, new_x_grid), run_time=0.45 * SLOW)
                flat_p = new_p_cells[0] + new_p_cells[1]
                self.play(FadeOut(p_cur_grid), LaggedStart(*[FadeIn(c, scale=0.85) for c in flat_p], lag_ratio=0.07), run_time=0.95 * SLOW)
                self.remove(*flat_p)
                self.add(new_p_grid)
                self.play(ReplacementTransform(formula_bar, new_bar), run_time=0.45 * SLOW)
                self.play(GrowArrow(drop_arrow), Transform(out1_cells[pos], filled_out), run_time=0.60 * SLOW)
                self.play(FadeOut(drop_arrow), run_time=0.20 * SLOW)
                x_cur_grid, p_cur_grid, formula_bar = new_x_grid, new_p_grid, new_bar
            else:
                # Steps 3..7: smooth synchronized slide, live values update at every single step
                self.play(win1.animate.move_to(np.array([center_x, in1_y, 0.0])), run_time=0.52 * SLOW)
                self.play(
                    ReplacementTransform(x_cur_grid, new_x_grid),
                    ReplacementTransform(p_cur_grid, new_p_grid),
                    ReplacementTransform(formula_bar, new_bar),
                    GrowArrow(drop_arrow),
                    Transform(out1_cells[pos], filled_out),
                    run_time=0.68 * SLOW,
                )
                self.play(FadeOut(drop_arrow), run_time=0.18 * SLOW)
                x_cur_grid, p_cur_grid, formula_bar = new_x_grid, new_p_grid, new_bar

        self.wait(0.45 * SLOW)

        # MaxPool1D(2) directly beneath Conv1 output row
        pool1_grp = self.run_maxpool_row(
            out1_cells, pool1_sl, vmax=vmax_o1, y_pool=-2.58,
            cell_w=cw1, cell_h=ch1 * 0.96,
            left_label="Pool/2", right_label="16×64 → 16×32",
            cap_ref=cap_ref,
        )
        self.wait(0.75 * SLOW)

        # Clean up Beat 1
        self.play(
            FadeOut(in1_grid), FadeOut(col_ticks), FadeOut(r_lbls1), FadeOut(in1_tag), FadeOut(win1),
            FadeOut(w_grid), FadeOut(x_cur_grid), FadeOut(p_cur_grid),
            FadeOut(x_cap), FadeOut(w_cap), FadeOut(p_cap), FadeOut(sym_mul), FadeOut(sym_eq),
            FadeOut(formula_bar), FadeOut(out1_grp), FadeOut(pool1_grp),
            run_time=0.65 * SLOW,
        )

        # ------------------------------------------------------------------
        # BEAT 2: CONV2 (k=3) — 3 OF 16 CHANNELS AS PIXEL GRIDS + POOL/2
        # ------------------------------------------------------------------
        prog = self.swap_progress(prog, 2)
        in2_idx = list(np.argsort(-np.var(data["p1"], axis=1))[:3])
        rest2_idx = [c for c in range(16) if c not in in2_idx]
        f2_star = int(np.argmax(np.var(data["bn2"], axis=1)))
        t0_2, n_out2 = 4, 6
        n_in2 = n_out2 + 2  # k=3

        in2_patch = data["xp2"][in2_idx, t0_2 : t0_2 + n_in2]  # (3, 8)
        w2_sub = data["w2"][f2_star, in2_idx, :]  # (3, 3)
        raw2_sl = data["raw2"][f2_star, t0_2 : t0_2 + n_out2]
        bn2_sl = data["bn2"][f2_star, t0_2 : t0_2 + n_out2]
        out2_sl = data["c2"][f2_star, t0_2 : t0_2 + n_out2]
        pool2_sl = data["p2"][f2_star, t0_2 // 2 : t0_2 // 2 + n_out2 // 2]

        vmax_x2 = max(float(np.max(np.abs(in2_patch))), 0.5)
        vmax_w2 = max(float(np.max(np.abs(w2_sub))), 0.3)
        vmax_o2 = max(float(np.max(out2_sl)), 0.5)

        cw2, ch2 = 0.68, 0.42
        in2_y = 1.92
        in2_grid, in2_cells = make_grid(in2_patch, cw2, ch2, vmax=vmax_x2, signed=False, relu_mode=True, font_size=10)
        in2_grid.move_to(np.array([0.0, in2_y, 0.0]))
        r_lbls2 = VGroup(*[
            Text(f"p1[{ch}]", font_size=12, color=CH_COLORS[i]).next_to(in2_cells[i][0], LEFT, buff=0.25)
            for i, ch in enumerate(in2_idx)
        ])
        in2_tag = Text("3 of 16 ch\n(16 × 32)", font_size=12, color=GREY_B).next_to(in2_grid, RIGHT, buff=0.28)
        win2 = Rectangle(
            width=3 * cw2 + 0.07, height=3 * ch2 + 0.07,
            stroke_color=GREEN_B, stroke_width=3.0, fill_color=GREEN_B, fill_opacity=0.10,
        ).move_to(np.array([in2_cells[0][1].get_center()[0], in2_y, 0.0]))

        out2_y = -1.78
        out2_cells: list[VGroup] = []
        out2_grp = VGroup()
        for pos in range(n_out2):
            cx = in2_cells[0][pos + 1].get_center()[0]
            empty = make_cell(None, cw2, 0.50, vmax=vmax_o2, relu_mode=True, font_size=11).move_to(np.array([cx, out2_y, 0.0]))
            out2_cells.append(empty)
            out2_grp.add(empty)
        out2_grp.add(
            Text(f"ch{f2_star}", font_size=14, color=GREEN_B).next_to(out2_cells[0], LEFT, buff=0.25),
            Text("Conv2 out\n(1 of 32 ch)", font_size=12, color=GREY_B).next_to(out2_cells[-1], RIGHT, buff=0.28),
        )

        # 3x3 mini-grids for active kernel math
        mid_y2 = 0.22
        m2w, m2h = 0.58, 0.36
        w2_grid, _ = make_grid(w2_sub, m2w, m2h, vmax=vmax_w2, stroke_color=BLUE_B, stroke_width=1.3, font_size=10)
        w2_grid.move_to(np.array([0.0, mid_y2, 0.0]))
        x2_cap = Text("Window x (3×3)", font_size=12, color=YELLOW).move_to(np.array([-2.95, mid_y2 + 1.5 * m2h + 0.20, 0.0]))
        w2_cap = Text("Kernel w (3×3)", font_size=12, color=BLUE_B).move_to(np.array([0.0, mid_y2 + 1.5 * m2h + 0.20, 0.0]))
        p2_cap = Text("Products x · w", font_size=12, color=TEAL_B).move_to(np.array([2.95, mid_y2 + 1.5 * m2h + 0.20, 0.0]))
        mul2 = Text("×", font_size=24, color=WHITE).move_to(np.array([-1.48, mid_y2, 0.0]))
        eq2 = Text("=", font_size=24, color=WHITE).move_to(np.array([1.48, mid_y2, 0.0]))

        self.play(FadeIn(in2_grid), FadeIn(r_lbls2), FadeIn(in2_tag), FadeIn(out2_grp), run_time=0.85 * SLOW)
        self.play(Create(win2), FadeIn(w2_grid), FadeIn(x2_cap), FadeIn(w2_cap), FadeIn(p2_cap), FadeIn(mul2), FadeIn(eq2), run_time=0.75 * SLOW)
        cap_ref[0] = self.set_caption(cap_ref[0], "Conv2 sums across ALL 16 input channels (3 shown explicitly + 13 remaining)", GREY_A)

        x2_cur = p2_cur = fbar2 = None
        vmax_p2 = max(vmax_w2 * vmax_x2, 1e-6)
        for pos in range(n_out2):
            patch = in2_patch[:, pos : pos + 3]
            prods = patch * w2_sub
            sum_shown = float(prods.sum())
            sum_rest = float((data["xp2"][rest2_idx, t0_2 + pos : t0_2 + pos + 3] * data["w2"][f2_star, rest2_idx, :]).sum())
            bn_v = float(bn2_sl[pos])
            rl_v = float(out2_sl[pos])
            clipped = bn_v <= 1e-6
            cx = in2_cells[0][pos + 1].get_center()[0]

            nx, _ = make_grid(patch, m2w, m2h, vmax=vmax_x2, signed=False, relu_mode=True, stroke_color=GREEN_B, font_size=10)
            nx.move_to(np.array([-2.95, mid_y2, 0.0]))
            np_g, _ = make_grid(prods, m2w, m2h, vmax=vmax_p2, stroke_color=TEAL_B, font_size=10)
            np_g.move_to(np.array([2.95, mid_y2, 0.0]))
            nb = make_formula_bar([
                (f"Σ3 = {sum_shown:+.2f}", TEAL_B),
                (f"+ 13ch ({sum_rest:+.2f})", GREY_A),
                (f"= {raw2_sl[pos]:+.2f}", WHITE),
                ("→", GREY_B),
                (f"BN = {bn_v:+.2f}", BLUE_B),
                ("→", GREY_B),
                (f"ReLU = {rl_v:.2f}", RED_B if clipped else GREEN_B),
            ])
            fout = make_cell(rl_v, cw2, 0.50, vmax=vmax_o2, signed=False, relu_mode=True, stroke_color=RED_B if clipped else GREEN_B, stroke_width=2.0, font_size=11).move_to(out2_cells[pos].get_center())
            arr = Arrow(np.array([cx, nb.get_bottom()[1] - 0.03, 0.0]), fout.get_top() + UP * 0.02, buff=0.02, stroke_width=2.0, tip_length=0.12, color=RED_B if clipped else GREEN_B)

            if pos == 0:
                self.play(FadeIn(nx), FadeIn(np_g), FadeIn(nb), GrowArrow(arr), Transform(out2_cells[pos], fout), run_time=1.05 * SLOW)
            else:
                self.play(win2.animate.move_to(np.array([cx, in2_y, 0.0])), run_time=0.50 * SLOW)
                self.play(
                    ReplacementTransform(x2_cur, nx),
                    ReplacementTransform(p2_cur, np_g),
                    ReplacementTransform(fbar2, nb),
                    GrowArrow(arr),
                    Transform(out2_cells[pos], fout),
                    run_time=0.68 * SLOW,
                )
            self.play(FadeOut(arr), run_time=0.16 * SLOW)
            x2_cur, p2_cur, fbar2 = nx, np_g, nb

        pool2_grp = self.run_maxpool_row(
            out2_cells, pool2_sl, vmax=vmax_o2, y_pool=-2.58,
            cell_w=cw2, cell_h=0.48,
            left_label="Pool/2", right_label="32×32 → 32×16",
            cap_ref=cap_ref,
        )
        self.wait(0.65 * SLOW)

        self.play(
            FadeOut(in2_grid), FadeOut(r_lbls2), FadeOut(in2_tag), FadeOut(win2),
            FadeOut(w2_grid), FadeOut(x2_cur), FadeOut(p2_cur),
            FadeOut(x2_cap), FadeOut(w2_cap), FadeOut(p2_cap), FadeOut(mul2), FadeOut(eq2),
            FadeOut(fbar2), FadeOut(out2_grp), FadeOut(pool2_grp),
            run_time=0.60 * SLOW,
        )

        # ------------------------------------------------------------------
        # BEAT 3: CONV3 (k=3) — 3 OF 32 CHANNELS -> (64, 16)
        # ------------------------------------------------------------------
        prog = self.swap_progress(prog, 3)
        in3_idx = list(np.argsort(-np.var(data["p2"], axis=1))[:3])
        rest3_idx = [c for c in range(32) if c not in in3_idx]
        f3_star = int(np.argmax(np.var(data["bn3"], axis=1)))
        t0_3, n_out3 = 4, 4
        n_in3 = n_out3 + 2  # 6 cols

        in3_patch = data["xp3"][in3_idx, t0_3 : t0_3 + n_in3]
        w3_sub = data["w3"][f3_star, in3_idx, :]
        raw3_sl = data["raw3"][f3_star, t0_3 : t0_3 + n_out3]
        bn3_sl = data["bn3"][f3_star, t0_3 : t0_3 + n_out3]
        out3_sl = data["c3"][f3_star, t0_3 : t0_3 + n_out3]

        vmax_x3 = max(float(np.max(np.abs(in3_patch))), 0.5)
        vmax_w3 = max(float(np.max(np.abs(w3_sub))), 0.3)
        vmax_o3 = max(float(np.max(out3_sl)), 0.5)

        cw3, ch3 = 0.78, 0.44
        in3_y = 1.92
        in3_grid, in3_cells = make_grid(in3_patch, cw3, ch3, vmax=vmax_x3, signed=False, relu_mode=True, font_size=11)
        in3_grid.move_to(np.array([0.0, in3_y, 0.0]))
        r_lbls3 = VGroup(*[
            Text(f"p2[{ch}]", font_size=12, color=CH_COLORS[i]).next_to(in3_cells[i][0], LEFT, buff=0.25)
            for i, ch in enumerate(in3_idx)
        ])
        in3_tag = Text("3 of 32 ch\n(32 × 16)", font_size=12, color=GREY_B).next_to(in3_grid, RIGHT, buff=0.28)
        win3 = Rectangle(
            width=3 * cw3 + 0.07, height=3 * ch3 + 0.07,
            stroke_color=GREEN_B, stroke_width=3.0, fill_color=GREEN_B, fill_opacity=0.10,
        ).move_to(np.array([in3_cells[0][1].get_center()[0], in3_y, 0.0]))

        out3_y = -1.92
        out3_cells: list[VGroup] = []
        out3_grp = VGroup()
        for pos in range(n_out3):
            cx = in3_cells[0][pos + 1].get_center()[0]
            empty = make_cell(None, cw3, 0.54, vmax=vmax_o3, relu_mode=True, font_size=12).move_to(np.array([cx, out3_y, 0.0]))
            out3_cells.append(empty)
            out3_grp.add(empty)
        out3_grp.add(
            Text(f"ch{f3_star}", font_size=14, color=GREEN_B).next_to(out3_cells[0], LEFT, buff=0.25),
            Text("Conv3 out\n(1 of 64 ch)", font_size=12, color=GREY_B).next_to(out3_cells[-1], RIGHT, buff=0.28),
        )

        w3_grid, _ = make_grid(w3_sub, m2w, m2h, vmax=vmax_w3, stroke_color=BLUE_B, stroke_width=1.3, font_size=10)
        w3_grid.move_to(np.array([0.0, mid_y2, 0.0]))

        self.play(FadeIn(in3_grid), FadeIn(r_lbls3), FadeIn(in3_tag), FadeIn(out3_grp), run_time=0.80 * SLOW)
        self.play(Create(win3), FadeIn(w3_grid), FadeIn(x2_cap), FadeIn(w2_cap), FadeIn(p2_cap), FadeIn(mul2), FadeIn(eq2), run_time=0.70 * SLOW)
        cap_ref[0] = self.set_caption(cap_ref[0], "Conv3 extracts high-level motifs across all 32 channels (no Pool after Conv3)", GREY_A)

        x3_cur = p3_cur = fbar3 = None
        vmax_p3 = max(vmax_w3 * vmax_x3, 1e-6)
        for pos in range(n_out3):
            patch = in3_patch[:, pos : pos + 3]
            prods = patch * w3_sub
            sum_shown = float(prods.sum())
            sum_rest = float((data["xp3"][rest3_idx, t0_3 + pos : t0_3 + pos + 3] * data["w3"][f3_star, rest3_idx, :]).sum())
            bn_v = float(bn3_sl[pos])
            rl_v = float(out3_sl[pos])
            clipped = bn_v <= 1e-6
            cx = in3_cells[0][pos + 1].get_center()[0]

            nx, _ = make_grid(patch, m2w, m2h, vmax=vmax_x3, signed=False, relu_mode=True, stroke_color=GREEN_B, font_size=10)
            nx.move_to(np.array([-2.95, mid_y2, 0.0]))
            np_g, _ = make_grid(prods, m2w, m2h, vmax=vmax_p3, stroke_color=TEAL_B, font_size=10)
            np_g.move_to(np.array([2.95, mid_y2, 0.0]))
            nb = make_formula_bar([
                (f"Σ3 = {sum_shown:+.2f}", TEAL_B),
                (f"+ 29ch ({sum_rest:+.2f})", GREY_A),
                (f"= {raw3_sl[pos]:+.2f}", WHITE),
                ("→", GREY_B),
                (f"BN = {bn_v:+.2f}", BLUE_B),
                ("→", GREY_B),
                (f"ReLU = {rl_v:.2f}", RED_B if clipped else GREEN_B),
            ])
            fout = make_cell(rl_v, cw3, 0.54, vmax=vmax_o3, signed=False, relu_mode=True, stroke_color=RED_B if clipped else GREEN_B, stroke_width=2.0, font_size=12).move_to(out3_cells[pos].get_center())
            arr = Arrow(np.array([cx, nb.get_bottom()[1] - 0.03, 0.0]), fout.get_top() + UP * 0.02, buff=0.02, stroke_width=2.0, tip_length=0.12, color=RED_B if clipped else GREEN_B)

            if pos == 0:
                self.play(FadeIn(nx), FadeIn(np_g), FadeIn(nb), GrowArrow(arr), Transform(out3_cells[pos], fout), run_time=1.05 * SLOW)
            else:
                self.play(win3.animate.move_to(np.array([cx, in3_y, 0.0])), run_time=0.55 * SLOW)
                self.play(
                    ReplacementTransform(x3_cur, nx),
                    ReplacementTransform(p3_cur, np_g),
                    ReplacementTransform(fbar3, nb),
                    GrowArrow(arr),
                    Transform(out3_cells[pos], fout),
                    run_time=0.72 * SLOW,
                )
            self.play(FadeOut(arr), run_time=0.18 * SLOW)
            x3_cur, p3_cur, fbar3 = nx, np_g, nb

        self.wait(0.75 * SLOW)
        self.play(
            FadeOut(in3_grid), FadeOut(r_lbls3), FadeOut(in3_tag), FadeOut(win3),
            FadeOut(w3_grid), FadeOut(x3_cur), FadeOut(p3_cur),
            FadeOut(x2_cap), FadeOut(w2_cap), FadeOut(p2_cap), FadeOut(mul2), FadeOut(eq2),
            FadeOut(fbar3), FadeOut(out3_grp),
            run_time=0.60 * SLOW,
        )

        # ------------------------------------------------------------------
        # BEAT 4: GAP (64) -> DENSE(32) -> DENSE(5) + SOFTMAX
        # ------------------------------------------------------------------
        prog = self.swap_progress(prog, 4)
        cap_ref[0] = self.set_caption(cap_ref[0], "Global Average Pool collapses time (64×16 → 64), then Dense layers score the 5 classes", GREY_A)

        def make_bar_col(vals: np.ndarray, color, title_txt: str, max_bars: int = 16, width: float = 2.0) -> VGroup:
            sub = vals[:max_bars]
            vmax_b = max(float(np.max(np.abs(sub))), 1e-6)
            bars = VGroup()
            for v in sub:
                w = max(0.08, (float(max(0.0, v)) / vmax_b) * (width - 0.35))
                bars.add(Rectangle(width=w, height=0.12, stroke_width=0, fill_color=color, fill_opacity=0.88))
            bars.arrange(DOWN, buff=0.07, aligned_edge=LEFT)
            frame = RoundedRectangle(
                corner_radius=0.10, width=width, height=bars.height + 0.50,
                stroke_color=color, stroke_width=1.8, fill_color="#111827", fill_opacity=0.85,
            )
            bars.move_to(frame.get_center() + DOWN * 0.12)
            t = Text(title_txt, font_size=14, color=color).move_to(frame.get_top() + DOWN * 0.22)
            return VGroup(frame, t, bars)

        gap_box = make_bar_col(data["gap"], TEAL_B, "GAP (64)", max_bars=16, width=2.1).move_to(np.array([-4.4, -0.1, 0.0]))
        d32_box = make_bar_col(data["dense32"], BLUE_C, "Dense(32)+ReLU", max_bars=16, width=2.3).move_to(np.array([-1.2, -0.1, 0.0]))
        top_idx = int(np.argmax(data["probs"]))
        prob_rows = make_prob_rows(data["probs"], top_idx).move_to(np.array([3.4, -0.15, 0.0]))
        out_cap = Text("Dense(5) + Softmax", font_size=16, color=GREEN_B).next_to(prob_rows, UP, buff=0.35)

        a1 = Arrow(gap_box.get_right(), d32_box.get_left(), buff=0.15, color=GREY_B, stroke_width=2.4)
        a2 = Arrow(d32_box.get_right(), prob_rows.get_left() + LEFT * 0.12, buff=0.12, color=GREY_B, stroke_width=2.4)

        self.play(FadeIn(gap_box), run_time=0.85 * SLOW)
        self.play(GrowArrow(a1), FadeIn(d32_box), run_time=0.90 * SLOW)
        self.play(
            GrowArrow(a2),
            FadeIn(out_cap),
            LaggedStart(*[FadeIn(r, shift=RIGHT * 0.15) for r in prob_rows], lag_ratio=0.12),
            run_time=1.35 * SLOW,
        )

        win_note = Text(
            f"Demo prediction (untrained weights):  {CLASSES[top_idx]} ({100.0 * data['probs'][top_idx]:.1f}%)",
            font_size=15, color=GREEN_B,
        )
        self.play(ReplacementTransform(cap_ref[0], win_note.to_edge(DOWN, buff=0.25)), run_time=0.60 * SLOW)
        self.wait(2.2 * SLOW)

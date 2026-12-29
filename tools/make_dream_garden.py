#!/usr/bin/env python3
"""꿈속 정원 배경(assets/pixel/dream_garden*.png, 720×480도트) — 원화(assets/illust/first_dream.png)가 오기 전까지 plates.json stand_in이 쓴다.
해가 지평선에 걸린 채 멈춘 저녁, 다듬은 울타리와 돌 의자. _fallen = 꽃잎이 모두 떨어져 쌓인 마지막 꿈. 다시 만들기: python3 tools/make_dream_garden.py"""
import numpy as np
from PIL import Image

W, H = 720, 480
HZ = 188          # 지평선
SUN = (486, 158)
BAYER = np.array([[0, 8, 2, 10], [12, 4, 14, 6], [3, 11, 1, 9], [15, 7, 13, 5]]) / 16.0
hexc = lambda s: np.array([int(s[i:i + 2], 16) for i in (1, 3, 5)], float)


def ramp(t, cols):
    """0~1 값을 색 단계로(4×4 망점으로 사이를 잇는다)"""
    t = np.clip(t, 0, 0.9999) * (len(cols) - 1)
    b = np.tile(BAYER, (H // 4 + 1, W // 4 + 1))[:H, :W]
    i = np.clip(np.floor(t + b * 0.999).astype(int), 0, len(cols) - 1)
    return np.array([hexc(c) for c in cols])[i]


def noise(rng, step, w=W, h=H):
    g = rng.random((h // step + 3, w // step + 3))
    y, x = np.mgrid[0:h, 0:w] / step
    yi, xi = y.astype(int), x.astype(int)
    fy, fx = y - yi, x - xi
    fy, fx = fy * fy * (3 - 2 * fy), fx * fx * (3 - 2 * fx)
    return (g[yi, xi] * (1 - fx) + g[yi, xi + 1] * fx) * (1 - fy) + (g[yi + 1, xi] * (1 - fx) + g[yi + 1, xi + 1] * fx) * fy


def paint(fallen):
    rng = np.random.default_rng(17)
    y, x = np.mgrid[0:H, 0:W].astype(float)
    d = np.hypot((x - SUN[0]) * 0.8, (y - SUN[1]) * 1.25)
    # 하늘: 해 둘레의 꿀빛이 위로 갈수록 자줏빛 어스름으로
    glow = np.clip(1 - d / 430, 0, 1)
    band = noise(rng, 90) * 0.5 + noise(rng, 34) * 0.3
    streak = noise(rng, 60)[(y / 0.22).astype(int) % H, x.astype(int)]
    im = ramp(glow * 0.92 + (streak - 0.5) * 0.16, ["#3a2a42", "#5a3a4c", "#84504e", "#b06c4a", "#d8904c", "#f0b45c", "#fbd684"])
    im[d < 26] = hexc("#fff0bc")
    # 먼 언덕과 나무숲
    for base, amp, step, col in [(172, 16, 120, "#a4664c"), (182, 14, 60, "#7c4c46")]:
        top = base - noise(rng, step)[7] * amp
        im[(y > top) & (y < HZ + 6)] = hexc(col)
    # 잔디: 해 쪽이 밝다
    far = np.clip((y - HZ) / (H - HZ), 0, 1)
    lit = np.clip(1 - np.hypot((x - 440) / 420, (y - HZ) / 210), 0, 1)
    turf = lit * 0.75 + (noise(rng, 14) - 0.5) * 0.18 + (noise(rng, 4) - 0.5) * 0.16 + 0.1
    g = ramp(turf, ["#262a28", "#343a2c", "#4a4c30", "#6a6236", "#947a3e", "#c09a4c"])
    im = np.where((y >= HZ)[..., None], g, im)
    # 돌길: 지평선 쪽으로 좁아지는 길
    mid = 440 - far * 92 + np.sin(far * 5) * 12
    half = 7 + far * 92
    row = np.floor(np.sqrt(far) * 26)
    col = np.floor((x - mid) / (half / 2.4) + (row % 2) * 0.5)
    path = (np.abs(x - mid + (noise(rng, 9) - 0.5) * 10) < half) & (y > HZ + 2)
    tone = (np.sin(row * 12.9 + col * 78.2) * 43758.5) % 1
    seam = (np.abs(np.sqrt(far) * 26 - row) < 0.12) | (np.abs((x - mid) / (half / 2.4) + (row % 2) * 0.5 - col) < 0.07)
    p = ramp(lit * 0.7 + tone * 0.16 + 0.12 - seam * 0.3, ["#2c2830", "#453a3c", "#665048", "#8e6e54", "#ba9060", "#e0b878"])
    im = np.where(path[..., None], p, im)

    def blob(cx, cy, rx, ry, cols, rough=0.3, seed=0):
        """잎 덩이: 해(오른쪽 위) 쪽 가장자리에 빛"""
        r2 = np.random.default_rng(seed + 100)
        n = noise(r2, 7) - 0.5
        e = ((x - cx) / rx) ** 2 + ((y - cy) / ry) ** 2 + n * rough
        t = 0.42 + ((x - cx) / rx * 0.3 - (y - cy) / ry * 0.42) + (noise(r2, 5) - 0.5) * 0.7
        c = ramp(t, cols)
        im[e < 1] = c[e < 1]

    leaf = ["#1c1e24", "#2a2c2a", "#40402c", "#665a34", "#a07c40", "#d8a850"]
    dark = ["#1e1a24", "#2c242c", "#403034", "#64463a", "#9a6a44", "#d0944e"]
    # 멀리 선 뾰족나무
    for i, (cx, hgt, w) in enumerate([(96, 128, 17), (142, 104, 14), (212, 88, 12), (262, 66, 9), (590, 92, 13), (640, 126, 17), (690, 146, 19)]):
        yb = HZ + 12 + hgt * 0.12
        prof = np.clip((y - (yb - hgt)) / hgt, 0, 1)
        n = (noise(np.random.default_rng(i + 5), 5) - 0.5) * 9
        m = (np.abs(x - cx) + n < w * np.sin(prof ** 0.7 * 2.6) ** 0.8) & (y > yb - hgt) & (y < yb)
        t = 0.36 + (SUN[0] - cx) / abs(SUN[0] - cx) * (x - cx) / w * 0.34 + (noise(np.random.default_rng(i + 40), 4) - 0.5) * 0.5
        im[m] = ramp(t, dark)[m]
    # 다듬은 울타리 두 줄
    for i in range(9):
        blob(40 + i * 34, 214 + (i % 2) * 2, 24, 16, dark, 0.3, i)
        if i < 6:
            blob(556 + i * 32, 214 + (i % 2) * 2, 24, 17, dark, 0.3, i + 20)
    # 꽃 덤불(시든 장밋빛)
    for i, (cx, cy, rx) in enumerate([(210, 262, 46), (146, 286, 58), (66, 318, 78), (548, 262, 48), (616, 288, 62), (690, 326, 80), (18, 392, 96), (708, 420, 100)]):
        im[(((x - cx + rx * 0.25) / (rx * 1.1)) ** 2 + ((y - cy - rx * 0.36) / (rx * 0.3)) ** 2) < 1] *= 0.62
        blob(cx, cy, rx, rx * 0.52, leaf, 0.42, i + 50)
        r2 = np.random.default_rng(i + 200)
        for _ in range(int(rx * 0.75)):
            a, q = r2.random() * 6.283, r2.random() ** 0.5 * 0.86
            fx, fy = int(cx + np.cos(a) * q * rx), int(cy - 2 + np.sin(a) * q * rx * 0.46)
            if 2 < fx < W - 4 and 2 < fy < H - 4:
                c = hexc(["#a85c54", "#c87c60", "#e4a878", "#8a4a50"][r2.integers(4)])
                im[fy:fy + 3, fx:fx + 3] = c * 0.8
                im[fy:fy + 2, fx + 1:fx + 3] = c
                im[fy, fx + 2] = hexc("#f8dca0")

    # 돌 의자: 긴 그림자가 왼쪽 앞으로 눕는다
    def rect(x0, y0, x1, y1, c):
        im[y0:y1, x0:x1] = hexc(c)
    for i in range(34):
        im[250 + i // 2, 292 - i * 3:420 - i * 3] *= 0.68
    for x0 in (302, 404):
        rect(x0, 224, x0 + 16, 252, "#5a4a48")
        rect(x0 + 11, 224, x0 + 16, 252, "#a47c58")
        rect(x0, 250, x0 + 16, 252, "#352c34")
    rect(290, 210, 432, 226, "#7a6254")
    rect(290, 210, 432, 214, "#d8aa6c")
    rect(290, 222, 432, 226, "#4a3c40")
    rect(429, 212, 432, 224, "#e8c080")
    for sx, sy in ((322, 217), (371, 219), (398, 216), (345, 221)):
        rect(sx, sy, sx + 5, sy + 1, "#5c4a46")
    # 꽃잎: 떠 있는 것은 plate_air가 그린다. 여기는 바닥에 내린 것
    r2 = np.random.default_rng(9)
    for _ in range(5200 if fallen else 90):
        px, py = r2.integers(4, W - 6), int(HZ + 26 + (H - HZ - 30) * r2.random())
        if fallen and r2.random() > 0.25 + 0.75 * np.exp(-((px - 360) / 210) ** 2):
            continue
        if 210 <= py < 252 and 288 < px < 434:
            continue
        c = hexc(["#c87860", "#e0a070", "#f0c890", "#a86058"][r2.integers(4)]) * (0.62 + 0.4 * lit[py, px])
        im[py, px:px + 3] = c
        im[py + 1, px:px + 2] = c * 0.8
    # 가장자리를 어둡게
    v = np.clip(np.hypot((x - W / 2) / (W * 0.62), (y - H * 0.46) / (H * 0.66)), 0, 1.3)
    b = np.tile(BAYER, (H // 4 + 1, W // 4 + 1))[:H, :W]
    im *= (1 - np.floor(np.clip(v - 0.55, 0, 1) * 6 + b) / 6 * 0.75)[..., None]
    return Image.fromarray(np.clip(im, 0, 255).astype("uint8"))


for name, fallen in (("dream_garden", False), ("dream_garden_fallen", True)):
    paint(fallen).convert("P", palette=Image.ADAPTIVE, colors=96).convert("RGB").save("assets/pixel/%s.png" % name, optimize=True)


def flower():
    """노인이 두 손에 받친 시든 꽃(투명, 정원과 같은 크기 — 손 자리에 놓는다)"""
    art = ["...ab.bc...",
           "..abbcbcb..",
           ".abdbbdccb.",
           ".bbddeddcc.",
           "..bdeeedc..",
           ".ab.ded.cb.",
           ".a..gd...b.",
           "....g......",
           "...hg.g....",
           "..h.gg.....",
           "....g......"]
    col = {"a": "#7a4a4c", "b": "#a86a5c", "c": "#d8a07c", "d": "#8a5450", "e": "#e8c078", "g": "#6a6a3c", "h": "#8a7c48"}
    im = Image.new("RGBA", (W, H))
    for r, line in enumerate(art):
        for c, ch in enumerate(line):
            if ch in col:
                im.putpixel((353 + c, 235 + r), tuple(int(v) for v in hexc(col[ch])) + (255,))
    return im


flower().save("assets/pixel/dream_flower.png", optimize=True)

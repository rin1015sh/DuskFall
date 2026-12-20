"""메인 메뉴 일러스트 굽기(2026-12-20) — 위: 수도 칼레단·해시계탑(밝고 평화로운 해 기우는 낮), 아래: 해시계탑 밑 닻의 방.

python3 tools/art/make_title_art.py [--out assets/title] [--preview <png>]

그림 공간: 폭 640 × 높이 800 도트(화면 2배 = 1280 × 720 한 화면). 위 화면 y 0~360, 땅 단면 360~440, 아래 화면 440~800.
층마다 PNG(시차·애니메이션은 scenes/ui/title_art.gd가 맡음):
  sky(하늘·반해) · clouds_far/clouds_near(가로로 이어지는 띠) · mountains · sea(+ sea_glint 반짝임) · city(칼레단·해시계탑·궁)
  · mid(성벽·문루·집) · fore(언덕·석상·나무 줄기·땅 단면·동굴 천장) · sway(잎·풀 — 흔들림 셰이더) · cave(닻의 방) · cave_fore · glow(빛 판)
  · logo · 작은 움직임 그림(flame·bird·flag 프레임 띠) · layout.json(횃불·등불·배 자리).
빛: 해는 오른쪽 지평선(반해 — 게임 상징), 빛은 오른쪽에서 — 밝은 면은 오른쪽, 그늘은 왼쪽.
"""
import json
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(__file__))
from title_lib import (Layer, blur, edge, ellipse_mask, fbm, hx, lit_shade, line_mask, mix, noise, noise1,  # noqa: E402
                       pick, poly_mask, ramp, rect_mask, shift, bayer)

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
OUT = os.path.join(ROOT, "assets", "title")
if "--out" in sys.argv:
    OUT = os.path.abspath(sys.argv[sys.argv.index("--out") + 1])
W, H = 640, 800
HORIZON = 203
SUN = (522.0, 203.0, 25.0)
LAYOUT = {"size": [W, H], "top": 0, "bottom": 440, "torches": [], "ships": [], "flags": [], "lantern": [], "birds": []}

# ── 색 계단 ───────────────────────────────────────
SKY = ramp("#3d6aa6", "#4a78b1", "#5986bb", "#6894c4", "#78a1cb", "#8aaed1", "#9dbad5", "#b2c6d6", "#c8d1d3", "#dcd8c6", "#ead9b0", "#f2d699")
CLOUD = ramp("#7f8fae", "#97a5bf", "#afbbcd", "#c6cfdb", "#dde3e9", "#f0f1ef", "#fffaf0")
CLOUD_WARM = ramp("#b39f9a", "#cdb5a6", "#e4cbb0", "#f4dcbb", "#fdecce", "#fff7e4")
FAR_MT = ramp("#6f7fa3", "#7c8cad", "#8a99b7", "#98a6c0", "#a7b3c9", "#b6c0d1")
SNOW = ramp("#a9b6cb", "#c2ccda", "#d9e0e8", "#edf1f3", "#fbfbf8")
NEAR_MT = ramp("#4e5d6e", "#596a78", "#657783", "#72848c", "#829390", "#93a196", "#a8b19c")
NEAR_GREEN = ramp("#4d6352", "#58705a", "#647c5f", "#728a66", "#83996c")
SEA = ramp("#3f6b80", "#4a778a", "#568395", "#6491a0", "#73a0ab", "#86afb5", "#9cbebf", "#b6cec8", "#d0ddd2")
GLINT = ramp("#e9e2c4", "#fff3cf", "#fffbe9")
FIELD = ramp("#7e8a5a", "#8d9862", "#9ba66b", "#aab374", "#bfc283", "#d0cb8e")
STONE_W = ramp("#7d7b7c", "#8f8b88", "#a39d95", "#b8b0a2", "#cbc1ae", "#ddd2ba", "#ece2c8")  # 해시계탑·성벽 밝은 돌
ROOF = ramp("#5b4a4c", "#6d5654", "#80625a", "#94705f", "#a97f66")
ROOF_SLATE = ramp("#4a5566", "#566376", "#637286", "#728296", "#8393a6")
WALL_HOUSE = ramp("#8c8378", "#a1968a", "#b6aa99", "#cabda8", "#dccfb7")
BRONZE = ramp("#5a4630", "#7a5e3a", "#9c7a46", "#c19b56", "#e2bf6d", "#f6dc93")
GRASS = ramp("#2f4024", "#3a4d29", "#46592e", "#536633", "#617339", "#71823f", "#869247", "#9ea251", "#b8b05e")
LEAF = ramp("#24351f", "#2e4224", "#394f29", "#455d2e", "#536b33", "#637a38", "#768a3f", "#8d9b48", "#a7aa54")
LEAF_GOLD = ramp("#6d5a2a", "#86702f", "#a08936", "#b8a03f", "#cfb54c")
BARK = ramp("#2a231f", "#362c26", "#43372e", "#524337", "#625040", "#73604c")
STATUE = ramp("#3b403f", "#4a504d", "#5a605b", "#6b7169", "#7d8378", "#909587", "#a5a898", "#bcbdaa")
MOSS = ramp("#3f4d2c", "#4c5c32", "#5b6b38")
EARTH = ramp("#1a1412", "#221a16", "#2c221c", "#372a22", "#433329", "#4f3d30", "#5d4838")
ROCK_DARK = ramp("#0e0c11", "#141119", "#1a1620", "#211c27", "#29222f", "#332a37", "#3e3240", "#4a3b4a")
AMBER = ramp("#5c2414", "#7a3317", "#9a461a", "#bb5d1e", "#d87a26", "#eb9a35", "#f6bb52", "#fcd97a", "#fff1b5")
CAVE_STONE = ramp("#17141b", "#1f1a23", "#29212b", "#352a33", "#43343b", "#544044", "#684e4c", "#7e5e54", "#96705c")
BANNER = ramp("#2a0d0f", "#3c1214", "#521719", "#6b1d1d", "#842521", "#9c3025")


def save(layer_or_img, name, crop=None):
    img = layer_or_img.image() if isinstance(layer_or_img, Layer) else layer_or_img
    if crop:
        img = img.crop(crop)
    img.save(os.path.join(OUT, name + ".png"))
    return img


# ── 하늘 ─────────────────────────────────────────
def draw_sky():
    L = Layer(W, 400)
    yy, xx = np.mgrid[0:400, 0:W].astype(np.float32)
    t = np.clip(yy / (HORIZON + 10), 0, 1) ** 1.35
    d = np.hypot(xx - SUN[0], (yy - SUN[1]) * 1.6)
    warm = np.clip(1.0 - d / 330.0, 0, 1) ** 1.6
    tt = np.clip(t * 0.86 + warm * 0.42, 0, 1)
    L.put(np.ones((400, W), bool), pick(tt, SKY, 1.0))
    # 반해 둘레 빛무리(3단)
    for r, col in ((SUN[2] * 2.6, hx("#f3dca4")), (SUN[2] * 1.75, hx("#f8e7b9")), (SUN[2] * 1.3, hx("#fdf2cf"))):
        ring = (np.hypot(xx - SUN[0], yy - SUN[1]) < r + bayer(400, W) * 3.0) & (yy < HORIZON + 2)
        L.put(ring, col)
    core = (np.hypot(xx - SUN[0], yy - SUN[1]) < SUN[2]) & (yy < HORIZON + 2)
    L.put(core, hx("#fffbea"))
    L.put(core & (np.hypot(xx - SUN[0] - 4, yy - SUN[1] + 6) > SUN[2] - 2), hx("#fff1c4"))
    return save(L, "sky")


# ── 구름(가로로 이어지는 띠) ─────────────────────────
def cloud_band(w, h, seed, n, ymin, ymax, scale):
    rng = np.random.default_rng(seed)
    m = np.zeros((h, w), bool)
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    for _ in range(n):
        cx = rng.uniform(0, w)
        base = rng.uniform(ymin, ymax)
        width = rng.uniform(40, 130) * scale
        for _k in range(int(width / 7)):
            bx = cx + rng.uniform(-width / 2, width / 2)
            r = rng.uniform(5, 15) * scale * (1.0 - abs(bx - cx) / width)
            if r < 2:
                continue
            by = base - r * rng.uniform(0.2, 0.9)
            for off in (-w, 0, w):
                m |= (((xx - bx - off) / (r * 1.25)) ** 2 + ((yy - by) / r) ** 2 <= 1.0) & (yy <= base)
    nz = fbm(h, w, 10, seed + 5, 2, wrap_x=True)
    m = blur(m, 2) + (nz - 0.5) * 0.5 > 0.45
    L = Layer(w, h)
    s = lit_shade(m, 3, -2, 4)
    s = np.clip(s * 0.8 + (1 - yy / h) * 0.35 + (nz - 0.5) * 0.3, 0, 1)
    col = pick(s, CLOUD, 1.0)
    warmside = np.clip((xx / w - 0.55) * 2.0, 0, 1) * 0.0  # 띠는 흐르므로 따뜻한 쪽은 셰이더가
    L.put(m, mix(col, pick(s, CLOUD_WARM, 1.0), warmside))
    rim = edge(m, 2, -1) & (s > 0.55)
    L.put(rim, CLOUD[-1])
    return L


def draw_clouds():
    save(cloud_band(1280, 150, 11, 9, 60, 140, 0.75), "clouds_far")
    save(cloud_band(1280, 170, 23, 6, 70, 160, 1.25), "clouds_near")


# ── 산 ───────────────────────────────────────────
def range_top(xs, peaks, base, seed, amp):
    y = np.full(len(xs), float(base))
    for c, hgt, wid in peaks:
        k = np.clip(1.0 - np.abs(xs - c) / wid, 0, 1)
        y = np.minimum(y, base - hgt * k ** 1.15)
    y += (noise1(len(xs), 9, seed) - 0.5) * amp + (noise1(len(xs), 3, seed + 7) - 0.5) * amp * 0.35
    return y


def mountain(L, xs_top, ramp_body, seed, snow_depth, haze, haze_col, light=1.0, green=None, bottom=HORIZON + 12):
    """산 한 줄: 실루엣 아래를 면으로 칠한다 — 능선 기울기(오른쪽으로 내려가면 빛 면)와 낮은 주파수 골 잡음."""
    h, w = L.h, L.w
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    top = xs_top[None, :]
    m = (yy >= top) & (yy < bottom)
    below = np.clip(yy - top, 0, 200)
    # 높이 밭: 실루엣을 아래로 내린 것 + 골(굵은 잡음, 세로로 늘임)
    n1 = noise(h, w, 16, seed)
    n2 = noise(h, w, 7, seed + 3)
    gul = (n1 - 0.5) * 2.0 + (n2 - 0.5) * 0.8
    # 가로 기울기: 실루엣 기울기를 아래로 끌고 내려가며 흐리게 + 골 기울기
    sl = np.zeros(W, np.float32)
    sl[1:-1] = xs_top[2:] - xs_top[:-2]
    sl = np.convolve(sl, np.ones(7) / 7, mode="same")
    slope = np.repeat(sl[None, :], h, 0)
    sm = np.zeros_like(slope)
    for k, d in enumerate((0, 6, 14, 26)):
        sm += np.roll(slope, d, 1) * (0.5 if k == 0 else 0.5 / 3)  # 아래로 갈수록 왼쪽 능선 영향(빛이 오른쪽이라 왼쪽 면 그늘이 퍼짐)
    gx = np.roll(gul, -1, 1) - np.roll(gul, 1, 1)
    face = 0.5 + np.tanh(sm * 0.9) * 0.32 + gx * 1.8 * light
    face -= np.clip(below / 90.0, 0, 1) * 0.18
    s = np.clip(face, 0, 1)
    col = pick(s, ramp_body, 0.45)
    if green is not None:
        g = (below > 22 + gul * 10) & (yy > HORIZON - 30)
        col = np.where(g[..., None], pick(s, green, 0.45), col)
    if snow_depth > 0:
        streak = noise(h, w, 3, seed + 9)
        sd = snow_depth * (0.5 + 0.7 * n1) * (0.6 + 0.8 * streak)
        sn = below < sd
        col = np.where(sn[..., None], pick(np.clip(s + 0.12, 0, 1), SNOW, 0.45), col)
    col = mix(col, haze_col, haze)
    L.put(m, col)
    L.put(edge(m, 0, -1) & (s > 0.5), mix(SNOW[-1] if snow_depth else ramp_body[-1], haze_col, haze))
    return m


def draw_mountains():
    L = Layer(W, 400)
    xs = np.arange(W, dtype=np.float32)
    haze = hx("#b8c3d1")
    # 먼 산줄기(왼쪽 큰 봉우리·오른쪽 낮은 줄 — 해 뒤)
    far = range_top(xs, [(60, 120, 150), (190, 92, 110), (300, 40, 90), (410, 30, 80), (600, 62, 120)], HORIZON + 4, 3, 10)
    mountain(L, far, FAR_MT, 31, 26, 0.35, haze)
    near = range_top(xs, [(-10, 96, 120), (120, 60, 90), (240, 22, 60), (470, 20, 60), (640, 70, 130)], HORIZON + 8, 9, 7)
    mountain(L, near, NEAR_MT, 47, 8, 0.12, haze, 1.2, NEAR_GREEN)
    return save(L, "mountains")


# ── 바다 ─────────────────────────────────────────
def land_masks():
    """먼 기슭·칼레단 반도·오른쪽 기슭 땅(바다 위) — 도시를 올릴 자리."""
    xs = np.arange(W, dtype=np.float32)
    yy, xx = np.mgrid[0:400, 0:W].astype(np.float32)
    far = yy < HORIZON + 2 + (noise1(W, 14, 61) * 5)[None, :]
    coast = 262 + (noise1(W, 20, 63) - 0.5) * 20 - np.clip((np.abs(xs - 300) - 150) / 2.2, 0, 80)
    jag = (noise(400, W, 7, 64) - 0.5) * 22
    pen = (yy >= HORIZON - 2) & (yy < coast[None, :]) & (xx > 105 + (yy - 200) * 0.3 + jag) & (xx < 495 - (yy - 200) * 0.6 + jag)
    rtop = 194 - np.clip(xs - 540, 0, 200) * 0.22 + (noise1(W, 12, 65) - 0.5) * 10
    right = (yy >= rtop[None, :]) & (xx > 548 - (yy - 200) * 1.3 + (noise(400, W, 6, 66) - 0.5) * 10) & (yy < 250)
    return far, pen, right


def draw_sea():
    L = Layer(W, 400)
    G = Layer(W, 400)
    yy, xx = np.mgrid[0:400, 0:W].astype(np.float32)
    m = (yy >= HORIZON) & (yy < 360)
    t = 1.0 - np.clip((yy - HORIZON) / 120.0, 0, 1) ** 0.7
    sunpath = np.clip(1.0 - np.abs(xx - SUN[0]) / (30 + (yy - HORIZON) * 0.9), 0, 1)
    wav = noise(400, W, 5, 71)
    rows = ((yy.astype(int) % 3) == 0)
    tt = np.clip(t * 0.85 + sunpath * 0.25 + (wav - 0.5) * 0.12 * rows, 0, 1)
    L.put(m, pick(tt, SEA, 0.8))
    # 물결 띠(가로 짧은 줄) — 가까울수록 길게
    dash = (noise(400, W, 2.5, 73) > 0.72) & rows & m
    L.put(dash & (t > 0.35), SEA[-1])
    L.put(dash & (t <= 0.35), SEA[3])
    # 해 반짝임 길(셰이더가 깜박임)
    g = m & (noise(400, W, 1.6, 77) + sunpath * 0.55 > 1.08) & rows & (sunpath > 0.05)
    G.put(g, pick(np.clip(sunpath, 0, 1), GLINT, 0.6))
    save(G, "sea_glint")
    return save(L, "sea")


# ── 칼레단(먼 도시)·해시계탑·궁 ────────────────────────
def house(L, x, y, s, rng, haze, slate=None):
    """작은 집 하나(바닥 가운데 x, 바닥 y, 크기 s ≥ 1)."""
    w = int(max(2, round(s * 1.6 + rng.uniform(-0.5, 1.2))))
    hgt = int(max(1, round(s * 0.9 + rng.uniform(0, 1.0))))
    rh = int(max(1, round(s * 0.75)))
    x0 = int(x - w / 2)
    if slate is None:
        slate = rng.random() < 0.3
    rr = ROOF_SLATE if slate else ROOF
    hz = hx("#b8c3d1")
    for i in range(w):
        lit = i >= w * 0.55
        c = WALL_HOUSE[3 if lit else 1] if i < w - 1 else WALL_HOUSE[4]
        for j in range(hgt):
            yy = int(y) - 1 - j
            if 0 <= yy < L.h and 0 <= x0 + i < L.w:
                L.rgb[yy, x0 + i] = mix(c, hz, haze)
                L.a[yy, x0 + i] = True
        if hgt >= 2 and s >= 2.2 and i % 2 == 1 and i < w - 1 and rng.random() < 0.6:  # 창
            yy = int(y) - 1 - hgt // 2
            if 0 <= yy < L.h and 0 <= x0 + i < L.w:
                L.rgb[yy, x0 + i] = mix(hx("#4b4240") if rng.random() < 0.85 else hx("#f2cf7a"), hz, haze)
    # 지붕: 위로 갈수록 좁아짐, 오른쪽 빛
    for j in range(rh):
        inset = int(round(j * (w / 2) / (rh + 0.6)))
        for i in range(-1 + inset, w + 1 - inset):
            yy = int(y) - 1 - hgt - j
            xx = x0 + i
            if 0 <= yy < L.h and 0 <= xx < L.w:
                k = 3 if i >= w / 2 else 1
                if j == 0:
                    k -= 1
                L.rgb[yy, xx] = mix(rr[max(0, k)], hz, haze)
                L.a[yy, xx] = True


def draw_tower(L, cx, base, top, haze):
    """해시계탑: 층 여덟, 층마다 처마 띠, 꼭대기 청동 고리와 비스듬한 바늘."""
    hz = hx("#b8c3d1")
    n = 8
    hgt = base - top
    ys = np.linspace(base, top + 22, n + 1)
    for k in range(n):
        y0, y1 = ys[k + 1], ys[k]
        wb = 30 - k * 2.4
        wt = wb - 2.2
        for y in range(int(y0), int(y1)):
            f = (y - y0) / max(1, (y1 - y0))
            wd = wt + (wb - wt) * f
            x0, x1 = int(round(cx - wd / 2)), int(round(cx + wd / 2))
            for x in range(x0, x1):
                u = (x - x0) / max(1, (x1 - x0))
                kk = 1 if u < 0.28 else (3 if u < 0.62 else 5)
                if u > 0.9:
                    kk = 4
                c = STONE_W[kk]
                if (y - int(y0)) % 9 in (4, 5) and 0.15 < u < 0.85 and (x - x0) % 4 == 2:  # 창(아치)
                    c = hx("#3e3a3d") if u < 0.62 else hx("#5a4d46")
                L.rgb[y, x] = mix(c, hz, haze)
                L.a[y, x] = True
        # 처마: 밝은 줄 + 그 밑 그늘 줄, 양옆 한 칸 내밂
        yc = int(y0)
        for x in range(int(cx - wt / 2) - 2, int(cx + wt / 2) + 2):
            u = (x - (cx - wt / 2)) / wt
            L.rgb[yc, x] = mix(STONE_W[6] if u > 0.45 else STONE_W[4], hz, haze)
            L.a[yc, x] = True
            if yc + 1 < L.h:
                L.rgb[yc + 1, x] = mix(STONE_W[0], hz, haze)
                L.a[yc + 1, x] = True
    # 꼭대기: 둥근 지붕 + 청동 고리 + 바늘
    ty = int(top + 22)
    dome = ellipse_mask(L.w, L.h, cx, ty, 7, 7) & (np.mgrid[0:L.h, 0:L.w][0] < ty)
    sh = lit_shade(dome, 3, -2, 2)
    L.put(dome, mix(pick(sh, BRONZE, 0.6), hz, haze * 0.5))
    yy, xx = np.mgrid[0:L.h, 0:L.w].astype(np.float32)
    ring = (np.abs(np.hypot((xx + 0.5 - cx) / 16.0, (yy + 0.5 - (ty - 6)) / 5.0) - 1.0) < 0.09)
    L.put(ring, mix(np.where((xx > cx)[..., None], BRONZE[4], BRONZE[2]), hz, haze * 0.5))
    needle = line_mask(L.w, L.h, [(cx - 5, ty - 2), (cx + 19, top - 18)], 2)
    L.put(needle, mix(BRONZE[3], hz, haze * 0.4))
    L.put(line_mask(L.w, L.h, [(cx - 4, ty - 3), (cx + 19, top - 18)], 1) & needle, mix(BRONZE[5], hz, haze * 0.3))
    LAYOUT["needle_tip"] = [cx + 19, top - 18]


def draw_city():
    L = Layer(W, 400)
    rng = np.random.default_rng(5)
    far, pen, right = land_masks()
    yy, xx = np.mgrid[0:400, 0:W].astype(np.float32)
    hz = hx("#b8c3d1")
    # 땅: 먼 기슭(밭) · 반도 · 오른쪽 기슭
    fld = fbm(400, W, 6, 81, 2)
    land = (far & (yy >= HORIZON - 3)) | pen | right
    hz_t = np.clip(1.0 - (yy - HORIZON) / 70.0, 0, 1) * 0.45
    L.put(land, mix(pick(np.clip(fld * 0.8 + 0.1, 0, 1), FIELD, 0.8), hz, hz_t))
    rsh = lit_shade(right, 3, -2, 5)
    L.put(right, mix(pick(np.clip(rsh * 0.8 + (fld - 0.5) * 0.3, 0, 1), NEAR_GREEN, 0.6), hz, 0.25))
    cliff = right & (yy > 236 + (noise(400, W, 4, 67) - 0.5) * 6)
    L.put(cliff, mix(pick(np.clip(lit_shade(cliff, 3, 0, 2) * 0.7, 0, 1), NEAR_MT, 0.5), hz, 0.2))
    L.put(edge(pen, 0, 1) | edge(right, 0, 1), hx("#d8d3b8"))  # 물가 모래 줄
    # 궁 언덕
    hill = poly_mask(W, 400, [(392, 214), (408, 196), (430, 186), (452, 188), (470, 200), (482, 214)])
    L.put(hill, mix(pick(lit_shade(hill, 3, -1, 3), NEAR_GREEN, 0.6), hz, 0.3))
    # 집: 먼 쪽부터
    pts = []
    for _ in range(2600):
        x = rng.uniform(110, 490)
        y = rng.uniform(HORIZON + 1, 268)
        if not pen[int(y), int(x)] or hill[int(y), int(x)]:
            continue
        pts.append((y, x))
    for _ in range(120):
        x = rng.uniform(150, 470)
        y = rng.uniform(HORIZON - 2, HORIZON + 3)
        pts.append((y, x))
    pts.sort()
    for y, x in pts:
        s = 1.0 + (y - HORIZON) / 18.0
        house(L, x, y, s, rng, float(np.clip(1.0 - (y - HORIZON) / 75.0, 0, 1) * 0.42))
    # 해시계탑 그림자(해가 오른쪽 낮게 — 왼쪽으로 길게)
    shadow = poly_mask(W, 400, [(242, 252), (258, 252), (150, 240), (120, 236)]) & L.a
    L.rgb[shadow] = L.rgb[shadow] * np.array([0.72, 0.74, 0.86])
    draw_tower(L, 250, 252, 62, 0.16)
    # 궁(언덕 위): 성벽 + 탑 넷 + 큰 탑
    for (tx, ty, tw, th) in ((418, 190, 6, 18), (446, 186, 7, 24), (462, 192, 5, 15), (432, 182, 8, 30), (404, 198, 5, 11)):
        body = rect_mask(W, 400, tx - tw / 2, ty - th, tx + tw / 2, ty)
        sh = np.clip((xx - (tx - tw / 2)) / tw, 0, 1)
        L.put(body, mix(pick(0.25 + sh * 0.7, STONE_W, 0.5), hz, 0.32))
        cone = poly_mask(W, 400, [(tx - tw / 2 - 1, ty - th), (tx, ty - th - tw * 1.3), (tx + tw / 2 + 1, ty - th)])
        L.put(cone, mix(np.where((xx > tx)[..., None], ROOF_SLATE[3], ROOF_SLATE[1]), hz, 0.32))
        LAYOUT["flags"].append([tx, int(ty - th - tw * 1.3) - 1, 0.5])
    wall = rect_mask(W, 400, 404, 192, 470, 200)
    L.put(wall, mix(pick(np.clip((xx - 404) / 66, 0, 1) * 0.6 + 0.3, STONE_W, 0.5), hz, 0.32))
    L.put(wall & (yy < 193) & ((xx.astype(int) % 3) == 0), mix(STONE_W[1], hz, 0.3))
    return save(L, "city")


# ── 가운데: 성벽·문루·큰 탑·아랫마을 ─────────────────────
WALL_PATH = [(0, 318), (90, 311), (200, 303), (318, 296), (330, 296), (470, 287), (640, 279)]


def wall_top(x):
    xs = [p[0] for p in WALL_PATH]
    ys = [p[1] for p in WALL_PATH]
    return float(np.interp(x, xs, ys))


def stone_face(h, w, seed, course=3):
    """쌓은 돌 면 무늬 0~1(줄눈 0, 돌 0.5~1)."""
    n = noise(h, w, 3, seed)
    yy, xx = np.mgrid[0:h, 0:w]
    row = yy // course
    off = (row % 2) * 3
    joint_h = (yy % course) == 0
    joint_v = ((xx + off) % 7) == 0
    v = 0.55 + (n - 0.5) * 0.5
    v = np.where(joint_h | joint_v, 0.15, v)
    return v


def draw_square_tower(L, x0, x1, side, top, bottom, seed, windows=True, gate=False):
    """앞면(x0~x1) + 오른쪽 옆면(side 폭 — 빛) + 성가퀴."""
    h, w = L.h, L.w
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    sf = stone_face(h, w, seed)
    front = rect_mask(w, h, x0, top, x1, bottom)
    sidem = poly_mask(w, h, [(x1, top), (x1 + side, top - side * 0.5), (x1 + side, bottom - side * 0.5), (x1, bottom)])
    streak = (noise(h, w, 2, seed + 5) * 0.5 + noise(h, w, 9, seed + 6) * 0.5)
    streak = np.repeat(streak[:1], h, 0) * 0.6 + streak * 0.4
    wt = np.clip(0.12 + sf * 0.3 + (xx - x0) / (x1 - x0) * 0.1 - (streak - 0.5) * 0.35 - np.clip((yy - top) / 260.0, 0, 0.12), 0, 1)
    L.put(front, pick(wt, STONE_W, 0.3))
    L.put(sidem, pick(np.clip(0.55 + sf * 0.4 - (streak - 0.5) * 0.25, 0, 1), STONE_W, 0.3))
    L.put((front | sidem) & (yy > bottom - 22) & (noise(h, w, 2, seed + 7) > 0.58 + (bottom - yy) / 60.0), pick(noise(h, w, 2, seed + 8), MOSS, 0.5))
    L.put(rect_mask(w, h, x0, top + 2, x1, top + 4) & front, STONE_W[0])
    # 성가퀴(앞면 위)
    for x in range(int(x0) - 1, int(x1) + 1):
        if ((x - int(x0)) // 3) % 2 == 0:
            L.put(rect_mask(w, h, x, top - 3, x + 1, top), STONE_W[3])
    L.put(rect_mask(w, h, x0 - 1, top, x1 + 1, top + 1), STONE_W[5])
    L.put(rect_mask(w, h, x0 - 1, top + 1, x1 + 1, top + 2), STONE_W[0])
    if windows:
        for wy in range(int(top) + 10, int(bottom) - 14, 16):
            for wx in np.linspace(x0 + 6, x1 - 8, max(1, int((x1 - x0) // 16))):
                win = rect_mask(w, h, wx, wy, wx + 3, wy + 6) | ellipse_mask(w, h, wx + 1.5, wy, 1.6, 1.6)
                L.put(win, hx("#2c2830"))
                L.put(rect_mask(w, h, wx + 2, wy, wx + 3, wy + 6) & win, hx("#4a4148"))
    if gate:
        gx = (x0 + x1) / 2
        g = rect_mask(w, h, gx - 6, bottom - 14, gx + 6, bottom) | ellipse_mask(w, h, gx, bottom - 14, 6, 5)
        L.put(g, hx("#231f26"))
        L.put(edge(g, 0, -1) | edge(g, -1, 0), STONE_W[6])


def draw_mid():
    L = Layer(W, 400)
    rng = np.random.default_rng(9)
    h, w = L.h, L.w
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    # 아랫마을 땅
    shore = 272 + (noise1(W, 18, 91) - 0.5) * 8
    land = yy >= shore[None, :]
    L.put(land, pick(np.clip(fbm(h, w, 5, 93, 2) * 0.7, 0, 1), FIELD, 0.8))
    L.put(edge(land, 0, -1), hx("#d8d3b8"))
    L.put(shift(edge(land, 0, -1), 0, 1) & land, hx("#8f8a6b"))
    behind, front = [], []
    for _ in range(1500):
        x = rng.uniform(-6, 646)
        y = rng.uniform(274, 360)
        if y < shore[int(np.clip(x, 0, W - 1))] + 2:
            continue
        (behind if y < wall_top(x) + 12 else front).append((y, x))
    behind.sort()
    front.sort()
    for y, x in behind:
        house(L, x, y, 2.2 + (y - 270) / 16.0, rng, 0.08)
    # 성벽: 걷는 길(윗면 3) + 앞면 12, 성가퀴
    sf = stone_face(h, w, 97)
    tops = np.array([wall_top(x) for x in range(W)], np.float32)
    face = (yy >= tops[None, :]) & (yy < tops[None, :] + 13)
    walk = (yy >= tops[None, :] - 3) & (yy < tops[None, :])
    L.put(face, pick(np.clip(0.32 + sf * 0.32 + (yy - tops[None, :]) * -0.006, 0, 1), STONE_W, 0.3))
    L.put(walk, STONE_W[5])
    L.put(walk & (yy == tops[None, :] - 1), STONE_W[3])
    mer = ((xx.astype(int) // 3) % 2 == 0) & (yy >= tops[None, :] - 6) & (yy < tops[None, :] - 3)
    L.put(mer, STONE_W[4])
    L.put(mer & (((xx.astype(int)) % 3) == 2), STONE_W[2])
    L.put((yy >= tops[None, :] + 13) & (yy < tops[None, :] + 15) & (xx < 640), hx("#4f4c47"))
    # 문루(성벽 가운데) · 왼쪽 큰 탑(액자)
    draw_square_tower(L, 300, 344, 9, 236, 312, 101, gate=True)
    LAYOUT["flags"] += [[306, 226, 1.0], [338, 226, 1.0]]
    draw_square_tower(L, -12, 54, 14, 140, 400, 103)
    LAYOUT["flags"].append([28, 128, 1.6])
    for y, x in front:
        house(L, x, y, 3.0 + (y - 300) / 12.0, rng, 0.0)
    return save(L, "mid")


# ── 앞: 언덕·석상·나무·땅 단면·동굴 천장 ─────────────────────
def ground_top(xs):
    y = np.interp(xs, [0, 120, 230, 360, 450, 505, 560, 640], [326, 334, 343, 340, 322, 300, 293, 290])
    return y + (noise1(len(xs), 6, 121) - 0.5) * 5 + (noise1(len(xs), 2, 123) - 0.5) * 2


def blob_mass(h, w, centers, seed, rough=0.5):
    """둥근 덩이 여럿의 합(잎·바위) — 가장자리를 잡음으로 흔듦."""
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    f = np.full((h, w), -9.0, np.float32)
    for cx, cy, r in centers:
        f = np.maximum(f, 1.0 - np.hypot((xx - cx) / r, (yy - cy) / (r * 0.85)))
    n = fbm(h, w, 4, seed, 3)
    return f + (n - 0.5) * rough > 0.0


def leaves(L, S, centers, seed, gold=0.0):
    """잎 덩이: 큰 덩이 안에 작은 송이(반지름 4~8)를 깔고 송이마다 오른쪽 위 빛 — 송이 아래 왼쪽은 그늘 테."""
    h, w = S.h, S.w
    region = blob_mass(h, w, centers, seed, 0.35)
    rng = np.random.default_rng(seed)
    ys, xs = np.nonzero(region)
    if len(ys) == 0:
        return region
    bigsh = lit_shade(region, 4, -3, 8)
    pts = []
    for gy in range(int(ys.min()), int(ys.max()) + 1, 5):
        for gx in range(int(xs.min()), int(xs.max()) + 1, 6):
            jx, jy = gx + rng.uniform(-3, 3), gy + rng.uniform(-3, 3)
            if 0 <= int(jy) < h and 0 <= int(jx) < w and region[int(jy), int(jx)]:
                pts.append((jy, jx))
    rng.shuffle(pts)
    pts.sort(key=lambda p: -p[0] + p[1] * 0.3)  # 아래·왼쪽(그늘) 먼저, 위·오른쪽(빛) 나중
    yy0, xx0 = np.mgrid[-10:11, -10:11].astype(np.float32)
    goldmap = noise(h, w, 18, seed + 2)
    for cy, cx in pts:
        r = rng.uniform(4.0, 7.5)
        d = np.hypot(xx0 / r, yy0 / (r * 0.85)) + (rng.random(xx0.shape) - 0.5) * 0.18
        disk = d <= 1.0
        base = float(bigsh[int(cy), int(cx)])
        t = np.clip(base * 0.7 + 0.12 + (xx0 * 0.6 - yy0 * 0.8) / r * 0.22, 0, 1)
        is_gold = gold > 0 and goldmap[int(cy), int(cx)] * gold > 0.5
        rp = LEAF_GOLD if is_gold else LEAF
        col = pick(t, rp, 0.6)
        rimm = disk & (d > 0.78) & (xx0 * 0.6 - yy0 * 0.8 < 0)
        y0, x0 = int(cy) - 10, int(cx) - 10
        ys_ = slice(max(0, y0), min(h, y0 + 21))
        xs_ = slice(max(0, x0), min(w, x0 + 21))
        sy = slice(ys_.start - y0, ys_.stop - y0)
        sx = slice(xs_.start - x0, xs_.stop - x0)
        dm = disk[sy, sx]
        S.rgb[ys_, xs_][dm] = col[sy, sx][dm]
        rm = rimm[sy, sx]
        S.rgb[ys_, xs_][rm] = rp[max(0, int(base * 3))]
        S.a[ys_, xs_] |= dm
    tip = edge(S.a & region, 2, -2) & (noise(h, w, 1.3, seed + 3) > 0.45)
    S.put(tip, LEAF[-1])
    return region


def branch(L, pts, width0, width1):
    h, w = L.h, L.w
    n = len(pts)
    for i in range(n - 1):
        wd = width0 + (width1 - width0) * i / max(1, n - 2)
        seg = line_mask(w, h, [pts[i], pts[i + 1]], int(max(1, round(wd))))
        L.put(seg, BARK[2])
    return None


def draw_tree(L, S):
    h, w = L.h, L.w
    trunk = [(6, 428), (14, 400), (22, 340), (36, 280), (44, 230), (60, 180), (84, 140), (120, 110)]
    m = np.zeros((h, w), bool)
    for i in range(len(trunk) - 1):
        wd = 26 - i * 3
        m |= line_mask(w, h, [trunk[i], trunk[i + 1]], max(3, wd))
    for b in ([(44, 232), (20, 196), (2, 170)], [(60, 182), (64, 140), (58, 100)], [(84, 142), (130, 130), (170, 112)], [(120, 110), (150, 84), (196, 70)]):
        for i in range(len(b) - 1):
            m |= line_mask(w, h, [b[i], b[i + 1]], 5 - i * 2)
    sh = lit_shade(m, 3, -1, 3)
    bark = noise(h, w, 2, 131)
    yy, xx = np.mgrid[0:h, 0:w]
    stripes = ((xx + (yy // 3)) % 5 == 0)
    L.put(m, pick(np.clip(sh * 0.8 + (bark - 0.5) * 0.4 - stripes * 0.15, 0, 1), BARK, 0.5))
    L.put(edge(m, 1, 0) & (sh > 0.5), BARK[-1])
    leaves(L, S, [(10, 40, 46), (70, 18, 44), (130, 40, 38), (190, 58, 30), (40, 110, 30), (0, 140, 28), (100, 92, 26), (160, 12, 34), (220, 30, 22)], 141, gold=1.0)
    leaves(L, S, [(640, 10, 52), (590, 0, 40), (612, 60, 34), (560, 24, 26), (520, 6, 22)], 151, gold=0.4)
    leaves(L, S, [(-4, 250, 20), (8, 228, 16)], 157)


def draw_statue(L):
    """석상: 두건 쓴 점등인이 장대 끝 등불을 들고 도시를 본다 — 받침에 반해 문양."""
    h, w = L.h, L.w
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    ped = poly_mask(w, h, [(524, 302), (572, 302), (570, 284), (526, 284)])
    cap = rect_mask(w, h, 522, 281, 574, 285)
    robe = poly_mask(w, h, [(530, 282), (567, 282), (562, 250), (559, 226), (552, 214), (540, 214), (533, 228), (532, 252)])
    hood = poly_mask(w, h, [(538, 216), (540, 202), (547, 194), (555, 198), (558, 210), (556, 220), (545, 222)])
    arm = poly_mask(w, h, [(536, 230), (524, 238), (518, 236), (520, 232), (533, 224)])
    cloak_fold = line_mask(w, h, [(548, 226), (546, 280)], 1) | line_mask(w, h, [(556, 232), (558, 280)], 1)
    body = robe | hood | arm
    sh = lit_shade(body, 4, -2, 3)
    st = noise(h, w, 2, 171)
    L.put(ped | cap, pick(np.clip(lit_shade(ped | cap, 4, -1, 2) * 0.7 + (st - 0.5) * 0.3 + 0.1, 0, 1), STATUE, 0.5))
    L.put(cap & (yy < 282), STATUE[6])
    L.put(body, pick(np.clip(sh * sh * 1.05 + (st - 0.5) * 0.18 - 0.05, 0, 1), STATUE, 0.35))
    L.put(edge(body, 1, 0) & (sh > 0.45), STATUE[7])
    L.put(cloak_fold & body, STATUE[1])
    face = ellipse_mask(w, h, 546, 210, 3.4, 5.0) & hood
    L.put(face, hx("#1c201f"))
    # 반해 문양(받침 앞)
    emb = ellipse_mask(w, h, 548, 296, 6, 6) & (yy < 296)
    L.put(emb & ~ellipse_mask(w, h, 548, 296, 4, 4), STATUE[6])
    L.put(rect_mask(w, h, 540, 296, 557, 297), STATUE[6])
    # 이끼
    moss = (ped | robe) & (noise(h, w, 3, 173) > 0.62) & (yy > 260)
    L.put(moss, pick(noise(h, w, 2, 175), MOSS, 0.5))
    # 장대와 등불
    pole = line_mask(w, h, [(521, 236), (504, 186)], 2)
    L.put(pole, STATUE[2])
    L.put(line_mask(w, h, [(504, 186), (497, 190)], 1), STATUE[3])
    lamp = rect_mask(w, h, 493, 192, 501, 202) | poly_mask(w, h, [(492, 192), (497, 187), (502, 192)])
    L.put(lamp, hx("#3b3430"))
    glass = rect_mask(w, h, 494, 194, 500, 201)
    L.put(glass, hx("#f2c35f"))
    L.put(glass & (xx > 497), hx("#fbe09a"))
    LAYOUT["lantern"] = [497, 197]


def draw_fore():
    L = Layer(W, H)
    S = Layer(W, H)  # 흔들리는 잎·풀
    h, w = H, W
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    xs = np.arange(W, dtype=np.float32)
    gt = ground_top(xs)
    ground = yy >= gt[None, :]
    # 동굴 천장 아래 끝(종유석)
    cone = np.zeros(W, np.float32)
    for cx_, ln_, wd_ in ((40, 46, 9), (118, 30, 7), (175, 62, 11), (262, 24, 6), (318, 40, 8), (402, 18, 6), (470, 52, 10), (540, 28, 7), (600, 44, 9)):
        cone = np.maximum(cone, ln_ * np.clip(1 - np.abs(np.arange(W) - cx_) / wd_, 0, 1) ** 1.6)
    ceil = 452 + (noise1(W, 10, 181) - 0.5) * 14 + cone
    earth = ground & (yy < ceil[None, :])
    depth = np.clip((yy - gt[None, :]) / (ceil[None, :] - gt[None, :] + 1), 0, 1)
    # 흙 단면: 흙 → 돌 섞인 층 → 바위(천장)
    strata = noise(h, w, 9, 185) * 0.5 + (np.sin(yy * 0.35 + noise(h, w, 20, 187) * 6) * 0.5 + 0.5) * 0.3
    t = np.clip(0.95 - depth * 0.95 + (strata - 0.4) * 0.35, 0, 1)
    L.put(earth, pick(t, EARTH, 0.6))
    stones = earth & (noise(h, w, 4, 189) > 0.7)
    L.put(stones, pick(np.clip(lit_shade(stones, 2, -2, 2) * 0.6 + 0.4 - depth * 0.6, 0, 1), CAVE_STONE, 0.5))
    rock = earth & (depth > 0.62)
    L.put(rock, pick(np.clip(lit_shade(rock, -1, 3, 4) * 0.4 + (noise(h, w, 5, 191) - 0.5) * 0.3 + 0.12, 0, 1), CAVE_STONE, 0.5))
    # 종유석 끝: 아래(동굴 빛)에서 비친 호박빛 테
    tipm = earth & ~shift(earth, 0, -1)
    L.put(tipm, AMBER[3])
    L.put(shift(tipm, 0, -1) & earth, CAVE_STONE[6])
    # 뿌리(위 흙에서 늘어짐)
    rng = np.random.default_rng(193)
    for _ in range(40):
        x = rng.uniform(0, W)
        y0 = gt[int(x)] + rng.uniform(4, 30)
        pts = [(x, y0)]
        for k in range(rng.integers(3, 7)):
            x += rng.uniform(-4, 4)
            y0 += rng.uniform(4, 10)
            pts.append((x, y0))
        r = line_mask(w, h, pts, 1) & earth & (depth < 0.7)
        L.put(r, BARK[3])
    # 풀 덮인 겉흙
    top_band = ground & (yy < gt[None, :] + 7)
    L.put(top_band, pick(np.clip(0.55 + (noise(h, w, 3, 195) - 0.5) * 0.5 - (yy - gt[None, :]) * 0.06, 0, 1), GRASS, 0.6))
    # 바위 턱(석상 자리)
    outcrop = blob_mass(h, w, [(540, 302, 34), (590, 300, 28), (500, 316, 18), (620, 296, 24)], 197, 0.4) & (yy > 286) & (yy < 340)
    L.put(outcrop, pick(np.clip(lit_shade(outcrop, 4, -2, 3) * 0.8 + (noise(h, w, 2, 199) - 0.5) * 0.3, 0, 1), STATUE, 0.5))
    L.put(outcrop & (noise(h, w, 3, 201) > 0.6) & (yy < 300), pick(noise(h, w, 2, 203), MOSS, 0.5))
    draw_statue(L)
    draw_tree(L, S)
    # 풀잎(앞 언덕 가장자리 — 흔들림 층)
    for _ in range(1400):
        x = rng.uniform(0, W)
        base = gt[int(x)] + rng.uniform(0, 14)
        hgt = rng.uniform(4, 15) * (1.2 if x < 250 or x > 470 else 0.8)
        lean = rng.uniform(-3, 3)
        k = int(np.clip(rng.normal(5, 1.6), 1, len(GRASS) - 1))
        S.put(line_mask(w, h, [(x, base), (x + lean, base - hgt)], 1), GRASS[k])
        if rng.random() < 0.07:
            fl = rect_mask(w, h, x + lean, base - hgt - 1, x + lean + 2, base - hgt + 1)
            S.put(fl, hx(rng.choice(["#e8d27a", "#d9a6a0", "#f1ede0", "#b7a0d4"])))
    save(L, "fore")
    save(S, "sway")


# ── 아래: 해시계탑 밑 닻의 방 ───────────────────────────
CH = 360  # 동굴 판 높이(전체 y 440~800)
CORE = (430.0, 178.0)  # 닻 가운데(동굴 판 좌표)


def chain(L, p0, p1, col_a, col_b, step=4.0):
    h, w = L.h, L.w
    d = np.hypot(p1[0] - p0[0], p1[1] - p0[1])
    n = int(d / step)
    ux, uy = (p1[0] - p0[0]) / d, (p1[1] - p0[1]) / d
    for i in range(n):
        cx = p0[0] + ux * step * (i + 0.5)
        cy = p0[1] + uy * step * (i + 0.5)
        if i % 2 == 0:
            ring = ellipse_mask(w, h, cx, cy, 2.6 if abs(ux) > abs(uy) else 1.7, 1.7 if abs(ux) > abs(uy) else 2.6) & ~ellipse_mask(w, h, cx, cy, 1.1, 1.1)
            L.put(ring, col_a)
        else:
            L.put(line_mask(w, h, [(cx - ux * 2, cy - uy * 2), (cx + ux * 2, cy + uy * 2)], 1), col_b)


def figure(L, x, base, hgt, face_right, seed):
    """호박에 굳은 사람(뒷모습) — 실루엣 + 닻 쪽 호박빛 테 + 둘레 결정 껍질."""
    h, w = L.h, L.w
    s = hgt / 30.0
    sway = 1.5 if face_right else -1.5
    body = poly_mask(w, h, [(x - 6 * s, base), (x + 6 * s, base), (x + 5 * s, base - 14 * s), (x + 4.5 * s + sway, base - 22 * s),
                            (x - 4.5 * s + sway, base - 22 * s), (x - 5 * s, base - 14 * s)])
    head = ellipse_mask(w, h, x + sway, base - 25.5 * s, 3.2 * s, 3.6 * s)
    m = body | head
    dx = 1 if face_right else -1
    sh = lit_shade(m, dx * 3, -1, 2)
    L.put(m, pick(np.clip(sh * 0.55, 0, 1), CAVE_STONE, 0.4))
    L.put(edge(m, dx, 0) | (edge(m, 0, -1) & (sh > 0.45)), AMBER[5])
    shell = ellipse_mask(w, h, x + sway * 0.5, base - 14 * s, 9 * s, 17 * s) & ~m & (np.mgrid[0:h, 0:w][0] < base)
    shell_edge = edge(shell, dx, 0) | edge(shell, 0, -1)
    L.put(shell & (noise(h, w, 2, seed) > 0.72), AMBER[2])
    L.put(shell_edge & (noise(h, w, 1.5, seed + 1) > 0.35), AMBER[4])


def draw_cave():
    L = Layer(W, CH)
    F = Layer(W, CH)
    G = np.zeros((CH, W, 4), np.float32)  # 빛 판(반투명 허용)
    h, w = CH, W
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    dist = np.hypot(xx - CORE[0], (yy - CORE[1]) * 1.15)
    light = np.clip(1.0 - dist / 300.0, 0, 1) ** 1.7
    leftdark = np.clip((xx - 120) / 260.0, 0, 1)
    # 뒷벽 바위: 큰 덩이, 닻 쪽 면이 밝게
    n1 = fbm(h, w, 26, 301, 3)
    n2 = noise(h, w, 6, 303)
    gx = np.roll(n1, -2, 1) - np.roll(n1, 2, 1)
    gy = np.roll(n1, -2, 0) - np.roll(n1, 2, 0)
    tox = (CORE[0] - xx) / (dist + 1)
    toy = (CORE[1] - yy) / (dist + 1)
    facing = np.clip(0.5 + (-gx * tox - gy * toy) * 9.0, 0, 1)
    t = np.clip(0.06 + light * (0.45 + facing * 0.55) * (0.35 + leftdark * 0.65) + (n2 - 0.5) * 0.08, 0, 1)
    L.put(np.ones((h, w), bool), pick(t, CAVE_STONE, 0.5))
    # 새긴 아치(닻을 두른 벽 — 기둥 둘, 반원 띠)
    arch_o = ellipse_mask(w, h, CORE[0], CORE[1] + 20, 150, 168) & (yy < CORE[1] + 20)
    arch_i = ellipse_mask(w, h, CORE[0], CORE[1] + 20, 132, 150)
    band = arch_o & ~arch_i
    bt = np.clip(0.25 + light * 0.75 + (noise(h, w, 3, 305) - 0.5) * 0.2, 0, 1)
    L.put(band, pick(bt, CAVE_STONE, 0.5))
    seg = band & ((np.degrees(np.arctan2(yy - CORE[1] - 20, xx - CORE[0])) % 12) < 1.2)
    L.put(seg, CAVE_STONE[1])
    for px in (CORE[0] - 141, CORE[0] + 141):
        col_m = rect_mask(w, h, px - 10, CORE[1] + 20, px + 10, 300)
        cs = np.clip((xx - (px - 10)) / 20.0, 0, 1)
        if px < CORE[0]:
            cs = cs
        else:
            cs = 1 - cs
        L.put(col_m, pick(np.clip(0.15 + cs * 0.6 * (0.4 + light), 0, 1), CAVE_STONE, 0.4))
        L.put(col_m & ((yy.astype(int) % 14) == 0), CAVE_STONE[1])
    # 바닥 단(계단) — 닻 아래에서 앞으로
    floor_y = 262
    fl = yy >= floor_y
    ft = np.clip(0.12 + light * 0.6 + (noise(h, w, 4, 307) - 0.5) * 0.1, 0, 1)
    L.put(fl, pick(ft, CAVE_STONE, 0.5))
    for k in range(7):
        y0 = floor_y + 6 + k * 13
        half = 70 + k * 22
        step = rect_mask(w, h, CORE[0] - half, y0, CORE[0] + half, y0 + 13)
        top = rect_mask(w, h, CORE[0] - half, y0, CORE[0] + half, y0 + 3)
        L.put(step, pick(np.clip(ft * 0.75, 0, 1), CAVE_STONE, 0.5))
        L.put(top, pick(np.clip(ft + 0.18, 0, 1), CAVE_STONE, 0.4))
        L.put(top & (np.abs(xx - CORE[0]) < half * 0.6), pick(np.clip(light * 0.9, 0, 1), AMBER, 0.6))
    # 사슬(천장 → 고리, 고리 → 바닥)
    for p0 in ((300, -10), (380, -10), (500, -10), (575, -10)):
        ang = np.arctan2(CORE[1] - p0[1], CORE[0] - p0[0])
        p1 = (CORE[0] - np.cos(ang) * 86, CORE[1] - np.sin(ang) * 86)
        chain(L, p0, p1, CAVE_STONE[5], CAVE_STONE[3])
    for p1 in ((330, 300), (530, 300)):
        ang = np.arctan2(p1[1] - CORE[1], p1[0] - CORE[0])
        p0 = (CORE[0] + np.cos(ang) * 88, CORE[1] + np.sin(ang) * 88)
        chain(L, p0, p1, CAVE_STONE[6], CAVE_STONE[4])
    # 닻 고리: 돌 + 청동 띠 + 빛나는 새김
    ro = ellipse_mask(w, h, CORE[0], CORE[1], 92, 92)
    ri = ellipse_mask(w, h, CORE[0], CORE[1], 66, 66)
    ring = ro & ~ri
    ang = np.degrees(np.arctan2(yy - CORE[1], xx - CORE[0]))
    rsh = np.clip(0.5 - (np.cos(np.radians(ang)) * 0.0) - (dist - 79) / 26.0 * 0.4 + (noise(h, w, 3, 309) - 0.5) * 0.25, 0, 1)
    L.put(ring, pick(np.clip(rsh * 0.7 + 0.15, 0, 1), CAVE_STONE, 0.5))
    L.put(edge(ri, 0, 0) if False else (ri & ~shift(ri, 0, 2)) & ring, CAVE_STONE[8])  # 안쪽 테 위 밝게(빛이 안에서)
    inner_rim = ri & ~ellipse_mask(w, h, CORE[0], CORE[1], 63, 63)
    L.put(inner_rim, AMBER[5])
    for a0 in range(0, 360, 45):
        bandm = ring & (np.abs(((ang - a0 + 180) % 360) - 180) < 4.5)
        L.put(bandm, pick(np.clip((1 - np.abs(dist - 79) / 13) * 0.42 - 0.02, 0, 1), BRONZE, 0.5))
        L.put(bandm & (np.abs(dist - 79) > 11), BRONZE[3])
    runes = ring & (np.abs(dist - 79) < 2.2) & ((ang.astype(int) % 9) < 4) & (noise(h, w, 1.2, 311) > 0.45)
    L.put(runes, AMBER[6])
    # 고리 안: 반해(위 반쪽 빛) + 지평선 막대, 아래 반쪽은 어둠
    inside = ri & ~inner_rim
    L.put(inside, pick(np.clip(0.08 + (CORE[1] - yy) / 160.0, 0, 1) * (yy < CORE[1]) + 0.02, CAVE_STONE, 0.5))
    sun = ellipse_mask(w, h, CORE[0], CORE[1], 40, 40) & (yy < CORE[1])
    sl = np.clip(1.0 - np.hypot(xx - CORE[0], yy - CORE[1]) / 46.0, 0, 1)
    L.put(sun, pick(np.clip(0.45 + sl * 0.7, 0, 1), AMBER, 0.7))
    L.put(rect_mask(w, h, CORE[0] - 64, CORE[1], CORE[0] + 64, CORE[1] + 3), BRONZE[3])
    L.put(rect_mask(w, h, CORE[0] - 64, CORE[1] + 3, CORE[0] + 64, CORE[1] + 4), BRONZE[0])
    # 굳은 사람들(계단 양옆, 닻을 향함)
    rng = np.random.default_rng(313)
    for (x, base, hgt) in ((300, 296, 30), (272, 314, 34), (328, 322, 30), (560, 300, 30), (592, 318, 34), (535, 330, 32), (246, 340, 38), (622, 344, 38)):
        figure(L, x, base, hgt, x < CORE[0], int(rng.integers(0, 9999)))
    # 깃발(천장에서 — 바랜 반해 문장, 끝이 해짐)
    for bx in (262, 598):
        bw = 30
        bot = 150 + (noise1(bw, 3, bx) * 14)
        bm = np.zeros((h, w), bool)
        for i in range(bw):
            bm[0:int(bot[i]), int(bx - bw / 2 + i)] = True
        bs = np.clip(0.3 + light * 0.9 - np.abs(xx - bx) / bw * 0.3 + ((xx.astype(int) % 6) == 0) * -0.12, 0, 1)
        L.put(bm, pick(bs, BANNER, 0.5))
        em = ellipse_mask(w, h, bx, 90, 9, 9) & (yy < 90) & ~ellipse_mask(w, h, bx, 90, 7, 7)
        L.put(em | (rect_mask(w, h, bx - 11, 90, bx + 12, 91)), BRONZE[2])
    # 횃불 자리(기둥 위) — 불꽃은 움직임 그림
    for tx, ty in ((CORE[0] - 141, 214), (CORE[0] + 141, 214)):  # 왼쪽은 메뉴 자리라 비움
        L.put(rect_mask(w, h, tx - 2, ty, tx + 2, ty + 9), BARK[3])
        L.put(rect_mask(w, h, tx - 3, ty - 1, tx + 3, ty + 1), BRONZE[2])
        LAYOUT["torches"].append([tx, ty + 440 - 1])
    for (px, ptop, pw) in ((40, 60, 26), (150, 150, 20)):
        pm = rect_mask(w, h, px - pw / 2, ptop, px + pw / 2, 300) | poly_mask(w, h, [(px - pw / 2 - 2, ptop), (px - pw / 2 + 4, ptop - 9), (px + 2, ptop - 3), (px + pw / 2 + 2, ptop - 12), (px + pw / 2 + 2, ptop)])
        ps = np.clip((xx - (px - pw / 2)) / pw, 0, 1)
        L.put(pm, pick(np.clip(0.05 + ps * 0.22 + (noise(h, w, 3, px) - 0.5) * 0.1, 0, 1), CAVE_STONE, 0.4))
        L.put(pm & ((yy.astype(int) % 16) == 0), CAVE_STONE[0])
    rub = blob_mass(h, w, [(70, 312, 30), (180, 320, 22), (120, 330, 18)], 319, 0.6) & (yy > 280)
    L.put(rub, pick(np.clip(lit_shade(rub, 3, -2, 3) * 0.3 + 0.03, 0, 1), CAVE_STONE, 0.4))
    # 앞 바위(구석) — 조금 빨리 움직이는 층
    fr = blob_mass(h, w, [(-10, 360, 70), (60, 380, 60), (650, 370, 70), (590, 395, 50), (150, 400, 40)], 317, 0.5)
    F.put(fr, pick(np.clip(lit_shade(fr, 3, -2, 4) * 0.35, 0, 1), ROCK_DARK, 0.5))
    F.put(edge(fr, 1, -1) & (xx > 300), AMBER[1])
    # 빛 판: 닻 둘레 호박빛, 횃불 둘레
    glow = np.clip(1.0 - np.hypot(xx - CORE[0], yy - CORE[1]) / 150.0, 0, 1) ** 2.2
    G[..., 0], G[..., 1], G[..., 2] = 1.0, 0.68, 0.3
    G[..., 3] = glow * 0.55
    Image.fromarray((np.clip(G, 0, 1) * 255).astype(np.uint8), "RGBA").save(os.path.join(OUT, "glow.png"))
    save(L, "cave")
    save(F, "cave_fore")


# ── 로고·움직임 그림 ─────────────────────────────────
def draw_logo():
    from PIL import ImageDraw, ImageFont
    font = ImageFont.truetype(os.path.join(ROOT, "assets", "fonts", "SongMyung-Regular.ttf"), 46)
    sub = ImageFont.truetype(os.path.join(ROOT, "assets", "fonts", "SongMyung-Regular.ttf"), 14)
    lw, lh = 250, 92
    im = Image.new("L", (lw, lh), 0)
    d = ImageDraw.Draw(im)
    d.text((lw / 2, 46), "DuskFall", font=font, fill=255, anchor="mm")
    m = np.array(im) > 110
    si = Image.new("L", (lw, lh), 0)
    ImageDraw.Draw(si).text((lw / 2, 80), "황 혼 낙 하", font=sub, fill=255, anchor="mm")
    sm = np.array(si) > 120
    L = Layer(lw, lh)
    yy, xx = np.mgrid[0:lh, 0:lw].astype(np.float32)
    # 뒤 반해(글자 뒤 금빛 반원 테 + 빛살)
    cx, cy = lw / 2, 50
    rr = np.hypot(xx - cx, yy - cy)
    halo = (np.abs(rr - 30) < 1.2) & (yy < cy)
    rays = (rr > 33) & (rr < 42) & (yy < cy - 2) & ((np.degrees(np.arctan2(cy - yy, xx - cx)) % 15) < 3)
    L.put(halo | rays, BRONZE[2])
    L.put(rect_mask(lw, lh, 20, cy, lw - 20, cy + 1), BRONZE[1])
    out = (shift(m, 1, 0) | shift(m, -1, 0) | shift(m, 0, 1) | shift(m, 0, -1) | shift(m, 1, 1)) & ~m
    L.put(out | shift(out, 0, 1) & ~m, hx("#1a1210"))
    t = np.clip((yy - 28) / 34.0, 0, 1)
    gold = pick(1 - t, ramp("#6e4a22", "#94672c", "#b98a3a", "#d9ac4f", "#efcd74", "#fbe7a6"), 0.5)
    L.put(m, gold)
    L.put(edge(m, 0, -1), hx("#fff3c8"))
    L.put(sm, hx("#c9b28a"))
    so = (shift(sm, 1, 0) | shift(sm, 0, 1)) & ~sm
    L.put(so, hx("#1a1210"))
    save(L, "logo")


def draw_sprites():
    rng = np.random.default_rng(401)
    # 불꽃 8프레임 12×20
    fw, fh, n = 12, 20, 8
    strip = Layer(fw * n, fh)
    yy, xx = np.mgrid[0:fh, 0:fw].astype(np.float32)
    for k in range(n):
        nz = noise(fh, fw, 3, 410 + k)
        sway = np.sin(k / n * np.pi * 2) * 1.2
        r = (yy + 1.0) / fh
        wd = 3.8 * np.clip(1 - (1 - r) ** 2 * 0.2, 0, 1) * r ** 0.6
        cxk = fw / 2 + sway * (1 - r)
        f = 1.0 - np.abs(xx + 0.5 - cxk) / (wd + 0.01) - (1 - r) * 0.2 + (nz - 0.5) * 0.7
        m = (f > 0.0) & (yy > 1)
        t = np.clip(f * 0.95 + r * 0.12 - 0.05, 0, 1)
        col = pick(t, ramp("#8f2a12", "#c4461a", "#e7731f", "#f6a838", "#fcd66e", "#fff4c2"), 0.6)
        sub = np.zeros((fh, fw * n), bool)
        sub[:, k * fw:(k + 1) * fw] = m
        cc = np.zeros((fh, fw * n, 3), np.float32)
        cc[:, k * fw:(k + 1) * fw] = col
        strip.put(sub, cc)
    save(strip, "flame")
    # 새 4프레임 7×5
    bird = Layer(28, 5)
    shapes = [[(0, 0), (1, 1), (2, 2), (3, 2), (4, 2), (5, 1), (6, 0)], [(0, 2), (1, 1), (2, 2), (3, 2), (4, 2), (5, 1), (6, 2)],
              [(0, 4), (1, 3), (2, 2), (3, 2), (4, 2), (5, 3), (6, 4)], [(0, 2), (1, 2), (2, 2), (3, 2), (4, 2), (5, 2), (6, 2)]]
    for k, sh in enumerate(shapes):
        for x, y in sh:
            bird.rgb[y, k * 7 + x] = hx("#3a3a48")
            bird.a[y, k * 7 + x] = True
    save(bird, "bird")
    # 깃발 4프레임 10×12(왼쪽 장대)
    fl = Layer(40, 12)
    for k in range(4):
        for x in range(1, 10):
            wave = np.sin(x * 0.9 - k * np.pi / 2) * 1.2
            for y in range(int(1 + wave), int(5 + wave * 0.6)):
                if 0 <= y < 12:
                    fl.rgb[y, k * 10 + x] = hx("#9c3025") if y > 2 + wave else hx("#c2503a")
                    fl.a[y, k * 10 + x] = True
        for y in range(0, 12):
            fl.rgb[y, k * 10] = hx("#4a3d33")
            fl.a[y, k * 10] = True
    save(fl, "flag")
    # 배 2가지 12×11
    sh = Layer(24, 11)
    for k in range(2):
        hull = poly_mask(24, 11, [(k * 12 + 1, 8), (k * 12 + 11, 8), (k * 12 + 9, 10), (k * 12 + 3, 10)])
        sh.put(hull, hx("#5a4636"))
        sail = poly_mask(24, 11, [(k * 12 + 6, 1), (k * 12 + 6, 7), (k * 12 + (10 if k else 2), 7)])
        sh.put(sail, hx("#efe8d6"))
        sh.put(rect_mask(24, 11, k * 12 + 5, 0, k * 12 + 6, 8), hx("#4a3d33"))
    save(sh, "ships")
    LAYOUT["ships"] = [[150, 228, 0.6], [508, 236, -0.4], [585, 262, 0.3], [360, 286, -0.5]]
    LAYOUT["birds"] = [[120, 120], [300, 90], [470, 140]]


if __name__ == "__main__":
    os.makedirs(OUT, exist_ok=True)
    draw_sky()
    draw_clouds()
    draw_mountains()
    draw_sea()
    draw_city()
    draw_mid()
    draw_fore()
    draw_cave()
    draw_logo()
    draw_sprites()
    with open(os.path.join(OUT, "layout.json"), "w") as f:
        json.dump(LAYOUT, f, indent=1)
    print("ok", OUT)

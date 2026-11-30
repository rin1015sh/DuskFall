"""샘플 나무 4종 — 참고 화풍(큰 덩어리·층층 가지·북서쪽 빛·제 색 외곽선)을 기법별로.
1 둥근 덩어리(셀 음영 + 덩어리 사이 골 + 드문 잎 하이라이트)
2 층층 바늘잎(가지 층 + 붓 결 줄무늬 + 층 아래 골)
3 성긴 수관(가지 골격이 보이는 자작나무 — 작은 덩어리 사이 빈틈)
4 디더 기둥(사이프러스 — 2×2 Bayer 디더로 단 경계, 세로 결)
"""
import math
import sys
import numpy as np
from PIL import Image, ImageDraw, ImageFont

OUT = sys.argv[1]
FONT = sys.argv[2]


def hexc(h):
    return tuple(int(h[i:i + 2], 16) for i in (1, 3, 5))


def vnoise(w, h, cx, cy, seed):
    r = np.random.default_rng(seed)
    g = r.random((int(h / cy) + 3, int(w / cx) + 3))
    ys, xs = np.mgrid[0:h, 0:w].astype(float)
    fx, fy = xs / cx, ys / cy
    x0, y0 = fx.astype(int), fy.astype(int)
    tx, ty = fx - x0, fy - y0
    tx = tx * tx * (3 - 2 * tx)
    ty = ty * ty * (3 - 2 * ty)
    a, b = g[y0, x0], g[y0, x0 + 1]
    c, d = g[y0 + 1, x0], g[y0 + 1, x0 + 1]
    return a * (1 - tx) * (1 - ty) + b * tx * (1 - ty) + c * (1 - tx) * ty + d * tx * ty


def worley(w, h, cell, seed):
    """가장 가까운 점 번호·F1·F2 (잎 무리 모양 칸)"""
    r = np.random.default_rng(seed)
    pts = []
    for gy in range(-1, int(h / cell) + 2):
        for gx in range(-1, int(w / cell) + 2):
            pts.append(((gx + r.random()) * cell, (gy + r.random()) * cell))
    pts = np.array(pts)
    ys, xs = np.mgrid[0:h, 0:w].astype(float)
    d = np.sqrt((xs[..., None] - pts[:, 0]) ** 2 + (ys[..., None] - pts[:, 1]) ** 2)
    idx = np.argsort(d, axis=2)
    f1 = np.take_along_axis(d, idx[..., :1], 2)[..., 0]
    f2 = np.take_along_axis(d, idx[..., 1:2], 2)[..., 0]
    near = idx[..., 0]
    return near, f1, f2, pts


LIGHT = np.array([-0.55, -0.7, 0.55])
LIGHT = LIGHT / np.linalg.norm(LIGHT)
BAYER2 = np.array([[0.0, 0.5], [0.75, 0.25]])


class Canvas:
    def __init__(self, w, h, pal):
        self.w, self.h = w, h
        self.pal = [hexc(c) for c in pal]
        self.idx = np.full((h, w), -1, int)

    def image(self):
        img = np.zeros((self.h, self.w, 4), np.uint8)
        for i, c in enumerate(self.pal):
            m = self.idx == i
            img[m] = (*c, 255)
        return Image.fromarray(img, "RGBA")


def selout(cv, leaf_ids, dark_map):
    """바깥 윤곽: 오른쪽·아래가 비면 한 단 어둡게(검정 테두리 대신 제 색 어두운 쪽)"""
    idx = cv.idx
    out = idx.copy()
    h, w = idx.shape
    for y in range(h):
        for x in range(w):
            v = idx[y, x]
            if v < 0 or v not in leaf_ids:
                continue
            empty_rb = (x + 1 >= w or idx[y, x + 1] < 0) or (y + 1 >= h or idx[y + 1, x] < 0)
            if empty_rb:
                out[y, x] = dark_map.get(v, v)
    cv.idx = out


# ---------------------------------------------------------------- 공통: 줄기
def trunk(cv, cx, top, base, half_top, half_base, ids, seed, roots=True, bark="oak"):
    r = np.random.default_rng(seed)
    lines = {int(r.integers(-half_base, half_base + 1)) for _ in range(3)}
    for y in range(top, base + 1):
        t = (y - top) / max(1, base - top)
        hw = half_top + (half_base - half_top) * t
        if roots and y > base - 6:
            hw += (y - (base - 6)) * 1.1
        for x in range(int(cx - hw), int(cx + hw) + 1):
            u = (x - cx) / max(hw, 1)
            if u < -0.45:
                c = ids[3]
            elif u < 0.15:
                c = ids[2]
            elif u < 0.7:
                c = ids[1]
            else:
                c = ids[0]
            if bark == "oak" and int(x - cx) in lines and (y * 7 + x) % 5 != 0 and c > ids[0]:
                c -= 1
            if bark == "birch":
                c = ids[2] if u < 0.4 else ids[1]
                if u < -0.4:
                    c = ids[3]
                if u > 0.75:
                    c = ids[0]
                if (y * 13) % 11 == 0 and abs(u) < 0.9:  # 자작나무 가로 껍질 자국
                    c = ids[4]
            cv.idx[y, x] = c


def line(cv, p0, p1, w0, w1, ids, bark="oak"):
    n = int(max(abs(p1[0] - p0[0]), abs(p1[1] - p0[1]))) * 2 + 1
    for i in range(n + 1):
        t = i / n
        x = p0[0] + (p1[0] - p0[0]) * t
        y = p0[1] + (p1[1] - p0[1]) * t
        hw = (w0 + (w1 - w0) * t) / 2
        for xx in range(int(round(x - hw)), int(round(x + hw)) + 1):
            for yy in range(int(round(y - hw * 0.6)), int(round(y + hw * 0.6)) + 1):
                if 0 <= xx < cv.w and 0 <= yy < cv.h:
                    u = (xx - x) / max(hw, 0.6)
                    c = ids[2] if u < 0.0 else ids[1]
                    if u < -0.5 and hw > 1:
                        c = ids[3]
                    if u > 0.6:
                        c = ids[0]
                    cv.idx[yy, xx] = c


# ---------------------------------------------------------------- 덩어리 수관(1·3번)
def clump_canopy(cv, clumps, bands, thr, seed, tooth=2.6, leaf_cell=7.0, hi_spacing=7, cel_rim=False,
                 height_lift=0.25):
    """clumps: [(cx, cy, r)] 뒤(위)부터. bands: 팔레트 번호 어두운 → 밝은. thr: 단 경계(len(bands)-1)."""
    w, h = cv.w, cv.h
    ys, xs = np.mgrid[0:h, 0:w].astype(float)
    nz1 = vnoise(w, h, 4, 4, seed) - 0.5
    near, f1, f2, pts = worley(w, h, leaf_cell, seed + 1)
    crand = np.random.default_rng(seed + 2).random(len(pts))
    owner = np.full((h, w), -1, int)
    val = np.zeros((h, w))
    rr = np.random.default_rng(seed + 3)
    for k, (cx, cy, r) in enumerate(clumps):
        dx, dy = xs - cx, ys - cy
        ang = np.arctan2(dy, dx)
        teeth = max(5, int(round(2 * math.pi * r / 6.5)))
        ph = rr.random() * 6.28
        sc = np.abs(np.sin(ang * teeth * 0.5 + ph))  # 둥근 잎 물결
        tt = (sc ** 0.6 - 0.5) * tooth
        tip = (np.maximum(0.0, np.sin(ang * teeth * 1.5 + ph * 2)) ** 12) * 2.0 * np.clip(dy / r, 0, 1)
        rad = r * (1 + 0.1 * (vnoise(w, h, 9, 9, seed + 10 + k) - 0.5) * 2) + tt + tip
        dy = dy / 0.82  # 납작하게(위에서 내려다본 수관)
        d = np.sqrt(dx * dx + dy * dy)
        inside = d < rad
        nx, ny = dx / r, dy / r
        ny = ny - 0.12  # 윗면이 넓게 밝도록
        nzz = np.sqrt(np.clip(1 - nx * nx - ny * ny, 0, 1))
        lam = nx * LIGHT[0] + ny * LIGHT[1] + nzz * LIGHT[2]
        # 잎 무리 칸: 칸마다 조금씩 다른 밝기 + 칸 아래쪽 경계는 그늘(잎 무리 자기 그늘)
        cell_off = (crand[near] - 0.5) * 0.22
        below = (ys - pts[near][:, :, 1] if False else ys - pts[:, 1][near])
        edge = (f2 - f1) < 1.6
        cell_shadow = np.where(edge & (below > 0), -0.16, 0.0)
        v = lam + cell_off + cell_shadow + nz1 * 0.12 + (1 - cy / h) * height_lift - 0.1
        owner[inside] = k
        val[inside] = v[inside]
    n = len(bands)
    q = np.zeros((h, w), int)
    for i, t in enumerate(thr):
        q += (val > t).astype(int)
    q = np.clip(q, 0, n - 1)
    # 덩어리 사이 골: 뒤 덩어리 칸 바로 아래(·오른쪽 아래)에 앞 덩어리가 있으면 어둡게
    q2 = q.copy()
    for y in range(h):
        for x in range(w):
            k = owner[y, x]
            if k < 0:
                continue
            for (ox, oy, dd) in ((0, 1, 2), (1, 1, 2), (-1, 1, 1), (0, 2, 1), (1, 2, 1), (2, 1, 1)):
                yy, xx = y + oy, x + ox
                if 0 <= yy < h and 0 <= xx < w and owner[yy, xx] > k:
                    q2[y, x] = max(0, min(q2[y, x], q[y, x] - dd))
                    break
            if cel_rim:  # 덩어리 아래 테(셀 그림처럼 바닥 한 줄 진하게)
                yy = y + 1
                if yy < h and owner[yy, x] != k and owner[yy, x] < k:
                    q2[y, x] = max(0, q2[y, x] - 1)
    # 드문 잎 하이라이트: 밝은 단 위에만, 띄엄띄엄 작은 잎(2~3도트)
    hl = np.random.default_rng(seed + 5)
    placed = []
    cand = list(zip(*np.where(q2 >= n - 2)))
    hl.shuffle(cand)
    for (y, x) in cand:
        if any(abs(y - py) + abs(x - px) < hi_spacing for (py, px) in placed):
            continue
        placed.append((y, x))
        for (oy, ox) in ((0, 0), (0, 1), (1, -1)):
            yy, xx = y + oy, x + ox
            if 0 <= yy < h and 0 <= xx < w and owner[yy, xx] >= 0:
                q2[yy, xx] = min(n - 1, q2[yy, xx] + 1)
    m = owner >= 0
    cv.idx[m] = np.array(bands)[q2[m]]
    return owner


# ---------------------------------------------------------------- 1. 둥근 덩어리 참나무
def tree_oak():
    pal = ["#152a2d", "#1d3f3b", "#285a47", "#377551", "#4d9157", "#73ae5c", "#a7cd6c",
           "#24161b", "#432a28", "#6a4331", "#8d6142"]
    cv = Canvas(112, 134, pal)
    trunk(cv, 56, 78, 128, 4, 6, [7, 8, 9, 10], 1)
    line(cv, (56, 96), (36, 80), 4, 2, [7, 8, 9, 10])
    line(cv, (57, 92), (80, 78), 4, 2, [7, 8, 9, 10])
    clumps = [(54, 24, 21), (32, 36, 19), (78, 34, 20), (22, 58, 17), (90, 56, 17),
              (56, 48, 24), (36, 72, 20), (74, 72, 21), (55, 84, 17)]
    clump_canopy(cv, clumps, [0, 1, 2, 3, 4, 5, 6], [-0.35, -0.08, 0.17, 0.42, 0.66, 0.9], 11, tooth=2.2)
    selout(cv, set(range(7)), {i: max(0, i - 1) for i in range(7)})
    return cv


# ---------------------------------------------------------------- 2. 층층 소나무
def tree_pine():
    pal = ["#14252a", "#1b3437", "#214843", "#2a6152", "#37806a", "#4ca07c", "#73c293",
           "#2a1719", "#4a2524", "#6e3a2e", "#8c5038"]
    W, H = 84, 160
    cv = Canvas(W, H, pal)
    cx = 42
    trunk(cv, cx, 128, 154, 3, 4, [7, 8, 9, 10], 2)
    n = 10
    owner = np.full((H, W), -1, int)
    val = np.zeros((H, W))
    r = np.random.default_rng(5)
    stripe_off = r.random(400) - 0.5
    alongn = vnoise(W, H, 5, 5, 6)
    for i in range(n):
        t = i / (n - 1)
        ytop = 4 + int(118 * (t ** 0.92))
        hw = 8 + 30 * t ** 0.85
        thick = 9 + 7 * t
        phase = r.random() * 6
        hwl, hwr = hw * (0.82 + 0.3 * r.random()), hw * (0.82 + 0.3 * r.random())
        for x in range(int(cx - hw * 1.2 - 3), int(cx + hw * 1.2 + 4)):
            ax = abs(x - cx)
            hw = hwl if x < cx else hwr
            u = (x - cx) / max(hw, 1)
            if ax > hw + 2:
                continue
            top = ytop + ax * 0.42 + (2.2 if ax > hw * 0.75 else 0) * (ax - hw * 0.75) / max(hw * 0.25, 1)
            # 아래 가장자리: 아래·바깥으로 늘어진 바늘 끝
            fr = ((ax * 0.85 + phase * 3) % 4.0) / 4.0  # 바깥쪽으로 비스듬한 톱니(바늘 끝이 바깥·아래)
            tip = 3.2 * fr ** 1.5 + 1.2 * max(0.0, math.sin(x * 0.61 + phase * 2)) ** 2
            tip *= 0.35 + 0.8 * (ax / max(hw, 1))
            bot = top + thick * (1 - 0.35 * (ax / max(hw, 1)) ** 2) + tip
            if ax > hw:  # 가지 끝은 가늘게
                bot = top + 2 + tip * 0.5
            for y in range(int(top), int(bot) + 1):
                if not (0 <= y < H):
                    continue
                fy = (y - top) / max(bot - top, 1)
                # 붓 결: 바깥·아래로 비스듬한 줄
                s = (y - ytop) * 0.9 - ax * 0.55
                si = int(math.floor(s / 2.0)) + i * 37 + (0 if x < cx else 200)
                seg = int((ax * 0.8 + (y - ytop) * 0.5) / 5)  # 줄을 짧은 붓 자국으로 끊음
                stroke = stripe_off[(si * 7 + seg * 13) % 400] * 0.8
                v = 0.45 - 0.55 * u - 0.95 * fy + stroke + 0.12 * (1 - t)
                owner[y, x] = i
                val[y, x] = v
    q = np.zeros((H, W), int)
    for th in [-0.6, -0.25, 0.05, 0.32, 0.6, 0.9]:
        q += (val > th).astype(int)
    q2 = q.copy()
    for y in range(H):
        for x in range(W):
            k = owner[y, x]
            if k < 0:
                continue
            for (oy, dd) in ((1, 3), (2, 2), (3, 1)):
                if y + oy < H and owner[y + oy, x] > k:
                    q2[y, x] = max(0, q[y, x] - dd)
                    break
    m = owner >= 0
    cv.idx[m] = q2[m]
    selout(cv, set(range(7)), {i: max(0, i - 1) for i in range(7)})
    return cv


# ---------------------------------------------------------------- 3. 성긴 수관 자작나무
def tree_birch():
    pal = ["#1e3527", "#2c5130", "#467634", "#6a983c", "#97bb4b", "#c8de74",
           "#5f5a57", "#a8a296", "#d6d0c0", "#efeadb", "#2d2828"]
    cv = Canvas(96, 140, pal)
    b = [6, 7, 8, 9, 10]
    trunk(cv, 48, 54, 134, 2, 4, b, 3, roots=False, bark="birch")
    branches = [((48, 92), (28, 66), 3, 1), ((48, 80), (72, 56), 3, 1), ((48, 66), (36, 40), 2, 1),
                ((48, 64), (62, 34), 2, 1), ((30, 70), (16, 58), 2, 1), ((70, 58), (84, 50), 2, 1),
                ((48, 56), (48, 20), 2, 1)]
    for (p0, p1, w0, w1) in branches:
        line(cv, p0, p1, w0, w1, [6, 7, 8, 9])
    clumps = [(48, 20, 15), (32, 32, 14), (64, 30, 15), (22, 50, 13), (78, 46, 14),
              (48, 42, 13), (30, 64, 12), (68, 60, 13)]
    clump_canopy(cv, clumps, [0, 1, 2, 3, 4, 5], [-0.3, 0.0, 0.3, 0.6, 0.85], 21,
                 leaf_cell=6.0, hi_spacing=6, cel_rim=True, tooth=1.8)
    # 앞 가지 몇 개는 잎 위로(속이 비어 보이게)
    for (p0, p1, w0, w1) in [((48, 92), (36, 76), 3, 2), ((48, 82), (60, 70), 3, 2)]:
        line(cv, p0, p1, w0, w1, [6, 7, 8, 9])
    selout(cv, set(range(6)), {i: max(0, i - 1) for i in range(6)})
    return cv


# ---------------------------------------------------------------- 4. 디더 사이프러스
def tree_cypress():
    pal = ["#112221", "#173430", "#1f4a3e", "#2a6249", "#3d7e53", "#62a062",
           "#2a1719", "#4a2524", "#6e3a2e", "#8c5038"]
    W, H = 44, 142
    cv = Canvas(W, H, pal)
    cx = 22
    trunk(cv, cx, 118, 136, 2, 3, [6, 7, 8, 9], 4)
    top, bot = 3, 126
    vn = vnoise(W, H, 2.5, 7, 41)
    edge_n = vnoise(1, H, 1, 5, 42)[:, 0]
    q = np.full((H, W), -1, int)
    for y in range(top, bot):
        t = (y - top) / (bot - top)
        hw = 17 * math.sin(math.pi * min(1.0, t ** 0.75 * 1.05)) ** 0.8
        if t > 0.85:
            hw *= 1 - (t - 0.85) * 2.2
        hw += (edge_n[y] - 0.5) * 4 + 1.6 * max(0, math.sin(y * 0.9)) ** 4
        for x in range(W):
            u = (x - cx) / max(hw, 1)
            if abs(u) > 1:
                continue
            nzz = math.sqrt(max(0, 1 - u * u))
            lam = u * LIGHT[0] + nzz * LIGHT[2] + (0.35 - t) * 0.5
            v = lam + (vn[y, x] - 0.5) * 0.9  # 세로로 긴 결
            lv = (v + 0.3) * 4.6
            fl = math.floor(lv)
            fr = lv - fl
            if 0.38 < fr < 0.62:  # 경계 띠에서만 2×2 디더
                fl += 1 if BAYER2[y % 2, x % 2] < (fr - 0.38) / 0.24 else 0
            elif fr >= 0.62:
                fl += 1
            q[y, x] = int(np.clip(fl, 0, 5))
    m = q >= 0
    cv.idx[m] = q[m]
    selout(cv, set(range(6)), {i: max(0, i - 1) for i in range(6)})
    return cv


# ---------------------------------------------------------------- 시트
def sheet(trees, labels):
    S = 4
    pad = 14
    gw = sum(t.w for t in trees) + pad * (len(trees) + 1)
    gh = max(t.h for t in trees) + 22
    ys, xs = np.mgrid[0:gh, 0:gw]
    n1 = vnoise(gw, gh, 14, 10, 90)
    n2 = vnoise(gw, gh, 4, 3, 91)
    base = np.array(hexc("#4f7a37"), float)
    lit = np.array(hexc("#5f8c3d"), float)
    drk = np.array(hexc("#436b33"), float)
    g = np.where((n1 + n2 * 0.4)[..., None] > 0.85, lit, np.where((n1 + n2 * 0.4)[..., None] < 0.5, drk, base))
    bg = g.astype(np.uint8)
    img = Image.fromarray(np.dstack([bg, np.full((gh, gw), 255, np.uint8)]), "RGBA")
    x = pad
    floor_y = gh - 8
    for t in trees:
        timg = t.image()
        # 남동쪽 드리운 그림자(해 반대) — 밑동에서 오른쪽 아래로 눕힌 실루엣
        a = np.array(timg)[..., 3] > 0
        sh = np.zeros((gh, gw), bool)
        for yy, xx in zip(*np.where(a)):
            hgt = t.h - 1 - yy
            sy = floor_y - int(hgt * 0.22)
            sx = x + xx + int(hgt * 0.45)
            if 0 <= sy < gh and 0 <= sx < gw:
                sh[sy, sx] = True
        # 구멍 메우기(한 줄 위아래)
        sh = sh | np.roll(sh, 1, 0) | np.roll(sh, 1, 1)
        arr = np.array(img).astype(float)
        arr[sh, :3] *= 0.68
        img = Image.fromarray(arr.astype(np.uint8), "RGBA")
        img.alpha_composite(timg, (x, floor_y - t.h + 1))
        x += t.w + pad
    big = img.resize((gw * S, gh * S), Image.NEAREST)
    # 이름표
    out = Image.new("RGBA", (big.width, big.height + 70), (24, 20, 22, 255))
    out.paste(big, (0, 0))
    d = ImageDraw.Draw(out)
    f = ImageFont.truetype(FONT, 26)
    x = pad
    for t, lab in zip(trees, labels):
        d.text(((x + t.w / 2) * S, big.height + 18), lab, fill=(230, 220, 190), font=f, anchor="mt")
        x += t.w + pad
    # 칸 자 (1칸 = 32도트)
    d.rectangle([pad * S, big.height - 10, (pad + 32) * S, big.height - 6], fill=(240, 230, 200))
    d.text(((pad + 34) * S, big.height - 14), "1칸", fill=(240, 230, 200), font=ImageFont.truetype(FONT, 18))
    return out


trees = [tree_oak(), tree_pine(), tree_birch(), tree_cypress()]
labels = ["1 둥근 덩어리", "2 층층 붓 결", "3 성긴 수관", "4 디더 기둥"]
sheet(trees, labels).save(OUT)
for t, n in zip(trees, ["oak", "pine", "birch", "cypress"]):
    t.image().save(OUT.replace(".png", f"_{n}.png"))
print("ok")

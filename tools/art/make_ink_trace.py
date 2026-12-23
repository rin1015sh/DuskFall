"""먹선 화풍 흔적·눈·불탄 집(2026-12-23 6단계): 거미줄·고치·둥지·뼈·해골, 불탄 집, 눈 덮인 나무, 검은 불꽃 나무
→ assets/ink_kit 의 trace·structure·flora 같은 칸·같은 발 자리에 + 바닥에 깔리는 거미줄 무늬 assets/ink_tex/web.png(256×256, 이어짐, 투명).
make_ink_props.py(흔적 시트 색표 다시 칠하기) 다음에 돌린다. 1도트 = 2×2화소.

python3 tools/art/make_ink_trace.py [--sheet 견본.png]
"""
import json
import os
import sys
import numpy as np
from PIL import Image
from make_ink_flora import BARK, LEAF, OUT, Pic, ROOT, bare, bush, fir, pal
from make_ink_cave import GLOW_V

WOOD = pal("#1a130c", "#2c2118", "#40321f", "#54432d", "#69563c", "#7e6a4c", "#93805f")  # 화면이 한 번 더 데우므로 채도를 낮춘 나무

TEX = os.path.join(ROOT, "assets", "ink_tex")
SILK = pal("#5c5a50", "#7f7c6e", "#a19e8e", "#c2bfae", "#dedbcb", "#f0eee2")
BONE = pal("#2e261a", "#54472f", "#7f6e4c", "#a8966c", "#c9b98f", "#e0d4b0", "#f0e8cf")
CHAR = pal("#120e0b", "#1e1814", "#2c241e", "#3b312a", "#4c4037", "#5f5146", "#74645a")
SNOW = pal("#4e5a63", "#6d7b84", "#8f9ca3", "#b0bbbf", "#cdd5d5", "#e4e9e6", "#f5f6f0")
EGG = pal("#5a5546", "#8a8470", "#b5ae96", "#d6d0ba", "#ece8d8")


def thread(put, x0, y0, x1, y1, sag, r, lv=3.0, gap=0.05):
    """늘어진 실 한 가닥(가운데가 sag만큼 처짐). 군데군데 끊기고 이슬처럼 밝다."""
    n = max(2, int(max(abs(x1 - x0), abs(y1 - y0)) * 1.15))
    skip = 0
    for i in range(n + 1):
        t = i / n
        if skip > 0:
            skip -= 1
            continue
        if r.random() < gap * 0.35:
            skip = int(r.integers(1, 4))
        q = lv + r.normal(0, 0.5) + (1.6 if r.random() < 0.05 else 0)
        put(round(x0 + (x1 - x0) * t), round(y0 + (y1 - y0) * t + sag * 4 * t * (1 - t)), SILK[int(np.clip(round(q), 0, 5))])


def orb(put, cx, cy, spokes, rings, r, miss=0.12, lv=3.0):
    """거미줄 하나: 길이가 제각각인 살 + 살 사이에 안쪽으로 처진 가로줄. spokes = [(각, 길이)]"""
    for a, ln in spokes:
        thread(put, cx, cy, cx + np.cos(a) * ln, cy + np.sin(a) * ln, 0, r, lv + 0.6, 0.03)
    for i in range(len(spokes) - 1):
        (a0, l0), (a1, l1) = spokes[i], spokes[i + 1]
        if a1 - a0 > 1.4:
            continue
        for k in range(1, rings + 1):
            f = (k / (rings + 0.6)) ** 0.9 + r.normal(0, 0.012)
            if r.random() < miss:
                continue
            p0 = np.array([cx + np.cos(a0) * l0 * f, cy + np.sin(a0) * l0 * f])
            p1 = np.array([cx + np.cos(a1) * l1 * f, cy + np.sin(a1) * l1 * f])
            m = (p0 + p1) / 2 + (np.array([cx, cy]) - (p0 + p1) / 2) * 0.16
            thread(put, *p0, *m, 0, r, lv - 0.7, 0.06)
            thread(put, *m, *p1, 0, r, lv - 0.7, 0.06)


def fan(r, a0, a1, n, lo, hi):
    a = np.linspace(a0, a1, n) + np.r_[0, r.normal(0, 0.07, n - 2), 0]
    return [(q, r.uniform(lo, hi)) for q in a]


def web(w, h, ox, oy, seed, kind):
    p = Pic(w, h, seed)
    r = p.r
    if kind == "corner_l":
        orb(p.dot, 0, 0, fan(r, 0.02, np.pi / 2 - 0.02, 6, w * 0.72, w * 0.98), 6, r)
    elif kind == "corner_r":
        orb(p.dot, w - 1, 0, fan(r, np.pi / 2 + 0.02, np.pi - 0.02, 6, w * 0.72, w * 1.05), 6, r)
    elif kind == "span":  # 두 벽 사이에 걸린 큰 거미줄(위가 넓고 아래로 처짐)
        orb(p.dot, w * 0.48, h * 0.42, fan(r, -np.pi, np.pi, 12, w * 0.36, w * 0.47), 6, r)
        thread(p.dot, 0, 1, w - 1, 0, 5, r, 3.5)
    elif kind == "torn":
        orb(p.dot, 0, 1, fan(r, 0.05, 1.35, 6, w * 0.5, w * 0.95), 5, r, 0.42)
        for _ in range(5):  # 끊겨 늘어진 가닥
            x, y = r.uniform(w * 0.15, w * 0.75), r.uniform(2, h * 0.35)
            thread(p.dot, x, y, x + r.normal(0, 3), y + r.uniform(h * 0.2, h * 0.5), 0, r, 2.4)
    else:
        orb(p.dot, ox, oy, fan(r, -np.pi, np.pi, 11, w * 0.32, w * 0.5), 5, r, 0.25)
    return p


def web_sheet():
    """바닥에 덮인 거미줄: 자리마다 크기·살 수가 다른 거미줄과 그 사이를 잇는 늘어진 실, 뭉친 솜. 네 변이 이어진다."""
    n = 256
    c = np.zeros((n, n, 4), np.uint8)
    r = np.random.default_rng(411)

    def put(x, y, col):
        c[int(y) % n, int(x) % n] = (*col, 255)
    pts = [((i + 0.5 + r.uniform(-0.34, 0.34)) * n / 7, (j + 0.5 + r.uniform(-0.34, 0.34)) * n / 9) for j in range(9) for i in range(7)]
    for i, (x, y) in enumerate(pts):
        d = sorted((((x - a + n / 2) % n - n / 2) ** 2 + ((y - b + n / 2) % n - n / 2) ** 2, k) for k, (a, b) in enumerate(pts) if k != i)
        for _, k in d[:4]:
            if k < i and r.random() < 0.4:
                continue
            dx = -((x - pts[k][0] + n / 2) % n - n / 2)
            dy = -((y - pts[k][1] + n / 2) % n - n / 2)
            thread(put, x, y, x + dx, y + dy, r.uniform(1, 5), r, 1.8)
    for i, (x, y) in enumerate(pts):
        if i % 6 == 5:
            continue
        k = int(r.integers(7, 11))
        a = r.uniform(0, 6.28) + np.linspace(0, 2 * np.pi, k + 1) + np.r_[0, r.normal(0, 0.12, k - 1), 0]
        ln = r.uniform(11, 25, k)
        orb(put, x, y, [(q, m) for q, m in zip(a, np.r_[ln, ln[0]])], int(r.integers(3, 6)), r, 0.2, 2.6)
    for _ in range(60):  # 솜 뭉치
        x, y, s = r.uniform(0, n), r.uniform(0, n), r.uniform(1.5, 3.5)
        for _ in range(int(s * s * 1.6)):
            a, d = r.uniform(0, 6.28), np.sqrt(r.random()) * s
            put(x + np.cos(a) * d * 1.5, y + np.sin(a) * d * 0.7, SILK[int(np.clip(round(2.6 - np.sin(a) * 1.4 + r.normal(0, 0.5)), 0, 5))])
    Image.fromarray(c, "RGBA").save(os.path.join(TEX, "web.png"))


def cocoon_body(p, cx, cy, rx, ry, seed):
    """명주로 친친 감은 덩이: 비스듬한 감김 줄, 왼쪽 위 밝음"""
    r = np.random.default_rng(seed)
    for y in range(int(cy - ry), int(cy + ry) + 1):
        v = (y - cy) / ry
        half = rx * np.sqrt(max(0, 1 - v * v)) * (1 + 0.05 * np.sin(y * 0.9)) + r.normal(0, 0.25)
        for x in range(int(round(cx - half)), int(round(cx + half)) + 1):
            s = (x - cx) / max(half, 1)
            lv = 3.3 - s * 1.7 - v * 0.8
            band = (y + s * s * 3.0 - s * 2.4) % 4.2
            lv += -1.5 if band < 1.0 else (0.7 if band < 2.0 else 0)
            if (y * 0.9 + x * 0.8) % 9 < 1:
                lv += 1.0
            p.dot(x, y, SILK[int(np.clip(round(lv + r.normal(0, 0.3)), 0, 5))])


def cocoon(w, h, ox, oy, seed, kind):
    p = Pic(w, h, seed)
    r = p.r
    if kind == "hanging":
        cx = w * 0.46
        for d in (-1.3, 0, 1.4):
            thread(p.dot, cx + d * 2.4, 0, cx + d, h * 0.55, 0, r, 3, 0.02)
        cocoon_body(p, cx, h * 0.72, w * 0.27, h * 0.235, seed)
        thread(p.dot, cx, h * 0.94, cx + 1, h - 1, 0, r, 2.4)
    elif kind == "standing":
        cx = min(ox, w * 0.45)
        p.shade(cx + 3, oy, w * 0.3, 4, 80)
        cocoon_body(p, cx, oy * 0.55, w * 0.19, oy * 0.5, seed)
        for a in (-1, -0.5, 0.5, 1):
            thread(p.dot, cx + a * w * 0.1, oy * 0.8, cx + a * w * 0.32, oy + 2, 0, r, 2.8, 0.02)
    else:
        p.shade(ox + 1, oy + 1, w * 0.42, 4, 80)
        for dx, dy, s in ((-0.24, -0.12, 0.2), (0.2, -0.16, 0.22), (-0.02, 0.12, 0.23)):
            cocoon_body(p, ox + dx * w, oy + dy * h - s * h * 0.6, s * w * 0.72, s * h * 1.25, seed + int(s * 100))
    return p


def bone(p, x, y, a, ln, th=1.0, dim=0.0):
    """긴 뼈: 양끝 혹 둘씩"""
    c, s = np.cos(a), np.sin(a)
    for i in range(int(ln * 1.4) + 1):
        t = i / 1.4
        for k in np.arange(-th, th + 0.5, 0.7):
            lv = 4.2 - k / th * 1.3 - dim
            p.dot(round(x + c * t - s * k * 0.75), round(y + s * t + c * k * 0.75), BONE[int(np.clip(round(lv), 0, 6))])
    for e in (0, ln):
        for k in (-1, 1):
            bx, by = x + c * e - s * k * (th + 0.5), y + s * e + c * k * (th + 0.5)
            for dx, dy, q in ((0, 0, 5), (1, 0, 4), (0, 1, 3), (1, 1, 2)):
                p.dot(round(bx) + dx, round(by) + dy, BONE[int(max(0, q - dim))])


SKULL = ["..45554...", ".4566655..", "456666554.", "4566665543", "4506650443", "3100510033", "3100410033", ".334044332", "..344433..", "..3131312.", "...24242.."]


def skull(p, x, y, flip=False, crack=False):
    """(x, y) = 턱 밑 가운데"""
    for j, row in enumerate(SKULL):
        for i, ch in enumerate(row[::-1] if flip else row):
            if ch != ".":
                p.dot(x - 5 + i, y - len(SKULL) + 1 + j, BONE[int(ch)])
    if crack:
        for i, j in ((1, -10), (1, -9), (2, -8), (1, -7), (2, -7)):
            p.dot(x + i, y + j, BONE[1])


def ribs(p, cx, cy, w, n=5):
    for i in range(n):
        x0 = cx - w / 2 + (i + 0.5) * w / n
        hh = 9 + 3 * np.sin((i + 0.7) / n * 3.1)
        for t in np.linspace(0, np.pi * 0.86, 26):
            lv = 5 - t * 1.1
            for d in (0, 1):
                p.dot(round(x0 + np.sin(t) * 4.2 + d), round(cy - np.sin(t) * 0 - hh * (1 - t / np.pi) + (0 if t < 2 else 1)), BONE[int(np.clip(lv - d * 1.6, 1, 6))])
    for x in range(int(cx - w / 2), int(cx + w / 2) + 3):
        p.dot(x, cy - 9 - (x % 4 == 0), BONE[5 if x % 4 else 2])
        p.dot(x, cy - 8, BONE[3])


def bones(w, h, ox, oy, seed, kind):
    p = Pic(w, h, seed)
    r = p.r
    p.shade(ox + 1, oy + 1, w * 0.42, h * 0.22, 80)
    m = min(ox, w - ox) - 4
    if kind in ("scatter_a", "scatter_b", "pile", "crossed"):
        n = {"scatter_a": 6, "scatter_b": 5, "pile": 11, "crossed": 2}[kind]
        for i in range(n):
            ln = r.uniform(8, 13)
            if kind == "crossed":
                a, x, y = (0.32, -0.36)[i], ox - 9, oy - 2 - (3 if i == 0 else -3)
                ln = 17
            else:
                a = r.uniform(-0.7, 0.7)
                sp = 0.5 if kind == "pile" else 0.95
                x, y = ox + r.uniform(-1, 1) * m * sp - ln / 2, oy - 1 + (i / n - 0.6) * (12 if kind == "pile" else 13)
            bone(p, x, y, a, ln, 1.0, 0 if i % 3 else 0.7)
        if kind == "scatter_a":
            skull(p, ox - 8, oy - 1)
        if kind == "pile":
            skull(p, ox + 4, oy - 6, True)
    elif kind == "ribcage":
        ribs(p, ox, oy + 1, m * 1.4)
    else:  # 등뼈
        for i in range(9):
            x = ox - m + i * m * 2 / 8.4
            y = oy - 4 + 1.6 * np.sin(i * 0.7)
            for dx, dy, q in ((0, 0, 5), (1, 0, 5), (2, 0, 3), (0, 1, 4), (1, 1, 4), (2, 1, 2), (1, -1, 5), (1, -2, 4), (1, -3, 3), (0, 2, 2), (1, 2, 2)):
                p.dot(round(x) + dx, round(y) + dy, BONE[q])
    return p


def skulls(w, h, ox, oy, seed, kind):
    p = Pic(w, h, seed)
    p.shade(ox + 2, oy + 1, w * 0.4, 3.2, 80)
    if kind == "pair":
        skull(p, ox - 5, oy)
        skull(p, ox + 6, oy + 1, True)
    elif kind == "heap":
        for dx, dy, f in ((-6, -7, False), (5, -8, True), (-12, 0, True), (0, 1, False), (11, 0, True)):
            skull(p, ox + dx, oy + dy, f, f)
    elif kind == "side":
        skull(p, ox - 3, oy, True)
        bone(p, ox + 3, oy - 1, 0.1, 7, 0.8)
    else:
        skull(p, ox, oy, False, kind == "cracked")
        if kind == "cracked":
            bone(p, ox + 5, oy, -0.2, 5, 0.6)
    return p


def nest(w, h, ox, oy, seed, eggs):
    p = Pic(w, h, seed)
    r = p.r
    p.shade(ox + 1, oy + 1, w * 0.46, h * 0.36, 80)
    tw = pal("#1f150d", "#38281a", "#544028", "#71583a", "#8d7350", "#a98f68")
    rx, ry = min(ox, w - ox) - 4, h * 0.27
    cy = oy - ry * 0.7
    for y in range(int(cy - ry * 0.55), int(cy + ry * 0.55)):  # 속
        for x in range(int(ox - rx * 0.7), int(ox + rx * 0.7)):
            if ((x - ox) / (rx * 0.68)) ** 2 + ((y - cy) / (ry * 0.5)) ** 2 < 1:
                p.dot(x, y, tw[1 if y < cy - 1 else 2])

    def ring(lo, hi, n):
        for _ in range(n):  # 얽은 잔가지
            a = r.uniform(lo, hi)
            q = r.uniform(0.74, 1.04)
            x, y = ox + np.cos(a) * rx * q, cy + np.sin(a) * ry * q + (2.4 * max(0, np.sin(a)) * r.random())
            t = a + np.pi / 2 + r.normal(0, 0.3)
            lv = 2.6 - np.cos(a) * 0.9 - np.sin(a) * 0.4 + r.normal(0, 0.9)
            for i in range(int(r.integers(4, 8))):
                p.dot(x + np.cos(t) * i, y + np.sin(t) * i * 0.5, tw[int(np.clip(round(lv), 0, 5))])
    ring(np.pi, 2 * np.pi, 120)
    if eggs:
        for dx, dy in ((-6, 0), (5, -1), (0, 2)):
            for y in range(-5, 4):
                hw = 3.6 * np.sqrt(max(0, 1 - (y / (5.4 if y < 0 else 4.2)) ** 2))
                for x in range(int(round(-hw)), int(round(hw)) + 1):
                    p.dot(ox + dx + x, cy + dy + y, EGG[int(np.clip(round(3.2 - x * 0.45 - y * 0.25), 0, 4))])
    ring(0, np.pi, 190)
    return p


# ---------- 불탄 집 ----------

def tex(name):
    return np.asarray(Image.open(os.path.join(TEX, name + ".png")).convert("RGB")).astype(float)


def burnt_house(old, seed, door_open):
    """돌로 쌓은 아래층과 회벽·들보 위층이 불에 타 지붕이 내려앉은 집. 옛 그림과 같은 자리·같은 폭, 그림자는 옛 것을 쓴다."""
    h, w = old.shape[:2]
    r = np.random.default_rng(seed)
    out = np.zeros((h, w, 4), np.uint8)
    sh = (old[..., 3] > 0) & (old[..., 3] < 230)
    sh[:80] = False
    out[sh] = old[sh]
    body = old[..., 3] >= 230
    x0, x1 = 5, 109
    top, mid, bot = 34, 88, 147
    mas, pla, tim = tex("masonry"), tex("plaster_in"), tex("timber")
    jag = np.interp(np.arange(w), [x0, 14, 22, 34, 46, 58, 66, 80, 92, 102, x1], [20, 26, 44, 60, 52, 68, 50, 34, 40, 24, 30]) + r.normal(0, 1.1, w)
    wins = [(17, 60, 17, 20), (49, 60, 16, 20), (80, 60, 17, 20), (17, 101, 17, 19), (80, 101, 17, 19)]
    soot = np.zeros((h, w))
    yy, xx = np.mgrid[0:h, 0:w]
    for a, b, c, d in wins + [(48, 108, 20, 39)]:  # 창 위로 핥고 올라간 그을음
        t = np.clip((b - yy) / 26.0, 0, 1)
        soot = np.maximum(soot, np.where((yy <= b + 3), np.exp(-((xx - a - c / 2) / (c * 0.55 + t * 5)) ** 2) * (1 - t) ** 0.8, 0))
    soot = np.maximum(soot, np.clip(1 - (yy - jag[None, :]) / 11.0, 0, 1) * 0.85)

    def put(y, x, c, k=1.0):
        out[y, x] = (*np.clip(np.asarray(c, float) * k, 0, 255).astype(np.uint8), 255)
    for x in range(x0, x1):
        for y in range(int(jag[x]), bot):
            if y >= mid:
                c = mas[(y * 1) % 256, (x + 40) % 256]
            else:
                bare_ = np.sin(x * 0.21 + 1) + np.sin(y * 0.17 + x * 0.05) + r.normal(0, 0.12) > 0.75
                c = mas[(y + 90) % 256, (x + 7) % 256] * 0.86 if bare_ else pla[(y + 20) % 256, (x + 30) % 256] * np.array([0.86, 0.8, 0.7])
            k = 1.04 - 0.22 * (x - x0) / (x1 - x0)
            c = np.asarray(c) * k * 0.82
            s = soot[y, x]
            s = np.floor(s * 5 + r.uniform(-0.2, 0.5)) / 5
            c = c * (1 - 0.72 * np.clip(s, 0, 1)) + CHAR[1] * 0.35 * np.clip(s, 0, 1)
            put(y, x, c)

    def beam(ax, ay, bx, by, th, charred=0.8):
        n = int(max(abs(bx - ax), abs(by - ay)) * 1.3) + 1
        L = np.hypot(bx - ax, by - ay)
        nx, ny = -(by - ay) / L, (bx - ax) / L
        if ny > 0 or (ny == 0 and nx > 0):
            nx, ny = -nx, -ny
        for i in range(n + 1):
            t = i / n
            for q in np.arange(-th / 2, th / 2 + 0.1, 0.6):
                x, y = int(round(ax + (bx - ax) * t + nx * q)), int(round(ay + (by - ay) * t + ny * q))
                if 0 <= x < w and 0 <= y < h:
                    lv = 3.0 + q / th * 4.2 + r.normal(0, 0.45) + (1.0 if int(i * 0.5 + q) % 7 == 0 else 0)
                    a, b = CHAR[int(np.clip(round(lv), 0, 6))], WOOD[int(np.clip(round(lv), 0, 6))]
                    put(y, x, a * charred + b * (1 - charred))
    # 들보(회벽을 나눔): 층 사이 도리, 기둥
    beam(x0, mid, x1, mid, 5, 0.45)
    for x in (x0 + 2, 41, 73, x1 - 3):
        beam(x, mid, x, max(jag[int(x)] - r.uniform(1, 9), 6), 4.4, 0.65)
    beam(41, mid - 4, 14, 64, 3, 0.7)
    # 창·문: 틀 + 어두운 속(까만 구멍이 아니라 무너진 안쪽이 어렴풋이)
    for a, b, c, d in wins:
        up = b < mid
        for y in range(b, b + d):
            for x in range(a, a + c):
                g = (y - b) / d
                back = mas[(y + 33) % 256, (x + 77) % 256] * ((0.42 if up else 0.27) * (0.62 + 0.5 * g))
                put(y, x, back + np.array([6, 4, 2]))
        beam(a + 2, b + d - 1, a + c * 0.8, b + d * 0.35, 2.4, 0.9)
        beam(a - 1, b, a + c, b, 3, 0.5)
        beam(a, b, a, b + d, 2.4, 0.6)
        beam(a + c - 1, b, a + c - 1, b + d, 2.4, 0.75)
        beam(a - 2, b + d, a + c + 1, b + d, 3, 0.3)
    a, b, c, d = 48, 108, 20, 39
    for y in range(b, bot):
        for x in range(a, a + c):
            g = (y - b) / d
            put(y, x, mas[(y + 10) % 256, (x + 60) % 256] * (0.2 + 0.24 * g) + np.array([7, 5, 3]))
    if not door_open:  # 반쯤 타 비스듬히 매달린 문짝
        for y in range(b + 4, bot - 1):
            for x in range(a + 2, a + 14 - int((y - b) * 0.08) + int(2.4 * np.sin(y * 0.45))):
                lv = 3.2 + (0.9 if (x - a) % 5 == 1 else (-1.8 if (x - a) % 5 == 0 else 0)) + r.normal(0, 0.4) - (y < b + 14) * 1.2
                k = 0.75 if y < b + 16 else 0.35
                put(y, x, CHAR[int(np.clip(round(lv), 0, 6))] * k + WOOD[int(np.clip(round(lv), 0, 6))] * (1 - k))
        for y in (b + 14, bot - 10):
            for x in range(a + 2, a + 13):
                put(y, x, (74, 70, 64) if x % 3 else (108, 102, 92))
    beam(a - 2, b, a + c + 1, b, 4, 0.5)
    beam(a, b, a, bot, 3, 0.35)
    beam(a + c - 1, b, a + c - 1, bot, 3, 0.5)
    # 내려앉은 지붕: 삐죽한 서까래와 걸린 들보
    for ax, ay, bx, by, th in ((8, 40, 15, 4, 3.6), (24, 60, 34, 16, 3.2), (30, 62, 70, 40, 4.2), (58, 74, 50, 30, 3.0), (72, 54, 98, 22, 4.0), (88, 46, 82, 12, 3.2), (104, 36, 107, 8, 3.4), (12, 36, 44, 50, 3.0)):
        beam(ax, ay, bx, by, th, 0.85)
    # 밑동 돌무더기·숯
    stone = pal("#24241f", "#38382f", "#504f44", "#69675a", "#838071", "#9d9988")
    for i in range(34):
        x = r.uniform(x0 - 2, x1 + 4) if i % 3 else r.uniform(66, 100)
        y, s = bot + r.uniform(-3, 7), r.uniform(1.6, 4.4)
        cr = CHAR if i % 4 == 0 else stone
        for v in range(int(-s), int(s * 0.7) + 1):
            hw = s * 1.25 * np.sqrt(max(0, 1 - (v / s) ** 2))
            for u in range(int(round(-hw)), int(round(hw)) + 1):
                if 0 <= int(y + v) < h and 0 <= int(x + u) < w:
                    put(int(y + v), int(x + u), cr[int(np.clip(round(3 - u / s * 1.2 - v / s * 1.5), 0, 5))])
    del body, top
    return Image.fromarray(out, "RGBA")


# ---------- 눈·검은 불꽃 ----------

def snowed(p, k, seed):
    """잎 덩이의 윗면(빛 받는 도트)에 눈을 얹는다: 밝은 도트 무리 → 눈 계단, 아랫면은 잎이 그대로 보인다."""
    r = np.random.default_rng(seed)
    s = p.a > 200
    l = p.c.astype(float).sum(-1)
    up = np.zeros_like(l)
    n = np.zeros_like(l)
    for dy in range(-2, 3):
        for dx in range(-2, 3):
            up += np.roll(np.roll(l * s, dy, 0), dx, 1)
            n += np.roll(np.roll(s, dy, 0), dx, 1)
    f = up / np.maximum(n, 1)
    red = p.c[..., 0].astype(int) > p.c[..., 1].astype(int) + 6  # 줄기는 빼고
    m = s & ~red
    cut = np.quantile(f[m], 1 - k)
    hi = np.quantile(f[m], 0.98)
    sil = s & ~np.roll(s, 1, 0)
    for y, x in zip(*np.nonzero(m)):
        if f[y, x] > cut + r.normal(0, 6) or sil[y, x]:
            q = 3.2 + (f[y, x] - cut) / max(hi - cut, 1) * 3 + (0.8 if sil[y, x] else 0) + r.normal(0, 0.35) - (x / p.w - 0.5) * 1.6
            p.c[y, x] = SNOW[int(np.clip(round(q), 0, 6))]
    return p


def flame(p, x, y, hh, ph):
    """보랏빛 불꽃 하나(밑이 둥글고 끝이 갈라짐)"""
    for i in range(int(hh)):
        t = i / hh
        half = hh * 0.3 * np.sin(np.pi * min(1, (t + 0.16) ** 0.7)) * (1 - t * 0.35)
        cx = x + np.sin(t * 4 + ph * 1.57) * t * 2.6
        for k in range(int(round(-half)), int(round(half)) + 1):
            e = abs(k) / max(half, 0.7)
            lv = 5.6 - e * 3.2 - t * 1.6
            p.dot(cx + k, y - i, GLOW_V[int(np.clip(round(lv), 1, 6))])
    for d, e in ((-2, 1.1), (2, 1.35)):
        p.dot(x + d + (ph % 2), y - hh * e - ph, GLOW_V[4])


def black_flame(w, h, ox, oy, seed, ph, spots):
    # 장면마다 칸 크기가 조금씩 달라도 나무는 하나: 같은 판에 그려 발 자리에 맞춰 잘라 낸다
    W, H, FX, FY = 72, 128, 34, 118
    p = bare(W, H, FX, FY, seed, CHAR, 7.0)
    # 가지 위 실제 도트에 불을 붙인다
    ys, xs = np.nonzero(p.a > 200)
    for fx, fy, s in spots:
        i = np.argmin((xs - fx * W) ** 2 + (ys - fy * H) ** 2)
        flame(p, xs[i], ys[i] + 2, s, (ph + int(fx * 10)) % 4)
    q = Pic(w, h, seed)
    dx, dy = int(round(ox)) - FX, int(round(oy)) - FY
    for y in range(max(0, dy), min(h, H + dy)):
        for x in range(max(0, dx), min(w, W + dx)):
            q.c[y, x], q.a[y, x] = p.c[y - dy, x - dx], p.a[y - dy, x - dx]
    return q


JOBS = {
    "trace": [("cobweb", v, 0, lambda *z, v=v, s=s: web(*z, 300 + s, v)) for s, v in enumerate(["corner_l", "torn", "floor", "corner_r", "span"])]
    + [("web_cocoon", v, 0, lambda *z, v=v, s=s: cocoon(*z, 320 + s, v)) for s, v in enumerate(["hanging", "cluster", "standing"])]
    + [("bones", v, 0, lambda *z, v=v, s=s: bones(*z, 330 + s, v)) for s, v in enumerate(["scatter_a", "scatter_b", "pile", "crossed", "ribcage", "spine"])]
    + [("skull", v, 0, lambda *z, v=v, s=s: skulls(*z, 340 + s, v)) for s, v in enumerate(["single", "cracked", "pair", "side", "heap"])]
    + [("nest", "base", 0, lambda *z: nest(*z, 350, False)), ("nest", "eggs", 0, lambda *z: nest(*z, 350, True))],
    "flora": [("tree_pine", "snowy", 0, lambda *z: snowed(fir(*z, 15, half=66), 0.4, 1)), ("bush", "snowy", 0, lambda *z: snowed(bush(*z, 31), 0.5, 2))]
    + [("tree_burning", "black_flame", i, lambda *z, i=i: black_flame(*z, 361, i, [(0.3, 0.2, 13), (0.75, 0.3, 16), (0.45, 0.68, 11)])) for i in range(4)]
    + [("tree_burning", "black_flame_b", i, lambda *z, i=i: black_flame(*z, 364, i, [(0.2, 0.25, 14), (0.6, 0.12, 12), (0.8, 0.42, 14), (0.5, 0.72, 10)])) for i in range(4)],
}


def main():
    kit = json.load(open(os.path.join(ROOT, "assets", "dungeon_kit", "kit.json"), encoding="utf-8"))["assets"]
    shown = []
    for sheet, jobs in JOBS.items():
        dst = os.path.join(OUT, sheet + ".webp")
        im = Image.open(dst).convert("RGBA")
        for aid, v, i, fn in jobs:
            x, y, w, h, ox, oy = (int(q) for q in kit[aid]["variants"][v]["frames"][i])
            pic = fn(w // 2, h // 2, ox / 2, oy / 2).image().resize((w // 2 * 2, h // 2 * 2), Image.NEAREST)
            im.paste((0, 0, 0, 0), (x, y, x + w, y + h))
            im.paste(pic, (x, y))
            shown.append(pic)
        im.save(dst, lossless=True, quality=100, method=4)
    dst = os.path.join(OUT, "structure.webp")
    im = Image.open(dst).convert("RGBA")
    src = Image.open(os.path.join(ROOT, "assets", "pixel_kit", "structure.webp")).convert("RGBA")
    for v in ("ruin", "door_open"):
        x, y, w, h = (int(q) for q in kit["burnt_house"]["variants"][v]["frames"][0][:4])
        old = np.asarray(src.crop((x, y, x + w, y + h)))[::2, ::2]
        pic = burnt_house(old, 371, v == "door_open").resize((old.shape[1] * 2, old.shape[0] * 2), Image.NEAREST).crop((0, 0, w, h))
        im.paste((0, 0, 0, 0), (x, y, x + w, y + h))
        im.paste(pic, (x, y))
        shown.append(pic)
    im.save(dst, lossless=True, quality=80, method=4, exact=False)
    web_sheet()
    shown.append(Image.open(os.path.join(TEX, "web.png")))
    if "--sheet" in sys.argv:
        bg = Image.new("RGBA", (1500, 1500), (74, 78, 58, 255))
        x = y = row = 0
        for i in shown:
            if x + i.width > 1500:
                x, y, row = 0, y + row + 6, 0
            bg.alpha_composite(i, (x, y))
            x += i.width + 8
            row = max(row, i.height)
        bg.convert("RGB").save(sys.argv[sys.argv.index("--sheet") + 1])
    print("먹선 흔적·눈·불탄 집 %d점" % len(shown))


if __name__ == "__main__":
    main()

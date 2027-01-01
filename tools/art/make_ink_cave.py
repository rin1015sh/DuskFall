"""먹선 화풍 동굴 소품(2026-12-23 5단계): 석순·종유석·돌기둥·버섯·빛버섯·나무뿌리 → assets/ink_kit/nature.webp 의 같은 칸·같은 발 자리에.
make_ink_ground.py 다음에 돌린다(같은 시트에 이어 그림). 1도트 = 2×2화소.

python3 tools/art/make_ink_cave.py [--sheet 견본.png]
"""
import json
import os
import sys
import numpy as np
from PIL import Image
from make_ink_flora import BARK, OUT, Pic, ROOT, pal

DRIP = pal("#1f211e", "#30332e", "#454840", "#5d6053", "#777a69", "#929480", "#b0b09a")   # 젖은 석회암(조금 서늘한 회색)
CAP = pal("#2c1a12", "#4a2d1c", "#6b4427", "#8c5e34", "#a87a47", "#c29a62", "#d8b985")
PALE = pal("#3a352b", "#5a5342", "#7d745c", "#9f957a", "#bdb396", "#d6cdb0", "#ebe4cb")
RED = pal("#2a0f0d", "#4b1814", "#74241c", "#983527", "#b54d36", "#cc6d4c", "#e0a07c")
STEM = pal("#3c3527", "#6b604a", "#9a8e70", "#c2b695", "#ddd3b4")
GLOW_G = pal("#0f3a38", "#1b5c56", "#2c857a", "#46ab9a", "#70cdb7", "#a5e6d2", "#dcfbee")
GLOW_V = pal("#2a1f44", "#43326b", "#614a93", "#8268b6", "#a48cd2", "#c6b3e6", "#e9def8")


def spike(p, x, y, h, w, up=True, lean=0.0, seed=0):
    """석순(up) / 종유석: 마디마다 부풀었다 가늘어지는 물방울 돌. 왼쪽이 밝고 오른쪽이 그늘, 마디 밑은 짙은 줄."""
    r = np.random.default_rng(seed)
    ring = int(r.integers(0, 5))
    # 물이 멎었던 자리: 간격도 폭도 제각각인 턱(고른 마디는 나사처럼 보인다) → {높이: (왼쪽 끝, 오른쪽 끝)}
    ledge, q = {}, int(r.integers(3, 6))
    while q < h - 3:
        a = r.uniform(-1.1, 0.35)
        ledge[q] = (a, a + r.uniform(0.6, 1.5))
        q += int(r.integers(3, 9))
    streak = [(r.uniform(-0.8, 0.8), r.uniform(-1.0, 1.0)) for _ in range(5)]
    bulge = 0.0
    for i in range(int(h)):
        t = i / max(1, h - 1)  # 0 = 밑동
        bulge = bulge * 0.72 + r.normal(0, 0.07)
        ww = w * ((1 - t) ** 0.8 * 0.88 + 0.12) * (1 + bulge) + r.normal(0, 0.2)
        yy = y - i if up else y + i
        cx = x + lean * t * h * 0.12 + 0.6 * np.sin(i * 0.21 + ring)
        half = max(0.5, ww / 2)
        for k in range(int(round(cx - half)), int(round(cx + half)) + 1):
            s = (k - cx) / half
            lv = 3.4 - s * 2.1 - (0.9 if abs(s) > 0.78 and s > 0 else 0)
            for a, d in streak:  # 세로로 흘러내린 골
                if abs(s - a - 0.12 * np.sin(i * 0.3 + a * 9)) < 0.13:
                    lv += d
            lo = ledge.get(i)
            hi = ledge.get(i - 1)
            if lo and lo[0] < s < lo[1]:
                lv -= 1.5
            elif hi and hi[0] < s < hi[1]:
                lv += 0.9
            if -0.62 < s < -0.3 and r.random() < 0.55:
                lv += 1.0  # 젖은 반짝임
            lv += (r.random() > 0.93) * 0.8 - (r.random() < 0.06) * 0.9
            p.dot(k, yy, DRIP[int(np.clip(round(lv), 0, 6))])


def mound(p, x, y, rx, ry, seed):
    """돌 밑동: 흘러 굳은 낮은 더미"""
    r = np.random.default_rng(seed)
    for j in range(int(-ry), 3):
        f = 1 - (j / ry) ** 2 if j < 0 else 1 - (j / 3.2) ** 2
        half = rx * np.sqrt(max(0, f)) + r.normal(0, 0.5)
        for k in range(int(round(x - half)), int(round(x + half)) + 1):
            s = (k - x) / max(half, 1)
            lv = 3.0 - s * 1.5 - (j + ry) / (ry + 3) * 1.6 + (1.2 if j <= -ry + 1 else 0) + r.normal(0, 0.35)
            p.dot(k, y + j, DRIP[int(np.clip(round(lv), 0, 6))])


def stalagmite(w, h, fx, fy, seed, parts, broken=False):
    p = Pic(w, h, seed)
    rx = min(fx, w - fx) - 2
    top = fy - 2
    p.shade(fx + 3, fy + 2, rx * 1.02, 4.5, 80)
    mound(p, fx, fy, rx * 0.86, 5 if h > 30 else 3.5, seed)
    for i, (dx, hh, ww) in enumerate(parts):
        spike(p, fx + dx * rx, fy + (i % 2), top * hh, ww * rx, True, dx, seed + i * 3)
    if broken:  # 부러져 누운 끝
        for i in range(int(rx * 1.1)):
            x = fx + rx * 0.35 + i
            half = 3.4 * (1 - i / (rx * 1.1)) + 0.6
            for j in range(int(round(-half)), int(round(half)) + 1):
                lv = 3.4 - j / half * 1.8 - (1.4 if i % 6 == 0 else 0)
                p.dot(x, fy - 1 + j + i * 0.1, DRIP[int(np.clip(round(lv), 0, 6))])
    return p


def stalactite(w, h, fx, fy, seed, parts, drip=False):
    p = Pic(w, h, seed)
    r = np.random.default_rng(seed)
    n = min(h, 48) if h > 60 else h
    for k in range(1, w - 1):  # 천장 턱
        e = abs(k - w / 2) / (w / 2)
        for j in range(max(1, int(5 * (1 - e ** 3) + r.integers(0, 2)))):
            p.dot(k, j, DRIP[int(np.clip(4 - j * 0.8 - (k / w) * 1.6 + r.normal(0, 0.4), 0, 6))])
    for i, (x, hh, ww) in enumerate(parts):
        spike(p, w * x, 2, (n - 3) * hh, ww * w, False, 0.0, seed + i * 5)
    if drip:
        for j, c in ((n + 1, 5), (n + 2, 6), (n + 3, 4)):
            p.dot(w * parts[0][0], j, pal("#24413f", "#3c6562", "#5d8d88", "#86b3ab", "#aed2c8", "#cfe8de", "#eefaf4")[c])
    return p


def column(w, h, fx, fy, seed):
    """천장까지 이어진 돌기둥: 위아래가 벌어지고 허리가 가늘다"""
    p = Pic(w, h, seed)
    r = np.random.default_rng(seed)
    p.shade(fx + 5, fy + 2, 21, 7, 80)
    mound(p, fx, fy + 1, 18, 8, seed)
    hh = int(fy)
    flute = r.uniform(0, 6)
    for i in range(hh):
        t = i / hh
        half = 6.5 + 7.5 * max(0, 1 - t * 4.2) ** 1.4 + 6.0 * max(0, (t - 0.8) / 0.2) ** 1.3 + 1.5 * np.sin(i * 0.17 + flute) * np.sin(i * 0.061)
        cx = fx + 1.2 * np.sin(i * 0.07 + flute)
        for k in range(int(round(cx - half)), int(round(cx + half)) + 1):
            s = (k - cx) / half
            lv = 3.3 - s * 1.9 + 0.8 * np.sin(k * 0.62 + flute + 1.6 * np.sin(i * 0.055 + flute)) + 0.5 * np.sin(k * 1.4 + i * 0.05) - (1.0 if s > 0.75 else 0)
            q = i + int(k * 0.35 + 1.5 * np.sin(k * 0.5))
            if q % 23 in (0, 9) and np.sin(q * 1.7 + k * 0.28) > -0.2:
                lv -= 1.4
            elif q % 23 in (22, 8) and np.sin(q * 1.7 + k * 0.28) > -0.2:
                lv += 0.7
            lv += r.normal(0, 0.3)
            p.dot(k, fy - i, DRIP[int(np.clip(round(lv), 0, 6))])
    return p


def shroom(p, x, y, h, rw, cap, spots=None, seed=0):
    """버섯 하나: 밝은 대, 종 모양 갓(위·왼 밝음, 밑단 그늘 + 주름 한 줄)"""
    r = np.random.default_rng(seed)
    lean = r.uniform(-0.12, 0.12)
    for i in range(int(h)):
        for k in (-1, 0, 1) if rw > 4 else (0, 1):
            p.dot(round(x + lean * i) + k, y - i, STEM[int(np.clip(3 - k - (i > h - 3) * 1.5, 0, 4))])
    cx, cy = round(x + lean * h), y - int(h)
    rw *= 1.12
    rh = rw * 0.98
    for j in range(int(-rh), 2):
        half = rw * np.sqrt(max(0.05, 1 - (j / rh) ** 2)) if j < 0 else rw - j * 0.8
        for k in range(int(round(-half)), int(round(half)) + 1):
            s = k / max(half, 1)
            lv = 3.7 - s * 1.8 - (j + rh) / rh * 1.7 + 1.0 * (j < -rh * 0.55 and s < 0.3)
            if j == 1 or (s > 0.86 and j > -rh * 0.7):
                lv = 0.4  # 갓 밑단·오른 테를 짙게 — 겹친 갓이 한 덩이로 뭉치지 않게
            p.dot(cx + k, cy + j, cap[int(np.clip(round(lv), 0, 6))])
    if spots is not None:
        for _ in range(max(2, int(rw * 0.7))):
            a, b = r.uniform(-0.65, 0.6), r.uniform(-0.85, -0.2)
            p.dot(cx + a * rw, cy + b * rh, spots)


def mushrooms(w, h, fx, fy, seed, cap, parts, spots=None, k=0.78):
    """k: 칸 높이·폭에 대한 크기 — 들 버섯은 사람 무릎 아래(0.58), 굴의 빛버섯·독버섯은 조금 크게(0.78). 2027-01-01 전에는 1이라 허리까지 왔다."""
    p = Pic(w, h, seed)
    p.shade(fx + 1, fy + 1, min(fx, w - fx) * 0.8 * k, 3.0 * k, 80)
    m = (min(fx, w - fx) - 2) * k
    for i, (dx, hh, rw) in enumerate(parts):
        shroom(p, fx + dx * m, fy + (i % 3) - 1, (fy * k - rw * m * 1.12) * hh * 0.9, rw * m, cap, spots, seed + i)
    return p


def roots(w, h, fx, fy, seed, n):
    """바위 틈에서 기어 나온 나무뿌리"""
    p = Pic(w, h, seed)
    p.shade(fx, fy + 1, min(fx, w - fx) * 0.85, 5, 60)
    r = p.r
    for i in range(n):
        t = (i + 0.5) / n * 2 - 1
        a = np.pi / 2 - t * 1.35 + r.normal(0, 0.12)
        p.limb(fx + t * 3, fy - h * 0.18, a, min(fx, w - fx) * r.uniform(0.65, 0.95) * (0.55 + 0.45 * abs(t)), 4.2, 1.0, BARK, 0.1, 1)
    return p


C2 = [(-0.35, 0.72, 0.42), (0.42, 0.5, 0.38), (0.02, 0.98, 0.5)]
M3 = [(0.02, 1.12, 0.36), (-0.62, 0.72, 0.25), (0.6, 0.5, 0.23)]
JOBS = [
    ("stalagmite", "small", lambda *z: stalagmite(*z, 201, [(0.4, 0.5, 0.4), (-0.1, 0.95, 0.6)])),
    ("stalagmite", "tall", lambda *z: stalagmite(*z, 202, [(-0.5, 0.36, 0.42), (0.5, 0.26, 0.4), (0.0, 0.98, 0.95)])),
    ("stalagmite", "cluster", lambda *z: stalagmite(*z, 203, C2)), ("stalagmite", "cluster_b", lambda *z: stalagmite(*z, 204, [(-0.5, 0.5, 0.34), (0.1, 0.95, 0.46), (0.55, 0.66, 0.36)])),
    ("stalagmite", "broken", lambda *z: stalagmite(*z, 205, [(-0.35, 0.8, 0.7)], True)),
    ("stalactite", "small", lambda *z: stalactite(*z, 211, [(0.5, 0.95, 0.5)])), ("stalactite", "large", lambda *z: stalactite(*z, 212, [(0.2, 0.4, 0.25), (0.8, 0.5, 0.25), (0.5, 1.0, 0.55)])),
    ("stalactite", "cluster", lambda *z: stalactite(*z, 213, [(0.12, 0.45, 0.14), (0.32, 0.8, 0.2), (0.55, 0.6, 0.18), (0.74, 0.95, 0.2), (0.9, 0.4, 0.13)])),
    ("stalactite", "cluster_b", lambda *z: stalactite(*z, 214, [(0.15, 0.7, 0.17), (0.4, 0.98, 0.24), (0.66, 0.55, 0.17), (0.86, 0.78, 0.17)])),
    ("stalactite", "dripping", lambda *z: stalactite(*z, 215, [(0.5, 1.0, 0.5), (0.2, 0.45, 0.24)], True)),
    ("column_natural", "a", lambda *z: column(*z, 221)), ("column_natural", "b", lambda *z: column(*z, 222)),
    ("mushroom", "cluster_a", lambda *z: mushrooms(*z, 231, CAP, [(-0.15, 1.1, 0.36), (0.5, 0.62, 0.26), (0.95, 0.4, 0.18), (-0.8, 0.45, 0.2)], None, 0.6)),
    ("mushroom", "cluster_b", lambda *z: mushrooms(*z, 232, CAP, [(0.35, 0.9, 0.34), (-0.35, 0.7, 0.28)], None, 0.6)),
    ("mushroom", "cluster_c", lambda *z: mushrooms(*z, 233, CAP, [(-0.9, 0.5, 0.2), (-0.3, 0.8, 0.26), (0.25, 0.55, 0.2), (0.7, 0.95, 0.28), (1.15, 0.45, 0.18)], None, 0.62)),
    ("mushroom", "big", lambda *z: mushrooms(*z, 234, CAP, [(0.0, 1.0, 0.5), (0.85, 0.42, 0.2), (-0.75, 0.3, 0.16), (1.2, 0.26, 0.14)], None, 0.72)),
    ("mushroom", "pale", lambda *z: mushrooms(*z, 235, PALE, [(0.3, 1.1, 0.32), (-0.45, 0.85, 0.28), (0.9, 0.5, 0.2)], None, 0.6)),
    ("toadstool", "red_a", lambda *z: mushrooms(*z, 241, RED, M3, PALE[5])), ("toadstool", "red_b", lambda *z: mushrooms(*z, 242, RED, [(0.5, 0.7, 0.26), (-0.1, 1.0, 0.42)], PALE[5])),
    ("toadstool", "glow_a", lambda *z: mushrooms(*z, 243, GLOW_G, M3, GLOW_G[6])), ("toadstool", "glow_b", lambda *z: mushrooms(*z, 244, GLOW_G, [(-0.6, 0.7, 0.24), (0.55, 0.9, 0.28), (0.0, 1.0, 0.34)], GLOW_G[6])),
    ("toadstool", "glow_violet", lambda *z: mushrooms(*z, 245, GLOW_V, M3, GLOW_V[6])),
    ("roots", "a", lambda *z: roots(*z, 251, 5)), ("roots", "b", lambda *z: roots(*z, 252, 6)), ("roots", "c", lambda *z: roots(*z, 253, 6)), ("roots", "knot", lambda *z: roots(*z, 254, 8)),
]


def main():
    kit = json.load(open(os.path.join(ROOT, "assets", "dungeon_kit", "kit.json"), encoding="utf-8"))["assets"]
    dst = os.path.join(OUT, "nature.webp")
    im = Image.open(dst).convert("RGBA")
    shown = []
    for aid, v, fn in JOBS:
        x, y, w, h, ox, oy = (int(q) for q in kit[aid]["variants"][v]["frames"][0])
        pic = fn(w // 2, h // 2, ox / 2, oy / 2).image().resize((w // 2 * 2, h // 2 * 2), Image.NEAREST)
        im.paste((0, 0, 0, 0), (x, y, x + w, y + h))
        im.paste(pic, (x, y))
        shown.append(pic)
    im.save(dst, lossless=True, quality=100, method=4)
    if "--sheet" in sys.argv:
        bg = Image.new("RGBA", (900, 620), (74, 72, 62, 255))
        x = y = row = 0
        for i in shown:
            if x + i.width > 900:
                x, y, row = 0, y + row + 6, 0
            bg.alpha_composite(i, (x, y))
            x += i.width + 8
            row = max(row, i.height)
        bg.convert("RGB").resize((1800, 1240), Image.NEAREST).save(sys.argv[sys.argv.index("--sheet") + 1])
    print("먹선 동굴 소품 %d점 →" % len(JOBS), dst)


if __name__ == "__main__":
    main()

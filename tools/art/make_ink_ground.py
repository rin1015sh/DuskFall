"""먹선 화풍 땅 식물·바위(2026-12-23 전면 개편 2단계). make_ink_flora.py 다음에 돌린다(같은 flora 시트에 이어 그림). 바위·통나무는 진짜 입체로 그린다(ink_solid.py — 2026-12-27).

1) 키트 시트의 옛 그림을 같은 칸·같은 발 자리에: 가시나무·큰 나무·탄 나무·키 큰 풀·들꽃·부들·갈대·그루터기·통나무(flora), 바위·이끼 바위·잡초(nature)
2) 들풀 무리·경계 풀 술·잔가지·자갈 새 시트: assets/ink_kit/ink_meadow.png + meadow_kit.json (scenes/battle/map_meadow.gd)

python3 tools/art/make_ink_ground.py [--sheet 견본.png]
"""
import json
import os
import sys
import numpy as np
from PIL import Image
import ink_tree as T
from ink_solid import Rock, rocks, trunk
from make_ink_flora import BARK, BARK_GREY, LEAF, OUT, Pic, ROOT, SRC, TRUNK, bare, broadleaf, pal

GREEN = pal("#1d2816", "#2a391d", "#3b4f27", "#526a31", "#6d843d", "#8b9f4e", "#a9b765")
SAGE = pal("#222a1e", "#313d2a", "#455439", "#5d6d49", "#78885a", "#95a26f", "#b2ba89")
STRAW = pal("#30261a", "#4a3a24", "#6a5531", "#8b7340", "#a88f54", "#c4ad6e", "#dcc98e")
REED = pal("#2a2517", "#433a22", "#615531", "#807243", "#9d8e57", "#b9aa70", "#d0c38c")
CAP = pal("#2c1a12", "#4a2d1c", "#6b4427", "#8c5e34", "#a87a47", "#c29a62", "#d8b985")  # make_ink_cave와 같은 버섯 색
PALE = pal("#3a352b", "#5a5342", "#7d745c", "#9f957a", "#bdb396", "#d6cdb0", "#ebe4cb")
WOOD = pal("#3a2618", "#6b4a2e", "#94704a", "#b8946a", "#d2b288")
CHAR = pal("#0e0c0d", "#181516", "#231f20", "#302b2b", "#3f3838", "#514847", "#665b58")
STONE = pal("#24241f", "#38382f", "#504f44", "#69675a", "#838071", "#9d9988", "#b7b29f")
# 바위 전용(2026-12-27): 화면 보정이 밝은 쪽을 크림색으로 뭉개 면이 사라졌다 — 더 어둡고 차갑게, 단계 사이를 넓게
ROCK = pal("#121416", "#1e2122", "#2e3130", "#43453f", "#5a5a50", "#747164", "#928c7a")
MOSS = pal("#2a3519", "#3d4c22", "#4a5a27", "#55662c", "#627233", "#708039", "#7e8c42", "#8b984b")


def blade(p, x, y, a, ln, bend, col, wid=1.6, lv0=0.6):
    """밑동에서 휘며 뻗는 잎 한 장: 밑은 어둡고 끝은 밝다."""
    n = max(3, int(ln * 1.5))
    for i in range(n):
        t = i / (n - 1)
        b = a + bend * t * t
        x += np.sin(b) * ln / n
        y -= np.cos(b) * ln / n
        k = int(np.clip(lv0 + t * 4.6, 0, 6))
        p.dot(round(x), round(y), col[k])
        if wid * (1 - t) > 0.55:
            p.dot(round(x) + 1, round(y), col[max(0, k - 1)])
    return x, y


def tuft(p, cx, y, h, n, col, spread=0.75, foot=3.0, droop=0.5):
    """풀 다발: 뒤에 어두운 잎, 앞에 밝은 잎 — 왼쪽이 밝다."""
    r = p.r
    for x in range(int(-foot), int(foot) + 1):
        p.dot(cx + x, y, col[0])
    for front in (0, 1):
        for i in r.permutation(n):
            t = (i + 0.5) / n * 2 - 1
            blade(p, cx + t * foot, y + front, t * spread + r.normal(0, 0.1), h * (1 - 0.3 * abs(t)) * r.uniform(0.72, 1.05) * (0.85 if front else 1.0),
                  t * droop + r.normal(0, 0.15), col, 1.7 if front else 1.0, (1.1 if front else -0.6) - t * 0.5)


def leafy(p, cx, y, h, n, col, wide=2.6):
    """넓은 잎 들풀(소리쟁이·질경이): 가운데 잎맥이 밝은 타원 잎."""
    r = p.r
    for i in sorted(range(n), key=lambda k: -abs(k - n / 2)):
        t = (i + 0.5) / n * 2 - 1
        a, ln = t * 1.05 + r.normal(0, 0.08), h * (1 - 0.22 * abs(t)) * r.uniform(0.85, 1.08)
        for j in range(int(ln * 1.4)):
            f = j / (ln * 1.4)
            w = wide * np.sin(np.pi * min(1, f * 0.92 + 0.08)) ** 0.8
            x0, y0 = cx + np.sin(a) * j / 1.4, y - np.cos(a) * j / 1.4 + f * f * abs(t) * 4
            for d in np.arange(-w, w + 0.5, 0.7):
                lv = 2 + f * 2.2 + (0.8 if d < 0 else -0.6) + (1 if abs(d) < 0.4 else 0) - (1.4 if abs(d) > w - 0.7 else 0)
                p.dot(round(x0 + d * np.cos(a)), round(y0 + d * np.sin(a)), col[int(np.clip(lv, 0, 6))])


def bloom(p, x, y, c, big=False):
    lo, mid, hi = c
    for ox, oy, k in ((0, 0, hi), (-1, 0, mid), (1, 0, mid), (0, -1, mid), (0, 1, lo)) + (((-1, -1, mid), (1, -1, mid), (1, 1, lo), (-1, 1, lo)) if big else ()):
        p.dot(x + ox, y + oy, k)


WHITE = pal("#a39c84", "#ded8c0", "#d8a838")
YELL = pal("#99702a", "#d8ac44", "#f0d47c")
VIOL = pal("#514578", "#8272ac", "#b5a6d6")
ROSE = pal("#7c3a44", "#b8606a", "#dc9a96")
RED = pal("#6e2119", "#b23c28", "#dd7148")


def sprout(p, x, y, n, col, r, ln=(3, 6)):
    """꽃 밑동의 잎 몇 장: 낮게 벌어진다. 세 단만(밑 그늘·몸·끝)."""
    for i in range(n):
        u = (i + 0.5) / n * 2 - 1 + r.normal(0, 0.15)
        k = int(r.integers(*ln))
        for j in range(k):
            p.dot(round(x + u * (0.6 + j * 0.75)), round(y - j * (0.95 - 0.35 * abs(u))), col[1 if j == 0 else 3 if j < k - 1 else 4])


def posy(p, x, y, h, kind, cols, r, green=SAGE, rich=False):
    """꽃 한 포기. kind: round(들꽃) · spike(이삭꽃) · umbel(우산꽃) · bud(덜 핀 것)"""
    sprout(p, x, y, int(r.integers(3, 6)), green, r)
    lean = r.uniform(-0.22, 0.22)
    for j in range(int(h)):
        p.dot(round(x + lean * j), round(y - j), green[2 if j < h * 0.5 else 3])
    tx, ty = round(x + lean * h), round(y - h)
    lo, mid, hi = cols
    if kind == "spike":
        n = int(np.clip(h * 0.45, 3, 7))
        for j in range(n):
            for d in (-1, 0, 1):
                if d == 0 or 0 < j < n - 1:
                    p.dot(tx + d, ty + j, hi if d < 0 and j < n - 2 else mid if d <= 0 else lo)
    elif kind == "umbel":
        w = 2 if h < 9 else 3
        for d in range(-w, w + 1):
            p.dot(tx + d, ty + (abs(d) == w), mid)
            if abs(d) < w:
                p.dot(tx + d, ty - 1, mid if cols is WHITE else hi)
            if abs(d) < w and d % 2:
                p.dot(tx + d, ty + 1, lo)
    elif kind == "bud":
        p.dot(tx, ty, mid), p.dot(tx, ty + 1, lo)
    else:
        bloom(p, tx, ty, cols, rich or h > 6)
        if rich and h > 6:  # 정원 꽃: 꽃잎 하나씩 더 — 둥근 다섯 도트 꽃
            for ox, oy, k in ((-2, 0, mid), (2, 0, lo), (0, -2, mid), (0, 2, lo)):
                p.dot(tx + ox, ty + oy, k)


def drift(w, h, fx, fy, seed, kind, cols, n, wide, tall, green=SAGE, rich=False):
    """꽃 무리: 크고 작은 포기가 고르지 않게 모인다. 키는 가운데가 크고 가장자리로 낮아지며, 셋에 하나는 덜 핀 것."""
    p = Pic(w, h, seed)
    r = p.r
    pts = []
    for i in range(n):
        for _ in range(30):  # 꽃머리가 한 덩이로 뭉치지 않게 서로 4도트 넘게
            u, v = r.normal(0, 0.5), r.uniform(-1, 1)
            q = (fx + np.clip(u, -1, 1) * wide, fy + v * min(3.0, wide * 0.3), tall * (1 - 0.45 * min(1, abs(u))) * r.uniform(0.6, 1.0))
            if all(abs(q[0] - o[0]) > 4 or abs((q[1] - q[2]) - (o[1] - o[2])) > 4 for o in pts):
                break
        pts.append(q)
    for i, (x, y, t) in enumerate(sorted(pts, key=lambda q: q[1])):
        small = n > 2 and i % (4 if rich else 3) == 1
        posy(p, x, y, max(3, t * (0.6 if small else 1)), "bud" if small and kind == "round" else kind, cols[i % len(cols)], r, green, rich)
    return p


def flowers(w, h, fx, fy, seed, cols, green=GREEN):
    return drift(w, h, fx, fy, seed, "round", cols, 11, min(fx, w - fx) - 5, fy - 4, green, True)


def grass(w, h, fx, fy, seed, col, n=3, seeds=False):
    p = Pic(w, h, seed)
    r = p.r
    p.shade(fx, fy, w * 0.33, 3, 80)
    for i in range(n):
        u = (i + 0.5) / n * 2 - 1
        x, y = fx + u * w * 0.24 + r.normal(0, 1), fy + r.uniform(-2, 2)
        hh = (fy - 3) * r.uniform(0.72, 0.95)
        if seeds:
            for _ in range(3):
                x1, y1 = blade(p, x, y, r.normal(0, 0.28), hh, r.normal(0, 0.25), STRAW, 0.5, 1.5)
                for j in range(4):
                    p.dot(x1 + j % 2, y1 + j, STRAW[6 - j // 2])
        tuft(p, x, y, hh * (0.72 if seeds else 0.92), 10, col, 0.62, 3.6)
    return p


def reeds(w, h, fx, fy, seed, n, heads=False, lie=False):
    """갈대: 곧은 줄기 다발 + 휘는 긴 잎, heads = 부들 이삭."""
    p = Pic(w, h, seed)
    r = p.r
    half = min(fx, w - fx) - 5
    p.shade(fx, fy, half, 4, 80)
    for i in range(n):
        x, y = fx + r.uniform(-1, 1) * half * 0.8, fy + r.uniform(-3, 3)
        ln = (fy - 4) * r.uniform(0.62, 0.97)
        a = r.normal(0, 0.07) if not lie else r.choice((-1.3, 1.25)) + r.normal(0, 0.15)
        ln = ln if not lie else half * 0.9
        x1, y1 = blade(p, x, y, a, ln, r.normal(0, 0.12), REED if r.random() < 0.7 else GREEN, 1.8, 0.8)
        for _ in range(2):
            f = r.uniform(0.15, 0.6)
            blade(p, x + (x1 - x) * f, y + (y1 - y) * f, r.choice((-1, 1)) * r.uniform(0.3, 0.7), ln * 0.36, r.choice((-1, 1)) * 0.6, GREEN if heads else REED, 1.0, 1.4)
        if heads and i % 3 != 2:
            for j in range(9):
                for d in (0, 1, 2):
                    p.dot(x1 - 1 + d, y1 + j, BARK[(5, 4, 2)[d]] if 0 < j < 8 else BARK[2])
        elif not lie:
            for j in range(6):
                p.dot(x1 + (j % 2) * np.sign(a), y1 + j, REED[6 - j // 3])
    for i in range(4):
        tuft(p, fx + (i - 1.5) * half * 0.45, fy + 2, 8, 5, GREEN, 0.8, 2)
    return p


def stump(w, h, fx, fy, seed, bark=TRUNK, moss=False, axe=False):
    p = Pic(w, h, seed)
    r = p.r
    p.shade(fx + 3, fy + 2, 17, 6, 80)
    p.roots(fx, fy + 1, 13, bark)
    rx, ry, top = 9.5, 4.8, fy - 11
    for x in np.arange(-rx, rx + 0.6, 0.5):  # 옆면: 세로 껍질
        u = x / rx
        e = ry * np.sqrt(max(0, 1 - u * u))
        for y in np.arange(top, fy + e, 0.5):
            lv = 3.2 - u * 2.0 + 1.1 * np.sin(x * 2.2 + np.sin(y * 0.4)) - (1 if y > fy + e - 2 else 0)
            p.dot(round(fx + x + u * max(0, y - fy + 4) * 0.3), round(y), bark[int(np.clip(lv, 0, 6))])
    cut = WOOD if bark is not CHAR else CHAR[1:6]
    for y in np.arange(-ry, ry + 0.5, 0.5):  # 벤 자리: 나이테
        for x in np.arange(-rx, rx + 0.5, 0.5):
            d = np.hypot(x / rx, y / ry)
            if d <= 1:
                k = 1 if d > 0.86 else (3 if int(d * 7 + 0.4) % 2 else 4) - (1 if x > 3 else 0)
                p.dot(round(fx + x), round(top + y), cut[k])
    if moss:
        side = (p.a > 200) & (np.hypot((np.arange(w) - fx) / rx, (np.arange(h)[:, None] - top) / ry) > 0.72)
        T.moss_cap(p, LEAF["green"], 0.42, seed, side)
    if axe:
        p.limb(fx + 1, top - 1, -0.95, 17, 2, 2, BARK, 0.0)
        for y in range(5):
            for x in range(6):
                p.dot(fx - 3 + x, top - 4 + y, STONE[5 if y < 2 else 3 if x > 1 else 6])
    return p


def log(w, h, fx, fy, seed, bark=TRUNK, moss=False, hollow=False):
    p = Pic(w, h, seed)
    cut = WOOD if bark is not CHAR else CHAR[1:6]
    ln = min(fx, w - fx) * 1.72
    trunk(p, fx - 2, fy - 1, ln, 7.6, 0.52, seed, bark, cut, 0.62 if moss else 0.0, LEAF["green"], hollow)
    if bark is not CHAR:
        for i, t in enumerate((-0.8, -0.15, 0.5)):  # 통나무 앞에 돋은 풀(벤 자리는 가리지 않는다)
            tuft(p, fx - 2 + t * ln * 0.45, fy + 5 + t * 8, 5, 4, GREEN, 0.8, 1.4)
    return p


def stone(p, cx, by, rx, rz, seed, moss=0.0, tone=0.0, planes=11):
    """작은 돌 하나(들풀 무리 시트) — 입체는 ink_solid"""
    rocks(p, cx, by - 1, [Rock((0, 0), rx, rz * 2.1, seed, planes)], ROCK, seed, moss, MOSS)


def rock(w, h, fx, fy, seed, parts, moss=0.0, grassy=True):
    """바위 무리: parts = [(dx, 반지름, 높이), ...] 첫째가 큰 바위(뒤), 나머지는 그 앞에 기댄다."""
    p = Pic(w, h, seed)
    r = p.r
    rmax = min(fx, w - fx) - 4
    tall = max(rz for _, _, rz in parts)
    flat = tall < 0.6  # 납작 바위: 앞뒤로도 얇게
    room = (fy - 2 - (rmax * 0.30 if flat else 0)) / 0.80  # 발 자리 위로 쓸 수 있는 높이
    list_ = []
    for i, (dx, rr, rz) in enumerate(parts):
        rad = rr * rmax
        hh = min(rz / tall * room * 0.86, rad * (0.8 if flat else 2.3))
        list_.append(Rock((dx * rmax, (0.0 if i == 0 and len(parts) > 1 else 0.42) * rmax * 0.55 - rmax * 0.12), rad, hh, seed * 7 + i, 5 + int(rr * 5), 0.5 if flat else 0.8))
    if rmax > 14:  # 떨어져 나온 부스러기
        for i in range(3):
            a = r.uniform(0.15, 2.9)
            list_.append(Rock((np.cos(a) * rmax * 0.95, np.sin(a) * rmax * 0.55), rmax * r.uniform(0.07, 0.13), rmax * 0.16, seed * 31 + i, 3))
    rocks(p, fx, fy, list_, ROCK, seed, moss, MOSS)
    if grassy:
        for i in range(3 if rmax > 14 else 2):
            t = (i + 0.5) / 3 * 2 - 1 + r.normal(0, 0.12)
            tuft(p, fx + t * rmax * 0.8, fy + rmax * 0.30 * (1.1 - abs(t)) + 1, 4 + rmax * 0.09, 5, GREEN, 0.7, 1.5)
    return p


BRICK = pal("#1a110f", "#2c1b16", "#43281f", "#5a382b", "#70493a", "#875e4b", "#a07862")


def rubble(w, h, fx, fy, seed, n, brick=False, scatter=False):
    """무너진 돌 무더기: 바닥에 넓게 깔고 가운데로 쌓는다. 돌마다 면이 서고 서로 그늘을 드리운다."""
    p = Pic(w, h, seed)
    r = p.r
    rx = min(fx, w - fx) - 4
    ry = min(rx * 0.55, (h - fy) / 0.70 - 2)
    out = []
    if scatter:
        for i in range(n):
            a, d = i * 2.4 + r.normal(0, 0.2), np.sqrt((i + 0.6) / n)
            s = rx * r.uniform(0.11, 0.20) * (1.25 - d * 0.5)
            out.append(Rock((np.cos(a) * d * rx * 0.92, np.sin(a) * d * ry), s, s * 1.3, seed * 17 + i, 3, 0.8, 0.0, i % 3 == 0))
    else:
        tall = min((fy - 4 - ry * 0.35) / 0.80, rx * 0.75)
        for lay, (k, sp, z) in enumerate(((n, 0.86, 0.0), (n // 2 + 1, 0.50, 0.30), (max(1, n // 5), 0.16, 0.58))):
            for i in range(k):
                a = i * 6.283 / k + r.normal(0, 0.16) + lay
                s = rx * r.uniform(0.20, 0.31) * (0.72 if brick else 1.0)
                out.append(Rock((np.cos(a) * sp * rx * r.uniform(0.86, 1.0), np.sin(a) * sp * ry * r.uniform(0.86, 1.0)), s, min(s * (1.1 if brick else 1.5), tall * (1 - z)), seed * 17 + lay * 40 + i, 4, 0.55 if brick else 0.8, z * tall * 0.8, brick or i % 3 != 1))
        out.append(Rock((0, 0), rx * 0.62, tall * 0.62, seed, 6))  # 속: 틈으로 바닥이 비치지 않게
    rocks(p, fx, fy, out, BRICK if brick else ROCK, seed)
    if not brick:
        for t in (-0.75, 0.55):
            tuft(p, fx + t * rx, fy + ry * 0.62, 4, 4, GREEN, 0.7, 1.2)
    return p


def weeds(w, h, fx, fy, seed, kind):
    p = Pic(w, h, seed)
    r = p.r
    if kind == "fern":
        for i in range(8):
            t = (i + 0.5) / 8 * 2 - 1
            a, x, y = t * 0.8, float(fx), float(fy)
            for j in range(int(fy * 1.5)):
                f = j / (fy * 1.5)
                b = a + t * 1.0 * f * f
                x += np.sin(b) * 0.72
                y -= np.cos(b) * 0.72
                ww = 3.4 * np.sin(np.pi * min(1, f * 0.85 + 0.12))
                p.dot(round(x), round(y), GREEN[min(5, 2 + int(f * 3))])
                if j % 2 == 0:
                    for d in range(1, int(ww) + 1):
                        p.dot(round(x - np.cos(b) * d), round(y - np.sin(b) * d), GREEN[min(6, 3 + int(f * 3))])
                        p.dot(round(x + np.cos(b) * d), round(y + np.sin(b) * d), GREEN[max(0, 1 + int(f * 3))])
    elif kind == "dead":
        for s in (-0.8, -0.35, 0.05, 0.45, 0.9):
            p.limb(fx, fy, -np.pi / 2 + s, fy * 0.55, 2.4, 1.2, BARK_GREY, 0.05, 1)
    elif kind == "bramble":
        for i in range(7):
            s = (i - 3) / 3
            p.limb(fx + s * 9, fy + 1, -np.pi / 2 + s * 0.9, fy * 0.8, 2, 1.1, BARK, 0.1)
        for _ in range(34):
            p.leaf(fx + r.normal(0, w * 0.17), fy - abs(r.normal(0, fy * 0.35)), int(r.integers(2, 6)), LEAF["deep"])
    elif kind == "sprouts":
        for i in range(5):
            leafy(p, fx + (i - 2) * w * 0.15, fy + (i % 2) * 3, 6, 4, GREEN, 1.5)
    else:
        tuft(p, fx, fy, fy * 0.85, 12, STRAW if kind == "dry" else GREEN, 0.8, 3.5)
    return p


def giant(w, h, fx, fy, seed, hollow=False, lean=0.0, kind="oak"):
    p = broadleaf(w, h, fx, fy, seed, "deep", 0.46, 17.0, lean, None, kind, TRUNK, True, 6.2)
    if hollow:
        for y in np.arange(-9, 9.5, 0.5):
            for x in np.arange(-5, 5.5, 0.5):
                d = (x / 5) ** 2 + (y / 9) ** 2
                if d <= 1:
                    p.dot(fx + x, fy - 8 + y, BARK[0] if d < 0.72 else BARK[1 if x > 0 else 4])
    return p


def thorn(w, h, fx, fy, seed, leaf=None, vines=False, bark=BARK_GREY, tw=7.0):
    p = bare(w, h, fx, fy, seed, bark, tw)
    r = p.r
    ys, xs = np.nonzero((p.a > 200) & (np.arange(h)[:, None] < fy * 0.62))
    if leaf and len(ys):  # 가지 끝마다 솔잎 뭉치
        tips = [(xs[i], ys[i]) for i in np.argsort(ys + 14 * np.sin(xs * 0.7))[:: max(1, len(ys) // 40)]]
        got = []
        for x, y in tips:
            if all(np.hypot(x - a, (y - b) * 1.4) > 13 for a, b in got) and 12 < x < w - 12 and y > 8:
                got.append((x, y))
        T.foliage(p, [(x, y, i % 3, 12, 6.5) for i, (x, y) in enumerate(got[:9])], LEAF[leaf], 4.0, True)
    if vines and len(ys):
        for i in r.integers(0, len(ys), 11):
            T.vine(p, xs[i], int(ys[i]), int(ys[i]) + int(r.integers(12, 30)), LEAF["pine"], BARK, 1.0, 1.5)
    return p


R1, R2, R3 = [(0, 0.8, 0.7)], [(0.35, 0.5, 0.42), (-0.15, 0.68, 0.72)], [(0.1, 0.66, 0.85), (0.62, 0.34, 0.3), (-0.6, 0.38, 0.32)]
SLAB = [(0.0, 0.92, 0.42), (0.55, 0.4, 0.24)]
KIT = {
    "flora": [
        ("tree_giant", "a", lambda *z: giant(*z, 61)), ("tree_giant", "b", lambda *z: giant(*z, 62, kind="umbrella")), ("tree_giant", "hollow", lambda *z: giant(*z, 68, True, kind="round")),
        ("tree_thorn", "a", lambda *z: thorn(*z, 63)), ("tree_thorn", "b", lambda *z: thorn(*z, 64)), ("tree_thorn", "c", lambda *z: thorn(*z, 65)),
        ("tree_thorn", "vined", lambda *z: thorn(*z, 63, None, True)), ("tree_thorn", "vined_b", lambda *z: thorn(*z, 64, None, True)),
        ("tree_thorn", "leafy", lambda *z: thorn(*z, 66, "pine")), ("tree_burning", "charred", lambda *z: thorn(*z, 67, None, False, CHAR, 8.0)),
        ("grass_tall", "a", lambda *z: grass(*z, 71, GREEN)), ("grass_tall", "b", lambda *z: grass(*z, 72, GREEN, 3, True)), ("grass_tall", "c", lambda *z: grass(*z, 73, SAGE)),
        ("grass_tall", "dry", lambda *z: grass(*z, 74, STRAW)), ("grass_tall", "wide", lambda *z: grass(*z, 75, GREEN, 5, True)),
        ("flowers", "white", lambda *z: flowers(*z, 81, [WHITE])), ("flowers", "violet", lambda *z: flowers(*z, 82, [VIOL])), ("flowers", "yellow", lambda *z: flowers(*z, 83, [YELL])),
        ("flowers", "red", lambda *z: flowers(*z, 84, [RED])), ("flowers", "mixed_a", lambda *z: flowers(*z, 85, [WHITE, VIOL, YELL])), ("flowers", "mixed_b", lambda *z: flowers(*z, 86, [ROSE, WHITE, YELL])),
        ("cattail", "a", lambda *z: reeds(*z, 91, 9, True)), ("cattail", "b", lambda *z: reeds(*z, 92, 8, True)), ("cattail", "c", lambda *z: reeds(*z, 93, 7, True)),
        ("reed_thorn", "a", lambda *z: reeds(*z, 94, 22)), ("reed_thorn", "b", lambda *z: reeds(*z, 95, 20)), ("reed_thorn", "c", lambda *z: reeds(*z, 96, 21)),
        ("reed_thorn", "dense", lambda *z: reeds(*z, 97, 38)), ("reed_thorn", "sparse", lambda *z: reeds(*z, 98, 11)), ("reed_thorn", "trampled", lambda *z: reeds(*z, 99, 18, False, True)),
        ("stump", "a", lambda *z: stump(*z, 101)), ("stump", "axe", lambda *z: stump(*z, 102, axe=True)), ("stump", "mossy", lambda *z: stump(*z, 103, moss=True)), ("stump", "burnt", lambda *z: stump(*z, 104, CHAR)),
        ("log", "a", lambda *z: log(*z, 105)), ("log", "mossy", lambda *z: log(*z, 106, moss=True)), ("log", "hollow", lambda *z: log(*z, 107, moss=True, hollow=True)), ("log", "burnt", lambda *z: log(*z, 108, CHAR)),
    ],
    "nature": [
        ("rock", "small_a", lambda *z: rock(*z, 111, R1)), ("rock", "small_b", lambda *z: rock(*z, 112, R1)), ("rock", "medium_a", lambda *z: rock(*z, 113, R2)), ("rock", "medium_b", lambda *z: rock(*z, 114, R2)),
        ("rock", "large_a", lambda *z: rock(*z, 115, R3)), ("rock", "large_b", lambda *z: rock(*z, 116, R3)), ("rock", "slab_a", lambda *z: rock(*z, 117, SLAB)), ("rock", "slab_b", lambda *z: rock(*z, 118, SLAB)),
        ("rock", "mossy", lambda *z: rock(*z, 119, R3, 0.5)), ("boulder_mossy", "a", lambda *z: rock(*z, 120, [(0.0, 0.7, 1.0), (0.6, 0.38, 0.42), (-0.58, 0.42, 0.4)], 0.5)),
        ("boulder_mossy", "b", lambda *z: rock(*z, 121, [(0.05, 0.72, 0.95), (-0.6, 0.38, 0.36), (0.55, 0.42, 0.46)], 0.5)),
        ("rubble", "small", lambda *z: rubble(*z, 141, 7)), ("rubble", "small_b", lambda *z: rubble(*z, 142, 7)), ("rubble", "large", lambda *z: rubble(*z, 143, 11)), ("rubble", "large_b", lambda *z: rubble(*z, 144, 11)),
        ("rubble", "scatter", lambda *z: rubble(*z, 145, 9, False, True)), ("rubble", "brick", lambda *z: rubble(*z, 146, 9, True)), ("rubble", "brick_large", lambda *z: rubble(*z, 147, 13, True)),
        ("weeds", "tuft_a", lambda *z: weeds(*z, 131, "tuft")), ("weeds", "tuft_b", lambda *z: weeds(*z, 132, "tuft")), ("weeds", "tuft_dry", lambda *z: weeds(*z, 133, "dry")),
        ("weeds", "fern", lambda *z: weeds(*z, 134, "fern")), ("weeds", "dead_bush", lambda *z: weeds(*z, 135, "dead")), ("weeds", "bramble", lambda *z: weeds(*z, 136, "bramble")), ("weeds", "sprouts", lambda *z: weeds(*z, 137, "sprouts")),
    ],
}


# ── 들풀 무리 시트 ─────────────────────────────
def m_tuft(col, h, n, s, spread=0.7, droop=0.5):
    p = Pic(h * 3, h + 8, s)
    tuft(p, h * 1.5, h + 4, h, n, col, spread, 3.6, droop)
    return p, h * 1.5, h + 4


def m_seed(col, h, s):
    p = grass(30, h + 6, 15, h + 3, s, col, 1, True)
    p.a[(p.a > 0) & (p.a < 255)] = 0
    return p, 15, h + 3


def m_leafy(col, h, n, s, wide=2.4):
    p = Pic(h * 3, h + 8, s)
    leafy(p, h * 1.5, h + 3, h, n, col, wide)
    return p, h * 1.5, h + 3


def m_fern(h, s):
    p = weeds(h * 3, h + 6, h * 1.5, h + 2, s, "fern")
    return p, h * 1.5, h + 2


def m_flower(cols, h, n, s, low=False, green=SAGE):
    p = Pic(34, h + 10, s)
    r = p.r
    tuft(p, 17, h + 5, 5 if low else h * 0.55, 9, green, 0.9, 6 if low else 4)
    for i in range(n):
        u = (i + 0.5) / n * 2 - 1
        x, y = blade(p, 17 + u * (8 if low else 4), h + 4, u * 0.3, (4 if low else h) * r.uniform(0.75, 1.0), u * 0.15, green, 0.6)
        if low:
            bloom(p, round(x), round(y), cols, True)
        elif cols is VIOL or cols is ROSE:  # 이삭꽃
            for j in range(6):
                for d in (-1, 0, 1):
                    if 0 < j < 5 or d == 0:
                        p.dot(round(x) + d, round(y) + j, cols[2 if d < 0 or j == 0 else 1 if d == 0 else 0])
        else:  # 우산꽃
            for d in range(-3, 4):
                p.dot(round(x) + d, round(y) + (abs(d) > 1), cols[1])
                if abs(d) < 3:
                    p.dot(round(x) + d, round(y) - 1 + (abs(d) > 1), WHITE[1] if cols is WHITE else cols[2])
                if d % 2:
                    p.dot(round(x) + d, round(y) + 1 + (abs(d) > 1), cols[0])
    return p, 17, h + 5


# 무리 모양 [포기 수, 반폭, 키 배율]. 들꽃은 성글게, 정원 꽃(손으로 놓은 flowers)은 빽빽하게
WILD = ((2, 3, 1.0), (4, 7, 0.9), (7, 12, 1.0), (10, 21, 0.8), (5, 9, 1.15), (6, 17, 0.9))
BED = ((6, 7, 1.0), (9, 11, 1.1), (13, 17, 0.9), (16, 23, 0.85), (10, 14, 1.2), (8, 18, 1.0))


def m_vary(name, kind, cols, tall, green, s, rich=False):
    out = {}
    for i, (n, wide, t) in enumerate(BED if rich else WILD):
        p = drift(wide * 2 + 16, tall + 14, wide + 8, tall + 8, s + i, kind, cols, n, wide, tall * t, green, rich)
        out["%s_%d" % (name, i)] = (p, wide + 8, tall + 8)
    return out


# 버섯 무리 [(자리 x, y), 키, 갓 반지름] — 사람 발목~무릎(도트 4~11). 홑것·어미와 새끼·흩어진 것·촘촘한 것
MUSH = [[(0, 0, 7, 4)], [(-2, 0, 10, 5), (6, 1, 4, 2.5)], [(-8, 0, 5, 3), (-1, -2, 8, 4), (5, 2, 4, 2.2), (11, -1, 6, 3)], [(-4, 1, 4, 2.4), (0, -1, 6, 3), (4, 1, 3, 2), (-9, -1, 3, 2), (9, 0, 5, 2.6)], [(-3, 0, 7, 3.5), (4, 1, 6, 3.5)], [(0, 0, 4, 3), (-7, 1, 3, 2), (7, -2, 3, 2.2)]]


def m_mush(cap, parts, s):
    from make_ink_cave import shroom
    p = Pic(38, 26, s)
    for i, (x, y, h, rw) in enumerate(sorted(parts, key=lambda q: q[1])):
        shroom(p, 18 + x, 20 + y, h, rw, cap, None, s + i)
    return p, 18, 20


def m_edge(col, w, h, s):
    """땅 경계 풀 술: 낮고 넓게 — 아래로 늘어진 잎이 흙을 덮는다."""
    p = Pic(w + 10, h + 9, s)
    for i in range(max(2, w // 6)):
        tuft(p, 5 + (i + 0.5) * w / max(2, w // 6) + p.r.normal(0, 1), h + 3 + p.r.uniform(-1.5, 1.5), h * p.r.uniform(0.7, 1.05), 6, col, 0.95, 2.4, 0.8)
    return p, (w + 10) / 2, h + 3


def m_stones(s, parts):
    p = Pic(44, 22, s)
    for i, (x, rr) in enumerate(parts):
        stone(p, 22 + x, 15 + i, rr, rr * 0.66, s * 9 + i, 0.25 if i % 2 else 0.0, 0.0, 8)
    tuft(p, 22 + parts[0][0] - parts[0][1], 16, 5, 5, GREEN, 0.8, 1.4)
    return p, 22, 15


def m_twig(s):
    p = Pic(26, 14, s)
    p.limb(4, 9, -0.12, 15, 1.8, 1.0, BARK_GREY, 0.06, 1)
    return p, 13, 9


def meadow():
    a = {"clump": {}, "bloom": {}, "stones": {}, "flowers": {}, "mushroom": {}}
    c, b, s = a["clump"], a["bloom"], a["stones"]
    c["fan_a"], c["fan_b"] = m_tuft(GREEN, 13, 13, 1), m_tuft(SAGE, 11, 11, 2)
    c["arch_a"], c["arch_b"], c["arch_dry"] = m_tuft(GREEN, 14, 13, 3, 0.8, 1.2), m_tuft(SAGE, 12, 11, 4, 0.8, 1.2), m_tuft(STRAW, 12, 12, 5, 0.8, 1.2)
    c["seed_a"], c["seed_b"] = m_seed(GREEN, 21, 6), m_seed(STRAW, 19, 7)
    c["tall_a"], c["tall_dry"] = m_tuft(GREEN, 18, 15, 8, 0.5), m_tuft(STRAW, 17, 14, 9, 0.5)
    c["fern_a"], c["fern_b"] = m_fern(14, 10), m_fern(11, 11)
    c["dock_a"], c["dock_b"] = m_leafy(GREEN, 12, 8, 12), m_leafy(SAGE, 9, 6, 13, 2.0)
    c["low_a"], c["low_b"], c["low_dry"] = m_edge(GREEN, 12, 7, 14), m_edge(SAGE, 12, 6, 15), m_edge(STRAW, 12, 6, 16)
    for k, col in (("g", GREEN), ("s", SAGE), ("d", STRAW)):
        for i, (w, h) in enumerate(((20, 6), (14, 7), (26, 6))):
            c["edge_%s%d" % (k, i)] = m_edge(col, w, h, 20 + i * 5 + ord(k))
    c["twig_a"], c["twig_b"] = m_twig(41), m_twig(42)
    b["spike_violet"], b["spike_rose"] = m_flower(VIOL, 18, 5, 51), m_flower(ROSE, 16, 4, 52)
    b["umbel_white"], b["umbel_gold"] = m_flower(WHITE, 17, 5, 53), m_flower(YELL, 15, 5, 54)
    b["daisy_white"], b["daisy_gold"] = m_flower(WHITE, 8, 6, 55, True, GREEN), m_flower(YELL, 8, 5, 56, True, GREEN)
    # 같은 그림이 되풀이되지 않게(2027-01-01 N2): 이름마다 크기와 퍼짐이 다른 무리 여섯을 더한다. 고르는 쪽은 map_meadow._vary
    for k, (name, kind, col, tall, green) in enumerate((("spike_violet", "spike", VIOL, 15, SAGE), ("spike_rose", "spike", ROSE, 14, SAGE), ("umbel_white", "umbel", WHITE, 14, SAGE),
            ("umbel_gold", "umbel", YELL, 13, SAGE), ("daisy_white", "round", WHITE, 7, GREEN), ("daisy_gold", "round", YELL, 7, GREEN))):
        b.update(m_vary(name, kind, [col], tall, green, 300 + k * 10))
    f = a["flowers"] = {}
    for k, (name, cols) in enumerate((("white", [WHITE]), ("violet", [VIOL]), ("yellow", [YELL]), ("red", [RED]), ("mixed_a", [WHITE, VIOL, YELL]), ("mixed_b", [YELL, WHITE, ROSE]))):
        f.update(m_vary(name, "round", cols, 11, GREEN, 400 + k * 10, True))
    m = a["mushroom"] = {}
    for k, (name, cap) in enumerate((("brown", CAP), ("pale", PALE))):
        for i, parts in enumerate(MUSH):
            m["%s_%d" % (name, i)] = m_mush(cap, parts, 500 + k * 20 + i)
    s["a"], s["b"] = m_stones(61, [(3, 8), (-9, 4), (11, 3)]), m_stones(62, [(-4, 6), (6, 5)])
    s["c"], s["d"] = m_stones(63, [(-6, 7), (6, 8), (-14, 3), (0, 3)]), m_stones(64, [(0, 5), (7, 3)])
    W, x, y, rowh = 512, 2, 2, 0
    sheet = np.zeros((2048, W, 4), np.uint8)
    kit = {"px_per_tile": 64, "depth_k": 0.72, "assets": {}}
    for aid, vs in a.items():
        out = {}
        for v, (p, fx, fy) in vs.items():
            im = np.dstack([p.c, p.a])
            ys, xs = np.nonzero(p.a)
            y0, y1, x0, x1 = ys.min(), ys.max() + 1, xs.min(), xs.max() + 1
            im = np.repeat(np.repeat(im[y0:y1, x0:x1], 2, 0), 2, 1)
            h, w = im.shape[:2]
            if x + w + 2 > W:
                x, y, rowh = 2, y + rowh + 2, 0
            sheet[y:y + h, x:x + w] = im
            out[v] = {"frames": [[x, y, w, h, float(2 * (fx - x0)), float(2 * (fy - y0))]]}
            x, rowh = x + w + 2, max(rowh, h)
        kit["assets"][aid] = {"sheet": "meadow", "layer": "stand", "cat": "decor", "tags": ["decor", "pixel"], "variants": out}
    hh = y + rowh + 2
    im = Image.fromarray(sheet[:hh], "RGBA")
    im.save(os.path.join(OUT, "ink_meadow.png"))
    kit["sheets"] = {"meadow": {"path": "res://assets/ink_kit/ink_meadow.png", "size": [W, hh]}}
    json.dump(kit, open(os.path.join(OUT, "meadow_kit.json"), "w"), ensure_ascii=False, indent=1)
    return im


def main():
    kit = json.load(open(os.path.join(ROOT, "assets", "dungeon_kit", "kit.json"), encoding="utf-8"))["assets"]
    shown = []
    for sheet, jobs in KIT.items():
        dst = os.path.join(OUT, sheet + ".webp")
        im = Image.open(dst if sheet == "flora" else os.path.join(SRC, sheet + ".webp")).convert("RGBA")
        for aid, v, fn in jobs:
            x, y, w, h, ox, oy = kit[aid]["variants"][v]["frames"][0]
            pic = fn(w // 2, h // 2, ox / 2, oy / 2).image().resize((w // 2 * 2, h // 2 * 2), Image.NEAREST)
            im.paste((0, 0, 0, 0), (x, y, x + w, y + h))
            im.paste(pic, (x, y))
        im.save(dst, lossless=True, quality=100, method=4)
        shown.append(im)
    shown.append(meadow())
    if "--sheet" in sys.argv:
        shown[2] = shown[2].resize((shown[2].width * 2, shown[2].height * 2), Image.NEAREST)
        bg = Image.new("RGBA", (max(i.width for i in shown), sum(i.height for i in shown)), (88, 98, 58, 255))
        y = 0
        for i in shown:
            bg.alpha_composite(i, (0, y))
            y += i.height
        bg.convert("RGB").save(sys.argv[sys.argv.index("--sheet") + 1])
    print("먹선 땅 식물·바위 →", OUT)


if __name__ == "__main__":
    main()

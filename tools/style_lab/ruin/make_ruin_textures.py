"""유적 실험실 도트 재질 — 1유닛 = 32도트, 색 덩이를 깨끗하게(홀로 선 1도트 지움), 재질마다 3~5색 계단.

python3 tools/style_lab/ruin/make_ruin_textures.py  → tools/style_lab/ruin/tex/*.png
python3 tools/style_lab/ruin/make_ruin_textures.py --out assets/ruin_tex  → 게임 유적 지형(scenes/battle/terrain_ruin.gd)
색은 자연색 바탕(회록 돌·올리브 풀·황토 마른 풀·청록 담쟁이·붉은 잎). 장면 색 맞춤은 화면 끝 팔레트가 한다.
"""
import os
import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.abspath(__file__))
import sys
OUT = os.path.join(ROOT, "tex")
if "--out" in sys.argv:
    OUT = os.path.abspath(sys.argv[sys.argv.index("--out") + 1])
    os.makedirs(OUT, exist_ok=True)
# 게임 바닥 재질은 4배 크게(256도트 = 8칸 — 넓은 맵에서 2칸마다 되풀이 무늬가 칸 격자로 읽혔다, 2026-12-19). 실험실은 64 그대로.
BIG = 256 if "--out" in sys.argv else 64
# 게임 재질은 틈·테를 가장 어두운 색(검은 선) 대신 한 단계 어둡게(2026-12-20 사용자: 선 빼기 — 바닥 검은 선이 더러워 보임). 실험실은 그대로.
SOFT = "--out" in sys.argv
K = BIG // 64


def hx(c):
    c = c.lstrip("#")
    return np.array([int(c[i:i + 2], 16) for i in (0, 2, 4)], dtype=np.float32)


def ramp(*cs):
    return np.stack([hx(c) for c in cs])


# 색 계단(어두움 → 밝음)
STONE = ramp("#2c3330", "#4a524c", "#6b746a", "#8e9686", "#b3b8a6", "#d2d4c2")
COBBLE = ramp("#323a40", "#4e5860", "#6d7880", "#8f98a0", "#b4bcc0")
ROCK = ramp("#1c1f22", "#2e3236", "#43474a", "#5d6060", "#7a7c78", "#999a92")
GRASS = ramp("#26331e", "#3a4a26", "#52632f", "#6d7d3a", "#8a9648")
DRY = ramp("#5a5226", "#857630", "#b09a3c", "#cfb64e", "#e2cd6e")
MOSS = ramp("#1f2e1c", "#2f4426", "#465e2e", "#5f7a38", "#7e9548")
DIRT = ramp("#2e2820", "#46392c", "#5e4e3a", "#77664c", "#958463")
IVY = ramp("#16281c", "#223e26", "#30562e", "#467038", "#5e8a44")
RED = ramp("#341a14", "#5a2a1c", "#844024", "#a85e30", "#c8844a")  # 녹슨 붉은 잎(2026-12-19 — 게임 화면 팔레트에서 진홍으로 보여 녹 쪽으로)
LEAF = ramp("#1c2c1a", "#2c4424", "#40602e", "#5a7c38", "#7a9a48")
BARK = ramp("#1e1a18", "#332c26", "#4a4036", "#625646")
SAND = ramp("#2a3a38", "#3e524c", "#566c62", "#72887a")
if SOFT:
    COBBLE = ramp("#3a3836", "#55524c", "#716d64", "#8f8a7e", "#aca596")  # 게임: 따뜻한 회색(푸른 자갈이 바둑판처럼 튀었다 — 2026-12-20)


def noise(size, cells, seed, octaves=3, wrap=True):
    """감기는 값 잡음(fbm) 0~1."""
    rng = np.random.default_rng(seed)
    out = np.zeros((size, size), np.float32)
    amp, tot = 1.0, 0.0
    c = cells
    for _ in range(octaves):
        g = rng.random((c, c)).astype(np.float32)
        ys = np.arange(size) * c / size
        i0 = np.floor(ys).astype(int)
        f = ys - i0
        f = f * f * (3 - 2 * f)
        i1 = (i0 + 1) % c
        a = g[i0][:, i0] * (1 - f)[None, :] + g[i0][:, i1] * f[None, :]
        b = g[i1][:, i0] * (1 - f)[None, :] + g[i1][:, i1] * f[None, :]
        out += amp * (a * (1 - f)[:, None] + b * f[:, None])
        tot += amp
        amp *= 0.5
        c *= 2
    return out / tot


def voronoi(size, n, seed, sx=1.0, sy=1.0, jitter=1.0):
    """감기는 보로노이: (가장 가까운 칸 번호, 경계까지 거리 d2-d1)."""
    rng = np.random.default_rng(seed)
    g = int(round(np.sqrt(n)))
    pts = []
    for j in range(g):
        for i in range(g):
            pts.append(((i + 0.5 + (rng.random() - 0.5) * jitter) / g, (j + 0.5 + (rng.random() - 0.5) * jitter) / g))
    pts = np.array(pts, np.float32)
    yy, xx = np.mgrid[0:size, 0:size].astype(np.float32) / size
    best1 = np.full((size, size), 9.0, np.float32)
    best2 = np.full((size, size), 9.0, np.float32)
    idx = np.zeros((size, size), int)
    for k, (px, py) in enumerate(pts):
        for ox in (-1, 0, 1):
            for oy in (-1, 0, 1):
                d = np.sqrt(((xx - px - ox) * sx) ** 2 + ((yy - py - oy) * sy) ** 2)
                m = d < best1
                best2 = np.where(m, best1, np.minimum(best2, d))
                idx = np.where(m, k, idx)
                best1 = np.where(m, d, best1)
    return idx, (best2 - best1) * size


def clean(lv, passes=2):
    """홀로 선 도트를 이웃 다수 값으로(깨끗한 덩이)."""
    for _ in range(passes):
        nb = [np.roll(np.roll(lv, dy, 0), dx, 1) for dy, dx in ((-1, 0), (1, 0), (0, -1), (0, 1))]
        same = sum((n == lv).astype(int) for n in nb)
        stack = np.stack(nb)
        # 이웃 최빈값
        vals = np.zeros_like(lv)
        best = np.zeros_like(lv)
        for v in np.unique(lv):
            c = (stack == v).sum(0)
            upd = c > best
            vals = np.where(upd, v, vals)
            best = np.where(upd, c, best)
        lv = np.where(same == 0, vals, lv)
    return lv


def paint(lv, pal):
    lv = np.clip(lv, 0, len(pal) - 1)
    return pal[lv]


def save(name, rgb, alpha=None):
    a = np.full(rgb.shape[:2], 255, np.uint8) if alpha is None else alpha.astype(np.uint8)
    im = np.dstack([np.clip(rgb, 0, 255).astype(np.uint8), a])
    Image.fromarray(im, "RGBA").save(os.path.join(OUT, name + ".png"))


def shade_cells(idx, edge, size, pal, base, seed, light_bias=1, gap_lv=0, gap_w=1.2, bevel=True, n_cells=None):
    """판돌·돌 덩이: 덩이마다 한 단계 + 위·왼쪽 테 밝게, 아래·오른쪽 테 어둡게, 틈은 가장 어둡게."""
    rng = np.random.default_rng(seed)
    per = rng.integers(-1, 2, idx.max() + 1)
    lv = base + per[idx]
    # 테(덩이 안쪽 1~2도트) — 경계 방향으로 밝힘/그늘
    if bevel:
        up = np.roll(idx, 1, 0) != idx
        left = np.roll(idx, 1, 1) != idx
        down = np.roll(idx, -1, 0) != idx
        right = np.roll(idx, -1, 1) != idx
        lv = np.where(up | left, lv + light_bias, lv)
        lv = np.where((down | right) & ~(up | left), lv - 1, lv)
    lv = np.where(edge < gap_w, np.maximum(base - 1, 1) if SOFT else gap_lv, lv)
    return lv


def flag(size=64):
    idx, edge = voronoi(size, 9, 11, jitter=0.9)
    lv = shade_cells(idx, edge, size, STONE, 3, 11)
    n = noise(size, 4, 12)
    lv = np.where((n > 0.62) & (lv > 1), lv - 1, lv)  # 얼룩
    lv = clean(np.clip(lv, 0, 5))
    rgb = paint(lv, STONE)
    # 틈 이끼
    mn = noise(size, 6, 13)
    gap = edge < 1.6
    moss = paint(np.clip((mn * 4).astype(int) + 1, 0, 4), MOSS)
    rgb = np.where((gap & (mn > 0.45))[..., None], moss, rgb)
    save("flag", rgb)


def cobble(size=64):
    idx, edge = voronoi(size, 36, 21, jitter=0.8)
    lv = shade_cells(idx, edge, size, COBBLE, 2, 21, gap_w=1.3)
    lv = clean(np.clip(lv, 0, 4))
    rgb = paint(lv, COBBLE)
    gap = edge < 1.3
    gn = noise(size, 8, 22)
    g = paint(np.clip((gn * 3.5).astype(int), 0, 3), GRASS)
    rgb = np.where(gap[..., None], np.where((gn > 0.4)[..., None], g, paint(np.full_like(lv, 1 if SOFT else 0), COBBLE)), rgb)
    save("cobble", rgb)


def tufts(size, pal, base, seed, count, rmin=3, rmax=6, dense=0.0):
    """풀 무리: 큰 잡음 바탕 2단계 + 둥근 무리(위 밝게·아래 그늘) — 잎 끝 1도트는 쓰지 않는다."""
    rng = np.random.default_rng(seed)
    if SOFT:
        count //= 2  # 게임: 둥근 무리 반 — 작은 점무늬가 촘촘하면 환공포증처럼 보였다(2026-12-20)
    n = noise(size, 4 * (size // 64), seed)
    lv = np.where(n > 0.55, base + 1, base).astype(int)
    lv = np.where(n < 0.35, base - 1, lv)
    yy, xx = np.mgrid[0:size, 0:size]
    for _ in range(count):
        cx, cy = rng.random() * size, rng.random() * size
        r = rng.uniform(rmin, rmax)
        for ox in (-size, 0, size):
            for oy in (-size, 0, size):
                dx = (xx - cx - ox) / r
                dy = (yy - cy - oy) / (r * 0.75)
                d = dx * dx + dy * dy
                lv = np.where((d < 1.0) & (dy > 0.35), np.minimum(lv, base - 1), lv)
                lv = np.where((d < 0.8) & (dy <= 0.35), base + 1, lv)
                lv = np.where((d < 0.3) & (dy < -0.1), base + 2, lv)
    return clean(np.clip(lv, 0, len(pal) - 1))


def macro(size, seed, lo=0.33, hi=0.67):
    """큰 얼룩(8칸 그림 안 2~3덩이) — 밝기 한 단계 오르내림. 64 그림이면 없음."""
    if size < 128:
        return np.zeros((size, size), int)
    n = noise(size, 3, seed, octaves=2)
    return np.where(n > hi, 1, np.where(n < lo, -1, 0))


def grass(size=64):
    lv = tufts(size, GRASS, 2, 31, 14 * (size // 64) ** 2)
    lv = clean(np.clip(lv + macro(size, 34), 0, 4))
    save("grass", paint(lv, GRASS))


def grass_dry(size=64):
    k = size // 64
    lv = clean(np.clip(tufts(size, DRY, 2, 41, 16 * k * k) + macro(size, 44), 0, 4))
    rgb = paint(lv, DRY)
    n = noise(size, 5 * k, 42)
    g = paint(tufts(size, GRASS, 2, 43, 8 * k * k), GRASS)
    rgb = np.where((n < 0.38)[..., None], g, rgb)  # 마른 풀 사이 초록
    save("grass_dry", rgb)


def moss(size=64):
    lv = clean(np.clip(tufts(size, MOSS, 2, 51, 18 * (size // 64) ** 2, 2, 4) + macro(size, 54), 0, 4))
    save("moss", paint(lv, MOSS))


def dirt(size=64):
    k = size // 64
    n = noise(size, 5 * k, 61)
    lv = (n * 3.2).astype(int) + 1 + macro(size, 64)
    idx, edge = voronoi(size, 25 * k * k, 62)
    rng = np.random.default_rng(63)
    peb = rng.random(idx.max() + 1) < 0.25
    lv = np.where(peb[idx] & (edge > 2.5), 4, lv)
    lv = np.where(peb[idx] & (edge > 1.5) & (edge <= 2.5), 1 if SOFT else 0, lv)
    save("dirt", paint(clean(np.clip(lv, 0, 4)), DIRT))


def rock(size=64):
    """절벽 면: 세로로 길쭉한 판(쪼개진 바위) — 판마다 위 밝게·아래 어둡게, 틈 가장 어둡게."""
    idx, edge = voronoi(size, 16, 71, sx=2.6, sy=0.7, jitter=1.0)
    rng = np.random.default_rng(72)
    per = rng.integers(-1, 2, idx.max() + 1)
    yy = np.mgrid[0:size, 0:size][0]
    # 판 안 세로 위치(판 위쪽 밝게)
    lv = 3 + per[idx]
    up = np.roll(idx, 2, 0) != idx
    left = np.roll(idx, 1, 1) != idx
    down = np.roll(idx, -2, 0) != idx
    right = np.roll(idx, -1, 1) != idx
    lv = np.where(up, lv + 1, lv)
    lv = np.where(left & ~up, lv + 1, lv)
    lv = np.where((right | down) & ~up & ~left, lv - 1, lv)
    n = noise(size, 4, 73)
    lv = np.where(n > 0.66, lv - 1, lv)
    lv = np.where(edge < 1.2, np.maximum(lv - 2, 1) if SOFT else 0, lv)
    save("rock", paint(clean(np.clip(lv, 0, 5)), ROCK))


def rock_top(size=64):
    k = size // 64
    idx, edge = voronoi(size, 12 * k * k, 81)
    lv = shade_cells(idx, edge, size, ROCK, 3, 81)
    rgb = paint(clean(np.clip(lv, 0, 5)), ROCK)
    m = tufts(size, MOSS, 2, 82, 10 * k * k)
    n = noise(size, 4 * k, 83)
    rgb = np.where((n > (0.6 if SOFT else 0.5))[..., None], paint(m, MOSS), rgb)
    save("rock_top", rgb)


def masonry(size=64):
    """크게 다듬은 돌(벽): 줄 엇갈림 — 1유닛에 2줄."""
    lv = np.zeros((size, size), int)
    rng = np.random.default_rng(91)
    rows = 4
    rh = size // rows
    for r in range(rows):
        x = -(rng.integers(0, 16) if r % 2 else 0)
        while x < size:
            w = int(rng.integers(14, 26))
            v = 3 + int(rng.integers(-1, 2))
            for yy in range(r * rh, (r + 1) * rh):
                for xx in range(x, x + w):
                    xi = xx % size
                    t = yy - r * rh
                    s = xx - x
                    c = v
                    if t == 0 or s == 0:
                        c = v + 1
                    if t == rh - 2 or s == w - 2:
                        c = v - 1
                    if t == rh - 1 or s == w - 1:
                        c = max(v - 2, 1) if SOFT else 0
                    lv[yy, xi] = c
            x += w
    n = noise(size, 4, 92)
    lv = np.where((n > 0.62) & (lv > 1), lv - 1, lv)
    rgb = paint(np.clip(lv, 0, 5), STONE)
    # 아래쪽 이끼 얼룩
    mn = noise(size, 5, 93)
    rgb = np.where(((mn > 0.62) & (lv > 0))[..., None], paint(np.clip((mn * 5).astype(int) - 1, 1, 4), MOSS), rgb)
    save("masonry", rgb)


def block_top(size=32):
    lv = np.full((size, size), 4)
    lv[0, :] = 5
    lv[:, 0] = 5
    lv[-1, :] = 2
    lv[:, -1] = 2
    n = noise(size, 3, 101)
    lv = np.where((n > 0.62) & (lv == 4), 3, lv)
    save("block_top", paint(lv, STONE))


def carved(size=64):
    """새긴 돌(비석·아치 띠): 판 + 세로 홈·둥근 무늬."""
    lv = np.full((size, size), 3)
    yy, xx = np.mgrid[0:size, 0:size]
    lv = np.where((xx % 16 == 3) | (xx % 16 == 12), 2, lv)
    lv = np.where((xx % 16 == 4) | (xx % 16 == 13), 4, lv)
    for cy in (16, 48):
        for cx in (8, 40):
            d = np.hypot(xx - cx, yy - cy)
            lv = np.where((d > 4) & (d < 6), 2, lv)
            lv = np.where((d > 5.5) & (d < 6.8), 4, lv)
    lv = np.where(yy % 32 == 0, 2 if SOFT else 1, lv)
    lv = np.where(yy % 32 == 1, 4, lv)
    n = noise(size, 4, 111)
    lv = np.where((n > 0.6) & (lv > 1), lv - 1, lv)
    rgb = paint(lv, STONE)
    mn = noise(size, 5, 112)
    rgb = np.where((mn > 0.66)[..., None], paint(np.clip((mn * 5).astype(int) - 1, 1, 4), MOSS), rgb)
    save("carved", rgb)


def leaf_card(name, pal, seed, size=32, holes=True):
    """잎 무리 판(알파): 둥근 덩이 여럿 — 아래 그늘·위 밝게, 가장자리 들쭉날쭉(2도트 단위)."""
    rng = np.random.default_rng(seed)
    yy, xx = np.mgrid[0:size, 0:size].astype(np.float32)
    lv = np.full((size, size), -1)
    blobs = [(size * 0.5, size * 0.55, size * 0.42)]
    for _ in range(6):
        a = rng.random() * 6.28
        r = size * rng.uniform(0.12, 0.2)
        d = size * 0.5 - r - 1
        blobs.append((size * 0.5 + np.cos(a) * d * rng.uniform(0.5, 1), size * 0.5 + np.sin(a) * d * rng.uniform(0.5, 1), r))
    for cx, cy, r in blobs:
        d = np.hypot(xx - cx, (yy - cy) * 1.1) / r
        inside = d < 1.0
        lvb = np.where((yy - cy) > r * 0.25, 1, 2)
        lvb = np.where(((yy - cy) < -r * 0.3) & ((xx - cx) < r * 0.2), 3, lvb)
        lvb = np.where(((yy - cy) < -r * 0.55) & ((xx - cx) < 0), 4, lvb)
        lvb = np.where(d > 0.82, np.minimum(lvb, 1), lvb)
        lv = np.where(inside, np.maximum(lv, lvb) if False else np.where(lv < 0, lvb, np.where((yy - cy) < 0, np.maximum(lv, lvb), lv)), lv)
    # 가장자리 2도트 단위 들쭉날쭉
    q = (np.floor(yy / 2) * 7 + np.floor(xx / 2) * 13) % 5
    edge = (lv >= 0) & ((np.roll(lv, 1, 0) < 0) | (np.roll(lv, -1, 0) < 0) | (np.roll(lv, 1, 1) < 0) | (np.roll(lv, -1, 1) < 0))
    lv = np.where(edge & (q < 2), -1, lv)
    lv = np.where(lv >= 0, lv, -1)
    a = np.where(lv >= 0, 255, 0)
    lv = clean(np.where(lv < 0, 0, lv), 1)
    save(name, paint(lv, pal), a)


def ivy_card(size=32):
    """담쟁이 늘어짐(알파): 세로로 흘러내리는 잎 줄기."""
    rng = np.random.default_rng(121)
    lv = np.full((size, size), -1)
    for s in range(7):
        x = rng.uniform(4, size - 4)
        top = rng.uniform(0, 6)
        ln = rng.uniform(size * 0.5, size - 2)
        y = top
        while y < top + ln:
            r = rng.uniform(2.4, 4.0)
            yy, xx = np.mgrid[0:size, 0:size]
            d = np.hypot(xx - x, yy - y) / r
            v = np.where(yy - y < 0, 3, 2)
            v = np.where(d > 0.7, 1, v)
            lv = np.where(d < 1.0, np.maximum(lv, v), lv)
            y += r * 1.1
            x += rng.uniform(-1.2, 1.2)
    a = np.where(lv >= 0, 255, 0)
    save("ivy", paint(np.clip(lv, 0, 4), IVY), a)


def fern(size=32):
    """고사리(알파): 가운데에서 퍼지는 잎 줄기 5개."""
    lv = np.full((size, size), -1)
    yy, xx = np.mgrid[0:size, 0:size].astype(np.float32)
    cx, cy = size * 0.5, size * 0.92
    for k, ang in enumerate(np.linspace(-1.25, 1.25, 5)):
        dx, dy = np.sin(ang), -np.cos(ang)
        ln = size * (0.78 if abs(ang) < 0.7 else 0.6)
        for t in np.linspace(0, 1, 18):
            px, py = cx + dx * ln * t + dx * dx * 6 * t * t, cy + dy * ln * t + 5 * t * t
            w = 3.2 * (1 - t) + 0.8
            d = np.hypot(xx - px, yy - py) / w
            v = 3 if t < 0.6 and dy < 0 else 2
            lv = np.where(d < 1.0, np.maximum(lv, np.where(d > 0.6, 1, v)), lv)
    a = np.where(lv >= 0, 255, 0)
    save("fern", paint(np.clip(lv, 0, 4), LEAF), a)


def bark(size=32):
    n = noise(size, 4, 131)
    xx = np.mgrid[0:size, 0:size][1]
    lv = ((np.sin(xx * 0.9 + n * 6) * 0.5 + 0.5) * 3).astype(int)
    save("bark", paint(clean(np.clip(lv, 0, 3)), BARK))


def sand(size=64):
    idx, edge = voronoi(size, 30 * (size // 64) ** 2, 141)
    lv = shade_cells(idx, edge, size, SAND, 2, 141, gap_w=1.0)
    save("sand", paint(clean(np.clip(lv, 0, 3)), SAND))


KIT_FLOORS = os.path.join(ROOT, "..", "..", "..", "assets", "pixel_kit", "floors.webp")


KIT_MIX = {"grass": 0.35, "grass_dry": 0.55}  # 키트 풀 비율(마른 풀은 노랑 얼룩이 튀어 더 많이)


def kit_grass():
    """게임 풀 = 새로 그린 풀 다발(grass·grass_dry)에 원래 쓰던 키트 바닥 그림을 KIT_MIX만큼, 8색으로 다시 모음(2026-12-20).
    키트(도트 변환본 floors.webp ground_grass a·b·dry)는 256도트 = 4칸에 2×2 도트라 반으로 줄이면 32도트/칸 — a b / b a로 붙여 256 = 8칸.
    풀 다발만이면 자글자글, 키트만이면 유적 돌과 따로 논다(사용자 2026-12-19·20)."""
    im = Image.open(KIT_FLOORS).convert("RGB")
    fr = lambda x, y: im.crop((x, y, x + 256, y + 256)).resize((128, 128), Image.NEAREST)
    for name, a, b in [("grass", (1280, 768), (1536, 768)), ("grass_dry", (1792, 768), (1792, 768))]:
        fa, fb = fr(*a), fr(*b)
        t = Image.new("RGB", (256, 256))
        t.paste(fa, (0, 0)); t.paste(fb, (128, 0)); t.paste(fb, (0, 128)); t.paste(fa, (128, 128))
        path = os.path.join(OUT, name + ".png")
        u = np.asarray(Image.open(path).convert("RGB"), np.float32)
        w = KIT_MIX[name]
        m = u * (1 - w) + np.asarray(t, np.float32) * w
        q = Image.fromarray(m.astype(np.uint8)).quantize(8, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE)
        q.convert("RGBA").save(path)


def flat(name, c):
    save(name, np.tile(hx(c), (4, 4, 1)))


def main():
    os.makedirs(OUT, exist_ok=True)
    flag(); cobble(); grass(BIG); grass_dry(BIG); moss(BIG); dirt(BIG); rock(); rock_top(BIG); masonry(); block_top(); carved()
    leaf_card("leaves_red", RED, 151); leaf_card("leaves_green", LEAF, 152); leaf_card("leaves_dark", MOSS, 153)
    ivy_card(); fern(); bark(); sand(BIG)
    if BIG > 64:
        kit_grass()
    flat("iron", "#2a2a2e"); flat("ember", "#ffb050"); flat("void", "#0a0c0e")
    print("재질", len(os.listdir(OUT)))


if __name__ == "__main__":
    main()

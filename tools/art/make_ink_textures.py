"""먹선 화풍 재질(2026-12-22 그래픽 전면 개편 — 사용자 참고 그림 분석, docs/art/ART_DIRECTION.md 4절).

python3 tools/art/make_ink_textures.py [--out assets/ink_tex] [--sheet <미리보기.png>] [--only 이름,이름]

make_env_textures('덩이 먼저, 넓은 면은 쉰다')와 반대 규칙 — 손으로 찍은 붓자국으로 빈틈없이 채운다:
- 땅은 풀 다발·진흙 자국을 도장처럼 겹쳐 찍는다(위 → 아래 차례라 앞 다발이 뒤 다발을 가린다). 색은 4~6단계, 이웃 단계끼리.
- 널·돌·기와는 한 장 한 장이 물건: 짙은 이음(갈색 먹선) + 위·왼 모서리 빛 + 안쪽 결 + 장마다 다른 색.
- 가장 어두운 색은 검정이 아니라 짙은 갈색(나무)·짙은 녹회색(돌).
파일 이름은 assets/ruin_tex와 같다 — 여기 없는 재질은 옛 그림을 그대로 쓴다(terrain_ruin.make_mat).
"""
import os
import sys
import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import make_env_textures as E  # noqa: E402

ROOT = E.ROOT
OUT = os.path.join(ROOT, "assets", "ink_tex")
if "--out" in sys.argv:
    OUT = os.path.abspath(sys.argv[sys.argv.index("--out") + 1])
N = E.N
pal, fbm, blobs, warp, stones = E.pal, E.fbm, E.blobs, E.warp, E.stones
yy, xx = np.mgrid[0:N, 0:N]


def points(seed, dx, dy, jit=0.9):
    """촘촘한 자리: dx × dy 칸마다 하나, 흔들어서, 위에서 아래로."""
    rng = np.random.default_rng(seed)
    nx, ny = N // dx, N // dy
    out = []
    for j in range(ny):
        row = []
        for i in range(nx):
            row.append((int((i + 0.5 + (j % 2) * 0.5 + (rng.random() - 0.5) * jit) * N / nx) % N,
                        int((j + 0.5 + (rng.random() - 0.5) * jit) * N / ny) % N))
        rng.shuffle(row)
        out += row
    return out, rng


# ── 땅 ─────────────────────────────────────

BLADES = [  # 벽·돌 틈에 돋는 풀(grow) 도장 — 바닥 풀밭은 아래 TUFTS: (dx, dy, 단계 차) — 밑동 어둡게, 끝 밝게
    [(-2, 0, -1), (-1, 0, -1), (0, 0, -1), (1, 0, -1), (-2, -1, 0), (0, -1, 0), (1, -1, 0), (-3, -2, 1), (0, -2, 0), (2, -2, 1), (0, -3, 1)],
    [(-1, 0, -1), (0, 0, -1), (1, 0, -1), (-1, -1, 0), (1, -1, 0), (-2, -2, 1), (1, -2, 0), (2, -3, 1)],
    [(0, 0, -1), (1, 0, -1), (0, -1, 0), (-1, -2, 1), (2, -1, 0), (3, -2, 1)],
    [(-1, 0, -1), (0, 0, -1), (0, -1, 0), (-1, -1, 0), (-2, -2, 0), (-3, -3, 1), (1, -2, 1)],
    [(-2, 0, -1), (-1, 0, -1), (0, 0, -1), (1, 0, -1), (2, 0, -1), (-1, -1, 0), (0, -1, 0), (1, -1, 0), (-1, -2, 1), (1, -2, 1)],
    # 큰 다발(끝이 갈라져 벌어짐)
    [(-2, 0, -2), (-1, 0, -2), (0, 0, -2), (1, 0, -2), (2, 0, -1), (-2, -1, -1), (0, -1, -1), (2, -1, -1), (-3, -2, 0), (-1, -2, 0), (1, -2, 0), (3, -2, 0), (-4, -3, 1), (-1, -3, 1), (1, -3, 1), (3, -3, 1), (-1, -4, 1), (2, -4, 1)],
    [(-1, 0, -2), (0, 0, -2), (1, 0, -2), (2, 0, -1), (-1, -1, -1), (1, -1, -1), (-2, -2, 0), (0, -2, 0), (2, -2, 0), (-3, -3, 1), (0, -3, 1), (3, -3, 1), (0, -4, 1), (0, -5, 1)],
]


def half(p):
    """색표 이웃 단계 사이에 반 단을 끼운다(0, 0.5, 1 …) — 조용한 자리의 결은 반 단 차이로만."""
    p = np.asarray(p, float)
    o = np.zeros((len(p) * 2 - 1, 3))
    o[::2] = p
    o[1::2] = (p[1:] + p[:-1]) / 2
    return np.round(o).astype(np.uint8)


TUFTS = [  # 풀 다발 도장: (dx, dy, 단계 차) — 밑동 어둡게, 끝 밝게. 잎은 늘 이어진다(외톨이 도트 금지 — 2027-01-01 시각 리워크 G1)
    [(-1, 0, -1), (0, 0, -1), (1, 0, -1), (2, 0, -1), (-1, -1, 0), (0, -1, 0), (1, -1, 0), (2, -1, 0), (-2, -2, 1), (-2, -1, 1), (0, -2, 0), (0, -3, 1), (0, -4, 1), (2, -2, 1), (2, -3, 1)],
    [(-2, 0, -1), (-1, 0, -1), (0, 0, -1), (1, 0, -1), (-2, -1, 0), (-1, -1, 0), (0, -1, 0), (1, -1, 0), (-2, -2, 0), (-3, -3, 1), (-3, -2, 1), (0, -2, 1), (0, -3, 1), (1, -2, 0)],
    [(-1, 0, -1), (0, 0, -1), (1, 0, -1), (-1, -1, 0), (0, -1, 0), (1, -1, 0), (1, -2, 1), (2, -2, 1), (2, -3, 1), (-1, -2, 1), (-1, -3, 1)],
    [(-1, 0, -1), (0, 0, -1), (1, 0, -1), (-1, -1, 0), (0, -1, 0), (1, -1, 0), (0, -2, 1), (0, -3, 1)],
]


def turf(seed, cuts, quiet=0.5):
    """풀밭(반 단 레벨 — half 색표로 칠한다): 넓은 얼룩 → 중간 얼룩(반 단) → 다발. 다발은 빈틈없이 덮되, 몇 칸 크기의 조용한 자리(quiet 아래)는 반 단 차이로만."""
    tone = blobs(seed, 5, cuts, rough=7.0) + 2
    fine = warp(fbm(14, seed + 3), seed + 4, 4.0)
    tone = 2 * tone + (fine > 0.66).astype(int) - (fine < 0.34).astype(int) + (fine > 0.78).astype(int) - (fine < 0.22).astype(int)
    lv = tone - 1
    lively = warp(fbm(7, seed + 17), seed + 18, 6.0) > quiet
    pts, rng = points(seed + 9, 6, 4)
    for x, y in pts:
        k = 2 if lively[y, x] else 1
        s = 1 if rng.random() < 0.5 else -1
        t = tone[y, x] + (1 if rng.random() < 0.16 and k > 1 else 0)
        for ox, oy, d in TUFTS[int(rng.integers(len(TUFTS)))]:
            lv[(y + oy) % N, (x + ox * s) % N] = t + d * k
    return np.clip(lv, 0, 13)


def grass():
    lv = turf(31, (0.36, 0.66))
    p = half(pal("#26331f", "#33442a", "#40532f", "#4f6335", "#61753c", "#768847", "#8c9a52", "#8c9a52"))
    # 흙이 비치는 자리(마른 갈색 풀) — 색만 바꾼다
    q = half(pal("#2d2c1e", "#3d3a26", "#4c462c", "#5d5533", "#6d663b", "#7f7a45", "#8f8a50", "#8f8a50"))
    bare = blobs(37, 4, (0.76,), rough=9.0) > 0
    return np.where(bare[..., None], E.paint(lv, q), E.paint(lv, p))


def grass_dry():
    return E.paint(turf(41, (0.36, 0.7)), half(pal("#3a3422", "#4e452a", "#625733", "#776a3d", "#8b7d48", "#9f9156", "#b3a566", "#b3a566")))


def moss():
    return E.paint(turf(51, (0.4, 0.75)), half(pal("#1e2a1d", "#293824", "#34462a", "#415530", "#506538", "#617643", "#72854c", "#72854c")))


def soil(seed, tracks=26):
    """길(반 단 레벨 0~8, 바탕 6): 넓은 얼룩 반 단 → 쓸린 긴 자국 → 흙덩이는 몇 칸씩 모인 무리로만, 크기 셋.
    걷는 자리는 비교적 비어 있다(2027-01-01 시각 리워크 G2 — 같은 크기·어둡기의 얼룩이 길을 덮던 것)."""
    rng = np.random.default_rng(seed)

    def w(freq, sd, amp):
        return warp(fbm(freq, sd), sd + 1, amp)
    big, mid = w(5, seed + 1, 8.0), w(13, seed + 3, 6.0)
    lv = 6 + (big > 0.6).astype(int) - (big < 0.4).astype(int) + (mid > 0.72).astype(int) - (mid < 0.3).astype(int)
    for _ in range(tracks):
        px, py = rng.random(2) * N
        a = rng.choice([0.1, -0.25, 0.5, -0.55]) + rng.normal(0, 0.15)
        cv, ln, wd = rng.normal(0, 0.008), int(rng.integers(30, 90)), int(rng.integers(2, 5))
        for t in range(ln):
            px += np.cos(a); py += np.sin(a) * 0.78; a += cv
            for k in range(max(1, int(round(wd * min(1, 4 * t / ln, 4 * (ln - t) / ln))))):
                lv[int(py - np.cos(a) * k) % N, int(px + np.sin(a) * k) % N] = 7 if k else 6
            if 6 < t < ln - 6 and (t // 7) % 3:
                lv[int(py + 1) % N, int(px) % N] = 5
    z = w(6, seed + 7, 6.0) - 0.5  # 무리가 지는 자리
    large = w(22, seed + 9, 5.0)
    clod = (large < 0.17 + z * 0.62) | (w(46, seed + 11, 4.0) < 0.15 + z * 0.72) | (w(84, seed + 13, 3.0) < 0.1 + z * 0.55)
    lit = ~clod & np.roll(clod, 1, 0) & (w(30, seed + 15, 2.0) > 0.45)
    lv = np.where(clod, np.minimum(lv, 5) - 1, lv)
    lv = np.where(large < 0.05 + z * 0.5, 3, lv)
    return np.clip(np.where(lit, lv + 1, lv), 0, 8)


def stony(lv, seed, count, p):
    """반 단 레벨 땅 위에 잔돌. p = 땅 다섯 색 + 잔돌 밝음·몸·어둠"""
    none = np.full((N, N), -1)
    return np.where((pebbles(none, seed, count, 0, 1, 2) < 0)[..., None], E.paint(lv, half(p[:5])), E.paint(np.maximum(none, 0), p[5:]))


def dirt_map(seed, dense=0.5, tracks=46):
    """진흙: 온통 뭉친 흙덩이(작은 얼룩 + 아래쪽 그늘) 위로 발·바퀴가 쓸고 간 매끈한 붓자국이 가로지른다."""
    rng = np.random.default_rng(seed)
    c = warp(fbm(84, seed + 1, 2), seed + 2, 5.0)
    zone = (fbm(6, seed + 3) - 0.45) * 0.5
    lv = np.full((N, N), 3, int)
    clod = c < 0.33 + zone
    deep = c < 0.22 + zone
    lit = c > 0.8 - zone * 0.4
    lv = np.where(clod, 2, lv)
    lv = np.where(deep, 1, lv)
    lv = np.where(lit, 4, lv)
    lv = np.where(~clod & np.roll(clod, 1, 0) & (fbm(40, seed + 6, 1) > 0.4), 4, lv)
    for _ in range(tracks):  # 쓸린 붓자국: 폭 2~5도트 매끈한 띠, 한쪽 가장자리만 그늘
        px, py = rng.random(2) * N
        a = rng.choice([0.12, -0.35, 0.7, -0.75, 1.3]) + rng.normal(0, 0.22)
        cv, ln, w = rng.normal(0, 0.011), int(rng.integers(24, 80)), int(rng.integers(2, 6))
        for t in range(ln):
            px += np.cos(a); py += np.sin(a) * 0.78; a += cv
            ww = max(1, int(round(w * min(1.0, 4 * t / ln, 4 * (ln - t) / ln) + rng.uniform(-0.6, 0.6))))
            for k in range(ww):
                lv[int(py - np.cos(a) * k) % N, int(px + np.sin(a) * k) % N] = 3 if dense > 0.4 else 4
            if rng.random() < 0.72:
                lv[int(py + 1) % N, int(px) % N] = 2 if rng.random() < 0.75 else 1
            if rng.random() < 0.3:
                lv[int(py - np.cos(a) * ww) % N, int(px + np.sin(a) * ww) % N] = 2
    return lv


def pebbles(lv, seed, count, top, body, dark):
    rng = np.random.default_rng(seed)
    for _ in range(count):
        x, y, w = int(rng.integers(N)), int(rng.integers(N)), int(rng.integers(3, 7))
        h = max(2, w // 2)
        for oy in range(h + 1):
            for ox in range(w):
                if (oy == 0 or oy == h) and ox in (0, w - 1):
                    continue
                lv[(y + oy) % N, (x + ox) % N] = dark if oy == h else (top if oy == 0 else body)
    return lv


DIRT = pal("#372a20", "#513d2b", "#665138", "#786447", "#847152", "#8f7e60", "#6b6048", "#3d3126")


def dirt():
    return stony(soil(61), 62, 26, DIRT)


def gravel_road():
    return stony(soil(66), 67, 190, pal("#332c25", "#474035", "#585144", "#6b6353", "#777060", "#928b78", "#746d5d", "#3a342b"))


def furrow():
    lv = dirt_map(71, 0.55, 0)
    r = (yy + (np.sin(xx * 2 * np.pi / 64) * 1.5).astype(int) + (fbm(24, 72) * 3).astype(int)) % 16
    lv = np.where(r < 2, 0, np.where(r < 4, 1, np.where(r < 6, np.minimum(lv, 2), np.where((r > 9) & (r < 12), 5, lv))))
    return E.paint(lv, pal("#2b2019", "#3b2c21", "#4b392a", "#5b4733", "#66513a", "#776047", "#5b4733", "#2b2019"))


# ── 돌·널·기와: 한 장씩 ─────────────────────────────────

def slab(sid, edge, seed, joint_w=1.0, alt=(3, 3, 3, 4, 4, 2)):
    """돌 겉: 장마다 바탕색, 짙은 먹선 틈, 위·왼 2도트 빛, 아래·오른 그늘, 안쪽 붓자국과 이 빠짐."""
    rng = np.random.default_rng(seed)
    k = int(sid.max()) + 1
    base = rng.choice(alt, k)[sid]
    m = warp(fbm(30, seed + 1), seed + 2, 3.0)
    lv = base + (m > 0.68).astype(int) - (m < 0.34).astype(int)
    ink = edge < joint_w
    sh = lambda a, dy, dx: np.roll(np.roll(a, dy, 0), dx, 1)
    up = (sh(ink, 1, 0) | sh(ink, 0, 1)) & ~ink
    dn = (sh(ink, -1, 0) | sh(ink, 0, -1)) & ~ink
    chip = fbm(44, seed + 3, 1)
    lv = np.where(dn & (chip > 0.25), base - 1, lv)
    lv = np.where(up & (chip > 0.35), base + 2, lv)
    lv = np.clip(lv, 1, 7)
    lv = np.where(ink, 0, lv)
    lv = np.where(~ink & (sh(ink, 1, 0) & sh(ink, 0, 1)) & (chip < 0.5), 0, lv)
    # 붓자국: 짧은 가로 획
    pts, rng = points(seed + 7, 9, 6)
    for x, y in pts:
        if rng.random() < 0.45:
            continue
        w = int(rng.integers(2, 5)); d = int(rng.choice([-1, -1, 1]))
        for ox in range(w):
            q = (x + ox) % N
            if edge[y, q] > 3 and lv[y, q] > 1:
                lv[y, q] = np.clip(lv[y, q] + d, 1, 7)
    return lv


def grow(lv_rgb, seed, cut, p, cells=9, hang=None):
    """이끼·풀이 앉은 자리: 다발 도장을 잡음 문턱 안에만(hang = 허용 마스크)."""
    zone = warp(fbm(cells, seed), seed + 1, 4.0)
    pts, rng = points(seed + 2, 4, 3)
    for x, y in pts:
        if zone[y, x] < cut or (hang is not None and not hang[y, x]):
            continue
        st = BLADES[int(rng.integers(len(BLADES)))]
        t = 2 + (1 if zone[y, x] > cut + 0.1 else 0) + int(rng.integers(0, 2))
        for ox, oy, d in st:
            lv_rgb[(y + oy) % N, (x + ox) % N] = p[np.clip(t + d, 0, len(p) - 1)]
    return lv_rgb


GREEN = pal("#2c3a22", "#3b4d2a", "#4c6032", "#5f7439", "#748845", "#8a9b52")
STONE = pal("#22251f", "#363a31", "#474c40", "#585d4e", "#696e5c", "#7b806b", "#8f937c", "#a3a68d")


def rows(seed, rh, wlo, whi, jag=0):
    """단으로 쌓은 돌(단마다 엇갈리고 높이도 조금씩 다르다) → 돌 번호, 경계 거리."""
    rng = np.random.default_rng(seed)
    sid = np.zeros((N, N), int)
    n, y, i = 0, 0, 0
    hs = []
    while y < N:
        h = rh + int(rng.integers(-jag, jag + 1))
        if N - y - h < rh - jag:
            h = N - y
        hs.append((y, h)); y += h
    for y, h in hs:
        x = off = int(rng.integers(0, whi))
        while x < off + N:
            w = int(rng.integers(wlo, whi + 1))
            if off + N - x - w < wlo:
                w = off + N - x
            for t in range(w):
                sid[y:y + h, (x + t) % N] = n
            n += 1; x += w
    # 모서리를 조금 비튼다
    s2 = sid[(yy + ((fbm(30, seed + 3) - 0.5) * 5).astype(int)) % N, (xx + ((fbm(30, seed + 4) - 0.5) * 5).astype(int)) % N]
    return s2, edges(s2)


def edges(s):
    ink = (np.roll(s, -1, 1) != s) | (np.roll(s, -1, 0) != s)
    d = np.where(ink, 0.0, 9.0)
    for r in range(1, 5):
        near = np.zeros((N, N), bool)
        for a, b in ((r, 0), (-r, 0), (0, r), (0, -r)):
            near |= np.roll(np.roll(ink, a, 0), b, 1)
        d = np.where((d > r) & near, r, d)
    return d


def masonry():
    s, e = rows(91, 11, 12, 24, 2)
    return grow(E.paint(slab(s, e, 92), STONE), 93, 0.8, GREEN)


def ashlar():
    s, e = rows(95, 22, 40, 70, 2)
    return E.paint(slab(s, e, 96), STONE)


def block_top():
    lv = np.full((N, N), 5, int)
    m = warp(fbm(20, 99), 98, 4.0)
    lv = lv + (m > 0.66).astype(int) - (m < 0.36).astype(int) - (m < 0.2).astype(int)
    return E.paint(lv, STONE)


def sandstone():
    s, e = rows(111, 12, 16, 30, 1)
    rgb = E.paint(slab(s, e, 112, alt=(4, 4, 5, 5, 4, 3)), pal("#57503b", "#7a7053", "#958a68", "#a99d79", "#b8ac87", "#c6bb97", "#d3c9a8", "#ded5b8"))
    soot = blobs(113, 7, (0.8,), rough=6.0) > 0  # 회가 떨어져 속돌이 보이는 자리
    dark = E.paint(slab(s, e, 114), STONE)
    return np.where(soot[..., None], dark, rgb)


def whitestone():
    s, e = rows(121, 14, 20, 36, 1)
    return E.paint(slab(s, e, 122, alt=(4, 5, 5, 5, 4)), pal("#565a58", "#7c807a", "#969a90", "#abaea2", "#bcbeb0", "#cacbbd", "#d8d8ca", "#e4e3d6"))


def brick():
    s, e = rows(131, 6, 10, 13, 0)
    return E.paint(slab(s, e, 132, alt=(3, 3, 4, 2, 4)), pal("#38201b", "#5c3228", "#743f30", "#8a4e3a", "#9c5f46", "#af7255", "#bf8768", "#cc9a7c"))


def pavers(n, seed, p, rough=1.0, moss_cut=0.78):
    s, e = stones(n, seed, sy=E.FLOOR_SY)
    return grow(E.paint(slab(s, e, seed + 1, joint_w=1.6 * rough), p), seed + 5, moss_cut, GREEN)


def flag():
    return pavers(72, 13, STONE)


def cobble():
    return pavers(256, 21, pal("#28251f", "#413d33", "#544f43", "#666052", "#777162", "#898372", "#9c9684", "#aea896"), 1.0, 0.82)


def paver():
    s, e = rows(141, 20, 24, 26, 0)
    return E.paint(slab(s, e, 142), STONE)


CAVE = pal("#1c1f1e", "#2b2f2d", "#3b403c", "#4a504a", "#575d55", "#666c62", "#7a8074", "#8f9486")


def rock_top():
    s, e = stones(30, 83, sy=E.FLOOR_SY, sx=0.8)
    lv = slab(s, e + 1.0, 84, joint_w=1.2)
    return grow(E.paint(lv, STONE), 86, 0.62, GREEN)


def cave():
    """동굴 바닥: 넓고 평평한 젖은 암반(드문 금) + 흙모래가 고인 자리 + 잔돌. 풀 없음 — 걷는 바닥이라 벽 바위보다 고르다."""
    s, e = stones(30, 301, sy=E.FLOOR_SY, sx=0.8)
    rng = np.random.default_rng(302)
    base = rng.choice([3, 3, 4, 4, 3], int(s.max()) + 1)[s]
    m = warp(fbm(22, 303), 304, 5.0)
    lv = base + (m > 0.68).astype(int) - (m < 0.32).astype(int) - (m < 0.2).astype(int)
    crack = (e < 1.0) & (fbm(9, 305) > 0.4)
    lv = np.where(np.roll(crack, 1, 0) & ~crack, lv + 1, lv)
    lv = np.where(crack, 1, lv)
    rgb = E.paint(np.clip(lv, 0, 7), CAVE)
    silt = blobs(306, 6, (0.62,), rough=8.0) > 0
    rgb = np.where(silt[..., None], E.paint(dirt_map(307, 0.5, 10), pal("#2a2620", "#39342b", "#474136", "#554e41", "#60594a", "#6d6554", "#554e41", "#2a2620")), rgb)
    pts, rng = points(308, 9, 8)
    for x, y in pts:  # 잔돌
        if rng.random() < (0.3 if silt[y, x] else 0.06):
            for ox, oy, c in ((0, 0, 6), (1, 0, 5), (0, 1, 3), (1, 1, 2), (0, 2, 0), (1, 2, 0)):
                rgb[(y + oy) % N, (x + ox) % N] = CAVE[c]
    return rgb


SNOW = pal("#5f7088", "#7c8ca1", "#96a4b5", "#aeb9c6", "#c0c9d2", "#d0d7dc", "#dfe3e4", "#ecedea")


def snow():
    """눈: 넓게 쉬는 밝은 면 + 바람이 쓸고 간 얕은 물결 그늘 + 드문 눈덩이. 해질녘이라 그늘이 푸르다."""
    m = warp(fbm(7, 401), 402, 9.0)
    lv = np.where(m > 0.62, 6, np.where(m < 0.34, 4, 5))
    lv = np.where(m < 0.22, 3, lv)
    rng = np.random.default_rng(403)
    for _ in range(64):  # 바람 물결: 가늘고 긴 그늘 한 줄, 위쪽 모서리에 빛
        px, py = rng.random(2) * N
        a, ln = rng.normal(0.1, 0.16), int(rng.integers(14, 46))
        for t in range(ln):
            px += np.cos(a); py += np.sin(a) * 0.6; a += rng.normal(0, 0.05)
            if rng.random() < 0.86:
                y, x = int(py) % N, int(px) % N
                lv[y, x] = 3; lv[(y - 1) % N, x] = 7
                if 6 < t < ln - 6 and rng.random() < 0.5:
                    lv[(y + 1) % N, x] = 4
    for _ in range(44):  # 눈덩이·파인 자리
        x, y, w = int(rng.integers(N)), int(rng.integers(N)), int(rng.integers(2, 5))
        for ox in range(w):
            lv[y, (x + ox) % N] = 7; lv[(y + 1) % N, (x + ox) % N] = 3 if ox else 2
    return E.paint(lv, SNOW)


ICE = pal("#1f3346", "#2c465b", "#3a5a70", "#4c6f85", "#62869a", "#7e9fb0", "#a3bcc7", "#d3dee2")


def ice():
    """두꺼운 강 얼음: 깊이가 비치는 어두운 면 + 길게 갈라진 흰 금(가지 침) + 얇게 덮인 눈가루."""
    m = warp(fbm(6, 411), 412, 10.0)
    lv = np.where(m > 0.66, 4, np.where(m < 0.36, 2, 3))
    lv = np.where(m < 0.24, 1, lv)
    f = fbm(30, 413)
    lv = np.where((f > 0.74) & (m > 0.4), lv + 1, lv)
    rng = np.random.default_rng(414)

    def crack(px, py, a, ln, dep):
        for t in range(ln):
            px += np.cos(a); py += np.sin(a) * 0.8; a += rng.normal(0, 0.11)
            y, x = int(py) % N, int(px) % N
            lv[y, x] = 7 if rng.random() < 0.55 else 6
            if rng.random() < 0.4:
                lv[(y + 1) % N, x] = 1
            if dep and rng.random() < 0.03:
                crack(px, py, a + rng.choice([-0.9, 0.8]), int(ln * 0.35), dep - 1)
    for _ in range(9):
        crack(*(rng.random(2) * N), rng.uniform(0, 6.28), int(rng.integers(50, 120)), 2)
    rgb = E.paint(np.clip(lv, 0, 7), ICE)
    dust = warp(fbm(9, 415), 416, 7.0) + (f - 0.5) * 0.35
    return np.where((dust > 0.73)[..., None], E.paint(np.where(dust > 0.8, 5, 3), SNOW), rgb)


def rock():
    """절벽·바위 면: 모난 면 조각마다 밝기가 다르고, 조각 사이만 드문 먹선."""
    s, e = stones(110, 73, sy=0.75)
    rng = np.random.default_rng(74)
    base = rng.choice([2, 3, 3, 4, 4, 5], int(s.max()) + 1)[s]
    m = warp(fbm(26, 75), 76, 4.0)
    lv = base + (m > 0.7).astype(int) - (m < 0.3).astype(int)
    crack = (e < 1.0) & (fbm(12, 77) > 0.42)
    lit = np.roll(e < 1.0, 1, 1) & ~crack
    lv = np.where(lit & (m > 0.4), lv + 1, lv)
    lv = np.clip(lv, 1, 7)
    lv = np.where(crack, 0, lv)
    return grow(E.paint(lv, STONE), 78, 0.8, GREEN)


WOOD = pal("#2a1913", "#3f261b", "#523324", "#66412d", "#795038", "#8c6145", "#a07455", "#b08765")


def planks_map(seed, wlo, whi, length, vertical, tones=(3, 3, 4, 4, 5, 2), rough=1):
    """널: 굵은 먹선 이음, 왼쪽(위쪽) 빛 모서리, 긴 결 여러 줄, 옹이, 끝이 들쭉날쭉한 토막."""
    rng = np.random.default_rng(seed)
    lv = np.zeros((N, N), int)
    a = 0
    while a < N:
        w = int(rng.integers(wlo, whi + 1))
        if N - a - w < wlo:
            w = N - a
        s = int(rng.integers(0, length)); t = s
        while t < s + N:
            n = int(rng.integers(length * 2 // 3, length + 1))
            if s + N - t - n < length // 2:
                n = s + N - t
            tone = int(rng.choice(tones))
            b = np.full((n, w), tone)
            for _ in range(max(2, n * w // 34)):  # 결
                j, k, ln = int(rng.integers(1, max(2, w - 1))), int(rng.integers(0, n)), int(rng.integers(4, 16))
                d = int(rng.choice([-1, -1, -2, 1]))
                b[k:k + ln, j] = tone + d
            if rng.random() < 0.4 and w > 6 and n > 14:  # 옹이
                k, j = int(rng.integers(5, n - 5)), int(rng.integers(2, w - 3))
                b[k:k + 3, j:j + 2] = tone - 2
                b[k - 1:k + 4, j - 1] = tone + 1
            b[:, 0] = np.where(rng.random(n) < 0.8, tone + 2, tone + 1)
            b[:, w - 1] = 0
            b[:, w - 2] = tone - 1
            b[-1, :] = 0
            b[0, :-1] = tone + 2
            if rough and rng.random() < 0.6:
                j = int(rng.integers(0, max(1, w - 3)))
                b[-1 - int(rng.integers(1, 3)):, j:j + 2] = 0
            b = np.clip(b, 0, 7)
            for k in range(n):
                q = (t + k) % N
                if vertical:
                    lv[q, a:a + w] = b[k]
                else:
                    lv[a:a + w, q] = b[k]
            t += n
        a += w
    return lv


def planks():
    return E.paint(planks_map(151, 8, 11, 90, True), WOOD)


def timber():
    return E.paint(np.maximum(planks_map(152, 9, 13, 120, False, (3, 3, 4)), 1), pal("#24150f", "#35211a", "#462b20", "#573828", "#684631", "#7a563d", "#8c674b", "#9c785a"))


def floorboard():
    return E.paint(planks_map(153, 7, 9, 70, False, (3, 3, 4, 3, 2)), pal("#2d1d16", "#43301f", "#574029", "#695034", "#79603f", "#8a714d", "#9b825d", "#ab936d"))


def plaster_p(p, seed, bare):
    lv = np.full((N, N), 4, int)
    m = warp(fbm(12, seed), seed + 1, 6.0)
    lv = lv + (m > 0.62).astype(int) - (m < 0.34).astype(int) - (m < 0.2).astype(int)
    pts, rng = points(seed + 2, 11, 7)
    for x, y in pts:  # 흙손 자국
        w, d = int(rng.integers(3, 9)), int(rng.choice([-1, 1]))
        for ox in range(w):
            lv[(y + (ox // 5)) % N, (x + ox) % N] = np.clip(lv[y, (x + ox) % N] + d, 1, 6)
    rng = np.random.default_rng(seed + 3)
    for _ in range(12):  # 금
        x, y = int(rng.integers(N)), int(rng.integers(N))
        for _t in range(int(rng.integers(8, 24))):
            lv[y % N, x % N] = 1
            y += 1; x += int(rng.integers(-1, 2))
    rgb = E.paint(lv, p)
    if bare:
        hole = blobs(seed + 5, 7, (0.8,), rough=6.0) > 0
        s, e = rows(seed + 6, 8, 11, 18, 1)
        rgb = np.where(hole[..., None], E.paint(slab(s, e, seed + 7), DAUB), rgb)
        # 벗겨진 자국은 벽 안으로 패인 자리: 위·왼 테는 그늘 두 줄, 아래 테는 빛 받은 회벽 단면(전에는 청회색 돌이라 벽에 물건이 붙은 것 같았다)
        for k in (2, 1):
            rgb[hole & ~np.roll(hole, k, 0)] = DAUB[1 if k == 2 else 0]
        rgb[hole & ~np.roll(hole, 1, 1)] = DAUB[0]
        rgb[~hole & np.roll(hole, 1, 0)] = p[6]
    return rgb


DAUB = pal("#4a3a28", "#5c4a34", "#756146", "#806b4e", "#8a7555", "#947e5d", "#9e8866")  # 회벽 밑 흙벽
PLAS = pal("#4e4433", "#7d6f53", "#988a68", "#aa9b77", "#b8a985", "#c5b794", "#d2c6a5")


def plaster():
    return plaster_p(PLAS, 161, True)


def plaster_in():
    return plaster_p(pal("#52473a", "#83745c", "#9b8c71", "#ab9c80", "#b8aa8d", "#c4b79b", "#d0c4aa"), 171, False)


# 지붕(그물 UV: 가로 = 처마 방향, 세로 = 물매 방향)

def shingle():
    """너와: 넓은 판자를 물매 방향으로 길게 겹친 지붕."""
    return grow(E.paint(planks_map(181, 8, 12, 34, True, (2, 3, 3, 4, 4, 5)), pal("#25160f", "#3a241a", "#4d3123", "#60402d", "#735039", "#866247", "#987457", "#a98667")), 182, 0.83, GREEN)


def tiles_map(seed, w, h, tones, ragged=2):
    """기와: 단마다 엇갈린 한 장씩 — 아랫변이 둥글게 들쭉날쭉, 먹선, 윗·왼 빛."""
    rng = np.random.default_rng(seed)
    lv = np.zeros((N, N), int)
    nr, nc = N // h, N // w
    for r in range(nr - 1, -1, -1):  # 아래 단부터 깔고 위 단이 덮는다
        for c in range(nc):
            x0 = c * w + (r % 2) * (w // 2) + int(rng.integers(-1, 2))
            y0 = r * h
            drop = int(rng.integers(0, ragged + 1))
            tone = int(rng.choice(tones))
            hh = h + 2 + drop
            for j in range(hh):
                for i in range(w):
                    if j == hh - 1 and i in (0, w - 1):
                        continue
                    v = tone
                    if i == w - 1 or j == hh - 1:
                        v = 0
                    elif i == 0 or j < 2:
                        v = tone + 1
                    elif j == hh - 2:
                        v = tone + 2
                    elif i == w - 2:
                        v = tone - 1
                    elif rng.random() < 0.12:
                        v = tone + int(rng.choice([-1, 1]))
                    lv[(y0 + j) % N, (x0 + i) % N] = np.clip(v, 0, 7)
    return lv


def tile():
    return E.paint(tiles_map(191, 8, 11, (3, 3, 4, 4, 5, 2)), pal("#3f1d18", "#653025", "#803f2f", "#99503a", "#ae6448", "#c17a5a", "#d2916e", "#dfa684"))


def slate():
    return grow(E.paint(tiles_map(195, 9, 10, (3, 3, 4, 2, 4)), pal("#1e2325", "#30383a", "#3f484a", "#4f585a", "#5f686a", "#71797a", "#858c8b", "#989e9b")), 196, 0.84, GREEN)


def thatch():
    """초가: 짚 다발 도장을 아래 단부터 겹쳐 찍어 층마다 들쭉날쭉한 끝과 깊은 그늘."""
    rng = np.random.default_rng(201)
    lv = np.zeros((N, N), int)
    tone = blobs(202, 5, (0.4, 0.72)) + 3
    LAY = 16
    for r in range(N // LAY - 1, -1, -1):
        y0 = r * LAY
        for x in range(0, N, 1):
            wob = int(2 * np.sin(x * 2 * np.pi / 64 + r) + 1.5 * np.sin(x * 2 * np.pi / 25.6 + r * 2))
            ln = LAY + 3 + wob + int(rng.integers(-2, 4))
            t = tone[y0, x] + int(rng.choice([-1, 0, 0, 0, 1]))
            for j in range(ln):
                v = t + (1 if j > ln * 0.55 else 0) - (2 if j < 4 else 0) - (1 if j < 7 else 0)
                if j == ln - 1:
                    v = t + 2
                lv[(y0 + j) % N, x] = np.clip(v, 1, 7)
            lv[(y0 + ln) % N, x] = 0
            if rng.random() < 0.6:
                lv[(y0 + ln + 1) % N, x] = 0
    for _ in range(1500):  # 짚 가닥
        x, y, h = int(rng.integers(N)), int(rng.integers(N)), int(rng.integers(3, 8))
        d = int(rng.choice([-1, 1]))
        for t in range(h):
            if lv[(y + t) % N, x] > 1:
                lv[(y + t) % N, x] = np.clip(lv[(y + t) % N, x] + d, 1, 7)
    return E.paint(lv, pal("#30231a", "#543f29", "#6e5538", "#866a48", "#9b7f59", "#ae936b", "#c0a77e", "#d0ba93"))


def stone_ids():
    """돌바닥 가장자리 자르기용 그림(terrain_blend.gd): R = 돌마다 난수, G·B = 이 도트에서 돌 가운데까지 도트(+128), A = 이음까지 거리 × 40."""
    src = {"cobble": lambda: stones(256, 21, sy=E.FLOOR_SY), "flag": lambda: stones(72, 13, sy=E.FLOOR_SY), "paver": lambda: rows(141, 20, 24, 26, 0)}
    for name, fn in src.items():
        s, e = fn()
        s = np.unique(s, return_inverse=True)[1].reshape(N, N)
        k = s.max() + 1
        cnt = np.bincount(s.ravel(), minlength=k)

        def mid(v):  # 이어 붙는 그림이라 원 위 평균
            t = v.ravel() * 2 * np.pi / N
            a = np.bincount(s.ravel(), np.sin(t), k) / cnt
            b = np.bincount(s.ravel(), np.cos(t), k) / cnt
            return np.mod(np.arctan2(a, b) * N / (2 * np.pi), N)[s]
        off = [np.mod(mid(v) - v + N / 2, N) - N / 2 for v in (xx, yy)]
        rnd = np.random.default_rng(907).permutation(k)[s] / max(k - 1, 1)
        im = np.stack([rnd * 255, off[0] + 128, off[1] + 128, 40 + np.clip(e, 0, 5) * 40], -1)
        Image.fromarray(np.clip(np.round(im), 0, 255).astype(np.uint8), "RGBA").save(os.path.join(OUT, name + "_id.png"))


ALL = ["grass", "grass_dry", "moss", "dirt", "gravel_road", "furrow", "flag", "cobble", "paver", "rock_top", "cave", "snow", "ice", "rock", "masonry", "ashlar",
       "block_top", "sandstone", "whitestone", "brick", "planks", "timber", "floorboard", "plaster", "plaster_in", "shingle", "tile", "slate", "thatch"]


def main():
    os.makedirs(OUT, exist_ok=True)
    only = sys.argv[sys.argv.index("--only") + 1].split(",") if "--only" in sys.argv else ALL
    done = []
    for n in only:
        rgb = np.asarray(globals()[n](), dtype=np.uint8)
        Image.fromarray(rgb, "RGB").convert("RGBA").save(os.path.join(OUT, n + ".png"))
        done.append(rgb)
    if "--only" not in sys.argv:
        stone_ids()
    if "--sheet" in sys.argv:
        im = Image.new("RGB", (6 * 330, ((len(done) + 5) // 6) * 330), (20, 20, 20))
        for i, rgb in enumerate(done):
            im.paste(Image.fromarray(rgb[:160, :160]).resize((320, 320), 0), ((i % 6) * 330, (i // 6) * 330))
        im.save(sys.argv[sys.argv.index("--sheet") + 1])
    print("먹선 재질 %d → %s" % (len(done), OUT))


if __name__ == "__main__":
    main()

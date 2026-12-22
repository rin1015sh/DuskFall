"""환경 재질 다시 그리기(2026-12-20 그래픽 재정립 B) — 바닥·벽 재질을 '덩이 먼저, 디테일은 드물게' 규칙으로.

python3 tools/art/make_env_textures.py [--out assets/ruin_tex] [--sheet <미리보기.png>]

그리는 공간: 화면 도트(유적 재질은 카메라 보는 방향 투영 — ruin_terrain.gdshader SCR_V). 바닥은 1칸 = 32 × 25도트라
둥근 돌은 세로로 눌러(0.78) 그리고, 벽 면은 1유닛 = 20줄이라 돌 단 높이 10줄 = 반 유닛.

규칙(docs/art/ART_DIRECTION.md 2절 '환경 재질 규칙'):
- 넓은 면은 큰 색 덩이(3~6칸) 2~3단계 — 가까운 단계끼리만. 홀로 선 1도트·잔 점무늬 없음(덩이 다듬기 majority).
- 돌은 크기 고르게(로이드 완화), 명도는 2가지(바탕 70%·밝은 돌 30%), 틈은 바탕보다 한 단계만 어둡게 1도트 + 아래쪽 1도트(돌 두께).
  손상(금)·이끼는 일부 돌에만(8%·6%).
- 풀은 날 3~5개 군집으로 칸마다 0.5개쯤, 꽃은 아주 드물게. 흙 자갈도 드물게.
- 쌓은 돌 벽: 단(줄)이 먼저 읽히게 — 돌마다 윗줄 1도트 밝게, 줄눈 한 단계 어둡게, 넓은 얼룩(풍화)은 여러 돌에 걸쳐 한 단계.
나뭇잎 판·담쟁이·나무껍질·새긴 돌은 tools/style_lab/ruin/make_ruin_textures.py 그대로.
"""
import os
import sys
import numpy as np
from PIL import Image

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
OUT = os.path.join(ROOT, "assets", "ruin_tex")
if "--out" in sys.argv:
    OUT = os.path.abspath(sys.argv[sys.argv.index("--out") + 1])
N = 256  # 8칸 폭(바닥은 세로 10.25칸)
FLOOR_SY = 1.0 / 0.780625  # 바닥: 화면 세로 1도트 = 세계 1/24.98 — 둥근 돌을 화면에서 눌러 그림


def hx(c):
    c = c.lstrip("#")
    return np.array([int(c[i:i + 2], 16) for i in (0, 2, 4)], np.uint8)


def pal(*cs):
    return np.stack([hx(c) for c in cs])


# 재질 팔레트(번호 = 쓰임). 단계 차이를 작게 — 넓은 면이 조용하도록
P = {
    "flag": pal("#4c544c", "#5d665a", "#646d61", "#6e776a", "#78816f", "#838b79", "#8e9583", "#68724a", "#5b6440"),  # 틈·메운 틈·돌 계단 5(그늘2·바탕·밝은 돌·빛)·이끼·이끼 그늘
    "cobble": pal("#4a463f", "#59554d", "#5f5b53", "#666259", "#6e6a60", "#79756a", "#847f73", "#636a45", "#565c3c"),
    "rock_top": pal("#43464a", "#54575a", "#5b5e60", "#626566", "#707371", "#58623f", "#4e5838"),
    "grass": pal("#3b4b26", "#4a5a2b", "#53642f", "#5b6c33", "#6d7d3a", "#86944a", "#b8a65a", "#a77a6a"),  # 그늘·어두운 덩이·바탕·밝은 덩이·날·끝·꽃1·꽃2
    "grass_dry": pal("#6b5f31", "#857840", "#918346", "#9d8e4c", "#ad9d56", "#c2b06a", "#7f8440", "#737839"),  # … 초록 덩이·초록 그늘
    "moss": pal("#2f4426", "#3e5329", "#465e2e", "#4d6631", "#5c7737", "#6f8a40", "#a49a58", "#000000"),
    "dirt": pal("#46392c", "#564736", "#5e4e3a", "#665540", "#8a7a5e", "#77664c", "#4e4032"),  # 그늘·어두운·바탕·밝은·자갈 위·자갈·자갈 그늘
    "rock": pal("#3c3d40", "#4b4c4f", "#55575a", "#5e6063", "#686a6b", "#75777a", "#67724c", "#535c3e", "#56585a"),  # 실금·깊은 요철·어두운 얼룩·바탕·밝은 얼룩·빛 요철·지의류·지의류 그늘·빗물 얼룩(큰 명암은 그물 음영)
    "masonry": pal("#4d554b", "#5e665a", "#646c5f", "#6c7466", "#747c6d", "#7f8777", "#8b9382", "#62703f", "#55613a"),  # 줄눈·메운 줄눈·돌 계단 5·이끼·이끼 그늘
}


# ── 바탕 도구 ─────────────────────────────────────

def fbm(cells, seed, octaves=2, n=N):
    """감기는 값 잡음 0~1(cells = 그림 폭에 든 잡음 칸 수 — 작을수록 덩이가 크다)."""
    rng = np.random.default_rng(seed)
    out = np.zeros((n, n), np.float32)
    amp, tot, c = 1.0, 0.0, cells
    for _ in range(octaves):
        g = rng.random((c, c)).astype(np.float32)
        t = np.arange(n) * c / n
        i0 = np.floor(t).astype(int)
        f = t - i0
        f = f * f * (3 - 2 * f)
        i1 = (i0 + 1) % c
        a = g[i0][:, i0] * (1 - f)[None, :] + g[i0][:, i1] * f[None, :]
        b = g[i1][:, i0] * (1 - f)[None, :] + g[i1][:, i1] * f[None, :]
        out += amp * (a * (1 - f)[:, None] + b * f[:, None])
        tot += amp
        amp *= 0.5
        c *= 2
    out /= tot
    return (out - out.min()) / max(out.max() - out.min(), 1e-6)


def majority(lv, r=1, passes=2):
    """덩이 다듬기: (2r+1)² 이웃 최빈값으로 — 들쭉날쭉한 경계와 홀로 선 도트를 없앤다."""
    for _ in range(passes):
        vals = np.unique(lv)
        cnt = np.zeros((len(vals),) + lv.shape, np.int16)
        for dy in range(-r, r + 1):
            for dx in range(-r, r + 1):
                sh = np.roll(np.roll(lv, dy, 0), dx, 1)
                for k, v in enumerate(vals):
                    cnt[k] += sh == v
        lv = vals[np.argmax(cnt, 0)]
    return lv


def warp(n, seed, amp=5.0, cells=24):
    """경계 거칠게: 잔 잡음만큼 자리를 비틀어 읽는다 — 매끈한 곡선(벡터 그림 느낌) 대신 도트 계단 경계."""
    wx = (fbm(cells, seed + 101, 1) - 0.5) * 2 * amp
    wy = (fbm(cells, seed + 102, 1) - 0.5) * 2 * amp
    yy, xx = np.mgrid[0:N, 0:N]
    return n[(yy + wy.astype(int)) % N, (xx + wx.astype(int)) % N]


def blobs(seed, cells, cuts, r=2, passes=3, rough=5.0):
    """큰 색 덩이: 잡음을 cuts 문턱으로 끊어 0,1,2… 단계, 경계 거칠게, 덩이 다듬기(r=1 — 작은 계단은 남김)."""
    n = warp(fbm(cells, seed), seed, rough) if rough > 0 else fbm(cells, seed)
    if rough > 0:
        r, passes = 1, 2
    lv = np.zeros((N, N), int)
    for c in cuts:
        lv += n > c
    return majority(lv, r, passes)


def stones(n, seed, sy=1.0, sx=1.0, relax=3):
    """고른 크기 돌(감기는 보로노이 + 로이드 완화): (돌 번호, 경계까지 거리)."""
    rng = np.random.default_rng(seed)
    g = int(round(np.sqrt(n)))
    pts = np.array([((i + 0.5 + (rng.random() - 0.5) * 0.8) / g, (j + 0.5 + (rng.random() - 0.5) * 0.8) / g)
                    for j in range(g) for i in range(g)], np.float32)
    yy, xx = np.mgrid[0:N, 0:N].astype(np.float32) / N
    for it in range(relax + 1):
        b1 = np.full((N, N), 9.0, np.float32)
        b2 = np.full((N, N), 9.0, np.float32)
        idx = np.zeros((N, N), int)
        for k, (px, py) in enumerate(pts):
            for ox in (-1, 0, 1):
                for oy in (-1, 0, 1):
                    d = np.sqrt(((xx - px - ox) * sx) ** 2 + ((yy - py - oy) * sy) ** 2)
                    m = d < b1
                    b2 = np.where(m, b1, np.minimum(b2, d))
                    idx = np.where(m, k, idx)
                    b1 = np.where(m, d, b1)
        if it == relax:
            break
        for k in range(len(pts)):  # 감기는 무게중심(원 평균)
            m = idx == k
            if m.any():
                for ax, src in ((0, xx), (1, yy)):
                    a = src[m] * 2 * np.pi
                    pts[k, ax] = (np.arctan2(np.sin(a).mean(), np.cos(a).mean()) / (2 * np.pi)) % 1.0
    return idx, (b2 - b1) * N / max(sx, sy)


def paint(lv, p):
    return p[np.clip(lv, 0, len(p) - 1)]


# 바닥 재질 색 맞춤(2026-12-20 사용자: 잔디와 몇몇 바닥의 명도·채도 차이가 인위적) — 재질마다 그림 전체 평균을
# 한 흙빛 계단 위 목표(Oklab 밝기 L·채도 C·색상 h)로 옮기고, 안쪽 명암 폭은 k배(덩이 구조는 그대로).
# 이웃하는 바닥끼리 밝기 차 0.05 안, 채도는 풀 쪽만 조금 높게 — 자연의 땅은 재질이 바뀌어도 밝기보다 색상이 먼저 바뀐다.
TARGET = {
    "grass": (0.48, 0.066, 120, 1.0), "grass_dry": (0.525, 0.064, 104, 0.8), "moss": (0.46, 0.06, 125, 1.0),
    "dirt": (0.455, 0.042, 78, 0.7), "flag": (0.55, 0.026, 118, 0.9), "cobble": (0.52, 0.022, 95, 0.95),
}


def _lin(c):
    return np.where(c <= 0.04045, c / 12.92, ((c + 0.055) / 1.055) ** 2.4)


def _srgb(l):
    l = np.clip(l, 0, 1)
    return np.where(l <= 0.0031308, l * 12.92, 1.055 * l ** (1 / 2.4) - 0.055)


_M1 = np.array([[0.4122214708, 0.5363325363, 0.0514459929], [0.2119034982, 0.6806995451, 0.1073969566], [0.0883024619, 0.2817188376, 0.6299787005]])
_M2 = np.array([[0.2104542553, 0.7936177850, -0.0040720468], [1.9779984951, -2.4285922050, 0.4505937099], [0.0259040371, 0.7827717662, -0.8086757660]])


def to_lab(rgb):
    return np.cbrt(_lin(rgb / 255.0) @ _M1.T) @ _M2.T


def from_lab(lab):
    return _srgb((lab @ np.linalg.inv(_M2).T) ** 3 @ np.linalg.inv(_M1).T) * 255.0


def harmonize(name, rgb):
    if name not in TARGET:
        return rgb
    tl, tc, th, k = TARGET[name]
    lab = to_lab(rgb.reshape(-1, 3).astype(np.float64))
    m = lab.mean(0)
    lab[:, 0] = tl + (lab[:, 0] - m[0]) * k
    tgt_ab = np.array([np.cos(np.radians(th)), np.sin(np.radians(th))]) * tc
    cm = np.hypot(m[1], m[2])
    sc = tc / max(cm, 1e-4)
    lab[:, 1:] = (lab[:, 1:] - m[1:]) * min(sc, 1.2) * 0.85 + tgt_ab  # 안쪽 색 차이는 조금 줄여서
    return np.clip(np.round(from_lab(lab)), 0, 255).reshape(rgb.shape)


def save(name, rgb, sheet):
    rgb = harmonize(name, rgb)
    Image.fromarray(rgb.astype(np.uint8), "RGB").convert("RGBA").save(os.path.join(OUT, name + ".png"))
    sheet.append((name, rgb))


def joints(idx, edge, lv, joint):
    """틈 1도트 + 돌 아래쪽 1도트(두께 그늘) — 같은 한 색."""
    gap = edge < 1.0
    below = (np.roll(idx, -1, 0) != idx) | (np.roll(idx, -2, 0) != idx) & (edge < 2.2)
    return np.where(gap | below, joint, lv)


def accents(idx, lv, edge, seed, moss_p, crack_p, moss=(3, 4), crack=0):
    """일부 돌에만 이끼(돌 한쪽 덩이)·금(짧은 꺾은선)."""
    rng = np.random.default_rng(seed)
    k = idx.max() + 1
    mo = rng.random(k) < moss_p
    cr = (rng.random(k) < crack_p) & ~mo
    mn = fbm(16, seed + 1)
    on = mo[idx] & (mn > 0.45) & (edge > 1.5)
    lv = np.where(on, np.where(mn > 0.7, moss[0], moss[1]), lv)
    for s in np.nonzero(cr)[0]:
        ys, xs = np.nonzero(idx == s)
        if len(ys) < 40:
            continue
        cy, cx = int(ys.mean()), int(xs.mean())
        x, y = cx - 4, cy
        for _ in range(9):
            if edge[y % N, x % N] > 2.0:
                lv[y % N, x % N] = crack
            x += 1
            y += int(rng.integers(-1, 2)) if rng.random() < 0.5 else 0
    return lv


def ticks(lv, seed, density, step, ok, zone_cut=0.45):
    """풀·흙 결: 2도트 세로 자국(그 자리 덩이보다 step 단계 — 덩이 색 표 안에서)을 넓은 잡음 마스크 안에만 드문드문.
    자국끼리 붙지 않게(이웃 2도트 비움) — 점무늬가 아니라 '결'로 읽히게 위아래 짝."""
    rng = np.random.default_rng(seed)
    zone = fbm(4, seed + 7) > zone_cut
    cnt = int(N * N * density)
    for _ in range(cnt):
        x, y = int(rng.integers(0, N)), int(rng.integers(0, N))
        if not (zone[y, x] and ok[y, x] and ok[(y - 1) % N, x]):
            continue
        v = lv[y, x] + step
        if v < 0:
            continue
        lv[y, x] = v
        lv[(y - 1) % N, x] = v
    return lv


def clumps(lv, seed, count, blade, tip, shadow, ok, hmin=2, hmax=4):
    """풀 군집: 날 3~5개(1도트 폭·2~4줄, 가운데가 높게) + 밑동 그늘 줄. ok = 놓아도 되는 곳."""
    rng = np.random.default_rng(seed)
    placed = []
    tries = 0
    while len(placed) < count and tries < count * 20:
        tries += 1
        x, y = int(rng.integers(0, N)), int(rng.integers(0, N))
        if not ok[y, x] or any(min(abs(x - a), N - abs(x - a)) < 10 and min(abs(y - b), N - abs(y - b)) < 8 for a, b in placed):
            continue
        placed.append((x, y))
        nb = int(rng.integers(3, 6))
        xs = sorted(rng.choice(np.arange(-3, 4), nb, replace=False))
        for i, ox in enumerate(xs):
            h = hmax - abs(ox) // 2 - int(rng.integers(0, 2))
            h = max(hmin, min(hmax, h))
            lean = int(np.sign(ox)) if abs(ox) >= 2 and rng.random() < 0.6 else 0
            for t in range(h):
                xx = (x + ox + (lean if t >= h - 1 else 0)) % N
                lv[(y - t) % N, xx] = tip if (t == h - 1 and h == hmax and i % 2 == 0) else blade
        for ox in range(xs[0] - 1, xs[-1] + 2):
            lv[(y + 1) % N, (x + ox) % N] = shadow
    return lv


def mounds(lv, seed, count, ok, up=1, rim=-1):
    """풀 둔덕(원래 키트 풀 그림의 결 — 사용자 결정 2026-12-19 '원래 쓰던 것과 같은 느낌'): 가로로 긴 둥근 덩이(8~16 × 4~7도트)를
    둘레보다 한 단계 밝게, 밑 가장자리 1도트는 한 단계 어둡게(덩이 아래 그늘) — 중간 크기 결이 넓은 풀밭을 비어 보이지 않게.
    한 단계씩만이라 자글거리지 않는다. 겹치지 않게 간격을 둔다."""
    rng = np.random.default_rng(seed)
    out = lv.copy()
    placed = []
    tries = 0
    while len(placed) < count and tries < count * 30:
        tries += 1
        x, y = int(rng.integers(0, N)), int(rng.integers(0, N))
        w, h = int(rng.integers(8, 17)), int(rng.integers(4, 8))
        if not ok[y, x] or any(min(abs(x - a), N - abs(x - a)) < (w + aw) // 2 + 3 and min(abs(y - b), N - abs(y - b)) < (h + ah) // 2 + 3
                               for a, b, aw, ah in placed):
            continue
        placed.append((x, y, w, h))
        base = int(lv[y, x])
        ph = rng.uniform(0, 6.283)
        for oy in range(-h // 2 - 1, h // 2 + 2):
            for ox in range(-w // 2 - 1, w // 2 + 2):
                a = np.arctan2(oy, ox)
                rr = 1.0 + 0.16 * np.sin(3 * a + ph)
                d = (ox / (w / 2)) ** 2 + (oy / (h / 2)) ** 2
                if d > rr * rr:
                    continue
                yy, xx = (y + oy) % N, (x + ox) % N
                below = ((ox / (w / 2)) ** 2 + ((oy + 1) / (h / 2)) ** 2) > rr * rr
                above = ((ox / (w / 2)) ** 2 + ((oy - 1) / (h / 2)) ** 2) > rr * rr
                out[yy, xx] = base + (rim if (below and oy > 0) else (up + 1 if (above and oy < 0 and abs(ox) < w // 3) else up))
    return out


# ── 재질 ─────────────────────────────────────

def stone_surface(sid, seed, alt_p, wear_cut, edge_top, edge_left, edge_bot, edge_right, joint, clean=False):
    """돌 겉(2026-12-20 퀄리티 업 — 돌을 한 색 판으로 칠하면 너무 단순했다): 계단 번호 2~6(그늘2·바탕 4·빛 6), 줄눈 0·메운 줄눈 1.
    돌마다 바탕/밝은 돌, 위·왼 테 1도트 빛, 아래·오른 테 그늘(아래는 2도트 — 돌 두께), 돌 안 낮은 대비 얼룩(10도트 덩이)·드문 홈,
    여러 돌에 걸친 풍화, 모서리 이 빠짐. 줄눈은 1도트, 일부는 흙·이끼로 메워 끊긴다(굵은 고른 선 없음). 모두 한 단계씩."""
    rng = np.random.default_rng(seed)
    k = sid.max() + 1
    v = np.where((rng.random(k) < alt_p)[sid], 1, 0)
    wear = fbm(3, seed + 9)
    per = np.array([wear[sid == s].mean() if (sid == s).any() else 1 for s in range(k)])
    v = np.where(per[sid] < wear_cut, v - 1, v)
    # clean(다듬은 돌 — 쌓은 돌·ashlar, 2026-12-20 사용자: 벽돌이 지저분): 얼룩은 넓고 드물게, 홈 없음 — 돌 한 장은 거의 한 색 + 테
    mot = warp(fbm(12 if clean else 26, seed + 11), seed + 12, 2.0)
    hi_c, lo_c = (0.8, 0.12) if clean else (0.68, 0.27)
    v = v + (mot > hi_c).astype(int) - (mot < lo_c).astype(int)
    if not clean:
        pits = (fbm(64, seed + 13, 1) > 0.86) & (rng.random(sid.shape) < 0.35)
        v = np.where(pits, v - 1, v)
    v = np.where(edge_top | edge_left, np.maximum(v, 0) + 1, v)
    v = np.where(edge_bot | edge_right, np.minimum(v, 0) - 1, v)
    lv = np.clip(4 + v, 2, 6)
    jf = fbm(10, seed + 14)
    lv = np.where(joint, np.where(jf > (0.82 if clean else 0.62), 1, 0), lv)
    return lv


def stone_floor(name, n, seed, alt_p, moss_p, crack_p, sheet):
    p = P[name]
    idx, edge = stones(n, seed, sy=FLOOR_SY)
    joint = edge < 1.0
    up = np.roll(idx, 1, 0) != idx
    lf = np.roll(idx, 1, 1) != idx
    dn = (np.roll(idx, -1, 0) != idx) | (np.roll(idx, -2, 0) != idx)
    rt = np.roll(idx, -1, 1) != idx
    inner = ~joint
    lv = stone_surface(idx, seed + 5, alt_p, 0.22, up & inner, lf & inner, dn & inner, rt & inner, joint)
    # 모서리 이 빠짐: 세 돌이 만나는 곳 둘레 1~2도트를 메운 줄눈 색으로
    nb = sum((np.roll(np.roll(idx, dy, 0), dx, 1) != idx).astype(int) for dy in (-2, 0, 2) for dx in (-2, 0, 2))
    lv = np.where((nb >= 5) & inner & (fbm(40, seed + 15, 1) > 0.45), 1, lv)
    lv = accents(idx, lv, edge, seed + 7, moss_p, crack_p, moss=(7, 8), crack=0)
    save(name, paint(lv, p), sheet)


def grass(name, seed, sheet, clump_n=56, flowers=5, mound_n=72):
    p = P[name]
    lv = blobs(seed, 4, (0.33, 0.68)) + 1  # 1 어두운·2 바탕·3 밝은 덩이(2~3칸)
    if name == "grass_dry":
        green = blobs(seed + 3, 4, (0.7,)) > 0
        lv = np.where(green, 6, lv)
    lv = mounds(lv, seed + 8, mound_n, (lv >= 1) & (lv <= 2))  # 1·2 위에 → 밝은 몸 2·3, 밑 그늘 0·1
    base_ok = (lv >= 1) & (lv <= 3)
    lv = ticks(lv, seed + 5, 0.03, 1, base_ok & (lv <= 2))   # 밝은 결(어두운·바탕 덩이 위)
    lv = ticks(lv, seed + 6, 0.02, -1, base_ok & (lv >= 2))  # 어두운 결(바탕·밝은 덩이 위)
    lv = clumps(lv, seed + 1, clump_n, 4, 5, 0, ok=(lv >= 2) & (lv != 6), hmax=4)
    if name == "grass_dry":
        lv = clumps(lv, seed + 2, clump_n // 3, 6, 6, 7, ok=lv == 6, hmax=3)
    rng = np.random.default_rng(seed + 4)
    for _ in range(flowers):
        x, y = int(rng.integers(0, N)), int(rng.integers(0, N))
        if name == "grass" and lv[y, x] in (1, 2, 3):
            lv[y, x] = 6 + int(rng.integers(0, 2))
            lv[(y + 1) % N, x] = 4
    save(name, paint(lv, p), sheet)


def moss(sheet):
    p = P["moss"]
    lv = blobs(51, 4, (0.35, 0.7)) + 1
    lv = ticks(lv, 55, 0.025, 1, (lv >= 1) & (lv <= 2))
    lv = clumps(lv, 52, 30, 4, 5, 0, ok=lv >= 2, hmax=3)
    save("moss", paint(lv, p), sheet)


def dirt(sheet):
    p = P["dirt"]
    lv = blobs(61, 3, (0.32, 0.7)) + 1
    damp = blobs(65, 14, (0.86,), rough=3.0) > 0  # 작은 어두운 얼룩(밟힌·젖은 곳) — 크면 칸 경계에서 곧게 잘린 어두운 판으로 보였다(2026-12-20)
    lv = np.where(damp & (lv == 3), 2, lv)  # 밝은 덩이만 한 단계(바탕보다 어두워지지 않게)
    lv = ticks(lv, 66, 0.015, 1, (lv >= 1) & (lv <= 2), zone_cut=0.5)
    rng = np.random.default_rng(62)
    placed = 0
    while placed < 16:  # 자갈: 칸 다섯에 하나 꼴, 4~6 × 3 — 윗줄 밝게·몸·아래 그늘 줄
        x, y = int(rng.integers(0, N)), int(rng.integers(0, N))
        w = int(rng.integers(4, 7))
        placed += 1
        for ox in range(1, w - 1):
            lv[y % N, (x + ox) % N] = 4
        for ox in range(w):
            lv[(y + 1) % N, (x + ox) % N] = 5
        for ox in range(1, w):
            lv[(y + 2) % N, (x + ox) % N] = 6
    save("dirt", paint(lv, p), sheet)


def rock_top(sheet):
    """바위 윗면(2026-12-22 다시 — 3칸짜리 큰 판 + 검은 금은 벽 윗면마다 회색 판으로 보였다): 낮은 턱이 겹친 바위 —
    잡음 등고선으로 끊은 넓은 단, 단마다 위 테 1도트 빛·아래 테 1도트 그늘, 드문 금과 흙 앉은 이끼 덩이."""
    p = P["rock_top"]
    n = warp(fbm(6, 81), 82, 4.0)
    step = majority(np.floor(n * 5).astype(int), 1, 2)
    tone = np.array([1, 2, 1, 3, 2])[np.clip(step, 0, 4)]
    hi = step > np.roll(step, 1, 0)      # 단의 위쪽 가장자리(해 쪽) 빛
    lo = step > np.roll(step, -1, 0)     # 단의 아래쪽 가장자리 그늘
    lv = np.where(hi, 3, np.where(lo, 0, tone))
    idx, edge = stones(26, 83, sy=FLOOR_SY, sx=0.8)
    lv = np.where((edge < 1.0) & (fbm(9, 84) > 0.62), 0, lv)  # 금은 일부만
    m = blobs(85, 5, (0.8,), r=2) > 0
    lv = np.where(m, np.where(fbm(14, 86) > 0.55, 5, 6), lv)
    save("rock_top", paint(lv, p), sheet)


def rock(sheet):
    """절벽 면 겉(세운 면 — 1유닛 20줄). 2026-12-20 다시: 큰 면 조각(보로노이)을 색만 바꿔 칠해 대각선 줄로 땅 나눈 그림이었다.
    바위 모양(어깨·골·단)은 그물(terrain_ruin._rock 볼록 판 + 매끈한 법선 → 셰이더 해 음영)이 맡고, 겉은 돌 결만:
    높이 잡음을 왼쪽 위 해로 비춘 잔 요철(돋을새김 — 곧은 선 없음), 짧은 실금 몇(세로 위주 비틀린 걸음, 왼쪽 1도트 빛),
    넓은 얼룩 2단계, 세로 빗물 얼룩, 지의류 점 덩이. 대비 낮게 — 큰 명암은 그물 음영."""
    p = P["rock"]
    rng = np.random.default_rng(72)
    # 넓은 얼룩(바탕 3 · 어두운 2 · 밝은 4)
    lv = np.full((N, N), 3, int)
    mot = warp(fbm(5, 71, 2), 70, 4.0)
    lv = np.where(mot < 0.3, 2, np.where(mot > 0.74, 4, 3))
    lv = majority(lv, 1, 2)
    # 잔 요철: 둥근 홈(어두운 덩이 + 위·왼 테 빛 — 해가 홈 안 아래쪽 벽을 비춤)과 돋은 혹(밝은 덩이 + 아래·오른 그늘 테).
    # 덩이는 비튼 잡음 문턱(4~6도트) — 돋을새김 한 줄씩은 대각 빗금이 되었다
    h = warp(fbm(36, 73, 2), 74, 3.0)
    pit = majority((h < 0.2).astype(int), 1, 1) > 0
    bump = majority((h > 0.84).astype(int), 1, 1) > 0
    sh = lambda m, dy, dx: np.roll(np.roll(m, dy, 0), dx, 1)
    lv = np.where(pit, np.maximum(lv - 1, 1), lv)
    lv = np.where(~pit & (sh(pit, -1, 0) | sh(pit, 0, -1)), np.minimum(lv + 1, 5), lv)  # 홈 위·왼 바깥 테
    lv = np.where(pit & ~sh(pit, -1, 0), 1, lv)  # 홈 바닥 아래 끝(그늘 깊음) — 윗벽 그늘
    lv = np.where(bump, np.minimum(lv + 1, 5), lv)
    lv = np.where(~bump & ~pit & (sh(bump, 1, 0) | sh(bump, 0, 1)), np.maximum(lv - 1, 1), lv)  # 혹 아래·오른 그늘
    # 실금: 세로 위주 걸음 6~18도트, 오른쪽 아래로 그늘(0), 왼쪽 1도트 빛(5)
    for _ in range(34):
        x, y = int(rng.integers(N)), int(rng.integers(N))
        ln = int(rng.integers(6, 19))
        horiz = rng.random() < 0.3
        for _k in range(ln):
            lv[y % N, x % N] = 0
            if lv[y % N, (x - 1) % N] not in (0,):
                lv[y % N, (x - 1) % N] = 5 if not horiz else lv[y % N, (x - 1) % N]
            if horiz:
                x += 1
                if rng.random() < 0.3:
                    y += int(rng.choice([-1, 1]))
                if lv[(y - 1) % N, x % N] != 0:
                    lv[(y - 1) % N, x % N] = 5
            else:
                y += 1
                if rng.random() < 0.35:
                    x += int(rng.choice([-1, 1]))
    # 지의류: 작은 덩이 드물게(밝은 이끼 + 그늘 한 도트 아래)
    li = warp(fbm(18, 79, 2), 75, 2.0)
    lich = majority((li > 0.86).astype(int), 1, 1) > 0
    lv = np.where(lich, 6, lv)
    lv = np.where(~lich & np.roll(lich, 1, 0), 7, lv)
    save("rock", paint(lv, p), sheet)


def ashlar(sheet):
    """다듬은 돌 겉(줄눈 없음 — 2026-12-20): 쌓은 돌 벽 그물(terrain_ruin._masonry)은 돌을 상자로 쌓아 틈이 줄눈이 된다.
    겉 그림에 줄눈이 또 있으면 상자 틈과 어긋난 두 겹 선이 되었다 — 겉은 얼룩·닳음·홈만(점 이끼도 잔무늬라 뺌)."""
    p = P["masonry"]
    idx, _ = stones(20, 95, sx=0.7, sy=1.4)  # 넓은 닳음 덩이
    no = np.zeros((N, N), bool)
    lv = stone_surface(idx, 96, 0.0, 0.2, no, no, no, no, no, clean=True)
    save("ashlar", paint(lv, p), sheet)


def block_top(sheet):
    """다듬은 돌 윗면(2026-12-20 — 옛 32도트 그림은 둘레 밝은 테가 세계 좌표로 1유닛마다 되풀이돼 갓돌·상자 윗면마다 돌 경계와 상관없는 밝은 줄이 생겼다):
    테 없이 밝은 바탕 + 넓은 낮은 대비 얼룩만 — 모서리는 그물(윗면·앞면 밝기 차)이 맡는다."""
    p = P["masonry"]
    idx, _ = stones(16, 99, sx=1.0, sy=1.0)
    no = np.zeros((N, N), bool)
    lv = stone_surface(idx, 100, 0.0, 0.18, no, no, no, no, no, clean=True)  # 앞면과 같은 단계(2026-12-20: 한 단계 밝으면 해 받는 윗면 음영과 겹쳐 앞면의 1.45배 — 갓돌·상자 윗면이 흰 띠로 떴다)
    save("block_top", paint(np.clip(lv, 2, 5), p), sheet)


def masonry(sheet):
    """쌓은 돌(세운 면 — 1유닛 20줄): 단 높이 13줄, 돌 너비 26~40, 단마다 엇갈림. 돌 겉은 stone_surface(돌마다 빛·그늘 테·얼룩·홈·풍화), 줄눈 1도트(일부 메움)."""
    p = P["masonry"]
    rng = np.random.default_rng(91)
    sid = np.zeros((N, N), int)
    rh, sn = 13, 0
    for r in range(N // rh + 1):
        x = -int(rng.integers(0, 14))
        while x < N:
            w = int(rng.integers(26, 41))
            y0, y1 = r * rh, min(N, r * rh + rh)
            for s_ in range(w):
                sid[y0:y1, (x + s_) % N] = sn
            sn += 1
            x += w
    yy = np.mgrid[0:N, 0:N][0]
    joint = ((yy % rh) == rh - 1) | (np.roll(sid, -1, 1) != sid)
    inner = ~joint
    up = (np.roll(sid, 1, 0) != sid) & inner
    lf = (np.roll(sid, 1, 1) != sid) & inner
    dn = ((yy % rh) == rh - 2) & inner
    rt = (np.roll(sid, -2, 1) != sid) & inner
    lv = stone_surface(sid, 92, 0.3, 0.2, up, lf, dn, rt, joint, clean=True)
    # 모서리 이 빠짐(돌 귀퉁이 1도트)
    corner = (up | dn) & (lf | rt) & (rng.random((N, N)) < 0.2)
    lv = np.where(corner, 1, lv)
    mo = rng.random(sn) < 0.1  # 이끼: 돌 열에 하나 — 돌 아래쪽 덩이
    mn = warp(fbm(30, 93), 94, 2.0)  # 덩이 모양(돌 한 장을 네모로 채우지 않게 — 돌 아래쪽에서 위로 들쭉날쭉)
    dep = (yy % rh) + (mn * 6).astype(int)
    lv = np.where(mo[sid] & (dep >= 12) & inner, np.where(mn > 0.6, 7, 8), lv)
    save("masonry", paint(lv, p), sheet)


def main():
    os.makedirs(OUT, exist_ok=True)
    sheet = []
    stone_floor("flag", 72, 13, 0.3, 0.06, 0.06, sheet)      # 판석: 1칸 안팎(49는 다리 판에서 큰 X자 선), 씨앗 13 = 네 돌 X 이음 가장 적음
    stone_floor("cobble", 196, 21, 0.3, 0.05, 0.0, sheet)    # 박석: 반 칸
    grass("grass", 31, sheet)
    grass("grass_dry", 41, sheet, clump_n=44, flowers=0)
    moss(sheet)
    dirt(sheet)
    rock_top(sheet)
    rock(sheet)
    masonry(sheet)
    ashlar(sheet)
    block_top(sheet)
    if "--sheet" in sys.argv:
        path = sys.argv[sys.argv.index("--sheet") + 1]
        im = Image.new("RGB", (5 * 520, 3 * 540), (20, 20, 20))
        for i, (n, rgb) in enumerate(sheet):
            im.paste(Image.fromarray(rgb.astype(np.uint8)).resize((512, 512), Image.NEAREST), ((i % 5) * 520, (i // 5) * 540))
        im.save(path)
    print("환경 재질 %d → %s" % (len(sheet), OUT))


if __name__ == "__main__":
    main()

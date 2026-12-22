"""건물·실내·지역 재질(2026-12-22 그래픽 전면 개선 A) — make_env_textures와 같은 규칙('덩이 먼저, 디테일은 드물게')로.

python3 tools/art/make_building_textures.py [--out assets/ruin_tex] [--sheet <미리보기.png>]

벽 재질: plaster(회벽) plaster_in(안벽) planks(세로 널) timber(들보) brick(벽돌) sandstone(누런 다듬은 돌) whitestone(흰 돌)
지붕(그물 UV — 가로 = 처마 방향, 세로 = 물매 방향): thatch(초가) shingle(너와) slate(돌기와) tile(붉은 기와)
바닥: floorboard(마루) paver(네모 포석) furrow(밭고랑) gravel_road(다진 자갈길) mosaic(무늬 바닥)
"""
import os
import sys
import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import make_env_textures as E  # noqa: E402 — 같은 도구(덩이·돌 겉·풀 군집)

N = E.N
pal, fbm, blobs, warp, paint = E.pal, E.fbm, E.blobs, E.warp, E.paint
yy, xx = np.mgrid[0:N, 0:N]


def grain(lv, seed, count, lo, hi, step, axis=1):
    """나뭇결: 결 방향(axis 1 = 가로)으로 긴 1도트 줄 — 드물게, 한 단계만."""
    rng = np.random.default_rng(seed)
    for _ in range(count):
        x, y, n = int(rng.integers(0, N)), int(rng.integers(0, N)), int(rng.integers(lo, hi))
        base = lv[y, x]
        for t in range(n):
            a, b = (y, (x + t) % N) if axis == 1 else ((y + t) % N, x)
            if lv[a, b] == base:
                lv[a, b] = max(1, base + step)
    return lv


def plaster(name, p, seed, bare):
    """회벽: 바탕 + 넓은 얼룩 두 단계 + 아래로 흐른 빗물 자국 몇 줄 + (bare) 떨어져 나가 속 벽돌이 보이는 덩이."""
    lv = blobs(seed, 4, (0.3, 0.74)) + 2  # 2 어두운·3 바탕·4 밝은
    rng = np.random.default_rng(seed)
    for _ in range(14):  # 빗물 자국(세로 2도트 폭)
        x, y, h = int(rng.integers(0, N)), int(rng.integers(0, N)), int(rng.integers(8, 20))
        for t in range(h):
            for w in range(2 if t < h * 0.6 else 1):
                lv[(y + t) % N, (x + w) % N] = max(2, lv[(y + t) % N, (x + w) % N] - 1)
    if bare:
        b = warp(fbm(6, seed + 5), seed + 6, 3.0)
        hole = E.majority((b > 0.83).astype(int), 1, 2) > 0
        row = yy // 5
        br = ((yy % 5) == 4) | (((xx + (row % 2) * 6) % 12) == 0)
        lv = np.where(hole, np.where(br, 5, 6), lv)
        edge = hole & ~np.roll(hole, 1, 0)
        lv = np.where(edge, 0, lv)
        lv = np.where(~hole & np.roll(hole, 1, 0), 4, lv)
    return paint(lv, p)


def boards(p, seed, wlo, whi, length, vertical, gap=0):
    """널: 줄마다 폭이 다르고 색이 한 단계씩 다른 판자, 이음 1도트, 못·옹이는 드물게."""
    rng = np.random.default_rng(seed)
    lv = np.zeros((N, N), int)
    a = 0
    while a < N:
        w = int(rng.integers(wlo, whi + 1))
        if N - a - w < wlo:
            w = N - a
        s = int(rng.integers(0, length))
        t = s
        while t < s + N:
            n = int(rng.integers(length // 2, length + 1))
            if s + N - t - n < length // 3:
                n = s + N - t
            tone = int(rng.choice([2, 3, 3, 3, 3, 4]))
            for k in range(n):
                q = (t + k) % N
                for j in range(w):
                    v = tone
                    if j == 0:
                        v = min(5, tone + 1)
                    if j == w - 1:
                        v = gap
                    if k == 0:
                        v = gap
                    y, x = ((q, a + j) if vertical else (a + j, q))
                    lv[y, x] = v
            t += n
        a += w
    lv = grain(lv, seed + 1, 150, 6, 18, -1, 0 if vertical else 1)
    return paint(lv, p)


def courses(p, seed, rh, wlo, whi, ragged, alt=0.3, lo_edge=1):
    """기와·너와: 아래 단이 위 단을 덮는 겹 — 단마다 엇갈린 조각, 아랫변 그늘 1도트, 윗변 밝게."""
    rng = np.random.default_rng(seed)
    lv = np.zeros((N, N), int)
    rows = N // rh
    wear = blobs(seed + 2, 4, (0.28, 0.78)) - 1
    for r in range(rows):
        y0 = r * rh
        x = 0
        off = int(rng.integers(0, whi))
        while x < N:
            w = int(rng.integers(wlo, whi + 1))
            if N - x - w < wlo:
                w = N - x
            tone = 3 + (1 if rng.random() < alt else 0) - (1 if rng.random() < alt * 0.4 else 0)
            drop = int(rng.integers(0, ragged + 1))
            worn = wear[(y0 + rh // 2) % N, (x + off + w // 2) % N]  # 얼룩은 조각 하나가 통째로 — 조각을 가르는 얼룩은 흐려 보였다
            for j in range(w):
                xk = (x + j + off) % N
                for k in range(rh):
                    v = tone + worn
                    if k == 1:
                        v += 1
                    if k >= rh - lo_edge - drop:
                        v = 1 if k >= rh - lo_edge else v - 1
                    if j == w - 1:
                        v = min(v, 1)
                    if k == 0:
                        v = 1 if drop else v
                    lv[(y0 + k) % N, xk] = v
            x += w
    return paint(np.clip(lv, 0, len(p) - 1), p)


def thatch(p, seed):
    """초가: 물매 방향 짚 결 + 12줄마다 겹 끝이 들쭉날쭉한 층 그늘."""
    lv = blobs(seed, 5, (0.3, 0.72)) + 2
    n = fbm(48, seed + 3, 1)
    lay = (yy + (n * 5).astype(int)) % 32
    lv = np.where(lay == 0, 0, np.where(lay == 1, 1, np.where(lay == 2, 1, lv)))
    lv = np.where((lay == 4) | (lay == 5), np.minimum(lv + 1, 5), lv)
    rng = np.random.default_rng(seed + 4)
    for _ in range(900):
        x, y, h = int(rng.integers(0, N)), int(rng.integers(0, N)), int(rng.integers(3, 8))
        s = int(rng.choice([-1, 1]))
        for t in range(h):
            q = (y + t) % N
            if lay[q, x] > 5:
                lv[q, x] = np.clip(lv[q, x] + s, 1, 5) if t == 0 or lv[(q - 1) % N, x] != lv[q, x] else lv[q, x]
                s = 0 if t == 0 else s
        s = int(rng.choice([-1, 1]))
        for t in range(h):
            q = (y + t) % N
            if lay[q, x] > 5:
                lv[q, x] = 2 if s < 0 else 4
    return paint(np.clip(lv, 0, 5), p)


def block_wall(p, seed, rh, wlo, whi):
    """다듬은 돌 벽(색 다른 쌓은 돌): masonry와 같은 돌 겉, 단 높이·돌 폭만 다르게."""
    rng = np.random.default_rng(seed)
    sid = np.zeros((N, N), int)
    sn = 0
    for r in range((N + rh - 1) // rh):
        x = -int(rng.integers(0, wlo))
        while x < N:
            w = int(rng.integers(wlo, whi + 1))
            for s_ in range(w):
                sid[r * rh:min(N, r * rh + rh), (x + s_) % N] = sn
            sn += 1
            x += w
    bot = (yy % rh) == rh - 1
    joint = bot | (np.roll(sid, -1, 1) != sid)
    inner = ~joint
    lv = E.stone_surface(sid, seed + 1, 0.28, 0.2, (np.roll(sid, 1, 0) != sid) & inner, (np.roll(sid, 1, 1) != sid) & inner,
                         ((yy % rh) == rh - 2) & inner, (np.roll(sid, -2, 1) != sid) & inner, joint, clean=True)
    return paint(lv, p)


def paver(p, seed, mosaic=False):
    """네모 포석(가로 1칸·세로 1칸 = 32 × 25.6줄 — 10줄로 감김): 모서리 닳음, 무늬 바닥이면 마름모·두 색."""
    rows = np.floor(yy / 25.6).astype(int)
    ry = yy - np.floor(rows * 25.6).astype(int)
    if mosaic:
        cx, cy = (xx % 64) - 31.5, ((yy % 51.2) - 25.6) * 1.25
        d = np.abs(cx) + np.abs(cy)
        ring = np.maximum(np.abs(cx), np.abs(cy))
        lv = np.where(d < 9, 5, np.where(d < 11, 0, np.where(d < 24, 3, np.where(d < 26, 0, np.where(ring > 30, 0, 4)))))
        w = blobs(seed, 4, (0.24,)) == 0
        lv = np.where(w & (lv > 1), lv - 1, lv)
        n = fbm(40, seed + 2, 1) > 0.9
        lv = np.where(n & (lv > 0), 1, lv)
        return paint(lv, p)
    sid = rows * 8 + (xx + (rows % 2) * 16) % N // 32
    lx = (xx + (rows % 2) * 16) % 32
    joint = (ry == 0) | (lx == 0)
    inner = ~joint
    lv = E.stone_surface(sid, seed, 0.3, 0.2, (ry == 1) & inner, (lx == 1) & inner, (np.roll(ry, -1, 0) == 0) & inner, (lx == 31) & inner, joint)
    return paint(lv, p)


def furrow(p, seed):
    """밭고랑: 가로 이랑 16줄(둑 밝은 윗면 → 골 그늘), 결이 조금 굽고, 이랑 위에 시든 포기 드문드문."""
    n = fbm(8, seed)
    y2 = (yy + (n * 5).astype(int)) % 16
    lv = np.where(y2 < 2, 4, np.where(y2 < 8, 3, np.where(y2 < 11, 2, np.where(y2 < 14, 0, 1))))
    rng = np.random.default_rng(seed + 1)
    for _ in range(60):
        x, y = int(rng.integers(0, N)), int(rng.integers(0, N))
        if y2[y, x] not in (2, 3, 4):
            continue
        for ox, h in ((-2, 3), (-1, 5), (0, 6), (1, 4), (2, 2)):
            for t in range(h):
                lv[(y - t) % N, (x + ox + (np.sign(ox) if t > 2 else 0)) % N] = 6 if t > 1 else 5
    return paint(lv, p)


def gravel(p, seed):
    """다진 자갈길: 흙 바탕 덩이 + 납작한 돌(윗면·아래 그늘) 드문 무리."""
    lv = blobs(seed, 4, (0.33, 0.7)) + 1
    rng = np.random.default_rng(seed + 1)
    zone = fbm(5, seed + 2)
    done = []
    for _ in range(900):
        x, y = int(rng.integers(0, N)), int(rng.integers(0, N))
        if zone[y, x] < 0.55 or any(min(abs(x - a), N - abs(x - a)) < 11 and min(abs(y - b), N - abs(y - b)) < 8 for a, b in done):
            continue
        done.append((x, y))
        w, h = int(rng.integers(5, 10)), int(rng.integers(3, 6))
        for oy in range(h + 1):
            for ox in range(w):
                if (ox in (0, w - 1)) and oy in (0, h):
                    continue
                lv[(y + oy) % N, (x + ox) % N] = 0 if oy == h else (5 if oy == 0 and ox > 1 else 4)
    return paint(lv, p)


def glass(lit):
    """창유리: 납선 마름모 + 위쪽 밝은 조각(불 켜지면 따뜻한 빛)."""
    p = pal("#1b2226", "#26343b", "#30434b", "#48606a") if not lit else pal("#5a3a20", "#b97a35", "#dba04c", "#f3cd7e")
    d = ((xx + yy) % 8 == 0) | ((xx - yy) % 8 == 0)
    n = fbm(24, 361, 1)
    return paint(np.where(d, 0, np.where(n > 0.66, 3, np.where(n > 0.3, 2, 1))), p)


def close_courses(im, rh):
    """겹 높이로 256이 나누어떨어지지 않아 남은 줄(어두운 띠 — 지붕에 긴 검은 줄로 보였다)을 없애고, 모자란 줄은 겹마다 가운데 한 줄씩 늘려 채운다."""
    n = 256 // rh
    left = 256 - n * rh
    rows = []
    for k in range(n):
        r = list(range(k * rh, (k + 1) * rh))
        if left and k * left // n != (k + 1) * left // n:
            r.insert(rh // 2, r[rh // 2])
        rows += r
    return im[rows]


def main():
    out = E.OUT
    os.makedirs(out, exist_ok=True)
    T = {
        "plaster": plaster("plaster", pal("#4f463a", "#75694f", "#877a5f", "#968a6d", "#a2967a", "#5e4a3c", "#7c5a48"), 201, True),
        "plaster_in": plaster("plaster_in", pal("#40392f", "#5e5445", "#6d6250", "#7a6f5b", "#857a65", "#54453a", "#6b5143"), 211, False),
        "planks": boards(pal("#372d23", "#43382b", "#524535", "#5a4b39", "#62533f", "#6e5e48"), 221, 7, 11, 200, True),
        "timber": boards(pal("#31271d", "#3a2e23", "#463829", "#4f4030", "#594837", "#655340"), 231, 5, 8, 128, False, 1),
        "brick": block_wall(pal("#5d483e", "#684f44", "#70564a", "#785c4e", "#7f6253", "#866858", "#8d6f5e"), 241, 7, 12, 17),
        "sandstone": block_wall(pal("#5a4f3a", "#6a5e46", "#786b50", "#86785a", "#908263", "#9d8f6e", "#aa9c7a"), 251, 12, 22, 34),
        "whitestone": block_wall(pal("#5f6463", "#717774", "#7f8582", "#8e948f", "#989e98", "#a6aba4", "#b3b7af"), 261, 14, 28, 42),
        "thatch": thatch(pal("#3c3222", "#564930", "#6b5c3c", "#7b6b46", "#8a7950", "#9a895d"), 271),
        "shingle": courses(pal("#292520", "#38332b", "#494237", "#575043", "#645c4e", "#726a5a"), 281, 10, 8, 14, 1, 0.18),
        "slate": courses(pal("#252b31", "#333b42", "#414b53", "#4c5760", "#57636c", "#64717a"), 291, 9, 10, 14, 0, 0.22),
        "tile": courses(pal("#36201b", "#4d2e26", "#663d31", "#77493a", "#865543", "#95634f"), 301, 9, 7, 9, 0, 0.2),
        "floorboard": boards(pal("#2f261c", "#41352a", "#554536", "#604f3d", "#6b5945", "#786550"), 311, 6, 8, 110, False),
        "paver": paver(pal("#454a47", "#555b56", "#626862", "#6d736c", "#767c74", "#81877e", "#8c9288"), 321),
        "mosaic": paver(pal("#4c504e", "#61645e", "#5b6563", "#66716e", "#7b7b6e", "#8c7b5b"), 331, True),
        "furrow": furrow(pal("#3a2f24", "#443829", "#54452f", "#604f37", "#6d5b41", "#5c5a2e", "#7d7840"), 341),
        "gravel_road": gravel(pal("#433a2e", "#574b3b", "#615443", "#6a5d4a", "#716756", "#7e7462"), 351),
        "glass": glass(False),
        "glass_lit": glass(True),
    }
    for k, im in T.items():
        if k in ("shingle", "slate", "tile"):
            im = close_courses(im, {"shingle": 10}.get(k, 9))
        Image.fromarray(im.astype(np.uint8), "RGB").convert("RGBA").save(os.path.join(out, k + ".png"))
    if "--sheet" in sys.argv:
        o = Image.new("RGB", (4 * 262, 5 * 262))
        for i, (k, im) in enumerate(T.items()):
            o.paste(Image.fromarray(im.astype(np.uint8)), ((i % 4) * 262, i // 4 * 262))
        o.save(sys.argv[sys.argv.index("--sheet") + 1])
    print("건물 재질 %d → %s" % (len(T), out))


if __name__ == "__main__":
    main()

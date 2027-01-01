"""먹선 화풍 덩굴·이끼·벽 뿌리·선반 버섯·가시나무 움직임(2026-12-24 비주얼 개편). make_ink_cave.py 다음에 돌린다(같은 시트의 같은 칸에 이어 그림).

옛 그림은 잎을 얼룩무늬처럼 뿌려 형태가 없었다 → 덩굴은 줄기에 잎이 어긋나 달리고, 이끼는 두께가 있는 방석, 벽 뿌리는 굽은 관으로.
python3 tools/art/make_ink_wild.py
"""
import json
import os
import numpy as np
from PIL import Image
import ink_broad as B
import ink_tree as T
from make_ink_cave import CAP, GLOW_V
from make_ink_flora import BARK, BARK_GREY, LEAF, OUT, Pic, ROOT, bare, pal
from make_ink_ground import MOSS, STONE

IVY = LEAF["deep"]
DRY = LEAF["olive"]


def hang(w, h, ox, oy, seed, n, dead=False, lo=0.45):
    p = Pic(w, h, seed)
    r = p.r
    for i in r.permutation(n):  # 뒤 덩굴은 어둡게 먼저
        x = 4 + (i + 0.5) / n * (w - 8) + r.uniform(-1.5, 1.5)
        T.vine(p, x, 0, h * lo + h * (0.97 - lo) * ((i * 0.618 + 0.35) % 1), DRY if dead else IVY, BARK_GREY if dead else BARK, 0.4 if dead else 1.0, 2.6, not dead and w > 20)
    if not dead:
        B.clump(p, [(4 + (i + 0.5) / n * (w - 8), 1, r.uniform(0, 2), min(w / n * 0.75 + 2, 3 + (i + 0.5) / n * (w - 8), w - 5 - (i + 0.5) / n * (w - 8)), 5 + 3 * ((i * 0.618) % 1)) for i in range(n)], IVY, "bush", 3.4)  # 매달린 자리의 잎 뭉치
    return p


def ivy(w, h, ox, oy, seed):
    """땅에서 타고 오르는 담쟁이: 밑이 무성하고 위로 갈래가 뻗는다."""
    p = Pic(w, h, seed)
    r = p.r
    tips = []
    for i in range(5):
        q = T.curve(r, w * (0.2 + 0.15 * i), h - 1, -np.pi / 2 + (i - 2) * 0.16, h * r.uniform(0.62, 0.95), 0.35, 26)
        q[:, 0] = w / 2 + np.tanh((q[:, 0] - w / 2) / (w * 0.42)) * (w * 0.42)  # 칸 가장자리에서 곧은 줄로 눌리지 않게
        T.tube(p, q, 2.6, 1.0, BARK, 0.6, ridge=0)
        tips.append(q)
    for q in tips:
        for j in range(4, len(q)):
            t = j / len(q)
            if r.random() < 1.1 - t * 0.35:
                for s in (-1, 1):
                    T.sprig(p, round(q[j][0] + s * r.uniform(1.5, 3.5)), round(q[j][1] + r.uniform(-1, 1)), 3.2 - s * 0.8 + t, IVY, 2 if t < 0.75 else 1)
    B.clump(p, [(w * 0.32, h * 0.86, 2, w * 0.2, h * 0.1), (w * 0.68, h * 0.89, 3, w * 0.18, h * 0.08), (w * 0.5, h * 0.68, 0, w * 0.17, h * 0.1), (w * 0.36, h * 0.5, 0, w * 0.13, h * 0.06)], IVY, "bush")
    return p


def cushion(w, h, seed, pal, blobs, squash=0.7):
    """이끼 방석: 낮은 둔덕 몇 개가 이어지고 가장자리는 얇게 부서진다."""
    p = Pic(w, h, seed)
    r = p.r
    yy, xx = np.mgrid[0:h, 0:w] + 0.5
    f = np.full((h, w), -1.0)
    for x, y, s in blobs:
        d = 1 - np.hypot((xx - x * w) / (s * w), (yy - y * h) / (s * h * 1.15))
        f = np.maximum(f, d)
    n, fine = T.vnoise(r, w, h, 6), T.vnoise(r, w, h, 2.5)
    edge = np.minimum(np.minimum(xx, w - xx), np.minimum(yy, h - yy))
    top = f + n * 0.24 + fine * 0.14 - np.clip(1 - edge / 4, 0, 1) * 0.8
    m = top > 0.16
    z = np.clip(top, 0, 0.5) * 9 + fine * 0.9 + n * 0.8  # 가장자리만 도톰하고 가운데는 판판한 방석
    gy, gx = np.gradient(z)
    # 도드라진 작은 송이: 고른 간격으로 밝은 점과 그 밑 그늘
    spots = np.zeros((h, w))
    for yy0 in np.arange(1, h, 3.2):
        for xx0 in np.arange(r.uniform(0, 4), w, 4.4):
            a, b = int(xx0 + r.uniform(-1, 1)), int(yy0 + r.uniform(-1, 1))
            for ox, oy, v in ((0, 0, 1.3), (1, 0, 0.8), (-1, 0, 0.6), (0, 1, -0.9), (1, 1, -1.2)):
                if 0 <= a + ox < w and 0 <= b + oy < h:
                    spots[b + oy, a + ox] = v
    for y, x in zip(*np.nonzero(m)):
        lv = 3.5 + (gx[y, x] * 0.62 + gy[y, x] * 0.72) * 1.5 + spots[y, x]
        if y + 1 < h and not m[y + 1, x]:
            lv = min(lv, 1.2)
        p.dot(x, y, pal[int(np.clip(round(lv), 0, 7))])
    return p


# 바닥 이끼는 풀색 안에서 네 단만(2027-01-01 — 밝은 MOSS는 화면 보정을 지나면 형광 판이 된다). 벽 이끼는 그대로 MOSS
FLOOR_MOSS = pal("#202c19", "#2b3a20", "#374826", "#43552c")
FLOOR_DRY = pal("#332c1b", "#443a22", "#554829", "#665733")


def patch(w, h, ox, oy, seed, col=FLOOR_MOSS):
    """바닥 이끼: 판 하나가 아니라 크기가 다른 얇은 방석 무리. 가운데는 이어지고 가장자리로 갈수록 작게 떨어져 풀 사이로 사라진다."""
    p = Pic(w, h, seed)
    r = p.r
    yy, xx = np.mgrid[0:h, 0:w] + 0.5
    n = T.vnoise(r, w, h, 5)
    n = (n - n.mean()) / n.std()
    z = np.zeros((h, w))
    for i in range(13):  # 큰 것 둘은 가운데, 작은 것은 바깥으로 흩어진다
        k = i / 12
        a, far = i * 2.4 + r.uniform(-0.4, 0.4), 0.10 + k * 0.30
        x, y, s = w * (0.5 + np.cos(a) * far), h * (0.5 + np.sin(a) * far), w * (0.17 - 0.12 * k ** 0.6)
        d = 1 - ((xx - x) / s) ** 2 - ((yy - y) / (s * 0.62)) ** 2 + n * 0.16
        z = np.maximum(z, np.sqrt(np.clip(d, 0, 1)) * s * 0.5)  # 방석마다 제 둥근 등
    m = open_up(z > 0.4)
    gy, gx = np.gradient(z)
    lit = gx * 0.8 + gy  # 왼쪽 위를 보는 면이 밝다
    for y, x in zip(*np.nonzero(m)):
        lv = 2 if lit[y, x] > -0.12 else 1
        if y + 1 < h and not m[y + 1, x] or x + 1 < w and not m[y, x + 1]:
            lv = 0
        elif lit[y, x] > 0.42:
            lv = 3
        p.dot(x, y, col[lv])
    # 사이사이 삐져나온 풀잎: 판의 윤곽을 끊는다
    ys, xs = np.nonzero(m)
    for i in r.choice(len(xs), max(4, len(xs) // 90), replace=False):
        for j in range(int(r.integers(2, 5))):
            if ys[i] - j > 0:
                p.dot(xs[i], ys[i] - j, col[3 if j else 1])
    return p


def open_up(m):
    """2×2보다 작은 점과 실 가닥을 지운다(외톨이 도트 없음)."""
    q = np.pad(m, 1)
    c = q[:-1, :-1] & q[1:, :-1] & q[:-1, 1:] & q[1:, 1:]
    return (c[1:, 1:] | c[:-1, 1:] | c[1:, :-1] | c[:-1, :-1])


def wall_moss(w, h, ox, oy, seed, side):
    """벽 이끼: base = 땅에서 올라옴, top = 위에서 흘러내림."""
    r = np.random.default_rng(seed)
    y = {"base": 0.95, "top": 0.05, "patch": 0.45}[side]
    return cushion(w, h, seed, MOSS, [((i + 0.5) / 5, y + (0 if side != "patch" else r.uniform(-0.2, 0.2)), r.uniform(0.24, 0.62 if side != "patch" else 0.36)) for i in range(5)])


def wall_roots(w, h, ox, oy, seed):
    """벽 틈에서 터져 나온 뿌리: 위 틈에서 갈라져 벽을 타고 내려와 땅으로 눕는다."""
    p = Pic(w, h, seed)
    r = p.r
    cx = w * 0.5
    for i in range(9):  # 갈라진 틈(어두운 돌 금)
        a = r.uniform(0, 6.28)
        q = T.curve(r, cx, h * 0.14, a, w * r.uniform(0.08, 0.2), 0.5, 8)
        T.tube(p, q, 2.4, 1.0, STONE[:4], 1.4, ridge=0)
    n = 6
    for i in (0, 5, 1, 4, 2, 3):
        t = np.clip((i + 0.5) / n * 2 - 1 + r.normal(0, 0.12), -0.95, 0.95)
        y1 = h - 2 - abs(t) * 2
        q = np.array([(cx + t * 2, h * 0.12), (cx + t * w * 0.62 + r.normal(0, 4), h * r.uniform(0.2, 0.42)), (cx + t * w * 0.2 + r.normal(0, 6), h * r.uniform(0.6, 0.8)), (cx + t * w * 0.49, y1)])
        s = np.linspace(0, 1, 20)[:, None]
        q = (1 - s) ** 3 * q[0] + 3 * s * (1 - s) ** 2 * q[1] + 3 * s * s * (1 - s) * q[2] + s ** 3 * q[3]
        q[:, 0] = np.clip(q[:, 0], 2, w - 3)
        T.tube(p, q, 6.2 - abs(t) * 1.8, 2.0, BARK, 0.9 if t > 0.3 else 0.1, ridge=0.8)
        for f in (0.45, 0.7):  # 잔뿌리
            b = q[int(f * 19)]
            T.tube(p, T.curve(r, b[0], b[1], np.pi / 2 + t * 0.6 + r.normal(0, 0.4), h * 0.2, 0.4, 8), 1.8, 1.0, BARK, 0.8, ridge=0)
    return p


def shelf(w, h, ox, oy, seed):
    """나무·벽에 붙은 선반 버섯: 반달 갓 층층이 — 윗면 나이테 줄, 밑면은 옅은 살."""
    p = Pic(w, h, seed)
    r = p.r
    for i in range(4):
        x, y, a = w * (0.5 + 0.17 * (-1) ** i), h * (0.2 + 0.22 * i), w * r.uniform(0.26, 0.36)
        for yy in range(-3, 6):
            for xx in range(-int(a), int(a) + 1):
                u = xx / a
                rim = 3.6 * np.sqrt(max(0, 1 - u * u))
                if yy <= rim and yy > -2.2 * np.sqrt(max(0, 1 - u * u)):
                    band = int((yy + 2.5) * 1.1 + abs(u) * 2)
                    p.dot(x + xx, y + yy, CAP[int(np.clip((5 if band % 2 else 4) - u * 1.2, 0, 6))])
                elif rim < yy <= rim + 1.6 and abs(u) < 0.9:
                    p.dot(x + xx, y + yy, CAP[6 if yy <= rim + 0.8 else 1])
    return p


def fit(w, h, ox, oy, draw, seed, size):
    """장면마다 칸이 조금 달라도 나무는 하나: 같은 판에 그려 발 자리에 맞춰 자른다."""
    W, H, FX, FY = size
    p = draw(W, H, FX, FY)
    q = Pic(w, h, seed)
    dx, dy = int(round(ox)) - FX, int(round(oy)) - FY
    ys, xs = np.mgrid[max(0, dy):min(h, H + dy), max(0, dx):min(w, W + dx)]
    q.c[ys, xs], q.a[ys, xs] = p.c[ys - dy, xs - dx], p.a[ys - dy, xs - dx]
    return q


def thorn_stir(w, h, ox, oy, i):
    """바람에 흔들리는 덩굴 가시나무(네 장면): 나무는 그대로, 늘어진 덩굴만 흔들린다."""
    def draw(W, H, X, Y):
        p = bare(W, H, X, Y, 64, BARK_GREY, 7.0)
        ys, xs = np.nonzero(p.a[: int(Y * 0.5)] > 200)
        r = np.random.default_rng(640)
        for j in r.integers(0, len(ys), 9):
            p.r = np.random.default_rng(int(j))
            T.vine(p, xs[j], int(ys[j]), int(ys[j]) + int(p.r.integers(12, 28)), LEAF["pine"], BARK, 1.0, 1.5, False, (0, 0.7, 0, -0.7)[i])
        return p
    return fit(w, h, ox, oy, draw, 64, (68, 106, 25, 92))


def thorn_glow(w, h, ox, oy, i):
    """속이 보랏빛으로 숨쉬는 가시나무: 줄기 골을 따라 빛이 흐른다."""
    def draw(W, H, X, Y):
        p = bare(W, H, X, Y, 65, BARK_GREY, 7.0)
        n = T.vnoise(np.random.default_rng(650), W, H, 6)
        l = p.c.astype(int).sum(-1)
        k = (1.0, 1.7, 2.4, 1.7)[i]
        for y, x in zip(*np.nonzero((p.a > 200) & (l < 230) & (np.arange(H)[:, None] > H * 0.34))):
            if n[y, x] > 0.05:
                p.c[y, x] = GLOW_V[int(np.clip(round(1.6 + k + n[y, x] * 2.4), 1, 6))]
        return p
    return fit(w, h, ox, oy, draw, 65, (82, 124, 25, 110))


JOBS = {
    "nature": [("vines", v, 0, lambda *z, s=s, n=n, d=d: hang(*z, s, n, d)) for v, s, n, d in (("hang_short", 401, 4, False), ("hang_mid", 402, 5, False), ("hang_long", 403, 5, False), ("dead", 404, 4, True))]
    + [("vines", "ivy_a", 0, lambda *z: ivy(*z, 405)), ("vines", "ivy_b", 0, lambda *z: ivy(*z, 406))]
    + [("moss_patch", v, 0, lambda *z, s=s: patch(*z, s)) for v, s in (("a", 411), ("b", 412), ("c", 413), ("d", 414))]
    + [("moss_patch", "dry", 0, lambda *z: patch(*z, 415, FLOOR_DRY))]
    + [("wall_moss", v, 0, lambda *z, s=s, k=k: wall_moss(*z, s, k)) for v, s, k in (("base_a", 421, "base"), ("base_b", 422, "base"), ("top_a", 423, "top"), ("top_b", 424, "top"), ("patch", 425, "patch"))]
    + [("wall_roots", v, 0, lambda *z, s=s: wall_roots(*z, s)) for v, s in (("a", 431), ("b", 432), ("c", 433))]
    + [("mushroom_shelf", v, 0, lambda *z, s=s: shelf(*z, s)) for v, s in (("a", 441), ("b", 442))],
    "flora": [("tree_thorn", "stir", i, lambda *z, i=i: thorn_stir(*z, i)) for i in range(4)] + [("tree_thorn", "glow", i, lambda *z, i=i: thorn_glow(*z, i)) for i in range(4)],
}


def main():
    kit = json.load(open(os.path.join(ROOT, "assets", "dungeon_kit", "kit.json"), encoding="utf-8"))["assets"]
    for sheet, jobs in JOBS.items():
        dst = os.path.join(OUT, sheet + ".webp")
        im = Image.open(dst).convert("RGBA")
        for aid, v, i, fn in jobs:
            x, y, w, h, ox, oy = (int(q) for q in kit[aid]["variants"][v]["frames"][i])
            im.paste((0, 0, 0, 0), (x, y, x + w, y + h))
            im.paste(fn(w // 2, h // 2, ox / 2, oy / 2).image().resize((w // 2 * 2, h // 2 * 2), Image.NEAREST), (x, y))
        im.save(dst, lossless=True, quality=100, method=4)
    print("먹선 덩굴·이끼·벽 뿌리 →", OUT)


if __name__ == "__main__":
    main()

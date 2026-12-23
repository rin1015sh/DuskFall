"""먹선 화풍 나무·덤불(2026-12-22 그래픽 전면 개편) — 잎을 한 장씩 찍어 뭉치를 만들고, 줄기는 굽이치는 가지로.

python3 tools/art/make_ink_flora.py [--sheet <미리보기.png>]

키트 시트(assets/pixel_kit/flora.webp·flora_red.webp)를 바탕으로 아래 JOBS의 칸만 새 그림으로 바꿔 assets/ink_kit/에 둔다.
칸 크기·발 자리(kit.json)는 그대로라 배치·그림자·충돌은 안 바뀐다. 그림 1도트 = 시트 2화소. 윤곽선은 화면(pixel_outline)이 긋는다.
"""
import json
import os
import sys
import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SRC = os.path.join(ROOT, "assets", "pixel_kit")
OUT = os.path.join(ROOT, "assets", "ink_kit")


def pal(*cs):
    return np.array([[int(c[i:i + 2], 16) for i in (1, 3, 5)] for c in cs], np.uint8)


LEAF = {
    "green": pal("#1a2416", "#26341d", "#354625", "#46592c", "#5b7036", "#748741", "#90a052", "#adb867"),
    "deep": pal("#17231c", "#213224", "#2d422c", "#3b5434", "#4d683d", "#637d47", "#7e9354", "#98a964"),
    "olive": pal("#1e2215", "#2d311b", "#3f4222", "#54562a", "#6b6c33", "#85833f", "#9e9a4e", "#b5af62"),
    "red": pal("#2a1410", "#431d14", "#60291a", "#7f3920", "#9b4c28", "#b66434", "#cb8046", "#dc9c5e"),
    "autumn": pal("#2a1a10", "#432a16", "#61401d", "#805826", "#9c7030", "#b6893d", "#cba350", "#dcba68"),
    "fir": pal("#101c18", "#172a21", "#20392a", "#2b4a33", "#3a5e3d", "#4e7449", "#688a58", "#84a069"),
    "pine": pal("#1c1f14", "#2a2d1a", "#3a3c21", "#4b4c29", "#5f5e32", "#76723d", "#8d874a", "#a49b5a"),
}
BARK = pal("#21130e", "#362018", "#4d3023", "#65402d", "#7e533a", "#956848", "#ab7f5b")
BARK_GREY = pal("#1c1714", "#322a24", "#493e35", "#625547", "#7b6c59", "#93836c", "#a99a81")
# 잎 도장: (dx, dy, 단계 차) — 끝이 뾰족한 작은 잎
LEAVES = [
    [(0, 0, 0), (1, 0, 0), (2, -1, 1), (0, 1, -1), (1, 1, -1)],
    [(0, 0, 0), (-1, 0, 0), (-2, -1, 1), (0, 1, -1), (-1, 1, -1)],
    [(0, 0, 1), (0, 1, 0), (1, 1, 0), (1, 2, -1)],
    [(0, 0, 1), (0, 1, 0), (-1, 1, 0), (-1, 2, -1)],
    [(0, 0, 1), (1, 0, 0), (0, 1, 0), (1, 1, -1), (2, 1, -1)],
]


class Pic:
    def __init__(self, w, h, seed):
        self.w, self.h = w, h
        self.c = np.zeros((h, w, 3), np.uint8)
        self.a = np.zeros((h, w), np.uint8)
        self.r = np.random.default_rng(seed)

    def dot(self, x, y, col, a=255):
        x, y = int(x), int(y)
        if 0 <= x < self.w and 0 <= y < self.h:
            self.c[y, x] = col
            self.a[y, x] = a

    def limb(self, x, y, ang, ln, w0, w1, bark, bend=0.06, twigs=0, out=None, depth=0):
        """굽은 가지: 왼쪽이 밝고 오른쪽이 어두운 통나무 + 세로 껍질 결. out = 가지 끝들."""
        r = self.r
        cv = r.normal(0, bend)
        phase = r.uniform(0, 6)
        a0 = ang
        steps = max(2, int(ln * 1.6))
        pts = []
        for t in range(steps):
            f = t / steps
            if r.random() < 0.09:
                cv = r.normal(0, bend)
            ang += cv
            if abs(ang - a0) > 0.55:  # 말려 돌아가지 않게
                cv = -np.sign(ang - a0) * abs(cv)
            x += np.cos(ang) / 1.6
            y += np.sin(ang) / 1.6
            pts.append((x, y, ang, w0 + (w1 - w0) * f))
        for x1, y1, a1, w in pts:
            nx, ny = -np.sin(a1), np.cos(a1)
            if nx > 0:
                nx, ny = -nx, -ny
            n = max(1, int(round(w * 1.5)))
            for k in range(n):
                s = (k + 0.5) / n * 2 - 1  # -1 = 오른쪽·아래(그늘), 1 = 왼쪽·위(빛)
                lv = 3 + s * 2.2 + 0.9 * np.sin((k * 2.3 + phase) + (x1 * ny - y1 * nx) * 0.16)
                if w < 1.6:
                    lv = 3 + (0.8 if a1 < -1.6 else 0)
                self.dot(round(x1 + nx * s * w / 2), round(y1 + ny * s * w / 2), bark[int(np.clip(round(lv), 0, len(bark) - 1))])
        if out is not None:
            out.append((x, y))
        if twigs > 0:
            m = int(r.integers(2, 4)) if depth else 3
            for i in range(m):
                f = r.uniform(0.35, 1.0) if i else 1.0
                px, py, pa, pw = pts[min(len(pts) - 1, int(f * len(pts)))]
                sp = (-1 if i % 2 else 1) * r.uniform(0.35, 1.0)
                self.limb(px, py, pa + sp, ln * r.uniform(0.5, 0.74), max(1.4, pw * 0.8), max(0.9, pw * 0.35), bark, bend * 1.5, twigs - 1, out, depth + 1)
        return x, y

    def roots(self, x, y, w, bark):
        for sx, ln in ((-1, 1.1), (1, 1.1), (-0.5, 0.9), (0.6, 0.8), (0.1, 0.7)):
            a = np.pi / 2 - sx * 1.05
            self.limb(x + sx * w * 0.3, y - w * 0.35, a, w * ln, w * 0.42, 1.0, bark, 0.1)

    def shade(self, cx, cy, rx, ry, k=70):
        yy, xx = np.mgrid[0:self.h, 0:self.w]
        m = ((xx - cx) / rx) ** 2 + ((yy - cy) / ry) ** 2 < 1
        m &= self.a == 0
        self.c[m] = (26, 26, 18)
        self.a[m] = k

    def leaves(self, blobs, p, dens=0.5, light=(-0.55, -0.8), cy0=None, ch=None):
        """잎 뭉치: blobs (cx, cy, rx, ry) 를 뒤(위)에서 앞(아래)으로. 뭉치마다 위·왼은 밝고 아래·오른은 깊은 그늘."""
        r = self.r
        if cy0 is None:
            cy0 = min(b[1] - b[3] for b in blobs)
            ch = max(b[1] + b[3] for b in blobs) - cy0
        for cx, cy, rx, ry in sorted(blobs, key=lambda b: b[1]):
            pts = []
            n = int(rx * ry * 3.1416 * dens)
            for _ in range(n):
                a, d = r.uniform(0, 6.283), np.sqrt(r.random())
                pts.append((np.cos(a) * d, np.sin(a) * d))
            # 뒤: 어두운 잎이 먼저(둘레까지), 앞: 밝은 잎은 빛 쪽에만
            for ux, uy in pts:
                if r.random() < 0.85:
                    self.leaf(cx + ux * rx * 1.04, cy + uy * ry * 1.05 + 1, 1 + (1 if uy < 0 else 0), p)
            pts.sort(key=lambda q: q[1] * 0.8 + q[0] * 0.5 + r.normal(0, 0.25), reverse=True)
            for ux, uy in pts:
                lit = ux * light[0] + uy * light[1]  # -1..1
                g = (cy + uy * ry - cy0) / max(ch, 1)
                lv = 3.2 + lit * 2.5 - g * 1.5 + r.normal(0, 0.55)
                if lit < -0.55 and r.random() < 0.6:
                    continue
                self.leaf(cx + ux * rx * 0.96, cy + uy * ry * 0.96, int(round(lv)), p)

    def leaf(self, x, y, lv, p):
        for ox, oy, d in LEAVES[int(self.r.integers(len(LEAVES)))]:
            self.dot(x + ox, y + oy, p[int(np.clip(lv + d, 0, 7))])

    def image(self):
        return Image.fromarray(np.dstack([self.c, self.a]), "RGBA")


def crown(r, cx, cy, rx, ry, n, size):
    """수관: 둘레에 고른 뭉치 + 가운데 뭉치(실루엣이 둥근 덩이 여럿으로 울퉁불퉁)."""
    out = [(cx, cy, rx * 0.62, ry * 0.62)]
    for i in range(n):
        a = 6.283 * (i + r.uniform(-0.25, 0.25)) / n
        s = size * r.uniform(0.8, 1.2)
        out.append((cx + np.cos(a) * (rx - s * 0.8), cy + np.sin(a) * (ry - s * 0.7), s, s * 0.82))
    for i in range(n // 2):
        s = size * r.uniform(0.7, 1.0)
        out.append((cx + r.uniform(-0.5, 0.5) * rx, cy + r.uniform(-0.5, 0.5) * ry, s, s * 0.8))
    return out


def broadleaf(w, h, fx, fy, seed, leaf="green", trunk=0.3, tw=8.0, lean=0.0, fruit=None):
    p = Pic(w, h, seed)
    r = p.r
    top = fy * (1 - trunk)
    cx = w * 0.47 + lean * 6
    p.roots(fx, fy, tw * 1.2, BARK)
    ends = []
    ty = top - 4
    a = np.arctan2(ty - fy, cx - fx)
    x1, y1 = p.limb(fx, fy + 1, a, np.hypot(ty - fy, cx - fx) * 0.98, tw * 1.25, tw * 0.8, BARK, 0.035)
    for s in (-0.95, -0.4, 0.25, 0.85):
        p.limb(x1, y1 + 3, -np.pi / 2 + s, top * 0.42, tw * 0.55, 1.5, BARK, 0.05, 1, ends)
    rx, ry = min(cx, w - cx) - 3, top * 0.5 + 1
    bl = crown(r, cx, ry + 3, rx, ry, 9, min(rx, ry) * 0.42)
    # 뒤쪽 어두운 잎 → 큰 가지가 틈으로 비치게 → 앞 뭉치
    snap_c, snap_a = p.c.copy(), p.a.copy()
    p.leaves(bl, LEAF[leaf], 0.42)
    gap = (snap_a > 200)
    gy, gx = np.nonzero(gap & (p.a > 0))
    for y, x in zip(gy, gx):  # 가지가 군데군데 드러남
        if y > top * 0.72 and np.sin(x * 0.45) + np.sin(y * 0.4 + 1) > 0.55:
            p.c[y, x] = (snap_c[y, x] * 0.7).astype(np.uint8)
    if fruit is not None:
        for _ in range(26):
            a, d = r.uniform(0, 6.283), np.sqrt(r.random()) * 0.85
            x, y = cx + np.cos(a) * d * rx, ry + 3 + np.sin(a) * d * ry
            for ox, oy, c in ((0, 0, 1), (1, 0, 0), (0, 1, 0), (1, 1, 0), (-1, 0, 0), (0, -1, 1)):
                p.dot(x + ox, y + oy, fruit[c])
    p.shade(fx + 3, fy + 1, tw * 2.0, tw * 0.75)
    return p


def bare(w, h, fx, fy, seed, bark=BARK, tw=8.0):
    p = Pic(w, h, seed)
    p.roots(fx, fy, tw * 1.3, bark)
    x1, y1 = p.limb(fx, fy + 1, -np.pi / 2 + 0.08, fy * 0.36, tw * 1.2, tw * 0.75, bark, 0.06)
    for s in (-0.75, -0.1, 0.65):
        p.limb(x1, y1 + 2, -np.pi / 2 + s, fy * 0.33, tw * 0.7, 1.8, bark, 0.07, 3)
    p.shade(fx + 3, fy + 1, tw * 2.0, tw * 0.7)
    return p


def fir(w, h, fx, fy, seed, leaf="fir", half=None):
    """전나무: 처진 가지 층을 위에서 아래로 — 층마다 바늘잎 술, 끝은 밝게, 층 밑은 깊은 그늘."""
    p = Pic(w, h, seed)
    r = p.r
    lp = LEAF[leaf]
    p.roots(fx, fy, 8, BARK)
    p.limb(fx, fy + 1, -np.pi / 2, fy * 0.5, 7, 3, BARK, 0.0)
    half = half or min(fx, w - fx) - 4
    n = max(6, int(fy / 13))
    skew = r.uniform(0.8, 1.12, (n, 2))
    base = fy * 0.93
    for i in range(n):
        f = (i + 1) / n
        y0 = 4 + (base - 14) * (f ** 0.92) * 0.95
        ww = half * (f ** 0.85)
        thick = 8 + 9 * f
        # 층 밑 그늘
        wl, wr = ww * skew[i, 0], ww * skew[i, 1]
        for x in np.arange(-wl, wr + 1, 1.0):
            u = x / max(wl if x < 0 else wr, 1)
            edge = y0 + np.sin(u * 9 + i * 2.1) * 2.5 + abs(u) ** 1.3 * thick * 0.75 + r.normal(0, 1.2)
            top = y0 - thick * (1 - abs(u)) * 1.1
            for y in np.arange(top, edge, 1.0):
                g = (y - top) / max(edge - top, 1)
                lv = 1.4 + 2.0 * g - u * 1.1 + r.normal(0, 0.5)
                p.dot(fx + x, y, lp[int(np.clip(round(lv), 0, 5))])
        for _ in range(int(ww * 2.6)):  # 바늘잎 술: 바깥 아래로 뻗은 짧은 획
            u = r.uniform(-1, 1)
            x = fx + u * (wl if u < 0 else wr)
            y = y0 + np.sin(u * 9 + i * 2.1) * 2.5 + abs(u) ** 1.3 * thick * 0.75 - r.uniform(0, thick * 0.8)
            ln = int(r.integers(3, 6))
            lv = 3.4 - u * 1.6 + r.normal(0, 0.8)
            sx = np.sign(u) if abs(u) > 0.15 else 0
            for t in range(ln):
                p.dot(x + sx * t * 0.7, y + t * 0.8, lp[int(np.clip(round(lv + (1.3 if t == ln - 1 else 0)), 0, 7))])
    p.shade(fx + 4, fy + 1, half * 0.55, 6)
    return p


def scots(w, h, fx, fy, seed):
    """소나무: 붉은 긴 줄기 + 납작한 잎 구름 여럿."""
    p = Pic(w, h, seed)
    r = p.r
    p.roots(fx, fy, 9, BARK)
    p.limb(fx, fy + 1, -np.pi / 2 + 0.02, fy * 0.86, 10, 4, BARK, 0.012)
    cl = []
    for i, (dx, dy, s) in enumerate([(-0.52, 0.42, 0.8), (0.5, 0.36, 0.85), (-0.42, 0.25, 0.95), (0.42, 0.2, 0.9), (0.0, 0.1, 1.0), (-0.05, 0.3, 0.8), (0.25, 0.48, 0.55)]):
        half = min(fx, w - fx) - 4
        x, y = fx + dx * half, fy * dy + 8
        a = np.arctan2(y - (y + 14), x - fx)
        p.limb(fx, y + 16, a, abs(x - fx) + 2, 3.2, 1.2, BARK, 0.03, 1)
        for k in range(3):
            cl.append((x + (k - 1) * 15 * s + r.normal(0, 2), y + abs(k - 1) * 4, 16 * s, 8.5 * s))
    p.leaves(cl, LEAF["pine"], 0.62)
    p.shade(fx + 4, fy + 1, 18, 6)
    return p


def bush(w, h, fx, fy, seed, leaf="green", bloom=None, wide=1.0):
    p = Pic(w, h, seed)
    r = p.r
    rx = min(fx, w - fx, 25 * wide) - 1
    bot = min(h - 3, fy + 8)
    ry = min(bot * 0.5, 20)
    for i in range(7):  # 밑동 잔가지
        p.limb(fx + (i - 3) * 2, bot, -np.pi / 2 + (i - 3) * 0.3, ry * 0.9, 2, 1, BARK, 0.08)
    cy = bot - ry - 2
    bl = crown(r, fx, cy, rx, ry, 6, ry * 0.55)
    p.leaves(bl, LEAF[leaf], 0.5)
    if bloom is not None:
        for _ in range(18):
            a, d = r.uniform(0, 6.283), np.sqrt(r.random()) * 0.85
            x, y = fx + np.cos(a) * d * rx, cy + np.sin(a) * d * ry
            for ox, oy in ((0, 0), (1, 0), (0, 1), (-1, 0), (0, -1)):
                p.dot(x + ox, y + oy, bloom[1 if ox == oy == 0 else 0])
    p.shade(fx + 2, bot, rx * 0.95, 5)
    return p


FRUIT = pal("#a82a1c", "#d8583c")
BLOOM = pal("#d9cfa8", "#c98f3a")
JOBS = {
    "flora": [
        ("tree_broadleaf", "a", lambda *z: broadleaf(*z, 3, trunk=0.3)), ("tree_broadleaf", "b", lambda *z: broadleaf(*z, 5, "deep", 0.36, 7.5)),
        ("tree_broadleaf", "c", lambda *z: broadleaf(*z, 8, "green", 0.32, 9.5)), ("tree_broadleaf", "young", lambda *z: broadleaf(*z, 9, "green", 0.28, 5.5)),
        ("tree_broadleaf", "autumn", lambda *z: broadleaf(*z, 3, "autumn", 0.3)), ("tree_broadleaf", "fruit", lambda *z: broadleaf(*z, 12, "green", 0.3, fruit=FRUIT)),
        ("tree_broadleaf", "bare", lambda *z: bare(*z, 21)),
        ("tree_pine", "a", lambda *z: scots(*z, 14)), ("tree_pine", "b", lambda *z: fir(*z, 15, half=52)), ("tree_pine", "young", lambda *z: fir(*z, 16, half=36)),
        ("tree_pine", "dead", lambda *z: bare(*z, 24, BARK_GREY, 5.0)),
        ("bush", "a", lambda *z: bush(*z, 31)), ("bush", "b", lambda *z: bush(*z, 32, "deep")), ("bush", "wide", lambda *z: bush(*z, 33, "green", None, 1.3)),
        ("bush", "flowering", lambda *z: bush(*z, 34, "green", BLOOM)), ("bush", "dry", lambda *z: bush(*z, 35, "autumn")),
    ],
    "flora_red": [("tree_russet", "a", lambda *z: broadleaf(*z, 3, "red", 0.3)), ("tree_russet", "b", lambda *z: broadleaf(*z, 5, "red", 0.36, 7.5)),
        ("tree_russet", "c", lambda *z: broadleaf(*z, 8, "red", 0.32, 9.5)), ("tree_russet", "young", lambda *z: broadleaf(*z, 9, "red", 0.28, 5.5))],
}


def main():
    os.makedirs(OUT, exist_ok=True)
    kit = json.load(open(os.path.join(ROOT, "assets", "dungeon_kit", "kit.json"), encoding="utf-8"))["assets"]
    for sheet, jobs in JOBS.items():
        im = Image.open(os.path.join(SRC, sheet + ".webp")).convert("RGBA")
        for aid, v, fn in jobs:
            x, y, w, h, ox, oy = kit[aid]["variants"][v]["frames"][0]
            pic = fn(w // 2, h // 2, ox / 2, oy / 2).image().resize((w // 2 * 2, h // 2 * 2), Image.NEAREST)
            im.paste((0, 0, 0, 0), (x, y, x + w, y + h))
            im.paste(pic, (x, y))
        im.save(os.path.join(OUT, sheet + ".webp"), lossless=True, quality=100, method=4)
        if "--sheet" in sys.argv and sheet == "flora":
            bg = Image.new("RGBA", im.size, (88, 98, 58, 255))
            bg.alpha_composite(im)
            bg.convert("RGB").save(sys.argv[sys.argv.index("--sheet") + 1])
    print("먹선 나무 →", OUT)


if __name__ == "__main__":
    main()

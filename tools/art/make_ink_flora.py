"""먹선 화풍 나무·덤불(2026-12-22 그래픽 전면 개편) — 잎을 한 장씩 찍어 뭉치를 만들고, 줄기는 굽이치는 가지로.

python3 tools/art/make_ink_flora.py [--sheet <미리보기.png>] [--only tree_pine]
--only: 지금 게임 시트(assets/ink_kit)에서 그 에셋 칸만 바꾼다 — 나머지 칸은 한 도트도 안 바뀐다.

키트 시트(assets/pixel_kit/flora.webp·flora_red.webp)를 바탕으로 아래 JOBS의 칸만 새 그림으로 바꿔 assets/ink_kit/에 둔다.
칸 크기·발 자리(kit.json)는 그대로라 배치·그림자·충돌은 안 바뀐다. 그림 1도트 = 시트 2화소. 윤곽선은 화면(pixel_outline)이 긋는다.
"""
import json
import os
import sys
import numpy as np
from PIL import Image
import ink_tree as T
import ink_evergreen as E

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SRC = os.path.join(ROOT, "assets", "pixel_kit")
OUT = os.path.join(ROOT, "assets", "ink_kit")


def pal(*cs):
    return np.array([[int(c[i:i + 2], 16) for i in (1, 3, 5)] for c in cs], np.uint8)


LEAF = {
    "green": pal("#141d13", "#1f2a1a", "#2d3d22", "#3d512b", "#4f6636", "#647941", "#7a8d4c", "#929d5a"),  # 잔디와 같은 색상 쪽(2026-12-24 — 옛 색은 더 노랗고 밝아 떠 보였다)
    "deep": pal("#141e18", "#1e2c20", "#2a3b29", "#384b32", "#485d3b", "#5c7046", "#738454", "#8c9866"),
    "olive": pal("#1e2215", "#2d311b", "#3f4222", "#54562a", "#6b6c33", "#85833f", "#9e9a4e", "#b5af62"),
    "red": pal("#2a1410", "#431d14", "#60291a", "#7f3920", "#9b4c28", "#b66434", "#cb8046", "#dc9c5e"),
    "autumn": pal("#2a1a10", "#432a16", "#61401d", "#805826", "#9c7030", "#b6893d", "#cba350", "#dcba68"),
    # 상록수: 화면 보정이 어두운 쪽을 띄우므로 그늘을 더 깊게. 채도도 올리므로 청록·연두로 튀지 않게 눌러 둔 색
    "fir": pal("#0c140f", "#141f17", "#1d2d1f", "#293d27", "#395030", "#4d643a", "#647a46", "#808f54"),
    "scots": pal("#11140d", "#1b2013", "#2a301b", "#3c4122", "#51532a", "#686634", "#827b42", "#9d9356"),
    "pine": pal("#1c1f14", "#2a2d1a", "#3a3c21", "#4b4c29", "#5f5e32", "#76723d", "#8d874a", "#a49b5a"),
}
BARK = pal("#21130e", "#362018", "#4d3023", "#65402d", "#7e533a", "#956848", "#ab7f5b")
BARK_GREY = pal("#1c1714", "#322a24", "#493e35", "#625547", "#7b6c59", "#93836c", "#a99a81")
# 나무 줄기(2026-12-24): 들보 색(BARK)은 화면 보정에서 주황으로 떠서 잔디와 겉돌았다 — 덜 붉고 어둡게. 소나무만 조금 붉게
TRUNK = pal("#1a1410", "#2a2019", "#3b2e24", "#4e3e30", "#624f3e", "#78634d", "#917a60")
TRUNK_PINE = pal("#1d1410", "#2f2019", "#443026", "#5a4133", "#705342", "#876752", "#9d7d66")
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


def broadleaf(w, h, fx, fy, seed, leaf="green", trunk=0.3, tw=8.0, lean=0.0, fruit=None, kind="round", bark=TRUNK, moss=False, size=6.2, density=1.0):
    p = Pic(w, h, seed)
    r = p.r
    p.shade(fx + 3, fy + 1, tw * 2.4, tw * 0.8)
    cx, cy, rx, ry = T.broad_tree(p, fx, fy, LEAF[leaf], bark, trunk, tw, lean, kind, LEAF["green"] if moss else None, size, density)
    if fruit is not None:  # 열매는 빛 받는 다발 밑에 두셋씩
        for _ in range(11):
            a, d = r.uniform(0, 6.283), np.sqrt(r.random()) * 0.8
            x, y = cx + np.cos(a) * d * rx, cy + np.sin(a) * d * ry
            for k in range(int(r.integers(1, 4))):
                fx2, fy2 = round(x + k * 4 - 3), round(y + (k % 2) * 3)
                for ox, oy, c in ((0, 0, 1), (1, 0, 0), (0, 1, 0), (1, 1, 0)):
                    p.dot(fx2 + ox, fy2 + oy, fruit[c])
                p.dot(fx2, fy2 + 2, LEAF[leaf][0])
                p.dot(fx2 + 1, fy2 + 2, LEAF[leaf][0])
    if leaf in ("autumn", "red"):
        T.litter(p, fx, fy + 2, tw * 3.2, LEAF[leaf], 22)
    return p


def bare(w, h, fx, fy, seed, bark=TRUNK, tw=8.0):
    p = Pic(w, h, seed)
    p.shade(fx + 3, fy + 1, tw * 2.0, tw * 0.7)
    T.bare_tree(p, fx, fy, bark, tw)
    return p


def fir(w, h, fx, fy, seed, leaf="fir", half=None):
    p = Pic(w, h, seed)
    half = half or min(fx, w - fx) - 4
    p.shade(fx + 4, fy + 1, half * 0.55, 6)
    E.fir(p, fx, fy, half, LEAF[leaf], TRUNK, T)
    return p


def scots(w, h, fx, fy, seed):
    p = Pic(w, h, seed)
    p.shade(fx + 4, fy + 1, 18, 6)
    E.scots(p, fx, fy, LEAF["scots"], TRUNK_PINE, min(fx, w - fx) - 16, T)
    return p


def bush(w, h, fx, fy, seed, leaf="green", bloom=None, wide=1.0, kind="round", size=4.0, sparse=0.0):
    p = Pic(w, h, seed)
    rx = min(fx, w - fx, 25 * wide) - 2
    bot = min(h - 3, fy + 8)
    ry = min(bot * 0.5, 20) - 1
    p.shade(fx + 2, bot, rx * 0.95, 5)
    T.shrub(p, fx, bot, rx, ry, LEAF[leaf], TRUNK, kind, size, bloom, sparse)
    if leaf in ("autumn", "red"):
        T.litter(p, fx, bot + 1, rx, LEAF[leaf], 14)
    return p


FRUIT = pal("#a82a1c", "#d8583c")
BLOOM = pal("#c9bd94", "#f0e8c8", "#c98f3a")
BARK_PALE = pal("#2a2622", "#433d36", "#665e53", "#847a6b", "#9c9282", "#afa592", "#c0b7a4")  # 자작나무(2027-01-02 한 단 낮춤 — 밤 야영지에서 줄기만 하얗게 튀었다)
JOBS = {
    "flora": [
        ("tree_broadleaf", "a", lambda *z: broadleaf(*z, 3, trunk=0.32, kind="round")), ("tree_broadleaf", "b", lambda *z: broadleaf(*z, 5, "deep", 0.34, 6.5, kind="tall", bark=BARK_PALE)),
        ("tree_broadleaf", "c", lambda *z: broadleaf(*z, 8, "green", 0.32, 11, kind="oak", moss=True)), ("tree_broadleaf", "young", lambda *z: broadleaf(*z, 9, "green", 0.36, 5.0, kind="umbrella", size=5.0)),
        ("tree_broadleaf", "autumn", lambda *z: broadleaf(*z, 4, "autumn", 0.32, kind="wind")), ("tree_broadleaf", "fruit", lambda *z: broadleaf(*z, 12, "olive", 0.34, 8.5, fruit=FRUIT, kind="orchard")),
        ("tree_broadleaf", "bare", lambda *z: bare(*z, 21)),
        ("tree_pine", "a", lambda *z: scots(*z, 14)), ("tree_pine", "b", lambda *z: fir(*z, 15, half=55)), ("tree_pine", "young", lambda *z: fir(*z, 16, half=36)),
        ("tree_pine", "dead", lambda *z: bare(*z, 24, BARK_GREY, 5.5)),
        ("bush", "a", lambda *z: bush(*z, 31)), ("bush", "b", lambda *z: bush(*z, 32, "deep", kind="upright")), ("bush", "wide", lambda *z: bush(*z, 33, "green", None, 1.3, "low")),
        ("bush", "flowering", lambda *z: bush(*z, 34, "olive", BLOOM, 1.0, "round")), ("bush", "dry", lambda *z: bush(*z, 35, "autumn", kind="upright", size=3.4, sparse=0.35)),
    ],
    "flora_red": [("tree_russet", "a", lambda *z: broadleaf(*z, 3, "red", 0.32, kind="round~")), ("tree_russet", "b", lambda *z: broadleaf(*z, 5, "red", 0.34, 6.5, kind="tall~")),
        ("tree_russet", "c", lambda *z: broadleaf(*z, 8, "red", 0.32, 11, kind="oak_b")), ("tree_russet", "young", lambda *z: broadleaf(*z, 9, "red", 0.36, 5.0, kind="umbrella~", size=5.0))],
}


def main():
    os.makedirs(OUT, exist_ok=True)
    kit = json.load(open(os.path.join(ROOT, "assets", "dungeon_kit", "kit.json"), encoding="utf-8"))["assets"]
    only = sys.argv[sys.argv.index("--only") + 1].split(",") if "--only" in sys.argv else None
    for sheet, jobs in JOBS.items():
        jobs = [j for j in jobs if only is None or j[0] in only]
        if not jobs:
            continue
        im = Image.open(os.path.join(SRC if only is None else OUT, sheet + ".webp")).convert("RGBA")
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

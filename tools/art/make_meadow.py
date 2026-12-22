# 들풀·이끼돌 새 그림(2026-12-22 그래픽 전면 개선) → assets/pixel_decor/meadow.png, kit.json에 "clump"·"bloom"·"stones"를 더한다.
# 같은 네모난 짚단(grass_tall)·둥근 자갈 판(gravel)이 되풀이되던 자리에 쓴다(map_decor) — 종류마다 자라는 모양(실루엣)이 다르다.
#   clump: fan(부채 풀) arch(휘어 늘어진 사초) seed(이삭 달린 풀) fern(고사리) dock(넓은 잎) low(낮은 쿠션) tall(키 큰 풀)
#   bloom: spike(이삭꽃) umbel(우산꽃) daisy(낮은 들꽃) thistle(엉겅퀴)   stones: 흙에 반쯤 묻힌 돌 무리 4벌
# 1도트 = 2×2 화소(키트 px_per_tile 64). 색은 화면에서 유적 풀 재질(assets/ruin_tex/grass.png)과 맞도록 키트 색 맞춤(감마 0.6)을 거꾸로 먹여 둔다.
# 사용: python3 tools/art/make_meadow.py [--sheet 미리보기.png]   (tools/make_decor.py를 다시 돌리면 이것도 다시)
import json, math, os, random, sys
import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
OUT = os.path.join(ROOT, "assets", "pixel_decor")


def hx(s):
    return tuple(int(s[i:i + 2], 16) for i in (1, 3, 5))


GREEN = [hx(c) for c in ("#27331f", "#364726", "#4a5f2e", "#637a38", "#7f9446", "#a0ae5c")]
SAGE = [hx(c) for c in ("#28352a", "#394a36", "#4f6345", "#697d55", "#879868", "#a9b482")]
STRAW = [hx(c) for c in ("#3b3420", "#574b2a", "#786837", "#988548", "#b8a45d", "#d2c17d")]
FERN = [hx(c) for c in ("#1f3123", "#2b452b", "#3b5c32", "#51753a", "#6c8d45", "#8aa656")]
STONE = [hx(c) for c in ("#2e3233", "#454a49", "#5f645f", "#7a7f76", "#959a8c", "#adb0a0")]
MOSS = [hx("#4c5a2f"), hx("#66753a")]


class Pic:
    def __init__(s, w, h):
        s.w, s.h, s.a = w, h, np.zeros((h, w, 4), np.uint8)

    def put(s, x, y, c):
        x, y = int(round(x)), int(round(y))
        if 0 <= x < s.w and 0 <= y < s.h:
            s.a[y, x] = (*c, 255)

    def blade(s, x, y, ang, ln, bend, pal, wid=1.0, lit=0):
        """밑동에서 휘며 뻗는 잎: ang 위쪽 기준 각(라디안), bend 끝으로 갈수록 더 눕는 정도. 왼쪽 위 빛."""
        n = max(3, int(ln * 1.6))
        for i in range(n):
            t = i / (n - 1)
            a = ang + bend * t * t
            x += math.sin(a) * ln / n
            y -= math.cos(a) * ln / n
            k = min(5, max(0, int(0.4 + t * 3.4) + lit))
            ww = wid * (1 - t) ** 0.7
            s.put(x, y, pal[k])
            if ww > 0.6:
                s.put(x + 1, y, pal[max(0, k - 1)])
            if ww > 1.6:
                s.put(x - 1, y, pal[min(5, k + 1)])
        return x, y


def base_shade(p, pal, half):
    for x in range(-half, half + 1):
        if abs(x) < half or random.random() < 0.5:
            p.put(p.w // 2 + x, p.h - 2, pal[0])


def fan(pal, r, h, n):
    p = Pic(h + 14, h + 4)
    base_shade(p, pal, 4)
    for i in sorted(range(n), key=lambda i: -abs(i - n / 2)):
        t = (i + 0.5) / n * 2 - 1
        p.blade(p.w / 2 + t * 3.4, p.h - 2, t * 0.62 + r.uniform(-.08, .08), h * (1 - 0.32 * abs(t)) * r.uniform(.8, 1.05), t * 0.5, pal, 1.4, 1 if t < -0.2 else 0)
    return p


def arch(pal, r, h, n):
    p = Pic(h * 2 + 8, h + 4)
    base_shade(p, pal, 3)
    for i in sorted(range(n), key=lambda i: -abs(i - n / 2)):
        t = (i + 0.5) / n * 2 - 1
        p.blade(p.w / 2 + t * 2.5, p.h - 2, t * 0.5, h * r.uniform(.95, 1.25), (1.5 if t > 0 else -1.5) * r.uniform(.7, 1.15), pal, 1.2, 0 if t > 0 else 1)
    return p


def seed(pal, r, h, n):
    p = fan(pal, r, int(h * 0.62), n)
    q = Pic(p.w + 4, h + 4)
    for k in range(max(3, n // 2)):
        t = r.uniform(-1, 1)
        x, y = q.blade(q.w / 2 + t * 3, q.h - 3, t * 0.35, h * r.uniform(.78, 1.0), t * 0.3, STRAW[1:] + [STRAW[5]], 0.5)
        for j in range(4):
            q.put(x + (j % 2), y + j, STRAW[5 - j // 2])
    oy, ox = q.h - p.h, (q.w - p.w) // 2
    m = p.a[..., 3] > 0
    q.a[oy:, ox:ox + p.w][m] = p.a[m]
    return q


def fern(pal, r, h, n):
    p = Pic(h * 2 + 10, h + 6)
    base_shade(p, pal, 3)
    for i in sorted(range(n), key=lambda i: -abs(i - n / 2)):
        t = (i + 0.5) / n * 2 - 1
        x, y, ln = p.w / 2, p.h - 2.0, h * r.uniform(.95, 1.15)
        m = int(ln * 1.5)
        for j in range(m):
            f = j / m
            a = t * 0.75 + t * 1.1 * f * f
            x += math.sin(a) * ln / m
            y -= math.cos(a) * ln / m
            k = min(4, 1 + int(f * 3))
            p.put(x, y, pal[k])
            if j % 2 == 0 and f > 0.15:
                w = max(1, int(3.6 * math.sin(math.pi * min(1, f * 0.85 + 0.12))))
                nx, ny = math.cos(a), math.sin(a)
                for d in range(1, w + 1):
                    p.put(x - nx * d, y - ny * d - d * 0.25, pal[min(5, k + 1)])
                    p.put(x + nx * d, y + ny * d - d * 0.1, pal[max(0, k - 1)])
    return p


def dock(pal, r, h, n):
    p = Pic(h * 2 + 6, h + 4)
    base_shade(p, pal, 4)
    for i in sorted(range(n), key=lambda i: -abs(i - n / 2)):
        t = (i + 0.5) / n * 2 - 1
        ln, a = h * (1 - .2 * abs(t)) * r.uniform(.85, 1.05), t * 0.95
        for j in range(int(ln)):
            f = j / ln
            w = 2.6 * math.sin(math.pi * min(1.0, f * 0.9 + 0.1)) ** 0.8
            cx = p.w / 2 + math.sin(a) * j
            cy = p.h - 2 - math.cos(a) * j
            for d in range(-3, 4):
                if abs(d) <= w:
                    k = 2 + int(f * 1.6) + (1 if d < 0 else (-1 if d > 0 else 0))
                    p.put(cx + d * math.cos(a), cy + d * math.sin(a), pal[max(0, min(5, k))])
    return p


def low(pal, r, h, n):
    w = n * 3
    p = Pic(w + 4, h + 4)
    for x in range(w):
        t = (x + .5) / w * 2 - 1
        top = h * (1 - abs(t) ** 2.6) * (0.75 + 0.25 * math.sin(x * 1.9))
        if top < 1.2:
            continue
        for y in range(int(top) + 1):
            f = y / max(1.0, h)
            p.put(x + 2, p.h - 2 - y, pal[max(0, min(4, int(1.2 + f * 3.2 - t * 0.8)))])
    for k in range(n):
        x = r.randrange(3, w)
        col = np.nonzero(p.a[:, x, 3])[0]
        if len(col):
            p.put(x, col[0] - 1, pal[4])
    return p


def spike(col, r, h, n):
    p = fan(SAGE, r, int(h * .55), 7)
    q = Pic(p.w + 2, h + 4)
    m = p.a[..., 3] > 0
    q.a[q.h - p.h:, 1:1 + p.w][m] = p.a[m]
    for k in range(n):
        t = (k + .5) / n * 2 - 1
        x, y = q.blade(q.w / 2 + t * 4, q.h - 4, t * .22, h * r.uniform(.7, .95), t * .1, SAGE, .5)
        ln = r.randint(4, 6)
        for j in range(ln):
            q.put(x, y + j, col[0 if j < ln / 2 else 1])
            if j:
                q.put(x + 1, y + j, col[1])
                if j > 1:
                    q.put(x - 1, y + j, col[0])
    return q


def umbel(col, r, h, n):
    q = Pic(h + 12, h + 4)
    base_shade(q, SAGE, 3)
    for i in range(6):
        t = (i + .5) / 6 * 2 - 1
        q.blade(q.w / 2 + t * 2, q.h - 2, t * .8, h * .45, t * .6, SAGE, 1.0)
    for k in range(n):
        t = (k + .5) / n * 2 - 1
        x, y = q.blade(q.w / 2 + t * 2, q.h - 3, t * .42, h * r.uniform(.72, .95), t * .15, SAGE, .5)
        w = r.randint(2, 3)
        for d in range(-w, w + 1):
            q.put(x + d, y, col[0])
            if abs(d) < w:
                q.put(x + d, y - 1, col[0])
            if d % 2 == 0:
                q.put(x + d, y + 1, col[1])
    return q


def daisy(col, r, h, n):
    p = low(GREEN, r, h, 6)
    for k in range(n):
        x = 3 + int((p.w - 7) * (k + r.random() * .8) / n)
        ys = np.nonzero(p.a[:, x, 3])[0]
        y = (ys[0] if len(ys) else p.h - 4) + r.randint(-1, 1)
        for dx, dy in ((0, 0), (1, 0), (0, 1), (1, 1)):
            p.put(x + dx, y + dy, col[1] if (dx, dy) == (1, 1) else col[0])
    return p


def stones(r, n, spread):
    p = Pic(spread + 12, 17)
    order = sorted(((r.uniform(-1, 1), r.uniform(0, 1)) for _ in range(n)), key=lambda q: q[1])
    for i, (tx, ty) in enumerate(order):
        w = r.choice((4, 5, 6, 8, 10)) if i else 11
        h = max(3, int(w * r.uniform(.5, .72)))
        cx, by = p.w / 2 + tx * spread / 2, 8 + ty * 7
        cut = r.uniform(-.3, .3)
        for y in range(h):
            f = y / max(1, h - 1)  # 0 = 바닥
            half = w / 2 * (1 - max(0, f - .35) ** 1.6 * .9)
            for x in range(int(-half), int(half) + 1):
                top = f > 0.55 + cut * x / w
                k = (4 if x < half * .3 else 3) if top else (2 if x < 0 else 1)
                p.put(cx + x, by - y, MOSS[1 if x < 0 else 0] if top and f > .8 and i % 3 == 0 else STONE[k])
        for x in range(int(-w / 2), int(w / 2) + 2):
            p.put(cx + x, by + 1, STONE[0])
    return p


def pretone(a):
    b = a.astype(float)
    b[..., :3] = 255 * (b[..., :3] / 255) ** (1 / 0.6)
    return b.round().astype(np.uint8)


def main():
    r = random.Random(41)
    random.seed(5)
    A = {"clump": {}, "bloom": {}, "stones": {}}
    c = A["clump"]
    c["fan_a"], c["fan_b"] = fan(GREEN, r, 13, 11), fan(SAGE, r, 11, 9)
    c["arch_a"], c["arch_b"], c["arch_dry"] = arch(GREEN, r, 13, 13), arch(SAGE, r, 11, 10), arch(STRAW, r, 12, 11)
    c["seed_a"], c["seed_b"] = seed(GREEN, r, 21, 9), seed(STRAW, r, 19, 9)
    c["tall_a"], c["tall_dry"] = fan(GREEN, r, 19, 13), fan(STRAW, r, 17, 12)
    c["fern_a"], c["fern_b"] = fern(FERN, r, 13, 7), fern(FERN, r, 10, 5)
    c["dock_a"], c["dock_b"] = dock(FERN, r, 11, 7), dock(SAGE, r, 9, 5)
    c["low_a"], c["low_b"], c["low_dry"] = low(GREEN, r, 7, 5), low(SAGE, r, 6, 5), low(STRAW, r, 6, 4)
    b = A["bloom"]
    b["spike_violet"] = spike((hx("#a392c8"), hx("#6f5f9a")), r, 19, 5)
    b["spike_rose"] = spike((hx("#c98f9a"), hx("#8f5a6c")), r, 17, 4)
    b["umbel_white"] = umbel((hx("#dcd9c0"), hx("#a9a98a")), r, 17, 5)
    b["umbel_gold"] = umbel((hx("#d9b85a"), hx("#9c7a34")), r, 15, 5)
    b["daisy_white"], b["daisy_gold"] = daisy((hx("#e0dcc6"), hx("#c9a24a")), r, 5, 5), daisy((hx("#dcb95a"), hx("#a67f36")), r, 5, 4)
    for i, (n, sp) in enumerate(((5, 22), (4, 14), (7, 30), (3, 9))):
        A["stones"]["abcd"[i]] = stones(r, n, sp)
    kit_p = os.path.join(OUT, "kit.json")
    kit = json.load(open(kit_p))
    W, x, y, rowh, cells = 512, 2, 2, 0, []
    for aid in A:
        vs = {}
        for v, p in A[aid].items():
            ys, xs = np.nonzero(p.a[..., 3])
            y0, y1, x0, x1 = ys.min(), ys.max() + 1, xs.min(), xs.max() + 1
            im = np.repeat(np.repeat(pretone(p.a[y0:y1, x0:x1]), 2, 0), 2, 1)
            h, w = im.shape[:2]
            if x + w + 2 > W:
                x, y, rowh = 2, y + rowh + 2, 0
            cells.append((x, y, im, p.a[y0:y1, x0:x1]))
            foot = h - (4 if aid != "stones" else 10)
            vs[v] = {"frames": [[x, y, w, h, float(2 * (p.w // 2 - x0)), float(foot)]]}
            x, rowh = x + w + 2, max(rowh, h)
        kit["assets"][aid] = {"sheet": "meadow", "layer": "stand", "cat": "decor", "tags": ["decor", "pixel"], "variants": vs}
    H = y + rowh + 2
    sheet = np.zeros((H, W, 4), np.uint8)
    for cx, cy, im, _ in cells:
        sheet[cy:cy + im.shape[0], cx:cx + im.shape[1]] = im
    Image.fromarray(sheet, "RGBA").save(os.path.join(OUT, "meadow.png"))
    kit["sheets"]["meadow"] = {"path": "res://assets/pixel_decor/meadow.png", "size": [W, H]}
    json.dump(kit, open(kit_p, "w"), ensure_ascii=False, indent=1)
    if "--sheet" in sys.argv:
        o = Image.new("RGBA", (W * 2, H * 2), (84, 98, 48, 255))
        for cx, cy, _, raw in cells:
            t = Image.fromarray(raw, "RGBA").resize((raw.shape[1] * 4, raw.shape[0] * 4), 0)
            o.paste(t, (cx * 2, cy * 2), t)
        o.save(sys.argv[sys.argv.index("--sheet") + 1])


if __name__ == "__main__":
    main()

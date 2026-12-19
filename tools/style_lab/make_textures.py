"""스타일 실험실(tools/style_lab) 도트 재질 — 1유닛 = 32도트, 큰 덩어리·깨끗한 윤곽, 잔점 없음.

python3 tools/style_lab/make_textures.py  → tools/style_lab/tex/*.png
색은 assets/pixel/dusk_palette.json 계단에서 고른다(어두운 끝 푸른 보라, 밝은 끝 호박빛).
"""
import json, math, os, random
from PIL import Image

ROOT = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(ROOT, "tex")
PAL = json.load(open(os.path.join(ROOT, "..", "..", "assets", "pixel", "dusk_palette.json")))["ramps"]


def hx(c):
    c = c.lstrip("#")
    return tuple(int(c[i:i + 2], 16) for i in (0, 2, 4))


def ramp(name):
    return [hx(c) for c in PAL[name]["colors"]]


FOREST, EARTH, STONE, WATER, DUSK, SHADE = (ramp(n) for n in ("forest", "earth", "stone", "water", "dusk", "shade"))


def new(w, h, c):
    return Image.new("RGBA", (w, h), c + (255,))


def put(im, x, y, c):
    w, h = im.size
    im.putpixel((x % w, y % h), c + (255,))


def blob(im, cx, cy, rx, ry, c, wobble=0.0, seed=0):
    """둥근 덩어리(타일 감김). wobble = 가장자리 흔들림."""
    rnd = random.Random(seed)
    ph = [rnd.random() * 6.28 for _ in range(3)]
    for y in range(int(cy - ry - 2), int(cy + ry + 3)):
        for x in range(int(cx - rx - 2), int(cx + rx + 3)):
            dx, dy = (x - cx) / rx, (y - cy) / ry
            a = math.atan2(dy, dx)
            r = 1.0 + wobble * (math.sin(a * 3 + ph[0]) * 0.5 + math.sin(a * 5 + ph[1]) * 0.3)
            if dx * dx + dy * dy <= r * r:
                put(im, x, y, c)


def grass(seed=1, size=64):
    """풀 윗면: 가운데 색 바탕 + 큰 풀 무리(밝은 쪽 위·왼쪽), 풀잎 끝은 몇 개만."""
    rnd = random.Random(seed)
    im = new(size, size, FOREST[3])
    # 어두운 큰 얼룩(깊은 풀)
    for i in range(5):
        blob(im, rnd.randrange(size), rnd.randrange(size), rnd.randint(7, 11), rnd.randint(5, 8), FOREST[2], 0.25, seed + i)
    # 풀 무리: 덩어리 + 위쪽 밝은 테 + 잎 끝
    for i in range(6):
        cx, cy = rnd.randrange(size), rnd.randrange(size)
        rx, ry = rnd.randint(5, 9), rnd.randint(3, 5)
        blob(im, cx, cy + 1, rx, ry, FOREST[2], 0.2, seed * 7 + i)
        blob(im, cx, cy, rx - 1, ry - 1, FOREST[4], 0.2, seed * 7 + i)
        blob(im, cx - 1, cy - 1, max(2, rx - 3), max(1, ry - 2), FOREST[5], 0.2, seed * 7 + i)
        for k in range(2):  # 잎 끝 몇 개만
            x = cx + rnd.randint(-rx + 2, rx - 2)
            put(im, x, cy - ry, FOREST[5])
    return im


def dirt(seed=2, size=64):
    rnd = random.Random(seed)
    im = new(size, size, EARTH[3])
    for i in range(6):
        blob(im, rnd.randrange(size), rnd.randrange(size), rnd.randint(8, 13), rnd.randint(5, 8), EARTH[2], 0.3, seed + i)
    for i in range(5):
        blob(im, rnd.randrange(size), rnd.randrange(size), rnd.randint(5, 9), rnd.randint(3, 5), EARTH[4], 0.3, seed + 40 + i)
    for i in range(7):  # 돌멩이: 어두운 아래 + 밝은 위
        x, y = rnd.randrange(size), rnd.randrange(size)
        put(im, x, y + 1, EARTH[1]); put(im, x + 1, y + 1, EARTH[1])
        put(im, x, y, EARTH[5]); put(im, x + 1, y, EARTH[4])
    return im


def cobble(seed=3, size=64):
    """둥근 박석: 돌마다 윗면 밝게·아래 테 어둡게, 줄눈은 그늘색."""
    rnd = random.Random(seed)
    im = new(size, size, SHADE[2])
    cell = 8
    for gy in range(0, size, cell):
        off = (gy // cell % 2) * (cell // 2)
        for gx in range(0, size, cell):
            cx = gx + off + cell / 2 + rnd.uniform(-0.6, 0.6)
            cy = gy + cell / 2 + rnd.uniform(-0.6, 0.6)
            base = STONE[rnd.choice([3, 3, 4, 2])]
            rx, ry = cell / 2 - 0.6, cell / 2 - 0.9
            blob(im, cx, cy + 0.6, rx, ry, STONE[1], 0.08, rnd.randrange(999))
            blob(im, cx, cy, rx - 0.3, ry - 0.4, base, 0.08, rnd.randrange(999))
            blob(im, cx - 0.8, cy - 1.0, rx - 2.2, ry - 2.2, STONE[min(5, STONE.index(base) + 1)], 0.0, 0)
    return im


def slab(seed=4, size=64):
    """큰 판석 바닥(폐허 안뜰)."""
    rnd = random.Random(seed)
    im = new(size, size, STONE[3])
    rows = [0, 14, 30, 46, 64]
    for r in range(4):
        y0, y1 = rows[r], rows[r + 1]
        x = rnd.randrange(0, 12)
        while x < size + 12:
            w = rnd.randint(12, 22)
            tone = STONE[rnd.choice([2, 3, 3, 4])]
            for yy in range(y0 + 1, y1):
                for xx in range(x + 1, x + w):
                    put(im, xx, yy, tone)
            for xx in range(x + 1, x + w):
                put(im, xx, y0 + 1, STONE[min(5, STONE.index(tone) + 1)])  # 위 테 밝게
                put(im, xx, y1 - 1, STONE[1])  # 아래 테 어둡게
            for yy in range(y0, y1):
                put(im, x, yy, SHADE[2])
            for xx in range(x, x + w):
                put(im, xx, y0, SHADE[2])
            if rnd.random() < 0.35:  # 금
                cx, cy = x + w // 2, (y0 + y1) // 2
                for k in range(4):
                    put(im, cx + k, cy + (k % 2), STONE[1])
            x += w
    return im


def rock_face(seed=5, w=64, h=64, pal=STONE, moss=True):
    """자연 바위 면: 크기가 제각각인 바위 덩이(보로노이 — 타일 감김). 덩이마다 위·왼쪽 가장자리 밝게, 아래·오른쪽 그늘,
    덩이 사이 틈은 가장 어두운 색. 가로 줄무늬가 생기지 않게 덩이 중심을 흩뿌린다. 위쪽 덩이 일부에 이끼."""
    rnd = random.Random(seed)
    pts = []
    for i in range(16):
        pts.append((rnd.uniform(0, w), rnd.uniform(0, h), rnd.choice([2, 3, 3, 4]) if len(pal) > 4 else 2))
    def near(x, y):
        best = []
        for i, (px, py, _) in enumerate(pts):
            for ox in (-w, 0, w):
                for oy in (-h, 0, h):
                    dx, dy = x - px - ox, (y - py - oy) * 1.25
                    best.append((dx * dx + dy * dy, i, dx, dy))
        best.sort()
        return best[0], best[1]
    im = new(w, h, pal[1])
    cell = [[0] * w for _ in range(h)]
    edge = [[0.0] * w for _ in range(h)]
    for y in range(h):
        for x in range(w):
            a, b = near(x, y)
            cell[y][x] = a[1]
            edge[y][x] = math.sqrt(b[0]) - math.sqrt(a[0])
    for y in range(h):
        for x in range(w):
            i = cell[y][x]
            ti = pts[i][2]
            c = pal[ti]
            e = edge[y][x]
            if e < 1.3:
                c = SHADE[1] if len(pal) > 4 else pal[0]
            else:
                # 위·왼쪽 테 밝게, 아래·오른쪽 테 어둡게
                up = cell[(y - 2) % h][x] != i or cell[y][(x - 2) % w] != i
                dn = cell[(y + 2) % h][x] != i or cell[y][(x + 2) % w] != i
                if up and not dn:
                    c = pal[min(len(pal) - 1, ti + 1)]
                elif dn and not up:
                    c = pal[max(0, ti - 1)]
            put(im, x, y, c)
    if moss:
        for i in range(4):
            px, py, _ = pts[rnd.randrange(len(pts))]
            blob(im, px, py - 3, rnd.randint(3, 5), 2, FOREST[3], 0.4, i)
            blob(im, px - 1, py - 4, 2, 1, FOREST[4], 0.3, i)
    return im


def brick(seed=6):
    """다듬은 돌 블록 한 장(상자 앞면에 늘여 붙임): 32×16."""
    im = new(32, 16, STONE[3])
    for x in range(32):
        put(im, x, 0, STONE[5]); put(im, x, 1, STONE[4])
        put(im, x, 14, STONE[2]); put(im, x, 15, STONE[1])
    for y in range(16):
        put(im, 0, y, STONE[4]); put(im, 31, y, STONE[1])
    rnd = random.Random(seed)
    for i in range(3):
        x, y = rnd.randint(4, 26), rnd.randint(4, 10)
        put(im, x, y, STONE[2]); put(im, x + 1, y, STONE[2]); put(im, x + 1, y + 1, STONE[4])
    return im


def brick_top():
    im = new(32, 32, STONE[4])
    for x in range(32):
        put(im, x, 0, STONE[5]); put(im, x, 31, STONE[2])
    for y in range(32):
        put(im, 0, y, STONE[5]); put(im, 31, y, STONE[2])
    blob(im, 20, 12, 5, 3, STONE[3], 0.3, 4)
    return im


def moss_top():
    """이끼 낀 돌 윗면."""
    im = brick_top()
    blob(im, 10, 22, 9, 6, FOREST[3], 0.35, 8)
    blob(im, 9, 21, 6, 4, FOREST[4], 0.35, 8)
    return im


def planks(seed=7):
    """나무 판자: 결은 한 방향 길게, 판 사이 그늘 줄, 못 자국."""
    rnd = random.Random(seed)
    im = new(32, 32, EARTH[3])
    for p in range(4):
        y0 = p * 8
        tone = EARTH[rnd.choice([3, 3, 4, 2])]
        for y in range(y0, y0 + 8):
            for x in range(32):
                put(im, x, y, tone)
        for x in range(32):
            put(im, x, y0, EARTH[min(5, EARTH.index(tone) + 1)])
            put(im, x, y0 + 7, EARTH[1])
        for k in range(2):
            gy = y0 + rnd.randint(2, 5)
            gx = rnd.randrange(32)
            for x in range(gx, gx + rnd.randint(6, 14)):
                put(im, x, gy, EARTH[max(1, EARTH.index(tone) - 1)])
        put(im, 2, y0 + 3, SHADE[1]); put(im, 29, y0 + 3, SHADE[1])
    return im


def bark(seed=8):
    rnd = random.Random(seed)
    im = new(32, 32, EARTH[2])
    for i in range(7):
        x = rnd.randrange(32)
        for y in range(32):
            xx = x + int(math.sin(y * 0.3 + i) * 1.2)
            put(im, xx, y, EARTH[1])
            put(im, xx + 1, y, EARTH[3])
    return im


def leaves(seed=9, size=64, pal=FOREST):
    """잎 덩어리: 잎 무리(둥근 덩어리 + 위쪽 밝은 테), 안쪽은 쉰다."""
    rnd = random.Random(seed)
    im = new(size, size, pal[2])
    for i in range(14):
        cx, cy = rnd.randrange(size), rnd.randrange(size)
        r = rnd.randint(5, 8)
        blob(im, cx, cy + 1, r, r - 1, pal[1], 0.25, seed + i)
        blob(im, cx, cy, r - 1, r - 2, pal[3], 0.25, seed + i)
        blob(im, cx - 1, cy - 2, r - 3, r - 4, pal[4], 0.3, seed + i)
        put(im, cx - 2, cy - r + 1, pal[5])
        put(im, cx - 1, cy - r + 1, pal[5])
    return im


def flame():
    """불꽃 판(16×24 — 가운데 연노랑 → 주황 → 붉은 갈색, 테두리 없음)."""
    im = Image.new("RGBA", (16, 24), (0, 0, 0, 0))
    for y in range(24):
        for x in range(16):
            t = y / 23.0
            w = 7 * math.sin(t * math.pi) ** 0.8 * (0.4 + 0.6 * t)
            d = abs(x - 7.5)
            if d < w:
                k = d / max(w, 0.01)
                c = DUSK[5] if k < 0.35 and t > 0.45 else DUSK[4] if k < 0.6 else DUSK[3] if k < 0.85 else DUSK[2]
                im.putpixel((x, y), c + (255,))
    return im


def water_ripple(size=64):
    """물결 무늬(셰이더가 흘림): 밝은 가로 획 몇 개 — 알파만 씀."""
    rnd = random.Random(11)
    im = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    for i in range(18):
        x, y = rnd.randrange(size), rnd.randrange(size)
        L = rnd.randint(3, 7)
        for k in range(L):
            im.putpixel(((x + k) % size, y), (255, 255, 255, 255 if 0 < k < L - 1 else 140))
    return im


def falls(size=32):
    """폭포 결(세로 줄)."""
    rnd = random.Random(12)
    im = new(size, 64, WATER[3])
    for i in range(10):
        x = rnd.randrange(size)
        tone = rnd.choice([WATER[4], (190, 214, 206), WATER[2]])
        y0 = rnd.randrange(64)
        for y in range(y0, y0 + rnd.randint(10, 30)):
            put(im, x, y, tone)
    return im


def masonry(seed=13, size=64):
    """삼면 투영용 돌 쌓기(엇갈린 줄, 줄 높이 16도트 = 0.5유닛)."""
    rnd = random.Random(seed)
    im = new(size, size, SHADE[2])
    for r in range(size // 16):
        y0 = r * 16
        x = -(r % 2) * 12
        while x < size:
            w = rnd.choice([20, 24, 28])
            tone = STONE[rnd.choice([2, 3, 3, 4])]
            ti = STONE.index(tone)
            for yy in range(y0 + 1, y0 + 15):
                for xx in range(x + 1, x + w - 1):
                    put(im, xx, yy, tone)
            for xx in range(x + 1, x + w - 1):
                put(im, xx, y0 + 1, STONE[min(5, ti + 1)])
                put(im, xx, y0 + 14, STONE[max(0, ti - 1)])
            x += w
    return im


def roof(size=32):
    """기와(맞배 지붕): 비늘 줄, 아래 테 그늘."""
    R = [(70, 36, 34), (100, 50, 40), (132, 68, 48), (160, 92, 62)]
    im = new(size, size, R[1])
    for r in range(size // 8):
        y0 = r * 8
        off = (r % 2) * 4
        for x0 in range(-8, size, 8):
            for yy in range(8):
                for xx in range(8):
                    dx = xx - 3.5
                    if dx * dx / 16 + (yy - 2) ** 2 / 36 <= 1:
                        c = R[3] if yy < 2 and xx < 5 else R[2] if yy < 5 else R[1]
                        put(im, x0 + off + xx, y0 + yy, c)
            for xx in range(8):
                put(im, x0 + off + xx, y0 + 7, R[0])
    return im


def cloth(c0, c1, c2, size=32, stripes=False):
    im = new(size, size, c1)
    for y in range(size):
        for x in range(size):
            if stripes:
                put(im, x, y, c1 if (x // 8) % 2 == 0 else (226, 214, 186))
            if y % 6 == 0 and not stripes:
                put(im, x, y, c0)
            if y % 6 == 1 and not stripes:
                put(im, x, y, c2)
    return im


def plaster(size=64):
    rnd = random.Random(21)
    P = [(150, 136, 116), (176, 162, 138), (196, 182, 156)]
    im = new(size, size, P[1])
    for i in range(6):
        blob(im, rnd.randrange(size), rnd.randrange(size), rnd.randint(6, 12), rnd.randint(3, 6), P[0], 0.4, i)
    for i in range(4):
        blob(im, rnd.randrange(size), rnd.randrange(size), rnd.randint(4, 8), rnd.randint(2, 4), P[2], 0.4, i + 20)
    return im


def staves(size=32):
    im = new(size, size, EARTH[3])
    for x in range(size):
        k = x % 6
        c = EARTH[4] if k == 1 else EARTH[2] if k == 5 else EARTH[3]
        for y in range(size):
            put(im, x, y, c)
    return im


def flat(c, size=4):
    return new(size, size, c)


def leaf_tuft(pal, seed=40, size=32):
    """잎 무리 한 장(카메라를 보는 판에 붙임): 둥근 덩이 + 가장자리 뾰족한 잎 끝, 안쪽 두 단. 빛은 그물 법선이 준다."""
    rnd = random.Random(seed)
    im = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    cx, cy, r = size / 2, size / 2 + 1, size / 2 - 4
    for y in range(size):
        for x in range(size):
            dx, dy = x - cx, y - cy
            a = math.atan2(dy, dx)
            rr = r * (0.82 + 0.18 * abs(math.sin(a * 4.5 + seed)))
            if dx * dx + dy * dy <= rr * rr:
                k = (dy + dx * 0.4) / r
                c = pal[4] if k < -0.45 else pal[3] if k < 0.25 else pal[2]
                im.putpixel((x, y), c + (255,))
    for i in range(10):  # 잎 끝
        a = rnd.uniform(-math.pi, math.pi)
        x, y = int(cx + math.cos(a) * (r - 0.5)), int(cy + math.sin(a) * (r - 0.5))
        if 0 <= x < size and 0 <= y < size:
            im.putpixel((x, y), (pal[4] if math.sin(a) < 0 else pal[2]) + (255,))
    for i in range(5):  # 밝은 잎 몇 장
        x, y = int(cx + rnd.uniform(-r * 0.6, r * 0.3)), int(cy + rnd.uniform(-r * 0.7, -r * 0.1))
        im.putpixel((x, y), pal[5] + (255,)); im.putpixel((x + 1, y), pal[4] + (255,))
    return im


def main():
    os.makedirs(OUT, exist_ok=True)
    items = {
        "grass": grass(), "grass_b": grass(5), "dirt": dirt(), "cobble": cobble(), "slab": slab(),
        "rock": rock_face(), "rock_warm": rock_face(15, pal=EARTH), "brick": brick(),
        "brick_top": brick_top(), "moss_top": moss_top(), "planks": planks(), "bark": bark(),
        "leaves": leaves(), "leaves_autumn": leaves(19, pal=[(58, 30, 30), (92, 40, 36), (128, 58, 42), (170, 84, 50), (205, 120, 66), (230, 168, 96)]),
        "flame": flame(), "ripple": water_ripple(), "falls": falls(), "masonry": masonry(), "roof": roof(),
        "cloth": cloth((150, 136, 108), (186, 170, 136), (206, 192, 160)), "cloth_red": cloth((90, 36, 32), (124, 50, 40), (150, 70, 52)),
        "awning": cloth((0, 0, 0), (140, 52, 44), (0, 0, 0), stripes=True), "plaster": plaster(), "barrel": staves(),
        "iron": flat((52, 50, 58)), "window": flat((242, 190, 110)), "fruit": flat((176, 72, 46)), "rockb": rock_face(31, 32, 32, moss=False), "bed": dirt(9), "tuft": leaf_tuft(FOREST), "tuft_autumn": leaf_tuft([(58, 30, 30), (92, 40, 36), (128, 58, 42), (170, 84, 50), (205, 120, 66), (230, 168, 96)], 41),
    }
    for k, im in items.items():
        im.save(os.path.join(OUT, k + ".png"))
    print("textures:", len(items))


if __name__ == "__main__":
    main()

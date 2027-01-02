"""먹선 화풍 사원 소품(2026-12-24 올루네 사원): 큰 종(기운 것·바로 선 것·들보에 매단 것), 비석 다섯, 빈 무덤 둘.
→ assets/ink_kit/temple.webp + assets/dungeon_kit/kit.json 의 temple 시트·great_bell·headstone·open_grave 칸(다시 돌리면 같은 자리를 덮어쓴다).
1도트 = 2×2화소, 1칸 = 32도트. 둘레 선은 굽지 않는다(화면이 긋는다).

python3 tools/art/make_ink_temple.py [--sheet 견본.png]
"""
import json
import os
import sys
import numpy as np
from PIL import Image
from make_ink_flora import OUT, Pic, ROOT, pal

KIT = os.path.join(ROOT, "assets", "dungeon_kit", "kit.json")
BRONZE = pal("#1c1710", "#33291a", "#4d3e25", "#6b5732", "#8a7242", "#a98f58", "#c9b27a")
PATINA = pal("#1b231c", "#2b3a2f", "#3e5344", "#54705c", "#6d8c75", "#8aa78e", "#a9c0a8")
WOOD = pal("#1a130c", "#2c2118", "#40321f", "#54432d", "#69563c", "#7e6a4c", "#93805f")
STONE = pal("#24241f", "#38382f", "#504f44", "#69675a", "#838071", "#9d9988", "#b7b29f")
MOSS = pal("#1d2816", "#2a391d", "#3b4f27", "#526a31", "#6d843d")
SOIL = pal("#17100b", "#241a12", "#372a20", "#513d2b", "#665138", "#786447", "#8c7857")
W0, H0 = 1024, 256


def lvl(p, v):
    return p[int(np.clip(round(v), 0, len(p) - 1))]


def bell(q, cx, cy, half, tall, turn, seed):
    """종 하나. (cx, cy) = 머리 고리, turn = 기운 각(라디안, + = 입이 왼쪽). 옆모습 곡선 + 세로 빛 다섯 단 + 띠·입술 + 녹."""
    r = np.random.default_rng(seed)
    rust = [(r.uniform(-0.9, 0.9), r.uniform(0.15, 0.95), r.uniform(0.1, 0.24)) for _ in range(7)]
    ca, sa = np.cos(turn), np.sin(turn)
    R = int(half + tall) + 4
    for y in range(int(cy) - R, int(cy) + R):
        for x in range(int(cx) - R, int(cx) + R):
            dx, dy = x - cx, y - cy
            u, v = dx * ca + dy * sa, -dx * sa + dy * ca  # 종 안 좌표: u 옆, v 아래
            t = v / tall
            if -0.16 <= t < 0.02 and 1.6 < np.hypot(u, (v + tall * 0.06) * 1.0) < 3.9:
                q.dot(x, y, lvl(BRONZE, 3 - u * 0.4))
                continue
            if not 0 <= t <= 1.0:
                # 입 안쪽: 기운 종은 아래로 어두운 타원이 보인다
                if 1.0 < t < 1.16 and (u / half) ** 2 + ((t - 1.0) / 0.15) ** 2 < 0.92:
                    q.dot(x, y, BRONZE[0] if (u / half) ** 2 + ((t - 1.0) / 0.15) ** 2 < 0.66 else BRONZE[2])
                continue
            w = half * (0.5 * min(1.0, (t / 0.14) ** 0.5) + 0.12 * t + 0.38 * max(0.0, t - 0.35) ** 1.7 / 0.65 ** 1.7)
            if w <= 0 or abs(u) > w:
                continue
            s = u / w
            # 빛은 화면 북서쪽 — 기운 만큼 돌려서
            lit = -s * ca - 0.55 * sa * (1 if turn > 0 else -1)
            lv = 3.1 + lit * 2.1 - t * 0.5
            if abs(s + 0.42) < 0.1 and 0.1 < t < 0.86:
                lv += 1.1
            band = 0.2 < t < 0.24 or 0.62 < t < 0.665 or 0.7 < t < 0.73
            if band:
                lv -= 1.5
            elif 0.665 <= t <= 0.7:
                lv += 0.7
            if t > 0.9:
                lv += 0.9 if t < 0.95 else -0.9
            # 가운데 새김: 지평선에 반쯤 걸린 해
            sun = np.hypot(s * 1.15, (t - 0.5) * 2.4)
            if t < 0.5 and 0.2 < sun < 0.28 or (abs(t - 0.51) < 0.016 and abs(s) < 0.45):
                lv -= 1.6
            green = any((s - a) ** 2 + ((t - b) * 1.4) ** 2 < c * c for a, b, c in rust)
            lv += ((x * 7 + y * 13) % 5 == 0) * -0.35
            q.dot(x, y, lvl(PATINA if green else BRONZE, lv))


def beam(q, x0, y0, x1, y1, th, seed):
    """각진 들보: 윗면 밝은 줄, 아래 그늘, 나뭇결."""
    n = int(max(abs(x1 - x0), abs(y1 - y0))) + 1
    ln = np.hypot(x1 - x0, y1 - y0)
    nx, ny = -(y1 - y0) / ln, (x1 - x0) / ln
    if ny < 0 or (ny == 0 and nx > 0):
        nx, ny = -nx, -ny
    r = np.random.default_rng(seed)
    grain = r.normal(0, 0.5, int(th) + 2)
    for i in range(n * 2):
        f = i / (n * 2 - 1)
        for k in range(int(th * 2)):
            d = k / 2 - th / 2
            e = (k / 2) / th
            lv = 4.6 - e * 3.0 + grain[int(k / 2)] + (0.5 if (int(f * ln) + int(k / 2) * 5) % 9 == 0 else 0)
            if f * ln < 1.2 or f * ln > ln - 1.2:
                lv -= 1.0
            q.dot(round(x0 + (x1 - x0) * f + nx * d), round(y0 + (y1 - y0) * f + ny * d), lvl(WOOD, lv))


def tufts(q, xs, y, seed):
    r = np.random.default_rng(seed)
    for x in xs:
        for k in range(int(r.integers(2, 5))):
            q.dot(x + (1 if k > 2 and r.random() < 0.5 else 0), y - k, lvl(MOSS, 1 + k * 0.8))


def leaning(w, h, fx, fy, seed):
    """떨어져 기운 종: 부러진 들보에 기대 반쯤 누웠다."""
    q = Pic(w, h, seed)
    q.shade(fx + 1, fy - 1, 21, 6, 110)
    beam(q, fx - 21, fy - 4, fx + 6, fy - 27, 5, seed)
    bell(q, fx - 9, fy - 29, 16, 27, -0.5, seed + 1)
    beam(q, fx + 13, fy - 2, fx + 25, fy - 5, 5, seed + 2)
    tufts(q, [fx - 20, fx - 17, fx - 3, fx + 2, fx + 9, fx + 21], fy + 1, seed)
    return q


def upright(w, h, fx, fy, seed):
    """바로 세운 종: 굵은 버팀목 둘에 다시 걸었다."""
    q = Pic(w, h, seed)
    q.shade(fx, fy - 1, 23, 5, 110)
    for sx in (-1, 1):
        beam(q, fx + sx * 21, fy, fx + sx * 16, fy - 46, 5, seed + sx)
    beam(q, fx - 22, fy - 46, fx + 22, fy - 46, 6, seed + 3)
    bell(q, fx, fy - 40, 15, 27, 0.0, seed + 1)
    tufts(q, [fx - 23, fx - 18, fx + 18, fx + 23], fy + 1, seed)
    return q


def hung(w, h, fx, fy, seed, turn):
    """종루의 종: 높은 틀에 매달린 채 기울어 멈췄다."""
    q = Pic(w, h, seed)
    q.shade(fx, fy - 1, 21, 5, 110)
    for sx in (-1, 1):
        beam(q, fx + sx * 19, fy, fx + sx * 19, fy - 56, 5, seed + sx)
        beam(q, fx + sx * 19, fy - 42, fx + sx * 10, fy - 53, 3, seed + 7 + sx)
    beam(q, fx - 22, fy - 56, fx + 22, fy - 56, 6, seed + 3)
    bell(q, fx, fy - 50, 13, 24, turn, seed + 1)
    return q


def stone(w, h, fx, fy, seed, half, tall, kind, lean=0.0):
    """비석: 둥근·뾰족·네모·부러진 머리 + 새긴 반쪽 해와 글줄 두셋, 오른쪽 옆면, 이끼."""
    q = Pic(w, h, seed)
    r = q.r
    q.shade(fx + 1, fy - 1, half + 4, 4, 110)
    jag = [r.integers(0, 4) for _ in range(half * 2 + 3)]
    moss = [(r.uniform(-1, 1), r.uniform(0, 1), r.uniform(0.18, 0.42)) for _ in range(3)]
    for yy in range(tall + 1):
        t = yy / tall  # 0 밑, 1 위
        for xx in range(-half, half + 3):
            s = xx / half
            top = 1.0
            c = min(1.0, abs(s))
            if kind == "round":
                top = 1.0 - (1 - np.sqrt(max(0.0, 1 - c * c))) * half / tall
            elif kind == "point":
                top = 1.0 - c * 0.3
            elif kind == "broken":
                top = 0.62 + 0.18 * s + jag[xx + half] * 0.03
            side = xx > half
            if side:
                top -= 0.12
            if t > top:
                continue
            edge = top - t
            lv = 3.5 - s * 0.7 + t * 0.7 + r.normal(0, 0.22)
            if edge * tall < 2 or xx <= -half + 1:
                lv += 1.2
            if side:
                lv = 1.2
            if yy <= 1:
                lv -= 1.4
            # 새김
            if not side and kind != "broken":
                sun = np.hypot(xx, (t - 0.6) * tall * 1.0)
                if t > 0.6 and abs(sun - half * 0.52) < 0.7 or (abs(yy - int(0.6 * tall)) < 1 and abs(xx) < half * 0.8):
                    lv -= 2.0
                if yy in (int(0.42 * tall), int(0.27 * tall)) and abs(xx) < half * 0.6 and (xx * 3 + yy) % 5:
                    lv -= 1.5
            g = any((s - a) ** 2 + ((t - b) * tall / half * 0.7) ** 2 < c2 * c2 * 2 for a, b, c2 in moss) and not side
            q.dot(round(fx + xx + lean * yy), fy - yy, lvl(MOSS, 1.2 + t * 1.6 + r.normal(0, 0.5)) if g else lvl(STONE, lv))
    if kind == "broken":  # 떨어진 조각
        for yy in range(6):
            for xx in range(9 - yy // 2):
                q.dot(fx + half + 4 + xx, fy + 1 - yy, lvl(STONE, 2.2 + yy * 0.45 - xx * 0.12))
    tufts(q, [fx - half - 1, fx - half + 2, fx + half, fx + half + 3], fy + 1, seed)
    return q


def grave(w, h, fx, fy, seed, flip):
    """빈 무덤: 안에서 열린 구덩이 — 북쪽 흙벽이 보이고 바닥은 어둡다. 옆에 밀려난 흙더미와 널.
    2027-01-02(P3): 모서리가 둥글고 둘레가 2~3도트 덩어리로 무너진 구덩이, 가운데가 부푼 흙더미(옛 것은 자로 자른 네모와 길쭉한 타원이었다)."""
    q = Pic(w, h, seed)
    r = q.r
    gw, gh = 12.5, 21.5
    m = -1 if flip else 1
    ph = r.uniform(0, 6.283, 4)
    wave = lambda t: np.sin(t * 2 + ph[0]) * 0.05 + np.sin(t * 5 + ph[1]) * 0.045 + np.sin(t * 9 + ph[2]) * 0.03

    def rim(x, y):
        """1 = 구덩이 둘레(둥근 네모), 안은 < 1"""
        d = (abs(x / gw) ** 3.4 + abs(y / gh) ** 3.4) ** (1 / 3.4)
        return d + wave(np.arctan2(y / gh, x / gw))

    # 흙더미: 세 덩이가 이어진 둔덕. 왼쪽 위가 밝고 바깥은 풀 사이로 흩어진다
    mounds = [(gw + 9.5, -9, 7.5, 9), (gw + 11, 3, 8.5, 10), (gw + 8.5, 13, 6.5, 7.5)]
    for y in range(-26, 27):
        for x in range(0, int(gw) + 22):
            best = None
            for cx, cy, rx, ry in mounds:
                dx, dy = (x - cx) / rx, (y - cy) / ry
                d = np.hypot(dx, dy) + wave(np.arctan2(dy, dx)) * 1.6
                if d < 1 and (best is None or d < best[0]):
                    best = (d, dx, dy)
            if best is None:
                continue
            d, dx, dy = best
            up = np.sqrt(max(0.0, 1 - d * d))
            lv = 2.0 + up * 1.7 - dx * m * 0.9 - dy * 1.3
            if (x // 2 * 7 + y // 2 * 13 + seed) % 9 == 0:  # 흙덩이: 2도트짜리
                lv += 1.1 if up > 0.4 else -0.9
            q.dot(fx + m * x, fy + y, lvl(SOIL, np.round(lv)))
    for k in range(9):  # 굴러 나간 흙덩이
        a = r.uniform(-1.3, 1.3)
        x, y = gw + 11 + np.cos(a) * 11, np.sin(a) * 19
        for ox, oy, l in ((0, 0, 4), (1, 0, 3), (0, 1, 2), (1, 1, 1)):
            q.dot(fx + m * (x + ox), fy + y + oy, lvl(SOIL, l))
    for y in range(-25, 26):
        for x in range(-16, 17):
            d = rim(x + 0.5, y + 0.5)
            if d > 1.16:
                continue
            if d > 1.0:  # 무너진 테: 위·왼쪽은 그늘진 안턱, 아래·오른쪽은 볕 받는 턱
                q.dot(fx + x, fy + y, lvl(SOIL, 5 if y > 4 or x > 6 else 4 if d > 1.08 else 3))
                continue
            north = sum(1 for i in range(1, 13) if rim(x + 0.5, y + 0.5 - i) <= 1.0)  # 북쪽 가장자리에서 몇 도트
            side = rim(x + 2.6, y + 0.5) > 1.0
            if north < 3:
                lv = 3
            elif north < 7:
                lv = 2 if (x // 3 + north // 2) % 3 else 3
            elif north < 11:
                lv = 2 if (x // 4) % 2 else 1
            elif side:
                lv = 2
            else:
                lv = 1 if y < 8 or (x // 3 + y // 3) % 4 == 0 else 0.9
            q.dot(fx + x, fy + y, lvl(SOIL, lv))
    for k in range(13):  # 바닥의 삭은 널 두 장
        for t in range(4):
            if k > 1 or t > 1:
                q.dot(fx - 7 + t, fy - 2 + k, lvl(WOOD, 2.6 - t * 0.5))
            if 2 < k < 11:
                q.dot(fx + 2 + t, fy - 4 + k, lvl(WOOD, 2.0 - t * 0.5))
    return q


# id, 변형, 폭·높이·발(도트), 그림
CELLS = [
    ("great_bell", "leaning", 60, 56, 28, 48, lambda *z: leaning(*z, 501)),
    ("great_bell", "upright", 60, 60, 30, 54, lambda *z: upright(*z, 511)),
    ("great_bell", "hung_l", 52, 70, 26, 64, lambda *z: hung(*z, 521, 0.42)),
    ("great_bell", "hung_r", 52, 70, 26, 64, lambda *z: hung(*z, 531, -0.5)),
    ("headstone", "round", 30, 32, 13, 28, lambda *z: stone(*z, 541, 9, 23, "round")),
    ("headstone", "point", 30, 34, 13, 30, lambda *z: stone(*z, 542, 8, 26, "point", 0.05)),
    ("headstone", "square", 30, 28, 13, 24, lambda *z: stone(*z, 543, 9, 19, "square", -0.06)),
    ("headstone", "leaning", 36, 32, 13, 28, lambda *z: stone(*z, 544, 9, 22, "round", 0.3)),
    ("headstone", "broken", 40, 28, 13, 24, lambda *z: stone(*z, 545, 9, 22, "broken")),
    ("open_grave", "a", 66, 54, 24, 27, lambda *z: grave(*z, 551, False)),
    ("open_grave", "b", 66, 54, 42, 27, lambda *z: grave(*z, 552, True)),
]
ENTRIES = {
    "great_bell": {"cat": "shrine", "layer": "stand", "name_ko": "사원의 큰 종", "sheet": "temple", "tags": ["temple", "metal", "wood"], "collide": [[-0.65, -0.3, 1.3, 0.6]], "interact": "examine"},
    "headstone": {"cat": "structure", "layer": "stand", "name_ko": "비석", "sheet": "temple", "tags": ["stone", "ruin", "temple"], "collide": [[-0.3, -0.2, 0.6, 0.4]]},
    "open_grave": {"cat": "structure", "layer": "decal", "name_ko": "빈 무덤", "sheet": "temple", "tags": ["ruin", "temple"]},
}


def main():
    im = Image.new("RGBA", (W0, H0))
    x = y = row = 0
    ents = {k: dict(v, variants={}) for k, v in ENTRIES.items()}
    for aid, v, w, h, fx, fy, fn in CELLS:
        if x + w * 2 + 4 > W0:
            x, y, row = 0, y + row + 4, 0
        im.paste(fn(w, h, fx, fy).image().resize((w * 2, h * 2), Image.NEAREST), (x, y))
        ents[aid]["variants"][v] = {"frames": [[x, y, w * 2, h * 2, float(fx * 2), float(fy * 2)]]}
        x += w * 2 + 4
        row = max(row, h * 2)
    im.save(os.path.join(OUT, "temple.webp"), lossless=True, quality=100, method=4)
    # kit.json은 한 줄에 하나씩 적힌 글이라 해당 줄만 넣거나 바꾼다
    s = open(KIT, encoding="utf-8").read()
    J = lambda o: json.dumps(o, ensure_ascii=False, separators=(",", ":"))
    lines = [ln for ln in s.split("\n") if not any(ln.startswith('"%s":' % k) for k in list(ents) + ["temple"])]
    i = next(k for k, ln in enumerate(lines) if ln.startswith('"terrain":{"path"'))
    lines.insert(i, '"temple":%s,' % J({"path": "res://assets/ink_kit/temple.webp", "size": [W0, H0]}))
    i = next(k for k, ln in enumerate(lines) if ln.startswith('"temple_bell":'))
    lines[i:i] = ['"%s":%s,' % (k, J(e)) for k, e in ents.items()]
    s2 = "\n".join(lines)
    json.loads(s2)
    if s2 != s:
        open(KIT, "w", encoding="utf-8").write(s2)
    if "--sheet" in sys.argv:
        bg = Image.new("RGBA", (W0, H0), (74, 78, 58, 255))
        bg.alpha_composite(im)
        bg.convert("RGB").save(sys.argv[sys.argv.index("--sheet") + 1])
    print("먹선 사원 소품 %d점" % len(CELLS))


if __name__ == "__main__":
    main()

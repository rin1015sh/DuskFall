"""먹선 화풍 실내 벽 장식(2026-12-23 — scenes/battle/building_inner.gd가 쓴다): 벽지 무늬 한 장 + 벽에 거는 것 한 장.

python3 tools/art/make_ink_walls.py → assets/ink_tex/paper.png(256 되풀이, 밝은 회색 — 색은 꼭짓점 색으로), wallart.png(256×256, 자리는 building_inner.gd ART)
"""
import os
import numpy as np
from PIL import Image, ImageDraw

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "assets", "ink_tex")
INK = (26, 18, 16)
GOLD = [(92, 62, 30), (150, 106, 48), (204, 158, 78), (236, 204, 128)]
WOOD = [(48, 30, 21), (78, 50, 33), (108, 73, 48), (140, 100, 66)]
IRON = [(40, 40, 46), (72, 74, 82), (112, 116, 124), (164, 168, 172)]
CLOTH = {"red": [(62, 20, 22), (98, 32, 32), (134, 48, 42), (164, 72, 56)],
         "blue": [(24, 32, 56), (38, 52, 86), (56, 78, 116), (86, 112, 146)],
         "green": [(24, 38, 28), (38, 60, 42), (58, 84, 56), (88, 114, 74)]}


class Art:
    def __init__(self, w, h, seed):
        self.im = Image.new("RGBA", (w, h))
        self.d = ImageDraw.Draw(self.im)
        self.w, self.h, self.r = w, h, np.random.default_rng(seed)

    def box(self, x0, y0, x1, y1, c, line=INK):
        self.d.rectangle((x0, y0, x1, y1), fill=c, outline=line)

    def dots(self, rows, x, y, cols):
        for j, row in enumerate(rows):
            for i, ch in enumerate(row):
                if ch != ".":
                    self.im.putpixel((x + i, y + j), (*cols[ch], 255))


def tapestry(name, w, h, seed):
    a = Art(w, h, seed)
    p = CLOTH[name]
    a.box(0, 1, w - 1, 4, WOOD[2])
    a.d.line((1, 2, w - 2, 2), fill=WOOD[3])
    for x in range(3, w - 3):
        fold = np.sin(x * 0.62 + seed) + 0.5 * np.sin(x * 0.27)
        lv = 1 + int(fold > -0.5) + int(fold > 0.9)
        for y in range(5, h - 5):
            a.im.putpixel((x, y), (*p[max(0, lv - (1 if y > h - 12 or y < 8 else 0))], 255))
    for x in (3, w - 4):
        a.d.line((x, 5, x, h - 6), fill=INK)
    for x in (5, w - 6):
        a.d.line((x, 6, x, h - 8), fill=GOLD[1])
    for y in (7, h - 9):
        a.d.line((5, y, w - 6, y), fill=GOLD[1])
        a.d.line((6, y + 1, w - 7, y + 1), fill=GOLD[2])
    cx, cy = w // 2, h // 2
    if name == "red":  # 마름모 겹
        for k, c in ((9, GOLD[1]), (6, GOLD[2]), (3, p[0])):
            a.d.polygon([(cx, cy - k - 3), (cx + k, cy), (cx, cy + k + 3), (cx - k, cy)], fill=c, outline=INK)
        for s in (-1, 1):
            a.d.ellipse((cx - 2, cy + s * 16 - 2, cx + 2, cy + s * 16 + 2), fill=GOLD[2], outline=INK)
    elif name == "blue":  # 지는 해
        for k in range(12):
            t = k * np.pi / 6
            a.d.line((cx, cy, cx + 11 * np.cos(t), cy + 11 * np.sin(t)), fill=GOLD[2 if k % 2 else 1])
        a.d.ellipse((cx - 6, cy - 6, cx + 6, cy + 6), fill=GOLD[2], outline=INK)
        a.d.ellipse((cx - 3, cy - 4, cx + 1, cy), fill=GOLD[3])
    else:  # 나무
        a.d.line((cx, cy - 2, cx, cy + 13), fill=GOLD[1], width=2)
        for dx, dy, k in ((0, -9, 6), (-6, -3, 5), (6, -3, 5), (0, -2, 5)):
            a.d.ellipse((cx + dx - k, cy + dy - k, cx + dx + k, cy + dy + k), fill=GOLD[1])
        for dx, dy, k in ((-1, -10, 4), (-7, -4, 3), (5, -4, 3)):
            a.d.ellipse((cx + dx - k, cy + dy - k, cx + dx + k, cy + dy + k), fill=GOLD[2])
        a.d.line((cx - 7, cy + 14, cx + 7, cy + 14), fill=GOLD[2])
    for x in range(3, w - 3):  # 술
        a.d.line((x, h - 6, x, h - 6 + (4 if x % 3 else 2)), fill=GOLD[2] if x % 3 == 1 else (GOLD[1] if x % 3 else INK))
    return a.im


def frame(a, x0, y0, x1, y1):
    a.box(x0, y0, x1, y1, GOLD[1])
    a.d.line((x0 + 1, y0 + 1, x1 - 1, y0 + 1), fill=GOLD[3])
    a.d.line((x0 + 1, y0 + 1, x0 + 1, y1 - 1), fill=GOLD[2])
    a.d.rectangle((x0 + 3, y0 + 3, x1 - 3, y1 - 3), outline=INK)


def landscape(w, h, seed):
    a = Art(w, h, seed)
    frame(a, 0, 2, w - 1, h - 1)
    for y in range(6, h - 4):
        f = (y - 6) / (h - 10)
        a.d.line((4, y, w - 5, y), fill=(196, 148, 98) if f < 0.25 else ((222, 180, 118) if f < 0.5 else (70, 82, 56)))
    a.d.ellipse((w * 0.62 - 3, 9, w * 0.62 + 3, 15), fill=(246, 222, 160))
    for x in range(4, w - 4):
        t = int(h * 0.5 + 4 * np.sin(x * 0.23) + 2 * np.sin(x * 0.6))
        a.d.line((x, t, x, h - 9), fill=(84, 84, 98))
        t2 = int(h * 0.68 + 2 * np.sin(x * 0.4 + 2))
        a.d.line((x, t2, x, h - 5), fill=(58, 72, 46) if x % 5 else (88, 98, 58))
    return a.im


def portrait(w, h, seed):
    a = Art(w, h, seed)
    frame(a, 0, 0, w - 1, h - 1)
    a.d.rectangle((4, 4, w - 5, h - 5), fill=(56, 44, 38))
    c = w // 2
    a.d.pieslice((c - 8, h - 17, c + 7, h + 3), 180, 360, fill=CLOTH["blue"][1], outline=INK)
    a.d.rectangle((4, h - 5, w - 5, h - 4), fill=INK)
    a.d.line((0, h - 1, w - 1, h - 1), fill=INK)
    a.d.rectangle((1, h - 3, w - 2, h - 2), fill=GOLD[1])
    a.d.ellipse((c - 4, 7, c + 3, 17), fill=(206, 164, 128), outline=INK)
    a.d.chord((c - 5, 5, c + 4, 14), 170, 370, fill=(92, 74, 62), outline=INK)
    return a.im


def shield(w, h, seed):
    a = Art(w, h, seed)
    for s in (-1, 1):  # 엇갈린 칼
        c = w // 2
        a.d.line((c - s * 13, 1, c + s * 11, h - 5), fill=INK, width=4)
        a.d.line((c - s * 13, 1, c + s * 11, h - 5), fill=IRON[3], width=2)
        a.d.line((c + s * 5, h - 5, c + s * 12, h - 11), fill=GOLD[2], width=2)
    pts = [(c - 9, 6), (c + 9, 6), (c + 9, 17), (c, h - 2), (c - 9, 17)]
    a.d.polygon(pts, fill=CLOTH["red"][2], outline=INK)
    a.d.polygon([(c, 7), (c + 8, 7), (c + 8, 17), (c, h - 4)], fill=CLOTH["red"][1])
    a.d.line((c, 7, c, h - 4), fill=GOLD[2], width=2)
    a.d.line((c - 8, 13, c + 8, 13), fill=GOLD[2], width=2)
    return a.im


def antlers(w, h, seed):
    a = Art(w, h, seed)
    c = w // 2
    bone = (206, 186, 148)
    for s in (-1, 1):
        for wd, col in ((3, INK), (1, bone)):
            a.d.line([(c + s * 3, h - 10), (c + s * 9, h - 13), (c + s * 14, 8), (c + s * 12, 2)], fill=col, width=wd)
            a.d.line([(c + s * 10, h - 14), (c + s * 8, 5)], fill=col, width=wd)
            a.d.line([(c + s * 13, 12), (c + s * 17, 6)], fill=col, width=wd)
    a.d.polygon([(c - 7, h - 13), (c + 7, h - 13), (c + 5, h - 3), (c, h - 1), (c - 5, h - 3)], fill=WOOD[2], outline=INK)
    a.d.ellipse((c - 3, h - 12, c + 3, h - 3), fill=bone, outline=INK)
    return a.im


def sconce(w, h, seed):
    a = Art(w, h, seed)
    c = w // 2
    a.d.line((c, h - 9, c, h - 1), fill=INK, width=3)
    a.d.line((c, h - 9, c, h - 2), fill=IRON[2])
    a.box(c - 5, h - 11, c + 5, h - 8, IRON[1])
    a.d.line((c - 4, h - 10, c + 4, h - 10), fill=IRON[2])
    a.box(c - 2, h - 19, c + 2, h - 11, (222, 208, 172))
    a.d.ellipse((c - 3, 1, c + 3, h - 18), fill=(232, 138, 52))
    a.d.ellipse((c - 1, 4, c + 1, h - 19), fill=(255, 236, 160))
    return a.im


def shelf(w, h, seed, books):
    a = Art(w, h, seed)
    r = a.r
    x = 4
    while x < w - 7:
        if books and r.random() < 0.88:
            bw, bh = int(r.integers(3, 5)), int(r.integers(9, 14))
            c = list(CLOTH.values())[int(r.integers(3))][int(r.integers(1, 4))]
            a.box(x, h - 7 - bh, x + bw, h - 7, c)
            a.im.putpixel((x + 2, h - 5 - bh + 1), (*GOLD[2], 255))
            x += bw
        else:
            bw, bh = int(r.integers(5, 8)), int(r.integers(7, 12))
            c = [(150, 92, 58), (96, 112, 92), (176, 156, 118), (74, 92, 112)][int(r.integers(4))]
            a.d.rounded_rectangle((x, h - 7 - bh, x + bw, h - 7), 2, fill=c, outline=INK)
            a.d.line((x + 2, h - 5 - bh, x + 2, h - 10), fill=tuple(min(255, v + 40) for v in c))
            a.d.line((x + 1, h - 8 - bh, x + bw - 1, h - 8 - bh), fill=WOOD[3])
            x += bw + 2
    a.box(0, h - 7, w - 1, h - 4, WOOD[2])
    a.d.line((1, h - 6, w - 2, h - 6), fill=WOOD[3])
    for x in (5, w - 7):
        a.d.polygon([(x, h - 4), (x + 3, h - 4), (x, h - 1)], fill=WOOD[1], outline=INK)
    return a.im


def herbs(w, h, seed):
    a = Art(w, h, seed)
    a.d.line((0, 1, w - 1, 1), fill=INK, width=3)
    a.d.line((0, 1, w - 1, 1), fill=WOOD[3])
    cs = [[(58, 76, 44), (96, 116, 62)], [(118, 84, 46), (172, 132, 70)], [(94, 66, 92), (142, 106, 134)], [(130, 48, 34), (184, 84, 52)]]
    for i, x in enumerate(range(5, w - 3, 8)):
        c = cs[(i + seed) % 4]
        ln = int(a.r.integers(9, h - 5))
        a.d.line((x, 2, x, 5), fill=(196, 176, 130))
        a.d.polygon([(x, 4), (x + 4, 4 + ln), (x - 4, 4 + ln)], fill=c[0], outline=INK)
        for k in range(14):
            y = int(a.r.integers(7, 4 + ln))
            s = max(1, int((y - 4) * 4 / ln))
            a.im.putpixel((x + int(a.r.integers(-s, s + 1)), y), (*c[1], 255))
    return a.im


def tools(w, h, seed):
    a = Art(w, h, seed)
    a.box(0, 1, w - 1, 4, WOOD[1])
    a.d.line((7, 4, 7, h - 2), fill=INK, width=3)
    a.d.line((7, 4, 7, h - 3), fill=WOOD[3])
    a.d.pieslice((3, h - 14, 21, h + 2), 190, 300, fill=IRON[2], outline=INK)
    a.d.polygon([(20, 6), (24, 6), (27, h - 6), (18, h - 6)], fill=IRON[2], outline=INK)
    a.box(19, 3, 25, 8, WOOD[2])
    a.d.line((w - 7, 4, w - 7, h - 5), fill=INK, width=3)
    a.d.line((w - 7, 4, w - 7, h - 6), fill=WOOD[3])
    a.d.polygon([(w - 13, h - 12), (w - 3, h - 14), (w - 3, h - 5), (w - 13, h - 7)], fill=IRON[1], outline=INK)
    return a.im


def web(w, h, seed):
    a = Art(w, h, seed)
    c = (176, 176, 170, 255)
    for k in range(6):
        t = k * np.pi / 10
        a.d.line((0, 0, (w - 2) * np.cos(t), (h - 2) * np.sin(t)), fill=c)
    for q in (0.35, 0.6, 0.85):
        a.d.line([(w * q * np.cos(k * np.pi / 10) * (0.9 if k % 2 else 1), h * q * np.sin(k * np.pi / 10)) for k in range(6)], fill=c)
    return a.im


def chains(w, h, seed):
    a = Art(w, h, seed)
    a.box(0, 0, w - 1, 3, IRON[1])
    for x, ln in ((4, h - 9), (w - 6, h - 14)):
        for y in range(4, ln, 4):
            a.d.ellipse((x - 2, y, x + 2, y + 4), outline=INK)
            a.d.line((x - 1, y + 1, x - 1, y + 3), fill=IRON[2])
        a.d.ellipse((x - 4, ln, x + 4, ln + 7), outline=INK, width=3)
        a.d.ellipse((x - 3, ln + 1, x + 3, ln + 6), outline=IRON[2])
    return a.im


def medallion(w, h, seed):
    """돌에 새긴 지는 해."""
    a = Art(w, h, seed)
    c = (w - 1) / 2
    st = [(86, 88, 84), (122, 124, 116), (158, 158, 146), (194, 192, 176)]
    a.d.ellipse((0, 0, w - 1, h - 1), fill=st[1], outline=INK)
    a.d.ellipse((2, 2, w - 3, h - 3), fill=st[2], outline=st[0])
    for k in range(12):
        t = k * np.pi / 6
        a.d.line((c, c, c + (c - 4) * np.cos(t), c + (c - 4) * np.sin(t)), fill=st[0 if k % 2 else 3])
    a.d.ellipse((c - 5, c - 5, c + 5, c + 5), fill=st[2], outline=INK)
    a.d.arc((c - 4, c - 4, c + 4, c + 4), 150, 300, fill=st[3])
    return a.im


def paper():
    """벽지: 세로 줄 + 엇갈린 꽃무늬(32×32 되풀이) + 바랜 얼룩. 밝은 회색."""
    pat = ["......##......", ".....#oo#.....", "....#oooo#....", ".##..#oo#..##.", "#oo#..##..#oo#", "#ooo#.##.#ooo#", ".#ooo#oo#ooo#.", "..#oooooooo#..", "...##oooo##...",
           "..#o##oo##o#..", ".#oo#.##.#oo#.", "..##..##..##..", "......##......", ".....#oo#.....", "......##......"]
    g = np.full((256, 256), 178, int)
    for x in range(256):
        if x % 32 in (0, 1):
            g[:, x] = 158
        elif x % 32 in (2, 31):
            g[:, x] = 190
    for j in range(8):
        for i in range(8):
            y0, x0 = j * 32 + (16 if i % 2 else 0) + 8, i * 32 + 10
            for y, row in enumerate(pat):
                for x, ch in enumerate(row):
                    if ch != ".":
                        g[(y0 + y) % 256, (x0 + x) % 256] = 212 if ch == "o" else 148
    n = np.random.default_rng(301).normal(size=(256, 256))
    f = np.fft.fft2(n)
    k = np.hypot(np.fft.fftfreq(256)[:, None], np.fft.fftfreq(256)[None])
    m = np.real(np.fft.ifft2(f * np.exp(-(k * 26) ** 2)))
    m = m / m.std()
    g = g - 13 * (m > 0.9) - 13 * (m > 1.7) + 8 * (m < -1.1)
    return Image.fromarray(np.stack([np.clip(g, 0, 255)] * 3 + [np.full_like(g, 255)], -1).astype(np.uint8), "RGBA")


SHEET = [("tapestry_red", 0, 0, tapestry("red", 40, 52, 1)), ("tapestry_blue", 44, 0, tapestry("blue", 40, 52, 2)), ("tapestry_green", 88, 0, tapestry("green", 40, 52, 3)),
         ("landscape", 132, 0, landscape(44, 30, 4)), ("portrait", 180, 0, portrait(26, 34, 5)), ("shield", 210, 0, shield(36, 32, 6)),
         ("antlers", 132, 36, antlers(38, 28, 7)), ("sconce", 212, 36, sconce(14, 28, 8)), ("medallion", 176, 38, medallion(30, 30, 9)),
         ("shelf_jars", 0, 72, shelf(46, 24, 10, False)), ("shelf_books", 52, 72, shelf(46, 24, 11, True)), ("herbs", 104, 72, herbs(46, 24, 12)),
         ("tools", 156, 72, tools(40, 30, 13)), ("web", 200, 72, web(26, 20, 14)), ("chains", 230, 72, chains(22, 34, 15))]


def main():
    im = Image.new("RGBA", (256, 256))
    for _, x, y, p in SHEET:
        im.paste(p, (x, y))
    im.save(os.path.join(OUT, "wallart.png"))
    paper().save(os.path.join(OUT, "paper.png"))
    print("벽 장식 →", ", ".join('"%s": Rect2(%d, %d, %d, %d)' % (n, x, y, *p.size) for n, x, y, p in SHEET))


if __name__ == "__main__":
    main()

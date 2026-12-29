"""배움 카드 그림의 붓(2026-12-28): 480×210 도트 화폭. 바탕색(바닥·벽·소품·인물)을 칠하고, 빛을 도트 무늬로 끊어 곱하고, 스스로 빛나는 것을 얹는다.
장면은 tutor_art.py. 인물은 tools/tutor_figures.gd가 게임 인형을 낮은 눈높이에서 찍은 것."""
import math, os, random
import numpy as np
from PIL import Image, ImageDraw

W, H = 480, 210
BAYER = np.array([[0, 8, 2, 10], [12, 4, 14, 6], [3, 11, 1, 9], [15, 7, 13, 5]]) / 16.0 - 0.47
YY, XX = np.mgrid[0:H, 0:W].astype(float)
DIGITS = {'0': '01110 10001 10011 10101 11001 10001 01110', '1': '00100 01100 00100 00100 00100 00100 01110', '2': '01110 10001 00001 00110 01000 10000 11111',
          '3': '11110 00001 00001 01110 00001 00001 11110', '4': '00010 00110 01010 10010 11111 00010 00010', '5': '11111 10000 11110 00001 00001 10001 01110',
          '6': '00110 01000 10000 11110 10001 10001 01110', '7': '11111 00001 00010 00100 01000 01000 01000', '8': '01110 10001 10001 01110 10001 10001 01110',
          '9': '01110 10001 10001 01111 00001 00010 01100', '+': '00000 00100 00100 11111 00100 00100 00000', '-': '00000 00000 00000 11111 00000 00000 00000',
          '%': '11001 11010 00010 00100 01000 01011 10011', '=': '00000 00000 11111 00000 11111 00000 00000', '!': '00100 00100 00100 00100 00100 00000 00100',
          'z': '00000 00000 11111 00010 00100 01000 11111'}


def rgb(c):
    if isinstance(c, str):
        return tuple(int(c[i:i + 2], 16) for i in (1, 3, 5))
    return tuple(int(v) for v in c)


def mix(a, b, t):
    a, b = rgb(a), rgb(b)
    return tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(3))


class Art:
    figs = ''

    def __init__(s, base='#2a2622', seed=1):
        s.im = Image.new('RGB', (W, H), base)
        s.d = ImageDraw.Draw(s.im)
        s.r = random.Random(seed)
        s.light = np.zeros((H, W, 3))
        s.glow = Image.new('RGBA', (W, H), (0, 0, 0, 0))  # 스스로 빛나는 것(빛을 곱하지 않는다)
        s.g = ImageDraw.Draw(s.glow)
        s.figures = []  # 테두리 빛을 두를 자리
        s.lamps = []

    # ---- 빛 ----
    def ambient(s, c, k=1.0):
        s.light += np.array(rgb(c)) / 255.0 * k

    def lamp(s, x, y, c, r, k=1.0, squash=1.0, rim=True):
        d = np.sqrt((XX - x) ** 2 + ((YY - y) * squash) ** 2) / r
        f = np.clip(1.0 - d, 0, 1) ** 1.6
        s.light += f[..., None] * np.array(rgb(c)) / 255.0 * k
        if rim:
            s.lamps.append((x, y, rgb(c), r, k))

    def shaft(s, pts, c, k=0.5, soft=6):
        """빛줄기: 네모 pts 안이 밝다"""
        from PIL import ImageFilter
        m = Image.new('L', (W, H), 0)
        ImageDraw.Draw(m).polygon(pts, fill=255)
        a = np.asarray(m.filter(ImageFilter.GaussianBlur(soft))) / 255.0
        s.light += a[..., None] * np.array(rgb(c)) / 255.0 * k

    def dark(s, box, k, soft=20):
        from PIL import ImageFilter
        m = Image.new('L', (W, H), 0)
        ImageDraw.Draw(m).rectangle(box, fill=255)
        s.light *= (1 - np.asarray(m.filter(ImageFilter.GaussianBlur(soft))) / 255.0 * k)[..., None]

    # ---- 바탕 ----
    def sky(s, cols, y0=0, y1=H):
        """위에서 아래로 색 띠(경계는 도트로 섞는다)"""
        a = np.asarray(s.im).copy()
        n = len(cols) - 1
        t = np.clip((YY - y0) / max(1, y1 - y0), 0, 0.9999) * n + BAYER[YY.astype(int) % 4, XX.astype(int) % 4] * 0.9
        i = np.clip(np.round(t), 0, n).astype(int)
        pal = np.array([rgb(c) for c in cols])
        m = (YY >= y0) & (YY < y1)
        a[m] = pal[i][m]
        s.im.paste(Image.fromarray(a.astype('uint8')))

    def bricks(s, box, col='#6a6459', h=13, w=26, gap='#2c2824', rough=0.16):
        """돌벽: 한 장씩 바탕이 다르고 위·왼쪽이 밝고 아래·오른쪽이 어둡다"""
        x0, y0, x1, y1 = box
        s.d.rectangle((x0, y0, x1 - 1, y1 - 1), fill=gap)
        y, row = y0, 0
        while y < y1:
            hh = h + s.r.randint(-2, 2)
            x = x0 - s.r.randint(0, w)
            while x < x1:
                ww = w + s.r.randint(-8, 8)
                c = mix(col, '#000000' if s.r.random() < 0.5 else '#d8ccb0', s.r.random() * rough)
                a, b, e, f = max(x0, x), y, min(x1 - 1, x + ww - 2), min(y1 - 1, y + hh - 2)
                if e > a and f > b:
                    s.d.rectangle((a, b, e, f), fill=c)
                    s.d.line((a, b, e, b), fill=mix(c, '#e8dcc0', 0.22))
                    s.d.line((a, b, a, f), fill=mix(c, '#e8dcc0', 0.12))
                    s.d.line((a, f, e, f), fill=mix(c, '#000000', 0.32))
                    s.d.line((e, b, e, f), fill=mix(c, '#000000', 0.25))
                    for _ in range(s.r.randint(1, 4)):  # 패인 자국
                        px, py = s.r.randint(a, e), s.r.randint(b, f)
                        s.d.line((px, py, min(e, px + s.r.randint(0, 3)), py), fill=mix(c, '#000000', 0.22))
                    if s.r.random() < 0.12:
                        px = s.r.randint(a, e)
                        s.d.line((px, b, min(e, px + 3), min(f, b + 6)), fill=mix(c, '#000000', 0.45))
                x += ww
            y += hh
            row += 1

    def floor(s, y0, col='#5a5148', tile=40, rows=7, gap=None, vx=W / 2):
        """돌바닥: 소실점 쪽으로 좁아지는 판"""
        gap = gap or mix(col, '#000000', 0.5)
        s.d.rectangle((0, y0, W, H), fill=col)
        ys = [y0 + (H - y0 + 6) * (i / rows) ** 1.7 for i in range(rows + 1)]
        for i in range(rows):
            a, b = ys[i], ys[i + 1]
            ka, kb = 0.55 + 0.75 * (a - y0) / (H - y0), 0.55 + 0.75 * (b - y0) / (H - y0)
            off = tile * 0.5 * (i % 2)
            for n in range(-14, 15):
                xa, xb = n * tile + off, (n + 1) * tile + off
                c = mix(col, '#000000' if s.r.random() < 0.55 else '#d8ccb0', s.r.random() * 0.13)
                q = [(vx + xa * ka, a), (vx + xb * ka, a), (vx + xb * kb, b), (vx + xa * kb, b)]
                s.d.polygon(q, fill=c)
                s.d.line((q[0], q[1]), fill=gap)
                s.d.line((q[0], q[3]), fill=gap)
                s.d.line((q[0][0] + 1, a + 1, q[1][0] - 1, a + 1), fill=mix(c, '#e8dcc0', 0.15))

    def speck(s, box, cols, n, size=1):
        x0, y0, x1, y1 = box
        for _ in range(n):
            x, y = s.r.randint(x0, x1), s.r.randint(y0, y1)
            s.d.rectangle((x, y, x + s.r.randint(0, size), y), fill=s.r.choice(cols))

    def hills(s, y, amp, col, seed=0, rough=1.0, top=None):
        """능선: 아래를 채우고 마루에 밝은 선"""
        r = random.Random(seed)
        ph = [r.random() * 6.28 for _ in range(5)]
        pts = [y + amp * (0.6 * math.sin(x * 0.012 + ph[0]) + 0.3 * math.sin(x * 0.031 + ph[1]) + 0.12 * rough * math.sin(x * 0.11 + ph[2]) + 0.07 * rough * math.sin(x * 0.27 + ph[3])) for x in range(W)]
        for x, yy in enumerate(pts):
            s.d.line((x, yy, x, H), fill=col)
            if top:
                s.d.point((x, yy), fill=top)
                if (x + int(yy)) % 3:
                    s.d.point((x, yy + 1), fill=mix(top, col, 0.5))
        return pts

    def poly(s, pts, col, hi=None, lo=None):
        s.d.polygon(pts, fill=col)
        n = len(pts)
        for i in range(n):  # 빛은 왼쪽 위
            a, b = pts[i], pts[(i + 1) % n]
            nx, ny = (b[1] - a[1]), -(b[0] - a[0])
            cx, cy = sum(p[0] for p in pts) / n, sum(p[1] for p in pts) / n
            mx, my = (a[0] + b[0]) / 2 - cx, (a[1] + b[1]) / 2 - cy
            if nx * mx + ny * my < 0:
                nx, ny = -nx, -ny
            s.d.line((a, b), fill=(hi or mix(col, '#fff0d0', 0.3)) if nx + ny * 1.6 < 0 else (lo or mix(col, '#000000', 0.45)))

    def rock(s, x, y, r, col='#6a645a', seed=0):
        """깨진 돌: 윗면(밝음)·왼 앞면·오른 옆면(그늘) 세 면이 갈린다"""
        q = random.Random(seed * 31 + int(x))
        j = lambda a: a * r * q.uniform(0.86, 1.14)
        A, B, C = (x - j(.95), y - j(.2)), (x - j(.45), y - j(.8)), (x + j(.35), y - j(.86))
        D, E, F = (x + j(.92), y - j(.3)), (x + j(.86), y + j(.42)), (x + j(.25), y + j(.8))
        G, I = (x - j(.55), y + j(.7)), (x - j(.98), y + j(.28))
        M, N = (x - j(.3), y - j(.18)), (x + j(.34), y - j(.1))
        dk = mix(col, '#000000', 0.62)
        for pts, c in (([A, B, C, D, N, M], mix(col, '#f4e8cc', 0.3)), ([A, M, N, F, G, I], mix(col, '#000000', 0.08)), ([N, D, E, F], mix(col, '#000000', 0.42))):
            s.d.polygon(pts, fill=c)
        s.d.line((A, M, N, D), fill=mix(col, '#fff4d8', 0.5))
        s.d.line((N, F), fill=mix(col, '#000000', 0.25))
        s.d.line((M, (x - r * .4, y + r * .3), (x - r * .22, y + r * .62)), fill=mix(col, '#000000', 0.4))
        s.d.line((B, (x - r * .1, y - r * .5)), fill=mix(col, '#000000', 0.18))
        s.d.line((A, B, C, D, E, F, G, I, A), fill=dk)
        for _ in range(int(r)):
            px, py = x + q.uniform(-.7, .7) * r, y + q.uniform(-.55, .6) * r
            s.d.point((px, py), fill=mix(col, '#000000', 0.35))

    def beam(s, box, col='#5a3e2a', vert=False):
        """나무 들보: 결 줄"""
        x0, y0, x1, y1 = box
        s.d.rectangle(box, fill=col)
        for i in range(2, (x1 - x0 if vert else y1 - y0), 3):
            c = mix(col, '#000000', 0.12 + 0.2 * s.r.random())
            if vert:
                s.d.line((x0 + i, y0, x0 + i, y1), fill=c)
            else:
                s.d.line((x0, y0 + i, x1, y0 + i), fill=c)
        s.d.line((x0, y0, x0 if vert else x1, y1 if vert else y0), fill=mix(col, '#f0d8a8', 0.35))
        s.d.line((x1, y0, x1, y1) if vert else (x0, y1, x1, y1), fill=mix(col, '#000000', 0.55))

    def bars(s, box, step=13, col='#3e3c40', w=3):
        x0, y0, x1, y1 = box
        for x in range(x0, x1, step):
            s.d.rectangle((x, y0, x + w - 1, y1), fill=col)
            s.d.line((x, y0, x, y1), fill=mix(col, '#e8dcc8', 0.45))
            s.d.line((x + w - 1, y0, x + w - 1, y1), fill=mix(col, '#000000', 0.5))
        for y in (y0 + 8, (y0 + y1) // 2, y1 - 10):
            s.d.rectangle((x0, y, x1, y + 3), fill=col)
            s.d.line((x0, y, x1, y), fill=mix(col, '#e8dcc8', 0.4))

    def barrel(s, x, y, r=15, h=40, col='#6a452a'):
        """y = 밑바닥"""
        for i in range(-r, r + 1):
            t = i / r
            b = int(3 * (1 - t * t))
            c = mix(col, '#f0d0a0', 0.22 * (0.4 - t)) if t < 0.4 else mix(col, '#000000', 0.55 * (t - 0.4))
            if (i + r) % 6 == 0:
                c = mix(c, '#000000', 0.45)
            s.d.line((x + i, y - h - b // 3, x + i, y + b), fill=c)
        for yy in (y - h + 6, y - 8):
            s.d.line((x - r, yy, x + r, yy), fill='#3a3836')
            s.d.line((x - r, yy + 1, x + r, yy + 1), fill='#77716a')
            s.d.line((x - r, yy + 2, x + r, yy + 2), fill='#2a2826')
        s.d.ellipse((x - r, y - h - 5, x + r, y - h + 4), fill=mix(col, '#000000', 0.25), outline=mix(col, '#f0d0a0', 0.25))

    def crate(s, x, y, w=36, h=30, col='#6e5034'):
        s.d.rectangle((x, y - h, x + w, y), fill=col)
        for i in range(0, h, 8):
            s.d.line((x, y - i, x + w, y - i), fill=mix(col, '#000000', 0.45))
            s.d.line((x, y - i + 1, x + w, y - i + 1), fill=mix(col, '#f0d8a8', 0.16))
        for xx in (x, x + w - 4):
            s.d.rectangle((xx, y - h, xx + 4, y), fill=mix(col, '#000000', 0.18), outline=mix(col, '#000000', 0.5))
        s.d.line((x, y - h, x + w, y - h), fill=mix(col, '#f0d8a8', 0.4))

    def sack(s, x, y, r=14, col='#8a7450'):
        s.d.ellipse((x - r, y - r * 1.5, x + r, y), fill=col)
        s.d.chord((x - r, y - r * 1.5, x + r, y), 0, 110, fill=mix(col, '#000000', 0.32))
        s.d.polygon([(x - 4, y - r * 1.4), (x + 4, y - r * 1.4), (x + 7, y - r * 1.4 - 8), (x - 6, y - r * 1.4 - 7)], fill=mix(col, '#f0d8a8', 0.15))
        s.d.line((x - 5, y - r * 1.4, x + 5, y - r * 1.4), fill='#4a3420')
        for i in range(3):
            s.d.line((x - 3 + i * 4, y - r * 1.3, x - 5 + i * 5, y - r * 0.6), fill=mix(col, '#000000', 0.22))

    # ---- 인물 ----
    def fig(s, name, x, y, flip=False, shadow=True, tint=None, crop=None):
        """발 가운데가 (x, y). 빛 쪽 테두리는 done()에서"""
        im = Image.open('%s/%s.png' % (s.figs, name)).convert('RGBA')
        if flip:
            im = im.transpose(Image.FLIP_LEFT_RIGHT)
        bb = im.getbbox()
        cx = im.width // 2
        im = im.crop((0, 0, im.width, bb[3]))
        if crop:
            im = im.crop((0, 0, im.width, im.height - crop))
        a = np.asarray(im).copy()
        a[..., 3] = np.where(a[..., 3] > 127, 255, 0)
        t = np.array(rgb(tint)) / 255.0 if tint else np.ones(3)
        a[..., :3] = (a[..., :3] * t * 1.45 + 6).clip(0, 255)  # 어두운 배경에서 떠 보이게 한 단계 밝게
        im = Image.fromarray(a)
        if shadow:
            w = min(26, max(12, (bb[2] - bb[0]) * 0.32))
            s.shade(x, y - 1, w)
        s.im.paste(im, (int(x - cx), int(y - im.height)), im)
        m = np.zeros((H, W), bool)
        ox, oy = int(x - cx), int(y - im.height)
        al = a[..., 3] > 0
        for yy in range(max(0, -oy), min(al.shape[0], H - oy)):
            x0, x1 = max(0, -ox), min(al.shape[1], W - ox)
            m[yy + oy, x0 + ox:x1 + ox] = al[yy, x0:x1]
        for f in s.figures:
            f[0] &= ~m
        s.figures.append([m, x, y - im.height * 0.5])
        return m

    def shade(s, x, y, w, k=0.55):
        a = np.asarray(s.im).astype(float)
        d = ((XX - x) / w) ** 2 + ((YY - y) / (w * 0.26)) ** 2
        on = (d < 1) & ((d < 0.6) | ((XX + YY) % 2 == 0))
        a[on] *= 1 - k
        s.im.paste(Image.fromarray(a.astype('uint8')))

    # ---- 빛나는 것 ----
    def flame(s, x, y, h=12, w=None, core=True):
        w = w or h * 0.42
        sw = s.r.uniform(-0.25, 0.25)
        for c, k in (('#d8501c', 1.0), ('#f08a24', 0.76), ('#ffc84a', 0.54), ('#fff2b0', 0.3)):
            L, Q = [], []
            for i in range(13):  # 아래가 둥글고 끝이 휘어 뾰족한 불꽃
                t = i / 12
                ww = w * k * (math.sin(min(1.0, t * 2.2 + 0.25) * math.pi / 2) * (1 - t) ** 0.75 * 1.25)
                cx = x + math.sin(t * 3.4 + sw * 8) * w * 0.34 * t
                yy = y - t * h * (0.35 + 0.65 * k)
                L.append((cx - ww, yy))
                Q.append((cx + ww * 0.9, yy))
            s.g.polygon(L + Q[::-1], fill=rgb(c) + (255,))

    def torch(s, x, y, r=150, k=1.3, col='#ffb060'):
        s.d.polygon([(x - 3, y), (x + 3, y), (x + 1, y + 18), (x - 1, y + 18)], fill='#4a3020')
        s.d.rectangle((x - 4, y - 1, x + 4, y + 2), fill='#5a5450')
        s.d.rectangle((x - 2, y + 12, x + 6, y + 14), fill='#3a3634')
        s.flame(x, y, 15)
        s.lamp(x, y - 6, col, r, k)
        s.sparks(x, y - 14, 5, 14)

    def sparks(s, x, y, n, spread, cols=('#ffd070', '#ff9a3c')):
        for _ in range(n):
            s.g.point((x + s.r.uniform(-spread, spread) * 0.6, y - s.r.uniform(0, spread * 1.6)), fill=rgb(s.r.choice(cols)) + (255,))

    def dust(s, box, n, col='#f0dcb0'):
        for _ in range(n):
            s.g.point((s.r.randint(box[0], box[2]), s.r.randint(box[1], box[3])), fill=rgb(col) + (s.r.choice([90, 150, 210]),))

    def text(s, x, y, t, col='#fff0c8', k=2, edge='#241810', layer=None):
        """(x, y) = 가운데"""
        g = layer or s.g
        w = len(t) * 6 * k - k
        x0, y0 = int(x - w / 2), int(y - 3.5 * k)
        for e in (True, False):
            for i, ch in enumerate(t):
                for r, line in enumerate(DIGITS[ch].split()):
                    for c, b in enumerate(line):
                        if b == '1':
                            px, py = x0 + (i * 6 + c) * k, y0 + r * k
                            if e and edge:
                                q = max(1, k // 2)
                                g.rectangle((px - q, py - q, px + k - 1 + q, py + k - 1 + q), fill=rgb(edge) + (255,))
                            elif not e:
                                g.rectangle((px, py, px + k - 1, py + k - 1), fill=rgb(col) + (255,))

    def d20(s, x, y, r, num='20', col='#b8322a', hi='#ffd98a', dim=1.0, k=None, turn=0.0):
        """20면체: 앞면 한가운데에 눈"""
        p = (1 + 5 ** 0.5) / 2
        v = np.array([(-1, p, 0), (1, p, 0), (-1, -p, 0), (1, -p, 0), (0, -1, p), (0, 1, p), (0, -1, -p), (0, 1, -p), (p, 0, -1), (p, 0, 1), (-p, 0, -1), (-p, 0, 1)], float)
        v /= np.linalg.norm(v[0])
        f = [(0, 11, 5), (0, 5, 1), (0, 1, 7), (0, 7, 10), (0, 10, 11), (1, 5, 9), (5, 11, 4), (11, 10, 2), (10, 7, 6), (7, 1, 8), (3, 9, 4), (3, 4, 2), (3, 2, 6), (3, 6, 8), (3, 8, 9), (4, 9, 5), (2, 4, 11), (6, 2, 10), (8, 6, 7), (9, 8, 1)]
        n = v[list(f[6])].mean(0)
        n /= np.linalg.norm(n)
        up = v[5] - n * v[5].dot(n)
        up /= np.linalg.norm(up)
        rt = np.cross(up, n)
        c, q = math.cos(turn), math.sin(turn)
        up, rt = up * c + rt * q, rt * c - up * q
        P = [(x + a.dot(rt) * r, y - a.dot(up) * r, a.dot(n)) for a in v]
        L = np.array([-0.45, 0.62, 0.64])
        for a in f:
            m = v[list(a)].mean(0)
            m = np.array([m.dot(rt), m.dot(up), m.dot(n)])
            m /= np.linalg.norm(m)
            if m[2] < 0.02:
                continue
            t = max(0.0, m.dot(L))
            cc = mix(mix(col, '#100808', 0.72), col, min(1, t * 1.5))
            if t > 0.62:
                cc = mix(cc, '#ffe8c0', (t - 0.62) * 0.8)
            cc = mix('#1c1a1c', cc, dim)
            q3 = [P[i][:2] for i in a]
            s.g.polygon(q3, fill=rgb(cc) + (255,))
            for i in range(3):
                s.g.line((q3[i], q3[(i + 1) % 3]), fill=rgb(mix('#1c1a1c', mix(cc, hi, 0.5), dim)) + (255,))
        s.text(x, y + r * 0.03, num, mix('#4a4648', '#fff2cc', dim), k or max(1, int(r / 14)), edge=mix(col, '#000000', 0.6))

    def halo(s, x, y, r, col, k=0.7):
        """뒤에서 번지는 빛(도트로 끊긴 고리)"""
        a = np.asarray(s.glow).copy().astype(float)
        d = np.sqrt((XX - x) ** 2 + (YY - y) ** 2) / r
        t = np.clip(1 - d, 0, 1) ** 1.4 * k + BAYER[YY.astype(int) % 4, XX.astype(int) % 4] * 0.12
        t = np.where(d < 1, np.round(np.clip(t, 0, 1) * 7) / 7, 0)
        al = a[..., 3:] / 255.0
        c = np.array(rgb(col), float)
        na = al + t[..., None] * (1 - al)
        a[..., :3] = np.where(na > 0, (a[..., :3] * al + c * t[..., None] * (1 - al)) / np.maximum(na, 1e-6), 0)
        a[..., 3:] = na * 255
        s.glow = Image.fromarray(a.clip(0, 255).astype('uint8'))
        s.g = ImageDraw.Draw(s.glow)

    def slash(s, cx, cy, r, a0, a1, col='#fff0d0', w=9):
        """칼이 지나간 자리: 끝으로 갈수록 가늘다"""
        for i in range(160):
            t = i / 159
            a = math.radians(a0 + (a1 - a0) * t)
            ww = w * math.sin(t * math.pi * 0.92) ** 0.8
            for k in range(int(ww)):
                c = '#ffffff' if k < ww * 0.35 else col if k < ww * 0.7 else mix(col, '#c06030', 0.55)
                s.g.rectangle((cx + math.cos(a) * (r - k), cy + math.sin(a) * (r - k), cx + math.cos(a) * (r - k) + 1, cy + math.sin(a) * (r - k)), fill=rgb(c) + (255,))

    def tile_mark(s, x, y, w, col, k=0.45, h=None):
        """바닥에 눕힌 네모 칸 표시"""
        h = h or w * 0.34
        q = [(x - w * 0.42, y - h / 2), (x + w * 0.42, y - h / 2), (x + w * 0.54, y + h / 2), (x - w * 0.54, y + h / 2)]
        s.g.polygon(q, fill=rgb(col) + (int(255 * k),))
        for i in range(4):
            s.g.line((q[i], q[(i + 1) % 4]), fill=rgb(mix(col, '#ffffff', 0.35)) + (230,))

    # ---- 마무리 ----
    def done(s, vignette=0.55, rim=1.0):
        a = np.asarray(s.im).astype(float) / 255.0
        L = s.light.copy()
        lum = L.max(2, keepdims=True)
        n = 9.0
        q = np.round(np.clip(lum, 0, 2.2) * n + BAYER[YY.astype(int) % 4, XX.astype(int) % 4][..., None] * 0.85) / n
        L = L / np.maximum(lum, 1e-5) * np.maximum(q, 0.03)
        v = 1 - vignette * np.clip((((XX - W / 2) / (W * 0.62)) ** 2 + ((YY - H / 2) / (H * 0.72)) ** 2), 0, 1) ** 1.6
        out = a * L * v[..., None]
        for m, fx, fy in s.figures:  # 등불 쪽 가장자리가 빛난다
            for lx, ly, c, r, k in s.lamps:
                dx, dy = lx - fx, ly - fy
                dist = math.hypot(dx, dy)
                if dist > r * 1.1 or dist < 1:
                    continue
                e = np.zeros_like(m)
                sx, sy = int(round(dx / dist * 1.3)), int(round(dy / dist * 1.3))
                e = m & ~np.roll(np.roll(m, -sx, 1), -sy, 0)
                out[e] += np.array(c) / 255.0 * 0.5 * k * rim * (1 - dist / (r * 1.1))
        out = np.clip(out, 0, 1)
        out = out ** 0.82
        im = Image.fromarray((out * 255).astype('uint8')).quantize(176, method=Image.MEDIANCUT, dither=Image.NONE).convert('RGBA')
        im.alpha_composite(s.glow)
        return im.convert('RGB')

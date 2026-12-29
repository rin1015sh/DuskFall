"""배움 카드 그림의 붓(2026-12-28): 480×210 도트 화폭에 단순한 배경 + 입체감 있는 물건 아이콘. 그림은 tutor_art.py.
물건 = 모양(마스크) 여럿을 차례로 part()에 넣는다 — 가장자리에서 안쪽으로 둥글게 부푼 것으로 보고 왼쪽 위 빛으로 다섯 단계 명암과 어두운 외곽선을 준다.
at(x, y, 배율, 도)로 자리를 정하고 그 안의 좌표로 그린다."""
import math, random
import numpy as np
from PIL import Image, ImageDraw

W, H = 480, 210
BAYER = np.array([[0, 8, 2, 10], [12, 4, 14, 6], [3, 11, 1, 9], [15, 7, 13, 5]]) / 16.0 - 0.47
YY, XX = np.mgrid[0:H, 0:W].astype(float)
B = BAYER[YY.astype(int) % 4, XX.astype(int) % 4]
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
    def __init__(s, tone='#4a3a5c', seed=1, glow='#d8a860', at=(240, 105), rings=True):
        """단순한 배경: 한 색조의 어둠 + 가운데 번지는 빛 + 옅은 고리 무늬"""
        s.r = random.Random(seed)
        d = np.sqrt(((XX - at[0]) / 1.35) ** 2 + (YY - at[1]) ** 2) / 175
        t = np.clip(1 - d, 0, 1) * 0.85 + B * 0.11
        t = np.round(np.clip(t, 0, 1) * 9) / 9
        a = np.array(rgb(mix(tone, '#08070a', 0.8)), float)
        c = np.array(rgb(tone), float)
        px = a + (c - a) * t[..., None]
        if rings:
            r = np.sqrt((XX - at[0]) ** 2 + (YY - at[1]) ** 2)
            on = (np.abs(r - 92) < .7) | (np.abs(r - 97) < .5) | (np.abs(r - 150) < .6)
            ang = np.arctan2(YY - at[1], XX - at[0])
            on |= (np.abs(ang * 24 / math.pi - np.round(ang * 24 / math.pi)) * r < 1.6) & (r > 101) & (r < np.where(np.round(ang * 24 / math.pi) % 4 == 0, 118, 108))
            px[on] = px[on] * 0.72 + np.array(rgb(glow)) * 0.28
        s.glow = Image.fromarray(px.clip(0, 255).astype('uint8')).convert('RGBA')
        s.g = ImageDraw.Draw(s.glow)
        s.at(0, 0)

    # ---- 자리와 모양 ----
    def at(s, x, y, k=1.0, deg=0.0, flip=False):
        s.t = (x, y, k, math.cos(math.radians(deg)), math.sin(math.radians(deg)), -1 if flip else 1)
        return s

    def pt(s, p):
        x, y, k, c, n, f = s.t
        u, v = p[0] * f * k, p[1] * k
        return x + u * c - v * n, y + u * n + v * c

    def P(s, pts, smooth=0):
        """다각형. smooth = 모서리를 둥글리는 횟수"""
        for _ in range(smooth):
            q = []
            for i, a in enumerate(pts):
                b = pts[(i + 1) % len(pts)]
                q += [(a[0] * .75 + b[0] * .25, a[1] * .75 + b[1] * .25), (a[0] * .25 + b[0] * .75, a[1] * .25 + b[1] * .75)]
            pts = q
        m = Image.new('L', (W, H), 0)
        ImageDraw.Draw(m).polygon([s.pt(p) for p in pts], fill=255)
        return np.asarray(m) > 0

    def E(s, x, y, rx, ry=None):
        ry = ry or rx
        return s.P([(x + rx * math.cos(i / 48 * 6.2832), y + ry * math.sin(i / 48 * 6.2832)) for i in range(48)])

    def R(s, x0, y0, x1, y1):
        return s.P([(x0, y0), (x1, y0), (x1, y1), (x0, y1)])

    def L(s, pts, w):
        m = np.zeros((H, W), bool)
        for a, b in zip(pts, pts[1:]):
            d = math.hypot(b[0] - a[0], b[1] - a[1]) or 1
            nx, ny = -(b[1] - a[1]) / d * w / 2, (b[0] - a[0]) / d * w / 2
            m |= s.P([(a[0] + nx, a[1] + ny), (b[0] + nx, b[1] + ny), (b[0] - nx, b[1] - ny), (a[0] - nx, a[1] - ny)]) | s.E(b[0], b[1], w / 2)
        return m | s.E(pts[0][0], pts[0][1], w / 2)

    # ---- 칠하기 ----
    def part(s, m, col, bevel=7, mat='', edge='#120c0c', hi='#fff0d0', flat=0.0):
        """모양 하나: 명암 다섯 단계 + 외곽선. mat = wood(결) · metal(띠 반사) · rough(얼룩)"""
        h, e = np.zeros((H, W)), m.copy()
        for i in range(int(bevel)):
            h[e] = i + 1
            q = e.copy()
            q[1:] &= e[:-1]; q[:-1] &= e[1:]; q[:, 1:] &= e[:, :-1]; q[:, :-1] &= e[:, 1:]
            if i % 2:
                q[1:, 1:] &= e[:-1, :-1]; q[:-1, :-1] &= e[1:, 1:]; q[1:, :-1] &= e[:-1, 1:]; q[:-1, 1:] &= e[1:, :-1]
            e = q
        z = np.sqrt(np.clip(1 - (1 - h / bevel) ** 2, 0, 1)) * bevel
        for _ in range(1 + int(bevel) // 3):  # 큰 덩이는 더 매끈하게
            z = (z * 2 + np.roll(z, 1, 0) + np.roll(z, -1, 0) + np.roll(z, 1, 1) + np.roll(z, -1, 1)) / 6
        gy, gx = np.gradient(z)
        n = np.sqrt(gx ** 2 + gy ** 2 + 1)
        v = (gx * .55 + gy * .72 + .5) / n - .42
        ys = np.nonzero(m)
        if not len(ys[0]):
            return
        y0, y1, x0, x1 = ys[0].min(), ys[0].max(), ys[1].min(), ys[1].max()
        v -= flat + .3 * ((YY - y0) / max(1, y1 - y0) - .45) + .16 * ((XX - x0) / max(1, x1 - x0) - .5)
        if mat == 'wood':
            v += .13 * np.sin(XX * .16 + np.sin(YY * .09) * 2 + YY * 1.35)
        elif mat == 'metal':
            v += .34 * np.clip(np.sin((XX + YY * .55) * .13 + 1.2), .55, 1) - .24
        elif mat == 'rough':
            q = np.random.RandomState(s.r.randint(0, 9999)).rand(H, W)
            v += (q > .9) * -.2 + (q < .05) * .16
        l = np.clip(np.round((v + B * .1) * 5), -3, 3).astype(int) + 3
        ramp = np.array([mix(col, '#0c0710', .72), mix(col, '#140a14', .5), mix(col, '#180c14', .25), rgb(col), mix(col, hi, .24), mix(col, hi, .5), mix(col, hi, .8)])
        a = np.asarray(s.glow).copy()
        o = m.copy()
        for dy, dx in ((1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (0, 2), (2, 0), (1, 2), (2, 1)):
            o |= np.roll(np.roll(m, dy, 0), dx, 1)
        a[o & ~m, :3] = rgb(edge)
        a[m, :3] = ramp[l][m]
        s.glow = Image.fromarray(a)
        s.g = ImageDraw.Draw(s.glow)

    def ink(s, m, col):
        """평평한 칠(무늬·새김)"""
        a = np.asarray(s.glow).copy()
        a[m, :3] = rgb(col)
        s.glow = Image.fromarray(a)
        s.g = ImageDraw.Draw(s.glow)

    def shade(s, x, y, w, k=.6):
        """바닥 그늘"""
        a = np.asarray(s.glow).copy().astype(float)
        d = ((XX - x) / w) ** 2 + ((YY - y) / (w * .17)) ** 2
        on = (d < 1) & ((d < .55) | ((XX + YY) % 2 == 0))
        a[on, :3] *= 1 - k
        s.glow = Image.fromarray(a.astype('uint8'))
        s.g = ImageDraw.Draw(s.glow)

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

    def sparks(s, x, y, n, spread, cols=('#ffd070', '#ff9a3c')):
        for _ in range(n):
            s.g.point((x + s.r.uniform(-spread, spread) * 0.6, y - s.r.uniform(0, spread * 1.6)), fill=rgb(s.r.choice(cols)) + (255,))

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

    def twinkle(s, x, y, r=7, col='#fffbe0'):
        for i in range(-r, r + 1):
            for q in ((x + i, y), (x, y + i)):
                s.g.point(q, fill=rgb(col) + (255,))
        s.g.rectangle((x - 1, y - 1, x + 1, y + 1), fill=rgb(col) + (255,))

    def done(s):
        return s.glow.convert('RGB').quantize(128, method=Image.MEDIANCUT, dither=Image.NONE).convert('RGB')

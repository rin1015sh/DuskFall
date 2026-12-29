#!/usr/bin/env python3
"""배움 카드 그림(2026-12-28 사용자 — 튜토리얼 화면 위쪽: 단순한 배경에 아이콘, 픽토그램보다는 조금 더 묘사): 카드마다 한 장, 480×210 도트 → assets/ui/tutor/<카드 id>.png
  python3 tools/art/tutor_art.py [--only=move,hit] [--out=<폴더>]   → godot --headless --path . --import
새 카드 = 아래에 @scene 함수 하나. 중요한 것은 가운데 430×170 안에(넓은 화면은 위아래, 아이패드는 좌우가 조금 잘린다). 사람은 그리지 않고 물건 하나둘로 뜻을 나른다.
"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tutor_kit import *

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SCENES = {}
GOLD, STEEL, WOOD, LEATHER, RED = '#c8923a', '#98a2ae', '#7c5230', '#86552f', '#b03a30'


def scene(tone, **k):
    def deco(fn):
        SCENES[fn.__name__] = (fn, tone, k)
        return fn
    return deco


# ---------- 물건(가운데가 (0, 0), 높이 100 안팎) ----------

def sword(a, x, y, k=1.0, deg=0.0):
    a.at(x, y, k, deg)
    a.part(a.P([(-7, 24), (-7, -52), (0, -68), (7, -52), (7, 24)]), '#a8b4c4', 7)
    a.ink(a.P([(-1, 20), (-1, -46), (1, -46), (1, 20)]), '#66748a')
    a.part(a.L([(0, 28), (0, 52)], 8), '#5c3322', 4)
    for i in range(4):
        a.ink(a.L([(-3, 34 + i * 6), (3, 31 + i * 6)], 1.4), '#2c1612')
    a.part(a.P([(-25, 21), (-20, 19), (20, 19), (25, 21), (25, 28), (18, 29), (-18, 29), (-25, 28)]), GOLD, 5)
    a.part(a.E(0, 57, 7), GOLD, 6)
    a.part(a.E(0, 24, 4), RED, 4)


def shield(a, x, y, k=1.0, deg=0.0, col='#8a2f2c', mark=True):
    a.at(x, y, k, deg)
    o = [(0, -56), (22, -50), (46, -48), (47, -8), (38, 24), (20, 46), (0, 60), (-20, 46), (-38, 24), (-47, -8), (-46, -48), (-22, -50)]
    a.part(a.P(o, 1), GOLD, 6, 'metal')
    q = [(u * .8, v * .82 + .5) for u, v in o]
    a.part(a.P(q, 1), col, 16)
    if mark:
        a.part(a.P([(-5, -44), (5, -44), (5, 46), (0, 49), (-5, 46)]), GOLD, 4)
        a.part(a.P([(-37, -14), (37, -14), (36, -4), (-36, -4)]), GOLD, 4)
        a.part(a.E(0, -9, 12), GOLD, 9)
    for u, v in ((-39, -41), (39, -41), (-40, -4), (40, -4), (0, 52)):
        a.ink(a.E(u, v, 2.2), '#fff0c0')


def boot(a, x, y, k=1.0, deg=0.0, flip=False, wing=False):
    a.at(x, y, k, deg, flip)
    if wing:
        for i, (l, up) in enumerate(((58, 34), (50, 20), (38, 7))):
            a.part(a.P([(-14, -16 + i * 9), (-14 - l * .55, -24 - up + i * 13), (-14 - l, -26 - up + i * 15), (-14 - l * .7, -4 - up * .3 + i * 12), (-16, -4 + i * 9)], 2), '#d8d4c4', 5)
    a.part(a.P([(-22, 40), (62, 40), (62, 49), (12, 49), (8, 45), (-6, 45), (-8, 54), (-24, 54)]), '#3e2618', 4)
    a.part(a.P([(-22, -44), (16, -44), (18, -4), (26, 12), (50, 20), (62, 32), (61, 41), (-23, 41), (-24, 14)], 1), LEATHER, 13)
    a.part(a.P([(-27, -54), (21, -54), (22, -38), (-27, -38)], 1), '#a87444', 6)
    a.part(a.P([(-24, 0), (20, 0), (24, 9), (-24, 9)]), '#4a2c1a', 4)
    a.part(a.R(-2, -3, 11, 12) & ~a.R(2, 1, 7, 8), GOLD, 3)
    for i in range(4):
        a.ink(a.L([(22 + i * 8, 16 + i * 4), (17 + i * 8, 25 + i * 3)], 1.5), '#e0b888')
    a.ink(a.L([(-19, 34), (55, 34)], 1), '#5a3820')


def potion(a, x, y, k=1.0, col='#c42f3a', deg=0.0):
    a.at(x, y, k, deg)
    a.part(a.E(0, 16, 32), '#7c98a4', 12, hi='#ffffff')
    a.part(a.P([(-10, -40), (10, -40), (10, -14), (-10, -14)]), '#8ca8b4', 6, hi='#ffffff')
    liq = a.E(0, 16, 27) & a.R(-40, 6, 40, 60)
    a.part(liq, col, 14, hi='#ffd0b0')
    a.ink(a.E(0, 7, 24, 4) & a.E(0, 16, 27), mix(col, '#ffd8c0', .45))
    for u, v, r in ((8, 22, 3), (-3, 30, 2), (14, 14, 2), (2, 16, 1.6)):
        a.ink(a.E(u, v, r), mix(col, '#ffe8d8', .55))
    a.ink(a.P([(-22, 4), (-17, -4), (-14, -2), (-20, 10), (-21, 22), (-24, 16)]), '#ffffff')
    a.part(a.R(-14, -44, 14, -37), '#8ca8b4', 4, hi='#ffffff')
    a.part(a.P([(-9, -58), (9, -58), (8, -44), (-8, -44)]), '#a8784a', 5, 'rough')


def key(a, x, y, k=1.0, deg=0.0, col=GOLD):
    a.at(x, y, k, deg)
    a.part(a.L([(0, -14), (0, 54)], 9), col, 5)
    a.part(a.P([(3, 34), (22, 34), (22, 42), (15, 42), (15, 46), (22, 46), (22, 54), (3, 54)]), col, 4)
    ring = a.E(0, -34, 23) & ~a.E(0, -34, 12)
    a.part(ring, col, 6)
    a.part(a.R(-9, -14, 9, -6), col, 4)


def coin(a, x, y, r, t=''):
    a.at(x, y)
    a.part(a.E(0, 0, r), GOLD, max(3, r * .22))
    a.part(a.E(0, 0, r * .76), '#a8742a', max(2, r * .1), flat=.12)
    if t:
        a.text(x, y, t, '#fff0c0', max(1, int(r / 11)), '#4a2c10')


def heart(a, x, y, k=1.0, col='#b83038', crack=False):
    a.at(x, y, k)
    pts = [(16 * math.sin(t) ** 3 * 3.0, -(13 * math.cos(t) - 5 * math.cos(2 * t) - 2 * math.cos(3 * t) - math.cos(4 * t)) * 3.0) for t in [i / 60 * 6.2832 for i in range(60)]]
    a.part(a.P(pts), col, 20)
    a.ink(a.P([(-34, -20), (-26, -30), (-16, -32), (-20, -26), (-29, -16), (-32, -8)], 1), '#ffd8c8')
    if crack:
        z = [(4, -26), (-5, -12), (7, -2), (-6, 14), (5, 24), (0, 46)]
        a.ink(a.L(z, 5), '#160a0e')
        a.ink(a.L([(u + 3, v) for u, v in z[:-1]], 1.2), '#f08878')


def pawn(a, x, y, k=1.0, col=RED, deg=0.0):
    a.at(x, y, k, deg)
    a.part(a.P([(-26, 50), (26, 50), (26, 42), (17, 34), (10, 4), (8, -10), (-8, -10), (-10, 4), (-17, 34), (-26, 42)], 1), col, 12)
    a.part(a.P([(-15, -14), (15, -14), (15, -6), (-15, -6)], 1), col, 4)
    a.part(a.E(0, -30, 17), col, 14)
    a.ink(a.E(-6, -37, 3.5), mix(col, '#ffffff', .75))


def fire(a, x, y, h):
    a.halo(x, y - h * .4, h * 1.5, '#ff8a3c', .6)
    a.flame(x - h * .22, y, h * .62)
    a.flame(x + h * .24, y, h * .56)
    a.flame(x, y, h, h * .4)
    a.sparks(x, y - h * .8, 16, h * .5)


def rock(a, x, y, r, col='#7c7264'):
    q = random.Random(int(x * 7 + y))
    a.at(x, y)
    p = [(math.cos(i / 9 * 6.283) * r * q.uniform(.78, 1.08), math.sin(i / 9 * 6.283) * r * q.uniform(.7, .95)) for i in range(9)]
    a.part(a.P(p), col, max(4, r * .5), 'rough')
    a.ink(a.L([(-r * .3, -r * .3), (0, 0), (-r * .1, r * .4)], 1.3), '#3c342c')


def bow(a, x, y, k=1.0, deg=0.0):
    a.at(x, y, k, deg)
    c = [(-22 + 40 * math.cos(t), 62 * math.sin(t)) for t in [-1.35 + i * .18 for i in range(16)]]
    a.g.line([a.pt(c[0]), a.pt((-34, 0)), a.pt(c[-1])], fill=rgb('#e8dcc0') + (255,))
    a.part(a.L(c, 8), WOOD, 5, 'wood')
    a.part(a.L([(18, -9), (18, 9)], 11), '#4a2c1a', 5)
    a.part(a.L([(-34, 0), (50, 0)], 4), '#b08a58', 3)
    a.part(a.P([(48, -8), (68, 0), (48, 8), (52, 0)]), '#b8c2cc', 4)
    for v in (-1, 1):
        a.part(a.P([(-44, v * 9), (-32, v * 9), (-24, v * 2), (-36, v * 2)]), RED, 3)


def d20(a, x, y, r, num, **k):
    a.halo(x, y, r * 1.75, k.pop('halo', '#ff9a4a'), k.pop('hk', .5))
    a.d20(x, y, r, num, **k)


# ---------- 카드 ----------

@scene('#3f5a58')
def move(a):
    a.shade(168, 166, 62)
    boot(a, 158, 106, 1.12)
    a.at(320, 100, 1.0, -40)
    a.shade(326, 166, 50)
    a.at(316, 92, 1.0, -42)
    a.part(a.L([(0, 44), (0, 84)], 14), WOOD, 7, 'wood')
    a.part(a.R(-8, 34, 8, 46), GOLD, 5)
    a.part(a.E(0, 0, 40) & ~a.E(0, 0, 30), GOLD, 6)
    a.part(a.E(0, 0, 30), '#5c8a98', 26, hi='#ffffff')
    a.at(316, 92)
    a.ink(a.P([(-20, -4), (-12, -18), (-2, -22), (-8, -14), (-15, 0)], 1), '#f4ffff')
    a.ink(a.E(12, 13, 3), '#c8e8ee')


@scene('#5a2f3c')
def check(a):
    d20(a, 240, 105, 78, '20', k=6, hk=.65)
    a.sparks(240, 60, 40, 100)


@scene('#5c4030')
def modifier(a):
    d20(a, 150, 105, 60, '13', k=4)
    a.text(240, 105, '+', '#ffe0a0', 5)
    a.halo(326, 105, 80, '#ffd070', .4)
    coin(a, 326, 105, 48, '+3')


@scene('#4c4048', rings=False)
def advantage(a):
    m = a.P([(240, 0), (W, 0), (W, H), (240, H)])
    px = np.asarray(a.glow).copy().astype(float)
    px[~m, :3] = px[~m, :3] * np.array([1.25, .92, .7])
    px[m, :3] = px[m, :3] * np.array([.62, .85, 1.5])
    a.glow = Image.fromarray(px.clip(0, 255).astype('uint8'))
    a.g = ImageDraw.Draw(a.glow)
    a.d20(174, 118, 34, '6', dim=.4, turn=.4)
    d20(a, 96, 98, 50, '17', k=3)
    a.d20(306, 118, 34, '15', dim=.4, turn=-.4)
    d20(a, 384, 98, 50, '4', k=3, col='#3458a8', hi='#b8d8ff', halo='#5088e0')
    a.at(0, 0)
    a.part(a.P([(174, 44), (190, 62), (180, 62), (180, 76), (168, 76), (168, 62), (158, 62)]), '#5c9a4c', 5)
    a.part(a.P([(306, 76), (322, 58), (312, 58), (312, 44), (300, 44), (300, 58), (290, 58)]), '#b8483c', 5)
    a.ink(a.R(239, 14, 240, 196), '#1a1418')


@scene('#4a4a5c')
def party(a):
    a.shade(240, 160, 170)
    for x, y, k, c in ((104, 106, .95, '#4a7a4c'), (376, 106, .95, '#6a4a8a'), (196, 108, 1.05, '#3c6a9a'), (288, 108, 1.05, '#a87a34')):
        pawn(a, x, y, k, c)
    a.at(0, 0)


@scene('#2c3a5c')
def stealth(a):
    a.shade(240, 178, 86)
    a.at(240, 106, 1.25)
    a.part(a.P([(0, -72), (18, -62), (36, -40), (44, -10), (60, 26), (66, 56), (-66, 56), (-60, 26), (-44, -10), (-36, -40), (-18, -62)], 2), '#34506a', 22)
    a.part(a.P([(0, -54), (22, -36), (28, -8), (20, 14), (0, 26), (-20, 14), (-28, -8), (-22, -36)], 2), '#0c0c14', 6, hi='#1c2030', flat=.5)
    for s in (-1, 1):
        a.ink(a.P([(s * 5, -7), (s * 19, -16), (s * 18, -7), (s * 9, -2)], 1), '#ffd870')
        a.ink(a.E(s * 12, -9, 1.8), '#4a2810')
        a.ink(a.L([(s * 8, 32), (s * 20, 54)], 1.4), '#1c3044')
        a.ink(a.L([(s * 30, 14), (s * 42, 52)], 1.4), '#1c3044')
    a.part(a.E(0, 27, 7), GOLD, 5)


@scene('#4c4030')
def steal(a):
    a.shade(180, 166, 62)
    a.at(178, 112, 1.1)
    a.part(a.P([(-20, -26), (20, -26), (44, 4), (48, 30), (32, 48), (-32, 48), (-48, 30), (-44, 4)], 2), LEATHER, 22)
    a.part(a.P([(-16, -30), (16, -30), (28, -50), (12, -44), (0, -54), (-12, -44), (-28, -50)], 1), '#a06a3c', 8)
    a.part(a.L([(-20, -29), (20, -29)], 7), '#d0a860', 4)
    a.part(a.L([(12, -28), (20, -14), (14, -4)], 4), '#d0a860', 3)
    for u, v in ((-10, -6), (-20, 8), (4, 4)):
        a.ink(a.L([(u, v), (u - 5, v + 18)], 1.4), '#4e2e18')
    for x, y in ((236, 156), (118, 160), (138, 168)):
        coin(a, x, y, 11)
    a.halo(328, 100, 90, '#ffd070', .45)
    key(a, 330, 100, 1.1, 32)
    key(a, 316, 100, 1.1, -14, '#a8a49c')
    a.twinkle(352, 58)


@scene('#4c3c30')
def gear(a):
    a.halo(240, 92, 120, '#ffc860', .55)
    a.shade(240, 180, 104)
    a.at(240, 0)
    a.part(a.P([(-70, 118), (70, 118), (62, 74), (-62, 74)]), '#5c3820', 6, 'wood')
    a.ink(a.P([(-60, 116), (60, 116), (54, 82), (-54, 82)]), '#22140e')
    sword(a, 206, 74, .95, -16)
    shield(a, 270, 82, .72, 10)
    a.at(240, 0)
    for x in (-16, 6, 30, -44, 48):
        coin(a, 240 + x, 114, 9)
    a.at(240, 0)
    a.part(a.P([(-74, 116), (74, 116), (70, 176), (-70, 176)]), WOOD, 8, 'wood')
    for v in (136, 156):
        a.ink(a.L([(-70, v), (70, v)], 1.4), '#3a2212')
    for u in (-72, 58):
        a.part(a.P([(u, 114), (u + 14, 114), (u + 14, 178), (u, 178)]), STEEL, 4, 'metal')
    a.part(a.P([(-14, 112), (14, 112), (14, 140), (0, 148), (-14, 140)]), GOLD, 6)
    a.ink(a.E(0, 126, 3.5) | a.R(-1, 126, 1, 136), '#2a1808')
    a.twinkle(196, 22)


@scene('#404c5c')
def weight(a):
    a.shade(158, 170, 56)
    shield(a, 158, 102, 1.12, 0, '#34587c')
    a.shade(330, 170, 62)
    a.at(330, 112)
    a.part(a.E(0, -46, 20) & ~a.E(0, -46, 11), '#6c727c', 6)
    a.part(a.P([(-30, -34), (30, -34), (52, 52), (-52, 52)], 1), '#5a606c', 14, 'metal')
    a.ink(a.L([(-26, 36), (30, 36)], 2), '#2c3038')
    a.at(330, 116)
    a.part(a.P([(0, 26), (18, 4), (7, 4), (7, -18), (-7, -18), (-7, 4), (-18, 4)]), '#c88a3c', 5)


@scene('#544030')
def turns(a):
    a.halo(240, 105, 110, '#ffb050', .45)
    a.shade(240, 184, 60)
    a.at(240, 104, 1.05)
    glass = a.P([(-34, -58), (34, -58), (33, -40), (24, -20), (5, -4), (5, 4), (24, 20), (33, 40), (34, 58), (-34, 58), (-33, 40), (-24, 20), (-5, 4), (-5, -4), (-24, -20), (-33, -40)])
    a.part(glass, '#5a7888', 12, hi='#ffffff')
    inner = a.P([(-29, -56), (29, -56), (28, -40), (20, -22), (3, -5), (3, 5), (20, 22), (28, 40), (29, 56), (-29, 56), (-28, 40), (-20, 22), (-3, 5), (-3, -5), (-20, -22), (-28, -40)])
    a.part(inner & a.R(-40, -30, 40, 0), '#e0aa4c', 8, 'rough')
    a.part(inner & a.P([(-30, 56), (-24, 44), (0, 24), (24, 44), (30, 56)]), '#e0aa4c', 9, 'rough')
    a.ink(a.R(-1, -6, 1, 28), '#ffe09a')
    a.ink(a.L([(-24, -48), (-20, -32)], 2.5) | a.L([(-25, 40), (-20, 28)], 2.5), '#f4ffff')
    for s in (-1, 1):
        a.part(a.L([(s * 42, -58), (s * 42, 58)], 8), WOOD, 5, 'wood')
        a.part(a.E(s * 42, 0, 7, 5), GOLD, 4)
    for v in (-72, 58):
        a.part(a.R(-54, v, 54, v + 13), '#9a6838', 6, 'wood')
    a.ink(a.L([(-50, -61), (50, -61)], 1) | a.L([(-50, 69), (50, 69)], 1), '#4a2c16')


@scene('#3c3a44')
def actions(a):
    for i, (x, c) in enumerate(((78, '#3c6a4c'), (186, '#96522c'), (294, '#8a7428'), (402, '#5a4488'))):
        a.at(x, 105)
        a.part(a.E(0, 0, 49), GOLD, 7, 'metal')
        a.part(a.E(0, 0, 41), c, 14, flat=.05)
    boot(a, 70, 106, .56)
    sword(a, 186, 107, .6, 38)
    potion(a, 294, 108, .62)
    a.at(402, 105, .9)
    a.part(a.P([(10, -34), (-20, 5), (-3, 5), (-12, 35), (20, -8), (3, -8)]), '#ffd24a', 6)


@scene('#5c3430')
def hit(a):
    a.shade(200, 180, 66)
    a.at(196, 104)
    for r, c in ((72, '#8c6a42'), (58, '#c8b48c'), (44, '#a83a30'), (30, '#c8b48c'), (16, '#a83a30')):
        a.part(a.E(0, 0, r), c, 7, 'rough' if r > 60 else '')
    a.at(196, 104, 1.0, -26)
    a.part(a.L([(0, 0), (92, 0)], 6), '#a88050', 4)
    for v in (-1, 1):
        a.part(a.P([(70, v * 2), (84, v * 16), (112, v * 16), (98, v * 2)]), RED, 4)
    a.at(196, 104)
    a.ink(a.E(0, 0, 4), '#1c1010')
    d20(a, 376, 118, 44, '18', k=3)


@scene('#5a3c34')
def hall_dash(a):
    for x, y, r in ((74, 62, 22), (130, 34, 14), (44, 132, 15), (330, 40, 17), (402, 74, 25), (438, 142, 14), (372, 128, 12)):
        for q in (-.4, .1, .55):
            a.g.line((x + r * q, y - r - 6, x + r * q, y - r - 22), fill=rgb('#c8a888') + (255,))
        rock(a, x, y, r)
    a.shade(238, 180, 70)
    for i in range(6):
        a.g.line((104 + (i * 17) % 30, 118 + i * 10, 158 + (i * 11) % 22, 118 + i * 10), fill=rgb('#e8d8b8') + (255,), width=2)
    boot(a, 236, 110, 1.2, wing=True)


@scene('#5c3038')
def leave_reach(a):
    sword(a, 154, 108, 1.15, 34)
    for i in range(170):  # 휘두른 자국
        t = i / 169
        w = 15 * math.sin(t * math.pi) ** .8
        g = math.radians(-74 + 128 * t)
        for k in range(int(w)):
            c = '#ffffff' if k < w * .3 else '#ffb878' if k < w * .65 else '#d0603c'
            x, y = 158 + math.cos(g) * (104 - k), 108 + math.sin(g) * (92 - k)
            a.g.rectangle((x, y, x + 1, y + 1), fill=rgb(c) + (255,))
    for i, (x, y) in enumerate(((306, 134), (344, 84), (392, 128), (430, 78))):  # 멀어지는 발자국
        a.at(x, y, .8, 78)
        c = mix('#e8c890', '#5c3038', .12 * i)
        a.ink(a.P([(-9, -22), (7, -24), (11, -6), (7, 8), (-7, 8), (-11, -6)], 2) | a.P([(-7, 13), (7, 13), (7, 26), (-7, 26)], 2), c)


@scene('#33486c')
def save(a):
    for x, y, r in ((92, 60, 20), (396, 70, 24), (68, 138, 13), (424, 146, 15)):
        a.g.line((x, y - r - 5, x, y - r - 24), fill=rgb('#b8c4d8') + (255,))
        rock(a, x, y, r)
    a.shade(240, 188, 60)
    a.halo(240, 104, 120, '#6aa8f0', .5)
    shield(a, 240, 104, 1.42, 0, '#34609a', False)
    a.d20(240, 98, 42, '15', col='#3468b0', hi='#c8e4ff', k=3)


@scene('#3c3448')
def down(a):
    a.halo(196, 104, 110, '#c84848', .35)
    heart(a, 188, 98, 1.25, '#8a2c38', True)
    a.shade(336, 172, 40)
    a.halo(336, 104, 74, '#ff7060', .4)
    potion(a, 336, 110, 1.05)


@scene('#4c3424')
def rest(a):
    a.shade(240, 178, 88)
    fire(a, 240, 164, 118)
    a.at(240, 166)
    for s in (1, -1):
        a.part(a.L([(-s * 52, 10), (s * 40, -14)], 15), WOOD, 7, 'wood')
        a.part(a.E(-s * 53, 10, 7.5), '#c89a64', 5)
        a.ink(a.E(-s * 53, 10, 3), '#8a5c34')
    for i, x in enumerate((-78, -56, -30, -2, 28, 56, 80)):
        rock(a, 240 + x, 184 - abs(x) * .1, 13 - i % 2 * 2)


@scene('#26345c', at=(300, 80))
def long_rest(a):
    for _ in range(80):
        x, y = a.r.randint(0, W - 1), a.r.randint(0, 150)
        a.g.point((x, y), fill=rgb(a.r.choice(['#fff6d8', '#a8b8e0', '#7484b4'])) + (255,))
    for x, y in ((70, 40), (180, 28), (420, 118), (226, 74)):
        a.twinkle(x, y, 4, '#e8ecff')
    a.halo(330, 76, 110, '#c8d0f0', .4)
    a.at(330, 78)
    a.part(a.E(0, 0, 50) & ~a.E(24, -12, 44), '#e8d8a0', 14)
    a.shade(168, 182, 104)
    a.at(160, 100)
    a.part(a.P([(0, -52), (44, -60), (112, 68), (70, 80)]), '#7c5434', 8)
    a.part(a.P([(0, -52), (72, 80), (-72, 80)]), '#b8804a', 12)
    a.part(a.P([(0, -30), (26, 80), (-26, 80)], 0), '#1c1218', 5, hi='#40242c', flat=.4)
    a.part(a.P([(0, -30), (-26, 80), (-44, 80), (-10, -8)]), '#d8a468', 5)
    a.part(a.L([(0, -64), (0, -46)], 5), WOOD, 3)
    for t in (.35, .62, .88):
        for s in (-1, 1):
            a.ink(a.L([(s * 72 * t, -52 + 132 * t), (s * (72 * t - 7), -52 + 132 * t + 1)], 1.6), '#6e4426')


@scene('#4c4434')
def allies(a):
    a.halo(240, 104, 120, '#e8b860', .35)
    sword(a, 240, 100, 1.35, 48)
    a.at(240, 100, 1.35, -48)
    a.part(a.L([(0, -40), (0, 62)], 8), WOOD, 5, 'wood')
    a.part(a.P([(4, -58), (30, -66), (38, -42), (30, -18), (4, -28)], 1), STEEL, 9, 'metal')
    a.part(a.P([(-4, -52), (-18, -44), (-4, -34)]), STEEL, 4)
    a.part(a.R(-7, -60, 7, -26), '#5c626c', 4)
    a.at(240, 100, 1.2)
    a.part(a.L([(0, -40), (0, 74)], 7), '#6a4a34', 4, 'wood')
    a.part(a.E(0, -58, 13), '#4a88d8', 12, hi='#ffffff')
    shield(a, 240, 112, 1.0, 0, '#3c6a4c')


@scene('#4c3448')
def height(a):
    a.at(150, 0)
    a.shade(160, 188, 96)
    for x0, x1, y in ((-96, 90, 154), (-96, 34, 124)):
        a.part(a.R(x0, y, x1, 188), '#7c7264', 7, 'rough')
        for u in range(x0 + 26, x1 - 8, 30):
            a.ink(a.L([(u, y + 5), (u, y + 28)], 1.2), '#4a423a')
    bow(a, 128, 66, .88, 12)
    a.shade(366, 186, 66)
    a.at(366, 142)
    a.part(a.P([(-32, -34), (32, -34), (38, 0), (32, 40), (-32, 40), (-38, 0)], 1), WOOD, 16, 'wood')
    for v in (-20, 22):
        a.part(a.R(-36, v, 36, v + 8), STEEL, 4, 'metal')
    a.ink(a.E(0, 3, 9, 7) | a.P([(-7, 0), (7, 0), (0, -14)]), '#ffb040')
    fire(a, 366, 112, 78)


@scene('#5a3c44')
def push(a):
    a.at(0, 0)
    a.part(a.P([(20, 150), (272, 150), (266, 172), (274, 190), (262, 220), (20, 220)]), '#7c7264', 9, 'rough')
    for x, y in ((90, 160), (170, 166), (226, 160)):
        a.ink(a.L([(x, y), (x + 5, y + 16), (x - 2, y + 30)], 1.4), '#4a423a')
    a.shade(128, 151, 34)
    pawn(a, 128, 98, 1.02, '#3c6a9a')
    a.at(222, 92)
    a.part(a.P([(-52, -9), (6, -9), (6, -26), (40, 0), (6, 26), (6, 9), (-52, 9)]), '#e0a040', 8)
    pawn(a, 348, 98, 1.0, '#a83a34', 48)
    for i in range(4):
        a.g.line((300 + i * 14, 28 + i * 3, 312 + i * 14, 44 + i * 5), fill=rgb('#e8c8b0') + (255,), width=2)
    rock(a, 296, 176, 8)
    rock(a, 316, 192, 6)


@scene('#3c4c40')
def choice(a):
    a.shade(240, 190, 56)
    a.at(240, 106, 1.1)
    a.part(a.R(-7, -72, 7, 74), WOOD, 6, 'wood')
    a.part(a.P([(-9, -72), (9, -72), (0, -84)]), WOOD, 4)
    for s, v, c in ((-1, -54, '#a87c4c'), (1, -10, '#946838')):
        a.at(240, 106, 1.1, s * -3, s < 0)
        a.part(a.P([(-30, v), (62, v), (84, v + 17), (62, v + 34), (-30, v + 34)]), c, 7, 'wood')
        a.ink(a.L([(-16, v + 12), (50, v + 12)], 2.2) | a.L([(-16, v + 22), (34, v + 22)], 2.2), '#4a2e18')
        a.ink(a.E(-22, v + 6, 2) | a.E(-22, v + 28, 2), '#2a1a10')
    for u in range(-34, 36, 5):
        a.at(240, 188)
        a.ink(a.L([(u, 0), (u + (u % 3) - 1, -7 - abs(u * 7) % 8)], 2), '#6c8a48' if u % 2 else '#4c6a38')


@scene('#54303c')
def favor(a):
    a.halo(240, 104, 120, '#ff8070', .5)
    heart(a, 240, 100, 1.5)
    a.at(116, 104, 1.3)
    a.part(a.P([(0, -30), (24, 0), (10, 0), (10, 28), (-10, 28), (-10, 0), (-24, 0)]), '#5c9a4c', 7)
    a.at(364, 104, 1.3)
    a.part(a.P([(0, 30), (24, 0), (10, 0), (10, -28), (-10, -28), (-10, 0), (-24, 0)]), '#5a6488', 7)


@scene('#5c4838')
def level(a):
    ang = np.arctan2(YY - 105, XX - 240) / math.pi * 8
    on = (np.abs(ang - np.round(ang)) < .2) & ((XX + YY) % 2 == 0)
    a.ink(on, '#8a6c44')
    a.halo(240, 105, 120, '#ffcf78', .65)
    a.at(240, 108, 1.35)
    pts = [(math.sin(i * math.pi / 5) * (54 if i % 2 == 0 else 24), -math.cos(i * math.pi / 5) * (54 if i % 2 == 0 else 24)) for i in range(10)]
    a.part(a.P(pts), '#e0a83c', 13)
    for i in range(5):
        a.ink(a.L([(0, 0), (pts[i * 2][0] * .86, pts[i * 2][1] * .86)], 1.1), '#fff0b0')
    for x in (104, 376):
        for k in range(3):
            a.at(x, 74 + k * 26)
            a.part(a.P([(0, -14), (28, 8), (28, 20), (0, -1), (-28, 20), (-28, 8)]), ('#ffe08a', '#d8a040', '#96682c')[k], 5)
    a.sparks(240, 110, 50, 90, ('#fff0b0', '#ffd060'))


@scene('#4c3828')
def journal(a):
    a.shade(196, 182, 124)
    a.at(188, 104, 1.0, -3)
    a.part(a.P([(-112, -58), (112, -58), (116, 66), (-116, 66)]), '#7c3028', 7)
    for s in (-1, 1):
        a.at(188, 104, 1.0, -3, s < 0)
        a.part(a.P([(0, -56), (30, -64), (104, -60), (107, 56), (32, 52), (0, 60)]), '#dcc89c', 6)
        a.ink(a.P([(0, -56), (7, -58), (7, 57), (0, 60)]), '#a89068')
        if s < 0:
            a.ink(a.L([(34, -44), (84, -43)], 3), '#9a3428')
            for i in range(7):
                a.ink(a.L([(20, -28 + i * 11), (94 - i % 3 * 16, -27 + i * 11)], 1.6), '#8a7050')
        else:  # 지도 쪽
            a.ink(a.L([(20 + i * 8, -28 + 8 * math.sin(i * .8)) for i in range(11)], 2.4), '#7a9698')
            for u, v in ((26, 8), (38, 2), (34, 18), (82, 30), (92, 22)):
                a.ink(a.P([(u, v - 9), (u - 7, v + 4), (u + 7, v + 4)]), '#a07c4c')
            for i in range(8):
                a.ink(a.E(30 + i * 7, 40 - i * 5 + 4 * math.sin(i), 1.6), '#a8342c')
            a.ink(a.L([(84, -8), (94, 2)], 3) | a.L([(94, -8), (84, 2)], 3), '#b02820')
    a.at(188, 104, 1.0, -3)
    a.part(a.P([(10, 54), (24, 52), (24, 88), (17, 80), (10, 88)]), '#c03c30', 4)
    a.shade(384, 180, 46)
    a.at(382, 100, 1.0, 38)
    a.part(a.L([(0, 34), (0, 74)], 13), WOOD, 6, 'wood')
    a.part(a.R(-7, 28, 7, 38), GOLD, 4)
    a.part(a.E(0, 0, 32) & ~a.E(0, 0, 24), GOLD, 5)
    a.part(a.E(0, 0, 24), '#5c8a98', 20, hi='#ffffff')
    a.at(382, 100)
    a.ink(a.P([(-16, -3), (-9, -15), (-1, -18), (-6, -11), (-12, 0)], 1), '#f4ffff')


def main():
    arg = dict(x[2:].split('=', 1) for x in sys.argv[1:] if '=' in x)
    out = arg.get('out', ROOT + '/assets/ui/tutor')
    os.makedirs(out, exist_ok=True)
    only = arg['only'].split(',') if arg.get('only') else list(SCENES)
    for i, (name, (fn, tone, k)) in enumerate(SCENES.items()):
        if name in only:
            a = Art(tone, 101 + i, **k)
            fn(a)
            a.done().save('%s/%s.png' % (out, name), optimize=True)
    print('그림 %d → %s' % (len(only), out))


if __name__ == '__main__':
    main()

#!/usr/bin/env python3
"""배움 카드 그림(2026-12-28 사용자 — 튜토리얼 화면 위쪽의 도트 삽화): 카드마다 한 장, 480×210 도트 → assets/ui/tutor/<카드 id>.png
  python3 tools/art/tutor_art.py --spec=<폴더>/figs.json          # ① 찍을 인물 목록을 쓴다
  xvfb-run -a godot --path . --rendering-driver opengl3 res://tools/tutor_figures.tscn -- --spec=<폴더>/figs.json --out=<폴더>/figs   # ② 게임 인형을 낮은 눈높이로 찍는다
  python3 tools/art/tutor_art.py --figs=<폴더>/figs [--only=move,hit] [--out=<폴더>]   # ③ 그린다 → godot --headless --path . --import
새 카드 = 아래에 @scene 함수 하나(중요한 것은 가운데 430×170 안에 — 넓은 화면은 위아래, 아이패드는 좌우가 조금 잘린다). 주인공은 얼굴이 가려진 후드 차림이다(누구를 만들었든 어울리게).
"""
import json, math, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tutor_kit import *

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SCENES, FIGS = {}, []


def scene(fn):
    SCENES[fn.__name__] = fn
    return fn


def f(id, who, anim, t=0.3, face=2, k=2.0, pitch=10):
    FIGS.append({"id": id, "who": who, "anim": anim, "t": t, "f": face, "k": k, "pitch": pitch})


def hero(w="longsword", off="", cloak="#3f6a62"):
    return {"class": "", "weapon": w, "offhand": off, "armor": "leather",
            "look": {"head_look": {"shape": "hood", "color": cloak}, "cloak_look": {"shape": "cloak", "color": cloak}}}


FOE = {"monster": "tithe_collector", "look": {"tunic": "#7a6238", "accent": "#c89a40"}}
FOE2 = {"monster": "tithe_collector", "look": {"tunic": "#6a4038", "accent": "#b8903a", "hair": "#2a2420"}}
SMALL = {"person": "tis", "class": "rogue"}
SMITH = {"class": "fighter", "weapon": "warhammer", "offhand": "shield", "armor": "chain_mail", "species": "dwarf", "app": {"species": "dwarf", "beard": "beard_full", "hair_color": "#a8502a"}}
SAGE = {"class": "wizard", "weapon": "quarterstaff"}
BOW = {"class": "ranger", "weapon": "longbow"}
KNIGHT = {"class": "paladin", "weapon": "longsword", "offhand": "shield", "armor": "chain_mail"}

f("h_reach", hero(""), "point", .4)
f("h_side", hero(""), "idle", .3)
f("h_back", hero(""), "idle", .3, 3)
f("h_sword", hero(), "idle", .3, 2)
f("h_sword5", hero(), "idle", .3, 5)
f("h_pull", hero(""), "chore_lift", .4)
f("h_walk", hero(""), "walk", .2)
f("h_run", hero(""), "run", .4)
f("h_run2", hero(""), "run", .4, 1)
f("h_sneak", hero(""), "sneak", .4)
f("h_steal", hero(""), "item_feed", .15, 2, 3.6)
f("h_kneel", hero(""), "search", .4)
f("h_guard", hero("longsword", "shield"), "idle", .3, 5, 2.3)
f("h_lift", hero(""), "cast_raise", .4, 3)
f("h_low", hero(""), "dodge", .15)
f("smith_sit", dict(SMITH, weapon="", offhand=""), "chore_sit", .4, 1)
f("h_slash", hero(), "attack_slash", .4)
f("h_wind", hero(), "attack_slash", .15)
f("h_drink", hero(""), "chore_drink", .4)
f("h_jump", hero(""), "jump", .4)
f("h_down", hero(""), "down_fwd", 3.0, 2)
f("h_sit", hero(""), "chore_sit_drink", .4)
f("h_sit2", hero(""), "chore_sit", .4, 2)
f("h_shove", hero(""), "shove", .4)
f("h_raise", hero(), "cast_raise", .4, 5)
f("h_dodge", hero(""), "hit_heavy", .4)
f("h_startle", hero(""), "startle", .4)
f("tis_wave", SMALL, "say_a", .4, 4)
f("tis_push", SMALL, "chore_lift", .4)
f("tis_walk", SMALL, "walk", .2)
f("tis_sit", SMALL, "chore_sit", .4, 1)
f("tis_help", SMALL, "item_feed", .4, 1)
f("smith_walk", SMITH, "walk", .45)
f("smith", SMITH, "idle", .3)
f("sage_walk", SAGE, "walk", .3)
f("sage", SAGE, "cast", .4)
f("bow_walk", BOW, "walk", .1)
f("bow", BOW, "attack_ranged", .4)
f("knight", KNIGHT, "attack_slash", .15)
f("g_back", FOE, "idle", .3, 7, 2.0)
f("g_big", FOE, "idle", .3, 7, 3.6)
f("foe_idle", FOE, "idle", .3, 1)
f("foe2_idle", FOE2, "idle", .3, 1)
f("foe_wind", FOE, "attack_blunt", .15, 1)
f("foe_hit", FOE, "hit_heavy", .15, 1)
f("foe_fall", FOE2, "hit_heavy", .15, 1)
f("foe_swing", FOE, "attack_blunt", .4, 2)
f("ogre", {"monster": "ogre"}, "attack_blunt", .15, 1, 2.3)
f("skel", {"monster": "skeleton"}, "idle", .3, 1)
f("arch_foe", {"monster": "goblin_warrior"}, "startle", .4, 1)


def cell_window(a, x, y, w=30, h=34):
    a.d.rectangle((x - 4, y - 4, x + w + 4, y + h + 5), fill='#8a8272')
    a.d.rectangle((x - 4, y + h + 1, x + w + 4, y + h + 5), fill='#a89e88')
    a.g.rectangle((x, y, x + w, y + h), fill=rgb('#a8c4e8') + (255,))
    a.g.rectangle((x, y + h * 0.55, x + w, y + h), fill=rgb('#c8dcf0') + (255,))
    for i in range(3):
        xx = x + 5 + i * 9
        a.g.rectangle((xx, y, xx + 2, y + h), fill=rgb('#26282e') + (255,))


def straw(a, x0, x1, y):
    for _ in range(int((x1 - x0) * 1.6)):
        x, yy = a.r.randint(x0, x1), y + a.r.randint(-5, 5)
        a.d.line((x, yy, x + a.r.randint(-7, 7), yy - a.r.randint(-1, 4)), fill=a.r.choice(['#b89a58', '#8f7440', '#d8bc78', '#6e5830']))


def campfire(a, x, y, h=26, r=190, k=1.5):
    for i in range(-3, 4):
        a.rock(x + i * 7, y + 5 - abs(i) , 5, '#7a7264', i + 9)
    for dx in (-1, 1):
        a.d.line((x - dx * 14, y + 1, x + dx * 9, y - 5), fill='#5a3a24', width=4)
        a.d.line((x - dx * 14, y, x + dx * 9, y - 6), fill='#8a6038')
    a.flame(x, y - 1, h, h * 0.42)
    a.flame(x - 7, y, h * 0.55)
    a.flame(x + 7, y, h * 0.5)
    a.lamp(x, y - 10, '#ff9c4a', r, k)
    a.sparks(x, y - h, 14, 22)


def stars(a, n, y1):
    for _ in range(n):
        x, y = a.r.randint(0, W - 1), a.r.randint(0, y1)
        c = a.r.choice(['#fff6d8', '#b8c4e8', '#8a94c0', '#5a6494'])
        a.g.point((x, y), fill=rgb(c) + (255,))
        if a.r.random() < 0.05:
            for q in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                a.g.point((x + q[0], y + q[1]), fill=rgb('#6a74a4') + (255,))


def moon(a, x, y, r):
    a.halo(x, y, r * 4, '#8898c8', .4)
    a.g.ellipse((x - r, y - r, x + r, y + r), fill=rgb('#f0e8cc') + (255,))
    a.g.ellipse((x - r + 1, y - r + 1, x + r * 0.5, y + r * 0.6), fill=rgb('#fff8e4') + (255,))
    for q in ((0.3, -0.3, 3), (-0.2, 0.35, 4), (0.45, 0.35, 2)):
        a.g.ellipse((x + q[0] * r - q[2], y + q[1] * r - q[2], x + q[0] * r + q[2], y + q[1] * r + q[2]), fill=rgb('#d0c6a6') + (255,))


def pine(a, x, y, h, col):
    n = max(4, int(h / 9))
    for i in range(n):
        t = i / n
        w = h * 0.24 * (t + 0.18)
        yy = y - h + h * t * 0.92
        a.d.polygon([(x, yy), (x - w, yy + h / n * 1.5), (x + w, yy + h / n * 1.5)], fill=col)
        a.d.line((x, yy, x - w, yy + h / n * 1.5), fill=mix(col, '#c8d0d8', 0.16))
    a.d.rectangle((x - 1, y - 4, x + 1, y + 2), fill=mix(col, '#000000', 0.4))


@scene
def move(a):
    a.bricks((0, 0, W, 142))
    a.floor(142)
    cell_window(a, 92, 22)
    a.shaft([(88, 20), (130, 20), (250, 200), (140, 200)], '#b0ccf4', .85)
    straw(a, 30, 120, 176)
    a.sack(48, 172, 13)
    a.fig('tis_wave', 356, 172)
    a.bricks((262, 0, 288, 160), '#7a7264', 15, 26)
    a.bars((288, 12, 462, 176), 15)
    for x, y in ((348, 66), (363, 92), (318, 120), (333, 40), (408, 130)):  # 녹
        a.speck((x - 1, y, x + 2, y + 22), ['#b0602c', '#8a4420', '#d08040'], 34)
    a.fig('h_reach', 196, 188)
    a.torch(440, 52, 170, 1.35)
    a.ambient('#7a86b4', .8)
    a.dust((110, 20, 240, 180), 40, '#d8e4f8')


@scene
def check(a):
    a.sky(['#0e0b16', '#18122a', '#2a1a3c', '#4a2440'], 0, 160)
    a.floor(158, '#4a3e48')
    a.ambient('#7a68a0', .7)
    a.lamp(262, 92, '#ffb868', 300, 1.6)
    for i in range(46):  # 굴러온 자취
        t = i / 46
        x, y = 40 + 200 * t, 150 - 108 * math.sin(t * 2.0)
        for q in range(int(2 + 6 * t)):
            a.g.point((x + a.r.randint(-5, 5), y + a.r.randint(-7, 7)), fill=rgb(a.r.choice(['#ffcf7a', '#e88a40', '#a84838'])) + (255,))
    a.d20(66, 132, 17, '3', dim=.45, turn=.8)
    a.d20(118, 78, 24, '11', dim=.65, turn=.4)
    a.halo(262, 92, 150, '#ff9a4a', .8)
    a.d20(262, 92, 70, '17', k=5)
    a.fig('h_sword5', 398, 194, flip=True)
    a.sparks(262, 40, 46, 110)


@scene
def modifier(a):
    a.bricks((0, 0, W, 144), '#6e675c')
    a.floor(144)
    a.d.rectangle((78, 40, 172, 160), fill='#0c0a0c')
    a.shaft([(84, 60), (166, 60), (230, 205), (60, 205)], '#ffcf90', .8, 8)
    a.bars((80, -10, 172, 62), 15, '#6a666e', 4)
    a.d.rectangle((76, 58, 176, 66), fill='#6c6870')
    a.d.line((76, 58, 176, 58), fill='#c8c0b8')
    for x in range(82, 172, 15):
        a.d.polygon([(x - 1, 67), (x + 5, 67), (x + 2, 76)], fill='#7a767c')
    a.bricks((62, 28, 78, 164), '#847a6a', 14, 20)
    a.bricks((172, 28, 190, 164), '#847a6a', 14, 20)
    a.fig('h_lift', 126, 188)
    a.ambient('#8078a0', .55)
    a.torch(222, 54, 150, 1.2)
    a.halo(312, 92, 84, '#ff9a4a', .7)
    a.lamp(330, 100, '#ffb868', 200, .8)
    a.d20(312, 92, 44, '13', k=3)
    # 팔심 문장: 놋쇠 둥근 패
    a.halo(412, 92, 62, '#ffd070', .5)
    for r, c in ((31, '#3a2810'), (29, '#d8a848'), (25, '#8a6224'), (23, '#5a3c1a')):
        a.g.ellipse((412 - r, 92 - r, 412 + r, 92 + r), fill=rgb(c) + (255,))
    a.g.arc((412 - 28, 92 - 28, 412 + 28, 92 + 28), 180, 290, fill=rgb('#fff0b8') + (255,))
    a.text(412, 92, '+3', '#fff0c0', 3)
    a.text(366, 92, '+', '#ffe0a0', 2)


@scene
def advantage(a):
    # 왼쪽 = 도와주는 이와 함께(따뜻함), 오른쪽 = 어둠 속에 발이 묶임(차가움)
    a.bricks((0, 0, 244, 146), '#7a6e5c')
    a.bricks((238, 0, W, 146), '#4c5464')
    a.floor(146, '#5c5248')
    a.crate(150, 184, 44, 40)
    a.crate(156, 145, 32, 28)
    a.fig('h_shove', 112, 188)
    a.fig('tis_push', 66, 190)
    a.fig('h_dodge', 366, 188)
    for i in range(9):  # 발목을 감은 덩굴
        x0, x1, h = 318 + i * 11, 352 + (i * 13) % 34, 18 + (i * 17) % 44
        p = [(x0 + (x1 - x0) * t + 7 * math.sin(t * 6 + i), 199 - h * t ** 0.8) for t in [k / 14 for k in range(15)]]
        a.d.line(p, fill='#5c7850', width=3)
        a.d.line([(x - 1, y - 1) for x, y in p], fill='#d8f0a8')
        for k in (4, 8, 12):
            a.d.polygon([p[k], (p[k][0] + 5, p[k][1] - 4), (p[k][0] + 1, p[k][1] - 6)], fill='#c0e090')
    a.ambient('#8088b0', .4)
    a.lamp(100, 120, '#ffb060', 210, 1.3)
    a.lamp(370, 110, '#6088d8', 180, .9)
    a.dark((238, 0, 246, 210), .9, 5)
    a.halo(92, 48, 56, '#ffb050', .75)
    a.d20(92, 48, 30, '17')
    a.d20(162, 54, 22, '6', dim=.4, turn=.5)
    a.halo(388, 48, 56, '#5088e0', .6)
    a.d20(388, 48, 30, '4', col='#3458a8', hi='#b8d8ff')
    a.d20(318, 54, 22, '15', dim=.4, turn=-.4)
    for y in range(H):  # 갈라진 자리
        x = 240 + int(5 * math.sin(y * 0.22) + 3 * math.sin(y * 0.61))
        a.g.line((x, y, x + 2, y), fill=rgb('#0a080c') + (255,))


@scene
def party(a):
    a.sky(['#2a2448', '#54305a', '#94445a', '#d86c4c', '#f0a058', '#ffd488'], 0, 150)
    a.d.ellipse((184, 50, 256, 122), fill='#ffe6a0')
    a.d.ellipse((188, 52, 250, 114), fill='#fff4c8')
    a.lamp(220, 90, '#ffd090', 420, .9)
    a.hills(118, 14, '#a05858', 3, 1, '#e08a68')
    a.hills(136, 12, '#643e54', 8, 1.6, '#a86060')
    for i in range(16):
        x = 12 + i * 31 + a.r.randint(-9, 9)
        pine(a, x, 160 + a.r.randint(-3, 4), a.r.randint(18, 34), '#3a2a40')
    a.hills(172, 4, '#3c3436', 5, 2.4, '#d89058')
    a.speck((0, 182, W, 209), ['#4c4240', '#2a2428', '#5e4c40'], 420, 3)
    for x in range(0, W, 5):
        a.d.line((x, 181 + a.r.randint(-5, 3), x + a.r.randint(-3, 3), 172), fill='#6a4c3c')
    a.fig('bow_walk', 96, 186)
    a.fig('smith_walk', 180, 189)
    a.fig('h_walk', 268, 187)
    a.fig('tis_walk', 344, 190)
    a.ambient('#b098a8', .62)


@scene
def stealth(a):
    a.bricks((0, 0, W, 144), '#625c54')
    a.floor(144)
    for x in (60, 190):
        a.bricks((x, 0, x + 34, 176), '#7a7264', 16, 30)
        a.d.rectangle((x - 4, 168, x + 38, 180), fill='#8a8272')
        a.d.line((x - 4, 168, x + 38, 168), fill='#c0b8a4')
    a.fig('h_sneak', 140, 192)
    a.fig('g_back', 320, 184)
    a.torch(420, 54, 190, 1.4)
    a.ambient('#7484b8', .82)
    a.dark((0, 0, 60, 210), .3, 40)
    # 보는 범위: 등 돌린 쪽
    for i in range(136):
        x = 334 + i
        h = 6 + i * 0.17
        for y in range(int(180 - h * 0.6), int(182 + h)):
            if y < H and x < W and (x + y) % 2 == 0 and a.r.random() > (i / 136) ** 3:
                a.g.point((x, y), fill=rgb('#ff5a3c') + (200,))
        for y in (int(180 - h * 0.6), int(182 + h)):
            if y < H and x < W:
                a.g.point((x, y), fill=rgb('#ffa080') + (255,))
    a.text(340, 62, 'z', '#e8e4f8', 2)
    a.text(352, 47, 'z', '#c8c4e8', 2)
    a.text(368, 32, 'z', '#a8a4d0', 3)


@scene
def steal(a):
    a.bricks((0, 0, W, 210), '#5e584e', 17, 34)
    a.torch(430, 40, 230, 1.35)
    a.fig('g_big', 318, 250, shadow=False)
    a.fig('h_steal', 200, 250, shadow=False)
    a.ambient('#7886b8', .8)
    # 허리의 열쇠 꾸러미
    x, y = 296, 158
    a.halo(x, y + 6, 40, '#ffd070', .6)
    a.g.ellipse((x - 9, y - 10, x + 9, y + 8), outline=rgb('#3a2810') + (255,), width=5)
    a.g.ellipse((x - 8, y - 9, x + 8, y + 7), outline=rgb('#e0b050') + (255,), width=3)
    for dx, L in ((-7, 22), (0, 27), (7, 20)):
        for c, o in (('#3a2810', 1), ('#d8a040', 0)):
            a.g.rectangle((x + dx - 1 - o, y + 5 - o, x + dx + 1 + o, y + 5 + L + o), fill=rgb(c) + (255,))
            a.g.rectangle((x + dx - o, y + L - 1 - o, x + dx + 5 + o, y + L + 1 + o), fill=rgb(c) + (255,))
            a.g.rectangle((x + dx - o, y + L + 4 - o, x + dx + 4 + o, y + L + 5 + o), fill=rgb(c) + (255,))
        a.g.line((x + dx - 1, y + 6, x + dx - 1, y + 4 + L), fill=rgb('#fff0b0') + (255,))
    for q in ((0, -7), (0, 7), (-7, 0), (7, 0)):
        a.g.line((x + 14, y - 14, x + 14 + q[0], y - 14 + q[1]), fill=rgb('#fff8d8') + (255,))


@scene
def gear(a):
    a.bricks((0, 0, W, 146), '#665e52')
    a.floor(146)
    a.beam((300, 60, 460, 66))
    a.beam((300, 100, 460, 106))
    for x in (306, 330, 352, 420, 440):
        a.d.rectangle((x, 46, x + 9, 59), fill='#5a7a62')
        a.d.line((x + 1, 47, x + 1, 58), fill='#a8d0a8')
        a.d.rectangle((x + 3, 42, x + 6, 46), fill='#8a6a48')
    a.sack(330, 100, 11)
    a.crate(366, 99, 30, 20)
    a.barrel(440, 176, 17, 46)
    a.fig('h_kneel', 128, 192)
    # 궤짝
    X, Y = 200, 186
    a.d.rectangle((X, Y - 40, X + 96, Y), fill='#7a4e2c')
    for i in range(0, 40, 10):
        a.d.line((X, Y - i, X + 96, Y - i), fill='#4a2c18')
        a.d.line((X, Y - i + 1, X + 96, Y - i + 1), fill='#a87444')
    a.d.polygon([(X, Y - 40), (X + 96, Y - 40), (X + 88, Y - 78), (X + 8, Y - 78)], fill='#4e301c')
    a.d.polygon([(X + 8, Y - 44), (X + 88, Y - 44), (X + 82, Y - 73), (X + 14, Y - 73)], fill='#2e1c12')
    for x in (X, X + 44, X + 90):
        a.d.rectangle((x, Y - 40, x + 7, Y), fill='#8a8478')
        a.d.line((x, Y - 40, x, Y), fill='#d8d0bc')
    a.halo(X + 48, Y - 52, 100, '#ffc860', .75)
    a.lamp(X + 48, Y - 54, '#ffc870', 220, 1.5)
    # 칼·방패·갑옷이 솟아 보인다
    a.g.polygon([(X + 20, Y - 40), (X + 25, Y - 42), (X + 47, Y - 112), (X + 45, Y - 118), (X + 40, Y - 114)], fill=rgb('#e8ecf0') + (255,))
    a.g.line((X + 25, Y - 42, X + 46, Y - 114), fill=rgb('#8a96a8') + (255,), width=2)
    a.g.line((X + 21, Y - 42, X + 41, Y - 112), fill=rgb('#ffffff') + (255,))
    cx, cy = X + 68, Y - 64
    for r, c in ((22, '#3a2412'), (20, '#c8a050'), (16, '#8a2f2a'), (6, '#e8c878')):
        a.g.ellipse((cx - r, cy - r, cx + r, cy + r), fill=rgb(c) + (255,))
    a.g.arc((cx - 19, cy - 19, cx + 19, cy + 19), 180, 280, fill=rgb('#fff4cc') + (255,))
    a.g.arc((cx - 14, cy - 14, cx + 14, cy + 14), 180, 270, fill=rgb('#d06050') + (255,))
    a.g.rectangle((X + 2, Y - 40, X + 94, Y - 36), fill=rgb('#b07a44') + (255,))
    a.g.line((X + 2, Y - 40, X + 94, Y - 40), fill=rgb('#ffe0a0') + (255,))
    a.sparks(X + 48, Y - 60, 34, 70)
    a.ambient('#7076a0', .62)


@scene
def weight(a):
    a.sky(['#3a3f58', '#5c5464', '#8a6a64', '#b88a68'], 0, 130)
    a.hills(112, 9, '#5a5058', 4, 1.4, '#a07c68')
    a.hills(138, 4, '#5c5640', 6, 2, '#a89464')
    a.speck((0, 146, W, 209), ['#6c6448', '#484434', '#7c7050', '#3c3a2c'], 700, 4)
    a.fig('h_guard', 164, 194)
    a.lamp(210, 90, '#ffd8a0', 330, .9)
    a.ambient('#a8a4b8', .72)

    def arrow(x, y, ang, L=34, c='#e8dcc0'):
        dx, dy = math.cos(ang), math.sin(ang)
        a.g.line((x, y, x - dx * L, y - dy * L), fill=rgb('#8a6840') + (255,), width=2)
        a.g.polygon([(x + dx * 6, y + dy * 6), (x - dy * 3, y + dx * 3), (x + dy * 3, y - dx * 3)], fill=rgb(c) + (255,))
        for s in (-1, 1):
            a.g.line((x - dx * L, y - dy * L, x - dx * (L + 6) - dy * 4 * s, y - dy * (L + 6) + dx * 4 * s), fill=rgb('#d8584a') + (255,), width=2)
    arrow(256, 104, math.pi * 0.97)
    arrow(296, 136, math.pi * 1.0)
    arrow(222, 74, -math.pi * 0.36, 30)  # 튕겨 나감
    arrow(232, 172, math.pi * 0.33, 28)
    for q in range(12):
        t = q / 12 * 6.28
        a.g.line((196 + math.cos(t) * 5, 126 + math.sin(t) * 5, 196 + math.cos(t) * (10 + q % 3 * 5), 126 + math.sin(t) * (10 + q % 3 * 5)), fill=rgb('#fff0b0') + (255,))
    # 욕심껏 진 짐
    a.shade(388, 190, 66)
    a.sack(352, 190, 21)
    a.crate(368, 192, 50, 34)
    a.sack(430, 190, 19, '#74684e')
    a.sack(392, 158, 19, '#9a7e54')
    a.sack(362, 156, 13, '#7c7258')
    a.barrel(420, 160, 11, 28)
    a.beam((398, 104, 402, 142), '#8a6a44', True)  # 비죽 나온 삽
    a.d.polygon([(392, 84), (408, 84), (407, 104), (400, 110), (393, 104)], fill='#8a8f98')
    a.d.line((392, 84, 393, 104), fill='#d8dce0')


@scene
def turns(a):
    a.bricks((0, 0, W, 146), '#5e5650')
    a.floor(146, '#5c5048')
    a.halo(240, 82, 110, '#ffb050', .6)
    a.lamp(240, 90, '#ffbe70', 270, 1.35)
    a.ambient('#7070a0', .55)
    a.fig('h_sword', 134, 190)
    a.fig('smith', 78, 184)
    a.fig('foe_idle', 346, 190)
    a.fig('skel', 408, 184)
    # 모래시계
    x, y = 240, 90
    for yy in (y - 62, y + 54):
        a.g.rectangle((x - 34, yy, x + 34, yy + 8), fill=rgb('#7a5028') + (255,))
        a.g.line((x - 34, yy, x + 34, yy), fill=rgb('#e8b868') + (255,))
        a.g.line((x - 34, yy + 8, x + 34, yy + 8), fill=rgb('#3a2412') + (255,))
    for s in (-1, 1):
        a.g.rectangle((x + s * 29 - 2, y - 54, x + s * 29 + 2, y + 54), fill=rgb('#9a6a34') + (255,))
        a.g.line((x + s * 29 - 2, y - 54, x + s * 29 - 2, y + 54), fill=rgb('#f0c880') + (255,))
    for yy in range(-53, 54):
        w = 3 + 20 * (1 - (1 - abs(yy) / 53) ** 1.7)
        a.g.line((x - w, y + yy, x + w, y + yy), fill=rgb('#4c5a6a') + (255,))
        a.g.point((x - w, y + yy), fill=rgb('#d8f0ff') + (255,))
        a.g.point((x + w, y + yy), fill=rgb('#8ab0c8') + (255,))
        if -26 < yy < 0 or yy > 26 + abs(0):
            k = w - 2 if yy < 0 else min(w - 2, (yy - 24) * 1.1)
            for xx in range(int(x - k), int(x + k) + 1):
                a.g.point((xx, y + yy), fill=rgb('#ffd070' if (xx * 7 + yy * 3) % 5 else '#c88a34') + (255,))
        elif yy >= 0:
            a.g.point((x, y + yy), fill=rgb('#ffe09a') + (255,))
        a.g.point((x - w + 3, y + yy), fill=rgb('#a8c8dc') + (255,))
    a.dark((0, 0, 40, 210), .4, 30)


@scene
def actions(a):
    P = [(28, '#46705a', '#5a8a68'), (172, '#8a4a30', '#b86838'), (316, '#7a6428', '#b8943c')]
    a.d.rectangle((0, 0, W, H), fill='#15110f')
    for i, (x, c, h) in enumerate(P):
        for y in range(10, 200):
            t = abs(y - 90) / 110
            for xx in range(x, x + 136):
                b = BAYER[y % 4, xx % 4] * 0.22
                a.im.putpixel((xx, y), mix(h, mix(c, '#000000', 0.45), max(0, min(1, round((t + b) * 6) / 6))))
        a.d.polygon([(x, 164), (x + 135, 164), (x + 135, 199), (x, 199)], fill=mix(c, '#1a1410', 0.55))
        a.d.line((x, 164, x + 135, 164), fill=mix(h, '#ffffff', 0.25))
    a.ambient('#ffffff', .95)
    for k in range(9):  # 바람
        y = 60 + k * 11
        a.g.line((36 + (k * 13) % 30, y, 58 + (k * 17) % 26, y), fill=rgb('#b8e0c0') + (255,))
    for k in range(3):
        a.g.ellipse((36 + k * 15, 178 - k % 2 * 5, 44 + k * 15, 181 - k % 2 * 5), fill=rgb('#20382a') + (255,))
    a.fig('h_run', 108, 186)
    a.fig('h_slash', 226, 186)
    a.slash(236, 112, 58, -105, 62, '#ffd890', 12)
    a.fig('h_drink', 376, 186)
    x, y = 408, 110
    a.halo(x, y, 34, '#ff6a5a', .6)
    a.g.ellipse((x - 9, y - 6, x + 9, y + 12), fill=rgb('#c8303a') + (255,), outline=rgb('#3a1014') + (255,))
    a.g.rectangle((x - 3, y - 14, x + 3, y - 5), fill=rgb('#d8e0e0') + (255,), outline=rgb('#4a3a3a') + (255,))
    a.g.rectangle((x - 3, y - 18, x + 3, y - 14), fill=rgb('#9a6a3c') + (255,))
    a.g.line((x - 5, y - 1, x - 5, y + 5), fill=rgb('#ffc8c0') + (255,), width=2)
    for x, c, h in P:
        for o, cc in ((0, '#d8b878'), (1, '#8a6a3c'), (2, '#3a2a18')):
            a.g.rectangle((x - 1 + o - 1, 9 + o - 1, x + 137 - o, 200 - o + 1), outline=rgb(cc) + (255,))


@scene
def hit(a):
    a.bricks((0, 0, W, 146), '#5a5450')
    a.floor(146)
    a.fig('h_slash', 172, 192)
    a.fig('foe_hit', 292, 192)
    a.lamp(238, 104, '#ffc070', 260, 1.5)
    a.torch(56, 52, 130, .9)
    a.ambient('#6c74a8', .55)
    a.slash(186, 118, 84, -112, 48, '#ffe0a0', 17)
    for q in range(20):
        t = a.r.random() * 6.28
        r0, r1 = 7, a.r.randint(12, 34)
        a.g.line((264 + math.cos(t) * r0, 112 + math.sin(t) * r0, 264 + math.cos(t) * r1, 112 + math.sin(t) * r1), fill=rgb(a.r.choice(['#fff6d0', '#ffc858', '#ff8a3c'])) + (255,))
    a.g.ellipse((258, 106, 270, 118), fill=rgb('#ffffff') + (255,))
    a.halo(386, 74, 82, '#ff9a4a', .7)
    a.d20(386, 74, 42, '18', k=3)


@scene
def hall_dash(a):
    a.bricks((0, 0, W, 148), '#6a5e52')
    a.floor(148)
    # 나가는 문
    a.d.rectangle((392, 46, 452, 160), fill='#e8d8a8')
    a.d.pieslice((392, 20, 452, 76), 180, 360, fill='#e8d8a8')
    a.g.rectangle((396, 48, 448, 160), fill=rgb('#fff4d0') + (255,))
    a.g.pieslice((396, 24, 448, 76), 180, 360, fill=rgb('#fff4d0') + (255,))
    a.halo(422, 100, 120, '#ffd890', .6)
    a.lamp(420, 110, '#ffd890', 330, 1.5)
    a.ambient('#7a6c90', .5)
    for x in (120, 200, 280):
        a.tile_mark(x, 186, 62, '#e83a28', .5)
    for x, y, r in ((106, 62, 21), (150, 108, 13), (206, 40, 26), (276, 74, 15), (60, 126, 17), (244, 14, 13), (166, 18, 12), (330, 26, 11)):
        for k in range(3):
            a.d.line((x - r * 0.5 + k * r * 0.5, y - r - 6 - k * 5, x - r * 0.5 + k * r * 0.5, y - r - 24 - k * 7), fill='#a89a84')
        a.rock(x, y, r, '#8a7c68', x)
    a.rock(50, 188, 20, '#7c705e', 3)
    a.rock(82, 196, 13, '#8a7c68', 4)
    a.fig('h_run', 318, 184)
    a.speck((0, 0, 380, 200), ['#a89a84', '#6a5e50'], 240, 1)
    a.dust((0, 120, 330, 205), 90, '#c8b494')


@scene
def leave_reach(a):
    a.bricks((0, 0, W, 146), '#5c5652')
    a.floor(146)
    a.fig('foe_swing', 162, 190)
    a.fig('h_run', 330, 192)
    a.torch(76, 54, 170, 1.2)
    a.lamp(256, 120, '#ff7a4a', 170, 1.0)
    a.ambient('#6c78a8', .62)
    a.slash(192, 122, 92, -78, 50, '#ff9a6a', 18)
    for k in range(8):
        y = 92 + k * 12
        a.g.line((290 + (k * 7) % 9, y, 306 + (k * 11) % 12, y), fill=rgb('#a8c8c0') + (255,))


@scene
def save(a):
    a.bricks((0, 0, W, 148), '#625a54')
    a.floor(148)
    a.fig('h_low', 186, 192)
    a.lamp(250, 60, '#ffc890', 260, 1.2)
    a.ambient('#7078a8', .62)
    a.shade(292, 190, 46)
    a.rock(288, 104, 48, '#9a8a72', 8)
    a.rock(236, 40, 16, '#8a7c68', 2)
    a.rock(352, 60, 20, '#8a7c68', 5)
    a.rock(396, 136, 13, '#8a7c68', 6)
    a.rock(110, 46, 12, '#8a7c68', 9)
    for x, y, L in ((262, 50, 40), (288, 44, 44), (314, 50, 38), (236, 16, 14), (352, 34, 28), (396, 118, 24), (110, 28, 20)):
        a.g.line((x, y, x, y - L), fill=rgb('#d8c8a8') + (255,))
    a.speck((0, 0, W, 190), ['#a89a84', '#4a4038'], 200, 1)
    for i in range(40):  # 피하는 발밑의 먼지
        x, y = 172 - a.r.random() ** 1.6 * 70, 193 - a.r.random() ** 2 * 14
        r = a.r.choice([1, 1, 2, 3])
        a.g.ellipse((x - r, y - r * .7, x + r, y + r * .7), fill=rgb(a.r.choice(['#b8a88c', '#8c7e68', '#d8c8a8'])) + (a.r.choice([110, 170]),))
    a.halo(82, 104, 66, '#58a0e8', .6)
    a.d20(82, 104, 34, '15', col='#3468b0', hi='#c8e4ff')


@scene
def down(a):
    a.bricks((0, 0, W, 146), '#565660')
    a.floor(146, '#50505c')
    a.shade(214, 184, 74)
    a.fig('h_down', 218, 190, shadow=False)
    a.fig('tis_help', 330, 190)
    a.lamp(330, 128, '#ffb868', 150, 1.1)
    a.shaft([(170, 0), (250, 0), (290, 200), (130, 200)], '#90b0f0', .85, 9)
    a.ambient('#6070a8', .55)
    a.halo(210, 78, 66, '#7098e8', .55)
    a.d20(210, 78, 30, '12', col='#48506e', hi='#d0dcff')
    for i in range(3):  # 버틴 만큼 켜진 불, 꺼져 가는 불
        for s, c in ((-1, '#9ad0ff'), (1, '#b84038')):
            x, y = 210 + s * (50 + i * 17), 78 + i * 5
            on = i < (2 if s < 0 else 1)
            a.g.ellipse((x - 5, y - 5, x + 5, y + 5), fill=rgb(c if on else '#26242e') + (255,), outline=rgb('#c8c4d8' if on else '#6a6678') + (255,))
            if on:
                a.g.point((x - 2, y - 2), fill=rgb('#ffffff') + (255,))
    a.dust((150, 10, 270, 180), 50, '#c0d4ff')
    x, y = 303, 128
    a.g.ellipse((x - 5, y - 3, x + 5, y + 7), fill=rgb('#d03840') + (255,), outline=rgb('#3a1014') + (255,))
    a.g.rectangle((x - 2, y - 8, x + 2, y - 3), fill=rgb('#e8e0d0') + (255,))
    a.halo(x, y, 24, '#ff8068', .5)


@scene
def rest(a):
    a.bricks((0, 0, W, 146), '#665c50')
    a.floor(146)
    a.beam((40, 0, 52, 158), vert=True)
    a.beam((420, 0, 432, 158), vert=True)
    a.beam((0, 14, W, 26))
    a.barrel(92, 170, 16, 42)
    a.crate(376, 172, 40, 32)
    a.d.rectangle((384, 122, 406, 140), fill='#d8ccb0')  # 감아 둔 붕대
    a.d.ellipse((380, 122, 388, 140), fill='#b8a888')
    for y in (127, 132):
        a.d.line((388, y, 406, y), fill='#a89878')
    a.sack(330, 168, 13)
    a.crate(168, 190, 34, 18)
    a.fig('h_sit', 178, 192)
    campfire(a, 262, 184, 34, 260, 1.7)
    # 데운 솥
    a.d.line((222, 190, 262, 108), fill='#4a3c34', width=2)
    a.d.line((302, 190, 262, 108), fill='#4a3c34', width=2)
    a.d.line((262, 108, 262, 126), fill='#8a8078')
    a.d.chord((246, 114, 278, 144), 0, 180, fill='#3a3634')
    a.d.line((246, 129, 278, 129), fill='#8a8078')
    for i in range(24):
        t = i / 24
        a.g.point((262 + 7 * math.sin(t * 9) + a.r.randint(-1, 1), 124 - t * 66), fill=rgb('#d8d0c8') + (int(200 * (1 - t)) + 30,))
    a.ambient('#6470a4', .5)


@scene
def long_rest(a):
    a.sky(['#0c1026', '#141a3a', '#1e2850', '#2e3a66', '#48507c'], 0, 160)
    stars(a, 190, 120)
    moon(a, 386, 48, 20)
    a.hills(134, 13, '#28304e', 12, 1.4, '#55608c')
    for i in range(24):
        pine(a, a.r.randint(0, W), 158 + a.r.randint(-2, 6), a.r.randint(30, 74), a.r.choice(['#1a2436', '#202c40', '#18202e']))
    a.hills(160, 3, '#3a4436', 5, 2, '#5c6c50')
    a.speck((0, 168, W, 209), ['#48543c', '#2c3628', '#566448'], 700, 3)
    # 천막
    a.d.polygon([(300, 184), (352, 104), (410, 184)], fill='#8a6a44')
    a.d.polygon([(352, 104), (410, 184), (442, 172), (384, 98)], fill='#6a5036')
    a.d.polygon([(330, 184), (352, 116), (368, 184)], fill='#2a1e18')
    a.d.polygon([(330, 184), (352, 116), (341, 184)], fill='#a8845a')
    for t in (0.3, 0.55, 0.8):
        a.d.line((352 - 52 * t, 104 + 80 * t, 352 - 22 * t, 104 + 80 * t), fill='#6e5232')
    a.d.line((352, 104, 384, 98), fill='#c8a474')
    a.d.line((352, 96, 352, 106), fill='#4a3424', width=2)
    a.d.line((352, 104, 300, 184), fill='#c8a474')
    a.shade(122, 186, 74)
    a.fig('h_down', 128, 192, shadow=False)
    # 덮은 담요
    a.d.polygon([(100, 162), (150, 160), (188, 164), (194, 180), (184, 186), (96, 188), (94, 174)], fill='#8a4038')
    for i in range(5):
        a.d.line((108 + i * 17, 162, 104 + i * 18, 186), fill='#6a2c28')
    a.d.line((100, 162, 150, 160, 188, 164), fill='#d08068')
    a.fig('tis_sit', 268, 188)
    campfire(a, 222, 184, 26, 190, 1.6)
    a.ambient('#8090c8', .75)


@scene
def allies(a):
    a.bricks((0, 0, W, 146), '#645a50')
    a.floor(146)
    a.fig('skel', 420, 176)
    a.fig('foe2_idle', 380, 186)
    a.fig('foe_wind', 330, 192)
    a.fig('sage', 74, 180)
    a.fig('smith', 144, 188)
    a.fig('h_wind', 212, 192)
    a.torch(272, 44, 230, 1.5)
    a.lamp(400, 150, '#ff7048', 150, .5)
    a.lamp(130, 150, '#ffd090', 190, .55, rim=False)
    a.ambient('#8088b4', .78)
    x, y = 88, 68
    a.halo(x, y, 44, '#70b0ff', .75)
    for r, c in ((8, '#4a88e0'), (6, '#90c8ff'), (3, '#ffffff')):
        a.g.ellipse((x - r, y - r, x + r, y + r), fill=rgb(c) + (255,))
    a.lamp(x, y, '#70a8ff', 110, .9)


@scene
def height(a):
    a.sky(['#1c1a30', '#38284a', '#6a3a50', '#a85a48'], 0, 170)
    a.hills(128, 10, '#4a3448', 8, 1.5, '#8a5458')
    a.floor(160, '#544a42')
    a.bricks((0, 142, 176, 210), '#7c7060', 15, 30)
    a.d.rectangle((0, 136, 184, 144), fill='#9a8c76')
    a.d.line((0, 136, 184, 136), fill='#d8c8a4')
    a.d.line((0, 144, 184, 144), fill='#3a3028')
    for x in (0, 38, 76):
        a.bricks((x, 114, x + 24, 136), '#8a7e6a', 11, 16)
    a.fig('bow', 138, 137)
    # 불화살이 그리는 선
    pts = [(186 + 146 * t, 72 + 70 * t * t + 8 * t) for t in [i / 40 for i in range(41)]]
    for i, (x, y) in enumerate(pts):
        if i % 3:
            a.g.rectangle((x, y, x + 1, y + 1), fill=rgb(mix('#a8482c', '#fff0b0', i / 40)) + (255,))
    x, y = pts[26]
    a.flame(x + 4, y + 6, 14)
    # 기름 웅덩이와 통
    a.g.ellipse((288, 182, 446, 202), fill=rgb('#1c1614') + (255,))
    a.g.arc((292, 183, 442, 200), 190, 300, fill=rgb('#8a7aa0') + (255,))
    a.g.arc((310, 186, 420, 197), 20, 120, fill=rgb('#5a7a88') + (255,))
    a.barrel(424, 184, 18, 48, '#7a3c28')
    for x, h in ((302, 26), (318, 40), (336, 32), (350, 20)):
        a.flame(x, 196, h)
    a.lamp(326, 180, '#ff8a3c', 220, 1.6)
    a.sparks(326, 160, 26, 60)
    a.fig('arch_foe', 382, 190)
    a.ambient('#a890b0', .66)


@scene
def push(a):
    a.sky(['#2c2850', '#5a3a66', '#a05068', '#e08058', '#ffc078'], 0, 210)
    a.hills(168, 14, '#6a4460', 14, 1.6, '#b06a68')
    a.hills(192, 8, '#40304a', 3, 2, '#7a4c5c')
    a.bricks((0, 142, 262, 210), '#7c6e60', 15, 30)
    a.d.polygon([(0, 132), (268, 132), (262, 144), (0, 144)], fill='#9a8a74')
    a.d.line((0, 132, 268, 132), fill='#f0d0a0')
    a.d.line((0, 144, 262, 144), fill='#3a2c28')
    a.rock(256, 150, 7, '#8a7a68', 1)
    a.rock(284, 164, 5, '#8a7a68', 2)
    a.rock(276, 182, 4, '#8a7a68', 3)
    a.fig('h_shove', 196, 133)
    im = Image.open(a.figs + '/foe_fall.png').convert('RGBA')
    im = im.crop(im.getbbox()).rotate(-38, Image.NEAREST, expand=True)
    im.save(a.figs + '/_fall.png')
    a.fig('_fall', 330, 148, shadow=False)
    for k in range(6):
        a.g.line((250 + k * 7, 64 + k * 15, 270 + k * 7, 66 + k * 15), fill=rgb('#ffe8c0') + (255,))
    a.lamp(420, 120, '#ffb878', 330, .8)
    a.ambient('#b8a0b0', .72)
    for i in range(3):  # 먼 새
        x, y = 380 + i * 22, 40 + (i % 2) * 9
        a.g.line((x - 4, y - 2, x, y), fill=rgb('#2c2036') + (255,))
        a.g.line((x, y, x + 4, y - 2), fill=rgb('#2c2036') + (255,))


@scene
def choice(a):
    a.sky(['#20284c', '#3a4470', '#6c6488', '#c88c78', '#f0c088'], 0, 130)
    a.hills(112, 8, '#4c5070', 21, 1.4, '#8a8498')
    a.hills(128, 5, '#4a5238', 5, 1.8, '#8a9460')
    a.speck((0, 136, W, 209), ['#58623e', '#3a4430', '#6c7848', '#2e3828'], 1500, 4)
    # 두 갈래 길
    def path(x0, x1, c):
        for y in range(128, 210):
            t = (y - 128) / 82
            cx = x1 + (240 - x1) * t ** 0.75
            w = 4 + 46 * t ** 1.3
            for x in range(int(cx - w), int(cx + w)):
                if 0 <= x < W:
                    r = a.r.random()
                    a.im.putpixel((x, y), rgb(mix(c, '#000000', 0.22 if r < 0.1 else 0.0 if r < 0.85 else -0.12)))
            a.d.point((cx - w, y), fill='#3e3626')
            a.d.point((cx + w, y), fill='#3e3626')
    path(0, 84, '#8a7654')
    path(0, 398, '#8a7654')
    # 왼쪽 = 불 켜진 집, 오른쪽 = 어두운 숲
    a.d.rectangle((56, 98, 96, 128), fill='#7a6448')
    a.d.polygon([(50, 100), (76, 78), (102, 100)], fill='#6a3c2c')
    a.d.line((50, 100, 76, 78), fill='#b87858')
    for x in (62, 80):
        a.g.rectangle((x, 106, x + 7, 114), fill=rgb('#ffd880') + (255,))
    a.lamp(76, 112, '#ffc070', 130, 1.0)
    for i in range(20):
        pine(a, 330 + i * 8 + a.r.randint(-4, 4), 134 + a.r.randint(-4, 8), a.r.randint(44, 86), a.r.choice(['#26343a', '#1e2a32', '#2c3c3e']))
    a.dark((330, 60, 480, 200), .35, 26)
    # 길잡이 말뚝
    a.beam((304, 84, 311, 172), '#6a4c34', True)
    for y, s in ((92, -1), (110, 1)):
        q = [(308 - s * 18, y), (308 + s * 30, y), (308 + s * 40, y + 7), (308 + s * 30, y + 14), (308 - s * 18, y + 14)]
        a.poly(q, '#8f6c48', '#e0b888', '#3a2618')
        a.d.line((308 - s * 12, y + 5, 308 + s * 24, y + 5), fill='#5a3e28')
        a.d.line((308 - s * 8, y + 9, 308 + s * 18, y + 9), fill='#5a3e28')
    a.fig('h_back', 232, 196)
    a.ambient('#c0b4c8', .8)


@scene
def favor(a):
    a.sky(['#10142e', '#1c2248', '#303464', '#5a4a78'], 0, 160)
    stars(a, 200, 130)
    moon(a, 240, 50, 27)
    a.hills(150, 10, '#262c48', 9, 1.3, '#4c5480')
    a.hills(172, 4, '#333a34', 2, 2, '#66745c')
    a.speck((0, 180, W, 209), ['#404a3c', '#28302a', '#4e5a48'], 500, 3)
    a.d.rectangle((158, 170, 324, 184), fill='#5c4230')
    a.beam((158, 170, 324, 184), '#6a4a34')
    a.d.ellipse((318, 169, 332, 185), fill='#a07c54', outline='#3c281c')
    a.d.ellipse((322, 173, 328, 181), outline='#6a4c34')
    a.fig('h_sit2', 196, 190, shadow=False)
    a.fig('smith_sit', 288, 190, shadow=False)
    a.lamp(240, 150, '#ffb878', 190, 1.1)
    a.ambient('#8890cc', .85)
    def heart(x, y, s, c, h):
        for yy in range(-8, 9):
            for xx in range(-9, 10):
                u, v = xx / 7.5, -yy / 7.0 + 0.15
                if (u * u + v * v - 1) ** 3 - u * u * v ** 3 <= 0:
                    a.g.rectangle((x + xx * s, y + yy * s, x + xx * s + s - 1, y + yy * s + s - 1), fill=rgb(h if xx < -1 and yy < 0 else c) + (255,))
    a.halo(243, 128, 34, '#ff8a70', .6)
    heart(243, 128, 1, '#e0483c', '#ff9a80')
    for x, y in ((226, 104), (260, 100), (243, 90)):  # 마음이 오르는 화살표
        a.g.polygon([(x, y - 6), (x - 5, y), (x + 5, y)], fill=rgb('#ffd878') + (255,))
        a.g.rectangle((x - 1, y, x + 1, y + 5), fill=rgb('#d89a3c') + (255,))


@scene
def level(a):
    a.sky(['#1a1838', '#34285a', '#6a3c6a', '#b86458', '#f0a860'], 0, 170)
    a.hills(142, 10, '#4a3450', 6, 1.5, '#9a5c60')
    a.hills(176, 6, '#4a4238', 2, 2.2, '#d8a868')
    a.speck((0, 182, W, 209), ['#5a5044', '#38322c', '#6c5e4c'], 500, 3)
    a.rock(196, 192, 18, '#7a6e5e', 5)
    a.rock(284, 194, 15, '#7a6e5e', 6)
    ang = (np.arctan2(YY - 92, XX - 240) + math.pi) / (2 * math.pi) * 14
    dist = np.sqrt((XX - 240) ** 2 + (YY - 92) ** 2)
    k = (np.abs(ang % 1 - .5) < .2) * np.clip(1 - dist / 250, 0, 1) * .75 + BAYER[YY.astype(int) % 4, XX.astype(int) % 4] * .3
    k = np.where(np.abs(ang % 1 - .5) < .2, np.clip(np.round(k * 5) / 5, 0, .75), 0)[..., None]
    a.im.paste(Image.fromarray((np.asarray(a.im) * (1 - k) + np.array(rgb('#ffe0a0')) * k).astype('uint8')))
    a.shade(240, 191, 26)
    a.fig('h_raise', 240, 192)
    a.lamp(240, 50, '#ffe0a0', 260, 1.1)
    a.ambient('#a894b8', .7)
    a.sparks(240, 110, 70, 100, ('#fff0b0', '#ffd060', '#ffffff'))
    for i, (x, y) in enumerate(((92, 104), (388, 104))):  # 오르는 깃
        for k in range(3):
            yy = y + k * 15
            a.g.line((x - 12, yy + 9, x, yy), fill=rgb(('#fff0b8', '#e8b450', '#a8703a')[k]) + (255,), width=4)
            a.g.line((x, yy, x + 12, yy + 9), fill=rgb(('#fff0b8', '#e8b450', '#a8703a')[k]) + (255,), width=4)


@scene
def journal(a):
    a.d.rectangle((0, 0, W, H), fill='#5a3c28')
    for y in range(0, H, 34):  # 널 책상
        c = mix('#6a4830', '#000000', a.r.random() * .2)
        a.beam((0, y, W, y + 33), c)
    # 지도
    m = [(24, 58), (190, 22), (226, 168), (54, 198)]
    a.poly([(x + 4, y + 5) for x, y in m], '#2c1c14', '#2c1c14', '#2c1c14')
    a.poly(m, '#c8a870', '#f0d8a4', '#7a5c38')
    def on(u, v):
        return (m[0][0] * (1 - u) * (1 - v) + m[1][0] * u * (1 - v) + m[2][0] * u * v + m[3][0] * (1 - u) * v,
                m[0][1] * (1 - u) * (1 - v) + m[1][1] * u * (1 - v) + m[2][1] * u * v + m[3][1] * (1 - u) * v)
    for i in range(3):
        a.d.line([on(t / 20, .2 + i * .02 + .07 * math.sin(t * .5)) for t in range(0, 21)], fill=('#a88f60', '#7a9698', '#5c7a80')[i], width=2)
    for u, v in ((.18, .5), (.28, .46), (.24, .58), (.36, .52), (.7, .72), (.78, .66), (.62, .66)):
        x, y = on(u, v)
        a.d.polygon([(x, y - 9), (x - 6, y + 3), (x + 6, y + 3)], fill='#a08050', outline='#5c4026')
        a.d.line((x, y - 9, x + 2, y + 2), fill='#5c4026')
    way = [on(u, v) for u, v in ((.12, .84), (.26, .74), (.42, .78), (.5, .62), (.6, .48), (.76, .42), (.86, .34))]
    for p, q in zip(way, way[1:]):
        for i in range(0, 10, 3):
            t = i / 10
            x, y = p[0] + (q[0] - p[0]) * t, p[1] + (q[1] - p[1]) * t
            a.d.rectangle((x, y, x + 2, y + 1), fill='#9a2c24')
    x, y = way[-1]
    a.d.line((x - 5, y - 5, x + 5, y + 5), fill='#b02820', width=3)
    a.d.line((x + 5, y - 5, x - 5, y + 5), fill='#b02820', width=3)
    # 펼친 일지
    a.d.polygon([(226, 60), (446, 60), (456, 192), (218, 192)], fill='#1e120e')
    a.poly([(226, 54), (446, 54), (456, 186), (218, 186)], '#6a2c24', '#b86048', '#2a100c')
    a.poly([(234, 56), (337, 60), (337, 180), (228, 178)], '#e8d8b0', '#fff4d4', '#a88e62')
    a.poly([(339, 60), (440, 56), (447, 178), (339, 180)], '#dcc89c', '#fff0cc', '#9a8058')
    for i in range(8):
        c = mix('#e8d8b0', '#7a5c38', .55 * (1 - i / 8))
        a.d.line((336 - i, 61, 336 - i, 179), fill=c)
        a.d.line((340 + i, 61, 340 + i, 179), fill=c)
    for i in range(10):
        y = 74 + i * 10
        if i == 0:
            a.d.line((256, y, 312, y), fill='#8a2c24', width=2)
            continue
        x = 242
        while x < 322 - (i % 3) * 14:
            L = a.r.randint(4, 14)
            a.d.line((x, y, x + L, y), fill='#6a5238')
            a.d.point((x + a.r.randint(0, L), y - 1), fill='#6a5238')
            x += L + 4
    a.d.ellipse((364, 74, 420, 130), outline='#7a5c3c')  # 나침반 그림
    a.d.ellipse((368, 78, 416, 126), outline='#a88a5c')
    for i in range(8):
        t = i / 8 * 6.283
        L = 24 if i % 2 == 0 else 13
        a.d.polygon([(392 + math.sin(t) * L, 102 - math.cos(t) * L), (392 + math.cos(t) * 4, 102 + math.sin(t) * 4), (392 - math.cos(t) * 4, 102 - math.sin(t) * 4)], fill='#9a3428' if i == 0 else '#7a5c3c')
    for i in range(4):
        a.d.line((356, 142 + i * 9, 428 - i * 9, 142 + i * 9), fill='#7a6244')
    a.d.polygon([(330, 178), (344, 178), (344, 204), (337, 197), (330, 204)], fill='#b03428')
    # 깃펜과 촛불
    a.d.polygon([(382, 190), (398, 168), (404, 148), (420, 128), (440, 118), (434, 138), (424, 154), (408, 168), (386, 192)], fill='#c8d8ec', outline='#6a7c98')
    a.d.line((382, 191, 436, 121), fill='#f4f8ff')
    for x, y in ((410, 146), (420, 136), (416, 158), (426, 146)):
        a.d.line((x, y, x + 5, y - 2), fill='#8094b0')
    a.d.line((380, 194, 388, 183), fill='#2c2420', width=2)
    a.d.ellipse((184, 172, 234, 196), fill='#8a6a3c', outline='#3a2614')
    a.d.arc((186, 173, 232, 193), 180, 300, fill='#f0c878')
    a.d.rectangle((201, 142, 217, 182), fill='#e8dcc0')
    a.d.rectangle((212, 142, 217, 182), fill='#b8a480')
    a.d.ellipse((201, 178, 217, 185), fill='#c8b890')
    a.d.ellipse((201, 139, 217, 146), fill='#fff0cc')
    a.flame(209, 141, 22, 6)
    a.halo(209, 130, 60, '#ffb850', .5)
    a.lamp(209, 128, '#ffc070', 330, 1.35)
    a.ambient('#9088a8', .5)


def main():
    arg = dict(x[2:].split('=', 1) for x in sys.argv[1:] if '=' in x)
    if 'spec' in arg:
        os.makedirs(os.path.dirname(os.path.abspath(arg['spec'])), exist_ok=True)
        json.dump(FIGS, open(arg['spec'], 'w'))
        return print('인물 %d' % len(FIGS))
    out = arg.get('out', ROOT + '/assets/ui/tutor')
    os.makedirs(out, exist_ok=True)
    Art.figs = arg['figs']
    only = arg.get('only', '').split(',') if arg.get('only') else list(SCENES)
    for i, (name, fn) in enumerate(SCENES.items()):
        if name in only:
            a = Art(seed=101 + i)
            fn(a)
            a.done().save('%s/%s.png' % (out, name), optimize=True)
    print('그림 %d → %s' % (len(only), out))


if __name__ == '__main__':
    main()

"""유적 실험실 맵(ruin_map.gd — 가라앉은 성소 협곡)을 게임 맵 data/maps/sunken_ruin.json으로(유적 지형 시범 맵, 2026-12-19).

python3 tools/style_lab/ruin/gen_game_map.py
높이·재질 짝마다 글자 하나(legend), 절벽 종류 art.ruin_cliff, 계단 art.ruin_stairs + 오르기 지점(flags climb).
물 칸(w)은 얕은 물 표면. 소품·건축(아치·다리·제단)은 3단계에서 — 지금은 지형만.
"""
import json
import os
import re

ROOT = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(ROOT, "..", "..", ".."))
src = open(os.path.join(ROOT, "ruin_map.gd"), encoding="utf-8").read()


def block(name):
    m = re.search(r"const %s := \[(.*?)\]" % name, src, re.S)
    return re.findall(r'"([^"]*)"', m.group(1))


HEIGHT = block("HEIGHT")
MAT = block("MAT")
CLIFF = block("CLIFF")
STAIRS = [(int(x), int(y), d) for x, y, d in re.findall(r'Vector2i\((\d+), (\d+)\): "(.)"', src)]
W, H = len(HEIGHT[0]), len(HEIGHT)

RULE_MAT = {"g": "grass", "G": "grass", "d": "earth", "w": "earth", "c": "stone", "s": "stone", "m": "grass", "r": "stone"}
KIT = {"g": "ground_grass", "G": "ground_hardpan", "d": "floor_dirt", "w": "ground_mud", "c": "floor_cobble", "s": "floor_flag", "m": "floor_wet", "r": "ground_rock"}
GLYPHS = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!$%&*+-=?@^_:;<>/|()[]{}"

# 높은 아치 돌다리(실험실 _bridge): 규칙상 다리 칸은 판 높이 DECK 마른 판석, 그림은 원래 땅(art.ruin_under) + 밑 물
BRIDGE = {"z": 11.5, "x0": 7.6, "x1": 25.4, "deck": 4, "piers": [10.6, 14.2, 17.8, 21.4], "ivy": [12.4, 19.6]}
TOP_KEY = {"g": "grass", "G": "grass_dry", "d": "dirt", "c": "cobble", "s": "flag", "m": "moss", "r": "rock_top", "w": "sand"}
BROW = int(BRIDGE["z"])
bridge_cells = [(x, BROW) for x in range(8, 26) if "0123456789abc".index(HEIGHT[BROW][x]) < BRIDGE["deck"]]
under = {"%d,%d" % c: ["0123456789abc".index(HEIGHT[c[1]][c[0]]), TOP_KEY[MAT[c[1]][c[0]]]] for c in bridge_cells}
under_water = [[x, y] for x, y in bridge_cells if MAT[y][x] == "w"]

legend, floors, rows, combo = {}, {}, [], {}
for y in range(H):
    row = ""
    for x in range(W):
        h = "0123456789abc".index(HEIGHT[y][x])
        m = MAT[y][x]
        if (x, y) in bridge_cells:
            h, m = BRIDGE["deck"], "s"
        key = (h, m)
        if key not in combo:
            g = GLYPHS[len(combo)]
            combo[key] = g
            e = {"material": RULE_MAT[m]}
            if h:
                e["height"] = h
            if m == "w":
                e["surface"] = "water"
            legend[g] = e
            floors[g] = KIT[m]
        row += combo[key]
    rows.append(row)

flags = [{"cell": [x, y], "flags": ["climb"]} for x, y, _ in STAIRS]

# ── 건축 소품(실험실 ruin_props.py 좌표 그대로 — 1칸 = 1유닛) ──
build = []
Y0, ZF = 8.0, 3.3
for w0, w1 in [[10.2, 12.1], [12.1, 14.0], [18.0, 19.9], [19.9, 21.8]]:
    x0, x1 = w0 + 0.22, w1 - 0.22
    build.append({"kind": "recess", "x0": x0, "x1": x1, "y0": Y0, "spring": 9.5, "z": ZF - 0.22})
    build.append({"kind": "arch", "cx": (x0 + x1) / 2, "spring": 9.5, "z": ZF, "r": (x1 - x0) / 2, "depth": 0.24})
for x in [10.2, 12.1, 14.0, 18.0, 19.9, 21.8]:
    build.append({"kind": "column", "x": x, "y": Y0, "z": ZF, "h": 9.5 - Y0 + 0.02, "r": 0.2})
build += [
    {"kind": "recess", "x0": 14.22, "x1": 17.78, "y0": Y0, "spring": 9.3, "z": ZF - 0.22},
    {"kind": "arch", "cx": 16.0, "spring": 9.3, "z": ZF, "r": 1.78, "depth": 0.28, "segs": 13},
    {"kind": "frieze", "x0": 10.0, "x1": 22.0, "y": 11.42, "z": ZF},
    {"kind": "statue", "x": 11.15, "y": Y0, "z": ZF - 0.05, "s": 0.85},
    {"kind": "statue", "x": 20.85, "y": Y0, "z": ZF - 0.05, "s": 0.85},
    {"kind": "rubble", "x": 13.0, "y": Y0, "z": 4.0, "n": 4, "spread": 0.4},
    {"kind": "falls", "x0": 14.6, "x1": 15.7, "top": 9.4, "bot": 7.05, "z": 3.25, "out": 0.35},
    {"kind": "falls", "x0": 16.0, "x1": 17.4, "top": 9.4, "bot": 7.05, "z": 3.25, "out": 0.4},
    {"kind": "falls", "x0": 14.2, "x1": 15.2, "top": 7.05, "bot": 0.05, "z": 7.0, "out": 0.55},
    {"kind": "falls", "x0": 15.45, "x1": 16.55, "top": 7.05, "bot": 0.05, "z": 7.0, "out": 0.7},
    {"kind": "falls", "x0": 16.85, "x1": 17.8, "top": 7.05, "bot": 0.05, "z": 7.0, "out": 0.5},
    dict(BRIDGE, kind="bridge", water=under_water),
    {"kind": "altar", "x": 17.0, "y": 1.0, "z": 15.6},
    {"kind": "statue", "x": 15.25, "y": 1.0, "z": 14.3},
    {"kind": "statue", "x": 18.75, "y": 1.0, "z": 14.3},
]
for x, z in [(17.5, 19.5), (16.5, 20.5), (17.5, 21.5)]:
    build.append({"kind": "stepping", "x": x, "y": 1.0, "z": z})
STELES = [(7.6, 4.6, 1.0, 0.0), (24.4, 4.6, 1.0, 0.06), (4.5, 9.4, 0.6, -0.1), (26.5, 8.6, 0.6, 0.0), (3.6, 19.6, 0.7, 0.08), (28.4, 20.4, 0.75, 0.0), (11.4, 21.5, 0.55, -0.15)]
for x, z, sc, tilt in STELES:
    build.append({"kind": "stele", "x": x, "z": z, "s": sc, "tilt": tilt})
TOWERS = [(3.6, 1.2, 3.6), (28.4, 1.4, 2.8)]
for x, z, hh in TOWERS:
    build.append({"kind": "tower", "x": x, "y": 12.0, "z": z, "h": hh})
BROKEN = [(10.6, 8.6, 2.2, 0.22), (21.4, 8.6, 1.5, 0.22), (9.4, 18.4, 1.2, 0.2)]
for x, z, hh, r in BROKEN:
    build.append({"kind": "column", "x": x, "z": z, "h": hh, "r": r, "broken": True})
for x, z, rot in [(9.9, 17.4, 0.3), (22.6, 17.9, -0.2), (4.4, 12.4, 0.4)]:
    build.append({"kind": "fallen", "x": x, "z": z, "rot": rot})
for x, z, ln, rot in [(3.2, 12.2, 2.4, 0.0), (27.0, 15.0, 2.0, 0.3), (5.4, 21.3, 2.8, 0.0), (25.2, 21.6, 3.0, 0.0)]:
    build.append({"kind": "wall_low", "x": x, "z": z, "len": ln, "rot": rot})
TREES = [(6.6, 1.4, 1.2, "leaves_red"), (9.0, 0.8, 0.9, "leaves_red"), (24.0, 1.6, 1.25, "leaves_red"), (1.2, 7.0, 1.0, "leaves_red"),
         (30.6, 10.0, 1.1, "leaves_red"), (3.0, 5.4, 1.0, "leaves_green"), (28.6, 4.8, 1.05, "leaves_green"), (1.4, 13.5, 0.9, "leaves_green"),
         (29.8, 17.6, 1.0, "leaves_red"), (2.0, 21.4, 1.2, "leaves_green"), (30.0, 22.4, 1.0, "leaves_red"), (20.6, 0.8, 0.85, "leaves_green")]
for x, z, sc, leaf in TREES:
    build.append({"kind": "tree", "x": x, "z": z, "s": sc, "leaf": leaf})
build.append({"kind": "flora", "seed": 99, "fern": 0.12, "bush": 0.08, "low": 1, "skip": [[7, 10, 25, 12]]})

# 막는 것(그림과 규칙을 맞춘다): 회랑 기둥·석상·비석·탑·부서진 기둥·나무·제단 가운데 — 다리 칸·계단은 막지 않는다
block = set()
for x in [10.2, 12.1, 14.0, 18.0, 19.9, 21.8]:
    block.add((int(x), int(ZF)))
for x, z in [(11.15, ZF), (20.85, ZF), (15.25, 14.3), (18.75, 14.3), (17.0, 15.6)]:
    block.add((int(x), int(z)))
for x, z, *_ in STELES + BROKEN + TREES:
    block.add((int(x), int(z)))
for x, z, _ in TOWERS:
    for dx in (-1, 0, 1):
        block.add((int(x) + dx, int(z)))
stairs_xy = {(x, y) for x, y, _ in STAIRS}
for c in sorted(block):
    if 0 <= c[0] < W and 0 <= c[1] < H and c not in bridge_cells and c not in stairs_xy:
        flags.append({"cell": [c[0], c[1]], "flags": ["impassable"]})
party = [[14, 22], [15, 22], [16, 22], [17, 22]]
spawns = [{"id": pid, "cell": c} for pid, c in zip(["fighter", "rogue", "cleric", "wizard"], party)]
spawns += [
    {"id": "isle_goblin", "cell": [16, 15], "monster": "goblin_warrior", "facing": [0, 1], "faction": "ruin_goblins"},
    {"id": "terrace_goblin", "cell": [9, 11], "monster": "goblin_warrior", "facing": [1, 1], "faction": "ruin_goblins"},
    {"id": "gallery_goblin", "cell": [20, 8], "monster": "goblin_warrior", "facing": [0, 1], "faction": "ruin_goblins"},
]
data = {
    "schema": "map_v1",
    "id": "sunken_ruin",
    "name": {"ko": "가라앉은 성소 협곡", "en": "Sunken Sanctum Gorge"},
    "note_ko": "유적 지형 시범 맵(2026-12-19 — art.terrain ruin, 유적 실험실 견본 6). tools/style_lab/ruin/gen_game_map.py가 ruin_map.gd에서 만든다 — 손으로 고치지 말고 생성기를 고친다. 고리 단(물가 2·4·6·8)·뒤 바위벽 12·북쪽 회랑 단 8·가운데 섬·남쪽 협곡 출구, 계단 10곳(오르기 지점).",
    "legend": legend,
    "rows": rows,
    "light": "bright",
    "light_sources": [{"id": "brazier_w", "cell": [12, 4], "bright": 2, "dim": 4}, {"id": "brazier_e", "cell": [19, 4], "bright": 2, "dim": 4},
                      {"id": "altar_flame", "cell": [17, 15], "bright": 1, "dim": 3}],
    "flags": flags,
    "zones": [{"id": "gorge", "rect": [0, 0, W, H]}],
    "area_level": 1,
    "spawns": spawns,
    "source": "original",
    "art": {
        "terrain": "ruin",
        "surround": False,
        "wall": "cave",
        "floors": floors,
        "ruin_floor": {"ground_mud": "sand"},
        "water": {"col": "#4fb3a6", "deep": "#0c4a52", "k": 0.85, "lift": 1.1},
        "ruin_cliff": CLIFF,
        "ruin_stairs": [[x, y, d] for x, y, d in STAIRS],
        "ruin_under": under,
        "ruin_build": build,
        "props": [{"id": "brazier", "v": "lit", "at": [12, 4]}, {"id": "brazier", "v": "lit", "at": [19, 4]}],
    },
}
out = os.path.join(REPO, "data", "maps", "sunken_ruin.json")
with open(out, "w", encoding="utf-8") as f:
    json.dump(data, f, ensure_ascii=False, indent=1)
    f.write("\n")
print(out, len(combo), "글자")

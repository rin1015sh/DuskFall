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

legend, floors, rows, combo = {}, {}, [], {}
for y in range(H):
    row = ""
    for x in range(W):
        h = "0123456789abc".index(HEIGHT[y][x])
        m = MAT[y][x]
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
    },
}
out = os.path.join(REPO, "data", "maps", "sunken_ruin.json")
with open(out, "w", encoding="utf-8") as f:
    json.dump(data, f, ensure_ascii=False, indent=1)
    f.write("\n")
print(out, len(combo), "글자")

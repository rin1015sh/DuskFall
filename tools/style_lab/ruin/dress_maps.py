"""유적 화풍 4단계(2026-12-19): 기존 맵에 유적 지형(art.terrain ruin)·물 색·3D 건축 소품(art.ruin_build)을 입힌다.

실행:
  godot --headless --path . -s res://tools/map_cells.gd -- --map=<id> --out=<칸 글자.txt>
  python3 tools/style_lab/ruin/dress_maps.py <id> <칸 글자.txt>

- 맵마다 아래 DRESS에 소품 목록을 둔다. 좌표는 칸(1칸 = 1유닛), y가 없으면 그림 땅 높이.
- 막는 소품(기둥·비석·석상·탑·나무)은 칸에 impassable을 단다(그림과 규칙을 맞춘다). 다시 돌리면 이 도구가 단 막힘(art.ruin_block에 적어 둠)을 지우고 다시 단다.
- 자리 점검: 막는 칸은 바닥이고(벽·막힘·물·오르기·물체·그림 소품·생물 자리 아님) 맵 데이터 어디에도 그 칸을 쓰는 것이 없어야 한다.
  어긋나면 고치지 않고 멈춘다.
"""
import json
import os
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
WATER = {"col": "#4fb3a6", "deep": "#0c4a52", "k": 0.85, "lift": 1.1}


def ashbrook():
    b = []
    block = []
    # 감시탑 고원(높이 10) 북쪽: 옛 성소 열주 남은 것 — 기둥 셋·아치 둘·부서진 기둥
    y0, z, top = 10.0, 9.5, 11.6
    cols = [72.3, 74.2, 76.1]
    for x in cols:
        b.append({"kind": "column", "x": x, "y": y0, "z": z, "h": top - y0, "r": 0.2})
        block.append((x, z))
    for x0, x1 in zip(cols, cols[1:]):
        b.append({"kind": "arch", "cx": (x0 + x1) / 2, "spring": top, "z": z, "r": (x1 - x0) / 2 - 0.22, "depth": 0.22})
    b.append({"kind": "column", "x": 78.0, "y": y0, "z": z, "h": 0.9, "r": 0.2, "broken": True})
    block.append((78.0, z))
    b += [{"kind": "rubble", "x": 78.9, "y": y0, "z": 10.4, "n": 5, "spread": 0.5},
          {"kind": "fallen", "x": 75.0, "y": y0, "z": 11.3, "rot": 0.25}]
    # 고원 둘레 비석·쓰러진 기둥·낮은 벽·붉은 나무
    for x, zz, s, tilt in [(71.5, 21.5, 0.8, 0.0), (90.5, 9.5, 0.9, 0.06), (93.5, 23.5, 0.7, -0.1)]:
        b.append({"kind": "stele", "x": x, "z": zz, "s": s, "tilt": tilt})
        block.append((x, zz))
    b.append({"kind": "column", "x": 72.5, "z": 25.5, "h": 1.4, "r": 0.22, "broken": True})
    block.append((72.5, 25.5))
    b += [{"kind": "wall_low", "x": 86.2, "z": 26.6, "len": 3.0, "rot": 0.0},
          {"kind": "fallen", "x": 88.4, "z": 13.6, "rot": -0.3}]
    for x, zz, s, leaf in [(70.5, 13.5, 1.1, "leaves_red"), (95.5, 15.5, 1.0, "leaves_red"), (90.5, 27.5, 0.9, "leaves_green")]:
        b.append({"kind": "tree", "x": x, "z": zz, "s": s, "leaf": leaf})
        block.append((x, zz))

    # 고블린 움푹 땅(높이 2): 무너진 담 둘레
    b += [{"kind": "wall_low", "x": 19.2, "z": 35.6, "len": 3.0, "rot": 0.0},
          {"kind": "wall_low", "x": 40.2, "z": 55.4, "len": 2.5, "rot": 0.0},
          {"kind": "fallen", "x": 27.5, "z": 50.5, "rot": 0.4},
          {"kind": "rubble", "x": 43.5, "z": 39.5, "n": 4, "spread": 0.4}]
    for x, zz, h in [(22.5, 47.5, 1.6), (44.5, 45.5, 1.1)]:
        b.append({"kind": "column", "x": x, "z": zz, "h": h, "r": 0.22, "broken": True})
        block.append((x, zz))

    # 농가 동쪽 언덕(높이 11): 무너진 망루
    b.append({"kind": "tower", "x": 55.5, "z": 96.5, "h": 3.0})
    for dx in (-1, 0, 1):
        for dz in (-1, 0, 1):
            block.append((55.5 + dx, 96.5 + dz))
    # 농가 남동 언덕(높이 10): 비석 둘·붉은 나무
    for x, zz, s, tilt in [(55.5, 113.5, 0.8, 0.05), (59.5, 115.5, 0.7, -0.08)]:
        b.append({"kind": "stele", "x": x, "z": zz, "s": s, "tilt": tilt})
        block.append((x, zz))
    b.append({"kind": "tree", "x": 57.5, "z": 112.5, "s": 1.1, "leaf": "leaves_red"})
    block.append((57.5, 112.5))

    # 다리 남쪽 큰길: 길을 지키는 석상 둘
    for x in (68.5, 75.5):
        b.append({"kind": "statue", "x": x, "z": 85.5, "s": 0.9})
        block.append((x, 85.5))

    return b, block


DRESS = {"ashbrook_vale": ashbrook}
PROP_GAIN = {"ashbrook_vale": 0.72}  # 키트 소품(어두운 돌)과 섞일 때 유적 돌 밝기


def used_cells(o, out):
    """맵 데이터에서 칸을 쓰는 곳(flags 제외) — cell·at·cells."""
    if isinstance(o, dict):
        for k, v in o.items():
            if k == "flags" and isinstance(v, list):
                continue
            if k in ("cell", "at") and isinstance(v, list) and len(v) == 2 and all(isinstance(t, (int, float)) for t in v):
                out.add((int(v[0]), int(v[1])))
            elif k == "cells" and isinstance(v, list):
                for c in v:
                    if isinstance(c, list) and len(c) == 2:
                        out.add((int(c[0]), int(c[1])))
            else:
                used_cells(v, out)
    elif isinstance(o, list):
        for v in o:
            used_cells(v, out)


def main():
    mid, cells_txt = sys.argv[1], sys.argv[2]
    path = os.path.join(ROOT, "data", "maps", mid + ".json")
    m = json.load(open(path, encoding="utf-8"))
    rows = open(cells_txt, encoding="utf-8").read().splitlines()
    build, block = DRESS[mid]()
    old = {tuple(c) for c in m["art"].get("ruin_block", [])}
    m["flags"] = [f for f in m.get("flags", []) if not (tuple(f["cell"]) in old and f["flags"] == ["impassable"])]
    used = set()
    used_cells({k: v for k, v in m.items() if k not in ("art",)}, used)
    bad = []
    cells = sorted({(int(x), int(z)) for x, z in block})
    for c in cells:
        ch = rows[c[1]][c[0]]
        if ch in "#xo~^p@" and c not in old:
            bad.append("%s 칸 글자 %s" % (c, ch))
        elif c in used:
            bad.append("%s 맵 데이터가 쓰는 칸" % (c,))
    if bad:
        print("자리 어긋남:\n  " + "\n  ".join(bad))
        sys.exit(1)
    for c in cells:
        m["flags"].append({"cell": [c[0], c[1]], "flags": ["impassable"]})
    m["art"]["terrain"] = "ruin"
    m["art"]["water"] = WATER
    m["art"]["ruin_build"] = build
    m["art"]["ruin_block"] = [list(c) for c in cells]
    if mid in PROP_GAIN:
        m["art"]["ruin_prop_gain"] = PROP_GAIN[mid]
    open(path, "w", encoding="utf-8").write(json.dumps(m, indent=1, ensure_ascii=False) + "\n")
    print("%s: 소품 %d · 막는 칸 %d" % (mid, len(build), len(cells)))


if __name__ == "__main__":
    main()

"""월드 확장 지역 한 장 짓기(2026-12-24, docs/content_expansion/DESIGN.md) — base.py 위에 얇게 얹은 틀.
 r = Region("drowned_bells", ("종골","Bellhollow"), 84, 84, ...); r.layers += [...]; r.house(...); r.closed(...); r.npc(...); r.foe(...); r.write()
 write()가 하는 일: 막는 소품 칸을 impassable로, 닫힌 집·굴·도면 자리 계산, 소품 이름 검사, pacing.json 한 줄, 맵 JSON 쓰기.
 link_hub(기존 맵, …) = 기존 맵에 이동 칸·도착 자리·길 층을 더한다(다시 돌려도 하나만)."""
import json, re
from base import *
from planlib import kit, check
WIDE = {"cart": 2, "bench": 2, "boat": 2, "bench_long": 2, "long_table": 3, "pew": 2, "wood_fence": 1, "sarcophagus": 2, "tent": 2, "market_stall": 2}
WATER = {"col": "#5f8069", "deep": "#2a4540", "k": 0.8, "lift": 0.7}
J = lambda v: json.dumps(v, ensure_ascii=False)
AUT = [["tree_broadleaf", 3, "autumn"], ["tree_pine", 3, "a"], ["tree_broadleaf", 1, "bare"], ["tree_pine", 1, "b"]]
PINE = [["tree_pine", 4, "a"], ["tree_pine", 2, "b"], ["tree_pine", 1, "dead"]]


def reg(note, pts, h, floor="ground_grass", mat="grass", edge="slope", wob=1.0, **k):
    return {"type": "region", "note_ko": note, "points": pts, "height": h, "wobble": wob, "material": mat, "floor": floor, "edge": edge, **k}
def rect(note, x0, y0, x1, y1, h, floor="floor_flag", mat="stone", edge="none", **k): return reg(note, R(x0, y0, x1, y1), h, floor, mat, edge, 0, **k)
def road(note, pts, w=2.5, floor="floor_dirt", mat="earth", **k): return {"type": "path", "note_ko": note, "points": pts, "width": w, "material": mat, "floor": floor, **k}
def woods(note, pts, props=AUT, d=0.28, gap=3): return {"type": "scatter", "note_ko": note, "points": pts, "props": props, "density": d, "min_gap": gap, "block": True}
def litter(note, props, d=0.06, pts=None, avoid=("floor_dirt", "floor_cobble", "floor_flag", "floor_old", "floorboard")):
    return {"type": "scatter", "note_ko": note, "props": props, "density": d, "min_gap": 1, "block": False, "avoid_floors": list(avoid), **({"points": pts} if pts else {})}
def wallrow(note, pts, mat="stone", **k): return {"type": "wall", "note_ko": note, "points": pts, "material": mat, **k}
def noway(note, pts): return {"type": "flags", "note_ko": note, "points": pts, "flags": ["impassable"]}
def S(rows, name, level=4, wall_h=4.0, floor="floorboard", **k): return {"rows": rows, "level": level, "wall_h": wall_h, "floor": floor, "name": T(*name), "props": k.pop("props", []), **k}


def lever(i, c, verb, links, off="lever.left", on="lever.right", check=None, once=True, blocks=True, **k):
    lv = {"on": False, "verb": T(*verb), "art_off": off, "art_on": on, "links": links, **k}
    if once: lv["once"] = True
    if check: lv["check"] = {"ability": check[0], "skill": check[1], "dc": check[2]}
    return {"id": i, "cell": c, "material": "metal", "hp": 30, "ac": 19, "blocks_movement": blocks, "art": off, "lever": lv}


def look(skin, hair, tunic, style=None, parts=(), a1=None, a2=None, **k):
    d = {"skin": skin, "hair": hair, "tunic": tunic}
    if style: d["hair_style"] = style
    if parts: d["outfit_parts"] = list(parts)
    if a1: d["accent"] = a1
    if a2: d["accent2"] = a2
    d.update(k); return d


class Region:
    def __init__(s, id, name, w, h, seed, level, floor, xp_rate, note, looks=None):
        s.id, s.w, s.h, s.level, s.floor, s.xp = id, w, h, level, floor, xp_rate
        s.town = Town(); s.layers = []; s.pre = []; s.houses = []; s.sol = []; s.flat = []; s.rb = []; s.rblk = []; s.caves = []
        s.extra = {}
        s.d = {"schema": "map_v2", "id": id, "name": T(*name), "note_ko": note, "area_level": level, "size": [w, h], "seed": seed, "light": "bright"}
        for k in ("zones", "spawns", "figures", "waypoints", "transitions", "objects", "examines", "light_sources", "flags", "discoveries", "zone_rewards", "links", "floods", "movers", "secrets", "plates", "traps", "holds", "escapes", "private_zones", "allies", "arenas", "collapses", "flag_effects"): s.d[k] = []
        s.art = {"look": "ink", "terrain": "ruin", "ruin_walls": "rock", "ruin_walls_built": ["stone", "wood"], "wall": "stone", "wall_top": "a", "cliff": "cave", "cliff_rock": "cave", "climb_art": "ladder", "buildings": [], "water": WATER, "ruin_prop_gain": 0.85}
        s.art.update(looks or {}); s.d["art"] = s.art; s.cave_layers = []
    def add(s, key, *v): s.d[key] += list(v); return s
    def party(s, x, y): s.d["spawns"] += [{"id": i, "cell": [x + a, y + b]} for i, a, b in (("fighter", 0, 0), ("rogue", 1, 0), ("cleric", 0, 1), ("wizard", 1, 1))]
    def entry(s, id, x, y): s.d["spawns"].append({"id": id, "cell": [x, y]})
    def exit(s, cells, to, spawn, ko, en, when=None): s.d["transitions"] += [{"cell": c, "to": to, "spawn": spawn, "name": T(ko, en), **({"when": when} if when else {})} for c in cells]
    def way(s, id, c, ko, en): s.d["waypoints"].append({"id": id, "cell": c, "name": T(ko, en)})
    def foe(s, id, c, monster, faction, f=(0, 1), **k): s.d["spawns"].append({"id": id, "cell": list(c), "monster": monster, "faction": faction, "facing": list(f), **k})
    def npc(s, id, c, dialogue, name=None, look=None, monster="commoner", f=(0, 1), when=None, story=None, faction="folk", **k):
        d = {"id": id, "cell": list(c), "monster": monster, "team": "neutral", "faction": faction, "facing": list(f), "dialogue": dialogue}
        if name: d["name"] = T(*name)
        if look: d["look"] = look
        if story: d["story_id"] = story; when = (when or []) + ["!dead_" + story]
        if when: d["when"] = when
        d.update(k); s.d["spawns"].append(d)
    def fig(s, id, c, look, f=(0, 1), pose=("idle", 0.0), **k): s.d["figures"].append({"id": id, "cell": list(c), "look": look, "facing": list(f), "pose": list(pose), **k})
    def zone(s, id, *pts, r=None, name=None, size=None, reward=None):
        s.d["zones"].append({"id": id, "points": R(*r) if r else [list(p) for p in pts]})
        s.meta(id, name, size, reward)
    def meta(s, id, name=None, size=None, reward=None):
        if size: s.d["discoveries"].append({"zone": id, "size": size, "name": T(*name)})
        if reward: s.d["zone_rewards"].append({"zone": id, "step": reward})
    def closed(s, *a, **k): s.town.closed(*a, **k)
    def house(s, id, at, base, storeys, style="keep", material="stone", roof=None, cellar=None, note="", **k):
        h = {"id": id, "note_ko": note, "at": at, "base": base, "style": style, "material": material, "roof": roof or {"type": "ns", "key": "slate", "rise": 0.6}, "storeys": storeys}
        if cellar: h["cellar"] = cellar
        h.update(k); s.houses.append(h)
    def places(s): return zones_of(s.houses, s.w, s.h, s.d.get("floors", []))
    def cave(s, id, name, wh, rooms, extra=(), y=2, **k):
        """떼어 놓은 굴. 돌려주는 값 = 굴 안 좌표 → 맵 좌표 함수. extra = 굴 안 좌표로 적은 region [(점들, 높이, 바닥)]. house()보다 먼저 부른다."""
        x = max([s.w + 44] + [f["rect"][0] + f["rect"][2] + 13 for f in s.d.get("floors", [])]); rc = [x, y, wh[0], wh[1]]
        s.cave_layers += cave(s.d, "[%s]" % id, id, T(*name), rc, rooms, s.w, s.h, **k)
        for pts, h, fl in extra: s.cave_layers.append(reg("[%s] 굴 단" % id, [[x + a, y + b] for a, b in pts], h, fl, "stone", "none", 0))
        s.d["zones"].append({"id": id, "points": R(x, y, x + wh[0] - 1, y + wh[1] - 1)})
        return lambda a, b: [x + a, y + b]
    def at(s, h, k, c):
        p = s.places()[(h, k)] if k else [x["at"] for x in s.houses if x["id"] == h][0]
        return [p[0] + c[0], p[1] + c[1]]
    def link(s, a, b, kind, na, nb, **k): s.d["links"].append({"a": a, "b": b, "kind": kind, "name": T(*na), "name_b": T(*nb), **k})
    def solid(s, *ps): s.sol += [P(*p) if not isinstance(p, dict) else p for p in ps]
    def walk(s, *ps): s.flat += [P(*p) if not isinstance(p, dict) else p for p in ps]
    def write(s):
        for h in s.houses: check(h)
        bad = [p for p in s.sol + s.flat if p["id"] not in kit or p["v"] not in kit[p["id"]]["variants"]]
        assert not bad, bad
        d = s.d; band = lambda l: "층 구역 띠" in l.get("note_ko", "")  # 띠는 벽으로 덮으므로 굴이 여럿이면 모두 먼저(앞 굴이 메워지지 않게)
        d["layers"] = s.pre + s.town.layers + s.layers + [l for l in s.cave_layers if band(l)] + [l for l in s.cave_layers if not band(l)]
        if s.houses: d["houses"] = s.houses
        blk = {(p["at"][0] + i, p["at"][1]) for p in s.sol for i in range(WIDE.get(p["id"], 1))} | {tuple(c) for c in s.rblk}
        keep = {tuple(o["cell"]) for k in ("spawns", "transitions", "objects", "figures") for o in d[k]} | {tuple(l[e]) for l in d["links"] for e in "ab"}
        hit = blk & {tuple(o["cell"]) for k in ("spawns", "transitions", "objects") for o in d[k]}
        assert not hit, ("소품이 자리를 막는다", hit)
        have = {tuple(f["cell"]) for f in d["flags"]}
        d["flags"] = s.town.flags + d["flags"] + [{"cell": list(c), "flags": ["impassable"]} for c in sorted(blk - have) if 0 <= c[0] and 0 <= c[1]]
        a = s.art; a["buildings"] = s.town.build + a["buildings"]; a["props"] = s.sol + s.flat
        if s.rb: a["ruin_build"] = s.rb
        if s.rblk: a["ruin_block"] = s.rblk
        d["art"] = a; d.update(s.extra); d["source"] = "original"
        for k in [k for k, v in d.items() if v == []]: del d[k]
        open("data/maps/%s.json" % s.id, "w").write(dump(d) + "\n")
        import way_out; way_out.apply(s.id)
        pacing(s.id, s.level, s.floor, s.xp)
        print(s.id, "소품", len(a["props"]), "생물", len(d["spawns"]), "집", {k: v for k, v in s.places().items()} if s.houses else "")


def pacing(id, level, floor, rate):
    p = "data/rules/pacing.json"; t = open(p).read()
    line = '    {"id": "%s", "level": %d, "floor": %d, "xp_rate": %s, "source": "original"}' % (id, level, floor, rate)
    if '"id": "%s"' % id in t: t = re.sub(r'    \{"id": "%s"[^}]*\}' % id, line, t)
    else: t = t.rstrip(); i = t.rindex("\n  ]"); t = t[:i] + ",\n" + line + t[i:] + "\n"
    json.loads(t); open(p, "w").write(t)


def _array(t, key):
    """맨 위 배열 key의 [시작, 끝) — 글자 자리"""
    for m in re.finditer(r'"%s": \[' % key, t):
        pre = t[:m.start()]
        if pre.count("{") - pre.count("}") == 1:
            i = m.end() - 1; v, e = json.JSONDecoder().raw_decode(t[i:]); return i, i + e, v
    return None


def link_hub(hub, add, same):
    """add = {"transitions": [...], "spawns": [...], ...}. same(key, 항목) = 전에 이 도구가 넣은 것(지우고 다시 넣는다). 나머지 글은 그대로 둔다."""
    p = "data/maps/%s.json" % hub; t = open(p).read()
    for key, rows in add.items():
        got = _array(t, key)
        if not got:
            i = t.rindex('"source"'); t = t[:i] + '"%s": [],\n ' % key + t[i:]; got = _array(t, key)
        i, e, v = got
        if any(same(key, x) for x in v):
            v = [x for x in v if not same(key, x)] + rows
            t = t[:i] + "[\n  " + ",\n  ".join(J(x) for x in v) + "\n ]" + t[e:]
        elif rows:
            body = t[i:e - 1].rstrip()
            t = t[:i] + body + ("," if v else "") + "\n  " + ",\n  ".join(J(x) for x in rows) + "\n ]" + t[e:]
    json.loads(t); open(p, "w").write(t); print(hub, "이음", {k: len(v) for k, v in add.items()})

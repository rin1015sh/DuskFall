#!/usr/bin/env python3
"""지역별 캠프 맵 굽기(2026-12-29): 같은 살림터(모닥불·부엌·동료 자리 여덟)를 지형과 볼거리만 바꿔 아홉 곳으로.
다시 굽기: python3 tools/maps/camps.py   (data/maps/camp*.json을 통째로 쓴다 — 손으로 고치지 않는다)
어느 맵에서 어느 캠프로 가나: AT 표 → 각 맵 데이터의 camp_map
"""
import json, os, random
from mapfmt import dump
ROOT = os.path.join(os.path.dirname(__file__), '..', '..')
W, H = 50, 38
FIRE = (24, 18)
T = lambda ko, en: {"ko": ko, "en": en}
OLD = json.load(open(os.path.join(ROOT, 'data/maps/camp.json')))

# 동료 자리: 천막 자리, 서는 칸, 보는 쪽, 곁에 놓는 제 물건
HOMES = {
    'torvan': ((11, 13), (13, 15), (1, 0), 'hide', [('weapon_rack', 'full', (9, 14)), ('bedroll', 'out', (11, 15)), ('stool', 'base', (13, 14)), ('firewood', 'block', (9, 16))]),
    'isern': ((17, 9), (18, 12), (0, 1), 'canvas_b', [('desk', 'cluttered', (20, 10)), ('books', 'tall', (15, 11)), ('scrolls', 'open', (19, 12)), ('candles', 'lit', (15, 10))]),
    'bruna': ((31, 9), (30, 12), (0, 1), 'canvas', [('shrine_statuette', 'pair', (33, 11)), ('candles', 'lit', (34, 10)), ('barrel', 'intact', (28, 10)), ('bedroll', 'used', (32, 12))]),
    'leonic': ((38, 12), (36, 14), (-1, 0), 'canvas_b', [('chest', 'closed', (40, 14)), ('armchair', 'worn', (37, 15)), ('lantern', 'lit', (35, 13)), ('books', 'stack', (39, 15))]),
    'iren': ((10, 20), (13, 21), (1, 0), 'canvas', [('armor_stand', 'armor', (9, 22)), ('blanket', 'folded', (12, 22)), ('potted_plant', 'fern', (12, 19)), ('prayer_books', 'stack', (11, 23))]),
    'sayra': ((39, 20), (36, 20), (-1, 0), 'hide', [('hay_bale', 'stack', (41, 22)), ('basket', 'empty', (38, 22)), ('bedroll', 'rolled', (37, 21)), ('broken_weapon', 'arrows', (40, 23))]),
    'tis': ((35, 26), (33, 25), (-1, 0), 'collapsed', [('crate', 'stack', (37, 26)), ('bedroll', 'used', (34, 27)), ('sack', 'pile', (36, 28)), ('chest', 'open', (33, 27))]),
    'orso': ((14, 27), (17, 26), (1, 0), 'canvas', [('carpet', 'round', (17, 27)), ('barrel', 'stack', (12, 28)), ('stool', 'base', (18, 27)), ('crate', 'open', (15, 29))]),
}
COMMON = [('firepit', 'lit', FIRE), ('log', 'a', (21, 17)), ('bench', 'base', (24, 21)), ('stool', 'base', (27, 19)), ('log', 'mossy', (26, 15)), ('stool', 'base', (22, 20)),
          ('spit_hearth', 'lit', (29, 17)), ('cooking_pot', 'stew', (26, 17)), ('kitchen_table', 'messy', (31, 17)), ('barrel', 'water', (32, 16)), ('basket', 'food', (30, 16)), ('sack', 'full', (33, 17)),
          ('cart', 'sacks', (20, 29)), ('crate', 'stack', (22, 30)), ('barrel', 'intact', (18, 30)), ('clothesline', 'laundry', (27, 29)), ('washtub', 'laundry', (29, 31)), ('water_bucket', 'full', (30, 30)),
          ('tent', 'hide', (24, 8)), ('bedroll', 'out', (22, 10)), ('lantern', 'lit', (26, 10)), ('chest', 'closed', (25, 10)), ('firewood', 'cord', (20, 15)), ('lantern', 'lit', (21, 33)), ('lantern', 'lit', (27, 33))]
WALK = {'candles', 'books', 'scrolls', 'blanket', 'prayer_books', 'carpet', 'basket', 'bedroll', 'broken_weapon', 'lantern', 'water_bucket', 'log', 'stool', 'bench'}  # 사이로 지나간다
SPOTS = {'camp_keeper': (30, 19), 'rine': (22, 23), 'camp_entry': (24, 30), 'camp_fire': (24, 27)}


def region(note, pts, floor, h=None, edge='none', mat='earth', **k):
    r = {"type": "region", "note_ko": note, "points": [list(p) for p in pts], "wobble": k.pop('wobble', 1.3), "material": mat, "floor": floor, "edge": edge, **k}
    if h is not None:
        r["height"] = h
    return r


def scatter(note, pts, props, dens, gap=2, block=True):
    return {"type": "scatter", "note_ko": note, "points": [list(p) for p in pts], "props": [list(p) for p in props], "density": dens, "min_gap": gap, "block": block}


NORTH = [(0, 0), (50, 0), (50, 7), (43, 8), (38, 6.5), (30, 5), (22, 4.6), (14, 6), (8, 8.5), (0, 11)]
WEST = [(0, 8), (7, 9), (6.4, 15), (7.6, 22), (6, 28), (9, 34), (8, 38), (0, 38)]
EAST = [(50, 5), (43, 8), (43.6, 14), (44.8, 21), (42.6, 27), (43, 33), (45, 38), (50, 38)]
YARD = [(20, 13), (28, 12.6), (32, 15), (32, 21), (28, 23.4), (21, 23.6), (17.6, 20), (17.4, 15.6)]
PATHS = (('들어오는 길', [[24, 38], [24.4, 33], [23.6, 28], [24, 22]], 3), ('서쪽 천막 길', [[21, 20], [16, 18], [13, 16]], 1.6), ('동쪽 천막 길', [[28, 17], [33, 15.4], [36, 15]], 1.6), ('남쪽 천막 길', [[22, 24], [18, 26], [31, 25], [34, 25]], 1.4))
SOUTHL = [(0, 34), (10, 33), (18, 35.4), (18, 38), (0, 38)]
SOUTHR = [(31, 35.2), (40, 33), (50, 34), (50, 38), (31, 38)]
g = lambda fn, x, y, **k: {"kind": "grand", "fn": fn, "cell": [x, y], **k}

C = {}
C['camp'] = dict(name=T('숲속 캠프', 'Forest Camp'), ground='ground_meadow', yard='ground_hardpan', worn='floor_dirt', hill='ground_grass',
    trees=[['tree_broadleaf', 4, 'a'], ['tree_broadleaf', 3, 'b'], ['tree_pine', 3, 'a'], ['tree_broadleaf', 1, 'young']], low=[['bush', 4, 'a'], ['grass_tall', 4, 'wide'], ['flowers', 3, 'mixed_a'], ['stump', 1, 'a']],
    extra=[{"type": "river", "note_ko": "캠프 옆 개울", "points": [[45.5, -1], [44, 9], [46.5, 18], [44.6, 28], [46, 39]], "width": [1.6, 2.6], "surface": "water", "material": "earth", "floor": "ground_mud", "bank": "earth", "bank_floor": "floor_dirt"}],
    skin={"rock_top": {"tex": "strata", "tint": [1.0, 1.0, 0.95]}}, props=[('tree_giant', 'a', (7, 11))], movers=[], mood=None, east=False)
C['camp_amber'] = dict(name=T('밀밭 가 캠프', 'Wheatfield Camp'), ground='ground_hardpan', yard='floor_dirt', worn='floor_dirt', hill='ground_hardpan',
    trees=[['tree_broadleaf', 5, 'autumn'], ['tree_russet', 2, 'a']], low=[['grass_tall', 5, 'wide'], ['weeds', 2, 'dead_bush'], ['bush', 2, 'a']],
    extra=[], skin={"rock_top": {"tex": "strata", "tint": [1.3, 1.0, 0.68]}, "cave": {"tex": "cave", "tint": [1.2, 1.0, 0.75]}},
    props=[('hay_bale', 'stack', (41, 28)), ('hay_bale', 'bale', (40, 30)), ('cart', 'hay', (38, 31)), ('hay_bale', 'fork', (9, 30))], movers=[], mood=dict(exposure=1.02, tint=[1.12, 0.98, 0.82], shadow=[0.76, 0.7, 0.86]))
C['camp_march'] = dict(name=T('무너진 담 밑 캠프', 'Camp under the Broken Wall'), ground='ground_hardpan', yard='ground_hardpan', worn='floor_dirt', hill='ground_hardpan',
    trees=[['tree_broadleaf', 5, 'bare'], ['tree_pine', 1, 'dead']], low=[['weeds', 3, 'dead_bush'], ['stump', 1, 'a'], ['bush', 1, 'a'], ['bones', 1, 'scatter_a']],
    extra=[], skin={"rock_top": {"tex": "strata", "tint": [0.98, 0.92, 0.82]}, "cave": {"tex": "cave", "tint": [1.05, 0.98, 0.86]}},
    props=[], movers=[g('ruin_columns', 13, 7, h=[3.4, 4.6, 1.6], step=2.6, r=.5, beam=[[0, 1]]), g('banners', 36, 31.5, n=4, w=6), g('rider', 41, 9, k=.95)], block=[(10, 7, 7, 1), (33, 31, 7, 1), (40, 8, 3, 2)], mood=dict(exposure=0.96, tint=[1.06, 0.95, 0.88], shadow=[0.68, 0.64, 0.82]))
C['camp_snow'] = dict(name=T('눈막이 캠프', 'Snowbreak Camp'), ground='ground_snow', yard='ground_snow', worn='floor_dirt', hill='ground_snow',
    trees=[['tree_pine', 7, 'snowy'], ['tree_broadleaf', 1, 'bare']], low=[['bush', 3, 'snowy'], ['weeds', 1, 'dead_bush'], ['rock_ice', 1, 'snowcap']],
    extra=[region('언 못', [(37, 28), (42, 27.6), (44, 31), (41, 34), (36.6, 32.6)], 'ground_ice', mat='ice')],
    skin={"rock_top": {"tex": "scree", "tint": [1.0, 1.08, 1.2]}, "cave": {"tex": "cave", "tint": [0.86, 1.05, 1.25]}}, art={"wear": "snow", "wall_cover": "snow"},
    props=[], movers=[], mood=dict(exposure=0.92, tint=[0.92, 0.97, 1.08], shadow=[0.56, 0.62, 0.82]),
    surround={"biome": "forest", "floor": "ground_snow", "patch": "ground_snow", "wall": [["tree_pine", 6, ["snowy"]], ["rock_ice", 1, ["snowcap"]]], "low": [["bush", 2, ["snowy"]], ["weeds", 2, ["dead_bush"]]], "far": [["tree_pine", 1, ["snowy"]]]})
C['camp_crag'] = dict(name=T('옛 단 위의 캠프', 'Camp on the Old Terrace'), ground='ground_hardpan', yard='floor_old', worn='floor_dirt', hill='ground_rock',
    trees=[['tree_pine', 5, 'a'], ['tree_pine', 2, 'b'], ['rock', 2, 'large_a']], low=[['grass_tall', 3, 'wide'], ['rock', 2, 'small_a'], ['bush', 2, 'a']],
    extra=[], skin={"rock_top": {"tex": "strata", "tint": [1.02, 1.0, 0.94]}}, props=[],
    movers=[g('giant_head', 40, 30, r=1.6, turn=-0.35, roll=0.4), g('ruin_columns', 31, 5.6, h=[2.2, 5.0, 5.0], step=2.8, r=.6, beam=[[1, 2]]), g('pylon', 8, 30, r=.8, h=2.8, lit=True)], block=[(38, 29, 4, 3), (28, 5, 7, 1), (8, 30, 1, 1)], mood=dict(exposure=0.98, tint=[1.04, 0.98, 0.94], shadow=[0.7, 0.68, 0.86]))
C['camp_ash'] = dict(name=T('재 들판 캠프', 'Ashfield Camp'), ground='ground_ash', yard='ground_hardpan', worn='floor_dirt', hill='ground_ash',
    trees=[['tree_burning', 5, 'charred'], ['tree_pine', 3, 'dead'], ['rock_basalt', 2, 'scorched']], low=[['stump', 3, 'burnt'], ['log', 1, 'burnt'], ['ash_pile', 2, 'ash'], ['rock_basalt', 1, 'scorched']],
    extra=[], skin={"rock_top": {"tex": "scree", "tint": [0.8, 0.66, 0.6]}, "cave": {"tex": "cave", "tint": [1.05, 0.86, 0.76]}},
    props=[('glow_crack', 'red', (40, 29)), ('glow_crack', 'red', (8, 30)), ('crater', 'cold', (40, 32))], movers=[], mood=dict(exposure=0.94, tint=[1.1, 0.92, 0.84], shadow=[0.62, 0.52, 0.66]),
    surround={"biome": "forest", "floor": "ground_ash", "patch": "ground_hardpan", "wall": [["tree_burning", 5, ["charred"]], ["tree_pine", 3, ["dead"]], ["rock_basalt", 2, ["scorched"]]], "low": [["stump", 3, ["burnt"]], ["rock_basalt", 1, ["scorched"]]], "far": [["tree_burning", 4, ["charred"]], ["stump", 1, ["burnt"]]]})
C['camp_marsh'] = dict(name=T('갈대섬 캠프', 'Reed Island Camp'), ground='ground_forest', yard='ground_hardpan', worn='ground_mud', hill=None,
    trees=[['tree_broadleaf', 4, 'b'], ['tree_broadleaf', 2, 'bare']], low=[['cattail', 5, 'a'], ['cattail', 3, 'b'], ['grass_tall', 3, 'wide'], ['mushroom', 1, 'cluster_a']],
    extra=[{"type": "region", "note_ko": n, "points": p, "height": -1, "wobble": 1.4, "material": "earth", "floor": "ground_mud", "surface": "water", "edge": "slope", "run": 1} for n, p in (
        ('서쪽 물', [[-1, 8], [5, 9], [6, 17], [4.6, 25], [6.6, 32], [5, 39], [-1, 39]]), ('동쪽 물', [[51, 6], [45, 8], [45, 17], [46, 25], [43, 31], [45, 39], [51, 39]]), ('북쪽 물', [[-1, -1], [51, -1], [51, 3], [36, 3.6], [26, 2.4], [14, 4], [-1, 5]]))],
    skin={"rock_top": {"tex": "strata", "tint": [0.82, 0.95, 0.95]}}, art={"wear": "marsh"}, props=[('boat', 'beached', (8, 33)), ('boat', 'oars', (42, 33))], movers=[], mood=dict(exposure=0.94, tint=[0.94, 1.0, 0.94], shadow=[0.56, 0.66, 0.74]))
C['camp_city'] = dict(name=T('성문 밖 여인숙 마당', 'Inn Yard by the City Gate'), ground='floor_cobble', yard='floor_cobble', worn='floor_flag', hill=None,
    trees=[['tree_broadleaf', 3, 'young'], ['tree_broadleaf', 2, 'a']], low=[['weeds', 1, 'a'], ['flowers', 1, 'mixed_a']], city=True,
    extra=[], skin={"flag": {"tex": "longslab", "tint": [1.08, 1.04, 0.98]}, "rock_top": {"tex": "strata", "tint": [1.1, 1.06, 0.98]}}, art={"wear": "royal"},
    props=[('well', 'roofed', (40, 30)), ('horse_trough', 'stone', (37, 31)), ('hay_bale', 'loose', (41, 32)), ('street_lamp', 'lit', (17, 34)), ('street_lamp', 'lit', (31, 34)), ('street_lamp', 'lit', (8, 10)), ('street_lamp', 'lit', (41, 9)), ('handcart', 'loaded', (9, 31)), ('barrel', 'stack', (8, 33))],
    movers=[], mood=dict(exposure=0.98, tint=[1.06, 0.98, 0.9], shadow=[0.66, 0.62, 0.8]))
C['camp_cave'] = dict(name=T('바위 밑 캠프', 'Camp under the Rock'), ground='ground_hardpan', yard='ground_hardpan', worn='floor_dirt', hill='cave_roof',
    trees=[['stalagmite', 4, None], ['rock', 2, 'large_b'], ['crystal', 1, 'blue_large']], low=[['toadstool', 3, 'glow_a'], ['mushroom', 3, 'cluster_a'], ['toadstool', 2, 'glow_violet'], ['rock', 1, 'small_a']], cave=True,
    extra=[], skin={"cave": {"tex": "cave", "tint": [0.9, 0.96, 1.06]}}, props=[('crystal', 'blue_large', (41, 29)), ('crystal', 'violet_large', (8, 31)), ('toadstool', 'glow_b', (40, 31))], movers=[], mood=dict(exposure=0.96, tint=[0.96, 0.98, 1.06], shadow=[0.46, 0.5, 0.7]), surround=False)

AT = {'camp_amber': ['amber_fields', 'amber_garden', 'lent_market'], 'camp_march': ['vartan_march', 'vartan_swallowed', 'house_of_evening', 'tithe_cells'],
      'camp_snow': ['frozen_ford', 'high_pass'], 'camp_crag': ['giant_stair', 'noonhold', 'seventh_gate', 'old_observatory', 'hill_path'], 'camp_ash': ['ember_road', 'starwreck', 'memory_arena'],
      'camp_marsh': ['drowned_bells', 'olune_sanctum', 'sunken_ruin'], 'camp_city': ['calledan', 'gnomon', 'name_library'], 'camp_cave': ['lightless_gaol', 'greyear_warren', 'sunless_trial']}


def build(cid, c, kit):
    rnd = random.Random(cid)
    deep = 6 if c.get('cave') else 3
    L = [{"type": "fill", "material": "stone" if c.get('city') else "earth", "floor": c['ground'], "height": 2}]
    if c['hill']:
        mat, edge = ('stone', 'cliff')
        for n, p, h in (('북쪽 언덕', NORTH, deep + 2), ('서쪽 언덕', WEST, deep + 1), ('동쪽 언덕', EAST, deep + 1), ('남서 언덕', SOUTHL, deep), ('남동 언덕', SOUTHR, deep)):
            if n == '동쪽 언덕' and c.get('east') is False:
                continue
            L.append(region(n, p, c['hill'], h, edge, mat, wobble=1.6))
    L += c['extra']
    L.append(region('불가 마당', YARD, c['yard'], mat='stone' if 'floor_' in c['yard'] else 'earth'))
    L += [{"type": "path", "note_ko": n, "points": p, "width": w, "material": "earth", "floor": c['worn'], "surface": ""} for n, p, w in (PATHS[:1] if c.get('city') else PATHS)]
    pr = [(i, v, a) for i, v, a in COMMON + [q for h in HOMES.values() for q in h[4]] + [('tent', h[3], h[0]) for h in HOMES.values()] + c['props']]
    keep = set()
    spots = {k: h[1] for k, h in HOMES.items()}
    cells = {k: v for k, v in {**SPOTS, **spots}.items()}
    for v in cells.values():
        keep |= {(v[0] + dx, v[1] + dy) for dx in range(-1, 2) for dy in range(-1, 2)}
    props, blk = [], set()
    for i, v, a in pr:
        vs = list(kit.get(i, {}).get('variants', {}))
        if i in kit and v not in vs:
            v = vs[0]
        if i not in kit:
            print('없음', cid, i); continue
        assert a not in cells.values(), (cid, i, a)
        props.append({"id": i, "v": v, "at": list(a)})
        if i not in WALK and kit[i].get('layer') != 'decal':
            blk.add(a)
            if i in ('tent', 'cart'):
                blk |= {(a[0] - 1, a[1]), (a[0] + 1, a[1])}
    for x, y, w, h in c.get('block', []):
        blk |= {(x + i, y + j) for i in range(w) for j in range(h)}
    # 나무: 살림터 둘레 띠에만
    P = c['trees']; n = 0; seen = []
    ws = [q[1] for q in P]
    for _ in range(4000):
        x, y = rnd.randrange(1, W - 1), rnd.randrange(1, H - 1)
        ex = ((x - 24.5) / 18.5) ** 2 + ((y - 19.5) / 15.5) ** 2
        if (not 0.84 < ex < 1.02 if c.get('cave') else ex < 1.02) or 19 < x < 30 and y > 28 or (x, y) in blk or (x, y) in keep or any(abs(x - a) + abs(y - b) < 3 for a, b in seen) or any(abs(x - q[2][0]) <= 1 and abs(y - q[2][1]) <= 1 for q in pr):
            continue
        if any(x0 - 1 <= x < x0 + w0 + 1 and y0 - 1 <= y < y0 + h0 + 2 for x0, y0, w0, h0 in c.get('block', [])):
            continue
        if cid == 'camp_marsh' and (x < 7 or x > 43 or y < 5) or cid == 'camp' and x > 42 or cid == 'camp_city' and not y > 33 or cid == 'camp_snow' and x > 35 and y > 26:
            continue
        q = rnd.choices(P, ws)[0]
        if q[0] not in kit: print('없음', cid, q[0]); break
        vs = list(kit[q[0]]['variants'])
        props.append({"id": q[0], "v": q[2] if q[2] in vs else rnd.choice(vs), "at": [x, y]}); seen.append((x, y)); blk.add((x, y)); n += 1
        if n >= (14 if cid == 'camp_city' else 46): break
    k = 0
    for _ in range(3000):
        x, y = rnd.randrange(3, W - 3), rnd.randrange(5, H - 2)
        ex = ((x - 24.5) / 18.5) ** 2 + ((y - 19.5) / 15.5) ** 2
        if ex < 0.5 or (x, y) in blk or (x, y) in keep or 21 < x < 28 and y > 24:
            continue
        q = rnd.choices(c['low'], [r[1] for r in c['low']])[0]
        if q[0] not in kit: print('없음', cid, q[0]); break
        vs = list(kit[q[0]]['variants'])
        props.append({"id": q[0], "v": q[2] if q[2] in vs else vs[0], "at": [x, y], "scatter": True}); k += 1
        if k >= 60: break
    blk |= {(x, y) for x in range(W) for y in range(H) if (x in (0, W - 1) or y in (0, H - 1)) and not (y == H - 1 and 23 <= x <= 25)}
    if c['hill']:
        for n_, p in (('언덕 위', [[0, 0], [W, 0], [W, 5], [0, 5]]), ('언덕 서', [[0, 0], [5, 0], [5, H], [0, H]]), ('언덕 동', [[45, 0], [W, 0], [W, H], [45, H]]), ('언덕 남서', [[0, 35], [18, 35], [18, 38], [0, 38]]), ('언덕 남동', [[32, 35], [W, 35], [W, 38], [32, 38]])):
            L.append({"type": "flags", "note_ko": n_, "points": p, "flags": ["impassable"]})
    art = {"look": "ink", "terrain": "ruin", "ruin_walls": "rock", "ruin_walls_built": ["stone", "wood"], "wall": "stone", "wall_top": "a", "cliff": "cave", "cliff_rock": "cave", "climb_art": "ladder",
           "water": {"col": "#5f8069", "deep": "#2a4540", "k": 0.8, "lift": 0.7}, "ruin_prop_gain": 0.85, **c.get('art', {}), "skin": c['skin'], "props": props}
    if c['mood']:
        art['moods'] = [c['mood']]
    if 'surround' in c:
        art['surround'] = c['surround']
    if c.get('cave'):
        art['caves'] = [[0, 0, W, H]]
    sp = []
    for s in OLD['spawns']:
        s = dict(s)
        if s['id'] == 'rine':
            s['story_id'] = 'rine_child'  # 한 캠프에서 죽으면 다른 캠프에도 없다
        if s['id'] in cells:
            s['cell'] = list(cells[s['id']])
            if s['id'] in HOMES:
                s['facing'] = list(HOMES[s['id']][2])
        sp.append(s)
    m = {"schema": "map_v1", "id": cid, "name": c['name'], "camp": True, "size": [W, H], "seed": 7,
         "note_ko": "긴 휴식 장소(룰북 7단계 캠프: 별도 장면). tools/maps/camps.py가 굽는다. 쉬는 동료는 camp_spots의 제 자리에 선다. 캠프지기(부활·재분배·보급관).",
         "light": "dark" if c.get('cave') else "dim",
         "light_sources": [{"id": "campfire", "cell": list(FIRE), "bright": 6, "dim": 7}, {"id": "campfire_cook", "cell": [29, 17], "bright": 2, "dim": 3}, {"id": "camp_lantern_n", "cell": [26, 10], "bright": 2, "dim": 4}, {"id": "camp_lantern_w", "cell": [13, 20], "bright": 2, "dim": 5}, {"id": "camp_lantern_e", "cell": [35, 13], "bright": 2, "dim": 5}, {"id": "camp_lantern_s", "cell": [24, 33], "bright": 2, "dim": 5}],
         "layers": L, "flags": [{"cell": list(a), "flags": ["impassable"]} for a in sorted(blk)], "zones": [], "objects": [], "spawns": sp,
         "camp_spots": {k: {"cell": list(h[1]), "facing": list(h[2])} for k, h in HOMES.items()},
         "transitions": [{"cell": [x, H - 1], "to": "ashbrook_vale", "spawn": "return", "name": T('캠프 떠나기', 'Leave Camp')} for x in (23, 24, 25)],
         "waypoints": [{"id": "camp_fire", "cell": list(SPOTS['camp_fire']), "name": T('캠프', 'Camp')}], "source": "original", "art": art}
    if c['movers']:
        m['movers'] = [dict(q, id='camp_%d' % i) for i, q in enumerate(c['movers'])]
    if c.get('city'):
        m['houses'] = city()
        L.insert(1, {"type": "wall", "note_ko": "마당 담", "points": [[0, H - 1], [0, 0], [W - 1, 0], [W - 1, H - 1]], "material": "stone"})
        L.insert(2, {"type": "wall", "note_ko": "마당 담 남서", "points": [[0, H - 1], [21, H - 1]], "material": "stone"})
        L.insert(3, {"type": "wall", "note_ko": "마당 담 남동", "points": [[28, H - 1], [W - 1, H - 1]], "material": "stone"})
    dump(m, os.path.join(ROOT, 'data/maps/%s.json' % cid))
    print(cid, len(props), '소품')


def city():
    row = ["#############", "#...........#", "#...........#", "#...........#", "#...........#", "#...........#", "######.######"]
    house = lambda i, note, at, style, key, nm, props, **k: {"id": i, "note_ko": note, "at": at, "base": 2, "style": style, "material": "wood", "lit": True,
        "roof": {"type": "ew", "key": key, "rise": 0.6, "chimneys": [[at[0] + 9.4, at[1] + 3.0]], "dormers": [at[0] + 4.0]}, "storeys": [{"rows": row, "level": 2, "wall_h": 4, "name": nm, "props": props, **k}]}
    return [house('camp_inn', '여인숙 식당', [1, 1], 'manor', 'slate', T('여인숙 식당', 'Inn Common Room'),
                  [["long_table", "set", 4, 3], ["bench", "base", 4, 4, "walk"], ["fireplace", "lit", 9, 1], ["barrel", "stack", 1, 1], ["shelf_unit", "goods", 11, 2], ["round_table", "candle", 8, 4], ["stool", "base", 9, 4, "walk"], ["carpet", "red", 6, 5, "walk"]],
                  light_sources=[{"id": "camp_inn_hearth", "cell": [9, 2], "bright": 4, "dim": 4}]),
            house('camp_stable', '마구간과 다락 침상', [36, 1], 'shed', 'shingle', T('마구간', 'Stable'),
                  [["hay_bale", "stack", 1, 1], ["hay_bale", "loose", 2, 1], ["bed", "made", 9, 1, {"size": [1, 2], "style": "straw"}], ["bed", "messy", 11, 1, {"size": [1, 2], "style": "straw"}], ["horse_trough", "wood", 4, 1], ["barrel", "water", 1, 4], ["lantern", "lit", 6, 1]],
                  light_sources=[{"id": "camp_stable_lamp", "cell": [6, 2], "bright": 3, "dim": 4}])]


if __name__ == '__main__':
    kit = {}
    for n in ('dungeon_kit',):
        kit.update(json.load(open(os.path.join(ROOT, 'assets', n, 'kit.json')))['assets'])
    for cid, c in C.items():
        build(cid, c, kit)
    for cid, ms in AT.items():
        for i in ms:
            p = os.path.join(ROOT, 'data/maps/%s.json' % i)
            s = open(p).read()
            if '"camp_map"' not in s:
                j = s.index('"id": "%s"' % i) if '"id": "%s"' % i in s else -1
                assert j > 0, i
                s = s[:j] + '"camp_map": "%s", ' % cid + s[j:]
                open(p, 'w').write(s); json.loads(s)

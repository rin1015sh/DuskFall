"""들어가는 집 한 채(2026-12-27) — 곧게 서거나 비스듬히 선다. 앞벽·지붕·마루·가구가 모두 같은 각도로 돈다(그림: building_shape.gd "rect").
 h = Home("weaver", "베 짜는 집", (40,118,52,127), turn=-11, style="cottage", base=2, kind="weaver", ...); h.data() → 맵 houses 한 줄
 자리(u, v) = 집 가운데에서 잰 돌리기 전 칸. u + = 앞에서 보아 오른쪽, v + = 앞(문 쪽). 가구는 벽을 따라 늘어서고 dx·dy로 제 각도를 지킨다.
 rect = 이 집이 써도 되는 네모(옛 집 터). 돌린 집은 이 안에 들어가게 줄인다."""
import math, random
from plan_shape import Plan, WALL
T = lambda ko, en: {"ko": ko, "en": en}
WALK = {"carpet", "pelt_rug", "wall_shelf", "painting", "tapestry", "coat_pegs", "kitchen_hangings", "pennant_row", "price_tags", "hunting_trophy", "chair", "stool", "papers", "food_scraps"}
HUNG = {"wall_shelf", "painting", "tapestry", "coat_pegs", "kitchen_hangings", "pennant_row", "hunting_trophy"}
# 방 꾸밈: back 뒷벽(왼 → 오른), left·right 옆벽(뒤 → 앞), mid 가운데 [(id, 변형, u, v)]
KINDS = {
    "family": dict(back=["bed.made", "nightstand.candle", "fireplace.lit", "dresser.closed", "bookshelf.half"], left=["chest.closed", "bed.messy"], right=["kitchen_table.messy", "barrel.water", "sack.slumped"],
                   mid=[("carpet", "round", 0, 0.4), ("table", "set", 0, 0.3), ("chair", "e", -1.1, 0.3), ("chair", "w", 1.1, 0.3)]),
    "poor": dict(back=["straw_pile.a", "bed.messy", "fireplace.dying", "crate.intact"], left=["bedroll.used"], right=["cooking_pot.cold", "washtub.board"], mid=[("table", "intact", 0.2, 0.3), ("stool", "base", -0.8, 0.5), ("stool", "base", 1.2, 0.5)]),
    "weaver": dict(back=["goods_shelf.sparse", "parcels.stack", "fireplace.lit", "parcels.cloth", "dresser.open"], left=["basket.empty", "parcels.cloth"], right=["workbench.tools", "chest.closed"],
                   mid=[("carpet", "blue", 0, 0.5), ("shop_counter", "tidy", -0.6, 0.5), ("rope_coil", "spool", 1.2, 0.3)]),
    "baker": dict(back=["grain_bin.full", "kitchen_table.messy", "fireplace.lit", "bread_board.full", "goods_shelf.provisions"], left=["sack.pile", "grain_bin.lidded"], right=["barrel.water", "firewood.pile"], mid=[("shop_counter", "busy", 0, 0.9), ("bread_board", "picked", -1.8, 0.3)]),
    "apothecary": dict(back=["apothecary_drawers.closed", "potion_rack.half_sold", "fireplace.dying", "apothecary_drawers.open", "herb_bundles.mixed"], left=["herb_tray.dried", "storage_jar.group"], right=["bookshelf.full", "desk.cluttered"], mid=[("carpet", "green", 0, 0.4), ("shop_counter", "tidy", 0, 0.6)]),
    "scribe": dict(back=["bookshelf_tall.full", "bookshelf_tall.full_b", "desk.cluttered", "bookshelf_tall.half", "bank_documents.pigeonholes"], left=["desk.intact", "scrolls.pile"], right=["bank_documents.bundles", "bookshelf.full"], mid=[("carpet", "red", 0, 0.5), ("long_table", "set", 0, 0.4), ("chair", "n", -0.7, 1.2), ("chair", "n", 0.8, 1.2)]),
    "office": dict(back=["bank_documents.stacks", "bookshelf_tall.full", "desk.intact", "candelabra.lit", "bank_documents.pigeonholes"], left=["bench.base", "bench.base"], right=["strongbox.closed", "bookshelf.half"], mid=[("carpet", "red", 0, 0.6), ("queue_posts", "rope", -1.6, 0.9), ("queue_posts", "rope", 1.6, 0.9)]),
    "barrack": dict(back=["bunk_bed.made", "bunk_bed.messy", "weapon_rack.half", "bunk_bed.made", "armor_stand.armor"], left=["weapon_rack.full", "chest.closed"], right=["shield_rack.half", "barrel.intact"], mid=[("long_table", "set", 0, 0.5), ("stool", "base", -0.8, 1.2), ("stool", "base", 0.8, 1.2)]),
    "store": dict(back=["crate.stack", "barrel.stack", "goods_crate.produce", "sack.pile", "crate.stack"], left=["barrel.intact", "crate.intact"], right=["supply_pile.a", "grain_bin.lidded"], mid=[("handcart", "loaded", 1.6, 0.6), ("ledger", "stack", -1.4, 0.4)]),
    "carpenter": dict(back=["tool_rack_wall.full", "workbench.tools", "firewood.cord", "wood_post.plain", "tool_bundle.leaning"], left=["workbench.empty", "toolbox.full"], right=["barrel.intact", "firewood.pile"], mid=[("table", "broken", -1.2, 0.5), ("chair", "toppled", 1.3, 0.8)]),
    "tavern": dict(back=["inn_keg.tapped", "inn_bar.taps", "inn_bar.mugs", "fireplace.lit", "keg_rack.full"], left=["bench.base", "barrel.stack"], right=["wine_rack.half", "bench.base"], mid=[("tavern_table", "meal", -1.7, 0.5), ("chair", "e", -2.7, 0.5), ("tavern_table", "candle", 1.7, 0.7), ("chair", "w", 2.7, 0.7)]),
    "chapel": dict(back=["candelabra.lit", "votive_rack.lit", "shrine_altar.lit", "votive_rack.half", "candelabra.lit"], left=["prayer_kneeler.cushion", "offering_box.post"], right=["prayer_kneeler.book", "prayer_books.stack"], mid=[("carpet", "red", 0, -0.4), ("pew", "facing_n", -1.5, 0.9), ("pew", "facing_n", 1.5, 0.9)]),
    "smith": dict(back=["tool_rack_wall.full", "forge.lit", "bellows.idle", "ingots.iron_stack", "coal_pile.bin"], left=["quench_tub.still", "ironware_heap.horseshoes"], right=["sword_display.sparse", "shield_rack.half"], mid=[("anvil", "hammer", -0.4, 0.2), ("post_vise", "work", 1.5, 0.4)]),
    "music": dict(back=["bookshelf.full", "display_cabinet.curios", "fireplace.lit", "bookshelf.half", "trinket.vase"], left=["armchair.e", "potted_plant.fern"], right=["armchair.w", "nightstand.plain"], mid=[("carpet", "blue", 0, 0.5), ("lectern", "open", 0, 0.1), ("stool", "base", -1.2, 0.8), ("stool", "base", 1.2, 0.8)]),
    "fisher": dict(back=["storage_jar.group", "rope_coil.stack", "fireplace.dying", "bed.made", "barrel.stack"], left=["rope_coil.single", "barrel.toppled"], right=["basket.food", "crate.open"], mid=[("table", "set", 0, 0.4), ("stool", "base", -1.0, 0.6), ("bench", "base", 1.4, 0.9)]),
}


class Home:
    def __init__(s, id, note, rect, turn=0, style="cottage", base=2, kind="family", door=None, outer=None, roof=None, lit=True, floor=None, seed=1, wh=None, en="House"):
        s.id, s.note, s.turn, s.style, s.base, s.kind, s.lit, s.floor = id, note, turn, style, base, dict(KINDS[kind]), lit, floor
        s.k, s.en, s.figs = kind, en, []
        s.rnd = random.Random(seed * 131 + len(id))
        x0, y0, x1, y1 = rect
        s.at = [x0, y0]; W, H = x1 - x0 + 1, y1 - y0 + 1
        s.W, s.H = W, H
        fit_w, fit_h = W - 0.46, H - 0.46
        a = math.radians(abs(turn)); c, n = math.cos(a), math.sin(a)
        s.w, s.d = wh or ((fit_w * c - fit_h * n) / (c * c - n * n), (fit_h * c - fit_w * n) / (c * c - n * n)) if turn else (fit_w, fit_h)
        assert s.w > 5 and s.d > 4.4, ("너무 작다", id, s.w, s.d)
        s.mid = (W / 2, H / 2); s.th = math.radians(turn)
        s.outer = outer or [[base, 3.4]]
        s.roof = roof or {"type": "ew", "key": "shingle", "rise": 0.6}
        pts = [s.world(u, v) for u, v in ((-s.w / 2, -s.d / 2), (s.w / 2, -s.d / 2), (s.w / 2, s.d / 2), (-s.w / 2, s.d / 2))]
        s.plan = Plan(W, H, pts, None, 0.14 if turn else 0.1)
        s.g = s.plan.g
        s.props, s.objects, s.examines, s.spawns, s.lights = [], [], [], [], []
        s.busy = set()
        s.door_u = 0.0 if door is None else (door - x0 + 0.5 - W / 2) * (1 if not turn else 0.8)
        s._door()
        s._furnish()

    def world(s, u, v):
        c, n = math.cos(s.th), math.sin(s.th)
        return (s.mid[0] + u * c - v * n, s.mid[1] + u * n + v * c)

    def cell(s, u, v):
        x, y = s.world(u, v); return (math.floor(x), math.floor(y))

    def _door(s):
        """앞벽 가운데(또는 door)에 문: 벽 두께를 지나는 칸을 비운다"""
        s.lane = set(); last = None
        for i in range(60):
            v = s.d / 2 - 1.9 + i * 0.06
            c = s.cell(s.door_u, v)
            if not (0 <= c[0] < s.W and 0 <= c[1] < s.H): break
            path = [c]
            if last and last[0] != c[0] and last[1] != c[1]: path.insert(0, (last[0], c[1]))  # 모서리로 새지 않게
            for q in path:
                if s.g[q[1]][q[0]] == '#': s.g[q[1]][q[0]] = '.' if s._in(q) else ' '
                s.lane.add(q)
            last = c

    def _in(s, c):
        x, y = c[0] + .5 - s.mid[0], c[1] + .5 - s.mid[1]; co, n = math.cos(-s.th), math.sin(-s.th)
        return abs(x * co - y * n) < s.w / 2 and abs(x * n + y * co) < s.d / 2

    def free(s, c, walk=False):
        return 0 <= c[0] < s.W and 0 <= c[1] < s.H and s.g[c[1]][c[0]] == '.' and (walk or c not in s.busy and c not in s.lane)

    def put(s, ref, u, v, *fl):
        id, var = ref.split(".") if isinstance(ref, str) else ref
        walk = id in WALK or "walk" in fl
        if id in HUNG and s.turn: return False
        x, y = s.world(u, v); c = (math.floor(x), math.floor(y))
        if not s.free(c, walk): return False
        e = {"dx": round((x - c[0] - .5) * 64, 1), "dy": round((y - c[1] - .5) * 64, 1)}
        if id in ("carpet", "pelt_rug") and s.turn: e["rot"] = s.turn
        row = [id, var, c[0], c[1]] + (["walk"] if walk else []) + [f for f in fl if f != "walk"]
        if s.turn or abs(e["dx"]) > 1 or abs(e["dy"]) > 1: row.append(e)
        s.props.append(row)
        if not walk: s.busy.add(c)
        if id in ("fireplace", "forge"): s.lights.append({"id": s.id + "_hearth", "cell": s._near(u, v + 1), "bright": 4, "dim": 3})
        elif id in ("candelabra", "votive_rack", "nightstand") and var in ("lit", "candle") and len(s.lights) < 3: s.lights.append({"id": "%s_light%d" % (s.id, len(s.lights)), "cell": list(c), "bright": 2, "dim": 3})
        return True

    def cold(s):
        """불이 꺼진 집(물에 잠겼던 집)"""
        s.lights, s.lit = [], False
        for p in s.props:
            if p[0] == "fireplace": p[1] = "cold"
            elif p[0] == "nightstand": p[1] = "plain"

    def _near(s, u, v):
        for r in range(0, 40):
            for k in range(8):
                c = s.cell(u + r * .12 * math.cos(k * .785), v + r * .12 * math.sin(k * .785))
                if s.free(c, True) and c not in s.busy: return list(c)
        raise AssertionError(("설 자리 없음", s.id, u, v))

    def _furnish(s):
        k = s.kind; iu, iv = s.w / 2 - 1.12, s.d / 2 - 1.12
        for (id, var, u, v) in k["mid"]:
            if abs(u) < iu - 0.6: s.put((id, var), u * min(1.25, s.w / 10), v)
        n = max(2, min(len(k["back"]), int((2 * iu) / 1.55) + 1)); pick = k["back"][:n]
        if n < len(k["back"]): pick = [r for r in k["back"] if r.split(".")[0] in ("fireplace", "forge", "shrine_altar", "inn_bar")][:n] + pick; pick = list(dict.fromkeys(pick))[:n]; s.rnd.shuffle(pick)
        for i, ref in enumerate(pick): s.put(ref, -iu + 2 * iu * i / (n - 1), -iv)
        for side, key in ((-1, "left"), (1, "right")):
            for i, ref in enumerate(k[key]):
                v = -iv + 1.7 + i * 1.6
                if v < iv - 0.1: s.put(ref, side * iu, v)

    # ── 넣기(자리는 u, v) ──
    def npc(s, id, u, v, dialogue=None, name=None, monster="commoner", look=None, f=(0, 1), **k):
        c = s._near(u, v); s.busy.add(tuple(c))
        d = {"id": id, "cell": c, "monster": monster, "team": "neutral", "faction": k.pop("faction", "folk"), "facing": list(f)}
        if dialogue: d["dialogue"] = dialogue
        if name: d["name"] = T(*name)
        if look: d["look"] = look
        d.update(k); s.spawns.append(d); return s

    def fig(s, id, u, v, look, pose=("idle", 0.0), f=(0, 1), size=None, amber=True, dialogue=None):
        """굳은 사람(그림 + 막힌 칸). amber=False면 살아 있는 사람(대화를 붙인다)"""
        c = s._near(u, v); s.busy.add(tuple(c)); d = {"id": id, "cell": c, "look": look, "facing": list(f), "pose": list(pose)}
        if size: d["size"] = size
        if not amber: d["amber"] = False
        if dialogue: d["dialogue"] = dialogue
        s.figs.append(d); return s

    def loot(s, id, u, v, loot, art="chest", dc=0, **k):
        c = s._near(u, v); s.busy.add(tuple(c))
        o = {"cell": c, "id": id, "material": "wood", "hp": 12, "ac": 15, "blocks_movement": True, "art": art + (".closed" if art == "chest" else ".intact"), "loot": loot, **k}
        if art == "chest": o["art_open"] = "chest.open"
        if dc: o["lock"] = {"dc": dc, "key": "", "locked": True}; o["art"] = "chest.locked"
        s.objects.append(o); return s

    def look_at(s, id, u, v, name, ability, skill, dc, ok, no, **k):
        c = s._near(u, v); s.examines.append({"id": id, "cell": c, "ability": ability, "skill": skill, "dc": dc, "name": T(*name), "success": {"text": T(*ok), **k}, "fail": {"text": T(*no)}}); return s

    def lost(s, blocked):
        """문에서 걸어 닿지 않는 바닥 칸"""
        st = [c for c in s.lane if s.g[c[1]][c[0]] == '.' and c not in blocked]; seen = set(st)
        while st:
            x, y = st.pop()
            for a, b in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                c = (x + a, y + b)
                if 0 <= c[0] < s.W and 0 <= c[1] < s.H and s.g[c[1]][c[0]] == '.' and c not in seen and c not in blocked: seen.add(c); st.append(c)
        out = [(x, y) for y in range(s.H) for x in range(s.W) if s.g[y][x] == '.' and (x, y) not in seen and (x, y) not in blocked]
        # 상자·사람 옆에는 꼭 설 수 있어야 한다
        for o in s.objects + s.figs + s.spawns:
            x, y = o["cell"]
            if not any((x + i, y + j) in seen for i in (-1, 0, 1) for j in (-1, 0, 1)): out += [(x, y)] * 5
        return out

    def check(s):
        """길을 막는 가구를 하나씩 걷는다(가장 많이 트이는 것부터)"""
        fixed = {tuple(o["cell"]) for o in s.objects + s.figs}
        solid = lambda ps: {(p[2], p[3]) for p in ps if "walk" not in p} | fixed
        while s.lost(solid(s.props)):
            best = min((p for p in s.props if "walk" not in p), key=lambda p: len(s.lost(solid([q for q in s.props if q is not p]))), default=None)
            assert best is not None, ("닿지 않는 칸", s.id, s.lost(solid(s.props)))
            print("  치움", s.id, best[:4]); s.props.remove(best)
            if best[0] in ("fireplace", "forge"): s.lights = [l for l in s.lights if not l["id"].endswith("_hearth")]

    def data(s):
        s.check()
        st = {"rows": [''.join(r) for r in s.g], "level": 3, "wall_h": s.outer[0][1], "name": T(s.note, s.en), "props": s.props}
        for k in ("objects", "examines", "spawns"):
            if getattr(s, k): st[k] = getattr(s, k)
        if s.figs: st["figures"] = s.figs
        if s.lights: st["light_sources"] = s.lights
        h = {"id": s.id, "note_ko": s.note, "at": s.at, "base": s.base, "style": s.style, "material": "stone" if s.style in ("manor", "abbey", "keep", "chapel", "spire") else "wood", "lit": s.lit, "roof": s.roof, "outer": s.outer, "storeys": [st]}
        if s.floor: h["floor"] = s.floor
        if s.turn: h["shape"] = {"type": "rect", "at": list(s.mid), "w": round(s.w, 3), "d": round(s.d, 3), "turn": s.turn, "door": round(s.door_u + s.w / 2, 3)}
        return h

    def show(s): print(s.id, s.turn, round(s.w, 2), round(s.d, 2)); print('\n'.join(''.join(r) for r in s.g))


def drop_closed(d, note):
    """닫힌 집 하나를 맵에서 걷는다(그림·벽·막힌 안). 터는 그대로. 돌려주는 값 = 옛 그림 데이터"""
    b = next(x for x in d["art"]["buildings"] if x.get("closed") and x["note_ko"] == note)
    x0, y0, x1, y1 = b["rect"]
    d["art"]["buildings"].remove(b)
    for i, l in enumerate(d["layers"]):  # 층 수를 그대로 둔다(뒤 층의 소품 흩기 씨가 차례로 정해진다)
        if l.get("note_ko") in (note, note + " 안(닫힘)"):
            d["layers"][i] = {"type": "flags", "note_ko": note + " — 이제 들어간다", "points": [[x0, y0], [x1 + 1, y0], [x1 + 1, y1 + 1], [x0, y1 + 1]], "flags": ["impassable"], "remove": True}
        elif l.get("note_ko") == note + " 터" and l.get("floor") == "floor_flag": l["floor"] = "floor_cobble"
    d["flags"] = [f for f in d.get("flags", []) if not (x0 <= f["cell"][0] <= x1 and y0 <= f["cell"][1] <= y1)]
    return b

extends RefCounted
## 우두머리 장치(2026-12-25 사용자 요청 "단순 말뚝딜 보스는 싫음 — BG3 보스 참고"). 몬스터 데이터 두 키로 붙인다(이름을 코드에 적지 않는다):
##   "phases": [{"at_hp": 0.5, "name" {ko,en}, "say" {ko,en}, …할 일}] — HP가 그 비율 이하가 되면 그 턴이 끝난 뒤 한 번 바뀐다(앞에서부터 차례로).
##     할 일: "cleanse": true(몸을 묶는 상태를 떨친다) · "temp_hp": n · "conditions": [{id, turns}] · "links": [장치 연결] · "flag": 깃발
##            "minions": [{"monster", "count"}](둘레 빈칸에 불러 다음 라운드부터) · "ward": true(그 부하가 살아 있는 동안 상태 boss_ward — 모든 피해 저항)
##            "blink": "far"(가장 먼 빈칸으로) · "omens": [id…](이때부터 쓰는 예고 공격) · "cover": {"id": 표면·구름, "radius", "turns"}
##   "omens": [{"id", "name", "text" {ko,en}, "every": n턴, "from": 처음 쓰는 턴, "phase": 이 단계부터(0 = 처음부터), "shape", "radius", "count", "length",
##              "save": 능력, "dc", "damage": [{dice, damage_type}], "conditions": [{id, turns}], "push": 칸, "surface": {id, turns}}]
##     — 예고 공격: 우두머리의 턴이 시작될 때 칸을 표시하고(행동을 쓰지 않는다), 그 다음 턴이 시작될 때 그 칸에 선 모두(편 가리지 않음)가 맞는다.
##       그 사이 우두머리를 넘어뜨리거나 무력화하면 끊긴다. shape: "foes"(적 count명 발밑 원) · "self"(내 둘레 원) · "ring"(내 둘레 1칸만 빼고) · "line"(적 쪽 줄) · "leap"(가장 먼 적 자리로 뛰어내린다)
## 상태 world["boss"] {이름: {"phase", "turns", "ward": [부하 이름], "omen": {id, cells, at}}} — 저장한다.

const Area := preload("res://scripts/rules/area.gd")
const Difficulty := preload("res://scripts/rules/difficulty.gd")
const BINDS := ["prone", "restrained", "grappled", "frightened", "charmed", "blinded", "slowed", "time_drag", "ensnared", "hamstrung", "reeling", "dazed", "bleeding", "silenced", "baned", "stunned",
	"paralyzed", "asleep", "hypnotized", "crippled", "off_balance", "radiating_orb", "laughing"]
const WARD := "boss_ward"


static func _r() -> Variant:
	return load("res://scripts/rules/resolver.gd")


static func data(m: Node) -> Dictionary:
	return m.get_meta("monster", {}) if m.has_meta("monster") else {}


static func has_script(m: Node) -> bool:
	return m.team == "enemy" and (data(m).has("phases") or data(m).has("omens"))


static func state(world: Dictionary, m: Node) -> Dictionary:
	if not world.has("boss"):
		world["boss"] = {}
	var k := str(m.name)
	if not world["boss"].has(k):
		world["boss"][k] = {"phase": 0, "turns": 0, "ward": [], "omen": {}}
	return world["boss"][k]


static func _live(world: Dictionary) -> Array:
	var tm: Variant = world.get("turns")
	if tm == null or not tm.in_combat:
		return []
	return tm.order.filter(func(c: Node) -> bool: return is_instance_valid(c) and has_script(c) and not c.dead)


# ======================================================================
# 단계
# ======================================================================

## 턴이 바뀔 때마다(TurnManager._begin_group): 단계 전환과 수호막 풀림.
static func update(world: Dictionary) -> void:
	for m: Node in _live(world):
		if int(world["turns"].round_number) == 1 and m.hp >= m.hp_max and int(world.get("boss", {}).get(str(m.name), {}).get("phase", 0)) > 0:
			world["boss"].erase(str(m.name))  # 다시 붙은 싸움(다 나은 우두머리)은 처음부터
		var st := state(world, m)
		if not (st["ward"] as Array).is_empty() and not world["grid"].creatures().any(func(o: Node) -> bool: return str(o.name) in st["ward"] and not o.dead and not o.is_hostile_to(m)):
			st["ward"] = []
			m.remove_condition(WARD)
			_tell(world, {"ko": "%s — 수호막이 걷혔다" % m.label(), "en": "%s — the ward falls" % str(data(m).get("name", {}).get("en", ""))}, "sign")
			EventBus.on_contraption.emit({"kind": "unward", "creature": m, "cells": []})
		if not (st["omen"] as Dictionary).is_empty() and (m.has_condition("prone") or m.is_incapacitated()):
			_break_omen(world, m, omen_def(m, str(st["omen"]["id"])), st)
		var ps: Array = data(m).get("phases", [])
		var next := int(st["phase"])
		if next < ps.size() and float(m.hp) <= float(m.hp_max) * float(ps[next]["at_hp"]) and m.hp > 0:
			while next + 1 < ps.size() and float(m.hp) <= float(m.hp_max) * float(ps[next + 1]["at_hp"]):
				next += 1  # 한 번에 크게 깎였으면 마지막 단계로 바로(겹쳐 터지지 않게)
			st["phase"] = next + 1
			_enter(world, m, ps[next], st)
	refresh(world)


static func _enter(world: Dictionary, m: Node, p: Dictionary, st: Dictionary) -> void:
	var hard := bool(Difficulty.of(world)["waves"])  # 이야기 난이도: 부하·수호막 없음
	Dice.log_text("%s — %s" % [m.label(), str(p.get("name", {}).get("ko", "달라졌다"))])
	EventBus.on_contraption.emit({"kind": "phase", "creature": m, "cells": [], "phase": int(st["phase"])})
	if p.has("name"):
		_tell(world, p["name"], "text")
	if p.has("say"):
		EventBus.on_bark.emit(m, p["say"])
	if p.get("cleanse", false):
		for id: String in BINDS:
			m.remove_condition(id)
	if p.has("temp_hp"):
		_r().grant_temp_hp(m, int(p["temp_hp"]))
	for c: Dictionary in p.get("conditions", []):
		m.apply_condition(str(c["id"]), int(c.get("turns", -1)), m)
	if p.has("cover") and world.get("surfaces") != null:
		_lay(world, m, p["cover"], Area.circle(world["grid"], world["grid"].cell_of(m), int(p["cover"].get("radius", 1))))
	if str(p.get("blink", "")) == "far":
		blink_far(world, m)
	if p.has("links"):
		load("res://scripts/rules/devices.gd").apply_links(world, p["links"], true, "phase:%s" % m.name, world["grid"].cell_of(m))
	if p.has("flag"):
		load("res://scripts/rules/devices.gd").apply_link(world, {"flag": str(p["flag"]), "do": "on"}, true)
	if hard:
		var names: Array = []
		for row: Dictionary in p.get("minions", []):
			for i in int(row.get("count", 1)):
				var at: Vector2i = world["grid"].cell_of(m)
				if row.has("cell"):
					at = Vector2i(int(row["cell"][0]), int(row["cell"][1]))
				var o: Node = load("res://scripts/rules/encounters.gd")._spawn(world, str(row["monster"]), at, "%s_p%d_%s%d" % [m.name, int(st["phase"]), row["monster"], i], str(m.name))
				if o != null:
					world["turns"].add_participant(o)
					names.append(str(o.name))
					if p.get("ward", false):
						o.set_meta("summon_ward", true)
		if p.get("ward", false) and not names.is_empty():
			st["ward"] = names
			m.apply_condition(WARD, -1, m)
	st["turns"] = 0  # 단계마다 예고 공격 차례를 처음부터 센다


static func _tell(world: Dictionary, text: Dictionary, kind: String) -> void:
	EventBus.on_wave.emit({"kind": kind, "round": int(world["turns"].round_number), "text": text})


# ======================================================================
# 예고 공격
# ======================================================================

## 우두머리의 턴이 시작될 때(TurnManager.begin_turn): 앞서 예고한 것이 떨어지고, 차례면 새로 예고한다.
static func turn_start(world: Dictionary, m: Node) -> void:
	if not has_script(m) or m.dead or not world.has("grid"):
		return
	var st := state(world, m)
	if not (st["omen"] as Dictionary).is_empty():
		_land(world, m, st)
	if m.dead or m.is_down() or m.is_incapacitated() or m.has_flag("cannot_act"):
		refresh(world)
		return
	st["turns"] = int(st["turns"]) + 1
	var ready: Array = data(m).get("omens", []).filter(func(o: Dictionary) -> bool:
		var n := int(st["turns"]) - int(o.get("from", 1))
		return int(st["phase"]) >= int(o.get("phase", 0)) and int(st["phase"]) <= int(o.get("until", 99)) and n >= 0 and n % maxi(1, int(o.get("every", 2))) == 0)
	if not ready.is_empty():
		_mark(world, m, ready[-1], st)  # 나중 단계 것이 먼저
	refresh(world)


static func _foes(world: Dictionary, m: Node) -> Array:
	var g: Node = world["grid"]
	return g.creatures().filter(func(o: Node) -> bool: return not o.dead and not o.is_down() and m.is_hostile_to(o) and world["turns"].order.has(o) and g.distance_between(m, o) <= 14)


static func _mark(world: Dictionary, m: Node, o: Dictionary, st: Dictionary) -> void:
	var g: Node = world["grid"]
	var foes := _foes(world, m)
	if foes.is_empty():
		return
	foes.sort_custom(func(a: Node, b: Node) -> bool: return g.distance_between(m, a) < g.distance_between(m, b))
	var r := int(o.get("radius", 1))
	var cells := {}
	var at: Vector2i = g.cell_of(m)
	match str(o["shape"]):
		"self", "ring":
			for q: Vector2i in Area.circle(g, at, r):
				cells[q] = true
			if o["shape"] == "ring":
				for q: Vector2i in Area.circle(g, at, g.size_of(m)):
					cells.erase(q)
		"line":
			for f: Node in foes.slice(0, int(o.get("count", 1))):
				for q: Vector2i in _line(g, at, g.cell_of(f), int(o.get("length", 10)), r):
					cells[q] = true
		"leap":
			at = g.cell_of(foes[-1])
			for q: Vector2i in Area.circle(g, at, r):
				cells[q] = true
		_:
			for f: Node in foes.slice(0, int(o.get("count", 2))):
				for q: Vector2i in Area.circle(g, g.cell_of(f), r):
					cells[q] = true
	var list: Array = cells.keys().filter(func(q: Vector2i) -> bool: return g.in_bounds(q) and not g.blocks_movement(q))
	if list.is_empty():
		return
	st["omen"] = {"id": str(o["id"]), "cells": list.map(func(q: Vector2i) -> Array: return [q.x, q.y]), "at": [at.x, at.y]}
	Dice.log_text("%s — 예고: %s(다음 턴이 시작될 때 표시된 칸에 떨어진다)" % [m.label(), o["name"]["ko"]])
	EventBus.on_contraption.emit({"kind": "omen", "creature": m, "cells": list, "types": o.get("damage", []).map(func(d: Dictionary) -> String: return str(d["damage_type"]))})
	EventBus.on_bark.emit(null if o.get("narrated", false) else m, o.get("text", o["name"]))  # 말 못 하는 괴물은 서술로(이름을 붙이지 않는다)
	if st.get("told", false):
		_tell(world, o["name"], "sign")
	else:  # 싸움마다 처음 한 번은 하는 법까지
		st["told"] = true
		_tell(world, {"ko": "%s — 다음 차례에 붉은 칸으로 떨어진다. 비키거나 넘어뜨려 끊는다" % o["name"]["ko"],
			"en": "%s — strikes the red tiles next turn. Step out, or knock it prone to break it" % o["name"]["en"]}, "sign")


static func _line(g: Node, a: Vector2i, b: Vector2i, length: int, half: int) -> Array:
	var d := (Vector2(b) - Vector2(a)).normalized()
	var out: Array = []
	for y in range(a.y - length, a.y + length + 1):
		for x in range(a.x - length, a.x + length + 1):
			var v := Vector2(x - a.x, y - a.y)
			if v.dot(d) > 0.3 and v.dot(d) <= length and absf(v.cross(d)) <= 0.5 + half * 0.5 and g.in_bounds(Vector2i(x, y)):
				out.append(Vector2i(x, y))
	return out


static func omen_def(m: Node, id: String) -> Dictionary:
	for o: Dictionary in data(m).get("omens", []):
		if str(o["id"]) == id:
			return o
	return {}


static func _land(world: Dictionary, m: Node, st: Dictionary) -> void:
	var om: Dictionary = st["omen"]
	st["omen"] = {}
	var o := omen_def(m, str(om["id"]))
	if o.is_empty():
		return
	if m.is_incapacitated() or m.has_flag("cannot_act"):
		_break_omen(world, m, o, st)
		return
	var g: Node = world["grid"]
	var cells: Array = om["cells"].map(func(q: Array) -> Vector2i: return Vector2i(int(q[0]), int(q[1])))
	var types: Array = o.get("damage", []).map(func(d: Dictionary) -> String: return str(d["damage_type"]))
	EventBus.on_contraption.emit({"kind": "omen_land", "creature": m, "cells": cells, "types": types})
	if str(o["shape"]) == "leap":
		var at := Vector2i(int(om["at"][0]), int(om["at"][1]))
		_hop(g, m, at)
	var hit: Array = g.creatures().filter(func(c: Node) -> bool: return c != m and not c.dead and g.occupied_cells(c).any(func(q: Vector2i) -> bool: return q in cells))
	if not hit.is_empty():
		var dc := int(o["dc"]) + int(Difficulty.of(world)["foe_hit"])
		var fail: Array = o.get("damage", []).map(func(d: Dictionary) -> Dictionary: return {"type": "damage", "dice": str(d["dice"]), "damage_type": str(d["damage_type"])})
		var half: Array = fail.map(func(d: Dictionary) -> Dictionary: return d.merged({"scale": 0.5}))
		for c: Dictionary in o.get("conditions", []):
			fail.append({"type": "apply_condition", "id": str(c["id"]), "turns": int(c.get("turns", 1))})
		for row: Dictionary in _r().save_effect(hit, {"ability": str(o["save"]), "dc": dc}, fail, half, {"source": m}):
			if o.has("push") and not row["save"]["success"] and not row["target"].dead:
				load("res://scripts/rules/combat.gd")._push_up_to(world, m, row["target"], int(o["push"]))
	if o.has("surface") and world.get("surfaces") != null:
		_lay(world, m, o["surface"], cells)


## 넘어뜨리거나(밀치기·전투 기법) 무력화하면 예고가 끊긴다
static func _break_omen(world: Dictionary, m: Node, o: Dictionary, st: Dictionary) -> void:
	st["omen"] = {}
	if o.is_empty():
		return
	Dice.log_text("%s — %s 끊겼다" % [m.label(), o["name"]["ko"]])
	_tell(world, {"ko": "%s — 끊었다!" % o["name"]["ko"], "en": "%s — interrupted!" % o["name"]["en"]}, "sign")


static func _lay(world: Dictionary, m: Node, s: Dictionary, cells: Array) -> void:
	var opts := {"turns": int(s.get("turns", 2)), "source": m}
	if str(RulesDB.get_entry("surface", str(s["id"])).get("layer", "ground")) == "cloud":
		world["surfaces"].place_cloud(cells, str(s["id"]), opts)
	else:
		world["surfaces"].place_surface(cells, str(s["id"]), opts)


## 지금 예고된 칸 {칸: true}(arena.gd warned_cells에 합쳐져 AI가 피하고, 화면이 붉게 칠한다)
static func omen_cells(world: Dictionary) -> Dictionary:
	var out := {}
	for m: Node in _live(world):
		for q: Array in (world.get("boss", {}).get(str(m.name), {}).get("omen", {}) as Dictionary).get("cells", []):
			out[Vector2i(int(q[0]), int(q[1]))] = true
	return out


static func refresh(world: Dictionary) -> void:
	load("res://scripts/rules/arena.gd").refresh(world)


# ======================================================================
# 움직임
# ======================================================================

static func _hop(g: Node, m: Node, at: Vector2i) -> bool:
	var size: int = g.size_of(m)
	for d in range(0, 4):
		for y in range(-d, d + 1):
			for x in range(-d, d + 1):
				var c := at + Vector2i(x, y)
				if maxi(absi(x), absi(y)) == d and can_stand(g, m, c, size):
					g.move_creature(m, c)
					return true
	return false


static func can_stand(g: Node, m: Node, c: Vector2i, size: int) -> bool:
	for y in size:
		for x in size:
			var q := c + Vector2i(x, y)
			if not g.in_bounds(q) or g.blocks_movement(q) or not g.creature_at(q) in [null, m]:
				return false
	return true


## 적들에게서 가장 먼, 그러나 적이 보이는 빈칸(반지름 r 안). 없으면 (-1, -1).
static func far_cell(world: Dictionary, m: Node, r: int) -> Vector2i:
	var g: Node = world["grid"]
	var here: Vector2i = g.cell_of(m)
	var foes := _foes(world, m)
	var reach: Dictionary = g.path_costs(m, [], {}, r * 3)["g"]
	var best := Vector2i(-1, -1)
	var best_d := 0
	for c: Vector2i in reach:
		if g.distance(here, c) > r or not can_stand(g, m, c, g.size_of(m)) or g.surface_id(c) in ["deep_water", "fire", "acid"]:
			continue
		var near := 99
		var seen := false
		for f: Node in foes:
			near = mini(near, g.distance(c, g.cell_of(f)))
			seen = seen or g.has_line_of_sight(c, g.cell_of(f))
		if seen and near > best_d:
			best_d = near
			best = c
	return best


static func blink_far(world: Dictionary, m: Node, r: int = 9) -> bool:
	var c := far_cell(world, m, r)
	if c.x < 0:
		return false
	world["grid"].move_creature(m, c)
	return true


## AI 순간이동(안개 걸음 등 — 스스로에게 쓰는 순간이동 주문): 쏘는 이는 붙은 적에게서 달아나고, 때리는 이는 걸어서 닿지 않는 적 곁으로.
static func blink_spell(world: Dictionary, m: Node, foe: Node) -> bool:
	var sid := ""
	var tiles := 0
	for s: String in m.spells:
		for e: Dictionary in RulesDB.get_entry("spell", s).get("effects", {}).get("apply", []):
			if str(e["type"]) == "teleport" and str(RulesDB.get_entry("spell", s).get("range", {}).get("type", "")) == "self":
				sid = s
				tiles = int(e["tiles"])
	if sid == "" or foe == null:
		return false
	var g: Node = world["grid"]
	var ai: Dictionary = data(m).get("ai", {})
	var cell := Vector2i(-1, -1)
	if str(ai.get("role", "")) == "caster" or str(ai.get("style", "")) == "skirmisher":
		if g.distance_between(m, foe) > 1 and not load("res://scripts/rules/combat.gd").is_threatened(world, m):
			return false
		cell = far_cell(world, m, tiles)
	elif g.distance_between(m, foe) > m.speed() + 1:
		for q: Vector2i in Area.circle(g, g.cell_of(foe), 1):
			if g.distance(g.cell_of(m), q) <= tiles and can_stand(g, m, q, g.size_of(m)):
				cell = q
	var Sp: Variant = load("res://scripts/rules/spellcasting.gd")
	if cell.x < 0 or Sp.can_cast(world, m, sid, cell) != "":
		return false
	return Sp.cast(world, m, sid, cell).get("ok", false)


## 예고된 칸에 서 있으면 가까운 안전한 칸으로 비킨다(파티 AI·부하 — 우두머리 자신은 다치지 않는다). 움직였으면 true.
static func step_out(world: Dictionary, c: Node) -> bool:
	var g: Node = world["grid"]
	var bad := omen_cells(world)
	if c.team == "party":
		bad.merge(load("res://scripts/rules/time_loop.gd").memory_cells(world))  # 기억은 파티만 한다
	if bad.is_empty() or has_script(c) or not g.occupied_cells(c).any(func(q: Vector2i) -> bool: return bad.has(q)):
		return false
	var costs: Dictionary = g.path_costs(c, [], {}, int(c.turn.get("movement", 0)))["g"]
	var pins: Array = load("res://scripts/ai/tactics.gd").pinned_by(world, c)
	var best := Vector2i(-1, -1)
	var best_v := 1 << 30
	for q: Vector2i in costs:
		if bad.has(q) or not can_stand(g, c, q, g.size_of(c)) or int(costs[q]) > int(c.turn.get("movement", 0)) or load("res://scripts/ai/tactics.gd").cell_danger(g, q) > 0:
			continue
		var v := int(costs[q]) * 10
		for f: Node in pins:  # 되도록 붙은 채로 비킨다(기회 공격을 맞지 않게)
			if g.distance(q, g.cell_of(f)) > g.size_of(f):
				v += 25
		if v < best_v:
			best_v = v
			best = q
	return best.x >= 0 and load("res://scripts/rules/combat.gd").move(world, c, best).get("ok", false)

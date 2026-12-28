extends RefCounted
## 몬스터가 몸에 지닌 것들(2026-12-28) — 데이터 키로만 켠다. 엔진은 몬스터 이름을 모른다.
##   fly_tiles 비행 속도: 싸움이 시작되면 떠오르고(고도 1), 넘어지거나 묶이거나 굳으면 떨어진다. 제 턴이 시작될 때 다시 뜬다.
##   hover true: 늘 떠 있다(넋·정령 — 넘어지지 않으면 떨어지지 않는다).
##   auras [{when: "turn_end"(제 턴 끝 — 둘레 모두) | "foe_turn_start"(적이 그 안에서 턴을 시작할 때), radius_tiles, damage?, save?: {ability, dc}, conditions?, once?: 버틴 이는 싸움 동안 면역}]
##   death_burst {radius_tiles, ability, dc, damage, conditions?, surface?: {id, turns}}: 죽을 때 둘레가 내성(성공 절반).
##   when_hurt [{types, condition: {id, turns}}]: 그 종류의 피해를 받으면 상태가 걸린다.
##   when_condition [{id, damage: {dice, damage_type}}]: 그 상태가 걸리면 다친다(불의 정령과 물).
##   retaliate {dice, damage_type}: 근접으로 맞힌 이가 다친다(resolver_hit.gd).
##   특성 id(caps): bloodied_frenzy HP 절반 이하면 공격 유리 · <피해 종류>_absorption 그 피해만큼 회복 · flyby 날고 있으면 기회 공격을 안 받는다
##   행동 on_hit·fail 효과의 열쇠: charged_tiles 이만큼 달려왔을 때만 · repeat_save {ability, dc, on_fail_apply?} · heal_self 준 피해만큼 회복
##   swallow_release 한 번에 이만큼 다치면 삼킨 것을 뱉는다. 죽으면 붙든 것을 모두 놓는다(상태 정의 held_by_source).

const Area := preload("res://scripts/rules/area.gd")


static func data(m: Node) -> Dictionary:
	return m.get_meta("monster", {}) if m != null and m.has_meta("monster") else {}


static func _world() -> Dictionary:
	var rq: Node = EventBus.reaction_queue
	return rq.world if rq != null and is_instance_valid(rq) and rq.world.has("grid") else {}


static func _r() -> Variant:
	return load("res://scripts/rules/resolver.gd")


# ---------- 비행 ----------

static func can_fly(m: Node) -> bool:
	return int(data(m).get("fly_tiles", 0)) > 0 and not m.dead and not m.is_down() and not m.is_incapacitated() \
		and not m.has_condition("prone") and not m.has_flag("speed_zero")


static func take_off(m: Node) -> void:
	if can_fly(m) and not m.has_condition("flying"):
		m.apply_condition("flying", -1, m)
		m.altitude = maxi(int(m.altitude), 1)


static func land(m: Node) -> void:
	if int(data(m).get("fly_tiles", 0)) <= 0:
		return
	if m.has_condition("flying"):
		m.remove_condition("flying")
	m.altitude = 0


## 나는 중의 속도(creature.gd speed)
static func fly_speed(m: Node) -> int:
	return int(data(m).get("fly_tiles", 0)) if m.has_flag("flying") else 0


# ---------- 때 ----------

static func combat_start(order: Array) -> void:
	for m: Node in order:
		if m.has_meta("aura_braved"):
			m.remove_meta("aura_braved")
		if m.has_meta("rampage_used"):
			m.remove_meta("rampage_used")
		take_off(m)


static func combat_end(order: Array) -> void:
	for m: Node in order:
		if is_instance_valid(m) and not data(m).get("hover", false) and not m.has_meta("summoner"):
			land(m)


static func turn_start(world: Dictionary, c: Node) -> void:
	if not data(c).is_empty():
		take_off(c)
		if c.has_cap("flyby") and c.has_condition("flying"):
			c.turn["disengaged"] = true  # 날아서 치고 빠진다: 기회 공격을 안 받는다
	for m: Node in world["grid"].creatures():
		if m == c or m.dead or m.is_down() or not m.has_meta("monster") or not m.is_hostile_to(c) or m.is_incapacitated():
			continue
		for a: Dictionary in data(m).get("auras", []):
			if str(a["when"]) == "foe_turn_start" and world["grid"].distance_between(m, c) <= int(a["radius_tiles"]):
				_aura_on(world, m, a, [c])


static func turn_end(world: Dictionary, m: Node) -> void:
	if m.dead or m.is_down() or m.is_incapacitated():
		return
	for a: Dictionary in data(m).get("auras", []):
		if str(a["when"]) != "turn_end":
			continue
		var near: Array = world["grid"].creatures().filter(func(o: Node) -> bool:
			return o != m and not o.dead and world["grid"].distance_between(m, o) <= int(a["radius_tiles"]))
		if near.any(func(o: Node) -> bool: return m.is_hostile_to(o)):
			_aura_on(world, m, a, near)


static func _aura_on(world: Dictionary, m: Node, a: Dictionary, who: Array) -> void:
	var fail := _effects(a, 1.0)
	if a.get("once", false):
		who = who.filter(func(o: Node) -> bool: return not str(m.name) in o.get_meta("aura_braved", []))
	who = who.filter(func(o: Node) -> bool: return not o.is_down())
	if who.is_empty():
		return
	Dice.log_text("%s: %s" % [m.label(), str(a.get("name", {}).get("ko", "오라"))])
	var list: Array = who.map(func(o: Node) -> Vector2i: return world["grid"].cell_of(o))
	if not a.get("damage", []).is_empty():
		EventBus.on_contraption.emit({"kind": "aura", "creature": m, "cells": list, "types": [str(a["damage"][0]["damage_type"])]})
	for row: Dictionary in _r().save_effect(who, a.get("save", {}), fail, _effects(a, 0.5) if a.get("half", false) else [], {"source": m, "attacker": m}):
		if a.get("once", false) and row["save"]["success"]:
			var braved: Array = row["target"].get_meta("aura_braved", [])
			row["target"].set_meta("aura_braved", braved + [str(m.name)])


static func _effects(d: Dictionary, scale: float) -> Array:
	var out: Array = []
	for x: Dictionary in d.get("damage", []):
		var e := {"type": "damage", "dice": str(x["dice"]), "damage_type": str(x["damage_type"])}
		if scale != 1.0:
			e["scale"] = scale
		out.append(e)
	if scale == 1.0:
		for c: Dictionary in d.get("conditions", []):
			out.append({"type": "apply_condition", "id": str(c["id"]), "turns": int(c.get("turns", 1))})
	return out


# ---------- 다칠 때·걸릴 때 ----------

static func after_damage(t: Node, by_type: Dictionary, total: int, opts: Dictionary) -> void:
	var by: Variant = opts.get("attacker")
	if by is Node and is_instance_valid(by) and by != t and by.has_meta("monster") and t.hp * 2 <= t.hp_max:
		by.set_meta("smells_blood", true)  # 피투성이가 된 것을 다치게 했다(광폭 — ai/monster_tricks.gd)
	var d := data(t)
	if d.is_empty() or t.dead:
		return
	for w: Dictionary in d.get("when_hurt", []):
		if (w["types"] as Array).any(func(k: String) -> bool: return int(by_type.get(k, 0)) > 0):
			t.apply_condition(str(w["condition"]["id"]), int(w["condition"].get("turns", 1)), t)
	if d.has("swallow_release") and total >= int(d["swallow_release"]):
		release(t, "swallowed")


static func after_condition(c: Node, id: String) -> void:
	var d := data(c)
	if d.is_empty():
		return
	if id != "flying" and int(d.get("fly_tiles", 0)) > 0 and c.has_condition("flying") and not can_fly(c):
		land(c)
		Dice.log_text("%s: 땅으로 떨어졌다" % c.label())
	for w: Dictionary in d.get("when_condition", []):
		if str(w["id"]) == id and not c.dead:
			var n: int = Dice.roll(str(w["damage"]["dice"]), id)["total"]
			_r().apply_damage(c, [{"amount": n, "damage_type": str(w["damage"]["damage_type"])}])


## 이번 턴에 이만큼 걸어와서 때리는가(돌진)
static func charged(m: Node, tiles: int) -> bool:
	return m.speed() - int(m.turn.get("movement", m.speed())) >= tiles


## 몸으로 붙들어 둔 이가 있는가(행동 not_while_holding — 피를 빠는 동안은 다시 찌르지 않는다)
static func holding(m: Node) -> bool:
	var w := _world()
	return not w.is_empty() and w["grid"].creatures().any(func(o: Node) -> bool:
		return not o.dead and o.conditions.any(func(c: Dictionary) -> bool:
			return is_same(c.get("source"), m) and RulesDB.get_entry("condition", str(c["id"])).get("held_by_source", false)))


## 붙들린 것을 놓는다(only가 비면 붙들어 두는 상태 모두 — held_by_source 표시가 있거나 몬스터가 건 속박)
static func release(m: Node, only: String = "") -> void:
	var w := _world()
	if w.is_empty():
		return
	for o: Node in w["grid"].creatures():
		for cond: Dictionary in o.conditions.duplicate():
			var src: Variant = cond.get("source")
			if not src is Node or not is_same(src, m):
				continue
			var id := str(cond["id"])
			if (only != "" and id == only) or (only == "" and (RulesDB.get_entry("condition", id).get("held_by_source", false) \
					or (id == "restrained" and cond.get("params", {}).get("grapple", false)))):
				o.remove_condition(id)
				Dice.log_text("%s: 풀려났다" % o.label())


static func after_death(m: Node) -> void:
	var d := data(m)
	if d.is_empty():
		return
	m.altitude = 0
	release(m)
	var b: Dictionary = d.get("death_burst", {})
	var w := _world()
	if b.is_empty() or w.is_empty() or not w["grid"].has_creature(m) or m.has_meta("spared"):
		return
	var g: Node = w["grid"]
	var size: int = g.size_of(m)
	var cells: Array[Vector2i] = []
	for q: Vector2i in Area.circle(g, g.cell_of(m) + Vector2i((size - 1) / 2, (size - 1) / 2), int(b["radius_tiles"]) + size / 2):
		cells.append(q)
	var hit: Array = Area.creatures_in(g, cells).filter(func(o: Node) -> bool: return o != m and not o.dead)
	EventBus.on_contraption.emit({"kind": "omen_land", "creature": m, "cells": cells, "types": b.get("damage", []).map(func(x: Dictionary) -> String: return str(x["damage_type"]))})
	Dice.log_text("%s: %s" % [m.label(), str(b.get("name", {}).get("ko", "터졌다"))])
	_r().save_effect(hit, {"ability": str(b["ability"]), "dc": int(b["dc"])}, _effects(b, 1.0), _effects(b, 0.5), {"source": m})
	if b.has("surface") and w.get("surfaces") != null:
		load("res://scripts/rules/boss.gd")._lay(w, m, b["surface"], cells)

extends RefCounted
## 몬스터의 보너스 수(데이터 bonus_actions의 필드로 — 이름은 보지 않는다. 2026-12-28).
##   type "save": 내성 행동 하나를 보너스 행동으로(감속·호통 — 행동 정의와 같은 모양) · recharge
##   rally {temp_hp, condition?, turns?, radius_tiles?}: 저(와 둘레 제 편)에게 임시 HP·상태
##   teleport_tiles: 걸어서 못 닿는 적 곁으로 사라졌다 나타난다
##   tunnel_tiles: 땅속으로 파고들어 가장 여린 적 곁으로 솟는다(기회 공격 없음)
##   rampage {attack, per_day}: 이번 턴에 피투성이가 된 적을 다치게 했으면 절반만큼 더 달려가 한 번 더 문다

const Combat := preload("res://scripts/rules/combat.gd")
const CombatMonster := preload("res://scripts/rules/combat_monster.gd")
const Boss := preload("res://scripts/rules/boss.gd")


## 이 몬스터가 몸으로 붙들고 있고 아직 삼키지 않은 상대인가(행동 needs_held)
static func holds(m: Node, foe: Node) -> bool:
	return foe.conditions.any(func(c: Dictionary) -> bool: return str(c["id"]) == "restrained" and is_same(c.get("source"), m)) \
		and not foe.conditions.any(func(c: Dictionary) -> bool: return RulesDB.get_entry("condition", str(c["id"])).get("held_by_source", false))


static func use(world: Dictionary, m: Node, phase: String, foe: Node) -> bool:
	if m.dead or m.is_down() or foe == null or int(m.turn.get("bonus", 0)) <= 0:
		return false
	for b: Dictionary in m.get_meta("monster", {}).get("bonus_actions", []):
		var id := str(b["id"])
		if int(m.cooldowns.get(id, 0)) > 0 or int(m.get_meta("trick_used", {}).get(id, 0)) >= int(b.get("per_day", 99)):
			continue
		var did := false
		if phase == "start":
			if str(b.get("type", "")) == "save":
				did = _save(world, m, b, foe)
			elif b.has("rally"):
				did = _rally(world, m, b["rally"])
			elif b.has("teleport_tiles"):
				did = _appear(world, m, foe, int(b["teleport_tiles"]))
			elif b.has("tunnel_tiles"):
				did = _tunnel(world, m, int(b["tunnel_tiles"]))
		elif b.has("rampage"):
			did = _rampage(world, m, b["rampage"], foe)
		if not did:
			continue
		m.turn["bonus"] = int(m.turn["bonus"]) - 1
		var used: Dictionary = m.get_meta("trick_used", {})
		used[id] = int(used.get(id, 0)) + 1
		m.set_meta("trick_used", used)
		if b.has("recharge"):
			m.cooldowns[id] = load("res://scripts/rules/monster_factory.gd").RECHARGE_TURNS.get(b["recharge"], 3)
		Dice.log_text("%s: %s" % [m.label(), str(b["name"]["ko"])])
		return true
	return false


static func _save(world: Dictionary, m: Node, b: Dictionary, foe: Node) -> bool:
	if b.has("needs_condition") and not foe.has_condition(str(b["needs_condition"])):
		return false  # 넘어진 상대만 짓밟는다(매머드)
	var held: Array = b.get("fail", []).filter(func(e: Dictionary) -> bool: return e["type"] == "apply_condition")
	if held.any(func(e: Dictionary) -> bool: return foe.has_condition(str(e["id"]))):
		return false
	return CombatMonster._monster_save_action(world, m, b, foe).get("ok", false)


static func _rally(world: Dictionary, m: Node, r: Dictionary) -> bool:
	var g: Node = world["grid"]
	var who: Array = [m]
	if int(r.get("radius_tiles", 0)) > 0:
		who = g.creatures().filter(func(o: Node) -> bool: return not o.dead and not o.is_down() and o.team == m.team and g.distance_between(m, o) <= int(r["radius_tiles"]))
	if who.all(func(o: Node) -> bool: return o.temp_hp >= int(r.get("temp_hp", 0)) and (not r.has("condition") or o.has_condition(str(r["condition"])))):
		return false
	for o: Node in who:
		load("res://scripts/rules/resolver.gd").grant_temp_hp(o, int(r.get("temp_hp", 0)))
		if r.has("condition"):
			o.apply_condition(str(r["condition"]), int(r.get("turns", 1)), m)
	EventBus.on_monster_action.emit({"monster": m, "action": {"id": "rally", "type": "save", "name": {"ko": "함성", "en": "War Cry"}}, "target": m})
	return true


static func _beside(world: Dictionary, m: Node, foe: Node, tiles: int) -> Vector2i:
	var g: Node = world["grid"]
	var best := Vector2i(-1, -1)
	var best_d := 1 << 20
	var size: int = g.size_of(m)
	var from: Vector2i = g.cell_of(m)
	var at: Vector2i = g.cell_of(foe)
	for y in range(at.y - size, at.y + g.size_of(foe) + 1):
		for x in range(at.x - size, at.x + g.size_of(foe) + 1):
			var q := Vector2i(x, y)
			var d: int = g.distance(from, q)
			if d <= tiles and d < best_d and Boss.can_stand(g, m, q, size) and absi(g.height(q) + int(m.altitude) - g.elevation(foe)) <= 1:
				best = q
				best_d = d
	return best


static func _appear(world: Dictionary, m: Node, foe: Node, tiles: int) -> bool:
	var g: Node = world["grid"]
	if g.distance_between(m, foe) <= m.speed() + 1 or m.has_flag("speed_zero"):
		return false
	var q := _beside(world, m, foe, tiles)
	if q.x < 0:
		return false
	EventBus.on_contraption.emit({"kind": "aura", "creature": m, "cells": [g.cell_of(m), q], "types": ["force"]})
	g.move_creature(m, q)
	return true


## 땅속으로: 이번 턴의 이동을 모두 쓴다. 이미 붙은 적이 있으면 파고들지 않는다.
static func _tunnel(world: Dictionary, m: Node, tiles: int) -> bool:
	var g: Node = world["grid"]
	if m.has_flag("speed_zero") or int(m.turn.get("movement", 0)) <= 0:
		return false
	var foes: Array = g.creatures().filter(func(o: Node) -> bool: return not o.dead and not o.is_down() and m.is_hostile_to(o))
	if foes.is_empty() or foes.any(func(o: Node) -> bool: return g.distance_between(m, o) <= 1):
		return false
	foes.sort_custom(func(a: Node, b: Node) -> bool: return a.ac() < b.ac())
	for f: Node in foes:
		var q := _beside(world, m, f, tiles)
		if q.x < 0:
			continue
		EventBus.on_contraption.emit({"kind": "tunnel", "creature": m, "cells": [g.cell_of(m), q], "types": ["bludgeoning"]})
		g.move_creature(m, q)
		m.turn["movement"] = 0
		return true
	return false


static func _rampage(world: Dictionary, m: Node, r: Dictionary, foe: Node) -> bool:
	if not m.get_meta("smells_blood", false):
		return false
	m.set_meta("smells_blood", false)
	var a: Dictionary = load("res://scripts/rules/monster_factory.gd").action(m, str(r["attack"]))
	if a.is_empty():
		return false
	var g: Node = world["grid"]
	var reach := int(a.get("reach_tiles", 1))
	if g.distance_between(m, foe) > reach:
		m.turn["movement"] = int(m.turn.get("movement", 0)) + maxi(1, m.speed() / 2)
		load("res://scripts/ai/simple_ai.gd")._approach(world, m, foe)
	if g.distance_between(m, foe) > reach:
		return false
	var atk: Dictionary = load("res://scripts/rules/monster_factory.gd").to_attack(a, "melee")
	var res: Dictionary = Combat._do_attack(world, m, foe, atk)
	if res.get("ok", false):
		CombatMonster._monster_on_hit(world, m, foe, a, res)
	return res.get("ok", false)

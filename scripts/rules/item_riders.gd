extends RefCounted
## 명중 때 아이템이 더하는 것(resolver._hit_riders가 부른다 — 명중이 정해진 뒤):
##   특수 화살 메타 arrow_hit(ammo.gd — 원거리만),
##   장비 equip.on_hit(무기 아이템 자신으로 맞혔을 때만), equip.on_weapon_hit(아무 무기 명중 — 장갑·반지 등).
## 효과: damage{dice, damage_type}(추가 피해로 돌려준다) · save{ability, dc, on_fail[apply_condition]} · apply_condition{id, turns}
##       · temp_hp_self{dice} · heal_self{dice}. 횟수 제한 once_per_turn: true(그 효과 묶음이 턴당 1회).
##       효과마다 only: "melee" | "ranged" | "unarmed"(그 공격일 때만 — 맨손 장갑·활 반지 등).
const Equipment := preload("res://scripts/rules/equipment.gd")
const ItemTraits := preload("res://scripts/rules/item_traits.gd")


static func extra(attacker: Node, target: Node, atk: Dictionary, seen: Dictionary = {}) -> Array:
	var out: Array = []
	if str(atk.get("kind", "")) == "ranged":
		out.append_array(attacker.get_meta("arrow_hit", []))
	if not atk.get("weapon", false) or attacker.equipment.is_empty():
		return out
	var used: Array = attacker.turn.get("item_rider_used", [])
	for row: Array in Equipment.active_effects(attacker.equipment):
		var eq: Dictionary = row[1]
		var id := str(attacker.equipment.get(row[0], ""))
		var lists: Array = []
		if eq.has("on_hit") and id == str(atk.get("item_id", "")):
			lists.append(["%s:on_hit" % id, eq["on_hit"]])
		if eq.has("on_weapon_hit"):
			lists.append(["%s:on_weapon_hit" % id, eq["on_weapon_hit"]])
		for pair: Array in lists:
			var fits: Array = pair[1].filter(func(e: Dictionary) -> bool:
				return _only_ok(str(e.get("only", "")), atk) and ItemTraits.fits(attacker, e.get("if", {}), seen.merged({"foe": target, "atk": atk}), id))
			if fits.is_empty():
				continue  # 이 공격에 맞는 효과가 없으면 턴당 1회도 쓰지 않는다(감사 P3)
			if eq.get("once_per_turn", false):
				if pair[0] in used:
					continue
				used.append(pair[0])
			for e: Dictionary in fits:
				_one(attacker, target, e, out, atk)
	attacker.turn["item_rider_used"] = used
	return out


static func _only_ok(only: String, atk: Dictionary) -> bool:
	match only:
		"melee", "ranged":
			return str(atk.get("kind", "")) == only
		"unarmed":
			return str(atk.get("weapon_id", "")) == "unarmed"
	return true


static func _one(attacker: Node, target: Node, e: Dictionary, out: Array, atk: Dictionary = {}) -> void:
	var R: Variant = load("res://scripts/rules/resolver.gd")
	match str(e["type"]):
		"damage":
			var dt := str(e["damage_type"])
			if dt == "weapon":
				dt = str(atk["damage"][0]["damage_type"])
			out.append({"dice": ItemTraits.expr(attacker, str(e["dice"])), "damage_type": dt, "no_crit": e.get("no_crit", false)})
		"apply_condition":
			target.apply_condition(str(e["id"]), int(e.get("turns", 0)), attacker)
		"save":
			if not target.dead and not R.saving_throw(target, str(e["ability"]), ItemTraits.Fx.dc_of(attacker, e.get("dc", 13)), {"source": attacker}).get("success", false):
				for f: Dictionary in e.get("on_fail", []):
					_one(attacker, target, f, out, atk)
		"temp_hp_self":
			R.grant_temp_hp(attacker, Dice.roll(str(e["dice"]), "장비")["total"])
		"heal_self":
			R.heal(attacker, Dice.roll(str(e["dice"]), "장비")["total"])
		_:
			ItemTraits.Fx.run(attacker, [e], {"foe": target, "atk": atk})  # 밀치기 등 장비 효과 공용(item_fx.gd)

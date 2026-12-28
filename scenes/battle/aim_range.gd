extends RefCounted
## 고른 행동의 사거리(칸) — 바닥에 두르는 흰 선(highlights._range_ring). 0이면 선 없음. battle_scene.gd에서 떼어 냄(2026-12-28).

const Combat := preload("res://scripts/rules/combat.gd")
const Physics := preload("res://scripts/rules/physics.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")

const MELEE := ["attack", "offhand_attack", "sneak_melee", "bonus_weapon_attack", "haft_strike", "war_magic_attack", "war_priest_attack"]


static func of(world: Dictionary, c: Node, mode: String) -> int:
	if c == null:
		return 0
	var key := mode.trim_prefix("act:")
	if key in ["ranged_attack", "sneak_ranged"] or key.begins_with("shoot_arrow:"):
		var wid: String = c.weapon_sets.get("ranged", {}).get("main", "")
		if wid == "":
			return 0
		var w := Combat.weapon_data(wid)
		if not Combat.is_ranged_weapon(w) and "thrown" in w.get("properties", []):
			return Physics.throw_range_tiles(c, float(w.get("weight_kg", 1.0)))
		return _bow(c, wid)
	if key in MELEE:
		return Combat.reach_of(c)
	if key == "shove":
		return 1
	if key.begins_with("throw_weapon:"):
		return Physics.throw_range_tiles(c, float(Combat.weapon_data(key.get_slice(":", 1)).get("weight_kg", 1.0)))
	if key.begins_with("throw_item:") or key.begins_with("throw_potion:"):
		return Combat.gear_throw_range(c, RulesDB.get_entry("item", key.get_slice(":", 1)))
	if key.get_slice(":", 0) == "throw":
		return Actions.Throwing.range_of(world, c, key)
	if key.begins_with("spell:"):
		var sp := RulesDB.get_entry("spell", key.trim_prefix("spell:"))
		return Spellcasting.range_tiles(sp) if not sp.is_empty() else 0
	if key.begins_with("feature:"):
		var f := Actions.def_of(key)
		if str(f.get("script", "")) == "volley" and str(f.get("target", "")) == "cell":
			var rw: String = c.weapon_sets.get("ranged", {}).get("main", "")
			return _bow(c, rw) if rw != "" else 0
		return int(f.get("range_tiles", 0))
	if key.begins_with("wa_"):
		var wa := RulesDB.get_entry("weapon_action", key)
		if wa.has("range_tiles"):
			return int(wa["range_tiles"])
		if str(wa.get("target", "enemy")) == "self":
			return 0
		if wa.has("charge_tiles"):
			return int(wa["charge_tiles"])
		var wid := Actions._wa_weapon(c, key)
		if wid in ["", "-"]:
			return 0
		return _bow(c, wid) if Combat.is_ranged_weapon(Combat.weapon_data(wid)) else Combat.reach_of(c)
	return 0


static func _bow(c: Node, wid: String) -> int:
	return int((Combat.build_weapon_attack(c, wid, {}).get("range_tiles", [0, 0]) as Array)[-1])

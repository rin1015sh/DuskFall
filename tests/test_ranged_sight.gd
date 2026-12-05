extends "res://tests/test_case.gd"
## 원거리 공격 시야선·어둠(2026-12-05): 무기 원거리 공격도 벽 너머로 쏘지 못하고, 원거리 주문 공격도 어둠·안개 안팎으로 못 쏜다.

const Combat := preload("res://scripts/rules/combat.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")


func _archer() -> Node:
	var f := make_creature({"team": "party", "abilities": {"dex": 16, "int": 16}, "hp_max": 30,
		"weapon_proficiencies": ["simple", "martial"], "weapon_sets": {"melee": {"main": "dagger", "off": ""}, "ranged": {"main": "shortbow"}}})
	Combat.switch_weapon_set(f)
	f.reset_turn()
	return f


func _foe() -> Node:
	return make_creature({"team": "enemy", "hp_max": 50, "ac_base": 10})


func test_bow_needs_line_of_sight() -> void:
	var w := make_world(["......", "..#...", "......"])
	var f := _archer()
	var e := _foe()
	w["grid"].place(f, Vector2i(0, 1))
	w["grid"].place(e, Vector2i(4, 1))
	var p := Combat.preview_attack(w, f, e)
	assert_false(p["valid"], "벽 너머")
	assert_eq(p.get("reason", ""), "보이지 않는다")
	w["grid"].move_creature(e, Vector2i(4, 0))
	w["grid"].move_creature(f, Vector2i(0, 0))
	assert_true(Combat.preview_attack(w, f, e)["valid"], "벽을 비켜 보이면 쏜다")


func test_spell_attack_blocked_by_darkness() -> void:
	var w := make_world(["........"])
	var c := _archer()
	c.spells = ["fire_bolt"]
	var e := _foe()
	w["grid"].place(c, Vector2i(0, 0))
	w["grid"].place(e, Vector2i(5, 0))
	assert_eq(Spellcasting.can_cast(w, c, "fire_bolt", Vector2i(5, 0)), "", "어둠 없으면 된다")
	w["grid"].set_cloud(Vector2i(5, 0), {"id": "magical_darkness", "turns_left": -1, "source": null, "dc": 12})
	assert_eq(Spellcasting.can_cast(w, c, "fire_bolt", Vector2i(5, 0)), "어둠·안개 안팎으로는 원거리 공격을 할 수 없다", "대상이 어둠 안")
	w["grid"].set_cloud(Vector2i(5, 0), null)
	w["grid"].set_cloud(Vector2i(0, 0), {"id": "fog", "turns_left": -1, "source": null, "dc": 12})
	assert_eq(Spellcasting.can_cast(w, c, "fire_bolt", Vector2i(5, 0)), "어둠·안개 안팎으로는 원거리 공격을 할 수 없다", "시전자가 안개 안")


## 주문 공격도 상황 수정치(무리 전술 등)를 받는다.
func test_spell_attack_gets_pack_tactics() -> void:
	var w := make_world(["......"])
	var c := _archer()
	c.caps.append("pack_tactics")
	var ally := make_creature({"team": "party", "hp_max": 20})
	var e := _foe()
	w["grid"].place(c, Vector2i(0, 0))
	w["grid"].place(e, Vector2i(4, 0))
	w["grid"].place(ally, Vector2i(5, 0))
	var ctx := Combat.spell_attack_context(w, c, e, {"kind": "ranged"}, true)
	assert_true("무리 전술" in ctx["advantage"])


## 접촉 주문은 높이 차로 사거리가 늘지 않는다(4단계 높은 곳 사거리 연장은 원거리만).
func test_touch_not_extended_by_height() -> void:
	var w := make_world(["3000"])
	var c := _archer()
	c.spells = ["cure_wounds"]
	c.resources["spell_slot_1"] = {"current": 2, "max": 2, "recharge": "long"}
	var ally := make_creature({"team": "party", "hp_max": 20})
	w["grid"].place(c, Vector2i(0, 0))
	w["grid"].place(ally, Vector2i(2, 0))
	assert_eq(Spellcasting.can_cast(w, c, "cure_wounds", Vector2i(2, 0)), "사거리 밖", "높은 곳에서도 접촉은 1칸")
	w["grid"].move_creature(ally, Vector2i(1, 0))
	assert_eq(Spellcasting.can_cast(w, c, "cure_wounds", Vector2i(1, 0)), "", "바로 옆은 된다")


## 높이 사거리 연장은 고도(비행)도 센다 — 명중 ±2와 같은 높이.
func test_range_bonus_counts_altitude() -> void:
	var w := make_world(["......"])
	var c := _archer()
	w["grid"].place(c, Vector2i(0, 0))
	assert_eq(w["grid"].effective_range(c, Vector2i(5, 0), 4), 4)
	c.altitude = 2
	assert_eq(w["grid"].effective_range(c, Vector2i(5, 0), 4), 6, "고도 2 → +2칸")

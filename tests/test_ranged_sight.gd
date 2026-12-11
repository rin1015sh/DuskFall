extends "res://tests/test_case.gd"
## 원거리 공격 시야선·어둠(2026-12-05): 무기 원거리 공격도 벽 너머로 쏘지 못하고, 원거리 주문 공격도 어둠·안개 안팎으로 못 쏜다.

const Combat := preload("res://scripts/rules/combat.gd")
const Actions := preload("res://scripts/rules/actions.gd")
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
	assert_true(p.get("blocked", false), "가로막힘 표시(2026-12-06 — 확률 밑 '가로막힘')")
	assert_true(float(p.get("hit_chance", -1.0)) > 0.0, "가로막혀도 확률은 계산해 보여 준다")
	var ap: Dictionary = Actions.preview(w, f, "ranged_attack", Vector2i(4, 1))
	assert_false(ap["valid"], "행동 미리보기도 실행은 안 된다")
	assert_true(ap.get("blocked", false) and ap.has("chance"), "행동 미리보기에 확률·가로막힘")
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


func test_out_of_range_is_not_blocked() -> void:
	var w := make_world(["." .repeat(20)])
	var f := _archer()
	var e := _foe()
	w["grid"].place(f, Vector2i(0, 0))
	w["grid"].place(e, Vector2i(19, 0))
	var p := Combat.preview_attack(w, f, e)
	assert_false(p["valid"])
	assert_false(p.get("blocked", false), "사거리 밖은 가로막힘이 아니다")


## 스크립트 주문 공격(빙결 단검·분할 광선 등)도 같은 상황 수정치를 받는다(B18 — EffectScript.spell_attack).
func test_script_spell_attack_gets_pack_tactics() -> void:
	var w := make_world(["......"])
	var c := _archer()
	c.caps.append("pack_tactics")
	var ally := make_creature({"team": "party", "hp_max": 20})
	var e := _foe()
	w["grid"].place(c, Vector2i(0, 0))
	w["grid"].place(e, Vector2i(4, 0))
	w["grid"].place(ally, Vector2i(5, 0))
	var s: Object = load("res://scripts/rules/effects/split_rays.gd").new()
	var r: Dictionary = s.spell_attack({"world": w}, c, e, {"name": "t", "bonus": 5, "kind": "ranged", "weapon": false, "spell": true,
		"damage": [{"dice": "1", "damage_type": "fire"}]})
	assert_true("무리 전술" in r["advantage"])


## 근접은 높이 1단계(1.5m)까지만 닿는다 — 긴 무기도 위아래는 늘지 않는다(감사 D-18, BG3).
func test_melee_height_limit() -> void:
	var w := make_world(["0122"])
	var f := make_creature({"team": "party", "abilities": {"str": 16}, "weapon_proficiencies": ["simple", "martial"]})
	var e := _foe()
	w["grid"].place(f, Vector2i(0, 0))
	w["grid"].place(e, Vector2i(1, 0))
	for wid: String in ["dagger", "glaive"]:
		var atk := Combat.build_weapon_attack(f, wid)
		assert_false(Combat.attack_context(w, f, e, atk).has("invalid"), "1단계 차는 닿는다")
	w["grid"].move_creature(e, Vector2i(2, 0))
	w["grid"].move_creature(f, Vector2i(0, 0))
	assert_true(Combat.attack_context(w, f, e, Combat.build_weapon_attack(f, "glaive")).has("invalid"), "2단계 위는 긴 무기도 못 닿는다")
	w["grid"].move_creature(f, Vector2i(1, 0))
	assert_false(Combat.attack_context(w, f, e, Combat.build_weapon_attack(f, "dagger")).has("invalid"), "1단계 아래서 위로는 닿는다")

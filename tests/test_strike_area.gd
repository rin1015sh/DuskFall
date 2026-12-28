extends "res://tests/test_case.gd"
## 무기로 여럿을 치는 행동의 미리보기(strike_area.gd): 칠한 칸 = 맞는 칸, 대상이 없어도 휘두를 쪽이 보인다. 사거리 선(aim_range.gd).

const Actions := preload("res://scripts/rules/actions.gd")
const AimRange := preload("res://scenes/battle/aim_range.gd")
const Features := preload("res://scripts/rules/features.gd")


func _axe() -> Node:
	return make_creature({"team": "party", "hp_max": 40, "abilities": {"str": 16}, "weapon_proficiencies": ["simple", "martial"],
		"weapon_sets": {"melee": {"main": "greataxe", "off": ""}, "ranged": {"main": ""}}})


func _foe(w: Dictionary, x: int, y: int) -> Node:
	var e := make_creature({"team": "enemy", "hp_max": 200, "ac_base": 5})
	w["grid"].place(e, Vector2i(x, y))
	return e


func test_cleave_preview_matches_hits() -> void:
	var w := make_world([".....", ".....", ".....", "....."])
	var f := _axe()
	w["grid"].place(f, Vector2i(1, 1))
	for c: Vector2i in [Vector2i(2, 1), Vector2i(2, 2), Vector2i(0, 1)]:
		_foe(w, c.x, c.y)
	f.reset_turn()
	var p: Dictionary = Actions.preview(w, f, "wa_sweep", Vector2i(2, 1))
	assert_true(p["valid"], str(p))
	assert_true(Vector2i(2, 2) in p["area"] and Vector2i(2, 1) in p["area"], "앞쪽 칸이 칠해진다")
	assert_false(Vector2i(0, 1) in p["area"], "등 뒤는 아니다")
	assert_false((p["shape"] as Dictionary).is_empty(), "테두리")
	assert_true("맞는 대상 2" in p["lines"], str(p["lines"]))
	var r: Dictionary = Actions.execute(w, f, "wa_sweep", Vector2i(2, 1))
	assert_true(r["ok"], str(r))
	assert_eq(r["cleave"].size(), 1, "미리보기와 같은 수")
	var empty: Dictionary = Actions.preview(w, f, "wa_sweep", Vector2i(1, 3))
	assert_false(empty["valid"])


func test_area_shows_without_target() -> void:
	var w := make_world([".....", ".....", "....."])
	var f := _axe()
	w["grid"].place(f, Vector2i(1, 1))
	f.reset_turn()
	var p: Dictionary = Actions.preview(w, f, "wa_sweep", Vector2i(4, 1))
	assert_false(p["valid"], "빈 칸은 칠 수 없다")
	assert_true(Vector2i(2, 1) in p.get("area", []), "휘두를 쪽은 보인다")


func test_melee_ring() -> void:
	var w := make_world(["....", "...."])
	var f := _axe()
	w["grid"].place(f, Vector2i(0, 0))
	assert_eq(AimRange.of(w, f, "act:attack"), 1)
	assert_eq(AimRange.of(w, f, "act:wa_sweep"), 1)
	f.weapon_sets["melee"] = {"main": "halberd", "off": ""}
	assert_eq(AimRange.of(w, f, "act:wa_sweep"), 2, "긴 무기는 두 칸")
	assert_eq(AimRange.of(w, f, "move"), 0)


func test_whirlwind_preview() -> void:
	var w := make_world([".....", ".....", "....."])
	var f := _axe()
	w["grid"].place(f, Vector2i(1, 1))
	_foe(w, 0, 0)
	_foe(w, 4, 0)
	var a: Dictionary = preload("res://scripts/rules/strike_area.gd").of(w, f, "feature:whirlwind_attack", Actions.def_of("feature:whirlwind_attack"), Vector2i(1, 1))
	assert_eq(a["cells"].size(), 8)
	assert_eq(a["foes"].size(), 1)

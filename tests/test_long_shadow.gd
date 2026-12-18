extends "res://tests/test_case.gd"
## 빛 민감(2026-12-18 — 황혼 그림자 long_shadow): 어떤 빛이든 밝은 칸이면 공격 불리, 어둑·어둠이면 없음.

const Combat := preload("res://scripts/rules/combat.gd")
const MonsterFactory := preload("res://scripts/rules/monster_factory.gd")


func _ctx(light: int) -> Dictionary:
	var w := make_world(["....."])
	var g: Node = w["grid"]
	for c in g.all_cells():
		g.set_base_light(c, light)
	var s: Node = own(MonsterFactory.spawn("long_shadow"))
	var p := make_creature({"team": "party"})
	g.place(s, Vector2i(1, 0))
	g.place(p, Vector2i(2, 0))
	assert_true(s.has_cap("light_sensitivity"), "특성이 능력 태그가 된다")
	return Combat.attack_context(w, s, p, {"kind": "melee"})


func test_bright_light_disadvantage() -> void:
	assert_true("빛 민감" in _ctx(GridWorldScript.Light.BRIGHT)["disadvantage"])


func test_dim_no_penalty() -> void:
	assert_false("빛 민감" in _ctx(GridWorldScript.Light.DIM)["disadvantage"])

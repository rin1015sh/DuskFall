extends "res://tests/test_case.gd"
## 이동 명령 고침(2026-11-30, changes.md): 시체는 이동·자리를 막지 않고(creature_at은 산 생물만, corpse_at = 시체),
## 세운 그림(상자·생물)의 윗부분을 눌러도 그 칸이 잡힌다(view3d.pick tall).

const V := preload("res://scenes/battle/view3d.gd")


func test_corpse_does_not_block() -> void:
	var w := make_world([".....", ".....", "....."])
	var g: Node = w["grid"]
	var a: Node = make_creature({"team": "party"})
	var foe: Node = make_creature({"team": "enemy"})
	g.place(a, Vector2i(0, 1))
	g.place(foe, Vector2i(2, 1))
	assert_eq(g.creature_at(Vector2i(2, 1)), foe, "산 적은 칸을 차지")
	foe.dead = true
	assert_eq(g.creature_at(Vector2i(2, 1)), null, "시체는 생물로 치지 않는다")
	assert_eq(g.creature_at(Vector2i(2, 1), true), foe, "with_dead면 시체도")
	assert_eq(g.corpse_at(Vector2i(2, 1)), foe, "corpse_at")
	var p: Dictionary = g.find_path(a, Vector2i(2, 1))
	assert_true(not p.is_empty(), "시체 칸까지 길이 있다")
	var p2: Dictionary = g.find_path(a, Vector2i(4, 1))
	assert_true(not p2.is_empty() and int(p2["cost"]) <= 4 * 5 + 5, "시체를 밟고 지나간다")


func test_pick_tall_props() -> void:
	var w := make_world([".....", ".....", ".....", ".....", "....."])
	var g: Node = w["grid"]
	# 칸 (2, 3) 바로 위 1유닛 높이를 지나 카메라 방향에서 오는 광선 — 바닥만 보면 뒤(북쪽) 칸이 잡힌다
	var ray: Array = V.ray_through(Vector3(2.5, 1.0, 3.5))
	var plain: Vector2i = V.pick(g, ray[0], ray[1])
	assert_true(plain.y < 3, "바닥만 보면 뒤 칸 %s" % plain)
	var hit: Vector2i = V.pick(g, ray[0], ray[1], {Vector2i(2, 3): 1.2})
	assert_eq(hit, Vector2i(2, 3), "서 있는 그림 높이를 치면 그 칸")

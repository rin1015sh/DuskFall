extends "res://tests/test_case.gd"
## 그림자 칸(shadow 플래그 — 빛에 묶인 생물은 밝아도 움직임, 광원 밝음이 지움)·깨지면 터지는 물체(burst) — 2026-12-18.

const Shadow := preload("res://scripts/rules/shadow.gd")
const MonsterFactory := preload("res://scripts/rules/monster_factory.gd")


func _world() -> Dictionary:
	var w := make_world([".......", "......."])
	for c in w["grid"].all_cells():
		w["grid"].set_base_light(c, GridWorldScript.Light.BRIGHT)
	return w


func test_shadow_cell_lets_light_bound_move() -> void:
	var w := _world()
	var g: Node = w["grid"]
	own(TurnManagerScript.new().setup(w))
	var m: Node = own(MonsterFactory.spawn("amber_wraith"))
	g.place(m, Vector2i(3, 0))
	g.set_flag(Vector2i(3, 0), "shadow", true)
	assert_false(Shadow.frozen_at(g, Vector2i(3, 0)), "그림자 칸은 밝아도 굳지 않는다")
	assert_true(Shadow.frozen_at(g, Vector2i(4, 0)), "그림자 밖 밝은 칸은 굳는다")
	w["turns"].begin_turn(m)
	assert_eq(int(m.turn["action"]), 1)
	g.light_sources.append({"id": "lamp", "cell": Vector2i(1, 0), "bright": 3, "dim": 0})
	assert_true(Shadow.frozen_at(g, Vector2i(3, 0)), "등잔 밝음이 그림자를 지운다")
	w["turns"].begin_turn(m)
	assert_eq(int(m.turn["action"]), 0)


func test_burst_object_damages_in_radius() -> void:
	var w := _world()
	var g: Node = w["grid"]
	var near := make_creature({"team": "enemy", "hp": 40, "max_hp": 40})
	var far := make_creature({"team": "enemy", "hp": 40, "max_hp": 40})
	g.place(near, Vector2i(2, 0))
	g.place(far, Vector2i(6, 1))
	g.place_object(Vector2i(1, 0), {"id": "sun_shard", "material": "glass", "hp": 1, "ac": 10,
		"burst": {"damage": "10", "damage_type": "radiant", "radius": 2}})
	w["surfaces"].break_object(Vector2i(1, 0))
	assert_true(g.object_at(Vector2i(1, 0)).is_empty(), "조각이 깨졌다")
	assert_eq(near.hp, 30, "반지름 안 — 전체 피해(내성 없음)")
	assert_eq(far.hp, 40, "반지름 밖은 무사")

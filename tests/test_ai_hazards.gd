extends "res://tests/test_case.gd"
## AI 위험 칸 돌아가기(2026-12-05): 멈출 칸뿐 아니라 실제로 걷는 길도 위험한 표면·구름을 피한다.

const AI := preload("res://scripts/ai/simple_ai.gd")
const Tactics := preload("res://scripts/ai/tactics.gd")


func _fire(g: Node, c: Vector2i) -> void:
	g.set_surface(c, {"id": "fire", "turns_left": -1, "source": null, "dc": 12})


## 위쪽 줄은 어려운 지형(돌아가면 비쌈), 가운데 줄은 불. 보통 길은 불을 지나지만 AI는 비싸도 위로 돌아간다.
func test_approach_walks_around_fire() -> void:
	var w := make_world(["..........", "..........", ".........."])
	var g: Node = w["grid"]
	for x in range(1, 9):
		g.set_flag(Vector2i(x, 0), "difficult")
		_fire(g, Vector2i(x, 1))
		g.set_flag(Vector2i(x, 2), "wall")
	var e := make_creature({"team": "enemy", "hp_max": 30})
	var p := make_creature({"team": "party", "hp_max": 30})
	g.place(e, Vector2i(0, 1))
	g.place(p, Vector2i(9, 1))
	e.reset_turn()
	var entered: Array = []
	var cb := func(c: Object, cell: Vector2i) -> void:
		if c == e:
			entered.append(cell)
	EventBus.on_enter_tile.connect(cb)
	AI._approach(w, e, p)
	EventBus.on_enter_tile.disconnect(cb)
	assert_true(g.cell_of(e) != Vector2i(0, 1), "움직였다")
	for cell: Vector2i in entered:
		assert_true(g.surface_id(cell) != "fire", "불 칸 %s를 지나지 않는다(지나간 칸 %s)" % [str(cell), str(entered)])
	assert_false(e.has_condition("burning"), "불붙지 않았다")


## 위험도: 내성 표면(얼음 넘어짐·마름쇠 피해)과 구름(악취 구름 중독)도 센다. 물·진흙 같은 무해한 표면은 0.
func test_danger_counts_save_surfaces_and_clouds() -> void:
	assert_true(Tactics.surface_danger("ice") > 0, "얼음(넘어짐)")
	assert_true(Tactics.surface_danger("caltrops") > 0, "마름쇠(피해)")
	assert_true(Tactics.surface_danger("acid") > 0, "산(AC −2)")
	assert_true(Tactics.surface_danger("fire") > 0, "불(연소)")
	assert_eq(Tactics.surface_danger("mud"), 0, "진흙은 안전")
	var w := make_world(["..."])
	var g: Node = w["grid"]
	g.set_cloud(Vector2i(1, 0), {"id": "stinking_cloud", "turns_left": -1, "source": null, "dc": 13})
	assert_true(Tactics.cell_danger(g, Vector2i(1, 0)) > 0, "악취 구름 칸")
	assert_eq(Tactics.cell_danger(g, Vector2i(0, 0)), 0, "빈 칸")


## 플레이어 이동(Combat.move — penalty 없음)은 그대로: 가장 싼 길.
func test_player_move_unchanged() -> void:
	var w := make_world(["....."])
	var g: Node = w["grid"]
	_fire(g, Vector2i(2, 0))
	var c := make_creature({"team": "party", "hp_max": 30})
	g.place(c, Vector2i(0, 0))
	c.reset_turn()
	var r: Dictionary = load("res://scripts/rules/combat.gd").move(w, c, Vector2i(4, 0))
	assert_true(r["ok"])
	assert_eq(g.cell_of(c), Vector2i(4, 0))

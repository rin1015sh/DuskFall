extends "res://tests/test_case.gd"
## 버티기(hold_out.gd)·차례 맞추기(sequences.gd) — 2026-12-24 월드 확장 장치 둘.

const Levers := preload("res://scripts/rules/levers.gd")


func _world(order: Array) -> Dictionary:
	var w := make_world(["........", "........"])
	w["flags"] = {}
	for i in order.size():
		w["grid"].place_object(Vector2i(i, 0), {"art": "lever.left", "lever": {"on": false,
			"links": [{"sequence": "bells", "step": order[i], "of": order.size(), "flag": "bells_right", "wrong": [{"flag": "bells_wrong", "do": "on"}]}]}})
	return w


func test_right_order_sets_flag() -> void:
	var w := _world([2, 1, 3])
	for x in [1, 0, 2]:
		Levers.pull(w, Vector2i(x, 0))
	assert_true(w["flags"].has("bells_right"), "1·2·3 차례")
	assert_false(w["flags"].has("bells_wrong"))


func test_wrong_order_resets_levers() -> void:
	var w := _world([1, 2, 3])
	Levers.pull(w, Vector2i(0, 0))
	var r := Levers.pull(w, Vector2i(2, 0))
	assert_true(w["flags"].has("bells_wrong"), "틀리면 wrong 연결")
	assert_eq(r["notes"], ["차례가 틀렸다 — 처음부터"])
	for x in 3:
		assert_false(Levers.is_on(w["grid"].object_at(Vector2i(x, 0))), "모두 되돌아감")
	for x in 3:
		Levers.pull(w, Vector2i(x, 0))
	assert_true(w["flags"].has("bells_right"), "처음부터 다시 맞추면 된다")


## 틀린 것이 1번이면 1번부터 이어 간다(모든 순열을 다 눌러 보지 않아도 된다)
func test_wrong_first_counts_as_first() -> void:
	var w := _world([1, 2, 3])
	Levers.pull(w, Vector2i(0, 0))
	Levers.pull(w, Vector2i(1, 0))
	Levers.pull(w, Vector2i(0, 0))
	assert_eq(int(w["counters"]["seq_bells"]["at"]), 1)
	Levers.pull(w, Vector2i(1, 0))
	Levers.pull(w, Vector2i(2, 0))
	assert_true(w["flags"].has("bells_right"))


## 버티기: 정한 라운드가 지나면 그 무리만 물러나고, 다른 적이 남으면 싸움은 이어진다. 다른 구역에는 아무 일도 없다.
func test_hold_ends_only_with_its_own_faction() -> void:
	const HoldOut := preload("res://scripts/rules/hold_out.gd")
	var b: Dictionary = preload("res://scripts/rules/world_builder.gd").build("drowned_bells", {"story": {"flags": {"db_tower_rung": true}, "dialogue_tags": {}, "party": []}})
	for n: Node in b["nodes"]:
		own(n)
	var w: Dictionary = b["world"]
	w["flags"] = {"db_tower_rung": true}
	var foes: Array = w["grid"].creatures().filter(func(c: Node) -> bool: return c.faction == "db_tower")
	assert_eq(foes.size(), 3)
	var other: Node = make_creature({"max_hp": 10})
	other.team = "enemy"
	other.faction = "someone_else"
	w["grid"].place(other, w["grid"].cell_of(foes[0]) + Vector2i(1, 1))
	var tm: Node = w["turns"]
	tm.start_combat("quarry", [], foes + [other])
	assert_true(HoldOut.entry(w).is_empty(), "다른 구역 싸움은 버티기가 아니다")
	tm.end_combat("defeat")
	assert_false(w["flags"].has("db_tower_held"), "지면 깃발이 서지 않는다")
	tm.start_combat("belfry", [], [other])
	tm.round_number = 5
	assert_true(HoldOut.round_start(w))
	assert_true(w["grid"].has_creature(other), "다른 무리는 남는다")
	assert_true(tm.in_combat, "남은 적이 있으면 싸움은 이어진다")
	assert_false(w["grid"].has_creature(foes[0]))

extends "res://tests/test_case.gd"
## 장치 세기 연결(2026-12-16 M9 — 거울 넷·가로등 일곱): 같은 id를 단 장치가 N개 켜지면 플래그.

const Levers := preload("res://scripts/rules/levers.gd")


func _world(n: int, need: int) -> Dictionary:
	var w := make_world(["........"])
	w["flags"] = {}
	for i in n:
		w["grid"].place_object(Vector2i(i, 0), {"art": "lever.left", "lever": {"on": false,
			"links": [{"count": "mirrors", "need": need, "flag": "mirrors_aligned"}]}})
	return w


func test_flag_after_all_on() -> void:
	var w := _world(4, 4)
	for i in 3:
		Levers.pull(w, Vector2i(i, 0))
	assert_false(w["flags"].has("mirrors_aligned"), "셋으로는 아직")
	var r := Levers.pull(w, Vector2i(3, 0))
	assert_true(w["flags"].has("mirrors_aligned"), "넷째에 켜진다")
	assert_eq(r["notes"], ["4/4"])


func test_same_device_counts_once() -> void:
	var w := _world(4, 4)
	for _k in 3:
		Levers.pull(w, Vector2i(0, 0))
		Levers.pull(w, Vector2i(0, 0))
	Levers.pull(w, Vector2i(0, 0))
	assert_eq(w["counters"]["mirrors"].size(), 1, "껐다 켜도 하나")
	assert_false(w["flags"].has("mirrors_aligned"))


func test_off_uncounts_but_flag_latches() -> void:
	var w := _world(2, 2)
	Levers.pull(w, Vector2i(0, 0))
	Levers.pull(w, Vector2i(0, 0))
	Levers.pull(w, Vector2i(1, 0))
	assert_false(w["flags"].has("mirrors_aligned"), "꺼진 것은 빠진다")
	Levers.pull(w, Vector2i(0, 0))
	assert_true(w["flags"].has("mirrors_aligned"))
	Levers.pull(w, Vector2i(1, 0))
	assert_true(w["flags"].has("mirrors_aligned"), "한 번 켜지면 남는다")

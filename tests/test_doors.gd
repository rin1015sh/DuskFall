extends "res://tests/test_case.gd"
## 문(BG3식 — scripts/rules/doors.gd, 결정 기록 5_exploration.md 2026-12-14):
## 닫힌 문은 시야를 막고, 잠긴 문만 이동을 막고, 잠기지 않은 닫힌 문은 들어서면 열린다.

const Doors := preload("res://scripts/rules/doors.gd")
const Interact := preload("res://scripts/rules/interact.gd")

const DOOR := Vector2i(2, 1)


## 가운데 세로 벽에 문 하나: (2,1).
func _world(locked: bool = false) -> Dictionary:
	var w := make_world(["..#..", ".....", "..#.."])
	var g: Node = w["grid"]
	g.set_flag(DOOR, "wall", false)
	var o := {"id": "door", "material": "wood", "hp": 18, "ac": 15,
		"door": {"open": false, "art_closed": "doorway.wood", "art_open": "doorway.open", "art_locked": "locked_door.wood_chained"}}
	if locked:
		o["lock"] = {"dc": 15, "key": "door_key", "locked": true}
	g.place_object(DOOR, o)
	Doors.sync(g, DOOR)
	return w


func test_closed_door_blocks_sight_not_path() -> void:
	var w := _world()
	var g: Node = w["grid"]
	assert_false(g.has_line_of_sight(Vector2i(0, 1), Vector2i(4, 1)), "닫힌 문은 시야를 막는다")
	assert_false(g.blocks_movement(DOOR), "잠기지 않은 닫힌 문은 길을 막지 않는다(들어서면 열림)")
	assert_eq(g.object_at(DOOR)["art"], "doorway.wood")
	var p := make_creature({"team": "party"})
	g.place(p, Vector2i(0, 1))
	var path: Dictionary = g.find_path(p, Vector2i(4, 1))
	assert_false(path.is_empty(), "문 너머로 길이 난다")


func test_entering_opens_door() -> void:
	var w := _world()
	var g: Node = w["grid"]
	var e := make_creature({"team": "enemy"})
	g.place(e, Vector2i(1, 1))
	g.move_creature(e, DOOR)
	assert_true(Doors.is_open(g.object_at(DOOR)), "적도 들어서면 문을 연다")
	assert_true(g.has_line_of_sight(Vector2i(0, 1), Vector2i(4, 1)), "열린 문은 시야를 막지 않는다")
	assert_eq(g.object_at(DOOR)["art"], "doorway.open")


func test_toggle_adjacent_and_doorway_blocked() -> void:
	var w := _world()
	var g: Node = w["grid"]
	var p := make_creature({"team": "party"})
	g.place(p, Vector2i(0, 1))
	assert_false(Doors.toggle(g, DOOR, p)["ok"], "옆 칸이 아니면 못 연다")
	g.move_creature(p, Vector2i(1, 1))
	assert_true(Doors.toggle(g, DOOR, p)["ok"])
	assert_true(Doors.is_open(g.object_at(DOOR)))
	var q := make_creature({"team": "party"})
	g.place(q, DOOR)
	assert_false(Doors.set_open(g, DOOR, false, p)["ok"], "문간에 누가 있으면 못 닫는다")
	g.move_creature(q, Vector2i(3, 1))
	assert_true(Doors.set_open(g, DOOR, false, p)["ok"])
	assert_false(g.has_line_of_sight(Vector2i(0, 1), Vector2i(4, 1)), "다시 닫으면 시야가 막힌다")


func test_locked_door_blocks_until_unlocked() -> void:
	var w := _world(true)
	var g: Node = w["grid"]
	assert_true(g.blocks_movement(DOOR), "잠긴 문은 이동을 막는다")
	assert_eq(g.object_at(DOOR)["art"], "locked_door.wood_chained")
	var p := make_creature({"team": "party"})
	g.place(p, Vector2i(1, 1))
	assert_false(Doors.toggle(g, DOOR, p)["ok"], "잠긴 문은 열 수 없다")
	Interact.give(w, "door_key", 1, p)
	assert_true(Interact.open_lock(w, p, DOOR)["key"])
	assert_false(g.blocks_movement(DOOR), "잠금이 풀리면 지나갈 수 있다")
	assert_false(Doors.is_open(g.object_at(DOOR)), "잠금만 풀리고 문은 닫힌 채")
	assert_eq(g.object_at(DOOR)["art"], "doorway.wood")
	assert_false(g.has_line_of_sight(Vector2i(0, 1), Vector2i(4, 1)))


func test_broken_door_clears_sight() -> void:
	var w := _world(true)
	var g: Node = w["grid"]
	w["surfaces"].break_object(DOOR)
	assert_true(g.object_at(DOOR).is_empty())
	assert_false(g.blocks_movement(DOOR), "부서진 문은 길을 막지 않는다")
	assert_true(g.has_line_of_sight(Vector2i(0, 1), Vector2i(4, 1)), "부서진 문은 시야를 막지 않는다")

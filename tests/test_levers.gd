extends "res://tests/test_case.gd"
## 레버(BG3식 — scripts/rules/levers.gd, 결정 기록 5_exploration.md 2026-12-14):
## 옆 칸에서 당김, 문 여닫기(잠금도 풀림)·함정 해제/장전·세계 플래그, 두 번 당기면 원래대로.

const Doors := preload("res://scripts/rules/doors.gd")
const Levers := preload("res://scripts/rules/levers.gd")

const DOOR := Vector2i(2, 1)
const LEVER := Vector2i(0, 0)


func _world() -> Dictionary:
	var w := make_world(["..#..", ".....", "..#.."])
	var g: Node = w["grid"]
	g.set_flag(DOOR, "wall", false)
	g.place_object(DOOR, {"id": "gate", "lock": {"dc": 30, "key": "", "locked": true},
		"door": {"open": false, "art_closed": "doorway.portcullis", "art_open": "doorway.portcullis_up"}})
	Doors.sync(g, DOOR)
	w["traps"] = [{"id": "vent", "cell": [4, 1], "state": "armed", "effects": []}]
	g.place_object(LEVER, {"id": "lever", "lever": {"on": false, "links": [{"door": [2, 1]}, {"trap": "vent"}, {"flag": "gate_open"}]}})
	Levers.sync(g, LEVER)
	return w


func test_lever_art_and_adjacent_only() -> void:
	var w := _world()
	var g: Node = w["grid"]
	assert_eq(g.object_at(LEVER)["art"], "lever.left", "기본 그림")
	var p := make_creature({"team": "party"})
	g.place(p, Vector2i(3, 1))
	assert_false(Levers.pull(w, LEVER, p)["ok"], "멀면 못 당긴다(원거리 불가)")
	assert_false(Levers.is_on(g.object_at(LEVER)))


func test_pull_applies_links_and_back() -> void:
	var w := _world()
	var g: Node = w["grid"]
	var p := make_creature({"team": "party"})
	g.place(p, Vector2i(1, 0))
	assert_true(g.blocks_movement(DOOR), "잠긴 쇠살문은 막는다")
	var r := Levers.pull(w, LEVER, p)
	assert_true(r["ok"])
	assert_true(Levers.is_on(g.object_at(LEVER)))
	assert_eq(g.object_at(LEVER)["art"], "lever.right")
	assert_true(Doors.is_open(g.object_at(DOOR)), "레버는 잠긴 문도 연다")
	assert_false(g.blocks_movement(DOOR))
	assert_true(g.has_line_of_sight(Vector2i(0, 1), Vector2i(4, 1)))
	assert_eq(w["traps"][0]["state"], "disarmed", "함정이 멈춘다")
	assert_true(w["flags"].has("gate_open"), "세계 플래그가 켜진다")
	Levers.pull(w, LEVER, p)
	assert_false(Doors.is_open(g.object_at(DOOR)), "다시 당기면 닫힌다")
	assert_eq(w["traps"][0]["state"], "armed", "함정이 다시 장전된다")
	assert_false(w["flags"].has("gate_open"), "플래그가 꺼진다")


func test_spent_trap_untouched_and_doorway_blocked() -> void:
	var w := _world()
	var g: Node = w["grid"]
	w["traps"][0]["state"] = "spent"
	Levers.pull(w, LEVER)
	assert_eq(w["traps"][0]["state"], "spent", "이미 발동한 함정은 그대로")
	var q := make_creature({"team": "party"})
	g.place(q, DOOR)
	var r := Levers.pull(w, LEVER)
	assert_true(r["ok"], "레버는 당겨진다")
	assert_true(Doors.is_open(g.object_at(DOOR)), "문간에 누가 있으면 문은 닫히지 않는다")
	assert_true(str(r["notes"]).contains("문간"))


## 전투에서 언 사람도 탐험 시간이 한 번(6초) 가면 풀려 장치를 다룬다(호박 평원 왕실 등잔 — 2026-12-25)
func test_frozen_thaws_and_pulls() -> void:
	var w := _world()
	var p := make_creature({"team": "party"})
	w["grid"].place(p, Vector2i(1, 0))
	p.apply_condition("wet")
	p.apply_condition("chilled")
	assert_true(p.has_condition("frozen"))
	assert_eq(Levers.why_not(w, LEVER, p), "행동할 수 없다", "언 동안에는 못 다룬다")
	var tm: Node = own(load("res://scripts/rules/turn_manager.gd").new())
	tm.world = w
	tm.tick()
	assert_eq(Levers.why_not(w, LEVER, p), "", "6초 뒤에는 다룬다")

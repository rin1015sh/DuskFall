extends "res://tests/test_case.gd"
## 압력판·숨은 통로(BG3식 — scripts/rules/plates.gd·secrets.gd·devices.gd, 결정 기록 5_exploration.md 2026-12-14):
## 판은 생물·시체·무거운 물체가 누름(hold = 올라가 있는 동안), 숨은 것은 함정처럼 자동 지각, 숨은 통로는 찾기 전 벽·찾으면 문.

const Doors := preload("res://scripts/rules/doors.gd")
const Plates := preload("res://scripts/rules/plates.gd")
const Secrets := preload("res://scripts/rules/secrets.gd")

const DOOR := Vector2i(2, 1)
const PLATE := Vector2i(0, 2)


func _world(hold: bool = true) -> Dictionary:
	var w := make_world(["..#..", "..#..", "..#.."])
	var g: Node = w["grid"]
	g.set_flag(DOOR, "wall", false)
	g.place_object(DOOR, {"id": "gate", "door": {"open": false}})
	Doors.sync(g, DOOR)
	w["plates"] = [{"id": "p", "cell": [PLATE.x, PLATE.y], "hold": hold, "links": [{"door": [DOOR.x, DOOR.y]}, {"flag": "pressed"}]}]
	return w


func test_hold_plate_opens_while_standing() -> void:
	var w := _world()
	var g: Node = w["grid"]
	var c := make_creature({"team": "party"})
	g.place(c, Vector2i(0, 0))
	Plates.update(w)
	assert_false(Doors.is_open(g.object_at(DOOR)), "아무도 없으면 그대로")
	g.move_creature(c, Vector2i(0, 1))
	g.move_creature(c, PLATE)
	Plates.update(w)
	assert_true(w["plates"][0]["down"], "올라서면 눌린다")
	assert_true(Doors.is_open(g.object_at(DOOR)), "연결된 문이 열린다")
	assert_true(w["flags"].has("pressed"))
	g.move_creature(c, Vector2i(1, 2))
	Plates.update(w)
	assert_false(w["plates"][0]["down"], "내려오면 올라온다")
	assert_false(Doors.is_open(g.object_at(DOOR)), "문이 닫힌다")
	assert_false(w["flags"].has("pressed"))


func test_latch_plate_stays_down() -> void:
	var w := _world(false)
	var g: Node = w["grid"]
	var c := make_creature({"team": "enemy"})
	g.place(c, PLATE)
	Plates.update(w)
	g.move_creature(c, Vector2i(1, 2))
	Plates.update(w)
	assert_true(w["plates"][0]["down"], "한 번 눌리면 고정(적도 누른다)")
	assert_true(Doors.is_open(g.object_at(DOOR)))


func test_heavy_objects_and_corpses_press() -> void:
	var w := _world()
	var g: Node = w["grid"]
	g.place_object(PLATE, {"id": "pile", "dropped": true, "blocks_movement": false, "loot": {}, "weight_kg": 1.0})
	Plates.update(w)
	assert_false(w["plates"][0].get("down", false), "가벼운 물건은 못 누른다")
	g.place_object(PLATE, {"id": "pile", "dropped": true, "blocks_movement": false, "loot": {}, "weight_kg": 8.0})
	Plates.update(w)
	assert_true(w["plates"][0]["down"], "무거운 물건은 누른다(%.0fkg↑)" % Plates.PLATE_KG)
	g.place_object(PLATE, {"id": "crate"})
	Plates.update(w)
	assert_true(w["plates"][0]["down"], "길을 막는 큰 물체도 누른다")
	g.remove_object(PLATE)
	Plates.update(w)
	assert_false(w["plates"][0]["down"], "치우면 올라온다")
	var body := make_creature({"team": "enemy"})
	g.place(body, PLATE)
	body.dead = true
	Plates.update(w)
	assert_true(w["plates"][0]["down"], "시체도 누른다")


func test_hidden_plate_perception_once_per_character() -> void:
	var w := _world()
	var g: Node = w["grid"]
	w["plates"][0]["dc_find"] = 40
	assert_eq(Plates.art_of(w["plates"][0]), "", "숨은 판은 그리지 않는다")
	var c := make_creature({"team": "party"})
	g.place(c, Vector2i(1, 0))
	Plates.on_party_enter(w, c)
	assert_false(w["plates"][0].get("found", false), "DC 40은 못 찾는다")
	assert_true(w["plates"][0]["checked"].has(c.name), "캐릭터마다 한 번만 굴린다")
	w["plates"][0]["dc_find"] = 1
	Plates.on_party_enter(w, c)
	assert_false(w["plates"][0].get("found", false), "같은 캐릭터는 다시 굴리지 않는다")
	var d := make_creature({"team": "party"})
	d.name = "scout_b"
	g.place(d, Vector2i(1, 1))
	Plates.on_party_enter(w, d)
	assert_true(w["plates"][0]["found"], "다른 캐릭터는 굴린다")
	assert_eq(Plates.art_of(w["plates"][0]), "pressure_plate.up")


func test_secret_passage_hidden_then_found() -> void:
	var w := make_world([".....", "..#..", "....."])
	var g: Node = w["grid"]
	var cell := Vector2i(2, 1)
	w["secrets"] = [{"id": "s", "cell": [2, 1], "dc_find": 40}]
	Secrets.hide_all(g, w["secrets"])
	assert_true(g.has_flag(cell, "wall"), "찾기 전엔 벽")
	var c := make_creature({"team": "party"})
	g.place(c, Vector2i(1, 1))
	Secrets.on_party_enter(w, c)
	assert_true(g.has_flag(cell, "wall"), "못 찾으면 그대로 벽")
	w["secrets"][0]["dc_find"] = 1
	var d := make_creature({"team": "party"})
	d.name = "scout_b"
	g.place(d, Vector2i(3, 1))
	Secrets.on_party_enter(w, d)
	assert_true(w["secrets"][0]["found"])
	assert_false(g.has_flag(cell, "wall"), "찾으면 벽이 걷힌다")
	assert_true(Doors.is_door(g.object_at(cell)), "숨은 문이 드러난다")
	assert_eq(g.object_at(cell)["art"], "secret_panel.closed")
	assert_true(g.has_flag(cell, "blocks_sight"), "닫힌 문은 시야를 막는다")
	assert_false(g.blocks_movement(cell), "문처럼 지나갈 수 있다")
	assert_true(Doors.set_open(g, cell, true, d)["ok"], "옆 칸에서 연다")
	assert_eq(g.object_at(cell)["art"], "secret_panel.open")


func test_device_link_reveals_unfound_secret_and_reload() -> void:
	var w := make_world([".....", "..#..", "....."])
	var g: Node = w["grid"]
	var cell := Vector2i(2, 1)
	w["secrets"] = [{"id": "s", "cell": [2, 1], "dc_find": 40}]
	Secrets.hide_all(g, w["secrets"])
	w["plates"] = [{"id": "p", "cell": [0, 0], "hold": false, "links": [{"door": [2, 1]}]}]
	var c := make_creature({"team": "party"})
	g.place(c, Vector2i(0, 0))
	Plates.update(w)
	assert_false(g.has_flag(cell, "wall"), "장치 연결은 찾지 않아도 드러낸다")
	assert_true(Doors.is_open(g.object_at(cell)), "그리고 연다")
	# 다시 지은 맵(불러오기·맵 이동): 벽으로 돌아갔다가 apply_found가 다시 드러냄
	g.set_flag(cell, "wall", true)
	Secrets.apply_found(w)
	assert_false(g.has_flag(cell, "wall"))
	assert_true(Doors.is_open(g.object_at(cell)), "저장된 문 상태 그대로")

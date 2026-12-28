extends "res://tests/test_case.gd"
## 큰 지도: 가 본 칸 기록·길잡이 지점·빠른 이동(scripts/rules/map_reveal.gd, 지도 창 scenes/ui/map_window.gd).

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Travel := preload("res://scripts/rules/travel.gd")
const MapReveal := preload("res://scripts/rules/map_reveal.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")


func _own_all(b: Dictionary) -> void:
	for n: Node in b["nodes"]:
		own(n)


func _row(n: int) -> String:
	var s := ""
	for i in n:
		s += "."
	return s


func test_reveal_around_party_and_keeps_record() -> void:
	var rows: Array = []
	for i in 10:
		rows.append(_row(40))
	var w := make_world(rows)
	w["map_id"] = "t"
	var c := make_creature()
	w["grid"].place(c, Vector2i(2, 5))
	w["party"] = [c]
	assert_true(MapReveal.update(w), "처음엔 둘레가 드러난다")
	assert_true(MapReveal.is_explored(w, Vector2i(2 + MapReveal.RADIUS, 5)))
	assert_false(MapReveal.is_explored(w, Vector2i(30, 5)), "멀리는 아직")
	assert_false(MapReveal.update(w), "안 움직이면 그대로")
	var before := MapReveal.count(w)
	w["grid"].move_creature(c, Vector2i(25, 5))
	MapReveal.update(w)
	assert_true(MapReveal.is_explored(w, Vector2i(30, 5)))
	assert_true(MapReveal.count(w) > before)
	# 저장값(base64)만으로 같은 기록이 되살아난다(저장·맵 이동이 들고 가는 것은 explored)
	var w2 := {"grid": w["grid"], "map_id": "t", "explored": w["explored"].duplicate()}
	assert_eq(MapReveal.count(w2), MapReveal.count(w))
	assert_true("explored" in SaveGame.WORLD_KEYS and "waypoints_found" in SaveGame.WORLD_KEYS)
	assert_true("explored" in Travel.CARRY and "waypoints_found" in Travel.CARRY)


func test_waypoints_found_nearby_and_fast_travel_same_map() -> void:
	var b := WorldBuilder.build("ashbrook_vale")
	_own_all(b)
	var w: Dictionary = b["world"]
	MapReveal.update(w)
	assert_true(MapReveal.found(w, "ashbrook_vale", "vale_gate"), "시작 자리 옆 길잡이 지점")
	assert_false(MapReveal.found(w, "ashbrook_vale", "farm_lane"))
	var list := MapReveal.travel_targets(w)
	assert_eq(list.size(), 1)
	assert_eq(list[0]["id"], "vale_gate")
	assert_eq(MapReveal.blocked_reason(w), "", "적이 안 보면 갈 수 있다")
	MapReveal.teleport(w, Vector2i(52, 106))
	var g: Node = w["grid"]
	for c: Node in b["party"]:
		assert_true(g.distance(g.cell_of(c), Vector2i(52, 106)) <= 2, "파티가 그 둘레로")
	assert_true(MapReveal.found(w, "ashbrook_vale", "farm_lane"), "도착하면 그 지점도 찾는다")
	w["turns"].in_combat = true
	assert_eq(MapReveal.blocked_reason(w), "in_combat")
	w["turns"].in_combat = false
	load("res://scripts/rules/spellcasting.gd").instances.clear()


func test_blocked_when_enemy_watches() -> void:
	var w := make_world(["......"])
	w["map_id"] = "t"
	var p := make_creature()
	p.team = "party"
	var e := make_creature()
	e.team = "enemy"
	w["grid"].place(p, Vector2i(0, 0))
	w["grid"].place(e, Vector2i(3, 0))
	w["party"] = [p]
	assert_eq(MapReveal.blocked_reason(w), "enemy_near")
	var far := make_world([_row(20)])
	far["map_id"] = "t"
	far["grid"].place(p, Vector2i(0, 0))
	far["grid"].place(e, Vector2i(10, 0))
	far["party"] = [p]
	assert_eq(MapReveal.blocked_reason(far), "", "멀리서 보기만 하는 적은 막지 않는다")
	e.awareness[p] = {"state": "suspicious", "last": Vector2i(0, 0)}
	assert_eq(MapReveal.blocked_reason(far), "enemy_near", "알아챈 적은 멀어도 막는다")
	w["grid"].remove(p)
	w["grid"].remove(e)
	w = far
	e.dead = true
	assert_eq(MapReveal.blocked_reason(w), "")


func test_fast_travel_to_other_map_waypoint() -> void:
	var b := WorldBuilder.build("ashbrook_vale")
	_own_all(b)
	var w: Dictionary = b["world"]
	var party: Array = b["party"]
	w["waypoints_found"] = {"camp": ["camp_fire"]}
	var carry := Travel.leave(w)
	for c: Node in party:
		w["grid"].remove(c)
	var camp := Travel.enter("camp", party, carry, "wp:camp_fire")
	_own_all(camp)
	var g: Node = camp["world"]["grid"]
	var at: Array = RulesDB.get_entry("map", "camp")["waypoints"][0]["cell"]
	assert_true(g.distance(g.cell_of(party[0]), Vector2i(int(at[0]), int(at[1]))) <= 1, "길잡이 지점 자리에 내린다")
	assert_true(MapReveal.found(camp["world"], "camp", "camp_fire"), "찾은 기록이 맵을 넘어간다")
	load("res://scripts/rules/spellcasting.gd").instances.clear()

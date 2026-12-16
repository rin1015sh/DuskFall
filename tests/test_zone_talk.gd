extends "res://tests/test_case.gd"
## 구역 진입 대화(2026-12-16): 대화 데이터 on_enter — 새로 들어설 때만, once·npc·requires, 동료가 상대면 다른 파티원이 말한다.

const ZoneTalk := preload("res://scripts/rules/zone_talk.gd")


## 0~3열은 밖, 4~7열은 zone 구역
func _world(map_id: String, zone: String, names: Array) -> Dictionary:
	var w := make_world(["........", "........"])
	w["map_id"] = map_id
	for x in range(4, 8):
		for y in 2:
			w["grid"].add_zone(Vector2i(x, y), zone)
	var party: Array = []
	for i in names.size():
		var c := make_creature({"team": "party"})
		c.name = names[i]
		w["grid"].place(c, Vector2i(i, 0))
		party.append(c)
	w["party"] = party
	return w


func _step(w: Dictionary, c: Node, cell: Vector2i) -> void:
	w["grid"].move_creature(c, cell)
	ZoneTalk.on_party_enter(w, c, cell)


func test_threshold_fires_on_entering_and_again_after_leaving() -> void:
	var w := _world("vartan_march", "border", ["hero"])
	w["flags"] = {"act1_refugees_saved": true}
	var hero: Node = w["party"][0]
	_step(w, hero, Vector2i(1, 0))
	assert_false(w.has("pending_dialogue"), "첫 걸음은 기준만 잡는다")
	_step(w, hero, Vector2i(4, 0))
	assert_eq(w.get("pending_dialogue", {}).get("id", ""), "border_threshold")
	assert_true(w["pending_dialogue"]["speaker"] == hero)
	w.erase("pending_dialogue")
	_step(w, hero, Vector2i(5, 0))
	assert_false(w.has("pending_dialogue"), "구역 안에서 걷는 것은 들어섬이 아니다")
	_step(w, hero, Vector2i(3, 0))
	_step(w, hero, Vector2i(4, 1))
	assert_eq(w.get("pending_dialogue", {}).get("id", ""), "border_threshold", "once false — 나갔다 오면 다시")
	w.erase("pending_dialogue")
	w["flags"]["act2_started"] = true
	_step(w, hero, Vector2i(3, 0))
	_step(w, hero, Vector2i(4, 0))
	assert_false(w.has("pending_dialogue"), "넘은 뒤엔 없다(requires)")


func test_threshold_needs_act1_branch() -> void:
	var w := _world("vartan_march", "border", ["hero"])
	var hero: Node = w["party"][0]
	_step(w, hero, Vector2i(1, 0))
	_step(w, hero, Vector2i(4, 0))
	assert_false(w.has("pending_dialogue"), "1막 갈래(B1-1) 전에는 열리지 않는다")


func test_once_and_npc_alive() -> void:
	var w := _world("ember_road", "ambush", ["hero"])
	var hero: Node = w["party"][0]
	_step(w, hero, Vector2i(1, 0))
	_step(w, hero, Vector2i(4, 0))
	assert_false(w.has("pending_dialogue"), "상대(sayra)가 없으면 열리지 않는다")
	var sayra := make_creature({"team": "enemy"})
	sayra.name = "sayra"
	w["grid"].place(sayra, Vector2i(7, 1))
	_step(w, hero, Vector2i(3, 0))
	_step(w, hero, Vector2i(4, 0))
	assert_eq(w.get("pending_dialogue", {}).get("id", ""), "ashcloak_ambush")
	assert_true(w["pending_dialogue"]["npc"] == sayra)
	assert_true(w["flags"].has("seen_ashcloak_ambush"))
	w.erase("pending_dialogue")
	_step(w, hero, Vector2i(3, 0))
	_step(w, hero, Vector2i(4, 0))
	assert_false(w.has("pending_dialogue"), "once — 한 번만")


func test_follower_entering_occupied_zone_does_not_refire() -> void:
	var w := _world("vartan_march", "border", ["hero", "mate"])
	w["flags"] = {"act1_refugees_given": true}
	var hero: Node = w["party"][0]
	var mate: Node = w["party"][1]
	_step(w, hero, Vector2i(2, 0))
	_step(w, hero, Vector2i(4, 0))
	assert_true(w.has("pending_dialogue"))
	w.erase("pending_dialogue")
	_step(w, mate, Vector2i(4, 1))
	assert_false(w.has("pending_dialogue"), "파티가 이미 들어선 구역")


func test_companion_as_npc_other_member_speaks() -> void:
	var w := _world("seventh_gate", "square", ["torvan", "hero"])
	w["flags"] = {"act2_started": true}
	var t: Node = w["party"][0]
	_step(w, t, Vector2i(2, 0))
	_step(w, t, Vector2i(4, 0))
	assert_eq(w.get("pending_dialogue", {}).get("id", ""), "torvan_rine")
	assert_true(w["pending_dialogue"]["npc"] == t)
	assert_true(w["pending_dialogue"]["speaker"] == w["party"][1], "토르방이 상대 — 다른 파티원이 말한다")

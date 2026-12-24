extends "res://tests/test_case.gd"
## 호박 평원(amber_fields, 2026-12-18 — 황혼낙하 2막 허브 1차): 경계를 넘으면 들어오고, 거점·추격·구덩이가 1막 결과를 따른다.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Shadow := preload("res://scripts/rules/shadow.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")


func _built(flags: Dictionary = {}) -> Dictionary:
	var b := WorldBuilder.build("amber_fields", {"story": {"flags": flags, "dialogue_tags": {}, "party": [], "gone": {}}})
	for n: Node in b.get("nodes", []):
		own(n)
	own(b["world"]["grid"])
	return b["world"]


func _names(w: Dictionary) -> Array:
	return w["grid"].creatures().map(func(c: Node) -> String: return str(c.name))


func _by_id(w: Dictionary, id: String) -> Node:
	for c: Node in w["grid"].creatures():
		if str(c.name) == id:
			return c
	return null


func test_border_crossing_travels_here() -> void:
	var d: Dictionary = RulesDB.get_entry("dialogue", "border_threshold")
	var found := false
	for n: Dictionary in d["nodes"]:
		for e: Dictionary in n.get("effects", []):
			if e["type"] == "travel":
				found = true
				assert_eq(e["to"], "amber_fields")
				var ids: Array = RulesDB.get_entry("map", "amber_fields")["spawns"].map(func(s: Dictionary) -> String: return str(s["id"]))
				assert_true(str(e["spawn"]) in ids, "들어오는 자리")
	assert_true(found, "경계 넘기 선택지가 맵을 옮긴다")


func test_foothold_follows_tithe_choice() -> void:
	var saved := _names(_built({"act1_refugees_saved": true}))
	assert_true("halda" in saved and "ose" in saved, "구했으면 물방앗간에 피난민")
	assert_false("orel" in saved)
	var given := _names(_built({"act1_refugees_given": true}))
	assert_true("orel" in given, "넘겼으면 출장 수도원에 오렐")
	assert_false("halda" in given)


func test_ashcloak_hunt_by_ember_road_result() -> void:
	assert_true("hunt_scout_0" in _names(_built({"ashcloak_fled": true})))
	assert_false("hunt_avenger_0" in _names(_built({"ashcloak_fled": true})))
	assert_true("hunt_avenger_0" in _names(_built({"ashcloak_slain": true})))
	var truce := _built({"ashcloak_truce": true})
	assert_true("crater_ally_0" in _names(truce) and not "crater_scout_0" in _names(truce), "휴전이면 구덩이 정찰병은 중립")


func test_crater_wraiths_stand_in_shadow_and_shards_burst() -> void:
	var w := _built()
	var g: Node = w["grid"]
	for i in 4:
		var wr := _by_id(w, "crater_wraith_%d" % i)
		assert_false(Shadow.frozen_at(g, g.cell_of(wr)), "구덩이 망령 %d은 그림자 칸 — 움직인다" % i)
	var a := _by_id(w, "field_wraith_a_0")
	assert_false(Shadow.frozen_at(g, g.cell_of(a)), "들판 망령도 그림자 칸")
	var shard: Dictionary = g.object_at(Vector2i(104, 44))
	assert_eq(shard.get("burst", {}).get("damage_type", ""), "radiant", "해 조각은 깨지면 광휘 폭발")


## 2차 동쪽 왕도(2026-12-22): 등불 길 → 성문은 걸어서 닿고 언덕(점등인)을 지난다. 윗길·도랑길은 정면과 다른 높이.
func test_royal_road_climbs_through_hill_to_gate() -> void:
	var w := _built()
	var g: Node = w["grid"]
	var hero := _by_id(w, "fighter")
	var walk := func(a: Vector2i, b: Vector2i) -> Array:
		g.move_creature(hero, a)
		return g.find_path(hero, b).get("path", [])
	var path: Array = walk.call(Vector2i(108, 75), Vector2i(150, 64))
	assert_false(path.is_empty(), "성문 앞까지 걸어서 닿는다")
	assert_true(path.any(func(c: Vector2i) -> bool: return "hill" in g.zones(c)), "언덕 구역을 지난다")
	assert_true("calledan_gate" in g.zones(Vector2i(150, 64)))
	assert_false(walk.call(Vector2i(122, 77), Vector2i(135, 70)).is_empty(), "윗길")
	assert_false(walk.call(Vector2i(122, 77), Vector2i(148, 85)).is_empty(), "도랑길")
	assert_true(g.height(Vector2i(135, 70)) - g.height(Vector2i(135, 77)) >= 2, "윗길은 고지")
	assert_true(g.height(Vector2i(135, 77)) - g.height(Vector2i(135, 84)) >= 2, "도랑은 저지")


func test_calledan_gate_opens_only_when_the_wick_is_known() -> void:
	for f: Array in [[{}, ["shut", "wait"]], [{"knows_wick": true}, ["cross", "wait"]]]:
		_check_gate(f[0], f[1])


func _check_gate(flags: Dictionary, want: Array) -> void:
	var world := {"flags": flags, "dialogue_tags": {}, "party": []}
	var d: Dictionary = RulesDB.get_entry("dialogue", "calledan_threshold")
	var open: Array = []
	for o: Dictionary in d["nodes"][0]["options"]:
		if Dialogue.requires_met(world, o.get("requires", [])):
			open.append(str(o["goto"]))
	assert_eq(open, want)


## 2차 4단계(2026-12-23): 페란은 오르소가 있든 없든 말을 걸 수 있고, 새벽 조각은 물건으로도 남는다(팔 수 없음).
func test_feran_waits_and_dawn_shard_is_an_item() -> void:
	var w := _built()
	var f := _by_id(w, "feran")
	assert_true(f != null and "feran" in w["grid"].zones(w["grid"].cell_of(f)), "페란은 제 구역에")
	assert_eq(str(f.get_meta("dialogue", "")), "orso_toll")
	assert_false(load("res://scripts/rules/shop.gd").sellable("dawn_shard"), "값이 없어 팔 수 없다")
	var hero := _by_id(w, "fighter")
	w["party"] = [hero]
	for ex: Dictionary in w["examines"]:
		if ex["id"] == "fallen_sunshard":
			load("res://scripts/rules/interact.gd").examine(w, hero, ex, {"result": {"success": true}})
	assert_eq(load("res://scripts/rules/interact.gd").count(w, "dawn_shard"), 1)
	assert_true(w["dialogue_tags"].has("has_dawn_shard"), "리네 앞 선택지도 열린다")


## 왕도 매복 [2-18]: 앞선 선택에 따라 한 무리만 선다. 한 무리를 물리친 뒤 이야기가 바뀌어도 둘째 매복은 없다.
func test_royal_road_ambush_follows_choices() -> void:
	var groups := func(flags: Dictionary) -> Array:
		var out := {}
		for n: String in _names(_built(flags)):
			if n.begins_with("rr_"):
				out[n.get_slice("_", 1)] = int(out.get(n.get_slice("_", 1), 0)) + 1
		return [out.keys(), out.values()]
	assert_eq(groups.call({}), [["hound"], [3]])
	assert_eq(groups.call({"house_kept_freed": true, "ashcloak_slain": true}), [["house"], [5]], "저녁의 집이 먼저")
	assert_eq(groups.call({"ashcloak_slain": true}), [["ashcloak"], [6]])
	assert_eq(groups.call({"ashcloak_slain": true, "seen_ashcloak_hunt": true}), [["hound"], [3]], "협곡에서 이미 만났으면 사냥개")
	assert_eq(groups.call({"ashcloak_slain": true, "marok_forgave": true}), [["hound"], [3]], "용서받았으면 사냥개")
	assert_eq(groups.call({"rr_hounds_done": true, "house_kept_freed": true}), [[], []], "둘째 매복은 없다")


## 스테이지 개별화(2026-12-24): 밀 파도 마루는 높이 4 능선이고 남쪽으로는 못 내려간다. 굳은 강 밑은 방앗간·고요골 저장고·해 구덩이를 잇는다.
func test_wheat_waves_and_road_under_river() -> void:
	var w := _built()
	var g: Node = w["grid"]
	assert_eq(g.height(Vector2i(56, 51)), 4, "서쪽 큰 파도 마루")
	assert_eq(g.height(Vector2i(56, 53)), 2, "파도 앞은 두 단 아래")
	var m: Dictionary = RulesDB.get_entry("map", "amber_fields")
	var ends := {}
	for l: Dictionary in m["links"]:
		for k: String in ["a", "b"]:
			ends[Vector2i(int(l[k][0]), int(l[k][1]))] = true
	assert_true(ends.has(Vector2i(21, 104)) and ends.has(Vector2i(124, 47)), "강둑 구멍과 구덩이 틈")
	var r: Dictionary = preload("res://scripts/rules/map_check.gd").run(g, m)["reached"]
	for c: Vector2i in [Vector2i(210, 8), Vector2i(232, 23), Vector2i(56, 51), Vector2i(80, 6)]:
		assert_true(r.has(c) or r.has(c + Vector2i(0, 1)), "닿는다 %s" % c)

extends "res://tests/test_case.gd"
## 호박 평원(amber_fields, 2026-12-18 — 황혼낙하 2막 허브 1차): 경계를 넘으면 들어오고, 거점·추격·구덩이가 1막 결과를 따른다.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Shadow := preload("res://scripts/rules/shadow.gd")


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

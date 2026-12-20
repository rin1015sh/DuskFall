extends "res://tests/test_case.gd"
## 맵 연속 연결(2026-12-20): 이야기 맵이 이동 칸·대화 이동으로 한 줄로 이어지고(docs/story/00_overview.md 11절),
## 이동 칸의 도착 자리가 상대 맵에 있으며, 캠프를 떠나면 들어오기 전 맵으로 돌아간다.

const Travel := preload("res://scripts/rules/travel.gd")

## 앞 맵 → 다음 맵(대화로 넘어가는 곳은 대화 id)
const CHAIN := [["fallen_watch", "ashbrook_vale", ""], ["ashbrook_vale", "ember_road", ""], ["ember_road", "vartan_march", ""],
	["vartan_march", "amber_fields", "border_threshold"], ["amber_fields", "house_of_evening", ""]]


func _exits(map_id: String) -> Array:
	var out: Array = []
	for t: Dictionary in RulesDB.get_entry("map", map_id).get("transitions", []):
		out.append(t)
	return out


func _spawn_ids(map_id: String) -> Array:
	return RulesDB.get_entry("map", map_id).get("spawns", []).map(func(s: Dictionary) -> String: return str(s.get("id", "")))


func _dialogue_travels(dlg_id: String) -> Array:
	var out: Array = []
	var d: Dictionary = RulesDB.get_entry("dialogue", dlg_id)
	_collect(d, out)
	return out


func _collect(v: Variant, out: Array) -> void:
	if v is Dictionary:
		if str(v.get("type", "")) == "travel":
			out.append(v)
		for k: Variant in v:
			_collect(v[k], out)
	elif v is Array:
		for x: Variant in v:
			_collect(x, out)


func test_story_maps_connect_in_order() -> void:
	for link: Array in CHAIN:
		var from: String = link[0]
		var to: String = link[1]
		var found := false
		if link[2] != "":
			for e: Dictionary in _dialogue_travels(link[2]):
				found = found or str(e["to"]) == to
		else:
			for t: Dictionary in _exits(from):
				found = found or str(t["to"]) == to
		assert_true(found, "%s → %s 이어지는 길 없음" % [from, to])


func test_walk_back_exits_exist() -> void:
	# 대화로 넘는 막 경계를 빼면 다음 맵에서 앞 맵으로 걸어 돌아갈 수 있다
	for link: Array in CHAIN:
		if link[2] != "":
			continue
		var back := false
		for t: Dictionary in _exits(link[1]):
			back = back or str(t["to"]) == link[0]
		assert_true(back, "%s → %s 돌아가는 길 없음" % [link[1], link[0]])


func test_every_transition_lands_on_a_spawn() -> void:
	for id: String in RulesDB.ids("map"):
		for t: Dictionary in _exits(id):
			var sp := str(t.get("spawn", ""))
			if sp == "return" or sp == "":
				continue
			assert_true(RulesDB.has_entry("map", str(t["to"])), "%s: 없는 맵 %s" % [id, t["to"]])
			assert_true(sp in _spawn_ids(str(t["to"])), "%s → %s: 도착 자리 %s 없음" % [id, t["to"], sp])


func test_camp_leave_goes_back_to_entered_map() -> void:
	var w := {"return_to": {"map": "ember_road", "cell": [10, 10]}}
	assert_eq(Travel.target("fallen_watch", "return", w), "ember_road", "캠프 떠나기 = 들어오기 전 맵")
	assert_eq(Travel.target("fallen_watch", "return", {}), "fallen_watch", "적힌 곳이 없으면 기본값")
	assert_eq(Travel.target("amber_fields", "border_entry", w), "amber_fields", "보통 이동은 그대로")

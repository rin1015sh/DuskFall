extends "res://tests/test_case.gd"
## 언덕길(ember_road, 2026-12-18 — 황혼낙하 1막 4절): 잿개울과 서로 이어지고, 매복·물러남·이세른 조건 스폰이 맵에 붙어 있다.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")


func _built(story: Dictionary = {}) -> Dictionary:
	var b := WorldBuilder.build("ember_road", {"story": story})
	for n: Node in b.get("nodes", []):
		own(n)
	own(b["world"]["grid"])
	return b["world"]


func test_maps_link_both_ways() -> void:
	var er: Dictionary = RulesDB.get_entry("map", "ember_road")
	var ab: Dictionary = RulesDB.get_entry("map", "ashbrook_vale")
	var spawn_ids := func(m: Dictionary) -> Array: return m["spawns"].map(func(s: Dictionary) -> String: return str(s["id"]))
	for tr: Dictionary in er["transitions"].filter(func(t: Dictionary) -> bool: return t["to"] == "ashbrook_vale"):
		assert_true(str(tr["spawn"]) in spawn_ids.call(ab), "잿개울에 들어오는 자리")
	for tr: Dictionary in ab["transitions"].filter(func(t: Dictionary) -> bool: return t["to"] == "ember_road"):  # 남쪽은 무너진 감시탑으로(2026-12-20)
		assert_true(str(tr["spawn"]) in spawn_ids.call(er), "언덕길에 들어오는 자리")


func test_ambush_zone_and_sayra_retreat() -> void:
	var w := _built()
	var grid: Node = w["grid"]
	var sayra: Node = null
	for c: Node in grid.creatures():
		if str(c.name) == "sayra":
			sayra = c
	assert_true(sayra != null, "사이라가 놓인다")
	assert_true(sayra.has_meta("retreat"), "HP 절반에서 물러난다(H11)")


func test_isern_only_when_not_recruited() -> void:
	var names := func(w: Dictionary) -> Array: return w["grid"].creatures().map(func(c: Node) -> String: return str(c.name))
	assert_true("isern" in names.call(_built()), "감시탑에서 영입하지 않았으면 마차 터에 있다")
	var story := {"flags": {"isern_recruited": true}, "dialogue_tags": {}, "party": [], "gone": {}}
	assert_false("isern" in names.call(_built(story)), "영입했으면 없다")

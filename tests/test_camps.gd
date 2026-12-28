extends "res://tests/test_case.gd"
## 지역별 캠프(2026-12-29 — tools/maps/camps.py): 어느 캠프나 살림이 같고, 쉬는 동료가 제 자리에 서고, 옛 저장이 이어진다.

const Travel := preload("res://scripts/rules/travel.gd")
const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const SaveMigrate := preload("res://scripts/rules/save_migrate.gd")
const HOMES := ["torvan", "isern", "tis", "bruna", "leonic", "iren", "sayra", "orso"]


func _camps() -> Array:
	return RulesDB.ids("map").filter(func(m: String) -> bool: return RulesDB.get_entry("map", m).get("camp", false))


func test_every_camp_has_the_same_comforts() -> void:
	assert_eq(_camps().size(), 9)
	for m: String in _camps():
		var e := RulesDB.get_entry("map", m)
		var ids: Array = e["spawns"].map(func(s: Dictionary) -> String: return s["id"])
		for n: String in ["camp_keeper", "camp_entry", "rine", "sayra", "iren", "orso"]:
			assert_true(n in ids, "%s: %s" % [m, n])
		assert_eq(e["camp_spots"].size(), HOMES.size(), m)


func test_maps_lead_to_real_camps() -> void:
	var used := {}
	for m: String in RulesDB.ids("map"):
		var to := Travel.camp_of(m)
		assert_true(RulesDB.get_entry("map", to).get("camp", false), "%s → %s" % [m, to])
		if RulesDB.get_entry("map", m).has("camp_map"):
			assert_eq(to, RulesDB.get_entry("map", m)["camp_map"], m)
		used[to] = true
	assert_eq(used.size(), 9, "안 쓰는 캠프가 없다")


## 자리마다 들어온 곳에서 걸어갈 수 있다
func test_spots_are_reachable() -> void:
	for m: String in _camps():
		var b := WorldBuilder.build(m)
		var grid: Node = b["world"]["grid"]
		for c: Node in grid.creatures():
			grid.remove(c)
		var e := RulesDB.get_entry("map", m)
		var seen := {Vector2i(24, 30): true}
		var q: Array[Vector2i] = [Vector2i(24, 30)]
		while not q.is_empty():
			var at: Vector2i = q.pop_back()
			for d: Vector2i in [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]:
				var n := at + d
				if grid.in_bounds(n) and not seen.has(n) and not grid.blocks_movement(n) and absi(grid.height(n) - grid.height(at)) <= 1:
					seen[n] = true
					q.append(n)
		for n: String in e["camp_spots"]:
			var s: Array = e["camp_spots"][n]["cell"]
			assert_true(seen.has(Vector2i(int(s[0]), int(s[1]))), "%s: %s 자리" % [m, n])
		for t: Dictionary in e["transitions"]:
			assert_true(seen.has(Vector2i(int(t["cell"][0]), int(t["cell"][1]))), m + ": 나가는 길")
		for x: Node in b["nodes"]:
			own(x)


func test_small_camp_save_moves_to_fire() -> void:
	var who := func(x: int, y: int) -> Dictionary: return {"cell": [x, y]}
	var snap := {"world": {"map_id": "camp", "map_states": {}, "explored": {"camp": "x"}}, "creatures": {"torvan": who.call(5, 7), "isern": {"cell": null}}, "objects": [], "light_sources": []}
	SaveMigrate._old_camp(snap)
	assert_eq(snap["creatures"]["torvan"]["cell"], [23, 26])
	assert_false(snap["world"]["explored"].has("camp"))
	var away := {"world": {"map_id": "ashbrook_vale", "map_states": {"camp": {"creatures": {"camp_keeper": who.call(8, 5)}}}}, "creatures": {"torvan": who.call(5, 7)}}
	SaveMigrate._old_camp(away)
	assert_false(away["world"]["map_states"].has("camp"))
	assert_eq(away["creatures"]["torvan"]["cell"], [5, 7], "다른 맵에 선 사람은 그대로")
	var now := {"world": {"map_id": "camp", "map_states": {}}, "creatures": {"camp_keeper": who.call(30, 19)}}
	SaveMigrate._old_camp(now)
	assert_eq(now["creatures"]["camp_keeper"]["cell"], [30, 19], "새 캠프 저장은 그대로")

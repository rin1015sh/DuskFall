extends "res://tests/test_case.gd"
## 일곱 번의 종(bells.gd)과 마을 사람들의 일감표(daily.gd) — 2026-12-25, 룰북 5단계.

const Bells := preload("res://scripts/rules/bells.gd")
const Daily := preload("res://scripts/rules/daily.gd")
const Deeds := preload("res://scripts/rules/deeds.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Exploration := preload("res://scripts/rules/exploration.gd")
const WorldBuilder := preload("res://scripts/rules/world_builder.gd")

var _rung: Array = []


func _on_bell(ctx: Dictionary) -> void:
	_rung.append(int(ctx["n"]))


func _w(map := "ember_road") -> Dictionary:
	_rung = []
	if not EventBus.on_bell.is_connected(_on_bell):
		EventBus.on_bell.connect(_on_bell)
	return {"flags": {}, "map_id": map, "party": []}


func cleanup() -> void:
	if EventBus.on_bell.is_connected(_on_bell):
		EventBus.on_bell.disconnect(_on_bell)
	super.cleanup()


func test_each_bell_rings_once_in_order() -> void:
	var w := _w()
	assert_eq(Bells.sync(w), 0, "처음 밤은 이미 첫 종이다")
	w["flags"]["act2_started"] = true
	Bells.sync(w)
	Bells.sync(w)
	assert_eq(_rung, [2], "한 번만")
	assert_true(w["flags"].has("bell_2") and w["bell"] == 2)
	w["flags"]["house_truth_seen"] = true
	w["map_id"] = "house_of_evening"
	assert_eq(Bells.sync(w), 0, "저녁의 집 안에서는 아직")
	w["map_states"] = {"house_of_evening": {}}
	w["map_id"] = "amber_fields"
	Bells.sync(w)
	w["flags"]["seventh_anchor_kept"] = true
	Bells.sync(w)
	assert_eq(_rung, [2, 3, 4])


func test_old_save_catches_up_quietly() -> void:
	var w := _w()
	w["flags"] = {"act2_started": true, "olune_released": true}
	assert_eq(Bells.sync(w), 4)
	assert_eq(_rung, [5], "지난 종은 조용히, 마지막 것만 들린다")
	for n in [2, 3, 4, 5]:
		assert_true(w["flags"].has("bell_%d" % n))


func test_bell_cools_spreads_and_tells() -> void:
	var w := _w()
	w["flags"] = {"act2_started": true, "act1_refugees_saved": true}
	w["shop_buyback"] = {"x": 1}
	var com: Dictionary = RulesDB.entries_ro("community").filter(func(c: Dictionary) -> bool: return not c.get("neighbors", []).is_empty())[0]
	Deeds.shift(w, str(com["id"]), -3)
	Bells.sync(w)
	assert_true(Deeds.standing(w, str(com["neighbors"][0])) < 0, "소문이 이웃에게 번진다")
	assert_false(w.has("shop_buyback"))
	assert_true(w["news"].size() >= 1 and w["news"].size() <= 3)
	var before: int = Deeds.standing(w, str(com["neighbors"][0]))
	Bells.spread(w)
	assert_eq(Deeds.standing(w, str(com["neighbors"][0])), before, "같은 마음은 한 번만 번진다")


func test_chore_people_and_cells_exist() -> void:
	var grids := {}
	for d: Dictionary in RulesDB.entries("chore"):
		var m := str(d["map"])
		if not grids.has(m):
			var raw: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/maps/%s.json" % m))
			var b: Dictionary = WorldBuilder.build(m, {})
			for n: Node in b["nodes"]:
				own(n)
			grids[m] = [b["world"]["grid"], raw["spawns"].map(func(s: Dictionary) -> String: return str(s["id"]))]
		assert_true(str(d["who"]) in grids[m][1], "%s에 %s" % [m, d["who"]])
		for r: Dictionary in d["round"]:
			var c := Vector2i(int(r["cell"][0]), int(r["cell"][1]))
			assert_false(grids[m][0].blocks_movement(c), "%s %s 자리 %s" % [m, d["who"], c])
	for g: Dictionary in RulesDB.entries("gossip"):
		assert_true(grids.has(str(g["map"])), str(g["id"]))
		for l: Dictionary in g["lines"]:
			assert_true(int(l["by"]) < (g["who"] as Array).size(), str(g["id"]))


## 자리를 돌고, 파티가 곁에 오면 멈추고, 죽은 이는 돌지 않는다
func test_villager_walks_round_and_stops_for_party() -> void:
	var w := make_world([".".repeat(20), ".".repeat(20), ".".repeat(20)])
	w["map_id"] = "test_daily"
	w["flags"] = {}
	Daily._by_map["test_daily"] = [{"id": "t", "map": "test_daily", "who": "folk", "round": [{"cell": [2, 1], "act": "sweep", "sec": 1.0}, {"cell": [6, 1], "act": "look", "sec": 1.0}]}]
	var p := make_creature({"name": "p", "team": "party"})
	var f := make_creature({"name": "folk", "team": "neutral"})
	w["grid"].place(p, Vector2i(18, 1))
	w["grid"].place(f, Vector2i(2, 1))
	var ex: Node = own(Exploration.new().setup(w, [p]))
	ex.live = true
	ex.leader = p
	var acts: Array = []
	var hear := func(ctx: Dictionary) -> void: acts.append(ctx["act"])
	EventBus.on_chore.connect(hear)
	for i in 200:
		ex.advance(0.1)
	assert_true("look" in acts and "sweep" in acts, "두 자리를 돈다 %s" % str(acts))
	w["grid"].move_creature(p, w["grid"].cell_of(f) + Vector2i(1, 0))
	ex.advance(0.1)
	var at: Vector2i = w["grid"].cell_of(f)
	for i in 100:
		ex.advance(0.1)
	assert_eq(w["grid"].cell_of(f), at, "파티가 곁에 있으면 서 있다")
	EventBus.on_chore.disconnect(hear)
	Daily._by_map.erase("test_daily")


## 종을 울릴 선택은 대화 창이 미리 알린다
func test_heavy_choice_is_marked() -> void:
	var w := _w()
	var nodes: Array = RulesDB.get_entry("dialogue", "seventh_anchor")["nodes"]
	var greet: Array = nodes.filter(func(n: Dictionary) -> bool: return n["id"] == "greet")[0]["options"]
	var heavy: Array = greet.filter(func(o: Dictionary) -> bool: return Bells.weighs(w, nodes, o)).map(func(o: Dictionary) -> String: return str(o.get("goto", "")))
	assert_eq(heavy, ["cut", "kept"])
	w["bell"] = 4
	assert_false(greet.any(func(o: Dictionary) -> bool: return Bells.weighs(w, nodes, o)), "이미 울린 종은 다시 알리지 않는다")


## 옮겨 온 사람: 종이 울린 뒤에만, 죽었으면 오지 않는다
func test_moved_people() -> void:
	var see := func(map: String, flags: Dictionary) -> Array:
		var b: Dictionary = WorldBuilder.build(map, {"story": {"flags": flags, "dialogue_tags": {}, "party": [], "gone": {}}})
		for n: Node in b["nodes"]:
			own(n)
		return b["world"]["grid"].creatures().map(func(c: Node) -> String: return str(c.name))
	var saved := {"act1_refugees_saved": true}
	assert_true("halda" in see.call("amber_fields", saved) and not "halda" in see.call("calledan", saved))
	var five := {"act1_refugees_saved": true, "bell_5": true}
	assert_true("halda" in see.call("calledan", five) and not "halda" in see.call("amber_fields", five))
	five["dead_halda"] = true
	assert_false("halda" in see.call("calledan", five))

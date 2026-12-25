extends "res://tests/test_case.gd"
## 함정 12곳과 얇은 맵 채우기(2026-12-25, 기획서 7-1)

const Interact := preload("res://scripts/rules/interact.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const NEW := {"amber_fields": ["crater_ember", "field_noon_plate"], "noonhold": ["gorge_rockfall", "cellar_noon_glass"], "seventh_gate": ["gate_counterweight"], "starwreck": ["wreck_coil"],
	"calledan": ["festival_powder", "quarter_ward"], "house_of_evening": ["shelter_censer"], "lent_market": ["vault_spring"], "lightless_gaol": ["drain_blades"], "olune_sanctum": ["cloister_chime"]}


func _build(map_id: String, flags: Dictionary = {}) -> Dictionary:
	var b: Dictionary = load("res://scripts/rules/world_builder.gd").build(map_id, {"story": StorySpawns.story_of(flags, {}, [])})
	for n: Node in b["nodes"]:
		own(n)
	b["world"]["flags"] = flags.duplicate()
	return b


func test_trap_cells_are_open() -> void:
	var n := 0
	for m: String in NEW:
		var w: Dictionary = _build(m)["world"]
		for t: Dictionary in w["traps"]:
			if not t["id"] in NEW[m]:
				continue
			n += 1
			var c := Vector2i(int(t["cell"][0]), int(t["cell"][1]))
			assert_false(w["grid"].blocks_movement(c), "%s 자리" % t["id"])
			for item: String in t.get("yields", {}):
				assert_true(RulesDB.has_entry("item", item), item)
	assert_eq(n, 12)


func test_disarm_yields_parts() -> void:
	var w := make_world(["....", "...."])
	var c := make_creature({"name": "rogue", "team": "party"})
	w["grid"].place(c, Vector2i(0, 0))
	w["party"] = [c]
	Interact.give(w, "trap_disarm_kit", 1, c)
	var t := {"id": "t", "cell": [1, 0], "dc_find": 10, "dc_disarm": 5, "effects": [], "state": "armed", "found": true, "yields": {"clear_spring": 2}}
	Dice.force([20])
	assert_true(Interact.disarm(w, c, t)["success"])
	assert_eq(int(c.inventory.get("clear_spring", 0)), 2)


func test_kiln_couple_opens_the_ambush() -> void:
	var w := {"flags": {}, "party": [make_creature({"team": "party"})], "map_id": "ember_road"}
	var c: Node = w["party"][0]
	var d := Dialogue.start(w, "kiln_couple", c, null)
	d.node_id = "why"
	var amb := Dialogue.start(w, "ashcloak_ambush", c, null)
	var before: int = amb.options().size()
	w["flags"]["kiln_message"] = true
	assert_eq(amb.options().size(), before + 1, "안부를 전할 수 있다")
	w["flags"]["ashcloak_truce"] = true
	assert_eq(Dialogue.start(w, "kiln_couple", c, null).node_id, "after_truce")


func test_doubter_moves_the_wardens() -> void:
	var b := _build("house_of_evening")
	var w: Dictionary = b["world"]
	var where := func(n: String) -> bool: return w["grid"].creatures().any(func(o: Node) -> bool: return str(o.name) == n)
	assert_true(where.call("cloister_warden_0") and not where.call("praying_warden_0"))
	w["flags"]["house_wardens_away"] = true
	StorySpawns.sync(w)
	assert_true(where.call("praying_warden_0") and where.call("praying_warden_1") and not where.call("cloister_warden_0"), "순찰이 예배당에 앉는다")
	w["flags"]["waiting_sent_home"] = true
	StorySpawns.sync(w)
	assert_false(where.call("pilgrim_2") or where.call("pilgrim_3"), "두 사람은 돌아갔다")

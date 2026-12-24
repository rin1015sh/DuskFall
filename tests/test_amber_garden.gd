extends "res://tests/test_case.gd"
## 호박 정원(2026-12-24 — 황혼낙하 2막 8절): 꿈 뒤에만 열리는 길·끝까지 듣기·거래 뒤에도 듣기·거부하면 석상 여섯과 전투·
## 빠져나가면 전투 끝(석상은 정원을 떠나지 않는다)·느린 시간 표면·동료의 한마디.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const ZoneTalk := preload("res://scripts/rules/zone_talk.gd")
const ZoneEscape := preload("res://scripts/rules/zone_escape.gd")
const AfterTalk := preload("res://scripts/rules/after_talk.gd")
const Figures := preload("res://scripts/rules/figures.gd")
const MapCheck := preload("res://scripts/rules/map_check.gd")
const SimpleAI := preload("res://scripts/ai/simple_ai.gd")
const ExplorationScript := preload("res://scripts/rules/exploration.gd")
const Arena := preload("res://scripts/rules/arena.gd")
const Contraptions := preload("res://scripts/rules/contraptions.gd")
const FloorLinks := preload("res://scripts/rules/floor_links.gd")
const MAP := "amber_garden"
const CHAIR := Vector2i(20, 22)
const OUTSIDE := [Vector2i(20, 35), Vector2i(21, 35), Vector2i(20, 36), Vector2i(21, 36)]


func _built(flags: Dictionary = {}, map := MAP) -> Dictionary:
	var b := WorldBuilder.build(map, {"story": StorySpawns.story_of(flags, {}, [])})
	for n: Node in b["nodes"]:
		own(n)
	var w: Dictionary = b["world"]
	w["flags"] = flags.duplicate()
	w["party"] = ["fighter", "rogue", "cleric", "wizard"].map(func(id: String) -> Node: return _by_id(w, id))
	own(ExplorationScript.new().setup(w, w["party"].duplicate()))
	Quests.apply_flags(w)
	return w


func _by_id(w: Dictionary, id: String) -> Node:
	for c: Node in w["grid"].creatures():
		if str(c.name) == id:
			return c
	return null


func _keepers(w: Dictionary) -> Array:
	return w["grid"].creatures().filter(func(c: Node) -> bool: return c.faction == "garden_keepers")


func _statues(w: Dictionary) -> int:
	return Figures.list(w).filter(func(f: Dictionary) -> bool: return str(f["id"]).begins_with("statue_") and Figures.present(w, f)).size()


func _defy(w: Dictionary) -> RefCounted:
	w["grid"].move_creature(w["party"][0], CHAIR)
	var d: RefCounted = Dialogue.start(w, "garden_vesperon", w["party"][0], null)
	d._enter("defied")
	return d


func test_road_opens_only_after_the_third_dream() -> void:
	for flags: Dictionary in [{}, {"dream3_seen": true}]:
		var w := _built(flags, "amber_fields")
		var hero: Node = w["party"][0]
		w["explore"].leader = hero
		w["grid"].move_creature(hero, Vector2i(156, 95))
		w.erase("pending_travel")
		w["grid"].move_creature(hero, Vector2i(157, 95))
		w["explore"]._on_enter_tile(hero, Vector2i(157, 95))
		assert_eq(w.has("pending_travel"), not flags.is_empty())
		assert_eq(w.get("markers", {}).values().any(func(m: Dictionary) -> bool: return m.get("cell") == [156, 95] or m.get("cell") == [156.0, 95.0]), not flags.is_empty(), "지도 표시")
	assert_true(RulesDB.get_entry("map", "amber_fields")["spawns"].any(func(s: Dictionary) -> bool: return s["id"] == "garden_entry"))


func test_every_place_can_be_reached() -> void:
	var w := _built()
	var r: Dictionary = MapCheck.run(w["grid"], RulesDB.get_entry("map", MAP))
	assert_eq(r["unreached"], [])
	assert_eq(int(r["isolated"]), 0)


func test_king_waits_by_the_chair_and_the_statues_only_stand() -> void:
	var w := _built()
	assert_eq(_statues(w), 6)
	assert_eq(_keepers(w).size(), 0)
	var hero: Node = w["party"][0]
	w["zone_talk_inside"] = {}
	w["grid"].move_creature(hero, CHAIR)
	ZoneTalk.on_party_enter(w, hero, CHAIR)
	assert_eq(str(w.get("pending_dialogue", {}).get("id", "")), "garden_vesperon")


func test_hearing_him_out_ends_without_a_fight() -> void:
	var w := _built()
	var d: RefCounted = Dialogue.start(w, "garden_vesperon", w["party"][0], null)
	for n: String in ["why1", "why2", "why3", "heard"]:
		d._enter(n)
	assert_true(d.finished)
	assert_true(w["flags"].has("vesperon_heard_out") and w["flags"].has("knows_vesperon_goal"))
	assert_eq(_keepers(w).size(), 0)
	assert_false(w["turns"].in_combat)


func test_after_a_bargain_he_can_still_be_heard() -> void:
	var w := _built({"torvan_in_party": true})
	var d: RefCounted = Dialogue.start(w, "garden_vesperon", w["party"][0], null)
	d._enter("b_torvan")
	assert_false(d.finished, "거래해도 대화가 끝나지 않는다")
	assert_true(w["flags"].has("bargain_for_torvan"))
	d._enter("ask")
	var gotos: Array = d.options().map(func(o: Dictionary) -> String: return str(d.node()["options"][o["index"]].get("goto", "")))
	assert_true("why1" in gotos, str(gotos))
	assert_false("b_torvan" in gotos, "한 번 거래한 소원은 다시 안 나온다")


func test_rine_option_is_gone_once_she_is_awake() -> void:
	for n: Dictionary in RulesDB.get_entry("dialogue", "garden_vesperon")["nodes"]:
		for o: Dictionary in n.get("options", []):
			if str(o.get("goto", "")) == "b_torvan":
				var w := _built({"torvan_in_party": true})
				assert_true(Dialogue.requires_met(w, o["requires"]))
				w["flags"]["torvan_daughter_woken"] = true
				assert_false(Dialogue.requires_met(w, o["requires"]))


func test_defying_him_wakes_all_six() -> void:
	var w := _built()
	var d := _defy(w)
	assert_eq(d.outcome, "hostile")
	assert_eq(_statues(w), 0, "석상 모습은 사라지고")
	assert_eq(_keepers(w).size(), 6, "같은 자리에 수호자가 선다")
	for k: Node in _keepers(w):
		assert_eq(w["grid"].cell_of(k), w["held_spawns"][str(k.name)]["cell"], "석상이 섰던 바로 그 칸")
	assert_true(w["turns"].in_combat)
	assert_eq(w["turns"].zone, "garden")
	assert_eq(w["turns"].order.size(), 10)
	assert_false(Figures.list(w).any(func(f: Dictionary) -> bool: return f["id"] == "vesperon" and Figures.present(w, f)), "왕은 없다")


func test_leaving_the_garden_ends_the_fight() -> void:
	var w := _built()
	_defy(w)
	var tm: Node = w["turns"]
	var xp := int(w.get("xp", 0))
	for i in 3:
		w["grid"].move_creature(w["party"][i], OUTSIDE[i])
		assert_false(ZoneEscape.check(w), "한 사람이라도 안에 있으면 이어진다")
	w["party"][3].hp = 0
	w["grid"].move_creature(w["party"][3], Vector2i(20, 30))
	assert_false(ZoneEscape.check(w), "쓰러진 이를 두고 끝나지 않는다")
	w["party"][3].hp = 5
	w["grid"].move_creature(w["party"][3], OUTSIDE[3])
	ZoneEscape.check(w)
	assert_false(tm.in_combat)
	assert_eq(tm.result, "fled")
	assert_eq(_keepers(w).size(), 0, "제자리로 돌아간다")
	assert_eq(_statues(w), 6)
	assert_eq(int(w.get("xp", 0)), xp, "처치 경험치는 없다")


func test_keepers_never_follow_past_the_gate() -> void:
	var w := _built()
	_defy(w)
	for i in 3:
		w["grid"].move_creature(w["party"][i], OUTSIDE[i])
	w["grid"].move_creature(w["party"][3], Vector2i(20, 31))
	w["party"][3].hp = 1
	w["party"][3].hp_max = 999
	w["party"][3].hp = 999
	for _r in 4:
		for k: Node in _keepers(w):
			k.reset_turn()
			k.turn["movement"] = k.speed()
			SimpleAI.take_turn(w, k)
			assert_true("garden" in w["grid"].zones(w["grid"].cell_of(k)), "%s %s" % [k.name, w["grid"].cell_of(k)])


func test_slow_time_costs_everyone_double() -> void:
	var w := _built()
	_defy(w)
	var g: Node = w["grid"]
	assert_eq(g.surface_id(Vector2i(15, 14)), "slow_time")
	for c: Node in [w["party"][0], _keepers(w)[0]]:
		assert_eq(g.step_cost(Vector2i(15, 13), Vector2i(15, 14), c), 2)
	assert_eq(g.step_cost(Vector2i(20, 29), Vector2i(20, 30), w["party"][0]), 1)


func test_companions_speak_once_after_the_talk() -> void:
	var w := _built({"knows_vesperon_goal": true, "vesperon_met": true})
	var i := make_creature({"team": "party"})
	i.name = "isern"
	w["grid"].place(i, Vector2i(18, 30))
	w["party"].append(i)
	var data: Dictionary = RulesDB.get_entry("dialogue", "garden_vesperon")
	assert_eq(AfterTalk.lines(w, data).map(func(b: Dictionary) -> String: return str(b["who"].name)), ["isern"])
	assert_eq(AfterTalk.lines(w, data), [], "두 번 하지 않는다")


# ---------- 떠 있는 정원(2026-12-24 스테이지 개별화) ----------

func test_defied_garden_loses_its_corners_after_a_warning() -> void:
	var w := _built()
	_defy(w)
	var g: Node = w["grid"]
	var hero: Node = w["party"][1]
	var edge := Vector2i(7, 27)
	g.move_creature(hero, edge)
	hero.hp_max = 200
	hero.hp = 200
	Arena.update(w)
	assert_true(w["flags"].has("garden_breaking"))
	assert_true(Arena.warned_cells(w).has(edge), "먼저 예고한다")
	assert_false(g.has_flag(edge, "impassable"))
	w["turns"].round_number = int(w["arena"]["garden_west"]) + 2
	Arena.round_start(w)
	assert_true(g.has_flag(edge, "impassable"), "귀퉁이가 떨어졌다")
	var at: Vector2i = g.cell_of(hero)
	assert_true(at.y > 40, "아래 조각에 떨어진다 %s" % at)
	assert_true(hero.hp < 200)
	assert_false(g.has_flag(Vector2i(32, 22), "impassable"), "동쪽은 아직")
	assert_true(MapCheck.flood(g, [at], 1, {}).has(OUTSIDE[0]), "아래 조각에서 정원 문으로 걸어 돌아온다")


func test_cracked_step_drops_into_the_hidden_room_and_the_vine_leads_back() -> void:
	var w := _built()
	var g: Node = w["grid"]
	var hero: Node = w["party"][0]
	var e: Dictionary = w["collapses"].filter(func(q: Dictionary) -> bool: return q["id"] == "memory_step")[0]
	g.move_creature(hero, Vector2i(int(e["cells"][0][0]), int(e["cells"][0][1])))
	Contraptions.update(w)
	assert_true("memory_last" in g.zones(g.cell_of(hero)), str(g.cell_of(hero)))
	var top := g.object_at(Vector2i(54, 24)) as Dictionary
	assert_true(FloorLinks.barred(w, top["stair"]), "위에서는 덩굴이 묶여 있다")
	g.move_creature(hero, Vector2i(58, 45))
	assert_true(FloorLinks.use(w, Vector2i(58, 45), hero)["ok"])
	assert_false(FloorLinks.barred(w, top["stair"]), "아래에서 한 번 오르면 늘 쓴다")

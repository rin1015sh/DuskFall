extends "res://tests/test_case.gd"
## 옛 천문관(2026-12-23 — 황혼낙하 2막 [2-09]): 문 여는 세 갈래·이세른의 편지 자리·오스렐 설득·렌즈 → 아래층 계산실·층마다 다른 구역.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const ZoneTalk := preload("res://scripts/rules/zone_talk.gd")
const Levers := preload("res://scripts/rules/levers.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const DOOR := Vector2i(40, 29)


func _built(flags: Dictionary = {}) -> Dictionary:
	var b := WorldBuilder.build("old_observatory", {"story": StorySpawns.story_of(flags, {}, [])})
	for n: Node in b["nodes"]:
		own(n)
	var w: Dictionary = b["world"]
	w["flags"] = flags.duplicate()
	w["party"] = [_by_id(w, "fighter")]
	Quests.apply_flags(w)
	return w


func _by_id(w: Dictionary, id: String) -> Node:
	for c: Node in w["grid"].creatures():
		if str(c.name) == id:
			return c
	return null


func _with_isern(flags: Dictionary = {}) -> Dictionary:
	var w := _built(flags)
	var i := make_creature({"team": "party"})
	i.name = "isern"
	w["grid"].place(i, Vector2i(41, 75))
	w["party"].append(i)
	return w


func _cell_in(w: Dictionary, zone: String) -> Vector2i:
	for c: Vector2i in w["grid"].all_cells():
		if zone in w["grid"].zones(c) and not w["grid"].blocks_movement(c) and w["grid"].creature_at(c) == null:
			return c
	return Vector2i(-1, -1)


## 바깥에 서 있다가 구역에 들어선다 → 열린 대화 id
func _enter(w: Dictionary, zone: String) -> String:
	w.erase("pending_dialogue")
	w["zone_talk_inside"] = {}
	var hero: Node = w["party"][0]
	var c := _cell_in(w, zone)
	w["grid"].move_creature(hero, c)
	ZoneTalk.on_party_enter(w, hero, c)
	return str(w.get("pending_dialogue", {}).get("id", ""))


func _locked(w: Dictionary) -> bool:
	return bool(w["grid"].object_at(DOOR).get("lock", {}).get("locked", false))


func test_door_opens_three_ways() -> void:
	assert_true(_locked(_built()), "그냥은 잠겨 있다(자물쇠 DC 20)")
	assert_false(_locked(_built({"act1_odric_blackmailed": true})), "오드릭의 열쇠")
	var w := _with_isern()
	assert_eq(_enter(w, "observatory_door"), "isern_observatory_door", "이세른의 인장")
	w["flags"]["observatory_sealed_open"] = true
	Quests.apply_flags(w)
	assert_false(_locked(w))
	assert_eq(_enter(_built(), "observatory_door"), "", "이세른이 없으면 조용하다")


func test_letter_place_follows_act1_choice() -> void:
	var w := _with_isern({"isern_pressed": true})
	assert_eq(_enter(w, "calc_office"), "isern_letter", "몰아붙였으면 부원장실")
	assert_eq(_enter(w, "observatory_top"), "", "편지는 한 번")
	w = _with_isern({"isern_spared_doubt": true})
	assert_eq(_enter(w, "calc_office"), "", "넘어가 줬으면 아직")
	assert_eq(_enter(w, "observatory_top"), "isern_letter", "관측대에서")
	assert_eq(_enter(_built({"isern_pressed": true}), "calc_office"), "", "이세른이 없으면 없다")


func test_osrel_talks_only_to_restored_isern() -> void:
	assert_eq(_enter(_with_isern(), "calc_room"), "")
	var w := _with_isern({"isern_memory_restored": true})
	assert_eq(_enter(w, "calc_room"), "osrel")
	var osrel := _by_id(w, "osrel")
	assert_true(w["pending_dialogue"]["npc"] == osrel)
	assert_eq(osrel.faction, "ob_calc")
	assert_eq(_by_id(w, "calc_mage_1").faction, "ob_calc", "설득은 계산실만 멈춘다")
	assert_eq(_by_id(w, "stacks_mage_0").faction, "ob_stacks")
	assert_eq(str(osrel.get_meta("story_id", "osrel")), "osrel")


## 분필을 쥔 마법사들은 벽을 본다 — 층계참에 선 파티를 저절로 보지 않는다(대화·기습·렌즈의 틈)
func test_calc_mages_face_the_wall() -> void:
	var w := _built()
	var land := _cell_in(w, "calc_landing")
	for id: String in ["osrel", "calc_mage_0", "calc_mage_1", "calc_mage_2"]:
		var m := _by_id(w, id)
		assert_true(Vector2(m.facing).dot(Vector2(land - w["grid"].cell_of(m))) < 6.0, id)
		assert_true("calc_room" in w["grid"].zones(w["grid"].cell_of(m)), id + " 구역")


func test_lens_burns_the_room_below() -> void:
	var w := _built()
	w["surfaces"].world_ref = w
	var g: Node = w["grid"]
	var lens := Vector2i(-1, -1)
	for c: Vector2i in g.objects:
		if str(g.objects[c].get("id", "")) == "sun_lens":
			lens = c
	var hero: Node = w["party"][0]
	g.move_creature(hero, lens + Vector2i(0, 1))
	assert_true("observatory_top" in g.zones(lens), "렌즈는 관측대에")
	assert_false(Levers.attempt(w, lens, hero, {"result": {"success": false}})["success"])
	assert_true(Levers.attempt(w, lens, hero, {"result": {"success": true}})["success"])
	var osrel := _by_id(w, "osrel")
	assert_eq(str(g.surface(g.cell_of(osrel)).get("id", "")), "fire", "빛이 아래층 오스렐 자리에")
	var beam: Array = g.light_sources.filter(func(l: Dictionary) -> bool: return str(l.get("id", "")) == "calc_sunbeam")
	assert_false(bool(beam[0].get("off", false)), "빛줄기도 켜진다")
	assert_false(Levers.attempt(w, lens, hero)["ok"], "한 번뿐")


func test_papers_read_themselves_for_isern() -> void:
	var open := func(w: Dictionary) -> Array:
		return (w["examines"] as Array).filter(func(e: Dictionary) -> bool: return Interact.examine_open(w, e)).map(func(e: Dictionary) -> String: return e["id"])
	var a: Array = open.call(_built())
	assert_true("anchor_roster" in a and "osrel_calc" in a and not "anchor_roster_isern" in a and not "osrel_calc_isern" in a)
	var w := _with_isern({"isern_memory_restored": true})
	var b: Array = open.call(w)
	assert_true("anchor_roster_isern" in b and "osrel_calc_isern" in b and not "anchor_roster" in b and not "osrel_calc" in b)
	for ex: Dictionary in w["examines"]:
		if str(ex["id"]).ends_with("_isern"):
			Interact.examine(w, w["party"][0], ex, {"result": {"success": false}})
	assert_true(w["dialogue_tags"].has("knows_seven_anchors") and w["dialogue_tags"].has("knows_sunset_cost"), "이세른이 있으면 굴림에 져도 안다")
	assert_eq(_enter(_built(), "calc_room"), "")


func test_two_way_road_with_amber_fields() -> void:
	var there: Dictionary = RulesDB.get_entry("map", "old_observatory")
	var back: Dictionary = RulesDB.get_entry("map", "amber_fields")
	var links := func(m: Dictionary, to: String) -> Array: return (m["transitions"] as Array).filter(func(t: Dictionary) -> bool: return t["to"] == to)
	assert_eq(links.call(there, "amber_fields").size(), 3)
	assert_eq(links.call(back, "old_observatory").size(), 3)
	assert_eq((back["spawns"] as Array).filter(func(s: Dictionary) -> bool: return s["id"] == "observatory_entry").size(), 1)


## 고리 길: 손잡이를 돌리기 전엔 틈이고, 돌리면 이어진다(floods surface none)
func test_ring_walk_bridges() -> void:
	var w := _built()
	var g: Node = w["grid"]
	var st: Dictionary = g.get_meta("floods")
	var a: Vector2i = st["ring_a"]["cells"][0]
	var b: Vector2i = st["ring_b"]["cells"][0]
	assert_true(g.blocks_movement(a) and g.blocks_movement(b), "처음엔 틈")
	assert_true(g.surface(a) == null, "물은 없다")
	w["flags"]["ob_ring_a"] = true
	Quests.apply_flags(w)
	assert_false(g.blocks_movement(a), "바깥 고리가 이어졌다")
	assert_true(g.blocks_movement(b))
	w["flags"]["ob_ring_b"] = true
	Quests.apply_flags(w)
	assert_false(g.blocks_movement(b))


func test_lens_opens_the_dome() -> void:
	var w := _built()
	w["surfaces"].world_ref = w
	for c: Vector2i in w["grid"].objects:
		if str(w["grid"].objects[c].get("id", "")) == "sun_lens":
			w["grid"].move_creature(w["party"][0], c + Vector2i(0, 1))
			Levers.attempt(w, c, w["party"][0], {"result": {"success": true}})
			break
	assert_true(w["flags"].has("ob_dome_open"))
	assert_eq(str(load("res://scripts/rules/cutscenes.gd").due(w.merged({"map_id": "old_observatory"}, true)).get("id", "")), "observatory_arrive", "도착 장면이 먼저")

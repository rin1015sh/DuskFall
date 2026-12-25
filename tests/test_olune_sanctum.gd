extends "res://tests/test_case.gd"
## 올루네 사원(2026-12-24 — 황혼낙하 2막 7절): 장례 노래로 전투 없이 지나기·종을 세우면 사제 하나가 눕기·지성소의 올루네(생물 아닌 사람)·세레이·이어진 길·작은 종.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const ZoneTalk := preload("res://scripts/rules/zone_talk.gd")
const Levers := preload("res://scripts/rules/levers.gd")
const Figures := preload("res://scripts/rules/figures.gd")
const MapCheck := preload("res://scripts/rules/map_check.gd")
const Devices := preload("res://scripts/rules/devices.gd")
const MAP := "olune_sanctum"
const BELL := Vector2i(31, 45)
const ENDINGS := ["bruna_goddess_released", "bruna_mantle_taken", "bruna_voice_embraced", "olune_released", "olune_given_to_king"]


func _built(flags: Dictionary = {}, bruna := false) -> Dictionary:
	var b := WorldBuilder.build(MAP, {"story": StorySpawns.story_of(flags, {}, [])})
	for n: Node in b["nodes"]:
		own(n)
	var w: Dictionary = b["world"]
	w["flags"] = flags.duplicate()
	w["party"] = [_by_id(w, "fighter")]
	if bruna:
		w["flags"]["bruna_in_party"] = true
		var i := make_creature({"team": "party"})
		i.name = "bruna"
		w["grid"].place(i, Vector2i(40, 70))
		w["party"].append(i)
	Quests.apply_flags(w)
	return w


func _by_id(w: Dictionary, id: String) -> Node:
	for c: Node in w["grid"].creatures():
		if str(c.name) == id:
			return c
	return null


func _standing(w: Dictionary) -> int:
	return w["grid"].creatures().filter(func(c: Node) -> bool: return str(c.name).begins_with("court_priest") and c.team == "enemy" and not c.dead).size()


func _enter(w: Dictionary, zone: String) -> String:
	w.erase("pending_dialogue")
	w["zone_talk_inside"] = {}
	var hero: Node = w["party"][0]
	for c: Vector2i in w["grid"].all_cells():
		if zone in w["grid"].zones(c) and not w["grid"].blocks_movement(c) and w["grid"].creature_at(c) == null:
			w["grid"].move_creature(hero, c)
			ZoneTalk.on_party_enter(w, hero, c)
			return str(w.get("pending_dialogue", {}).get("id", ""))
	assert_true(false, "빈 칸이 없는 구역: " + zone)
	return ""


func _shown(w: Dictionary) -> Array:
	return Figures.list(w).filter(func(f: Dictionary) -> bool: return Figures.present(w, f)).map(func(f: Dictionary) -> String: return f["id"])


func test_funeral_song_ends_the_service_without_a_fight() -> void:
	var w := _built({}, true)
	assert_eq(_standing(w), 6)
	assert_eq(_enter(w, "cloister_gate"), "cloister_song")
	var d: RefCounted = Dialogue.start(w, "cloister_song", w["party"][0], _by_id(w, "bruna"))
	d._enter("song")  # 판정 성공 뒤 갈래
	Quests.apply_flags(w)
	assert_eq(_standing(w), 0, "사제가 모두 눕는다")
	assert_true(w["flags"].has("os_priests_rest"))
	assert_true("rest_0" in _shown(w), "누운 모습이 남는다")
	assert_true(_by_id(w, "bell_keeper") != null and _by_id(w, "bell_keeper").team == "enemy", "종루의 종 지기는 다른 무리")
	assert_eq(_enter(w, "cloister_gate"), "", "다시 열리지 않는다")


func test_song_needs_bruna() -> void:
	assert_eq(_enter(_built(), "cloister_gate"), "")
	assert_false("rest_0" in _shown(_built()))


func test_song_is_easier_if_sung_before() -> void:
	for sung in [false, true]:
		var w := _built({"bruna_song_sung": true} if sung else {}, true)
		var d: RefCounted = Dialogue.start(w, "cloister_song", w["party"][0], _by_id(w, "bruna"))
		var dcs: Array = d.options().map(func(o: Dictionary) -> int: return int(d.option_check(o["index"]).get("dc", 0))).filter(func(n: int) -> bool: return n > 0)
		assert_eq(dcs, [12 if sung else 15])


func test_righting_a_bell_lays_one_priest_down() -> void:
	var w := _built()
	var hero: Node = w["party"][0]
	w["grid"].move_creature(hero, BELL + Vector2i(1, 0))
	Levers.attempt(w, BELL, hero, {"result": {"success": false}})
	assert_eq(_standing(w), 6, "실패하면 그대로")
	var r: Dictionary = Levers.attempt(w, BELL, hero, {"result": {"success": true}})
	assert_true(r["ok"])
	assert_true(str(r["notes"]).contains("종소리에 누웠습니다"), "빛이 아니라 종소리 글: %s" % str(r["notes"]))
	assert_eq(_standing(w), 5)
	assert_eq(str(w["grid"].object_at(BELL)["art"]), "great_bell.upright")
	Levers.attempt(w, BELL, hero, {"result": {"success": true}})
	assert_eq(_standing(w), 5, "종마다 한 번")


func test_olune_is_not_a_creature_and_speaks_until_settled() -> void:
	var w := _built()
	assert_true("olune" in _shown(w))
	assert_true(_by_id(w, "olune") == null, "때리거나 대상으로 삼을 수 없다")
	assert_eq(_enter(w, "sanctum_heart"), "olune_last")
	assert_eq(_enter(w, "sanctum_heart"), "olune_last", "결정 전에는 나갔다 와도 다시 말한다")
	for e: String in ENDINGS:
		var w2 := _built({e: true})
		assert_false("olune" in _shown(w2), e)
		assert_eq(_enter(w2, "sanctum_heart"), "", e)


func test_embrace_needs_bruna() -> void:
	for b in [false, true]:
		var w := _built({}, b)
		var d: RefCounted = Dialogue.start(w, "olune_last", w["party"][0], null)
		var has := false
		for o: Dictionary in d.options():
			has = has or str(o["text"]["ko"]).begins_with("[브루나]")
		assert_eq(has, b, "브루나가 있을 때만 브루나 선택지")


func test_serei_waits_only_if_she_met_bruna() -> void:
	assert_true(_by_id(_built(), "serei") == null)
	assert_true(_by_id(_built({"serei_met_bruna": true, "dead_serei": true}), "serei") == null)
	var w := _built({"serei_met_bruna": true})
	var s := _by_id(w, "serei")
	assert_true(s != null and s.team == "neutral")
	assert_true(Dialogue.start(w, "serei_olune", w["party"][0], s).options().size() > 0)


func test_every_part_can_be_walked_to() -> void:
	var g: Node = _built()["grid"]
	var r: Dictionary = MapCheck.run(g, RulesDB.get_entry("map", MAP))
	assert_eq(r["unreached"], [])
	for z: String in ["garden", "cloister", "sanctum", "sanctum_heart", "crypt", "tower_foot", "rope_room", "ringer_room", "bell_tower"]:
		assert_true(r["reached"].keys().any(func(c: Vector2i) -> bool: return z in g.zones(c)), "갈 수 있다: " + z)


func test_road_from_the_amber_fields() -> void:
	var af: Dictionary = RulesDB.get_entry("map", "amber_fields")
	var os: Dictionary = RulesDB.get_entry("map", MAP)
	for pair: Array in [[af, os, MAP], [os, af, "amber_fields"]]:
		var ts: Array = pair[0]["transitions"].filter(func(t: Dictionary) -> bool: return t["to"] == pair[2])
		assert_eq(ts.size(), 3)
		assert_true(pair[1]["spawns"].any(func(s: Dictionary) -> bool: return s["id"] == ts[0]["spawn"]))
	var b := WorldBuilder.build("amber_fields", {})
	for n: Node in b["nodes"]:
		own(n)
	for x in [153, 154, 155]:
		assert_false(b["world"]["grid"].blocks_movement(Vector2i(x, 2)), "이동 칸이 트여 있다")


## 물에 잠긴 곳(floods.gd): 종을 세우기 전에는 못 지나고, 종마다 제 정원의 물만 빠진다. 저장은 깃발만으로 되살아난다
func test_bells_drain_water() -> void:
	var w := _built()
	var grid: Node = w["grid"]
	var west := Vector2i(24, 66)
	var east := Vector2i(58, 66)
	for c: Vector2i in [west, east]:
		assert_eq(grid.surface_id(c), "deep_water")
		assert_true(grid.blocks_movement(c), "잠긴 칸은 못 지나간다")
	assert_false(grid.blocks_movement(Vector2i(40, 65)), "가운데 둑길은 마른 땅")
	Devices.apply_link(w, {"flag": "os_bell_e", "do": "on"}, true)
	assert_eq(grid.surface_id(east), "", "동쪽 종 → 동쪽 정원")
	assert_false(grid.blocks_movement(east), "드러난 계단")
	assert_true(grid.blocks_movement(west), "서쪽은 그대로")
	var again: Node = _built({"os_bell_w": true})["grid"]
	assert_false(again.blocks_movement(west), "깃발만으로 되살아난다")
	assert_true(again.blocks_movement(east))


## 종 셋은 저마다 물 하나씩 — 레버가 깃발을 세운다
func test_each_bell_has_a_flood() -> void:
	var m: Dictionary = RulesDB.get_entry("map", MAP)
	var dry: Array = m["floods"].map(func(f: Dictionary) -> String: return f["dry"][0])
	for o: Dictionary in m["objects"]:
		if str(o["id"]).begins_with("court_bell_"):
			assert_true(o["lever"]["links"].any(func(k: Dictionary) -> bool: return k.get("flag", "") in dry), str(o["id"]))
	assert_eq(dry.size(), 3)

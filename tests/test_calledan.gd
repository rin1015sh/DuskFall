extends "res://tests/test_case.gd"
## 왕도 칼레단(2026-12-24 — 황혼낙하 3막 1~2절): 닿는 자리·성문 문턱·광장 세 갈래·혼자 가는 길·이름의 책·망루가 무너진 갈래·
## 정문 점등인(등 일곱·함께 싸우는 재망토·등불 끄기)·하수로 우회.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const ZoneTalk := preload("res://scripts/rules/zone_talk.gd")
const ZoneEscape := preload("res://scripts/rules/zone_escape.gd")
const Levers := preload("res://scripts/rules/levers.gd")
const Figures := preload("res://scripts/rules/figures.gd")
const MapCheck := preload("res://scripts/rules/map_check.gd")
const ExplorationScript := preload("res://scripts/rules/exploration.gd")
const MAP := "calledan"
const LAMPS := ["gate_lamp_a", "gate_lamp_b", "gate_lamp_c", "gate_lamp_d", "gate_lamp_e", "gate_lamp_f", "gate_lamp_g"]
const WON := {"result": {"success": true}}


func _built(flags: Dictionary = {}) -> Dictionary:
	var b := WorldBuilder.build(MAP, {"story": StorySpawns.story_of(flags, {}, [])})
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


func _of(w: Dictionary, fac: String) -> Array:
	return w["grid"].creatures().filter(func(c: Node) -> bool: return c.faction == fac)


func _obj(w: Dictionary, id: String) -> Vector2i:
	for o: Dictionary in RulesDB.get_entry("map", MAP)["objects"]:
		if str(o.get("id", "")) == id:
			return Vector2i(int(o["cell"][0]), int(o["cell"][1]))
	return Vector2i(-1, -1)


func _talk(w: Dictionary, id: String, npc: Node, nodes: Array) -> RefCounted:
	var d: RefCounted = Dialogue.start(w, id, w["party"][0], npc)
	for n: String in nodes:
		d._enter(n)
	return d


func test_every_place_can_be_reached() -> void:
	var w := _built({"seventh_anchor_kept": true})
	var r: Dictionary = MapCheck.run(w["grid"], RulesDB.get_entry("map", MAP))
	assert_eq(r["unreached"], [])


func test_crossing_the_gate_needs_the_wick_and_travels() -> void:
	for wick: bool in [false, true]:
		var w := _built({"knows_wick": true} if wick else {})
		var d: RefCounted = Dialogue.start(w, "calledan_threshold", w["party"][0], null)
		var gotos: Array = d.options().map(func(o: Dictionary) -> String: return str(d.node()["options"][o["index"]].get("goto", "")))
		assert_eq("cross" in gotos, wick)
		assert_eq("shut" in gotos, not wick)
	var w2 := _built({"knows_wick": true})
	_talk(w2, "calledan_threshold", null, ["cross"])
	assert_eq(str(w2.get("pending_travel", {}).get("to", "")), MAP)


func test_square_sides_leave_when_they_join_you() -> void:
	var w := _built({"ashcloak_allied": true, "house_protected": true})
	assert_true(_by_id(w, "marok_square") != null and _by_id(w, "serei_square") != null and _by_id(w, "osrel_square") != null)
	_talk(w, "calledan_factions", null, ["ashcloak"])
	assert_true(w["flags"].has("act3_with_ashcloak"))
	Quests.apply_flags(w)
	assert_eq(_of(w, "ashcloak_square").size(), 0, "광장을 떠나")
	assert_eq(_of(w, "ashcloak_ally").size(), 4, "정문에 선다")


func test_going_alone_can_be_slipped_or_blocked() -> void:
	var w := _built()
	_talk(w, "calledan_factions", null, ["alone", "slipped"])
	assert_eq(_of(w, "square_foes").size(), 0)
	for side: Array in [[{"ashcloak_slain": true}, 4], [{"house_kept_freed": true}, 3], [{}, 3]]:
		w = _built(side[0])
		_talk(w, "calledan_factions", null, ["alone", "blocked"])
		Quests.apply_flags(w)
		var foes := _of(w, "square_foes")
		assert_true(foes.all(func(c: Node) -> bool: return str(c.name).begins_with("block_")))
		assert_eq(foes.size(), int(side[1]), str(side))
		assert_eq(_of(w, "ashcloak_square").size() + _of(w, "house_square").size() + _of(w, "mage_square").size(), 0, "지켜보던 이들과 겹치지 않는다")


func test_leaving_the_square_ends_that_fight() -> void:
	var w := _built({"square_blocked": true})
	var tm: Node = w["turns"]
	for i in 4:
		w["grid"].move_creature(w["party"][i], Vector2i(75 + i, 65 + 2))
	tm.start_combat("square")
	var out := [Vector2i(100, 66), Vector2i(100, 67), Vector2i(101, 66), Vector2i(101, 67)]
	for i in 4:
		w["grid"].move_creature(w["party"][i], out[i])
	ZoneEscape.check(w)
	assert_false(tm.in_combat)
	assert_true(w["flags"].has("square_passed"))


func test_fallen_tower_is_blocked() -> void:
	var at := _obj(_built(), "tower_rubble")
	var kept := _built({"seventh_anchor_kept": true})
	assert_true(kept["grid"].object_at(at).is_empty() or kept["grid"].object_at(at).get("broken", false), "닻을 지켰으면 길이 열려 있다")
	assert_false(_built({"seventh_anchor_cut": true})["grid"].object_at(at).is_empty())


func test_isern_mends_the_spells_one_by_one() -> void:
	var w := _built({"isern_in_party": true})
	var at := _obj(w, "obs_board_a")
	var hero: Node = w["party"][3]
	w["grid"].move_creature(hero, at + Vector2i(0, 1))
	assert_true(Levers.why_not(w, at, hero) != "", "기억이 돌아오기 전에는 고칠 줄 모른다")
	w["flags"]["isern_memory_restored"] = true
	assert_eq(Levers.why_not(w, at, hero), "")
	var n := _of(w, "ca_observatory").size()
	Levers.attempt(w, at, hero, WON)
	assert_eq(_of(w, "ca_observatory").filter(func(c: Node) -> bool: return not c.dead).size(), n - 1)
	assert_eq(_of(_built({"observatory_calmed": true}), "ca_observatory").size(), 0)


func test_seven_lamps_remind_the_lamplighter() -> void:
	var w := _built()
	var lamp := _by_id(w, "lamplighter")
	_talk(w, "gnomon_gate", lamp, ["fight"])
	assert_eq(lamp.team, "enemy")
	var tm: Node = w["turns"]
	if not tm.in_combat:
		for i in 4:
			w["grid"].move_creature(w["party"][i], Vector2i(129 + i % 2, 66 + i / 2))
		tm.start_combat("gate_square")
	var hero: Node = w["party"][1]
	for i in LAMPS.size():
		assert_true(tm.in_combat, "일곱 개를 다 켜기 전에는 이어진다")
		var at := _obj(w, LAMPS[i])
		w["grid"].move_creature(hero, at + Vector2i(0, 1))
		hero.turn["action"] = 1
		assert_true(Levers.attempt(w, at, hero, WON).get("success", false), LAMPS[i])
	assert_true(w["flags"].has("lamplighter_remembers"))
	assert_true(w["flags"].has("gate_open"), "문이 열린다")
	assert_false(tm.in_combat)
	assert_false(lamp.dead)
	assert_eq(lamp.team, "neutral")


func test_putting_out_the_lamp_halves_him() -> void:
	var w := _built({"leonic_in_party": true})
	var lamp := _by_id(w, "lamplighter")
	_talk(w, "gnomon_gate", lamp, ["lamp_out"])
	assert_eq(lamp.hp, int(lamp.hp_max / 2))


func test_ashcloaks_fight_beside_you() -> void:
	var w := _built({"act3_with_ashcloak": true})
	for i in 4:
		w["grid"].move_creature(w["party"][i], Vector2i(129 + i % 2, 66 + i / 2))
	_talk(w, "gnomon_gate", _by_id(w, "lamplighter"), ["fight"])
	var tm: Node = w["turns"]
	if not tm.in_combat:
		tm.start_combat("gate_square")
	var kn := _of(w, "ashcloak_ally")
	assert_eq(kn.filter(func(c: Node) -> bool: return c.team == "party" and c in tm.order).size(), 4)
	tm.end_combat("victory")
	assert_true(kn.all(func(c: Node) -> bool: return c.team == "neutral"))


func test_ways_into_the_tower() -> void:
	var trs: Array = RulesDB.get_entry("map", MAP)["transitions"]
	# 탑과 마당 우물 아래 옥·왕립 서고 아래뿐이고, 둘 다 칼레단으로만 돌아온다(도시 밖으로 새는 길이 아니다)
	assert_true(trs.all(func(t: Dictionary) -> bool: return t["to"] in ["gnomon", "lightless_gaol", "name_library"]), "성문으로는 못 나간다")
	assert_true(RulesDB.get_entry("map", "lightless_gaol")["transitions"].all(func(t: Dictionary) -> bool: return t["to"] == MAP), "옥에서는 칼레단으로만 나온다")
	assert_true(RulesDB.get_entry("map", "name_library")["transitions"].all(func(t: Dictionary) -> bool: return t["to"] in [MAP, "memory_arena"]), "서고에서도 칼레단으로만 나온다(책 속은 막다른 곳)")
	for node: String in ["kept", "house_door", "lamp_down"]:
		var w := _built()
		_talk(w, "gnomon_gate", _by_id(w, "lamplighter"), [node])
		assert_true(w["flags"].has("gate_open"), node)
	var w2 := _built({"gate_open": true})
	assert_true(Dialogue.requires_met(w2, trs[0]["when"]))
	assert_true(Dialogue.requires_met(_built({"greyear_tunnel_map": true}), trs[1]["when"]))
	assert_false(Dialogue.requires_met(_built(), trs[1]["when"]))


func test_only_one_innkeeper_stands_at_the_counter() -> void:
	for f: Dictionary in [{}, {"act1_refugees_saved": true}, {"dead_orel": true}, {"act1_refugees_saved": true, "dead_orel": true}]:
		var w := _built(f)
		var n := 0
		for id: String in ["inn_halda", "inn_orel", "inn_keeper_other"]:
			n += 1 if _by_id(w, id) != null else 0
		assert_eq(n, 1, str(f))

extends "res://tests/region_case.gd"
## 동료는 먼저 거절한다(2026-12-26, docs/plan/OPENING_AND_COMPANIONS.md 2단계): 첫 만남의 거절 → 볼일 → 다시 만남 → 합류.

const Migrate := preload("res://scripts/rules/save_migrate.gd")
const Deeds := preload("res://scripts/rules/deeds.gd")


func _recruited(w: Dictionary, id: String) -> bool:
	return w["flags"].has(id + "_recruited")


func _regard(w: Dictionary, id: String, marks: Array) -> void:
	for m: String in marks:
		Deeds.mark(w, [m], true, false, id)


func _solo(w: Dictionary, at: Vector2i) -> void:
	for p: Node in w["party"].slice(1):
		w["grid"].remove(p)
	w["party"] = [w["party"][0]]
	w["grid"].remove(w["party"][0])
	w["grid"].place(w["party"][0], at)


## 골짜기의 첫 대화(torvan·isern·tis)는 어느 노드로 끝나도 합류하지 않는다
func test_first_talk_never_recruits() -> void:
	for id: String in ["recruit_torvan", "recruit_tis"]:
		for n: Dictionary in RulesDB.get_entry("dialogue", id)["nodes"]:
			for e: Dictionary in n.get("effects", []):
				assert_true(str(e["type"]) != "recruit", "%s/%s" % [id, n["id"]])
	for n: Dictionary in RulesDB.get_entry("dialogue", "recruit_isern")["nodes"]:
		if n.get("effects", []).any(func(e: Dictionary) -> bool: return e["type"] == "recruit"):
			assert_eq(n["id"], "whole", "이세른은 석 줄이 모여야")


func test_torvan_goes_to_dig_only_out_of_sight() -> void:
	var w := built("ashbrook_vale")
	_solo(w, Vector2i(80, 128))
	var t := who(w, "torvan")
	var from: Vector2i = w["grid"].cell_of(t)
	w["flags"]["torvan_met"] = true
	Quests.apply_flags(w)
	assert_eq(w["grid"].cell_of(t), from, "보는 앞에서 사라지지 않는다")
	w["grid"].remove(w["party"][0])
	w["grid"].place(w["party"][0], Vector2i(76, 95))
	Quests.apply_flags(w)
	assert_true(w["grid"].distance(w["grid"].cell_of(t), Vector2i(85, 104)) <= 1, "사당 옆 무덤으로")
	assert_eq(t.get_meta("dialogue"), "torvan_graves")
	# 저장했다 불러와도 그 자리, 그 대화
	var r := SaveGame.rebuild(SaveGame.parse(JSON.stringify(SaveGame.snapshot(w))))
	for n: Node in r["nodes"]:
		own(n)
	var t2 := who(r["world"], "torvan")
	assert_true(r["world"]["grid"].distance(r["world"]["grid"].cell_of(t2), Vector2i(85, 104)) <= 1)
	assert_eq(t2.get_meta("dialogue"), "torvan_graves")


func test_the_standoff_ends_when_grushak_runs() -> void:
	var d: Dictionary = RulesDB.get_entry("dialogue", "recruit_torvan")
	assert_eq(Dialogue.start_node({"flags": {}}, d), "standoff")
	assert_eq(Dialogue.start_node({"flags": {"grushak_ran": true}}, d), "greet", "쫓아낸 뒤에는 대치 중이 아니다")


func test_torvan_joins_when_he_has_seen_enough() -> void:
	var w := built("ashbrook_vale", {"torvan_met": true})
	talk(w, "torvan_graves", "torvan", ["dig", "greet", "ask_cold"])
	assert_true(w["flags"].has("torvan_unsure"))
	assert_false(_recruited(w, "torvan"), "무덤 하나로는 모른다")
	_regard(w, "torvan", ["mercy"])
	talk(w, "torvan_graves", "torvan", ["ask_warm", "join"])
	assert_true(_recruited(w, "torvan"))


func test_torvan_last_chance_at_the_march() -> void:
	var cool := built("vartan_march", {"torvan_met": true})
	_regard(cool, "torvan", ["cruelty"])
	talk(cool, "recruit_torvan_march", "torvan", ["cold", "join_cold"])
	assert_true(_recruited(cool, "torvan"), "언짢아도 이야기하면 온다")
	var late := built("vartan_march")
	talk(late, "recruit_torvan_march", "torvan", ["followed", "join"])
	assert_true(_recruited(late, "torvan"), "처음 보는 사이")


func test_isern_wants_her_three_lines() -> void:
	var w := built("ashbrook_vale")
	talk(w, "recruit_isern", "isern", ["offer", "terms", "talk"])
	assert_true(w["flags"].has("isern_asked"))
	for l: String in ["shrine", "farm", "bridge"]:
		w["dialogue_tags"]["isern_line_" + l] = true
	talk(w, "recruit_isern", "isern", ["got_shrine", "talk", "got_farm", "talk", "got_bridge", "talk", "whole"])
	assert_true(_recruited(w, "isern"))


func test_isern_remembers_a_made_up_line() -> void:
	var w := built("ashbrook_vale")
	talk(w, "recruit_isern", "isern", ["offer", "terms", "talk", "lied"])
	assert_true(Deeds.leaning(w, "isern") < 0)
	for l: String in ["shrine", "farm", "bridge"]:
		w["dialogue_tags"]["isern_line_" + l] = true
	talk(w, "recruit_isern", "isern", ["got_shrine", "talk", "got_farm", "talk", "got_bridge", "talk", "whole_cold"])
	assert_false(_recruited(w, "isern"), "받을 건 받고 먼저 간다")
	var e := built("ember_road", {"isern_met": true, "isern_lied": true, "wreck_calc_found": true})
	e["regard"] = w["regard"]
	talk(e, "recruit_isern_wagon", "isern", ["calc", "join_cold"])
	assert_true(_recruited(e, "isern"), "사과하면 빈칸으로 다시")


func test_tis_comes_to_the_pass_on_her_own() -> void:
	var w := built("ashbrook_vale", {}, {"tis_not_bandit": true})
	talk(w, "recruit_tis", "tis", ["caught", "covered"])
	assert_true(w["flags"].has("tis_owes"))
	assert_false(_recruited(w, "tis"))
	Quests.apply_flags(w)
	assert_true(w["grid"].distance(w["grid"].cell_of(who(w, "tis")), Vector2i(147, 74)) <= 1, "동쪽 고갯길")
	talk(w, "tis_road", "tis", ["lip", "greet", "debt", "join"])
	assert_true(_recruited(w, "tis"), "덮어 주고 입술을 봐 주면 부탁한다")


func test_tis_threatened_runs_and_can_be_asked() -> void:
	var w := built("ashbrook_vale", {}, {"tis_not_bandit": true})
	talk(w, "recruit_tis", "tis", ["caught", "coerced"])
	Quests.apply_flags(w)
	assert_eq(who(w, "tis"), null, "알겠다더니 달아난다")
	var m := built("vartan_march", w["flags"])
	talk(m, "recruit_tis_camp", "tis", ["asked", "join"])
	assert_true(_recruited(m, "tis"))
	var never := built("vartan_march")
	talk(never, "recruit_tis_camp", "tis", ["mark"])


## 만난 사람은 곁에서 한 일을 합류 전에도 본다. 안 만났거나 멀면 모른다
func test_people_you_met_are_watching() -> void:
	var w := built("ashbrook_vale")
	_solo(w, Vector2i(80, 128))
	Deeds.mark(w, ["mercy"], true)
	assert_eq(Deeds.leaning(w, "torvan"), 0, "아직 만나지 않았다")
	w["flags"]["torvan_met"] = true
	w["flags"]["isern_met"] = true
	Deeds.mark(w, ["honesty"], true)
	assert_eq(Deeds.leaning(w, "torvan"), 1, "세 걸음 앞")
	assert_eq(Deeds.leaning(w, "isern"), 0, "서른 칸 밖")
	Deeds.mark(w, ["honesty"], true, true)
	assert_eq(Deeds.leaning(w, "isern"), 1, "소문난 일은 듣는다")


# ---------- 없어진 맵의 저장 ----------

func _old_save(here: bool) -> Dictionary:
	var w := built("ashbrook_vale" if here else "ember_road", {"torvan_recruited": true, "goblins_fed_watch": true})
	w["party"][0].inventory["gold"] = 77
	w["party"][0].inventory["raider_key"] = 1
	var snap: Dictionary = JSON.parse_string(JSON.stringify(SaveGame.snapshot(w)))
	snap["meta"] = {"map_id": "ashbrook_vale" if here else "ember_road"}
	if here:
		snap["world"]["map_id"] = "fallen_watch"
		snap["meta"]["map_id"] = "fallen_watch"
		for id: String in snap["creatures"].keys():
			if id not in snap["party"]:
				snap["creatures"].erase(id)
	else:
		snap["world"]["map_states"] = {"fallen_watch": {"world": {}, "creatures": {}}}
	return snap


func test_a_save_made_in_the_removed_watch_opens_in_the_vale() -> void:
	var r := SaveGame.rebuild(SaveGame.parse(JSON.stringify(_old_save(true))))
	for n: Node in r["nodes"]:
		own(n)
	var w: Dictionary = r["world"]
	assert_eq(w["map_id"], "ashbrook_vale")
	assert_eq(r["party"].size(), 4)
	assert_eq(int(r["party"][0].inventory["gold"]), 77)
	assert_false(r["party"][0].inventory.has("raider_key"), "열 상자가 없는 열쇠")
	assert_true(w["grid"].distance(w["grid"].cell_of(r["party"][0]), Vector2i(79, 132)) <= 2)
	assert_eq(who(w, "grushak"), null, "이미 지나온 고블린은 다시 서 있지 않는다")
	assert_eq(who(w, "torvan"), null)
	assert_true(who(w, "bruna") != null, "골짜기 사람들은 그대로")
	assert_true(w["flags"].has("goblins_fed_watch"))


func test_a_save_that_passed_the_watch_keeps_going() -> void:
	var snap := SaveGame.parse(JSON.stringify(_old_save(false)))
	assert_false(snap["world"]["map_states"].has("fallen_watch"))
	assert_eq(snap["world"]["map_id"], "ember_road")
	assert_true(snap["world"]["gone"].has("ashbrook_vale:grushak"))


## 남쪽 길의 고블린(2026-12-26): 물리치거나 통행세를 내면 구역이 정리되어 일지가 끝난다. 처음 섰을 때는 끝나지 않는다
func test_south_road_quest_closes_either_way() -> void:
	for way: String in ["slain", "ran", "toll"]:
		var w := built("ashbrook_vale")
		_solo(w, Vector2i(79, 131))
		var ex: Node = own(load("res://scripts/rules/exploration.gd").new().setup(w, w["party"]))
		ex.check_zone_rewards()
		assert_false(w.get("quest_zones", {}).has("south_road"), "고블린이 길을 막고 있다")
		for id: String in ["grushak", "road_gob_a", "road_gob_b", "road_gob_c"]:
			var g := who(w, id)
			match way:
				"slain":
					g.dead = true
				"ran":
					w["grid"].remove(g)
				"toll":
					g.team = "neutral"
		w["flags"][{"slain": "dead_grushak", "ran": "grushak_ran", "toll": "goblin_toll_passed"}[way]] = true
		ex.check_zone_rewards()
		var q: Array = load("res://scripts/rules/quests.gd").journal(w).filter(func(x: Dictionary) -> bool: return x["id"] == "road_goblins")
		assert_true(q.size() == 1 and q[0]["done"], way)

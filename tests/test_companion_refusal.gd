extends "res://tests/region_case.gd"
## 동료는 먼저 거절한다 — 3단계(2026-12-26, docs/plan/OPENING_AND_COMPANIONS.md): 브루나·레오닉·이렌·사이라·오르소.

const Deeds := preload("res://scripts/rules/deeds.gd")
const Rest := preload("res://scripts/rules/rest.gd")
const LAID := {"bruna_fight_together": true, "bruna_graves_laid": true}


func _in(w: Dictionary, id: String) -> bool:
	return flag(w, id + "_recruited")


func _cool(w: Dictionary, id: String) -> void:
	var bad := "cruelty" if int(RulesDB.get_entry("regard", id)["likes"].get("cruelty", 0)) < 0 else "greed"
	for _i in 4:  # 깃발로 이미 쌓인 좋은 일보다 많게
		Deeds.mark(w, [bad], true, false, id)
	assert_true(Deeds.leaning(w, id) < 0, id + " 언짢음")


func _night(w: Dictionary) -> void:
	assert_true(Rest.long_rest(w, w["party"], {"tiny_hut": true})["ok"])


## 캠프에는 파티 자리가 없다(다른 맵에서 걸어 들어온다) — 골짜기의 네 사람을 모닥불 곁에 세운다
func _camp(flags: Dictionary) -> Dictionary:
	var from := built("ashbrook_vale")
	var w := built("camp", flags)
	w["party"] = from["party"]
	for i in 4:
		from["grid"].remove(w["party"][i])
		w["grid"].place(w["party"][i], Vector2i(4 + i, 7))
	return w


func _start(w: Dictionary, dialogue: String, npc: String) -> String:
	return Dialogue.start(w, dialogue, w["party"][0], who(w, npc)).node_id


## 만난 자리에서 바로 합류시키는 대화가 없다
func test_the_first_place_never_recruits() -> void:
	for id: String in ["iren_convoy", "iren_tithe", "recruit_orso"]:
		for n: Dictionary in RulesDB.get_entry("dialogue", id)["nodes"]:
			assert_false(n.get("effects", []).any(func(e: Dictionary) -> bool: return str(e["type"]) == "recruit"), "%s/%s" % [id, n["id"]])


func test_everyone_keeps_a_ledger_before_joining() -> void:
	for id: String in ["bruna", "leonic", "iren", "sayra", "orso"]:
		assert_eq(str(RulesDB.get_entry("regard", id).get("met", "")), id + "_met")


# ---------- 브루나 ----------

func test_bruna_leaves_once_the_six_have_names() -> void:
	var w := built("ashbrook_vale", LAID)
	talk(w, "recruit_bruna", "bruna", ["ask", "terms", "leave"])
	assert_true(flag(w, "bruna_asked"))
	assert_false(quest(w, "bruna_six").is_empty(), "일지에 적힌다")
	assert_eq(_start(w, "recruit_bruna", "bruna"), "waiting")
	w["dialogue_tags"]["bruna_names_found"] = true
	talk(w, "recruit_bruna", "bruna", ["names", "join"])
	assert_true(_in(w, "bruna"))
	assert_true(quest(w, "bruna_six")["done"])


func test_the_toll_board_has_the_names() -> void:
	var w := built("ashbrook_vale")
	for e: Dictionary in RulesDB.get_entry("map", "ashbrook_vale")["examines"]:
		if str(e["id"]) == "toll_board":
			assert_eq(int(e["dc"]), 0, "굴림에 걸리지 않는 단서")
			assert_true("bruna_names_found" in e["success"]["unlock"])
	assert_true(who(w, "bruna") != null)


func test_someone_else_can_mind_the_graves() -> void:
	var w := built("ashbrook_vale", LAID.merged({"goblins_resettled": true}))
	talk(w, "recruit_bruna", "bruna", ["ask", "terms", "keeper", "join"])
	assert_true(_in(w, "bruna"))


func test_names_after_leaving_her_can_still_come_away() -> void:
	var w := built("ashbrook_vale", LAID.merged({"bruna_asked": true}), {"bruna_names_found": true})
	talk(w, "recruit_bruna", "bruna", ["names", "leave"])
	talk(w, "recruit_bruna", "bruna", ["join"])
	assert_true(_in(w, "bruna"))


func test_a_soured_bruna_takes_the_names_and_goes_on_alone() -> void:
	var w := built("ashbrook_vale", LAID.merged({"bruna_asked": true, "bruna_met": true}), {"bruna_names_found": true})
	_cool(w, "bruna")
	talk(w, "recruit_bruna", "bruna", ["names_cold"])
	assert_false(_in(w, "bruna"))
	var m := built("vartan_march", {"bruna_met": true, "bruna_asked": true, "bruna_names_given": true})
	m["regard"] = w["regard"]
	talk(m, "recruit_bruna_camp", "bruna", ["mark", "carry", "sung", "excuse"])
	assert_false(_in(m, "bruna"), "변명에는 넘어가지 않는다")
	talk(m, "recruit_bruna_camp", "bruna", ["carry", "sung", "cold"])
	assert_true(_in(m, "bruna"))


func test_bruna_is_in_one_place_at_a_time() -> void:
	assert_true(who(built("ashbrook_vale", {"bruna_at_march": true}), "bruna") == null)


# ---------- 레오닉 ----------

func test_leonic_declines_then_goes_to_see_for_herself() -> void:
	var w := built("vartan_march", {}, {"leonic_shadow_lag": true, "camp_roll_seen": true})
	talk(w, "recruit_leonic", "leonic", ["ask", "rumor", "leave"])
	assert_false(_in(w, "leonic"))
	talk(w, "recruit_leonic", "leonic", ["shadow", "kept", "greet", "roll", "join"])
	assert_true(_in(w, "leonic"))
	assert_true(quest(w, "leonic_roll")["done"])


func test_leonic_needs_something_in_writing() -> void:
	var w := built("vartan_march", {}, {"camp_roll_seen": true})
	talk(w, "recruit_leonic", "leonic", ["roll", "not_yet", "greet", "leave"])
	assert_false(_in(w, "leonic"))
	w["dialogue_tags"]["tithe_ledger_found"] = true
	talk(w, "recruit_leonic", "leonic", ["ledger", "join_ask"])
	assert_true(_in(w, "leonic"))


func test_leonic_walks_up_on_her_own_on_tithe_night() -> void:
	var w := built("vartan_march", {"leonic_met": true, "leonic_asked": true})
	talk(w, "tithe_night", "odric", ["leonic_comes", "leonic_defy"])
	assert_true(flag(w, "act1_refugees_saved") and flag(w, "leonic_defied_father"))
	assert_eq(_start(w, "recruit_leonic", "leonic"), "after_defied")
	talk(w, "recruit_leonic", "leonic", ["join_after"])
	assert_true(_in(w, "leonic"))


func test_telling_her_secret_frees_the_line_and_costs_her_trust() -> void:
	var w := built("vartan_march", {"leonic_met": true, "leonic_pact_glimpsed": true})
	talk(w, "tithe_night", "odric", ["want", "decide", "told_shadow", "stand_down"])
	assert_true(flag(w, "act1_refugees_saved") and flag(w, "leonic_secret_told"))
	assert_eq(Deeds.seen_count(w, "leonic", "deceit"), 1, "장부에 남는다")
	var d := Dialogue.start(w, "recruit_leonic", w["party"][0], who(w, "leonic"))
	assert_eq(d.node_id, "after_saved")
	talk(w, "recruit_leonic", "leonic", ["told", "join_cold"])
	assert_true(_in(w, "leonic"), "사과하면 한 걸음 떨어져서 온다")


func test_leonic_after_every_way_the_night_can_end() -> void:
	for way: Array in [["act1_refugees_given", ["cold", "join_cold"]], ["act1_odric_blackmailed", ["join_after"]], ["act1_refugees_saved", ["join_after"]],
			["leonic_stood_by_father", ["join_after"]]]:
		var w := built("vartan_march", {way[0]: true})
		talk(w, "recruit_leonic", "leonic", way[1])
		assert_true(_in(w, "leonic"), str(way[0]))


# ---------- 이렌·사이라·오르소: 거절하고, 밤에 캠프로 ----------

func test_iren_refuses_on_the_road_and_comes_at_night() -> void:
	for how: String in ["let_go", "complete"]:
		var w := built("vartan_march", {"act1_refugees_given": true})
		talk(w, "iren_convoy", "iren", [how, "refuse"])
		assert_false(_in(w, "iren"))
		assert_true(who(_camp({}), "iren") == null, "전에는 캠프에 없다")
		var c := _camp(w["flags"])
		talk(c, "recruit_iren_camp", "iren", ["why", "join"])
		assert_true(_in(c, "iren"))


## 줄을 보낸 뒤에는 물러나게 할 수 없다 — 그래야 호송 길에서 만난다
func test_iren_cannot_be_turned_back_after_the_line_leaves() -> void:
	for given: bool in [false, true]:
		var w := built("vartan_march", {"act1_refugees_given": true} if given else {})
		var d := Dialogue.start(w, "iren_tithe", w["party"][0], who(w, "iren"))
		assert_eq(d.options().any(func(r: Dictionary) -> bool: return str(d.node()["options"][r["index"]].get("success", "")) == "withdrew"), not given)


func test_iren_asks_what_two_hundred_weighs() -> void:
	var w := _camp({"act1_refugees_given": true, "iren_met": true, "iren_let_one_go": true})
	_cool(w, "iren")
	talk(w, "recruit_iren_camp", "iren", ["price", "light"])
	assert_eq(_start(w, "recruit_iren_camp", "iren"), "waiting")
	_night(w)
	assert_eq(_start(w, "recruit_iren_camp", "iren"), "morning")
	talk(w, "recruit_iren_camp", "iren", ["join"])
	assert_true(_in(w, "iren"))


func test_iren_sent_home_stands_at_the_stairs() -> void:
	var w := _camp({"act1_refugees_given": true, "iren_let_one_go": true})
	talk(w, "recruit_iren_camp", "iren", ["home"])
	assert_true(who(_camp(w["flags"]), "iren") == null)
	assert_true(who(built("house_of_evening", w["flags"]), "iren_guard") != null)


func test_sayra_watches_for_a_night() -> void:
	var w := _camp({"act1_refugees_saved": true, "ashcloak_truce": true})
	talk(w, "recruit_sayra", "sayra", ["why", "mark", "refuse", "settle"])
	assert_false(_in(w, "sayra"))
	assert_eq(_start(w, "recruit_sayra", "sayra"), "watching", "같은 날 다시 물어도 소용없다")
	_night(w)
	talk(w, "recruit_sayra", "sayra", ["join"])
	assert_true(_in(w, "sayra"))


func test_a_wary_sayra_wants_an_answer() -> void:
	var w := _camp({"act1_refugees_saved": true, "ashcloak_truce": true, "sayra_met": true, "sayra_asked": true})
	_cool(w, "sayra")
	talk(w, "recruit_sayra", "sayra", ["doubt", "join"])
	assert_true(_in(w, "sayra"))


func test_orso_goes_as_far_as_the_relic_room() -> void:
	var w := built("vartan_march", {"act1_odric_blackmailed": true})
	talk(w, "recruit_orso", "orso", ["free", "vault"])
	assert_false(_in(w, "orso"))
	assert_true(Dialogue.requires_met(w, RulesDB.get_entry("dialogue", "orso_relics")["on_enter"]["requires"]), "창고 장면은 동행하지 않아도 열린다")
	talk(w, "orso_relics", "orso", ["returned"])
	var c := _camp(w["flags"])
	talk(c, "recruit_orso_camp", "orso", ["sold", "join"])
	assert_true(_in(c, "orso"))
	assert_true(who(built("vartan_march", c["flags"]), "orso") == null, "지하실에는 이제 없다")


func test_a_wary_orso_sleeps_with_his_shoes_on() -> void:
	var w := _camp({"act1_odric_blackmailed": true, "orso_met": true, "orso_freed": true})
	_cool(w, "orso")
	talk(w, "recruit_orso_camp", "orso", ["sold", "heard"])
	assert_eq(_start(w, "recruit_orso_camp", "orso"), "sleeping")
	_night(w)
	talk(w, "recruit_orso_camp", "orso", ["join"])
	assert_true(_in(w, "orso"))

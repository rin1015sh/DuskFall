extends "res://tests/test_case.gd"
## 동료와의 밤(2026-12-26 — bonds.gd): 눈치채기 → 고백 → 고비, 벗으로 남기, 두 사람과 깊어졌을 때, 사건 뒤의 밤, 에필로그.

const Builder := preload("res://scripts/rules/character_builder.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Bonds := preload("res://scripts/rules/bonds.gd")
const Favor := preload("res://scripts/rules/favor.gd")
const Rest := preload("res://scripts/rules/rest.gd")
const CompanionTalk := preload("res://scripts/rules/companion_talk.gd")
const Epilogue := preload("res://scripts/rules/epilogue.gd")
const WHO := ["torvan", "tis", "isern", "bruna", "leonic", "iren", "sayra", "orso"]
## 고백과 고비가 열리는 깃발 하나씩
const STORY := {"torvan": "torvan_daughter_woken", "tis": "tis_own_voice", "isern": "isern_memory_restored", "bruna": "bruna_goddess_released",
	"leonic": "leonic_pact_broken", "iren": "iren_turned", "sayra": "sayra_forgiven", "orso": "orso_confessed"}


func _world(names: Array, camp := []) -> Dictionary:
	var w := make_world(["............", "............", "............"])
	w["party"] = []
	w["roster"] = []
	var i := 0
	for nm: String in ["hero"] + names + camp:
		var c: Node = own(Builder.build(legacy_spec("fighter", 5))["creature"])
		c.name = nm
		w["grid"].place(c, Vector2i(i, 1))
		w["roster" if nm in camp else "party"].append(c)
		i += 1
	w["party"][0].set_meta("leader", true)
	w["flags"] = {"act2_started": true, "dream1_seen": true, "night_border": true}
	w["map_id"] = "test"
	w["at_camp"] = true
	return w


func _play(w: Dictionary, id: String, path: Array) -> RefCounted:
	var seats := Bonds.seats(w, RulesDB.get_entry("dialogue", id))
	var d: RefCounted = Dialogue.start(w, id, seats["speaker"], seats["npc"])
	for want: String in path:
		var hit := false
		for row: Dictionary in d.options():
			if int(row["index"]) < d.node()["options"].size() and str(d.node()["options"][row["index"]].get("goto", "")) == want:
				d.choose(row["index"], {})
				hit = true
				break
		assert_true(hit, "%s: %s → %s" % [id, d.node_id, want])
	return d


func test_love_goes_through_three_nights_for_everyone() -> void:
	for id: String in WHO:
		var w := _world([], [id])  # 캠프에서 쉬던 동료와도
		assert_eq(Rest.rest_dialogue(w), "", id + " 아직 서먹하다")
		Favor.add(w, id, 45)
		if id == "iren":
			w["flags"]["iren_recruited"] = true
		assert_eq(Rest.rest_dialogue(w), "bond_%s_1" % id)
		assert_eq(CompanionTalk.dialogue_for(w, Bonds.present(w, id)), "bond_%s_1" % id, "말을 걸어도 열린다")
		_play(w, "bond_%s_1" % id, ["ask", "spark"])
		assert_eq(Rest.rest_dialogue(w), "bond_%s_2" % id)
		var d := _play(w, "bond_%s_2" % id, [])
		assert_eq(d.node_id, "heart", "마음을 비쳤으면 고백부터")
		_play(w, "bond_%s_2" % id, ["yes", "dark"])
		assert_true(Bonds.in_love(w, id), id)
		assert_false(str(Rest.rest_dialogue(w)).begins_with("bond_"), id + " 고비는 그 사람의 이야기 뒤에")
		w["flags"][STORY[id]] = true
		assert_eq(Rest.rest_dialogue(w), "bond_%s_3" % id)
		_play(w, "bond_%s_3" % id, ["good"])
		assert_true(w["flags"].has("true_" + id))
		assert_true(_play(w, "camp_%s_act2" % id, ["close"]).node_id == "close", id + " 캠프의 다정한 말")
		var ends := Favor.value(w, id)
		_play(w, "camp_%s_act2" % id, ["close", "close_end"])
		assert_false(Bonds.in_love(w, id), "헤어질 수 있다")
		assert_true(Favor.value(w, id) < ends)


func test_friendship_is_a_whole_road_too() -> void:
	for id: String in WHO:
		var w := _world([id])
		Favor.add(w, id, 45)
		_play(w, "bond_%s_1" % id, ["pal"])
		var d := _play(w, "bond_%s_2" % id, [])
		assert_eq(d.node_id, "greet")
		_play(w, "bond_%s_2" % id, ["pal"])
		w["flags"][STORY[id]] = true
		_play(w, "bond_%s_3" % id, ["pal"])
		assert_true(Bonds.loves(w).is_empty())
		assert_true(Favor.value(w, id) > 45)
		assert_false(str(Rest.rest_dialogue(w)).begins_with("bond_"))
		# 거절해도 마음이 상하지 않는다
		w = _world([id])
		Favor.add(w, id, 45)
		_play(w, "bond_%s_1" % id, ["spark"])
		var v := Favor.value(w, id)
		_play(w, "bond_%s_2" % id, ["no"])
		assert_true(Favor.value(w, id) >= v and not Bonds.in_love(w, id))


func test_two_loves_both_ask() -> void:
	var w := _world(["tis", "torvan"], ["bruna"])
	for id: String in ["tis", "torvan"]:
		w["flags"]["love_" + id] = true
	assert_eq(Rest.rest_dialogue(w), "bond_two")
	var d := _play(w, "bond_two", ["both"])
	var names: Array = d.options().map(func(r: Dictionary) -> String: return str(d.node()["options"][r["index"]]["goto"]))
	assert_eq(names, ["with_torvan", "with_tis", "none"], "연인만 고를 수 있다")
	_play(w, "bond_two", ["with_tis"])
	assert_eq(Bonds.loves(w), ["tis"])
	assert_true(Favor.value(w, "torvan") <= -Bonds.HURT + 1, "마음이 상한다(솔직했던 몫 1은 남는다)")
	assert_true(Rest.rest_dialogue(w) != "bond_two", "한 번 정하면 다시 묻지 않는다")
	w["flags"]["love_bruna"] = true
	_play(w, "bond_two", ["none"])
	assert_true(Bonds.loves(w).is_empty())
	# 고백 자리에서 이미 있는 사람을 말할 수 있다
	w = _world(["tis", "orso"])
	w["flags"]["love_tis"] = true
	w["flags"]["spark_orso"] = true
	_play(w, "bond_orso_2", ["taken"])
	assert_eq(Bonds.loves(w), ["tis"])


func test_closest_companion_comes_first_and_the_dead_do_not() -> void:
	var w := _world(["tis"], ["torvan"])
	Favor.add(w, "tis", 25)
	Favor.add(w, "torvan", 60)
	assert_eq(Rest.rest_dialogue(w), "bond_torvan_1", "캠프에 있는 동료도")
	Bonds.present(w, "torvan").dead = true
	assert_eq(Rest.rest_dialogue(w), "bond_tis_1")


func test_nights_after_events_have_three_faces() -> void:
	for ev: Array in [["night_tithe", "act1_refugees_saved"], ["night_border", "act2_started"], ["night_anchor", "first_anchor_cut"]]:
		for id: String in WHO:
			var w := _world([id])
			w["flags"][ev[1]] = true
			var plain := str(_play(w, ev[0], [id]).text())
			w = _world([id])
			w["flags"].merge({ev[1]: true, "love_" + id: true})
			var love := str(_play(w, ev[0], [id]).text())
			w = _world([id])
			Favor.add(w, id, -5)
			var cold := str(_play(w, ev[0], [id]).text())
			assert_true(plain != love and love != cold and cold != plain, "%s %s" % [ev[0], id])
	var w := _world(["tis"])
	w["flags"]["first_anchor_cut"] = true
	_play(w, "night_anchor", ["tis", "greet", "sleep"])
	assert_true(w["flags"].has("night_anchor"))


func test_last_night_and_epilogue_remember_love() -> void:
	for id: String in WHO:
		var w := _world([id])
		w["flags"].merge({"love_" + id: true, "true_" + id: true})
		_play(w, "camp_last_night", [id, id + "_love"])
		assert_true(w["flags"].has("vow_" + id))
		w["flags"].merge({"world_sun_set": true, "act3_sun_set_free": true, "iren_chose_end": true})
		assert_true("love_%s_sun" % id in _slides(w), id)
		Bonds.present(w, id).dead = true
		assert_true("love_%s_fallen" % id in _slides(w), id + " 잃은 뒤")
		w["flags"]["ended_" + id] = true
		assert_false("love_%s_fallen" % id in _slides(w), id + " 헤어진 사이")


func _slides(w: Dictionary) -> Array:
	return Epilogue.slides(w).map(func(s: Dictionary) -> String: return str(s["id"]))

extends "res://tests/test_case.gd"
## 동료에게 말 걸기(2026-12-15): 캠프에서만, 막·플래그에 맞는 대화(companion_talk 데이터), 캠프 대기 동료와는 대화 안에서 교대.

const CampParty := preload("res://scripts/rules/camp_party.gd")
const CompanionTalk := preload("res://scripts/rules/companion_talk.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")


func _camp(names: Array) -> Dictionary:
	var w := make_world(["........"])
	var party: Array = []
	for i in names.size():
		var c := make_creature({"team": "party"})
		c.name = names[i]
		w["grid"].place(c, Vector2i(i, 0))
		party.append(c)
	w["party"] = party
	w["roster"] = []
	w["at_camp"] = true
	return w


func test_act_picks_camp_dialogue() -> void:
	var w := _camp(["hero", "torvan"])
	var hero: Node = w["party"][0]
	var t: Node = w["party"][1]
	assert_eq(CompanionTalk.talk_id(w, hero, t), "camp_torvan_act1")
	w["flags"] = {"act2_started": true}
	assert_eq(CompanionTalk.talk_id(w, hero, t), "camp_torvan_act2")
	w["flags"]["act3_started"] = true
	assert_eq(CompanionTalk.talk_id(w, hero, t), "camp_torvan_act2", "3막 캠프 대화가 없으면 2막 것을 이어 쓴다")
	w["flags"]["last_night_seen"] = true
	assert_eq(CompanionTalk.talk_id(w, hero, t), "torvan_gate", "마지막 밤 뒤엔 3단계 대화가 먼저")
	w["flags"]["torvan_held_gate"] = true
	assert_eq(CompanionTalk.talk_id(w, hero, t), "camp_torvan_act2", "3단계는 한 번")


func test_only_at_camp_and_only_companions() -> void:
	var w := _camp(["hero", "isern"])
	var hero: Node = w["party"][0]
	var i: Node = w["party"][1]
	assert_eq(CompanionTalk.talk_id(w, hero, hero), "", "자기 자신과는 아니다")
	w["at_camp"] = false
	assert_eq(CompanionTalk.talk_id(w, hero, i), "", "캠프 밖에서는 열리지 않는다")
	w["at_camp"] = true
	assert_eq(CompanionTalk.talk_id(w, hero, i), "camp_isern_act1")
	w["party"].erase(i)
	assert_eq(CompanionTalk.talk_id(w, hero, i), "", "영입하지 않은 사람")
	w["roster"].append(i)
	assert_eq(CompanionTalk.talk_id(w, hero, i), "camp_isern_act1", "캠프 대기 동료도")
	i.dead = true
	assert_eq(CompanionTalk.talk_id(w, hero, i), "")


func test_every_companion_has_act1_talk() -> void:
	for n: String in ["torvan", "isern", "tis", "bruna", "leonic", "iren", "sayra", "orso"]:
		var w := _camp(["hero", n])
		assert_eq(CompanionTalk.talk_id(w, w["party"][0], w["party"][1]), "camp_%s_act1" % n)


func _wait(w: Dictionary, n: String, at := Vector2i(5, 0)) -> Node:
	var b := make_creature({"team": "party"})
	b.name = n
	w["grid"].place(b, at)
	w["roster"] = [b]
	return b


func _rows(d: RefCounted) -> Array:
	return d.options().filter(func(o: Dictionary) -> bool: return o["kind"] == "swap")


## 빈자리가 있으면 그냥 들어오고, 파티 동료는 캠프에 남긴다. 둘 다 제 말로 대답한다
func test_join_and_rest() -> void:
	var w := _camp(["hero", "torvan"])
	var hero: Node = w["party"][0]
	var b := _wait(w, "bruna")
	var d: RefCounted = Dialogue.start(w, CompanionTalk.talk_id(w, hero, b), hero, b)
	assert_eq(_rows(d).map(func(o: Dictionary) -> int: return o["index"]), [CampParty.JOIN])
	var r: Dictionary = d.choose(CampParty.JOIN)
	assert_true(r.get("party_changed", false) and r["entered"] and d.finished)
	assert_true(b in w["party"] and hero in w["party"] and not b in w["roster"], "셋이 된다")
	assert_true(str(d.text()["ko"]) != "", "대답이 있다")
	var d2: RefCounted = Dialogue.start(w, CompanionTalk.talk_id(w, hero, b), hero, b)
	assert_eq(_rows(d2).map(func(o: Dictionary) -> int: return o["index"]), [CampParty.REST])
	d2.choose(CampParty.REST)
	assert_true(b in w["roster"] and not b in w["party"], "캠프에 남는다")


## 네 명이면 남을 동료를 고른다(내 캐릭터는 고를 수 없다)
func test_trade_when_full() -> void:
	var w := _camp(["hero", "torvan", "isern", "tis"])
	var hero: Node = w["party"][0]
	var b := _wait(w, "bruna", Vector2i(6, 1))
	var d: RefCounted = Dialogue.start(w, CompanionTalk.talk_id(w, hero, b), hero, b)
	assert_eq(_rows(d).size(), 3, "동료 셋 가운데 한 사람")
	var t: Node = w["party"][2]
	d.choose(CampParty.TRADE + 2)
	assert_true(b in w["party"] and t in w["roster"] and hero in w["party"])
	assert_eq(w["party"].size(), 4)


func test_every_companion_answers() -> void:
	var ids: Array = RulesDB.get_entry("dialogue", CampParty.TALK)["nodes"].map(func(n: Dictionary) -> String: return n["id"])
	for n: String in ["torvan", "isern", "tis", "bruna", "leonic", "iren", "sayra", "orso"]:
		assert_true("join_" + n in ids and "rest_" + n in ids, n)
		for flags: Dictionary in [{}, {"act2_started": true}, {"act2_started": true, "act3_started": true}]:
			var w := _camp(["hero", n])
			w["flags"] = flags.duplicate()
			assert_true(CompanionTalk.talk_id(w, w["party"][0], w["party"][1]) != "", "%s: 어느 막에서나 말을 걸 수 있다 %s" % [n, flags])

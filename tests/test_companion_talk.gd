extends "res://tests/test_case.gd"
## 동료에게 말 걸기(2026-12-15): 캠프에서만, 막·플래그에 맞는 대화(companion_talk 데이터), 캠프 대기 동료와는 대화 안에서 교대.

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


func test_roster_swap_option() -> void:
	var w := _camp(["hero", "torvan"])
	var hero: Node = w["party"][0]
	var b := make_creature({"team": "party"})
	b.name = "bruna"
	w["grid"].place(b, Vector2i(5, 0))
	w["roster"] = [b]
	var d: RefCounted = Dialogue.start(w, CompanionTalk.talk_id(w, hero, b), hero, b)
	var swap: Array = d.options().filter(func(o: Dictionary) -> bool: return o["kind"] == "swap")
	assert_eq(swap.size(), 1, "대기 동료 첫 노드에 교대 선택지")
	var r: Dictionary = d.choose(Dialogue.SWAP_INDEX)
	assert_true(r.get("swapped", false))
	assert_true(d.finished)
	assert_true(b in w["party"] and hero in w["roster"], "자리를 바꾼다")
	# 파티에 있는 동료와는 교대 선택지가 없다
	var d2: RefCounted = Dialogue.start(w, CompanionTalk.talk_id(w, b, w["party"][1]), b, w["party"][1])
	assert_eq(d2.options().filter(func(o: Dictionary) -> bool: return o["kind"] == "swap").size(), 0)

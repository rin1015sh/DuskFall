extends "res://tests/test_case.gd"
## 동료가 떠난다(2026-12-16): 대화 효과 leave_party — 명단에서 빠짐·중립·짐은 캠프 보관함·stay·마지막 파티원.

const PartyLeave := preload("res://scripts/rules/party_leave.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const CompanionTalk := preload("res://scripts/rules/companion_talk.gd")
const Interact := preload("res://scripts/rules/interact.gd")


func _mate(id: String) -> Node:
	var c: Node = own(Builder.build(Builder.default_spec("fighter", 1))["creature"])
	c.name = id
	c.team = "party"
	return c


func _world() -> Dictionary:
	var w := make_world(["......"])
	var hero := _mate("hero")
	var t := _mate("torvan")
	w["grid"].place(hero, Vector2i(0, 0))
	w["grid"].place(t, Vector2i(2, 0))
	w["party"] = [hero, t]
	w["roster"] = []
	w["stash"] = {}
	return w


func test_leave_hands_over_and_goes() -> void:
	var w := _world()
	var hero: Node = w["party"][0]
	var t: Node = w["party"][1]
	t.inventory["potion_of_healing"] = 2
	t.inventory["gold"] = 30
	var gold0 := Interact.count(w, "gold", hero)
	var armor := str(t.equipment.get("armor", ""))
	assert_true(armor != "", "기본 파이터는 갑옷을 입고 있다")
	assert_true(PartyLeave.leave(w, t))
	assert_false(t in w["party"])
	assert_eq(t.team, "neutral")
	assert_false(w["grid"].creatures().has(t), "맵을 떠난다")
	assert_true(t in w["departed"])
	assert_eq(int(w["stash"].get("potion_of_healing", 0)), 2, "짐은 캠프 보관함으로")
	assert_true(int(w["stash"].get(armor, 0)) >= 1, "장비도 보관함으로")
	assert_eq(Interact.count(w, "gold", hero) - gold0, 30, "금화는 남은 파티에게")
	assert_false(Dialogue.requires_met(w, ["torvan_in_party"]))


func test_stay_keeps_gear_and_place() -> void:
	var w := _world()
	var t: Node = w["party"][1]
	var armor := str(t.equipment.get("armor", ""))
	assert_true(PartyLeave.leave(w, t, true))
	assert_true(w["grid"].creatures().has(t), "남는다")
	assert_eq(str(t.equipment.get("armor", "")), armor, "입은 채로")
	assert_false(w.has("departed"))


func test_last_member_cannot_leave_and_roster_can() -> void:
	var w := _world()
	var hero: Node = w["party"][0]
	var t: Node = w["party"][1]
	w["party"] = [hero]
	w["roster"] = [t]
	w["at_camp"] = true
	assert_false(PartyLeave.leave(w, hero), "마지막 파티원")
	assert_true(PartyLeave.leave(w, t), "캠프 대기 동료도 떠난다")
	assert_true(w["roster"].is_empty())
	assert_eq(CompanionTalk.talk_id(w, hero, t), "", "떠난 동료와는 캠프 대화가 없다")


func test_dialogue_effect_who_and_npc() -> void:
	var w := _world()
	var t: Node = w["party"][1]
	var d: RefCounted = Dialogue.new()
	d.world = w
	d.speaker = w["party"][0]
	d._apply([{"type": "leave_party", "who": "torvan"}])
	assert_false(t in w["party"])
	var w2 := _world()
	var t2: Node = w2["party"][1]
	var d2: RefCounted = Dialogue.new()
	d2.world = w2
	d2.speaker = w2["party"][0]
	d2.npc = t2
	d2._apply([{"type": "leave_party"}])
	assert_false(t2 in w2["party"], "who가 없으면 대화 상대")


func test_story_data_leaves() -> void:
	# 떠나는 장면마다 그 동료가 빠진다(데이터 — 플래그와 같은 노드)
	var want := {"camp_torvan_act1:gone": "torvan", "camp_tis_act2:expose": "tis", "torvan_gate:held": "torvan", "isern_maren:reversed": "isern"}
	for k: String in want:
		var parts := k.split(":")
		var found := false
		for n: Dictionary in RulesDB.get_entry("dialogue", parts[0])["nodes"]:
			if n["id"] == parts[1]:
				for e: Dictionary in n.get("effects", []):
					found = found or (e["type"] == "leave_party" and e.get("who", "") == want[k])
		assert_true(found, k)

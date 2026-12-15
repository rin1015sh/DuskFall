extends "res://tests/test_case.gd"
## 이야기 상태(2026-12-15): 부정 requires('!x'), 퀘스트 조건 not·flag가 태그도 읽기, story_id 인물의 사망 플래그.

const ExplorationScript := preload("res://scripts/rules/exploration.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")


func test_negated_requires() -> void:
	var w := make_world(["...."])
	var d: RefCounted = Dialogue.new()
	d.world = w
	assert_true(d._has_all(["!dead_marok"]), "없으면 보인다")
	w["flags"] = {"dead_marok": true}
	assert_false(d._has_all(["!dead_marok"]), "켜지면 숨는다")
	assert_true(d._has_all(["dead_marok"]))
	w["dialogue_tags"] = {"ashcloak_allied": true}
	assert_true(d._has_all(["ashcloak_allied", "dead_marok"]))
	assert_false(d._has_all(["ashcloak_allied", "!dead_marok"]))


func test_quest_cond_not_and_tag_as_flag() -> void:
	var w := make_world(["...."])
	assert_true(Quests.cond_met(w, {"not": {"flag": "x"}}))
	w["dialogue_tags"] = {"x": true}
	assert_true(Quests.cond_met(w, {"flag": "x"}), "조사로 켠 태그도 flag 조건으로 인정")
	assert_false(Quests.cond_met(w, {"not": {"flag": "x"}}))
	assert_true(Quests.cond_met(w, {"all": [{"flag": "x"}, {"not": {"flag": "y"}}]}))


func test_story_death_sets_flags_once_not_for_party() -> void:
	var w := make_world(["......"])
	var g: Node = w["grid"]
	var hero := make_creature({"team": "party"})
	var npc := make_creature({"team": "neutral"})
	npc.set_meta("story_id", "kas")
	npc.set_meta("death_flags", ["seventh_anchor_cut"])
	var mate := make_creature({"team": "party"})
	mate.set_meta("story_id", "bruna")
	g.place(hero, Vector2i(0, 0))
	g.place(npc, Vector2i(3, 0))
	g.place(mate, Vector2i(5, 0))
	var ex: Node = own(ExplorationScript.new().setup(w, [hero, mate]))
	ex.record_story_deaths()
	assert_false(w.get("flags", {}).has("dead_kas"), "살아 있으면 없음")
	npc.dead = true
	mate.dead = true
	ex.record_story_deaths()
	assert_true(w["flags"].has("dead_kas"))
	assert_true(w["flags"].has("seventh_anchor_cut"), "death_flags도 켠다")
	assert_false(w["flags"].has("dead_bruna"), "동료 죽음은 이야기 상태가 아니다")
	ex.record_story_deaths()
	assert_eq(w["flags"].size(), 2, "다시 불러도 같다")


func test_in_party_requires() -> void:
	var w := make_world(["...."])
	var t := make_creature({"team": "party"})
	t.name = "torvan"
	w["party"] = [t]
	assert_true(load("res://scripts/rules/dialogue.gd").requires_met(w, ["torvan_in_party"]))
	assert_false(load("res://scripts/rules/dialogue.gd").requires_met(w, ["isern_in_party"]))
	t.dead = true
	assert_false(load("res://scripts/rules/dialogue.gd").requires_met(w, ["torvan_in_party"]), "죽은 동료는 동행이 아니다")


func test_long_rest_starts_first_dream_once() -> void:
	var Rest: Variant = load("res://scripts/rules/rest.gd")
	var w := make_world(["...."])
	assert_eq(Rest.rest_dialogue(w), "dream_garden_1", "첫 긴 휴식 = 정원의 노인")
	w["flags"] = {"dream1_seen": true}
	assert_eq(Rest.rest_dialogue(w), "", "한 번만")


func test_act1_slice_npcs_reachable() -> void:
	var WB: Variant = load("res://scripts/rules/world_builder.gd")
	for spec: Array in [["fallen_watch", ["torvan", "isern", "hamon"]], ["ashbrook_vale", ["tis", "bruna", "brek", "hollow_boss"]]]:
		var b: Dictionary = WB.build(spec[0])
		for n: Node in b["nodes"] + b["party"] + b["foes"]:
			own(n)
		var g: Node = b["world"]["grid"]
		var f: Node = b["party"][0]
		for id: String in spec[1]:
			var who: Node = null
			for c: Node in g.creatures():
				if str(c.name) == id:
					who = c
			assert_true(who != null, "%s 배치" % id)
			assert_true(who.has_meta("dialogue"), "%s 대화" % id)
			var near: Vector2i = g.cell_of(who)
			var ok := false
			for d: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1), Vector2i(1, 1), Vector2i(-1, -1), Vector2i(1, -1), Vector2i(-1, 1)]:
				if not ok and g.in_bounds(near + d) and g.creature_at(near + d) == null and not g.find_path(f, near + d, -1, g.creatures()).is_empty():
					ok = true
			assert_true(ok, "%s:%s에게 걸어갈 수 있다" % [spec[0], id])


func test_requires_either() -> void:
	var D: Variant = load("res://scripts/rules/dialogue.gd")
	var w := {"flags": {"act1_refugees_given": true}}
	assert_true(D.requires_met(w, ["act1_refugees_saved|act1_refugees_given"]))
	assert_false(D.requires_met(w, ["!act1_refugees_saved|act1_refugees_given"]), "부정은 '둘 다 없음'")
	assert_false(D.requires_met(w, ["act1_refugees_saved|act1_odric_blackmailed"]))


## 휴식 장면 순서: 꿈1 → (헌납 뒤) 마지막 밤 전야 → (2막 진행 뒤) 꿈3 → (3막) 꿈4 → (광장 뒤) 마지막 야영.
func test_rest_scenes_follow_story() -> void:
	var Rest: Variant = load("res://scripts/rules/rest.gd")
	var w := {"flags": {}}
	var seen := func(f: String) -> void: w["flags"][f] = true
	assert_eq(Rest.rest_dialogue(w), "dream_garden_1")
	seen.call("dream1_seen")
	assert_eq(Rest.rest_dialogue(w), "", "헌납 전에는 없음")
	seen.call("act1_odric_blackmailed")
	assert_eq(Rest.rest_dialogue(w), "eve_of_border")
	seen.call("act1_seven_truth")
	seen.call("act2_started")
	assert_eq(Rest.rest_dialogue(w), "", "2막 첫 휴식은 조용")
	seen.call("house_truth_seen")
	assert_eq(Rest.rest_dialogue(w), "dream_garden_3")
	seen.call("dream3_seen")
	seen.call("act3_started")
	seen.call("act3_alone")
	assert_eq(Rest.rest_dialogue(w), "dream_garden_4", "광장을 먼저 지났어도 마지막 꿈이 먼저")
	seen.call("dream4_seen")
	assert_eq(Rest.rest_dialogue(w), "camp_last_night")
	seen.call("last_night_seen")
	assert_eq(Rest.rest_dialogue(w), "")

extends "res://tests/test_case.gd"
## 대화 조건의 말머리 토큰·말하는 사람 바꾸기·자리에 붙은 말(2026-12-25).

const Builder := preload("res://scripts/rules/character_builder.gd")
const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const TalkTokens := preload("res://scripts/rules/talk_tokens.gd")
const TalkSpots := preload("res://scripts/rules/talk_spots.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const ExplorationScript := preload("res://scripts/rules/exploration.gd")


func _pc(cls: String, extra: Dictionary = {}) -> Node:
	var c: Node = own(Builder.build(legacy_spec(cls, 5))["creature"])
	c.name = "pc_" + cls
	for k: String in extra:
		c.set(k, extra[k])
	return c


func _world(party: Array) -> Dictionary:
	var w := make_world(["............", "............", "............"])
	for i in party.size():
		w["grid"].place(party[i], Vector2i(i, 1))
	w["party"] = party
	w["flags"] = {}
	return w


func _texts(d: RefCounted) -> Array:
	return d.options().map(func(o: Dictionary) -> String: return str(o["text"]["ko"]))


func test_tokens_ask_who_is_speaking() -> void:
	var f := _pc("fighter", {"background_id": "soldier", "species_id": "dwarf"})
	var k := _pc("wizard", {"background_id": "sage", "species_id": "elf"})
	var w := _world([f, k])
	assert_true(Dialogue.requires_met(w, ["class:fighter", "background:soldier", "species:dwarf"], f))
	assert_false(Dialogue.requires_met(w, ["class:fighter"], k), "말하는 사람만 본다")
	assert_true(Dialogue.requires_met(w, ["class:cleric|class:wizard"], k))
	assert_true(Dialogue.requires_met(w, ["!class:fighter"], k))
	assert_true(Dialogue.requires_met(w, ["class:fighter", "class:wizard"]), "말하는 사람을 모르면 파티 중 누구든")
	assert_true(Dialogue.requires_met(w, ["level:5"], k))
	assert_false(Dialogue.requires_met(w, ["level:6"], k))
	assert_false(Dialogue.requires_met(w, ["item:honeyed_ham"], k))
	Interact.give(w, "honeyed_ham", 1, f)
	assert_true(Dialogue.requires_met(w, ["item:honeyed_ham"], k), "소지품은 파티 것")
	k.class_levels = {"wizard": 4, "rogue": 1}
	assert_true(Dialogue.requires_met(w, ["class:rogue"], k), "멀티클래스는 둘 다")


func test_options_change_with_the_speaker_and_carry_a_tag() -> void:
	var f := _pc("fighter", {"background_id": "soldier"})
	var c := _pc("cleric", {"background_id": "acolyte"})
	var boss := make_creature({"team": "enemy"})
	var w := _world([f, c])
	w["grid"].place(boss, Vector2i(5, 1))
	var d: RefCounted = Dialogue.start(w, "goblin_toll", f, boss)
	assert_false(d.options()[0].has("tag"), "전사에게는 무덤 이야기가 없다")
	assert_true(d.switch_speaker(c))
	var first: Dictionary = d.options()[0]
	assert_eq(first["tag"]["ko"], "클레릭", "내 말이 맨 앞에, 꼬리표와 함께")
	assert_true(d.choose(first["index"])["ok"])
	assert_eq(d.node_id, "tl_grave")
	d.choose(0)
	assert_eq(d.node_id, "hungry", "하던 이야기로 이어진다")
	d.choose(d.options()[-1]["index"])
	assert_false(d.options().any(func(o: Dictionary) -> bool: return o["index"] == first["index"]), "같은 말은 한 번만")


func test_only_nearby_party_can_take_over() -> void:
	var f := _pc("fighter")
	var c := _pc("cleric")
	var w := _world([f, c])
	var d: RefCounted = Dialogue.start(w, "goblin_toll", f, null)
	c.dead = true
	assert_eq(d.speakers(), [f])
	assert_false(d.switch_speaker(c))


func _build(map: String, who: Node) -> Dictionary:
	var b := WorldBuilder.build(map, {"story": {"flags": {}, "dialogue_tags": {}, "party": [], "gone": {}}})
	for n: Node in b["nodes"] + b["party"] + b["foes"]:
		own(n)
	var w: Dictionary = b["world"]
	w["party"] = [who]
	return w


func _wolf(w: Dictionary) -> Node:
	for c: Node in w["grid"].creatures():
		if c.faction == "vale_wolves":
			return c
	return null


func test_wolves_talk_only_to_those_who_can() -> void:
	var w := _build("ashbrook_vale", _pc("fighter"))
	TalkSpots.refresh(w)
	assert_false(_wolf(w).has_meta("dialogue"), "말이 안 통하면 그냥 늑대다")
	w["dialogue_tags"] = {"animals": true}
	TalkSpots.refresh(w)
	assert_eq(_wolf(w).get_meta("dialogue"), "beast_farm_wolves")
	w["dialogue_tags"] = {}
	TalkSpots.refresh(w)
	assert_false(_wolf(w).has_meta("dialogue"), "주문이 끝나면 다시 짐승이다")


func test_wolves_can_be_fed_and_leave() -> void:
	var who := _pc("ranger")
	var w := _build("ashbrook_vale", who)
	Interact.give(w, "honeyed_ham", 1, who)
	TalkSpots.refresh(w)
	var d: RefCounted = Dialogue.start(w, "beast_farm_wolves", who, _wolf(w))
	var ham: Array = d.options().filter(func(o: Dictionary) -> bool: return "햄" in str(o["text"]["ko"]))
	assert_eq(ham.size(), 1)
	d.choose(ham[0]["index"])
	assert_eq(Interact.count(w, "honeyed_ham"), 0)
	assert_true(w["flags"].has("vale_wolves_spared"))
	for c: Node in w["grid"].creatures():
		if c.faction == "vale_wolves":
			assert_eq(c.team, "neutral")


func test_the_dead_answer_each_question_once() -> void:
	var who := _pc("cleric")
	var w := _build("ashbrook_vale", who)
	assert_eq(TalkSpots.at_cell(w, Vector2i(76, 130), who), "", "주문 없이는 대답하지 않는다")
	w["dialogue_tags"] = {"corpse": true}
	assert_eq(TalkSpots.at_cell(w, Vector2i(76, 130), who), "dead_caravan")
	var d: RefCounted = Dialogue.start(w, "dead_caravan", who, null)
	var n: int = d.options().size()
	d.choose(2)
	assert_true(w["flags"].has("knows_wagon_chest"), "죽은 이의 말이 길을 연다")
	d.choose(0)
	assert_eq(d.options().size(), n - 1, "한 물음은 한 번")
	d.choose(d.options()[-1]["index"])
	assert_true(d.finished)
	assert_eq(TalkSpots.at_cell(w, Vector2i(76, 130), who), "", "쉬게 한 뒤에는 부르지 않는다")


func test_tower_captain_can_be_dismissed() -> void:
	var who := _pc("fighter", {"background_id": "soldier"})
	var w := _build("ashbrook_vale", who)
	var cap: Node = null
	for c: Node in w["grid"].creatures():
		if str(c.name) == "tower_captain":
			cap = c
	assert_eq(cap.get_meta("dialogue", ""), "tower_captain")
	var d: RefCounted = Dialogue.start(w, "tower_captain", who, cap)
	d.choose(1)
	assert_eq(d.node_id, "song", "병사는 순찰 노래를 안다")
	d.choose(0)
	assert_eq(d.node_id, "stand_down")
	assert_true(Interact.count(w, "longsword_plus_1") == 1)
	assert_eq(cap.team, "neutral")


func test_every_class_has_something_only_it_can_say() -> void:
	var seen := {}
	for d: Dictionary in RulesDB.entries("dialogue"):
		for n: Dictionary in d["nodes"]:
			for o: Dictionary in n.get("options", []):
				for t: String in o.get("requires", []):
					for k: String in Array(t.split("|")).map(func(x: String) -> String: return x.trim_prefix("!")):
						seen[k] = true
	for c: String in RulesDB.ids("class"):
		assert_true(seen.has("class:" + c), "%s만의 말이 없다" % c)

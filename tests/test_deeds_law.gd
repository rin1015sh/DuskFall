extends "res://tests/test_case.gd"
## 사건 장부·동료의 표식·공동체·추궁과 벌금·장물·소매치기(2026-12-25, 룰북 5단계).

const Builder := preload("res://scripts/rules/character_builder.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Deeds := preload("res://scripts/rules/deeds.gd")
const Law := preload("res://scripts/rules/law.gd")
const Pickpocket := preload("res://scripts/rules/pickpocket.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Shop := preload("res://scripts/rules/shop.gd")


func _pc(cls: String, nm: String = "") -> Node:
	var c: Node = own(Builder.build(legacy_spec(cls, 5))["creature"])
	c.name = nm if nm != "" else "pc_" + cls
	return c


func _world(party: Array) -> Dictionary:
	var w := make_world(["............", "............", "............"])
	for i in party.size():
		w["grid"].place(party[i], Vector2i(i, 1))
	w["party"] = party
	w["flags"] = {}
	w["map_id"] = "test"
	return w


func _npc(w: Dictionary, nm: String, faction: String, at: Vector2i, facing: Vector2i = Vector2i(1, 0)) -> Node:
	var n := make_creature({"team": "neutral"})
	n.name = nm
	n.faction = faction
	n.creature_type = "humanoid"
	w["grid"].place(n, at)
	n.facing = facing
	return n


func _chest(w: Dictionary, faction: String) -> void:
	w["grid"].place_object(Vector2i(1, 0), {"id": "chest", "loot": {"potion_of_healing": 1}, "owner": faction})


func test_story_deed_marks_companions_and_community_once() -> void:
	var t := _pc("cleric", "torvan")
	var w := _world([t])
	w["flags"]["act1_refugees_saved"] = true
	Quests.apply_flags(w)
	Quests.apply_flags(w)
	assert_eq(Deeds.seen_count(w, "torvan", "sacrifice"), 1, "한 번만 헤아린다")
	assert_eq(Deeds.step(w, "mill"), 2, "은인")
	assert_eq(Deeds.step(w, "manor"), -1)
	assert_eq(w["standing"]["mill"]["why"].size(), 1)
	assert_true(Deeds.leaning(w, "torvan") > 0)
	assert_true(Dialogue.requires_met(w, ["kin:mill", "shunned:manor"], t))


func test_regard_token_needs_three() -> void:
	var t := _pc("rogue", "tis")
	var w := _world([t])
	for i in 2:
		Deeds.mark(w, ["deceit"])
	assert_false(Dialogue.requires_met(w, ["regard:tis_deceit"], t))
	Deeds.mark(w, ["deceit"])
	assert_true(Dialogue.requires_met(w, ["regard:tis_deceit", "fond:tis"], t))


func test_theft_opens_questioning_instead_of_war() -> void:
	var c := _pc("rogue")
	var w := _world([c])
	var o := _npc(w, "keeper", "house", Vector2i(4, 1), Vector2i(-1, 0))
	_chest(w, "house")
	var r := Interact.take_loot(w, c, Vector2i(1, 0))
	assert_true(r.get("stolen", false))
	assert_eq(o.team, "neutral", "바로 싸우지 않는다")
	assert_eq(w["pending_dialogue"]["id"], "law_confront")
	assert_true(Law.wanted(w, "house", str(c.name)))
	assert_eq(int(Law.case_of(w)["fine"]), 20, "물약 10 × 2")
	Interact.gain(w, "gold", 300, c)
	w.erase("pending_dialogue")
	var d: RefCounted = Dialogue.start(w, "law_confront", c, o)
	assert_true("20닢" in str(d.text()["ko"]), "벌금이 글에 적힌다")
	var gold := Interact.count(w, "gold")
	_choose(d, "돌려준다")
	assert_eq(int(Law.case_of(w)["fine"]), 10, "돌려주면 절반")
	assert_eq(Interact.count(w, "potion_of_healing"), 0)
	_choose(d, "벌금")
	assert_eq(Interact.count(w, "gold"), gold - 10)
	assert_false(Law.wanted(w, "house", str(c.name)))


func _choose(d: RefCounted, word: String) -> void:
	for o: Dictionary in d.options():
		if word in str(o["text"]["ko"]):
			d.choose(int(o["index"]))
			return
	assert_true(false, "선택지 '%s'이(가) 없다" % word)


func test_unseen_theft_has_no_suspect() -> void:
	var c := _pc("rogue")
	var w := _world([c])
	_npc(w, "keeper", "house", Vector2i(4, 1), Vector2i(1, 0))
	_chest(w, "house")
	Interact.take_loot(w, c, Vector2i(1, 0))
	assert_false(w.has("pending_dialogue"))
	assert_true(w.get("wanted", {}).is_empty())
	assert_true(Law.is_stolen_from(w, "house", "potion_of_healing"), "그래도 집의 상인은 알아본다")
	assert_eq(Shop.refuses(w, "shop_mill", "potion_of_healing"), "", "다른 동네에서는 팔린다")
	assert_true(Shop.refuses(w, "shop_house", "potion_of_healing") != "")


func test_lawless_faction_fights() -> void:
	var c := _pc("rogue")
	var w := _world([c])
	var g := _npc(w, "gob", "greyears", Vector2i(4, 1), Vector2i(-1, 0))
	_chest(w, "greyears")
	Interact.take_loot(w, c, Vector2i(1, 0))
	assert_eq(g.team, "enemy")
	assert_false(w.has("pending_dialogue"))


func test_flee_recognised_later_and_cools_with_bells() -> void:
	var c := _pc("rogue")
	var w := _world([c])
	var o := _npc(w, "keeper", "house", Vector2i(4, 1), Vector2i(-1, 0))
	Law.caught(w, c, o, "theft", 20)
	Law.act(w, "flee", o)
	w.erase("pending_dialogue")
	assert_false(Law.watch(w, c, false), "잠깐은 못 알아본다")
	for i in Law.QUIET:
		Law.watch(w, c, true)
	assert_true(Law.watch(w, c, false) or w.has("pending_dialogue"), "다시 알아본다")
	assert_eq(Deeds.step(w, "house"), -1)
	Law.cool(w); Law.cool(w); Law.cool(w)
	assert_false(Law.wanted(w, "house", str(c.name)))


func test_jail_takes_goods_and_rest() -> void:
	var c := _pc("rogue")
	var w := _world([c])
	var o := _npc(w, "keeper", "house", Vector2i(4, 1), Vector2i(-1, 0))
	Interact.gain(w, "honeyed_ham", 1, c)
	Law.caught(w, c, o, "theft", 5, {"honeyed_ham": 1})
	w["short_rests_left"] = 2
	Law.act(w, "jail", o)
	assert_eq(Interact.count(w, "honeyed_ham"), 0)
	assert_eq(int(w["short_rests_left"]), 0)
	assert_false(Law.wanted(w, "house", str(c.name)))


func test_pickpocket_dc_follows_worth() -> void:
	var t := make_creature({"team": "neutral", "abilities": {"wis": 10}})
	assert_eq(Pickpocket.dc(t, "gold", 60), 13)
	assert_eq(Pickpocket.dc(t, "gold", 160), 16)
	assert_true(Pickpocket.dc(t, "gold", 9000) <= Pickpocket.MAX_DC)


func test_pickpocket_needs_stealth_and_moves_goods() -> void:
	var c := _pc("rogue")
	var w := _world([c])
	var o := _npc(w, "keeper", "house", Vector2i(1, 1), Vector2i(1, 0))
	o.set_meta("pockets_filled", true)
	o.inventory = {"gold": 12}
	assert_true(Pickpocket.problem(w, c, o) != "", "숨지 않으면 안 된다")
	c.sneaking = true
	assert_eq(Pickpocket.problem(w, c, o), "")
	Dice.force([20])
	var r := Pickpocket.attempt(w, c, o, "gold")
	assert_true(r["success"])
	assert_eq(Interact.count(w, "gold"), 12)
	assert_true(o.has_meta("pick_notice"), "나중에 알아챈다")


func test_pickpocket_caught_once_is_the_end() -> void:
	var c := _pc("rogue")
	var w := _world([c])
	var o := _npc(w, "keeper", "house", Vector2i(1, 1), Vector2i(1, 0))
	o.set_meta("pockets_filled", true)
	o.inventory = {"gold": 12}
	c.sneaking = true
	Dice.force([1, 1, 1])
	var r := Pickpocket.attempt(w, c, o, "gold")
	assert_false(r["success"])
	assert_eq(r["outcome"], "confront")
	assert_true(Pickpocket.problem(w, c, o) != "")
	assert_eq(o.team, "neutral")
	assert_true(Deeds.remembers(w, "keeper", "pickpocket"))


func test_new_world_keys_are_saved_and_carried() -> void:
	var SG: Variant = load("res://scripts/rules/save_game.gd")
	var Travel: Variant = load("res://scripts/rules/travel.gd")
	for k: String in ["deeds", "deeds_seen", "regard", "standing", "wanted", "stolen", "memory"]:
		assert_true(k in SG.WORLD_KEYS, k)
		assert_true(k in Travel.CARRY, k)


func test_fence_buys_hot_goods_for_half() -> void:
	var c := _pc("rogue")
	var w := _world([c])
	var fair: int = Shop.sell_price("camp_quartermaster", "potion_of_greater_healing", w, c)
	Law.mark_stolen(w, "house", "potion_of_greater_healing", 1)
	assert_true(Shop.sell_price("camp_quartermaster", "potion_of_greater_healing", w, c) <= fair / 2 + 1)
	assert_true(Shop.closed_to(w, "shop_house", c) == "")
	Deeds.shift(w, "house", -3)
	assert_true(Shop.closed_to(w, "shop_house", c) != "", "원수에게는 안 판다")

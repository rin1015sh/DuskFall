extends "res://tests/region_case.gd"
## 새 게임의 시작 — 초소 지하 감방(2026-12-26): 혼자 깨어남·빼앗긴 짐·티스와 잠깐 동행·갇힌 부녀·배움 카드.

const Tutor := preload("res://scripts/rules/tutor.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Cutscenes := preload("res://scripts/rules/cutscenes.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")


## 새 게임처럼: 고른 직업의 주인공 혼자
func _new_game(cls := "fighter", map := "tithe_cells", flags := {}) -> Dictionary:
	var b := WorldBuilder.build(map, {"level": 1, "solo": true, "leader_spec": Builder.default_spec(cls, 1), "story": StorySpawns.story_of(flags, {}, [])})
	for n: Node in b["nodes"]:
		own(n)
	var w: Dictionary = b["world"]
	w["flags"] = flags.duplicate()
	w["dialogue_tags"] = {}
	w["party"] = b["party"]
	own(ExplorationScript.new().setup(w, w["party"].duplicate()))
	return w


func test_you_wake_alone_with_nothing_for_every_class() -> void:
	for id: String in RulesDB.ids("class"):
		var w := _new_game(id)
		assert_eq(w["party"].size(), 1, id)
		var c: Node = w["party"][0]
		assert_true(c.inventory.is_empty(), "%s 빈손: %s" % [id, c.inventory])
		assert_true(c.equipment.values().all(func(v: Variant) -> bool: return str(v) == ""), "%s 맨몸: %s" % [id, c.equipment])


func test_belongings_come_back_on_for_every_class() -> void:
	for id: String in RulesDB.ids("class"):
		var full: Dictionary = Builder.build(Builder.default_spec(id, 1))["creature"].equipment
		var w := _new_game(id)
		var c: Node = w["party"][0]
		var r := Interact.take_loot(w, c, cell(w, "belongings_chest"))
		assert_true(not r.has("ok") or r["ok"], id)
		for slot: String in full:
			assert_eq(str(c.equipment.get(slot, "")), str(full[slot]), "%s %s" % [id, slot])
		assert_true(int(c.inventory.get("gold", 0)) > 0, id + " 금화")
		assert_true(int(c.inventory.get("thieves_tools", 0)) > 0, id + " 도둑 도구")


func test_someone_else_can_open_the_chest_for_you() -> void:
	var w := _new_game()
	talk(w, "tc_tis", "tis", ["join"])
	Interact.take_loot(w, who(w, "tis"), cell(w, "belongings_chest"))
	var c: Node = w["party"][0]
	assert_true(str(c.equipment.get("melee_main", "")) != "", str(c.equipment))


func test_two_ways_out_of_the_cell() -> void:
	var w := _new_game()
	assert_true(w["grid"].object_at(cell(w, "cell_a")).get("lock", {}).get("locked", false), "잠겨 있다")
	Levers.pull(w, cell(w, "loose_bar"))
	Quests.apply_flags(w)
	assert_false(w["grid"].object_at(cell(w, "cell_a")).get("lock", {}).get("locked", true), "창살을 휘면 풀린다")
	w = _new_game()
	talk(w, "tc_tis", "tis", ["join"])
	Quests.apply_flags(w)
	assert_false(w["grid"].object_at(cell(w, "cell_a")).get("lock", {}).get("locked", true), "티스가 연다")


func test_tis_walks_with_you_then_leaves_and_can_be_met_again() -> void:
	var w := _new_game()
	talk(w, "tc_tis", "tis", ["quake", "no_bait", "join"])
	assert_eq(w["party"].size(), 2)
	assert_false(flag(w, "tis_recruited"), "영입이 아니다")
	Interact.take_loot(w, w["party"][0], cell(w, "belongings_chest"))
	var gold := int(w["party"][0].inventory["gold"])
	talk(w, "tc_tis_exit", "tis", ["thanks"])
	assert_eq(w["party"].size(), 1)
	assert_eq(int(w["party"][0].inventory["gold"]), gold - 15, "허리춤이 가볍다")
	var story := {"flags": w["flags"], "tags": {}, "gone": w.get("gone", {})}
	var b := WorldBuilder.build("ashbrook_vale", {"story": story})
	for n: Node in b["nodes"]:
		own(n)
	var next: Dictionary = b["world"]
	next["flags"] = w["flags"]
	next["dialogue_tags"] = {}
	next["party"] = b["party"]
	assert_true(who(next, "tis") != null, "잿개울 다리에 다시 있다")
	assert_eq(Dialogue.start(next, "recruit_tis", next["party"][0], who(next, "tis")).node_id, "tc_again", "처음 보는 사이가 아니다")


## 창살 너머로 말이 통하고, 대사는 말하는 사람이 선 자리를 따른다(2026-12-29)
func test_talking_through_the_bars() -> void:
	const TalkReach := preload("res://scripts/rules/talk_reach.gd")
	var w := _new_game()
	var c: Node = w["party"][0]
	var g: Node = w["grid"]
	var at: Vector2i = g.cell_of(who(w, "tis"))
	var spot := TalkReach.spot(w, c, at, w["party"])
	assert_true(spot.x >= 2 and spot.x <= 6 and spot.y <= 5, "잠긴 내 방 안에서: %s" % spot)
	g.place(c, spot)
	assert_eq(TalkReach.spot(w, c, at, w["party"]), spot, "그 자리에서 바로")
	var d: RefCounted = Dialogue.start(w, "tc_tis", c, who(w, "tis"))
	assert_true("창살 사이로" in d.text()["ko"], d.text()["ko"])
	assert_true(d.options().any(func(o: Dictionary) -> bool: return "내 문 좀" in o["text"]["ko"]))
	assert_false(TalkReach.across(w, Vector2i(4, 4), g.cell_of(who(w, "gaoler"))), "멀면 안 통한다")


func test_tis_sees_where_you_stand() -> void:
	for p: Array in [[Vector2i(10, 4), "벌떡 일어섭니다"], [Vector2i(9, 7), "창살 안쪽에서"]]:
		var w := _new_game("fighter", "tithe_cells", {"tc_cell_open": true})
		w["grid"].place(w["party"][0], p[0])
		var d: RefCounted = Dialogue.start(w, "tc_tis", w["party"][0], who(w, "tis"))
		assert_true(p[1] in d.text()["ko"], d.text()["ko"])
		var said: Array = d.options().map(func(o: Dictionary) -> String: return o["text"]["ko"])
		assert_true("같이 나가자." in said, str(said))
		assert_false(said.any(func(t: String) -> bool: return "내 문 좀" in t or "공구만" in t or "창살을 힘으로" in t), str(said))
	var w2 := _new_game("fighter", "tithe_cells", {"tc_cell_open": true, "tc_gaoler_fooled": true})
	w2["party"][0].inventory["tc_ring"] = 1
	w2["grid"].place(w2["party"][0], Vector2i(10, 4))
	var d2 := talk(w2, "tc_tis", "tis", ["quake", "join"])
	assert_true("벌써 갖고 있네" in d2.text()["ko"], d2.text()["ko"])
	assert_false("자물쇠에" in d2.text()["ko"])


func test_obin_and_jent_speak_for_themselves() -> void:
	for p: Array in [["obin", {}, "greet"], ["obin", {"tc_revolt_met": true}, "wait"], ["obin", {"tc_oil_won": true}, "won"], ["obin", {"tc_oil_won": true, "tc_rebels_free": true}, "free"],
			["jent", {}, "greet"], ["jent", {"tc_revolt_met": true}, "wait"], ["jent", {"tc_oil_won": true}, "won"]]:
		var w := _new_game("fighter", "tithe_cells", p[1])
		var n := who(w, p[0])
		assert_eq(Dialogue.start(w, str(n.get_meta("dialogue")), w["party"][0], n).node_id, p[2], str(p))
	var w2 := _new_game("fighter", "tithe_cells", {"tc_revolt_met": true})
	talk(w2, "tc_jent", "jent", ["calm"])
	assert_true(flag(w2, "tc_jent_ok"))


func test_no_camp_says_where_you_can_sleep() -> void:
	var w := _new_game()
	assert_true("의무실" in preload("res://scripts/rules/travel.gd").can_go_camp(w, w["party"][0]))


## 발견했지만 싸우지 않은 상대가 끝없이 야영을 막지 않는다
func test_wariness_fades_so_you_can_rest() -> void:
	var w := _new_game()
	var c: Node = w["party"][0]
	who(w, "gaoler").awareness[c] = {"state": "alerted", "last": Vector2i(4, 4)}
	assert_true(Rest.blocked_reason(w, w["party"]) != "")
	for i in 100:
		w["explore"]._decay_awareness()
	assert_eq(Rest.blocked_reason(w, w["party"]), "")


func test_refusing_her_still_makes_you_acquainted() -> void:
	var w := _new_game("fighter", "ashbrook_vale", {"tc_tis_met": true})
	assert_eq(Dialogue.start(w, "recruit_tis", w["party"][0], who(w, "tis")).node_id, "tc_again")


func test_catching_her_hand_keeps_your_gold() -> void:
	var w := _new_game()
	talk(w, "tc_tis", "tis", ["join"])
	Interact.take_loot(w, w["party"][0], cell(w, "belongings_chest"))
	var gold := int(w["party"][0].inventory["gold"])
	talk(w, "tc_tis_exit", "tis", ["caught"])
	assert_eq(int(w["party"][0].inventory["gold"]), gold)
	assert_false(flag(w, "tc_tis_gold"))


## 혼자면 셋, 티스와 함께면 넷 — 죄수 셋이 거든다
func test_oil_store_is_lighter_alone() -> void:
	for with_tis: bool in [false, true]:
		var b := _new_game("wizard", "tithe_cells", {"tc_tis_joined": true} if with_tis else {})
		var foes: Array = b["grid"].creatures().filter(func(c: Node) -> bool: return c.faction == "tc_oil").map(func(c: Node) -> String: return str(c.name))
		foes.sort()
		assert_eq(foes, ["carter", "collector_b", "foreman", "lookout"] if with_tis else ["carter", "foreman", "lookout"])


# ---------- 열 장면(2026-12-26) ----------

const Pickpocket := preload("res://scripts/rules/pickpocket.gd")
const CheckHelp := preload("res://scripts/rules/check_help.gd")
const CaveIn := preload("res://scripts/rules/cave_in.gd")
const Rest := preload("res://scripts/rules/rest.gd")


func test_gaoler_can_be_talked_round_and_leaves_the_keys() -> void:
	var w := _new_game()
	var g := who(w, "gaoler")
	assert_eq(g.team, "neutral", "아직 적이 아니다")
	talk(w, "tc_gaoler", "gaoler", ["fooled"])
	assert_eq(int(w["party"][0].inventory.get("tc_ring", 0)), 1, "열쇠를 던져 준다")
	w = _new_game()
	talk(w, "tc_gaoler", "gaoler", ["asleep"])
	assert_true(flag(w, "tc_gaoler_ok"), "도로 잠든다")
	w = _new_game()
	talk(w, "tc_gaoler", "gaoler", ["unsure", "fight"])
	assert_eq(who(w, "gaoler").team, "enemy")


func test_gaoler_carries_the_ring() -> void:
	var w := _new_game()
	var pocket: Dictionary = RulesDB.entries_ro("pocket").filter(func(p: Dictionary) -> bool: return "gaoler" in p.get("who", []))[0]
	assert_true(pocket["items"].any(func(i: Dictionary) -> bool: return str(i.get("item", "")) == "tc_ring"))
	assert_true(who(w, "gaoler") != null)


func test_a_hint_gives_advantage_on_the_bars() -> void:
	var w := _new_game()
	var ck: Dictionary = w["grid"].object_at(cell(w, "loose_bar"))["lever"]["check"]
	assert_eq(CheckHelp.mode(CheckHelp.of(w, ck, w["party"][0])), 0)
	talk(w, "tc_tis", "tis", ["hint"])
	var h := CheckHelp.of(w, ck, w["party"][0])
	assert_eq(CheckHelp.mode(h), 1)
	assert_true(str(h["why"][0]["text"]["ko"]) != "", "까닭을 보여 준다")


func _in_hall(w: Dictionary, at := Vector2i(34, 17)) -> void:
	w["grid"].move_creature(w["party"][0], at) if w["grid"].has_method("move_creature") else w["grid"].place(w["party"][0], at)
	who(w, "chaser_a").team = "enemy"
	w["turns"].start_combat("long_hall")


func test_the_hall_falls_a_strip_a_round() -> void:
	var w := _new_game()
	_in_hall(w)
	var first := CaveIn.omen_cells(w)
	assert_true(first.size() >= 12, "첫 라운드는 예고만")
	assert_eq(int(w.get("cave_in", {}).get("long_hall_roof", 0)), 0)
	w["turns"].round_number = 2
	CaveIn.round_start(w)
	for c: Vector2i in first:
		assert_true(w["grid"].has_flag(c, "difficult"), str(c))
	assert_true(CaveIn.omen_cells(w).keys()[0].x > first.keys()[0].x, "다음 줄로")
	assert_eq(int(w["cave_in"]["long_hall_roof"]), 1)


func test_reaching_the_far_end_ends_the_fight() -> void:
	const ZoneEscape := preload("res://scripts/rules/zone_escape.gd")
	var w := _new_game()
	_in_hall(w)
	assert_false(ZoneEscape.check(w), "아직 안이다")
	w["grid"].place(w["party"][0], Vector2i(54, 16))
	assert_true(ZoneEscape.check(w))
	assert_eq(w["turns"].mode == "combat", false)
	assert_true(flag(w, "tc_hall_out"))
	assert_true(who(w, "chaser_a") == null or who(w, "chaser_a").dead or not who(w, "chaser_a").team == "enemy", "쫓던 이들은 돌아간다")


func test_beds_give_a_full_night_without_the_camp() -> void:
	var w := _new_game()
	var c: Node = w["party"][0]
	assert_false(Rest.bunk(w, c), "감방에서는 아니다")
	w["grid"].place(c, Vector2i(52, 8))
	assert_true(Rest.bunk(w, c))


func test_prisoners_fight_beside_you_and_do_not_die() -> void:
	const Allies := preload("res://scripts/rules/allies.gd")
	var w := _new_game()
	assert_true(who(w, "hada").is_player_character, "쓰러질 뿐이다")
	talk(w, "tc_revolt", "hada", ["oil", "together"])
	assert_true(flag(w, "tc_revolt") and flag(w, "tc_plan_oil"))
	w["grid"].place(w["party"][0], Vector2i(48, 23))
	w["turns"].start_combat("oil_store")
	for id: String in ["hada", "obin", "jent"]:
		assert_eq(who(w, id).team, "party", id)
	var h := who(w, "hada")
	h.hp = 1
	preload("res://scripts/rules/resolver.gd").apply_damage(h, [{"amount": 5, "damage_type": "fire"}], {"in_combat": true})
	assert_false(h.dead, "0이 되어도 죽지 않는다")
	assert_true(h.is_down())


func test_revolt_talk_follows_the_story() -> void:
	var w := _new_game()
	assert_eq(Dialogue.start(w, "tc_revolt", w["party"][0], who(w, "hada")).node_id, "greet")
	w["flags"]["tc_oil_won"] = true
	talk(w, "tc_revolt", "hada", ["west"])
	assert_eq(Dialogue.start(w, "tc_revolt", w["party"][0], who(w, "hada")).node_id, "bye")
	assert_eq(Dialogue.start(w, "tc_odile", w["party"][0], who(w, "odile")).node_id, "after")


func test_prisoners_can_always_be_saved() -> void:
	for path: Array in [["lifted"], ["slips", "braced"]]:
		var w := _new_game()
		var c: Node = w["party"][0]
		c.hp = 1
		talk(w, "tc_trapped", "corin", path)
		assert_true(flag(w, "tc_freed_corin"), str(path))
		assert_true(c.hp >= 1, "이것으로 쓰러지지 않는다")
	var w2 := _new_game()
	talk(w2, "tc_trapped", "corin", ["left"])
	talk(w2, "tc_trapped", "corin", ["lifted"])
	assert_true(flag(w2, "tc_freed_corin"), "마음을 바꿀 수 있다")


func test_skipping_starts_alone_on_the_south_road() -> void:
	var w := _new_game("wizard", "ashbrook_vale")
	assert_eq(w["party"].size(), 1)
	assert_true(str(w["party"][0].equipment.get("melee_main", "")) != "", "짐을 빼앗기지 않는다")
	assert_true(who(w, "torvan") != null and who(w, "isern") != null and who(w, "hamon") != null)


func test_waking_scene_marks_where_you_came_from() -> void:
	var w := _new_game()
	var d := Cutscenes.due(w)
	assert_eq(str(d.get("id", "")), "cells_wake")
	Cutscenes.finish(w, d)
	assert_true(flag(w, "tc_prisoner"))
	assert_eq(str(Cutscenes.due(_new_game("fighter", "ashbrook_vale", {"tc_prisoner": true})).get("id", "")), "vale_from_below")
	assert_eq(str(Cutscenes.due(_new_game("fighter", "ashbrook_vale")).get("id", "")), "vale_arrive")


## 건너뛴 사람도 감방을 나온 사람과 같은 레벨에서 첫 싸움을 만난다
func test_skipping_starts_at_the_level_of_the_road() -> void:
	const Roster := preload("res://scenes/battle/test_roster.gd")
	const Progression := preload("res://scripts/rules/progression.gd")
	for map: String in ["tithe_cells", "ashbrook_vale"]:
		var b := Roster.build(map, 1, "", Builder.default_spec("wizard", 1), true)
		for n: Node in b["nodes"]:
			own(n)
		assert_eq(Progression.can_level_up(b["world"], b["party"][0]), map == "ashbrook_vale", map)


# ---------- 배움 카드 ----------

func test_cards_come_one_at_a_time_and_only_once() -> void:
	var w := _new_game()
	assert_true(Tutor.due(w).is_empty(), "켜지 않으면 없다(옛 저장)")
	Tutor.begin(w, true)
	assert_eq(str(Tutor.due(w)["id"]), "move")
	Tutor.mark(w, "move")
	assert_eq(str(Tutor.due(w)["id"]), "check")
	Tutor.mark(w, "check")
	assert_true(Tutor.due(w).is_empty(), "배울 일이 생길 때까지 조용하다")
	talk(w, "tc_tis", "tis", ["join"])
	assert_eq(str(Tutor.due(w)["id"]), "party")
	Tutor.set_on(w, false)
	assert_true(Tutor.due(w).is_empty(), "끌 수 있다")
	assert_eq(Tutor.learned(w).size(), 2)


func test_cards_in_a_fight() -> void:
	var w := _new_game()
	Tutor.begin(w, true)
	for id: String in ["move", "check"]:
		Tutor.mark(w, id)
	w["turns"].in_combat = true
	w["turns"].round_number = 1
	assert_eq(str(Tutor.due(w)["id"]), "turns")


## 특수 화살·바르는 독은 처음 손에 넣었을 때, 싸움 밖에서
func test_cards_for_arrows_and_coatings() -> void:
	var w := _new_game()
	Tutor.begin(w, true)
	for id: String in ["move", "check"]:
		Tutor.mark(w, id)
	var c: Node = w["party"][0]
	c.inventory["arrow_of_fire"] = 1
	c.inventory["basic_poison"] = 1
	assert_eq(str(Tutor.due(w)["id"]), "arrows")
	Tutor.mark(w, "arrows")
	assert_eq(str(Tutor.due(w)["id"]), "coating")
	c.inventory["basic_poison"] = 0
	assert_true(Tutor.due(w).is_empty(), "다 썼으면 뜨지 않는다")


func test_every_card_can_come_up() -> void:
	var zones: Array = RulesDB.get_entry("map", "tithe_cells")["zones"].map(func(z: Dictionary) -> String: return str(z["id"]))
	var Icons: Variant = load("res://scenes/ui/action_icons.gd")
	for t: Dictionary in Tutor.all():
		var w: Dictionary = t["when"]
		assert_true(not w.has("zone") or w["zone"] in zones, str(t["id"]))
		assert_true(not w.has("seen") or RulesDB.has_entry("tutorial", str(w["seen"])), str(t["id"]))
		assert_true(Icons.ACTIONS.has(t["icon"]), "%s 아이콘 %s" % [t["id"], t["icon"]])


func test_hada_remembers_you_on_the_hill() -> void:
	assert_true(who(built("vartan_march"), "hada") == null, "구하지 않았으면 없다")
	var w := built("vartan_march", {"tc_rebels_free": true, "tc_rebels_ledger": true})
	assert_eq(Dialogue.start(w, "hada_march", w["party"][0], who(w, "hada")).node_id, "ledger")
	assert_eq(Dialogue.start(w, "hada_march", w["party"][0], who(w, "hada")).node_id, "again", "두 번째는 다르다")
	var n := int(w["party"][0].inventory.get("potion_of_healing", 0))
	talk(w, "hada_march", "hada", ["seal", "keep"])
	assert_eq(int(w["party"][0].inventory.get("potion_of_healing", 0)), n, "돌려주면 그대로")

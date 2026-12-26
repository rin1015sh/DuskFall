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


## 기름 창고(2026-12-26): 혼자면 몽둥이 든 둘뿐, 티스와 함께면 쇠뇌잡이까지 셋
func test_oil_store_is_lighter_alone() -> void:
	for with_tis: bool in [false, true]:
		var b := _new_game("wizard", "tithe_cells", {"tc_tis_joined": true} if with_tis else {})
		var foes: Array = b["grid"].creatures().filter(func(c: Node) -> bool: return c.faction == "tc_oil").map(func(c: Node) -> String: return str(c.name))
		foes.sort()
		assert_eq(foes, ["carter", "foreman", "lookout"] if with_tis else ["carter", "foreman"])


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


func test_every_card_can_come_up() -> void:
	var zones: Array = RulesDB.get_entry("map", "tithe_cells")["zones"].map(func(z: Dictionary) -> String: return str(z["id"]))
	var Icons: Variant = load("res://scenes/ui/action_icons.gd")
	for t: Dictionary in Tutor.all():
		var w: Dictionary = t["when"]
		assert_true(not w.has("zone") or w["zone"] in zones, str(t["id"]))
		assert_true(not w.has("seen") or RulesDB.has_entry("tutorial", str(w["seen"])), str(t["id"]))
		assert_true(Icons.ACTIONS.has(t["icon"]), "%s 아이콘 %s" % [t["id"], t["icon"]])

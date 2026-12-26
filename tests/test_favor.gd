extends "res://tests/test_case.gd"
## 호감도(2026-12-26, 룰북 5단계 — favor.gd): 말 ±1 · 일 ±5 · 큰일 ±10, 곁에서 본 사람만, 두 번 따지고 −50에 떠난다.

const Builder := preload("res://scripts/rules/character_builder.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Deeds := preload("res://scripts/rules/deeds.gd")
const Favor := preload("res://scripts/rules/favor.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const StoryNext := preload("res://scripts/rules/story_next.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")
const Epilogue := preload("res://scripts/rules/epilogue.gd")
const WHO := ["torvan", "tis", "isern", "bruna", "leonic", "iren", "sayra", "orso"]

var _seen: Array = []


func _pc(nm: String) -> Node:
	var c: Node = own(Builder.build(legacy_spec("fighter", 5))["creature"])
	c.name = nm
	return c


func _world(names: Array) -> Dictionary:
	var w := make_world(["............", "............", "............"])
	w["party"] = []
	for i in names.size():
		var c := _pc(names[i])
		w["grid"].place(c, Vector2i(i, 1))
		w["party"].append(c)
	w["flags"] = {}
	w["map_id"] = "test"
	return w


## 점수가 처음 내려간 상태로(새로 언짢은 일이 있었던 것처럼)
func _drop(w: Dictionary, who: String, to: int) -> void:
	Favor.add(w, who, to - Favor.value(w, who))


func _end(w: Dictionary, option: int) -> void:
	var pd: Dictionary = w["pending_dialogue"]
	w.erase("pending_dialogue")
	var d: RefCounted = Dialogue.start(w, pd["id"], pd["speaker"], pd["npc"])
	d.choose(option)


func test_word_moves_one_point_once_by_taste() -> void:
	var w := _world(["hero", "torvan", "orso"])
	var o := {"marks": ["order"]}
	Favor.hear(w, o, "k")
	assert_eq(Favor.value(w, "torvan"), 0, "토르방은 질서를 따로 재지 않는다")
	assert_eq(Favor.value(w, "orso"), -1)
	Favor.hear(w, o, "k")
	assert_eq(Favor.value(w, "orso"), -1, "같은 말은 한 번만")
	Favor.hear(w, {"favor": {"orso": 3, "iren": 5}}, "k2")
	assert_eq(Favor.value(w, "orso"), 2)
	assert_eq(Favor.value(w, "iren"), 0, "곁에 없는 사람은 모른다")
	assert_eq(Deeds.seen_count(w, "orso", "order"), 0, "말은 장부에 적지 않는다 — 영입 조건은 한 일로 잰다")


func test_talker_hears_even_when_resting() -> void:
	var w := _world(["hero"])
	Favor.hear(w, {"favor": {"tis": 2}}, "k", _pc("tis"))
	assert_eq(Favor.value(w, "tis"), 2)


func test_deed_sizes_and_signal() -> void:
	var w := _world(["hero", "torvan"])
	_seen = []
	var f := func(c: Object, n: int) -> void: _seen.append([str(c.name), n])
	EventBus.on_regard.connect(f)
	w["flags"]["tc_braced"] = true
	Quests.apply_flags(w)
	assert_eq(Favor.value(w, "torvan"), 5, "뚜렷한 일")
	w["flags"]["act1_refugees_saved"] = true
	Quests.apply_flags(w)
	EventBus.on_regard.disconnect(f)
	assert_eq(Favor.value(w, "torvan"), 15, "큰일")
	assert_eq(_seen, [["torvan", 5], ["torvan", 10]])


func test_limits_and_tiers() -> void:
	var w := _world(["hero", "tis"])
	assert_eq(Favor.add(w, "tis", 500), 100)
	assert_eq(Favor.tier(100)["ko"], "각별")
	assert_eq(Favor.tier(20)["ko"], "중립")
	assert_eq(Favor.tier(-19)["ko"], "중립")
	assert_eq(Favor.tier(-20)["ko"], "낮음")
	assert_eq(Favor.tier(-40)["ko"], "매우 낮음")
	assert_eq(Favor.add(w, "hero", 5), 0, "동료가 아니면 재지 않는다")


func test_two_warnings_then_leaves() -> void:
	for who: String in WHO:
		var w := _world(["hero", who])
		var c: Node = w["party"][1]
		_drop(w, who, -19)
		assert_false(StoryNext.check(w), "%s 아직" % who)
		_drop(w, who, -60)
		assert_true(StoryNext.check(w), "%s 첫 번째" % who)
		assert_eq(w["pending_dialogue"]["id"], "favor_" + who)
		assert_eq(str(w["pending_dialogue"]["speaker"].name), "hero")
		_end(w, 2)
		assert_false(StoryNext.check(w), "%s: 새로 언짢은 일이 없으면 잇달아 따지지 않는다" % who)
		_drop(w, who, -70)
		assert_true(StoryNext.check(w), "%s 두 번째" % who)
		_end(w, 2)
		assert_true(c in w["party"], "%s 두 번은 참는다" % who)
		_drop(w, who, -90)
		assert_true(StoryNext.check(w), "%s 떠난다" % who)
		_end(w, 0)
		assert_false(c in w["party"], "%s 떠났다" % who)
		assert_true(w["flags"].has(who + "_walked_out"))
		assert_false(StoryNext.check(w))


func test_apology_buys_time() -> void:
	var w := _world(["hero", "bruna"])
	_drop(w, "bruna", -22)
	assert_true(StoryNext.check(w))
	_end(w, 0)
	assert_eq(Favor.value(w, "bruna"), -17)
	_drop(w, "bruna", -30)
	assert_false(StoryNext.check(w), "첫 번째 따짐은 한 번뿐, 둘째는 −40부터")


func test_no_scene_in_combat_or_alone() -> void:
	var w := _world(["hero", "iren"])
	_drop(w, "iren", -30)
	w["turns"].in_combat = true
	assert_false(StoryNext.check(w))
	w["turns"].in_combat = false
	w["party"][0].dead = true
	assert_false(StoryNext.check(w), "들어 줄 사람이 없으면 기다린다")


func test_token() -> void:
	var w := _world(["hero", "tis"])
	_drop(w, "tis", 40)
	assert_true(Dialogue.requires_met(w, ["favor:tis_40", "!favor:tis_41"], w["party"][0]))


func test_old_save_takes_points_from_ledger() -> void:
	var w := _world(["hero", "torvan"])
	w["regard"] = {"torvan": {"mercy": 4, "deceit": 1}, "orso": {"cruelty": 30}}
	var snap: Dictionary = SaveGame.snapshot(w)
	snap["world"].erase("favor")
	assert_true(SaveGame.restore(w, snap))
	assert_eq(Favor.value(w, "torvan"), 9)
	assert_eq(Favor.value(w, "orso"), -19, "불러오자마자 따지러 오지 않는다")
	Favor.add(w, "torvan", 5)
	snap = SaveGame.snapshot(w)
	w["favor"] = {}
	SaveGame.restore(w, snap)
	assert_eq(Favor.value(w, "torvan"), 14, "점수는 저장된다")


func test_epilogue_has_a_page_for_everyone_who_walked() -> void:
	var text := FileAccess.get_file_as_string("res://data/content/epilogue.json")
	for who: String in WHO:
		assert_true(text.contains('"%s_walked_out"' % who), who)


## 악한 길: 큰일들만으로도 마음이 상할 사람은 떠날 만큼 상한다(표가 바뀌어 아무도 안 떠나는 게임이 되지 않게)
func test_cruel_road_drives_the_kind_ones_away() -> void:
	var w := _world(["hero", "torvan", "bruna", "iren"])
	for f: String in ["goblins_sold", "act1_refugees_given", "house_seized", "nh_yol_burned", "gw_mother_burned", "lg_sold", "ashcloak_slain"]:
		w["flags"][f] = true
		Quests.apply_flags(w)
	for who: String in ["torvan", "bruna", "iren"]:
		assert_true(Favor.value(w, who) <= Favor.LEAVES, "%s %d" % [who, Favor.value(w, who)])

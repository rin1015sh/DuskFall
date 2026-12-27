extends "res://tests/test_case.gd"
## 사람들의 일상 동작 묶음(2026-12-27 — idle_sets.json·idle_life.gd·tools/life_motions.py)

const IdleLife := preload("res://scenes/battle/idle_life.gd")
const Tools := preload("res://scenes/battle/doll_tools.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const BEASTS := "cats_and_beasts"


func test_every_act_has_a_motion() -> void:
	var anims: Dictionary = Cutout.template("medium")["doll_anims"]
	for g: Dictionary in RulesDB.entries_ro("idle_set"):
		for a: String in g["acts"]:
			assert_true(anims.has("chore_" + a), "%s의 동작 %s" % [g["id"], a])
	for a: String in Tools.BY_ACT.keys().filter(func(k: String) -> bool: return k not in ["carry", "lantern"]):  # carry = 안고 걷기, lantern = 손에 들기만(행렬)
		assert_true(anims.has("chore_" + a), "도구만 있고 동작이 없다: " + a)
	assert_true(anims.has("walk_carry"), "짐을 안고 걷기")


func test_every_neutral_person_has_several_acts() -> void:
	var beasts: Array = []
	for g: Dictionary in RulesDB.entries_ro("idle_set"):
		if g["id"] == BEASTS:
			beasts = g["monsters"]
	var bad: Array = []
	for m: Dictionary in RulesDB.entries_ro("map"):
		for sp: Dictionary in m.get("spawns", []):
			if str(sp.get("team", "")) != "neutral" or str(sp.get("monster", "")) in beasts:
				continue
			var acts := IdleLife.acts_of(str(sp["id"]), str(sp.get("monster", "")), str(m["id"]))
			if acts.size() < 3:
				bad.append("%s:%s %s" % [m["id"], sp["id"], acts])
	assert_eq(bad, [], "사람마다 동작이 셋 넘게")


func test_same_person_keeps_the_same_habits() -> void:
	assert_eq(IdleLife.acts_of("bors", "commoner", "x"), IdleLife.acts_of("bors", "commoner", "x"))
	assert_eq(IdleLife.acts_of("cat_pepper", "cat"), [], "고양이는 술을 마시지 않는다")
	assert_true("drink" in IdleLife.acts_of("orven", "commoner") or "toast" in IdleLife.acts_of("orven", "commoner") or "eat" in IdleLife.acts_of("orven", "commoner"))

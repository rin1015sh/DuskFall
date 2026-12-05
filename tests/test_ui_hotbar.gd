extends "res://tests/test_case.gd"
## 단축 막대 페이지·주문서 검색·자원 회복 표시(2026-12-05, B21).

const Hotbar := preload("res://scenes/ui/hotbar.gd")
const Spellbook := preload("res://scenes/ui/spellbook_window.gd")
const ActionInfo := preload("res://scenes/ui/action_info.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")


func test_paginate_keeps_section_order() -> void:
	var groups := [["common", ["a", "b", "c"]], ["spells", ["s1", "s2", "s3", "s4", "s5"]]]
	assert_eq(Hotbar.page_count(groups, 4), 2)
	assert_eq(Hotbar.page_count(groups, 8), 1)
	assert_eq(Hotbar.paginate(groups, 4, 0), [["common", ["a", "b", "c"]], ["spells", ["s1"]]])
	assert_eq(Hotbar.paginate(groups, 4, 1), [["spells", ["s2", "s3", "s4", "s5"]]])
	var all: Array = []
	for pg in Hotbar.page_count(groups, 3):
		for gr: Array in Hotbar.paginate(groups, 3, pg):
			all.append_array(gr[1])
	assert_eq(all.size(), 8, "모든 칸이 어느 페이지엔가 한 번")


func test_spell_search_and_filters() -> void:
	assert_true(Spellbook.spell_matches("fireball", "", "all"))
	assert_true(Spellbook.spell_matches("fireball", "fire", "all"), "영어 이름")
	var ko := str(RulesDB.get_entry("spell", "fireball")["name"].get("ko", ""))
	if ko != "":
		assert_true(Spellbook.spell_matches("fireball", ko.substr(0, 2), "all"), "한국어 이름")
	assert_false(Spellbook.spell_matches("fireball", "zzz", "all"))
	assert_true(Spellbook.spell_matches("fireball", "", "damage"))
	assert_false(Spellbook.spell_matches("fireball", "", "heal"))
	assert_true(Spellbook.spell_matches("cure_wounds", "", "heal"))
	assert_false(Spellbook.spell_matches("fireball", "", "concentration"))
	assert_true(Spellbook.spell_matches("bless", "", "concentration"))
	assert_false(Spellbook.spell_matches("fireball", "", "prepared", []))
	assert_true(Spellbook.spell_matches("fireball", "", "prepared", ["fireball"]))


func test_recharge_line() -> void:
	UiText.lang = "ko"
	var r := Builder.build(Builder.default_spec("fighter", 2))
	var f: Node = own(r["creature"])
	var line := ActionInfo.recharge_line(f, "second_wind")
	assert_true(line.contains("남은 횟수"), line)
	assert_true(line.contains("휴식"), "회복 시점: " + line)

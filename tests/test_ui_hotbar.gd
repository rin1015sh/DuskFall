extends "res://tests/test_case.gd"
## 단축 막대 페이지·주문서 검색·자원 회복 표시(2026-12-05, B21).

const Hotbar := preload("res://scenes/ui/hotbar.gd")
const Spellbook := preload("res://scenes/ui/spellbook_window.gd")
const ActionInfo := preload("res://scenes/ui/action_info.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")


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


func test_spell_favorites_first_and_saved() -> void:
	var w := make_world(["...."])
	var r := Builder.build(Builder.default_spec("wizard", 5))
	var c: Node = own(r["creature"])
	c.name = "wiz"
	w["grid"].place(c, Vector2i(0, 0))
	var spells: Array = Actions.list_for(w, c)["spells"]
	assert_true(spells.size() >= 3, "주문 여러 개: %s" % [spells])
	var last: String = spells[spells.size() - 1].trim_prefix("spell:")
	assert_true(Actions.toggle_favorite(c, last), "켜짐")
	var after: Array = Actions.list_for(w, c)["spells"]
	assert_eq(after[0], "spell:" + last, "즐겨찾기가 맨 앞")
	assert_eq(after.size(), spells.size(), "칸 수는 그대로")
	assert_true(Spellbook.spell_matches(last, "", "favorite", [], Actions.favorites(c)))
	assert_false(Spellbook.spell_matches(last, "", "favorite", [], []))
	var text := JSON.stringify(SaveGame.snapshot(w))
	Actions.toggle_favorite(c, last)
	assert_eq(Actions.favorites(c), [], "꺼짐")
	assert_true(SaveGame.restore(w, JSON.parse_string(text)))
	assert_eq(Actions.favorites(c), [last], "저장·불러오기에 남음")


func test_page_size_follows_screen_width() -> void:
	# 화면 폭이 바뀌면 한 페이지 칸 수도 바뀐다(아이패드 세로 ↔ 가로)
	var narrow := Hotbar.page_size_for(960.0)
	var normal := Hotbar.page_size_for(1280.0)
	var wide := Hotbar.page_size_for(1920.0)
	assert_true(narrow < normal and normal < wide, "%d < %d < %d" % [narrow, normal, wide])
	assert_eq(narrow % 2, 0, "두 줄")
	assert_true(Hotbar.page_size_for(300.0) >= 4, "아주 좁아도 4칸")
	var groups := [["spells", range(20)]]
	assert_true(Hotbar.page_count(groups, narrow) >= Hotbar.page_count(groups, wide), "좁으면 페이지가 같거나 많다")


## 렉 줄이기 4차(2026-12-20): 빠른 키(_quick_key)가 같으면 행동 목록 검사(Actions.list_for)를 건너뛴다 —
## 체력·자원·칸·장비가 바뀌면 키가 바뀌어야 한다(안 바뀌면 단추가 옛 상태로 남는다)
func test_quick_key_tracks_state() -> void:
	var w := make_world(["....", "...."])
	var c := make_creature()
	w["grid"].place(c, Vector2i(1, 1))
	var hb: Control = own(Hotbar.new())
	var k0: int = hb._quick_key(w, c, true)
	assert_eq(hb._quick_key(w, c, true), k0, "그대로면 같은 키")
	assert_true(hb._quick_key(w, c, false) != k0, "탐험 ↔ 전투")
	c.hp -= 1
	var k1: int = hb._quick_key(w, c, true)
	assert_true(k1 != k0, "체력")
	w["grid"].move_creature(c, Vector2i(2, 1))
	var k2: int = hb._quick_key(w, c, true)
	assert_true(k2 != k1, "칸")
	var res: Dictionary = c.resources.duplicate()
	res["test_res"] = 1
	c.resources = res
	assert_true(hb._quick_key(w, c, true) != k2, "자원")


## 렉 줄이기 5차: 장식 틀(ornate_box)은 도형을 삼각형 목록 하나로 모아 그린다 — 선 하나 = 점 4개씩(흐림·몸통·몸통·흐림), 칸 틀은 사각형만
func test_ornate_batches_into_one_list() -> void:
	var Ornate := preload("res://scenes/ui/ornate_box.gd")
	Ornate.batch_begin()
	var ci := RID()
	Ornate._add_polyline(ci, PackedVector2Array([Vector2(0, 0), Vector2(10, 0), Vector2(10, 10)]), PackedColorArray([Color.WHITE]), 2.0)
	assert_eq(Ornate._bp.size(), 12, "점 3개 × 4")
	assert_eq(Ornate._bi.size(), 2 * 3 * 6, "선분 2 × 띠 3 × 삼각형 2")
	assert_true(absf(Ornate._bp[1].y - (-1.0)) < 1e-4 or absf(Ornate._bp[1].y - 1.0) < 1e-4, "몸통 반 너비")
	assert_eq(Ornate._bc[0].a, 0.0, "바깥 가장자리 흐림")
	Ornate._add_rect(ci, Rect2(0, 0, 4, 4), Color.RED)
	assert_eq(Ornate._bp.size(), 16)
	Ornate._bi.clear()  # RID 없이 그리지 않게
	Ornate.batch_flush(ci)
	assert_false(Ornate._batching)
	var src := FileAccess.get_file_as_string("res://scenes/ui/ornate_box.gd")
	var a := src.find("func _draw_slot")
	var slot := src.substr(a, src.find("\nfunc ", a + 10) - a)
	assert_false(slot.contains("_fill(") or slot.contains("_line("), "칸 틀은 사각형만")


func test_cost_dot_texture_shared() -> void:
	var t1: Texture2D = Hotbar.CostDot.dot_tex()
	assert_true(is_same(t1, Hotbar.CostDot.dot_tex()), "점 그림 한 장을 함께 씀")
	var img := t1.get_image()
	var c := img.get_pixel(16, 16)
	assert_true(c.r > 0.9 and c.a > 0.9, "가운데 흰 점(색은 곱함)")
	assert_true(img.get_pixel(0, 0).a < 0.01, "모서리 투명")

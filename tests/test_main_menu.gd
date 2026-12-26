extends "res://tests/test_case.gd"
## 메인 메뉴(2026-12-20): 아래 화면 단추·새 게임(난이도 → 프롤로그 맵)·패널이 두 언어로 서고, 개발 맵 목록은 캠프를 뺀다.

const MainMenu := preload("res://scenes/ui/main_menu.gd")
const Panels := preload("res://scenes/ui/menu_panels.gd")
const DifficultyScreen := preload("res://scenes/ui/difficulty_screen.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")


func _menu() -> Control:
	var m: Control = MainMenu.new()
	(Engine.get_main_loop() as SceneTree).root.add_child(m)
	m.skip_to_menu()
	return m


func _texts(n: Node, out: Array) -> Array:
	if n is Button or n is Label:
		out.append(str(n.text))
	for c: Node in n.get_children():
		_texts(c, out)
	return out


func test_menu_buttons() -> void:
	UiText.lang = "ko"
	var m := _menu()
	var labels := _texts(m.menu_box, [])
	for k: String in ["menu_new", "menu_options", "menu_credits"]:
		assert_true(UiText.t(k) in labels, "단추 없음: " + k)
	var saved := preload("res://scripts/rules/save_game.gd").latest() != ""
	assert_eq(UiText.t("menu_continue") in labels, saved, "이어하기는 저장이 있을 때만")
	assert_eq(UiText.t("menu_load") in labels, saved)
	assert_eq(m.state, "menu")
	m.queue_free()


func test_new_game_starts_prologue_with_difficulty() -> void:
	var m := _menu()
	var got: Array = []
	m.chosen.connect(func(r: Dictionary) -> void: got.append(r))
	m.difficulty = "hard"
	m.start_new()
	assert_eq(got.size(), 1)
	assert_eq(got[0]["map"], "tithe_cells")
	assert_true(got[0]["tutorial"])
	assert_eq(got[0]["difficulty"], "hard")
	assert_true(got[0].get("new_game", false))
	m.queue_free()


func test_panels_build_in_both_languages() -> void:
	var m := _menu()
	for lang: String in ["ko", "en"]:
		UiText.lang = lang
		for p: Control in [DifficultyScreen.new().setup(m), Panels.options(m), Panels.credits(m), Panels.dev_maps(m)]:
			var txt := _texts(p, [])
			for t: String in txt:
				assert_false(t.begins_with("menu_") or t.begins_with("opt_") or t.begins_with("diff_") or t.begins_with("credits_"), "%s 키 그대로: %s" % [lang, t])
			p.free()
	UiText.lang = "ko"
	m.queue_free()


## 세 폭을 누르면 난이도가 바뀌고, 튜토리얼을 건너뛰는 길은 없다(2026-12-26)
func test_difficulty_screen_picks() -> void:
	var m := _menu()
	var d: Control = DifficultyScreen.new().setup(m)
	assert_eq(d.cols.size(), 3)
	for id: String in DifficultyScreen.DIFFS:
		d.cols[id]["button"].pressed.emit()
		assert_eq(m.difficulty, id)
		assert_true(d.cols[id]["rim"].visible)
	assert_false("건너뛰기" in " ".join(_texts(d, [])))
	d.free()
	m.queue_free()


func test_credits_carry_srd_attribution() -> void:
	var m := _menu()
	var p := Panels.credits(m)
	var all := " ".join(_texts(p, []))
	assert_true(all.contains("Creative Commons Attribution 4.0"), "SRD 저작자 표시 없음")
	p.free()
	m.queue_free()


func test_dev_maps_skip_camp() -> void:
	var m := _menu()
	var p := Panels.dev_maps(m)
	var all := " ".join(_texts(p, []))
	assert_true(all.contains("(ashbrook_vale)"))
	assert_false(all.contains("(camp)"))
	p.free()
	m.queue_free()

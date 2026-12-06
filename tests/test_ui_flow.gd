extends "res://tests/test_case.gd"
## 화면 흐름(검토 2026-12-06 P1): 패배 화면·전환 페이드·눌림/못 씀 버튼 모양·못 쓰는 칸 흔들기.

const S := preload("res://scenes/ui/ui_style.gd")


func test_defeat_screen_load_button() -> void:
	var w: Control = own(load("res://scenes/ui/defeat_screen.gd").new())
	tree.root.add_child(w)
	w.open(false)
	assert_true(w.visible, "패배 화면 열림")
	assert_true(w.load_btn.disabled, "저장이 없으면 불러오기 꺼짐")
	w.open(true)
	assert_true(not w.load_btn.disabled, "저장이 있으면 켜짐")
	var got: Array = []
	w.restart_pressed.connect(func() -> void: got.append("restart"))
	w.restart_btn.pressed.emit()
	assert_eq(got, ["restart"])
	tree.root.remove_child(w)


func test_screen_fade_blocks_while_covered() -> void:
	var f: CanvasLayer = own(load("res://scenes/ui/screen_fade.gd").new())
	tree.root.add_child(f)
	assert_true(not f.is_busy(), "처음엔 안 덮음")
	f.cover_now()
	assert_true(f.is_busy(), "덮는 동안 입력 막음")
	tree.root.remove_child(f)


func test_button_styles_differ() -> void:
	var p := S.pill_pressed()
	assert_true(p.content_margin_top > p.content_margin_bottom, "눌림 = 글자 1px 내려감")
	assert_true(p.bg_color.v < S.pill(true).bg_color.v, "눌림 = 더 어둡게")
	var th := S.theme()
	assert_true(th.get_stylebox("pressed", "Button") != th.get_stylebox("hover", "Button"), "눌림과 hover가 다른 상자")
	assert_true(S.slot_off().border_color.a < 0.5, "못 쓰는 칸 = 테두리 없음")


func test_hotbar_shake_unknown_key_is_safe() -> void:
	var hb: Control = own(load("res://scenes/ui/hotbar.gd").new())
	hb.shake("nope")  # 없는 칸이면 아무 일 없음
	assert_true(true)

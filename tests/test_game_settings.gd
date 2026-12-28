extends "res://tests/test_case.gd"
## 화면 밝기·글자 크기 설정과 게임 도중 여는 설정(2026-12-28 — scenes/ui/game_settings.gd·save_window.gd)

const Settings := preload("res://scenes/ui/game_settings.gd")
const SaveWindow := preload("res://scenes/ui/save_window.gd")


func test_default_settings_leave_the_picture_alone() -> void:
	Settings.load_settings()
	var keep := [Settings.brightness, Settings.text_size]
	Settings.brightness = 0.5
	Settings.text_size = 0.0
	assert_eq(Settings.gamma(), 1.0, "가운데 = 만든 그대로")
	assert_eq(Settings.reading_px(18), 18)
	Settings.brightness = 1.0
	Settings.text_size = 1.0
	assert_true(Settings.gamma() < 1.0, "밝게 = 어두운 데가 살아난다")
	assert_eq(Settings.reading_px(20), 26)
	Settings.brightness = 0.0
	assert_true(Settings.gamma() > 1.0)
	Settings.brightness = keep[0]
	Settings.text_size = keep[1]


## 저장 창의 '설정'은 게임 도중에만 보이고, 누르면 막대가 있는 패널이 열리고 창을 닫으면 같이 닫힌다
func test_options_open_from_the_save_window() -> void:
	var w: Control = own(SaveWindow.new())
	(Engine.get_main_loop() as SceneTree).root.add_child(w)
	w.open(true, false)
	assert_false(w._opt.visible)
	w.open(true, true)
	assert_true(w._opt.visible)
	w._opt.pressed.emit()
	assert_true(w._panel != null and w._panel.is_visible_in_tree())
	assert_eq(w._panel.find_children("*", "HSlider", true, false).size() >= 6, true, "소리·음악·글자·밝기 막대")
	assert_false(w._box.visible, "설정이 저장 목록과 겹쳐 보이지 않는다")
	w.close()
	assert_true(w._box.visible)
	assert_true(w._panel == null)
	assert_false(w.visible)

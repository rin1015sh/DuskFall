extends Control
## 시작 화면(2026-12-11, battle_scene._pick_map에서 떼어 냄): [이어하기](가장 최근 저장)·[불러오기](저장 창)·
## 난이도·새 게임 맵 단추. 고르면 chosen({"map": id} 또는 {"snap": 저장}, "difficulty")을 낸다.

signal chosen(result: Dictionary)

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")
const SaveWindow := preload("res://scenes/ui/save_window.gd")

var difficulty := "normal"
var _save_win: Control


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var bg := ColorRect.new()
	bg.color = Color("0c0b0e")
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)
	var scroll := ScrollContainer.new()
	scroll.set_anchors_preset(Control.PRESET_FULL_RECT)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	add_child(scroll)
	var center := CenterContainer.new()
	center.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	center.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.add_child(center)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 8)
	center.add_child(box)
	box.add_child(S.title("DuskFall", 32))
	var latest := SaveGame.latest()
	if latest != "":
		var cont := Button.new()
		cont.text = "%s  —  %s" % [UiText.t("title_continue"), SaveWindow.describe(SaveGame.list_slots()[latest])]
		cont.custom_minimum_size = Vector2(420, 52)
		cont.pressed.connect(func() -> void: _pick_snap(SaveGame.read(latest)))
		box.add_child(cont)
		var ld := Button.new()
		ld.text = UiText.t("title_load")
		ld.custom_minimum_size = Vector2(420, 44)
		ld.pressed.connect(func() -> void: _save_win.open(false))
		box.add_child(ld)
	box.add_child(S.title(UiText.t("title_new"), 20))
	# 난이도(2026-12-05): 보통 / 어려움(적 역할 AI가 더 영리함 — 고블린이 후열을 노림)
	var diff_row := HBoxContainer.new()
	diff_row.alignment = BoxContainer.ALIGNMENT_CENTER
	diff_row.add_theme_constant_override("separation", 8)
	box.add_child(diff_row)
	var diff_btns: Array = []
	for d: Array in [["normal", "보통 / Normal"], ["hard", "어려움 / Hard"]]:
		var db := Button.new()
		db.text = d[1]
		db.toggle_mode = true
		db.custom_minimum_size = Vector2(150, 40)
		db.button_pressed = difficulty == d[0]
		var did: String = d[0]
		db.pressed.connect(func() -> void:
			difficulty = did
			for o: Button in diff_btns:
				o.button_pressed = o == db)
		diff_row.add_child(db)
		diff_btns.append(db)
	var ids: Array = RulesDB.ids("map")
	ids.sort()
	for id: String in ids:
		var e: Dictionary = RulesDB.get_entry("map", id)
		if e.get("camp", false):
			continue
		var nm: Variant = e.get("name", {})
		var btn := Button.new()
		btn.text = "%s  (%s)" % [nm.get(UiText.lang, id) if nm is Dictionary else id, id]
		btn.custom_minimum_size = Vector2(420, 48)
		btn.pressed.connect(func() -> void: chosen.emit({"map": id, "difficulty": difficulty}))
		box.add_child(btn)
	_save_win = SaveWindow.new()
	add_child(_save_win)
	_save_win.load_from.connect(func(slot: String) -> void: _pick_snap(SaveGame.read(slot)))
	_save_win.load_snap.connect(_pick_snap)


func _pick_snap(snap: Dictionary) -> void:
	if snap.is_empty():
		_save_win.message(UiText.t("save_bad_file"))
		return
	chosen.emit({"snap": snap})

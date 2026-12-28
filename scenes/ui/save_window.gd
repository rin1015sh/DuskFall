extends Control
## 저장·불러오기 창(2026-12-11): 저장 칸(빠른·자동·1~3)마다 맵·리더·레벨·시각, [저장]·[불러오기]·[내보내기]·[지우기],
## 아래 [파일에서 가져오기]. 웹(GitHub Pages)에서는 브라우저 저장소(IndexedDB)에 쓰고, 내보내기는 파일 내려받기다(web_io.gd).
## 규칙은 모른다 — battle_scene이 신호를 받아 SaveGame으로 처리한다. 시작 화면에서는 저장 단추를 끈다(can_save false).

signal save_to(slot: String)
signal load_from(slot: String)
signal load_snap(snap: Dictionary)

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")
const Panels := preload("res://scenes/ui/menu_panels.gd")
const WebIO := preload("res://scenes/ui/web_io.gd")

const SLOT_NAMES := {"quick": {"ko": "빠른 저장", "en": "Quicksave"}, "auto": {"ko": "자동 저장", "en": "Autosave"},
	"slot1": {"ko": "저장 1", "en": "Save 1"}, "slot2": {"ko": "저장 2", "en": "Save 2"}, "slot3": {"ko": "저장 3", "en": "Save 3"}}

var can_save := true
var _rows: VBoxContainer
var _msg: Label
var _opt: Button
var _panel: Control
var _box: Control
var _confirm_delete := ""
var _confirm_save := ""


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	var dim := ColorRect.new()
	dim.color = Color(0.02, 0.02, 0.03, 0.6)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.gui_input.connect(func(e: InputEvent) -> void:
		if e is InputEventMouseButton and e.pressed:
			close())
	add_child(dim)
	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(center)
	_box = center
	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel", S.panel())
	panel.custom_minimum_size = Vector2(640, 0)
	center.add_child(panel)
	var pad := MarginContainer.new()
	for side: String in ["left", "right", "top", "bottom"]:
		pad.add_theme_constant_override("margin_" + side, 14)  # 모서리 장식과 글이 겹치지 않게
	panel.add_child(pad)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 8)
	pad.add_child(box)
	var head := HBoxContainer.new()
	box.add_child(head)
	var t := S.title(UiText.t("save_title"), 22)
	t.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(t)
	var x := Button.new()
	x.text = "×"
	x.custom_minimum_size = Vector2(40, 36)
	x.pressed.connect(close)
	head.add_child(x)
	_rows = VBoxContainer.new()
	_rows.add_theme_constant_override("separation", 6)
	box.add_child(_rows)
	var foot := HBoxContainer.new()
	foot.add_theme_constant_override("separation", 8)
	box.add_child(foot)
	var imp := Button.new()
	imp.text = UiText.t("save_import")
	imp.custom_minimum_size = Vector2(0, 40)
	imp.action_mode = BaseButton.ACTION_MODE_BUTTON_PRESS  # 웹: 누를 때 준비 → 손 뗄 때 브라우저 파일 창(web_io.gd)
	imp.pressed.connect(_import)
	foot.add_child(imp)
	_opt = Button.new()  # 게임 도중에도 소리·밝기·글자 크기를 바꾼다(2026-12-28)
	_opt.text = UiText.t("menu_options")
	_opt.custom_minimum_size = Vector2(96, 40)
	_opt.pressed.connect(func() -> void: _open_panel(Panels.options(self, true)))
	foot.add_child(_opt)
	_msg = Label.new()
	_msg.add_theme_color_override("font_color", S.TEXT_DIM)
	_msg.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_msg.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	foot.add_child(_msg)
	var hint := Label.new()
	hint.text = UiText.t("save_web_hint") if WebIO.is_web() else ""
	hint.visible = WebIO.is_web()
	hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint.add_theme_font_size_override("font_size", 12)
	hint.add_theme_color_override("font_color", S.TEXT_DIM)
	box.add_child(hint)
	visible = false


func open(saving_allowed: bool, in_game: bool = false) -> void:
	can_save = saving_allowed
	_confirm_delete = ""
	_confirm_save = ""
	_msg.text = ""
	_opt.visible = in_game
	_fill()
	visible = true


func close() -> void:
	_close_panel()
	visible = false


## 설정 패널(menu_panels.gd가 이 이름들로 부른다 — main_menu.gd와 같음)
func _open_panel(p: Control) -> void:
	_close_panel()
	_panel = p
	add_child(p)
	p.anchor_left = 0.25  # 화면 가운데에(메인 메뉴에서는 오른쪽). 저장 목록은 그동안 숨긴다
	p.anchor_right = 0.75
	_box.visible = false


func _close_panel() -> void:
	if _panel != null and is_instance_valid(_panel):
		_panel.queue_free()
	_panel = null
	_box.visible = true


func refresh_texts() -> void:
	pass


func message(text: String) -> void:
	_msg.text = text


## 저장 시각을 이 기기 시간대로
static func when(unix: int) -> String:
	var bias := int(Time.get_time_zone_from_system().get("bias", 0)) * 60
	var d := Time.get_datetime_dict_from_unix_time(unix + bias)
	return "%04d-%02d-%02d %02d:%02d" % [d["year"], d["month"], d["day"], d["hour"], d["minute"]]


static func describe(m: Dictionary) -> String:
	var map_e := RulesDB.get_entry("map", str(m.get("map_id", "")))
	var map_name: String = UiText.name_of(map_e.get("name", {"ko": str(m.get("map_id", "")), "en": str(m.get("map_id", ""))}))
	var who: String = UiText.name_of(m.get("leader", {})) if m.get("leader", {}) is Dictionary and not m.get("leader", {}).is_empty() else ""
	var lv := UiText.t("level_short") % int(m.get("level", 1))
	var parts := PackedStringArray()
	for s: String in [map_name, (who + " " + lv).strip_edges(), when(int(m.get("time", 0)))]:
		if s != "":
			parts.append(s)
	return "  ·  ".join(parts)


func _fill() -> void:
	for ch in _rows.get_children():
		ch.queue_free()
	var all := SaveGame.list_slots()
	for slot: String in SaveGame.SLOTS:
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 6)
		_rows.add_child(row)
		var info := VBoxContainer.new()
		info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(info)
		var nm := Label.new()
		nm.text = UiText.name_of(SLOT_NAMES[slot])
		nm.add_theme_color_override("font_color", S.GOLD)
		info.add_child(nm)
		var sub := Label.new()
		sub.text = describe(all[slot]) if all.has(slot) else UiText.t("save_empty")
		sub.add_theme_font_size_override("font_size", 13)
		sub.add_theme_color_override("font_color", S.TEXT_DIM)
		info.add_child(sub)
		var has := all.has(slot)
		_btn(row, UiText.t("save" if _confirm_save != slot else "save_overwrite_sure"), not can_save or slot == "auto", func() -> void: _save(slot, has))
		_btn(row, UiText.t("load"), not has, func() -> void: load_from.emit(slot))
		_btn(row, UiText.t("save_export"), not has, func() -> void: _export(slot))
		_btn(row, UiText.t("save_delete") if _confirm_delete != slot else UiText.t("save_delete_sure"), not has, func() -> void: _delete(slot))


func _btn(row: HBoxContainer, text: String, off: bool, cb: Callable) -> void:
	var b := Button.new()
	b.text = text
	b.disabled = off
	b.custom_minimum_size = Vector2(0, 40)
	b.pressed.connect(cb)
	row.add_child(b)


func _export(slot: String) -> void:
	var text := FileAccess.get_file_as_string(SaveGame.path_of(slot))
	var m: Dictionary = SaveGame.list_slots().get(slot, {})
	var stamp := when(int(m.get("time", 0))).replace(" ", "_").replace(":", "")
	var out := WebIO.export_text("duskfall_%s_%s.json" % [slot, stamp], text)
	message(UiText.t("save_exported") % out if out != "" else UiText.t("save_failed"))


## 직접 저장 칸에 이미 저장이 있으면 한 번 더 눌러야 덮는다(빠른 저장은 늘 바로)
func _save(slot: String, has: bool) -> void:
	if has and slot != "quick" and _confirm_save != slot:
		_confirm_save = slot
		_confirm_delete = ""
		_fill()
		return
	_confirm_save = ""
	save_to.emit(slot)


func _delete(slot: String) -> void:
	if _confirm_delete != slot:
		_confirm_save = ""
		_confirm_delete = slot  # 한 번 더 눌러야 지운다
		_fill()
		return
	SaveGame.delete(slot)
	_confirm_delete = ""
	_fill()


func _import() -> void:
	WebIO.import_text(self, func(text: String) -> void:
		var snap := SaveGame.parse(text)
		if snap.is_empty():
			message(UiText.t("save_bad_file"))
			return
		load_snap.emit(snap))

extends Control
## 배움 카드(2026-12-26): 그 상황이 처음 왔을 때 오른쪽 위에 한 장씩 뜨는 짧은 설명. 게임을 멈추지 않는다 — '알겠어요'를 누를 때까지 남는다.
##   무엇을 언제 보여 주나 = scripts/rules/tutor.gd, 글 = data/content/tutorials.json, 다시 보기·끄기 = 일지 '배운 것'.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Tutor := preload("res://scripts/rules/tutor.gd")
const ActionIcons := preload("res://scenes/ui/action_icons.gd")

const WIDTH := 340.0
const EVERY := 0.4  # 조건을 다시 보는 사이(초)

var scene: Node  # battle_scene
var now: Dictionary = {}
var box: PanelContainer
var _acc := 0.0


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _process(delta: float) -> void:
	if scene.world.is_empty():
		return
	if box != null:
		box.visible = not busy()
		return
	_acc += delta
	if _acc < EVERY or busy():
		return
	_acc = 0.0
	var t := Tutor.due(scene.world)
	if not t.is_empty():
		open(t)


## 읽을 것이 이미 떠 있다: 대화·컷신·편지·창
func busy() -> bool:
	if scene.dlg != null or scene.cut.playing:
		return true
	# 창은 처음 열 때 만들어지는 것도 있다(일지)
	return [scene.dialog_ui.pages.letter, scene.examine_win, scene.loot_win, scene.save_win, scene.shop_panel, scene.dialog_ui.get("table_win"), scene.map_win, scene.journal, scene.spellbook, scene.sheet] \
		.any(func(w: Variant) -> bool: return w != null and w.visible)


func open(t: Dictionary) -> void:
	now = t
	Tutor.mark(scene.world, str(t["id"]))  # 뜬 순간 '배운 것' — 저장하고 나가도 두 번 뜨지 않는다
	box = PanelContainer.new()
	var sb := S.panel(12, S.GOLD, S.BG_DEEP, 2)
	sb.set_content_margin_all(16)
	box.add_theme_stylebox_override("panel", sb)
	box.anchor_left = 1.0
	box.anchor_right = 1.0
	box.offset_left = -WIDTH - 24
	box.offset_right = -24
	box.offset_top = 250  # 미니맵·메뉴 칸 아래
	add_child(box)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 10)
	box.add_child(v)
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 10)
	v.add_child(top)
	var icon: Control = ActionIcons.new()
	icon.custom_minimum_size = Vector2(40, 40)
	icon.set("kind", str(t.get("icon", "help")))
	top.add_child(icon)
	var head: Label = S.title(UiText.name_of(t["name"]), 19)
	head.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	head.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	top.add_child(head)
	v.add_child(body_of(t, WIDTH - 32))
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	v.add_child(row)
	var off := _button("tutor_stop", false)
	off.pressed.connect(func() -> void:
		Tutor.set_on(scene.world, false)
		close())
	off.visible = str(scene.world.get("map_id", "")) != "tithe_cells"  # 감방은 배우는 곳 — 끄기는 나온 뒤에만
	row.add_child(off)
	var ok := _button("tutor_ok", true)
	ok.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	ok.pressed.connect(close)
	row.add_child(ok)
	box.modulate.a = 0.0
	create_tween().tween_property(box, "modulate:a", 1.0, 0.25)


static func body_of(t: Dictionary, width: float) -> RichTextLabel:
	var l := RichTextLabel.new()
	l.bbcode_enabled = true
	l.fit_content = true
	l.scroll_active = false
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	l.custom_minimum_size = Vector2(width, 0)
	l.add_theme_font_size_override("normal_font_size", 15)
	l.add_theme_font_size_override("bold_font_size", 15)
	l.add_theme_color_override("default_color", S.TEXT)
	l.text = UiText.name_of(t["text"]).replace("[b]", "[color=#%s][b]" % S.GOLD_SOFT.to_html(false)).replace("[/b]", "[/b][/color]")
	return l


func _button(key: String, strong: bool) -> Button:
	var b := Button.new()
	b.text = UiText.t(key)
	b.focus_mode = Control.FOCUS_NONE  # Space(턴 종료)를 가로채지 않는다
	b.custom_minimum_size = Vector2(110, 44)
	b.add_theme_font_size_override("font_size", 14)
	b.add_theme_stylebox_override("normal", S.pill(strong))
	return b


func close() -> void:
	if box != null:
		box.queue_free()
	box = null
	now = {}
	_acc = 0.0

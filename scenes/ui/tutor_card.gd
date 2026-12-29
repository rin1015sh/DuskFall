extends Control
## 배움 카드(2026-12-26, 화면 전체 2026-12-28): 그 상황이 처음 왔을 때 화면을 덮고 한 장씩 뜬다 — 위 = 도트 그림, 아래 = 설명과 '확인'.
##   떠 있는 동안 게임이 멈춘다(get_tree().paused — 뒤에서 간수나 적이 움직이지 않는다. 캡처 때는 멈추지 않는다).
##   무엇을 언제 보여 주나 = scripts/rules/tutor.gd, 글 = data/content/tutorials.json, 그림 = assets/ui/tutor/<id>.png(tools/art/tutor_art.py),
##   다시 보기·끄기 = 일지 'TIP'.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Tutor := preload("res://scripts/rules/tutor.gd")

const ART := "res://assets/ui/tutor/%s.png"
const TEXT_W := 1000.0
const TEXT_H := 236.0  # 설명 칸의 가장 작은 높이
const ART_RATIO := 0.462  # 그림 높이 ÷ 너비 상한 — 세로로 긴 화면(아이패드)에서 그림 좌우가 많이 잘리지 않게, 남는 높이는 설명이 갖는다
const EVERY := 0.4  # 조건을 다시 보는 사이(초)

var scene: Node  # battle_scene
var now: Dictionary = {}
var box: Control
var art: TextureRect
var foot: PanelContainer
var _acc := 0.0
var _held := KEY_NONE  # 카드를 닫은 키 — 뗄 때까지 되풀이 입력이 게임으로 새지 않게(Space = 턴 종료)


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	process_mode = Node.PROCESS_MODE_ALWAYS
	resized.connect(_layout)


func _exit_tree() -> void:
	if box != null:
		get_tree().paused = false


func _process(delta: float) -> void:
	if scene.world.is_empty() or box != null:
		return
	_acc += delta
	if _acc < EVERY or busy():
		return
	_acc = 0.0
	var t := Tutor.due(scene.world)
	if not t.is_empty():
		open(t)


## 화면을 덮으면 안 되는 때: 대화·컷신·판정·적의 차례·화면 전환·다른 창
func busy() -> bool:
	if scene.dlg != null or scene.cut.playing or scene.get("busy") == true or not (scene.get("_roll_ctx") as Dictionary if scene.get("_roll_ctx") is Dictionary else {}).is_empty():
		return true
	if scene.get("fade") != null and scene.fade.is_busy():
		return true
	# 창은 처음 열 때 만들어지는 것도 있다(일지)
	return [scene.dialog_ui.pages.letter, scene.examine_win, scene.loot_win, scene.save_win, scene.shop_panel, scene.dialog_ui.get("table_win"), scene.map_win, scene.journal, scene.spellbook, scene.sheet,
			scene.get("level_win"), scene.get("defeat_win"), scene.get("roll_panel")] \
		.any(func(w: Variant) -> bool: return w != null and w.visible)


func open(t: Dictionary) -> void:
	now = t
	Tutor.mark(scene.world, str(t["id"]))  # 뜬 순간 읽은 것 — 저장하고 나가도 두 번 뜨지 않는다
	move_to_front()
	box = Control.new()
	box.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	box.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(box)
	var back := ColorRect.new()
	back.color = Color("#0b0908")
	back.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	back.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(back)
	art = TextureRect.new()
	art.texture = load(ART % str(t["id"]))
	art.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.clip_contents = true
	art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(art)
	foot = _foot(t)
	box.add_child(foot)
	foot.minimum_size_changed.connect(_layout)  # 글 높이는 줄이 나뉜 뒤에야 정해진다
	_layout()
	if scene.get("router") != null:
		scene.router.reset()
	if not (scene.get("args") is Dictionary and scene.args.has("shot")):
		get_tree().paused = true
	box.modulate.a = 0.0
	create_tween().tween_property(box, "modulate:a", 1.0, 0.25)


## 아래 칸: TIP · 제목 · 설명 · 확인
func _foot(t: Dictionary) -> PanelContainer:
	var p := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = S.BG_DEEP
	sb.border_color = S.BRONZE
	sb.border_width_top = 2
	sb.set_content_margin_all(18)
	p.add_theme_stylebox_override("panel", sb)
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var v := VBoxContainer.new()
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	v.add_theme_constant_override("separation", 10)
	p.add_child(v)
	var tip := Label.new()
	tip.text = UiText.t("tutor_title")
	tip.add_theme_font_size_override("font_size", 14)
	tip.add_theme_color_override("font_color", S.BRONZE)
	var head: Label = S.title(UiText.name_of(t["name"]), 26)
	for l: Label in [tip, head]:
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		v.add_child(l)
	var body := body_of(t, TEXT_W, 18)
	body.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	body.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(body)
	var ok := _button("tutor_ok")
	ok.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	ok.pressed.connect(close)
	v.add_child(ok)
	return p


func _layout() -> void:
	if box == null:
		return
	var h := maxf(TEXT_H, foot.get_combined_minimum_size().y)
	h = maxf(h, size.y - size.x * ART_RATIO)
	art.position = Vector2.ZERO
	art.size = Vector2(size.x, size.y - h)
	foot.position = Vector2(0, size.y - h)
	foot.size = Vector2(size.x, h)


static func body_of(t: Dictionary, width: float, px := 15) -> RichTextLabel:
	var l := RichTextLabel.new()
	l.bbcode_enabled = true
	l.fit_content = true
	l.scroll_active = false
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	l.custom_minimum_size = Vector2(width, 0)
	l.add_theme_font_size_override("normal_font_size", px)
	l.add_theme_font_size_override("bold_font_size", px)
	l.add_theme_color_override("default_color", S.TEXT)
	l.text = UiText.name_of(t["text"]).replace("[b]", "[color=#%s][b]" % S.GOLD_SOFT.to_html(false)).replace("[/b]", "[/b][/color]")
	return l


func _button(key: String) -> Button:
	var b := Button.new()
	b.text = UiText.t(key)
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = Vector2(200, 46)
	b.add_theme_font_size_override("font_size", 17)
	b.add_theme_stylebox_override("normal", S.pill(true))
	return b


## 키보드: Space·Enter·Esc = 확인, 그 밖의 키는 막는다(뒤의 게임이 받지 않게)
func _input(e: InputEvent) -> void:
	if not e is InputEventKey:
		return
	var key: Key = e.physical_keycode if e.physical_keycode != KEY_NONE else e.keycode
	if box != null:
		get_viewport().set_input_as_handled()
		if e.pressed and not e.echo and key in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER, KEY_ESCAPE]:
			_held = key
			close()
	elif _held != KEY_NONE and key == _held:
		get_viewport().set_input_as_handled()
		if not e.pressed:
			_held = KEY_NONE


func close() -> void:
	if box != null:
		box.queue_free()
		get_tree().paused = false
	box = null
	now = {}
	_acc = 0.0

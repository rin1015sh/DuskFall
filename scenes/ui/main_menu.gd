extends Control
## 메인 메뉴(2026-12-20 — 옛 title_screen.gd 대신): BG3식 두 화면.
## 처음: 밝은 위 화면(칼레단·해시계탑) + 로고 + '아무 곳이나 누르세요' → 누르면 그림이 아래 닻의 방으로 내려가고 왼쪽에 메뉴.
## 메뉴: 이어하기(가장 최근 저장)·새 게임(난이도 → 캐릭터 생성은 battle_scene)·불러오기·설정·제작진·나가기(웹은 없음).
## 고르면 chosen({"map": id, "difficulty": d} 또는 {"snap": 저장})을 낸다. 맵 골라 들어가기는 설정 > 개발.

signal chosen(result: Dictionary)

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")
const SaveWindow := preload("res://scenes/ui/save_window.gd")
const TitleArt := preload("res://scenes/ui/title_art.gd")
const Panels := preload("res://scenes/ui/menu_panels.gd")
const DifficultyScreen := preload("res://scenes/ui/difficulty_screen.gd")
const START_MAP := "tithe_cells"  # 새 게임 = 초소 지하 감방(튜토리얼, 2026-12-26)
const DESCEND_SEC := 3.4  # 그림 600도트(폭포를 따라 내려감)

var difficulty := "normal"
var state := "intro"  # intro → moving → menu
var art: Control
var logo: TextureRect
var hint: Label
var menu_box: VBoxContainer
var shade: TextureRect  # 메뉴 뒤 왼쪽 어둠(단추 글이 읽히게 — 그림 왼쪽 폐허를 눌러 줌)
var panel_host: Control
var _save_win: Control
var _hint_tw: Tween
var cap: Dictionary = {}  # 캡처 인자(battle_scene args): --title --title_menu --title_pan=<0~1> --title_descend_at=<프레임> --title_panel=<new|options|credits|dev> --shot --frames
var _frames := 0


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	theme = S.theme()
	Sfx.music.fixed = "menu"
	art = TitleArt.new()
	add_child(art)
	shade = TextureRect.new()
	var g := Gradient.new()
	g.set_color(0, Color(0.03, 0.02, 0.03, 0.72))
	g.add_point(0.55, Color(0.03, 0.02, 0.03, 0.35))
	g.set_color(g.get_point_count() - 1, Color(0.03, 0.02, 0.03, 0.0))
	var gt := GradientTexture2D.new()
	gt.gradient = g
	gt.width = 256
	gt.height = 4
	shade.texture = gt
	shade.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	shade.stretch_mode = TextureRect.STRETCH_SCALE
	shade.anchor_bottom = 1.0
	shade.anchor_right = 0.46
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	shade.modulate.a = 0.0
	add_child(shade)
	logo = TextureRect.new()
	logo.texture = load("res://assets/title/logo.png")
	logo.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	logo.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	logo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
	logo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(logo)
	hint = Label.new()
	hint.text = UiText.t("menu_press")
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.add_theme_font_override("font", S.title_font())
	hint.add_theme_font_size_override("font_size", 22)
	hint.add_theme_color_override("font_color", Color(1.0, 0.97, 0.88))
	hint.add_theme_color_override("font_outline_color", Color(0.12, 0.09, 0.06))
	hint.add_theme_constant_override("outline_size", 8)
	hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(hint)
	var band := TextureRect.new()  # 글 뒤 옅은 어둠 띠(밝은 도시 위에서도 읽히게) — 글과 함께 깜박임
	var bg := Gradient.new()
	bg.set_color(0, Color(0.05, 0.03, 0.02, 0.6))
	bg.set_color(1, Color(0.05, 0.03, 0.02, 0.0))
	var bt := GradientTexture2D.new()
	bt.gradient = bg
	bt.fill = GradientTexture2D.FILL_RADIAL
	bt.fill_from = Vector2(0.5, 0.5)
	bt.fill_to = Vector2(1.0, 0.5)
	band.texture = bt
	band.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	band.stretch_mode = TextureRect.STRETCH_SCALE
	band.show_behind_parent = true
	band.mouse_filter = Control.MOUSE_FILTER_IGNORE
	band.anchor_left = 0.3
	band.anchor_right = 0.7
	band.offset_top = -14
	band.anchor_bottom = 1.0
	band.offset_bottom = 14
	hint.add_child(band)
	menu_box = VBoxContainer.new()
	menu_box.add_theme_constant_override("separation", 2)
	menu_box.modulate.a = 0.0
	add_child(menu_box)
	panel_host = Control.new()
	panel_host.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	panel_host.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(panel_host)
	_save_win = SaveWindow.new()
	add_child(_save_win)
	_save_win.load_from.connect(func(slot: String) -> void: _pick_snap(SaveGame.read(slot)))
	_save_win.load_snap.connect(_pick_snap)
	get_viewport().size_changed.connect(_layout)
	_layout()
	_hint_tw = create_tween().set_loops()
	_hint_tw.tween_property(hint, "modulate:a", 0.35, 1.1).set_trans(Tween.TRANS_SINE)
	_hint_tw.tween_property(hint, "modulate:a", 1.0, 1.1).set_trans(Tween.TRANS_SINE)
	if cap.has("title_menu"):
		skip_to_menu.call_deferred()
	elif cap.has("title_pan"):
		art.pan = clampf(float(cap["title_pan"]), 0.0, 1.0)


## 캡처: --title_descend_at 프레임에 누른 것처럼, --frames 프레임에 찍고 끝
func _process(_dt: float) -> void:
	if not cap.has("shot"):
		return
	_frames += 1
	if cap.has("title_descend_at") and _frames == int(cap["title_descend_at"]) and state == "intro":
		_descend()
	if _frames == int(cap.get("frames", "30")):
		get_viewport().get_texture().get_image().save_png(str(cap["shot"]))
		get_tree().quit()


## 캡처·시험: 바로 아래 화면 메뉴로
func skip_to_menu() -> void:
	state = "menu"
	art.pan = 1.0
	hint.visible = false
	_build_menu()
	menu_box.modulate.a = 1.0
	shade.modulate.a = 1.0
	_layout()
	match str(cap.get("title_panel", "")):  # 캡처: --title_panel=new|options|credits|dev
		"new": _open_panel(DifficultyScreen.new().setup(self))
		"options": _open_panel(Panels.options(self))
		"credits": _open_panel(Panels.credits(self))
		"dev": _open_panel(Panels.dev_maps(self))


func _layout() -> void:
	var vs := get_viewport_rect().size
	var lw := clampf(vs.x * 0.24, 260.0, 420.0)
	var lh := lw * 92.0 / 250.0
	if state == "intro" or state == "moving" and logo.modulate.a < 0.99:
		logo.size = Vector2(lw * 0.92, lh * 0.92)  # 나무 끝과 해시계탑 고리 사이 하늘
		logo.position = Vector2(vs.x * 0.49 - logo.size.x / 2.0, vs.y * 0.035)
	else:
		logo.size = Vector2(lw, lh)
		logo.position = Vector2(vs.x * 0.07 - lw * 0.08, vs.y * 0.07)
	hint.size = Vector2(vs.x, 40)
	hint.position = Vector2(0, vs.y * 0.88)
	menu_box.position = Vector2(vs.x * 0.07, logo.position.y + lh + vs.y * 0.05) if state == "menu" else Vector2(vs.x * 0.07, vs.y * 0.42)
	menu_box.size = Vector2(190, 0)


func _gui_input(ev: InputEvent) -> void:
	if state != "intro":
		return
	if (ev is InputEventMouseButton and ev.pressed) or (ev is InputEventScreenTouch and ev.pressed):
		accept_event()
		_descend()


func _unhandled_input(ev: InputEvent) -> void:
	if state == "intro" and ev is InputEventKey and ev.pressed and not ev.echo:
		_descend()
	elif state == "menu" and ev.is_action_pressed("ui_cancel") and panel_host.get_child_count() > 0:
		_close_panel()
		get_viewport().set_input_as_handled()


## 위 화면 → 아래 화면(그림이 내려가며 닻의 방이 올라옴) → 메뉴
func _descend() -> void:
	state = "moving"
	Sfx.play("ui_confirm")
	if _hint_tw:
		_hint_tw.kill()
	var tw := create_tween().set_parallel(true)
	tw.tween_property(hint, "modulate:a", 0.0, 0.3)
	tw.tween_property(logo, "modulate:a", 0.0, 0.5)
	tw.tween_property(art, "pan", 1.0, DESCEND_SEC).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await tw.finished
	state = "menu"
	hint.visible = false
	_build_menu()
	_layout()
	var tw2 := create_tween()
	tw2.tween_property(logo, "modulate:a", 1.0, 0.6)
	tw2.parallel().tween_property(shade, "modulate:a", 1.0, 0.8)
	tw2.parallel().tween_property(menu_box, "modulate:a", 1.0, 0.6).set_delay(0.2)


func _build_menu() -> void:
	for c in menu_box.get_children():
		c.queue_free()
	var latest := SaveGame.latest()
	if latest != "":  # 저장이 없으면 이어하기·불러오기는 아예 보이지 않는다(2026-12-26)
		var cont := _menu_button("menu_continue", func() -> void: _pick_snap(SaveGame.read(latest)))
		cont.tooltip_text = SaveWindow.describe(SaveGame.list_slots()[latest])
		cont.grab_focus.call_deferred()
	_menu_button("menu_new", func() -> void: _open_panel(DifficultyScreen.new().setup(self)))
	if latest != "":
		_menu_button("menu_load", func() -> void: _save_win.open(false))
	_menu_button("menu_options", func() -> void: _open_panel(Panels.options(self)))
	_menu_button("menu_credits", func() -> void: _open_panel(Panels.credits(self)))
	if not OS.has_feature("web"):
		_menu_button("menu_quit", func() -> void: get_tree().quit())


func _menu_button(key: String, cb: Callable) -> Button:
	var b := Button.new()
	b.text = UiText.t(key)
	b.custom_minimum_size = Vector2(190, 42)
	b.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.add_theme_font_override("font", S.title_font())
	b.add_theme_font_size_override("font_size", 19)
	Panels.style_line(b)
	b.pressed.connect(cb)
	menu_box.add_child(b)
	return b


func _open_panel(p: Control) -> void:
	_close_panel()
	panel_host.add_child(p)
	p.modulate.a = 0.0
	create_tween().tween_property(p, "modulate:a", 1.0, 0.2)


func _close_panel() -> void:
	for c in panel_host.get_children():
		c.queue_free()


## 패널이 부른다: 새 게임 시작
## (개발용 맵 고르기만 map_id를 준다. 새 게임은 늘 감방 튜토리얼부터 — 2026-12-26 사용자 결정)
func start_new(map_id: String = START_MAP) -> void:
	chosen.emit({"map": map_id, "difficulty": difficulty, "new_game": true, "tutorial": map_id == START_MAP})


## 언어를 바꾼 뒤 글자 다시
func refresh_texts() -> void:
	hint.text = UiText.t("menu_press")
	if state == "menu":
		_build_menu()


func _pick_snap(snap: Dictionary) -> void:
	if snap.is_empty():
		_save_win.message(UiText.t("save_bad_file"))
		return
	chosen.emit({"snap": snap})

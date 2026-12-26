extends RefCounted
## 메인 메뉴 오른쪽 패널(2026-12-20): 새 게임(난이도)·설정(언어·소리·화면·개발 맵)·제작진. main_menu.gd가 부른다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Settings := preload("res://scenes/ui/game_settings.gd")
const DIFFS := ["story", "normal", "hard"]


static func style_button(b: Button) -> void:
	b.add_theme_stylebox_override("normal", _plate(false))
	b.add_theme_stylebox_override("hover", _plate(true))
	b.add_theme_stylebox_override("focus", _plate(true))
	b.add_theme_stylebox_override("pressed", S.pill_pressed())
	b.add_theme_stylebox_override("disabled", S.pill_disabled())
	b.add_theme_color_override("font_color", S.TEXT)
	b.add_theme_color_override("font_hover_color", Color(1.0, 0.9, 0.62))
	b.add_theme_color_override("font_focus_color", Color(1.0, 0.9, 0.62))
	b.add_theme_color_override("font_pressed_color", S.GOLD)
	b.add_theme_color_override("font_disabled_color", Color(S.TEXT_DIM, 0.45))


static func _plate(active: bool) -> StyleBox:
	var sb := S.pill(active)
	sb.bg_color = Color(sb.bg_color, 0.86 if active else 0.72)
	return sb


## 오른쪽 큰 패널 틀(제목 + 내용 상자 + 아래 '뒤로')
static func _frame(menu: Control, title_key: String) -> Array:
	var root := PanelContainer.new()
	root.add_theme_stylebox_override("panel", S.panel())
	root.anchor_left = 0.42
	root.anchor_right = 0.93
	root.anchor_top = 0.12
	root.anchor_bottom = 0.88
	var pad := MarginContainer.new()  # 장식 틀 모서리와 겹치지 않게
	for side: String in ["left", "right", "top", "bottom"]:
		pad.add_theme_constant_override("margin_" + side, 22)
	root.add_child(pad)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 12)
	pad.add_child(box)
	box.add_child(S.title(UiText.t(title_key), 26))
	var body := VBoxContainer.new()
	body.add_theme_constant_override("separation", 10)
	body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	box.add_child(body)
	var back := Button.new()
	back.text = UiText.t("menu_back")
	back.custom_minimum_size = Vector2(160, 42)
	back.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	style_button(back)
	back.set_meta("sfx", "ui_back")
	back.pressed.connect(func() -> void: menu._close_panel())
	box.add_child(back)
	return [root, body, box]


static func _label(text: String, size: int = 16, col: Color = S.TEXT) -> Label:
	var l := Label.new()
	l.text = text
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", col)
	return l


# ── 새 게임: 난이도 → 시작 ─────────────────────────
static func new_game(menu: Control) -> Control:
	var fr := _frame(menu, "menu_new")
	var body: VBoxContainer = fr[1]
	body.add_child(_label(UiText.t("diff_pick"), 17, S.GOLD_SOFT))
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	body.add_child(row)
	var desc := _label("", 16)
	desc.custom_minimum_size = Vector2(0, 96)
	var btns: Array = []
	for d: String in DIFFS:
		var b := Button.new()
		b.text = UiText.t("diff_" + d)
		b.toggle_mode = true
		b.custom_minimum_size = Vector2(170, 52)
		b.add_theme_font_override("font", S.title_font())
		b.add_theme_font_size_override("font_size", 20)
		style_button(b)
		b.add_theme_stylebox_override("pressed", S.pill(true))
		b.button_pressed = menu.difficulty == d
		b.pressed.connect(func() -> void:
			menu.difficulty = d
			desc.text = UiText.t("diff_" + d + "_desc")
			for o: Button in btns:
				o.button_pressed = o == b)
		row.add_child(b)
		btns.append(b)
	desc.text = UiText.t("diff_" + str(menu.difficulty) + "_desc")
	body.add_child(desc)
	body.add_child(_label(UiText.t("new_game_flow"), 14, S.TEXT_DIM))
	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	body.add_child(spacer)
	var go := Button.new()
	go.text = UiText.t("menu_begin")
	go.custom_minimum_size = Vector2(260, 54)
	go.add_theme_font_override("font", S.title_font())
	go.add_theme_font_size_override("font_size", 22)
	style_button(go)
	go.add_theme_stylebox_override("normal", S.pill(true))
	go.set_meta("sfx", "ui_confirm")
	go.pressed.connect(func() -> void: menu.start_new())
	var foot := HBoxContainer.new()
	foot.alignment = BoxContainer.ALIGNMENT_END
	foot.add_theme_constant_override("separation", 10)
	var skip := Button.new()
	skip.text = UiText.t("menu_skip_tutorial")
	skip.custom_minimum_size = Vector2(200, 54)
	style_button(skip)
	skip.pressed.connect(func() -> void: menu.start_new(menu.SKIP_MAP))
	foot.add_child(skip)
	foot.add_child(go)
	body.add_child(foot)
	return fr[0]


# ── 설정: 언어·소리·화면·개발 ───────────────────────
static func options(menu: Control) -> Control:
	Settings.load_settings()
	var fr := _frame(menu, "menu_options")
	var body: VBoxContainer = fr[1]
	body.add_child(_label(UiText.t("opt_lang"), 17, S.GOLD_SOFT))
	var lrow := HBoxContainer.new()
	lrow.add_theme_constant_override("separation", 8)
	body.add_child(lrow)
	for pair: Array in [["ko", "한국어"], ["en", "English"]]:
		var b := Button.new()
		b.text = pair[1]
		b.toggle_mode = true
		b.button_pressed = UiText.lang == pair[0]
		b.custom_minimum_size = Vector2(140, 42)
		style_button(b)
		b.add_theme_stylebox_override("pressed", S.pill(true))
		var code: String = pair[0]
		b.pressed.connect(func() -> void:
			Settings.lang = code
			Settings.apply()
			Settings.save_settings()
			menu.refresh_texts()
			menu._open_panel(options(menu)))
		lrow.add_child(b)
	var grid := GridContainer.new()  # 막대 다섯 — 두 줄로(작은 화면에서도 한눈에)
	grid.columns = 2
	grid.add_theme_constant_override("h_separation", 36)
	body.add_child(grid)
	for row: Array in [
			["opt_volume", Settings.volume, func(v: float) -> void: Settings.volume = v, 5],
			["opt_music", Settings.music, func(v: float) -> void: Settings.music = v, 5],
			["opt_text_speed", Settings.text_speed, func(v: float) -> void: Settings.text_speed = v, 25],
			["opt_voice", Settings.voice, func(v: float) -> void: Settings.voice = v, 5],
			["opt_shake", Settings.shake, func(v: float) -> void: Settings.shake = v, 50]]:
		var cell := VBoxContainer.new()
		cell.add_child(_label(UiText.t(row[0]), 16, S.GOLD_SOFT))
		cell.add_child(_slider(row[1], row[2], row[3]))
		grid.add_child(cell)
	if not OS.has_feature("web"):
		var fs := Button.new()  # 켜짐/꺼짐 단추(테마의 체크 상자는 표시가 안 보여 단추로)
		fs.toggle_mode = true
		fs.button_pressed = Settings.fullscreen
		fs.text = "%s: %s" % [UiText.t("opt_fullscreen"), UiText.t("opt_on" if Settings.fullscreen else "opt_off")]
		fs.custom_minimum_size = Vector2(220, 40)
		fs.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
		style_button(fs)
		fs.add_theme_stylebox_override("pressed", S.pill(true))
		fs.toggled.connect(func(on: bool) -> void:
			Settings.fullscreen = on
			fs.text = "%s: %s" % [UiText.t("opt_fullscreen"), UiText.t("opt_on" if on else "opt_off")]
			Settings.apply()
			Settings.save_settings())
		body.add_child(fs)
	body.add_child(HSeparator.new())
	body.add_child(_label(UiText.t("opt_dev"), 15, S.TEXT_DIM))
	var dev := Button.new()
	dev.text = UiText.t("opt_dev_maps")
	dev.custom_minimum_size = Vector2(260, 40)
	dev.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	style_button(dev)
	dev.pressed.connect(func() -> void: menu._open_panel(dev_maps(menu)))
	body.add_child(dev)
	return fr[0]


## 0~100 미끄럼 막대: 움직이는 동안 바로 적용, 놓으면 남긴다
static func _slider(now: float, put: Callable, step: int = 5) -> HSlider:
	var h := HSlider.new()
	h.min_value = 0
	h.max_value = 100
	h.step = step
	h.value = now * 100.0
	h.custom_minimum_size = Vector2(250, 28)
	h.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	h.value_changed.connect(func(v: float) -> void:
		put.call(v / 100.0)
		Settings.apply())
	h.drag_ended.connect(func(_c: bool) -> void:
		Settings.save_settings()
		Sfx.play("ui_click"))
	return h


# ── 개발: 맵 골라 바로 들어가기(옛 시작 화면) ─────────────
static func dev_maps(menu: Control) -> Control:
	var fr := _frame(menu, "opt_dev_maps")
	var body: VBoxContainer = fr[1]
	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	body.add_child(scroll)
	var list := VBoxContainer.new()
	list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(list)
	var ids: Array = RulesDB.ids("map")
	ids.sort()
	for id: String in ids:
		var e: Dictionary = RulesDB.get_entry("map", id)
		if e.get("camp", false):
			continue
		var nm: Variant = e.get("name", {})
		var b := Button.new()
		b.text = "%s  (%s)" % [nm.get(UiText.lang, id) if nm is Dictionary else id, id]
		b.custom_minimum_size = Vector2(0, 40)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		style_button(b)
		b.pressed.connect(func() -> void: menu.start_new(id))
		list.add_child(b)
	return fr[0]


# ── 제작진 ────────────────────────────────────────
static func credits(menu: Control) -> Control:
	var fr := _frame(menu, "menu_credits")
	var body: VBoxContainer = fr[1]
	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	body.add_child(scroll)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 14)
	scroll.add_child(col)
	var attribution := _srd_attribution()
	for sec: Array in [["credits_game", UiText.t("credits_game_body")], ["credits_rules", attribution],
			["credits_fonts", "Song Myung · Noto Sans KR — SIL Open Font License 1.1"], ["credits_engine", "Godot Engine 4 — MIT License"],
			["credits_art", UiText.t("credits_art_body")]]:
		col.add_child(_label(UiText.t(sec[0]), 17, S.GOLD_SOFT))
		var l := _label(sec[1], 15)
		l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		col.add_child(l)
	return fr[0]


## SRD 저작자 표시 문장(spells.json attribution 그대로 — CLAUDE.md 라이선스)
static func _srd_attribution() -> String:
	var f := FileAccess.open("res://data/content/spells.json", FileAccess.READ)
	if f == null:
		return ""
	var d: Variant = JSON.parse_string(f.get_as_text())
	return str(d.get("attribution", "")) if d is Dictionary else ""

extends PanelContainer
## 연금술 창(2026-12-25, 규칙은 scripts/rules/alchemy.gd). 소지품 창의 [재료 섞기]로 연다. 왼쪽에서 만들 것을 고르고 오른쪽에서 재료를 보고 만든다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Alchemy := preload("res://scripts/rules/alchemy.gd")

var sheet: Control
var picked := ""
var made := 0  # 방금 나온 개수(둘이면 한마디)


static func ready_for(world: Dictionary) -> bool:
	return world.has("grid") and not (world.get("turns") != null and world["turns"].in_combat) and not Alchemy.known(world).is_empty()


static func opener(sh: Control) -> Button:
	var b := Button.new()
	b.text = UiText.t("craft_open")
	b.focus_mode = Control.FOCUS_NONE
	b.pressed.connect(func() -> void: open(sh))
	return b


static func open(sh: Control) -> void:
	var w: PanelContainer = load("res://scenes/ui/craft_window.gd").new()
	w.sheet = sh
	w.top_level = true  # 소지품 창의 칸 맞춤을 받지 않는다
	sh.add_child(w)
	w._build()


func _ready() -> void:
	z_index = 5
	mouse_filter = Control.MOUSE_FILTER_STOP
	add_theme_stylebox_override("panel", S.panel(14, S.BRONZE, S.BG_DEEP, 2))
	custom_minimum_size = Vector2(620, 420)


func _unhandled_key_input(ev: InputEvent) -> void:
	if ev.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_close()


func _close() -> void:
	sheet.show_for(sheet.world, sheet.creature)
	queue_free()


func _build() -> void:
	for ch in get_children():
		ch.queue_free()
	var world: Dictionary = sheet.world
	var list := Alchemy.known(world)
	if not list.any(func(r: Dictionary) -> bool: return r["id"] == picked):
		picked = str(list[0]["id"]) if not list.is_empty() else ""
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	add_child(v)
	var head := HBoxContainer.new()
	var t := S.title(UiText.t("craft_title"), 18)
	t.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(t)
	var x := Button.new()
	x.text = "×"
	x.custom_minimum_size = Vector2(44, 40)
	x.pressed.connect(_close)
	head.add_child(x)
	v.add_child(head)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 14)
	row.size_flags_vertical = Control.SIZE_EXPAND_FILL
	v.add_child(row)
	var sc := ScrollContainer.new()
	sc.custom_minimum_size = Vector2(290, 320)
	sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	row.add_child(sc)
	var names := VBoxContainer.new()
	names.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sc.add_child(names)
	for r: Dictionary in list:
		names.add_child(_pick_row(r))
	row.add_child(_detail(world, list))
	_center.call_deferred()


func _center() -> void:
	reset_size()
	position = ((get_viewport_rect().size - size) / 2.0).round()


func _pick_row(r: Dictionary) -> Button:
	var b := Button.new()
	b.custom_minimum_size = Vector2(0, 44)
	b.icon = S.item_icon(r["id"])
	b.expand_icon = true
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.text = _name(r["id"]) + ("  ×%d" % int(r["can"]) if int(r["can"]) > 0 else "")
	b.toggle_mode = true
	b.button_pressed = r["id"] == picked
	b.modulate = Color.WHITE if int(r["can"]) > 0 else Color(1, 1, 1, 0.5)
	b.pressed.connect(func() -> void:
		picked = r["id"]
		_build())
	return b


func _detail(world: Dictionary, list: Array) -> Control:
	var v := VBoxContainer.new()
	v.custom_minimum_size = Vector2(290, 0)
	v.add_theme_constant_override("separation", 8)
	for r: Dictionary in list:
		if r["id"] != picked:
			continue
		var it := RulesDB.get_entry("item", picked)
		v.add_child(_line(_name(picked), S.GOLD, 18))
		if it.has("desc"):
			v.add_child(_line(UiText.name_of(it["desc"]), S.TEXT_DIM, 13))
		for m: String in r["needs"]:
			var line := HBoxContainer.new()
			var ic := TextureRect.new()
			ic.texture = S.item_icon(m)
			ic.custom_minimum_size = Vector2(36, 36)
			ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			line.add_child(ic)
			var n := Alchemy.have(world, m)
			var enough: bool = n >= int(r["needs"][m])
			var l := _line("%s  %d / %d" % [_name(m), n, int(r["needs"][m])], S.TEXT if enough else Color(0.9, 0.42, 0.34), 15)
			l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			l.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			line.add_child(l)
			v.add_child(line)
		var go := Button.new()
		go.custom_minimum_size = Vector2(0, 44)
		go.text = UiText.t("craft_do") if int(r["can"]) > 0 else UiText.t("craft_lack")
		go.disabled = int(r["can"]) <= 0
		go.pressed.connect(_make)
		v.add_child(go)
	var gap := Control.new()
	gap.size_flags_vertical = Control.SIZE_EXPAND_FILL
	v.add_child(gap)
	if made > 1:
		v.add_child(_line(UiText.t("craft_double"), S.GOLD, 14))
	v.add_child(_line(UiText.t("craft_hint"), S.TEXT_DIM, 12))
	return v


func _make() -> void:
	var r := Alchemy.make(sheet.world, picked, sheet.creature)
	Sfx.play("drink" if r["ok"] else "ui_denied")
	made = int(r.get("count", 0))
	_build()


func _name(id: String) -> String:
	return UiText.name_of(preload("res://scripts/rules/shop.gd").entry(id).get("name", {"ko": id, "en": id}))


func _line(s: String, col: Color, fs: int) -> Label:
	var l := Label.new()
	l.text = s
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.add_theme_font_size_override("font_size", fs)
	l.add_theme_color_override("font_color", col)
	return l

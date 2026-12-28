extends Control
## 판정 창의 점수 카드 한 장: 위에 값(+3, +1d4, 유리), 가운데 그림, 아래 이름. 테는 위쪽만 뚜렷하고 아래로 사라진다.
## offer = 굴리기 전에 받을 수 있는 도움(누르면 고른다), mine = 고른 도움(누르면 물린다).

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const ActionIcons := preload("res://scenes/ui/action_icons.gd")
const StatusIcons := preload("res://scenes/ui/status_icons.gd")

signal pressed

const SIZE := Vector2(104, 126)
const GOOD := Color(0.45, 0.86, 0.5)
const ABILITY := {"str": "muscle", "dex": "feather", "con": "heart", "int": "book", "wis": "eye", "cha": "masks"}

var row: Dictionary = {}
var offer := false
var mine := false
var value: Label
var title: Label
var icon: Control
var _lit := 0.0


func _init() -> void:
	custom_minimum_size = SIZE
	mouse_filter = Control.MOUSE_FILTER_PASS


func fill(r: Dictionary, name_text: String, is_offer: bool, is_mine: bool) -> void:
	for n in get_children():
		n.queue_free()
	row = r
	offer = is_offer
	mine = is_mine
	mouse_filter = Control.MOUSE_FILTER_STOP if offer or mine else Control.MOUSE_FILTER_IGNORE
	value = _text(20, 8, _value_color())
	value.add_theme_font_override("font", S.title_font())
	icon = _icon()
	icon.position = Vector2((SIZE.x - 42) / 2.0, 37)
	icon.size = Vector2(42, 42)
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(icon)
	title = _text(13, 82, S.TEXT if not r.has("adv") else _value_color())
	title.text = name_text
	title.size = Vector2(SIZE.x - 8, 38)
	title.position.x = 4
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title.max_lines_visible = 2
	title.add_theme_constant_override("line_spacing", -3)
	var note := ""
	if r.get("late", false):
		note = UiText.t("roll_late")
	elif offer or mine:
		note = UiText.t("roll_breaks") if r["breaks"] else r["caster"].label()
		if int(r["level"]) > 0:
			tooltip_text = UiText.t("roll_slot") % int(r["level"])
			note = tooltip_text if not r["breaks"] else note
	if note != "":
		title.text += "\n" + note
	reset()


func reset() -> void:
	_lit = 0.0
	value.text = _value()
	queue_redraw()


func _value() -> String:
	if row.has("adv"):
		return UiText.t("roll_adv" if int(row["adv"]) > 0 else "roll_dis")
	return "%+d" % int(row["add"]) if row.has("add") else "+" + str(row["dice"])


func _value_color() -> Color:
	if row.has("adv"):
		return GOOD if int(row["adv"]) > 0 else S.WARN
	return S.WARN if int(row.get("add", 0)) < 0 else S.TEXT.lightened(0.25)


## 합계에 더해지는 순간: 빛나고, 주사위 식은 나온 값으로 바뀐다
func light(v: int, now := false) -> void:
	value.text = "%+d" % v
	if now or not is_inside_tree():
		_lit = 0.55
		queue_redraw()
		return
	var tw := create_tween()
	tw.tween_method(func(k: float) -> void:
		_lit = k
		queue_redraw(), 1.4, 0.55, 0.45)


func _text(px: int, y: float, col: Color) -> Label:
	var l := Label.new()
	l.position = Vector2(0, y)
	l.size = Vector2(SIZE.x, 0)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_font_size_override("font_size", px)
	l.add_theme_color_override("font_color", col)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(l)
	return l


func _icon() -> Control:
	var tex: Texture2D = null
	match row["kind"]:
		"cond":
			tex = StatusIcons.texture(row["id"])
		"item":
			tex = S.item_icon(row["id"])
	if tex != null:
		var t := TextureRect.new()
		t.texture = tex
		t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		t.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		return t
	if row["kind"] == "help":
		var m := Pair.new()
		m.good = int(row["adv"]) > 0
		return m
	var a: Control = ActionIcons.new()
	match row["kind"]:
		"ability":
			a.kind = "glyph:%s:#d9b070" % ABILITY.get(row["id"], "star")
		"proficiency":
			a.kind = "glyph:star5:#a9b4dc"
		"expertise":
			a.kind = "glyph:crown:#f0c060"
		"spell":
			a.kind = "spell:" + str(row["id"])
		_:
			a.kind = "feature:" + str(row["id"])
	return a


func _gui_input(e: InputEvent) -> void:
	if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT and (offer or mine):
		accept_event()
		Sfx.play("ui_click")
		pressed.emit()


func _draw() -> void:
	var w := SIZE.x
	var h := SIZE.y
	var base := Color(0.15, 0.10, 0.20, 0.94) if not offer else Color(0.09, 0.07, 0.10, 0.8)
	base = base.lerp(Color(0.50, 0.36, 0.18, 0.96), clampf(_lit * 0.55, 0.0, 0.8))
	var line := S.BRONZE if offer else S.GOLD
	if row.has("adv"):
		line = _value_color()
	line = line.lerp(Color(1.0, 0.92, 0.7), clampf(_lit, 0.0, 1.0) * 0.6)
	var top := PackedVector2Array([Vector2(1, 16), Vector2(5, 9), Vector2(12, 6), Vector2(w / 2.0 - 9, 6), Vector2(w / 2.0, 1), Vector2(w / 2.0 + 9, 6),
		Vector2(w - 12, 6), Vector2(w - 5, 9), Vector2(w - 1, 16)])
	var pts := top.duplicate()
	pts.append(Vector2(w - 1, h))
	pts.append(Vector2(1, h))
	var cols := PackedColorArray()
	for p in pts:
		cols.append(Color(base, base.a * (1.0 if p.y < h else 0.25)))
	draw_polygon(pts, cols)
	draw_polyline(top, Color(0.03, 0.02, 0.03, 0.9), 5.0, true)
	draw_polyline(top, line, 2.0, true)
	for x: float in [1.0, w - 1.0]:
		draw_polyline_colors(PackedVector2Array([Vector2(x, 16), Vector2(x, h * 0.72), Vector2(x, h)]), PackedColorArray([line, Color(line, 0.55), Color(line, 0.0)]), 2.0, true)
	if offer or mine:  # 더하기·빼기 표시
		var c := Vector2(w - 14, 20)
		draw_circle(c, 8.0, Color(0.04, 0.03, 0.04))
		draw_arc(c, 8.0, 0, TAU, 24, line, 1.5, true)
		draw_line(c - Vector2(4, 0), c + Vector2(4, 0), line, 2.0)
		if offer:
			draw_line(c - Vector2(0, 4), c + Vector2(0, 4), line, 2.0)


## 유리·불리 그림: 겹쳐 놓은 20면체 둘 — 고르는 쪽이 밝고 화살표가 있다
class Pair extends Control:
	var good := true

	func _draw() -> void:
		var col := GOOD if good else S.WARN
		_die(Vector2(13, 25), 11.0, Color(0.42, 0.40, 0.44))
		_die(Vector2(27, 19), 14.0, col.darkened(0.25))
		var s := -1.0 if good else 1.0
		draw_colored_polygon(PackedVector2Array([Vector2(27, 19 + 6 * s), Vector2(33, 19 - 4 * s), Vector2(21, 19 - 4 * s)]), Color(1, 1, 0.95))

	func _die(c: Vector2, r: float, col: Color) -> void:
		var p := PackedVector2Array()
		for i in 6:
			p.append(c + Vector2.from_angle(PI / 6.0 + i * PI / 3.0) * r)
		draw_colored_polygon(p, col)
		p.append(p[0])
		draw_polyline(p, Color(0.05, 0.03, 0.05), 3.0, true)
		draw_polyline(p, col.lightened(0.45), 1.2, true)

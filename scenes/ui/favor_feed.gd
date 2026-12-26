extends VBoxContainer
## 동료의 마음이 움직였다(favor.gd — EventBus.on_regard): 왼쪽 위, 파티 초상 옆에 작은 얼굴 + 이름 + 화살표(▲ 좋게 · ▼ 언짢게).
##   화살표 수 = 크기(말 한마디 1 · 뚜렷한 일 2 · 큰일 3). 숫자는 보이지 않는다(2026-12-26 사용자 결정). 2초 머물고 사라진다.
##   대화창보다 위에 그려서 말을 고른 바로 그 순간에 보인다. 같은 사람은 한 줄로 합친다.
## bar(점수) = 동료 창·일지에 쓰는 막대(가운데가 0, 오른쪽 금색 · 왼쪽 붉은색)와 단계 이름.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Favor := preload("res://scripts/rules/favor.gd")
const STAY := 2.0
const UP := Color(0.62, 0.8, 0.46)
const DOWN := Color(0.88, 0.47, 0.36)

var _rows := {}  # 이름 → {row, arrows, sum, tween}


func _init() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_theme_constant_override("separation", 4)


static func arrows(change: int) -> String:
	var n := 3 if absi(change) >= Favor.GREAT else 2 if absi(change) >= Favor.DEED else 1
	return ("▲" if change > 0 else "▼").repeat(n)


func show_change(c: Object, change: int) -> void:
	var id := str(c.name)
	var r: Dictionary = _rows.get(id, {})
	if r.is_empty() or not is_instance_valid(r["row"]):
		r = _make(c)
		_rows[id] = r
	r["sum"] = int(r["sum"]) + change
	var l: Label = r["arrows"]
	l.text = arrows(r["sum"]) if int(r["sum"]) != 0 else "—"
	l.add_theme_color_override("font_color", UP if int(r["sum"]) > 0 else DOWN if int(r["sum"]) < 0 else S.TEXT_DIM)
	var row: Control = r["row"]
	if r["tween"] != null:
		r["tween"].kill()
	var tw := row.create_tween()
	r["tween"] = tw
	tw.tween_property(row, "modulate:a", 1.0, 0.15)
	tw.tween_interval(STAY)
	tw.tween_property(row, "modulate:a", 0.0, 0.35)
	tw.tween_callback(func() -> void:
		_rows.erase(id)
		row.queue_free())


func _make(c: Object) -> Dictionary:
	var row := PanelContainer.new()
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	var st := StyleBoxFlat.new()
	st.bg_color = Color(S.BG, 0.88)
	st.border_color = Color(S.BRONZE, 0.7)
	st.set_border_width_all(1)
	st.set_corner_radius_all(6)
	st.content_margin_left = 4
	st.content_margin_right = 10
	st.content_margin_top = 3
	st.content_margin_bottom = 3
	row.add_theme_stylebox_override("panel", st)
	var h := HBoxContainer.new()
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	h.add_theme_constant_override("separation", 7)
	row.add_child(h)
	var face := TextureRect.new()
	face.texture = S.face_tex(c)
	S.crisp(face)
	face.custom_minimum_size = Vector2(28, 30)
	face.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	face.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	face.mouse_filter = Control.MOUSE_FILTER_IGNORE
	h.add_child(face)
	var nm := Label.new()
	nm.text = str(c.label()).get_slice(" ", 0)  # 성은 떼고 이름만
	nm.add_theme_font_size_override("font_size", 15)
	nm.add_theme_color_override("font_color", S.TEXT)
	h.add_child(nm)
	var l := Label.new()
	l.add_theme_font_size_override("font_size", 13)
	h.add_child(l)
	row.modulate.a = 0.0
	add_child(row)
	return {"row": row, "arrows": l, "sum": 0, "tween": null}


## 호감도 막대 한 줄: 막대 + 단계 이름
static func bar(v: int, width: float = 150.0, love: bool = false) -> Control:
	var h := HBoxContainer.new()
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	h.add_theme_constant_override("separation", 10)
	var b := Control.new()
	b.custom_minimum_size = Vector2(width, 8)
	b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	b.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.draw.connect(func() -> void:
		var w := b.size.x
		b.draw_rect(Rect2(0, 0, w, 8), Color(0, 0, 0, 0.45))
		var mid := roundf(w / 2.0)
		var len := roundf((mid - 1.0) * absi(v) / float(Favor.LIMIT))
		if v != 0:
			b.draw_rect(Rect2(mid if v > 0 else mid - len, 1, len, 6), S.GOLD if v > 0 else DOWN)
		b.draw_rect(Rect2(mid - 1, -2, 2, 12), S.GOLD_SOFT)
		b.draw_rect(Rect2(0, 0, w, 8), Color(S.BRONZE, 0.8), false, 1.0))
	h.add_child(b)
	var l := Label.new()
	l.text = UiText.name_of(Favor.tier(v)) + (" · " + UiText.t("in_love") if love else "")
	l.add_theme_font_size_override("font_size", 13)
	l.add_theme_color_override("font_color", S.GOLD_SOFT if v > 20 else DOWN if v <= -20 else S.TEXT_DIM)
	h.add_child(l)
	return h

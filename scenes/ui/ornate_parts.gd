extends RefCounted
## 장식 부품(2026-12-08 — BG3 캐릭터 창 분석): 덩굴 달린 제목, 위 가운데 메달 탭과 덩굴 날개, 능력치 육각 배지.
## 선·덩굴은 ornate_box의 금선 함수(gold·vine·knot·spiral)를 같이 쓴다 — 창 틀과 같은 손.

const S := preload("res://scenes/ui/ui_style.gd")
const Ornate := preload("res://scenes/ui/ornate_box.gd")


## 가운데 글 + 양옆 덩굴(BG3 '〰 Conditions 〰').
class SectionTitle extends Control:
	var text := ""
	var font_size := 16
	var color := S.GOLD
	var vine_len := 46.0

	func _init(t: String = "", fs: int = 16) -> void:
		text = t
		font_size = fs
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		size_flags_horizontal = Control.SIZE_EXPAND_FILL

	func _get_minimum_size() -> Vector2:
		var w := S.title_font().get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
		return Vector2(w + 24, font_size + 12)

	func _draw() -> void:
		var f := S.title_font()
		var tw := f.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
		var cx := size.x * 0.5
		var cy := size.y * 0.5
		draw_string(f, Vector2(cx - tw * 0.5, cy + font_size * 0.36), text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, color)
		var room := (size.x - tw) * 0.5 - 14.0
		var L := minf(vine_len, room)
		if L < 16:
			return
		var col := Color(S.GOLD_SOFT, 0.85)
		Ornate.batch_begin()  # 덩굴 선들을 그리기 호출 한 번에(렉 줄이기 5차)
		Ornate.vine(get_canvas_item(), Vector2(cx - tw * 0.5 - 10, cy), -1.0, L, col, 1.1, 3.4)
		Ornate.vine(get_canvas_item(), Vector2(cx + tw * 0.5 + 10, cy), 1.0, L, col, 1.1, 3.4)
		Ornate.batch_flush(get_canvas_item())


## 둥근 메달 탭(BG3 위 가운데 세 메달): 어두운 원판 + 금 고리 두 겹 + 그림(menu_dock Glyph). 켜진 것은 밝은 고리·따뜻한 안쪽 빛.
class MedalTab extends Button:
	var glyph := "bag"

	func _init(g: String = "bag", tip: String = "", d: int = 50) -> void:
		glyph = g
		tooltip_text = tip
		custom_minimum_size = Vector2(d, d)
		focus_mode = Control.FOCUS_NONE
		toggle_mode = true
		for st: String in ["normal", "hover", "pressed", "hover_pressed", "disabled", "focus"]:
			add_theme_stylebox_override(st, StyleBoxEmpty.new())
		var gl: Control = load("res://scenes/ui/menu_dock.gd").Glyph.new()
		gl.kind = g
		gl.set_anchors_preset(Control.PRESET_FULL_RECT)
		gl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(gl)
		toggled.connect(func(_on: bool) -> void:
			queue_redraw()
			gl.queue_redraw())
		mouse_entered.connect(queue_redraw)
		mouse_exited.connect(queue_redraw)

	func _draw() -> void:
		var c := size * 0.5
		var r := minf(size.x, size.y) * 0.5 - 2.0
		var on := button_pressed
		var hot := is_hovered()
		draw_circle(c + Vector2(0, 2), r + 2, Color(0, 0, 0, 0.6))
		# 원판: 가운데가 조금 따뜻하고 바깥이 어둡다(밝히는 흰 빛 없음)
		var inner := Color(0.16, 0.11, 0.07) if on else Color(0.07, 0.055, 0.045)
		for i in 6:
			var k := 1.0 - float(i) / 6.0
			draw_circle(c, r * k, inner.lerp(Color(0.03, 0.025, 0.02), k * 0.8))
		var ring := S.GOLD if on else (S.GOLD_SOFT if hot else S.BRONZE)
		draw_arc(c, r, 0, TAU, 48, Color(0, 0, 0, 0.9), 3.5, true)
		draw_arc(c, r, 0, TAU, 48, ring, 1.6, true)
		draw_arc(c, r - 4, 0, TAU, 48, Color(ring, 0.45), 1.0, true)
		for a: float in [0.0, PI * 0.5, PI, PI * 1.5]:  # 고리 위 네 점
			var p := c + Vector2(cos(a - PI / 2), sin(a - PI / 2)) * r
			draw_circle(p, 2.2, Color(0, 0, 0, 0.9))
			draw_circle(p, 1.4, ring)


## 메달 탭 줄 뒤 덩굴 날개(BG3 위 가운데 장식): 가운데서 양쪽으로 뻗는 금 덩굴 두 줄기.
class HeaderWings extends Control:
	var reach := 120.0

	func _init() -> void:
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _draw() -> void:
		var ci := get_canvas_item()
		var c := size * 0.5
		var col := Color(S.GOLD_SOFT, 0.95)
		# 메달 뒤 받침: 가운데가 솟고 양끝이 창 윗변으로 내려앉는 어두운 띠 + 금 테
		var pts := PackedVector2Array()
		var half := size.x * 0.5 - 10.0
		var n := 24
		for i in n + 1:
			var t := float(i) / n
			var x := lerpf(-half, half, t)
			var lift := pow(cos(t * PI - PI * 0.5), 2.0)  # 0(끝) → 1(가운데)
			pts.append(Vector2(c.x + x, c.y - 2.0 - lift * 12.0))
		var top := pts.duplicate()
		for i in range(n, -1, -1):
			var t2 := float(i) / n
			pts.append(Vector2(c.x + lerpf(-half, half, t2), c.y + 3.0 + pow(cos(t2 * PI - PI * 0.5), 2.0) * 8.0))
		draw_colored_polygon(pts, Color(0.05, 0.04, 0.032, 0.97))
		Ornate.batch_begin()  # 금선·덩굴을 그리기 호출 한 번에(렉 줄이기 5차)
		Ornate.gold(ci, top, col, 1.3)
		var bot := pts.slice(n + 1)
		Ornate.gold(ci, bot, Color(col, 0.6), 1.0)
		# 받침 위로 말려 오르는 덩굴(양쪽)
		for d: float in [-1.0, 1.0]:
			var x0 := c.x + d * 92.0
			Ornate.vine(ci, Vector2(x0, c.y - 15), d, reach * 0.9, col, 1.4, 5.5)
			Ornate.knot(ci, Vector2(c.x + d * (half - 4.0), c.y), Color(col, 0.9), 3.2)
		Ornate.batch_flush(ci)


## 능력치 줄(BG3 배치): abil → [이름, 값, 내성 숙련, 주문 능력, 값 색].
static func ability_row(rows: Array) -> HBoxContainer:
	var h := HBoxContainer.new()
	h.alignment = BoxContainer.ALIGNMENT_CENTER
	h.add_theme_constant_override("separation", 2)
	for r: Array in rows:
		var b := AbilityBadge.new()
		b.label = r[0]
		b.value = r[1]
		b.proficient = r[2]
		b.star = r[3]
		b.value_color = r[4]
		h.add_child(b)
	return h


## 능력치 하나(BG3: 이름 위, 숫자 아래 — 내성 숙련이면 육각 판, 주문 능력이면 위에 별).
class AbilityBadge extends Control:
	var label := ""
	var value := 10
	var proficient := false
	var star := false
	var value_color := S.TEXT

	func _init() -> void:
		custom_minimum_size = Vector2(36, 58)
		mouse_filter = Control.MOUSE_FILTER_PASS

	func _draw() -> void:
		var w := size.x
		var f := ThemeDB.fallback_font
		var tf := S.title_font()
		if star:
			_star(Vector2(w * 0.5, 5), 4.5)
		draw_string(f, Vector2(0, 22), label, HORIZONTAL_ALIGNMENT_CENTER, w, 12, S.TEXT_DIM if not proficient else S.GOLD_SOFT)
		var cy := 42.0
		if proficient:
			var pts := PackedVector2Array()
			for i in 6:
				var a := PI / 6 + TAU * i / 6.0
				pts.append(Vector2(w * 0.5, cy) + Vector2(cos(a), sin(a)) * 16.0)
			draw_colored_polygon(pts, Color(0.12, 0.09, 0.07))
			pts.append(pts[0])
			draw_polyline(pts, Color(0, 0, 0, 0.8), 3.0, true)
			draw_polyline(pts, S.BRONZE, 1.2, true)
		draw_string(tf, Vector2(0, cy + 7), str(value), HORIZONTAL_ALIGNMENT_CENTER, w, 20, value_color)

	func _star(c: Vector2, r: float) -> void:
		var pts := PackedVector2Array()
		for i in 10:
			var a := -PI / 2 + TAU * i / 10.0
			pts.append(c + Vector2(cos(a), sin(a)) * (r if i % 2 == 0 else r * 0.45))
		draw_colored_polygon(pts, S.TEXT)


## 무게 막대(BG3): 홈 + 채움(보통 금 · 무거움 주황 · 매우 무거움 빨강) + 상태 기준마다 눈금(위 ▼ 삼각, 그 구간 색).
class LoadBar extends Control:
	var full := 100.0  # 막대 끝 = 운반량
	var value := 0.0
	var marks: Array = []  # [무거움 kg, 매우 무거움 kg]
	const COLS := [Color(0.95, 0.7, 0.3), Color(0.85, 0.3, 0.25)]

	func _draw() -> void:
		var ci := get_canvas_item()
		var bar := Rect2(Vector2(0, size.y * 0.5 - 3), Vector2(size.x, 6))
		var bg := S.bar_bg()
		bg.draw(ci, bar)
		var f := clampf(value / maxf(full, 0.01), 0.0, 1.0)
		var col := S.GOLD_SOFT
		for i in marks.size():
			if value > float(marks[i]):
				col = COLS[i]
		if f > 0.0:
			Ornate.fill_box(col).draw(ci, Rect2(bar.position + Vector2(1, 1), Vector2((bar.size.x - 2) * f, bar.size.y - 2)))
		for i in marks.size():
			var x := clampf(float(marks[i]) / maxf(full, 0.01), 0.0, 1.0) * size.x
			draw_line(Vector2(x, bar.position.y - 1), Vector2(x, bar.end.y + 1), Color(0, 0, 0, 0.9), 3.0)
			draw_line(Vector2(x, bar.position.y - 1), Vector2(x, bar.end.y + 1), COLS[i], 1.2)
			draw_colored_polygon(PackedVector2Array([Vector2(x - 3.5, 0), Vector2(x + 3.5, 0), Vector2(x, 5)]), COLS[i])

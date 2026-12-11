extends RefCounted
## 아이콘 버튼(BG3식 배치, 2026-12-06): 글자 버튼 대신 작은 그림 버튼.
##   오른쪽 아래 메뉴 칸 — 캐릭터(I)·주문(K)·일지(J)·지도(M) 네모 버튼.
##   미니맵 아래 — HP 보기(H)·턴제(B)·물체 강조(G) 둥근 켜기/끄기 버튼.
## 이름·키는 마우스를 올리면 나오는 설명(tooltip_text)으로. 그림은 코드로 그린다(Glyph).

const S := preload("res://scenes/ui/ui_style.gd")


## 네모(square = true) 또는 둥근 아이콘 버튼. toggle이면 켜진 동안 금 테두리.
static func button(kind: String, tip: String, size := 40, square := true, toggle := false) -> Button:
	var b := Button.new()
	b.custom_minimum_size = Vector2(size, size)
	b.focus_mode = Control.FOCUS_NONE
	b.toggle_mode = toggle
	b.tooltip_text = tip
	var r := 8 if square else size / 2
	var st := S.panel(r, S.BRONZE_DARK, Color(S.BG_DEEP, 0.9), 2)
	st.shadow_size = 0
	var hv = st.duplicate()  # 장식 틀(ornate_box) 복사
	hv.border_color = S.BRONZE
	var pr = st.duplicate()
	pr.border_color = S.GOLD
	pr.bg_color = Color(0.13, 0.10, 0.07, 0.95)
	b.add_theme_stylebox_override("normal", st)
	b.add_theme_stylebox_override("hover", hv)
	b.add_theme_stylebox_override("pressed", pr)
	b.add_theme_stylebox_override("hover_pressed", pr)
	b.add_theme_stylebox_override("disabled", st)
	var g := Glyph.new()
	g.kind = kind
	g.set_anchors_preset(Control.PRESET_FULL_RECT)
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(g)
	b.toggled.connect(func(_on: bool) -> void: g.queue_redraw())
	return b


class Glyph extends Control:
	var kind := "bag"

	func _draw() -> void:
		var c := size / 2.0
		var k := minf(size.x, size.y) / 40.0
		var on := get_parent() is BaseButton and (get_parent() as BaseButton).button_pressed
		var col := S.GOLD if on else S.GOLD_SOFT
		var w := 1.6 * k
		match kind:
			"bag":  # 캐릭터·소지품 — 배낭
				var body := Rect2(c + Vector2(-9, -5) * k, Vector2(18, 16) * k)
				draw_rect(body, Color(col, 0.18))
				draw_rect(body, col, false, w)
				draw_arc(c + Vector2(0, -5) * k, 5 * k, PI, TAU, 12, col, w, true)
				draw_line(c + Vector2(-9, 1) * k, c + Vector2(9, 1) * k, col, w, true)
				draw_rect(Rect2(c + Vector2(-3, -1) * k, Vector2(6, 5) * k), col)
			"person":  # 캐릭터 — 투구 쓴 흉상
				draw_circle(c + Vector2(0, -4) * k, 6 * k, Color(col, 0.18))
				draw_arc(c + Vector2(0, -4) * k, 6 * k, 0, TAU, 20, col, w, true)
				draw_line(c + Vector2(-6, -5) * k, c + Vector2(6, -5) * k, col, w, true)
				var sh := PackedVector2Array([c + Vector2(-11, 10) * k, c + Vector2(-8, 3) * k, c + Vector2(8, 3) * k, c + Vector2(11, 10) * k])
				draw_colored_polygon(sh, Color(col, 0.18))
				draw_polyline(sh, col, w, true)
			"book":  # 주문서
				draw_rect(Rect2(c + Vector2(-10, -9) * k, Vector2(9, 18) * k), Color(col, 0.18))
				draw_rect(Rect2(c + Vector2(1, -9) * k, Vector2(9, 18) * k), Color(col, 0.18))
				draw_rect(Rect2(c + Vector2(-10, -9) * k, Vector2(20, 18) * k), col, false, w)
				draw_line(c + Vector2(0, -9) * k, c + Vector2(0, 9) * k, col, w, true)
				draw_circle(c + Vector2(5, 0) * k, 2.2 * k, Color(S.REACTION, 0.9))
			"scroll":  # 일지
				draw_rect(Rect2(c + Vector2(-8, -9) * k, Vector2(16, 18) * k), Color(col, 0.15))
				draw_rect(Rect2(c + Vector2(-8, -9) * k, Vector2(16, 18) * k), col, false, w)
				for i in 3:
					draw_line(c + Vector2(-5, -4 + i * 4) * k, c + Vector2(5, -4 + i * 4) * k, Color(col, 0.8), w * 0.7, true)
				draw_line(c + Vector2(-10, -9) * k, c + Vector2(10, -9) * k, col, w * 1.6, true)
				draw_line(c + Vector2(-10, 9) * k, c + Vector2(10, 9) * k, col, w * 1.6, true)
			"map":  # 큰 지도 — 세 폭 접힌 지도
				var fold := PackedVector2Array([c + Vector2(-11, -7) * k, c + Vector2(-4, -10) * k, c + Vector2(4, -7) * k, c + Vector2(11, -10) * k,
					c + Vector2(11, 7) * k, c + Vector2(4, 10) * k, c + Vector2(-4, 7) * k, c + Vector2(-11, 10) * k])
				draw_colored_polygon(fold, Color(col, 0.15))
				draw_polyline(fold + PackedVector2Array([fold[0]]), col, w, true)
				draw_line(c + Vector2(-4, -10) * k, c + Vector2(-4, 7) * k, Color(col, 0.7), w * 0.7, true)
				draw_line(c + Vector2(4, -7) * k, c + Vector2(4, 10) * k, Color(col, 0.7), w * 0.7, true)
				draw_circle(c + Vector2(0, -1) * k, 2.2 * k, S.WARN)
			"heart":  # HP 보기
				var pts := PackedVector2Array()
				for i in 25:
					var t := float(i) / 24.0 * TAU
					pts.append(c + Vector2(16 * pow(sin(t), 3), -(13 * cos(t) - 5 * cos(2 * t) - 2 * cos(3 * t) - cos(4 * t))) * k * 0.55)
				draw_colored_polygon(pts, Color(S.HP, 0.9 if on else 0.5))
				draw_polyline(pts + PackedVector2Array([pts[0]]), col, w * 0.8, true)
			"turn":  # 턴제 — 모래시계
				var top := PackedVector2Array([c + Vector2(-6, -9) * k, c + Vector2(6, -9) * k, c])
				var bot := PackedVector2Array([c, c + Vector2(6, 9) * k, c + Vector2(-6, 9) * k])
				draw_colored_polygon(top, Color(col, 0.25))
				draw_colored_polygon(bot, Color(col, 0.65))
				draw_polyline(top + PackedVector2Array([top[0]]), col, w, true)
				draw_polyline(bot + PackedVector2Array([bot[0]]), col, w, true)
			"eye":  # 물체 강조
				var pts2 := PackedVector2Array()
				for i in 13:
					var t2 := i / 12.0
					pts2.append(c + Vector2(lerpf(-11, 11, t2), -sin(t2 * PI) * 6) * k)
				for i in 13:
					var t3 := 1.0 - i / 12.0
					pts2.append(c + Vector2(lerpf(-11, 11, t3), sin(t3 * PI) * 6) * k)
				draw_polyline(pts2, col, w, true)
				draw_circle(c, 3.2 * k, col if on else Color(col, 0.4))

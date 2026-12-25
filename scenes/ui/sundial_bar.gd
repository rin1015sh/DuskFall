extends Control
## 지도 창 위의 해시계(2026-12-25, bells.gd): 일곱 눈금 가운데 지금까지 울린 종만큼 그늘이 온다. 뜻은 적지 않는다(2막 끝에 점등인이 말한다).

const S := preload("res://scenes/ui/ui_style.gd")
const Bells := preload("res://scripts/rules/bells.gd")

var n := 1


static func make(world: Dictionary) -> Control:
	var c: Control = new()
	c.n = Bells.now(world)
	c.custom_minimum_size = Vector2(0, 62)
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return c


func _draw() -> void:
	var o := Vector2(size.x * 0.5, size.y - 8.0)
	var r := minf(size.x * 0.36, 48.0)
	draw_arc(o, r, PI, TAU, 40, Color(S.GOLD_SOFT, 0.5), 1.5, true)
	draw_line(o - Vector2(r + 8, 0), o + Vector2(r + 8, 0), Color(S.GOLD_SOFT, 0.35), 1.0)
	for i in Bells.LAST:
		var a := PI + PI * (float(i) + 0.5) / Bells.LAST
		var d := Vector2(cos(a), sin(a))
		var past := i < n
		draw_line(o + d * (r - 7.0), o + d * (r + 5.0), S.GOLD if past else Color(S.TEXT_DIM, 0.45), 2.5 if past else 1.5, true)
	var at := PI + PI * (float(n) - 0.5) / Bells.LAST
	draw_line(o, o + Vector2(cos(at), sin(at)) * (r - 10.0), S.TEXT, 2.0, true)  # 바늘 그림자
	draw_circle(o, 3.0, S.GOLD)
	draw_circle(o + Vector2(cos(at), sin(at)) * (r + 11.0), 4.5, Color(0.95, 0.62, 0.3))  # 해

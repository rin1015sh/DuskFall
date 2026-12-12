extends Control
## 파티 초상 레벨 업 표(금빛 맥박 위 화살표).
## battle_scene.gd 안쪽 클래스에서 떼어 냄(2026-12-12).


func _process(_d: float) -> void:
	queue_redraw()

func _draw() -> void:
	var c := size / 2.0
	var t := 0.5 + 0.5 * sin(Time.get_ticks_msec() / 260.0)
	var bob := -2.0 * t
	# 금빛 맥박(검토 P2-6): 퍼지며 사라지는 고리
	var ph := fmod(Time.get_ticks_msec() / 1100.0, 1.0)
	draw_arc(c, 13.0 + 7.0 * ph, 0, TAU, 28, Color(1.0, 0.85, 0.35, 0.7 * (1.0 - ph)), 2.0, true)
	draw_circle(c, 13.0, Color(0.10, 0.07, 0.03, 0.85))
	draw_arc(c, 13.0, 0, TAU, 24, Color(0.95, 0.78, 0.25), 2.0, true)
	var pts := PackedVector2Array([c + Vector2(0, -9 + bob), c + Vector2(8, 0 + bob), c + Vector2(3, 0 + bob),
		c + Vector2(3, 8 + bob), c + Vector2(-3, 8 + bob), c + Vector2(-3, 0 + bob), c + Vector2(-8, 0 + bob)])
	draw_colored_polygon(pts, Color(1.0, 0.84, 0.2).lerp(Color(1.0, 0.95, 0.6), t))
	draw_polyline(pts + PackedVector2Array([pts[0]]), Color(0.45, 0.28, 0.05), 1.2, true)

extends Button
## 인형 돌려 보기 단추 — 둥근 화살표를 직접 그린다(글꼴에 ⟲ ⟳ 글자가 없어 이상한 문양으로 나왔다, 2026-12-18).
## dir −1 = 왼쪽으로(반시계), +1 = 오른쪽으로(시계).

const UiStyle := preload("res://scenes/ui/ui_style.gd")

var dir := 1


static func make(d: int) -> Button:
	var b: Button = load("res://scenes/ui/rotate_button.gd").new()
	b.dir = d
	b.focus_mode = Control.FOCUS_NONE
	return b


func _draw() -> void:
	var c := size * 0.5
	var r: float = minf(size.x, size.y) * 0.26
	var col := UiStyle.GOLD if (is_hovered() or button_pressed) else UiStyle.TEXT
	if disabled:
		col = UiStyle.TEXT_DIM
	var w: float = maxf(1.5, r * 0.22)
	# 위쪽이 트인 고리(아래 반원 쪽 270°) — 끝에 화살촉
	var a0 := deg_to_rad(-60.0)
	var a1 := deg_to_rad(210.0)
	draw_arc(c, r, a0, a1, 24, col, w, true)
	# 화면 좌표(y 아래)에서 각도가 커지는 쪽 = 시계 방향. 시계(↻)는 고리 끝(왼쪽 위)에서 오른쪽으로, 반시계(↺)는 오른쪽 위에서 왼쪽으로.
	var tip_a: float = a1 if dir > 0 else a0
	var tip := c + Vector2(cos(tip_a), sin(tip_a)) * r
	var tan_v := Vector2(-sin(tip_a), cos(tip_a)) * (1.0 if dir > 0 else -1.0)
	var nrm := Vector2(cos(tip_a), sin(tip_a))
	var h: float = r * 0.95
	var pts := PackedVector2Array([tip + tan_v * h, tip + nrm * h * 0.62 - tan_v * h * 0.1, tip - nrm * h * 0.62 - tan_v * h * 0.1])
	draw_colored_polygon(pts, col)


func _notification(what: int) -> void:
	if what in [NOTIFICATION_MOUSE_ENTER, NOTIFICATION_MOUSE_EXIT, NOTIFICATION_RESIZED]:
		queue_redraw()


func _ready() -> void:
	button_down.connect(queue_redraw)
	button_up.connect(queue_redraw)

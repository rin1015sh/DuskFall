extends Control
## 보스 HP 막대(검토 2026-12-06 P2-10): 보스(데이터 xp_category boss·miniboss)와 싸우는 동안 화면 위 가운데
## 이니셔티브 줄 아래에 이름 + 큰 HP 막대. 흰 막대 따라오기는 HpBar와 같은 생물 상태(HpBar.trail_of)를 쓴다.
## 보스가 죽거나 전투가 끝나면 battle_scene이 creature = null로 숨긴다.

const S := preload("res://scenes/ui/ui_style.gd")
const HpBar := preload("res://scenes/ui/hp_bar.gd")

const W := 520.0
const BAR_H := 12.0
var creature: Node
var _t := 0.0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	custom_minimum_size = Vector2(W, 34)
	size = custom_minimum_size
	visible = false


func show_boss(c: Node) -> void:
	if c == creature:
		return
	creature = c
	_t = 0.0
	visible = c != null
	queue_redraw()


func _process(d: float) -> void:
	if not visible:
		return
	_t += d
	if creature == null or not is_instance_valid(creature) or creature.dead:
		show_boss(null)
		return
	queue_redraw()


func _draw() -> void:
	if creature == null or not is_instance_valid(creature):
		return
	var a := clampf(_t / 0.4, 0.0, 1.0)  # 나타날 때 0.4초 페이드
	var name_txt: String = creature.label()
	var f := S.title_font()
	draw_string_outline(f, Vector2(0, 14), name_txt, HORIZONTAL_ALIGNMENT_CENTER, W, 18, 5, Color(0, 0, 0, a))
	draw_string(f, Vector2(0, 14), name_txt, HORIZONTAL_ALIGNMENT_CENTER, W, 18, Color(S.GOLD, a))
	var r := Rect2(0, 20, W, BAR_H)
	draw_rect(r.grow(2.0), Color(S.BRONZE_DARK, a))
	draw_rect(r, Color(0.06, 0.04, 0.035, a))
	var ratio := clampf(float(creature.hp) / maxf(creature.hp_max, 1), 0.0, 1.0)
	var trail := HpBar.trail_of(creature, ratio)
	var inner := r.grow(-1.0)
	if trail > ratio:
		draw_rect(Rect2(inner.position, Vector2(inner.size.x * trail, inner.size.y)), Color(HpBar.TRAIL_COL, a))
	draw_rect(Rect2(inner.position, Vector2(inner.size.x * ratio, inner.size.y)), Color(S.HP, a))
	draw_rect(Rect2(inner.position, Vector2(inner.size.x * ratio, 3)), Color(1, 0.6, 0.5, 0.35 * a))  # 윗면 빛
	for i in range(1, 4):  # 4등분 눈금
		var x := inner.position.x + inner.size.x * i / 4.0
		draw_line(Vector2(x, inner.position.y), Vector2(x, inner.end.y), Color(0, 0, 0, 0.45 * a), 1.0)
	# 양 끝 청동 장식
	for sx: float in [-6.0, W + 6.0]:
		var c := Vector2(sx, r.get_center().y)
		draw_colored_polygon(PackedVector2Array([c + Vector2(0, -8), c + Vector2(6, 0), c + Vector2(0, 8), c + Vector2(-6, 0)]), Color(S.GOLD_SOFT, a))

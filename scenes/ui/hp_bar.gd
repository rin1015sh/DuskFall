extends Control
## HP 막대(검토 2026-12-06 P2-1·P2-2): 줄면 흰 막대가 0.15초 기다렸다가 ease-out으로 따라 줄어든다(따라오는 HP 막대).
## 같은 생물의 막대가 여러 곳(머리 위·파티 초상·이니셔티브·대상 판)이어도, 막대를 다시 만들어도 같은 흐름을 이어 가게
## 생물마다 상태를 정적 표에 둔다(trail_of — 한 프레임에 한 번만 걷는다). 대상 판은 피해 미리보기(preview_min~max — 깎일 몫이 깜박임)도 그린다.

const S := preload("res://scenes/ui/ui_style.gd")

const HOLD := 0.15
const EASE := 9.0  # 지수 따라가기(약 0.4초에 거의 다 줄어듦)
const TRAIL_COL := Color(1.0, 0.95, 0.86, 0.92)

static var _st := {}  # 생물 instance id → {trail, target, hold, frame}

var creature: Node
var color := S.HP
var hp_override := -1  # 0 이상이면 생물 hp 대신(대상 판 — Actions.target_info 값)
var max_override := -1
var preview_min := 0
var preview_max := 0
var _t := 0.0


## 그 생물의 흰 막대 비율(이번 프레임에 처음 부르면 한 걸음 걷는다)
static func trail_of(c: Object, target: float) -> float:
	var id := c.get_instance_id()
	var f := Engine.get_process_frames()
	if not _st.has(id):
		_st[id] = {"trail": target, "target": target, "hold": 0.0, "frame": f}
		return target
	var st: Dictionary = _st[id]
	if int(st["frame"]) == f:
		return float(st["trail"])
	var dt := minf(get_dt(), 0.1)
	st["frame"] = f
	if target < float(st["target"]) - 0.0001:
		st["hold"] = HOLD  # 새로 깎였다: 잠깐 그대로
	st["target"] = target
	if target >= float(st["trail"]):
		st["trail"] = target  # 회복은 바로
	elif float(st["hold"]) > 0.0:
		st["hold"] = float(st["hold"]) - dt
	else:
		var tr: float = lerpf(float(st["trail"]), target, 1.0 - exp(-dt * EASE))
		st["trail"] = target if tr - target < 0.003 else tr
	return float(st["trail"])


static func get_dt() -> float:
	var ml := Engine.get_main_loop() as SceneTree
	if ml == null or ml.root == null:
		return 1.0 / 60.0
	return ml.root.get_process_delta_time()


static func trailing(c: Object) -> bool:
	var st: Dictionary = _st.get(c.get_instance_id(), {})
	return not st.is_empty() and float(st["trail"]) > float(st["target"]) + 0.0001


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _ratio() -> float:
	if creature == null or not is_instance_valid(creature):
		return 0.0
	var hp: int = hp_override if hp_override >= 0 else creature.hp
	var mx: int = max_override if max_override > 0 else creature.hp_max
	return clampf(float(hp) / maxf(mx, 1), 0.0, 1.0)


func _process(delta: float) -> void:
	_t += delta
	if creature != null and is_instance_valid(creature) and (trailing(creature) or preview_max > 0):
		queue_redraw()


func _draw() -> void:
	var r := Rect2(Vector2.ZERO, size)
	draw_style_box(S.bar_bg(), r)
	if creature == null or not is_instance_valid(creature):
		return
	var ratio := _ratio()
	var trail := trail_of(creature, ratio)
	var inner := r.grow(-1.0)
	if trail > ratio:
		draw_rect(Rect2(inner.position, Vector2(inner.size.x * trail, inner.size.y)), TRAIL_COL)
	draw_rect(Rect2(inner.position, Vector2(inner.size.x * ratio, inner.size.y)), color)
	if preview_max > 0:
		var mx: int = max_override if max_override > 0 else creature.hp_max
		var hp: int = hp_override if hp_override >= 0 else creature.hp
		var lo := clampf(float(hp - preview_max) / maxf(mx, 1), 0.0, 1.0)
		var mid := clampf(float(hp - preview_min) / maxf(mx, 1), 0.0, 1.0)
		var pulse := 0.55 + 0.45 * sin(_t * 7.0)
		# 깎일 수 있는 몫: 최대 피해까지 옅게 깜박, 최소 피해까지는 진하게
		draw_rect(Rect2(inner.position + Vector2(inner.size.x * lo, 0), Vector2(inner.size.x * (ratio - lo), inner.size.y)), Color(1, 0.85, 0.7, 0.35 * pulse))
		draw_rect(Rect2(inner.position + Vector2(inner.size.x * mid, 0), Vector2(inner.size.x * (ratio - mid), inner.size.y)), Color(1, 0.92, 0.8, 0.65 * pulse))

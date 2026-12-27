extends Node
## 늦게 따라오는 그림자(2026-12-27): 정원의 손을 잡을 때마다(깃발 mark_spread_1~3 — brand.gd) 주인공의 드리운 그림자가 몸보다 늦어진다.
## 셋째까지 잡으면 야영지에서 가만히 있을 때 그림자가 혼자 천천히 딴 데로 고개를 돌리고, 움직이면 얼른 돌아온다.
## 그림일 뿐이다. 게임은 아무 말도 하지 않는다. actor_view가 놓은 그림자(_cast)를 그 뒤에 옮긴다.

const Brand := preload("res://scripts/rules/brand.gd")
const LAG := [0.0, 0.1, 0.2, 0.34]  # 단계 → 늦는 초
const DEEP := [1.0, 1.35, 1.75, 2.2]  # 단계 → 짙기 배율(남들 그림자보다 조금씩 짙어진다)
const MAX_GAP := 1.3   # 이보다 벌어지면(순간 이동) 바로 붙는다
const IDLE := 5.0      # 야영에서 이만큼 가만히 있으면
const TURN_SEC := 3.5  # 이만큼 걸려 돌아본다
const TURN := deg_to_rad(-78.0)  # 화면 앞쪽으로(뒤로 돌면 몸에 가린다)

var s: Node
var _trail: Array = []  # [시각, 자리]
var _t := 0.0
var _still := 0.0
var _turn := 0.0
var _placed: Variant = null  # 우리가 마지막에 놓은 자세
var _base := Transform3D.IDENTITY
var _who: Node
var _mat: ShaderMaterial
var _deep := 0


func _init(scene: Node) -> void:
	s = scene
	name = "late_shadow"
	process_priority = 50  # 캐릭터가 다 움직인 뒤


static func stage(world: Dictionary) -> int:
	var f: Dictionary = world.get("flags", {})
	return int(f.has("mark_spread_1")) + int(f.has("mark_spread_2")) + int(f.has("mark_spread_3"))


func _process(dt: float) -> void:
	if s.get("world") == null or s.world.is_empty():
		return
	var n := stage(s.world)
	if n == 0:
		return
	if _who == null or not is_instance_valid(_who) or not s.views.has(_who):
		_who = Brand.holder(s.world)
		_trail.clear()
		if _who == null or not s.views.has(_who):
			return
	step(s.views[_who], n, bool(s.world.get("at_camp", false)) and s.exploring, dt)


## 한 틱. view = actor_view(그림자 _cast·자리 position)
func step(view: Node3D, n: int, camp: bool, dt: float) -> void:
	var cast: Sprite3D = view._cast
	if cast == null or not cast.visible:
		_trail.clear()
		return
	_deepen(cast, n)
	_t += dt
	if _placed == null or cast.transform != _placed:
		_base = cast.transform  # actor_view가 다시 놓았다
	if not _trail.is_empty() and (_trail[-1][1] as Vector3).distance_to(view.position) > 0.002:
		_still = 0.0
	else:
		_still += dt
	_trail.append([_t, view.position])
	while _trail.size() > 2 and float(_trail[1][0]) <= _t - float(LAG[n]):
		_trail.pop_front()
	var gap := _late(_t - float(LAG[n])) - view.position
	if Vector2(gap.x, gap.z).length() > MAX_GAP or absf(gap.y) > 0.3:
		_trail = [[_t, view.position]]
		gap = Vector3.ZERO
	gap.y = 0.0
	var away := n >= 3 and camp and _still > IDLE
	_turn = move_toward(_turn, 1.0 if away else 0.0, dt / (TURN_SEC if away else 0.25))
	var k := _turn * _turn * (3.0 - 2.0 * _turn)
	var tf := _base
	if k > 0.0:
		tf = Transform3D(Basis(Vector3.UP, TURN * k), Vector3.ZERO) * _base
		tf.origin.y = _base.origin.y
	tf.origin += gap
	cast.transform = tf
	_placed = tf


## 그 시각에 있던 자리
func _late(at: float) -> Vector3:
	var a: Array = _trail[0]
	if _trail.size() < 2 or at <= float(a[0]):
		return a[1]
	var b: Array = _trail[1]
	return (a[1] as Vector3).lerp(b[1], clampf((at - float(a[0])) / maxf(float(b[0]) - float(a[0]), 0.0001), 0.0, 1.0))


## 이 그림자만 짙게(재질은 그림마다 나눠 쓰므로 제 것을 하나 만든다)
func _deepen(cast: Sprite3D, n: int) -> void:
	var m := cast.material_override as ShaderMaterial
	if m == null or (m == _mat and n == _deep):
		return
	if m != _mat:
		_mat = m.duplicate()
		_mat.set_meta("base", float(m.get_shader_parameter("strength")))
		cast.material_override = _mat
	_deep = n
	_mat.set_shader_parameter("strength", minf(maxf(float(_mat.get_meta("base")), 0.22) * float(DEEP[n]), 0.62))

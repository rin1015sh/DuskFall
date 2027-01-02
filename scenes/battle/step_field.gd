extends RefCounted
## 발자리(2027-01-02): 생물이 지나는 자리를 전역 셰이더 값으로 — 풀이 눕고 얕은 물에 고리가 인다(step_field.gdshaderinc).
## 보이는 것만 만든다: 규칙(GridWorld)은 건드리지 않는다. 아무도 안 움직이고 흔적도 다 사라졌으면 그림을 다시 올리지 않는다.

const MAX := 24
const STRIDE := 0.45    # 이만큼 걸을 때마다 자리 하나
const RISE := 1.6       # 풀이 다시 일어나는 데 걸리는 초
const RING := 1.1       # 고리 하나가 퍼지는 초
const REACH := 16.0     # 카메라 가운데에서 이 안만

static var _img: Image
static var _tex: ImageTexture
static var _marks: Array = []  # [x, z, 지난 초]
static var _last := {}  # 생물 번호 → 마지막으로 찍은 자리
static var _sent := -1


static func clear() -> void:
	_marks.clear()
	_last.clear()
	_sent = -1


static func update(views: Dictionary, center: Vector3, delta: float) -> void:
	var now: Array = []
	var fresh := false
	var seen := {}
	for c: Variant in views:
		var v: Node3D = views[c]
		if not is_instance_valid(v) or not v.visible or c.dead or int(c.altitude) > 0:
			continue
		var p := Vector2(v.global_position.x, v.global_position.z)
		if absf(p.x - center.x) > REACH or absf(p.y - center.z) > REACH:
			continue
		var id := c.get_instance_id() as int
		seen[id] = true
		if not _last.has(id):
			_last[id] = p
			fresh = true
		elif p.distance_to(_last[id]) > STRIDE:
			_marks.append([p.x, p.y, 0.0])
			_last[id] = p
		if now.size() < MAX / 2:
			now.append(p)
	for id: int in _last.keys():
		if not seen.has(id):
			_last.erase(id)
			fresh = true
	if _marks.is_empty() and not fresh and _sent == now.size():
		return
	var i := 0
	while i < _marks.size():
		_marks[i][2] += delta
		if float(_marks[i][2]) > maxf(RISE, RING):
			_marks.remove_at(i)
		else:
			i += 1
	while _marks.size() > MAX / 2:
		_marks.pop_front()
	_send(now)


static func _send(now: Array) -> void:
	if _img == null:
		_img = Image.create(MAX, 1, false, Image.FORMAT_RGBAF)
	var n := 0
	for p: Vector2 in now:
		_img.set_pixel(n, 0, Color(p.x, p.y, 1.0, 0.0))
		n += 1
	for m: Array in _marks:
		var t := float(m[2])
		_img.set_pixel(n, 0, Color(m[0], m[1], clampf(1.0 - t / RISE, 0.0, 1.0), clampf(t / RING, 0.001, 1.0)))
		n += 1
	if _tex == null:
		_tex = ImageTexture.create_from_image(_img)
		RenderingServer.global_shader_parameter_set("step_tex", _tex)
	else:
		_tex.update(_img)
	RenderingServer.global_shader_parameter_set("step_n", float(n))
	_sent = now.size() if _marks.is_empty() else -1

extends "res://scenes/battle/table_mesh.gd"
## 입체 긴 의자·주방 작업대·팔걸이의자·그릇장·나무통·술통(2027-01-01 — 시각 리워크 P1 나머지): scenes/kit/solid_props.gd TABLE이 부른다.
## 크기·발 자리는 키트 그림과 같다(solid_rects.json, 8도트 안). 1도트 = 1/32칸 — 이보다 가는 줄은 만들지 않는다.

const SOUTH := 0.28  # 발 자리를 키트 그림과 맞춤
const CLOTH := {"": Color(0.33, 0.115, 0.105), "evening": Color(0.25, 0.13, 0.16), "debt": Color(0.24, 0.1, 0.09)}
const HOOP := Color(0.17, 0.155, 0.15)
const WATER := Color(0.22, 0.29, 0.31)
const ALE := Color(0.62, 0.38, 0.12)
const ONION := Color(0.72, 0.42, 0.2)
const HOLLOW := Color(0.075, 0.05, 0.038)
const DISH := Color(0.62, 0.6, 0.52)


# ── 긴 의자 ────────────────────────────────────────
## v: base · broken 한쪽 다리가 부러져 기움
func long_seat(v: String, _o: Dictionary) -> void:
	var wood := _wood()
	var hw := 0.78
	var hd := 0.17
	var h := 0.48
	var body := Transform3D()
	if v == "broken":
		body = Transform3D(Basis(Vector3.BACK, -0.3), Vector3(0.05, -0.04, 0))
	_stand_at(SOUTH, body)
	for s: float in [-1.0, 1.0]:
		if v == "broken" and s > 0.0:
			continue
		for q: float in [-1.0, 1.0]:
			bar(Vector3(s * (hw - 0.1), 0, q * (hd + 0.01)), Vector3(s * (hw - 0.16), h - 0.05, q * (hd - 0.06)), 0.045, wood * 0.72)
		box(Vector3(s * (hw - 0.15), h - 0.1, 0), Vector3(0.05, 0.045, hd - 0.02), wood * 0.8)
	if v != "broken":
		bar(Vector3(-hw + 0.14, 0.2, 0), Vector3(hw - 0.14, 0.2, 0), 0.034, wood * 0.6)
	for i in 2:  # 널 두 장
		box(Vector3(0, h - 0.03, (i - 0.5) * hd), Vector3(hw, 0.035, hd * 0.5), wood * [1.6, 1.45][i])
	box(Vector3(0, h + 0.007, 0), Vector3(hw, 0.003, 0.02), wood * 1.0)
	if v == "broken":
		_stand_at(SOUTH)
		bar(Vector3(0.72, 0.045, 0.16), Vector3(1.0, 0.045, 0.02), 0.045, wood * 0.8)
		box(Vector3(0.6, 0.03, 0.27), Vector3(0.1, 0.03, 0.045), wood * 1.3, Basis(Vector3.UP, 0.5))
	_ground(SOUTH, _box_pts(hw, hd, h * (0.8 if v == "broken" else 1.0)))


# ── 주방 작업대 ────────────────────────────────────
## v: clean · messy 바닥까지 어질러짐
func worktop(v: String, _o: Dictionary) -> void:
	var wood := _wood()
	var hw := 0.74
	var hd := 0.32
	var h := 0.92
	_low_top = h
	_stand_at(SOUTH)
	box(Vector3(0, 0.5, -hd + 0.05), Vector3(hw - 0.08, 0.3, 0.02), wood * 0.42)  # 뒤판 — 밑이 비어 바닥이 비치지 않게
	box(Vector3(0, 0.2, 0), Vector3(hw - 0.06, 0.035, hd - 0.05), wood * 1.1)  # 밑 선반
	for s: float in [-1.0, 1.0]:
		for q: float in [-1.0, 1.0]:
			box(Vector3(s * (hw - 0.08), (h - 0.1) * 0.5, q * (hd - 0.07)), Vector3(0.065, (h - 0.1) * 0.5, 0.065), wood * 0.85)
	_food = true
	_crock(Vector3(-0.36, 0.235, 0.1), 0.13, 0.24, Color(0.5, 0.3, 0.2))
	_crock(Vector3(-0.06, 0.235, 0.1), 0.11, 0.18, Color(0.42, 0.42, 0.36))
	ball_sq(Vector3(0.34, 0.36, 0.08), Vector3(0.18, 0.15, 0.12), CREAM * 0.95)  # 밀가루 자루
	_food = false
	box(Vector3(0, h - 0.15, hd - 0.05), Vector3(hw - 0.05, 0.06, 0.03), wood * 0.8)
	for i in 3:  # 두꺼운 도마 상판
		box(Vector3(0, h - 0.055, (i - 1) * hd * 0.667), Vector3(hw, 0.055, hd * 0.334), wood * [1.55, 1.7, 1.5][i])
	_food = true
	box(Vector3(-0.3, h + 0.02, 0.05), Vector3(0.24, 0.02, 0.15), wood * 2.05)  # 도마
	bar(Vector3(-0.2, h + 0.06, -0.03), Vector3(-0.2, h + 0.06, 0.12), 0.024, PEWTER * 1.2)  # 칼
	bar(Vector3(-0.2, h + 0.06, 0.12), Vector3(-0.2, h + 0.06, 0.2), 0.024, HOLLOW * 1.6)
	ball_sq(Vector3(-0.4, h + 0.08, 0.04), Vector3(0.075, 0.07, 0.065), ONION)
	if v == "messy":
		_loaf(Vector3(0.12, h, -0.1), 0.13)
		ball_sq(Vector3(-0.3, h + 0.07, -0.16), Vector3(0.07, 0.065, 0.06), ONION * 1.15)
		disc_flat(Vector3(0.2, h + 0.008, 0.16), 0.15, CREAM * 1.25)  # 쏟은 밀가루
		ball_sq(Vector3(0.2, h + 0.06, 0.15), Vector3(0.085, 0.05, 0.065), CREAM * 1.5)
		_crock(Vector3(0.55, h, -0.04), 0.13, 0.2, Color(0.5, 0.3, 0.2))
	else:
		_crock(Vector3(0.52, h, -0.06), 0.13, 0.2, Color(0.5, 0.3, 0.2))
		_plate(Vector3(0.18, h, 0.02), 0.14)
	_food = false
	_stand_at(SOUTH)
	if v == "messy":  # 떨어진 것
		_food = true
		ball_sq(Vector3(-0.5, 0.06, 0.46), Vector3(0.07, 0.065, 0.06), ONION)
		box(Vector3(0.24, 0.02, 0.47), Vector3(0.1, 0.02, 0.05), GREEN * 1.1, Basis(Vector3.UP, 0.4))
		box(Vector3(0.36, 0.02, 0.53), Vector3(0.06, 0.02, 0.04), GREEN * 0.8, Basis(Vector3.UP, -0.5))
	_ground(SOUTH, _box_pts(hw, hd, h))


## 항아리: 배가 부른 몸통, 어두운 아가리
func _crock(p: Vector3, r: float, h: float, col: Color) -> void:
	_under(p, r)
	lathe("m", p, [[r * 0.7, 0.0], [r, h * 0.45], [r * 0.72, h * 0.85], [r * 0.82, h]], 10, col)
	disc_flat(p + Vector3(0, h, 0), r * 0.82, col * 1.45)
	disc_flat(p + Vector3(0, h + 0.004, 0), r * 0.5, col * 0.3)


# ── 팔걸이의자 ─────────────────────────────────────
## v: s·e·w 보는 쪽 · worn 해져 속이 보임 · broken 등받이가 부러짐. opts "cloth": 천 색
func armchair(v: String, o: Dictionary) -> void:
	var wood := _wood()
	var cloth: Color = _c(o.get("cloth"), CLOTH.get(theme, CLOTH[""]))
	var turn: float = {"e": PI * 0.5, "w": -PI * 0.5}.get(v, 0.0)
	var body := Transform3D(Basis(Vector3.UP, turn), Vector3.ZERO)
	var broken := v == "broken"
	var hw := 0.3
	var top := 0.95 if broken else 1.62
	_low_top = top
	_stand_at(SOUTH, body)
	for s: float in [-1.0, 1.0]:
		box(Vector3(s * (hw - 0.02), 0.12, 0.2), Vector3(0.045, 0.12, 0.045), wood * 0.72)
		box(Vector3(s * (hw - 0.02), 0.12, -0.2), Vector3(0.045, 0.12, 0.045), wood * 0.66)
		box(Vector3(s * hw, top * 0.5 + 0.1, -0.22), Vector3(0.045, top * 0.5 - 0.1, 0.045), wood * 1.1)  # 등받이 기둥
		if not broken:
			ball_sq(Vector3(s * hw, top + 0.04, -0.22), Vector3(0.06, 0.06, 0.06), wood * 1.5)
		if not (broken and s > 0.0):
			box(Vector3(s * hw, 0.56, 0.19), Vector3(0.04, 0.17, 0.04), wood * 0.85)  # 팔걸이 기둥
			box(Vector3(s * hw, 0.75, 0.0), Vector3(0.062, 0.035, 0.25), wood * 1.55)
	box(Vector3(0, 0.3, 0.0), Vector3(hw - 0.02, 0.075, 0.23), wood * 0.85)  # 앉는 틀
	box(Vector3(0, 0.44, 0.015), Vector3(hw - 0.05, 0.065, 0.21), cloth * 0.85)
	box(Vector3(0, 0.508, 0.015), Vector3(hw - 0.05, 0.004, 0.21), cloth * 1.5)
	var mid := (0.5 + top) * 0.5
	box(Vector3(0, mid, -0.23), Vector3(hw - 0.045, (top - 0.5) * 0.5, 0.03), wood * 0.9)  # 등판
	_food = true
	box(Vector3(0, mid, -0.19), Vector3(hw - 0.09, (top - 0.5) * 0.5 - 0.06, 0.02), cloth * 1.15)
	if not broken:
		box(Vector3(0, mid + 0.18, -0.165), Vector3(hw - 0.13, 0.14, 0.01), cloth * 1.45)  # 볕 드는 윗부분
	if v == "worn":  # 해진 자리로 삼베 속이 보인다
		box(Vector3(0.05, mid - 0.02, -0.15), Vector3(0.08, 0.15, 0.01), CREAM * 0.72)
		box(Vector3(-0.08, 0.516, 0.06), Vector3(0.09, 0.004, 0.07), CREAM * 0.72)
	_food = false
	if broken:
		bar(Vector3(-hw, top, -0.22), Vector3(-hw + 0.06, top + 0.16, -0.24), 0.034, wood * 1.3)
		_stand_at(SOUTH)
		box(Vector3(-0.44, 0.04, 0.42), Vector3(0.18, 0.035, 0.055), wood * 1.3, Basis(Vector3.UP, 0.35))
		box(Vector3(0.44, 0.04, 0.36), Vector3(0.15, 0.035, 0.045), cloth, Basis(Vector3.UP, -0.6))
	else:
		box(Vector3(0, top - 0.02, -0.22), Vector3(hw - 0.03, 0.06, 0.045), wood * 1.4)  # 머리 가로대
	var pts: Array[Vector3] = []
	for p: Vector3 in _box_pts(hw, 0.24, 0.75) + [Vector3(-hw, top, -0.22), Vector3(hw, top, -0.22)]:
		pts.append(body * p)
	_ground(SOUTH, pts)


# ── 그릇장 ─────────────────────────────────────────
## v: closed · open 왼 문짝이 열림 · broken 문짝이 떨어지고 그릇이 쏟아짐
func dish_case(v: String, _o: Dictionary) -> void:
	var wood := _wood()
	var hw := 0.47
	var z0 := -0.22
	var z1 := 0.17
	var h := 2.12
	_low_top = h
	var mz := (z0 + z1) * 0.5
	var hz := (z1 - z0) * 0.5
	_stand_at(SOUTH)
	box(Vector3(0, h * 0.5, z0 + 0.03), Vector3(hw, h * 0.5, 0.03), wood * 0.34)  # 속(어둡다)
	for s: float in [-1.0, 1.0]:
		box(Vector3(s * (hw - 0.035), h * 0.5, mz), Vector3(0.045, h * 0.5, hz), wood * 1.1)
	box(Vector3(0, 0.08, mz + 0.02), Vector3(hw + 0.02, 0.08, hz + 0.02), wood * 0.75)  # 굽
	box(Vector3(0, h, mz + 0.02), Vector3(hw + 0.045, 0.06, hz + 0.05), wood * 1.5)  # 관판
	box(Vector3(0, h - 0.09, z1 + 0.01), Vector3(hw, 0.04, 0.03), wood * 0.95)
	var y0 := 0.18
	var y1 := h - 0.15
	if v == "closed":
		for s: float in [-1.0, 1.0]:
			_door(Vector3(s * (hw - 0.05) * 0.5, (y0 + y1) * 0.5, z1), (hw - 0.05) * 0.5, (y1 - y0) * 0.5, wood, -s)
		_food = true
		box(Vector3(0, (y0 + y1) * 0.5, z1 + 0.03), Vector3(0.018, (y1 - y0) * 0.5, 0.008), wood * 0.3)  # 두 문짝 사이
		_food = false
	else:
		_food = true
		for i in 4:  # 선반과 그릇
			var y := y0 + (y1 - y0) * i / 4.0
			if i > 0:
				box(Vector3(0, y, mz + 0.02), Vector3(hw - 0.08, 0.03, hz - 0.03), wood * 1.15)
			_dishes(i, y + 0.03, z1 - 0.1, -hw + 0.1, hw - 0.1 if v == "broken" else 0.0, v == "broken")
		_food = false
		_door(Vector3((hw - 0.05) * 0.5, (y0 + y1) * 0.5, z1), (hw - 0.05) * 0.5, (y1 - y0) * 0.5, wood, -1.0) if v == "open" else _door(Vector3(0.24, 0.72, z1 + 0.12), 0.2, 0.62, wood * 0.92, -1.0, Basis(Vector3.BACK, -0.16))
		if v == "open":  # 열어 젖힌 문짝: 경첩에서 이쪽으로 비스듬히
			var t := 1.15
			_door(Vector3(-hw + 0.02 - cos(t) * 0.19, (y0 + y1) * 0.5, z1 + sin(t) * 0.19), 0.19, (y1 - y0) * 0.5, wood, 1.0, Basis(Vector3.UP, t))
		else:
			_stand_at(SOUTH)
			_food = true
			_plate(Vector3(-0.38, 0.0, 0.52), 0.13)
			for p: Vector3 in [Vector3(-0.1, 0.02, 0.5), Vector3(0.1, 0.02, 0.66), Vector3(-0.2, 0.02, 0.74), Vector3(0.36, 0.02, 0.56)]:
				box(p, Vector3(0.065, 0.02, 0.045), DISH, Basis(Vector3.UP, p.x * 7.0))
			_food = false
	_ground(SOUTH, _box_pts(hw, 0.2, h * 0.5))


## 문짝: 틀(밝음) 안에 들어간 널(중간), 손잡이. side = 손잡이 쪽
func _door(c: Vector3, hw: float, hh: float, wood: Color, side: float, b := Basis()) -> void:
	box(c, Vector3(hw, hh, 0.025), wood * 1.3, b)
	var was := _food
	_food = true
	for q: float in [-1.0, 1.0]:
		box(c + b * Vector3(0, q * hh * 0.5, 0.026), Vector3(hw - 0.05, hh * 0.5 - 0.07, 0.006), wood * 0.98, b)
		box(c + b * Vector3(0, q * hh * 0.5 + hh * 0.5 - 0.09, 0.03), Vector3(hw - 0.05, 0.02, 0.006), wood * 0.6, b)  # 틀 그늘
	box(c + b * Vector3(side * (hw - 0.03), 0.02, 0.045), Vector3(0.03, 0.055, 0.02), GOLD * 0.95, b)
	_food = was


func _dishes(row: int, y: float, z: float, x0: float, x1: float, mess: bool) -> void:
	_r.seed = seed_v * 31 + row
	var x := x0 + 0.08
	while x < x1 - 0.04:
		match (_r.randi() % 3) if not (mess and _r.randf() < 0.5) else 3:
			0:  # 세워 둔 접시
				disc(Vector3(x + 0.03, y + 0.11, z), 0.105, 0.012, DISH, 10)
				x += 0.23
			1:
				_crock(Vector3(x, y, z), 0.075, 0.17, [Color(0.5, 0.3, 0.2), Color(0.3, 0.38, 0.42), Color(0.46, 0.42, 0.3)][_r.randi() % 3])
				x += 0.18
			2:  # 포갠 사발
				lathe("m", Vector3(x, y, z), [[0.05, 0.0], [0.085, 0.07], [0.085, 0.11]], 8, DISH * 0.85)
				disc_flat(Vector3(x, y + 0.11, z), 0.085, DISH * 1.15)
				x += 0.2
			_:
				x += 0.2


# ── 나무통 ─────────────────────────────────────────
## v: intact · water 물이 찬 통 · toppled 넘어져 쏟아짐 · broken · stack 셋
func cask(v: String, _o: Dictionary) -> void:
	_low_top = 1.6 if v == "stack" else 1.1
	var wood := _wood()
	match v:
		"toppled":
			_stand_at(SOUTH, Transform3D(Basis(Vector3.BACK, PI * 0.5) * Basis(Vector3.UP, 0.3), Vector3(0.38, 0.33, -0.02)))
			_cask_body(0.32, 0.92, wood, "")
			_stand_at(SOUTH)
			_food = true
			disc_flat(Vector3(-0.68, 0.015, 0.16), 0.2, WATER * 0.85)
			disc_flat(Vector3(-0.48, 0.016, 0.2), 0.14, WATER * 0.85)
			disc_flat(Vector3(-0.72, 0.02, 0.13), 0.08, WATER * 1.5)
			_ground(SOUTH, _box_pts(0.44, 0.28, 0.6))
		"stack":
			for s: float in [-1.0, 1.0]:
				_stand_at(SOUTH - 0.12, Transform3D(Basis(), Vector3(s * 0.31, 0, 0)))
				_cask_body(0.29, 0.86, wood * (1.0 if s < 0.0 else 0.94), "lid")
			_stand_at(SOUTH - 0.12, Transform3D(Basis(Vector3.RIGHT, PI * 0.5), Vector3(0, 1.13, -0.3)))
			_cask_body(0.27, 0.6, wood * 1.06, "front")
			_ground(SOUTH - 0.12, _box_pts(0.58, 0.26, 1.0))
		"broken":
			_stand_at(SOUTH)
			_cask_body(0.31, 1.0, wood, "burst")
			_food = true
			for p: Vector3 in [Vector3(-0.54, 0.03, 0.36), Vector3(-0.36, 0.03, 0.52), Vector3(0.5, 0.03, 0.14)]:
				box(p, Vector3(0.15, 0.025, 0.045), wood * 1.35, Basis(Vector3.UP, p.x * 2.4))
			inlay_at(Vector3(0.56, 0.03, 0.44), 0.2, HOOP * 1.5)
			_ground(SOUTH, _round_pts(0.27, 0.32, 0.7))
		_:
			_stand_at(SOUTH)
			_cask_body(0.31, 1.08, wood, "water" if v == "water" else "lid")
			_ground(SOUTH, _round_pts(0.27, 0.32, 1.08))


## 바닥에 떨어진 쇠테
func inlay_at(c: Vector3, r: float, col: Color) -> void:
	var n := 14
	for i in n:
		var a := Vector3(cos(TAU * i / n), 0, sin(TAU * i / n))
		var b := Vector3(cos(TAU * (i + 1) / n), 0, sin(TAU * (i + 1) / n))
		_quad1("m", c + a * (r - 0.045), c + b * (r - 0.045), c + b * r, c + a * r, Vector3.UP, col)


## 통 하나: 널마다 밝기를 한 단씩 바꾸고 쇠테 셋. lid 뚜껑 · water 물 · front 마구리가 이쪽을 봄(눕힌 통) · burst 터진 통
func _cask_body(r: float, h: float, wood: Color, top: String) -> void:
	var prof := [[r * 0.84, 0.0], [r * 0.97, h * 0.25], [r * 1.02, h * 0.5], [r * 0.97, h * 0.75], [r * 0.84, h]]
	var n := 14
	for j in prof.size() - 1:
		for i in n:
			if top == "burst" and (j == 3 or j == 2 and i % 7 in [1, 2, 3, 4]):
				continue
			var a := TAU * (i + 0.5) / n
			var b := TAU * (i + 1.5) / n
			var d0 := Vector3(cos(a), 0, sin(a))
			var d1 := Vector3(cos(b), 0, sin(b))
			_quad1("m", d0 * prof[j][0] + Vector3.UP * prof[j][1], d1 * prof[j][0] + Vector3.UP * prof[j][1], d1 * prof[j + 1][0] + Vector3.UP * prof[j + 1][1], d0 * prof[j + 1][0] + Vector3.UP * prof[j + 1][1], d0 + d1, wood * (1.28 if i % 2 == 0 else 1.1))
	var was := _food
	_food = true
	for k: float in [0.1, 0.36, 0.72] if top == "burst" else [0.1, 0.34, 0.66, 0.9]:
		if top == "burst" and k > 0.5:
			continue
		var rr := r * (0.9 if k < 0.2 or k > 0.8 else 1.01) + 0.012
		lathe("m", Vector3.ZERO, [[rr, h * k - 0.03], [rr, h * k + 0.03]], n, HOOP)
	match top:
		"burst":
			disc_flat(Vector3(0, 0.06, 0), r * 0.8, HOLLOW)
			lathe("m", Vector3.ZERO, [[r * 0.93, h * 0.5], [r * 0.8, 0.07]], n, wood * 0.42)  # 안쪽 벽
		"water":
			disc_flat(Vector3(0, h, 0), r * 0.84, wood * 1.7)
			disc_flat(Vector3(0, h + 0.004, 0), r * 0.66, WATER * 0.8)
			box(Vector3(-0.06, h + 0.008, -0.04), Vector3(0.075, 0.002, 0.022), WATER * 1.9)
		_:
			disc_flat(Vector3(0, h, 0), r * 0.84, wood * 1.75)
			disc_flat(Vector3(0, h + 0.004, 0), r * 0.68, wood * 1.3)
			for x: float in [-0.5, 0.5]:  # 뚜껑 널 이음
				box(Vector3(x * r * 0.52, h + 0.008, 0), Vector3(0.018, 0.002, r * 0.56), wood * 0.85)
	_food = was


# ── 꼭지 단 술통 ───────────────────────────────────
## 받침에 눕힌 작은 통. v: plain 꼭지 없음 · tapped · drip 새는 술
func tap_cask(v: String, _o: Dictionary) -> void:
	var wood := _wood()
	var k := 1.3
	_stand_at(SOUTH - 0.08, Transform3D(Basis.from_scale(Vector3.ONE * k), Vector3.ZERO))
	_keg(Vector3.ZERO, wood, v != "plain")
	_stand_at(SOUTH - 0.08)
	if v == "drip":
		_food = true
		disc_flat(Vector3(0.02, 0.015, 0.47), 0.13, ALE * 0.7)
		disc_flat(Vector3(0.0, 0.02, 0.45), 0.065, ALE * 1.2)
	_ground(SOUTH - 0.08, _box_pts(0.26, 0.24, 0.5))

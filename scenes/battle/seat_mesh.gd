extends "res://scenes/battle/earth_mesh.gd"
## 입체 의자(2027-01-01 — 시각 리워크 P1: 나뭇결이 형태를 가려 의자로 읽히지 않음): scenes/kit/solid_props.gd TABLE이 부른다.
## 앉는 면이 가장 밝고 다리·안쪽이 가장 어둡다(먼 화면에서도 면 셋이 갈린다). 키는 키트 그림과 같다.

const V3 := preload("res://scenes/battle/view3d.gd")
const Natural := preload("res://scenes/battle/terrain_natural.gd")
## 지역마다 나무 색(바탕). 탁자·술청(키트 그림)과 같은 누런 갈색 — 초록이 빨강의 0.65 아래로 내려가면 화면에서 주황이 된다
const SEAT_WOOD := {
	"": [Color(0.37, 0.255, 0.15), Color(0.33, 0.225, 0.135), Color(0.43, 0.29, 0.16)],
	"royal": [Color(0.36, 0.25, 0.145), Color(0.41, 0.285, 0.165), Color(0.31, 0.215, 0.13)],
	"amber": [Color(0.46, 0.3, 0.16), Color(0.4, 0.28, 0.165)],
	"debt": [Color(0.23, 0.15, 0.1), Color(0.28, 0.19, 0.12)],
	"evening": [Color(0.26, 0.21, 0.14), Color(0.31, 0.25, 0.17)],
	"marsh": [Color(0.33, 0.28, 0.2), Color(0.28, 0.24, 0.18)]}
## 눕힌 바닥 그림(깔개)은 카메라 쪽으로 0.45 당겨 그린다(flat_push.gdshaderinc) — 낮은 다리가 깔개에 묻히지 않게 그보다 더 당긴다. 직교라 화면 자리는 그대로
const PULL := 0.55
const FOOT := 0.27  # 발 자리를 키트 그림과 맞춤(남으로)
const SHADE_LEN := 0.5  # 그늘 길이 / 높이(prop_shade.gdshader SUN_V와 같다)
const SHADE_TIER := 0.3
const SHADE_SIDES := 12
const SEAT_Y := 0.46
const BACK_Y := 1.12

var _food := false  # true면 먹선 없는 재질로(table_mesh.gd _tri)


## v: s·n·e·w 보는 쪽 · toppled 넘어짐 · broken 부서짐. opts "style": slat 가로 살 · spindle 세로 살 · panel 통판, "cushion": 방석 색
func chair(v: String, o: Dictionary) -> void:
	_r.seed = seed_v
	var wood: Color = _pick(SEAT_WOOD.get(theme, SEAT_WOOD[""]))
	var style := String(o.get("style", _pick({"royal": ["panel", "spindle", "slat"], "debt": ["panel", "slat"], "evening": ["spindle", "panel"]}.get(theme, ["slat", "spindle"]))))
	var turn: float = {"e": PI * 0.5, "w": -PI * 0.5, "n": PI}.get(v, 0.0)
	xf = Transform3D(Basis(Vector3.UP, turn), Vector3.ZERO)
	if v == "toppled":  # 등을 대고 옆으로 넘어졌다
		xf = Transform3D(Basis(Vector3.UP, 0.5) * Basis(Vector3.BACK, PI * 0.5) * Basis.from_scale(Vector3.ONE * 0.84), Vector3(0.38, 0.21, -0.1))
	var body := xf
	xf = Transform3D(Basis(), _pull(PULL) + Vector3(0, 0, FOOT)) * body
	_chair_body(wood, style, v == "broken", o)
	xf = Transform3D(Basis(), _pull(0.46) + Vector3(0, 0.012, FOOT))
	var pts: Array[Vector3] = []
	for s: float in [-0.25, 0.25]:
		pts.append_array([body * Vector3(s, 0, 0.23), body * Vector3(s, 0, -0.24), body * Vector3(s, SEAT_Y, 0.22), body * Vector3(s, BACK_Y, -0.27)])
	_shade(pts)


func _pull(k: float) -> Vector3:
	return Vector3(0, V3.SIN_P, V3.COS_P) * k


## 바닥 그늘: 점들을 해 반대쪽으로 눕힌 덩이. 높이를 색 알파에 적어 셰이더가 불 반대쪽으로 다시 눕힌다(prop_shade — 겹친 도트는 스텐실이 한 번만 어둡게).
## 높이가 비슷한 점끼리 테 하나 — 테마다 덮개, 이웃 테끼리 옆면. 어느 쪽으로 눕혀도 틈이 없다.
func _shade(pts: Array[Vector3]) -> void:
	var away := -Vector2(Natural.SUN.x, Natural.SUN.z).normalized()
	var tiers := {}
	for p: Vector3 in pts:
		var k := floori(maxf(p.y, 0.0) / SHADE_TIER)
		if not tiers.has(k):
			tiers[k] = []
		tiers[k].append(p)
	var keys := tiers.keys()
	keys.sort()
	var was: Array[Vector3] = []
	for k: int in keys:
		var ring: Array[Vector3] = []
		for i in SHADE_SIDES:
			var d := Vector2.from_angle(TAU * (i + 0.5) / SHADE_SIDES)
			var best: Vector3 = tiers[k][0]
			for p: Vector3 in tiers[k]:
				if Vector2(p.x, p.z).dot(d) > Vector2(best.x, best.z).dot(d) + 0.0001:
					best = p
			ring.append(best)
		var lay := func(a: Vector3, b: Vector3, c: Vector3) -> void:
			var v: Array[Vector3] = []
			var col: Array[Color] = []
			for p: Vector3 in [a, b, c]:
				var h := clampf(p.y, 0.0, 4.0)
				v.append(Vector3(p.x + away.x * h * SHADE_LEN, 0, p.z + away.y * h * SHADE_LEN))
				col.append(Color(1, 1, 1, h / 4.0))
			_tri("shade", v[0], v[1], v[2], Vector3.UP, col[0], col[1], col[2])
		for i in range(1, SHADE_SIDES - 1):
			lay.call(ring[0], ring[i], ring[i + 1])
		if not was.is_empty():
			for i in SHADE_SIDES:
				var j := (i + 1) % SHADE_SIDES
				lay.call(was[i], was[j], ring[j])
				lay.call(was[i], ring[j], ring[i])
		was = ring


func _chair_body(wood: Color, style: String, broken: bool, o: Dictionary) -> void:
	var hw := 0.21
	var leg := wood * 0.72
	for s: float in [-1.0, 1.0]:
		if not (broken and s > 0.0):
			bar(Vector3(s * hw, 0, 0.19), Vector3(s * (hw - 0.02), SEAT_Y - 0.03, 0.17), 0.034, leg)
		bar(Vector3(s * hw, 0, -0.2), Vector3(s * (hw - 0.01), SEAT_Y, -0.18), 0.034, leg)
		bar(Vector3(s * (hw - 0.01), SEAT_Y, -0.18), Vector3(s * hw, BACK_Y if not (broken and s > 0.0) else 0.74, -0.27), 0.036, wood * 1.05)
		bar(Vector3(s * hw, 0.17, 0.17), Vector3(s * hw, 0.17, -0.18), 0.02, leg * 0.9)
	bar(Vector3(-hw, 0.22, 0.01), Vector3(hw, 0.22, 0.01), 0.02, leg * 0.9)
	box(Vector3(0, SEAT_Y - 0.045, 0), Vector3(hw - 0.01, 0.035, 0.18), wood * 0.66)  # 앉는 판 밑 테
	box(Vector3(0, SEAT_Y + 0.01, 0.0), Vector3(hw + 0.03, 0.028, 0.225), wood * 1.5)
	for x: float in [-0.08, 0.08]:  # 널 이음
		box(Vector3(x, SEAT_Y + 0.036, 0.0), Vector3(0.016, 0.004, 0.2), wood * 0.95)
	if o.has("cushion"):
		ball_sq(Vector3(0, SEAT_Y + 0.05, 0.01), Vector3(hw, 0.05, 0.19), _c(o["cushion"], Color.WHITE))
	var z := func(y: float) -> float: return lerpf(-0.18, -0.27, (y - SEAT_Y) / (BACK_Y - SEAT_Y))
	if broken:
		bar(Vector3(0.3, 0.03, 0.3), Vector3(0.62, 0.03, 0.14), 0.03, leg * 1.2)
		bar(Vector3(-hw, 0.9, z.call(0.9)), Vector3(hw * 0.5, 0.7, z.call(0.7)), 0.035, wood * 1.2)
		return
	box(Vector3(0, BACK_Y - 0.06, z.call(BACK_Y - 0.06)), Vector3(hw + 0.03, 0.065, 0.032), wood * 1.3)  # 머리 가로대
	_food = true  # 살 사이는 몇 도트뿐이라 먹선까지 두르면 검게 뭉친다
	match style:
		"slat":
			for y: float in [0.68, 0.86]:
				box(Vector3(0, y, z.call(y)), Vector3(hw - 0.02, 0.045, 0.02), wood * 1.15)
		"spindle":
			for i in 3:
				var x := (i - 1) * 0.105
				bar(Vector3(x, SEAT_Y, -0.18), Vector3(x, BACK_Y - 0.1, z.call(BACK_Y - 0.1)), 0.02, wood * 1.15)
		_:
			_back_panel(hw - 0.03, wood, z)
	_food = false


func _back_panel(hw: float, wood: Color, z: Callable) -> void:
	var y0 := SEAT_Y + 0.14
	var y1 := BACK_Y - 0.12
	var b := Basis(Vector3.RIGHT, -atan2(0.09, BACK_Y - SEAT_Y))
	var c := Vector3(0, (y0 + y1) * 0.5, z.call((y0 + y1) * 0.5))
	box(c, Vector3(hw, (y1 - y0) * 0.5, 0.018), wood * 0.92, b)
	box(c, Vector3(hw * 0.5, (y1 - y0) * 0.3, 0.026), wood * 1.2, b)

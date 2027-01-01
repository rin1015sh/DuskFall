extends "res://scenes/battle/seat_mesh.gd"
## 입체 걸상·탁자·술청(2027-01-01 — 시각 리워크 P1): scenes/kit/solid_props.gd TABLE이 부른다.
## 면 셋(윗면 밝게 · 옆면 중간 · 다리 어둡게)이 갈리고, 상 위 음식은 먹선 없는 재질 "food"로 그린다 — 도트 몇 개짜리에 선까지 두르면 검은 얼룩이 된다.
## 크기·발 자리·상판 높이는 키트 그림과 같다(solid_rects.json — prop_order가 그 자리에 책·초를 올린다).

const LOW := 0.5      # 바닥에서 당기는 길이(눕힌 그림 밀기 0.45보다 앞)
const LOW_TOP := 0.65  # 이 높이부터는 당기지 않는다 — 통째로 당기면 상 앞에 선 사람을 가린다
const CREAM := Color(0.66, 0.6, 0.47)
const BREAD := Color(0.8, 0.5, 0.2)
const ROAST := Color(0.34, 0.17, 0.08)
const CHEESE := Color(1.0, 0.74, 0.26)
const PEWTER := Color(0.5, 0.52, 0.54)
const GREEN := Color(0.34, 0.5, 0.16)
const APPLE := Color(0.75, 0.16, 0.1)

var _low := false
var _low_top := LOW_TOP  # 키 큰 면(문짝)이 있는 가구는 제 키로 바꾼다 — 도중에 꺾이면 면에 붙인 장식이 묻힌다


func _tri(key: String, a: Vector3, b: Vector3, c: Vector3, hint: Vector3, ca: Color, cb: Color, cc: Color, ua := Vector2.ZERO, ub := Vector2.ZERO, uc := Vector2.ZERO) -> void:
	if key == "m" and not _food:  # 해는 왼쪽 위(INK_STYLE 6): 옆으로 돌아간 면만 왼쪽은 한 단 밝게, 오른쪽은 한 단 어둡게
		var w := (xf.basis * hint).normalized()
		var lit := 1.0 if absf(w.x) < 0.45 or w.y > 0.7 else (1.14 if w.x < 0.0 else 0.8)
		ca = Color(ca.r * lit, ca.g * lit, ca.b * lit)
		cb = Color(cb.r * lit, cb.g * lit, cb.b * lit)
		cc = Color(cc.r * lit, cc.g * lit, cc.b * lit)
	if _food and key == "m":
		var q := (xf.basis * hint).normalized()
		var k := 0.84 + 0.26 * q.y - 0.14 * q.x
		key = "food"
		ca = Color(ca.r * k, ca.g * k, ca.b * k)
		cb = Color(cb.r * k, cb.g * k, cb.b * k)
		cc = Color(cc.r * k, cc.g * k, cc.b * k)
	if _low and key != "shade":
		var inv := xf.basis.inverse()
		a += inv * _pull(_near((xf * a).y))
		b += inv * _pull(_near((xf * b).y))
		c += inv * _pull(_near((xf * c).y))
	super(key, a, b, c, hint, ca, cb, cc, ua, ub, uc)


## 둥근 것은 반 마디 돌려 놓는다 — 꼭짓점이 맨 위·맨 옆에 오면 윤곽에서 도트 하나가 톡 튀어나온다
func lathe(key: String, base: Vector3, prof: Array, n: int, col := Color.WHITE, squash := 1.0) -> void:
	var was := xf
	xf = was * Transform3D(Basis(), base) * Transform3D(Basis(Vector3.UP, PI / n), Vector3.ZERO)
	super(key, Vector3.ZERO, prof, n, col, squash)
	xf = was


## 윗면도 옆면과 같은 마디 수·각도로(어긋나면 테가 들쭉날쭉하다)
func disc_flat(c: Vector3, r: float, col: Color) -> void:
	var n := 20 if r > 0.3 else 12
	for i in n:
		var a := TAU * (i + 0.5) / n
		var b := TAU * (i + 1.5) / n
		_tri("m", c, c + Vector3(cos(a), 0, sin(a)) * r, c + Vector3(cos(b), 0, sin(b)) * r, Vector3.UP, col, col, col)


func _near(y: float) -> float:
	return LOW * clampf(1.0 - y / _low_top, 0.0, 1.0)


## 잇대어 놓는 상(긴 상·술청)은 나무 색이 자리마다 다르면 이은 데가 드러난다
func _wood(same := false) -> Color:
	_r.seed = seed_v
	var w: Array = SEAT_WOOD.get(theme, SEAT_WOOD[""])
	return w[0] if same else _pick(w)


func _stand_at(z: float, body := Transform3D()) -> void:
	_low = true
	xf = Transform3D(Basis(), Vector3(0, 0, z)) * body


func _ground(z: float, pts: Array[Vector3]) -> void:
	_food = false
	_low = false
	xf = Transform3D(Basis(), _pull(0.46) + Vector3(0, 0.012, z))
	_shade(pts)


func _round_pts(r0: float, r1: float, h: float, body := Transform3D()) -> Array[Vector3]:
	var out: Array[Vector3] = []
	for i in 12:
		var d := Vector3(cos(TAU * i / 12.0), 0, sin(TAU * i / 12.0))
		out.append(body * (d * r0))
		out.append(body * (d * r1 + Vector3(0, h, 0)))
	return out


func _box_pts(hw: float, hd: float, h: float) -> Array[Vector3]:
	var out: Array[Vector3] = []
	for x: float in [-hw, hw]:
		for z: float in [-hd, hd]:
			out.append(Vector3(x, 0, z))
			out.append(Vector3(x, h, z))
	return out


# ── 걸상 ───────────────────────────────────────────
## v: base · toppled
func stool(v: String, _o: Dictionary) -> void:
	var wood := _wood()
	var body := Transform3D(Basis(Vector3.UP, 0.5) * Basis(Vector3.BACK, 1.45), Vector3(0.2, 0.19, 0.0)) if v == "toppled" else Transform3D()
	_stand_at(0.28, body)
	for i in 3:
		var a := PI * 0.5 + TAU * i / 3.0 + 0.5
		var d := Vector3(cos(a), 0, sin(a))
		bar(d * 0.19, d * 0.11 + Vector3(0, 0.37, 0), 0.034, wood * 0.72)
	lathe("m", Vector3.ZERO, [[0.14, 0.34], [0.2, 0.37], [0.205, 0.42], [0.18, 0.44]], 12, wood * 1.05)
	disc_flat(Vector3(0, 0.441, 0), 0.185, wood * 1.75)
	disc_flat(Vector3(0.01, 0.446, 0.01), 0.06, wood * 1.5)
	_ground(0.28, _round_pts(0.19, 0.2, 0.42, body))


# ── 둥근 탁자 ──────────────────────────────────────
## 술집 탁자. v: meal 차린 상 · after 먹고 난 상 · candle 촛불
func tavern_table(v: String, _o: Dictionary) -> void:
	_pedestal(0.32, 0.52, 0.8, _wood())
	_food = true
	if v == "after":
		_plate(Vector3(-0.2, 0.8, 0.08), 0.13)
		bar(Vector3(-0.26, 0.84, 0.05), Vector3(-0.14, 0.84, 0.11), 0.018, CREAM * 1.1)
		_plate(Vector3(0.2, 0.8, -0.14), 0.12)
		_mug(Vector3(0.05, 0.8, 0.26), false)
		_spill(Vector3(0.24, 0.81, 0.16))
	else:
		_plate(Vector3(-0.24, 0.8, 0.06), 0.15)
		_ham(Vector3(-0.24, 0.83, 0.06))
		_loaf(Vector3(0.24, 0.8, 0.14), 0.13)
		_cheese(Vector3(0.22, 0.8, -0.14))
		_mug(Vector3(-0.06, 0.8, 0.3), true)
		if v == "candle":
			_candle(Vector3(0.0, 0.8, -0.06))
		else:
			_mug(Vector3(-0.08, 0.8, -0.2), true)
	_ground(0.32, _round_pts(0.26, 0.52, 0.8))


## 작은 원탁. v: candle · cloth 붉은 상보 · plain
func round_table(v: String, _o: Dictionary) -> void:
	var wood := _wood()
	_pedestal(0.3, 0.42, 0.78, wood)
	if v == "cloth":
		var red := Color(0.33, 0.085, 0.085)
		for i in 16:  # 늘어진 상보: 주름마다 명암
			var a := TAU * i / 16.0
			var b := TAU * (i + 1) / 16.0
			var p := Vector3(cos(a), 0, sin(a))
			var q := Vector3(cos(b), 0, sin(b))
			_quad1("m", p * 0.44 + Vector3(0, 0.81, 0), q * 0.44 + Vector3(0, 0.81, 0), q * 0.47 + Vector3(0, 0.36 if i % 2 == 0 else 0.42, 0), p * 0.47 + Vector3(0, 0.42 if i % 2 == 0 else 0.36, 0), p + q, red * (0.95 if i % 2 == 0 else 0.68))
		disc_flat(Vector3(0, 0.812, 0), 0.44, red * 1.35)
		_food = true
		inlay(0.34, 0.375, 0.82, CREAM * 0.8, 20)
		_bottle(Vector3(0.12, 0.82, -0.1))
		_plate(Vector3(-0.13, 0.82, 0.07), 0.12)
		_apple(Vector3(-0.13, 0.86, 0.07))
	elif v != "plain":
		_food = true
		_candle(Vector3(-0.02, 0.78, -0.05))
		_mug(Vector3(0.2, 0.78, 0.12), true)
	_ground(0.3, _round_pts(0.24, 0.42, 0.78))


func _pedestal(z: float, r: float, h: float, wood: Color) -> void:
	_stand_at(z)
	for i in 4:
		var a := PI * 0.25 + PI * 0.5 * i
		var d := Vector3(cos(a), 0, sin(a))
		bar(d * r * 0.58 + Vector3(0, 0.04, 0), Vector3(0, 0.2, 0), 0.04, wood * 0.75)
	lathe("m", Vector3.ZERO, [[0.1, 0.08], [0.07, 0.24], [0.11, 0.42], [0.06, 0.58], [0.14, h - 0.08]], 10, wood * 0.85)
	lathe("m", Vector3.ZERO, [[r - 0.05, h - 0.09], [r, h - 0.06], [r, h]], 20, wood * 0.95)
	disc_flat(Vector3(0, h, 0), r, wood * 1.3)
	disc_flat(Vector3(0, h + 0.003, 0), r - 0.045, wood * 1.55)
	for x: float in [-0.34, 0.0, 0.36]:  # 널 이음
		var l := sqrt(maxf(0.0, pow(r - 0.05, 2) - pow(x * r * 1.6, 2)))
		_quad1("m", Vector3(x * r * 1.6 - 0.016, h + 0.006, -l), Vector3(x * r * 1.6 + 0.016, h + 0.006, -l), Vector3(x * r * 1.6 + 0.016, h + 0.006, l), Vector3(x * r * 1.6 - 0.016, h + 0.006, l), Vector3.UP, wood * 1.15)


# ── 네모 탁자 ──────────────────────────────────────
## v: intact · set 차린 상 · toppled 모로 쓰러짐 · broken 두 동강
func table(v: String, _o: Dictionary) -> void:
	_trestle(v, 0.84, 0.5, 0.7, _wood())


## v: empty · set · broken
func long_table(v: String, _o: Dictionary) -> void:
	_trestle(v, 1.4, 0.44, 0.75, _wood(true))


func _trestle(v: String, hw: float, hd: float, h: float, wood: Color) -> void:
	var z := 0.24
	if v == "broken":
		_halves(hw, hd, h, wood)
		return
	if v == "toppled":  # 상판이 이쪽을 보고 모로 섰다
		_stand_at(0.25, Transform3D(Basis(Vector3.RIGHT, PI * 0.44), Vector3(0, hd, -h * 0.5)))
		_top(hw, hd, h, wood)
		_legs(hw, hd, h, wood)
		_ground(0.25, _box_pts(hw, 0.3, hd * 1.6))
		return
	_stand_at(z)
	_legs(hw, hd, h, wood)
	_top(hw, hd, h, wood)
	if v == "set":
		_food = true
		_feast(hw, hd, h)
	_ground(z, _box_pts(hw, hd, h))


func _top(hw: float, hd: float, h: float, wood: Color) -> void:
	var n := 4
	for i in n:  # 널 넉 장: 밝기가 조금씩 다르고 틈이 보인다
		var w := hd * 2.0 / n
		var k: float = [1.5, 1.38, 1.56, 1.44][i]
		box(Vector3(0, h - 0.04, -hd + w * (i + 0.5)), Vector3(hw, 0.04, w * 0.5), wood * k)
		if i > 0:
			box(Vector3(0, h + 0.001, -hd + w * i), Vector3(hw, 0.003, 0.02), wood * 1.0)
	for s: float in [-1.0, 1.0]:
		box(Vector3(s * (hw - 0.07), h + 0.002, 0), Vector3(0.05, 0.006, hd), wood * 1.3)


func _legs(hw: float, hd: float, h: float, wood: Color) -> void:
	box(Vector3(0, h - 0.13, hd - 0.08), Vector3(hw - 0.08, 0.05, 0.02), wood * 0.75)
	for s: float in [-1.0, 1.0]:
		for q: float in [-1.0, 1.0]:
			box(Vector3(s * (hw - 0.1), (h - 0.08) * 0.5, q * (hd - 0.08)), Vector3(0.055, (h - 0.08) * 0.5, 0.055), wood * 0.85)
		bar(Vector3(s * (hw - 0.1), 0.16, -hd + 0.08), Vector3(s * (hw - 0.1), 0.16, hd - 0.08), 0.03, wood * 0.65)
	bar(Vector3(-hw + 0.1, 0.16, 0), Vector3(hw - 0.1, 0.16, 0), 0.03, wood * 0.6)


func _halves(hw: float, hd: float, h: float, wood: Color) -> void:
	var t := asin(clampf((h - 0.16) / hw, 0.0, 0.9))
	for s: float in [-1.0, 1.0]:
		_stand_at(0.24, Transform3D(Basis(Vector3.BACK, s * t), Vector3(s * hw * 0.5 * cos(t), 0.1 + hw * 0.5 * sin(t), 0)))
		for i in 4:
			var w := hd * 0.5
			var cut := 0.045 * i  # 부러진 틈은 이쪽으로 벌어진다(사이에 구멍이 남으면 검은 점이 된다)
			box(Vector3(s * cut * 0.5, 0, -hd + w * (i + 0.5)), Vector3(hw * 0.5 - cut * 0.5, 0.04, w * 0.5), wood * [1.5, 1.32, 1.56, 1.4][i])
		_stand_at(0.24)
		for q: float in [-1.0, 1.0]:
			bar(Vector3(s * (hw * cos(t) + 0.02), 0, q * (hd - 0.1)), Vector3(s * (hw * cos(t) - 0.12), h - 0.12, q * (hd - 0.1)), 0.055, wood * 0.85)
	for p: Vector3 in [Vector3(-0.3, 0.03, hd + 0.16), Vector3(0.1, 0.03, hd + 0.24), Vector3(0.42, 0.03, hd + 0.12)]:
		box(p, Vector3(0.09, 0.03, 0.035), wood * 1.3, Basis(Vector3.UP, p.x * 3.0))
	_ground(0.24, _box_pts(hw * cos(t), hd, h * 0.6))


# ── 술청 ───────────────────────────────────────────
## v: straight · taps 꼭지 단 술통 · mugs 잔 · corner ㄱ자. 한 칸 간격으로 잇대면 겹치므로 기둥은 반 칸마다, 통은 왼쪽·잔은 오른쪽에 둔다
func inn_bar(v: String, _o: Dictionary) -> void:
	var wood := _wood(true)
	var hw := 1.2
	var hd := 0.33
	var h := 0.95
	_stand_at(0.23)
	box(Vector3(0, h * 0.5 - 0.04, -0.03), Vector3(hw - 0.03, h * 0.5 - 0.06, hd - 0.05), wood * 0.72)
	box(Vector3(0, 0.05, 0), Vector3(hw - 0.01, 0.05, hd - 0.03), wood * 0.95)
	box(Vector3(0, h - 0.16, hd - 0.07), Vector3(hw - 0.03, 0.04, 0.03), wood * 1.05)
	for i in 5:
		box(Vector3((i - 2) * 0.5, h * 0.46, hd - 0.07), Vector3(0.04, h * 0.4, 0.03), wood * 1.1)
	bar(Vector3(-hw + 0.03, 0.2, hd + 0.03), Vector3(hw - 0.03, 0.2, hd + 0.03), 0.022, GOLD * 0.75)  # 발 걸이
	_bar_top(Vector3(0, h, 0), hw, hd, wood)
	if v == "corner":
		box(Vector3(hw - 0.33, h * 0.5 - 0.04, -0.8), Vector3(0.28, h * 0.5 - 0.06, 0.5), wood * 0.72)
		box(Vector3(hw - 0.33, h - 0.035, -0.82), Vector3(0.33, 0.035, 0.5), wood * 1.5)
	if v == "taps":
		for x: float in [-0.58, 0.06]:
			_keg(Vector3(x, h, -0.06), wood)
	if v == "mugs":
		_food = true
		_mug(Vector3(0.0, h, 0.06), true)
		_mug(Vector3(0.2, h, -0.1), true)
		_mug(Vector3(0.38, h, 0.1), false)
		_plate(Vector3(0.68, h, 0.02), 0.14)
		_loaf(Vector3(0.68, h + 0.02, 0.02), 0.11)
		_bottle(Vector3(0.98, h, -0.08))
	_ground(0.23, _box_pts(hw, hd, h * 0.7))


func _bar_top(c: Vector3, hw: float, hd: float, wood: Color) -> void:
	box(c - Vector3(0, 0.035, 0), Vector3(hw, 0.035, hd + 0.02), wood * 1.5)
	box(c + Vector3(0, 0.002, hd - 0.03), Vector3(hw, 0.004, 0.03), wood * 1.9)  # 닳아 밝은 모서리
	box(c + Vector3(0, 0.002, -0.05), Vector3(hw, 0.003, 0.01), wood * 1.1)


## 눕힌 술통: 마구리가 이쪽을 본다
func _keg(p: Vector3, wood: Color, tap := true) -> void:
	var was := xf
	for s: float in [-1.0, 1.0]:
		box(p + Vector3(s * 0.13, 0.03, 0.02), Vector3(0.03, 0.03, 0.17), wood * 0.7)
	xf = was * Transform3D(Basis(Vector3.RIGHT, PI * 0.5), p + Vector3(0, 0.24, -0.18))
	lathe("m", Vector3.ZERO, [[0.17, 0.0], [0.2, 0.1], [0.2, 0.28], [0.17, 0.38]], 14, wood * 1.15)
	var was_food := _food
	_food = true  # 테와 마구리 안쪽에는 먹선을 두지 않는다(몇 도트 사이에 선이 끊겨 점으로 보인다)
	for y: float in [0.05, 0.3]:
		lathe("m", Vector3.ZERO, [[0.2, y], [0.205, y + 0.02], [0.2, y + 0.045]], 14, wood * 0.5)
	xf = was
	disc(p + Vector3(0, 0.24, 0.205), 0.175, 0.012, wood * 0.6, 14)  # 마구리 테(통 속이 비어 보이지 않게 꽉 막는다)
	disc(p + Vector3(0, 0.24, 0.222), 0.14, 0.01, wood * 1.55, 12)
	_food = was_food
	if not tap:
		return
	bar(p + Vector3(0, 0.15, 0.2), p + Vector3(0, 0.15, 0.3), 0.022, GOLD)
	bar(p + Vector3(0, 0.15, 0.27), p + Vector3(0, 0.22, 0.27), 0.016, GOLD_L)


# ── 상 위 물건(먹선 없음) ──────────────────────────
## 밑에 그늘 한 겹을 깔아 판과 떼어 놓는다
func _under(p: Vector3, r: float) -> void:
	disc_flat(p + Vector3(0.025, 0.008, 0.015), r, Color(0.1, 0.06, 0.035))


func _plate(p: Vector3, r: float) -> void:
	_under(p, r + 0.03)
	disc_flat(p + Vector3(0, 0.02, 0), r, CREAM)
	disc_flat(p + Vector3(0, 0.024, 0), r * 0.64, CREAM * 0.74)


func _ham(p: Vector3) -> void:
	ball_sq(p + Vector3(0, 0.04, 0), Vector3(0.1, 0.075, 0.08), ROAST * 1.3)
	bar(p + Vector3(0.07, 0.05, 0.02), p + Vector3(0.16, 0.06, 0.04), 0.018, CREAM * 1.15)


func _loaf(p: Vector3, r: float) -> void:
	_under(p, r + 0.01)
	ball_sq(p + Vector3(0, 0.05, 0), Vector3(r, 0.08, r * 0.66), BREAD * 1.15)
	for i in 3:
		box(p + Vector3((i - 1) * r * 0.5, 0.125, 0), Vector3(0.012, 0.008, r * 0.34), BREAD * 1.7)


func _cheese(p: Vector3) -> void:
	_under(p, 0.13)
	lathe("m", p, [[0.13, 0.01], [0.13, 0.08]], 12, CHEESE * 0.7)
	disc_flat(p + Vector3(0, 0.08, 0), 0.13, CHEESE)
	box(p + Vector3(0.05, 0.084, 0.05), Vector3(0.045, 0.004, 0.045), CHEESE * 0.5)  # 도려낸 쐐기


func _mug(p: Vector3, full: bool) -> void:
	_under(p, 0.085)
	lathe("m", p, [[0.065, 0.0], [0.06, 0.16]], 8, PEWTER * 0.85)
	if full:
		lathe("m", p, [[0.068, 0.15], [0.068, 0.2]], 8, CREAM * 1.6)
		disc_flat(p + Vector3(0, 0.2, 0), 0.068, CREAM * 1.35)
	else:
		disc_flat(p + Vector3(0, 0.162, 0), 0.055, Color(0.08, 0.06, 0.05))
	bar(p + Vector3(0.06, 0.05, 0), p + Vector3(0.11, 0.05, 0), 0.014, PEWTER * 0.7)
	bar(p + Vector3(0.11, 0.05, 0), p + Vector3(0.11, 0.13, 0), 0.014, PEWTER * 0.7)


func _bottle(p: Vector3) -> void:
	_under(p, 0.08)
	lathe("m", p, [[0.06, 0.0], [0.065, 0.17], [0.025, 0.24], [0.025, 0.33]], 8, GREEN * 0.75)
	box(p + Vector3(0, 0.1, 0.062), Vector3(0.035, 0.04, 0.006), CREAM)


func _apple(p: Vector3) -> void:
	ball_sq(p + Vector3(0, 0.03, 0), Vector3(0.055, 0.055, 0.055), APPLE * 1.3)


func _spill(p: Vector3) -> void:
	disc_flat(p, 0.09, Color(0.2, 0.1, 0.05))
	bar(p + Vector3(-0.02, 0.05, 0), p + Vector3(0.13, 0.05, 0.03), 0.05, PEWTER * 0.85)


func _candle(p: Vector3, lit := true) -> void:
	_under(p, 0.09)
	lathe("m", p, [[0.085, 0.01], [0.08, 0.035], [0.03, 0.04]], 10, GOLD * 0.8)
	lathe("m", p, [[0.045, 0.03], [0.042, 0.24], [0.0, 0.245]], 8, CREAM * 1.45)
	if not lit:  # 불 없는 상(키트 그림에도 불이 없었다): 검은 심지만
		box(p + Vector3(0, 0.27, 0), Vector3(0.014, 0.03, 0.014), Color(0.05, 0.04, 0.04))
		return
	var f := p + Vector3(0, 0.25, 0.03)
	for w: Array in [[0.075, 0.3, Color(1.5, 0.5, 0.06)], [0.038, 0.17, Color(1.9, 1.35, 0.4)]]:  # 불꽃: 도트 두 겹. UV.y = 흔들리는 몫
		var z := Vector3(0, 0, 0.012 if float(w[0]) < 0.05 else 0.0)
		var l := f + Vector3(-float(w[0]), float(w[1]) * 0.35, 0) + z
		var r := f + Vector3(float(w[0]), float(w[1]) * 0.35, 0) + z
		_tri("flame", f + z, l, r, Vector3.BACK, w[2], w[2], w[2], Vector2(0, 0), Vector2(0, 0.3), Vector2(0, 0.3))
		_tri("flame", l, r, f + Vector3(0, float(w[1]), 0) + z, Vector3.BACK, w[2], w[2], w[2], Vector2(0, 0.3), Vector2(0, 0.3), Vector2(0, 1))


## 잔칫상: 양쪽 자리마다 접시·잔(먹다 만 자리·빈 자리도 있다 — 똑같이 줄지으면 무늬로 보인다), 가운데로 큰 음식
func _feast(hw: float, hd: float, h: float) -> void:
	_r.seed = seed_v + 11
	var n := 3 if hw < 1.0 else 5
	for s: float in [-1.0, 1.0]:
		for i in n:
			var p := Vector3(lerpf(-hw + 0.24, hw - 0.24, float(i) / (n - 1)) + _r.randf_range(-0.06, 0.06), h, s * (hd - 0.14) + _r.randf_range(-0.02, 0.02))
			match _r.randi() % 6:
				0: pass
				1: _mug(p, true)
				2: _plate(p, 0.095)
				3:
					_plate(p, 0.1)
					_apple(p + Vector3(0, 0.02, 0))
				4:
					_plate(p, 0.11)
					ball_sq(p + Vector3(0, 0.04, 0), Vector3(0.065, 0.035, 0.05), ROAST * 1.5)
				_:
					_under(p, 0.1)  # 죽 그릇
					lathe("m", p, [[0.05, 0.0], [0.09, 0.07]], 10, BREAD * 0.55)
					disc_flat(p + Vector3(0, 0.066, 0), 0.075, CHEESE * 0.6)
	var mid: Array = ["loaf", "candle", "ham"] if n == 3 else [["loaf", "jug", "candle", "ham", "cheese"], ["ham", "candle", "loaf", "cheese", "jug"], ["cheese", "loaf", "ham", "candle", "loaf"]][_r.randi() % 3]
	for i in mid.size():
		var p := Vector3(lerpf(-hw + 0.3, hw - 0.3, float(i) / (mid.size() - 1)) + _r.randf_range(-0.05, 0.05), h, _r.randf_range(-0.03, 0.03))
		match String(mid[i]):
			"loaf": _loaf(p, 0.15)
			"candle": _candle(p, false)
			"cheese": _cheese(p)
			"jug": _bottle(p)
			"ham":
				_plate(p, 0.17)
				_ham(p + Vector3(-0.02, 0.03, 0))

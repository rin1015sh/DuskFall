extends Control
## 판정 주사위(2026-12-28 다시 짬): 진짜 20면체가 화면 밖에서 굴러 들어와 튀기며 가운데에 멎는다. 유리·불리면 둘.
## 굴림은 규칙 쪽에서 이미 끝났다(Interact.visible_check) — 이 창은 그 눈이 앞면으로 오도록 거꾸로 셈해 굴려 보일 뿐이라 규칙 Dice를 건드리지 않는다.
## 그림: 면 20개를 돌려 원근으로 비추고 면마다 빛을 받는다(짙은 자수정 빛 수지 + 상앗빛 새긴 숫자). 3D 창 없이 _draw로만 — 웹·아이패드에서 가볍고 또렷하다.
## 굴러온 거리만큼 도는 각이 정해져 있어 미끄러지지 않는다(pose). 화면 전체를 덮는 층으로 두고 spot(멎을 자리)·radius를 정해 쓴다.
## rest(개수) 굴리기 전 · roll_many(눈들, 남길 것, 성공) → finished 신호. 누르면 skip(). instant = true면 바로 멎은 모습(시험·캡처).

const S := preload("res://scenes/ui/ui_style.gd")

signal finished

const DURATION := 1.75
const STOP := 0.8  # 이때 자리에 닿고, 남은 시간은 모서리로 흔들리다 멎는다
const DELAY := 0.14  # 둘째 주사위가 늦게 들어오는 만큼
const BOUNCES := [[0.0, 0.2, 1.5], [0.2, 0.42, 0.95], [0.42, 0.58, 0.45], [0.58, 0.69, 0.18], [0.69, 0.76, 0.06]]  # [뜸, 닿음, 높이(반지름 배)]
const CAM := 4.4  # 눈에서 주사위까지(반지름 배) — 작을수록 원근이 세다
const LIGHT := Vector3(-0.46, 0.62, 0.64)
const PHI := 1.618034
const VERTS := [Vector3(0, -1, -PHI), Vector3(-1, -PHI, 0), Vector3(-PHI, 0, -1), Vector3(0, -1, PHI), Vector3(-1, PHI, 0), Vector3(PHI, 0, -1),
	Vector3(0, 1, -PHI), Vector3(1, -PHI, 0), Vector3(-PHI, 0, 1), Vector3(0, 1, PHI), Vector3(1, PHI, 0), Vector3(PHI, 0, 1)]
## 면 n+1의 꼭짓점(바깥에서 보아 반시계). 숫자 자리는 흔한 20면체와 같고 마주 보는 두 면의 합은 21.
const FACES := [[9, 11, 10], [0, 7, 1], [4, 10, 6], [1, 3, 8], [3, 7, 11], [2, 8, 4], [5, 10, 11], [0, 2, 6], [4, 8, 9], [0, 6, 5],
	[3, 9, 8], [0, 5, 7], [3, 11, 9], [1, 8, 2], [5, 11, 7], [2, 4, 6], [5, 6, 10], [1, 7, 3], [4, 9, 10], [0, 1, 2]]

const DARK := Color(0.07, 0.04, 0.12)
const MID := Color(0.29, 0.18, 0.43)
const LIT := Color(0.80, 0.70, 0.93)
const EDGE := Color(0.93, 0.84, 0.72)
const NUM := Color(0.98, 0.94, 0.85)

var natural := 20
var success := true
var instant := false
var skipped := false  # 눌러서 건너뛰었다 — 뒤 셈도 건너뛴다
var spot := Vector2.ZERO  # 주사위(들) 가운데가 멎을 자리
var radius := 66.0
var dice: Array = []  # [{"n": 눈, "keep": bool, "from": 시작 자리, "bend": 휘는 자리, "at": 멎을 자리, "hit": 다음 튐}]
var _t := -1.0  # −1 = 굴리기 전
var _after := 0.0  # 멎은 뒤 흐른 시간
var _idle := 0.0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


## 굴리기 전: 20이 보이는 주사위가 가만히 떠 있다
func rest(count: int) -> void:
	dice.clear()
	_t = -1.0
	for i in count:
		dice.append({"n": 20, "keep": true, "at": _seat(i, count)})
	set_process(true)
	queue_redraw()


func roll(nat: int, ok: bool) -> void:
	roll_many([nat], 0, ok)


func roll_many(rolls: Array, keep: int, ok: bool) -> void:
	natural = int(rolls[keep])
	success = ok
	skipped = false
	_after = 0.0
	dice.clear()
	var full := size if size.x > 0.0 else Vector2(1280, 720)
	for i in rolls.size():
		var left := (i + randi() % 2 if rolls.size() == 1 else i) % 2 == 0
		var from := Vector2(-radius * 3.0 if left else full.x + radius * 3.0, full.y * randf_range(0.62, 0.95))
		var at := _seat(i, rolls.size())
		dice.append({"n": int(rolls[i]), "keep": i == keep, "at": at, "from": from, "hit": 0,
			"bend": Vector2(lerpf(from.x, at.x, 0.62), lerpf(from.y, at.y, 0.25))})
	_t = 0.0
	set_process(true)
	if instant:
		_t = total_time()
		_after = 1.0
		_land()
	queue_redraw()


func _seat(i: int, count: int) -> Vector2:
	return spot + Vector2((i - (count - 1) / 2.0) * radius * 2.25, 0.0)


## 자리가 바뀌면(창 크기) 멎을 자리도 옮긴다
func place(p: Vector2, r: float) -> void:
	spot = p
	radius = r
	for i in dice.size():
		dice[i]["at"] = _seat(i, dice.size())
	queue_redraw()


func total_time() -> float:
	return DURATION + DELAY * maxi(dice.size() - 1, 0)


func is_done() -> bool:
	return _t >= total_time()


func rolling() -> bool:
	return _t >= 0.0 and not is_done()


## 지금 앞(보는 쪽)으로 온 면의 숫자
func shown(i: int = -1) -> int:
	for k in dice.size():
		if (i < 0 and dice[k]["keep"]) or k == i:
			return facing((_pose(dice[k], k)["basis"]) as Basis)
	return 0


func skip() -> void:
	if not rolling():
		return
	skipped = true
	_t = total_time()
	_land()
	queue_redraw()


func _input(e: InputEvent) -> void:
	if rolling() and e is InputEventMouseButton and e.pressed and is_visible_in_tree():
		skip()
		get_viewport().set_input_as_handled()


func _process(d: float) -> void:
	if _t < 0.0:
		_idle += d
	elif is_done():
		_after += d
		if _after > 1.6:
			set_process(false)
	else:
		_t += d
		_taps()
		if is_done():
			_land()
	queue_redraw()


func _taps() -> void:
	for i in dice.size():
		var u := (_t - DELAY * i) / DURATION
		var hit: int = dice[i]["hit"]
		if hit < BOUNCES.size() and u >= float(BOUNCES[hit][1]):
			dice[i]["hit"] = hit + 1
			Sfx.play("dice_settle" if hit == BOUNCES.size() - 1 else "dice_tap", {"db": -2.5 * hit})


func _land() -> void:
	finished.emit()


# ---------- 셈 ----------

## 면 n의 바깥 방향·글자 위쪽(그 면의 첫 꼭짓점 쪽)
static func face_axes(n: int) -> Array:
	var f: Array = FACES[n - 1]
	var c: Vector3 = (VERTS[f[0]] + VERTS[f[1]] + VERTS[f[2]]) / 3.0
	return [c.normalized(), (VERTS[f[0]] - c).normalized(), c / (VERTS[0] as Vector3).length()]


## 눈 n이 앞으로 똑바로 선 자세. 아주 조금 숙여 윗면이 보이게 한다.
static func settle(n: int) -> Basis:
	var ax := face_axes(n)
	var local := Basis((ax[1] as Vector3).cross(ax[0]), ax[1], ax[0])
	return Basis(Vector3.RIGHT, 0.13) * Basis(Vector3.UP, -0.07) * local.transposed()


static func facing(b: Basis) -> int:
	var best := 0
	var top := -2.0
	for n in range(1, 21):
		var z: float = (b * (face_axes(n)[0] as Vector3)).z
		if z > top:
			top = z
			best = n
	return best


## 굴러오는 동안의 자리·높이·자세. u = 0(화면 밖) ~ 1(멎음). 남은 거리 ÷ 반지름만큼 되감은 각이라 바닥에 붙어 구른다.
static func pose(n: int, from: Vector2, bend: Vector2, at: Vector2, r: float, u: float) -> Dictionary:
	var v := clampf(u / STOP, 0.0, 1.0)
	var left := pow(1.0 - v, 1.85)  # 남은 거리의 비율
	var k := 1.0 - left
	var pos := from.lerp(bend, k).lerp(bend.lerp(at, k), k)
	var dir := (from.lerp(bend, k)).direction_to(bend.lerp(at, k))
	if dir == Vector2.ZERO:
		dir = bend.direction_to(at)
	var axis := Vector3(dir.y, dir.x, 0.0).normalized()  # 화면 앞 방향 × 나아가는 방향(화면 y는 아래로 자란다)
	var ang := -left * (from.distance_to(bend) + bend.distance_to(at)) / r
	if u > STOP:  # 모서리로 한 번 넘어갈 듯하다 돌아와 잦아든다
		var w := (u - STOP) / (1.0 - STOP)
		ang = 0.34 * sin(w * PI * 3.0) * pow(1.0 - w, 1.7)
	var h := 0.0
	for b: Array in BOUNCES:
		if u >= float(b[0]) and u < float(b[1]):
			var q := (u - float(b[0])) / (float(b[1]) - float(b[0]))
			h = 4.0 * q * (1.0 - q) * float(b[2])
	return {"pos": pos, "h": h, "basis": Basis(axis, ang) * settle(n)}


func _pose(d: Dictionary, i: int) -> Dictionary:
	if _t < 0.0:
		var a := _idle * 0.9 + i * 1.7
		return {"pos": d["at"], "h": 0.10 + 0.05 * sin(a * 1.6), "basis": Basis(Vector3.UP, 0.10 * sin(a)) * Basis(Vector3.RIGHT, 0.05 * cos(a * 0.8)) * settle(20)}
	if is_done():
		return {"pos": d["at"], "h": 0.0, "basis": settle(d["n"])}
	return pose(d["n"], d["from"], d["bend"], d["at"], radius, clampf((_t - DELAY * i) / DURATION, 0.0, 1.0))


# ---------- 그리기 ----------

func _draw() -> void:
	var done := is_done()
	for i in dice.size():
		var d: Dictionary = dice[i]
		var p := _pose(d, i)
		var fade := clampf(_after / 0.35, 0.0, 1.0) if done and not d["keep"] else 0.0
		var pop := 0.0
		if done and d["keep"]:
			pop = 0.10 * sin(clampf(_after / 0.28, 0.0, 1.0) * PI)
			_halo(p["pos"])
		_die(p, 1.0 + pop - 0.14 * fade, 1.0 - 0.62 * fade, _tint() if done and d["keep"] else Color.TRANSPARENT)


## 자연 20 금빛·자연 1 핏빛
func _tint() -> Color:
	var k := clampf(_after / 0.3, 0.0, 1.0)
	return Color(1.0, 0.70, 0.20, 0.80 * k) if natural == 20 else Color(0.90, 0.10, 0.07, 0.72 * k) if natural == 1 else Color.TRANSPARENT


## 멎는 순간 둘레로 번지는 빛. 20은 불티가 튄다.
func _halo(at: Vector2) -> void:
	var k := clampf(_after / 0.7, 0.0, 1.0)
	var col := Color(1.0, 0.8, 0.4) if natural == 20 else Color(0.9, 0.16, 0.1) if natural == 1 else Color(0.72, 0.6, 0.95)
	var strong := 1.0 if natural in [1, 20] else 0.45
	for r in 20:
		draw_circle(at, radius * (1.0 + r * 0.05), Color(col, 0.018 * strong * (1.0 - 0.45 * k)))
	if k < 1.0:
		draw_arc(at, radius * (1.0 + 1.1 * ease(k, 0.4)), 0, TAU, 64, Color(col, 0.7 * strong * (1.0 - k)), 3.0 * (1.0 - k) + 1.0, true)
	if natural == 20 and _after < 1.2:
		var q := _after / 1.2
		for i in 26:
			var a := i * 2.399963
			var far := radius * (1.0 + (0.7 + fmod(i * 0.618, 1.0) * 1.3) * ease(q, 0.35))
			var c := at + Vector2.from_angle(a) * far + Vector2(0, 46.0 * q * q)
			draw_circle(c, 2.6 * (1.0 - q) + 0.4, Color(1.0, 0.86, 0.5, 1.0 - q))


func _die(p: Dictionary, grow: float, alpha: float, tint: Color) -> void:
	var h: float = p["h"]
	var r := radius * grow * (1.0 + 0.13 * h)
	var ground: Vector2 = p["pos"]
	for i in 6:  # 바닥 그림자 — 뜰수록 멀고 흐리다
		_ellipse(ground + Vector2(radius * (0.10 + 0.34 * h), radius * (0.62 + 0.30 * h)), Vector2(1.0, 0.52) * radius * (1.05 - i * 0.12 + 0.12 * h), Color(0, 0, 0, 0.11 * alpha / (1.0 + 0.9 * h)))
	var at := ground - Vector2(0, radius * 0.55 * h)
	var b: Basis = p["basis"]
	var scale3 := 1.0 / (VERTS[0] as Vector3).length()
	var pts: Array = []
	var pv: Array = []
	for v: Vector3 in VERTS:
		var q := b * v * scale3
		pts.append(q)
		pv.append(at + Vector2(q.x, -q.y) * (CAM / (CAM - q.z)) * r)
	var front: Array = []
	for n in range(1, 21):
		var f: Array = FACES[n - 1]
		var c: Vector3 = (pts[f[0]] + pts[f[1]] + pts[f[2]]) / 3.0
		var nrm := c.normalized()
		if nrm.dot((Vector3(0, 0, CAM) - c).normalized()) > 0.0:
			front.append([c.z, n, c, nrm])
	front.sort_custom(func(x: Array, y: Array) -> bool: return x[0] < y[0])
	var sides := {}  # 모서리 → 보이는 면 수(하나뿐이면 둘레)
	var half := LIGHT.normalized() + Vector3(0, 0, 1)
	half = half.normalized()
	for row: Array in front:
		var f: Array = FACES[row[1] - 1]
		var nrm: Vector3 = row[3]
		var diff := maxf(0.0, nrm.dot(LIGHT.normalized()))
		var spec := pow(maxf(0.0, nrm.dot(half)), 26.0)
		var rim := pow(1.0 - clampf(nrm.z, 0.0, 1.0), 2.0)
		var corner := PackedVector2Array()
		var bevel := PackedColorArray()
		var inner := PackedVector2Array()
		var body := PackedColorArray()
		var mid := (pv[f[0]] + pv[f[1]] + pv[f[2]]) / 3.0 as Vector2
		for k: int in f:
			var vl := clampf((pts[k] as Vector3).dot(LIGHT.normalized()) * 0.5 + 0.5, 0.0, 1.0)  # 꼭짓점마다 다른 밝기 — 면 안에서 빛이 흐른다
			var lum := 0.02 + 0.52 * diff + 0.95 * (vl - 0.5)
			var col := DARK.lerp(MID, clampf(lum * 1.9, 0.0, 1.0)).lerp(LIT, clampf(lum * 1.7 - 0.85, 0.0, 1.0))
			col = col.lerp(Color(0.55, 0.36, 0.62), 0.28 * rim).lerp(Color.WHITE, 0.38 * spec * vl)
			if tint.a > 0.0:
				col = col.lerp(Color(tint, 1.0) * (0.42 + lum), tint.a)
			col.a = alpha
			corner.append(pv[k])
			bevel.append(Color(col.lerp(LIT, 0.20 + 0.35 * diff), alpha))
			inner.append(mid + (pv[k] - mid) * 0.90)
			body.append(col)
		draw_polygon(corner, bevel)
		draw_polygon(inner, body)
		for i in 3:
			var key := Vector2i(mini(f[i], f[(i + 1) % 3]), maxi(f[i], f[(i + 1) % 3]))
			sides[key] = int(sides.get(key, 0)) + 1
		if spec > 0.02:  # 빛이 미끄러지는 자리: 가장 밝은 꼭짓점에서 번지는 흰 결
			var hot: int = f[0]
			for k: int in f:
				if (pts[k] as Vector3).dot(LIGHT) > (pts[hot] as Vector3).dot(LIGHT):
					hot = k
			var sheen := PackedVector2Array()
			var fade := PackedColorArray()
			for k: int in f:
				sheen.append(mid + ((pv[k] if k == hot else (pv[k] as Vector2).lerp(pv[hot], 0.35)) - mid) * 0.90)
				fade.append(Color(1.0, 0.96, 1.0, (0.10 + 0.5 * spec) * alpha if k == hot else 0.0))
			draw_polygon(sheen, fade)
		_number(row[1], row[2], b, at, r, alpha * clampf((nrm.z - 0.12) * 2.6, 0.0, 1.0), diff)
	for key: Vector2i in sides:
		if sides[key] == 2:
			var up := clampf(((pts[key.x] + pts[key.y]) as Vector3).normalized().dot(LIGHT.normalized()), 0.0, 1.0)
			draw_line(pv[key.x], pv[key.y], Color(EDGE, alpha * (0.22 + 0.62 * up)), maxf(1.0, r * 0.022), true)
	for key: Vector2i in sides:
		if sides[key] == 1:
			draw_line(pv[key.x], pv[key.y], Color(0.05, 0.03, 0.07, alpha), r * 0.055, true)
			draw_line(pv[key.x], pv[key.y], Color(EDGE, alpha * 0.55), maxf(1.0, r * 0.018), true)


## 면에 새긴 숫자: 그 면의 기울기대로 눕힌다. 6·9는 밑줄.
func _number(n: int, c: Vector3, b: Basis, at: Vector2, r: float, alpha: float, lum: float) -> void:
	if alpha <= 0.02:
		return
	var ax := face_axes(n)
	var up: Vector3 = b * (ax[1] as Vector3)
	var right: Vector3 = b * (ax[1] as Vector3).cross(ax[0])
	var o := _flat(c, at, r)
	const E := 0.1
	var font := S.title_font()
	const PX := 64
	var unit := 0.50 * E * 10.0 / PX  # 글자 한 px의 길이(반지름 배)
	var xf := Transform2D((_flat(c + right * E, at, r) - o) / E * unit, (o - _flat(c + up * E, at, r)) / E * unit, o)
	var txt := str(n)
	var w := font.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, PX).x
	var base := Vector2(-w / 2.0, PX * 0.34)
	draw_set_transform_matrix(xf)
	draw_string(font, base + Vector2(-2.5, -2.5), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, PX, Color(0.03, 0.01, 0.06, alpha * 0.75))
	draw_string(font, base + Vector2(1.5, 1.5), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, PX, Color(1, 0.9, 0.85, alpha * 0.25))
	var col := Color(NUM.darkened(0.35 * (1.0 - clampf(lum * 1.5, 0.0, 1.0))), alpha)
	draw_string(font, base, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, PX, col)
	if n in [6, 9]:
		draw_rect(Rect2(-w * 0.42, PX * 0.46, w * 0.84, 5.0), col)
	draw_set_transform_matrix(Transform2D.IDENTITY)


static func _flat(q: Vector3, at: Vector2, r: float) -> Vector2:
	return at + Vector2(q.x, -q.y) * (CAM / (CAM - q.z)) * r


func _ellipse(c: Vector2, rad: Vector2, col: Color) -> void:
	var pts := PackedVector2Array()
	for i in 28:
		pts.append(c + Vector2(cos(TAU * i / 28.0) * rad.x, sin(TAU * i / 28.0) * rad.y))
	draw_colored_polygon(pts, col)

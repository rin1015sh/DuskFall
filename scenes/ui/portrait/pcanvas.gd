extends RefCounted
## 초상 도화지(2026-12-23 전면 개편): 64×64도트. 입체(타원체)를 쌓아 법선을 얻고, 캐릭터 인형(doll.gdshader)과 같은 7단 명암으로 칠한다.
## 좌표: 화면 x 오른쪽·y 아래·z 앞(보는 사람 쪽). 머리 좌표는 정면 기준이고 at()이 고개 돌림(yaw)·기울기(roll)를 넣어 화면으로 옮긴다.

const Style := preload("res://scenes/ui/portrait/pstyle.gd")
const N := 64
const COOL := Color(0.16, 0.18, 0.3)
const WARM := Color(1.0, 0.9, 0.7)
const SKIN := 0
const CLOTH := 1
const LEATHER := 2
const METAL := 3
const HAIR := 4
const FUR := 5

## 빛: 왼쪽 위 앞(맵·인형과 같은 쪽)
static var LIGHT := Vector3(-0.52, -0.56, 0.65).normalized()

var px := PackedColorArray()
var solid := PackedByteArray()  # 인물 화소(1) — 바탕과 구별
var origin := Vector2(34, 29)  # 머리 가운데
var yaw := deg_to_rad(20.0)
var roll := 0.0
var _cy := 1.0
var _sy := 0.0


func _init() -> void:
	px.resize(N * N)
	px.fill(Color(0, 0, 0, 0))
	solid.resize(N * N)


func pose(o: Vector2, yaw_deg: float, roll_deg: float) -> void:
	origin = o
	yaw = deg_to_rad(yaw_deg)
	roll = deg_to_rad(roll_deg)
	_cy = cos(yaw)
	_sy = sin(yaw)


## 머리 좌표 → 화면(x, y, 앞뒤 z). 얼굴은 화면 왼쪽을 본다.
func at(p: Vector3) -> Vector3:
	var x := p.x * _cy - p.z * _sy
	var z := p.x * _sy + p.z * _cy
	var v := Vector2(x, p.y).rotated(roll)
	return Vector3(origin.x + v.x, origin.y + v.y, z)


## 화면 겉면 점(머리 가운데에서 잰 x, y, z) → 정면 머리 좌표
func unrot(x: float, y: float, z: float) -> Vector3:
	var v := Vector2(x, y).rotated(-roll)
	return Vector3(v.x * _cy + z * _sy, v.y, -v.x * _sy + z * _cy)


func put(x: int, y: int, c: Color) -> void:
	if x >= 0 and y >= 0 and x < N and y < N:
		var i := y * N + x
		px[i] = c if c.a >= 0.99 else (Color(px[i].lerp(Color(c, 1.0), c.a), maxf(px[i].a, c.a)))
		solid[i] = 1


func get_px(x: int, y: int) -> Color:
	return px[clampi(y, 0, N - 1) * N + clampi(x, 0, N - 1)]


func image() -> Image:
	var im := Image.create(N, N, false, Image.FORMAT_RGBA8)
	for y in N:
		for x in N:
			im.set_pixel(x, y, px[y * N + x])
	return im


static func mul(c: Color, k: float) -> Color:
	return Color(minf(c.r * k, 1.0), minf(c.g * k, 1.0), minf(c.b * k, 1.0), 1.0)


## 재질별 7단(0 깊은 그늘 … 3 제 색 … 6 빛점)
static func ramp(c: Color, kind: int) -> Array:
	var r := _ramp(c, kind)
	return r if kind != SKIN and kind != HAIR else Style.tone(r, "tones" if kind == SKIN else "hair")


static func _ramp(c: Color, kind: int) -> Array:
	c.a = 1.0
	if kind == METAL:
		return [mul(c, 0.3).lerp(COOL, 0.4), mul(c, 0.46).lerp(COOL, 0.25), mul(c, 0.64).lerp(COOL, 0.1), mul(c, 0.82),
			mul(c, 1.02), mul(c, 1.2).lerp(Color(0.86, 0.9, 1.0), 0.18), mul(c, 1.4).lerp(Color(1.0, 0.97, 0.9), 0.55)]
	if kind == SKIN:
		var red := Color(0.5, 0.17, 0.17).lerp(c, 0.25)
		return [mul(c, 0.44).lerp(Color(0.28, 0.1, 0.2), 0.3), mul(c, 0.6).lerp(red, 0.24), mul(c, 0.79).lerp(red, 0.13), c,
			mul(c, 1.08).lerp(WARM, 0.07), mul(c, 1.15).lerp(WARM, 0.17), mul(c, 1.24).lerp(Color(1.0, 0.96, 0.86), 0.38)]
	var k := 1.0 if kind != HAIR else 1.25  # 머리카락은 밝고 어두운 폭이 넓다
	c = mul(c, 1.0 - 0.2 * clampf((c.get_luminance() - 0.62) / 0.3, 0.0, 1.0))  # 흰 머리·흰 천도 명암 자리를 남긴다
	return [mul(c, 0.38).lerp(COOL, 0.3), mul(c, 0.56).lerp(COOL, 0.2), mul(c, 0.78).lerp(COOL, 0.08), c,
		mul(c, 1.0 + 0.12 * k).lerp(WARM, 0.05), mul(c, 1.0 + 0.24 * k).lerp(WARM, 0.1 * k), mul(c, 1.0 + 0.36 * k).lerp(WARM, 0.2 * k)]


## 밝기 값(법선·빛) → 단
static func step(d: float, kind: int) -> int:
	match kind:
		SKIN:
			return 6 if d > 0.985 else (5 if d > 0.9 else (4 if d > 0.74 else (3 if d > 0.42 else (2 if d > 0.12 else (1 if d > -0.22 else 0)))))
		METAL:
			return 6 if d > 0.95 else (5 if d > 0.82 else (4 if d > 0.66 else (3 if d > 0.44 else (2 if d > 0.2 else (1 if d > -0.1 else 0)))))
	return 6 if d > 0.97 else (5 if d > 0.86 else (4 if d > 0.7 else (3 if d > 0.42 else (2 if d > 0.14 else (1 if d > -0.18 else 0)))))


## 타원체 묶음 → 겉면(부드럽게 이은 법선·깊이). balls = [[머리 좌표, 반지름, (붙는 정도 k)]…], head = false면 화면 좌표 그대로
## 돌려주는 값: {i: [법선, z]}
func surface(balls: Array, head := true, soft := 0.55) -> Dictionary:
	var hit := {}
	var b2: Array = []
	for b: Array in balls:
		var p: Vector3 = at(b[0]) if head else b[0]
		b2.append([p, b[1]])
	for b: Array in b2:
		var p: Vector3 = b[0]
		var r: Vector3 = b[1]
		for y in range(maxi(0, floori(p.y - r.y)), mini(N, ceili(p.y + r.y) + 1)):
			var ny := (y + 0.5 - p.y) / r.y
			for x in range(maxi(0, floori(p.x - r.x)), mini(N, ceili(p.x + r.x) + 1)):
				var nx := (x + 0.5 - p.x) / r.x
				var q := 1.0 - nx * nx - ny * ny
				if q <= 0.0:
					continue
				var nz := sqrt(q)
				var z := p.z + nz * r.z
				var n := Vector3(nx / r.x, ny / r.y, nz / r.z).normalized()
				var i := y * N + x
				if not hit.has(i):
					hit[i] = [n, z, 1.0]
				else:
					var h: Array = hit[i]
					# 앞선 면이 이기되 깊이가 가까우면 법선을 섞는다(살이 이어진다)
					var w := 1.0 / (1.0 + exp(clampf((float(h[1]) - z) / soft, -30.0, 30.0)))
					h[0] = ((h[0] as Vector3) * (1.0 - w) + n * w)
					h[1] = maxf(h[1], z)
	for i: int in hit:
		hit[i][0] = (hit[i][0] as Vector3).normalized()
	return hit


## 법선을 이웃과 고르게(살갗의 단 경계가 점으로 부서지지 않는다)
static func smooth(surf: Dictionary, times := 2) -> void:
	for t in times:
		var old := {}
		for i: int in surf:
			old[i] = surf[i][0]
		for i: int in surf:
			var n: Vector3 = old[i] * 2.0
			for j: int in [i - 1, i + 1, i - N, i + N]:
				if old.has(j):
					n += old[j]
			surf[i][0] = n.normalized()


## 겉면을 칠한다. mod(x, y, 법선, z) → 밝기에 더할 값(없으면 0), INF면 그 화소는 비움
func fill(surf: Dictionary, r: Array, kind: int, mod := Callable()) -> void:
	for i: int in surf:
		var n: Vector3 = surf[i][0]
		var d := n.dot(LIGHT)
		if mod.is_valid():
			var m: float = mod.call(i % N, i / N, n, float(surf[i][1]))
			if m == INF:
				continue
			d += m
		px[i] = r[step(d, kind)]
		solid[i] = 1


## 가닥(굽은 띠): a → b → c 이차 곡선, 폭 w0 → w1. 옆으로 둥근 단면 + 길이 방향 빛 띠. ring = 빛 띠 자리(0~1, 음수 없음)
func lock(a: Vector2, b: Vector2, c: Vector2, w0: float, w1: float, r: Array, bias := 0.0, ring := -1.0, belly := 0.35) -> void:
	var L := a.distance_to(b) + b.distance_to(c)
	var steps := maxi(4, int(L * 1.6))
	var best := {}
	for s in steps + 1:
		var t := float(s) / steps
		var p := a.lerp(b, t).lerp(b.lerp(c, t), t)
		var tan2 := (b - a).lerp(c - b, t)
		if tan2.length() < 0.01:
			continue
		tan2 = tan2.normalized()
		var side := Vector2(-tan2.y, tan2.x)
		var w := lerpf(w0, w1, t) + sin(t * PI) * w0 * belly
		var hw := maxf(w * 0.5, 0.45)
		for y in range(floori(p.y - hw - 1), ceili(p.y + hw + 1) + 1):
			for x in range(floori(p.x - hw - 1), ceili(p.x + hw + 1) + 1):
				var q := Vector2(x + 0.5, y + 0.5) - p
				if absf(q.dot(tan2)) > 0.9:
					continue
				var u := q.dot(side) / hw
				if absf(u) > 1.0:
					continue
				var n := Vector3(side.x * u * 0.8, side.y * u * 0.8, sqrt(maxf(0.0, 1.0 - u * u * 0.64)))
				var d := n.dot(LIGHT) + bias
				if ring >= 0.0:
					d += 0.32 * maxf(0.0, 1.0 - absf(t - ring) / 0.16)
				d -= 0.28 * maxf(0.0, t - 0.6) / 0.4
				var k := Vector2i(x, y)
				if not best.has(k) or absf(u) < best[k][0]:
					best[k] = [absf(u), d]
	for k: Vector2i in best:
		put(k.x, k.y, r[step(best[k][1], HAIR)])


## 화소 한 단 어둡게(그림자 떨구기)
func shade(x: int, y: int, k: float, tint := COOL) -> void:
	if x >= 0 and y >= 0 and x < N and y < N and solid[y * N + x] == 1:
		var c := px[y * N + x]
		px[y * N + x] = Color(mul(c, k).lerp(tint, (1.0 - k) * 0.3), c.a)


static func h1(x: float) -> float:
	var v := sin(x * 91.17 + 4.7) * 43758.5453
	return v - floorf(v)


static func _hex(v: Variant, def: String) -> Color:
	var s := str(v) if v != null else ""
	return Color(s) if s.begins_with("#") else Color(def)

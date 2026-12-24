extends "res://scenes/battle/mover_meshes.gd"
## 지성소를 가득 채운 잠든 여신 석상(올루네 사원 — 2026-12-24 스테이지 개별화). map_movers "custom" {"file": "goddess_mesh", "fn": "face" | "arm"}가 부른다.
## 얼굴은 뒤로 젖혀 카메라를 마주 본다. 명암은 넓은 단 셋 — 잔 음영 없이 눈·눈썹·입술 선만 짙게(먹선 화풍).

const MARBLE := Color(0.5, 0.49, 0.42)
const SHADE := Color(0.2, 0.22, 0.23)
const DEEP := Color(0.045, 0.05, 0.06)
const GOLD := Color(0.6, 0.38, 0.12)
const TILT := 0.9  # 얼굴이 뒤로 젖혀진 각(라디안)

var _up := Vector3(0, cos(TILT), -sin(TILT))
var _out := Vector3(0, sin(TILT), cos(TILT))


static func _g(d: float, w: float) -> float:
	return exp(-d * d / (w * w))


## 얼굴 겉면의 앞으로 나온 정도(x: -1~1 오른쪽+, y: -1 턱 ~ 1 이마)
func _depth(x: float, y: float, open: bool) -> float:
	var nx := x / (1.0 - 0.16 * smoothstep(-0.05, -1.0, y))  # 아래로 갈수록 갸름
	var d := sqrt(maxf(0.0, 1.0 - nx * nx * 0.92 - y * y * 0.86)) * 0.78
	d += 0.2 * _g(x, 0.1) * smoothstep(0.34, -0.1, y) * smoothstep(-0.24, -0.16, y)  # 코
	d += 0.05 * _g(x, 0.17) * _g(y + 0.13, 0.06)
	for s: float in [-1.0, 1.0]:
		var ex := absf(x - 0.36 * s)
		d -= 0.1 * _g(ex, 0.22) * _g(y - 0.16, 0.13)
		d += (0.05 if open else 0.085) * _g(ex, 0.16) * _g(y - 0.14, 0.075)  # 눈두덩
	d += 0.05 * _g(x, 0.17) * _g(y + 0.42, 0.045) + 0.06 * _g(x, 0.14) * _g(y + 0.53, 0.05)  # 두 입술
	return d


func _paint(x: float, y: float, n: Vector3, open: bool) -> Color:
	var l := n.dot(Vector3(-0.42, 0.76, 0.5))
	var c := MARBLE
	if l < 0.42:
		c = SHADE
	elif l < 0.68:
		c = MARBLE.lerp(SHADE, 0.42)
	for s: float in [-1.0, 1.0]:
		var q := (x - 0.36 * s) / 0.215
		if absf(q) < 1.0:
			var low := 0.105 - 0.05 * (1.0 - q * q)  # 감은 눈: 아래로 휜 속눈썹 선
			if open:
				var hi := 0.105 + 0.075 * (1.0 - q * q)
				var lo2 := 0.105 - 0.045 * (1.0 - q * q)
				if y < hi and y > lo2:
					c = Color(1.5, 1.2, 0.62) if absf(q) < 0.36 else Color(1.2, 1.08, 0.82)
				if absf(y - hi) < 0.018:
					c = DEEP
			elif absf(y - low) < 0.02:
				c = DEEP
			if absf(y - 0.33 - 0.05 * (1.0 - q * q)) < 0.018:
				c = c.lerp(DEEP, 0.55)  # 눈썹
			if absf(q + 0.25 * s) < 0.07 and y < low - 0.03 and y > -0.62:
				c = c.lerp(GOLD, 0.6)  # 금으로 메운 눈물 자국
	if absf(x) < 0.21 and absf(y + 0.475 - 0.03 * (x / 0.21) * (x / 0.21)) < 0.022:
		c = c.lerp(DEEP, 0.72)
	elif absf(x) < 0.12 and absf(y + 0.6) < 0.025:
		c = c.lerp(SHADE, 0.7)  # 아랫입술 그늘
	return c


func face(d: Dictionary) -> void:
	var r := float(d.get("r", 2.0))
	var open := bool(d.get("open", false))
	var nx := 40
	var ny := 52
	var pt := func(i: int, j: int) -> Vector3:
		var x := lerpf(-1.0, 1.0, float(i) / nx)
		var y := lerpf(-1.12, 1.12, float(j) / ny)
		return Vector3(x * r * 0.8, 0, 0) + _up * y * r + _out * _depth(x, y, open) * r * 0.85
	for j in ny:
		for i in nx:
			var x := lerpf(-1.0, 1.0, (i + 0.5) / nx)
			var y := lerpf(-1.12, 1.12, (j + 0.5) / ny)
			var w := 1.0 - 0.16 * smoothstep(-0.05, -1.0, y)
			if x * x / (w * w) * 0.92 + y * y * 0.86 > 0.99:
				continue
			var a: Vector3 = pt.call(i, j)
			var b: Vector3 = pt.call(i + 1, j)
			var c: Vector3 = pt.call(i + 1, j + 1)
			var e: Vector3 = pt.call(i, j + 1)
			var n := (b - a).cross(e - a).normalized()
			if n.dot(_out) < 0.0:
				n = -n
			_flat4(a, b, c, e, _paint(x, y, n, open))
	_veil(r)
	if open:
		for s: float in [-1.0, 1.0]:
			halo(Vector3(0.36 * s * r * 0.8, 0, 0) + _up * 0.12 * r + _out * r * 0.8, r * 0.42, Color(1.0, 0.78, 0.4, 0.4))


## 색을 그대로 쓰는 네모(면 명암을 스스로 정했을 때)
func _flat4(a: Vector3, b: Vector3, c: Vector3, e: Vector3, col: Color) -> void:
	var st := _st("m")
	for v: Vector3 in [a, b, c, a, c, e]:
		st.set_normal(Vector3.UP)
		st.set_color(col)
		st.set_uv(Vector2.ZERO)
		st.add_vertex(v)


## 머리쓰개와 양옆으로 흘러내린 옷 주름
func _veil(r: float) -> void:
	var n := 48
	# [안쪽 배율, 바깥 배율, 안쪽 앞뒤, 바깥 앞뒤, 밝기]: 얼굴 둘레 그늘 → 접힌 테두리 → 뒤로 넘어가는 천
	for ring: Array in [[0.92, 1.1, 0.02, 0.2, 0.3], [1.1, 1.2, 0.2, 0.42, 1.12], [1.2, 1.4, 0.42, 0.2, 0.86], [1.4, 1.62, 0.2, -0.35, 0.58]]:
		for i in n:
			var a0 := lerpf(-0.95, PI + 0.95, float(i) / n)
			var a1 := lerpf(-0.95, PI + 0.95, float(i + 1) / n)
			var p := func(a: float, k: float, o: float) -> Vector3:
				var y := sin(a)
				var w := 0.8 * k * (1.0 - 0.1 * smoothstep(-0.05, -1.0, y)) * (1.0 + 0.22 * maxf(0.0, -y) * (k - 0.9) * 3.0)
				return Vector3(cos(a) * r * w, 0, 0) + _up * y * r * k * 1.06 + _out * r * o
			var f := (0.8 if i % 5 == 0 else 1.0) * float(ring[4])
			_flat4(p.call(a0, ring[0], ring[2]), p.call(a1, ring[0], ring[2]), p.call(a1, ring[1], ring[3]), p.call(a0, ring[1], ring[3]), MARBLE * f * (0.95 - 0.16 * cos(a0) + 0.08 * sin(a0)))
	# 이마 띠(지평선에 걸린 해)
	for i in 18:
		var x0 := lerpf(-0.62, 0.62, i / 18.0)
		var x1 := lerpf(-0.62, 0.62, (i + 1) / 18.0)
		var q := func(x: float, y: float) -> Vector3: return Vector3(x * r * 0.8, 0, 0) + _up * y * r + _out * (_depth(x, y, false) + 0.03) * r * 0.85
		_flat4(q.call(x0, 0.7 - x0 * x0 * 0.2), q.call(x1, 0.7 - x1 * x1 * 0.2), q.call(x1, 0.8 - x1 * x1 * 0.2), q.call(x0, 0.8 - x0 * x0 * 0.2), GOLD * (1.0 if i % 3 else 0.8))
	for i in 9:
		var a := PI * i / 9.0
		var b := PI * (i + 1) / 9.0
		var o := _up * 0.78 * r + _out * (_depth(0.0, 0.78, false) + 0.07) * r * 0.85
		_flat4(o, o + (Vector3.RIGHT * cos(a) + _up * sin(a)) * r * 0.2, o + (Vector3.RIGHT * cos(b) + _up * sin(b)) * r * 0.2, o, GOLD * (1.15 if i % 2 else 0.95))
	# 어깨에서 바닥까지 떨어지는 옷 주름: 바깥으로 갈수록 낮다
	for s: float in [-1.0, 1.0]:
		var m := 22
		for i in m:
			var top := func(t: float) -> Vector3: return Vector3(s * (0.62 * r + t * 2.7), lerpf(-0.35, -1.5, pow(t, 0.8)) * r, 0.5 - 0.5 * t)
			var foot := func(t: float) -> Vector3: return Vector3(s * (0.7 * r + t * 3.0), -2.05 * r + 0.4, 0.72 - 0.4 * t + 0.07 * sin(t * m * 2.1))
			var t0 := float(i) / m
			var t1 := float(i + 1) / m
			var k: float = [0.5, 0.86, 1.05, 0.78][i % 4]
			_flat4(top.call(t0), top.call(t1), foot.call(t1), foot.call(t0), MARBLE * k * (0.95 if s < 0.0 else 0.8))


## 바닥에 놓인 팔뚝과 위로 편 손(남쪽으로 뻗음). side -1 서쪽·1 동쪽, len 칸
func arm(d: Dictionary) -> void:
	var s := float(d.get("side", 1.0))
	var ln := float(d.get("len", 5.4))
	var n := 20
	var m := 14
	var prof := func(t: float) -> float: return lerpf(1.02, 0.62, smoothstep(0.0, 0.92, t)) + 0.05 * sin(t * 9.0)
	for j in m:
		var t0 := float(j) / m
		var t1 := float(j + 1) / m
		for i in n:
			var a0 := PI * i / n
			var a1 := PI * (i + 1) / n
			var p := func(a: float, t: float) -> Vector3:
				var q: float = prof.call(t) * (1.0 + 0.06 * sin(a * 9.0 + t * 1.6) * (1.0 - 0.5 * t))
				return Vector3(cos(a) * q, sin(a) * q * 0.95, t * ln)
			var l := sin((a0 + a1) * 0.5) * 0.75 + cos((a0 + a1) * 0.5) * -0.4
			var fold := 0.72 if i % 4 == 0 else 1.0  # 길게 감기는 옷 주름
			var c := MARBLE if l > 0.62 else (MARBLE.lerp(SHADE, 0.5) if l > 0.2 else SHADE)
			_flat4(p.call(a0, t0), p.call(a1, t0), p.call(a1, t1), p.call(a0, t1), c * fold)
	# 소매 끝 금띠
	for i in n:
		var a0 := PI * i / n
		var a1 := PI * (i + 1) / n
		var e := func(a: float, z: float) -> Vector3: return Vector3(cos(a) * 0.68, sin(a) * 0.64, z)
		_flat4(e.call(a0, ln - 0.34), e.call(a1, ln - 0.34), e.call(a1, ln), e.call(a0, ln), GOLD * (0.7 + 0.35 * sin(a0)))
	# 손바닥과 손가락(살짝 오므림)
	var pc := Vector3(0, 0.28, ln + 0.62)
	_lump(pc, Vector3(0.6, 0.24, 0.72), 1.0)
	for f in 4:
		var fx := lerpf(-0.45, 0.45, f / 3.0)
		var fl: float = [0.62, 0.78, 0.74, 0.54][f if s > 0.0 else 3 - f]
		var a := Vector3(fx, 0.3, ln + 1.18)
		var b := a + Vector3(fx * 0.12, 0.1, fl * 0.62)
		var c := b + Vector3(0, 0.34, fl * 0.32)
		_finger(a, b, 0.15)
		_finger(b, c, 0.13)
	var ta := Vector3(-0.55 * s, 0.32, ln + 0.45)
	_finger(ta, ta + Vector3(-0.32 * s, 0.22, 0.4), 0.16)
	_finger(ta + Vector3(-0.32 * s, 0.22, 0.4), ta + Vector3(-0.24 * s, 0.5, 0.66), 0.13)


func _finger(a: Vector3, b: Vector3, r: float) -> void:
	var ax := (b - a).normalized()
	var u := ax.cross(Vector3.RIGHT if absf(ax.x) < 0.7 else Vector3.UP).normalized()
	var v := ax.cross(u).normalized()
	for i in 8:
		var a0 := TAU * i / 8.0
		var a1 := TAU * (i + 1) / 8.0
		var o0 := (u * cos(a0) + v * sin(a0)) * r
		var o1 := (u * cos(a1) + v * sin(a1)) * r
		var mid := (o0 + o1).normalized()
		var l := mid.dot(Vector3(-0.42, 0.76, 0.5))
		var c := MARBLE if l > 0.35 else (MARBLE.lerp(SHADE, 0.6) if l > -0.2 else SHADE * 0.85)
		_flat4(a + o0, a + o1, b + o1 * 0.92, b + o0 * 0.92, c)
		_flat4(b, b + o0 * 0.92, b + ax * r * 0.55 + (o0 + o1) * 0.25, b + o1 * 0.92, c)


func _lump(o: Vector3, r: Vector3, k: float) -> void:
	for j in 8:
		for i in 14:
			var p := func(a: float, b: float) -> Vector3: return o + Vector3(cos(a) * sin(b) * r.x, cos(b) * r.y, sin(a) * sin(b) * r.z)
			var a0 := TAU * i / 14.0
			var a1 := TAU * (i + 1) / 14.0
			var b0 := PI * j / 8.0
			var b1 := PI * (j + 1) / 8.0
			var n := Vector3(cos(a0) * sin(b0), cos(b0) * 1.6, sin(a0) * sin(b0)).normalized()
			var l := n.dot(Vector3(-0.42, 0.76, 0.5))
			_flat4(p.call(a0, b0), p.call(a1, b0), p.call(a1, b1), p.call(a0, b1), (MARBLE if l > 0.45 else (MARBLE.lerp(SHADE, 0.5) if l > 0.1 else SHADE)) * k)

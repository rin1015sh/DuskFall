extends "res://scenes/battle/furniture_mesh.gd"
## 땅에 붙은 입체 소품(2026-12-29 — 사용자: 계단·나무 뿌리가 평면이고 땅에 박힌 느낌이 없다): 돌계단(오르막·내리막), 나무 밑동.
## scenes/kit/solid_props.gd TABLE이 부른다.

const STONES := {"": Color(0.36, 0.35, 0.33), "amber": Color(0.42, 0.36, 0.27), "marsh": Color(0.29, 0.33, 0.31), "evening": Color(0.36, 0.35, 0.41), "noon": Color(0.47, 0.42, 0.32),
	"royal": Color(0.44, 0.42, 0.38), "debt": Color(0.31, 0.28, 0.27), "snow": Color(0.4, 0.43, 0.47), "gnomon": Color(0.38, 0.34, 0.28), "tide": Color(0.3, 0.36, 0.36)}


## 돌 하나: 모서리를 죽인 네모돌(윗면 밝고 앞면 어둡다)
func _ashlar(c: Vector3, e: Vector3, col: Color) -> void:
	var b := minf(0.045, minf(e.x, minf(e.y, e.z)) * 0.5)
	var y := c.y + e.y
	var t := [Vector3(c.x - e.x + b, y, c.z - e.z + b), Vector3(c.x + e.x - b, y, c.z - e.z + b), Vector3(c.x + e.x - b, y, c.z + e.z - b), Vector3(c.x - e.x + b, y, c.z + e.z - b)]
	var s := [Vector3(c.x - e.x, y - b, c.z - e.z), Vector3(c.x + e.x, y - b, c.z - e.z), Vector3(c.x + e.x, y - b, c.z + e.z), Vector3(c.x - e.x, y - b, c.z + e.z)]
	_quad("m", t[0], t[1], t[2], t[3], Vector3.UP, [col * 1.16, col * 1.1, col * 1.22, col * 1.26])
	var ns := [Vector3(0, 0, -1), Vector3(1, 0, 0), Vector3(0, 0, 1), Vector3(-1, 0, 0)]
	var ks := [0.6, 0.62, 0.78, 0.92]
	for i in 4:
		var j := (i + 1) % 4
		_quad1("m", t[i], t[j], s[j], s[i], ns[i] + Vector3.UP, col * (1.32 if i == 2 else 1.1))
		var a: Vector3 = s[i]
		var d: Vector3 = s[j]
		_quad("m", a, d, Vector3(d.x, c.y - e.y, d.z), Vector3(a.x, c.y - e.y, a.z), ns[i], [col * float(ks[i]), col * float(ks[i]), col * float(ks[i]) * 0.72, col * float(ks[i]) * 0.72])


## 오르막 돌계단: 돌마다 크기·색이 다른 디딤 여섯 + 양옆 낮은 담(기둥 머리) + 위 어둠으로 이어지는 문틀 · worn = 이 빠지고 이끼 낀 것
func steps_up(v: String, o: Dictionary) -> void:
	_begin(o)
	var st: Color = STONES.get(theme, STONES[""])
	var worn := v != "stone"
	var n := 6
	var hw := 0.5
	for i in n:
		var z := 0.42 - 0.15 * i
		var h := 0.17 * (i + 1)
		var x := -hw
		while x < hw - 0.02:
			var w := minf(_r.randf_range(0.28, 0.6), hw - x)
			if hw - x - w < 0.16:
				w = hw - x
			var c := st * _r.randf_range(0.84, 1.1) * (0.92 + 0.05 * i)
			if not (worn and _r.randf() < 0.1 and i > 0):
				_ashlar(Vector3(x + w * 0.5, h * 0.5, z + _r.randf_range(-0.015, 0.015)), Vector3(w * 0.5 - 0.008, h * 0.5 - (_r.randf_range(0.0, 0.03) if worn else 0.0), 0.1), c)
			x += w
		if worn and _r.randf() < 0.6:
			ball_sq(Vector3(_r.randf_range(-0.4, 0.4), h, z + 0.05), Vector3(_r.randf_range(0.07, 0.16), 0.03, 0.05), Color(0.17, 0.24, 0.1))
	for s: float in [-1.0, 1.0]:  # 옆담: 계단을 따라 층층이
		for i in 3:
			var h := 0.34 + 0.34 * i
			_ashlar(Vector3(s * (hw + 0.1), h * 0.5, 0.36 - 0.3 * i), Vector3(0.1, h * 0.5, 0.15), st * _r.randf_range(0.74, 0.95))
		_ashlar(Vector3(s * (hw + 0.1), 0.3, 0.56), Vector3(0.13, 0.3, 0.1), st * 0.95)
		ball(Vector3(s * (hw + 0.1), 0.68, 0.56), 0.1, st * 1.05)
	_quad1("m", Vector3(-hw, 1.02, -0.42), Vector3(hw, 1.02, -0.42), Vector3(hw, 1.75, -0.44), Vector3(-hw, 1.75, -0.44), Vector3(0, 0, 1), st * 0.13)  # 위로 이어지는 어둠
	for s: float in [-1.0, 1.0]:
		_ashlar(Vector3(s * (hw + 0.07), 1.35, -0.42), Vector3(0.09, 0.42, 0.09), st * 0.86)
	_ashlar(Vector3(0, 1.82, -0.42), Vector3(hw + 0.2, 0.1, 0.11), st)
	for i in 5:  # 발치 자갈
		ball_sq(Vector3(_r.randf_range(-0.75, 0.75), 0.02, _r.randf_range(0.55, 0.75)), Vector3(0.07, 0.045, 0.06) * _r.randf_range(0.6, 1.3), st * _r.randf_range(0.7, 1.1))


## 내리막 돌계단: 돌테 두른 구멍 — 남쪽 턱은 낮고 북쪽으로 갈수록 어두워지는 디딤
func steps_down(_v: String, o: Dictionary) -> void:
	_begin(o)
	var st: Color = STONES.get(theme, STONES[""])
	var hw := 0.52
	_quad1("m", Vector3(-hw, 0.012, -0.5), Vector3(hw, 0.012, -0.5), Vector3(hw, 0.012, 0.42), Vector3(-hw, 0.012, 0.42), Vector3.UP, st * 0.13)
	for i in 6:  # 내려갈수록 좁고 어둡게 그린 디딤(바닥 밑은 땅에 가리니 눈속임으로)
		var k := 1.0 - i / 6.0
		var z := 0.36 - 0.135 * i
		var w := hw - 0.025 * i
		var c := st * (0.2 + 0.97 * k * k)
		_quad1("m", Vector3(-w, 0.016 + 0.001 * i, z - 0.085), Vector3(w, 0.016 + 0.001 * i, z - 0.085), Vector3(w, 0.016 + 0.001 * i, z), Vector3(-w, 0.016 + 0.001 * i, z), Vector3.UP, c)
		_quad1("m", Vector3(-w, 0.018 + 0.001 * i, z - 0.018), Vector3(w, 0.018 + 0.001 * i, z - 0.018), Vector3(w, 0.018 + 0.001 * i, z), Vector3(-w, 0.018 + 0.001 * i, z), Vector3.UP, c * 1.35)
	for s: float in [-1.0, 1.0]:
		var z := -0.55
		while z < 0.45:
			var l := _r.randf_range(0.22, 0.36)
			_ashlar(Vector3(s * (hw + 0.09), 0.1, z + l * 0.5), Vector3(0.1, 0.12, l * 0.5 - 0.008), st * _r.randf_range(0.82, 1.08))
			z += l
	var x := -hw - 0.19
	while x < hw + 0.18:
		var l := minf(_r.randf_range(0.25, 0.42), hw + 0.19 - x)
		_ashlar(Vector3(x + l * 0.5, 0.17, -0.58), Vector3(l * 0.5 - 0.008, 0.19, 0.1), st * _r.randf_range(0.85, 1.1))
		x += l


## 나무 밑동: 줄기에서 사방으로 뻗다 땅속으로 파고드는 뿌리 + 밀려 올라온 흙 + 자갈. v = 줄기 색(html), opts soil 흙 색·k 크기
func tree_foot(v: String, o: Dictionary) -> void:
	_begin(o)
	var bark := Color.from_string(v, Color(0.24, 0.15, 0.1))
	var soil := _c(o.get("soil"), Color(0.16, 0.12, 0.07))
	var k := float(o.get("k", 1.0))
	xf = Transform3D(Basis(), Vector3(0, 0, 0.3)) * xf  # 원점 = 줄기 발
	_heap_ring(0.46 * k, 0.11 * k, soil)
	var n := 6
	for i in n:
		var a := lerpf(-0.35, PI + 0.35, float(i) / (n - 1)) + _r.randf_range(-0.16, 0.16)  # 보이는 남쪽 반
		_root(Vector3(cos(a) * 0.1, 0.27, 0.02 + sin(a) * 0.04) * k, a, _r.randf_range(0.42, 0.86) * k, _r.randf_range(0.055, 0.085) * k, bark * _r.randf_range(0.82, 1.12))
	for i in 3:
		var a := _r.randf_range(0.0, PI)
		ball_sq(Vector3(cos(a) * 0.55, 0.02, sin(a) * 0.4) * k, Vector3(0.07, 0.05, 0.06) * _r.randf_range(0.6, 1.2), Color(0.3, 0.3, 0.28))


func _root(from: Vector3, a: float, ln: float, r: float, bark: Color) -> void:
	var prev := from
	var pr := r * 1.5
	var bend := _r.randf_range(-0.8, 0.8)
	for i in 5:
		var t := (i + 1) / 5.0
		var d := Vector3(cos(a + bend * t), 0, sin(a + bend * t))
		var q := from + d * ln * t
		q.y = from.y * pow(1.0 - t, 1.7) + 0.05 * (1.0 - t) - 0.03 * t
		var r1 := r * (1.35 - 1.1 * t)
		var u := (q - prev).cross(Vector3.UP).normalized()
		var w := Vector3.UP
		var ring := [u, (u + w).normalized(), (w - u).normalized(), -u]
		for j in 3:
			var c: Color = bark * float([1.15, 1.35, 0.85][j])
			_quad1("m", prev + ring[j] * pr, prev + ring[j + 1] * pr, q + ring[j + 1] * r1, q + ring[j] * r1, ring[j] + ring[j + 1], c)
		prev = q
		pr = r1


## 줄기 둘레에 솟은 흙: 둘레가 들쭉날쭉하고 바깥은 땅속으로 꺼진다
func _heap_ring(r: float, h: float, col: Color) -> void:
	var n := 12
	var nz := []
	for i in n + 1:
		nz.append(_r.randf_range(0.72, 1.3))
	for i in n:
		var a := lerpf(-0.6, PI + 0.6, float(i) / n)
		var b := lerpf(-0.6, PI + 0.6, float(i + 1) / n)
		var p0 := Vector3(0, h * 1.1, 0)
		var m0 := Vector3(cos(a) * r * 0.6, h * 0.8, sin(a) * r * 0.55)
		var m1 := Vector3(cos(b) * r * 0.6, h * 0.8, sin(b) * r * 0.55)
		var e0 := Vector3(cos(a) * r * nz[i], -0.02, sin(a) * r * 0.85 * nz[i])
		var e1 := Vector3(cos(b) * r * nz[i + 1], -0.02, sin(b) * r * 0.85 * nz[i + 1])
		var lit := 1.0 - 0.28 * cos(a)
		_tri("m", p0, m0, m1, Vector3.UP, col * 1.15, col * 1.15 * lit, col * 1.15 * lit)
		_quad("m", m0, m1, e1, e0, Vector3(cos(a), 1.0, sin(a)), [col * lit * 1.1, col * lit * 1.1, col * lit * 0.8, col * lit * 0.8])


## 파고든 구멍(기어 들어가는 굴 어귀): 검은 속 + 둘레에 파낸 흙과 돌, 한쪽 턱의 뿌리
func dug_hole(_v: String, o: Dictionary) -> void:
	_begin(o)
	var soil := Color(0.22, 0.16, 0.1)
	var n := 16
	for i in n:
		var a := TAU * i / n
		var b := TAU * (i + 1) / n
		var q0 := Vector3(cos(a), 0, sin(a) * 0.8)
		var q1 := Vector3(cos(b), 0, sin(b) * 0.8)
		var w0 := 0.36 + 0.04 * sin(i * 2.3)
		var w1 := 0.36 + 0.04 * sin((i + 1) % n * 2.3)
		var deep := soil * (0.34 if sin(a) < -0.35 else 0.2)  # 북쪽 안벽은 한 단 밝게 — 새까만 판이 아니라 파인 자리로 보인다
		_tri("m", Vector3(0, 0.014, 0.05), q0 * w0 + Vector3(0, 0.014, 0), q1 * w1 + Vector3(0, 0.014, 0), Vector3.UP, deep, deep, deep)
		var hi := 0.1 + 0.07 * maxf(0.0, -sin(a))
		var hj := 0.1 + 0.07 * maxf(0.0, -sin(b))
		_quad("m", q0 * w0 + Vector3(0, 0.014, 0), q1 * w1 + Vector3(0, 0.014, 0), q1 * (w1 + 0.1) + Vector3(0, hj, 0), q0 * (w0 + 0.1) + Vector3(0, hi, 0), -q0 + Vector3(0, 0.6, 0), [soil * 0.4, soil * 0.4, soil * 1.1, soil * 1.1])
		_quad("m", q0 * (w0 + 0.1) + Vector3(0, hi, 0), q1 * (w1 + 0.1) + Vector3(0, hj, 0), q1 * (w1 + 0.32) - Vector3(0, 0.02, 0), q0 * (w0 + 0.32) - Vector3(0, 0.02, 0), q0 + Vector3.UP, [soil * 1.3, soil * 1.3, soil * 0.85, soil * 0.85])
		if _r.randf() < 0.55:
			ball_sq(q0 * _r.randf_range(0.5, 0.72) + Vector3(0, 0.05, 0), Vector3(0.08, 0.06, 0.07) * _r.randf_range(0.6, 1.4), Color(0.33, 0.32, 0.3) * _r.randf_range(0.8, 1.2))

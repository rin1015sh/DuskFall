extends RefCounted
## 바깥벽 입체(2026-12-24 — 사용자: 벽면이 너무 평면이다). building_styles.outer_wall이 부른다.
## 카메라는 남쪽 위에서만 보고 돌지 않으므로 옆면은 안 보인다 → 튀어나온 것마다 ① 윗면 ② 왼쪽 밝은 모 ③ 오른쪽 어두운 모 ④ 벽에 진 그림자(해 북서 → 오른쪽·아래)를 함께 그린다.
## 그림자는 veil이 아니라 벽 재질을 어둡게 한 판 — 지붕·앞벽이 걷힐 때(fade) 같이 사라진다.

const EDGE := 1.0 / 32.0  # 1도트
const DARK := 0.46        # 그림자 속
const SOFT := 0.7         # 그림자 끝


static func _k(c: Color, k: float) -> Color:
	return Color(c.r * k, c.g * k, c.b * k)


## 세로 물건의 오른쪽에 진 그림자: x에서 오른쪽으로 len칸(limit를 넘지 않게), 두 단으로 옅어진다
static func cast_right(m, key: String, x: float, ln: float, y0: float, y1: float, z: float, limit := INF, col := Color.WHITE) -> void:
	var a := minf(x + ln * 0.62, limit)
	var b := minf(x + ln, limit)
	if a > x:
		m.wall(key, x, a, y0, y1, z + 0.006, _k(col, DARK), 0.85)
	if b > a:
		m.wall(key, a, b, y0, y1, z + 0.006, _k(col, SOFT), 0.85)


## 가로 물건 밑에 진 그림자. 튀어나온 만큼(out) 카메라에서 벽을 가리므로(1칸 앞 = 높이 1.25칸 아래) 그 아래까지 내려야 보인다
static func cast_down(m, key: String, x0: float, x1: float, y: float, out: float, z: float, col := Color.WHITE) -> void:
	var ln := out * 1.25 + 0.1 + out * 0.5
	m.wall(key, x0, x1, y - ln * 0.8, y, z + 0.005, _k(col, DARK), 1.0)
	m.wall(key, x0, x1, y - ln, y - ln * 0.8, z + 0.005, _k(col, SOFT), 1.0)


## 세로 기둥 하나: 앞면 + 양 모 + 벽 그림자
static func post(m, key: String, back: String, x: float, hw: float, y0: float, y1: float, z: float, out: float, col := Color.WHITE, limit := INF) -> void:
	cast_right(m, back, x + hw, 0.06 + out, y0, y1, z, limit)
	m.panel(key, x - hw, x + hw, y0, y1, z, out, col, false)
	m.wall(key, x - hw, x - hw + EDGE * 1.5, y0, y1, z + out + 0.004, _k(col, 1.3), 0.9)
	m.wall(key, x + hw - EDGE * 2.0, x + hw, y0, y1, z + out + 0.004, _k(col, 0.62), 0.9)


## 가로 띠: 앞면 + 윗면(panel) + 밑 그림자 + 윗 모 빛
static func band(m, key: String, back: String, x0: float, x1: float, y0: float, y1: float, z: float, out: float, col := Color.WHITE) -> void:
	cast_down(m, back, x0, x1, y0, out, z)
	m.panel(key, x0, x1, y0, y1, z, out, col, false)
	m.wall(key, x0, x1, y1 - 0.05, y1, z + out + 0.004, _k(col, 1.2), 1.0)
	m.wall(key, x0, x1, y0, y0 + 0.05, z + out + 0.004, _k(col, 0.66), 1.0)


## 돌집 벽기둥: 굽(ph 위) · 몸 · 머리. body = 벽 재질(돌 결이 이어지게 살짝 밝게)
static func pilaster(m, st: Dictionary, x: float, hw: float, y0: float, ph: float, y1: float, z: float, out: float, limit := INF) -> void:
	var trim: String = st["trim"]
	var key: String = st["wall"]
	post(m, key, key, x, hw, y0 + ph, y1, z, out, Color(1.1, 1.1, 1.08), limit)
	if ph > 0.0:
		m.panel(String(st["plinth"]), x - hw - 0.05, x + hw + 0.05, y0, y0 + ph + 0.1, z, out + 0.06, Color(1.04, 1.04, 1.02), false)
	if y1 - y0 - ph < 1.0:
		return
	m.panel(trim, x - hw - 0.03, x + hw + 0.03, y0 + ph + 0.1, y0 + ph + 0.18, z, out + 0.03, Color.WHITE, false)
	m.panel(trim, x - hw - 0.03, x + hw + 0.03, y1 - 0.3, y1 - 0.24, z, out + 0.02, Color(0.92, 0.92, 0.9))
	m.panel(trim, x - hw - 0.07, x + hw + 0.07, y1 - 0.14, y1, z, out + 0.05, Color(1.08, 1.08, 1.05))


## 버팀벽: 아래가 두꺼운 두 단 + 비스듬한 갓돌
static func buttress(m, st: Dictionary, x: float, y0: float, y1: float, z: float, limit := INF) -> void:
	var key: String = st["wall"]
	var top := y1 - 0.5
	for s: Array in [[0.25, 0.0, 0.55, 0.42, 0.25], [0.19, 0.55, 1.0, 0.27, 0.0]]:
		var hw: float = s[0]
		var ya := y0 + (top - y0) * float(s[1])
		var yb := y0 + (top - y0) * float(s[2])
		var d: float = s[3]
		var back: float = s[4]  # 갓돌이 시작하는 깊이(윗단 앞 — 벽까지 올리면 윗단 양옆으로 뿔처럼 솟는다)
		cast_right(m, key, x + hw, 0.12 + d * 0.8, ya, yb + 0.1, z, limit)
		m.wall(key, x - hw, x + hw, ya, yb, z + d, Color(1.08, 1.08, 1.06), 0.85)
		m.wall(key, x - hw, x - hw + EDGE * 2.0, ya, yb, z + d + 0.004, Color(1.36, 1.36, 1.32), 0.9)
		m.wall(key, x + hw - EDGE * 3.0, x + hw, ya, yb, z + d + 0.004, Color(0.6, 0.6, 0.62), 0.9)
		m._quad1("block_top", Vector3(x - hw - 0.03, yb + 0.24 - back * 0.5, z + back), Vector3(x + hw + 0.03, yb + 0.24 - back * 0.5, z + back), Vector3(x + hw + 0.03, yb, z + d + 0.03), Vector3(x - hw - 0.03, yb, z + d + 0.03), Vector3(0, 1, 0.4), Color(1.1, 1.1, 1.08))
		m.wall(key, x - hw, x + hw, yb - 0.09, yb, z + d + 0.006, Color(0.52, 0.52, 0.54), 1.0)
	m.panel(String(st.get("plinth", key)), x - 0.31, x + 0.31, y0, y0 + 0.24, z, 0.48, Color.WHITE, false)


## 돌집 짜임: 모서리 기둥 + 창 칸 사이 벽기둥(몇 개마다 버팀벽) + 층 띠 + 두 겹 돌림띠·이빨 돌
static func stone(m, st: Dictionary, x0: float, x1: float, y0: float, y1: float, z: float, ph: float, n: int, step: float) -> void:
	var trim: String = st["trim"]
	var key: String = st["wall"]
	var w := x1 - x0
	var fr := y1 - 0.4  # 돌림띠 밑
	if bool(st.get("band", false)) and w > 1.4:
		band(m, trim, key, x0, x1, y0 + 0.96, y0 + 1.07, z, 0.08, Color(0.97, 0.97, 0.96))
	if w > 1.6:
		var every := maxi(1, roundi(float(st.get("buttress", 999.0)) / step))
		for k in range(1, n):
			var x := x0 + step * k
			if st.has("buttress") and k % every == 0:
				buttress(m, st, x, y0, y1, z, x1)
			elif step > 1.5:
				pilaster(m, st, x, 0.15, y0, ph, fr, z, 0.15, x1)
		for sd: float in [-1.0, 1.0]:  # 모서리 기둥 + 긴 것·짧은 것 번갈아 낀 모서리 돌
			var hw := 0.21
			var cx := x0 + hw if sd < 0.0 else x1 - hw
			pilaster(m, st, cx, hw, y0, ph, fr, z, 0.17, x1)
			if not bool(st.get("quoin", false)):
				continue
			var y := y0 + ph + 0.2
			var j := 0
			while y < fr - 0.5:
				var ln := 0.38 if j % 2 == 0 else 0.25
				var xa := x0 if sd < 0.0 else x1 - ln
				m.panel(trim, xa, xa + ln, y + 0.015, y + 0.245, z + 0.17, 0.035, Color(1.05, 1.05, 1.03), false)
				m.wall(trim, xa, xa + ln, y + 0.015, y + 0.05, z + 0.21, Color(0.7, 0.7, 0.7), 1.0)
				y += 0.27
				j += 1
	# 돌림띠: 이빨 돌 + 튀어나온 갓(갓이 카메라에서 0.33칸을 가려 이빨 돌은 그보다 내려온다)
	cast_down(m, key, x0, x1, fr + 0.05, 0.2, z)
	m.wall(key, x0, x1, fr, y1 - 0.13, z + 0.1, Color(0.42, 0.42, 0.42), 1.0)
	if w > 1.0:
		var tn := maxi(1, roundi(w / 0.36))
		for k in tn:
			var tx := x0 + w * (k + 0.5) / tn
			m.panel(trim, tx - 0.09, tx + 0.09, fr, y1 - 0.13, z, 0.2, Color(1.0, 1.0, 0.98), false)
	m.panel(trim, x0 - 0.06, x1 + 0.06, y1 - 0.13, y1, z, 0.26, Color(1.08, 1.08, 1.05), false)


## 나무 뼈대(회벽 집): 두꺼운 도리·중방·기둥이 회벽 앞으로 나온다
static func frame(m, st: Dictionary, x0: float, x1: float, y0: float, y1: float, z: float, ph: float, n: int, step: float) -> void:
	var trim: String = st["trim"]
	var key: String = st["wall"]
	for k in n + 1:
		var hw := 0.1 if k in [0, n] else 0.075
		var x := clampf(x0 + step * k, x0 + hw, x1 - hw)
		post(m, trim, key, x, hw, y0 + ph, y1 - 0.17, z, 0.11 if k in [0, n] else 0.085, Color.WHITE, x1)
	band(m, trim, key, x0, x1, y0 + ph, y0 + ph + 0.13, z, 0.1)
	if y1 - y0 > 3.0:
		var yy := y0 + (y1 - y0) * 0.33
		band(m, trim, key, x0, x1, yy, yy + 0.13, z, 0.1)
	band(m, trim, key, x0, x1, y1 - 0.18, y1, z, 0.13)
	for k in n + 1:  # 기둥이 도리를 받치는 까치발(까만 짜맞춤 못)
		var x := clampf(x0 + step * k, x0 + 0.1, x1 - 0.1)
		m.panel(trim, x - 0.13, x + 0.13, y1 - 0.27, y1 - 0.17, z, 0.13, Color(0.9, 0.9, 0.9), false)
		m.wall(trim, x - 0.02, x + 0.02, y1 - 0.12, y1 - 0.07, z + 0.137, Color(0.3, 0.3, 0.3), 1.0)


## 널집(방앗간·헛간): 칸마다 기둥 + 굵은 도리 + 허리 띠장
static func posts(m, st: Dictionary, x0: float, x1: float, y0: float, y1: float, z: float, ph: float, n: int, step: float) -> void:
	var trim: String = st["trim"]
	var key: String = st["wall"]
	for k in n + 1:
		var hw := 0.12 if k in [0, n] else 0.085
		post(m, trim, key, clampf(x0 + step * k, x0 + hw, x1 - hw), hw, y0 + ph, y1 - 0.2, z, 0.13 if k in [0, n] else 0.1, Color(1.06, 1.04, 1.02), x1)
	if y1 - y0 - ph > 1.6:
		var yy := y0 + ph + (y1 - y0 - ph) * 0.36
		band(m, trim, key, x0, x1, yy, yy + 0.11, z, 0.07)
	band(m, trim, key, x0, x1, y1 - 0.21, y1, z, 0.15)


## 비스듬한 가새 + 밑 그림자
static func brace(m, trim: String, back: String, xa: float, ya: float, xb: float, yb: float, z: float) -> void:
	m.brace(back, xa + 0.05, ya - 0.1, xb, yb - 0.1, 0.1, z + 0.012, Color(0.5, 0.5, 0.5))
	m.brace(trim, xa, ya, xb, yb, 0.15, z + 0.06)
	m.brace(trim, xa, ya + 0.11, xb, yb + 0.11, 0.04, z + 0.066, Color(1.25, 1.22, 1.18))


## 창 구멍 깊이: 유리 위에 윗틀·왼틀 그림자
static func recess(m, glass: String, x0: float, x1: float, y0: float, y1: float, z: float, d := 0.1) -> void:
	m.wall(glass, x0, x1, y1 - d * 1.5, y1, z, Color(0.34, 0.34, 0.38), 1.0)
	m.wall(glass, x0, x0 + d * 0.8, y0, y1 - d * 1.5, z, Color(0.42, 0.42, 0.46), 1.0)


## 창틀 바깥으로 진 그림자(오른쪽·아래)
static func frame_cast(m, back: String, x0: float, x1: float, y0: float, y1: float, z: float, d := 0.1) -> void:
	m.wall(back, x1, x1 + d, y0 - d, y1 - d, z + 0.007, _k(Color.WHITE, 0.52), 1.0)
	m.wall(back, x0 + d, x1 + d, y0 - 0.2 - d * 1.2, y0, z + 0.007, _k(Color.WHITE, 0.52), 1.0)

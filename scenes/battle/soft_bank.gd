extends RefCounted
## 흙둔덕(2026-12-29 — 사용자: 웅덩이·단이 억지로 흙담을 두른 듯 각지다): 한 단 차이의 풀·흙·눈 땅은 바위 면 대신 둥글게 흘러내리는 비탈로 잇는다.
## 그림만이다(규칙은 여전히 한 단). 맵 art.banks = false로 끈다. 윗면 가장자리와 같은 경계선(ruin_contour)을 따라 틈이 없다.
const SOFT := ["grass", "grass_dry", "moss", "dirt", "sand", "snow", "furrow", "cave"]
const S := 3
const ROWS := 6
const Blend := preload("res://scenes/battle/terrain_blend.gd")


static func fits(tr, c: Vector2i, n: Vector2i, y0: float, y1: float) -> bool:
	return y1 - y0 <= 1.01 and tr.grid.in_bounds(n) and tr.soft_banks and tr.top_key(c) in SOFT and not tr.is_void(n) and not tr.is_stair(n) \
		and not tr.is_stair(c) and not tr.grid.has_flag(c, "wall") and not tr.grid.has_flag(n, "wall")


static func _n1(p: Vector3, k: float, s: float) -> float:
	return sin(p.x * k + s) * 0.5 + sin(p.z * k * 1.27 + s * 2.1) * 0.35 + sin((p.x + p.z) * k * 2.3 + s) * 0.15


static func build(tr, c: Vector2i, c0: Vector3, c1: Vector3, n: Vector3, y0: float, y1: float) -> void:
	var tk: String = tr.top_key(c)
	var ep: Array = tr._edge_pts(c0, c1, y1)
	var en: Array = tr._edge_normals(c0, c1, n)
	var h := y1 - y0
	var grid_pts := []
	for i in S + 1:
		var p: Vector3 = ep[i]
		var d := (en[i] as Vector3).normalized()
		var w := 0.62 + 0.16 * _n1(p, 1.9, 0.7)  # 폭이 자리마다 다르다(세계 자리 — 이웃과 이어짐)
		var col := []  # 법선은 위로 눕혀 둔다: 옆면 그림(풀 결·밀 줄기)이 아니라 땅 그림이 그대로 흘러내린다
		for r in ROWS + 1:
			var t := float(r) / ROWS
			var y := y1 - h * (t * t * (3.0 - 2.0 * t))
			var bump := 0.05 * sin(t * PI) * _n1(p + d * t, 5.0, 1.9)
			var slope := h * 6.0 * t * (1.0 - t) / w
			col.append([p + d * (w * t) + Vector3(0, y - y1 + bump + (0.004 if r == ROWS else 0.0), 0), (d * slope * 0.28 + Vector3.UP).normalized()])
		grid_pts.append(col)
	var low: bool = tr.top_key(c + Vector2i(roundi(n.x), roundi(n.z))) == tk
	for i in S:
		for r in ROWS:
			var a: Array = grid_pts[i][r]
			var b: Array = grid_pts[i + 1][r]
			var b2: Array = grid_pts[i + 1][r + 1]
			var a2: Array = grid_pts[i][r + 1]
			var k0 := 1.0 - 0.3 * sin(PI * float(r) / ROWS)  # 가파른 가운데가 조금 어둡다
			var k1 := 1.0 - 0.3 * sin(PI * float(r + 1) / ROWS)
			_quad(tr, tk, a, b, b2, a2, Color(k0, k0, k0), Color(k1, k1, k1), r == ROWS - 1 and not low)


static func _quad(tr, key: String, a: Array, b: Array, b2: Array, a2: Array, top: Color, bot: Color, fade: bool) -> void:
	var mk := Blend.mat_key(key)
	if fade:  # 발치는 아래 땅으로 들쭉날쭉 스며든다
		mk = key + "_blend"
		top.a = Blend.enc(0.67)
		bot.a = Blend.enc(0.0)
	var st: SurfaceTool = tr._st(mk)
	var order := [a, b, b2, a, b2, a2]
	var cols := [top, top, bot, top, bot, bot]
	if ((b[0] as Vector3) - (a[0] as Vector3)).cross((b2[0] as Vector3) - (a[0] as Vector3)).dot(a[1]) > 0.0:
		order = [a, b2, b, a, a2, b2]
		cols = [top, bot, top, top, bot, bot]
	for i in 6:
		st.set_uv(Vector2.ZERO)
		st.set_normal(order[i][1])
		st.set_color(cols[i])
		st.add_vertex(order[i][0])


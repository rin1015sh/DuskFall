extends RefCounted
## 흙둔덕(2026-12-29 — 사용자: 웅덩이·단이 억지로 흙담을 두른 듯 각지다): 한 단 차이의 풀·흙·눈 땅은 바위 면 대신 둥글게 흘러내리는 비탈로 잇는다.
## 비탈 음영(2027-01-01 시각 리워크 G3): 해를 등진 비탈이 검은 골로 뭉치지 않게 법선을 조금만 눕힌다(TILT) — 높이 차는 한 단 어두운 풀로 읽는다.
## 비탈 마루는 사물이 아니라 땅이라 외곽선도 긋지 않는다: crest_mask를 외곽선 셰이더가 읽는다.
## 그림만이다(규칙은 여전히 한 단). 맵 art.banks = false로 끈다. 윗면 가장자리와 같은 경계선(ruin_contour)을 따라 틈이 없다.
const SOFT := ["grass", "grass_dry", "moss", "dirt", "sand", "snow", "furrow", "cave"]
const S := 3
const ROWS := 6
const TILT := 0.14  # 비탈 법선을 눕히는 정도(앞서 0.28 — 동쪽 비탈 밝기가 0.35까지 떨어졌다)
const DIM := 0.16  # 가파른 가운데의 그늘
const SIDES: Array[Vector2i] = [Vector2i(0, -1), Vector2i(1, 0), Vector2i(0, 1), Vector2i(-1, 0)]
const MASK_RES := 4  # 자리 그림 칸당 화소
const Blend := preload("res://scenes/battle/terrain_blend.gd")


static func fits(tr, c: Vector2i, n: Vector2i, y0: float, y1: float) -> bool:
	return y1 - y0 <= 1.01 and tr.grid.in_bounds(n) and tr.soft_banks and tr.top_key(c) in SOFT and not tr.is_void(n) and not tr.is_stair(n) \
		and not tr.is_stair(c) and (not tr.grid.has_flag(c, "wall") or tr.rim.has(c)) and (not tr.grid.has_flag(n, "wall") or tr.rim.has(n))  # 테두리 벽 칸은 땅으로 그린다 — 여기만 바위 면이 서서 맵 끝에 검은 조각이 남았다(2027-01-02)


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
			col.append([p + d * (w * t) + Vector3(0, y - y1 + bump + (0.004 if r == ROWS else 0.0), 0), (d * slope * TILT + Vector3.UP).normalized()])
		grid_pts.append(col)
	var low: bool = tr.top_key(c + Vector2i(roundi(n.x), roundi(n.z))) == tk
	for i in S:
		for r in ROWS:
			var a: Array = grid_pts[i][r]
			var b: Array = grid_pts[i + 1][r]
			var b2: Array = grid_pts[i + 1][r + 1]
			var a2: Array = grid_pts[i][r + 1]
			var k0 := 1.0 - DIM * sin(PI * float(r) / ROWS)  # 가파른 가운데가 조금 어둡다
			var k1 := 1.0 - DIM * sin(PI * float(r + 1) / ROWS)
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


## 비탈 자리 그림(외곽선 셰이더용): 비탈이 있는 칸과 그 이웃 칸에 [땅 그림 높이 아래끝, 위끝](유닛). 비탈이 없으면 빈 사전.
## 앞선 도트가 이 높이 안이면 비탈의 마루·자락이다 — 그 위에 선 사물은 더 높아 선이 그대로 남는다.
static func crest_mask(tr, size: Vector2i) -> Dictionary:
	if not tr.soft_banks:
		return {}
	var w := size.x
	var tops := PackedFloat32Array()
	tops.resize(w * size.y)
	for y in size.y:
		for x in w:
			tops[y * w + x] = tr.top_h(Vector2i(x, y))
	var px := w * MASK_RES
	var span := PackedFloat32Array()  # 화소마다 [아래끝, 위끝] — 빈 자리는 아래끝 > 위끝
	for y in size.y:
		for x in w:
			var top := tops[y * w + x]
			for o: Vector2i in SIDES:
				var nx := x + o.x
				var ny := y + o.y
				if nx < 0 or ny < 0 or nx >= w or ny >= size.y:
					continue
				var low := tops[ny * w + nx]
				if low >= top - 0.01 or top - low > 1.01:  # 평지·벼랑(대부분)은 여기서 끝
					continue
				var c := Vector2i(x, y)
				var n := Vector2i(nx, ny)
				if tr.cliff_kind(c) == "m" or not fits(tr, c, n, low, top):
					continue
				if span.is_empty():
					var blank := Image.create(px, size.y * MASK_RES, false, Image.FORMAT_RGF)
					blank.fill(Color(1000.0, -1000.0, 0.0))
					span = blank.get_data().to_float32_array()
				_mark(span, px, Rect2i(c * MASK_RES, Vector2i.ONE * MASK_RES), top - 0.3, top + 0.12)
				# 낮은 칸 쪽은 마루에서 0.5칸까지만(경계선이 흔들리는 폭) — 그 너머 낮은 땅에 선 것은 건드리지 않는다
				var half := MASK_RES / 2
				var at := n * MASK_RES + Vector2i(half if o.x < 0 else 0, half if o.y < 0 else 0)
				_mark(span, px, Rect2i(at, Vector2i(half if o.x != 0 else MASK_RES, half if o.y != 0 else MASK_RES)), top - 0.55, top + 0.12)
	if span.is_empty():
		return {}
	var img := Image.create_from_data(px, size.y * MASK_RES, false, Image.FORMAT_RGF, span.to_byte_array())
	img.convert(Image.FORMAT_RGH)
	return {"tex": ImageTexture.create_from_image(img), "size": Vector2(size)}


static func _mark(span: PackedFloat32Array, px: int, r: Rect2i, lo: float, hi: float) -> void:
	for y in range(r.position.y, r.end.y):
		for x in range(r.position.x, r.end.x):
			var i := (y * px + x) * 2
			span[i] = minf(span[i], lo)
			span[i + 1] = maxf(span[i + 1], hi)

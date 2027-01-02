extends "res://scenes/battle/ruin_mesh.gd"
## 성벽(2026-12-27): 맵 층 {"type": "rampart", "points": [[x, z]…], "out": 1|-1, "thick": 2.2, "h": 2.8, "base": 바닥 높이, "towers": [...], "stairs": [...]}.
## 줄(칸 좌표, 벽 가운데)을 따라 아무 방향으로 선다 — 비스듬한 구간도 그대로. 규칙 칸(벽)은 map_shapes._layer_rampart가 같은 줄에서 뽑는다.
## 부분: 비탈 밑단 · 몸벽(살받이 틈·버팀벽) · 돌림띠 · 내쌓기 · 순찰로 · 바깥 성가퀴 · 안쪽 난간 · 탑(둥근·네모, 옥상 또는 고깔 지붕) · 안쪽 계단.
## out = 바깥쪽(1 = 진행 방향의 왼쪽, −1 = 오른쪽; 화면에서 동쪽으로 가면 왼쪽 = 북쪽). towers: {"at": [x, z], "kind": "round"|"square", "r": 반지름, "h": 벽 위로 더 솟은 높이, "roof": "slate"|…, "turn": 도}

const Cells := preload("res://scripts/rules/rampart_cells.gd")
const PIECE := 14.0  # 그물 한 덩이 길이(칸) — 화면 밖 덩이는 안 그린다
const PAR := 0.34    # 성가퀴 아랫벽 높이
const DARK := Color(0.78, 0.78, 0.8)

var mv: Node
var rnd := RandomNumberGenerator.new()
var _root: Node3D
var deck := "paver"  # 성벽 길·옥상 바닥 재질(맵 art.roof_floor)




## 성벽 칸 → [바닥 높이, 바닥 재질] (terrain_ruin._under — 벽 밑에도 땅을 깐다)
static func fill_under(t, map: Dictionary) -> void:
	for l: Dictionary in Cells.layers(map):
		for c: Vector2i in Cells.of(l):
			if t.grid.in_bounds(c) and t.grid.has_flag(c, "wall") and not t._under.has(c):
				var fid: String = t.mv._floor_id(c)
				var k := String(t._floor_over.get(fid, t.FLOOR_KEYS.get(fid, "")))
				t._under[c] = [float(t.grid.height(c)), k if k != "" else ("grass" if fid.contains("grass") else "flag")]


func _init(view: Node) -> void:
	mv = view
	deck = String(view.art().get("roof_floor", "paver"))


func build(parent: Node3D) -> void:
	var ls := Cells.layers(mv.map)
	if ls.is_empty():
		return
	_root = Node3D.new()
	_root.name = "ramparts"
	parent.add_child(_root)
	for li in ls.size():
		var l: Dictionary = ls[li]
		rnd.seed = li * 977 + int((l["points"] as Array).size()) * 31 + 5
		_line(l)
		for t: Dictionary in l.get("towers", []):
			_tower(l, t)
			_flush()
		for s: Dictionary in l.get("stairs", []):
			_stairs(l, s)
		_flush()


func _flush() -> void:
	var meshes := commit_all()
	var pg := float(mv.art().get("ruin_prop_gain", 0.88))
	for k: String in meshes:
		var mi := MeshInstance3D.new()
		mi.mesh = meshes[k]
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		if k == "shade":
			mi.material_override = mv._mats["shade_veil"]
		else:
			var id := "rt_p_" + k
			if not mv._mats.has(id):  # 키트 소품과 섞인 맵에서 밝은 돌을 어둡게(ruin_props와 같은 재질)
				var mat: ShaderMaterial = (mv._mats["rt_" + k] as ShaderMaterial).duplicate()
				mat.set_shader_parameter("gain", float(mat.get_shader_parameter("gain")) * pg)
				mv._mats[id] = mat
			mi.material_override = mv._mats[id]
		_root.add_child(mi)


# ── 벽 줄 ──────────────────────────────────────────
var _a: Vector2  # 지금 구간의 두 끝과 어긋남(마이터)
var _b: Vector2
var _ma: Vector2
var _mb: Vector2


func _p(t: float, off: float, y: float) -> Vector3:
	var q := (_a + _ma * off).lerp(_b + _mb * off, t)
	return Vector3(q.x, y, q.y)


func _strip(key: String, t0: float, t1: float, o0: float, y0: float, o1: float, y1: float, hint: Vector3, c0 := Color.WHITE, c1 := Color.WHITE) -> void:
	_quad(key, _p(t0, o0, y0), _p(t1, o0, y0), _p(t1, o1, y1), _p(t0, o1, y1), hint, [c0, c0, c1, c1])


func _line(l: Dictionary) -> void:
	var pts := PackedVector2Array()
	for p: Array in l["points"]:
		pts.append(Vector2(float(p[0]), float(p[1])))
	var n := pts.size()
	var side := float(l.get("out", 1))
	var closed := pts[0].distance_to(pts[n - 1]) < 0.01
	var nm: Array[Vector2] = []
	for i in n - 1:
		var d := (pts[i + 1] - pts[i]).normalized()
		nm.append(Vector2(d.y, -d.x) * side)
	var mit: Array[Vector2] = []
	for i in n:
		var p0: Vector2 = nm[i - 1] if i > 0 else (nm[n - 2] if closed else nm[0])
		var p1: Vector2 = nm[i] if i < n - 1 else (nm[0] if closed else nm[n - 2])
		mit.append((p0 + p1) / (1.0 + p0.dot(p1)))
	for i in n - 1:
		_a = pts[i]
		_b = pts[i + 1]
		_ma = mit[i]
		_mb = mit[i + 1]
		var ln := _a.distance_to(_b)
		var k := maxi(1, roundi(ln / PIECE))
		for j in k:
			_piece(l, nm[i], ln, float(j) / k, float(j + 1) / k)
			_flush()
	if not closed:  # 끝 마구리
		for e in 2:
			var q := pts[0] if e == 0 else pts[n - 1]
			var u := (pts[0] - pts[1]).normalized() if e == 0 else (pts[n - 1] - pts[n - 2]).normalized()
			var m: Vector2 = mit[0] if e == 0 else mit[n - 1]
			var h := float(l.get("thick", 2.2)) * 0.5
			var y := float(l.get("base", 0))
			var f := func(o: float, yy: float) -> Vector3: return Vector3(q.x + m.x * o, yy, q.y + m.y * o)
			_quad1("masonry", f.call(-h, y), f.call(h, y), f.call(h, y + float(l.get("h", 2.8))), f.call(-h, y + float(l.get("h", 2.8))), Vector3(u.x, 0, u.y), Color.WHITE)


## 벽 한 토막 t0~t1
func _piece(l: Dictionary, nrm: Vector2, ln: float, t0: float, t1: float) -> void:
	var h := float(l.get("h", 2.8))
	var y := float(l.get("base", 0))
	var half := float(l.get("thick", 2.2)) * 0.5
	var y1 := y + h
	var out := Vector3(nrm.x, 0, nrm.y)
	var up := Vector3.UP
	var low := Color(0.7, 0.7, 0.72)
	var plain := bool(l.get("plain", false))
	for s: float in [1.0, -1.0]:
		var o := out * s
		var hh := half * s
		_strip("masonry", t0, t1, hh * 1.0 + 0.24 * s, y - 0.6, hh, y + 0.62, (o + up * 0.3).normalized(), low, Color.WHITE)  # 비탈 밑단
		_strip("masonry", t0, t1, hh, y + 0.62, hh, y1 - 0.34, o)
		# 돌림띠: 밑그늘 + 앞면 + 윗면
		_strip("carved", t0, t1, hh, y1 - 0.44, hh + 0.13 * s, y1 - 0.34, (o - up).normalized(), low * 0.7, low * 0.7)
		_strip("block_top", t0, t1, hh + 0.13 * s, y1 - 0.34, hh + 0.13 * s, y1 - 0.12, o, DARK, DARK)
		_strip("shade", t0, t1, hh + 0.01 * s, y1 - 0.44, hh + 0.01 * s, y1 - 0.95, o, Color(0.02, 0.02, 0.06, 0.42), Color(0.02, 0.02, 0.06, 0.0))
		_strip("shade", t0, t1, hh + 0.24 * s, y + 0.03, hh + 1.0 * s, y + 0.03, up, Color(0.02, 0.02, 0.06, 0.45), Color(0.02, 0.02, 0.06, 0.0))
	# 순찰로
	_strip(deck, t0, t1, -half, y1, half, y1, up, Color(0.82, 0.82, 0.84), Color(0.66, 0.66, 0.7))
	# 바깥 성가퀴 아랫벽 · 안쪽 난간
	for q: Array in [[half + 0.13, half - 0.21, PAR], [-half - 0.13, -half + 0.12, 0.28]]:  # 안쪽 난간: 0.2면 안뜰 땅(3.0)과 높이가 같아 풀과 번갈아 비쳤다(2027-01-02)
		var oa: float = q[0]
		var ob: float = q[1]
		var f := out * signf(oa - ob)
		_strip("masonry", t0, t1, oa, y1 - 0.12, oa, y1 + float(q[2]), f)
		_strip("masonry", t0, t1, ob, y1, ob, y1 + float(q[2]), -f, DARK * 0.8, DARK)
		_strip("block_top", t0, t1, oa, y1 + float(q[2]), ob, y1 + float(q[2]), up)
	# 성가퀴 이빨
	var a := lerpf(0.0, ln, t0)
	var b := lerpf(0.0, ln, t1)
	var basis := Basis(Vector3.UP, atan2(nrm.x, nrm.y))
	var cnt := maxi(1, roundi((b - a) / 0.98))
	var skip := rnd.randi() % 6
	for i in cnt:
		var t := (a + (b - a) * (float(i) + 0.5) / cnt) / ln
		_merlon(_p(t, half - 0.04, y1 + PAR), basis, 0.45 if i % 6 == skip or rnd.randf() < 0.06 else 1.0)  # 여섯 개마다 하나는 무너진 이빨(같은 것이 이어지지 않게)
	if plain:
		return
	# 버팀벽과 살받이 틈(양쪽 — 카메라가 보는 쪽만 보인다)
	var bays := maxi(1, roundi((b - a) / 4.6))
	for i in bays:
		var t := (a + (b - a) * (float(i) + 0.5) / bays) / ln
		var c := _p(t, half, 0.0)
		if out.z > -0.35:
			_box("masonry", c + Vector3(0, y + (h - 0.7) * 0.5, 0) + out * 0.2, Vector3(0.34, (h - 0.7) * 0.5, 0.26), basis, Color.WHITE, "block_top")
			_box("masonry", c + Vector3(0, y + 0.42, 0) + out * 0.34, Vector3(0.42, 0.42, 0.34), basis, Color(0.94, 0.94, 0.94), "block_top")
			for w: float in [-0.26, 0.26]:
				_slit(_p(clampf(t + w * (b - a) / bays / ln, t0, t1), half + 0.012, y + h * 0.42), out)
		else:
			_arcade(_p(t, -half - 0.012, y), basis, -out, minf(1.5, (b - a) / bays * 0.36), h)
	if rnd.randf() < 0.75:
		var face := 1.0 if out.z > -0.35 else -1.0
		var t := rnd.randf_range(t0 + (t1 - t0) * 0.15, t1 - (t1 - t0) * 0.15)
		_ivy(_p(t, (half + 0.14) * face, 0.0), Vector3(basis.x), out * face, y1 - 0.1, rnd.randf_range(1.2, 2.6), rnd)


func _merlon(at: Vector3, b: Basis, k: float) -> void:
	_box("masonry", at + Vector3(0, 0.21 * k, 0), Vector3(0.27, 0.21 * k, 0.17), b, Color.WHITE, "block_top")
	if k > 0.9:
		_box("block_top", at + Vector3(0, 0.45, 0), Vector3(0.3, 0.035, 0.2), b, Color(1.04, 1.04, 1.04), "block_top")


func _slit(at: Vector3, n: Vector3) -> void:
	if n.z < 0.2:
		return
	var u := Vector3(n.z, 0, -n.x)
	_quad1("carved", at - u * 0.17 + Vector3(0, -0.08, 0), at + u * 0.17 + Vector3(0, -0.08, 0), at + u * 0.17 + Vector3(0, 0.88, 0), at - u * 0.17 + Vector3(0, 0.88, 0), n, DARK)
	at += n * 0.01
	_quad1("void", at - u * 0.07, at + u * 0.07, at + u * 0.07 + Vector3(0, 0.8, 0), at - u * 0.07 + Vector3(0, 0.8, 0), n, Color.WHITE)


## 안쪽 벽의 막힌 아치(병사들이 비를 긋던 자리): 어두운 안면 + 홍예돌
func _arcade(at: Vector3, b: Basis, n: Vector3, w: float, h: float) -> void:
	if n.z < 0.35 or w < 0.7:
		return
	var u := b.x
	var spring := h * 0.36
	var r := w
	var ry := minf(w, h * 0.34)
	var seg := 10
	for i in seg:
		var a0 := -r + 2.0 * r * i / seg
		var a1 := -r + 2.0 * r * (i + 1) / seg
		var h0 := spring + ry * sqrt(maxf(0.0, 1.0 - a0 * a0 / (r * r)))
		var h1 := spring + ry * sqrt(maxf(0.0, 1.0 - a1 * a1 / (r * r)))
		var lo := Color(0.5, 0.5, 0.54)
		var hi := Color(0.3, 0.3, 0.36)
		_quad("masonry", at + u * a0, at + u * a1, at + u * a1 + Vector3.UP * h1, at + u * a0 + Vector3.UP * h0, n, [lo, lo, hi, hi])
		var ang := PI * (i + 0.5) / seg
		var o := at + u * (-cos(ang) * (r + 0.09)) + Vector3.UP * (spring + sin(ang) * (ry + 0.09)) + n * 0.03
		var rot := Basis(n, atan2(cos(ang) * ry, sin(ang) * r)) * b
		_box("block_top", o, Vector3(PI * r / seg * 0.46, 0.1, 0.05), rot, Color(0.9, 0.9, 0.92) * (1.0 - 0.06 * (i % 2)), "block_top")
	for s: float in [-1.0, 1.0]:
		_box("block_top", at + u * s * (r + 0.09) + Vector3.UP * spring * 0.5 + n * 0.03, Vector3(0.1, spring * 0.5, 0.05), b, DARK, "block_top")


# ── 탑 ─────────────────────────────────────────────
func _tower(l: Dictionary, t: Dictionary) -> void:
	var y := float(l.get("base", 0))
	var top := y + float(l.get("h", 2.8)) + float(t.get("h", 1.5))
	var o := Vector3(float(t["at"][0]), 0.0, float(t["at"][1]))
	var r := float(t.get("r", 1.9))
	var round_t := String(t.get("kind", "round")) == "round"
	var ang := -deg_to_rad(float(t.get("turn", 0.0)))
	var n := 20 if round_t else 4
	var rim := func(rad: float, i: int) -> Vector3:
		if round_t:
			var a := TAU * (float(i) + 0.5) / n
			return o + Vector3(cos(a), 0, sin(a)) * rad
		return o + (Basis(Vector3.UP, ang) * Vector3([1, -1, -1, 1][i % 4], 0, [1, 1, -1, -1][i % 4])) * rad
	var band := func(key: String, r0: float, y0: float, r1: float, y1: float, c0: Color, c1: Color, hint_up := 0.0) -> void:
		for i in n:
			var a: Vector3 = rim.call(r0, i)
			var b: Vector3 = rim.call(r0, i + 1)
			var a1: Vector3 = rim.call(r1, i)
			var b1: Vector3 = rim.call(r1, i + 1)
			var h := ((a + b) * 0.5 - o).normalized()
			_quad(key, a + Vector3.UP * y0, b + Vector3.UP * y0, b1 + Vector3.UP * y1, a1 + Vector3.UP * y1, (h + Vector3.UP * hint_up).normalized(), [c0, c0, c1, c1])
	var w := Color.WHITE
	var low := Color(0.7, 0.7, 0.72)
	band.call("shade", r + 0.3, y + 0.03, r + 1.15, y + 0.03, Color(0.02, 0.02, 0.06, 0.5), Color(0.02, 0.02, 0.06, 0.0), 9.0)
	band.call("masonry", r + 0.36, y - 0.6, r + 0.04, y + 1.0, low, w, 0.3)
	band.call("masonry", r, y + 1.0, r, top - 0.5, w, w)
	band.call("block_top", r + 0.05, y + 1.0, r + 0.05, y + 1.12, DARK, DARK)
	band.call("block_top", r + 0.05, y + 1.12, r, y + 1.12, w, w, 9.0)
	# 내쌓기: 받침돌 + 그늘 + 내민 띠
	var ro := r + 0.26
	band.call("shade", r + 0.012, top - 0.5, r + 0.012, top - 1.05, Color(0.02, 0.02, 0.06, 0.5), Color(0.02, 0.02, 0.06, 0.0))
	band.call("masonry", r, top - 0.5, ro, top - 0.22, low * 0.62, low * 0.7, -0.6)
	band.call("masonry", ro, top - 0.22, ro, top + PAR, w, w)
	var peri := n if round_t else 0
	for i in peri:
		var a0: Vector3 = rim.call(1.0, i) - o
		_box("block_top", o + a0 * (r + 0.13) + Vector3.UP * (top - 0.42), Vector3(0.09, 0.17, 0.13), Basis(Vector3.UP, atan2(a0.x, a0.z)), DARK, "block_top")
	var roof := String(t.get("roof", ""))
	var ri := ro - 0.34
	if roof == "":
		for i in n:  # 옥상 바닥
			_tri(deck, o + Vector3.UP * top, rim.call(ri, i) + Vector3.UP * top, rim.call(ri, i + 1) + Vector3.UP * top, Vector3.UP, Color(0.8, 0.8, 0.82), Color(0.62, 0.62, 0.66), Color(0.62, 0.62, 0.66))
		for i in n:  # 난간 안쪽 면
			var a: Vector3 = rim.call(ri, i)
			var b: Vector3 = rim.call(ri, i + 1)
			_quad1("masonry", a + Vector3.UP * top, b + Vector3.UP * top, b + Vector3.UP * (top + PAR), a + Vector3.UP * (top + PAR), o - (a + b) * 0.5, DARK * 0.85)
		band.call("block_top", ro, top + PAR, ri, top + PAR, w, w, 9.0)
	# 이빨
	var spots: Array = []
	if round_t:
		var m := roundi(TAU * ro / 0.98)
		for i in m:
			var a := TAU * i / m
			spots.append([o + Vector3(cos(a), 0, sin(a)) * (ro - 0.17) * cos(PI / n), atan2(cos(a), sin(a))])
	else:
		for i in 4:
			var a: Vector3 = rim.call(ro - 0.17, i)
			var b: Vector3 = rim.call(ro - 0.17, i + 1)
			var m := maxi(2, roundi(a.distance_to(b) / 0.95))
			var h := (a + b) * 0.5 - o
			for j in m:
				spots.append([a.lerp(b, float(j) / m), atan2(h.x, h.z)])
	if roof == "":
		for s: Array in spots:
			_merlon((s[0] as Vector3) + Vector3.UP * (top + PAR), Basis(Vector3.UP, s[1]), 1.0)
	else:
		_cap(o, rim, n, ro, top + PAR, float(t.get("rise", 1.25)), roof, t.get("tint", [1, 1, 1]))
	# 살받이 틈: 앞쪽 세 줄
	for q: Array in [[0.0, 0.42], [-0.85, 0.62], [0.85, 0.62], [0.0, 0.76]]:
		var a := float(q[0]) + (0.0 if round_t else -ang)
		if not round_t and q[0] != 0.0:
			continue
		var d := Vector3(sin(a), 0, cos(a))
		if not round_t:  # 카메라를 보는 면 둘
			for k in 4:
				var dd := Basis(Vector3.UP, ang + PI * 0.5 * k) * Vector3(0, 0, 1)
				if dd.z > 0.3:
					_slit(o + dd * (r + 0.012) + Vector3.UP * (y + (top - y) * float(q[1]) - 0.3), dd)
			continue
		_slit(o + d * (r + 0.02) * cos(PI / n * 0.3) + Vector3.UP * (y + (top - y) * float(q[1]) - 0.3), d)


## 고깔 지붕
func _cap(o: Vector3, rim: Callable, n: int, r: float, y: float, rise: float, key: String, tint := [1, 1, 1]) -> void:
	var h := r * rise
	var tiers := maxi(3, roundi(r / 0.6))
	var ln := 0.0
	for i in n:
		var a: Vector3 = (rim.call(r + 0.34, i) as Vector3) - o
		var b: Vector3 = (rim.call(r + 0.34, i + 1) as Vector3) - o
		var nm := ((a + b) * 0.5).normalized()
		var seg := a.distance_to(b)
		var k := 0.94 - 0.3 * nm.x + 0.06 * nm.z
		for j in tiers:
			var t0 := float(j) / tiers
			var t1 := float(j + 1) / tiers
			var ya := y - 0.12 + h * pow(t0, 1.15) + (0.08 if j > 0 else 0.0)
			var yb := y - 0.12 + h * pow(t1, 1.15)
			var v := [o + a * (1.0 - t0) + Vector3.UP * ya, o + b * (1.0 - t0) + Vector3.UP * ya, o + b * (1.0 - t1) + Vector3.UP * yb, o + a * (1.0 - t1) + Vector3.UP * yb]
			var hue := Color(k * float(tint[0]), k * float(tint[1]), k * float(tint[2]))
			var c0 := hue * (0.84 + 0.2 * t0)
			var c1 := hue * (0.98 + 0.2 * t1)
			c0.a = 1.0
			c1.a = 1.0
			var uv := func(q: int) -> Vector2: return Vector2((ln + (seg if q in [1, 2] else 0.0)) * 32.0, -(v[q] as Vector3).y * 20.0 + (v[q] as Vector3).z * 25.0) / 256.0
			_tri(key, v[0], v[1], v[2], nm + Vector3.UP, c0, c0, c1, uv.call(0), uv.call(1), uv.call(2))
			_tri(key, v[0], v[2], v[3], nm + Vector3.UP, c0, c1, c1, uv.call(0), uv.call(2), uv.call(3))
			_quad1(key, v[0] - Vector3.UP * 0.13, v[1] - Vector3.UP * 0.13, v[1], v[0], nm, Color(0.42, 0.42, 0.45))
		ln += seg
	_box("block_top", o + Vector3.UP * (y + h), Vector3(0.12, 0.16, 0.12), Basis(), Color.WHITE, "block_top")


# ── 안쪽 계단 ──────────────────────────────────────
## {"at": [x, z](밑에서 왼쪽 끝), "len": 길이, "up": 1(동쪽으로 오름)·-1} — 북쪽 성벽의 안면(남쪽을 봄)에 붙는다
func _stairs(l: Dictionary, s: Dictionary) -> void:
	var y := float(l.get("base", 0))
	var h := float(l.get("h", 2.8))
	var ln := float(s.get("len", 4.0))
	var x0 := float(s["at"][0])
	var z0 := float(s["at"][1])
	var up := float(s.get("up", 1))
	var n := roundi(h / 0.2)
	for i in n:
		var x := x0 + ln * (float(i) + 0.5) / n if up > 0.0 else x0 + ln * (1.0 - (float(i) + 0.5) / n)
		var hh := h * float(i + 1) / n
		_box("masonry", Vector3(x, y + hh * 0.5, z0 + 0.42), Vector3(ln / n * 0.5 + 0.002, hh * 0.5, 0.46), Basis(), Color.WHITE, "block_top")
	_quad("shade", Vector3(x0, y + 0.03, z0 + 0.9), Vector3(x0 + ln, y + 0.03, z0 + 0.9), Vector3(x0 + ln, y + 0.03, z0 + 1.5), Vector3(x0, y + 0.03, z0 + 1.5), Vector3.UP, [Color(0.02, 0.02, 0.06, 0.42), Color(0.02, 0.02, 0.06, 0.42), Color(0.02, 0.02, 0.06, 0), Color(0.02, 0.02, 0.06, 0)])

extends RefCounted
## 네모가 아닌 건물 꼴(2026-12-24 스테이지 개별화): 둥근 탑·여덟모·꺾인 집·ㄷ자. map_buildings(m)가 부른다.
## 데이터 "shape": {"type": "round", "r": 반지름, "at": [x, z]} | {"type": "poly", "points": [[x, z]...]} — 건물 왼위 칸에서 잰 바깥 벽면(칸 단위). round는 "rx"·"rz"로 타원도.
##   {"type": "rect", "at": [가운데 x, z], "w": 앞 너비, "d": 깊이, "turn": 도, "door": 앞벽 왼쪽 끝에서 문까지} = 비스듬히 선 네모 집(2026-12-27). turn > 0이면 동쪽 끝이 남쪽으로 내려와 앞이 남서를 보고 동쪽 옆면이 보인다.
##     지붕(ew·ns·flat)·마루·가구가 모두 같은 각도로 돈다. 지붕 데이터(굴뚝·지붕창)는 돌리기 전 자리(세계 칸)로 적는다. 칸은 tools/maps/turned.py가 만든다.
##   규칙은 그대로 칸(벽 칸·바닥 칸·집 밖 빈칸 " ")이고 벽 그림만 꼴의 둘레를 따라 선다. 칸과 꼴은 tools/plan_shape.py가 같이 만든다.
## 휘기(warp): 양식 함수(building_styles·relief·inner)는 곧은 벽을 그리는 그대로 두고, 점마다 (벽을 따라 간 거리 x, 높이 y, 벽에서 나온 깊이 z) → 둘레 자리로 옮긴다.
## 지붕 데이터 "shape_roof": 없으면 roof.type "flat"(옥상 + 성가퀴) · "cone"(뾰족 지붕 — rise 물매, eave 처마, key 재질) · "deck"(배 갑판: 널 + 난간, "masts": [[x, z, 높이, 기울기]…]) · "none".
## "well": {"at": [x, z], "r": 반지름, "depth": 깊이, "glow": [r, g, b]} — 가운데가 뚫린 층(칸 글자 O — 막지만 너머가 보인다). "span": true = 걸을 수 있는 칸도 바닥을 그리지 않는다(고리 길 등 그림이 따로 있다).

const FRONT := 0.05   # 바깥 법선이 이만큼 남쪽이면 앞벽
const SPLIT := 0.5    # 휜 벽을 나누는 폭(칸)
const RIM := 0.95     # 둘레선에서 이 안이면 바깥벽 칸


class Bend:
	extends RefCounted
	var pts: PackedVector2Array
	var nrm: PackedVector2Array  # 점마다 벽에서 나오는 쪽
	var cum: PackedFloat32Array
	var length := 0.0

	func _init(p: PackedVector2Array, n: PackedVector2Array) -> void:
		pts = p
		nrm = n
		cum = PackedFloat32Array([0.0])
		for i in range(1, p.size()):
			length += p[i].distance_to(p[i - 1])
			cum.append(length)

	func at(x: float) -> Array:
		var i := clampi(cum.bsearch(x) - 1, 0, pts.size() - 2)
		var t := (x - cum[i]) / maxf(0.0001, cum[i + 1] - cum[i])
		return [pts[i].lerp(pts[i + 1], t), nrm[i].lerp(nrm[i + 1], clampf(t, 0.0, 1.0)).normalized()]

	func put(v: Vector3) -> Vector3:
		var q := at(v.x)
		var p: Vector2 = q[0] + q[1] * v.z
		return Vector3(p.x, v.y, p.y)

	func dir(x: float, h: Vector3) -> Vector3:
		var n: Vector2 = at(x)[1]
		return Vector3(-n.y * -h.x + n.x * h.z, h.y, n.x * -h.x + n.y * h.z)

	## 이 자리의 밝기(해는 북서쪽 — 서쪽 면이 밝고 동쪽 면이 어둡다)
	func shade(x: float) -> float:
		return 1.0 - 0.3 * (at(x)[1] as Vector2).x

	## 점에서 가장 가까운 자리의 거리값 x
	func near(p: Vector2) -> float:
		var best := INF
		var out := 0.0
		for i in pts.size() - 1:
			var q := Geometry2D.get_closest_point_to_segment(p, pts[i], pts[i + 1])
			var d := q.distance_to(p)
			if d < best:
				best = d
				out = cum[i] + q.distance_to(pts[i])
		return out


## 통째로 돌리기: 돌리기 전 네모 집 좌표(세계 칸) → 가운데를 축으로 돌린 자리. 지붕이 쓴다
class Turn:
	extends Bend
	var mid: Vector2
	var ang := 0.0

	func _init(m: Vector2, a: float) -> void:
		super._init(PackedVector2Array([m, m + Vector2(1, 0)]), PackedVector2Array([Vector2(0, 1), Vector2(0, 1)]))
		mid = m
		ang = a

	func put(v: Vector3) -> Vector3:
		var p := mid + (Vector2(v.x, v.z) - mid).rotated(ang)
		return Vector3(p.x, v.y, p.y)

	func dir(_x: float, h: Vector3) -> Vector3:
		var q := Vector2(h.x, h.z).rotated(ang)
		return Vector3(q.x, h.y, q.y)

	func shade(_x: float) -> float:
		return 1.0


static func turned(b: Dictionary) -> bool:
	return String(b["data"].get("shape", {}).get("type", "")) == "rect"


## 꼴 데이터 → 바깥 둘레(세계 칸, 시계 방향: 북 → 동 → 남 → 서)
static func outline(d: Dictionary, o: Vector2i) -> PackedVector2Array:
	var out := PackedVector2Array()
	if String(d.get("type", "poly")) == "round":
		var at: Array = d["at"]
		var rx := float(d.get("rx", d.get("r", 4.0)))
		var rz := float(d.get("rz", d.get("r", 4.0)))
		var n := int(d.get("n", 64))
		for i in n:
			var a := TAU * (i + 0.5) / n
			out.append(Vector2(o) + Vector2(float(at[0]) + sin(a) * rx, float(at[1]) - cos(a) * rz))
		return out
	if String(d.get("type", "poly")) == "rect":
		var c := Vector2(o) + Vector2(float(d["at"][0]), float(d["at"][1]))
		var e := Vector2(float(d["w"]), float(d["d"])) * 0.5
		for q: Vector2 in [Vector2(-e.x, -e.y), Vector2(e.x, -e.y), e, Vector2(-e.x, e.y)]:
			out.append(c + q.rotated(deg_to_rad(float(d["turn"]))))
		return out
	for p: Array in d["points"]:
		out.append(Vector2(o) + Vector2(float(p[0]), float(p[1])))
	if Geometry2D.is_polygon_clockwise(out):  # Godot 기준 시계 방향 = 화면(y 아래)에서 반시계
		out.reverse()
	return out


## 둘레를 안쪽으로 w만큼 줄인다(모서리 맞춤 — 점 수가 그대로라 바깥 점과 짝이 맞는다)
static func inset(p: PackedVector2Array, w: float) -> PackedVector2Array:
	var out := PackedVector2Array()
	var n := p.size()
	for i in n:
		var a := (p[i] - p[(i + n - 1) % n]).normalized()
		var b := (p[(i + 1) % n] - p[i]).normalized()
		var na := Vector2(a.y, -a.x)  # 바깥
		var nb := Vector2(b.y, -b.x)
		var mid := (na + nb).normalized()
		out.append(p[i] - mid * w / maxf(0.35, mid.dot(na)))
	return out


## 집을 따라 돌린 바닥 재질
static func turn_mat(mv, src: ShaderMaterial, b: Dictionary, id: String) -> ShaderMaterial:
	var m := src.duplicate() as ShaderMaterial
	var a := deg_to_rad(float(b["data"]["shape"]["turn"]))
	m.set_shader_parameter("uv_turn", Vector2(cos(a), sin(a)))
	mv._mats[id] = m  # 어둠 텍스처(map_light._dark_mats)가 이름으로 찾는다
	return m


## 건물마다 한 번: 둘레·안쪽 둘레·바깥벽 칸·집 밖 칸을 정한다
static func prepare(m, b: Dictionary) -> void:
	var d: Dictionary = b["data"]["shape"]
	var rc: Rect2i = b["rect"]
	var p := outline(d, rc.position)
	b["outline"] = p
	b["inline"] = inset(p, m.HT * 2.0)
	var smooth := String(d.get("type", "poly")) == "round"
	b["fronts"] = _curves(p, smooth, true, false)
	b["backs"] = _curves(b["inline"], smooth, false, true)


static func inside(b: Dictionary, c: Vector2i) -> bool:
	return Geometry2D.is_point_in_polygon(Vector2(c) + Vector2(0.5, 0.5), b["outline"])


static func edge_dist(b: Dictionary, c: Vector2i) -> float:
	var q := Vector2(c) + Vector2(0.5, 0.5)
	var p: PackedVector2Array = b["outline"]
	var best := INF
	for i in p.size():
		best = minf(best, Geometry2D.get_closest_point_to_segment(q, p[i], p[(i + 1) % p.size()]).distance_to(q))
	return best


## 바깥벽 칸(그림은 둘레 벽이 맡는다)과 그 가운데 앞벽 칸을 나눈다. 칸막이가 닿는 벽 칸은 칸막이도 이어 그린다
static func sort_rim(m, b: Dictionary, i: int) -> void:
	var rc: Rect2i = b["rect"]
	var rim := {}
	var south := {}
	for y in range(rc.position.y, rc.end.y):
		for x in range(rc.position.x, rc.end.x):
			var c := Vector2i(x, y)
			if m.owner.get(c, -1) == i and edge_dist(b, c) < RIM:
				rim[c] = true
				var f := _front_near(b, Vector2(c) + Vector2(0.5, 0.5))
				if not f.is_empty() and float(f["d"]) < RIM + 0.05:
					south[c] = true
	b["rim"] = rim
	b["south"] = south


static func _front_near(b: Dictionary, q: Vector2) -> Dictionary:
	var best := {}
	for k in (b["fronts"] as Array).size():
		var cv: Bend = b["fronts"][k]
		var x := cv.near(q)
		var d := (cv.at(x)[0] as Vector2).distance_to(q)
		if best.is_empty() or d < float(best["d"]):
			best = {"k": k, "x": x, "d": d}
	return best


## 둘레에서 앞(또는 뒤)벽 줄을 뽑는다. 서 → 동 차례. flip = 법선을 방 안쪽으로(뒷벽의 안면)
static func _curves(p: PackedVector2Array, smooth: bool, front: bool, flip: bool) -> Array:
	var n := p.size()
	var ok := []
	for i in n:
		var e := (p[(i + 1) % n] - p[i]).normalized()
		var nz := -e.x  # 바깥 법선 = (e.y, -e.x)
		ok.append(nz > FRONT if front else nz < -FRONT)
	var out: Array = []
	var start := 0
	while start < n and ok[start] and ok[(start + n - 1) % n]:
		start += 1
	var i := 0
	while i < n:
		var k := (start + i) % n
		if not ok[k]:
			i += 1
			continue
		var pts := PackedVector2Array([p[k]])
		while i < n and ok[(start + i) % n]:
			pts.append(p[(start + i + 1) % n])
			i += 1
			if not smooth:
				break
		if front:
			pts.reverse()  # 앞벽은 둘레가 동 → 서로 돈다
		var nr := PackedVector2Array()
		for j in pts.size():
			var a := (pts[mini(j + 1, pts.size() - 1)] - pts[maxi(j - 1, 0)]).normalized()
			nr.append(Vector2(-a.y, a.x))  # 서 → 동으로 갈 때 남쪽(카메라 쪽)
		out.append(Bend.new(pts, nr))
	return out


# ── 쌓기 ───────────────────────────────────────────
## 바닥(둘레까지)·앞벽·문·위층 바깥벽·지붕
static func build(m, b: Dictionary, i: int) -> void:
	var k := int(b["data"].get("storey", 0))
	var y0 := float(b["data"].get("base", m.grid.height((b["rect"] as Rect2i).get_center())))
	b["base_y"] = y0
	m._grp = "base"
	_floor(m, b, i, k, y0)
	if b["data"].has("well"):
		_well(m, b, y0)
	var y1: float = m._top_of(b, y0)
	for f in (b["fronts"] as Array).size():
		_front(m, b, i, f, y0, y1)
	_ring(m, b, "front", true, y1)
	_ring(m, b, "cut", true, y0 + float(m.CUT_H))
	if k == 0:
		_facade(m, b)
		if b["data"].has("roof"):
			m._grp = "roof"
			_roof(m, b)
	elif k > 0:
		m._grp = "base"
		for cv: Bend in b["fronts"]:
			m.warp = cv
			m.panel(b["style"]["trim"], 0.0, cv.length, y0 - 0.24, y0, 0.0, 0.06, Color(0.85, 0.85, 0.85), false)
		m.warp = null
	m._grp = "base"


## 뒷벽 안면과 그 윗면 — 안쪽 벽(inner)과 함께 다시 쌓는다
static func inner(m, b: Dictionary) -> void:
	var y0 := float(b["base_y"])
	var y1 := minf(m._top_of(b, y0), y0 + float(m.in_h(b)))
	m._grp = "inner"
	var row := (b["rect"] as Rect2i).position.y
	for cv: Bend in b["backs"]:
		m.warp = cv
		m.Inner.wall(m, b, 0.0, cv.length, y0, y1, 0.0, row)
	m.warp = null
	_ring(m, b, "inner", false, y1)
	m._grp = "base"


## 벽 두께의 윗면(front = 앞벽 줄, 아니면 나머지)
static func _ring(m, b: Dictionary, grp: String, front: bool, y: float) -> void:
	m._grp = grp
	var a: PackedVector2Array = b["outline"]
	var e: PackedVector2Array = b["inline"]
	var n := a.size()
	var key := String(b["style"]["cap"])
	var cut := grp == "cut"
	for i in n:
		var j := (i + 1) % n
		var nz := -(a[j] - a[i]).normalized().x
		if (nz > FRONT) != front:
			continue
		var col: Color = Color(0.34, 0.31, 0.29) if cut else m.CAP_K
		m._quad1(key, _v(a[i], y), _v(a[j], y), _v(e[j], y), _v(e[i], y), Vector3.UP, col)
		if not cut:  # 갓돌 테(바깥·안쪽 밝은 줄)
			for q: Array in [[a, e, 1.2], [e, a, 0.72]]:
				m._quad1(key, _v(q[0][i], y + 0.004), _v(q[0][j], y + 0.004), _v((q[0][j] as Vector2).lerp(q[1][j], 0.16), y + 0.004), _v((q[0][i] as Vector2).lerp(q[1][i], 0.16), y + 0.004), Vector3.UP, Color(q[2], q[2], q[2]))
	m._grp = "base"


static func _v(p: Vector2, y: float) -> Vector3:
	return Vector3(p.x, y, p.y)


## 바깥벽 칸의 바닥: 꼴 안쪽은 집 바닥, 바깥쪽(1층)은 마당 재질
static func _floor(m, b: Dictionary, _i: int, k: int, y0: float) -> void:
	var fk := String(b["data"].get("floor", b["style"].get("floor", "paver")))
	if fk == "":
		fk = "paver"
	var poly := inset(b["outline"], 0.12)
	if turned(b):  # 마루 널·판석도 집을 따라 돈다: 방 칸까지 모두 돌린 재질로 덮는다(map_buildings가 "@"를 보고 재질을 돌린다)
		for c: Vector2i in m.room:
			if m.room[c] == _i and not b["rim"].has(c) and not m.steps.has(c) and m.grid.height(c) <= int(y0):
				for q: PackedVector2Array in Geometry2D.intersect_polygons(PackedVector2Array([Vector2(c), Vector2(c) + Vector2(1, 0), Vector2(c) + Vector2(1, 1), Vector2(c) + Vector2(0, 1)]), poly):
					fan(m, fk + "@", q, y0 + 0.008, Color.WHITE)
		fk += "@"
	for c: Vector2i in b["rim"]:
		if k == 0:
			for d: Vector2i in [Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i(1, 1), Vector2i(-1, 1)]:
				var n := c + d
				if m.grid.in_bounds(n) and not m.grid.has_flag(n, "wall") and not m.room.has(n):
					m._flat(m.mv.ruin_t.top_key(n), Rect2(c.x, c.y, 1, 1), m.mv.ruin_t.floor_h(n), 0.86)
					break
		var sq := PackedVector2Array([Vector2(c), Vector2(c) + Vector2(1, 0), Vector2(c) + Vector2(1, 1), Vector2(c) + Vector2(0, 1)])
		for q: PackedVector2Array in Geometry2D.intersect_polygons(sq, poly):
			fan(m, fk, q, y0 + 0.006, Color(0.8, 0.8, 0.8))


## 평평한 여러모꼴 판
static func fan(m, key: String, q: PackedVector2Array, y: float, col: Color) -> void:
	var t := Geometry2D.triangulate_polygon(q)
	for j in range(0, t.size(), 3):
		m._tri(key, _v(q[t[j]], y), _v(q[t[j + 1]], y), _v(q[t[j + 2]], y), Vector3.UP, col, col, col)


## 앞벽 한 줄: 문(벽 칸이 빈 자리)마다 끊고 인방을 건넨다
static func _front(m, b: Dictionary, i: int, f: int, y0: float, y1: float) -> void:
	var cv: Bend = b["fronts"][f]
	var gaps: Array = []
	var rc: Rect2i = b["rect"]
	if turned(b):  # 문은 데이터의 자리 하나뿐(벽 칸이 성긴 모서리를 문으로 보지 않는다)
		var ax := Vector2(1, 0).rotated(deg_to_rad(float(b["data"]["shape"]["turn"])))
		if absf((cv.nrm[0] as Vector2).dot(ax)) < 0.5:
			var dx := float(b["data"]["shape"].get("door", cv.length * 0.5))
			gaps.append(Vector2(dx - 0.62, dx + 0.62))
		rc = Rect2i()
	for y in range(rc.position.y, rc.end.y):
		for x in range(rc.position.x, rc.end.x):
			var c := Vector2i(x, y)
			if m.room.get(c, -1) != i or edge_dist(b, c) > 0.75:
				continue
			var q := _front_near(b, Vector2(c) + Vector2(0.5, 0.5))
			if q.is_empty() or int(q["k"]) != f:
				continue
			gaps.append(Vector2(float(q["x"]) - 0.62, float(q["x"]) + 0.62))
	gaps.sort_custom(func(a: Vector2, e: Vector2) -> bool: return a.x < e.x)
	var doors: Array = []
	for g: Vector2 in gaps:
		if not doors.is_empty() and g.x < (doors[-1] as Vector2).y + 0.3:
			doors[-1] = Vector2(doors[-1].x, maxf(doors[-1].y, g.y))
		else:
			doors.append(g)
	m.warp = cv
	var a := 0.0
	for g: Vector2 in doors + [Vector2(cv.length, cv.length)]:
		if g.x - a > 0.08:
			m._face(b, a, g.x, 0.0, y0, true, 0)
		if g.y > g.x:
			m._lintel(b, g.x, g.y, 0.0, y0, true)
		a = g.y
	m.warp = null
	m._grp = "base"


## 1층 위 바깥벽
static func _facade(m, b: Dictionary) -> void:
	var outer: Array = b["data"].get("outer", [])
	var st: Dictionary = (b["style"] as Dictionary).duplicate()
	st.erase("plinth")
	st.erase("buttress")
	var b2 := b.duplicate()
	b2["style"] = st
	for cv: Bend in b["fronts"]:
		m.warp = cv
		for k in range(1, outer.size()):
			m._grp = "up%d" % k
			var y0 := float(outer[k][0])
			var y1 := y0 + float(outer[k][1]) if k == outer.size() - 1 else float(outer[k + 1][0])
			m.Style.outer_wall(m, b2, 0.0, cv.length, y0, y1, 0.0)
			if k % 2 == 0 or not bool(st.get("plain", false)):
				m.panel(st["trim"], 0.0, cv.length, y0 - 0.16, y0 + 0.16, 0.0, 0.24)
	m.warp = null
	m._grp = "base"


static func _roof(m, b: Dictionary) -> void:
	var r: Dictionary = b["data"]["roof"]
	var y := float(b["eave_y"])
	if turned(b) and String(r.get("type", "ew")) != "flat":
		_turned_roof(m, b, r, y)
		return
	match String(r.get("type", "flat")):
		"cone":
			_cone(m, b, r, y)
		"parts":  # 꺾인 집: 날개마다 네모 지붕 [[x0, z0, x1, z1, {지붕 데이터}]...] (건물 왼위 칸에서)
			for q: Array in r["parts"]:
				var b2 := b.duplicate()
				var d2: Dictionary = (b["data"] as Dictionary).duplicate()
				d2["roof"] = q[4]
				b2["data"] = d2
				var o: Vector2i = (b["rect"] as Rect2i).position
				m.Roofs.new(m, b2).build_box(o.x + float(q[0]), o.x + float(q[2]), o.y + float(q[1]), o.y + float(q[3]), y)
		"deck":
			_deck(m, b, r, y)
		_:
			_flat(m, b, y)
	if r.has("dome"):
		var o: Vector2i = (b["rect"] as Rect2i).position
		var d: Array = r["dome"]
		preload("res://scenes/battle/building_dome.gd").build(m, b["style"], [o.x + float(d[0]), o.y + float(d[1]), d[2], d[3]], y)


## 비스듬한 집의 박공 지붕: 돌리기 전 네모로 쌓고 통째로 돌린다. 옆면이 보이므로 옆 박공(ew)·옆 처마(ns)를 따로 만든다
static func _turned_roof(m, b: Dictionary, r: Dictionary, y: float) -> void:
	var d: Dictionary = b["data"]["shape"]
	var c := Vector2((b["rect"] as Rect2i).position) + Vector2(float(d["at"][0]), float(d["at"][1]))
	var e := Vector2(float(d["w"]), float(d["d"])) * 0.5
	var b2 := b.duplicate()
	b2["box"] = Rect2(c - e, e * 2.0)
	var roofs: Object = m.Roofs.new(m, b2)
	m.warp = Turn.new(c, deg_to_rad(float(d["turn"])))
	roofs.build_box(c.x - e.x, c.x + e.x, c.y - e.y, c.y + e.y, y)
	var ax := Vector2(1, 0).rotated(deg_to_rad(float(d["turn"])))
	for cv: Bend in b["fronts"]:
		if absf((cv.nrm[0] as Vector2).dot(ax)) < 0.9:
			continue  # 앞면
		m.warp = cv
		if String(r.get("type", "ew")) == "ns":
			roofs.side_eave(cv.length, y, e.x)
		else:
			roofs.gable(0.0, cv.length, 0.0, y, 0.7)
	m.warp = null


## 옥상: 판석 + 내민 돌림띠 + 둘레 성가퀴
static func _flat(m, b: Dictionary, y: float) -> void:
	var o: PackedVector2Array = inset(b["outline"], -0.2)
	fan(m, "paver", o, y + 0.2, Color(0.72, 0.72, 0.72))
	for cv: Bend in b["fronts"]:
		m.warp = cv
		m.panel("block_top", 0.0, cv.length, y, y + 0.2, 0.0, 0.2, Color(1.05, 1.05, 1.03))
		var n := maxi(2, roundi(cv.length / 0.7))
		for i in n:
			var x := cv.length * (i + 0.5) / n
			m.panel("block_top", x - 0.09, x + 0.09, y - 0.22, y, 0.0, 0.16, Color(0.86, 0.86, 0.86), false)
	m.warp = null
	var ln := 0.0
	var next := 0.3
	for i in o.size():
		var a := o[i]
		var e := o[(i + 1) % o.size()]
		var seg := a.distance_to(e)
		while next < ln + seg:
			var p := a.lerp(e, (next - ln) / seg)
			var t := (e - a).normalized()
			m._box("masonry", _v(p - Vector2(t.y, -t.x) * 0.13, y + 0.5), Vector3(0.24, 0.3, 0.13), Basis(Vector3(t.x, 0, t.y), Vector3.UP, Vector3(-t.y, 0, t.x)), Color.WHITE * (1.0 - 0.18 * t.y), "block_top")
			next += 0.92
		ln += seg


## 배 갑판(별배, 2026-12-24): 널 바닥 + 둘레 나무 난간 + 부러진 돛대. masts = [[x, z, 높이, 동쪽으로 기운 정도]…](건물 왼위 칸에서)
static func _deck(m, b: Dictionary, r: Dictionary, y: float) -> void:
	var o: PackedVector2Array = b["outline"]
	fan(m, "floorboard", o, y + 0.04, Color(0.82, 0.8, 0.84))
	var ln := 0.0
	var next := 0.4
	for i in o.size():
		var a := o[i]
		var e := o[(i + 1) % o.size()]
		var seg := a.distance_to(e)
		if seg < 0.01:
			continue
		var t := (e - a) / seg
		var bs := Basis(Vector3(t.x, 0, t.y), Vector3.UP, Vector3(-t.y, 0, t.x))
		m._box("timber", _v(a.lerp(e, 0.5), y + 0.52), Vector3(seg * 0.5 + 0.04, 0.05, 0.09), bs, Color(1.05, 1.0, 0.95), "timber")
		m._box("timber", _v(a.lerp(e, 0.5), y + 0.08), Vector3(seg * 0.5 + 0.04, 0.08, 0.13), bs, Color(0.8, 0.76, 0.74), "timber")
		while next < ln + seg:
			m._box("timber", _v(a.lerp(e, (next - ln) / seg), y + 0.28), Vector3(0.05, 0.24, 0.05), bs, Color(0.92, 0.88, 0.85), "timber")
			next += 1.1
		ln += seg
	var p0: Vector2i = (b["rect"] as Rect2i).position
	for q: Array in r.get("masts", []):
		var h := float(q[2])
		var up := Vector3(float(q[3]), 1.0, 0.0).normalized()
		var foot := Vector3(p0.x + float(q[0]), y, p0.y + float(q[1]))
		m._box("timber", foot + up * h * 0.5, Vector3(0.2, h * 0.5, 0.2), Basis(up.cross(Vector3.BACK).normalized(), up, Vector3.BACK), Color.WHITE, "timber")
		m._box("iron", foot + up * h * 0.55, Vector3(0.24, 0.08, 0.24), Basis(up.cross(Vector3.BACK).normalized(), up, Vector3.BACK), Color.WHITE, "iron")


## 뾰족 지붕: 처마 → 꼭대기, 단마다 턱
static func _cone(m, b: Dictionary, r: Dictionary, y: float) -> void:
	var o: PackedVector2Array = inset(b["outline"], -float(r.get("eave", 0.35)))
	var mid := Vector2.ZERO
	for p in o:
		mid += p / o.size()
	var rad := 0.0
	for p in o:
		rad = maxf(rad, p.distance_to(mid))
	var h := rad * float(r.get("rise", 1.1))
	var key := String(r.get("key", "slate"))
	var tiers := maxi(2, roundi(rad / 0.9))
	var n := o.size()
	var ln := 0.0
	for i in n:
		var a := o[i]
		var e := o[(i + 1) % n]
		var nm := Vector2(e.y - a.y, a.x - e.x).normalized()
		var seg := a.distance_to(e)
		var k := 0.96 - 0.26 * nm.x - 0.1 * nm.y
		for j in tiers:
			var t0 := float(j) / tiers
			var t1 := float(j + 1) / tiers
			var ya := y + h * pow(t0, 1.12) + (0.09 if j > 0 else 0.0)
			var yb := y + h * pow(t1, 1.12)
			var pa := [a.lerp(mid, t0), e.lerp(mid, t0), e.lerp(mid, t1), a.lerp(mid, t1)]
			var v := [_v(pa[0], ya), _v(pa[1], ya), _v(pa[2], yb), _v(pa[3], yb)]
			var c0 := Color(k, k, k) * (0.86 + 0.2 * t0)
			var c1 := Color(k, k, k) * (0.98 + 0.2 * t1)
			c0.a = 1.0
			c1.a = 1.0
			var u := func(q: int) -> Vector2: return Vector2((ln + (seg if q in [1, 2] else 0.0)) * 32.0, -(v[q] as Vector3).y * 20.0 + (v[q] as Vector3).z * 25.0)
			m.quad_uv(key, v, [u.call(0), u.call(1), u.call(2), u.call(3)], Vector3(nm.x, 0.8, nm.y), [c0, c0, c1, c1])
			m._quad1(key, _v(pa[0], ya - 0.13), _v(pa[1], ya - 0.13), _v(pa[1], ya), _v(pa[0], ya), Vector3(nm.x, 0, nm.y), Color(0.42, 0.42, 0.45))
		ln += seg
	m._box("block_top", _v(mid, y + h + 0.05), Vector3(0.16, 0.12, 0.16), Basis(), Color.WHITE, "block_top")
	m._box("iron", _v(mid, y + h + 0.55), Vector3(0.04, 0.45, 0.04), Basis(), Color.WHITE, "iron")


## 가운데가 뚫린 층: 구멍 둘레 돌테·난간과 아래로 내려가는 안벽, 저 아래 바닥의 빛
static func _well(m, b: Dictionary, y: float) -> void:
	var w: Dictionary = b["data"]["well"]
	var o: Vector2i = (b["rect"] as Rect2i).position
	var c := Vector2(o) + Vector2(float(w["at"][0]), float(w["at"][1]))
	var r := float(w["r"])
	var dp := float(w.get("depth", 3.0))
	var g: Array = w.get("glow", [1.0, 0.85, 0.6])
	var glow := Color(float(g[0]), float(g[1]), float(g[2]))
	var n := 48
	var at := func(a: float, q: float, h: float) -> Vector3: return Vector3(c.x + sin(a) * q, h, c.y - cos(a) * q)
	# 구멍 칸의 남은 귀퉁이 바닥
	var fk := String(b["data"].get("floor", b["style"].get("floor", "paver")))
	var hole := PackedVector2Array()
	for i in n:
		hole.append(c + Vector2(sin(TAU * i / n), -cos(TAU * i / n)) * r)
	for cell: Vector2i in b.get("pit", {}):
		var sq := PackedVector2Array([Vector2(cell), Vector2(cell) + Vector2(1, 0), Vector2(cell) + Vector2(1, 1), Vector2(cell) + Vector2(0, 1)])
		for q: PackedVector2Array in Geometry2D.clip_polygons(sq, hole):
			fan(m, fk, q, y + 0.004, Color(0.9, 0.9, 0.9))
	var bot := PackedVector2Array()
	for i in n:
		var a0 := TAU * i / n
		var a1 := TAU * (i + 1) / n
		bot.append(c + Vector2(sin(a0), -cos(a0)) * r)
		var hint := Vector3(-sin(a0), 0, cos(a0))
		if cos((a0 + a1) * 0.5) > 0.0:  # 북쪽 안벽(남쪽을 본다)
			var k := 0.95 - 0.2 * -sin(a0)
			var hi := Color(k, k, k)
			var lo := glow * 0.55
			lo.a = 1.0
			m._quad(String(b["style"]["wall"]), at.call(a0, r, y - dp), at.call(a1, r, y - dp), at.call(a1, r, y), at.call(a0, r, y), hint, [lo, lo, hi, hi])
		# 돌테 + 난간("gaps": [[도, 반 폭]…] 다리 놓이는 자리는 비운다. 0 = 북쪽, 시계 방향)
		if (w.get("gaps", []) as Array).any(func(q: Array) -> bool: return absf(angle_difference(deg_to_rad(float(q[0])), (a0 + a1) * 0.5)) < deg_to_rad(float(q[1]))):
			continue
		for q: Array in [[r - 0.02, r + 0.22, y + 0.02, 1.15], [r + 0.04, r + 0.16, y + 0.52, 1.3]]:
			m._quad1("block_top", at.call(a0, q[0], q[2]), at.call(a1, q[0], q[2]), at.call(a1, q[1], q[2]), at.call(a0, q[1], q[2]), Vector3.UP, Color(q[3], q[3], q[3]))
		m._quad1("block_top", at.call(a0, r + 0.16, y + 0.42), at.call(a1, r + 0.16, y + 0.42), at.call(a1, r + 0.16, y + 0.52), at.call(a0, r + 0.16, y + 0.52), Vector3(sin(a0), 0, -cos(a0)), Color(0.8, 0.8, 0.8))
		if i % 3 == 0:
			m._box("block_top", at.call(a0, r + 0.1, y + 0.23), Vector3(0.045, 0.2, 0.045), Basis(), Color.WHITE, "block_top")
	fan(m, "paver", bot, y - dp, Color(glow.r * 0.85, glow.g * 0.85, glow.b * 0.85))

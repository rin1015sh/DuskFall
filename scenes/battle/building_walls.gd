extends RefCounted
## 집 안쪽 벽(칸막이·뒷벽·옆벽, 2026-12-23 — 사용자: 벽 윗면이 이어지지 않고 너무 낮다, 층고를 높게). map_buildings(m)의 조각 함수를 빌려 쓴다.
## 안쪽 벽은 모두 같은 높이(m.in_h)로 서서 윗면이 이어지고, 문 위는 인방이 건넌다.
## 벽이 높으면 북쪽 방을 가리므로, 사람(파티·전투 중인 이)이나 마우스가 있는 방과 그 방의 문을 가리는 벽 칸만 낮춘다(b.low) — 바뀔 때 inner 묶음만 다시 쌓는다.

const SEE := 0.8       # 높이 1이 북쪽으로 가리는 칸 수(카메라 기울기)
const LINTEL_H := 2.7  # 안쪽 문 구멍 높이
const YARD := -2       # 집 뒤(북쪽) 마당 — 뒷벽이 가리는 자리


## 방 나누기: 벽 사이 한 칸(문)을 뺀 바닥 칸을 잇는다. b.zone 칸 → 방 번호, b.doors 문 칸 → true
static func find_rooms(m, b: Dictionary, i: int) -> void:
	var rc: Rect2i = b["rect"]
	var zone := {}
	var doors := {}
	for y in range(rc.position.y, rc.end.y):
		for x in range(rc.position.x, rc.end.x):
			var c := Vector2i(x, y)
			if m.room.get(c, -1) == i and (m._own(i, c + Vector2i.LEFT) and m._own(i, c + Vector2i.RIGHT) or m._own(i, c + Vector2i.UP) and m._own(i, c + Vector2i.DOWN)):
				doors[c] = true
	var n := 0
	for y in range(rc.position.y, rc.end.y):
		for x in range(rc.position.x, rc.end.x):
			var c := Vector2i(x, y)
			if m.room.get(c, -1) != i or zone.has(c) or doors.has(c):
				continue
			var todo: Array[Vector2i] = [c]
			zone[c] = n
			while not todo.is_empty():
				var q: Vector2i = todo.pop_back()
				for d: Vector2i in [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]:
					if m.room.get(q + d, -1) == i and not zone.has(q + d) and not doors.has(q + d):
						zone[q + d] = n
						todo.append(q + d)
			n += 1
	b["zone"] = zone
	b["doors"] = doors


## 이 칸들이 있는 방 번호들(문 칸이면 양쪽 방, 집 뒤 마당이면 YARD)
static func zones_of(m, b: Dictionary, cells: Array) -> Array:
	var rc: Rect2i = b["rect"]
	var out := {}
	var back := reach(m, b)
	for c: Vector2i in cells:
		if b["zone"].has(c):
			out[b["zone"][c]] = true
		elif b["doors"].has(c):
			for d: Vector2i in [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]:
				if b["zone"].has(c + d):
					out[b["zone"][c + d]] = true
		elif c.y < rc.position.y and c.y >= rc.position.y - back and c.x >= rc.position.x and c.x < rc.end.x:
			out[YARD] = true
	var ks := out.keys()
	ks.sort()
	return ks


static func reach(m, b: Dictionary) -> int:
	return ceili(m.in_h(b) * SEE - 0.25)


## 방 번호들 → 낮출 벽 칸
static func low_cells(m, b: Dictionary, i: int, zones: Array) -> Dictionary:
	var rc: Rect2i = b["rect"]
	var see := {}
	for c: Vector2i in b["zone"]:
		if zones.has(b["zone"][c]):
			see[c] = true
			for d: Vector2i in [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]:
				if b["doors"].has(c + d):
					see[c + d] = true
	if zones.has(YARD):
		for x in range(rc.position.x, rc.end.x):
			see[Vector2i(x, rc.position.y - 1)] = true
	var low := {}
	for c: Vector2i in see:
		for k in range(1, reach(m, b) + 1):
			var w := c + Vector2i(0, k)
			if m._own(i, w):
				low[w] = true
	return low


## 그리는 벽 높이(앞벽 줄은 낮은 토막 — inner는 지붕을 걷었을 때만 보인다)
static func _y(m, b: Dictionary, c: Vector2i) -> float:
	return m._base(c) + float(m.CUT_H) if c.y == int(b["front_y"]) else m._wall_y(b, c)


static func build(m, b: Dictionary, i: int) -> void:
	var rc: Rect2i = b["rect"]
	m._grp = "inner"
	for y in range(rc.position.y, rc.end.y - 1):
		_row(m, b, i, y)
		for x in range(rc.position.x, rc.end.x):
			var c := Vector2i(x, y)
			if m._own(i, c):
				_cap(m, b, i, c)
			elif b["doors"].has(c) and m._own(i, c + Vector2i.UP) and m._own(i, c + Vector2i.DOWN):
				var h := minf(_y(m, b, c + Vector2i.UP), _y(m, b, c + Vector2i.DOWN))
				if h > m._base(c) + LINTEL_H + 0.2:  # 동서로 드나드는 문 위
					var r := Rect2(c.x + 0.5 - m.HT, c.y, m.HT * 2.0, 1.0)
					m._top(String(b["style"]["cap"]), r, h, m.CAP_K)
					m._coping(String(b["style"]["cap"]), r, h, [true, true, false, false], 0.07)
	m._grp = "base"


static func _row(m, b: Dictionary, i: int, y: int) -> void:
	var rc: Rect2i = b["rect"]
	var st: Dictionary = b["style"]
	var hw := 0.5 - float(m.HT)
	var z := y + 0.5 + float(m.HT)
	var x := rc.position.x
	var last := -99
	while x < rc.end.x:
		var c := Vector2i(x, y)
		if not m._own(i, c):
			x += 1
			continue
		var hy := _y(m, b, c)
		var y0: float = m._base(c)
		var e := x
		while m._own(i, Vector2i(e + 1, y)) and absf(_y(m, b, Vector2i(e + 1, y)) - hy) < 0.02 and is_equal_approx(m._base(Vector2i(e + 1, y)), y0):
			e += 1
		var lc := c + Vector2i.LEFT
		var rt := Vector2i(e + 1, y)
		var x0 := x - hw if m._own(i, lc) and _y(m, b, lc) > hy else x + hw
		var x1 := e + 1.0 + hw if m._own(i, rt) and _y(m, b, rt) > hy else e + 1.0 - hw
		var a := x0
		for xx in range(x, e + 1):
			var s := Vector2i(xx, y + 1)
			if not m._own(i, s):
				continue
			_face(m, b, a, xx + hw, z, y0, hy, y)
			a = xx + 1.0 - hw
			var sy := _y(m, b, s)
			if hy - sy > 0.05:  # 낮은 벽이 남쪽으로 이어지는 자리: 그 위로 남는 면
				m.wall(_inner_key(b), xx + hw, a, sy, hy, z, Color(0.94, 0.94, 0.94), 0.9)
				m.panel(String(st["trim"]), xx + hw, a, hy - 0.16, hy, z, 0.06)
		_face(m, b, a, x1, z, y0, hy, y)
		# 남북으로 드나드는 문 위 인방(양쪽이 가로 벽이고 둘 다 높을 때)
		var gap := x - last - 1
		if last > 0 and gap >= 1 and gap <= 3 and m._own(i, Vector2i(x + 1, y)) and m._own(i, Vector2i(last - 1, y)):
			var h := minf(hy, _y(m, b, Vector2i(last, y)))
			if h > y0 + LINTEL_H + 0.2:
				var g0 := last + 1.0 - hw
				var g1 := x + hw
				m.wall(_inner_key(b), g0, g1, y0 + LINTEL_H, h, z, Color(0.9, 0.9, 0.9))
				m.panel(String(st["trim"]), g0 - 0.1, g1 + 0.1, y0 + LINTEL_H - 0.04, y0 + LINTEL_H + 0.14, z, 0.07)
				m.panel(String(st["trim"]), g0, g1, h - 0.16, h, z, 0.06)
				var r := Rect2(g0, y + hw, g1 - g0, m.HT * 2.0)
				m._top(String(st["cap"]), r, h, m.CAP_K)
				m._coping(String(st["cap"]), r, h, [false, false, true, true], 0.07)
		last = e
		x = e + 1


static func _inner_key(b: Dictionary) -> String:
	return "masonry" if int(b["data"].get("storey", 0)) < 0 else String(b["style"]["inner"])


static func _face(m, b: Dictionary, x0: float, x1: float, z: float, y0: float, y1: float, row: int) -> void:
	if x1 - x0 < 0.05:
		return
	if y1 - y0 < float(m.CUT_H) + 0.1:
		m.wall(_inner_key(b), x0, x1, y0, y1, z, Color(0.94, 0.94, 0.94), 0.8)
	else:
		m.Style.inner_wall(m, b, x0, x1, y0, y1, z, row)


## 윗면: 가운데 + 이웃 쪽 팔. 팔은 이웃이 낮으면 이웃 높이로
static func _cap(m, b: Dictionary, i: int, c: Vector2i) -> void:
	var key := String(b["style"]["cap"])
	var y := _y(m, b, c)
	var ht := float(m.HT)
	var hw := 0.5 - ht
	var own := {}
	for d: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
		own[d] = m._own(i, c + d)
	var mid := Rect2(c.x + hw, c.y + hw, ht * 2.0, ht * 2.0)
	m._top(key, mid, y, m.CAP_K)
	m._coping(key, mid, y, [not own[Vector2i.LEFT], not own[Vector2i.RIGHT], not own[Vector2i.UP], not own[Vector2i.DOWN]], 0.07)
	for d: Vector2i in own:
		if not own[d]:
			continue
		var r := Rect2(c.x if d.x < 0 else c.x + 1.0 - hw, c.y + hw, hw, ht * 2.0) if d.x != 0 else Rect2(c.x + hw, c.y if d.y < 0 else c.y + 1.0 - hw, ht * 2.0, hw)
		var yy := minf(y, _y(m, b, c + d))
		m._top(key, r, yy, m.CAP_K)
		m._coping(key, r, yy, [false, false, true, true] if d.x != 0 else [true, true, false, false], 0.07)

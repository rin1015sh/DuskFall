extends RefCounted
## 집 안쪽 벽(칸막이·뒷벽·옆벽, 2026-12-23). map_buildings(m)의 조각 함수를 빌려 쓰고 벽면 꾸미기는 building_inner가 한다.
## 벽은 모두 같은 높이(m.in_h)로 서고 문 위는 인방이 건넌다. 사람(파티·전투 중인 이)이 있는 방을 가리는 벽은 **한 면씩** 점무늬로 사라졌다가 나가면 돌아온다.
## 사라진 벽(b.low)은 바닥 자취(CUT_H)만 남는다. 바뀔 때 inner 묶음을 다시 쌓고, 바뀐 벽만 따로 쌓은 그물(b.ghosts)이 서서히 사라지고 나타난다.

const SEE := 0.8       # 높이 1이 북쪽으로 가리는 칸 수(카메라 기울기)
const LINTEL_H := 2.7  # 안쪽 문 구멍 높이
const YARD := -2       # 집 뒤(북쪽) 마당 — 뒷벽이 가리는 자리
const LOW_SEC := 0.1   # 방이 바뀌고 이만큼 뒤에 벽을 바꾼다
const HOVER_SEC := 0.35  # 아무도 없는 집: 마우스가 이만큼 머문 방을 보여 준다(스치는 것은 무시)
const RISE_SEC := 1.6  # 방을 비우고 이만큼 지나야 벽이 돌아온다 — 일행이 줄지어 문을 지날 때 벽이 깜빡이지 않게
const GHOST_SEC := 0.25

static var _only := {}  # 이 칸들만 쌓는다(빈 값 = 전부) — 사라지고 나타나는 벽 그물
static var _raised := false  # 낮춘 칸도 원래 높이로


## 한 프레임: 가리는 벽 고르기 + 바뀌는 벽 비치기
static func update(m, b: Dictionary, i: int, delta: float, cells: Array, hover: Vector2i) -> void:
	_tick(m, b, i, delta)
	var zones := zones_of(m, b, cells)
	var hz := zones_of(m, b, [hover])
	if hz != b.get("hover_z", []):
		b["hover_z"] = hz
		b["hover_t"] = 0.0
	b["hover_t"] = float(b.get("hover_t", 0.0)) + delta
	if zones.is_empty() and float(b["hover_t"]) >= HOVER_SEC:  # 누가 안에 있으면 마우스로는 벽을 바꾸지 않는다
		zones = hz.duplicate()
	zones = hold_zones(b, zones, delta if m.forced == "" else RISE_SEC)
	if zones.is_empty() or zones == b.get("zones", []):
		b["low_wait"] = 0.0
		return
	b["low_wait"] = float(b.get("low_wait", 0.0)) + delta
	if float(b["low_wait"]) < LOW_SEC and b.has("zones") and m.forced == "":
		return
	var first: bool = not b.has("zones") or m.forced != "" or not bool(b["open"])
	b["zones"] = zones
	b["low_wait"] = 0.0
	var low := low_cells(m, b, i, zones)
	var old: Dictionary = b.get("low", {})
	if low == old:
		return
	var moves := moves_of(b, old, low)
	_end(b)
	var rise := {}
	for q: Array in moves:
		if q[2] > 0.5:
			rise.merge(q[0])
	b["low"] = low
	for c: Vector2i in m.owner:
		if m.owner[c] == i and not m.is_front(b, c):
			m._wall_vis[c] = m._wall_y(b, c)
			for n: Node in m.mv._props_at.get(c + Vector2i.DOWN, []):  # 벽에 건 소품
				if is_instance_valid(n) and n.has_meta("hung"):
					(n as Node3D).visible = not low.has(c)
	if first:
		_rebuild(m, b, i)
		return
	b["low"] = low.merged(rise)
	_rebuild(m, b, i)
	b["low"] = low
	b["ghosts"] = []
	for q: Array in moves:
		b["ghosts"].append(_ghost(m, b, i, q[0], q[1], q[2]))


## 지금 보여야 하는 방 + 방금 비운 방(RISE_SEC 안). 걷는 것은 바로, 세우는 것은 늦게
static func hold_zones(b: Dictionary, now: Array, delta: float) -> Array:
	var seen: Dictionary = b.get("seen_z", {})
	for z: int in seen.keys():
		seen[z] = float(seen[z]) + delta
		if float(seen[z]) >= RISE_SEC:
			seen.erase(z)
	for z: int in now:
		seen[z] = 0.0
	b["seen_z"] = seen
	var out := seen.keys()
	out.sort()
	return out


## 바뀌는 벽 묶음 [[칸들, 지금 비친 정도, 갈 곳]]: 비치던 중이면 그 정도에서 잇는다(처음부터 다시 하면 벽이 번쩍 섰다 사라진다)
static func moves_of(b: Dictionary, old: Dictionary, low: Dictionary) -> Array:
	var at := {}
	for g: Dictionary in b.get("ghosts", []):
		for c: Vector2i in g["cells"]:
			at[c] = float(g["f"])
	var sets := {}
	for c: Vector2i in low.merged(old):
		var goal := 0.0 if low.has(c) else 1.0
		if low.has(c) == old.has(c) and not at.has(c):
			continue
		var f := float(at.get(c, 1.0 - goal))
		if f == goal:
			continue
		var k := Vector2(f, goal)
		if not sets.has(k):
			sets[k] = {}
		sets[k][c] = true
	# 다 서지 못한 채 다시 걷히지도 않은 칸(옛 목록에 없는 비치는 칸)
	for c: Vector2i in at:
		if not low.has(c) and not old.has(c) and float(at[c]) < 1.0:
			var k := Vector2(float(at[c]), 1.0)
			if not sets.has(k):
				sets[k] = {}
			sets[k][c] = true
	return sets.keys().map(func(k: Vector2) -> Array: return [sets[k], k.x, k.y])


static func _tick(m, b: Dictionary, i: int, delta: float) -> void:
	if (b.get("ghosts", []) as Array).is_empty():
		return
	var done := true
	var up := false
	for g: Dictionary in b["ghosts"]:
		g["f"] = move_toward(float(g["f"]), float(g["goal"]), delta / GHOST_SEC)
		for mat: ShaderMaterial in g["mats"]:
			mat.set_shader_parameter("fade", g["f"])
		done = done and g["f"] == g["goal"]
		up = up or g["goal"] > 0.5
	if done:
		if up:
			_rebuild(m, b, i)
		_end(b)


static func _end(b: Dictionary) -> void:
	for g: Dictionary in b.get("ghosts", []):
		if is_instance_valid(g["node"]):
			(g["node"] as Node).free()
	b["ghosts"] = []


static func _ghost(m, b: Dictionary, i: int, cells: Dictionary, f: float, goal: float) -> Dictionary:
	_only = cells
	_raised = true
	build(m, b, i)
	_only = {}
	_raised = false
	var g := {"node": Node3D.new(), "mats": [], "f": f, "goal": goal, "cells": cells}
	(b["nodes"]["inner"] as Node3D).add_child(g["node"])
	_commit(m, g["node"], g["mats"], f)
	return g


static func _rebuild(m, b: Dictionary, i: int) -> void:
	var node: Node3D = b["nodes"]["inner"]
	for n: Node in node.get_children():
		if n is MeshInstance3D:
			n.free()
	build(m, b, i)
	_commit(m, node, null, 1.0)


## mats가 있으면(비치는 그물) 재질을 따로 떠서 거기 담는다. 그늘 판은 점무늬가 없어 비치는 그물에서는 뺀다
static func _commit(m, node: Node3D, mats: Variant, f: float) -> void:
	var meshes: Dictionary = m.commit_all()
	for k: String in meshes:
		var key := k.get_slice("|", 1)
		if key == "shade" and mats != null:
			continue
		var mi := MeshInstance3D.new()
		mi.mesh = meshes[k]
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		var mat: Material = m.mv._mats["shade_veil" if key == "shade" else "rt_" + key]
		if mats != null:
			mat = mat.duplicate()
			(mat as ShaderMaterial).set_shader_parameter("fade", f)
			(mats as Array).append(mat)
		mi.material_override = mat
		node.add_child(mi)


static func _draws(m, i: int, c: Vector2i) -> bool:
	return m._own(i, c) and (_only.is_empty() or _only.has(c)) and not (m.list[i] as Dictionary).get("rim", {}).has(c)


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
	b["runs"] = _runs(m, b, i)


## 벽 면 나누기: 갈림·귀퉁이 사이의 곧은 벽 한 줄(문 한 칸은 건너 잇는다). 칸 → 줄 번호, 갈림 칸은 -1
static func _runs(m, b: Dictionary, i: int) -> Dictionary:
	var rc: Rect2i = b["rect"]
	var out := {}
	var has := func(c: Vector2i) -> bool: return m._own(i, c) or b["doors"].has(c)
	var n := 0
	for y in range(rc.position.y, rc.end.y):
		for x in range(rc.position.x, rc.end.x):
			var c := Vector2i(x, y)
			if not m._own(i, c) or out.has(c):
				continue
			var h: bool = m._own(i, c + Vector2i.LEFT) or m._own(i, c + Vector2i.RIGHT)
			var v: bool = m._own(i, c + Vector2i.UP) or m._own(i, c + Vector2i.DOWN)
			if h and v:
				out[c] = -1
				continue
			var d := Vector2i.RIGHT if h or not v and has.call(c + Vector2i.RIGHT) else Vector2i.DOWN
			var side := Vector2i(d.y, d.x)
			var q := c
			while has.call(q) and rc.has_point(q):
				if m._own(i, q):
					if m._own(i, q + side) or m._own(i, q - side):
						break
					out[q] = n
				q += d
			n += 1
	return out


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
	var hit := {}
	b["front_low"] = false
	for c: Vector2i in see:
		for k in range(1, reach(m, b) + 1):
			var w := c + Vector2i(0, k)
			if m.is_front(b, w) and (not b.has("rim") or m._own(i, w)):
				b["front_low"] = true
			elif b.has("rim") and b["rim"].has(w):
				pass  # 둘레 벽은 앞벽만 걷힌다
			elif m._own(i, w):
				hit[w] = true
	# 가리는 칸이 든 면은 통째로 — 토막 난 벽이 남지 않게
	var runs: Dictionary = b["runs"]
	var gone := {}
	for c: Vector2i in hit:
		gone[runs[c]] = true
	gone.erase(-1)
	var low := {}
	for c: Vector2i in runs:
		if not _fixed(m, b, c) and (gone.has(runs[c]) or hit.has(c)):
			low[c] = true
	for c: Vector2i in runs:  # 둘레 벽이 다 사라진 갈림 칸도(홀로 선 기둥이 남지 않게)
		if runs[c] == -1 and not low.has(c) and not _fixed(m, b, c):
			var alone := true
			for d: Vector2i in [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]:
				alone = alone and (not m._own(i, c + d) or low.has(c + d))
			if alone:
				low[c] = true
	return low


## 방에 따라 낮아지지 않는 벽(앞벽·둘레 벽)
static func _fixed(m, b: Dictionary, c: Vector2i) -> bool:
	return m.is_front(b, c) or b.has("rim") and b["rim"].has(c)


## 그리는 벽 높이
static func _y(m, b: Dictionary, c: Vector2i) -> float:
	if m.is_front(b, c):
		return m._base(c) + float(m.CUT_H) if bool(b.get("front_low", true)) else m._wall_y(b, c)
	if _raised and _only.has(c):
		return minf(m._top_of(b, m._base(c)), m._base(c) + m.in_h(b))
	return m._wall_y(b, c)


static func build(m, b: Dictionary, i: int) -> void:
	m._tint = b.get("tint", {})
	var rc: Rect2i = b["rect"]
	m._grp = "inner"
	if b.has("outline") and _only.is_empty():
		m.Shape.inner(m, b)
		m._grp = "inner"
	for y in range(rc.position.y, rc.end.y - 1):
		_row(m, b, i, y)
		for x in range(rc.position.x, rc.end.x):
			var c := Vector2i(x, y)
			if _draws(m, i, c):
				_cap(m, b, i, c)
			elif b["doors"].has(c) and _draws(m, i, c + Vector2i.UP) and m._own(i, c + Vector2i.DOWN):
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
		if not _draws(m, i, c):
			x += 1
			continue
		var hy := _y(m, b, c)
		var y0: float = m._base(c)
		var e := x
		while _draws(m, i, Vector2i(e + 1, y)) and absf(_y(m, b, Vector2i(e + 1, y)) - hy) < 0.02 and is_equal_approx(m._base(Vector2i(e + 1, y)), y0):
			e += 1
		var lc := c + Vector2i.LEFT
		var rt := Vector2i(e + 1, y)
		var x0 := x - hw if m._own(i, lc) and _y(m, b, lc) > hy else x + hw
		var x1 := e + 1.0 + hw if m._own(i, rt) and _y(m, b, rt) > hy else e + 1.0 - hw
		var a := x0
		for xx in range(x, e + 1):
			var s := Vector2i(xx, y + 1)
			if not m._own(i, s) or _y(m, b, s) < y0 + float(m.CUT_H) + 0.05 and hy > y0 + 0.5:
				continue  # 남쪽 벽이 없거나 사라졌다 — 면이 이어진다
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
				m.Inner.lintel(m, b, g0, g1, y0 + LINTEL_H, h, z, y)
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
		m.wall(_inner_key(b), x0, x1, y0, y1, z, Color(0.35, 0.32, 0.3), 0.8)
	else:
		m.Inner.wall(m, b, x0, x1, y0, y1, z, row)


## 윗면: 가운데 + 이웃 쪽 팔. 팔은 이웃이 낮으면 이웃 높이로
static func _cap(m, b: Dictionary, i: int, c: Vector2i) -> void:
	var key := String(b["style"]["cap"])
	var y := _y(m, b, c)
	var ht := float(m.HT)
	var hw := 0.5 - ht
	var low: bool = y < m._base(c) + float(m.CUT_H) + 0.05
	var ck: Color = Color(0.34, 0.31, 0.29) if low else m.CAP_K  # 사라진 벽 자취는 어둡게 깔린 돌 줄
	var own := {}
	for d: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
		own[d] = m._own(i, c + d)
	var mid := Rect2(c.x + hw, c.y + hw, ht * 2.0, ht * 2.0)
	m._top(key, mid, y, ck)
	if not low:
		m._coping(key, mid, y, [not own[Vector2i.LEFT], not own[Vector2i.RIGHT], not own[Vector2i.UP], not own[Vector2i.DOWN]], 0.07)
	for d: Vector2i in own:
		if not own[d]:
			continue
		var r := Rect2(c.x if d.x < 0 else c.x + 1.0 - hw, c.y + hw, hw, ht * 2.0) if d.x != 0 else Rect2(c.x + hw, c.y if d.y < 0 else c.y + 1.0 - hw, ht * 2.0, hw)
		var yy := minf(y, _y(m, b, c + d))
		m._top(key, r, yy, ck if yy > m._base(c) + 0.2 else Color(0.34, 0.31, 0.29))
		if yy > m._base(c) + 0.2:
			m._coping(key, r, yy, [false, false, true, true] if d.x != 0 else [true, true, false, false], 0.07)

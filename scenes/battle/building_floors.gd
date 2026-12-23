extends RefCounted
## 건물 층 그림(맵 `houses` 도면 — scripts/rules/house_plans.gd가 펴 놓은 art.buildings의 house·storey·outer·stairs, 2026-12-22):
## 오르내리는 계단, 복층 앞면(기둥·들보·난간)과 오르는 디딤, 2층부터의 바깥벽. map_buildings(m)가 조각 함수(wall·panel·_quad)를 빌려준다.

const RAIL_H := 0.5
const TREAD := 0.25  # 디딤 높이(유닛)


## 1층 위 바깥벽(층마다 묶음 up1, up2...): 문 위까지 통짜 한 면. 나무집은 위층이 조금 내밀고(밑에 그늘), 돌집은 층 띠.
static func facade(m, b: Dictionary) -> void:
	var outer: Array = b["data"].get("outer", [])
	var rc: Rect2i = b["rect"]
	var st: Dictionary = (b["style"] as Dictionary).duplicate()
	var jetty := 0.12 if st["trim"] == "timber" else 0.0
	st.erase("plinth")
	st.erase("buttress")
	var b2 := b.duplicate()
	b2["style"] = st
	var x0: float = rc.position.x + 0.5 - m.HT - jetty * 0.6
	var x1: float = rc.end.x - 0.5 + m.HT + jetty * 0.6
	var z: float = rc.end.y - 0.5 + m.HT + jetty
	for k in range(1, outer.size()):
		m._grp = "up%d" % k
		var y0 := float(outer[k][0])
		var y1 := y0 + float(outer[k][1]) if k == outer.size() - 1 else float(outer[k + 1][0])
		m.Style.outer_wall(m, b2, x0, x1, y0, y1, z)
		m.panel(st["trim"], x0 - 0.03, x1 + 0.03, y0 - 0.1, y0 + 0.1, z, 0.07)
		if jetty > 0.0:  # 내민 층을 받치는 들보 끝
			var n := maxi(2, roundi((x1 - x0) / 1.4))
			for i in n + 1:
				var x := lerpf(x0 + 0.12, x1 - 0.12, float(i) / n)
				m.panel(st["trim"], x - 0.07, x + 0.07, y0 - 0.24, y0 - 0.1, z - 0.02, 0.05, Color(0.8, 0.8, 0.8))
	m._grp = "base"


## 위층 앞벽 밑의 마루 두께(잘라 낸 단면 — 아래층 앞벽 위에 얹힌 것처럼)
static func slab(m, b: Dictionary) -> void:
	var rc: Rect2i = b["rect"]
	var y := float(b["data"]["base"])
	m._grp = "base"
	m.panel(b["style"]["trim"], rc.position.x + 0.5 - m.HT, rc.end.x - 0.5 + m.HT, y - 0.22, y, rc.end.y - 0.5 + m.HT, 0.05, Color(0.85, 0.85, 0.85), false)


## 아직 못 찾은 숨은 방: 벽 높이의 판으로 덮고 안의 소품을 감춘다. 숨은 문을 찾으면(그 칸 벽이 걷힘 — walls_opened) 다시 쌓으며 벗는다
static func hidden_rooms(m, b: Dictionary) -> void:
	for q: Dictionary in b["data"].get("hidden", []):
		var shut: bool = m.grid.has_flag(Vector2i(int(q["by"][0]), int(q["by"][1])), "wall")
		var r := Rect2i(int(q["rect"][0]), int(q["rect"][1]), int(q["rect"][2]), int(q["rect"][3]))
		for c: Vector2i in m.mv._props_at:
			if r.has_point(c):
				for n: Node3D in m.mv._props_at[c]:
					if is_instance_valid(n):
						n.visible = not shut
		if not shut:
			continue
		var y := float(b["data"]["base"]) + float(m.in_h(b))
		var z0 := r.position.y - 0.5 + float(m.HT)
		var z1 := r.end.y + 0.5 - float(m.HT)
		var x0 := r.position.x - 0.5 + float(m.HT)
		var x1 := r.end.x + 0.5 - float(m.HT)
		m._grp = "base"
		m._top("planks", Rect2(x0, z0, x1 - x0, z1 - z0), y, Color(0.42, 0.42, 0.45))


static func _keys(b: Dictionary) -> Array:
	return ["planks", "timber"] if b["style"]["trim"] == "timber" else ["paver", "block_top"]


## 층계: U = 위층까지 북쪽으로 오르는 디딤, N = 마루에 난 구멍으로 내려가는 디딤 + 난간
static func stairs(m, b: Dictionary) -> void:
	var up_y := 0.0
	var outer: Array = b["data"].get("outer", [])
	for s: Array in b["data"].get("stairs", []):
		var c := Vector2i(int(s[0]), int(s[1]))
		var y0 := float(m.grid.height(c))
		if String(s[2]) == "U":
			up_y = float(outer[1][0]) if outer.size() > 1 else y0 + 2.0
			if int(b["data"]["storey"]) != 0:
				up_y = y0 + float(b["data"].get("up", 2.0))
			_flight(m, b, Rect2(c.x + 0.1, c.y + 0.04, 0.8, 0.9), y0, up_y, Vector2i.UP)
		else:
			_hole(m, b, c, y0)


## 디딤 한 줄: 네모 r 안에서 dir 쪽으로 y0 → y1. 남쪽에서 보이는 면(챌판·윗면·옆판)만.
static func _flight(m, b: Dictionary, r: Rect2, y0: float, y1: float, dir: Vector2i) -> void:
	var ks := _keys(b)
	var n := maxi(2, roundi((y1 - y0) / TREAD))
	for i in n:
		var ya := y0 + (y1 - y0) * i / n
		var yb := y0 + (y1 - y0) * (i + 1) / n
		var t: Rect2
		match dir:
			Vector2i.UP:
				var d := r.size.y / n
				t = Rect2(r.position.x, r.end.y - d * (i + 1), r.size.x, d)
				m.wall(ks[0], t.position.x, t.end.x, ya, yb, t.end.y, Color(1.0, 0.97, 0.94), 0.9)
			Vector2i.DOWN:
				var d := r.size.y / n
				t = Rect2(r.position.x, r.position.y + d * i, r.size.x, d)
			_:
				var d := r.size.x / n
				t = Rect2(r.position.x + d * i if dir.x > 0 else r.end.x - d * (i + 1), r.position.y, d, r.size.y)
				m.wall(ks[0], t.position.x, t.end.x, y0, yb, t.end.y, Color(1.0, 0.97, 0.94), 0.9)
		var k := 1.05 + 0.15 * i / n
		var top: String = "floorboard" if ks[0] == "planks" else ks[0]
		m._flat(top, t, yb, k)
		m._flat(top, Rect2(t.position.x, t.end.y - 0.04, t.size.x, 0.04), yb + 0.003, k * 1.2)  # 디딤코
	if dir == Vector2i.UP:  # 양옆 옆판(계단을 따라 오르는 테)
		for x: float in [r.position.x - 0.05, r.end.x]:
			for i in n:
				var z1 := r.end.y - r.size.y * i / n
				var yy := y0 + (y1 - y0) * (i + 1) / n
				m.wall(ks[1], x, x + 0.05, yy - (y1 - y0) / n, yy + 0.05, z1 + 0.01, Color(0.9, 0.88, 0.86), 0.9)
				m._flat(ks[1], Rect2(x, z1 - r.size.y / n, 0.05, r.size.y / n), yy + 0.05, 1.05)


static func _hole(m, b: Dictionary, c: Vector2i, y: float) -> void:
	var ks := _keys(b)
	var r := Rect2(c.x + 0.1, c.y + 0.08, 0.8, 0.84)
	m._flat(ks[0], r, y + 0.010, 0.22)
	for i in 5:  # 북쪽 끝에서 남쪽 아래로 내려가는 디딤(점점 어둡게 — 앞 가장자리가 깊은 쪽을 가린다)
		var k := 1.25 - 0.2 * i
		var z := r.position.y + 0.02 + i * 0.16
		m._flat("floorboard" if ks[0] == "planks" else ks[0], Rect2(r.position.x + 0.04, z, r.size.x - 0.08, 0.11), y + 0.014, k)
	for q: Rect2 in [Rect2(c.x + 0.03, c.y + 0.02, 0.07, 0.95), Rect2(c.x + 0.9, c.y + 0.02, 0.07, 0.95), Rect2(c.x + 0.03, c.y + 0.92, 0.94, 0.06)]:
		m._flat(ks[1], q, y + 0.02, 1.25)
	for x: float in [c.x + 0.03, c.x + 0.89]:  # 모서리 기둥 + 옆 난간(옆이라 얇은 윗면만 보인다)
		for z: float in [c.y + 0.12, c.y + 0.96]:
			m.panel(ks[1], x, x + 0.08, y, y + RAIL_H, z, 0.02, Color(1.2, 1.18, 1.15), false)
		m._flat(ks[1], Rect2(x + 0.01, c.y + 0.1, 0.06, 0.86), y + RAIL_H, 1.3)


## 남쪽을 보는 난간: 기둥 + 가로대 둘
static func rail(m, b: Dictionary, x0: float, x1: float, y: float, z: float) -> void:
	var k: String = _keys(b)[1]
	m.panel(k, x0, x1, y + RAIL_H - 0.08, y + RAIL_H, z, 0.05, Color(1.1, 1.08, 1.05))
	m.panel(k, x0, x1, y + 0.2, y + 0.25, z, 0.03, Color(0.9, 0.9, 0.9), false)
	var n := maxi(1, roundi((x1 - x0) / 0.5))
	for i in n + 1:
		var x := lerpf(x0 + 0.03, x1 - 0.03, float(i) / n)
		m.panel(k, x - 0.03, x + 0.03, y, y + RAIL_H - 0.08, z, 0.04, Color.WHITE, false)


## 복층의 동서 가장자리: 카메라에는 옆면이 안 보이므로 난간 윗대·기둥과 아래 바닥에 진 그늘로 높이를 알린다
static func _side_rails(m, b: Dictionary, i: int, c: Vector2i, h: int) -> void:
	var k: String = _keys(b)[1]
	for d: int in [-1, 1]:
		var n := c + Vector2i(d, 0)
		if m.room.get(n, -1) != i or m.grid.height(n) >= h:
			continue
		var x := float(c.x) if d < 0 else c.x + 1.0
		for z: float in [c.y + 0.34, c.y + 0.98]:
			m.panel(k, x - 0.05, x + 0.05, h, h + RAIL_H, z, 0.04, Color(1.1, 1.06, 1.02), false)
		m._flat(k, Rect2(x - 0.07, c.y, 0.14, 1.0), h + RAIL_H, 1.35)
		m._flat(k, Rect2(x - 0.09 if d > 0 else x, c.y, 0.09, 1.0), h + 0.012, 0.7)
		var y: float = float(m.grid.height(n)) + 0.02
		var a := Color(0, 0, 0, 0.5)
		var o := Color(0, 0, 0, 0.0)
		var xe := x + d * 0.8
		m._quad("shade", Vector3(x, y, c.y), Vector3(xe, y, c.y), Vector3(xe, y, c.y + 1.0), Vector3(x, y, c.y + 1.0), Vector3.UP, [a, o, o, a])


## 복층: 남쪽으로 낮아지는 방 칸 변마다 앞면 — 어두운 안쪽(마루 밑) + 기둥 + 마루 들보 + 난간. 오르는 칸(1단계)은 디딤으로.
static func lofts(m, b: Dictionary, i: int) -> void:
	var rc: Rect2i = b["rect"]
	var base := int(b["data"]["base"])
	var ks := _keys(b)
	for y in range(rc.position.y, rc.end.y):
		for x in range(rc.position.x, rc.end.x):
			var c := Vector2i(x, y)
			if m.room.get(c, -1) != i:
				continue
			var h: int = m.grid.height(c)
			if m.steps.has(c):
				var d: Vector2i = m.steps[c]
				_flight(m, b, Rect2(c.x + 0.06, c.y, 0.88, 1.0) if d.x == 0 else Rect2(c.x, c.y + 0.06, 1.0, 0.88), float(base), float(m.grid.height(c + d)), d)
				continue
			var s := c + Vector2i.DOWN
			if h >= base + 2:
				_side_rails(m, b, i, c, h)
			if h <= base or m.room.get(s, -1) != i or m.grid.height(s) >= h:
				continue
			var y0 := float(base)
			var y1 := float(h)
			var z := c.y + 1.0
			var xa: float = c.x - (0.5 - m.HT if m._own(i, c + Vector2i.LEFT) else 0.0)  # 바깥벽은 얇다 — 벽까지 이어 막는다
			var xb: float = c.x + 1.0 + (0.5 - m.HT if m._own(i, c + Vector2i.RIGHT) else 0.0)
			if h - base == 1 and not m.steps.has(s):  # 한 단짜리 단(제단): 난간·마루 밑 없이 돌단
				m.wall("ashlar", xa, xb, y0, y1, z, Color(0.95, 0.95, 0.93), 0.8)
				m.panel("block_top", xa, xb, y1 - 0.16, y1 + 0.01, z, 0.07, Color(1.05, 1.05, 1.03))
				continue
			var dark := Color(0.42, 0.4, 0.42)
			for q: Array in ([[xa, float(c.x)], [c.x + 1.0, xb]] if m.steps.has(s) else [[xa, xb]]):
				if q[1] - q[0] < 0.01:
					continue
				m.wall(ks[0], q[0], q[1], y0, y1, z - 0.02, Color(0.85, 0.83, 0.82), 0.8)
				m._quad(ks[0], Vector3(q[0], y1 - 0.8, z - 0.01), Vector3(q[1], y1 - 0.8, z - 0.01), Vector3(q[1], y1 - 0.2, z - 0.01), Vector3(q[0], y1 - 0.2, z - 0.01), Vector3(0, 0, 1),
					[Color(0.85, 0.83, 0.82), Color(0.85, 0.83, 0.82), dark, dark])  # 마루 밑 그늘
				m.panel(ks[1], q[0], q[1], y1 - 0.2, y1 + 0.02, z, 0.07, Color(1.15, 1.12, 1.1))
			if m.steps.has(s):
				continue
			m.panel(ks[1], c.x - 0.06, c.x + 0.06, y0, y1 - 0.2, z, 0.05, Color(1.1, 1.08, 1.05), false)
			rail(m, b, c.x, c.x + 1.0, y1, z - 0.06)

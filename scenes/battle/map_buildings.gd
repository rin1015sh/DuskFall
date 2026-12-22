extends "res://scenes/battle/ruin_mesh.gd"
## 건물 층(맵 `art.buildings`, 2026-12-22 그래픽 전면 개선): 벽 칸으로 된 방을 '집'으로 그린다 — 얇은 벽·양식별 재질·창·문틀·지붕.
## 규칙은 그대로(벽 칸 = 막힘·시야·엄폐). 여기는 그림만: 이 층이 맡은 벽 칸은 terrain_ruin이 돌 상자로 그리지 않는다.
## 데이터: {"rect": [x0, y0, x1, y1](벽 칸까지, 끝 포함), "style": STYLES 키, "roof": {...} 또는 없음(지붕 없는 폐가), "floor": 재질 키, "lit": 창에 불}
##   roof: {"type": "ew"(용마루 동서)|"ns"(용마루 남북 — 앞에 박공), "key": 지붕 재질, "rise": 물매(칸당 높이), "eave": 처마,
##          "sag": 처짐, "holes": [[x, z, 반지름]...], "cross": [[x, 폭]...] 앞 박공, "dormers": [x...], "chimneys": [[x, z]...], "turret": [x, z, 폭, 높이]}
## 지붕 걷기: 파티(전투 중이면 싸우는 이 모두)가 안에 있거나 마우스가 올라가면 지붕과 앞벽 위쪽이 점무늬로 걷힌다(update).
## 카메라는 남쪽 위에서만 보므로 남쪽 면·윗면만 만든다(동서·북쪽 면은 화면에 안 나온다).

const V := preload("res://scenes/battle/view3d.gd")
const Style := preload("res://scenes/battle/building_styles.gd")
const Roofs := preload("res://scenes/battle/building_roofs.gd")
const HT := 0.27        # 벽 반 두께(칸) — 규칙은 한 칸 전부 막힘
const CUT_H := 0.42     # 걷었을 때 앞벽 높이
const FADE_SEC := 0.22
const HOLD_SEC := 0.5   # 마우스가 벗어난 뒤 이만큼 있다가 닫는다(깜빡임 방지)
const CAP_K := Color(0.6, 0.57, 0.55)  # 자른 면은 어둡게 — 마루와 갈리게
const DOOR_LO := Color(0.24, 0.22, 0.2)
const DOOR_HI := Color(0.07, 0.07, 0.08)
const GROUPS := ["base", "front", "cut", "roof"]

var mv
var grid: Node
var list: Array[Dictionary] = []
var owner := {}   # 벽 칸 → 건물 번호
var room := {}    # 안쪽 바닥 칸 → 건물 번호
var smokes: Array[Vector3] = []  # 불 땐 집 굴뚝 끝(map_air가 연기를 피운다)
var forced := ""  # "open"·"closed" — 캡처용(--roofs)
var _grp := "base"
var _wall_vis := {}  # 칸 → 고르기 광선용 벽 높이(view3d.cell_top)


func _init(host) -> void:
	mv = host
	grid = mv.grid
	for d: Dictionary in mv.art().get("buildings", []):
		var r: Array = d["rect"]
		var b := {"data": d, "rect": Rect2i(int(r[0]), int(r[1]), int(r[2]) - int(r[0]) + 1, int(r[3]) - int(r[1]) + 1),
			"style": Style.get_style(String(d.get("style", "cottage"))), "fade": 1.0, "hold": 0.0, "open": false, "nodes": {}, "mats": []}
		var i := list.size()
		list.append(b)
		var rc: Rect2i = b["rect"]
		b["eave_y"] = V.wall_base(grid, Vector2i(rc.position.x, rc.end.y - 1)) + float(b["style"]["h"]) if d.has("roof") else INF
		for y in range(rc.position.y, rc.end.y):
			for x in range(rc.position.x, rc.end.x):
				var c := Vector2i(x, y)
				if not grid.in_bounds(c):
					continue
				if grid.has_flag(c, "wall"):
					owner[c] = i
					_wall_vis[c] = _top_of(b, V.wall_base(grid, c))
				else:
					room[c] = i
		var hi := 0.0
		for c: Vector2i in owner:
			if owner[c] == i:
				hi = maxf(hi, float(_wall_vis[c]))
		b["y_top"] = hi
	if not list.is_empty():
		grid.set_meta("wall_vis", _wall_vis)


func owns(c: Vector2i) -> bool:
	return owner.has(c)


## 그림 벽 높이(드리운 그림자·문 맞춤·이웃 음영이 같은 값을 본다)
func wall_top(c: Vector2i) -> float:
	return _top_of(list[owner[c]], V.wall_base(grid, c))


## 바닥 높이 y0에 선 벽의 윗높이. 지붕 있는 집은 처마 높이까지만 — 바닥이 한 단 높은 방의 벽이 지붕을 뚫고 나왔다(2026-12-22)
func _top_of(b: Dictionary, y0: float) -> float:
	return minf(y0 + float(b["style"]["h"]), maxf(float(b["eave_y"]), y0 + 0.6))


## 안쪽 바닥 재질("" = 맵 바닥 그대로)
func floor_key(c: Vector2i) -> String:
	return String(list[room[c]]["data"].get("floor", list[room[c]]["style"].get("floor", ""))) if room.has(c) else ""


## 지붕 덮인 집 칸의 벽 윗높이(빛 판이 이보다 높은 면을 지붕으로 본다), 아니면 0
func roof_y(c: Vector2i) -> float:
	var i: int = owner.get(c, room.get(c, -1))
	if i < 0 or not list[i]["data"].has("roof"):
		return 0.0
	return float(list[i]["y_top"])


func roofed(c: Vector2i) -> bool:
	return room.has(c) and list[room[c]]["data"].has("roof")


func _st(key: String) -> SurfaceTool:
	return super._st(_grp + "|" + key)


# ── 쌓기 ───────────────────────────────────────────
func build(parent: Node3D) -> void:
	for i in list.size():
		_build_one(i, parent)


func _build_one(i: int, parent: Node3D) -> void:
	var b := list[i]
	var rc: Rect2i = b["rect"]
	b["front_y"] = rc.end.y - 1
	_grp = "base"
	for y in range(rc.position.y, rc.end.y):
		_row(i, b, y)
		for x in range(rc.position.x, rc.end.x):
			var c := Vector2i(x, y)
			if owner.get(c, -1) == i:
				_foot(c)
				_cap(i, b, c)
	if b["data"].has("roof"):
		_grp = "roof"
		Roofs.new(self, b).build()
	_grp = "base"
	var meshes := commit_all()
	var root := Node3D.new()
	root.name = "building_%d" % i
	parent.add_child(root)
	for g: String in GROUPS:
		var n := Node3D.new()
		n.name = g
		root.add_child(n)
		b["nodes"][g] = n
	for k: String in meshes:
		var g := k.get_slice("|", 0)
		var key := k.get_slice("|", 1)
		var mi := MeshInstance3D.new()
		mi.mesh = meshes[k]
		mi.name = key
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		if key == "shade":
			mi.material_override = mv._mats["shade_veil"]
			(b["nodes"][g] as Node3D).add_child(mi)
			continue
		var mat: ShaderMaterial = mv._mats["rt_" + key]
		if g == "front" or g == "roof":
			mat = mat.duplicate()
			if g == "roof":
				mat.set_shader_parameter("dark_on", false)  # 지붕은 바깥 빛
			mv._mats["rt_b%d_%s_%s" % [i, g, key]] = mat  # 어둠 텍스처(map_light._dark_mats)가 이름으로 찾는다
			b["mats"].append(mat)
		mi.material_override = mat
		(b["nodes"][g] as Node3D).add_child(mi)
	(b["nodes"]["cut"] as Node3D).visible = false


func _base(c: Vector2i) -> float:
	return V.wall_base(grid, c)


## 벽 밑 바닥: 벽이 얇아져 드러나는 땅을 이웃 바닥 재질로(네 귀퉁이마다)
func _foot(c: Vector2i) -> void:
	for q in 4:
		var d := Vector2i(-1 if q % 2 == 0 else 1, -1 if q < 2 else 1)
		var k := ""
		var h := _base(c)
		for n: Vector2i in [c + Vector2i(0, d.y), c + Vector2i(d.x, 0), c + d]:
			if grid.in_bounds(n) and not grid.has_flag(n, "wall"):
				k = mv.ruin_t.top_key(n)
				h = mv.ruin_t.floor_h(n)
				break
		if k == "":
			continue
		var x0 := c.x + (0.0 if d.x < 0 else 0.5)
		var z0 := c.y + (0.0 if d.y < 0 else 0.5)
		var w := Color(0.8, 0.8, 0.8)
		_quad1(k, Vector3(x0, h, z0), Vector3(x0 + 0.5, h, z0), Vector3(x0 + 0.5, h, z0 + 0.5), Vector3(x0, h, z0 + 0.5), Vector3.UP, w)


func _own(i: int, c: Vector2i) -> bool:
	return owner.get(c, -1) == i


## 벽 윗면(지붕을 걷으면 보이는 자른 면): 가운데 + 이웃 쪽 팔
func _cap(i: int, b: Dictionary, c: Vector2i) -> void:
	var st: Dictionary = b["style"]
	var y := _top_of(b, _base(c))
	var front: bool = c.y == int(b["front_y"])
	var rects: Array[Rect2] = [Rect2(c.x + 0.5 - HT, c.y + 0.5 - HT, HT * 2.0, HT * 2.0)]
	if _own(i, c + Vector2i.LEFT): rects.append(Rect2(c.x, c.y + 0.5 - HT, 0.5 - HT, HT * 2.0))
	if _own(i, c + Vector2i.RIGHT): rects.append(Rect2(c.x + 0.5 + HT, c.y + 0.5 - HT, 0.5 - HT, HT * 2.0))
	if _own(i, c + Vector2i.UP): rects.append(Rect2(c.x + 0.5 - HT, c.y, HT * 2.0, 0.5 - HT))
	if _own(i, c + Vector2i.DOWN): rects.append(Rect2(c.x + 0.5 - HT, c.y + 0.5 + HT, HT * 2.0, 0.5 - HT))
	var arm := [_own(i, c + Vector2i.LEFT), _own(i, c + Vector2i.RIGHT), _own(i, c + Vector2i.UP), _own(i, c + Vector2i.DOWN)]
	for r: Rect2 in rects:
		# 갓돌 테가 도는 변: 가운데는 팔이 없는 쪽, 팔은 긴 두 변
		var open := arm.map(func(v: bool) -> bool: return not v) if r == rects[0] else ([true, true, false, false] if r.size.x > r.size.y * 0.99 and r.position.x > c.x + 0.01 and r.end.x < c.x + 0.99 else [false, false, true, true])
		for g: Array in ([["front", y], ["cut", _base(c) + CUT_H]] if front else [["base", y]]):
			_grp = g[0]
			_top(String(st["cap"]), r, g[1], CAP_K)
			_coping(String(st["cap"]), r, g[1], open, 0.07)
		_grp = "base"


func _top(key: String, r: Rect2, y: float, col: Color) -> void:
	_quad1(key, Vector3(r.position.x, y, r.position.y), Vector3(r.end.x, y, r.position.y), Vector3(r.end.x, y, r.end.y), Vector3(r.position.x, y, r.end.y), Vector3.UP, col)


## 가로 한 줄의 남쪽 벽면: 이어진 토막마다 한 번에 꾸민다. 끊긴 틈(1~5칸)은 문 — 문틀 인방을 건넨다.
func _row(i: int, b: Dictionary, y: int) -> void:
	var rc: Rect2i = b["rect"]
	var x := rc.position.x
	var last := -99  # 앞 토막 끝 칸(다음 칸 x)
	while x < rc.end.x:
		var c := Vector2i(x, y)
		if not _own(i, c) or _own(i, c + Vector2i.DOWN) and not (_own(i, c + Vector2i.LEFT) or _own(i, c + Vector2i.RIGHT)):
			x += 1
			continue
		var e := x
		while e + 1 < rc.end.x and _own(i, Vector2i(e + 1, y)) and is_equal_approx(_base(Vector2i(e + 1, y)), _base(c)):
			e += 1
		var x0 := x + (0.0 if _own(i, c + Vector2i.LEFT) else 0.5 - HT)
		var x1 := e + (1.0 if _own(i, Vector2i(e + 1, y)) else 0.5 + HT)
		var outer := y == rc.end.y - 1
		# 남쪽으로 이어진 세로 벽 자리는 면이 없다 — 그 사이 토막만
		var a := x0
		for xx in range(x, e + 2):
			var stem := xx <= e and _own(i, Vector2i(xx, y + 1))
			if stem or xx == e + 1:
				var z_end := x1 if xx == e + 1 else xx + 0.5 - HT
				if z_end - a > 0.05:
					_face(b, a, z_end, y + 0.5 + HT, _base(c), outer, y)
				a = xx + 0.5 + HT
		if last > 0 and x - last >= 1 and x - last <= 5:
			_lintel(b, last - 0.5 + HT, x + 0.5 - HT, y + 0.5 + HT, _base(c), outer)
		last = e + 1
		x = e + 1


func _face(b: Dictionary, x0: float, x1: float, z: float, y0: float, outer: bool, row: int) -> void:
	var st: Dictionary = b["style"]
	var y1 := _top_of(b, y0)
	if outer:
		_grp = "front"
		Style.outer_wall(self, b, x0, x1, y0, y1, z)
		_grp = "cut"
		wall(String(st["wall"]), x0, x1, y0, y0 + CUT_H, z)
		if st.has("plinth"):
			panel(String(st["plinth"]), x0, x1, y0, y0 + minf(CUT_H, 0.32), z, 0.06)
		_grp = "base"
	else:
		Style.inner_wall(self, b, x0, x1, y0, y1, z, row)


func _lintel(b: Dictionary, x0: float, x1: float, z: float, y0: float, outer: bool) -> void:
	var st: Dictionary = b["style"]
	var y1 := _top_of(b, y0)
	_grp = "front" if outer else "base"
	wall(String(st["wall" if outer else "inner"]), x0, x1, y1 - 0.42, y1, z, Color(0.92, 0.92, 0.92))
	panel(String(st["trim"]), x0 - 0.12, x1 + 0.12, y1 - 0.5, y1 - 0.32, z, 0.07)
	_top(String(st["cap"]), Rect2(x0, z - HT * 2.0, x1 - x0, HT * 2.0), y1, CAP_K)
	if outer:
		_doorway(st, x0, x1, y0, y1 - 0.5, z)
	if outer and x1 - x0 < 1.6 and bool(st.get("porch", false)):
		# 문 위 작은 차양
		var ya := y1 - 0.36
		_quad1(String(st["trim"]), Vector3(x0 - 0.25, ya + 0.22, z), Vector3(x1 + 0.25, ya + 0.22, z), Vector3(x1 + 0.3, ya - 0.08, z + 0.5), Vector3(x0 - 0.3, ya - 0.08, z + 0.5), Vector3(0, 1, 0.5), Color.WHITE)
		wall(String(st["trim"]), x0 - 0.3, x1 + 0.3, ya - 0.17, ya - 0.08, z + 0.5, Color(0.7, 0.7, 0.7))
	_grp = "base"


## 지붕 덮인 집의 문 자리: 어두운 안쪽 + 문설주 + 활짝 연 문짝(넓은 틈이면 양쪽). front 묶음이라 다가가면 같이 걷힌다.
func _doorway(st: Dictionary, x0: float, x1: float, y0: float, y1: float, z: float) -> void:
	_quad(String(st["inner"]), Vector3(x0, y0, z - 0.1), Vector3(x1, y0, z - 0.1), Vector3(x1, y1, z - 0.1), Vector3(x0, y1, z - 0.1), Vector3(0, 0, 1), [DOOR_LO, DOOR_LO, DOOR_HI, DOOR_HI])
	var trim := String(st["trim"])
	var w := x1 - x0
	if w > 1.6:  # 넓은 틈: 벽널로 좁혀 문 하나 폭(1.2칸)만 어둡게 — 칸은 그대로 지나간다
		var leaf := (w - 1.2) * 0.5
		for s: Array in [[x0, x0 + leaf], [x1 - leaf, x1]]:
			wall("planks", s[0], s[1], y0, y1, z - 0.02, Color(0.82, 0.8, 0.78))
			for yy: float in [y0 + 0.3, y1 - 0.35]:
				panel("iron", s[0] + 0.05, s[1] - 0.05, yy, yy + 0.07, z - 0.02, 0.02, Color.WHITE, false)
	for px: float in [x0, x1 - 0.12]:
		panel(trim, px, px + 0.12, y0, y1, z, 0.05, Color.WHITE, false)


# ── 조각(양식·지붕이 같이 씀) ──────────────────────
## 남쪽을 보는 면(아래로 조금 어둡게)
func wall(key: String, x0: float, x1: float, y0: float, y1: float, z: float, col := Color.WHITE, foot := 0.78) -> void:
	var lo := Color(col.r * foot, col.g * foot, col.b * foot)
	_quad(key, Vector3(x0, y0, z), Vector3(x1, y0, z), Vector3(x1, y1, z), Vector3(x0, y1, z), Vector3(0, 0, 1), [lo, lo, col, col])


## 벽에서 out만큼 튀어나온 판(앞면 + 윗면 + 아래 드리운 그늘 띠)
func panel(key: String, x0: float, x1: float, y0: float, y1: float, z: float, out: float, col := Color.WHITE, shadow := true) -> void:
	_quad1(key, Vector3(x0, y0, z + out), Vector3(x1, y0, z + out), Vector3(x1, y1, z + out), Vector3(x0, y1, z + out), Vector3(0, 0, 1), col)
	_quad1(key, Vector3(x0, y1, z), Vector3(x1, y1, z), Vector3(x1, y1, z + out), Vector3(x0, y1, z + out), Vector3.UP, col)
	if shadow:
		var s := Color(0.42, 0.42, 0.45)
		_quad1(key, Vector3(x0, y0 - 0.07, z + 0.004), Vector3(x1, y0 - 0.07, z + 0.004), Vector3(x1, y0, z + 0.004), Vector3(x0, y0, z + 0.004), Vector3(0, 0, 1), s)


## 비스듬한 가새: (xa, ya) → (xb, yb), 세로 두께 t
func brace(key: String, xa: float, ya: float, xb: float, yb: float, t: float, z: float, col := Color.WHITE) -> void:
	_quad1(key, Vector3(xa, ya, z), Vector3(xb, yb, z), Vector3(xb, yb + t, z), Vector3(xa, ya + t, z), Vector3(0, 0, 1), col)


## 그림 UV를 도트 단위로 준 네모(지붕 — ruin_terrain uv_mode 1, 재질 256도트)
func quad_uv(key: String, p: Array, uv: Array, hint: Vector3, col: Array) -> void:
	var u := []
	for t: Vector2 in uv:
		u.append(t / 256.0)
	_tri(key, p[0], p[1], p[2], hint, col[0], col[1], col[2], u[0], u[1], u[2])
	_tri(key, p[0], p[2], p[3], hint, col[0], col[2], col[3], u[0], u[2], u[3])


static func h01(a: int, b: int, c: int) -> float:
	return float(hash(Vector3i(a, b, c)) % 100003) / 100003.0


## 광선이 어느 건물 바닥에 닿나 → 그 칸(없으면 -1,-1). 맵 전체 칸을 훑는 V.pick은 큰 맵에서 한 번에 50ms라 쓰지 않는다
func hover_cell(origin: Vector3, dir: Vector3) -> Vector2i:
	if absf(dir.y) < 0.001:
		return Vector2i(-1, -1)
	for b in list:
		var rc: Rect2i = b["rect"]
		var p := origin + dir * ((_base(rc.get_center()) - origin.y) / dir.y)
		var c := Vector2i(floori(p.x), floori(p.z))
		if rc.has_point(c):
			return c
	return Vector2i(-1, -1)


# ── 지붕 걷기 ───────────────────────────────────────
## cells = 지붕을 걷게 하는 사람들 칸, hover = 마우스 칸(없으면 (-1, -1))
func update(delta: float, cells: Array, hover: Vector2i) -> void:
	for b in list:
		if not b["data"].has("roof"):
			_set_open(b, true, 0.0)
			continue
		var rc: Rect2i = b["rect"]
		var want := false
		for c: Vector2i in cells:
			if rc.grow(1).has_point(c):
				want = true
				break
		if rc.has_point(hover):
			want = true
		if forced != "":
			want = forced == "open"
		if want:
			b["hold"] = HOLD_SEC
		else:
			b["hold"] = maxf(0.0, float(b["hold"]) - delta)
			want = float(b["hold"]) > 0.0
		_set_open(b, want, delta)


## 벽보다 키 큰 안쪽 소품(벽난로 굴뚝 등)은 지붕이 닫혀 있을 때 숨긴다 — 지붕을 뚫고 보인다
func _tall_inside(b: Dictionary) -> Array:
	if not b.has("tall"):
		var out: Array = []
		var rc: Rect2i = b["rect"]
		for c: Vector2i in mv._props_at:
			if not rc.has_point(c) or not b["data"].has("roof"):
				continue
			for n: Node3D in mv._props_at[c]:
				var o: Vector2 = mv.kit.origin(String(n.get_meta("kit_id", "")), String(n.get_meta("kit_variant", "")))
				if String(n.get_meta("kit_layer", "")) == "stand" and o.y / V.STEP_PX > 1.6:
					out.append(n)
		b["tall"] = out
	return b["tall"]


func _set_open(b: Dictionary, open: bool, delta: float) -> void:
	if not b.has("tall") or open != bool(b["open"]):
		for n: Node3D in _tall_inside(b):
			if is_instance_valid(n):
				n.visible = open
	if open != bool(b["open"]):
		b["open"] = open
		(b["nodes"]["cut"] as Node3D).visible = open
		var rc: Rect2i = b["rect"]
		for x in range(rc.position.x, rc.end.x):  # 고르기 광선도 보이는 높이로
			var c := Vector2i(x, rc.end.y - 1)
			if owner.has(c):
				_wall_vis[c] = _base(c) + (CUT_H if open else _top_of(b, _base(c)) - _base(c))
	var goal := 0.0 if open else 1.0
	var f := float(b["fade"])
	if f == goal:
		return
	f = goal if delta <= 0.0 or forced != "" else move_toward(f, goal, delta / FADE_SEC)
	b["fade"] = f
	for g: String in ["front", "roof"]:
		(b["nodes"][g] as Node3D).visible = f > 0.0
	for m: ShaderMaterial in b["mats"]:
		m.set_shader_parameter("fade", f)

extends Node3D
## 바닥 위 표시(이동 경로·범위·미리보기 칸·시야 원뿔·사거리 테두리).
## battle_scene.gd 안쪽 클래스에서 떼어 냄(2026-12-12).

const V := preload("res://scenes/battle/view3d.gd")
const Stealth := preload("res://scripts/rules/stealth.gd")
const Volleys := preload("res://scripts/rules/volleys.gd")
const TimeLoop := preload("res://scripts/rules/time_loop.gd")
const Boss := preload("res://scripts/rules/boss.gd")
const CaveIn := preload("res://scripts/rules/cave_in.gd")
const Interact := preload("res://scripts/rules/interact.gd")

## 바닥 위 표시(이동 경로·범위·미리보기 칸·시야 원뿔 등): 칸 윗면 높이에 얇게 깐 판(ImmediateMesh).
var scene: Node
var _im := ImmediateMesh.new()
var _mi := MeshInstance3D.new()
## 가리지 않는 판(사거리 테두리 — 나무·벽 위로 보인다)
var _im_top := ImmediateMesh.new()
var _mi_top := MeshInstance3D.new()
var _cur: ImmediateMesh = _im
var _dirty := true
var _g: Node

func _ready() -> void:
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.vertex_color_use_as_albedo = true
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.render_priority = 3
	_mi.mesh = _im
	_mi.material_override = m
	_mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(_mi)
	var mt := m.duplicate() as StandardMaterial3D
	mt.no_depth_test = true
	mt.render_priority = 4
	_mi_top.mesh = _im_top
	_mi_top.material_override = mt
	_mi_top.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(_mi_top)

func queue_redraw() -> void:
	_dirty = true

func _process(_delta: float) -> void:
	_dirty = _dirty or (scene.world.has("loop") or not (scene.world.get("boss", {}) as Dictionary).is_empty()) and scene.world["turns"].in_combat  # 예고 칸이 숨쉰다
	_dirty = _dirty or preload("res://scenes/battle/cone_view.gd").changed(scene)  # 원뿔 그릴 적이 바뀜(카메라·걸음)
	if not _dirty:
		return
	_dirty = false
	for im: ImmediateMesh in [_im, _im_top]:
		im.clear_surfaces()
		im.surface_begin(Mesh.PRIMITIVE_TRIANGLES)
		# 빈 표면은 만들 수 없어 보이지 않는 삼각형 하나로 연다
		_cur = im
		_tri(Vector3.ZERO, Vector3.ZERO, Vector3.ZERO, Color(0, 0, 0, 0))
	_cur = _im
	_draw()
	_im.surface_end()
	_im_top.surface_end()

func _tri(a: Vector3, b: Vector3, c: Vector3, col: Color) -> void:
	for p: Vector3 in [a, b, c]:
		_cur.surface_set_color(col)
		_cur.surface_add_vertex(p)

func _quad(a: Vector3, b: Vector3, c: Vector3, d: Vector3, col: Color) -> void:
	_tri(a, b, c, col)
	_tri(a, c, d, col)

## 칸 평면 점(칸 단위) → 그 자리 바닥 위(자연 지형은 언덕 면을 따라)
func _at(p: Vector2) -> Vector3:
	return V.flat(p, scene.map_view.ground_at(p) + V.LIFT * 4.0)

## 바닥 위 선(굵기 w 유닛). 점마다 그 칸 높이.
func _line(pts: Array, w: float, col: Color) -> void:
	for i in pts.size() - 1:
		var a: Vector3 = _at(pts[i])
		var b: Vector3 = _at(pts[i + 1])
		var dv := b - a
		var n := Vector3(-dv.z, 0, dv.x).normalized() * (w * 0.5)
		if n == Vector3.ZERO:
			continue
		_quad(a + n, b + n, b - n, a - n, col)

## 바닥 위 원(채움 + 테두리)
func _disc(center: Vector2, r: float, fill: Color, line: Color) -> void:
	var c: Vector3 = _at(center)
	var pts := []
	for i in 33:
		var a := TAU * i / 32.0
		pts.append(center + Vector2(cos(a), sin(a)) * r)
	for i in 32:
		var p0: Vector3 = V.flat(pts[i], c.y)
		var p1: Vector3 = V.flat(pts[i + 1], c.y)
		_tri(c, p0, p1, fill)
	_line(pts, 2.0 / V.T, line)

func _draw() -> void:
	var g: Node = scene.world["grid"]
	_g = g
	var d: Dictionary = scene.preview_data
	_entities(g)
	if scene.exploring:
		_explore_marks(g)
	if scene.alt_highlight:
		# BG3: Alt를 누르는 동안 상호작용할 수 있는 물체(전리품·자물쇠·문·살펴볼 것) 강조
		for oc: Vector2i in g.objects.keys():
			var obj: Dictionary = g.objects[oc]
			if not obj.get("loot", {}).is_empty() or obj.has("lock") or obj.has("door") or obj.has("contents") or obj.has("stair"):
				_cell(g, oc, Color(1, 0.85, 0.3, 0.18), Color(1, 0.85, 0.3, 1.0))
		for e: Dictionary in scene.world.get("examines", []):
			if Interact.examine_open(scene.world, e):
				_cell(g, Vector2i(int(e["cell"][0]), int(e["cell"][1])), Color(1, 0.85, 0.3, 0.18), Color(1, 0.85, 0.3, 1.0))
	if scene.world.get("turns") != null and scene.world["turns"].in_combat:
		var pulse := 0.5 + 0.5 * sin(Time.get_ticks_msec() / 260.0)
		for c: Vector2i in Boss.omen_cells(scene.world).merged(CaveIn.omen_cells(scene.world)).merged(TimeLoop.memory_cells(scene.world)):  # 우두머리의 예고 공격: 다음 턴이 시작될 때 맞을 칸
			_cell(g, c, Color(0.95, 0.16, 0.1, 0.2 + 0.16 * pulse), Color(1.0, 0.42, 0.22, 0.0))
	if scene.selected != null and is_instance_valid(scene.selected) and g.has_creature(scene.selected):
		for c: Vector2i in Volleys.warned_cells(scene.world, g.cell_of(scene.selected)):  # 등 옆에 서면 그 등이 풀어놓을 줄이 보인다
			_cell(g, c, Color(1.0, 0.66, 0.2, 0.16), Color(1.0, 0.7, 0.3, 0.0))
	_range_ring(g)
	var partial: Array = d.get("partial", [])
	for c: Vector2i in d.get("area", []):
		_cell(g, c, Color(1, 0.55, 0.1, 0.33), Color(1, 0.6, 0.2, 0.0))  # 걸친 칸도 똑같이 맞는다
	_shape_outline(d.get("shape", {}), Color(1, 0.75, 0.35, 0.95))
	_path_line(g, d)
	for c: Vector2i in d.get("reaction_cells", []):
		_cell(g, c, Color(0.2, 1.0, 1.0, 0.25), Color(0.2, 1.0, 1.0, 0.9))
	for c: Vector2i in d.get("spread", []):
		_cell(g, c, Color(1, 0.3, 0.0, 0.15), Color(1, 0.3, 0.0, 0.9))
	for c: Vector2i in d.get("oa", []):
		var m := Vector2(c) + Vector2(0.5, 0.5)
		var k := 10.0 / V.T
		_line([m + Vector2(-k, -k), m + Vector2(k, k)], 4.0 / V.T, Color.RED)
		_line([m + Vector2(k, -k), m + Vector2(-k, k)], 4.0 / V.T, Color.RED)
	var cell: Vector2i = scene.preview_cell
	if g.in_bounds(cell):
		var col := Color(1, 1, 1, 0.9) if d.get("valid", true) else Color(1, 0.2, 0.2, 0.9)
		_cell(g, cell, Color(1, 1, 1, 0.08), col)

## 이동·도약·밀치기 경로(2026-12-01 — BG3): 칸을 칠하지 않고 흰 선으로, 도착 칸만 칸으로 표시.
## 걷는 길은 칸 가운데를 둥글게 이은 곡선(실제 걷는 곡선과 같은 모양), 도약 마디(preview "jump" = 앞 마디 수)는 점선 호.
## 시작 = preview "path_from"(밀치기 = 대상) 또는 고른 생물(자유 탐험이면 지금 연속 위치).
func _path_line(g: Node, d: Dictionary) -> void:
	var path: Array = d.get("path", [])
	if path.is_empty():
		return
	var who: Node = scene.selected
	var sz: int = g.size_of(who) if who != null else 1
	var half := Vector2.ONE * float(sz) * 0.5
	var start: Vector2
	if d.has("path_from"):
		var pf: Vector2i = d["path_from"]
		var o: Node = g.creature_at(pf)
		start = Vector2(pf) + Vector2.ONE * float(g.size_of(o) if o != null else 1) * 0.5
		half = Vector2.ONE * float(g.size_of(o) if o != null else 1) * 0.5
	elif who != null and scene.exploring and scene.explore != null and scene.explore.live:
		start = scene.explore.pos_of(who)
	elif who != null:
		start = Vector2(g.cell_of(who)) + half
	else:
		return
	var pts: Array = [start]
	for c: Vector2i in path:
		pts.append(Vector2(c) + half)
	var jumps: int = mini(int(d.get("jump", 0)), path.size())
	const SHADE := Color(0.05, 0.04, 0.08, 0.45)
	const WHITE := Color(1, 1, 1, 0.92)
	# 도약 마디: 점선 호(높이는 거리에 따라)
	for i in jumps:
		var a: Vector2 = pts[i]
		var b: Vector2 = pts[i + 1]
		var ya: float = _at(a).y
		var yb: float = _at(b).y
		var h := 0.35 + 0.12 * a.distance_to(b)
		const N := 16
		var arc: Array = []
		for k in N + 1:
			var t := float(k) / N
			var q := a.lerp(b, t)
			arc.append(V.flat(q, lerpf(ya, yb, t) + sin(PI * t) * h))
		for k in N:
			if k % 2 == 0:
				_line3([arc[k], arc[k + 1]], 7.0 / V.T, SHADE)
				_line3([arc[k], arc[k + 1]], 3.0 / V.T, WHITE)
	# 걷는 마디: 칸 경계 가운데 → 칸 가운데를 둥글게(이차 베지에) — 실제 걷기 곡선(Exploration._set_walk)과 같은 모양
	var walk: Array = pts.slice(jumps)
	if walk.size() >= 2:
		var curve: Array = [walk[0]]
		for i in range(1, walk.size()):
			var m: Vector2 = (walk[i - 1] + walk[i]) * 0.5
			if i == 1:
				curve.append(m)
			if i + 1 < walk.size():
				var m2: Vector2 = (walk[i] + walk[i + 1]) * 0.5
				for k in range(1, 5):
					var t := k / 4.0
					curve.append(m.lerp(walk[i], t).lerp((walk[i] as Vector2).lerp(m2, t), t))
		curve.append(walk[walk.size() - 1])
		_line(curve, 7.0 / V.T, SHADE)
		_line(curve, 3.0 / V.T, WHITE)
		for i in range(1, curve.size() - 1):
			_disc_flat(curve[i], 1.5 / V.T, WHITE)  # 꺾이는 곳 이음(굵은 선 틈 메우기)
	# 도착 칸만 칸으로
	var dest: Vector2i = path[path.size() - 1]
	for yy in sz:
		for xx in sz:
			_cell(g, dest + Vector2i(xx, yy), Color(1, 1, 1, 0.16), Color(1, 1, 1, 0.95))

## 원거리 공격·던지기·주문을 고르면 사거리 테두리(흰 선 — BG3). 거리 = max(|dx|, |dy|)라 실제 사거리는 네모:
## 칸 경계(N + 0.5칸) 네모를 모서리만 둥글게 그려 규칙과 같은 곳을 보여 준다(바닥을 따라).
func _range_ring(g: Node) -> void:
	var who: Node = scene.selected
	if who == null:
		return
	var n: int = scene._mode_range()
	if n < 1:
		return
	var sz: int = g.size_of(who)
	var half := Vector2.ONE * float(sz) * 0.5
	var ctr: Vector2 = Vector2(g.cell_of(who)) + half
	var r := float(n) + float(sz) * 0.5  # 생물 가장자리에서 n칸 바깥 칸 경계까지
	var rc := minf(r * 0.3, 2.5)  # 모서리 둥글기
	var pts: Array = []
	var corners := [Vector2(1, 1), Vector2(-1, 1), Vector2(-1, -1), Vector2(1, -1)]
	for k in 4:
		var cdir: Vector2 = corners[k]
		var cc := ctr + cdir * (r - rc)
		var a0: float = PI * 0.5 * float(k)
		for i in 7:
			var a: float = a0 + PI * 0.5 * float(i) / 6.0
			pts.append(cc + Vector2(cos(a), sin(a)) * rc)
	pts.append(pts[0])
	# 바닥을 따라가게 곧은 변은 잘게 나눈다
	var fine: Array = [pts[0]]
	for i in range(1, pts.size()):
		var a: Vector2 = pts[i - 1]
		var b: Vector2 = pts[i]
		var steps := maxi(1, ceili(a.distance_to(b) / 0.35))
		for k in range(1, steps + 1):
			fine.append(a.lerp(b, float(k) / steps))
	_cur = _im_top
	_line(fine, 6.0 / V.T, Color(0.05, 0.04, 0.08, 0.3))
	_line(fine, 2.5 / V.T, Color(1, 1, 1, 0.8))
	for i in range(1, fine.size() - 1):
		_disc_flat(fine[i], 1.25 / V.T, Color(1, 1, 1, 0.8))
	_cur = _im

## 3D 점을 잇는 선(도약 호 — 바닥에 붙이지 않음)
func _line3(pts: Array, w: float, col: Color) -> void:
	for i in pts.size() - 1:
		var a: Vector3 = pts[i]
		var b: Vector3 = pts[i + 1]
		var dv := b - a
		var n := Vector3(-dv.z, 0, dv.x).normalized() * (w * 0.5)
		if n == Vector3.ZERO:
			continue
		_quad(a + n, b + n, b - n, a - n, col)

## 바닥 위 작은 채운 원(선 이음)
func _disc_flat(center: Vector2, r: float, fill: Color) -> void:
	var c: Vector3 = _at(center)
	for i in 8:
		var a0 := TAU * i / 8.0
		var a1 := TAU * (i + 1) / 8.0
		_tri(c, V.flat(center + Vector2(cos(a0), sin(a0)) * r, c.y), V.flat(center + Vector2(cos(a1), sin(a1)) * r, c.y), fill)

## 탐험 표시: 은신 중이면 파티가 보는 적의 시야 원뿔(칸 빛 단계별 색 — 5단계), 찾은 함정(붉게), 살펴볼 것(노랗게).
## 주문이 남긴 존재(Spiritual Weapon·Flaming Sphere·Mage Hand·환영·침묵·오두막)
func _entities(g: Node) -> void:
	const COL := {"spiritual_weapon": Color(0.75, 0.8, 1.0), "flaming_sphere": Color(1.0, 0.5, 0.15), "mage_hand": Color(0.6, 0.9, 0.8), "guardian": Color(1.0, 0.88, 0.5),
		"illusion": Color(0.75, 0.6, 1.0), "silence": Color(0.6, 0.6, 0.7), "tiny_hut": Color(0.9, 0.8, 0.5)}
	for inst: Dictionary in preload("res://scripts/rules/spellcasting.gd").instances.values():
		var e: Dictionary = inst.get("entity", {})
		if e.is_empty():
			continue
		var cell: Vector2i = e["cell"]
		var col: Color = COL.get(e["kind"], Color.WHITE)
		var r := 26.0 if e["kind"] in ["silence", "tiny_hut"] else 13.0
		if e.get("unseen", false):
			col = Color(col, 0.6)  # 보이지 않는 손: 윤곽만 흐리게(나만 안다)
		_disc(Vector2(cell) + Vector2(0.5, 0.5), r / V.T, Color(col, 0.35 * col.a), col)

func _explore_marks(g: Node) -> void:
	var sneaking := false
	for p: Node in scene.party:
		sneaking = sneaking or p.sneaking
	if sneaking:
		for o: Node in g.creatures():
			if o.dead or o.team == "party" or o.is_incapacitated() or not preload("res://scenes/battle/cone_view.gd").shown(scene, o):
				continue  # 본체가 안 보이는 적(파티가 못 봄·화면 밖)의 원뿔은 그리지 않는다(그림만 — 발견 판정은 그대로, 2026-12-12)
			var cov: Dictionary = Stealth.cone_coverage(g, o)
			for c: Vector2i in cov:
				var l: int = g.light_at(c)
				var k := 1.0  # 걸친 칸도 시야 안(완전히 벗어난 칸만 안전)
				if l == 2:
					_cell(g, c, Color(1, 0.15, 0.1, 0.30 * k), Color(1, 0.2, 0.1, 0.0))
				elif l == 1:
					_cell(g, c, Color(1, 0.55, 0.1, 0.18 * k), Color(1, 0.5, 0.1, 0.0))
			var f := Vector2(o.facing).normalized()
			var apex := Vector2(g.cell_of(o)) + Vector2(0.5, 0.5)
			_shape_outline({"type": "cone", "apex": apex, "dir": f, "len": o.sight_tiles + 0.5, "half": PI / 4}, Color(1, 0.35, 0.25, 0.6))
	for t: Dictionary in scene.world.get("traps", []):
		if t.get("found", false) and t["state"] == "armed":
			var tc := Vector2i(int(t["cell"][0]), int(t["cell"][1]))
			_cell(g, tc, Color(1, 0, 0, 0.35), Color(1, 0.1, 0.1, 1.0))
	for e: Dictionary in scene.world.get("examines", []):
		if Interact.examine_open(scene.world, e):
			var ec := Vector2i(int(e["cell"][0]), int(e["cell"][1]))
			_gem(Vector2(ec) + Vector2(0.5, 0.86))

## 살펴볼 것 표식(2027-01-02 — 노란 칸 네모 대신): 칸 앞쪽에 놓인 작은 금색 마름모. 도트 단위로 쌓아 계단이 고르다.
## 카메라 쪽으로 당겨 앞칸 표지판·수풀에는 안 가리고 지붕에는 가린다(직교 카메라라 화면 자리는 같다)
func _gem(at: Vector2) -> void:
	const DOT := 1.0 / 32.0
	const DARK := Color(0.13, 0.09, 0.05, 1.0)
	var o := _at(at) + Vector3(0, V.SIN_P, cos(V.PITCH)) * 1.5
	for lay: Array in [[4, DARK, 0], [3, Color(0.78, 0.6, 0.28, 1.0), 0], [1, Color(1.0, 0.9, 0.6, 1.0), -1]]:
		var r: int = lay[0]
		for dy in range(-r, r + 1):
			var w := (r - absi(dy) + 0.5) * DOT
			var x := float(lay[2]) * DOT
			var z0 := (dy - 0.5 + float(lay[2])) * DOT / V.SIN_P
			var z1 := z0 + DOT / V.SIN_P
			_quad(o + Vector3(x - w, 0, z0), o + Vector3(x + w, 0, z0), o + Vector3(x + w, 0, z1), o + Vector3(x - w, 0, z1), lay[1])

## 매끄러운 범위 윤곽(칸 좌표 → 화면: 바닥 기준)
func _shape_outline(sh: Dictionary, col: Color) -> void:
	if sh.is_empty():
		return
	var pts := []
	match sh["type"]:
		"circle":
			for i in 49:
				var a := TAU * i / 48.0
				pts.append(sh["center"] + Vector2(cos(a), sin(a)) * sh["r"])
		"cone":
			var apex: Vector2 = sh["apex"]
			var base: float = sh["dir"].angle()
			pts.append(apex)
			for i in 17:
				var a: float = base - sh["half"] + 2.0 * sh["half"] * i / 16.0
				pts.append(apex + Vector2(cos(a), sin(a)) * sh["len"])
			pts.append(apex)
		"line":
			var a: Vector2 = sh["a"]
			var dv: Vector2 = sh["dir"]
			var n: Vector2 = Vector2(-dv.y, dv.x) * float(sh["half_w"])
			var b: Vector2 = a + dv * sh["len"]
			pts = [a + n, b + n, b - n, a - n, a + n]
	_line(pts, 6.0 / V.T, Color(col, col.a * 0.35))
	_line(pts, 2.0 / V.T, col)

## 칸 하나: 윗면 채움 + 테두리(2px 안쪽). 바닥을 따라 4×4 조각으로 깐다(언덕에서도 묻히지 않게).
func _cell(g: Node, c: Vector2i, fill: Color, line: Color) -> void:
	var i := 2.0 / V.T
	var o := Vector2(c) + Vector2(i, i)
	var span := 1.0 - 2.0 * i
	const N := 4
	if fill.a > 0.0:
		for zz in N:
			for xx in N:
				var p0 := o + Vector2(xx, zz) * span / N
				var p1 := o + Vector2(xx + 1, zz + 1) * span / N
				_quad(_at(p0), _at(Vector2(p1.x, p0.y)), _at(p1), _at(Vector2(p0.x, p1.y)), fill)
	if line.a > 0.0:
		var pts := []
		for k in N * 4 + 1:
			var t := float(k) / N
			var side := mini(int(t), 3)
			var f := t - side
			var corner := [Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1), Vector2(0, 0)]
			pts.append(o + (corner[side] as Vector2).lerp(corner[side + 1], f) * span)
		_line(pts, 2.0 / V.T, line)

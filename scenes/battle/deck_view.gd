extends Node3D
## 벽 없는 위층(집 층 "open" — house_plans가 맵 art.decks로 편다, 2026-12-24)을 그린다: 규칙 칸은 그대로, 지형 그물은 이 칸들을 비운다(terrain_ruin).
##   planks 비계 발판("tone": 밝기, "legs": 받침 기둥 길이 상한, "roof_of": [집 id…] 그 집 지붕 위에 놓임, 칸 글자 '.') — 널·난간·받침 기둥. 무너진 칸(collapses done)은 뚫린다.
##   dial 옥상 해시계판 {"at": [x, z], "r": 안판 반지름, "R": 바깥 반지름, "arena": id, "collapse": id, "keep": [번호…](안 무너지는 조각)} — 안판·바깥 고리 16조각·바늘·도는 그림자.
## 보스 싸움터(scripts/rules/arena.gd): 그림자는 라운드마다 돌고, 예고되면 고리에 금이 가 떨리다가 on_contraption "hole"에 한 조각씩 떨어진다.

const V := preload("res://scenes/battle/view3d.gd")
const Meshes := preload("res://scenes/battle/mover_meshes.gd")
const Pieces := preload("res://scenes/battle/deck_pieces.gd")
const Arena := preload("res://scripts/rules/arena.gd")
const BODY := preload("res://scenes/battle/mover.gdshader")
const GLOW := preload("res://scenes/battle/mover_glow.gdshader")
const SHADE := preload("res://scenes/battle/deck_shade.gdshader")
const SEGS := 16
const FALL_SEC := 1.5

var view: Node3D
var world: Dictionary
var _body: ShaderMaterial
var _ink := ShaderMaterial.new()
var _decks: Array = []
var _glow_mat: ShaderMaterial
var _t := 0.0


static func covers(art: Dictionary, c: Vector2i) -> bool:
	for d: Dictionary in art.get("decks", []):
		var r: Array = d["rect"]
		if Rect2i(int(r[0]), int(r[1]), int(r[2]), int(r[3])).has_point(c):
			return true
	return false


func setup(v: Node3D, w: Dictionary) -> void:
	view = v
	world = w
	name = "deck_view"
	_body = ShaderMaterial.new()
	_body.shader = BODY
	_ink.shader = preload("res://scenes/battle/mover_ink.gdshader")
	_ink.render_priority = 3  # 먹선은 불투명한 것 뒤에(mover_ink.gdshader)
	for d: Dictionary in v.art().get("decks", []):
		var e := {"d": d, "segs": [], "nodes": []}
		_decks.append(e)
		_build(e)
	if _decks.is_empty():
		set_process(false)
		return
	EventBus.on_contraption.connect(_on_hole)


func _exit_tree() -> void:
	if EventBus.on_contraption.is_connected(_on_hole):
		EventBus.on_contraption.disconnect(_on_hole)


func _done(id: String) -> bool:
	for e: Dictionary in world.get("collapses", []):
		if str(e.get("id", "")) == id:
			return bool(e.get("done", false))
	return false


func _glow() -> ShaderMaterial:
	if _glow_mat == null:
		_glow_mat = ShaderMaterial.new()
		_glow_mat.shader = GLOW
	return _glow_mat


func _put(m: Meshes, e: Dictionary) -> Node3D:
	var out := Node3D.new()
	add_child(out)
	var ms := m.commit_all()
	for k: String in ms:
		var mi := MeshInstance3D.new()
		mi.mesh = ms[k]
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mi.material_override = _body if k == "m" else _glow() if k == "glow" else view._mats["rt_" + k]
		out.add_child(mi)
		if k == "m" and str(e["d"].get("kind", "planks")) == "planks":  # 난간·받침 기둥의 먹선
			var ln := MeshInstance3D.new()
			ln.mesh = mi.mesh
			ln.material_override = _ink
			ln.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			out.add_child(ln)
	e["nodes"].append(out)
	return out


func _build(e: Dictionary) -> void:
	for n: Node in e["nodes"]:
		n.queue_free()
	e["nodes"] = []
	e["segs"] = []
	var kind := str(e["d"].get("kind", "planks"))
	if kind == "dial":
		_dial(e)
	elif kind == "none":
		pass  # 그림은 movers가(별배 갑판)
	elif kind != "planks":
		_piece(e, kind)
	else:
		_planks(e)


## 맵마다 하나뿐인 층(deck_pieces.gd의 함수 이름 = kind): 쓰러진 탑 속 등
func _piece(e: Dictionary, kind: String) -> void:
	var d: Dictionary = e["d"]
	var m := Pieces.new()
	m.rotten = _rotten(Vector2i(int(d["rect"][0]), int(d["rect"][1])))
	m.holes = e.get("holes", {})
	m.call("deck_" + kind, d, Vector3(float(d["rect"][0]), float(d["base"]), float(d["rect"][1])))
	_put(m, e)


# ── 비계 발판 ───────────────────────────────────────
func _planks(e: Dictionary) -> void:
	var d: Dictionary = e["d"]
	_boards(e, Vector2i(int(d["rect"][0]), int(d["rect"][1])), 1.7)
	_boards(e, Vector2i(int(d["home"][0]), int(d["home"][1])), minf(float(d["base"]) - float(d["home"][2]), float(d.get("legs", 99.0))))  # 마당에서 올려다본 모습


## 썩은 널(무게로 무너지는 칸)은 색이 다르다
func _rotten(o: Vector2i) -> Dictionary:
	var out := {}
	for q: Dictionary in world.get("collapses", []):
		if q.has("max_kg"):
			for c: Array in q["cells"]:
				out[Vector2i(int(c[0]), int(c[1])) - o] = true
	return out


func _boards(e: Dictionary, at: Vector2i, legs: float) -> void:
	var d: Dictionary = e["d"]
	var m := Meshes.new()
	var o := Vector2i(int(d["rect"][0]), int(d["rect"][1]))
	var y := float(d["base"])
	var rows: Array = d["rows"]
	var rot := _rotten(o)
	var solid := func(c: Vector2i) -> bool:
		return c.y >= 0 and c.y < rows.size() and c.x >= 0 and c.x < String(rows[c.y]).length() and String(rows[c.y])[c.x] != " " and not (e.get("holes", {}) as Dictionary).has(o + c)
	for r: int in rows.size():
		for x: int in String(rows[r]).length():
			var c := Vector2i(x, r)
			if not solid.call(c):
				continue
			var p := Vector3(at.x + x, y, at.y + r)
			var bad := rot.has(c)
			var tone := (0.55 if bad else 1.0) * float(d.get("tone", 1.0)) * 1.45 * (0.94 + 0.06 * float((x * 5 + r * 3) % 3))
			if bad:  # 썩은 널: 벌어지고 처진 조각
				for j in 4:
					var gap := 0.05 * float((x + j) % 3)
					m._box("floorboard", p + Vector3(0.5, -0.06 - gap, (j + 0.5) / 4.0), Vector3(0.49 - gap, 0.05, 0.1 - gap * 0.4), Basis(), Color(tone, tone, tone), "floorboard")
			else:
				m._box("floorboard", p + Vector3(0.5, -0.06, 0.5), Vector3(0.5, 0.06, 0.5), Basis(), Color(tone, tone, tone), "floorboard")
			m.box(p + Vector3(0.5, -0.17, 0.5), Vector3(0.06, 0.07, 0.5), Meshes.WOOD_D)
			var front: bool = not solid.call(c + Vector2i.DOWN)
			if front:  # 앞 가장자리: 가로대·받침 기둥·가새
				m.box(p + Vector3(0.5, -0.16, 1.0), Vector3(0.5, 0.08, 0.05), Meshes.WOOD_D)
				if (x + r) % 2 == 0:
					m.box(p + Vector3(0.1, -legs * 0.5, 0.98), Vector3(0.07, legs * 0.5, 0.07), Meshes.WOOD * 0.85)
				elif legs > 2.0:
					m.bar(p + Vector3(-0.9, -legs + 0.2, 1.0), p + Vector3(1.1, -0.3, 1.0), 0.045, Meshes.WOOD_D)
			for s: int in [-1, 1]:  # 옆 난간
				if not solid.call(c + Vector2i(s, 0)):
					var gx := p.x + (0.04 if s < 0 else 0.96)
					m.bar(Vector3(gx, y + 0.62, p.z), Vector3(gx, y + 0.62, p.z + 1.0), 0.035, Meshes.WOOD)
					m.bar(Vector3(gx, y, p.z + 0.5), Vector3(gx, y + 0.66, p.z + 0.5), 0.045, Meshes.WOOD_D)
	_put(m, e)


# ── 해시계판 ───────────────────────────────────────
func _dial(e: Dictionary) -> void:
	var d: Dictionary = e["d"]
	var o := Vector3(float(d["rect"][0]) + float(d["at"][0]), float(d["base"]), float(d["rect"][1]) + float(d["at"][1]))
	var r := float(d["r"])
	var rr := float(d["R"])
	e["o"] = o
	var m := Meshes.new()
	var n := SEGS * 4
	var at := func(a: float, q: float, y: float) -> Vector3: return o + Vector3(sin(a) * q, y, -cos(a) * q)
	for i in n:
		var a := TAU * i / n
		var b := TAU * (i + 1) / n
		m._tri("paver", at.call(0.0, 0.0, 0.0), at.call(a, r, 0.0), at.call(b, r, 0.0), Vector3.UP, Color.WHITE, Color(0.94, 0.94, 0.94), Color(0.94, 0.94, 0.94))
		_edge(m, at, a, b, r, 1.7)
	for q: float in [r * 0.42, r * 0.9]:
		_band(m, at, 0.0, TAU, q, 0.1, Meshes.BRASS, n)
	for h in 24:  # 시각 눈금
		var a := TAU * h / 24.0
		var big := h % 2 == 0
		var s := Vector3(cos(a), 0, sin(a)) * (0.07 if big else 0.035)
		var i0: Vector3 = at.call(a, r * (0.5 if big else 0.78), 0.012)
		var i1: Vector3 = at.call(a, r * 0.9, 0.012)
		m._quad1("m", i0 - s, i0 + s, i1 + s, i1 - s, Vector3.UP, Meshes.BRASS_D if not big else Meshes.BRASS * 0.95)
	# 바늘: 북쪽으로 기운 놋쇠 날
	var foot := o + Vector3(0, 0, 0.35)
	var tip := o + Vector3(0, 5.4, -1.3)
	var back := o + Vector3(0, 0, -1.5)
	for s: float in [-1.0, 1.0]:
		var w := Vector3(0.17 * s, 0, 0)
		m._tri("m", foot + w, tip, back + w, Vector3(s, 0, 0.2), Meshes.BRASS * (1.0 if s < 0.0 else 0.62), Meshes.BRASS * 1.2, Meshes.BRASS_D)
	m._tri("m", foot + Vector3(-0.17, 0, 0), foot + Vector3(0.17, 0, 0), tip, Vector3(0, 0.2, 1), Meshes.BRASS * 1.1, Meshes.BRASS * 0.9, Color(1.35, 1.05, 0.55))
	m.box(o + Vector3(0, 0.12, -0.3), Vector3(0.5, 0.12, 0.72), Meshes.STONE)
	_put(m, e)
	var gone := _done(str(d.get("collapse", "")))
	for s in SEGS:
		if gone and not s in _keep(d):
			e["segs"].append(null)
			continue
		var a0 := TAU * s / SEGS
		var a1 := TAU * (s + 1) / SEGS
		var g := Meshes.new()
		var k := 0.8 + 0.05 * (s % 2)
		for i in 4:
			var a := lerpf(a0, a1, i / 4.0)
			var b := lerpf(a0, a1, (i + 1) / 4.0)
			g._quad1("flag", at.call(a, r + 0.03, 0.0), at.call(b, r + 0.03, 0.0), at.call(b, rr, 0.0), at.call(a, rr, 0.0), Vector3.UP, Color(k, k, k))
			_edge(g, at, a, b, rr, 1.3)
			# 낮은 난간벽: 뒤쪽은 높게, 앞쪽은 발목 높이
			var ph := 0.95 if cos((a + b) * 0.5) > -0.1 else 0.28
			for q: Array in [[rr - 0.34, rr, ph]]:
				g._quad1("block_top", at.call(a, q[0], q[2]), at.call(b, q[0], q[2]), at.call(b, q[1], q[2]), at.call(a, q[1], q[2]), Vector3.UP, Color.WHITE)
				g._quad1("masonry", at.call(a, q[0], 0.0), at.call(b, q[0], 0.0), at.call(b, q[0], q[2]), at.call(a, q[0], q[2]), -at.call(a, 1.0, 0.0) + o, Color(0.8, 0.8, 0.8))
				g._quad1("masonry", at.call(a, q[1], 0.0), at.call(b, q[1], 0.0), at.call(b, q[1], q[2]), at.call(a, q[1], q[2]), at.call(a, 1.0, 0.0) - o, Color(0.9, 0.9, 0.9))
		if s % 2 == 0:  # 난간 기둥(뒤쪽은 높은 기둥 위 놋쇠 구슬)
			var p: Vector3 = at.call(a0, rr - 0.17, 0.0)
			var ph := 1.35 if cos(a0) > 0.1 else 0.5
			g._box("masonry", p + Vector3(0, ph, 0), Vector3(0.27, ph, 0.27), Basis(Vector3.UP, -a0), Color.WHITE, "block_top")
			g._box("block_top", p + Vector3(0, ph * 2.0 + 0.07, 0), Vector3(0.36, 0.08, 0.36), Basis(Vector3.UP, -a0), Color.WHITE, "block_top")
			g.ball(p + Vector3(0, ph * 2.0 + 0.36, 0), 0.24, Meshes.BRASS)
		var nd := _put(g, e)
		e["segs"].append(nd)
	if d.has("arena"):
		_shade(e)


static func _keep(d: Dictionary) -> Array:
	return (d.get("keep", []) as Array).map(func(x: Variant) -> int: return int(x))


## 판의 옆면(카메라 쪽만)
func _edge(m: Meshes, at: Callable, a: float, b: float, q: float, h: float) -> void:
	if cos((a + b) * 0.5) > 0.05:
		return
	var out := Vector3(sin(a), 0, -cos(a))
	var hi := Color(0.95, 0.95, 0.95) * (1.0 - 0.2 * out.x)
	hi.a = 1.0
	var lo := Color(0.3, 0.27, 0.28)
	m._quad("masonry", at.call(a, q, -h), at.call(b, q, -h), at.call(b, q, 0.0), at.call(a, q, 0.0), out, [lo, lo, hi, hi])


func _band(m: Meshes, at: Callable, a0: float, a1: float, q: float, w: float, col: Color, n: int) -> void:
	for i in n:
		var a := lerpf(a0, a1, float(i) / n)
		var b := lerpf(a0, a1, float(i + 1) / n)
		m._quad1("m", at.call(a, q - w * 0.5, 0.014), at.call(b, q - w * 0.5, 0.014), at.call(b, q + w * 0.5, 0.014), at.call(a, q + w * 0.5, 0.014), Vector3.UP, col)


## 바늘 그림자: 끝이 흐린 어두운 띠. 돌리기는 노드 회전
func _shade(e: Dictionary) -> void:
	var a: Dictionary = {}
	for q: Dictionary in world.get("arenas", []):
		if str(q["id"]) == str(e["d"]["arena"]):
			a = q
	if a.is_empty():
		return
	var ln := float(a["shade"]["len"]) + 0.5
	var hw := float(a["shade"]["half"]) + 0.4
	var q := QuadMesh.new()
	q.size = Vector2(hw * 2.0, ln)
	q.orientation = PlaneMesh.FACE_Y
	q.center_offset = Vector3(0, 0, -ln * 0.5)
	var mi := MeshInstance3D.new()
	mi.mesh = q
	var mat := ShaderMaterial.new()
	mat.shader = SHADE
	mat.render_priority = 3
	mi.material_override = mat
	mi.position = (e["o"] as Vector3) + Vector3(0, 0.03, 0)
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(mi)
	e["nodes"].append(mi)
	e["shade"] = mi
	e["arena"] = a
	mi.rotation.y = _shade_yaw(e)


func _shade_yaw(e: Dictionary) -> float:
	var s: Dictionary = e["arena"]["shade"]
	var rn := 1
	if world.get("turns") != null and world["turns"].in_combat:
		rn = maxi(1, int(world["turns"].round_number))
	return -deg_to_rad(float(s["from"]) + float(s["step"]) * (rn - 1))


func _process(delta: float) -> void:
	_t += delta
	for e: Dictionary in _decks:
		if e.has("shade") and is_instance_valid(e["shade"]):
			var n: Node3D = e["shade"]
			n.rotation.y = lerp_angle(n.rotation.y, _shade_yaw(e), 1.0 - exp(-delta * 2.2))
		var d: Dictionary = e["d"]
		if d.has("roof_of") and (e["nodes"] as Array).size() > 1 and view.bld_b != null:  # 밑의 집 지붕을 걷으면 그 위 발판도 비켜 준다
			(e["nodes"][1] as Node3D).visible = not (d["roof_of"] as Array).any(_open)
		if not (e["segs"] as Array).is_empty() and world.get("arena", {}).has(d.get("arena", "")) and not e.get("falling", false):
			for s in SEGS:
				var g: Variant = e["segs"][s]
				if g != null and not s in _keep(d):
					(g as Node3D).position.y = -0.05 - 0.05 * (s % 3) + 0.03 * sin(floorf(_t * 12.0) * 2.1 + s * 1.7)


func _open(house: String) -> bool:
	var bb: Variant = view.bld_b
	return bb.houses.has(house) and (bool(bb.list[bb.houses[house]]["open"]) or str((bb.view as Dictionary).get("house", "")) == house)


func _on_hole(ctx: Dictionary) -> void:
	if str(ctx.get("kind", "")) != "hole":
		return
	for e: Dictionary in _decks:
		var d: Dictionary = e["d"]
		if str(d.get("collapse", "")) == str(ctx["id"]):
			e["falling"] = true
			for s in SEGS:
				var g: Variant = e["segs"][s]
				if g == null or s in _keep(d):
					continue
				var tw := create_tween()
				tw.tween_interval(0.07 * ((s * 7) % SEGS))
				tw.tween_property(g, "position:y", -14.0, FALL_SEC).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
				tw.tween_callback((g as Node3D).hide)
		elif str(d.get("kind", "planks")) == "planks":
			var r := Rect2i(int(d["rect"][0]), int(d["rect"][1]), int(d["rect"][2]), int(d["rect"][3]))
			for c: Vector2i in ctx["cells"]:
				if r.has_point(c):
					if not e.has("holes"):
						e["holes"] = {}
					e["holes"][c] = true
			_build(e)

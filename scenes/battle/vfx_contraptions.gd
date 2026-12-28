extends RefCounted
## 맵 장치 연출(2026-12-19 — 사용자 '남은 것': 바위가 멈춘 칸에 그냥 나타나던 것). EventBus.on_contraption을 vfx가 넘겨준다.
##   굴러가는 바위: 판정은 즉시 끝난다(맵은 멈춘 칸에 바위를 다시 그림). 화면은 출발 칸에서 같은 그림을 칸마다 통통 튀며 굴리고(반 칸마다 좌우 뒤집기·닿을 때 눌림 — 구르는 척),
##     도착할 때까지 멈춘 칸의 진짜 바위(map_surfaces가 meta map_object를 단 물체 그림)를 가린다. 지나는 칸마다 흙먼지(hit_thunder 작게),
##     생물을 친 칸은 둔기 맞음(blunt), 멈출 때 화면 흔들림.
##   무너지는 바닥: 무너진 칸 가운데에 흙빛 바닥 판(area_burst thunder — 갈색·회색 고리와 먼지 점), 칸마다 먼지, 떨어진 높이만큼 흔들림.

const V := preload("res://scenes/battle/view3d.gd")
const Kit3D := preload("res://scenes/kit/kit3d.gd")
const STEP := 0.09  # 한 칸 굴러가는 시간(초)
const HOP := 0.12  # 한 칸마다 튀는 높이(유닛)


static func on_event(fx: Node, ctx: Dictionary) -> void:
	var scene: Node = fx.scene
	if scene == null or scene.get("map_view") == null or scene.map_view == null:
		return
	match str(ctx.get("kind", "")):
		"roll":
			_roll(fx, scene.map_view, ctx)
		"warn":  # 곧 무너질 바닥: 흙먼지와 떨림
			fx.shake(0.18)
			for c: Vector2i in (ctx["cells"] as Array).filter(func(q: Vector2i) -> bool: return (q.x + q.y * 2) % 5 == 0):
				fx._play("hit_thunder", _ground(scene.map_view, c), {"scale": 0.45, "delay": 0.07 * ((c.x * 3 + c.y) % 7)})
		"bridge":  # 고리 길이 돌아와 맞물린다
			fx.shake(0.22)
			Sfx.play("door_open")
		"drain":
			_drain(scene.map_view, ctx["cells"])
		"omen", "omen_land", "phase", "unward", "rewind", "aura", "tunnel":
			preload("res://scenes/battle/vfx_boss.gd").on_event(fx, scene, ctx)
		"hole":
			fx.shake(0.3)
			if scene.map_view.art().has("void"):
				_drop_land(scene.map_view, ctx["cells"])
			for c: Vector2i in (ctx["cells"] as Array).slice(0, 60).filter(func(q: Vector2i) -> bool: return (q.x * 3 + q.y * 5) % 4 == 0):
				fx._play("hit_thunder", _ground(scene.map_view, c), {"scale": 0.6, "delay": 0.1 * ((c.x + c.y) % 5)})
		"cave_in":  # 천장이 내려앉는다(cave_in.gd): 칸마다 먼지와 돌, 크게 흔들림
			fx.shake(0.45)
			Sfx.play("thunder")
			for c: Vector2i in ctx["cells"]:
				if (c.x + c.y) % 2 == 0:
					fx._play("hit_thunder", _ground(scene.map_view, c), {"scale": 0.8, "delay": 0.05 * ((c.x * 3 + c.y) % 6)})
		"collapse":
			_collapse(fx, scene.map_view, ctx)


static func _ground(mv: Node3D, cell: Vector2i) -> Vector3:
	var p: Vector3 = V.pos(cell, 0.0) + Vector3(0, 0, 0.3)
	p.y = mv.ground_at(Vector2(p.x, p.z))
	return p


static func _roll(fx: Node, mv: Node3D, ctx: Dictionary) -> void:
	var a: Vector2i = ctx["from"]
	var b: Vector2i = ctx["to"]
	var n := maxi(absi(b.x - a.x), absi(b.y - a.y))
	var art := str(ctx.get("art", ""))
	if n <= 0 or art == "" or mv.kit == null:
		return
	var node: Node3D = Kit3D.make(mv.kit, art.get_slice(".", 0), art.get_slice(".", 1))
	if node == null:
		return
	var dir := Vector2i(signi(b.x - a.x), signi(b.y - a.y))
	var p0 := _ground(mv, a)
	node.position = p0
	mv.sorted.add_child(node)
	var dur := STEP * float(n)
	# 진짜 바위는 맵이 다음 그리기에서 멈춘 칸에 세운다 — 도착 전까지 거듭 가린다(그리기가 언제 오든)
	var k := 0.0
	while k < dur:
		fx._later(k + 0.01, func() -> void: _show_real(mv, b, false))
		k += 0.05
	var hits := {}
	for c: Vector2i in ctx.get("hit_cells", []):
		hits[c] = true
	for i in n:
		var cell := a + dir * (i + 1)
		var t := STEP * float(i + 1)
		fx._play("hit_thunder", _ground(mv, cell), {"delay": t - STEP * 0.5, "scale": 0.55, "depth": true, "tint": Color(0.82, 0.72, 0.58, 0.85)})
		if hits.has(cell):
			fx._play("blunt", _ground(mv, cell) + Vector3(0, 0.6, 0), {"delay": t - STEP * 0.3})
	var spr: SpriteBase3D = (node.get_meta("sprite") if node.has_meta("sprite") else null) as SpriteBase3D
	var step := func(u: float) -> void:
		if not is_instance_valid(node):
			return
		var f := u * float(n)
		var i0 := mini(int(f), n - 1)
		var w := f - float(i0)
		node.position = _ground(mv, a + dir * i0).lerp(_ground(mv, a + dir * (i0 + 1)), w) + Vector3(0, absf(sin(w * PI)) * HOP, 0)
		# 구르는 척: 도트 그림은 돌리면 깨지므로 칸마다 두 번 좌우로 뒤집고, 땅에 닿을 때 살짝 눌린다
		if spr != null:
			spr.flip_h = int(f * 2.0) % 2 == 1
			var sq := 1.0 - 0.12 * (1.0 - absf(sin(w * PI)))
			node.scale = Vector3(2.0 - sq, sq, 1.0)
	var land := func() -> void:
		_show_real(mv, b, true)
		if is_instance_valid(node):
			node.queue_free()
		fx.shake(0.08)
	var tw := node.create_tween()
	tw.tween_method(step, 0.0, 1.0, dur)
	tw.tween_callback(land)

static func _show_real(mv: Node3D, cell: Vector2i, on: bool) -> void:
	for nd: Variant in mv._surf_nodes.get(cell, []):
		if nd is Node3D and is_instance_valid(nd) and (nd as Node3D).has_meta("map_object"):
			(nd as Node3D).visible = on


## 물이 빠진다: 지금 물 높이의 판이 천천히 가라앉으며 옅어진다(물 표면은 이미 걷혔다)
static func _drain(mv: Node3D, cells: Array) -> void:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for c: Vector2i in cells:
		var h := float(mv.grid.height(c)) + 0.7
		for v: Vector2 in [Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 0), Vector2(1, 1), Vector2(0, 1)]:
			st.set_normal(Vector3.UP)
			st.add_vertex(Vector3(c.x + v.x, h, c.y + v.y))
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	var w: Dictionary = mv.art().get("water", {})
	var col := Color.html(str(w.get("col", "#5f8069")))
	m.albedo_color = Color(col, 0.85)
	var mi := MeshInstance3D.new()
	mi.mesh = st.commit()
	mi.material_override = m
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mv.add_child(mi)
	var tw := mi.create_tween()
	tw.tween_property(mi, "position:y", -0.62, 3.2).set_trans(Tween.TRANS_SINE)
	tw.parallel().tween_property(m, "albedo_color:a", 0.0, 0.9).set_delay(2.4)
	tw.tween_callback(mi.queue_free)


## 떠 있는 땅 귀퉁이가 떨어진다: 칸마다 바위 덩이 하나가 기울며 아래로
static func _drop_land(mv: Node3D, cells: Array) -> void:
	for c: Vector2i in cells:
		var b := mini(3, absi(c.x * 7 + c.y * 3) % 5)
		var bm := BoxMesh.new()
		bm.size = Vector3(1.0, 0.9 + 0.3 * b, 1.0)
		var mi := MeshInstance3D.new()
		mi.mesh = bm
		var sm := StandardMaterial3D.new()
		sm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		sm.albedo_color = Color(0.4, 0.37, 0.31) * (0.72 + 0.1 * b)
		mi.material_override = sm
		mv.add_child(mi)
		var p := _ground(mv, c) - Vector3(0, bm.size.y * 0.5, 0.3)
		mi.position = p
		var tw := mi.create_tween().set_parallel()
		var wait := 0.05 * float((c.x * 5 + c.y * 11) % 9)
		var sec := 1.5 + 0.15 * b
		tw.tween_property(mi, "position", p - Vector3(0, 16.0, 0), sec).set_delay(wait).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
		tw.tween_property(mi, "rotation", Vector3(0.5 * (b - 1), 0.2, 0.35 * (2 - b)), sec).set_delay(wait)
		tw.chain().tween_callback(mi.queue_free)


static func _collapse(fx: Node, mv: Node3D, ctx: Dictionary) -> void:
	var cells: Array = ctx.get("cells", [])
	if cells.is_empty():
		return
	var sum := Vector3.ZERO
	var lo := Vector2i(1 << 20, 1 << 20)
	var hi := Vector2i(-(1 << 20), -(1 << 20))
	for c: Vector2i in cells:
		sum += _ground(mv, c)
		lo = Vector2i(mini(lo.x, c.x), mini(lo.y, c.y))
		hi = Vector2i(maxi(hi.x, c.x), maxi(hi.y, c.y))
	var center := sum / float(cells.size())
	var rad := maxf(1.0, float(maxi(hi.x - lo.x, hi.y - lo.y)) * 0.5 + 0.8)
	fx.area_burst("thunder", center, rad)
	var i := 0
	for c: Vector2i in cells:
		fx._play("hit_thunder", _ground(mv, c), {"delay": 0.04 * float(i % 6), "scale": 0.7, "depth": true, "tint": Color(0.78, 0.68, 0.55, 0.9)})
		i += 1
	fx.shake(0.06 + 0.05 * float(int(ctx.get("drop", 1))))

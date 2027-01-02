extends RefCounted
## 소품·그림자 얼룩·절벽 장식·사다리·흩뿌림 장식 쌓기와 장식 묶기.
## map_view.gd에서 떼어 냄(2026-12-12) — 상태는 mv(MapView3D)에 있다.

const V := preload("res://scenes/battle/view3d.gd")
const PropOrder := preload("res://scenes/battle/prop_order.gd")
const DungeonKit := preload("res://scenes/kit/dungeon_kit.gd")
const Kit3D := preload("res://scenes/kit/kit3d.gd")
const TerrainNatural := preload("res://scenes/battle/terrain_natural.gd")
const RuinProps := preload("res://scenes/battle/ruin_props.gd")
const MapCave := preload("res://scenes/battle/map_cave.gd")
const MapMeadow := preload("res://scenes/battle/map_meadow.gd")
const PlantGround := preload("res://scenes/battle/plant_ground.gd")
const MapStamps := preload("res://scripts/rules/map_stamps.gd")
const CLIFF_TOP_DECOR := [["grass_tall", "a", 0.22], ["grass_tall", "c", 0.14], ["bush", "a", 0.06], ["rock", "small_a", 0.08]]
const CLIFF_FOOT_DECOR := [["rock", "medium_a", 0.12], ["rock", "small_b", 0.12], ["boulder_mossy", "a", 0.04], ["grass_tall", "b", 0.1]]
const SCATTER := {
	"ground_meadow": [1.3, [["tuft", 6], ["flowers", 2], ["pebble", 0.4], ["leaf", 0.6]]],
	"ground_grass": [1.0, [["tuft", 6], ["flowers", 0.8], ["pebble", 0.5], ["leaf", 0.6]]],
	"ground_thicket": [1.4, [["tuft", 7], ["leaf", 1.5]]],
	"floor_dirt": [0.25, [["pebble", 3], ["leaf", 1], ["tuft", 0.6]]],
	"ground_hardpan": [0.2, [["pebble", 3], ["tuft", 1]]],
	"ground_rock": [0.25, [["pebble", 3], ["tuft", 1]]],
	"ground_mud": [0.1, [["pebble", 1], ["leaf", 1]]],
	"floor_cobble": [0.15, [["tuft", 2], ["pebble", 1]]],
}
const SCATTER_EDGE := 1.2
const DECOR_KIT := "res://assets/pixel_decor/kit.json"
## 먹선 맵에서는 옛 잔풀 시트(밑동이 일자로 잘린 민무늬 덩어리·새까만 밑줄) 대신 들풀 시트의 같은 것을 쓴다(2027-01-02). [id, 변형들 — 옛 변형 a·b·c… 차례]
const INK_SWAP := {"tuft": ["clump", ["low_a", "fan_a", "low_a", "low_b", "arch_a", "tall_a"]], "flowers": ["flowers", ["white_0", "yellow_0", "red_0", "violet_0"]], "pebble": ["stones", ["d"]]}
const TUFT_DRY := ["low_dry", "arch_dry", "low_dry", "low_dry", "arch_dry", "tall_dry"]
const TUFT_SHADE := ["low_b", "fan_b", "low_b", "dock_b", "arch_b", "fan_b"]
const RUIN_SCATTER := 0.4  # 유적 지형 맵 흩뿌림 배율
## 바닥 디테일 소품(맵 도형 층 scatter의 안 막는 것 중): 유적 맵 넓은 바닥 가운데서는 RUIN_OPEN_K만 남긴다
const GROUND_DETAIL := ["grass_tall", "flowers", "weeds", "gravel", "footprints", "straw_scatter", "fallen_leaves", "moss_patch",
	"drag_marks", "drift", "scorch", "scorch_mark", "ash_pile", "mushroom", "toadstool", "roots", "rope_crossing", "rubble", "bones", "cattail", "reed_thorn"]
const RUIN_OPEN_K := 0.2  # 유적 맵 디테일 위계(2026-12-20 그래픽 재정립 D): 걷는 넓은 바닥 가운데는 흩뿌림 1/5 — 벽·절벽·높이 차·다른 바닥 곁에 모은다

var mv: MapView3D


func _init(host_node: MapView3D) -> void:
	mv = host_node


func _batch_decor(into: Node3D = null) -> void:
	if into == null:
		into = mv.sorted
	if not MapView3D.batch_decor or MapView3D.art_dots <= 0.0:
		mv._vdecor = []
		return
	var keep := {}
	for lst: Array in mv._props_at.values():
		for n: Node3D in lst:
			keep[n] = true
	var hs: Array = []
	for n: Node in mv.sorted.get_children():
		if not (n is Node3D) or not n.has_meta("kit_id") or Kit3D.BATCH_SKIP.has(String(n.get_meta("kit_id"))) or Kit3D.GLOWING.has(String(n.get_meta("kit_id"))) or n.has_meta("alpha") or keep.has(n):
			continue
		hs.append(n)
	# 물 반사: 묶은 판은 늘 거울용 짝(발을 바닥에 내린 판)을 함께 둔다 — 거울은 화면에 보이는 물만 그리니 물 없는 곳 짝은 그리지 않는다
	Kit3D.batch(hs, into, 16, [PixelView.MAIN_ONLY_LAYER, PixelView.REFL_LAYER] if MapView3D.reflect_doubles else [], mv._vdecor)
	mv._vdecor = []
	mv._prof("batch_decor")


## 한 번만: 소품(맵 데이터 art.props)
func _build_props() -> void:
	mv._prof("")
	var ruin := String(mv.art().get("terrain", "")) == "ruin"
	var meadow: RefCounted = MapMeadow.new(mv) if ruin and bool(mv.art().get("meadow", true)) and MapView3D.art_dots > 0.0 else null
	var all: Array = mv.art().get("props", []) + MapStamps.props(mv.map) + (mv._table.get("props", []) as Array) + (RuinProps.kit_trees(mv.art().get("ruin_build", [])) if ruin else [])
	var moved := PropOrder.plan(mv, all) if MapView3D.art_dots > 0.0 else {}
	var trees: Array = []
	var strewn := (mv.art().get("props", []) as Array).size() + MapStamps.props(mv.map).size()  # 여기부터 도형 층이 흩뿌린 소품
	for i in all.size():
		var p: Dictionary = all[i]
		var cell := Vector2i(int(p["at"][0]), int(p["at"][1]))
		if moved.get(i, Vector3.ZERO) == PropOrder.DROP:
			continue  # 다른 소품 몸통에 파묻힌 장식
		if ruin and bool(p.get("scatter", false)) and String(p["id"]) in GROUND_DETAIL and mv.grid.in_bounds(cell) \
				and mv._rand(cell, Vector2i(5, 5), 131) >= RUIN_OPEN_K and not _near_feature(cell, mv._floor_id(cell)):
			continue  # 디테일 위계: 걷는 넓은 바닥 가운데 바닥 디테일은 솎는다
		if mv.bld_b != null and String(p["id"]) in GROUND_DETAIL + ["road_patch"] and mv.bld_b.floor_key(cell) != "":
			continue  # 마루 깐 방 안에는 잔풀·자갈이 없다
		if bool(p.get("scatter", false)) and mv._floor_id(cell) == "cave_roof":
			continue  # 검게 덮은 굴 지붕 위에 떠 있지 않게
		if meadow != null and meadow.swap(p, cell):
			continue
		p = PlantGround.unlike(p, cell, trees, i >= strewn and i < strewn + (mv._table.get("props", []) as Array).size(), mv.kit)
		var solid := Kit3D.Solid.has(String(p["id"]))
		var node: Node3D = Kit3D.make(mv.kit, p["id"], p.get("v", ""), (p.duplicate() if solid else {}).merged({"seed": hash(cell)})) if solid else Kit3D.make(mv.kit, p["id"], p.get("v", ""), {"flip": p.get("flip", false), "up": p.get("up", 0.0), "scale": float(p.get("scale", 1.0)) * (mv.bld_b.fit_scale(String(p["id"]), String(p.get("v", "")), cell) if mv.bld_b != null else 1.0)})
		var mv_by: Vector3 = moved.get(i, Vector3.ZERO)
		if solid:
			mv_by.z = 0.0
		node.position = mv._prop_pos(cell, float(p.get("dx", 0.0)) + mv_by.x, float(p.get("dy", 0.0)) + mv_by.y)
		node.position.y += mv_by.z
		if mv_by.z != 0.0 and node.has_node("CastShadow"):
			node.get_node("CastShadow").free()  # 상 위 물건 그림자가 허공에 뜨지 않게
		mv.sorted.add_child(node)
		_lay_on_ground(node)
		if float(p.get("dy", 0.0)) >= -30.0 and mv_by.z == 0.0:
			PropOrder.clear_front(mv, node)
		if float(p.get("dy", 0.0)) < -30.0:
			node.set_meta("hung", true)  # 벽걸이 — 벽이 사라지면 같이(building_walls)
		if p.has("alpha"):
			_make_translucent(node, float(p["alpha"]))
		if bool(mv.kit.info(p["id"]).get("meta", {}).get("walkable", false)):
			# 밟고 지나가는 바닥 판(다리): 물 판(우선순위 1·바닥 + LIFT × 2)보다 위에
			node.position.y += V.LIFT * 3.0
			var bsp: Variant = node.get_meta("sprite") if node.has_meta("sprite") else null
			if bsp is SpriteBase3D:
				(bsp as SpriteBase3D).render_priority = 3
		mv._prop_cells[node] = cell
		_add_prop_at(cell, node)
		if String(node.get_meta("kit_layer", "stand")) == "stand" and (String(p["id"]).begins_with("tree") or p["id"] in ["tent", "pillar", "gibbet", "statue"]):
			mv._tall_props.append(node)
	Kit3D.Solid.merge(mv._prop_cells.keys(), mv.sorted)
	mv._prof("props")
	if MapView3D.art_dots > 0.0 and not (mv.art().get("scatter", true) is bool and not bool(mv.art().get("scatter", true))):
		_build_scatter()
		if meadow != null:
			meadow.build(_busy())
			MapCave.build(mv, _busy())
	mv._prof("scatter")
	if MapView3D.art_dots > 0.0:
		mv.surround_b._build_surround()
		mv._prof("surround")
		mv.surround_b._build_canopy()
		PlantGround.build(mv, meadow)
		mv._prof("canopy")
		mv._ruin = mv.natural == null and bool(mv.art().get("ruin", not (mv.art().get("surround") is bool and not mv.art()["surround"]))) and String(mv.art().get("wall", "cave")) == "stone"
		if mv._ruin:
			mv.surround_b._build_ruin_decor()
		elif mv.natural == null and bool(mv.art().get("wall_decor", true)):
			mv.surround_b._build_ruin_decor(0.55, false)  # 실내·동굴 벽도 벽면 이끼·뿌리·밑동 잔해(풀은 없이, 조금 덜)
	mv._prof("ruin_decor")
	if mv.natural != null:
		if bool(mv.art().get("cliff_decor", true)):
			_build_cliff_decor()
		_build_climb_art()
		for n: Node3D in mv._prop_cells:
			if _over_drop(n):
				# 절벽 마루에 선 소품: 그늘 판이 허공에 떠 아래 바위 면에 검은 얼룩으로 보인다(2026-12-19) — 그림자를 뺀다
				var cs := n.get_node_or_null("CastShadow")
				if cs != null:
					cs.free()
				continue
			if String(n.get_meta("kit_layer", "")) == "stand" and n.get_meta("kit_id", "") != "ladder" and float(n.get_meta("alpha", 1.0)) >= 0.75:
				_blob_shadow(n)
	mv._prof("cliff_climb_blob")


## 반투명 소품(맵 데이터 alpha — 2026-12-19, 쉼터의 오래된 줄처럼 닳아 비치는 것): 반투명 패스로 그리고 묶지 않는다.
## 흐린 것(0.75 미만)은 드리운 그림자도 뺀다. 빛 단계 색(Kit3D.tint)은 meta "alpha"를 곱해 지킨다.
func _make_translucent(node: Node3D, a: float) -> void:
	a = clampf(a, 0.1, 1.0)
	if bool(node.get_meta("solid", false)):
		return  # 입체 소품은 제 재질이 색으로 바랜다(mover.gdshader fade)
	node.set_meta("alpha", a)
	var sp: Variant = node.get_meta("sprite") if node.has_meta("sprite") else null
	if sp is SpriteBase3D:
		(sp as SpriteBase3D).alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
		(sp as SpriteBase3D).modulate.a = a
	if a < 0.75:
		for ch: Node in node.get_children():
			if ch != sp:
				ch.queue_free()


## 소품 그림자 쪽(해 반대) 1.4칸 안에서 땅이 0.35유닛 넘게 꺼지나(절벽 마루·가파른 비탈)
func _over_drop(n: Node3D) -> bool:
	var l := TerrainNatural.SUN.normalized()
	var away := -Vector2(l.x, l.z).normalized()
	var p := Vector2(n.position.x, n.position.z)
	for t: float in [0.35, 0.7, 1.05, 1.4]:
		if n.position.y - mv.ground_at(p + away * t) > 0.35:
			return true
	return false


## 부드러운 타원 그늘 그림(한 번만 만든다)
func blob_tex() -> Texture2D:
	if MapView3D._blob_tex == null:
		var gr := Gradient.new()
		gr.offsets = PackedFloat32Array([0.0, 0.55, 1.0])
		gr.colors = PackedColorArray([Color(0, 0, 0, 0.42), Color(0, 0, 0, 0.3), Color(0, 0, 0, 0)])
		var gt := GradientTexture2D.new()
		gt.gradient = gr
		gt.fill = GradientTexture2D.FILL_RADIAL
		gt.fill_from = Vector2(0.5, 0.5)
		gt.fill_to = Vector2(1.0, 0.5)
		gt.width = 64
		gt.height = 64
		MapView3D._blob_tex = gt
	return MapView3D._blob_tex


## 서 있는 소품 발밑 그림자(자연 지형): 그림 폭에 맞춘 부드러운 타원, 키가 클수록 햇빛 반대쪽으로 밀린다.
func _blob_shadow(n: Node3D) -> void:
	var sp: Variant = n.get_meta("sprite") if n.has_meta("sprite") else null
	if not (sp is SpriteBase3D):
		return
	var size := Vector2(64, 64)
	if sp is Sprite3D and (sp as Sprite3D).texture != null:
		size = (sp as Sprite3D).texture.get_size()
	elif sp is AnimatedSprite3D and (sp as AnimatedSprite3D).sprite_frames != null:
		size = (sp as AnimatedSprite3D).sprite_frames.get_frame_texture(&"default", 0).get_size()
	blob_tex()
	var k: float = n.scale.x
	var rad := clampf(size.x / V.T * 0.42 * k, 0.18, 1.3)
	var tall := size.y / V.STEP_PX * k  # 그림 키(높이 단계)
	var l := TerrainNatural.SUN.normalized()
	var away := -Vector2(l.x, l.z).normalized() * minf(tall * 0.22, 1.1)
	var s := Sprite3D.new()
	s.texture = MapView3D._blob_tex
	s.pixel_size = rad * 2.0 / 64.0
	s.shaded = false
	s.double_sided = true
	s.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
	s.render_priority = 1
	s.rotation.x = -PI / 2.0
	s.scale = Vector3(1.0 + minf(tall * 0.08, 0.6), 0.75, 1.0)
	var at := Vector2(n.position.x, n.position.z) + away
	s.position = Vector3(at.x, mv.ground_at(at) + 0.008, at.y)
	mv.add_child(s)


func _add_prop(id: String, variant: String, pos: Vector3, cell: Vector2i, opts: Dictionary = {}) -> Node3D:
	var node: Node3D = Kit3D.make(mv.kit, id, variant, opts)
	node.position = pos
	mv.sorted.add_child(node)
	mv._prop_cells[node] = cell
	_add_prop_at(cell, node)
	_lay_on_ground(node)
	PropOrder.clear_front(mv, node)
	return node


func _add_prop_at(cell: Vector2i, node: Node3D) -> void:
	if not mv._props_at.has(cell):
		mv._props_at[cell] = []
	mv._props_at[cell].append(node)


## 눕힌 판(바닥 무늬·표면 얼룩)을 자연 지형의 비탈에 맞춰 기울인다(절벽처럼 가파른 곳은 너무 세우지 않게 제한).
func _lay_on_ground(node: Node3D) -> void:
	if mv.natural == null or String(node.get_meta("kit_layer", "")) != "decal" or node.rotation.x == 0.0:
		return
	node.transform = _lay_xform(node.transform)


## _lay_on_ground의 변환 계산(눕힌 판만 — 노드 없는 묶음 장식 _decor도 같은 식)
func _lay_xform(xf: Transform3D) -> Transform3D:
	var n := mv.ground_normal(Vector2(xf.origin.x, xf.origin.z))
	if n.y < 0.6:
		n = Vector3(n.x, 0.6, n.z).normalized()
	return Transform3D(Basis(Quaternion(Vector3.UP, n)) * xf.basis, xf.origin + Vector3(0, 0.01, 0))


func _decor(dk: RefCounted, id: String, v: String, flip: bool, pos: Vector3, tint: Color, decal_lift := false, lay := false) -> void:
	if INK_SWAP.has(id) and DungeonKit.look_dir != "":
		var ink: RefCounted = DungeonKit.open(DungeonKit.look_dir.path_join("meadow_kit.json"))
		if not ink.data.is_empty():
			dk = ink
			var set_of: Array = INK_SWAP[id][1]
			if id == "tuft":
				var key: String = mv.ruin_t.top_key(Vector2i(floori(pos.x), floori(pos.z))) if mv.ruin_t != null else "grass"
				set_of = TUFT_DRY if key == "grass_dry" or str(mv.art().get("meadow_look", "")) in ["wheat", "ash"] else TUFT_SHADE if key == "moss" else set_of
			v = set_of[maxi(0, v.unicode_at(0) - 97) % set_of.size()]
			id = INK_SWAP[id][0]
	if decal_lift and String(dk.info(id).get("layer", "stand")) == "decal":
		pos.y += V.LIFT
	if MapView3D.batch_decor and MapView3D.art_dots > 0.0 and not Kit3D.BATCH_SKIP.has(id) and not Kit3D.GLOWING.has(id):
		var pr: Dictionary = Kit3D.batch_proto(dk, id, v, flip)
		if not pr.is_empty():
			var xf := Transform3D(pr["basis"], pos)
			if lay and mv.natural != null and pr["layer"] == "decal" and pr["flat"]:
				xf = _lay_xform(xf)
			mv._vdecor.append({"xform": xf, "parts": pr["parts"], "tint": tint})
			return
	var node: Node3D = Kit3D.make(dk, id, v, {"flip": flip})
	node.position = pos
	Kit3D.tint(node, tint)
	mv.sorted.add_child(node)
	if lay:
		_lay_on_ground(node)


## 절벽 위 가장자리·아래 발치에 풀·바위를 흩는다(칸·방향으로 정한 난수 — 매번 같은 배치).
## 오르기 지점·물체·맵 이동 칸은 비운다.
func _build_cliff_decor() -> void:
	var ruin := String(mv.art().get("terrain", "")) == "ruin"
	var busy := {}
	for o: Variant in mv.map.get("objects", []) + mv.map.get("transitions", []) + mv.map.get("spawns", []):
		if o is Dictionary and (o as Dictionary).has("cell"):
			busy[Vector2i(int(o["cell"][0]), int(o["cell"][1]))] = true
	for e: Array in mv.natural.cliff_edges():
		var hi: Vector2i = e[0]
		var lo: Vector2i = e[1]
		var d: Vector2i = lo - hi
		for side in 2:
			var cell: Vector2i = hi if side == 0 else lo
			if busy.has(cell) or mv.grid.has_flag(cell, "climb"):
				continue
			var table: Array = CLIFF_TOP_DECOR if side == 0 else CLIFF_FOOT_DECOR
			var r := mv._rand(cell, d, side)
			var acc := 0.0
			for row: Array in table:
				acc += float(row[2])
				if r < acc:
					# 가장자리 쪽으로 붙이고(위: 변에서 0.22 안쪽, 아래: 0.3 앞) 변을 따라 흩는다
					var along := (mv._rand(cell, d, side + 7) - 0.5) * 0.7
					var edge_pt := Vector2(cell) + Vector2(0.5, 0.5) + Vector2(d) * (0.28 if side == 0 else -0.2)
					var pt := edge_pt + Vector2(absf(d.y), absf(d.x)) * along
					if mv.natural.steep_at(pt) > 0.35:
						break  # 여러 칸에 걸친 가파른 바위 면 한가운데(높은 지형) — 마루·발치에만
					_add_prop(row[0], row[1], Vector3(pt.x, mv.ground_at(pt), pt.y), cell, {"flip": mv._rand(cell, d, 3) < 0.5})
					break


## 오르기 지점: 보이는 절벽 면(높은 칸이 북·동·서쪽)에 사다리나 덩굴을 세운다. 높이 차에 맞춰 늘인다.
func _build_climb_art() -> void:
	var kind := String(mv.art().get("climb_art", "ladder"))
	var done := {}
	for e: Array in mv.natural.cliff_edges():
		var hi: Vector2i = e[0]
		var lo: Vector2i = e[1]
		if not (mv.grid.has_flag(hi, "climb") or mv.grid.has_flag(lo, "climb")):
			continue
		var d: Vector2i = lo - hi  # 높은 칸에서 낮은 칸 쪽
		if d == Vector2i.UP or done.has([hi, lo]):
			continue  # 북쪽을 보는 면은 화면에서 보이지 않는다
		done[[hi, lo]] = true
		var edge := (Vector2(hi) + Vector2(0.5, 0.5) + Vector2(d) * 0.5)
		var top_y := mv.ground_at(edge - Vector2(d) * 0.05)
		var foot := edge + Vector2(d) * 0.3
		var dh := top_y - mv.ground_at(foot)
		var pos := Vector3(foot.x, mv.ground_at(foot), foot.y)
		var node: Node3D
		if kind == "vines":
			node = _add_prop("vines", "ivy_a", pos + Vector3(0, dh, 0), lo)
		else:
			node = _add_prop("ladder", "wall", pos, lo)
			# 그림 176px(원점 위) → 높이 차 + 반 단계
			var k := (dh + 0.5) * V.STEP_PX / 176.0
			node.scale = Vector3(1.0, V.UPRIGHT * k, 1.0)


## 칸 둘레 2칸 안에 벽·높이 차, 1칸 안에 막힘·다른 바닥이 있나(디테일을 모을 자리 — 걷는 넓은 바닥 가운데가 아님)
func _near_feature(c: Vector2i, fid: String) -> bool:
	var h: int = mv.grid.height(c)
	for dy in range(-2, 3):
		for dx in range(-2, 3):
			var n := c + Vector2i(dx, dy)
			if not mv.grid.in_bounds(n):
				return true
			if mv.grid.has_flag(n, "wall") or mv.grid.height(n) != h:
				return true
			if maxi(absi(dx), absi(dy)) <= 1 and (mv.grid.has_flag(n, "impassable") or mv._floor_id(n) != fid):
				return true  # 다른 바닥·막힘은 바로 곁(1칸)만 — 길가 2칸 띠까지 넣으면 들판 대부분이 '곁'이 된다
	return false


## 장식을 놓지 않는 칸(물체·맵 이동·등장 자리·소품)
func _busy() -> Dictionary:
	var busy := {}
	for o: Variant in mv.map.get("objects", []) + mv.map.get("transitions", []) + mv.map.get("spawns", []):
		if o is Dictionary and (o as Dictionary).has("cell"):
			busy[Vector2i(int(o["cell"][0]), int(o["cell"][1]))] = true
	for n: Node3D in mv._prop_cells:
		busy[mv._prop_cells[n]] = true
	return busy


## 흩뿌림: 칸마다 정한 난수(매번 같은 배치)로 칸 안 아무 데나. 벽·물체·맵 이동·오르기 칸·가파른 곳·소품 칸은 비운다.
func _build_scatter() -> void:
	var dk: RefCounted = DungeonKit.open(DECOR_KIT)
	if dk.data.is_empty():
		return
	var table: Dictionary = SCATTER.duplicate()
	var over: Variant = mv.art().get("scatter", true)
	if over is Dictionary:
		table.merge(over, true)
	# 유적 지형 맵은 재질에 풀 무리가 그려져 있어 흩뿌림을 줄인다(같은 잔풀 판이 되풀이돼 자글거림 — 2026-12-20)
	var mul := float(mv.art().get("scatter_density", RUIN_SCATTER if String(mv.art().get("terrain", "")) == "ruin" else 1.0))
	var ruin := String(mv.art().get("terrain", "")) == "ruin"
	var busy := _busy()
	for c: Vector2i in mv.grid.all_cells():
		if busy.has(c) or mv.grid.has_flag(c, "wall") or mv.grid.has_flag(c, "climb") or mv.grid.object_at(c).size() > 0 or MapCave.at(mv, c):
			continue  # 굴 안은 map_cave가 채운다
		var fid := mv._floor_id(c)
		var row: Variant = table.get(fid, null)
		if not (row is Array) or (row as Array).size() < 2:
			continue
		# 맞닿은 다른 바닥 쪽(경계 덤불)
		var edge := Vector2.ZERO
		for d: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
			var nb := c + d
			if mv.grid.in_bounds(nb) and not mv.grid.has_flag(nb, "wall") and mv._floor_id(nb) != fid and mv.grid.height(nb) == mv.grid.height(c):
				edge += Vector2(d)
		var want := float(row[0]) * mul
		if ruin and not _near_feature(c, fid):
			want *= RUIN_OPEN_K
		var grassy := fid.contains("grass") or fid.contains("meadow") or fid.contains("thicket")
		if grassy and edge != Vector2.ZERO:
			want += SCATTER_EDGE * mul
		# 덤불 무리: 3칸 크기 얼룩으로 밀도를 0.15~2배(빈 땅과 우거진 곳이 갈리게)
		want *= mv.surround_b._patch(Vector2(c)) if grassy else 1.0
		var count := int(want) + (1 if mv._rand(c, Vector2i.ZERO, 91) < want - floorf(want) else 0)
		var tint := mv._tint(c)
		for i in count:
			var pt := Vector2(c) + Vector2(mv._rand(c, Vector2i(i, 1), 13), mv._rand(c, Vector2i(i, 2), 17)) * 0.9 + Vector2(0.05, 0.05)
			var id := MapView3D._pick_weighted(row[1], mv._rand(c, Vector2i(i, 3), 23))
			if grassy:
				# 꽃은 무리로(고르게 흩으면 화면이 지글거린다 — 2026-11-29 명암 덩어리): 꽃 얼룩 밖은 잔풀, 안은 꽃을 더
				var fl := mv.surround_b._patch(Vector2(c) * 0.55 + Vector2(77.0, 13.0))
				if id == "flowers" and fl < 1.35:
					id = "tuft"
				elif id == "tuft" and fl > 1.7 and mv._rand(c, Vector2i(i, 9), 67) < 0.45:
					id = "flowers"
			if grassy and edge != Vector2.ZERO and i >= int(float(row[0]) * mul):
				# 경계 덤불: 맞닿은 쪽 변으로 붙이고 조금 넘어가게
				id = "tuft"
				var e := edge.normalized()
				var along := Vector2(-e.y, e.x) * (mv._rand(c, Vector2i(i, 4), 29) - 0.5) * 0.9
				pt = Vector2(c) + Vector2(0.5, 0.5) + e * (0.38 + mv._rand(c, Vector2i(i, 5), 31) * 0.2) + along
			if mv.natural != null and mv.ground_normal(pt).y < 0.8:
				continue
			var vs: PackedStringArray = dk.variants(id)
			if vs.is_empty():
				continue
			var v := vs[int(mv._rand(c, Vector2i(i, 6), 37) * vs.size()) % vs.size()]
			# 덤불은 1~3개를 붙여 한 무리로
			var clump := 1 + int(mv._rand(c, Vector2i(i, 8), 43) * 2.6) if id == "tuft" else 1
			for j in clump:
				var q := pt + (Vector2(mv._rand(c, Vector2i(i, 10 + j), 47), mv._rand(c, Vector2i(i, 20 + j), 53)) - Vector2(0.5, 0.5)) * (0.3 if j > 0 else 0.0)
				var vj := v if j == 0 else vs[int(mv._rand(c, Vector2i(i, 30 + j), 59) * vs.size()) % vs.size()]
				_decor(dk, id, vj, mv._rand(c, Vector2i(i, 7 + j), 41) < 0.5, Vector3(q.x, mv.ground_at(q) if mv.natural != null else float(mv.grid.height(c)), q.y), tint, true, true)

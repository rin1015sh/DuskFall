extends RefCounted
## 표면·구름 그리기, 물 판 덩어리, 물 반사.
## map_view.gd에서 떼어 냄(2026-12-12) — 상태는 mv(MapView3D)에 있다.

const V := preload("res://scenes/battle/view3d.gd")
const PropOrder := preload("res://scenes/battle/prop_order.gd")
const Kit3D := preload("res://scenes/kit/kit3d.gd")
const WebFloor := preload("res://scenes/battle/web_floor.gd")
const StillPetals := preload("res://scenes/battle/still_petals.gd")
const WaterField := preload("res://scenes/battle/water_field.gd")
const TerrainRuin := preload("res://scenes/battle/terrain_ruin.gd")
const SURFACE_ART := {
	"water": ["tile", "ground_water"], "deep_water": ["tile", "ground_water"], "ice": ["tile", "ground_ice"],
	"mud": ["tile", "ground_mud"], "electrified_water": ["tile", "ground_water"], "blood": ["tile", "ground_mud"],
	"oil": ["tile", "ground_mud"], "acid": ["tile", "ground_mud"], "poison": ["tile", "ground_mud"], "grease": ["tile", "ground_mud"],
	"fire": ["prop", "flame", "medium"], "burning_web": ["prop", "flame", "small"], "web": ["prop", "cobweb", "floor"],
	"thorns": ["prop", "weeds", "dead_bush"]}
const SURFACE_LOOK := {"oil": [1, Color("#1e1a16"), 2], "grease": [1, Color("#4a4030"), 2], "blood": [1, Color("#5a1218"), 0],
	"acid": [1, Color("#3e5a16"), 1], "poison": [1, Color("#2e4a1e"), 1], "mud": [2, Color("#4a3624"), 0], "ice": [3, Color.WHITE, 0]}
const SURFACE_TINT := {"electrified_water": Color(0.6, 0.85, 1.4), "acid": Color(0.8, 1.2, 0.6)}
const SURFACE_REFLECT := {"water": 0.5, "deep_water": 0.6, "electrified_water": 0.45, "ice": 0.3}
const REFL_REACH := 7  # 반사 표면에서 북쪽·옆으로 몇 칸 안의 소품까지 짝을 만드나(큰 나무 높이까지 비친다)
const CLOUD_ART := {"steam": "grey", "fog": "grey", "magical_darkness": "black", "sleet": "blue", "stinking_cloud": "violet"}
const REFL_BLOCK := 8
const Change := preload("res://scripts/rules/grid_world.gd").Change
const MeshBuilder := preload("res://scenes/battle/mesh_builder.gd")

var mv: MapView3D


func _init(host_node: MapView3D) -> void:
	mv = host_node


## 표면·구름·물체 그림: 바뀐 칸(표면·구름·물체·빛)만 노드를 다시 만들고, 판 표면(물·얼음·진흙 등 — overlay 셰이더) 칸 그림과
## 판 그물은 바뀐 덩어리만. full이면 전부.
func _refresh_surfaces(ch: Dictionary, lit: Dictionary, full: bool) -> void:
	var cells := {}
	if full or mv._surf_img == null:
		full = true
		mv._surf_img = Image.create(mv.grid.size.x, mv.grid.size.y, false, Image.FORMAT_RGBA8)
		for c: Vector2i in mv.grid.all_cells():
			cells[c] = true
	else:
		for c: Vector2i in ch:
			if int(ch[c]) & (Change.SURFACE | Change.CLOUD | Change.OBJECT):
				cells[c] = true
		for c: Vector2i in lit:
			cells[c] = true
	# 규칙 쪽이 물체 사전을 그 자리에서 고치기도 한다(상자 열림 art) — 표시가 달라진 칸
	for c: Vector2i in mv.grid.objects:
		if String(mv._obj_sig.get(c, "")) != MapView3D._obj_art(mv.grid.objects[c]):
			cells[c] = true
	for c: Vector2i in mv._obj_sig:
		if not mv.grid.objects.has(c):
			cells[c] = true
	var water_dirty := {}
	var pal_full := false
	var refl_changed := false
	for c: Vector2i in cells:
		for n: Node in mv._surf_nodes.get(c, []):
			if is_instance_valid(n):
				n.queue_free()
		mv._surf_nodes.erase(c)
		var nodes: Array[Node] = []
		var sid: String = mv.grid.surface_id(c)
		var h: float = float(mv.grid.height(c))
		var tint := mv._tint(c)
		# 판 표면(키트 바닥 그림 — overlay 셰이더가 웅덩이처럼 그린다)
		var tile := ""
		# 다리 칸: 규칙상 마른 칸이지만 그림은 원래 물(강이 다리 밑으로 이어진다)
		var tsid: String = sid if sid != "" else String(mv._bridge_vis.get(c, ""))
		if tsid != "" and SURFACE_ART.has(tsid) and SURFACE_ART[tsid][0] == "tile":
			if not tsid in mv._palette:
				if mv._palette.size() < 8:
					mv._palette.append(tsid)
				else:
					pal_full = true
			if tsid in mv._palette:
				tile = tsid
		var old_px := mv._surf_img.get_pixel(c.x, c.y)
		if tile != "":
			var info: Dictionary = mv.kit.info(SURFACE_ART[tile][1])
			var f: Array = info.get("variants", {}).values()[0]["frames"][0]
			mv._surf_img.set_pixel(c.x, c.y, Color8(int(f[0]) / V.T, int(f[1]) / V.T, mv._palette.find(tile) + 1, 0))
		else:
			mv._surf_img.set_pixel(c.x, c.y, Color(0, 0, 0, 0))
		var had := old_px.b8 > 0
		if had != (tile != ""):
			for dy in range(-1, 2):
				for dx in range(-1, 2):
					var n2 := c + Vector2i(dx, dy)
					if mv.grid.in_bounds(n2):
						mv._water_n[n2] = int(mv._water_n.get(n2, 0)) + (1 if tile != "" else -1)
						if int(mv._water_n[n2]) <= 0:
							mv._water_n.erase(n2)
			water_dirty[c] = true
		var refl := tile != "" and SURFACE_REFLECT.has(tile)
		if refl != mv._refl_cells.has(c):
			refl_changed = true
			if refl:
				var gh := snappedf(mv._terrain_at(Vector2(c) + Vector2(0.5, 0.5)), 0.25)
				mv._refl_cells[c] = gh
				mv._refl_hs[gh] = int(mv._refl_hs.get(gh, 0)) + 1
			else:
				var oh: float = mv._refl_cells[c]
				mv._refl_hs[oh] = int(mv._refl_hs.get(oh, 0)) - 1
				mv._refl_cells.erase(c)
		# 그 밖의 표면(불꽃 등 — 키트 물건)
		if sid != "" and SURFACE_ART.has(sid) and SURFACE_ART[sid][0] != "tile" and not (sid == "web" and WebFloor.on()):
			var a: Array = SURFACE_ART[sid]
			var node: Node3D = Kit3D.make(mv.kit, a[1], a[2])
			node.position = V.pos(c, h) + Vector3(0, 0.004 if node.rotation.x != 0.0 else 0.0, 0.25)
			node.position.y = mv.ground_at(Vector2(node.position.x, node.position.z)) + (0.004 if node.rotation.x != 0.0 else 0.0)
			mv.decor_b._lay_on_ground(node)
			var col: Color = SURFACE_TINT.get(sid, Color.WHITE)
			Kit3D.tint(node, Color(col.r * tint.r, col.g * tint.g, col.b * tint.b))
			mv.sorted.add_child(node)
			nodes.append(node)
		var cid: String = mv.grid.cloud_id(c)
		if cid != "" and posmod(c.x + c.y, 2) == 0:
			var m: Node3D = Kit3D.make(mv.kit, "mist", CLOUD_ART.get(cid, "grey"))
			m.position = V.pos(c, h) + Vector3(0, 0, 0.4)
			var ms: Variant = m.get_meta("sprite") if m.has_meta("sprite") else null
			if ms is SpriteBase3D:
				(ms as SpriteBase3D).alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
				(ms as SpriteBase3D).modulate = Color(tint.r, tint.g, tint.b, 0.85)
			mv.add_child(m)
			nodes.append(m)
		var obj: Dictionary = mv.grid.object_at(c)
		mv._obj_sig.erase(c)
		if not obj.is_empty() and not ((obj.has("stair") or obj.has("door")) and obj.has("art") and str(obj["art"]) == "" or obj.has("stair") and not obj.has("art")):  # 그림 없는 층 연결(동굴 입구·집 계단)·열린 집 문(건물 층이 문틀을 그린다)
			var ref := MapView3D._obj_art(obj)
			mv._obj_sig[c] = ref
			var fit: Dictionary = mv.surround_b.door_fit(c, obj, h)
			if obj.has("art_up"):
				fit["up"] = float(obj["art_up"]) / mv.kit.px  # 매단 짐·샹들리에: 공중에 그린다(키트 도트 — 2026-12-19)
			var prop_up := PropOrder.wedge(obj)
			if prop_up:
				fit["scale"] = PropOrder.WEDGE_K
			if Kit3D.Solid.has(ref.get_slice(".", 0)):
				fit = solid_fit(c, obj, h)
			var on: Node3D = Kit3D.make(mv.kit, ref.get_slice(".", 0), ref.get_slice(".", 1), fit)
			on.position = V.pos(c, h) + Vector3(PropOrder.WEDGE_X if prop_up else 0.0, 0, 0.3)
			on.position.y = mv.ground_at(Vector2(on.position.x, on.position.z))
			Kit3D.tint(on, tint)
			on.set_meta("map_object", true)  # 굴러가는 바위 연출이 도착 전까지 가린다(vfx_contraptions)
			mv.sorted.add_child(on)
			nodes.append(on)
			PropOrder.version += 1
			if obj.has("door"):
				on.set_meta("door_obj", true)
			if obj.has("art_up"):
				nodes.append(PropOrder.hang(mv, on, float(fit["up"])))
				mv.sorted.add_child(nodes[-1])
		if not nodes.is_empty():
			mv._surf_nodes[c] = nodes
	if pal_full:
		mv.bridge_b._compact_palette()
		water_dirty.merge(mv._water_n)
	mv._prof("surf_cells")
	WebFloor.sync(mv, cells)
	StillPetals.sync(mv, cells)
	# 판 그물: 판 칸이 달라진 덩어리만(어둠은 셰이더가 _dark_tex로 — 빛만 바뀌면 다시 쌓지 않는다)
	for k: Vector2i in (mv._all_chunks() if full else mv._chunks_of(water_dirty, 1)):
		_build_water_chunk(k)
	mv._prof("surf_water")
	if full or mv._surf_tex == null:
		mv._surf_tex = ImageTexture.create_from_image(mv._surf_img)
	else:
		mv._surf_tex.update(mv._surf_img)
	var tints := PackedVector4Array()
	for i in 8:
		var tc: Color = SURFACE_TINT.get(mv._palette[i], Color(1, 1, 1, 0.92)) if i < mv._palette.size() else Color.WHITE
		tints.append(Vector4(tc.r, tc.g, tc.b, tc.a))
	var om: ShaderMaterial = mv._mats["floors_overlay"]
	om.set_shader_parameter("surf", mv._surf_tex)
	om.set_shader_parameter("tints", tints)
	var wa: Dictionary = mv.art().get("water", {})
	if not wa.is_empty():  # 맵 물 색(유적 화풍 — overlay water_col·water_deep·water_k)
		om.set_shader_parameter("water_col", Color(String(wa.get("col", "#47a89e"))))
		om.set_shader_parameter("water_deep", Color(String(wa.get("deep", "#083842"))))
		om.set_shader_parameter("water_k", float(wa.get("k", 0.8)))
		om.set_shader_parameter("water_still", 0.0 if wa.has("still") else 1.0)  # 물결째 굳은 연못(still = 물결 가운데 [x, y] — 호박 정원)
		if wa.has("still"):
			om.set_shader_parameter("still_at", Vector2(float(wa["still"][0]), float(wa["still"][1])))
		var ev: Vector3 = mv.light_b.elev_from_grid()
		om.set_shader_parameter("water_elev", Vector3(ev.x, ev.y, float(wa.get("lift", 0.8))))
	var refl_a := PackedFloat32Array()
	for i in 8:
		refl_a.append(float(SURFACE_REFLECT.get(mv._palette[i], 0.0)) if i < mv._palette.size() else 0.0)
	om.set_shader_parameter("reflect", refl_a)
	var looks := PackedFloat32Array()
	var lcols := PackedVector4Array()
	for i in 8:
		var lk: Array = SURFACE_LOOK.get(mv._palette[i], [0, Color.WHITE, 0]) if i < mv._palette.size() and MapView3D.art_dots > 0.0 else [0, Color.WHITE, 0]
		looks.append(float(lk[0]))
		var lc: Color = lk[1]
		if i < mv._palette.size() and mv.art().get("surface_tint", {}).has(mv._palette[i]):  # 맵 표면 빛깔(얼음 규칙을 쓰는 녹은 유리 흙): {표면: [r, g, b]}
			var st: Array = mv.art()["surface_tint"][mv._palette[i]]
			lc = Color(st[0], st[1], st[2])
		lcols.append(Vector4(lc.r, lc.g, lc.b, float(lk[2])))
	om.set_shader_parameter("look", looks)
	om.set_shader_parameter("look_col", lcols)
	# 숲 맵: 아무것도 안 비친 자리도 둘레 숲이 비친 짙은 청록 얼룩(하늘 대신)
	if not mv._refl_cells.is_empty() and mv._sky_leafy < 0.0:
		mv._sky_leafy = 1.0 if String(mv.art().get("surround", {}).get("biome", mv.surround_b._surround_biome()) if mv.art().get("surround") is Dictionary else mv.surround_b._surround_biome()) == "forest" else 0.0
	om.set_shader_parameter("sky_leafy", maxf(mv._sky_leafy, 0.0))
	om.set_shader_parameter("dot_px", MapView3D.art_dots)
	var best_h := 0.0
	var best_n := 0
	for gh: float in mv._refl_hs:
		if int(mv._refl_hs[gh]) > best_n:
			best_n = int(mv._refl_hs[gh])
			best_h = gh
	if (best_n > 0) != mv.reflect_on or (best_n > 0 and best_h != mv.reflect_h):
		mv.reflect_on = best_n > 0
		mv.reflect_h = best_h
		mv.reflect_version += 1
	if refl_changed or full:
		_water_field(om, wa)
	mv._prof("surf_misc")
	if refl_changed or full:
		_build_refl_doubles(mv._refl_cells)
		_build_refl_blocks()
	mv._prof("surf_refl")


## 수심·흐름·바위 자료(water_field.gd → water_surface.gdshaderinc). 물 칸이 바뀔 때만
func _water_field(om: ShaderMaterial, wa: Dictionary) -> void:
	var cells := {}
	for c: Vector2i in mv._refl_cells:
		var sid: String = mv.grid.surface_id(c)
		if sid == "":
			sid = String(mv._bridge_vis.get(c, ""))
		if sid != "ice":
			cells[c] = sid == "deep_water"
	om.set_shader_parameter("w_ready", not cells.is_empty())
	if cells.is_empty():
		return
	var f := WaterField.build(mv.grid.size, cells, mv.vis_height, WaterField.find_rocks(mv.art(), cells))
	om.set_shader_parameter("w_field", ImageTexture.create_from_image(f["field"]))
	om.set_shader_parameter("w_rocks", ImageTexture.create_from_image(f["rocks"]))
	om.set_shader_parameter("w_noise", WaterField.noise_tex())
	om.set_shader_parameter("w_bed", load("res://assets/ink_tex/gravel_road.png"))
	om.set_shader_parameter("w_wind", float(wa.get("wind", 1.0)))


func _build_refl_blocks() -> void:
	var bl := {}
	for c: Vector2i in mv._refl_cells:
		var k := Vector2i(floori(float(c.x) / REFL_BLOCK), floori(float(c.y) / REFL_BLOCK))
		var gh: float = mv._refl_cells[c]
		if not bl.has(k):
			bl[k] = [Rect2(Vector2(c), Vector2.ONE), gh, gh]
		else:
			var b: Array = bl[k]
			b[0] = (b[0] as Rect2).merge(Rect2(Vector2(c), Vector2.ONE))
			b[1] = minf(float(b[1]), gh)
			b[2] = maxf(float(b[2]), gh)
	mv.refl_blocks = bl.values()
	mv.reflect_version += 1


## 덩어리 하나의 판 표면 그물: 판 칸과 그 둘레(셰이더가 흔든 가장자리를 그린다). 어둠은 바닥과 같게 모서리마다 이웃 평균.
func _build_water_chunk(ch: Vector2i) -> void:
	mv._in_chunk = true  # 어둠은 셰이더가(_dark_tex) — 정점 색은 흰색
	_build_water_chunk_inner(ch)
	mv._in_chunk = false


func _build_water_chunk_inner(ch: Vector2i) -> void:
	var rect := mv._chunk_rect(ch)
	var water := MeshBuilder.new()
	var fsize := mv._sheet_size("floors")
	for cy in range(rect.position.y, rect.end.y):
		for cx in range(rect.position.x, rect.end.x):
			var c := Vector2i(cx, cy)
			if not mv._water_n.has(c) or mv.grid.has_flag(c, "wall"):
				continue
			if mv.natural == null:
				water.quad(mv.chunk_b._flat_quad(c.x, c.y, mv.vis_height(c) + V.LIFT), Rect2(0, 0, 1, 1), fsize, mv.light_b._corner_cols(c, Color.WHITE))
				continue
			# 자연 지형: 4×4 조각으로 언덕 면을 따라 깐다
			const N := 4
			for qz in N:
				for qx in N:
					var ps := []
					var cs := []
					for o: Vector2 in [Vector2(qx, qz), Vector2(qx + 1, qz), Vector2(qx + 1, qz + 1), Vector2(qx, qz + 1)]:
						var pt := Vector2(c) + o / N
						ps.append(Vector3(pt.x, mv._terrain_at(pt) + V.LIFT * 2.0, pt.y))
						var k := 1.0 - mv.light_b._dark_point(pt)
						cs.append(Color(k, k, k))
					water.quad(ps, Rect2(0, 0, 1, 1), fsize, cs)
	if water.verts.is_empty() and not (mv._chunks.get(ch, {}) as Dictionary).has("water"):
		return
	mv._chunk_mi(ch, "water").mesh = water.mesh()


## 물 반사 짝: 서 있는 키트 판은 그림 아래쪽 바닥 자국(발 아래 줄)만큼 들려 남쪽으로 밀려 있다(Kit3D.footprint_shift — 화면 위치는 같다).
## 거울은 그 들린 높이만큼 비친 그림을 아래로 떼어 놓으니, 물가 소품마다 발을 바닥에 내린 짝을 거울 카메라 전용 층에 두고
## 원본은 도트 카메라 전용 층으로 옮긴다(규칙 밖 그림만). 반사 칸이 바뀔 때만 다시 만든다.
func _build_refl_doubles(refl_cells: Dictionary) -> void:
	var on := MapView3D.reflect_doubles and MapView3D.art_dots > 0 and not refl_cells.is_empty()
	var key := str(refl_cells.keys()) if on else ""
	if key == mv._refl_key:
		return
	mv._refl_key = key
	for n in mv._refl_nodes:
		if is_instance_valid(n):
			n.queue_free()
	mv._refl_nodes.clear()
	for n: Node in mv.sorted.get_children():
		var sp := n.get_node_or_null("Sprite") as SpriteBase3D
		if sp == null or not sp.has_meta("foot_lift"):
			continue
		if sp.layers == PixelView.MAIN_ONLY_LAYER:
			sp.layers = 1
		if not on or not (n is Node3D) or n.has_meta("refl_double"):
			continue
		var p: Vector3 = (n as Node3D).position
		var near := false
		for dz in range(0, REFL_REACH + 1):
			for dx in range(-3, 4):
				if refl_cells.has(Vector2i(int(floor(p.x)) + dx, int(floor(p.z)) + dz)):
					near = true
					break
			if near:
				break
		var lift: Vector3 = sp.get_meta("foot_lift")
		if not near or lift.is_zero_approx():
			continue
		var d := n.duplicate() as Node3D
		d.set_meta("refl_double", true)
		var dsp := d.get_node("Sprite") as SpriteBase3D
		dsp.position -= lift
		dsp.layers = PixelView.REFL_LAYER
		if dsp is AnimatedSprite3D:
			(dsp as AnimatedSprite3D).play((sp as AnimatedSprite3D).animation)
		sp.layers = PixelView.MAIN_ONLY_LAYER
		mv.sorted.add_child(d)
		mv._refl_nodes.append(d)


## 입체 소품(solid_props)으로 세울 물체의 opts: 자리 난수 + 문이면 벽 방향·틈 너비·틈 높이, 양옆이 창살이면 창살문
func solid_fit(c: Vector2i, obj: Dictionary, h: float) -> Dictionary:
	var out := {"seed": hash(c)}
	out.merge(obj.get("art_opts", {}))
	if not obj.has("door"):
		return out
	var solid := func(q: Vector2i) -> bool: return mv.grid.in_bounds(q) and (mv.grid.has_flag(q, "wall") or mv.grid.has_flag(q, "impassable") and mv.grid.has_flag(q, "blocks_sight"))  # 굴 바위도 벽
	var ns: bool = solid.call(c + Vector2i.UP) and solid.call(c + Vector2i.DOWN) and not (solid.call(c + Vector2i.LEFT) and solid.call(c + Vector2i.RIGHT))
	out["axis"] = "z" if ns else "x"
	var side := c + (Vector2i.UP if ns else Vector2i.LEFT)
	var own: bool = mv.bld_b != null and mv.bld_b.owns(side)
	out["gap"] = 1.46 if own else 1.0
	out["open"] = bool((obj["door"] as Dictionary).get("open", false))
	var top: float = mv.surround_b.door_gap_top(c)
	out["h"] = clampf(top - h, 1.6, 2.4) if top > 0.0 else 2.1
	for d: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
		if (mv._props_at.get(c + d, []) as Array).any(func(n: Variant) -> bool: return is_instance_valid(n) and String((n as Node).get_meta("kit_id", "")) == "bars"):
			out["style"] = "bars"
			out["gap"] = 1.0
			out["axis"] = "z" if d.x == 0 else "x"
	return out

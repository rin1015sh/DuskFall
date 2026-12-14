extends RefCounted
## 지형 덩어리 그물(바닥·벽·절벽·턱 띠)과 칸 데이터 텍스처.
## map_view.gd에서 떼어 냄(2026-12-12) — 상태는 mv(MapView3D)에 있다.

const V := preload("res://scenes/battle/view3d.gd")
const TerrainNatural := preload("res://scenes/battle/terrain_natural.gd")
const TOP_SHADE := 0.32
const FACE_SHADE := Color(0.78, 0.78, 0.74)
const CLIFF_SHADE := 0.8
const FOOT_H := 0.15
const FOOT_SHADE := 0.65
const RIM_W := 0.12
const RIM_ALPHA := 0.7
const RUIN_TOP_TEX := "res://assets/pixel_decor/wall_cap.png"  # 벽 갓돌(tools/make_wall_cap.py)
const MeshBuilder := preload("res://scenes/battle/mesh_builder.gd")
const WallStyles := preload("res://scenes/battle/wall_styles.gd")

var mv: MapView3D


func _init(host_node: MapView3D) -> void:
	mv = host_node


## 덩어리 하나의 지형 그물(바닥·벽 윗면·벽면·턱 띠·폐허 윗돌)을 다시 쌓는다.
func _build_chunk(ch: Vector2i) -> void:
	mv._in_chunk = true
	_build_chunk_inner(ch)
	mv._in_chunk = false


func _build_chunk_inner(ch: Vector2i) -> void:
	var rect := mv._chunk_rect(ch)
	var floors := MeshBuilder.new()
	var tops := MeshBuilder.new()
	var rtops := MeshBuilder.new()
	var faces := MeshBuilder.new()
	var fsize := mv._sheet_size("floors")
	var tsize := mv._sheet_size("wall_tops")
	var wsize := mv._sheet_size("wall_faces")
	var wall_kind: String = mv.art().get("wall", "cave")
	var top_kind: String = mv.art().get("wall_top", wall_kind)
	var face_info: Dictionary = mv.kit.info("wall_%s" % wall_kind)
	var top_info: Dictionary = mv.kit.info("wall_top")
	var face_frame: Array = face_info.get("variants", {}).get("clean", {"frames": [[0, 0, 256, 160, 0, 0]]})["frames"][0]
	var top_frame: Array = top_info.get("variants", {}).get(top_kind, top_info.get("variants", {}).get("a", {"frames": [[0, 0, 256, 256, 0, 0]]}))["frames"][0]
	var cliff_frame: Array = mv.kit.info("wall_%s" % mv.art().get("cliff", wall_kind)).get("variants", {}).get("clean", {"frames": [face_frame]})["frames"][0]
	var t := float(V.T)
	var rims := MeshBuilder.new()
	for cy in range(rect.position.y, rect.end.y):
		for cx in range(rect.position.x, rect.end.x):
			_chunk_cell(Vector2i(cx, cy), floors, tops, rtops, faces, rims, [fsize, tsize, wsize, face_info, top_frame, face_frame, cliff_frame, t])
	if mv.natural != null:
		mv._chunk_mi(ch, "rim").mesh = null  # 둥근 턱·음영이 테두리를 대신한다
		mv._chunk_mi(ch, "floor").mesh = mv.natural.build_floor(mv.light_b._corner_grid(rect), rect)
	else:
		mv._chunk_mi(ch, "rim").mesh = rims.mesh()
		mv._chunk_mi(ch, "floor").mesh = floors.mesh()
	mv._chunk_mi(ch, "top").mesh = tops.mesh()
	if mv._ruin:
		if not mv._mats.has("ruin_tops"):
			var rm: ShaderMaterial = (mv._mats["wall_tops"] as ShaderMaterial).duplicate()
			rm.set_shader_parameter("tex", load(RUIN_TOP_TEX))
			mv._mats["ruin_tops"] = rm
		mv._chunk_mi(ch, "ruin").mesh = rtops.mesh()
	mv._chunk_mi(ch, "face").mesh = faces.mesh()


## 칸 하나의 그물 조각을 덩어리 그물들에 더한다. a = [바닥·윗면·벽면 그림 크기, 벽면 정보, 윗면·벽면·절벽 조각, 칸 px]
func _chunk_cell(c: Vector2i, floors: MeshBuilder, tops: MeshBuilder, rtops: MeshBuilder, faces: MeshBuilder, rims: MeshBuilder, a: Array) -> void:
	var fsize: Vector2 = a[0]
	var tsize: Vector2 = a[1]
	var wsize: Vector2 = a[2]
	var face_info: Dictionary = a[3]
	var top_frame: Array = a[4]
	var face_frame: Array = a[5]
	var cliff_frame: Array = a[6]
	var t: float = a[7]
	var x0 := float(c.x)
	var z0 := float(c.y)
	var top_c: float = mv.surround_b._vis_top(c)
	var south := c + Vector2i.DOWN
	var has_south: bool = mv.grid.in_bounds(south)
	var top_s: float = mv.surround_b._vis_top(south) if has_south else top_c
	# 남쪽 면 밝기: 남쪽이 열린 바닥이면 그 칸(면이 보는 쪽), 아니면 자기 칸
	var k := 1.0 - (mv._dk(south) if has_south and not mv.grid.has_flag(south, "wall") else mv._dk(c))
	if mv._veil.has(c):
		return
	if mv.grid.has_flag(c, "wall"):
		var mask := 0
		for bit: Array in [[1, Vector2i.UP], [2, Vector2i.RIGHT], [4, Vector2i.DOWN], [8, Vector2i.LEFT]]:
			var n: Vector2i = c + (bit[1] as Vector2i)
			if not mv.grid.in_bounds(n) or mv.grid.has_flag(n, "wall"):
				mask |= int(bit[0])
		var tsrc := Rect2(float(top_frame[0]) + (mask % 4) * t, float(top_frame[1]) + (mask / 4) * t, t, t)
		if mv._ruin and not mv._veil.has(c):
			mv.surround_b._ruin_cap(rtops, c, top_c, 1.0 - mv._dk(c))
		else:
			tops.quad(_flat_quad(x0, z0, top_c), tsrc, tsize, mv.light_b._corner_cols(c, Color(TOP_SHADE, TOP_SHADE, TOP_SHADE)))
		if has_south and top_s < top_c:
			var base: float = V.wall_base(mv.grid, c)
			var y0 := maxf(top_s, base)
			var state: String = ["clean", "cracked", "mossy", "damaged"][posmod(c.x * 7 + c.y * 13, 4)]
			var ff: Array = face_info.get("variants", {}).get(state, {"frames": [face_frame]})["frames"][0]
			var px := minf((top_c - y0) * V.STEP_PX, float(ff[3]))
			var src := Rect2(float(ff[0]) + posmod(c.x, 4) * t, float(ff[1]) + float(ff[3]) - px, t, px)
			var fsh: Color = FACE_SHADE * (WallStyles.face_mul(mv.surround_b.cell_style(c)) if mv._ruin else 1.0)
			var y_frame := y0 + float(ff[3]) / V.STEP_PX
			if top_c > y_frame + 0.01:  # 그림 한 장보다 높은 벽(모양 tall): 위로 쌓으며 점점 어둡게
				_face(faces, x0, z0 + 1.0, y0, y_frame, src, wsize, fsh, k, not mv.grid.has_flag(south, "wall"))
				_tall_face(faces, ff, wsize, x0, z0 + 1.0, y_frame, top_c, fsh, k)
			else:
				_face(faces, x0, z0 + 1.0, y0, top_c, src, wsize, fsh, k, not mv.grid.has_flag(south, "wall"))
			if mv.natural != null and not mv.grid.has_flag(south, "wall"):
				# 언덕 바닥이 벽 앞에서 기울어도 틈이 없게 벽면을 땅속으로 한 단계 더
				_cliff(faces, cliff_frame, wsize, x0, z0 + 1.0, y0 - 1.0, y0, k, false)
			if top_s < base:
				_cliff(faces, cliff_frame, wsize, x0, z0 + 1.0, top_s, base, k, false)
	elif mv.natural == null:
		var fsrc := _floor_src(c, "a")
		if fsrc.size.x > 0.0:
			# 변형 a·b가 모두 있을 때만 섞는다(하나뿐이면 같은 조각 — 섞임 없음)
			var vs: PackedStringArray = mv.kit.variants(mv._floor_id(c))
			var fsrc2 := _floor_src(c, "b", Vector2i(2, 2)) if vs.has("a") and vs.has("b") else fsrc
			floors.quad(_flat_quad(x0, z0, top_c), fsrc, fsize, mv.light_b._corner_cols(c, Color.WHITE), fsrc2)
		if has_south and top_s < top_c:
			_cliff(faces, cliff_frame, wsize, x0, z0 + 1.0, top_s, top_c, k, not mv.grid.has_flag(south, "wall"))
		_rims(rims, c, top_c, 1.0 - mv._dk(c))
		if mv._ruin and mv.surround_b.wall_style() == "contrast":
			_cast_shadow(rims, c, top_c)


## 셰이더용 칸 데이터: info(RG8: 높이·바닥 있음), cells(RGBA8: 변형 a·b 묶음 첫 조각)
func _build_cell_textures() -> void:
	var w: int = mv.grid.size.x
	var h: int = mv.grid.size.y
	mv._info_img = Image.create(w, h, false, Image.FORMAT_RG8)
	mv._cells_img = Image.create(w, h, false, Image.FORMAT_RGBA8)
	for c: Vector2i in mv.grid.all_cells():
		_cell_tex_pixel(c)
	mv._info_tex = ImageTexture.create_from_image(mv._info_img)
	mv._cells_tex = ImageTexture.create_from_image(mv._cells_img)
	var fm: ShaderMaterial = mv._mats["floors"]
	fm.set_shader_parameter("cells", mv._cells_tex)
	fm.set_shader_parameter("info", mv._info_tex)
	fm.set_shader_parameter("map_size", Vector2i(w, h))
	fm.set_shader_parameter("atlas_px", mv._sheet_size("floors"))
	# 자연 지형은 언덕(높이 차 1)을 넘어서도 바닥 종류를 섞는다
	fm.set_shader_parameter("blend_dh", 1.0 if mv.natural != null else 0.0)
	fm.set_shader_parameter("shade_gain", 1.0 / TerrainNatural.FLOOR_BASE if mv.natural != null else 1.0)
	fm.set_shader_parameter("dot_px", MapView3D.art_dots)
	var om: ShaderMaterial = mv._mats["floors_overlay"]
	om.set_shader_parameter("info", mv._info_tex)
	om.set_shader_parameter("map_size", Vector2i(w, h))
	om.set_shader_parameter("atlas_px", mv._sheet_size("floors"))


func _update_cell_textures(cells: Dictionary) -> void:
	for c: Vector2i in cells:
		_cell_tex_pixel(c)
	mv._info_tex.update(mv._info_img)
	mv._cells_tex.update(mv._cells_img)


func _cell_tex_pixel(c: Vector2i) -> void:
	var wall: bool = mv.grid.has_flag(c, "wall")
	mv._info_img.set_pixel(c.x, c.y, Color8(clampi(mv.grid.height(c), 0, 255), 0 if wall else 1, 0))
	if wall:
		mv._cells_img.set_pixel(c.x, c.y, Color(0, 0, 0, 0))
		return
	var a := _floor_block(c, "a")
	var vs: PackedStringArray = mv.kit.variants(mv._floor_id(c))
	var b := _floor_block(c, "b") if vs.has("a") and vs.has("b") else a
	mv._cells_img.set_pixel(c.x, c.y, Color8(a.x, a.y, b.x, b.y))


## 칸 바닥 변형의 4×4 묶음 첫 조각(조각 단위)
func _floor_block(c: Vector2i, variant: String) -> Vector2i:
	var id := mv._floor_id(c)
	var tl: Dictionary = mv.kit.tile_of("%s.%s" % [id, mv.kit._variant_name(id, variant)])
	return tl.get("base", Vector2i.ZERO)


## 절벽 면: 한 단계(40px)씩 키트 벽면 조각을 아래에서부터 쌓는다(y0 → y1, 맨 위 조각은 남는 높이만큼).
func _cliff(mb: MeshBuilder, frame: Array, size: Vector2, x0: float, z: float, y0: float, y1: float, k: float, foot: bool) -> void:
	var t := float(V.T)
	var j := 0
	var y := y0
	while y < y1 - 0.001:
		var y_next := minf(y + 1.0, y1)
		var px := (y_next - y) * V.STEP_PX
		var sy := float(frame[1]) + float(frame[3]) - V.STEP_PX * posmod(j, 4) - px
		var src := Rect2(float(frame[0]) + posmod(int(x0), 4) * t, sy, t, px)
		_face(mb, x0, z, y, y_next, src, size, FACE_SHADE * CLIFF_SHADE, k, foot and j == 0)
		y = y_next
		j += 1


## 그림 한 장(ff)보다 높은 벽면: 한 단계씩 쌓고 위로 갈수록 어둡게(벽 모양 tall — 화면 위로 사라지는 벽)
func _tall_face(mb: MeshBuilder, ff: Array, size: Vector2, x0: float, z: float, y0: float, y1: float, shade: Color, k: float) -> void:
	var t := float(V.T)
	var y := y0
	var j := 0
	while y < y1 - 0.001:
		var y_next := minf(y + 1.0, y1)
		var px := (y_next - y) * V.STEP_PX
		var src := Rect2(float(ff[0]) + posmod(int(x0), 4) * t, float(ff[1]) + float(ff[3]) - V.STEP_PX * posmod(j, 4) - px, t, px)
		var dim := maxf(0.15, 1.0 - 0.22 * float(j + 1))
		_face(mb, x0, z, y, y_next, src, size, shade * dim, k, false)
		y = y_next
		j += 1


## 바닥에 벽 그림자(벽 모양 contrast): 북쪽·서쪽 이웃이 높은 벽이면 남동쪽으로 드리운 진한 그림자(벽에 붙어 진하고 멀어지며 옅게)
func _cast_shadow(mb: MeshBuilder, c: Vector2i, top_c: float) -> void:
	var y := top_c + V.LIFT * 0.6
	var x0 := float(c.x)
	var z0 := float(c.y)
	var dark := Color(0.04, 0.02, 0.08, 0.72)
	var none := Color(0.04, 0.02, 0.08, 0.0)
	var n := c + Vector2i.UP
	if mv.grid.in_bounds(n) and mv.grid.has_flag(n, "wall") and mv.surround_b._vis_top(n) > top_c + 0.5:
		mb.quad([Vector3(x0, y, z0), Vector3(x0 + 1, y, z0), Vector3(x0 + 1, y, z0 + 0.85), Vector3(x0, y, z0 + 0.85)], Rect2(0, 0, 1, 1), Vector2.ONE, [dark, dark, none, none])
	var w := c + Vector2i.LEFT
	if mv.grid.in_bounds(w) and mv.grid.has_flag(w, "wall") and mv.surround_b._vis_top(w) > top_c + 0.5:
		mb.quad([Vector3(x0, y, z0), Vector3(x0 + 0.6, y, z0), Vector3(x0 + 0.6, y, z0 + 1), Vector3(x0, y, z0 + 1)], Rect2(0, 0, 1, 1), Vector2.ONE, [dark, none, none, dark])


## 높은 칸 턱 띠: 이웃 윗면이 더 낮은 변마다 윗면 가장자리를 어둡게(가장자리 진하고 안쪽으로 옅어짐)
func _rims(mb: MeshBuilder, c: Vector2i, top_c: float, k: float) -> void:
	var y := top_c + V.LIFT * 0.5
	var x0 := float(c.x)
	var z0 := float(c.y)
	var edge := Color(0, 0, 0, RIM_ALPHA * clampf(k + 0.3, 0.0, 1.0))
	var fade := Color(0, 0, 0, 0)
	var w := RIM_W
	for d: Vector2i in [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]:
		var n := c + d
		if not mv.grid.in_bounds(n) or mv.grid.has_flag(n, "wall") or float(mv.grid.height(n)) >= top_c:
			continue
		var p: Array
		var cols: Array
		match d:
			Vector2i.UP:
				p = [Vector3(x0, y, z0), Vector3(x0 + 1, y, z0), Vector3(x0 + 1, y, z0 + w), Vector3(x0, y, z0 + w)]
				cols = [edge, edge, fade, fade]
			Vector2i.DOWN:
				p = [Vector3(x0, y, z0 + 1 - w), Vector3(x0 + 1, y, z0 + 1 - w), Vector3(x0 + 1, y, z0 + 1), Vector3(x0, y, z0 + 1)]
				cols = [fade, fade, edge, edge]
			Vector2i.LEFT:
				p = [Vector3(x0, y, z0), Vector3(x0 + w, y, z0), Vector3(x0 + w, y, z0 + 1), Vector3(x0, y, z0 + 1)]
				cols = [edge, fade, fade, edge]
			_:
				p = [Vector3(x0 + 1 - w, y, z0), Vector3(x0 + 1, y, z0), Vector3(x0 + 1, y, z0 + 1), Vector3(x0 + 1 - w, y, z0 + 1)]
				cols = [fade, edge, edge, fade]
		mb.quad(p, Rect2(0, 0, 1, 1), Vector2.ONE, cols)


## 수평 네모(그림 위 = 북쪽)
func _flat_quad(x0: float, z0: float, y: float) -> Array:
	return [Vector3(x0, y, z0), Vector3(x0 + 1, y, z0), Vector3(x0 + 1, y, z0 + 1), Vector3(x0, y, z0 + 1)]


## 남쪽을 보는 세운 면(z 고정, y0 → y1). foot이면 밑동 그늘 띠를 따로 어둡게.
func _face(mb: MeshBuilder, x0: float, z: float, y0: float, y1: float, src: Rect2, size: Vector2, shade: Color, k: float, foot: bool) -> void:
	var col := Color(shade.r * k, shade.g * k, shade.b * k)
	var split := y0 + FOOT_H if foot and y1 - y0 > FOOT_H * 2.0 else y0
	if split > y0:
		var fy := src.end.y - (split - y0) / (y1 - y0) * src.size.y
		var dim := Color(col.r * FOOT_SHADE, col.g * FOOT_SHADE, col.b * FOOT_SHADE)
		mb.quad([Vector3(x0, split, z), Vector3(x0 + 1, split, z), Vector3(x0 + 1, y0, z), Vector3(x0, y0, z)],
			Rect2(src.position.x, fy, src.size.x, src.end.y - fy), size, [col, col, dim, dim])
		src = Rect2(src.position, Vector2(src.size.x, fy - src.position.y))
	mb.quad([Vector3(x0, y1, z), Vector3(x0 + 1, y1, z), Vector3(x0 + 1, split, z), Vector3(x0, split, z)], src, size, [col, col, col, col])


## 칸의 키트 바닥 그림 네모(px). 넓은 그림(span 4)은 칸 좌표를 나눈 나머지 조각 — 이웃 칸과 이어진다.
## variant가 없으면 첫 변형. shift: 조각을 밀어 고른다(변형 b의 반복 위치를 a와 어긋나게).
func _floor_src(c: Vector2i, variant: String, shift := Vector2i.ZERO) -> Rect2:
	var id := mv._floor_id(c)
	var tl: Dictionary = mv.kit.tile_of("%s.%s" % [id, mv.kit._variant_name(id, variant)])
	if tl.is_empty():
		return Rect2()
	var span: Vector2i = tl["span"]
	var at: Vector2i = (tl["base"] as Vector2i) + Vector2i(posmod(c.x + shift.x, span.x), posmod(c.y + shift.y, span.y))
	return Rect2(Vector2(at) * V.T, Vector2(V.T, V.T))

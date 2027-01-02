extends RefCounted
## 입체 소품(2026-12-28 — 사용자: 책장·침대·거울·종·창살이 평면이고 다 똑같다): 키트 그림 대신 그물로 세우는 물건.
## Kit3D.make가 has(id)이면 이쪽으로 돌린다. 모양은 scenes/battle/furniture_mesh.gd·earth_mesh.gd·seat_mesh.gd·table_mesh.gd·store_mesh.gd·goods_mesh.gd의 함수(TABLE), 색·모양 갈래는 맵(theme)과 자리(seed)와 데이터 opts로 고른다.
## 원점 = 물건 칸 가운데에서 남으로 0.3칸(키트 그림 발 자리와 같다).

const Mesh3 := preload("res://scenes/battle/goods_mesh.gd")
const BODY := preload("res://scenes/battle/mover.gdshader")
const INK := preload("res://scenes/battle/mover_ink.gdshader")
const GLASS := preload("res://scenes/kit/mirror_glass.gdshader")
const GLOW := preload("res://scenes/battle/mover_glow.gdshader")
const SHADE := preload("res://scenes/battle/prop_shade.gdshader")
const FLAME := preload("res://scenes/battle/candle_flame.gdshader")
const TABLE := {"bed": "bed", "bunk_bed": "bunk", "bookshelf": "shelf", "bookshelf_tall": "shelf", "great_mirror": "mirror", "great_bell": "great_bell",
	"temple_bell": "temple_bell", "statue_robed": "robed", "grave": "grave", "bars": "bars", "locked_door": "door", "house_door": "door", "roots": "roots",
	"stairs_up": "steps_up", "stairs_down": "steps_down", "tree_foot": "tree_foot", "dug_hole": "dug_hole", "chair": "chair",
	"stool": "stool", "tavern_table": "tavern_table", "round_table": "round_table", "table": "table", "long_table": "long_table", "inn_bar": "inn_bar",
	"bench": "long_seat", "kitchen_table": "worktop", "armchair": "armchair", "cabinet": "dish_case", "barrel": "cask", "inn_keg": "tap_cask",
	"counter": "counter", "keg_rack": "keg_rack", "display_cabinet": "glass_case", "pew": "pew", "desk": "desk", "shop_counter": "shop_counter", "goods_shelf": "goods_shelf",
	"gear_table": "gear_table", "dresser": "dresser", "crate": "crate", "chest": "chest", "cart": "cart", "market_stall": "market_stall"}

static var on := false     # 먹선 화풍 3D 화면일 때만(map_view가 켠다)
static var theme := ""     # 맵 art.wear
static var _m := {}
static var _cache := {}    # [종류, 갈래, 맵 옷, 자리 난수 % KINDS, opts] → 그물(같은 것은 한 번만 짠다 — 맵 부르는 시간)
const KINDS := 7
const INK_BACK := 0.22  # 먹선을 몸통보다 이만큼 뒤에(세계 단위): 이보다 얕은 주름·장식에는 선이 안 생겨 뭉치지 않는다
const TO_CAM := Vector3(0.0, 0.780625, 0.625)  # 카메라 쪽(view3d.PITCH — 돌지 않는다)
const TO_MIRROR := Vector3(0.0, -0.780625, 0.625)  # 물 반사 카메라 쪽(수면 아래에서 올려다본다)
const EDGE_ON := 0.004  # 카메라와 나란한 면: 한 도트도 안 찍힌다
const INK_PRIO := 3  # 깔개(1)·그늘(2) 위, 효과·빛 판 아래
const SNAP := 4       # 도트 격자에 맞추는 벌 수(dot_snap.gdshaderinc)
const SNAP_INK := 16  # 먹선: 상하좌우 × 벌
static var _sh := {}
const GROUP := "dot_snap"
static var _dot := 2  # 지금 1도트 = 화면 버퍼 몇 화소


static func has(id: String) -> bool:
	return on and TABLE.has(id)


static func mat(k: String, fade := 1.0) -> ShaderMaterial:
	var base := k
	if fade < 1.0 and k in ["m", "ink"]:
		k = "%s%d" % [k, roundi(fade * 10.0)]
	if not _m.has(k):
		var s := ShaderMaterial.new()
		s.shader = snapped_shader({"m": BODY, "ink": INK, "glass": GLASS, "glow": GLOW, "shade": SHADE, "food": BODY, "flame": FLAME}[base])
		if base == "ink":
			s.render_priority = INK_PRIO
		if s.shader == snapped_shader(BODY):
			s.set_shader_parameter("grain", 0.0)  # 도트마다 다른 밝기는 얼룩이 된다 — 붓 얼룩 두 단만 남긴다
		if k == "shade":
			s.render_priority = 2  # 깔개(1) 위에
		if k != base:
			s.set_shader_parameter("fade", roundi(fade * 10.0) * 0.1)
		_m[k] = s
		_darken(s)
	return _m[k]


## 칸 어둠 그림(map_light._init_dark_tex): 몸통 재질에 넣는다. 나중에 만드는 재질도 같은 값을 받는다
static var _dark: Array = []


static func set_dark(tex: Texture2D, size: Vector2) -> void:
	_dark = [tex, size]
	for m: ShaderMaterial in _m.values():
		_darken(m)


static func _darken(m: ShaderMaterial) -> void:
	if _dark.is_empty() or m.shader != snapped_shader(BODY):
		return
	m.set_shader_parameter("dark_on", true)
	m.set_shader_parameter("dark_tex", _dark[0])
	m.set_shader_parameter("dark_size", _dark[1])


## 셰이더에 도트 맞춤을 붙인 사본(표식 "// SNAP_V"·"// SNAP_F"가 있는 것만)
static func snapped_shader(src: Shader) -> Shader:
	if not src.code.contains("// SNAP_V"):
		return src
	if not _sh.has(src):
		var line := "1.0" if src == INK else "0.0"
		var s := Shader.new()
		s.code = src.code.replace("void vertex() {", "#include \"res://scenes/battle/dot_snap.gdshaderinc\"\nvarying flat int snap_id;\n\nvoid vertex() {") \
			.replace("// SNAP_V", "snap_id = %s;\n\tvec4 vp = MODELVIEW_MATRIX * vec4(VERTEX, 1.0);\n\tvp.z -= %s;\n\tPOSITION = snap_pos(PROJECTION_MATRIX * vp, INSTANCE_ID, VIEWPORT_SIZE, %s);" % ["INSTANCE_ID / 4" if src == INK else "INSTANCE_ID", INK_BACK if src == INK else 0.0, line]) \
			.replace("// SNAP_F", "if (!snap_mine(FRAGCOORD.xy, snap_id)) {\n\t\tdiscard;\n\t}") \
			.replace("abs(dFdx(VERTEX.x))", "abs(dFdx(VERTEX.x)) * dot_px") \
			.replace("cull_front", "cull_disabled").replace("VERTEX += NORMAL * width;", "")
		_sh[src] = s
	return _sh[src]


## 1도트의 화소 수가 바뀌면(확대 단계 — pixel_view.sync) 안 쓰는 벌을 끈다
static func set_dot(px: int, tree: SceneTree) -> void:
	if px == _dot:
		return
	_dot = px
	for n: MultiMeshInstance3D in tree.get_nodes_in_group(GROUP):
		var c := n.multimesh.instance_count
		n.multimesh.visible_instance_count = c if px > 1 else c / 4


## 그물 하나를 그리는 노드. 도트 맞춤 재질이면 벌 수만큼 겹친 MultiMesh(그리기 호출은 하나)
static func _node(mesh: Mesh, m: ShaderMaterial) -> GeometryInstance3D:
	var n := (SNAP_INK if _ink_like(m) else SNAP) if m.shader.code.contains("snap_id") else 0
	var out: GeometryInstance3D
	if n == 0:
		out = MeshInstance3D.new()
		(out as MeshInstance3D).mesh = mesh
	else:
		var mm := MultiMesh.new()
		mm.transform_format = MultiMesh.TRANSFORM_3D
		mm.mesh = mesh
		mm.instance_count = n
		for i in n:
			mm.set_instance_transform(i, Transform3D())
		mm.visible_instance_count = n if _dot > 1 else n / 4
		out = MultiMeshInstance3D.new()
		(out as MultiMeshInstance3D).multimesh = mm
		out.add_to_group(GROUP)
	out.material_override = m
	out.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return out


## 큰 구조물(map_movers·deck_view)의 그물 하나 → 도트에 맞춘 노드들. key "m" = 꼭짓점 색, 그 밖 = 지형 재질(mats의 "rt_<key>"). 색을 따로 바꾸는 재질(빛)은 own으로. still = 돌지 않는 것
static func big(mesh: Mesh, key: String, mats: Dictionary, ink: bool, own: ShaderMaterial = null, still := false) -> Array:
	var body := own if own != null else _terrain_mat(key, mats)
	var out: Array = [_node(mesh, body)]
	var flat := still and mesh.get_aabb().size.y < INK_BACK  # 바닥 무늬: 먹선이 바닥 밑에 묻혀 안 보인다
	if ink and not flat:
		out.append(_node(facing(mesh) if still else mesh, mat("ink")))
	return out


## 지형 재질의 도트 맞춤 사본. "rt_"로 시작하는 이름이라 어둠·수관 그늘(map_light·map_surround)이 같이 찾아 넣는다
static func _terrain_mat(key: String, mats: Dictionary) -> ShaderMaterial:
	if key == "m" or not mats.has("rt_" + key):
		return mat("m")
	var id := "rt_snap_" + key
	if not mats.has(id):
		var m: ShaderMaterial = (mats["rt_" + key] as ShaderMaterial).duplicate()
		m.shader = snapped_shader(m.shader)
		mats[id] = m
	return mats[id]


static func mesh_of(n: Node) -> Mesh:
	return (n as MultiMeshInstance3D).multimesh.mesh if n is MultiMeshInstance3D else (n as MeshInstance3D).mesh if n is MeshInstance3D else null


static func make(id: String, v: String, opts: Dictionary) -> Node3D:
	var out := Node3D.new()
	out.name = id
	out.set_meta("kit_id", id)
	out.set_meta("kit_variant", v)
	out.set_meta("kit_layer", "stand")
	out.set_meta("solid", true)
	if id == "locked_door" or id == "house_door":
		out.set_meta("solid_opts", opts)  # 벽을 걷어 볼 때 같은 폭·방향의 밑동을 세운다(prop_order._stub)
	var sd := posmod(int(opts.get("seed", hash(id + v))), KINDS)
	var o := opts.duplicate()
	for q: String in ["seed", "at", "id", "v", "dx", "dy", "flip", "scatter"]:
		o.erase(q)
	var fade := clampf(float(o.get("alpha", 1.0)), 0.1, 1.0)
	o.erase("alpha")
	var key := [id, v, theme, sd, o]
	if not _cache.has(key):
		var f := Mesh3.new()
		f.seed_v = sd
		f.theme = theme
		o = o.duplicate()
		o["_id"] = id
		f.call(TABLE[id], v, o)
		_cache[key] = f.commit_all()
	var ms: Dictionary = _cache[key]
	for k: String in ms:
		for m: ShaderMaterial in _with_ink(mat(k, fade)):
			var mi := _node(ms[k], m)
			mi.position.z = -0.3
			out.add_child(mi)
	return out


## 움직이지 않는 입체 소품을 덩어리마다 그물 하나로 합친다(그리기 호출 — 렉 줄이기). 원래 노드는 빈 채로 남는다.
static func merge(nodes: Array, into: Node3D, chunk := 10) -> void:
	var g := {}
	for n: Node3D in nodes:
		if not bool(n.get_meta("solid", false)):
			continue
		var c := Vector2i(floori(n.position.x / chunk), floori(n.position.z / chunk))
		for ch: Node in n.get_children():
			if not (ch is GeometryInstance3D) or _ink_like((ch as GeometryInstance3D).material_override):
				continue
			var key := [c, (ch as GeometryInstance3D).material_override]
			if not g.has(key):
				g[key] = SurfaceTool.new()
				(g[key] as SurfaceTool).begin(Mesh.PRIMITIVE_TRIANGLES)
			(g[key] as SurfaceTool).append_from(mesh_of(ch), 0, n.transform * (ch as Node3D).transform)
		for ch: Node in n.get_children():
			ch.queue_free()
	for key: Array in g:
		var mesh := (g[key] as SurfaceTool).commit()
		for m: ShaderMaterial in _with_ink(key[1]):
			into.add_child(_node(facing(mesh) if _ink_like(m) else facing(mesh, true), m))


## 화면에 찍힐 면만 남긴 그물: 카메라는 돌지 않으니 등진 면의 윤곽은 앞면 윤곽과 같고, 카메라와 나란한 면(반듯한 상자 옆면)은 안 찍힌다
## — 벌이 4·16이라 삼각형이 크게 준다. 도는 물건에는 쓰지 않는다. body = 몸통용(물에 비치는 밑면은 남긴다), 아니면 먹선용.
static func facing(mesh: Mesh, body := false) -> Mesh:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	st.set_color(Color.WHITE)
	var arr := mesh.surface_get_arrays(0)
	var vs: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
	var ns: PackedVector3Array = arr[Mesh.ARRAY_NORMAL]
	var has_col: bool = body and arr[Mesh.ARRAY_COLOR] != null
	var has_uv: bool = body and arr[Mesh.ARRAY_TEX_UV] != null
	var ix: PackedInt32Array = arr[Mesh.ARRAY_INDEX] if arr[Mesh.ARRAY_INDEX] != null else PackedInt32Array(range(vs.size()))
	var edges := {}  # 변 → 쓰는 면 수. 하나뿐이면 열린 가장자리(왕관 살·망토처럼 안쪽 면도 보이는 얇은 판)라 등진 면도 남긴다
	for i in range(0, ix.size(), 3):
		for j in 3:
			var e := _edge(vs[ix[i + j]], vs[ix[i + (j + 1) % 3]])
			edges[e] = int(edges.get(e, 0)) + 1
	var open := func(i: int) -> bool:
		for j in 3:
			if edges[_edge(vs[ix[i + j]], vs[ix[i + (j + 1) % 3]])] == 1:
				return true
		return false
	var away := func(i: int, dir: Vector3) -> bool:
		return maxf(maxf(ns[ix[i]].dot(dir), ns[ix[i + 1]].dot(dir)), ns[ix[i + 2]].dot(dir)) < -0.02
	var kept := 0
	for i in range(0, ix.size(), 3):
		var flat := (vs[ix[i + 1]] - vs[ix[i]]).cross(vs[ix[i + 2]] - vs[ix[i]]).normalized()
		if absf(flat.dot(TO_CAM)) < EDGE_ON and (not body or absf(flat.dot(TO_MIRROR)) < EDGE_ON):
			continue
		if away.call(i, TO_CAM) and (not body or away.call(i, TO_MIRROR)) and not open.call(i):
			continue
		kept += 1
		for j in 3:
			var k := ix[i + j]
			if body:
				st.set_normal(ns[k])
				if has_col:
					st.set_color(arr[Mesh.ARRAY_COLOR][k])
				if has_uv:
					st.set_uv(arr[Mesh.ARRAY_TEX_UV][k])
			st.add_vertex(vs[k])
	return st.commit() if kept > 0 else mesh


static func _edge(a: Vector3, b: Vector3) -> int:
	var x := hash(a.snappedf(0.002))
	var y := hash(b.snappedf(0.002))
	return hash(Vector2i(mini(x, y), maxi(x, y)))


static func _ink_like(m: Material) -> bool:
	return (m as ShaderMaterial).shader == snapped_shader(INK)


## 몸통 재질이면 먹선까지 둘(비치는 물건은 같은 만큼 비치는 먹선)
static func _with_ink(m: ShaderMaterial) -> Array:
	if m.shader != snapped_shader(BODY) or m == _m.get("food"):  # 상 위 음식은 먹선 없이
		return [m]
	var f: Variant = m.get_shader_parameter("fade")
	return [m, mat("ink", 1.0 if f == null else float(f))]

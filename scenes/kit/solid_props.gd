extends RefCounted
## 입체 소품(2026-12-28 — 사용자: 책장·침대·거울·종·창살이 평면이고 다 똑같다): 키트 그림 대신 그물로 세우는 물건.
## Kit3D.make가 has(id)이면 이쪽으로 돌린다. 모양은 scenes/battle/furniture_mesh.gd의 함수(TABLE), 색·모양 갈래는 맵(theme)과 자리(seed)와 데이터 opts로 고른다.
## 원점 = 물건 칸 가운데에서 남으로 0.3칸(키트 그림 발 자리와 같다).

const Mesh3 := preload("res://scenes/battle/furniture_mesh.gd")
const BODY := preload("res://scenes/battle/mover.gdshader")
const INK := preload("res://scenes/battle/mover_ink.gdshader")
const GLASS := preload("res://scenes/kit/mirror_glass.gdshader")
const GLOW := preload("res://scenes/battle/mover_glow.gdshader")
const TABLE := {"bed": "bed", "bunk_bed": "bunk", "bookshelf": "shelf", "bookshelf_tall": "shelf", "great_mirror": "mirror", "great_bell": "great_bell",
	"temple_bell": "temple_bell", "statue_robed": "robed", "grave": "grave", "bars": "bars", "locked_door": "door", "house_door": "door", "roots": "roots"}

static var on := false     # 먹선 화풍 3D 화면일 때만(map_view가 켠다)
static var theme := ""     # 맵 art.wear
static var _m := {}
static var _cache := {}    # [종류, 갈래, 맵 옷, 자리 난수 % KINDS, opts] → 그물(같은 것은 한 번만 짠다 — 맵 부르는 시간)
const KINDS := 7


static func has(id: String) -> bool:
	return on and TABLE.has(id)


static func mat(k: String) -> ShaderMaterial:
	if not _m.has(k):
		var s := ShaderMaterial.new()
		s.shader = {"m": BODY, "ink": INK, "glass": GLASS, "glow": GLOW}[k]
		_m[k] = s
	return _m[k]


static func make(id: String, v: String, opts: Dictionary) -> Node3D:
	var out := Node3D.new()
	out.name = id
	out.set_meta("kit_id", id)
	out.set_meta("kit_variant", v)
	out.set_meta("kit_layer", "stand")
	out.set_meta("solid", true)
	var sd := posmod(int(opts.get("seed", hash(id + v))), KINDS)
	var o := opts.duplicate()
	for q: String in ["seed", "at", "id", "v", "dx", "dy", "flip", "scatter"]:
		o.erase(q)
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
		var mi := MeshInstance3D.new()
		mi.mesh = ms[k]
		mi.position.z = -0.3
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mi.material_override = mat(k)
		out.add_child(mi)
		if k == "m":
			var ln := MeshInstance3D.new()
			ln.mesh = ms[k]
			ln.position.z = -0.3
			ln.material_override = mat("ink")
			ln.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			out.add_child(ln)
	return out


## 움직이지 않는 입체 소품을 덩어리마다 그물 하나로 합친다(그리기 호출 — 렉 줄이기). 원래 노드는 빈 채로 남는다.
static func merge(nodes: Array, into: Node3D, chunk := 10) -> void:
	var g := {}
	for n: Node3D in nodes:
		if not bool(n.get_meta("solid", false)):
			continue
		var c := Vector2i(floori(n.position.x / chunk), floori(n.position.z / chunk))
		for ch: Node in n.get_children():
			if not (ch is MeshInstance3D) or (ch as MeshInstance3D).material_override == mat("ink"):
				continue
			var key := [c, (ch as MeshInstance3D).material_override]
			if not g.has(key):
				g[key] = SurfaceTool.new()
				(g[key] as SurfaceTool).begin(Mesh.PRIMITIVE_TRIANGLES)
			(g[key] as SurfaceTool).append_from((ch as MeshInstance3D).mesh, 0, n.transform * (ch as MeshInstance3D).transform)
		for ch: Node in n.get_children():
			ch.queue_free()
	for key: Array in g:
		var mesh := (g[key] as SurfaceTool).commit()
		for m: ShaderMaterial in ([key[1], mat("ink")] if key[1] == mat("m") else [key[1]]):
			var mi := MeshInstance3D.new()
			mi.mesh = mesh
			mi.material_override = m
			mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			into.add_child(mi)

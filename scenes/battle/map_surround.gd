extends RefCounted
## 맵 둘레(바깥 자연)·숲 지붕·폐허 장식.
## map_view.gd에서 떼어 냄(2026-12-12) — 상태는 mv(MapView3D)에 있다.

const TerrainRuin := preload("res://scenes/battle/terrain_ruin.gd")
const Cave := preload("res://scenes/battle/map_cave.gd")
const Apron := preload("res://scenes/battle/surround_apron.gd")
const VoidSky := preload("res://scenes/battle/void_sky.gd")
const V := preload("res://scenes/battle/view3d.gd")
const DungeonKit := preload("res://scenes/kit/dungeon_kit.gd")
const Kit3D := preload("res://scenes/kit/kit3d.gd")
const SURROUND_W := 16
const FloorLinksS := preload("res://scripts/rules/floor_links.gd")
const SURROUND_BAND := 2.6
const SURROUND_FLAT := 0.6  # 둘레 너머 나무·바위 명암 폭 줄이기(Kit3D.flatten — 2026-12-20 그래픽 재정립 D 배경 위계)
const SURROUND_BIOMES := {
	"forest": {"floor": "", "patch": "floor_dirt",
		"wall": [["tree_broadleaf", 5, ["a", "b", "c"]], ["tree_pine", 3, ["a", "b"]], ["tree_giant", 0.8, ["a", "b"]], ["boulder_mossy", 1.5, ["a", "b"]]],
		"low": [["bush", 4, ["a", "b", "wide"]], ["boulder_mossy", 2, ["a", "b"]], ["stump", 0.8, ["mossy", "a"]], ["log", 0.8, ["mossy", "a"]]],
		"far": [["tree_broadleaf", 4, ["a", "b", "c", "young"]], ["tree_pine", 2, ["a", "b", "young"]], ["bush", 3, ["a", "b", "wide"]], ["boulder_mossy", 0.7, ["a", "b"]], ["stump", 0.4, ["mossy"]]]},
	"rocky": {"floor": "ground_rock", "patch": "ground_hardpan",
		"wall": [["tree_pine", 4, ["a", "b", "young"]], ["bush", 3, ["a", "b", "wide"]], ["boulder_mossy", 1.6, ["a", "b"]], ["rock", 2, null]],
		"low": [["bush", 3, ["a", "b", "wide"]], ["rock", 2, null], ["boulder_mossy", 0.8, ["a", "b"]], ["rubble", 1, null]], "density": 0.6,
		"far": [["boulder_mossy", 2, ["a", "b"]], ["rock", 3, null], ["rubble", 2, null], ["tree_pine", 0.8, ["a", "b"]]]},
	# 동굴(어두운 맵, 바위·맨땅 바닥): 돌기둥·석순·수정으로 막고, 너머는 석순·버섯·뼈
	"cave": {"floor": "ground_rock", "patch": "ground_hardpan",
		"wall": [["column_natural", 3, ["a", "b"]], ["stalagmite", 4, ["tall", "cluster", "cluster_b"]], ["rock_basalt", 1.5, ["columns_a", "columns_b", "spire"]], ["rock_crystal", 0.6, ["a", "b", "dim"]]],
		"low": [["stalagmite", 3, ["small", "broken"]], ["rock", 3, null], ["rubble", 2, ["small", "scatter"]], ["mushroom", 1, ["cluster_a", "cluster_b", "pale"]]],
		"far": [["stalagmite", 3, null], ["rock", 2, null], ["crystal", 0.5, ["blue_small", "violet_small"]], ["mushroom", 1, null], ["bones", 0.5, ["scatter_a", "scatter_b"]]]},
	# 던전(판석·벽돌 바닥): 무너진 기둥·석상·잔해로 막고, 너머는 쓰러진 기둥·잔해·뼈·부서진 통
	"dungeon": {"floor": "floor_flag", "patch": "floor_cracked",
		"wall": [["pillar", 3, ["intact", "cracked", "mossy"]], ["statue", 1, ["headless", "broken", "ruined"]], ["rubble", 3, ["large_b", "brick_large"]], ["column_natural", 1, ["a"]]],
		"low": [["rubble", 4, ["small", "small_b", "brick", "scatter"]], ["bones", 1.5, ["scatter_a", "pile", "ribcage"]], ["barrel", 1, ["broken", "toppled"]], ["crate", 1, ["broken"]]],
		"far": [["pillar", 2, ["broken", "stump", "fallen"]], ["rubble", 3, null], ["bones", 1, null], ["statue", 0.4, ["ruined"]]]},
	# 마을(포장 길): 집 벽·울타리·가로수로 막고, 너머는 통·상자·수레·우물·가로등
	"town": {"floor": "street_setts", "patch": "street_gravel",
		"wall": [["house_wall_stone", 2, ["plain", "plain_b", "window", "worn"]], ["wood_fence", 3, ["rail", "picket"]], ["street_tree", 2, ["ring", "trimmed"]]],
		"low": [["barrel", 3, ["intact", "stack"]], ["crate", 3, ["intact", "stack"]], ["wood_fence", 2, ["rail", "broken"]], ["cart", 1, ["sacks", "hay", "empty"]]],
		"far": [["street_tree", 2, ["ring", "trimmed"]], ["well", 0.3, ["plain"]], ["barrel", 1, null], ["crate", 1, null]], "density": 0.5},
}
const DECOR_KIT := "res://assets/pixel_decor/kit.json"
const RUIN_DECOR := {"face": 0.32, "rubble": 0.22, "foot_tuft": 0.6}  # 윗면 풀은 뺌(2026-12-14 — 벽면에 붙은 듯 보여 위아래가 헷갈림)
const RUIN_FACE_ART := [["vines", 3], ["wall_roots", 1.5]]  # 이끼 판은 뺌(2026-12-29 — 벽에 붙인 형광 종이처럼 보였다)
const CAP_T := 0.2        # 갓돌 두께(유닛)
const CAP_OV := 0.07       # 벽면 밖으로 내민 길이(약 2도트)
const CAP_SHADOW := 0.22   # 갓돌 밑 벽면 그림자 띠 높이
const CAP_LIP_PX := 16.0   # wall_cap.png 앞 턱 띠 높이(px)
const CAP_MOSS := 0.05
const CAP_SHADE := [0.9, 0.82, 0.3]  # 윗면·앞 턱·그림자 띠 밝기
const CANOPY_RES := 4
const CANOPY_SHIFT := Vector2(0.25, 0.2)
const MeshBuilder := preload("res://scenes/battle/mesh_builder.gd")
const SurroundVoid := preload("res://scenes/battle/surround_void.gd")
const WallStyles := preload("res://scenes/battle/wall_styles.gd")

var mv: MapView3D
var _apron: RefCounted = null  # 유적 지형의 이음 땅(surround_apron.gd)
var _gap: RefCounted = null  # 가장자리가 허공이면 둘레도 허공(surround_void.gd)
var _outer := {}  # 솟는 바깥 벽 칸(모양 mix — 북쪽 끝까지 벽만 있고 남쪽이 바닥인 칸): 처음 쓸 때 채움
var _outer_ready := false


func _init(host_node: MapView3D) -> void:
	mv = host_node


## 맵 둘레: 맵 밖 바닥(맵 바닥과 이어 섞는 칸 데이터 + 둘레 바닥·얼룩) + 막는 띠(큰 나무·바위) + 그 너머 드문 나무·바위·풀
func _build_surround() -> void:
	var cfg: Variant = mv.art().get("surround", null)
	if cfg is bool and not bool(cfg):
		return
	var opt: Dictionary = cfg if cfg is Dictionary else {}
	var biome_id := String(opt.get("biome", _surround_biome()))
	var biome: Dictionary = (SURROUND_BIOMES.get(biome_id, SURROUND_BIOMES["forest"]) as Dictionary).duplicate()
	biome.merge(opt, true)
	var floor_id := String(biome.get("floor", ""))
	if floor_id == "":
		floor_id = _most_common_floor(["grass", "meadow", "thicket"], "ground_grass")
	var patch_id := String(biome.get("patch", ""))
	var w := int(opt.get("width", SURROUND_W))
	mv._play = Rect2(Vector2.ZERO, Vector2(mv.grid.size))
	_gap = SurroundVoid.new(mv)
	if mv.natural != null:
		for c: Vector2i in mv.grid.all_cells():
			if mv.grid.has_flag(c, "wall") and (c.x == 0 or c.y == 0 or c.x == mv.grid.size.x - 1 or c.y == mv.grid.size.y - 1):
				mv._veil[c] = true
		if not mv._veil.is_empty():
			mv._play = Rect2(Vector2.ONE, Vector2(mv.grid.size) - Vector2(2, 2))
	# 층이 있는 맵(floor_links.gd): 바깥 본 지역(world_rect) 밖은 층 구역만 빼고 둘레 그림이 덮는다
	# (떼어 둔 층은 본 지역에서 카메라가 닿지 않을 만큼 멀리 — MAP_PIPELINE 5절)
	var wr: Array = mv.map.get("world_rect", [])
	if wr.size() == 4:
		var wrr := Rect2i(int(wr[0]), int(wr[1]), int(wr[2]), int(wr[3]))
		var frs: Array[Rect2i] = []
		for f: Dictionary in mv.map.get("floors", []):
			frs.append(FloorLinksS.rect_of(f))
		for c: Vector2i in mv.grid.all_cells():
			if wrr.has_point(c) or frs.any(func(r: Rect2i) -> bool: return r.has_point(c)):
				continue
			mv._veil[c] = true
		mv._play = Rect2(Vector2(wrr.position) + Vector2.ONE, Vector2(wrr.size) - Vector2(2, 2))
	var keep := func(c: Vector2i) -> bool:
		return wr.size() != 4 or Rect2i(int(wr[0]), int(wr[1]), int(wr[2]), int(wr[3])).grow(w).has_point(c)
	if mv.ruin_t != null and Apron.opens(mv):
		mv._play = Rect2(VoidSky.rect(mv))
		var ap := Apron.new(mv, _gap, String(TerrainRuin.FLOOR_KEYS.get(floor_id, "grass")), String(TerrainRuin.FLOOR_KEYS.get(patch_id, "dirt")))
		ap.build(w, keep)
		_apron = ap
		_gap.cliffs(w, _edge_height)
		_plant_band(biome, biome_id, w, keep)
		return
	# 칸 데이터: 맵 칸은 맵 바닥 그대로(경계에서 이어 섞이게), 둘레 칸은 둘레 바닥 + 얼룩
	var org := Vector2i(-w, -w)
	var tw: int = mv.grid.size.x + 2 * w
	var th: int = mv.grid.size.y + 2 * w
	var cimg := Image.create(tw, th, false, Image.FORMAT_RGBA8)
	var iimg := Image.create(tw, th, false, Image.FORMAT_RG8)
	var main_ab := mv._floor_ab(floor_id)
	var patch_ab := mv._floor_ab(patch_id) if patch_id != "" else main_ab
	for y in th:
		for x in tw:
			var c := Vector2i(x, y) + org
			var ab: Vector4i
			var hh := 0
			if mv.grid.in_bounds(c) and not mv._veil.has(c):
				if mv.grid.has_flag(c, "wall"):
					iimg.set_pixel(x, y, Color8(clampi(mv.grid.height(c), 0, 255), 0, 0))
					continue
				var fa := mv.chunk_b._floor_block(c, "a")
				var vs: PackedStringArray = mv.kit.variants(mv._floor_id(c))
				var fb := mv.chunk_b._floor_block(c, "b") if vs.has("a") and vs.has("b") else fa
				ab = Vector4i(fa.x, fa.y, fb.x, fb.y)
				hh = mv.grid.height(c)
			else:
				ab = patch_ab if _patch(Vector2(c) * 1.7 + Vector2(40, 40)) > 1.6 else main_ab
				hh = roundi(_edge_height(Vector2(c) + Vector2(0.5, 0.5)))
			cimg.set_pixel(x, y, Color8(ab.x, ab.y, ab.z, ab.w))
			iimg.set_pixel(x, y, Color8(clampi(hh, 0, 255), 1, 0))
	var mat: ShaderMaterial = (mv._mats["floors"] as ShaderMaterial).duplicate()
	mat.set_shader_parameter("cells", ImageTexture.create_from_image(cimg))
	mat.set_shader_parameter("info", ImageTexture.create_from_image(iimg))
	mat.set_shader_parameter("map_size", Vector2i(tw, th))
	mat.set_shader_parameter("cell_origin", org)
	mat.set_shader_parameter("blend_dh", 1.0)
	mat.set_shader_parameter("rock_on", false)
	mat.set_shader_parameter("dark_on", false)  # 둘레는 맵 칸 어둠 그림 밖
	mat.set_shader_parameter("dot_px", MapView3D.art_dots)
	_ink_floor(mat, floor_id, patch_id if patch_id != "" else floor_id, patch_ab)
	mv._surround_mat = mat
	var mb := MeshBuilder.new()
	var fsize := mv._sheet_size("floors")
	for y in range(-w, mv.grid.size.y + w):
		for x in range(-w, mv.grid.size.x + w):
			if mv.grid.in_bounds(Vector2i(x, y)) and not mv._veil.has(Vector2i(x, y)):
				continue
			if _gap.has(Vector2i(x, y)):
				continue
			if wr.size() == 4 and not Rect2i(int(wr[0]), int(wr[1]), int(wr[2]), int(wr[3])).grow(w).has_point(Vector2i(x, y)):
				continue  # 떼어 둔 층 구역 사이의 빈 곳(본 지역 둘레 너머 — 카메라가 닿지 않는다)
			var ps := []
			var cs := []
			for o: Vector2 in [Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1)]:
				var pt := Vector2(x, y) + o
				ps.append(Vector3(pt.x, _edge_height(pt), pt.y))
				var k := MapView3D._surround_fade(pt, mv._play, w) * mv._amb_k()
				cs.append(Color(k, k, k))
			mb.quad(ps, Rect2(0, 0, 1, 1), fsize, cs)
	var mi := MeshInstance3D.new()
	mi.mesh = mb.mesh()
	mi.material_override = mat
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mv.add_child(mi)
	_gap.cliffs(w, _edge_height)
	_plant_band(biome, biome_id, w, keep)


## 둘레 나무·바위: 가장자리 띠(경계에서 SURROUND_BAND칸)는 빽빽하게, 그 너머는 드문드문
func _plant_band(biome: Dictionary, biome_id: String, w: int, keep: Callable) -> void:
	# 막는 띠(경계에서 SURROUND_BAND칸) → 그 너머 드문 나무·바위
	var dens := float(biome.get("density", 1.0))
	var dk: RefCounted = DungeonKit.open(DECOR_KIT)
	for y in range(-w, mv.grid.size.y + w):
		for x in range(-w, mv.grid.size.x + w):
			var c := Vector2i(x, y)
			if mv.grid.in_bounds(c) and not mv._veil.has(c) or _gap.has(c):
				continue
			if not keep.call(c):
				continue  # 떼어 둔 층 구역 옆에는 심지 않는다(나무가 위층 방을 덮는다)
			var pt := Vector2(c) + Vector2(mv._rand(c, Vector2i(1, 1), 61), mv._rand(c, Vector2i(2, 2), 67)) * 0.8 + Vector2(0.1, 0.1)
			var d := MapView3D._out_dist(pt, mv._play)
			var south := pt.y > mv._play.end.y - 0.2 and absf(pt.x - mv._play.get_center().x) < mv._play.size.x * 0.5 + d
			var k := MapView3D._surround_fade(pt, mv._play, w) * mv._amb_k()
			var tint := Color(k, k, k)
			var r := mv._rand(c, Vector2i(3, 3), 71)
			var list := ""
			if d < SURROUND_BAND:
				list = "low" if south else "wall"
				if r > (0.6 if south else 0.78) * dens or (south and d < 1.1):
					list = ""  # 남쪽 첫 칸은 비운다(맨 아래 줄 캐릭터를 가리지 않게)
			elif r < 0.13 * dens:
				list = "low" if south and d < 7.0 else "far"
			if list != "":
				var row := MapView3D._pick_row(_here(biome, pt)[list], mv._rand(c, Vector2i(4, 4), 73))
				var id := String(row[0])
				var vs: PackedStringArray = mv.kit.variants(id)
				if row.size() > 2 and row[2] is Array:
					vs = PackedStringArray(row[2])
				if not vs.is_empty():
					var v := vs[int(mv._rand(c, Vector2i(5, 5), 79) * vs.size()) % vs.size()]
					var node: Node3D = Kit3D.make(mv.kit, id, v, {"flip": mv._rand(c, Vector2i(6, 6), 83) < 0.5, "seed": hash(c)})
					node.position = Vector3(pt.x, _edge_height(pt), pt.y)
					if id.begins_with("boulder") or id.begins_with("rock"):
						node.scale *= 0.65 + 0.6 * mv._rand(c, Vector2i(7, 3), 113)
					Kit3D.tint(node, tint)
					Kit3D.flatten(node, SURROUND_FLAT)
					mv.sorted.add_child(node)
					if not id.begins_with("rock") and not id.begins_with("rubble"):
						mv._tall_props.append(node)
			# 풀 덤불: 띠는 빽빽하게, 너머는 드문드문
			if dk.data.is_empty() or (biome_id == "rocky" and r > 0.5):
				continue
			var tufts := int(mv._rand(c, Vector2i(7, 7), 89) * (3.0 if d < SURROUND_BAND else 1.6))
			var vs2: PackedStringArray = dk.variants("tuft")
			for j in tufts:
				var q := Vector2(c) + Vector2(mv._rand(c, Vector2i(8, j), 97), mv._rand(c, Vector2i(9, j), 101))
				var tv2 := vs2[int(mv._rand(c, Vector2i(10, j), 103) * vs2.size()) % vs2.size()]
				mv.decor_b._decor(dk, "tuft", tv2, mv._rand(c, Vector2i(11, j), 107) < 0.5, Vector3(q.x, _edge_height(q), q.y), tint)


## 이음 땅 맵: 발밑 땅에 맞는 풍경(풀·흙이면 숲, 바위면 돌산) — 맵이 둘레를 정해 두었으면 그대로
func _here(biome: Dictionary, pt: Vector2) -> Dictionary:
	if _apron == null or mv.art().get("surround") is Dictionary:
		return biome
	return SURROUND_BIOMES["rocky" if _apron.key(pt) in ["rock_top", "moss", "cave"] else "forest"]


## 바깥 본 지역 칸인가(world_rect — 없으면 맵 전체). 떼어 둔 층·그 사이 빈 곳은 둘레 풍경을 고를 때 세지 않는다.
func _main(c: Vector2i) -> bool:
	var wr: Array = mv.map.get("world_rect", [])
	return wr.size() != 4 or Rect2i(int(wr[0]), int(wr[1]), int(wr[2]), int(wr[3])).has_point(c)


func _surround_biome() -> String:
	if mv._biome_memo == "":
		mv._biome_memo = _surround_biome_count()
	return mv._biome_memo


func _surround_biome_count() -> String:
	var open := 0
	var green := 0
	var street := 0
	var inner := 0
	for c: Vector2i in mv.grid.all_cells():
		if mv.grid.has_flag(c, "wall") or not _main(c):
			continue
		open += 1
		var f := mv._floor_id(c)
		if f.contains("grass") or f.contains("meadow") or f.contains("thicket"):
			green += 1
		elif f.begins_with("street_") or f == "floor_cobble":
			street += 1
		elif f.begins_with("floor_") and f != "floor_dirt" and f != "floor_sand" or f.begins_with("room_"):
			inner += 1
	if open == 0:
		return "rocky"
	var k := 1.0 / float(open)
	if green * k >= 0.4:
		return "forest"
	if String(mv.map.get("light", "bright")) == "dark":
		return "cave" if inner * k < 0.4 else "dungeon"
	if street * k >= 0.4:
		return "town"
	if inner * k >= 0.4:
		return "dungeon"
	return "rocky"


## 맵에서 가장 많이 쓴 바닥(이름에 keys 중 하나가 든 것), 없으면 fallback
func _most_common_floor(keys: Array, fallback: String) -> String:
	var count := {}
	for c: Vector2i in mv.grid.all_cells():
		if mv.grid.has_flag(c, "wall") or not _main(c):
			continue
		var f := mv._floor_id(c)
		for k: String in keys:
			if f.contains(k):
				count[f] = int(count.get(f, 0)) + 1
	var best := fallback
	var n := 0
	for f: String in count:
		if int(count[f]) > n:
			n = int(count[f])
			best = f
	return best


func _build_canopy() -> void:
	var trees: Array[Node3D] = []
	for n: Node3D in mv._prop_cells:
		if String(n.get_meta("kit_id", "")).begins_with("tree"):
			trees.append(n)
	for n: Node3D in mv._tall_props:
		if is_instance_valid(n) and String(n.get_meta("kit_id", "")).begins_with("tree") and not trees.has(n):
			trees.append(n)
	if trees.is_empty():
		return
	var w := SURROUND_W
	var org := Vector2(-w, -w)
	var cells := Vector2i(mv.grid.size.x + 2 * w, mv.grid.size.y + 2 * w)
	var img := Image.create(cells.x * CANOPY_RES, cells.y * CANOPY_RES, false, Image.FORMAT_RG8)  # R = 그늘, G = 나무가 선 땅 높이 × 8(높은 벽·지붕에는 안 지게)
	var near := Image.create(cells.x, cells.y, false, Image.FORMAT_L8)  # 둘레 1칸 안에 그늘이 있는 칸(ruin_terrain 셰이더가 나머지는 건너뛴다)
	var acc := PackedFloat32Array()
	acc.resize(img.get_width() * img.get_height())
	var hs := PackedByteArray()
	hs.resize(acc.size())
	for n in trees:
		var sp: Variant = n.get_meta("sprite") if n.has_meta("sprite") else null
		var wpx := 160.0
		if sp is Sprite3D and (sp as Sprite3D).texture != null:
			wpx = (sp as Sprite3D).texture.get_size().x
		var r := clampf(wpx / V.T * 0.5 * n.scale.x, 0.8, 2.4)
		var cen := Vector2(n.position.x, n.position.z) + CANOPY_SHIFT
		var lo := ((cen - Vector2(r, r) - org) * CANOPY_RES).floor()
		var hi := ((cen + Vector2(r, r) - org) * CANOPY_RES).ceil()
		var n0 := Vector2i((lo / CANOPY_RES).floor()) - Vector2i.ONE
		near.fill_rect(Rect2i(n0, Vector2i((hi / CANOPY_RES).ceil()) + Vector2i.ONE - n0), Color.WHITE)
		for py in range(maxi(0, int(lo.y)), mini(img.get_height(), int(hi.y))):
			for px in range(maxi(0, int(lo.x)), mini(img.get_width(), int(hi.x))):
				var pt := org + (Vector2(px, py) + Vector2(0.5, 0.5)) / CANOPY_RES
				var d := pt.distance_to(cen) / r
				if d < 1.0:
					var i := py * img.get_width() + px
					acc[i] = maxf(acc[i], 1.0 - smoothstep(0.45, 1.0, d))
					hs[i] = clampi(roundi(n.position.y * 8.0), 0, 255)
	for py in img.get_height():
		for px in img.get_width():
			var v := acc[py * img.get_width() + px]
			if v > 0.0:
				img.set_pixel(px, py, Color(v, hs[py * img.get_width() + px] / 255.0, 0))
	var tex := ImageTexture.create_from_image(img)
	var near_tex := ImageTexture.create_from_image(near)
	var mats: Array = [mv._mats.get("floors"), mv._surround_mat, mv._mats.get("floors_overlay")]
	for k: String in mv._mats:
		if k.begins_with("rt_"):
			mats.append(mv._mats[k])  # 유적 지형 윗면(2026-12-24 — 그 전에는 나무 밑에 그늘이 없었다)
	for m: Variant in mats:
		if m is ShaderMaterial:
			(m as ShaderMaterial).set_shader_parameter("canopy_on", true)
			(m as ShaderMaterial).set_shader_parameter("canopy", tex)
			(m as ShaderMaterial).set_shader_parameter("canopy_near", near_tex)
			(m as ShaderMaterial).set_shader_parameter("canopy_origin", org)
			(m as ShaderMaterial).set_shader_parameter("canopy_size", Vector2(cells))


## 벽 갓돌(2026-12-14 다시 그림 — 사용자: 벽 윗면이 바닥에 붙어 보임): 칸마다 두께 CAP_T 판석 한 장이 벽면 밖으로 CAP_OV 내밀고,
## 윗면은 assets/pixel_decor/wall_cap.png(tools/make_wall_cap.py — 바닥보다 밝은 큰 판석, 북서 테 밝게·남동 테 어둡게),
## 앞(남쪽)이 보이면 앞 턱 띠(빛 받은 모서리 → 그늘)와 그 밑 벽면에 내민 그림자 띠. 이웃 벽이 같거나 높으면 그쪽으로는 내밀지 않는다.
func _ruin_cap(mb: MeshBuilder, c: Vector2i, top: float, k: float) -> void:
	var size := WallStyles.SHEET  # [돌 4×2칸 | 이끼 4×2칸] + 앞 턱 띠 + 어둠(솟은 벽 윗면)
	var moss := _patch(Vector2(c) * 0.9 + Vector2(31, 17)) > 1.85 or mv._rand(c, Vector2i(3, 3), 433) < CAP_MOSS
	var u0 := 4.0 * V.T if moss else 0.0
	var h := top + CAP_T
	var ov := {}
	for d: Vector2i in [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]:
		var n := c + d
		var open: bool = not mv.grid.in_bounds(n) or not mv.grid.has_flag(n, "wall") or _vis_top(n) < top - 0.01
		ov[d] = CAP_OV if open and not mv._veil.has(n) else 0.0
	if cell_style(c) == "tall":
		WallStyles.draw_tall_top(mb, c, top, k)
		return
	var xa := float(c.x) - float(ov[Vector2i.LEFT])
	var xb := float(c.x) + 1.0 + float(ov[Vector2i.RIGHT])
	var za := float(c.y) - float(ov[Vector2i.UP])
	var zb := float(c.y) + 1.0 + float(ov[Vector2i.DOWN])
	var tc := Color(CAP_SHADE[0] * k, CAP_SHADE[0] * k, CAP_SHADE[0] * k)  # 해를 받는 윗면(따뜻한 색은 그림·해질녘 보정이 준다)
	for xs: Vector2 in _cut(xa, xb):
		for zs: Vector2 in _cut(za, zb):
			var src := Rect2(u0 + fposmod(xs.x, 4.0) * V.T, fposmod(zs.x, 2.0) * V.T, (xs.y - xs.x) * V.T, (zs.y - zs.x) * V.T)
			mb.quad([Vector3(xs.x, h, zs.x), Vector3(xs.y, h, zs.x), Vector3(xs.y, h, zs.y), Vector3(xs.x, h, zs.y)], src, size, [tc, tc, tc, tc])
	if float(ov[Vector2i.DOWN]) <= 0.0:
		return
	# 앞 턱(남쪽을 보는 갓돌 두께) — 띠 그림이 맨 위 빛 모서리·아래 그늘을 품고 있다
	var lc := Color(CAP_SHADE[1] * k, CAP_SHADE[1] * k, CAP_SHADE[1] * k)
	for xs: Vector2 in _cut(xa, xb):
		var src := Rect2(u0 + fposmod(xs.x, 4.0) * V.T, 2.0 * V.T, (xs.y - xs.x) * V.T, CAP_LIP_PX)
		mb.quad([Vector3(xs.x, h, zb), Vector3(xs.y, h, zb), Vector3(xs.y, top, zb), Vector3(xs.x, top, zb)], src, size, [lc, lc, lc, lc])
	# 내민 그림자: 갓돌 밑 벽면에 진한 띠(벽면이 보일 때만 — 남쪽이 더 낮을 때)
	var south := c + Vector2i.DOWN
	var below := _vis_top(south) if mv.grid.in_bounds(south) else top
	var sh := minf(CAP_SHADOW, top - below)
	if sh > 0.02:
		var zf := float(c.y) + 1.0 + V.LIFT * 0.3
		var dc := Color(CAP_SHADE[2] * k, CAP_SHADE[2] * k, CAP_SHADE[2] * k * 1.15)  # 푸른 보라 쪽 그늘
		var ssrc := Rect2(0.0, 2.0 * V.T + CAP_LIP_PX - 2.0, 2.0, 2.0)  # 앞 턱 띠 맨 아래 줄눈 색 한 점
		mb.quad([Vector3(float(c.x), top, zf), Vector3(float(c.x) + 1.0, top, zf), Vector3(float(c.x) + 1.0, top - sh, zf), Vector3(float(c.x), top - sh, zf)], ssrc, size, [dc, dc, dc, dc])


## [a, b] 구간을 정수 경계로 자른 조각들(그림 반복 좌표가 조각 안에서 끊기지 않게)
static func _cut(a: float, b: float) -> Array[Vector2]:
	var out: Array[Vector2] = []
	var x := a
	while x < b - 0.0001:
		var nx := minf(floorf(x + 0.0001) + 1.0, b)
		out.append(Vector2(x, nx))
		x = nx
	return out


## 벽 세우는 방식(wall_styles.gd): 맵 art.wall_style > --wall_style > "mix"
func wall_style() -> String:
	return str(mv.art().get("wall_style", MapView3D.wall_style))


## 폐허 벽 높이(그림만 — 규칙은 벽 칸 그대로). 방 남쪽 낮은 벽·벽 아닌 칸은 원래 높이.
func _vis_top(c: Vector2i) -> float:
	if mv.bld_b != null and mv.bld_b.owns(c):
		return mv.bld_b.wall_top(c)
	if mv.ruin_t != null and mv.ruin_t.is_rock(c):
		return mv.ruin_t.rock_h(c)  # 바위 덩이 벽(art.ruin_walls rock)
	if not mv._ruin or not mv.grid.in_bounds(c) or not mv.grid.has_flag(c, "wall") or V.is_low_wall(mv.grid, c):
		return V.cell_top(mv.grid, c)
	var base := V.wall_base(mv.grid, c)
	return WallStyles.vis_height(cell_style(c), base, base + V.WALL_H * MapView3D.RUIN_H)


## 동서 벽 사이 틈의 문 칸이면 양옆 벽 높이(갓돌이 문 위를 건너는 높이), 아니면 -1(폐허 돌벽 맵만).
func door_gap_top(c: Vector2i) -> float:
	if not mv._ruin or not mv.grid.object_at(c).has("door"):
		return -1.0
	var w := c + Vector2i.LEFT
	var e := c + Vector2i.RIGHT
	if not (mv.grid.in_bounds(w) and mv.grid.in_bounds(e) and mv.grid.has_flag(w, "wall") and mv.grid.has_flag(e, "wall")):
		return -1.0
	return minf(_vis_top(w), _vis_top(e))


## 벽 틈 문 그림 맞춤(Kit3D.make opts, 2026-12-14 사용자: 문과 벽이 겹치고 맞물리지 않음): 문 위 끝 = 양옆 벽 높이.
## 그림 위에 돌 덩이가 길게 붙은 문(아치 문간 — 발 위 높이가 벽의 1.25배 넘음)은 벽 높이에서 잘라 내고, 아니면 줄여 맞춘다. 위는 갓돌이 건넌다(map_chunks).
func door_fit(c: Vector2i, obj: Dictionary, floor_h: float) -> Dictionary:
	var top := door_gap_top(c)
	if top < 0.0:
		return {}
	var ref := MapView3D._obj_art(obj)
	if mv.bld_b != null and mv.bld_b.owns(c + Vector2i.LEFT):  # 집 문: 문틈 폭(벽 반 두께만큼 넓다)에 맞춘다
		var fr: Array = mv.kit.info(ref.get_slice(".", 0))["variants"].get(ref.get_slice(".", 1), {}).get("frames", [])
		return {} if fr.is_empty() else {"scale": 1.45 * mv.kit.px / float(fr[0][2])}
	var o: Vector2 = mv.kit.origin(ref.get_slice(".", 0), mv.kit._variant_name(ref.get_slice(".", 0), ref.get_slice(".", 1)))
	var want := (top - floor_h) * V.STEP_PX  # 그림 px(세로 1px = 1/40유닛 — 세운 판 UPRIGHT)
	if o.y <= 0.0 or want <= 0.0:
		return {}
	if o.y > want * 1.25:
		return {"clip_up": want}
	return {"scale": want / o.y}


## 칸 c에 쓸 벽 모양. mix(기본 — 2026-12-14 사용자: 0번 갓돌과 4번 솟은 벽 섞기): 북쪽 끝까지 벽만 있는 바깥 벽은 tall(윗면 없이 화면 위로),
## 뒤에 걸어 다닐 곳이 있는 안쪽 벽은 a(갓돌 — 너머가 보이게).
func cell_style(c: Vector2i) -> String:
	var s := wall_style()
	if s != "mix":
		return s
	return "tall" if _is_outer(c) else "a"


func _is_outer(c: Vector2i) -> bool:
	if not _outer_ready:
		_outer_ready = true
		for x in mv.grid.size.x:
			var y := 0
			while y < mv.grid.size.y and (mv.grid.has_flag(Vector2i(x, y), "wall") or mv._veil.has(Vector2i(x, y))):
				# 벽면이 보이는 맨 앞 칸만 솟게(남쪽이 바닥) — 옆 가장자리 벽 줄까지 솟으면 윗면이 검은 띠로 보인다
				var s := Vector2i(x, y + 1)
				if mv.grid.in_bounds(s) and not mv.grid.has_flag(s, "wall"):
					_outer[Vector2i(x, y)] = true
				y += 1
	return _outer.has(c)


## 폐허 벽 장식: 남쪽이 열린 벽면에 덩굴·이끼·뿌리, 밑동에 잔해·풀 덤불
## mul: 밀도 배율, wild: 밑동 풀(폐허는 켬, 실내·동굴은 끔)
func _build_ruin_decor(mul: float = 1.0, wild: bool = true) -> void:
	var dk: RefCounted = DungeonKit.open(DECOR_KIT) if wild else RefCounted.new()
	var clean: Array[Rect2i] = []  # 맵 art.clean_walls [[x0, y0, x1, y1]...] — 성한 벽이라 잔해·덩굴을 붙이지 않는 칸
	for r: Array in mv.art().get("clean_walls", []):
		clean.append(Rect2i(int(r[0]), int(r[1]), int(r[2]) - int(r[0]) + 1, int(r[3]) - int(r[1]) + 1))
	var sky: Array = (mv.art().get("sky", []) as Array).map(func(q: Dictionary) -> Vector2i: return Vector2i(int(q["rect"][0]) - 3, int(q["rect"][0]) + int(q["rect"][2]) + 3)) if mv.art().get("sky") is Array else []
	for c: Vector2i in mv.grid.all_cells():
		if sky.any(func(q: Vector2i) -> bool: return c.x >= q.x and c.x < q.y):  # 하늘에 뜬 층 둘레에는 풀·뿌리가 떠 있을 곳이 없다
			continue
		if not mv.grid.has_flag(c, "wall") or mv._veil.has(c) or (mv.bld_b != null and mv.bld_b.owns(c)) or clean.any(func(r: Rect2i) -> bool: return r.has_point(c)) or Cave.at(mv, c + Vector2i.DOWN) or mv._floor_id(c) == "cave_roof" \
				or mv.ruin_t != null and mv.ruin_t._under.has(c):  # 성벽(ramparts.gd)은 제 꾸밈이 있다
			continue
		var south := c + Vector2i.DOWN
		var open_south: bool = mv.grid.in_bounds(south) and not mv.grid.has_flag(south, "wall")
		var low: bool = V.is_low_wall(mv.grid, c)
		var top := _vis_top(c)
		var base := V.wall_base(mv.grid, c)
		var tint := mv._tint(south if open_south else c)
		var stuff := func(q: Vector2i) -> bool: return mv._props_at.has(q) or not (mv.grid.object_at(q) as Dictionary).is_empty()  # 놓인 소품·물체
		var busy: bool = stuff.call(c) or stuff.call(south)
		var hung := false
		if open_south and not low and not busy:
			if mv._rand(c, Vector2i(1, 0), 223) < float(RUIN_DECOR["face"]) * mul and top - base > 1.6:
				var id := MapView3D._pick_weighted(RUIN_FACE_ART, mv._rand(c, Vector2i(2, 0), 227))
				var fit := face_fit(mv.kit, id, top - base)
				if not fit.is_empty() and posmod(c.x, 5) != 2:  # 버팀 기둥(wall_relief) 자리는 비운다
					var v := fit[int(mv._rand(c, Vector2i(3, 0), 229) * fit.size()) % fit.size()]
					hung = true
					var at := mv._prop_pos(c, (mv._rand(c, Vector2i(4, 0), 233) - 0.5) * 30.0, 0.0)
					at.y = face_y(mv.kit, id, v, base, top)
					var n := mv.decor_b._add_prop(id, v, at, c, {"flip": mv._rand(c, Vector2i(5, 0), 239) < 0.5})
					Kit3D.tint(n, tint.darkened(0.45))  # 그늘진 벽면에 맞춘다
			var side_busy: bool = stuff.call(south + Vector2i.LEFT) or stuff.call(south + Vector2i.RIGHT) or mv._props_at.has(c + Vector2i.LEFT)  # 잔해는 한 칸 반 폭이라 옆 칸까지 본다
			if not hung and not side_busy and posmod(c.x, 5) in [0, 4] and mv._rand(c, Vector2i(6, 0), 241) < float(RUIN_DECOR["rubble"]) * mul:
				var rv: PackedStringArray = mv.kit.variants("rubble")
				var pt := Vector2(c.x + 0.2 + mv._rand(c, Vector2i(7, 0), 251) * 0.6, c.y + 1.12)
				var rn := mv.decor_b._add_prop("rubble", rv[int(mv._rand(c, Vector2i(8, 0), 257) * rv.size()) % rv.size()], Vector3(pt.x, float(mv.grid.height(south)), pt.y), c, {"flip": mv._rand(c, Vector2i(9, 0), 263) < 0.5})
				Kit3D.tint(rn, tint)
		if not wild or dk.data.is_empty():
			continue
		var tv: PackedStringArray = dk.variants("tuft")
		if open_south and mv._rand(c, Vector2i(10, 0), 269) < float(RUIN_DECOR["foot_tuft"]):
			for j in 1 + int(mv._rand(c, Vector2i(11, 0), 271) * 2.5):
				var q := Vector2(c.x + mv._rand(c, Vector2i(12, j), 277), c.y + 1.06 + mv._rand(c, Vector2i(13, j), 281) * 0.12)
				var tvj := tv[int(mv._rand(c, Vector2i(14, j), 283) * tv.size()) % tv.size()]
				mv.decor_b._decor(dk, "tuft", tvj, mv._rand(c, Vector2i(15, j), 293) < 0.5, Vector3(q.x, float(mv.grid.height(south)), q.y), tint)


## 벽면 그림 가운데 이 벽 높이 안에 들어가는 변형들 — 키 큰 덩굴이 담 위로 삐져나와 떠 있는 덤불처럼 보였다(2026-12-29)
static func face_fit(kit: RefCounted, id: String, h: float) -> PackedStringArray:
	var out := PackedStringArray()
	for v: String in kit.variants(id):
		if v in ["hang_short", "hang_mid"]:
			continue  # 낮은 담에서는 잎 뭉치만 떠서 작은 나무처럼 보인다 — 짧은 덩굴은 담쟁이(ruin_mesh _ivy)가 맡는다
		if float(kit._frames(id, v)[0][3]) / V.STEP_PX <= h - 0.15:
			out.append(v)
	return out


## 벽면 그림의 발 높이: 위에서 늘어지는 그림(발이 그림보다 아래)은 벽 위 갓돌 밑에, 땅에서 오르는 그림은 땅에 맞춘다
static func face_y(kit: RefCounted, id: String, v: String, base: float, top: float) -> float:
	var f: Array = kit._frames(id, v)[0]
	return top - 0.12 - float(f[5]) / V.STEP_PX if float(f[5]) > float(f[3]) + 1.0 else base


## 맵 밖 점의 바닥 높이: 가장 가까운 놀이 영역 점(자연 지형은 그려진 바닥, 벽 칸은 벽이 서는 바닥)
func _edge_height(pt: Vector2) -> float:
	if _apron != null:
		return _apron.height(pt)
	var q := Vector2(clampf(pt.x, mv._play.position.x + 0.02, mv._play.end.x - 0.02), clampf(pt.y, mv._play.position.y + 0.02, mv._play.end.y - 0.02))
	if mv.natural != null:
		return mv.ground_at(q)
	var c := Vector2i(floori(q.x), floori(q.y))
	if _gap != null:
		c = _gap.solid(c)
	return V.wall_base(mv.grid, c) if mv.grid.has_flag(c, "wall") else float(mv.grid.height(c))


## 흩뿌림 밀도 얼룩(칸 평면 점 → 0.15~2.0): 3칸 격자 값 잡음
func _patch(p: Vector2) -> float:
	var q := p / 3.0
	var i := Vector2i(floori(q.x), floori(q.y))
	var f := q - Vector2(i)
	f = f * f * (Vector2(3, 3) - 2.0 * f)
	var a := mv._rand(i, Vector2i(7, 7), 101)
	var b := mv._rand(i + Vector2i(1, 0), Vector2i(7, 7), 101)
	var c := mv._rand(i + Vector2i(0, 1), Vector2i(7, 7), 101)
	var d := mv._rand(i + Vector2i(1, 1), Vector2i(7, 7), 101)
	var n := lerpf(lerpf(a, b, f.x), lerpf(c, d, f.x), f.y)
	return lerpf(0.15, 2.0, smoothstep(0.25, 0.75, n))


## 먹선 맵: 둘레 바닥도 맵 안과 같은 재질로(floor.gdshader ink_on)
func _ink_floor(mat: ShaderMaterial, floor_id: String, patch_id: String, patch_ab: Vector4i) -> void:
	if mv.ruin_t == null or TerrainRuin.tex_dir == "":
		return
	var a: String = TerrainRuin.tex_dir + String(TerrainRuin.FLOOR_KEYS.get(floor_id, "grass")) + ".png"
	var b: String = TerrainRuin.tex_dir + String(TerrainRuin.FLOOR_KEYS.get(patch_id, "dirt")) + ".png"
	if not ResourceLoader.exists(a) or not ResourceLoader.exists(b):
		return
	mat.set_shader_parameter("ink_a", load(a))
	mat.set_shader_parameter("ink_b", load(b))
	mat.set_shader_parameter("ink_patch", patch_ab)
	mat.set_shader_parameter("ink_on", true)

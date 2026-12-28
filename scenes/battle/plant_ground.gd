extends RefCounted
## 나무·덤불을 땅에 앉히기(2026-12-24 — 사용자: 나무가 잔디와 어우러지지 않음). map_decor가 소품·둘레를 다 놓은 뒤 한 번 부른다.
## ① 밑동 풀: 풀밭에 선 나무 발치 앞에 낮은 풀 포기 — 뿌리가 풀 위에 칼로 자른 듯 끝나지 않게.
## ② 식물 자리 그림(mask): 외곽선 셰이더가 '앞선 도트가 식물 판인가'를 안다 → 둘레 선을 옅게(plant_k).
##    서 있는 판은 z가 일정하니 판 폭 × 한 줄을 칠해 두고, 깊이로 되짚은 세계 자리(x, z)로 읽는다.
## 땅의 수관 그늘은 map_surround._build_canopy(유적 지형 재질에도 넣는다).

const Kit3D := preload("res://scenes/kit/kit3d.gd")
const RES := 8  # 칸당 화소
const PAD := 14  # 맵 둘레(칸)
const PLANTS := ["tree_", "bush", "street_tree", "hedge", "thicket", "vine"]
const FOOT := [Vector2(-0.24, 0.07), Vector2(0.2, 0.09), Vector2(-0.02, 0.15)]


static func is_plant(id: String) -> bool:
	for p: String in PLANTS:
		if id.begins_with(p):
			return true
	return false


## 화면에 선 식물 판들(묶어 그리기 전에 부른다)
static func plants(mv: Node3D) -> Array[Node3D]:
	var out: Array[Node3D] = []
	for n: Node in mv.sorted.get_children():
		if n is Node3D and n.has_meta("kit_id") and (n.get_meta("sprite") if n.has_meta("sprite") else null) is Sprite3D and is_plant(String(n.get_meta("kit_id"))):
			out.append(n)
	return out


static func build(mv: Node3D, meadow: RefCounted) -> void:
	var list := plants(mv)
	if list.is_empty():
		return
	mv.plant_mask = mask(list, mv.grid.size)
	if not mv.lighting.is_empty():
		mv.lighting["plants"] = mv.plant_mask
	_roots(mv, list)
	if meadow == null or meadow.dk.data.is_empty() or not meadow.ink:
		return
	for n in list:
		if String(n.get_meta("kit_id")).begins_with("tree_"):
			_foot(mv, meadow, n)


static func mask(list: Array[Node3D], size: Vector2i) -> Dictionary:
	var cells := size + Vector2i(PAD, PAD) * 2
	var img := Image.create(cells.x * RES, cells.y * RES, false, Image.FORMAT_R8)
	for n in list:
		var sp: Sprite3D = n.get_meta("sprite")
		var at := n.position + n.basis * sp.position
		var hw := sp.pixel_size * sp.get_item_rect().size.x * 0.5 * n.scale.x
		var x0 := floori((at.x - hw + PAD) * RES)
		img.fill_rect(Rect2i(x0, floori((at.z + PAD) * RES), ceili(hw * 2.0 * RES) + 1, 1), Color(1, 0, 0))
	return {"tex": ImageTexture.create_from_image(img), "origin": Vector2(-PAD, -PAD), "size": Vector2(cells)}


## 발치 풀: 땅이 풀일 때만(풀 종류를 따라 색을 고른다). 맵 밖은 둘레 바닥이 풀 맵일 때.
static func _foot(mv: Node3D, meadow: RefCounted, n: Node3D) -> void:
	var c := Vector2i(floori(n.position.x), floori(n.position.z))
	var inside: bool = mv.grid.in_bounds(c)
	var key: String = mv.ruin_t.top_key(c) if inside else ("grass" if mv.surround_b._surround_biome() == "forest" else "")
	if not key in ["grass", "grass_dry", "moss"]:
		return
	var col := "d" if key == "grass_dry" or meadow.wheat else "g" if key == "grass" else "s"
	var sp: Sprite3D = n.get_meta("sprite")
	var tint: Color = sp.modulate
	for i in FOOT.size():
		var r: float = mv._rand(c, Vector2i(i, 61), 211)
		var o: Vector2 = FOOT[i] + Vector2(r - 0.5, 0.0) * 0.12
		var v: String = ("edge_%s%d" % [col, int(r * 3.0) % 3]) if i < 2 else String({"d": "low_dry", "g": "low_a", "s": "low_b"}[col])
		mv.decor_b._decor(meadow.dk, "clump", v, r < 0.5, n.position + Vector3(o.x, 0.0, o.y), tint, true, false)


## ③ 입체 뿌리(2026-12-29): 줄기 그림 발치에 뿌리·흙·자갈 그물을 세운다(earth_mesh.tree_foot). 줄기 색은 그림 밑동에서 읽는다.
const SOIL := {"grass": "#4c4024", "grass_dry": "#6a5430", "moss": "#3f3d22", "snow": "#a8b0ba"}
static var _bark := {}


static func _roots(mv: Node3D, list: Array[Node3D]) -> void:
	if not Kit3D.Solid.on:
		return
	var out: Array = []
	var area := Rect2i(Vector2i(-4, -4), mv.grid.size + Vector2i(8, 8))
	for n in list:
		var id := String(n.get_meta("kit_id"))
		var c := Vector2i(floori(n.position.x), floori(n.position.z))
		if not id.begins_with("tree_") or not area.has_point(c):
			continue
		var key: String = mv.ruin_t.top_key(c) if mv.grid.in_bounds(c) and mv.ruin_t != null else "grass"
		var f: Node3D = Kit3D.Solid.make("tree_foot", _bark_of(n), {"seed": hash(c), "soil": SOIL.get(key, "#5a4630"), "k": snappedf(clampf(n.scale.x * (1.5 if id == "tree_giant" else 1.0), 0.6, 1.8), 0.2)})
		f.position = n.position
		mv.sorted.add_child(f)
		out.append(f)
	Kit3D.Solid.merge(out, mv.sorted)
	for f: Node3D in out:
		f.queue_free()


static func _bark_of(n: Node3D) -> String:
	var key := String(n.get_meta("kit_id")) + "." + String(n.get_meta("kit_variant", ""))
	if not _bark.has(key):
		var sp: Sprite3D = n.get_meta("sprite")
		var r := Rect2i(sp.region_rect) if sp.region_enabled else Rect2i(Vector2i.ZERO, Vector2i(sp.texture.get_size()))
		var im := sp.texture.get_image().get_region(Rect2i(r.position.x, r.position.y + r.size.y * 8 / 10, r.size.x, maxi(1, r.size.y / 8)))
		if im.is_compressed():
			im.decompress()
		var sum := Vector3.ZERO
		var k := 0.0
		for y in range(0, im.get_height(), 2):
			for x in range(0, im.get_width(), 2):
				var q := im.get_pixel(x, y)
				if q.a > 0.6 and q.r > q.g * 1.05:  # 이끼·풀 도트는 뺀다
					sum += Vector3(q.r, q.g, q.b)
					k += 1.0
		var c := Color(0.24, 0.16, 0.11) if k < 4.0 else Color(sum.x / k, sum.y / k, sum.z / k).srgb_to_linear() * 1.1
		_bark[key] = c.to_html(false)
	return _bark[key]

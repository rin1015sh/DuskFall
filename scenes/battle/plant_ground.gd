extends RefCounted
## 나무·덤불을 땅에 앉히기(2026-12-24 — 사용자: 나무가 잔디와 어우러지지 않음). map_decor가 소품·둘레를 다 놓은 뒤 한 번 부른다.
## ① 밑동 풀: 풀밭에 선 나무 발치 앞에 낮은 풀 포기 — 뿌리가 풀 위에 칼로 자른 듯 끝나지 않게.
## ② 식물 자리 그림(mask): 외곽선 셰이더가 '앞선 도트가 식물 판인가'를 안다 → 둘레 선을 옅게(plant_k).
##    서 있는 판은 z가 일정하니 판 폭 × 한 줄을 칠해 두고, 깊이로 되짚은 세계 자리(x, z)로 읽는다.
## 땅의 수관 그늘은 map_surround._build_canopy(유적 지형 재질에도 넣는다).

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
		if n is Node3D and n.has_meta("kit_id") and n.get_meta("sprite", null) is Sprite3D and is_plant(String(n.get_meta("kit_id"))):
			out.append(n)
	return out


static func build(mv: Node3D, meadow: RefCounted) -> void:
	var list := plants(mv)
	if list.is_empty():
		return
	mv.plant_mask = mask(list, mv.grid.size)
	if not mv.lighting.is_empty():
		mv.lighting["plants"] = mv.plant_mask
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

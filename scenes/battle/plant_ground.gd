extends RefCounted
## 나무·덤불을 땅에 앉히기(2026-12-24 — 사용자: 나무가 잔디와 어우러지지 않음). map_decor가 소품·둘레를 다 놓은 뒤 한 번 부른다.
## ① 밑동 풀: 풀밭에 선 나무 발치 앞에 낮은 풀 포기 — 뿌리가 풀 위에 칼로 자른 듯 끝나지 않게.
## ② 식물 자리 그림(mask): 외곽선 셰이더가 '앞선 도트가 식물 판인가'를 안다 → 둘레 선을 옅게(plant_k).
##    서 있는 판은 z가 일정하니 판 폭 × 한 줄을 칠해 두고, 깊이로 되짚은 세계 자리(x, z)로 읽는다.
## 땅의 수관 그늘은 map_surround._build_canopy(유적 지형 재질에도 넣는다).

const PropOrder := preload("res://scenes/battle/prop_order.gd")
const Kit3D := preload("res://scenes/kit/kit3d.gd")
const RES := 8  # 칸당 화소
const PAD := 14  # 맵 둘레(칸)
const PLANTS := ["tree_", "bush", "street_tree", "hedge", "thicket", "vine"]
const FOOT := [Vector2(-0.24, 0.07), Vector2(0.2, 0.09), Vector2(-0.02, 0.15)]


## 같은 나무가 되풀이되지 않게(2027-01-02): 화면 반(NEAR) 안에 가장 덜 선 그림 × 좌우를 고른다(크기·막힘은 같은 종류라 그대로).
## 바로 곁(4×2칸)에는 되도록 다른 그림을, 어쩔 수 없이 같으면 같은 쪽을 보게 — 좌우를 뒤집어 나란히 서면 나비처럼 맞붙은 대칭이 된다.
const NEAR := 10
const MIRROR := ["tree_broadleaf", "tree_russet", "tree_pine", "tree_giant", "street_tree"]
const SWAP := {"tree_broadleaf": [["a", "b", "c", "d"], ["autumn", "autumn_b", "autumn_c"], ["bare", "bare_b", "bare_c"], ["young", "young_b"]], "tree_russet": [["a", "b", "c"]],
	"tree_pine": [["a", "b", "c", "d"], ["snowy", "snowy_b", "snowy_c"]], "tree_giant": [["a", "b"]]}  # kit.json에 없는 이름은 덤 변형(dungeon_kit.add_more)
static func unlike(p: Dictionary, cell: Vector2i, seen: Array, strewn := false, kit: RefCounted = null) -> Dictionary:
	var id := String(p["id"])
	if not id in MIRROR:
		return p
	var near := seen.filter(func(q: Array) -> bool: return q[1] == id and maxi(absi(q[0].x - cell.x), absi(q[0].y - cell.y)) <= NEAR)
	var v := String(p.get("v", ""))
	var pool: Array = [v]
	for g: Array in SWAP.get(id, []):
		if v in g:
			pool = g.filter(func(w: String) -> bool: return w == v or kit == null or w in kit.variants(id))
	var own := hash(cell) % 2 == 0
	var fixed: bool = not strewn and p.has("flip")  # 손으로 놓은 나무는 데이터대로(흩뿌린 나무의 좌우는 마구잡이라 여기서 다시 고른다)
	var best := [v, own, INF]
	for w: String in pool:
		for f: bool in ([bool(p["flip"])] if fixed else [own, not own]):
			var cost := 0.0 if w == v else 0.1
			for q: Array in near:
				if q[2] == w:
					var close := absi(q[0].x - cell.x) <= 4 and absi(q[0].y - cell.y) <= 2
					cost += (1.0 if q[3] == f else 0.3) + ((20.0 if q[3] == f else 60.0) if close else 0.0)
			if cost < float(best[2]):
				best = [w, f, cost]
	seen.append([cell, id, best[0], best[1]])
	return p.merged({"v": best[0], "flip": best[1]}, true)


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


## 작은 것(몸통이 가로나 세로로 8도트가 안 되는 자갈·버섯·잔해 — 2027-01-02, 시각 리워크 P4): 1도트 검은 테가 물건보다 굵어 보여 식물처럼 옅은 선으로
const SMALL := 16.0  # 키트 도트(1칸 = 64) = 그림 8도트
static func small(mv: Node3D) -> Array[Node3D]:
	var out: Array[Node3D] = []
	for n: Node in mv.sorted.get_children():
		if n is Node3D and n.has_meta("kit_id") and (n.get_meta("sprite") if n.has_meta("sprite") else null) is Sprite3D and not is_plant(String(n.get_meta("kit_id"))):
			var b := PropOrder.body(mv.kit, String(n.get_meta("kit_id")), String(n.get_meta("kit_variant", ""))).size * (n as Node3D).scale.x
			if b.x > 0.0 and minf(b.x, b.y) < SMALL:
				out.append(n)
	return out


static func build(mv: Node3D, meadow: RefCounted) -> void:
	var list := plants(mv)
	var soft := list + small(mv)
	if soft.is_empty():
		return
	mv.plant_mask = mask(soft, mv.grid.size)
	if not mv.lighting.is_empty():
		mv.lighting["plants"] = mv.plant_mask
	_roots(mv, list)
	if list.is_empty() or meadow == null or meadow.dk.data.is_empty() or not meadow.ink:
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
## 키트 그림은 화면에서 한 번 더 밝아진다(kit_tone) — 그물 뿌리도 그만큼 올려야 줄기와 같은 색이다(2027-01-02: 1.1이라 뿌리만 새까만 거미처럼 보였다)
const BARK_GAIN := 2.5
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
		var c := Color(0.24, 0.16, 0.11) if k < 4.0 else Color(sum.x / k, sum.y / k, sum.z / k).srgb_to_linear() * BARK_GAIN
		c = c.lerp(Color(c.get_luminance(), c.get_luminance(), c.get_luminance()), 0.25)
		if c.get_luminance() > 0.45:  # 흰 줄기(자작나무): 뿌리까지 밝히면 줄기보다 튀는 흰 거미로 보인다(2027-01-02)
			c *= 0.45 / c.get_luminance()
			c.a = 1.0
		_bark[key] = c.to_html(false)
	return _bark[key]

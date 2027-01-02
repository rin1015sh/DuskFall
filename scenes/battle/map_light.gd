extends RefCounted
## 빛 번짐·그림자 굽기·어둠 텍스처·칸 모서리 어둠.
## map_view.gd에서 떼어 냄(2026-12-12) — 상태는 mv(MapView3D)에 있다.

const LIGHT_RES := 4
static var sun_k := 1.0  # 화면 마감의 해 높이 배율(screen_look — 클수록 벽 그림자가 짧다)
const SUN_TAN := 0.72  # 해질녘 낮은 해(2026-11-30 — 0.9에서 낮춤, 그림자가 더 길게)
const LightField := preload("res://scenes/battle/light_field.gd")
const SoftBank := preload("res://scenes/battle/soft_bank.gd")
const TerrainNatural := preload("res://scenes/battle/terrain_natural.gd")  # 해 방향(SUN)

var banks := {}  # 흙둔덕 마루 자리 그림(soft_bank.crest_mask — 외곽선이 읽는다)
var mv: MapView3D


func _init(host_node: MapView3D) -> void:
	mv = host_node


## 광원 하나의 빛(반지름 네모 안 화소마다 더할 색, 시야선이 닿는 칸만)
func _glow_of(src: Dictionary, sc: Vector2i, org: Vector2, iw: int, ih: int) -> Dictionary:
	var r := float(int(src.get("bright", 0))) + float(int(src.get("dim", 0))) * 0.7 + 0.5
	var boost := 1.0 + float(int(src.get("bright", 0))) / maxf(r, 0.5) * 0.3
	var col := mv._light_color(String(src.get("id", "")))
	var cen := Vector2(sc) + Vector2(0.5, 0.5)
	var seen := {}
	var lo := ((cen - Vector2(r, r) - org) * LIGHT_RES).floor()
	var hi := ((cen + Vector2(r, r) - org) * LIGHT_RES).ceil()
	var x0 := maxi(0, int(lo.x))
	var y0 := maxi(0, int(lo.y))
	var x1 := mini(iw, int(hi.x))
	var y1 := mini(ih, int(hi.y))
	var sw := maxi(x1 - x0, 0)
	var sh := maxi(y1 - y0, 0)
	var px := PackedColorArray()
	px.resize(sw * sh)
	for py in range(y0, y1):
		for pxx in range(x0, x1):
			var pt := org + (Vector2(pxx, py) + Vector2(0.5, 0.5)) / LIGHT_RES
			var d := pt.distance_to(cen) / r
			if d >= 1.0:
				continue
			var c := Vector2i(floori(pt.x), floori(pt.y))
			if mv.grid.in_bounds(c):
				if not seen.has(c):
					seen[c] = mv._sight.sees(sc, c) if mv._sight != null else mv.grid.has_line_of_sight(sc, c, true)
				if not seen[c]:
					continue
			var k := pow(1.0 - d, 1.6) * boost
			px[(py - y0) * sw + (pxx - x0)] = Color(col.r * k, col.g * k, col.b * k)
	return {"lo": Vector2i(x0, y0), "size": Vector2i(sw, sh), "px": px}


## 1을 넘으면 색을 지키며 누른다. 색마다 따로 자르면(2027-01-02까지) 붉은색만 먼저 잘려 불 한가운데가 초록으로 떴다
static func keep_hue(c: Color) -> Color:
	var m := maxf(c.r, maxf(c.g, c.b))
	return c if m <= 1.0 else Color(c.r / m, c.g / m, c.b / m)


## glow 그림의 네모 r을 지금 광원들의 빛 합으로 다시 칠한다(가장 센 색 1 상한 — keep_hue)
func _glow_rect(r: Rect2i) -> void:
	if r.size.x <= 0 or r.size.y <= 0:
		return
	var acc := PackedColorArray()
	acc.resize(r.size.x * r.size.y)
	for e: Dictionary in mv._l_srcs.values():
		var er := Rect2i(e["lo"], e["size"])
		var ov := er.intersection(r)
		if ov.size.x <= 0 or ov.size.y <= 0:
			continue
		var epx: PackedColorArray = e["px"]
		var ew: int = er.size.x
		for y in range(ov.position.y, ov.end.y):
			var ei := (y - er.position.y) * ew - er.position.x
			var ai := (y - r.position.y) * r.size.x - r.position.x
			for x in range(ov.position.x, ov.end.x):
				var g := epx[ei + x]
				if g.r + g.g + g.b > 0.0:
					var a := acc[ai + x]
					acc[ai + x] = Color(a.r + g.r, a.g + g.g, a.b + g.b)
	var i := 0
	for y in range(r.position.y, r.end.y):
		for x in range(r.position.x, r.end.x):
			mv._l_glow.set_pixel(x, y, keep_hue(acc[i]))
			i += 1


## 빛 판이 계산을 건너뛸 칸(렉 줄이기 6차 — pixel_light.gdshader). 칸마다 1화소, 희면 건너뛴다.
##   flat: 둘레 3×3칸의 빛 단계·기본 빛이 맵 바탕과 같고 지붕이 없다. 한 번 어긋난 칸은 다시 희게 하지 않는다(그림은 같고 조금 더 셀 뿐)
##   dim: 둘레 2칸 안에 광원 빛이 닿지 않는다
const DIM_PAD := 2
var flat_tex: ImageTexture
var dim_tex: ImageTexture
var _flat: Image
var _dim: Image


func update_skip_maps(cells: Vector2i, base: float, lit: Dictionary, fresh: bool, glow_changed: bool) -> void:
	var off: Vector2i = (cells - mv.grid.size) / 2
	var flat_changed := fresh or _flat == null
	if flat_changed:
		_flat = Image.create(cells.x, cells.y, false, Image.FORMAT_L8)
		_flat.fill(Color.WHITE)
	var lv := int(base * 2.0)
	for c: Vector2i in (mv.grid.all_cells() if flat_changed else lit.keys()):
		if mv._light_lv[mv._ci(c)] == lv and mv.grid.base_light(c) == lv and (mv.bld_b == null or mv.bld_b.roof_y(c) <= 0.0):
			continue
		_flat.fill_rect(Rect2i(c + off - Vector2i.ONE, Vector2i(3, 3)), Color.BLACK)
		flat_changed = true
	if fresh or dim_tex == null or glow_changed:
		_dim = Image.create(cells.x, cells.y, false, Image.FORMAT_L8)
		_dim.fill(Color.WHITE)
		for e: Dictionary in mv._l_srcs.values():
			var lo := Vector2i((Vector2(e["lo"]) / LIGHT_RES).floor()) - Vector2i.ONE * DIM_PAD
			var hi := Vector2i((Vector2(e["lo"] + e["size"]) / LIGHT_RES).ceil()) + Vector2i.ONE * DIM_PAD
			_dim.fill_rect(Rect2i(lo, hi - lo), Color.BLACK)
		if fresh or dim_tex == null:
			dim_tex = ImageTexture.create_from_image(_dim)
		else:
			dim_tex.update(_dim)
	if fresh or flat_tex == null:
		flat_tex = ImageTexture.create_from_image(_flat)
	elif flat_changed:
		flat_tex.update(_flat)


## 드리운 그림자 그림(L8, 1 없음 → 0 짙음): 맵 안 바닥 화소마다 해 쪽(TerrainNatural.SUN)으로 거슬러 가며 해를 가리는 더 높은 칸(벽 윗면·높은 땅)
func _build_shadows(org: Vector2, iw: int, ih: int) -> Image:
	banks = SoftBank.crest_mask(mv.ruin_t, mv.grid.size) if mv.ruin_t != null else {}  # 높이가 바뀌면 함께 다시
	var img := Image.create(iw, ih, false, Image.FORMAT_L8)
	img.fill(Color(1, 1, 1))
	var dir := Vector2(TerrainNatural.SUN.x, TerrainNatural.SUN.z).normalized()  # 해 쪽
	var gw: int = mv.grid.size.x
	var gh: int = mv.grid.size.y
	# 칸마다 해를 가리는 높이(벽 = 그려진 벽 윗면, 바닥 = 칸 높이, 덮은 가장자리는 없음 −∞) — 한 번만 잰다
	var tops := PackedFloat32Array()
	tops.resize(gw * gh)
	var outs := {}  # 둥글거나 비스듬한 집의 칸 → 집 둘레: 벽 칸 네모가 아니라 둘레 안만 해를 가린다(2027-01-02 — 배 옆 땅의 네모 계단 그늘)
	# 자연 지형은 땅이 제 그림자를 그물에 부드럽게 굽는다(terrain_natural) — 여기서는 벽만 그림자를 드리운다
	# (칸 정수 높이로 재면 완만한 비탈의 1단계 턱마다 네모난 그늘 띠가 생긴다)
	for c: Vector2i in mv.grid.all_cells():
		var wall: bool = mv.grid.has_flag(c, "wall") and not (mv.ruin_t != null and mv.ruin_t.rim.has(c))  # 테두리 벽 줄은 땅으로 그린다(surround_apron)
		# 유적 지형도 같다 — 칸 높이로 잰 그늘은 칸 모양 계단이 보인다(절벽 면은 ruin_terrain 셰이더가 면 방향으로 그늘진다)
		if mv._veil.has(c) or ((mv.natural != null or mv.ruin_t != null) and not wall):
			tops[mv._ci(c)] = -INF
		else:
			tops[mv._ci(c)] = mv.surround_b._vis_top(c) if wall else float(mv.grid.height(c))
			var hb: Dictionary = mv.bld_b.shaped(c) if wall and mv.bld_b != null else {}
			if not hb.is_empty():
				outs[c] = hb["outline"]
	for c: Vector2i in mv.grid.all_cells():
		var yard: bool = outs.has(c)  # 벽 칸에서 집 둘레 밖으로 남은 땅
		if (mv.grid.has_flag(c, "wall") and not yard and not (mv.ruin_t != null and mv.ruin_t.rim.has(c))) or mv._veil.has(c) or (mv.bld_b != null and mv.bld_b.roofed(c)):
			continue  # 지붕 있는 방 안은 해 그림자 없음(걷었을 때 벽 그늘이 방을 덮지 않게)
		var h := float(MapView3D.V.wall_base(mv.grid, c)) if yard else float(mv.grid.height(c))
		# 해 쪽 6칸 안에 더 높은 칸이 없으면 건너뛴다(낮은 해 — 그림자가 길다)
		var any := false
		for dy in range(-6 if dir.y < 0.0 else 0, 1 if dir.y < 0.0 else 7):
			for dx in range(-6 if dir.x < 0.0 else 0, 1 if dir.x < 0.0 else 7):
				var qx := c.x + dx
				var qy := c.y + dy
				if qx >= 0 and qy >= 0 and qx < gw and qy < gh and tops[qy * gw + qx] > h + 0.2:
					any = true
		if not any:
			continue
		for sy in LIGHT_RES:
			for sx in LIGHT_RES:
				var pt := Vector2(c) + (Vector2(sx, sy) + Vector2(0.5, 0.5)) / LIGHT_RES
				if yard and Geometry2D.is_point_in_polygon(pt, outs[c]):
					continue
				var sh := 1.0
				var s2 := 0.25
				while s2 <= 6.0:
					var q := pt + dir * s2
					var qx2 := floori(q.x)
					var qy2 := floori(q.y)
					if qx2 >= 0 and qy2 >= 0 and qx2 < gw and qy2 < gh and tops[qy2 * gw + qx2] != -INF:
						var top := tops[qy2 * gw + qx2]
						var oc := Vector2i(qx2, qy2)
						if outs.has(oc) and not Geometry2D.is_point_in_polygon(q, outs[oc]):
							top = -INF
						if top - h > s2 * SUN_TAN * sun_k:
							sh = 0.0 if top - h > s2 * SUN_TAN * sun_k + 0.35 else 0.5
							break
					s2 += 0.25
				if sh < 1.0:
					var p := (c - Vector2i(org)) * LIGHT_RES + Vector2i(sx, sy)
					img.set_pixel(p.x, p.y, Color(sh, sh, sh))
	return img


func _dark_mats() -> Array:
	var out: Array = [mv._mats.get("floors"), mv._mats.get("wall_tops"), mv._mats.get("wall_faces"), mv._mats.get("ruin_tops"), mv._mats.get("floors_overlay")]
	for k: String in mv._mats:
		if k.begins_with("rt_") and not k.contains("_roof_"):  # 지붕은 바깥 빛(방 안 어둠을 안 받는다)
			out.append(mv._mats[k])  # 유적 지형 재질(terrain_ruin)
	return out


func _init_dark_tex() -> void:
	mv._dark_img = Image.create(mv.grid.size.x, mv.grid.size.y, false, Image.FORMAT_L8)
	for c: Vector2i in mv.grid.all_cells():
		var k := 1.0 - mv._dark[mv._ci(c)]
		mv._dark_img.set_pixel(c.x, c.y, Color(k, k, k))
	mv._dark_tex = ImageTexture.create_from_image(mv._dark_img)
	# 둘레 2칸의 어둠이 맵 바탕(가장 흔한 값)과 같은 칸 — 지형 셰이더가 가장자리 흩뜨리기를 건너뛴다
	var data: PackedByteArray = mv._dark_img.get_data()
	var most := 0
	for v in 256:
		if data.count(v) > data.count(most):
			most = v
	_dark_base = most
	_dark_flat = Image.create(mv.grid.size.x, mv.grid.size.y, false, Image.FORMAT_L8)
	_dark_flat.fill(Color.WHITE)
	for i in data.size():
		if data[i] != most:
			_dark_flat.fill_rect(Rect2i(i % mv.grid.size.x - 2, i / mv.grid.size.x - 2, 5, 5), Color.BLACK)
	_dark_flat_tex = ImageTexture.create_from_image(_dark_flat)
	preload("res://scenes/kit/solid_props.gd").set_dark(mv._dark_tex, Vector2(mv.grid.size))  # 입체 물건(2027-01-02)
	for m: Variant in _dark_mats():
		if m is ShaderMaterial:
			(m as ShaderMaterial).set_shader_parameter("dark_on", true)
			(m as ShaderMaterial).set_shader_parameter("dark_tex", mv._dark_tex)
			(m as ShaderMaterial).set_shader_parameter("dark_size", Vector2(mv.grid.size))
			(m as ShaderMaterial).set_shader_parameter("dark_flat", _dark_flat_tex)


var _dark_flat: Image
var _dark_flat_tex: ImageTexture
var _dark_base := 0


## 바탕에서 벗어난 칸만 고른 칸 표에서 지운다(되돌아온 칸은 그대로 둔다 — 그림은 같고 조금 더 셀 뿐)
func _update_dark_tex(cells: Dictionary) -> void:
	if cells.is_empty() or mv._dark_img == null:
		return
	var off := false
	for c: Vector2i in cells:
		var k := 1.0 - mv._dark[mv._ci(c)]
		mv._dark_img.set_pixel(c.x, c.y, Color(k, k, k))
		if mv._dark_img.get_pixel(c.x, c.y).r8 != _dark_base:
			_dark_flat.fill_rect(Rect2i(c - Vector2i(2, 2), Vector2i(5, 5)), Color.BLACK)
			off = true
	if off:
		_dark_flat_tex.update(_dark_flat)
	mv._dark_tex.update(mv._dark_img)


## 빛 단계·그림 어둠 캐시(처음부터 / 바뀐 칸만) — scenes/battle/light_field.gd(2026-12-12 매끄러운 빛)
func _init_light() -> void:
	LightField.init_light(mv)


func _update_light(ch: Dictionary) -> Dictionary:
	return LightField.update_light(mv, ch)


## 칸 모서리(왼위 기준 d)의 어둠 = 둘레 네 칸(맵 안) 평균
func _corner_dark(c: Vector2i, d: Vector2i) -> float:
	var s := 0.0
	var n := 0
	for o: Vector2i in [Vector2i(-1, -1), Vector2i(0, -1), Vector2i(-1, 0), Vector2i(0, 0)]:
		var k: Vector2i = c + d + o
		if mv.grid.in_bounds(k):
			s += mv._dk(k)
			n += 1
	return s / maxi(n, 1)


func _corner_cols(c: Vector2i, base: Color) -> Array:
	var out := []
	for d: Vector2i in [Vector2i(0, 0), Vector2i(1, 0), Vector2i(1, 1), Vector2i(0, 1)]:
		var k := 1.0 - _corner_dark(c, d)
		out.append(Color(base.r * k, base.g * k, base.b * k, base.a))
	return out


## 칸 묶음 rect의 모서리 어둠((w+1) × (h+1), 줄 = 북→남) — 자연 지형 그물이 점마다 쌍선형으로 읽는다
func _corner_grid(rect: Rect2i) -> PackedFloat32Array:
	var out := PackedFloat32Array()
	out.resize((rect.size.x + 1) * (rect.size.y + 1))
	var i := 0
	for y in rect.size.y + 1:
		for x in rect.size.x + 1:
			out[i] = _corner_dark(rect.position + Vector2i(x, y), Vector2i.ZERO)
			i += 1
	return out


## 점의 어둠: 칸 모서리 값(둘레 네 칸 평균)을 쌍선형으로
func _dark_point(p: Vector2) -> float:
	var q := Vector2i(floori(p.x), floori(p.y))
	var u := p.x - q.x
	var v := p.y - q.y
	var d00 := _corner_dark(q, Vector2i(0, 0))
	var d10 := _corner_dark(q, Vector2i(1, 0))
	var d01 := _corner_dark(q, Vector2i(0, 1))
	var d11 := _corner_dark(q, Vector2i(1, 1))
	return lerpf(lerpf(d00, d10, u), lerpf(d01, d11, u), v)


var _elev_grid: Object = null  # elev_from_grid 기억(맵마다 한 번 — 갱신마다 모든 칸을 훑으면 큰 맵에서 40ms)
var _elev_memo := Vector3.ZERO


## 높이 색(빛 판 elev = 가장 낮은 바닥, 가장 높은 바닥, 세기) — 자연 지형이 아닌 맵(블록·폐허)도 낮은 곳일수록 어둡게(2026-12-19 유적 화풍).
## 높이 차가 없으면 0(끔). 세기는 자연 지형(terrain_natural.relief_params)과 같은 식.
## 깊이 어둠 범위(바닥 최저·최고 높이) — 칸 높이가 무너져 바뀌어도 범위는 맵을 지을 때 것 그대로 쓴다
func elev_from_grid() -> Vector3:
	if _elev_grid == mv.grid:
		return _elev_memo
	_elev_grid = mv.grid
	_elev_memo = _elev_scan()
	return _elev_memo


func _elev_scan() -> Vector3:
	var lo := 1 << 30
	var hi := -(1 << 30)
	for c: Vector2i in mv.grid.all_cells():
		if mv.grid.has_flag(c, "wall") or mv._veil.has(c):
			continue
		var h: int = mv.grid.height(c)
		lo = mini(lo, h)
		hi = maxi(hi, h)
	if hi <= lo:
		return Vector3.ZERO
	return Vector3(float(lo), float(hi), clampf(float(hi - lo) / 10.0, 0.3, 1.0))

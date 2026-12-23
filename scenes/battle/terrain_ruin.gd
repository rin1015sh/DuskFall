extends "res://scenes/battle/ruin_mesh.gd"
## 유적 지형(맵 `art.terrain: "ruin"`, 2026-12-19 — 유적 실험실 견본 6을 게임 그리기 계층으로, tools/style_lab/ruin/ruin_terrain.gd에서 옮김).
## 규칙 칸 높이는 그대로(윗면은 칸 높이에 평평), 그림만 격자가 아니게:
## - 윗면: 칸을 3×3으로 나누고 경계점만 움직임(ruin_contour — 칸 계단을 한 줄로 편 경계선) + 높은 이웃 밑 그늘(정점 색) + 다른 재질 이웃 쪽 가장자리를 풀 밑깔개와 덩이 모양으로 섞음.
## - 절벽(높이 차가 있는 칸 경계): 바위(n) = 쪼개진 세로 바위 기둥(판 2~3개, 앞뒤 들쭉·깎은 윗 모서리·중간 턱 이끼), 쌓은 돌(m) = 크게 다듬은 돌 + 갓돌.
##   종류는 맵 `art.ruin_cliff`(줄마다 n·m 글자) → 없으면 윗면 재질이 박석·판석이면 쌓은 돌.
## - 계단: 맵 `art.ruin_stairs` [[x, y, "<"|">"|"^"|"v"(오르는 쪽)], ...] — 칸 높이 = 높은 쪽, 그림은 낮은 이웃까지 돌계단(규칙은 오르기 지점 flags climb).
## - 맵 밖은 OUT_DROP만큼 낮은 낭떠러지(가장자리 절벽 면).
## 재질 = 키트 바닥 id → 유적 재질 키(FLOOR_KEYS, 맵 `art.ruin_floor`가 덮어씀), 그림 assets/ruin_tex(tools/style_lab/ruin/make_ruin_textures.py --out assets/ruin_tex).
## 덩어리마다 재질 키별 그물을 만들어 map_chunks가 "rt_<키>" 그물 칸에 넣는다(재질 셰이더 ruin_terrain.gdshader).

const V := preload("res://scenes/battle/view3d.gd")
const Contour := preload("res://scenes/battle/ruin_contour.gd")
const Meadow := preload("res://scenes/battle/map_meadow.gd")
const Cave := preload("res://scenes/battle/map_cave.gd")  # 동굴 구역(맵 art.caves)
const TEX_DIR := "res://assets/ruin_tex/"
static var tex_dir := ""  # 화면 마감이 정한 재질 폴더(screen_look tex_dir — 없는 그림은 TEX_DIR)
const S := 3
const OUT_DROP := 4.0
const TOP_KEYS: Array[String] = ["grass", "grass_dry", "dirt", "cobble", "flag", "moss", "rock_top", "sand", "floorboard", "paver", "mosaic", "furrow", "gravel_road"]
const BUILD_KEYS: Array[String] = ["plaster", "plaster_in", "planks", "timber", "brick", "sandstone", "whitestone", "thatch", "shingle", "slate", "tile", "glass", "glass_lit"]  # 건물 층(map_buildings — tools/art/make_building_textures.py)
const ROOF_KEYS: Array[String] = ["thatch", "shingle", "slate", "tile"]  # 그물 UV로 까는 지붕
const FLOOR_KEYS := {"ground_grass": "grass", "ground_meadow": "grass", "ground_thicket": "grass", "ground_hardpan": "grass_dry",
	"floor_dirt": "dirt", "ground_mud": "dirt", "ground_ash": "dirt", "floor_cobble": "cobble", "floor_flag": "flag", "floor_brick": "paver",
	"floor_old": "flag", "room_wood": "floorboard", "ground_rock": "rock_top", "floor_wet": "moss", "ground_sand": "sand",
	"street_gravel": "gravel_road", "ground_forest": "moss", "ground_redsoil": "dirt", "floor_stained": "flag", "floor_cracked": "flag"}
const BUILT := ["flag", "cobble", "paver", "mosaic", "floorboard"]
const CARD_KEYS := ["ivy", "leaves_red", "leaves_green", "leaves_dark", "fern", "dress", "wallart"]  # 그림 UV 판(잎·담쟁이)
const LOW_DIR := {"^": Vector2i(0, 1), "v": Vector2i(0, -1), "<": Vector2i(1, 0), ">": Vector2i(-1, 0)}

var mv
var grid: Node
var contour: RefCounted  # 경계선(ruin_contour) — 첫 덩어리를 지을 때 한 번
var _stairs := {}  # 칸 → 낮은 쪽 방향
var _cliff_rows: Array = []
var _floor_over: Dictionary = {}
var _out_h := -OUT_DROP
var _key_memo := {}
var _under := {}  # 칸 → [그림 높이, 재질 키]
## 벽을 바위 덩이로(맵 art.ruin_walls = "rock" — 2026-12-20 사용자: 1칸 벽은 인위적): 벽 칸이 쌓은 돌 상자 대신 쪼개진 바위 언덕.
## 열린 땅에서 멀수록 높고(덩이 가운데가 솟음) 칸마다 조금씩 다르다. 맨 아래 줄(화면 앞)은 낮게 — 안을 가리지 않게.
var rock_walls := false
var _built := {}  # art.ruin_walls_built — 이 재질의 벽은 바위가 아닌 쌓은 돌(건물·담)
var _rock_d := {}  # 벽 칸 → 열린 칸까지 거리(1 = 맞닿음)
var _rock_memo := {}


func _init(host) -> void:
	mv = host
	grid = mv.grid
	var art: Dictionary = mv.art()
	for s: Array in art.get("ruin_stairs", []):
		_stairs[Vector2i(int(s[0]), int(s[1]))] = LOW_DIR.get(String(s[2]), Vector2i(0, 1))
	_cliff_rows = art.get("ruin_cliff", [])
	_floor_over = art.get("ruin_floor", {})
	rock_walls = String(art.get("ruin_walls", "")) == "rock"
	if rock_walls:
		for m in art.get("ruin_walls_built", []):
			_built[String(m)] = true
		_rock_dist()
	# 높은 다리 칸(규칙 높이 = 다리 판): 그림은 다리 밑 땅 높이·재질(ruin_props가 다리를 그린다)
	for k: String in art.get("ruin_under", {}):
		var xy := k.split(",")
		var u: Array = art["ruin_under"][k]
		_under[Vector2i(int(xy[0]), int(xy[1]))] = [float(u[0]), String(u[1])]
	var lo := 999
	for c: Vector2i in grid.all_cells():
		lo = mini(lo, grid.height(c))
	_out_h = float(lo) - OUT_DROP


## 재질 키 목록(맵이 만들 재질) — 윗면·섞임판·절벽·계단·담쟁이
static func mat_keys() -> Array[String]:
	var out: Array[String] = []
	for k: String in TOP_KEYS + (["cave"] if tex_dir != "" else []):
		out.append(k)
		out.append(k + "_blend")
	out.append_array(["rock", "masonry", "ashlar", "block_top", "ivy", "carved", "void", "bark", "leaves_red", "leaves_green", "leaves_dark", "fern", "iron"])
	out.append_array(BUILD_KEYS)
	if tex_dir != "":
		out.append_array(["dress", "wallart", "paper"])  # 건물 덧붙이·실내 벽 장식(building_dress·building_inner — 먹선 화풍만)
	return out


## 재질 키 → 셰이더 재질(map_view가 한 번 만들어 rt_<키>로 둔다)
static func make_mat(key: String, shader: Shader) -> ShaderMaterial:
	var m := ShaderMaterial.new()
	m.shader = shader
	var base := key.trim_suffix("_blend")
	var path := tex_dir + base + ".png"
	var tex: Texture2D = load(path if tex_dir != "" and ResourceLoader.exists(path) else TEX_DIR + base + ".png")
	m.set_shader_parameter("tex", tex)
	m.set_shader_parameter("tex_units", maxf(1.0, tex.get_width() / 32.0))  # 32도트 = 1칸(바닥 256 = 8칸, 2026-12-19)
	m.set_shader_parameter("edge_blend", key.ends_with("_blend"))
	m.set_shader_parameter("tuft_edge", tex_dir != "" and base in ["dirt", "gravel_road", "sand", "ash"])
	m.set_shader_parameter("uv_mode", 1 if base in CARD_KEYS or base in ROOF_KEYS else 0)
	if base == "glass_lit":
		m.set_shader_parameter("sun_k", 0.0)
		m.set_shader_parameter("glow", 0.75)
	m.set_shader_parameter("cutaway", base in ["rock", "masonry", "ashlar", "block_top", "carved"])
	m.set_shader_parameter("gain", 1.25 if base.begins_with("leaves") or base == "fern" else (1.2 if base == "rock" else 1.0))  # 바위 면(2026-12-22): 1.0은 절벽이 검은 띠로 뭉쳤다
	m.set_shader_parameter("relief", base == "rock")  # 바위 면 둔덕 음영(셰이더 — UV.x 평면 번호)
	return m


## 드리운 그늘 띠 재질(꼭짓점 색·알파 — 검정을 투명하게 얹는다)
static func make_veil() -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.vertex_color_use_as_albedo = true
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	return m


func is_stair(c: Vector2i) -> bool:
	return _stairs.has(c)


## 그림 높이(칸 윗면) — 벽은 보이는 벽 꼭대기, 맵 밖은 낭떠러지 바닥
func top_h(c: Vector2i) -> float:
	if not grid.in_bounds(c):
		return _out_h
	if _under.has(c):
		return _under[c][0]
	if grid.has_flag(c, "wall"):
		return mv.surround_b._vis_top(c)
	return float(grid.height(c))


## 발 높이(계단은 낮은 이웃 높이 — 그림이 거기서 올라간다)
func floor_h(c: Vector2i) -> float:
	if _stairs.has(c):
		return minf(top_h(c), top_h(c + (_stairs[c] as Vector2i)))
	return top_h(c)


## 바닥 높이(캐릭터·소품이 서는 곳): 계단은 비탈, 나머지는 칸 윗면
func ground_at(p: Vector2) -> float:
	var c := Vector2i(floori(p.x), floori(p.y))
	if mv.bld_b != null and mv.bld_b.steps.has(c):
		return mv.bld_b.step_y(p, c)
	if not _stairs.has(c):
		return top_h(c) if grid.in_bounds(c) else 0.0
	var o: Vector2i = _stairs[c]
	var f := Vector2(p.x - c.x - 0.5, p.y - c.y - 0.5).dot(Vector2(o)) + 0.5  # 0 = 높은 쪽 끝, 1 = 낮은 쪽 끝
	return lerpf(top_h(c), floor_h(c), clampf(f, 0.0, 1.0))


func _rock_dist() -> void:
	var q: Array[Vector2i] = []
	for c: Vector2i in grid.all_cells():
		if not _rock_cell(c):
			continue
		for d: Vector2i in [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT, Vector2i(1, 1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(-1, -1)]:
			var n := c + d
			if grid.in_bounds(n) and not _rock_cell(n):
				_rock_d[c] = 1
				q.append(c)
				break
	var i := 0
	while i < q.size():
		var c := q[i]
		i += 1
		for d: Vector2i in [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]:
			var n := c + d
			if grid.in_bounds(n) and _rock_cell(n) and not _rock_d.has(n):
				_rock_d[n] = int(_rock_d[c]) + 1
				q.append(n)


func _rock_cell(c: Vector2i) -> bool:
	return grid.has_flag(c, "wall") and not _built.has(grid.material(c))


## 바위로 그리는 벽 칸인가(art.ruin_walls rock, ruin_walls_built 재질은 빼고)
func is_rock(c: Vector2i) -> bool:
	return rock_walls and _rock_d.has(c)


## 바위 벽 칸 그림 높이(art.ruin_walls rock): 둘레 바닥 + 1.5 + 안쪽으로 0.8씩(3칸까지) + 칸마다 0~0.7
func rock_h(c: Vector2i) -> float:
	if _rock_memo.has(c):
		return _rock_memo[c]
	var base := V.wall_base(grid, c)
	var d := int(_rock_d.get(c, 4))
	# 칸마다 따로 흔들면(옛 해시) 바위 윗면이 칸 크기 조각 모자이크로 자글거렸다(2026-12-20) — 3칸 크기 부드러운 잡음을
	# 0.35 단으로 끊어 이웃 칸끼리 같은 높이(2~4칸 턱)로 묶는다
	var jit := floorf(_smooth3(c) * 2.0 + 0.5) / 2.0
	var h := base + 1.5 + 0.8 * float(mini(d - 1, 3)) + jit * 0.7
	if c.y == grid.size.y - 1:
		h = base + 0.6 + jit * 0.3  # 맨 아래 줄 — 화면 앞이라 낮게
	_rock_memo[c] = h
	return h


## 칸 좌표 값 잡음(3칸 크기, 0~1 — 매번 같음)
func _smooth3(c: Vector2i) -> float:
	var p := Vector2(c) / 3.0
	var i := p.floor()
	var f := p - i
	f = f * f * (Vector2(3, 3) - 2.0 * f)
	var h := func(q: Vector2) -> float: return fposmod(sin(q.x * 12.9898 + q.y * 78.233) * 43758.5453, 1.0)
	return lerpf(lerpf(h.call(i), h.call(i + Vector2(1, 0)), f.x), lerpf(h.call(i + Vector2(0, 1)), h.call(i + Vector2(1, 1)), f.x), f.y)


func top_key(c: Vector2i) -> String:
	if _key_memo.has(c):
		return _key_memo[c]
	var k := "grass"
	if _under.has(c):
		k = _under[c][1]
	elif not grid.in_bounds(c):
		k = "grass"
	elif mv.bld_b != null and mv.bld_b.floor_key(c) != "":
		k = mv.bld_b.floor_key(c)
	elif grid.has_flag(c, "wall") and Cave.at(mv, c):
		k = "rock_top"  # 굴 안 바위 기둥 위에는 이끼·풀이 없다
	elif grid.has_flag(c, "wall"):
		k = "moss" if is_rock(c) and int(_rock_d[c]) >= 2 else "rock_top"
	else:
		var fid: String = mv._floor_id(c)
		k = String(_floor_over.get(fid, FLOOR_KEYS.get(fid, "")))
		if k == "":
			k = "grass" if fid.contains("grass") or fid.contains("meadow") else ("dirt" if fid.contains("dirt") or fid.contains("mud") else "flag")
		k = "cave" if Cave.at(mv, c) and not k in BUILT else _varied(c, k)
	_key_memo[c] = k
	return k


## 넓은 바닥의 얼룩(그림만): 풀밭에 마른 풀·이끼, 넓은 흙마당에 마른 풀이, 넓은 바위 바닥에 이끼가 큰 덩이로 섞인다. 좁은 길은 그대로(길이 읽히게). 맵 art.ground_vary = false로 끔.
func _varied(c: Vector2i, k: String) -> String:
	if not (k == "grass" or k == "dirt" or k == "rock_top") or not bool(mv.art().get("ground_vary", true)):
		return k
	var n: float = Meadow.noise(Vector2(c), 8.0, 3.0) * 0.7 + Meadow.noise(Vector2(c), 3.0, 17.0) * 0.3
	if k == "grass":
		return "grass_dry" if n > 0.66 else ("moss" if n < 0.27 else k)
	if n < (0.62 if k == "dirt" else 0.54):
		return k
	for d: Vector2i in [Vector2i(3, 0), Vector2i(-3, 0), Vector2i(0, 3), Vector2i(0, -3), Vector2i(2, 2), Vector2i(-2, 2), Vector2i(2, -2), Vector2i(-2, -2)]:
		if not grid.in_bounds(c + d) or mv._floor_id(c + d) != mv._floor_id(c):
			return k
	return "grass_dry" if k == "dirt" else "moss"


func cliff_kind(c: Vector2i) -> String:
	if _stairs.has(c) or (grid.in_bounds(c) and grid.has_flag(c, "wall")):
		return "n" if not _stairs.has(c) and is_rock(c) else "m"
	if c.y >= 0 and c.y < _cliff_rows.size():
		var row := String(_cliff_rows[c.y])
		if c.x >= 0 and c.x < row.length():
			return row[c.x]
	return "m" if top_key(c) in BUILT else "n"


func _skip(c: Vector2i) -> bool:
	return grid.in_bounds(c) and mv._veil.has(c)


# ── 경계선 ─────────────────────────────────────────
func _ensure_contour() -> void:
	if contour == null:
		contour = Contour.new(self, grid, S)


## 격자점(1/S) p를 경계선 자리로 옮긴다 — 자리만의 함수라 윗면·절벽 면·이웃 덩어리가 늘 같은 점을 쓴다(틈 없음)
func disp(p: Vector3) -> Vector3:
	var o: Vector2 = contour.at(roundi(p.x * S), roundi(p.z * S))
	return p + Vector3(o.x, 0.0, o.y)


## 덩어리 rect의 그물: {재질 키: ArrayMesh}
func build_chunk(rect: Rect2i) -> Dictionary:
	_tools = {}
	_ensure_contour()
	for cy in range(rect.position.y, rect.end.y):
		for cx in range(rect.position.x, rect.end.x):
			var c := Vector2i(cx, cy)
			if _skip(c) or mv.bld_b != null and mv.bld_b.owns(c):
				continue  # 건물 벽은 map_buildings가 그린다
			if mv.bld_b != null and mv.bld_b.house_room(c):  # 도면 집: 바닥만(복층 앞면·디딤은 building_floors)
				if not mv.bld_b.steps.has(c):
					_top(c)
				continue
			if _stairs.has(c):
				_stair(c)
			else:
				_top(c)
			_faces(c)
	return commit_all()


# ── 윗면 ───────────────────────────────────────────
func _has_higher(c: Vector2i) -> bool:
	var hc := floor_h(c)
	for dz in range(-1, 2):
		for dx in range(-1, 2):
			var n := c + Vector2i(dx, dz)
			if grid.in_bounds(n) and top_h(n) > hc:
				return true
	return false


func _ao(c: Vector2i, px: float, pz: float) -> float:
	var hc := floor_h(c)
	var dark := 0.0
	for dz in range(-1, 2):
		for dx in range(-1, 2):
			var n := c + Vector2i(dx, dz)
			if not grid.in_bounds(n):
				continue
			var nh := top_h(n)
			if nh <= hc:
				continue
			var rx := clampf(px, n.x, n.x + 1)
			var rz := clampf(pz, n.y, n.y + 1)
			var d := Vector2(px - rx, pz - rz).length()
			dark = maxf(dark, clampf(1.0 - d / 0.9, 0.0, 1.0) * minf(1.0, (nh - hc) * 0.35))
	return 1.0 - 0.5 * dark


func _top(c: Vector2i) -> void:
	var key := top_key(c)
	var hc := top_h(c)
	if grid.in_bounds(c) and grid.has_flag(c, "wall") and not is_rock(c) and not _under.has(c):
		_wall_top(c, hc)
		return
	var fade := [false, false, false, false, false, false, false, false]  # -x +x -z +z, 모서리 (-,-) (+,-) (-,+) (+,+)
	var any := false
	var under := {}  # 밑깔개 후보(사라지는 변 너머 재질 → 변 수)
	if key != "grass" and key != "sand":
		var os := [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1), Vector2i(-1, -1), Vector2i(1, -1), Vector2i(-1, 1), Vector2i(1, 1)]
		for i in 8:
			var n: Vector2i = c + (os[i] as Vector2i)
			if grid.in_bounds(n) and is_equal_approx(floor_h(n), hc) and _rank(top_key(n)) < _rank(key) and not _stairs.has(n):
				fade[i] = true
				any = true
				under[top_key(n)] = int(under.get(top_key(n), 0)) + 1
	if not any and contour.is_flat(c):
		var w := Color.WHITE
		_quad(key, Vector3(c.x, hc, c.y), Vector3(c.x + 1, hc, c.y), Vector3(c.x + 1, hc, c.y + 1), Vector3(c.x, hc, c.y + 1), Vector3.UP, [w, w, w, w])
		return
	if any:
		# 밑깔개는 제 높이, 사라지는 겹을 살짝 올린다(2026-12-20): 밑깔개를 내리면(−0.005) 안 사라지는 이웃과 화면에서 1화소 틈이 나 배경이 비쳤다
		_top_quads(c, hc, under_key(under), fade, 0.0, true)
	_top_quads(c, hc, key + ("_blend" if any else ""), fade, 0.004 if any else 0.0)


## 쌓은 돌 벽 윗면(2026-12-22 — 자연 암반 무늬가 평평하게 깔려 두께가 안 보였다): 다듬은 판돌 + 낮아지는 변마다 갓돌 테 + 가로지르는 이음.
## 넓은 벽 위(사방이 벽)는 걷는 길처럼 판석. 더 높은 벽이 붙은 변은 그 밑 그늘.
func _wall_top(c: Vector2i, hc: float) -> void:
	var nb := []
	for d: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
		nb.append(top_h(c + d) - hc)
	var open := nb.map(func(v: float) -> bool: return v < -0.01)
	var r := Rect2(c.x, c.y, 1, 1)
	_flat("block_top" if open.has(true) else "paver", r, hc, 0.93)
	# 판돌 이음: 벽이 뻗은 방향을 가로질러(세계 자리 — 칸마다 같은 데 끊기지 않게)
	var ew: bool = open[2] or open[3]
	if open.has(true):
		var t := 0.2 + 0.6 * _h01(c.x if ew else c.y, 5 if ew else 6, 31)
		_flat("block_top", Rect2(c.x + t, c.y, 0.032, 1.0) if ew else Rect2(c.x, c.y + t, 1.0, 0.04), hc + 0.002, 0.66)
	_coping("block_top", r, hc, open)
	# 안쪽 모서리(대각선만 낮음)의 테 이음
	for d: Vector2i in [Vector2i(-1, -1), Vector2i(1, -1), Vector2i(-1, 1), Vector2i(1, 1)]:
		if not open[0 if d.x < 0 else 1] and not open[2 if d.y < 0 else 3] and top_h(c + d) < hc - 0.01:
			_flat("block_top", Rect2(c.x + (0.0 if d.x < 0 else 0.89), c.y + (0.0 if d.y < 0 else 0.89), 0.11, 0.11), hc + 0.006, 1.1)
	var z := Color(0, 0, 0, 0)
	var k := Color(0, 0, 0, 0.42)
	var y := hc + 0.01
	if nb[2] > 0.01:
		_quad("shade", Vector3(c.x, y, c.y), Vector3(c.x + 1, y, c.y), Vector3(c.x + 1, y, c.y + 0.3), Vector3(c.x, y, c.y + 0.3), Vector3.UP, [k, k, z, z])
	if nb[0] > 0.01:
		_quad("shade", Vector3(c.x, y, c.y), Vector3(c.x + 0.3, y, c.y), Vector3(c.x + 0.3, y, c.y + 1), Vector3(c.x, y, c.y + 1), Vector3.UP, [k, z, z, k])


## 재질 겹 순서: 위 겹(큰 수)만 맞닿은 변에서 덩이 모양으로 사라지고 아래 겹이 밑에서 이어진다 — 둘 다 사라지면
## 서로 밑깔개가 칸 경계에서 곧은 줄로 맞물렸다(2026-12-20)
const LAYER_RANK := {"grass": 0, "sand": 0, "grass_dry": 1, "moss": 2, "furrow": 2, "dirt": 3, "gravel_road": 3, "rock_top": 4, "cave": 1, "cobble": 5, "flag": 6, "paver": 6, "mosaic": 7, "floorboard": -1}  # 마루는 밖 흙이 문지방을 넘어 들어온다


static func _rank(k: String) -> int:
	return int(LAYER_RANK.get(k, 3))


## 사라지는 가장자리 밑에 깔 재질 = 맞닿은 이웃 재질 중 가장 많은 것(2026-12-20 — 늘 풀이던 때는 흙·마른 풀·판석 경계에
## 세 번째 색(초록 풀) 띠가 끼어 인위적이었다). 같으면 풀 쪽(경계가 풀로 녹아드는 편이 자연스럽다), 그다음 이름 순(늘 같은 결과).
static func under_key(under: Dictionary) -> String:
	var best := "grass"
	var bn := 0
	var keys := under.keys()
	keys.sort()
	for k: String in keys:
		var n := int(under[k])
		if n > bn or (n == bn and k == "grass"):
			best = k
			bn = n
	return best


## lift = 밑깔개 위로 띄우는 높이, below = 밑깔개. 1/3칸 조각마다: 네 꼭짓점이 다 불투명하면 밑깔개도 띄우기도 없다 —
## 전에는 칸 전체를 띄워 이웃 칸과의 0.08도트 틈으로 밑깔개가 가로 실금으로 비쳤다(2026-12-22)
func _top_quads(c: Vector2i, hc: float, key: String, fade: Array, lift := 0.0, below := false) -> void:
	var pts := []
	var shaded := _has_higher(c)
	for j in S + 1:
		var row := []
		for i in S + 1:
			var p := disp(Vector3(c.x + float(i) / S, hc, c.y + float(j) / S))
			var a := fade_alpha(fade, i, j)
			var ao := _ao(c, c.x + float(i) / S, c.y + float(j) / S) if shaded else 1.0
			row.append([p, Color(ao, ao, ao, a)])
		pts.append(row)
	for j in S:
		for i in S:
			var a: Array = pts[j][i]
			var b: Array = pts[j][i + 1]
			var cc: Array = pts[j + 1][i + 1]
			var d: Array = pts[j + 1][i]
			var solid: bool = minf(minf(a[1].a, b[1].a), minf(cc[1].a, d[1].a)) > 0.999
			if below and solid:
				continue
			var up := Vector3(0, 0.0 if solid else lift, 0)
			var col := [a[1], b[1], cc[1], d[1]]
			if below:
				col = col.map(func(q: Color) -> Color: return Color(q.r, q.g, q.b))
			_quad(key, a[0] + up, b[0] + up, cc[0] + up, d[0] + up, Vector3.UP, col)


## 사라지는 겹 꼭짓점 알파(2026-12-20 — 변에서 0, 한 칸의 1/3에서 1이던 때는 경계가 칸 변을 따라 곧게 보였다):
## 사라지는 변·모서리에서 꼭짓점 걸음 수 d → 0 · 0.5 · 1(칸의 2/3에 걸쳐) — 셰이더 잡음 문턱이 그 안에서 굽이친다
static func fade_alpha(fade: Array, i: int, j: int) -> float:
	var d := 99
	if fade[0]: d = mini(d, i)
	if fade[1]: d = mini(d, S - i)
	if fade[2]: d = mini(d, j)
	if fade[3]: d = mini(d, S - j)
	if fade[4]: d = mini(d, maxi(i, j))
	if fade[5]: d = mini(d, maxi(S - i, j))
	if fade[6]: d = mini(d, maxi(i, S - j))
	if fade[7]: d = mini(d, maxi(S - i, S - j))
	return [0.0, 0.5, 1.0][mini(d, 2)]


# ── 옆면 ───────────────────────────────────────────
const EDGES := [
	[Vector2i(0, -1), Vector2(1, 0), Vector2(0, 0), Vector3(0, 0, -1)],
	[Vector2i(1, 0), Vector2(1, 1), Vector2(1, 0), Vector3(1, 0, 0)],
	[Vector2i(0, 1), Vector2(0, 1), Vector2(1, 1), Vector3(0, 0, 1)],
	[Vector2i(-1, 0), Vector2(0, 0), Vector2(0, 1), Vector3(-1, 0, 0)],
]


func _faces(c: Vector2i) -> void:
	var top := floor_h(c) if _stairs.has(c) else top_h(c)
	for e: Array in EDGES:
		var o: Vector2i = e[0]
		var n := c + o
		var nh := top_h(n)
		if _stairs.has(n):
			nh = minf(nh, floor_h(n))
		if nh >= top - 0.01:
			continue
		var c0 := Vector3(c.x + (e[1] as Vector2).x, 0, c.y + (e[1] as Vector2).y)
		var c1 := Vector3(c.x + (e[2] as Vector2).x, 0, c.y + (e[2] as Vector2).y)
		var built := cliff_kind(c) == "m"
		if not built and not _stairs.has(c):
			_rim(c, c0, c1, e[3], top)
		if o == Vector2i(0, -1) and grid.in_bounds(n):
			continue  # 북쪽을 보는 면은 카메라에서 안 보인다
		if built:
			_masonry(c, c0, c1, e[3], nh, top, o)
		else:
			_rock(c, c0, c1, e[3], nh, top, o)


## 절벽 윗 모서리 빛 테(2026-12-22 — 동·서·북으로 낮아지는 변은 옆면이 안 보여 땅 그림이 어긋난 것처럼 보였다): 가장자리 안쪽 2도트를 밝게
func _rim(c: Vector2i, c0: Vector3, c1: Vector3, n: Vector3, top: float) -> void:
	var key := top_key(c)
	var ep := _edge_pts(c0, c1, top + 0.006)
	var en := _edge_normals(c0, c1, n)
	if n.x > 0.5 or (n.z > 0.5 and key in ["grass", "grass_dry", "moss"]):
		return  # 동쪽 변은 그늘 쪽, 앞쪽 풀 턱은 제 테가 있다
	var k := 1.16
	for i in S:
		var a: Vector3 = ep[i]
		var b: Vector3 = ep[i + 1]
		_quad1(key, a, b, b - (en[i + 1] as Vector3).normalized() * 0.075, a - (en[i] as Vector3).normalized() * 0.075, Vector3.UP, Color(k, k, k))


## 절벽 면 한 토막(아래 y0 ~ 꺾은선 a·b) — 법선을 꼭짓점마다 주어 굽은 면이 토막마다 세로 띠로 끊기지 않게
func _wall_quad(key: String, a: Vector3, b: Vector3, y0: float, na: Vector3, nb: Vector3, cb: Color, ct: Color, uv: Vector2) -> void:
	# 옆(동·서)을 보는 면은 아래를 바깥으로 벌린다 — 곧은 면은 위에서 안 보여 단차가 그림 어긋남으로 읽혔다(2026-12-22). 앞면은 그대로
	var out := clampf((a.y - y0) * 0.24, 0.0, 0.3)
	var a0 := Vector3(a.x, y0, a.z) + na.normalized() * out * absf(na.normalized().x)
	var b0 := Vector3(b.x, y0, b.z) + nb.normalized() * out * absf(nb.normalized().x)
	var st := _st(key)
	st.set_uv(uv)
	var order := [a0, b0, b, a0, b, a]
	if (b0 - a0).cross(b - a0).dot(na + nb) > 0.0:
		order = [a0, b, b0, a0, a, b]  # 앞면 = 시계 방향(ruin_mesh._tri와 같게)
	for v: Vector3 in order:
		st.set_normal(na if v == a0 or v == a else nb)
		st.set_color(cb if v.y == y0 else ct)
		st.add_vertex(v)


func _shade(y: float, y0: float, y1: float) -> Color:
	var f := clampf((y - y0) / maxf(1.5, y1 - y0), 0.0, 1.0)
	return Color.WHITE.darkened(0.3 * (1.0 - f))


## 꺾은선 위 t(0~1) 자리 — 바위 기둥이 윗면 가장자리를 따라 선다(뒤 판이 기둥 앞으로 비어져 나오지 않게)
func _along(ep: Array, t: float) -> Vector3:
	var f := clampf(t, 0.0, 1.0) * S
	var i := mini(floori(f), S - 1)
	return (ep[i] as Vector3).lerp(ep[i + 1], f - i)


## 윗면 가장자리 꺾은선(윗면 3×3 점과 같은 경계선 — 틈 없음)
func _edge_pts(c0: Vector3, c1: Vector3, y: float) -> Array:
	var out := []
	for i in S + 1:
		out.append(disp(c0.lerp(c1, float(i) / S) + Vector3(0, y, 0)))
	return out


## 꺾은선 점마다 바깥 법선(편 경계선 — 이웃 칸과 같은 값이라 비스듬한 절벽이 칸마다 명암이 튀지 않는다)
func _edge_normals(c0: Vector3, c1: Vector3, n: Vector3) -> Array:
	var out := []
	for i in S + 1:
		var p := c0.lerp(c1, float(i) / S)
		var v: Vector2 = contour.normal(roundi(p.x * S), roundi(p.z * S))
		out.append(Vector3(v.x, 0, v.y) if v != Vector2.ZERO and v.dot(Vector2(n.x, n.z)) > 0.1 else n)
	return out


func _rock(c: Vector2i, c0: Vector3, c1: Vector3, n: Vector3, y0: float, y1: float, o: Vector2i) -> void:
	var rnd := RandomNumberGenerator.new()
	rnd.seed = hash(Vector3i(c.x, c.y, o.x * 3 + o.y))
	var tk := top_key(c)
	var ep := _edge_pts(c0, c1, y1)
	var p0: Vector3 = ep[0]
	var p1: Vector3 = ep[S]
	# 바위 면(2026-12-20 — 최적화): 평평한 면 한 장(윗면 가장자리 꺾은선을 따라)에 셰이더가 바위 덩이 밭 둔덕을 화소마다 계산해 음영(ruin_terrain relief).
	# 전에는 덩이 밭을 그물로 세워(면마다 8 × 높이/0.125 격자) sunken_ruin 삼각형 23만(물 거울에 한 번 더)이었다 — 모양은 같고 삼각형은 면마다 2×S.
	# UV.x = 평면 번호(같은 평면이면 옆 칸도 같은 덩이 밭 — 이음 없음)
	# (2026-12-22: 평면 번호 = 단 높이 — 비스듬한 절벽은 칸마다 평면이 달라 바위 덩이가 칸 폭으로 끊겼다)
	var pid := Vector2(float(posmod(roundi(y1 * 4.0) * 7 + 3, 997)), 0.0)
	var en := _edge_normals(c0, c1, n)
	var cb := _shade(y0, y0, y1)
	var ct := _shade(y1, y0, y1)
	for i in S:
		var a: Vector3 = ep[i]
		var b: Vector3 = ep[i + 1]
		_wall_quad("rock", a, b, y0, en[i], en[i + 1], cb, ct, pid)
	if absf(n.x) > 0.5:  # 벌린 옆면의 두 끝막이 — 옆 칸 높이가 다르면 틈으로 배경이 비쳤다
		for i: int in [0, S]:
			var t: Vector3 = ep[i]
			var nn := (en[i] as Vector3).normalized()
			var foot := Vector3(t.x, y0, t.z)
			var o2 := clampf((y1 - y0) * 0.24, 0.0, 0.3)
			_tri("rock", t, foot, foot + Vector3(n.x * maxf(o2 * absf(nn.x), o2 * 0.7), 0, 0), Vector3(0, 0, 1), ct, cb, cb, pid, pid, pid)
	var along := (c1 - c0).normalized()
	# 풀 턱(2026-12-20 다시 — 고른 0.12 띠가 돌벽 위에 덮어씌운 판처럼 보였다): 가장자리를 6토막으로, 꼭짓점마다 세계 위치 잡음으로
	# 내밂 0.06~0.14·늘어짐 0.06~0.24(옆 칸과 같은 자리 = 같은 값 — 이음 없음), 턱 밑 바위에 그늘 띠(내민 풀이 드리움)
	if tk in ["grass", "grass_dry", "moss"]:
		var K := 6
		var lp: Array = []
		for k in K + 1:
			var q := _along(ep, float(k) / K)
			var h := _h01(roundi(q.x * 64.0), roundi(q.z * 64.0), 77)
			lp.append([q, 0.07 + 0.05 * h, 0.06 + 0.15 * fmod(h * 7.13, 1.0), _along(en, float(k) / K).normalized()])
		var dc := Color.WHITE.darkened(0.35)
		var sh := Color(0.0, 0.0, 0.0, 0.0)
		for k in K:
			var a: Vector3 = lp[k][0]
			var b: Vector3 = lp[k + 1][0]
			var na: Vector3 = lp[k][3]
			var nb: Vector3 = lp[k + 1][3]
			var la := a + na * float(lp[k][1])
			var lb := b + nb * float(lp[k + 1][1])
			var da := la - Vector3(0, float(lp[k][2]), 0)
			var db := lb - Vector3(0, float(lp[k + 1][2]), 0)
			_quad1(tk, a, b, lb, la, Vector3.UP, Color.WHITE)
			_quad(tk, la, lb, db, da, na + nb, [Color.WHITE, Color.WHITE, dc, dc])
			# 그늘 띠: 늘어진 풀 끝 밑 바위면에 어두운 줄(아래로 사라짐) — 바위 판보다 살짝 앞
			var sa := a + na * 0.03 - Vector3(0, float(lp[k][2]), 0)
			var sb := b + nb * 0.03 - Vector3(0, float(lp[k + 1][2]), 0)
			_quad("shade", sa, sb, sb - Vector3(0, 0.22, 0), sa - Vector3(0, 0.22, 0), na + nb, [Color(0, 0, 0, 0.42), Color(0, 0, 0, 0.42), sh, sh])
	# 담쟁이(높은 벽 몇 곳)
	if y1 - y0 >= 2.0 and rnd.randf() < 0.14:
		var hp := p0.lerp(p1, rnd.randf_range(0.2, 0.8)) + n * 0.2
		_ivy(hp, along, n, y1, rnd.randf_range(1.0, minf(3.0, y1 - y0)), rnd)


## 쌓은 돌 벽 한 칸 면(2026-12-20 다시 — 칸마다 돌을 새로 놓아 칸 경계마다 모든 단에 세로 이음이 생겨 벽을 가르는 긴 실선이 되었다):
## 단은 세계 높이 0.5 격자, 돌 경계는 세계 위치 수열(단마다 엇갈림) — 한 돌이 칸 경계를 넘으면 두 조각이 틈 없이 이어진다.
## 틈 = 진짜 돌 경계만, 가로 1도트(1/32)·세로 1줄(1/20). 돌 겉은 줄눈 없는 ashlar(겉 그림 줄눈이 상자 틈과 어긋나 두 겹 선이었다).
func _masonry(c: Vector2i, c0: Vector3, c1: Vector3, n: Vector3, y0: float, y1: float, o: Vector2i) -> void:
	var rnd := RandomNumberGenerator.new()
	rnd.seed = hash(Vector3i(c.x, c.y, o.x * 5 + o.y))
	_quad1("masonry", Vector3(c0.x, y0, c0.z), Vector3(c1.x, y0, c1.z), Vector3(c1.x, y1, c1.z), Vector3(c0.x, y1, c0.z), n, Color(0.56, 0.57, 0.58))  # 뒤판 = 줄눈: 돌보다 한 단계만 어둡게(2026-12-20 — 0.3은 검은 실선)
	var along := (c1 - c0).normalized()
	var bas := Basis(along, Vector3.UP, n)
	var plane := roundi(c0.dot(n) * 4.0) * 16 + roundi(n.x + 1.0) + roundi(n.z + 1.0) * 3
	var s0 := c0.dot(along)
	for course: Array in wall_courses(y0, y1):
		var yb: float = course[0]
		var yt: float = course[1]
		var r: int = course[2]
		var gb := 0.025 if yb > y0 + 0.01 else 0.0
		var gt := 0.025 if yt < y1 - 0.01 else 0.0
		for blk: Array in course_blocks(r, plane, s0, s0 + 1.0, 0.8, 0.125):
			var t0: float = blk[0] - s0
			var t1: float = blk[1] - s0
			var h: float = blk[2]
			if h < 0.04:
				continue  # 빠진 돌
			var pro := fmod(h * 7.31, 1.0) * 0.04
			var ctr := c0.lerp(c1, (t0 + t1) * 0.5) + n * (pro * 0.5 + 0.04)
			ctr.y = (yb + gb + yt - gt) * 0.5
			var shade := _shade((yb + yt) * 0.5, y0, y1).darkened(fmod(h * 3.17, 1.0) * 0.12)
			_box("ashlar", ctr, Vector3((t1 - t0) * 0.5, (yt - gt - yb - gb) * 0.5, 0.05 + pro * 0.5), bas, shade, "block_top")
	# 갓돌(같은 방식 — 세계 위치 수열, 칸 경계에서 끊기지 않음)
	if not _stairs.has(c) and y1 - y0 >= 0.9 and grid.in_bounds(c) and not grid.has_flag(c, "wall"):
		for blk: Array in course_blocks(-7, plane, s0, s0 + 1.0, 0.6, 0.12):
			var h: float = blk[2]
			if h < 0.12:
				continue
			var ctr := c0.lerp(c1, (blk[0] + blk[1]) * 0.5 - s0) - n * 0.1
			ctr.y = y1 + 0.06
			_box("masonry", ctr, Vector3((blk[1] - blk[0]) * 0.5, 0.07, 0.2), bas, Color.WHITE, "block_top")
	if y1 - y0 >= 1.5 and rnd.randf() < 0.12:
		var hp := c0.lerp(c1, rnd.randf_range(0.2, 0.8)) + n * 0.15
		_ivy(hp, along, n, y1, rnd.randf_range(0.8, minf(2.5, y1 - y0)), rnd)


## 벽 단(세계 높이 0.5 격자): [[아래, 위, 단 번호], ...] — 0.2 미만 토막은 옆 단에 붙인다
static func wall_courses(y0: float, y1: float) -> Array:
	var out: Array = []
	var y := y0
	while y < y1 - 0.001:
		var r := floori(y * 2.0 + 0.001)
		var top := minf(y1, float(r + 1) * 0.5)
		if y1 - top < 0.2:
			top = y1
		if top - y < 0.2 and not out.is_empty():
			out[-1][1] = top
		else:
			out.append([y, top, r])
		y = top
	return out


## 한 단의 돌 경계(세계 위치 수열 — 같은 단·같은 면이면 어느 칸에서 재도 같다): [a, b] 안 조각 [[시작, 끝, 돌 잡음 0~1], ...].
## 진짜 돌 경계는 가로 1도트(1/32) 틈, 칸 경계에서 자른 쪽은 틈 없음.
static func course_blocks(r: int, plane: int, a: float, b: float, w: float, jit: float) -> Array:
	var off := _h01(r, plane, 0) * w
	var out: Array = []
	var k := floori((a - off) / w) - 1
	while true:
		var e0 := off + float(k) * w + (_h01(r, plane, k + 1000) - 0.5) * 2.0 * jit
		var e1 := off + float(k + 1) * w + (_h01(r, plane, k + 1001) - 0.5) * 2.0 * jit
		if e0 >= b:
			break
		var p0 := maxf(a, e0 + (0.016 if e0 >= a else 0.0))
		var p1 := minf(b, e1 - (0.016 if e1 <= b else 0.0))
		if p1 - p0 > 0.003:
			out.append([p0, p1, _h01(r, plane, k), e0, e1])
		k += 1
	return out


static func _h01(a: int, b: int, c: int) -> float:
	return float(hash(Vector3i(a, b, c)) % 100003) / 100003.0


## 계단(2026-12-20 다시 — 단마다 칸 뒤끝까지 상자를 겹쳐 옆면이 같은 평면에서 다른 색으로 겹쳐 깜빡이고, 디딤판·챌판 명암이 같아
## 텍스처를 덮어씌운 덩어리로 보였다): 단 높이 0.5(10줄), 디딤판(판석, 빛) + 앞 모서리 1도트 빛 테, 챌판(그늘), 옆면은 제 단 구간만
## 이웃 절벽과 같은 돌(쌓은 돌 칸 = ashlar, 바위 칸 = rock)로 — 절벽에 깎아 낸 계단으로 읽힌다
func _stair(c: Vector2i) -> void:
	var o: Vector2i = _stairs[c]
	var lo := floor_h(c)
	var hi := top_h(c)
	var steps := maxi(1, roundi((hi - lo) * 2.0))
	var low_dir := Vector3(o.x, 0, o.y)
	var side := Vector3(-low_dir.z, 0, low_dir.x)
	var ctr := Vector3(c.x + 0.5, 0, c.y + 0.5)
	var side_key := "ashlar" if cliff_kind(c) == "m" else "rock"
	var tread_key := "block_top" if cliff_kind(c) == "m" else "rock_top"  # 바위에 깎은 계단은 바위 윗면, 쌓은 돌 계단은 다듬은 돌(판석은 밝아 떠 보였다)
	var w := 0.5
	for k in steps:
		var y_prev := lo + (hi - lo) * float(k) / steps
		var ytop := lo + (hi - lo) * float(k + 1) / steps
		var d0 := 0.5 - float(k) / steps         # 이 단 앞(낮은 쪽)
		var d1 := 0.5 - float(k + 1) / steps     # 이 단 뒤(다음 단 앞)
		var f := ctr + low_dir * d0
		var b := ctr + low_dir * d1
		var side_view := o.x != 0  # 동서 계단: 남쪽 카메라에서 디딤판이 세로 띠, 챌판은 안 보임 — 옆모습(남쪽 옆면)이 계단을 말한다
		var shade := 0.74 if side_view else (0.72 + 0.12 * float(k + 1) / steps)  # 디딤판(동서는 담 갓돌과 같은 한 색 — 단마다 밝기가 달라 세로 띠 무늬가 되었다)
		var tc := Color.WHITE * shade
		tc.a = 1.0
		var nose := 0.045
		var fn := ctr + low_dir * (d0 - nose)
		# 디딤판(앞 모서리 빛 테 + 나머지)
		_quad1(tread_key, _yv(f - side * w, ytop), _yv(f + side * w, ytop), _yv(fn + side * w, ytop), _yv(fn - side * w, ytop), Vector3.UP, tc if side_view else tc.lightened(0.22))
		# 디딤판 안쪽 끝: 다음 챌판 밑 그늘 띠(맨 위 단은 없음) — 단과 단이 만나는 안쪽 모서리를 깊게
		var bk := ctr + low_dir * (d1 + 0.07) if k < steps - 1 and not side_view else b  # 동서 계단은 안쪽 그늘 띠 없음(세로 줄이 됨)
		_quad1(tread_key, _yv(fn - side * w, ytop), _yv(fn + side * w, ytop), _yv(bk + side * w, ytop), _yv(bk - side * w, ytop), Vector3.UP, tc)
		if k < steps - 1 and not side_view:
			_quad1(tread_key, _yv(bk - side * w, ytop), _yv(bk + side * w, ytop), _yv(b + side * w, ytop), _yv(b - side * w, ytop), Vector3.UP, tc.darkened(0.3))
		# 챌판(낮은 쪽을 봄 — 셰이더가 해 방향으로 이미 어둡게 하므로 조금만 더: 0.42는 거의 검정이었다)
		_quad1(side_key, _yv(f - side * w, y_prev), _yv(f + side * w, y_prev), _yv(f + side * w, ytop), _yv(f - side * w, ytop), low_dir, Color.WHITE.darkened(0.16))
		# 옆면 두 쪽: 제 단 구간[d1, d0]만, 바닥부터 이 단 높이까지
		var sc := _shade(ytop, lo, hi).darkened(0.12 if side_key == "ashlar" else 0.3)  # 바위 계단 옆: 절벽(볼록 면 음영·골 그늘)과 같은 어둡기 — 평평한 면이라 밝게 떴다
		for sg: float in [-1.0, 1.0]:
			var sn := side * sg
			_quad1(side_key, _yv(f + sn * w, lo), _yv(b + sn * w, lo), _yv(b + sn * w, ytop - 0.05), _yv(f + sn * w, ytop - 0.05), sn, sc)
			# 옆모습 단 모서리: 디딤판 끝 두께(1줄 빛) — 옆에서 단이 한 단씩 읽힌다
			_quad1(side_key, _yv(f + sn * w, ytop - 0.05), _yv(b + sn * w, ytop - 0.05), _yv(b + sn * w, ytop), _yv(f + sn * w, ytop), sn, sc.lightened(0.25))


static func _yv(p: Vector3, y: float) -> Vector3:
	return Vector3(p.x, y, p.z)

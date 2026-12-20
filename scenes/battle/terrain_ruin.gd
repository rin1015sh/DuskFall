extends "res://scenes/battle/ruin_mesh.gd"
## 유적 지형(맵 `art.terrain: "ruin"`, 2026-12-19 — 유적 실험실 견본 6을 게임 그리기 계층으로, tools/style_lab/ruin/ruin_terrain.gd에서 옮김).
## 규칙 칸 높이는 그대로(윗면은 칸 높이에 평평), 그림만 격자가 아니게:
## - 윗면: 칸을 3×3으로 나눠 공유 잡음으로 가로 흔듦 + 볼록·오목 모서리 깎기 + 높은 이웃 밑 그늘(정점 색) + 다른 재질 이웃 쪽 가장자리를 풀 밑깔개와 덩이 모양으로 섞음.
## - 절벽(높이 차가 있는 칸 경계): 바위(n) = 쪼개진 세로 바위 기둥(판 2~3개, 앞뒤 들쭉·깎은 윗 모서리·중간 턱 이끼), 쌓은 돌(m) = 크게 다듬은 돌 + 갓돌.
##   종류는 맵 `art.ruin_cliff`(줄마다 n·m 글자) → 없으면 윗면 재질이 박석·판석이면 쌓은 돌.
## - 계단: 맵 `art.ruin_stairs` [[x, y, "<"|">"|"^"|"v"(오르는 쪽)], ...] — 칸 높이 = 높은 쪽, 그림은 낮은 이웃까지 돌계단(규칙은 오르기 지점 flags climb).
## - 맵 밖은 OUT_DROP만큼 낮은 낭떠러지(가장자리 절벽 면).
## 재질 = 키트 바닥 id → 유적 재질 키(FLOOR_KEYS, 맵 `art.ruin_floor`가 덮어씀), 그림 assets/ruin_tex(tools/style_lab/ruin/make_ruin_textures.py --out assets/ruin_tex).
## 덩어리마다 재질 키별 그물을 만들어 map_chunks가 "rt_<키>" 그물 칸에 넣는다(재질 셰이더 ruin_terrain.gdshader).

const V := preload("res://scenes/battle/view3d.gd")
const TEX_DIR := "res://assets/ruin_tex/"
const S := 3
const AMP := 0.18
const CORNER := 0.3
const OUT_DROP := 4.0
const TOP_KEYS: Array[String] = ["grass", "grass_dry", "dirt", "cobble", "flag", "moss", "rock_top", "sand"]
const FLOOR_KEYS := {"ground_grass": "grass", "ground_meadow": "grass", "ground_thicket": "grass", "ground_hardpan": "grass_dry",
	"floor_dirt": "dirt", "ground_mud": "dirt", "ground_ash": "dirt", "floor_cobble": "cobble", "floor_flag": "flag", "floor_brick": "flag",
	"floor_old": "flag", "room_wood": "flag", "ground_rock": "rock_top", "floor_wet": "moss", "ground_sand": "sand",
	"street_gravel": "rock_top", "ground_forest": "moss", "ground_redsoil": "dirt", "floor_stained": "flag", "floor_cracked": "flag"}
const BUILT := ["flag", "cobble"]
const CARD_KEYS := ["ivy", "leaves_red", "leaves_green", "leaves_dark", "fern"]  # 그림 UV 판(잎·담쟁이)
const LOW_DIR := {"^": Vector2i(0, 1), "v": Vector2i(0, -1), "<": Vector2i(1, 0), ">": Vector2i(-1, 0)}

var mv
var grid: Node
var _nx := FastNoiseLite.new()
var _nz := FastNoiseLite.new()
var _stairs := {}  # 칸 → 낮은 쪽 방향
var _cliff_rows: Array = []
var _floor_over: Dictionary = {}
var _out_h := -OUT_DROP
var _key_memo := {}
var _rigid_memo := {}  # 칸 → 흔들지 않음(쌓은 돌·계단)
var _pr := Rect2i()  # 덩어리 미리 계산 사각형(덩어리 + 2칸) — 높이·재질 번호·표시(1 안, 2 계단, 4 흔들지 않음)
var _pfh := PackedFloat32Array()
var _pkey := PackedInt32Array()
var _pflag := PackedByteArray()
var _key_ids := {}
var _disp_memo := {}  # 1/S 격자점 → 흔들기 어긋남(덩어리 하나 짓는 동안 — 이웃 칸이 같은 점을 또 계산하던 것, 2026-12-19 큰 맵 4단계)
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
	_nx.seed = 7
	_nz.seed = 19
	_nx.frequency = 0.9
	_nz.frequency = 0.9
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
	for k: String in TOP_KEYS:
		out.append(k)
		out.append(k + "_blend")
	out.append_array(["rock", "masonry", "ashlar", "block_top", "ivy", "carved", "void", "bark", "leaves_red", "leaves_green", "leaves_dark", "fern"])
	return out


## 재질 키 → 셰이더 재질(map_view가 한 번 만들어 rt_<키>로 둔다)
static func make_mat(key: String, shader: Shader) -> ShaderMaterial:
	var m := ShaderMaterial.new()
	m.shader = shader
	var base := key.trim_suffix("_blend")
	var tex: Texture2D = load(TEX_DIR + base + ".png")
	m.set_shader_parameter("tex", tex)
	m.set_shader_parameter("tex_units", maxf(1.0, tex.get_width() / 32.0))  # 32도트 = 1칸(바닥 256 = 8칸, 2026-12-19)
	m.set_shader_parameter("edge_blend", key.ends_with("_blend"))
	m.set_shader_parameter("uv_mode", 1 if base in CARD_KEYS else 0)
	m.set_shader_parameter("cutaway", base in ["rock", "masonry", "ashlar", "block_top", "carved"])
	m.set_shader_parameter("gain", 1.25 if base.begins_with("leaves") or base == "fern" else 1.0)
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
	elif grid.has_flag(c, "wall"):
		k = "moss" if is_rock(c) and int(_rock_d[c]) >= 2 else "rock_top"
	else:
		var fid: String = mv._floor_id(c)
		k = String(_floor_over.get(fid, FLOOR_KEYS.get(fid, "")))
		if k == "":
			k = "grass" if fid.contains("grass") or fid.contains("meadow") else ("dirt" if fid.contains("dirt") or fid.contains("mud") else "flag")
	_key_memo[c] = k
	return k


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


# ── 흔들기 ─────────────────────────────────────────
func _rigid_cell(c: Vector2i) -> bool:
	if _rigid_memo.has(c):
		return _rigid_memo[c]
	var v: bool = grid.in_bounds(c) and (cliff_kind(c) == "m" or _stairs.has(c))
	_rigid_memo[c] = v
	return v


func _prep(rect: Rect2i) -> void:
	_pr = rect
	var n := rect.size.x * rect.size.y
	_pfh.resize(n)
	_pkey.resize(n)
	_pflag.resize(n)
	var i := 0
	for cy in range(rect.position.y, rect.end.y):
		for cx in range(rect.position.x, rect.end.x):
			var c := Vector2i(cx, cy)
			var f := 0
			if grid.in_bounds(c):
				f = 1
				if _stairs.has(c):
					f |= 2
				if _rigid_cell(c):
					f |= 4
				var k := top_key(c)
				if not _key_ids.has(k):
					_key_ids[k] = _key_ids.size()
				_pkey[i] = _key_ids[k]
				_pfh[i] = floor_h(c)
			_pflag[i] = f
			i += 1


func _pi(cx: int, cz: int) -> int:
	if cx < _pr.position.x or cz < _pr.position.y or cx >= _pr.end.x or cz >= _pr.end.y:
		return -1
	return (cz - _pr.position.y) * _pr.size.x + (cx - _pr.position.x)


func _rigid(p: Vector3) -> bool:
	var x0 := floori(p.x)
	var x1 := x0
	var z0 := floori(p.z)
	var z1 := z0
	if absf(p.x - roundf(p.x)) < 0.01:
		x1 = roundi(p.x)
		x0 = x1 - 1
	if absf(p.z - roundf(p.z)) < 0.01:
		z1 = roundi(p.z)
		z0 = z1 - 1
	for cz in range(z0, z1 + 1):
		for cx in range(x0, x1 + 1):
			var i := _pi(cx, cz)
			if (_pflag[i] & 4 != 0) if i >= 0 else _rigid_cell(Vector2i(cx, cz)):
				return true
	return false


## 점을 둘러싼 칸(1·2·4개)이 높이·재질이 모두 같으면 흔들지 않는다 — 평평한 한 재질 안의 흔들기는 안 보인다(세계 좌표 그림).
## 덕분에 넓은 평지 칸은 네모 하나로 그린다(_uniform9 — 큰 맵 짓기 시간, 2026-12-19)
func _same_around(p: Vector3) -> bool:
	var x0 := floori(p.x)
	var x1 := x0
	var z0 := floori(p.z)
	var z1 := z0
	if absf(p.x - roundf(p.x)) < 0.01:
		x1 = roundi(p.x)
		x0 = x1 - 1
	if absf(p.z - roundf(p.z)) < 0.01:
		z1 = roundi(p.z)
		z0 = z1 - 1
	var i0 := _pi(x0, z0)
	var i1 := _pi(x1, z1)
	if i0 >= 0 and i1 >= 0:
		if _pflag[i0] & 3 != 1:
			return false
		for cz in range(z0, z1 + 1):
			for cx in range(x0, x1 + 1):
				var i := _pi(cx, cz)
				if _pflag[i] & 3 != 1 or _pfh[i] != _pfh[i0] or _pkey[i] != _pkey[i0]:
					return false
		return true
	var c0 := Vector2i(x0, z0)
	if not grid.in_bounds(c0) or _stairs.has(c0):
		return false
	var h := floor_h(c0)
	var k := top_key(c0)
	for cz in range(z0, z1 + 1):
		for cx in range(x0, x1 + 1):
			var c := Vector2i(cx, cz)
			if not grid.in_bounds(c) or _stairs.has(c) or floor_h(c) != h or top_key(c) != k:
				return false
	return true


## 네 꼭짓점 모두 봐야 한다(2026-12-20): 두 대각 꼭짓점만 보면 계단꼴 절벽 곁 칸의 다른 두 꼭짓점이 이웃 칸에서는 깎여(_round_corner)
## 안 깎인 네모와 사이에 가는 세모 틈이 나 배경(검정)이 비쳤다 — 절벽 마루·발치의 검은 화살촉
func _uniform9(c: Vector2i) -> bool:
	return _same_around(Vector3(c.x + 1.0, 0, c.y + 1.0)) and _same_around(Vector3(c.x, 0, c.y)) \
		and _same_around(Vector3(c.x + 1.0, 0, c.y)) and _same_around(Vector3(c.x, 0, c.y + 1.0))


func disp(p: Vector3) -> Vector3:
	var fx := p.x * S
	var fz := p.z * S
	var on := absf(fx - roundf(fx)) < 0.003 and absf(fz - roundf(fz)) < 0.003
	var k := Vector2i(roundi(fx), roundi(fz))
	if on and _disp_memo.has(k):
		return p + (_disp_memo[k] as Vector3)
	var o := Vector3.ZERO
	if not _rigid(p) and not _same_around(p):
		o = _round_corner(p) + Vector3(_nx.get_noise_2d(p.x, p.z), 0, _nz.get_noise_2d(p.x, p.z)) * AMP
	if on:
		_disp_memo[k] = o
	return p + o


## 격자 꼭짓점 둘레 네 칸 중 가장 높은 칸이 하나면(볼록) 그 칸 안쪽으로, 셋이면(오목) 낮은 칸 쪽으로 당겨 모서리를 깎는다
func _round_corner(p: Vector3) -> Vector3:
	if absf(p.x - roundf(p.x)) > 0.01 or absf(p.z - roundf(p.z)) > 0.01:
		return Vector3.ZERO
	var gx := roundi(p.x)
	var gz := roundi(p.z)
	var cells := [Vector2i(gx - 1, gz - 1), Vector2i(gx, gz - 1), Vector2i(gx - 1, gz), Vector2i(gx, gz)]
	var hs := []
	var top := -INF
	for c: Vector2i in cells:
		var hh := floor_h(c)
		hs.append(hh)
		top = maxf(top, hh)
	var hi := []
	var lo := []
	for i in 4:
		if is_equal_approx(float(hs[i]), top):
			hi.append(i)
		else:
			lo.append(i)
	var dirs := [Vector3(-1, 0, -1), Vector3(1, 0, -1), Vector3(-1, 0, 1), Vector3(1, 0, 1)]
	if hi.size() == 1:
		return dirs[hi[0]] * CORNER
	if hi.size() == 3:
		return dirs[lo[0]] * CORNER
	return Vector3.ZERO


## 덩어리 rect의 그물: {재질 키: ArrayMesh}
func build_chunk(rect: Rect2i) -> Dictionary:
	_tools = {}
	_disp_memo = {}
	_rigid_memo = {}
	_prep(rect.grow(2))
	for cy in range(rect.position.y, rect.end.y):
		for cx in range(rect.position.x, rect.end.x):
			var c := Vector2i(cx, cy)
			if _skip(c):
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
	if not any and _uniform9(c):
		var w := Color.WHITE
		_quad(key, Vector3(c.x, hc, c.y), Vector3(c.x + 1, hc, c.y), Vector3(c.x + 1, hc, c.y + 1), Vector3(c.x, hc, c.y + 1), Vector3.UP, [w, w, w, w])
		return
	if any:
		# 밑깔개는 제 높이, 사라지는 겹을 살짝 올린다(2026-12-20): 밑깔개를 내리면(−0.005) 안 사라지는 이웃과 화면에서 1화소 틈이 나 배경이 비쳤다
		_top_quads(c, hc, under_key(under), [false, false, false, false, false, false, false, false])
	_top_quads(c, hc + (0.004 if any else 0.0), key + ("_blend" if any else ""), fade)


## 재질 겹 순서: 위 겹(큰 수)만 맞닿은 변에서 덩이 모양으로 사라지고 아래 겹이 밑에서 이어진다 — 둘 다 사라지면
## 서로 밑깔개가 칸 경계에서 곧은 줄로 맞물렸다(2026-12-20)
const LAYER_RANK := {"grass": 0, "sand": 0, "grass_dry": 1, "moss": 2, "dirt": 3, "rock_top": 4, "cobble": 5, "flag": 6}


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


func _top_quads(c: Vector2i, hc: float, key: String, fade: Array) -> void:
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
			_quad(key, a[0], b[0], cc[0], d[0], Vector3.UP, [a[1], b[1], cc[1], d[1]])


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
		if o == Vector2i(0, -1) and grid.in_bounds(n):
			continue  # 북쪽을 보는 면은 카메라에서 안 보인다
		var c0 := Vector3(c.x + (e[1] as Vector2).x, 0, c.y + (e[1] as Vector2).y)
		var c1 := Vector3(c.x + (e[2] as Vector2).x, 0, c.y + (e[2] as Vector2).y)
		if cliff_kind(c) == "m":
			_masonry(c, c0, c1, e[3], nh, top, o)
		else:
			_rock(c, c0, c1, e[3], nh, top, o)


func _shade(y: float, y0: float, y1: float) -> Color:
	var f := clampf((y - y0) / maxf(1.5, y1 - y0), 0.0, 1.0)
	return Color.WHITE.darkened(0.3 * (1.0 - f))


## 꺾은선 위 t(0~1) 자리 — 바위 기둥이 윗면 가장자리를 따라 선다(뒤 판이 기둥 앞으로 비어져 나오지 않게)
func _along(ep: Array, t: float) -> Vector3:
	var f := clampf(t, 0.0, 1.0) * S
	var i := mini(floori(f), S - 1)
	return (ep[i] as Vector3).lerp(ep[i + 1], f - i)


## 윗면 가장자리 꺾은선(윗면 3×3 점과 같은 흔들림 — 틈 없음)
func _edge_pts(c0: Vector3, c1: Vector3, y: float) -> Array:
	var out := []
	for i in S + 1:
		out.append(disp(c0.lerp(c1, float(i) / S) + Vector3(0, y, 0)))
	return out


func _rock(c: Vector2i, c0: Vector3, c1: Vector3, n: Vector3, y0: float, y1: float, o: Vector2i) -> void:
	var rnd := RandomNumberGenerator.new()
	rnd.seed = hash(Vector3i(c.x, c.y, o.x * 3 + o.y))
	var along := (c1 - c0).normalized()
	var tk := top_key(c)
	# 뒤 판(틈 그늘) — 윗면 가장자리 꺾은선을 따라 아래로
	var ep := _edge_pts(c0, c1, y1)
	var dk := Color(0.62, 0.62, 0.64)  # 판 틈 뒤판: 0.5는 틈이 검은 실선(2026-12-20)
	for i in S:
		var a: Vector3 = ep[i]
		var b: Vector3 = ep[i + 1]
		_quad1("rock", Vector3(a.x, y0, a.z) - n * 0.02, Vector3(b.x, y0, b.z) - n * 0.02, b - n * 0.02, a - n * 0.02, n, dk)
	var p0: Vector3 = ep[0]
	var p1: Vector3 = ep[S]
	# 판 나누기(2026-12-20): 세계 위치 수열(course_blocks) — 칸마다 0에서 새로 자르면 칸 경계마다 틈(세로 검은 실선)이 생겼다.
	# 판 하나의 내밂·턱·마디는 판 잡음으로 정해 칸 경계에서 잘린 두 조각이 같은 판으로 이어진다.
	var plane := roundi(c0.dot(n) * 4.0) * 16 + roundi(n.x + 1.0) + roundi(n.z + 1.0) * 3
	var s0 := c0.dot(along)
	# 바위 면(2026-12-20 다시 — 평평한 판 + 판 사이 틈·모따기는 상자 더미와 세로 선, 판 × 단 격자는 고른 베개 더미로 읽혔다):
	# 면 위 세계 좌표(따라 s, 높이 y)에 흩은 바위 덩이(크기·높이 제각각 둥근 둔덕)의 가장 높은 값 = 내밂.
	# 두 덩이가 만나는 곳은 저절로 비뚤비뚤한 골(금), 덩이 없는 곳은 얕은 틈. 매끈한 법선 → 셰이더 해 음영이 덩이 위·왼을 밝게, 골·밑동을 어둡게.
	# 같은 평면이면 옆 칸도 같은 덩이 밭(이음 없음), 꺾이는 모서리·윗면 가장자리에서는 얕은 깊이 e로 모인다.
	var dir := Vector2i(roundi(along.x), roundi(along.z))
	var cont0 := _face_cont(c, o, -dir, y1)
	var cont1 := _face_cont(c, o, dir, y1)
	var e := 0.02
	var nu := 8
	var nv := maxi(2, ceili((y1 - y0) / 0.125))
	var tb := boulder_table(plane, s0, s0 + 1.0, y0, y1)
	var qs := []
	for i in nu + 1:
		qs.append(_along(ep, float(i) / nu))
	var pts := []
	var cols := []
	for j in nv + 1:
		var y := lerpf(y1, y0, float(j) / nv)
		var row := []
		var crow := []
		var ft := _round01((y1 - y) / 0.09)
		for i in nu + 1:
			var u := float(i) / nu
			var fe := 1.0
			if not cont0:
				fe = minf(fe, _round01(u / 0.16))
			if not cont1:
				fe = minf(fe, _round01((1.0 - u) / 0.16))
			var bd := boulder_at(tb, s0 + u, y) * ft * fe
			var q: Vector3 = qs[i]
			row.append(Vector3(q.x, y, q.z) + n * (e + bd))
			crow.append(_shade(y, y0, y1) * (0.7 + 0.3 * clampf(bd / 0.14, 0.0, 1.0)))
		pts.append(row)
		cols.append(crow)
	_grid_sm("rock_g", pts, cols, n)
	# 윗면 가장자리와 면 위 끝 사이(깊이 e) 메움 — 위를 봄
	if not tk in ["grass", "grass_dry", "moss"]:  # 풀 윗면은 풀 턱이 덮음(같은 높이 두 겹 = 깜박이는 밝은 실선)
		_quad1(tk, p0, p1, p1 + n * e, p0 + n * e, Vector3.UP, Color.WHITE.darkened(0.1))
	# 풀 턱(2026-12-20 다시 — 고른 0.12 띠가 돌벽 위에 덮어씌운 판처럼 보였다): 가장자리를 6토막으로, 꼭짓점마다 세계 위치 잡음으로
	# 내밂 0.06~0.14·늘어짐 0.06~0.24(옆 칸과 같은 자리 = 같은 값 — 이음 없음), 턱 밑 바위에 그늘 띠(내민 풀이 드리움)
	if tk in ["grass", "grass_dry", "moss"]:
		var K := 6
		var lp: Array = []
		for k in K + 1:
			var q := _along(ep, float(k) / K)
			var h := _h01(roundi(q.x * 64.0), roundi(q.z * 64.0), 77)
			lp.append([q, 0.06 + 0.08 * h, 0.06 + 0.18 * fmod(h * 7.13, 1.0)])
		var dc := Color.WHITE.darkened(0.35)
		var sh := Color(0.0, 0.0, 0.0, 0.0)
		for k in K:
			var a: Vector3 = lp[k][0]
			var b: Vector3 = lp[k + 1][0]
			var la := a + n * float(lp[k][1])
			var lb := b + n * float(lp[k + 1][1])
			var da := la - Vector3(0, float(lp[k][2]), 0)
			var db := lb - Vector3(0, float(lp[k + 1][2]), 0)
			_quad1(tk, a, b, lb, la, Vector3.UP, Color.WHITE)
			_quad(tk, la, lb, db, da, n, [Color.WHITE, Color.WHITE, dc, dc])
			# 그늘 띠: 늘어진 풀 끝 밑 바위면에 어두운 줄(아래로 사라짐) — 바위 판보다 살짝 앞
			var sa := a + n * 0.17 - Vector3(0, float(lp[k][2]), 0)
			var sb := b + n * 0.17 - Vector3(0, float(lp[k + 1][2]), 0)
			_quad("shade", sa, sb, sb - Vector3(0, 0.22, 0), sa - Vector3(0, 0.22, 0), n, [Color(0, 0, 0, 0.42), Color(0, 0, 0, 0.42), sh, sh])
	# 담쟁이(높은 벽 몇 곳)
	if y1 - y0 >= 2.0 and rnd.randf() < 0.14:
		var hp := p0.lerp(p1, rnd.randf_range(0.2, 0.8)) + n * 0.2
		var ln := rnd.randf_range(1.0, minf(3.0, y1 - y0))
		var k := 0.0
		while k < ln:
			var pc := Vector3(hp.x, y1 - 0.25 - k, hp.z) + along * rnd.randf_range(-0.12, 0.12)
			_card("ivy", pc, along * 0.42, Vector3.UP * 0.36, n)
			k += 0.42


## 바위 덩이 밭(평면마다): 격자(따라 0.62 × 높이 0.5)마다 덩이 하나 — 가운데 흔들림·반지름·높이를 세계 위치 해시로(칸이 달라도 같은 덩이).
## 값 = 이웃 덩이 둔덕(1 − r⁴ 모양 — 가장자리 기울기 또렷, 꼭대기 넓게) 중 가장 높은 것. 면마다 둘레 격자 표를 한 번 만들어 쓴다(짓기 시간)
const BOULD_W := 0.62
const BOULD_H := 0.5


static func boulder_table(plane: int, s_lo: float, s_hi: float, y_lo: float, y_hi: float) -> Dictionary:
	var ci0 := floori(s_lo / BOULD_W) - 1
	var ci1 := floori(s_hi / BOULD_W) + 1
	var cj0 := floori(y_lo / BOULD_H) - 1
	var cj1 := floori(y_hi / BOULD_H) + 1
	var nj := cj1 - cj0 + 1
	var t := PackedFloat32Array()
	t.resize((ci1 - ci0 + 1) * nj * 5)
	var w := 0
	for ci in range(ci0, ci1 + 1):
		for cj in range(cj0, cj1 + 1):
			var h0 := _h01(plane, ci * 7 + 3, cj * 13 + 1)
			var h1 := _h01(plane + 11, ci * 7 + 5, cj * 13 + 2)
			var h2 := _h01(plane + 23, ci * 7 + 1, cj * 13 + 7)
			var h3 := _h01(plane + 37, ci * 7 + 9, cj * 13 + 4)
			t[w] = (ci + 0.2 + 0.6 * h0) * BOULD_W
			t[w + 1] = (cj + 0.2 + 0.6 * h1) * BOULD_H
			t[w + 2] = 1.0 / (BOULD_W * (0.5 + 0.45 * h2))
			t[w + 3] = 1.0 / (BOULD_H * (0.55 + 0.5 * fmod(h2 * 5.3, 1.0)))
			t[w + 4] = 0.05 + 0.11 * h3
			w += 5
	return {"t": t, "ci0": ci0, "cj0": cj0, "nj": nj, "ni": ci1 - ci0 + 1}


static func boulder_at(tb: Dictionary, s: float, y: float) -> float:
	var t: PackedFloat32Array = tb["t"]
	var nj: int = tb["nj"]
	var ni: int = tb["ni"]
	var ci := floori(s / BOULD_W) - int(tb["ci0"])
	var cj := floori(y / BOULD_H) - int(tb["cj0"])
	var best := 0.0
	for di in range(maxi(ci - 1, 0), mini(ci + 2, ni)):
		for dj in range(maxi(cj - 1, 0), mini(cj + 2, nj)):
			var w := (di * nj + dj) * 5
			var dx := (s - t[w]) * t[w + 2]
			var dy := (y - t[w + 1]) * t[w + 3]
			var r2 := dx * dx + dy * dy
			if r2 < 1.0:
				best = maxf(best, t[w + 4] * (1.0 - r2 * r2))
	return best


## 볼록 면 둥근 어깨: 가장자리 0 → 안쪽 1(기울기는 가장자리에서 가장 큼 — 골이 또렷)
static func _round01(x: float) -> float:
	var t := clampf(x, 0.0, 1.0)
	return 1.0 - (1.0 - t) * (1.0 - t)


## 면 나눔 점: [a, b] 안에서 둥근 어깨(가장자리 E0·E1에서 r 안) 쪽은 촘촘히, 가운데는 step 간격. r_hi = 위 끝 어깨(없으면 r)
static func _breaks(a: float, b: float, e0: float, e1: float, r: float, step: float, r_hi := -1.0) -> Array:
	var rh := r if r_hi < 0.0 else r_hi
	var out := [a, b]
	for f: float in [0.3, 0.65, 1.0]:
		out.append(e0 + r * f)
		out.append(e1 - rh * f)
	var k := a + step
	while k < b - step * 0.5:
		out.append(k)
		k += step
	var res := []
	if b - a < 0.002:
		return [a, b]
	out.sort()
	for x: float in out:
		if x < a - 1e-4 or x > b + 1e-4:
			continue
		if res.is_empty() or x - float(res[-1]) > 0.012:
			res.append(clampf(x, a, b))
	if res.size() < 2:
		return [a, b]
	res[-1] = b
	return res


## 같은 방향 절벽 면이 옆 칸(c + d)으로 이어지나 — 안 이어지면(꺾인 모서리) 판 끝을 둥글게 닫는다
func _face_cont(c: Vector2i, o: Vector2i, d: Vector2i, top: float) -> bool:  # top = 이 칸 면 위 끝
	var c2 := c + d
	if not grid.in_bounds(c2) or _stairs.has(c2) or cliff_kind(c2) != cliff_kind(c):
		return false
	var n2 := c2 + o
	var nh := top_h(n2)
	if _stairs.has(n2):
		nh = minf(nh, floor_h(n2))
	return nh < minf(top, top_h(c2)) - 0.01  # 높이가 달라도 같은 평면에 면이 있으면 이어짐(같은 덩이 밭 — 둥글게 닫으면 칸 경계에 세로 골)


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
		var k := 0.0
		var ln := rnd.randf_range(0.8, minf(2.5, y1 - y0))
		while k < ln:
			_card("ivy", Vector3(hp.x, y1 - 0.2 - k, hp.z), along * 0.3, Vector3.UP * 0.3, n)
			k += 0.4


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

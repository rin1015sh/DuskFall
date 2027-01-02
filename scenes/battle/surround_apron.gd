extends RefCounted
## 맵 가장자리 이음 땅(2026-12-28 — 사용자: 맵 경계가 직선으로 딱 끊긴다). 유적 지형(terrain_ruin) 맵만.
## 1) 테두리 벽 줄(못 나가게 막는 규칙 칸)은 담으로 그리지 않고 안쪽 칸의 땅을 그대로 잇는다(fill_rim — terrain_ruin._under).
## 2) 맵 밖 땅은 가장자리 칸의 높이·재질을 그대로 이어받아, 멀어질수록 물결지며 둘레 풍경의 땅으로 바뀐다(build).
## 재질은 맵 안과 같은 rt_ 재질이라 무늬가 이어지고, 경계는 겹침판(_blend)의 잡음 문턱으로 성기게 끊긴다.

const VoidSky := preload("res://scenes/battle/void_sky.gd")
const Blend := preload("res://scenes/battle/terrain_blend.gd")
const CHUNK := 16  # 둘레 땅 그물을 나누는 칸(2027-01-02 — 마을 둘레가 그물 하나라 여관 안에서도 7만 삼각형을 그렸다)
const RES := 2           # 칸마다 조각 수
const REACH := 3.5       # 가장자리 땅이 이만큼(칸) 이어진 뒤 둘레 땅으로 바뀐다(물결 ±)
const STEEP := 2.2       # 반 칸에 이만큼 넘게 오르내리면 바위 면
const INDOOR := ["cave", "dungeon"]
const LOWS := {"flag": "gravel_road", "paver": "gravel_road", "cobble": "gravel_road", "floorboard": "dirt", "furrow": "dirt"}
## 겹침 차례(뒤가 위) — 돌바닥은 거리 그림이 맵 안에만 있어 늘 밑에 깐다
const ORDER := ["flag", "paver", "cobble", "floorboard", "ice", "sand", "furrow", "gravel_road", "dirt", "ash", "cave", "grass", "grass_dry", "moss", "rock_top", "snow"]


static func opens(mv: Node3D) -> bool:
	var cfg: Variant = mv.art().get("surround", null)
	if cfg is bool and not bool(cfg):
		return false
	if cfg is Dictionary and str((cfg as Dictionary).get("biome", "")) in INDOOR:
		return false
	return String(mv.map.get("light", "bright")) != "dark" and bool(mv.art().get("open_rim", true))


## 테두리 벽 칸 → 안쪽 이웃의 땅. t = terrain_ruin(_under를 채운다)
static func fill_rim(t: RefCounted) -> void:
	var mv: Node3D = t.mv
	if not opens(mv):
		return
	var r := VoidSky.rect(mv)
	var inner := r.grow(-1)
	var g: Node = t.grid
	for y in range(r.position.y - 1, r.end.y + 1):
		for x in range(r.position.x - 1, r.end.x + 1):
			var c := Vector2i(x, y)
			if inner.has_point(c):
				continue
			if not g.in_bounds(c) or t._under.has(c) or (r.has_point(c) and not g.has_flag(c, "wall")):
				continue
			var n := c.clamp(inner.position, inner.end - Vector2i.ONE)
			if g.has_flag(n, "wall") or t._under.has(n) or t.is_void(n):
				continue
			t.rim[c] = true
			t._under[c] = [float(g.height(n)), t.top_key(n)]


# ── 둘레 땅 ────────────────────────────────────────
var mv: Node3D
var t: RefCounted
var r: Rect2i
var home := "grass"   # 둘레 풍경의 땅
var patch := "dirt"
var gap: RefCounted
var _nx := FastNoiseLite.new()
var _nz := FastNoiseLite.new()


func _init(host: Node3D, gap_: RefCounted, home_: String, patch_: String) -> void:
	mv = host
	t = mv.ruin_t
	gap = gap_
	home = home_
	patch = patch_
	r = VoidSky.rect(mv)
	_nx.seed = 31
	_nz.seed = 57
	_nx.frequency = 0.11
	_nz.frequency = 0.11


func _out(p: Vector2) -> float:
	return Vector2(maxf(maxf(r.position.x - p.x, p.x - r.end.x), 0.0), maxf(maxf(r.position.y - p.y, p.y - r.end.y), 0.0)).length()


## 점 p가 이어받는 가장자리 칸(멀수록 옆으로 물결)
func _edge(p: Vector2, d: float) -> Vector2i:
	var q := p + Vector2(_nx.get_noise_2dv(p), _nz.get_noise_2dv(p)) * minf(d, 6.0) * 1.1
	var c := Vector2i(floori(q.x), floori(q.y)).clamp(r.position, r.end - Vector2i.ONE)
	return gap.solid(c)


func height(p: Vector2) -> float:
	var d := _out(p)
	if d < 0.05:
		var h0: float = t.top_h(_edge(p, 0.0))
		for o: Vector2 in [Vector2(-0.02, -0.02), Vector2(0.02, -0.02), Vector2(-0.02, 0.02)]:  # 한 단 계단의 모서리: 높은 쪽에 맞춘다 — 낮은 쪽이면 맵 끝에 세모난 틈이 드러났다(2027-01-02)
			var h1: float = t.top_h(_edge(p + o, 0.0))
			if h1 > h0 and h1 - h0 < 1.01:
				h0 = h1
		return h0
	# 멀어질수록 둘레 칸을 넓게 고른다 — 칸 계단이 비탈이 된다
	var s := 0.0
	var n := 0.0
	for k: float in [-1.0, -0.5, 0.0, 0.5, 1.0]:
		var o := Vector2(k, k) * minf(d * 0.8, 3.0)
		s += _h(_edge(p + o, d)) + _h(_edge(p + Vector2(o.x, -o.y), d))
		n += 2.0
	return s / n + _nx.get_noise_2dv(p * 1.7) * smoothstep(0.5, 5.0, d) * 1.1


func _h(c: Vector2i) -> float:
	return minf(t.top_h(c), float(mv.grid.height(c)) + 2.0) if mv.grid.has_flag(c, "wall") and not t._under.has(c) else t.top_h(c)


func key(p: Vector2) -> String:
	var d := _out(p)
	var k: String = t.top_key(_edge(p, d))
	if d > 0.6:
		k = String(LOWS.get(k, k))
	if not k in ORDER:
		k = home
	if d > maxf(1.1, REACH + _nz.get_noise_2dv(p * 1.3) * 5.0):  # 적어도 한 칸은 가장자리 땅 그대로 — 0 밑으로 내려가면 맵 끝에서 일자로 갈렸다
		k = patch if _nx.get_noise_2dv(p + Vector2(300, 90)) > 0.32 else home
	return k


## 둘레 그물: {재질 이름: MeshInstance3D}를 맵에 붙인다
func build(w: int, keep: Callable) -> void:
	var o := r.position - Vector2i(w, w)
	var nx := (r.size.x + 2 * w) * RES + 1
	var ny := (r.size.y + 2 * w) * RES + 1
	var need := PackedByteArray()  # 1 = 그릴 조각
	need.resize(nx * ny)
	for y in r.size.y + 2 * w:
		for x in r.size.x + 2 * w:
			var c := o + Vector2i(x, y)
			if not r.has_point(c) and not gap.has(c) and keep.call(c):
				for j in RES:
					for i in RES:
						need[(y * RES + j) * nx + x * RES + i] = 1
	var hs := PackedFloat32Array()
	var ks := PackedInt32Array()
	hs.resize(nx * ny)
	ks.resize(nx * ny)
	ks.fill(-1)
	for j in ny:
		for i in nx:
			var near := false
			for q: int in [j * nx + i, j * nx + i - 1, (j - 1) * nx + i, (j - 1) * nx + i - 1]:
				near = near or (q >= 0 and need[q] == 1)
			if near:
				var p := Vector2(o) + Vector2(i, j) / float(RES)
				hs[j * nx + i] = height(p)
				ks[j * nx + i] = ORDER.find(key(p))
	# 꼭짓점 법선: 조각마다 따로 주면 반 칸짜리 네모 명암이 보였다(2027-01-02) — 이웃 높이로 이어지게
	var ns: Array[Vector3] = []
	ns.resize(nx * ny)
	for j in ny:
		for i in nx:
			var q := j * nx + i
			if ks[q] < 0:
				continue
			var x0 := q - 1 if i > 0 and ks[q - 1] >= 0 else q
			var x1 := q + 1 if i < nx - 1 and ks[q + 1] >= 0 else q
			var z0 := q - nx if j > 0 and ks[q - nx] >= 0 else q
			var z1 := q + nx if j < ny - 1 and ks[q + nx] >= 0 else q
			ns[q] = Vector3((hs[x0] - hs[x1]) * RES / maxf(x1 - x0, 1.0), 1.0, (hs[z0] - hs[z1]) * RES / maxf((z1 - z0) / float(nx), 1.0)).normalized()
	var tools := {}
	for j in ny - 1:
		for i in nx - 1:
			var a := j * nx + i
			if need[a] == 0:
				continue
			var id := [a, a + 1, a + nx + 1, a + nx]
			var ps: Array[Vector3] = []
			var cs: Array[Color] = []
			for q: int in id:
				var p2 := Vector2(o) + Vector2(q % nx, q / nx) / float(RES)
				ps.append(Vector3(p2.x, hs[q], p2.y))
				var k: float = MapView3D._surround_fade(p2, Rect2(r), w)
				cs.append(Color(k, k, k))
			# 아주 가파른 곳만 바위(전 0.9·1.2는 비탈 여기저기 네모난 바위 조각이 박혔다)
			var steep := maxf(absf(hs[id[0]] - hs[id[3]]), absf(hs[id[1]] - hs[id[2]])) > STEEP or maxf(absf(hs[id[0]] - hs[id[1]]), absf(hs[id[3]] - hs[id[2]])) > STEEP
			var kinds := {}
			for q: int in id:
				kinds[ks[q]] = true
			var list := kinds.keys()
			list.sort()
			var base := String(ORDER[list[0]])
			_quad(tools, "rock" if steep and base != "snow" else Blend.mat_key(base), ps, cs, [ns[id[0]], ns[id[1]], ns[id[2]], ns[id[3]]])
			if steep:
				continue
			for n in range(1, list.size()):
				var up := 0.004 + 0.001 * n
				var q2: Array[Vector3] = []
				var c2: Array[Color] = []
				for v in 4:
					q2.append(ps[v] + Vector3(0, up, 0))
					c2.append(Color(cs[v], Blend.enc(_dist(ks, id[v], nx, int(list[n])))))
				_quad(tools, String(ORDER[list[n]]) + "_blend", q2, c2, [ns[id[0]], ns[id[1]], ns[id[2]], ns[id[3]]])
	for id: Array in tools:  # [재질, 덩어리 칸] — 화면 밖 덩어리는 안 그린다
		var k: String = id[0]
		if not mv._mats.has("rt_" + k):
			continue
		var mi := MeshInstance3D.new()
		mi.name = "apron_%s_%d_%d" % [k, id[1].x, id[1].y]
		mi.mesh = (tools[id] as SurfaceTool).commit()
		mi.material_override = mv._mats["rt_" + k]
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mv.add_child(mi)


## 꼭짓점이 재질 k 안쪽으로 얼마나 들었나(칸 — 둘레 아홉 점 가운데 같은 것의 몫)
func _dist(ks: PackedInt32Array, q: int, nx: int, k: int) -> float:
	var n := 0.0
	var s := 0.0
	for dy in range(-1, 2):
		for dx in range(-1, 2):
			var i := q + dy * nx + dx
			if i >= 0 and i < ks.size() and ks[i] >= 0:
				n += 1.0
				s += 1.0 if ks[i] >= k else 0.0
	return (s / maxf(n, 1.0) - 0.5) * 1.3


func _quad(tools: Dictionary, k: String, p: Array[Vector3], c: Array[Color], n4: Array) -> void:
	var id := [k, Vector2i(floori(p[0].x / CHUNK), floori(p[0].z / CHUNK))]
	if not tools.has(id):
		var st := SurfaceTool.new()
		st.begin(Mesh.PRIMITIVE_TRIANGLES)
		tools[id] = st
	var s: SurfaceTool = tools[id]
	var lie := 1.0 if k == "rock" else 0.4  # 땅은 조금 눕혀 비탈이 검게 뭉치지 않게
	for v: int in [0, 1, 2, 0, 2, 3]:
		s.set_normal(Vector3.UP.lerp(n4[v], lie).normalized())
		s.set_color(c[v])
		s.set_uv(Vector2(41, 0))
		s.add_vertex(p[v])

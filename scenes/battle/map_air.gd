extends RefCounted
## 공기(2026-12-22 그래픽 전면 개선 B·D): 떠다니는 티끌·낙엽·불씨·굴뚝 연기, 맵마다 다른 낮은 안개.
## 맵 `art.air`: {"motes": [[종류, 무게]...], "density": 1.0, "mist": [윗높이, 두께, 세기, 흐름], "mist_col": [r, g, b], "haze": 0~}
##   종류: dust(햇빛 먼지) pollen(꽃가루) leaf(낙엽) ash(재 — 천천히 내림) amber(호박빛 티끌 — 멈춘 땅, 거의 안 움직임) firefly(반딧불) petal(공중에 멈춘 꽃잎 — 호박 정원)
##   smokes: [[x, y, [r, g, b, 진하기], 굵기]…] — 맵이 정한 연기 기둥(숯가마). 흔들림 없이 곧고 높이 오른다
## 없으면 맵 빛·바닥으로 기본값(바깥 밝음 = 먼지 조금, 어둠 = 재 조금). 규칙과 무관한 그림 — 눈길을 뺏지 않게 화면에 60개쯤, 1~2도트, 옅게.
## 자리는 카메라 둘레 창 안에서 시간의 함수로 정해진다(노드 하나, MultiMesh 하나).

const V := preload("res://scenes/battle/view3d.gd")
const SkyStage := preload("res://scenes/battle/sky_stage.gd")
const DOT := 1.0 / 32.0
const WIN := Vector2(26.0, 20.0)  # 티끌이 도는 창(칸) — 카메라를 따라 바둑판처럼 이어진다
const COUNT := 72
const EMBERS := 7     # 불마다 불씨
const FIRE_IDS := ["fire", "torch", "brazier", "camp", "ember"]
const PUFFS := 7      # 굴뚝마다 연기 덩이
const MAX_N := 220
const KINDS := {
	"dust": {"col": Color(1.0, 0.95, 0.8, 0.3), "size": 1, "drift": Vector3(0.16, -0.015, 0.05), "wob": 0.5},
	"pollen": {"col": Color(0.95, 0.95, 0.7, 0.4), "size": 1, "drift": Vector3(0.3, 0.02, 0.08), "wob": 0.8},
	"leaf": {"col": Color(0.72, 0.42, 0.2, 0.9), "size": 2, "drift": Vector3(0.55, -0.32, 0.22), "wob": 0.7},
	"ash": {"col": Color(0.62, 0.62, 0.64, 0.5), "size": 1, "drift": Vector3(0.1, -0.16, 0.06), "wob": 0.4},
	"ember": {"col": Color(1.0, 0.5, 0.16, 0.95), "size": 1, "drift": Vector3(0.28, 0.34, 0.05), "wob": 0.6},
	"amber": {"col": Color(1.0, 0.74, 0.36, 0.5), "size": 1, "drift": Vector3(0.0, 0.0, 0.0), "wob": 0.06},
	"petal": {"col": Color(0.93, 0.78, 0.68, 0.95), "size": 2, "drift": Vector3(0.0, 0.0, 0.0), "wob": 0.0},
	"firefly": {"col": Color(0.8, 1.0, 0.45, 0.9), "size": 1, "drift": Vector3(0.0, 0.0, 0.0), "wob": 1.6},
}

var mv
var cfg: Dictionary = {}
var _mm: MultiMesh
var _node: MultiMeshInstance3D
var _kinds: Array = []   # 티끌마다 [종류, 자리 씨앗 3]
var _fires: Array = []   # 불 자리
var _fire_ver := -1
var _chim: Array = []    # 굴뚝 자리
var _t := 0.0
var _tick := -1
var _at := Vector3.INF
static var enabled := true
var sky: RefCounted  # 높은 꼭대기 뒤 하늘(art.sky)


func _init(host) -> void:
	mv = host
	sky = SkyStage.new(mv)
	cfg = config(mv.map)
	var pool: Array = cfg.get("motes", [])
	var tot := 0.0
	for p: Array in pool:
		tot += float(p[1])
	var rnd := RandomNumberGenerator.new()
	rnd.seed = 77
	for i in int(COUNT * float(cfg.get("density", 1.0))):
		if tot <= 0.0:
			break
		var r := rnd.randf() * tot
		for p: Array in pool:
			r -= float(p[1])
			if r <= 0.0:
				_kinds.append([String(p[0]), rnd.randf(), rnd.randf(), rnd.randf()])
				break
	if mv.bld_b != null:
		_chim = mv.bld_b.smokes
	var q := QuadMesh.new()
	q.size = Vector2.ONE
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.vertex_color_use_as_albedo = true
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.render_priority = 30
	_mm = MultiMesh.new()
	_mm.transform_format = MultiMesh.TRANSFORM_3D
	_mm.use_colors = true
	_mm.mesh = q
	_mm.instance_count = MAX_N
	_mm.visible_instance_count = 0
	_node = MultiMeshInstance3D.new()
	_node.name = "air"
	_node.multimesh = _mm
	_node.material_override = m
	_node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_node.custom_aabb = AABB(Vector3(-20, -20, -20), Vector3(mv.grid.size.x + 40, 60, mv.grid.size.y + 40))
	mv.add_child(_node)


## 맵의 공기 설정(없는 값은 빛·이름으로 기본)
static func config(map: Dictionary) -> Dictionary:
	var art: Dictionary = map.get("art", {})
	var out := {"motes": [["dust", 1.0]], "density": 0.6, "haze": 0.05}
	match String(map.get("light", "bright")):
		"dark":
			out = {"motes": [["ash", 1.0]], "density": 0.35, "haze": 0.0}
		"dim":
			out = {"motes": [["dust", 1.0]], "density": 0.4, "haze": 0.03}
	var o: Variant = art.get("air", null)
	if o is bool and not o:
		return {}
	if o is Dictionary:
		out.merge(o, true)
	return out


## 빛 판(pixel_light)에 넘길 안개 값
static func light_params(map: Dictionary) -> Dictionary:
	var c := config(map)
	var out := {"haze": float(c.get("haze", 0.0))}
	if c.has("mist"):
		var m: Array = c["mist"]
		out["mist"] = Vector4(float(m[0]), float(m[1]), float(m[2]), float(m[3]))
	if c.has("mist_col"):
		var k: Array = c["mist_col"]
		out["mist_col"] = Vector3(float(k[0]), float(k[1]), float(k[2]))
	return out


func _find_fires() -> void:
	_fires = []
	for s: Dictionary in mv.grid.light_sources:
		var id := String(s.get("id", ""))
		var hit := false
		for k: String in FIRE_IDS:
			if id.contains(k):
				hit = true
		if hit and mv.grid.in_bounds(s["cell"]):
			var c: Vector2i = s["cell"]
			_fires.append(Vector3(c.x + 0.5, mv.ground_at(Vector2(c) + Vector2(0.5, 0.5)) + (1.1 if id.contains("torch") else 0.35), c.y + 0.5))


## focus = 카메라가 보는 땅 자리
func update(delta: float, focus: Vector3) -> void:
	sky.update(focus)
	if not enabled or cfg.is_empty():
		_mm.visible_instance_count = 0
		return
	_t += delta
	if int(_t * 12.0) == _tick and focus.distance_squared_to(_at) < 0.0625:
		return  # 티끌은 초당 12번만 움직인다 — 그 사이 프레임은 그대로
	_tick = int(_t * 12.0)
	_at = focus
	if _fire_ver != mv.lighting_version:
		_fire_ver = mv.lighting_version
		_find_fires()
	var n := 0
	var t := floorf(_t * 12.0) / 12.0  # 초당 12번만 움직인다(도트 애니메이션 박자)
	for k: Array in _kinds:
		var d: Dictionary = KINDS[k[0]]
		var dr: Vector3 = d["drift"]
		var a: float = k[1]
		var b: float = k[2]
		var e: float = k[3]
		var w := float(d["wob"])
		var x := a * WIN.x + dr.x * t * (0.6 + e) + sin(t * (0.5 + b) + a * 40.0) * w * 0.5
		var z := b * WIN.y + dr.z * t * (0.6 + a) + sin(t * (0.4 + a) + e * 40.0) * w * 0.4
		x = focus.x - WIN.x * 0.5 + fposmod(x - focus.x, WIN.x)
		z = focus.z - WIN.y * 0.5 + fposmod(z - focus.z, WIN.y)
		var h := fposmod(e * 3.2 + dr.y * t * (0.7 + b), 3.2)
		var g := 0.0
		var c := Vector2i(floori(x), floori(z))
		if not mv.grid.in_bounds(c) or mv.grid.has_flag(c, "wall"):
			continue
		g = float(mv.grid.height(c))
		var col: Color = d["col"]
		# 수명 깜빡임: 천천히 나타났다 사라진다. 어두운 칸에서는 옅게(반딧불·호박 티끌은 제 빛)
		var life := sin(fposmod(t * (0.05 + 0.05 * a) + e, 1.0) * PI)
		if k[0] == "petal":
			life = 1.0
		elif k[0] == "firefly":
			life = pow(maxf(0.0, sin(t * (0.9 + a) + e * 20.0)), 3.0)
		elif k[0] != "amber":
			life *= 0.25 + 0.75 * (1.0 - mv._dk(c))
		col.a *= life * clampf(h / 0.3, 0.0, 1.0)
		if col.a < 0.04:
			continue
		var sz := float(d["size"]) * DOT
		var sx := sz
		if k[0] == "leaf":
			sx = sz * (1.0 if int(t * 5.0 + a * 10.0) % 3 != 0 else 0.5)  # 뒤집히며 떨어진다
			col = col.lerp(Color(0.8, 0.6, 0.28, col.a), b)
		n = _put(n, Vector3(x, g + h, z), sx, sz if k[0] != "leaf" else DOT, col)
	for f: Vector3 in _fires:
		if absf(f.x - focus.x) > 13.0 or absf(f.z - focus.z) > 11.0:
			continue
		for i in EMBERS:
			var s := float(hash(Vector3i(int(f.x), int(f.z), i)) % 1000) / 1000.0
			var u := fposmod(t * (0.35 + 0.25 * s) + s * 7.0, 1.0)
			var col := Color(1.0, 0.85 - 0.5 * u, 0.35 - 0.3 * u, (1.0 - u) * 0.9)
			n = _put(n, f + Vector3(sin(t * 2.0 + s * 30.0) * 0.12 + u * 0.3 + (s - 0.5) * 0.3, u * (0.9 + s * 0.8), 0.05), DOT, DOT, col)
	for p: Vector3 in _chim:
		if absf(p.x - focus.x) > 15.0 or absf(p.z - focus.z) > 15.0:
			continue
		for i in PUFFS:
			var u := fposmod(t * 0.14 + float(i) / PUFFS, 1.0)
			var sz := roundf(lerpf(4.0, 13.0, u)) * DOT
			var a2 := 0.26 * sin(minf(1.0, u * 1.25) * PI * 0.8 + 0.25)
			n = _put(n, p + Vector3(u * u * 1.5 + sin(t * 0.9 + i * 2.0) * 0.08, u * 2.1, 0.0), sz, sz * 0.8, Color(0.62, 0.62, 0.62, a2))
	for s: Array in cfg.get("smokes", []):
		var p := Vector3(float(s[0]) + 0.5, 0.0, float(s[1]) + 0.5)
		if absf(p.x - focus.x) > 16.0 or absf(p.z - focus.z) > 14.0:
			continue
		p.y = float(mv.grid.height(Vector2i(int(s[0]), int(s[1])))) + 0.75
		var c: Array = s[2]
		for i in PUFFS + 3:
			var u := fposmod(t * 0.1 + float(i) / (PUFFS + 3), 1.0)
			var sz := roundf(lerpf(5.0, 20.0, u) * float(s[3])) * DOT
			n = _put(n, p + Vector3(u * u * 0.7 + sin(t * 0.7 + i * 2.0) * 0.07, u * 3.4, 0.0), sz, sz * 0.8, Color(c[0], c[1], c[2], float(c[3]) * (1.0 - u * 0.85)))
	_mm.visible_instance_count = n


func _put(n: int, p: Vector3, w: float, h: float, col: Color) -> int:
	if n >= MAX_N:
		return n
	# 카메라를 보는 판, 자리는 그림 도트 격자에
	p.x = roundf(p.x / DOT) * DOT
	_mm.set_instance_transform(n, Transform3D(Basis(Vector3(w, 0, 0), Vector3(0, h * V.UPRIGHT, 0), Vector3(0, 0, 1)), p))
	_mm.set_instance_color(n, col)
	return n + 1

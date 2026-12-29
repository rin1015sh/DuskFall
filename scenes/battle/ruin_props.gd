extends "res://scenes/battle/ruin_mesh.gd"
## 유적 건축 소품(맵 `art.ruin_build`, 2026-12-19 — 유적 실험실 ruin_props.gd를 게임으로, 3단계):
## 실제 3D 덩어리(쌓은 돌·새긴 돌·나무 잎 판)로 아치 회랑·높은 돌다리·폭포·제단·비석·탑·무너진 벽·나무를 세운다.
## 조각 목록은 데이터(생성기 tools/style_lab/ruin/gen_game_map.py), 좌표는 세계 유닛(1칸 = 1), y가 없으면 그 자리 그림 땅 높이.
## 규칙(막힘·빛·다리 칸 높이)은 맵 데이터 flags·light_sources·legend가 정한다 — 여기는 그림만.
## 높은 다리(bridge)는 칸 판 높이(mv._bridge_h)와 다리 밑 물(mv._bridge_vis)을 채운다 — 캐릭터는 판 위에 선다.
## 조각 종류: column arch recess statue rubble frieze bridge altar stepping stele tower fallen wall_low tree bush fern falls flora
## pergola(덩굴 시렁) seat(돌 의자)
## turret(성한 네모 탑) merlons(성가퀴 줄) gatehouse(성문 문루 — 닫힌 문, 성벽 앞면 z에 맞춘다).

const V := preload("res://scenes/battle/view3d.gd")
const RockArch := preload("res://scenes/battle/rock_arch.gd")
const CAM_FACE := Vector3(0, 0.78, 0.62)  # 게임 카메라(남쪽 위 51.3°)를 보는 방향
const CAM_UP := Vector3(0, 0.62, -0.78)
const FALLS_SHADER := preload("res://scenes/battle/water_fall.gdshader")
const MIST_SHADER := preload("res://scenes/battle/ruin_falls.gdshader")

var mv
var rnd := RandomNumberGenerator.new()
var _falls: Array = []  # 폭포 판 [x0, x1, top, bot, z, out]


func _init(host) -> void:
	mv = host
	rnd.seed = 2027


## 그림 땅 높이(칸)
func gy(x: float, z: float) -> float:
	return mv.ruin_t.top_h(Vector2i(floori(x), floori(z)))


func _y(p: Dictionary, x: float, z: float) -> float:
	return float(p["y"]) if p.has("y") else gy(x, z)


## 조각을 모두 쌓아 parent 아래 재질 키별 그물로 둔다
func build(parent: Node3D) -> void:
	for p: Dictionary in mv.art().get("ruin_build", []):
		var k := String(p.get("kind", ""))
		if k == "waterwheel":
			continue  # ruin_crags가 세운다
		if has_method("_p_" + k):
			call("_p_" + k, p)
			_contact(p)
		else:
			push_warning("유적 소품 종류 없음: " + k)
	var meshes := commit_all()
	var pg := float(mv.art().get("ruin_prop_gain", 0.88))  # 키트 소품과 섞인 맵에서 밝은 돌을 어둡게(4단계). 기본 0.88(2026-12-20): 지형 돌(그늘 0.7~1)보다 밝아 떠 보였다
	for k: String in meshes:
		var mi := MeshInstance3D.new()
		mi.name = "ruin_" + k
		mi.mesh = meshes[k]
		if k == "foam" or k == "veil":
			var fm: StandardMaterial3D = (mv._mats["rim"] as StandardMaterial3D).duplicate()  # 꼭짓점 색·투명(물가 테·다리 밑 그늘)
			fm.render_priority = 20 if k == "foam" else 19  # 물 표면(반투명) 뒤에 그려 덮이지 않게
			mi.material_override = fm
			mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			parent.add_child(mi)
			continue
		var mat: ShaderMaterial = mv._mats.get("rt_" + k)
		if pg != 1.0 and mat != null and not k.begins_with("leaves") and k != "fern":
			mat = mat.duplicate()
			mat.set_shader_parameter("gain", float(mat.get_shader_parameter("gain")) * pg)
			mv._mats["rt_p_" + k] = mat  # 어둠(map_light._dark_mats)·비침(update_occlusion)이 같이 찾게
		mi.material_override = mat
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		parent.add_child(mi)
	for f: Array in _falls:
		var sheet := _fall_sheet(f[0], f[1], f[2], f[3], f[4], f[5])
		parent.add_child(sheet)
		parent.add_child(_fall_mist(f[0], f[1], f[3], f[4] + f[5]))


# ── 기본 조각 ──────────────────────────────────────
func _column(x: float, y: float, z: float, hgt: float, r := 0.2, broken := false) -> void:
	_box("masonry", Vector3(x, y + 0.12, z), Vector3(r + 0.1, 0.12, r + 0.1), Basis(), Color.WHITE, "block_top")
	var sh := hgt - 0.24 - (0.0 if broken else 0.16)
	_cyl("carved", Vector3(x, y + 0.24, z), r, sh, 8, 0.92, Color.WHITE, broken)
	if not broken:
		_box("masonry", Vector3(x, y + hgt - 0.08, z), Vector3(r + 0.09, 0.08, r + 0.09), Basis(), Color.WHITE, "block_top")


func _arch(cx: float, spring: float, z: float, r: float, depth: float, key := "masonry", segs := 9) -> void:
	for k in segs:
		var a0 := PI * float(k) / segs
		var a1 := PI * float(k + 1) / segs
		var am := (a0 + a1) * 0.5
		var rad := Vector3(cos(am), sin(am), 0)
		var tn := Vector3(-sin(am), cos(am), 0)
		var c := Vector3(cx, spring, z) + rad * (r + 0.16)
		var half_t := (r + 0.16) * (a1 - a0) * 0.5 - 0.006
		_box(key, c, Vector3(half_t, 0.16, depth), Basis(tn, rad, Vector3(0, 0, 1)), Color.WHITE if k != segs / 2 else Color.WHITE.lightened(0.08), key)


func _recess(x0: float, x1: float, y0: float, spring: float, z: float) -> void:
	var cx := (x0 + x1) * 0.5
	var r := (x1 - x0) * 0.5
	var n := Vector3(0, 0, 1)
	_quad1("void", Vector3(x0, y0, z), Vector3(x1, y0, z), Vector3(x1, spring, z), Vector3(x0, spring, z), n, Color.WHITE)
	for k in 10:
		var a0 := PI * float(k) / 10
		var a1 := PI * float(k + 1) / 10
		_tri("void", Vector3(cx, spring, z), Vector3(cx + cos(a0) * r, spring + sin(a0) * r, z), Vector3(cx + cos(a1) * r, spring + sin(a1) * r, z), n, Color.WHITE, Color.WHITE, Color.WHITE)


func _statue(x: float, y: float, z: float, s := 1.0) -> void:
	_box("masonry", Vector3(x, y + 0.18 * s, z), Vector3(0.32, 0.18, 0.28) * s, Basis(), Color.WHITE, "block_top")
	_cyl("carved", Vector3(x, y + 0.36 * s, z), 0.26 * s, 1.1 * s, 7, 0.55, Color.WHITE)
	_blob("carved", Vector3(x, y + 1.55 * s, z), Vector3(0.17, 0.2, 0.17) * s, 77 + int(x * 10), 0.1, 4, 7)
	_blob("carved", Vector3(x, y + 1.3 * s, z), Vector3(0.24, 0.16, 0.2) * s, 78 + int(x * 10), 0.12, 4, 7)


func _rubble(c: Vector3, n: int, spread: float) -> void:
	for i in n:
		var p := c + Vector3(rnd.randf_range(-spread, spread), 0, rnd.randf_range(-spread, spread))
		var s := rnd.randf_range(0.1, 0.22)
		_box("masonry", p + Vector3(0, s * 0.7, 0), Vector3(s * 1.3, s * 0.7, s), Basis(Vector3.UP, rnd.randf() * TAU), Color.WHITE.darkened(rnd.randf() * 0.15), "block_top")


# ── 조각 종류(데이터 kind) ──────────────────────────
func _p_column(p: Dictionary) -> void:
	var x := float(p["x"])
	var z := float(p["z"])
	_column(x, _y(p, x, z), z, float(p.get("h", 2.0)), float(p.get("r", 0.2)), bool(p.get("broken", false)))


func _p_arch(p: Dictionary) -> void:
	_arch(float(p["cx"]), float(p["spring"]), float(p["z"]), float(p["r"]), float(p.get("depth", 0.24)), "masonry", int(p.get("segs", 9)))


func _p_recess(p: Dictionary) -> void:
	_recess(float(p["x0"]), float(p["x1"]), float(p["y0"]), float(p["spring"]), float(p["z"]))


func _p_statue(p: Dictionary) -> void:
	var x := float(p["x"])
	var z := float(p["z"])
	_statue(x, _y(p, x, z), z, float(p.get("s", 1.0)))


func _p_rubble(p: Dictionary) -> void:
	var x := float(p["x"])
	var z := float(p["z"])
	_rubble(Vector3(x, _y(p, x, z), z), int(p.get("n", 4)), float(p.get("spread", 0.4)))


## 띠돌·처마(회랑 위)
func _p_frieze(p: Dictionary) -> void:
	var x0 := float(p["x0"])
	var x1 := float(p["x1"])
	var y := float(p["y"])
	var z := float(p["z"])
	var x := x0
	while x < x1 - 0.01:
		_box("carved", Vector3(x + 0.5, y, z - 0.05), Vector3(0.49, 0.26, 0.3), Basis(), Color.WHITE, "block_top")
		x += 1.0
	_box("masonry", Vector3((x0 + x1) * 0.5, y + 0.36, z - 0.08), Vector3((x1 - x0) * 0.5 + 0.1, 0.1, 0.42), Basis(), Color.WHITE, "block_top")


## 천연 돌다리(rock_arch.gd)
func _p_rock_arch(p: Dictionary) -> void:
	RockArch.build(self, p)


## 높은 아치 돌다리(동서): 교각·아치 몸통·판돌·난간, 다리 칸 판 높이·밑 물
## 조각 사이 틈(2026-12-20): 홍예 채움 조각·바닥 판석은 틈 없이 붙인다 — 틈으로 물·배경이 비쳐 곧은 실선이 됐다(이음매는 재질 그림이 맡는다).
## 난간 돌·홍예 돌은 아주 작은 틈(1도트 안)만.
func _p_bridge(p: Dictionary) -> void:
	var zc := float(p["z"])
	var hw := float(p.get("hw", 0.62))
	var deck := float(p["deck"])
	var xa := float(p["x0"])
	var xb := float(p["x1"])
	var piers: Array = p.get("piers", [])
	var bas := Basis()
	for px: float in piers:
		_box("masonry", Vector3(px, deck * 0.5 - 0.2, zc), Vector3(0.42, deck * 0.5 - 0.2, hw + 0.08), bas, Color.WHITE.darkened(0.1), "block_top")
		_box("masonry", Vector3(px, 0.6, zc + hw + 0.2), Vector3(0.3, 0.6, 0.3), Basis(Vector3.UP, PI * 0.25), Color.WHITE.darkened(0.2), "block_top")
	_pier_foam(p, piers, zc, hw)
	var stops: Array = [xa] + piers + [xb]
	var wset := {}  # 다리 밑 물 칸 — 끝 칸 채움은 물 위만(땅 칸은 땅 쌓은 돌이 이미 벽 — 겹치면 두 벽돌 무늬가 어긋나 겹쳐 보였다)
	for w: Array in p.get("water", []):
		wset[int(w[0])] = true
	for i in stops.size() - 1:
		var s0: float = float(stops[i]) + (0.42 if i > 0 else 0.0)
		var s1: float = float(stops[i + 1]) - (0.42 if i < stops.size() - 2 else 0.0)
		var cx := (s0 + s1) * 0.5
		var r := (s1 - s0) * 0.5
		var spring := deck - 0.42 - r * 0.85
		var end_span := i == 0 or i == stops.size() - 2
		_span_fill(s0, s1, cx, r, spring, deck, zc, hw, end_span, wset)
		if not end_span:
			_arch_ring(cx, spring, zc + hw, r, 1.0)
			_arch_ring(cx, spring, zc - hw, r, -1.0)
	var x := xa
	while x < xb:
		var w := rnd.randf_range(0.42, 0.62)
		_box("masonry", Vector3(x + w * 0.5, deck - 0.06, zc), Vector3(w * 0.5, 0.06, hw + 0.05), bas, Color.WHITE, "flag")
		for side: float in [-1.0, 1.0]:
			if rnd.randf() < 0.78:
				_box("masonry", Vector3(x + w * 0.5, deck + 0.14, zc + side * (hw - 0.02)), Vector3(w * 0.5, 0.14, 0.09), bas, Color.WHITE, "block_top")
		x += w
	# 담쟁이(2026-12-20): 홍예 꼭대기(열린 곳) 앞에 매달면 다리 밑에 붙은 판처럼 떠 보였다 — 가장 가까운 기둥 옆 벽(홍예 채움)에 붙여
	# 홍예 곡선 위에서 끝내고, 벽에 드리운 그늘 판(어둡게·오른쪽 아래로 비킴)을 뒤에 깐다
	for px: float in p.get("ivy", []):
		var near_p: float = piers[0] if not piers.is_empty() else px
		for q: float in piers:
			if absf(q - px) < absf(near_p - px):
				near_p = q
		var vx := near_p + signf(px - near_p + 0.001) * 0.62
		var span_r := 99.0
		var span_c := vx
		for i in stops.size() - 1:
			var a0: float = float(stops[i]) + (0.42 if i > 0 else 0.0)
			var a1: float = float(stops[i + 1]) - (0.42 if i < stops.size() - 2 else 0.0)
			if vx > a0 and vx < a1:
				span_c = (a0 + a1) * 0.5
				span_r = (a1 - a0) * 0.5
		var ln := 0.6
		while ln < 1.8 and (span_r > 90.0 or deck - 0.2 - ln - 0.3 > _arch_y(vx, span_c, span_r, deck - 0.42 - span_r * 0.85) + 0.32):
			ln += 0.3
		_ivy(Vector3(vx, 0, zc + hw + 0.06), Vector3.RIGHT, Vector3(0, 0, 1), deck - 0.2, ln, rnd)
	_bridge_shade(p, xa, xb, zc, hw)
	# 다리 칸: 캐릭터는 판 위, 밑은 원래 그림(물이면 물)
	var row := floori(zc)
	for cx2 in range(ceili(xa), floori(xb) + 1):
		var c := Vector2i(cx2, row)
		if mv.grid.in_bounds(c) and float(mv.grid.height(c)) >= deck - 0.01:
			mv._bridge_h[c] = deck
	for w: Array in p.get("water", []):
		mv._bridge_vis[Vector2i(int(w[0]), int(w[1]))] = "water"


## 섬 제단: 둥근 단 둘·가운데 돌, 선돌 고리(앞쪽은 쓰러진 돌 — 가리지 않게), 석상 둘
func _p_altar(p: Dictionary) -> void:
	var x := float(p["x"])
	var z := float(p["z"])
	var c := Vector3(x, _y(p, x, z), z)
	_cyl("masonry", c, 1.6, 0.16, 16, 1.0, Color.WHITE)
	_cyl("flag", c + Vector3(0, 0.16, 0), 1.25, 0.14, 16, 1.0, Color.WHITE)
	_cyl("carved", c + Vector3(0, 0.3, 0), 0.55, 0.22, 10, 0.95, Color.WHITE)
	for i in 9:
		var a := TAU * i / 9 + 0.2
		var q := c + Vector3(cos(a) * 2.05, 0, sin(a) * 1.85)
		if sin(a) > 0.55:
			_box("carved", q + Vector3(0, 0.14, 0), Vector3(0.5, 0.14, 0.16), Basis(Vector3.UP, a + PI * 0.5), Color.WHITE.darkened(0.1), "block_top")
			continue
		var hgt := rnd.randf_range(0.9, 1.6)
		var b := Basis(Vector3.UP, a + PI * 0.5).rotated(Vector3(cos(a + PI * 0.5), 0, sin(a + PI * 0.5)), rnd.randf_range(-0.12, 0.12))
		_box("carved", q + Vector3(0, hgt * 0.5, 0), Vector3(0.22, hgt * 0.5, 0.14), b, Color.WHITE, "block_top")


## 돌 의자(남쪽을 봄 — 호박 정원): 받침·앉는 돌·높은 등받이·팔걸이
func _p_seat(p: Dictionary) -> void:
	var x := float(p["x"])
	var z := float(p["z"])
	var y := _y(p, x, z)
	_box("masonry", Vector3(x, y + 0.07, z + 0.02), Vector3(0.56, 0.07, 0.46), Basis(), Color.WHITE, "block_top")
	_box("carved", Vector3(x, y + 0.31, z + 0.04), Vector3(0.42, 0.17, 0.34), Basis(), Color.WHITE, "block_top")
	_box("carved", Vector3(x, y + 0.88, z - 0.3), Vector3(0.42, 0.74, 0.1), Basis(), Color.WHITE, "block_top")
	_box("masonry", Vector3(x, y + 1.68, z - 0.3), Vector3(0.48, 0.07, 0.14), Basis(), Color.WHITE, "block_top")
	_box("carved", Vector3(x, y + 1.8, z - 0.3), Vector3(0.2, 0.09, 0.1), Basis(), Color.WHITE, "block_top")
	for s: float in [-1.0, 1.0]:
		_box("masonry", Vector3(x + s * 0.44, y + 0.42, z + 0.04), Vector3(0.09, 0.28, 0.36), Basis(), Color.WHITE, "block_top")


## 덩굴 시렁(2026-12-24 호박 정원): 나무 기둥 두 줄 + 들보 + 가로대, 앞 들보에 늘어진 덩굴. 가로대 사이가 넓어 밑에 선 사람이 보인다.
func _p_pergola(p: Dictionary) -> void:
	var x0 := float(p["x0"])
	var x1 := float(p["x1"])
	var z0 := float(p["z0"])
	var z1 := float(p["z1"])
	var hgt := float(p.get("h", 2.4))
	var n := int(p.get("n", 5))
	var y := _y(p, x0, z0)
	var wood := Color(0.62, 0.44, 0.31)
	for i in n:
		var x := lerpf(x0, x1, float(i) / (n - 1))
		for z: float in [z0, z1]:
			_box("masonry", Vector3(x, y + 0.1, z), Vector3(0.2, 0.1, 0.18), Basis(), Color.WHITE, "block_top")
			_box("block_top", Vector3(x, y + hgt * 0.5, z), Vector3(0.1, hgt * 0.5, 0.1), Basis(), wood, "block_top")
	for z: float in [z0, z1]:
		_box("block_top", Vector3((x0 + x1) * 0.5, y + hgt, z), Vector3((x1 - x0) * 0.5 + 0.35, 0.09, 0.09), Basis(), wood.lightened(0.06), "block_top")
	var m := (n - 1) * 2
	for i in m + 1:
		var x := lerpf(x0, x1, float(i) / m)
		_box("block_top", Vector3(x, y + hgt + 0.13, (z0 + z1) * 0.5), Vector3(0.06, 0.05, (z1 - z0) * 0.5 + 0.3), Basis(), wood.lightened(0.1), "block_top")
	for i in roundi((x1 - x0) * 2.0):  # 뒤 들보는 빽빽하게, 앞은 기둥 둘레만(밑에 선 사람을 가리지 않게)
		_ivy(Vector3(x0 + i * 0.5 + 0.25, 0, z0 + 0.12 + 0.02 * (i % 3)), Vector3.RIGHT, Vector3(0, 0, 1), y + hgt + 0.2, rnd.randf_range(1.3, 2.6), rnd)
	for i in n:
		for k in 2:
			_ivy(Vector3(lerpf(x0, x1, float(i) / (n - 1)) + (k - 0.5) * 0.5, 0, z1 + 0.13 + 0.02 * k), Vector3.RIGHT, Vector3(0, 0, 1), y + hgt + 0.2, rnd.randf_range(1.2, 2.2), rnd)


func _p_stepping(p: Dictionary) -> void:
	var x := float(p["x"])
	var z := float(p["z"])
	_cyl("flag", Vector3(x, _y(p, x, z), z), 0.42, 0.06, 7, 1.0)


func _p_stele(p: Dictionary) -> void:
	var x := float(p["x"])
	var z := float(p["z"])
	var s := float(p.get("s", 1.0))
	var y := _y(p, x, z)
	var b := Basis(Vector3(0, 0, 1), float(p.get("tilt", 0.0)))
	_box("masonry", Vector3(x, y + 0.14, z), Vector3(0.55 * s, 0.14, 0.32 * s), Basis(), Color.WHITE, "block_top")
	_box("masonry", Vector3(x, y + 0.34, z), Vector3(0.42 * s, 0.08, 0.26 * s), Basis(), Color.WHITE, "block_top")
	_box("carved", Vector3(x, y + 0.42 + 0.9 * s, z), Vector3(0.34 * s, 0.9 * s, 0.13 * s), b, Color.WHITE, "block_top")
	_box("masonry", Vector3(x, y + 0.42 + 1.85 * s, z), Vector3(0.4 * s, 0.08, 0.18 * s), b, Color.WHITE, "block_top")


## 감시탑 폐허: 받침·모서리 기둥 높이 다르게(무너진 윗단)·남쪽 창
func _p_tower(p: Dictionary) -> void:
	var x := float(p["x"])
	var z := float(p["z"])
	var hgt := float(p.get("h", 3.0))
	var k := float(p.get("s", 1.0))  # 가로 크기(담 모서리 탑은 담 두께보다 넓게)
	var y := _y(p, x, z)
	_box("masonry", Vector3(x, y + 0.2, z), Vector3(1.25 * k, 0.2, 1.05 * k), Basis(), Color.WHITE, "block_top")
	for q: Array in [[-1, -1, 1.0], [1, -1, 0.75], [1, 1, 0.55], [-1, 1, 0.9]]:
		var hq: float = hgt * float(q[2])
		_box("masonry", Vector3(x + float(q[0]) * 0.62 * k, y + 0.4 + hq * 0.5, z + float(q[1]) * 0.5 * k), Vector3(0.5 * k, hq * 0.5, 0.42 * k), Basis(), Color.WHITE, "block_top")
	_box("masonry", Vector3(x, y + 0.4 + hgt * 0.27, z), Vector3(1.05 * k, hgt * 0.27, 0.9 * k), Basis(), Color.WHITE, "block_top")
	_recess(x - 0.2, x + 0.2, y + 1.1, y + 1.6, z + 0.93 * k)
	_rubble(Vector3(x + 1.4 * k, y, z + 1.1 * k), 5, 0.5)


## 성가퀴: (x0, z0) → (x1, z1) 줄을 따라 이빨 돌. y = 담 윗면
func _merlons(x0: float, z0: float, x1: float, z1: float, y: float) -> void:
	var a := Vector3(x0, y, z0)
	var b := Vector3(x1, y, z1)
	var ln := a.distance_to(b)
	var n := maxi(1, roundi((ln - 0.42) / 0.84))
	var along_x := absf(x1 - x0) >= absf(z1 - z0)
	for i in n + 1:
		var c := a.lerp(b, (0.21 + (ln - 0.42) * float(i) / n) / ln)
		_box("masonry", c + Vector3(0, 0.22, 0), Vector3(0.21, 0.22, 0.13) if along_x else Vector3(0.13, 0.22, 0.21), Basis(), Color.WHITE, "block_top")


## 탑·문루 윗면 바닥(판석, 성가퀴보다 어둡게)
func _deck(x0: float, x1: float, z0: float, z1: float, y: float) -> void:
	_quad1("flag", Vector3(x0, y, z0), Vector3(x1, y, z0), Vector3(x1, y, z1), Vector3(x0, y, z1), Vector3.UP, Color.WHITE.darkened(0.35))


func _p_merlons(p: Dictionary) -> void:
	_merlons(float(p["x0"]), float(p["z0"]), float(p["x1"]), float(p["z1"]), float(p["y"]))


## 성한 네모 탑: 밑단 + 몸통 + 내민 띠 + 성가퀴 + 앞면 살받이 틈. w·d = 반 너비
func _p_turret(p: Dictionary) -> void:
	var x := float(p["x"])
	var z := float(p["z"])
	var hgt := float(p.get("h", 4.4))
	var w := float(p.get("w", 0.8))
	var d := float(p.get("d", 1.1))
	var y := _y(p, x, z)
	_box("masonry", Vector3(x, y + 0.15, z), Vector3(w + 0.1, 0.15, d + 0.1), Basis(), Color.WHITE, "block_top")
	_box("masonry", Vector3(x, y + hgt * 0.5, z), Vector3(w, hgt * 0.5, d), Basis(), Color.WHITE, "block_top")
	_box("masonry", Vector3(x, y + hgt + 0.1, z), Vector3(w + 0.12, 0.1, d + 0.12), Basis(), Color.WHITE, "block_top")
	_deck(x - w, x + w, z - d, z + d, y + hgt + 0.21)
	var t := y + hgt + 0.2
	var ew := w + 0.12
	var ed := d + 0.12
	_merlons(x - ew, z + ed - 0.13, x + ew, z + ed - 0.13, t)
	_merlons(x - ew, z - ed + 0.13, x + ew, z - ed + 0.13, t)
	if ed > 0.7:
		_merlons(x - ew + 0.13, z - ed + 0.5, x - ew + 0.13, z + ed - 0.5, t)
		_merlons(x + ew - 0.13, z - ed + 0.5, x + ew - 0.13, z + ed - 0.5, t)
	_quad1("void", Vector3(x - 0.07, y + hgt * 0.5, z + d + 0.01), Vector3(x + 0.07, y + hgt * 0.5, z + d + 0.01),
		Vector3(x + 0.07, y + hgt * 0.5 + 0.7, z + d + 0.01), Vector3(x - 0.07, y + hgt * 0.5 + 0.7, z + d + 0.01), Vector3(0, 0, 1), Color.WHITE)


## 성문 문루(남쪽을 봄): 양쪽 탑 사이 아치 문("open": 열린 문). z = 성벽 앞면 — 몸통은 0.6, 탑은 0.9 앞으로 나온다(문짝은 성벽 면보다 앞 — 뒤면 담에 묻힌다)
func _p_gatehouse(p: Dictionary) -> void:
	var x := float(p["x"])
	var z := float(p["z"])
	var y := _y(p, x, z)
	var hgt := float(p.get("h", 3.9))
	var r := 1.05  # 문 반 너비
	var spring := y + 1.75
	var hw := 1.6
	var zf := z + 0.6
	var zb := z - 2.0
	var zm := (zf + zb) * 0.5
	var hd := (zf - zb) * 0.5
	for s: float in [-1.0, 1.0]:
		_p_turret({"x": x + s * (hw + 0.65), "y": y, "z": z - 0.55, "h": hgt + 0.7, "w": 0.72, "d": 1.45})
		_box("masonry", Vector3(x + s * (r + hw) * 0.5, y + hgt * 0.5, zm), Vector3((hw - r) * 0.5, hgt * 0.5, hd), Basis(), Color.WHITE, "block_top")
	# 아치 위 벽: 세로 조각을 아치 곡선까지만 내린다
	var n := 14
	for i in n:
		var x0 := -r + 2.0 * r * i / n
		var x1 := -r + 2.0 * r * (i + 1) / n
		var xm := (x0 + x1) * 0.5
		var lo := spring + sqrt(maxf(0.0, r * r - xm * xm))
		_box("masonry", Vector3(x + xm, (lo + y + hgt) * 0.5, zm), Vector3((x1 - x0) * 0.5, (y + hgt - lo) * 0.5, hd), Basis(), Color.WHITE, "block_top")
	_arch(x, spring, zf - 0.02, r, 0.12, "carved", 11)
	_box("masonry", Vector3(x, y + hgt + 0.08, zm), Vector3(hw, 0.08, hd + 0.08), Basis(), Color.WHITE, "block_top")
	_deck(x - hw, x + hw, zb, zf - 0.1, y + hgt + 0.17)
	_merlons(x - hw, zf - 0.08, x + hw, zf - 0.08, y + hgt + 0.16)
	# 문짝: 안으로 0.4 들어간 나무 널 두 짝(아치 모양) + 쇠띠
	var zd := zf - 0.4
	if bool(p.get("open", false)):  # 열린 성문(일곱째 관문): 문짝은 양옆 벽에 붙어 있고 길이 뚫려 있다
		for s: float in [-1.0, 1.0]:
			_box("block_top", Vector3(x + s * (r - 0.06), (y + spring) * 0.5, zm), Vector3(0.06, (spring - y) * 0.5, hd - 0.3), Basis(), Color(0.72, 0.47, 0.3), "block_top")
		_box("masonry", Vector3(x, y + 0.02, zf + 0.1), Vector3(r + 0.15, 0.02, 0.2), Basis(), Color.WHITE, "block_top")
		return
	_recess(x - r, x + r, y, spring, zd - 0.12)
	for i in 8:
		var a := -r + 2.0 * r * i / 8
		var b := -r + 2.0 * r * (i + 1) / 8
		var m := (a + b) * 0.5
		var top := spring + sqrt(maxf(0.0, r * r - m * m)) - 0.02
		var gap := 0.02 if i == 3 or i == 4 else 0.004
		_box("block_top", Vector3(x + m, (y + top) * 0.5, zd), Vector3((b - a) * 0.5 - gap, (top - y) * 0.5, 0.06), Basis(), Color(0.72, 0.47, 0.3).darkened(0.16 * (i % 2)), "block_top")
	for h: float in [0.4, 1.5]:
		for s: float in [-1.0, 1.0]:
			_box("iron", Vector3(x + s * r * 0.52, y + h, zd + 0.08), Vector3(r * 0.44, 0.05, 0.03), Basis(), Color.WHITE, "iron")
	_box("masonry", Vector3(x, y + 0.05, zf + 0.1), Vector3(r + 0.15, 0.05, 0.2), Basis(), Color.WHITE, "block_top")


func _p_pier(p: Dictionary) -> void:
	var x := float(p["x"])
	var z := float(p["z"])
	var hgt := float(p.get("h", 2.6)) * (rnd.randf_range(0.45, 0.7) if bool(p.get("broken", false)) else 1.0)
	var y := _y(p, x, z)
	var b := Basis(Vector3.UP, float(p.get("rot", 0.0)))
	_box("masonry", Vector3(x, y + 0.15, z), Vector3(0.5, 0.15, 0.46), b, Color.WHITE, "block_top")
	_box("masonry", Vector3(x, y + 0.3 + hgt * 0.5, z), Vector3(0.42, hgt * 0.5, 0.4), b, Color.WHITE, "block_top")
	if not bool(p.get("broken", false)):
		_box("masonry", Vector3(x, y + 0.3 + hgt + 0.08, z), Vector3(0.48, 0.08, 0.46), b, Color.WHITE, "block_top")
	else:
		_rubble(Vector3(x, y, z + 0.6), 3, 0.4)


func _p_fallen(p: Dictionary) -> void:
	var x := float(p["x"])
	var z := float(p["z"])
	_box("carved", Vector3(x, _y(p, x, z) + 0.2, z), Vector3(0.55, 0.2, 0.2), Basis(Vector3.UP, float(p.get("rot", 0.0))), Color.WHITE, "carved")


func _p_wall_low(p: Dictionary) -> void:
	var x0 := float(p["x"])
	var z0 := float(p["z"])
	var ln := float(p.get("len", 2.0))
	var y := _y(p, x0, z0)
	# 2026-12-20: 조각 사이 0.02 틈(세로 실선) 없이 맞붙이고, 높이는 이웃끼리 크게 튀지 않게(무너진 담 윤곽)
	var hh := rnd.randf_range(0.35, 0.7)
	# 돌리면 돌도 그 방향으로 줄짓는다(2026-12-29 — 자리는 가로로 두고 돌만 돌려서 토막토막 떨어져 보였다). 담 가운데는 그대로
	var turn := Basis(Vector3.UP, float(p.get("rot", 0.0)))
	var mid := Vector3(x0 + ln * 0.5, 0.0, z0)
	for i in int(ln / 0.5):
		hh = clampf(hh + rnd.randf_range(-0.22, 0.22), 0.15, 0.78)
		_box("ashlar", mid + turn * Vector3(i * 0.5 + 0.25 - ln * 0.5, 0.0, 0.0) + Vector3(0.0, y + hh * 0.5, 0.0), Vector3(0.25, hh * 0.5, 0.2), turn, Color.WHITE.darkened(0.06 * (i % 2)), "block_top")
	_rubble(Vector3(x0 + ln * 0.5, y, z0 + 0.5), 4, ln * 0.4)


## 나무는 여기서 그물로 짓지 않는다(2026-12-22 — 잎 판 뭉치가 키트 나무 옆에서 따로 놀았다): map_decor가 kit_trees를 맵 소품과 함께 세운다
func _p_tree(_p: Dictionary) -> void:
	pass


## art.ruin_build의 tree·bush 조각 → 키트 소품 목록(맵 소품 형식). 붉은 잎 = tree_russet(기존 활엽수 원본에서 물들인 그림), 초록 = tree_broadleaf.
static func kit_trees(builds: Array) -> Array:
	var out: Array = []
	for p: Dictionary in builds:
		var k := String(p.get("kind", ""))
		if k != "tree" and k != "bush":
			continue
		var x := float(p["x"])
		var z := float(p["z"])
		var cell := Vector2i(floori(x), floori(z))
		var r := absi(hash(Vector2i(roundi(x * 10.0), roundi(z * 10.0))))
		var red := String(p.get("leaf", "leaves_green")) == "leaves_red"
		var d := {"at": [cell.x, cell.y], "flip": r % 2 == 1, "dx": (x - cell.x - 0.5) * V.T, "dy": (z - cell.y - 0.8) * V.T}
		if k == "tree":
			d["id"] = "tree_russet" if red else "tree_broadleaf"
			d["v"] = ["a", "b", "c"][(r / 2) % 3]
			d["scale"] = 0.85 * float(p.get("s", 1.0))
		else:
			d["id"] = "bush"
			d["v"] = "dry" if red else "a"
			d["scale"] = 0.8 * float(p.get("s", 1.0))
		out.append(d)
	return out


func _fern(x: float, z: float, s := 1.0) -> void:
	var c := Vector3(x, gy(x, z) + 0.3 * s, z)
	var right := Vector3.RIGHT * 0.42 * s
	var up := Vector3.UP * 0.32 * s + CAM_UP * 0.05
	var st := _st("fern")
	var n := Vector3(0, 1, 0.3).normalized()
	for q: Array in [[c - right + up, Vector2(0, 0)], [c + right - up, Vector2(1, 1)], [c + right + up, Vector2(1, 0)],
			[c - right + up, Vector2(0, 0)], [c - right - up, Vector2(0, 1)], [c + right - up, Vector2(1, 1)]]:
		st.set_normal(n)
		st.set_color(Color.WHITE)
		st.set_uv(q[1])
		st.add_vertex(q[0])


func _p_bush(_p: Dictionary) -> void:
	pass  # kit_trees


func _p_fern(p: Dictionary) -> void:
	_fern(float(p["x"]), float(p["z"]), float(p.get("s", 1.0)))


## 풀 칸에 고사리·덤불 흩뿌림(높이 > low, 물·계단·skip 사각형 밖) — 막힘 없는 장식
func _p_flora(p: Dictionary) -> void:
	var r2 := RandomNumberGenerator.new()
	r2.seed = int(p.get("seed", 99))
	var fern_k := float(p.get("fern", 0.12))
	var bush_k := float(p.get("bush", 0.08))
	var low := float(p.get("low", 1.0))
	var skips: Array = p.get("skip", [])
	for c: Vector2i in mv.grid.all_cells():
		var roll := r2.randf()
		var px := c.x + r2.randf_range(0.2, 0.8)
		var pz := c.y + r2.randf_range(0.2, 0.8)
		var s := r2.randf_range(0.8, 1.2)
		var dark := r2.randf() < 0.6
		if mv.grid.surface_id(c) != "" or mv.ruin_t.is_stair(c) or mv.ruin_t.top_h(c) <= low or mv.grid.has_flag(c, "wall"):
			continue
		if not mv.ruin_t.top_key(c) in ["grass", "grass_dry", "moss", "rock_top"] or mv._bridge_h.has(c):
			continue
		var skip := false
		for r: Array in skips:
			if c.x >= int(r[0]) and c.y >= int(r[1]) and c.x <= int(r[2]) and c.y <= int(r[3]):
				skip = true
		if skip:
			continue
		if roll < fern_k:
			_fern(px, pz, s)
		elif roll < fern_k + bush_k:
			mv.decor_b._add_prop("bush", "a" if dark else "dry", Vector3(px, gy(px, pz), pz), c, {"scale": 0.7 * s, "flip": int(px * 10.0) % 2 == 1})


func _p_falls(p: Dictionary) -> void:
	_falls.append([float(p["x0"]), float(p["x1"]), float(p["top"]), float(p["bot"]), float(p["z"]), float(p.get("out", 0.4))])


## 폭포 판: 세로 결이 흘러내리고 아래로 갈수록 흰 거품(water_fall.gdshader)
func _fall_sheet(x0: float, x1: float, top: float, bot: float, z: float, out: float) -> MeshInstance3D:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var rows := 10
	for i in rows:
		var t0 := float(i) / rows
		var t1 := float(i + 1) / rows
		var q := [Vector3(x0, lerpf(top, bot, t0), z + out * pow(t0, 0.6)), Vector3(x1, lerpf(top, bot, t0), z + out * pow(t0, 0.6)),
			Vector3(x1 + 0.1 * t1, lerpf(top, bot, t1), z + out * pow(t1, 0.6)), Vector3(x0 - 0.1 * t1, lerpf(top, bot, t1), z + out * pow(t1, 0.6))]
		var u := [Vector2(0, t0), Vector2(1, t0), Vector2(1, t1), Vector2(0, t1)]
		for k: int in [0, 1, 2, 0, 2, 3]:
			st.set_normal(Vector3(0, 0.3, 1).normalized())
			st.set_uv(u[k])
			st.add_vertex(q[k])
	var mi := MeshInstance3D.new()
	mi.name = "ruin_falls"
	mi.mesh = st.commit()
	var m := ShaderMaterial.new()
	m.shader = FALLS_SHADER
	m.set_shader_parameter("time_off", x0 * 0.37)
	var wa: Dictionary = mv.art().get("water", {})
	if not wa.is_empty():  # 떨어지는 물도 그 맵의 물빛
		var wc := Color(String(wa.get("col", "#5f8069")))
		m.set_shader_parameter("body_col", wc.lightened(0.08))
		m.set_shader_parameter("deep_col", Color(String(wa.get("deep", "#2a4540"))).lerp(wc, 0.35))
	mi.material_override = m
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return mi


## 폭포 밑 물보라 판(ruin_falls.gdshader mist)
func _fall_mist(x0: float, x1: float, bot: float, z: float) -> MeshInstance3D:
	var qm := QuadMesh.new()
	qm.size = Vector2(x1 - x0 + 0.9, 1.3)
	var mi := MeshInstance3D.new()
	mi.name = "ruin_mist"
	mi.mesh = qm
	mi.position = Vector3((x0 + x1) * 0.5, bot + 0.62, z + 0.22)
	var m := ShaderMaterial.new()
	m.shader = MIST_SHADER
	m.set_shader_parameter("mist", true)
	m.render_priority = 2
	mi.material_override = m
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return mi


## 홍예 채움(2026-12-20 — 0.25 폭 상자 계단은 아래가 홍예 고리(원)와 다른 타원이라 고리 밑으로 계단 모양이 비어져 나왔다):
## 앞·뒤 면을 홍예 곡선(가로 r·세로 0.85r 타원) 그대로 잘게 따라 한 판으로. 끝 칸은 땅 높이에서 자른다.
func _span_fill(s0: float, s1: float, cx: float, r: float, spring: float, deck: float, zc: float, hw: float, end_span: bool, wset := {}) -> void:
	var steps := maxi(8, ceili((s1 - s0) * 16.0))
	var col := Color.WHITE.darkened(0.05)
	var top := deck - 0.12
	for k in steps:
		var xa := lerpf(s0, s1, float(k) / steps)
		var xb := lerpf(s0, s1, float(k + 1) / steps)
		var ya := _arch_y(xa, cx, r, spring)
		var yb := _arch_y(xb, cx, r, spring)
		if end_span and not wset.is_empty() and not wset.has(floori((xa + xb) * 0.5)):
			continue
		if end_span:
			if gy(xa, zc) > 0.5:
				ya = minf(ya, gy(xa, zc))
			if gy(xb, zc) > 0.5:
				yb = minf(yb, gy(xb, zc))
		if top - maxf(ya, yb) < 0.01:
			continue
		for side: float in [1.0, -1.0]:
			var z := zc + side * hw
			_quad1("masonry", Vector3(xa, ya, z), Vector3(xb, yb, z), Vector3(xb, top, z), Vector3(xa, top, z), Vector3(0, 0, side), col)
		# 밑면(홍예 안쪽 — 그늘)
		_quad1("masonry", Vector3(xa, ya, zc - hw), Vector3(xb, yb, zc - hw), Vector3(xb, yb, zc + hw), Vector3(xa, ya, zc + hw), Vector3(0, -1, 0), col.darkened(0.4))


func _arch_y(x: float, cx: float, r: float, spring: float) -> float:
	var u := clampf((x - cx) / r, -1.0, 1.0)
	return spring + sqrt(1.0 - u * u) * r * 0.85


## 홍예 고리(채움 곡선과 같은 타원 — 고리 안쪽 = 홍예 끝): 앞으로 0.03 내민 띠, 틈 없이 홍예돌을 명암으로만 나눔, 바깥 윗면 1도트 빛 테.
func _arch_ring(cx: float, spring: float, z: float, r: float, side: float) -> void:
	var segs := 13
	var zf := z + side * 0.004  # 2026-12-20: 0.03 내밀면 바깥 윗면이 홍예 위 흰 호(실선) — 벽과 거의 한 면, 명암으로만 홍예돌
	var zb := z - side * 0.06
	for k in segs:
		var a0 := PI * float(k) / segs
		var a1 := PI * float(k + 1) / segs
		var p0 := Vector3(cx + cos(a0) * r, spring + sin(a0) * r * 0.85, 0)
		var p1 := Vector3(cx + cos(a1) * r, spring + sin(a1) * r * 0.85, 0)
		var q0 := Vector3(cx + cos(a0) * (r + 0.3), spring + sin(a0) * (r + 0.3) * 0.85, 0)
		var q1 := Vector3(cx + cos(a1) * (r + 0.3), spring + sin(a1) * (r + 0.3) * 0.85, 0)
		var col := Color.WHITE.lightened(0.06) if k == segs / 2 else (Color.WHITE.darkened(0.02) if k % 2 == 0 else Color.WHITE.darkened(0.12))  # 홍예돌 하나씩 명암(틈 선 없이)
		var f := func(v: Vector3, zz: float) -> Vector3: return Vector3(v.x, v.y, zz)
		_quad1("masonry", f.call(p0, zf), f.call(p1, zf), f.call(q1, zf), f.call(q0, zf), Vector3(0, 0, side), col)
		var om := Vector3(cos((a0 + a1) * 0.5), sin((a0 + a1) * 0.5), 0)  # 안쪽(홍예 밑면) 방향의 반대
		_quad1("masonry", f.call(p0, zf), f.call(p1, zf), f.call(p1, zb), f.call(p0, zb), -om, col.darkened(0.3))


## 다리 기둥 물가 테(2026-12-20): 물 표면 테는 물 칸 경계에서만 생겨 물속에 선 기둥에는 테가 없었다 — 기둥·물가름돌 둘레에 들쭉날쭉한 밝은 물거품 띠.
func _pier_foam(p: Dictionary, piers: Array, zc: float, hw: float) -> void:
	if p.get("water", []).is_empty():
		return
	var wy := _water_y(p)
	wy += 0.06
	for px: float in piers:
		var rect := [Vector2(px - 0.42, zc - hw - 0.08), Vector2(px + 0.42, zc - hw - 0.08), Vector2(px + 0.42, zc + hw + 0.08), Vector2(px - 0.42, zc + hw + 0.08)]
		_foam_ring(rect, wy, hash(int(px * 10.0)))
		var d := 0.3 * sqrt(2.0)
		var cz := zc + hw + 0.2
		_foam_ring([Vector2(px, cz - d), Vector2(px + d, cz), Vector2(px, cz + d), Vector2(px - d, cz)], wy + 0.002, hash(int(px * 10.0) + 7))


func _foam_ring(poly: Array, y: float, seed_v: int) -> void:
	var fr := RandomNumberGenerator.new()
	fr.seed = seed_v
	var pts: Array = []
	for i in poly.size():
		var a: Vector2 = poly[i]
		var b: Vector2 = poly[(i + 1) % poly.size()]
		var n := maxi(2, ceili(a.distance_to(b) * 10.0))
		for k in n:
			pts.append(a.lerp(b, float(k) / n))
	var ctr := Vector2.ZERO
	for q: Vector2 in pts:
		ctr += q
	ctr /= pts.size()
	# 2026-12-20 다시: 고른 흰 띠가 기둥 둘레에 그은 흰 실선(남북 변은 세로 선)으로 보였다 → 둘레를 따라 매끈하게 변하는 너비·끊김(거품 덩이),
	# 옅게(가장 진한 곳 0.5), 남북으로 뻗은 변(화면 세로)은 더 가늘고 옅게
	var ph := fr.randf() * TAU
	var wid: Array = []
	var alp: Array = []
	for i in pts.size():
		var t := float(i) / pts.size() * TAU
		var nz := 0.5 + 0.3 * sin(t * 3.0 + ph) + 0.2 * sin(t * 7.0 + ph * 2.3)
		var a: Vector2 = pts[i]
		var b: Vector2 = pts[(i + 1) % pts.size()]
		var vert := absf((b - a).normalized().y) > 0.8  # 남북으로 뻗은 변
		wid.append((0.03 + 0.09 * nz) * (0.5 if vert else 1.0))
		alp.append(clampf((nz - 0.3) * 1.4, 0.0, 1.0) * (0.25 if vert else 0.5))
	for i in pts.size():
		var j := (i + 1) % pts.size()
		var a: Vector2 = pts[i]
		var b: Vector2 = pts[j]
		var oa := a + (a - ctr).normalized() * float(wid[i])
		var ob := b + (b - ctr).normalized() * float(wid[j])
		var ia := Color(0.72, 0.82, 0.82, float(alp[i]))
		var ib := Color(0.72, 0.82, 0.82, float(alp[j]))
		var oc := Color(0.62, 0.74, 0.76, 0.0)
		if float(alp[i]) + float(alp[j]) < 0.01:
			continue
		_quad("foam", Vector3(a.x, y, a.y), Vector3(b.x, y, b.y), Vector3(ob.x, y, ob.y), Vector3(oa.x, y, oa.y), Vector3.UP, [ia, ib, oc, oc])


## 다리 밑 그늘(2026-12-20 원근감): 갑판 밑 물은 어둡고 북쪽으로 옅어진다 — 홍예 사이로 보이는 물이 다리 밑으로 읽힌다(전: 다리 앞뒤 물이 같은 밝기라 다리가 물에 붙은 판)
func _bridge_shade(p: Dictionary, xa: float, xb: float, zc: float, hw: float) -> void:
	var wy := _water_y(p)
	if wy > 90.0:
		return
	wy += 0.07
	var dark := Color(0.02, 0.04, 0.08, 0.55)
	var none := Color(0.02, 0.04, 0.08, 0.0)
	var z_front := zc + hw + 0.05
	var z_back := zc - hw
	var z_far := zc - hw - 1.8
	_quad("veil", Vector3(xa, wy, z_back), Vector3(xb, wy, z_back), Vector3(xb, wy, z_front), Vector3(xa, wy, z_front), Vector3.UP, [dark, dark, dark, dark])
	_quad("veil", Vector3(xa, wy, z_far), Vector3(xb, wy, z_far), Vector3(xb, wy, z_back), Vector3(xa, wy, z_back), Vector3.UP, [none, none, dark, dark])
	# 앞 끝: 다리 앞면 밑 물에 곧은 경계선이 생기지 않게 남쪽으로 0.35 옅어지는 띠(밑동 그늘)
	var half := Color(0.02, 0.04, 0.08, 0.3)
	_quad("veil", Vector3(xa, wy, z_front), Vector3(xb, wy, z_front), Vector3(xb, wy, z_front + 0.35), Vector3(xa, wy, z_front + 0.35), Vector3.UP, [half, half, none, none])


## 다리 칸 둘레 물 높이(다리 칸 높이는 갑판 — 위·아래 줄 물 칸에서). 없으면 99
func _water_y(p: Dictionary) -> float:
	var wy := 99.0
	for w: Array in p.get("water", []):
		for dz in [-2, -1, 1, 2]:
			var c := Vector2i(int(w[0]), int(w[1]) + dz)
			if mv.grid.in_bounds(c):
				wy = minf(wy, float(mv.grid.height(c)))
	return wy


## 땅 닿는 그늘(2026-12-20 입체감): 소품 발밑에 부드러운 어두운 판 — 없으면 돌·기둥이 땅 위에 붙여 놓은 그림처럼 떠 보였다.
const CONTACT := {"column": [0.42, 0.42], "stele": [0.75, 0.45], "tower": [1.7, 1.4], "fallen": [0.75, 0.38], "statue": [0.5, 0.42],
	"altar": [1.9, 1.9], "seat": [0.75, 0.55], "rubble": [0.6, 0.6], "stepping": [0.5, 0.5], "wall_low": [0.0, 0.42]}


func _contact(p: Dictionary) -> void:
	var k := String(p.get("kind", ""))
	if not CONTACT.has(k) or not p.has("x") or not p.has("z"):
		return
	var s := float(p.get("s", 1.0))
	var rx := float(CONTACT[k][0]) * s
	var rz := float(CONTACT[k][1]) * s
	var x := float(p["x"])
	var z := float(p["z"])
	if k == "wall_low":
		rx = float(p.get("len", 2.0)) * 0.5 + 0.25
		x += float(p.get("len", 2.0)) * 0.5
	if k == "rubble":
		rx += float(p.get("spread", 0.4))
		rz += float(p.get("spread", 0.4))
	var y := _y(p, x, z) + 0.02
	var rot := float(p.get("rot", 0.0))
	var bas := Basis(Vector3.UP, rot)
	var cen := Color(0.03, 0.04, 0.08, 0.42)
	var rim := Color(0.03, 0.04, 0.08, 0.0)
	var c := Vector3(x, y, z + 0.08)
	var segs := 14
	for i in segs:
		var a0 := TAU * float(i) / segs
		var a1 := TAU * float(i + 1) / segs
		var p0 := c + bas * Vector3(cos(a0) * rx, 0, sin(a0) * rz)
		var p1 := c + bas * Vector3(cos(a1) * rx, 0, sin(a1) * rz)
		_tri("veil", c, p0, p1, Vector3.UP, cen, rim, rim)

extends "res://scenes/battle/ruin_props.gd"
## 바위 봉우리·물레바퀴(2026-12-22 그래픽 전면 개선 A·②):
## - 바위로 그리는 벽(art.ruin_walls "rock") 윗면은 넓고 평평한 얼룩 판이었다 → 안쪽 칸 드문드문 쪼개진 바위 봉우리를 솟게 해 실루엣을 깬다.
##   세 모양: spire(기운 뿔 셋) slab(겹쳐 누운 판) tor(쌓인 둥근 덩이). 이미 막힌 벽 칸 안에만 — 규칙·걷는 땅은 그대로. 맵 `art.crags`: false = 끔, 숫자 = 밀도 배율
## - art.ruin_build에 {"kind": "waterwheel", "x", "z", "r"} — 벽에 기댄 멈춘 물레
## 32칸 덩어리마다 그물을 나눠 화면 밖은 그리지 않는다.

const CHUNK := 32
const DENSITY := 0.16
const SurroundVoid := preload("res://scenes/battle/surround_void.gd")

var _gap: RefCounted = null


## parent 아래 봉우리·추가 소품
func build(parent: Node3D) -> void:
	var by := {}
	if mv.ruin_t.rock_walls and not (mv.art().get("crags", true) is bool and not bool(mv.art().get("crags", true))):
		var k: Variant = mv.art().get("crags", 1.0)
		var dens := DENSITY * (1.0 if k is bool else float(k))
		var taken := {}
		for c: Vector2i in mv.grid.all_cells():
			if spot(c, dens) and not taken.has(c):
				for dy in range(-1, 2):
					for dx in range(-1, 3):
						taken[c + Vector2i(dx, dy)] = true
				var ch := c / CHUNK
				if not by.has(ch):
					by[ch] = []
				by[ch].append(c)
	for ch: Vector2i in by:
		for c: Vector2i in by[ch]:
			_crag(c)
		_flush(parent, "crags_%d_%d" % [ch.x, ch.y])
	for p: Dictionary in mv.art().get("ruin_build", []):
		if String(p.get("kind", "")) == "waterwheel":
			_wheel(p)
	_flush(parent, "wheel")


## 봉우리를 세울 칸: 바위 덩이 안쪽(둘레가 모두 바위)이고 맨 아래 두 줄(화면 앞)이 아닌 곳
func spot(c: Vector2i, dens: float) -> bool:
	var t: RefCounted = mv.ruin_t
	if _gap == null:
		_gap = SurroundVoid.new(mv)
	if _gap.has(c):
		return false  # 맵 밖으로 이어진 허공 위
	if not t.is_rock(c) or c.y >= mv.grid.size.y - 3 or mv._props_at.has(c):
		return false
	# 얇은 바위 담(1~2칸)에도 작은 덩이로 — 좌우로 이어진 곳만(끝에서 비어져 나오지 않게)
	var thin := int(t._rock_d[c]) < 2
	if thin and not (t.is_rock(c + Vector2i.LEFT) and t.is_rock(c + Vector2i.RIGHT) or t.is_rock(c + Vector2i.UP) and t.is_rock(c + Vector2i.DOWN)):
		return false
	return mv._rand(c, Vector2i(1, 61), 101) < dens * (1.7 if thin else 1.0)


func _flush(parent: Node3D, nm: String) -> void:
	var meshes := commit_all()
	for k: String in meshes:
		var mi := MeshInstance3D.new()
		mi.name = "%s_%s" % [nm, k]
		mi.mesh = meshes[k]
		mi.material_override = mv._mats["rt_" + k]
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		parent.add_child(mi)


func _crag(c: Vector2i) -> void:
	rnd.seed = hash(Vector3i(c.x, c.y, 613))
	var y: float = mv.ruin_t.rock_h(c) - 0.25
	var o := Vector3(c.x + 0.5, y, c.y + 0.5)
	if int(mv.ruin_t._rock_d[c]) < 2:
		var wide: bool = mv.ruin_t.is_rock(c + Vector2i.LEFT) and mv.ruin_t.is_rock(c + Vector2i.RIGHT)
		_prism(o, 0.44, rnd.randf_range(0.6, 1.05), 0.7, rnd.randf_range(-0.12, 0.12), 6)
		_prism(o + (Vector3(0.5, 0, 0.08) if wide else Vector3(0.06, 0, 0.5)), 0.32, rnd.randf_range(0.42, 0.62), 0.72, 0.0, 5)
		return
	match int(mv.ruin_t._smooth3(c / 4 + Vector2i(31, 7)) * 3.0):  # 곁에서는 같은 모양 — 지질이 이어진다
		0:
			var lean := rnd.randf_range(-0.22, 0.22)
			for i in 3:
				var q := o + Vector3((i - 1) * 0.55, 0, rnd.randf_range(-0.35, 0.35))
				_prism(q, rnd.randf_range(0.34, 0.5), rnd.randf_range(0.8, 1.9) if i == 1 else rnd.randf_range(0.5, 1.1), 0.42, lean, 5)
		1:
			for i in 3:
				_prism(o + Vector3(i * 0.34 - 0.3, i * 0.22, 0.4 - i * 0.42), 0.85 - i * 0.14, 0.42, 0.86, 0.25, 6)
		_:
			_prism(o + Vector3(0, 0, 0.1), 0.82, 0.62, 0.8, 0.0, 7)
			_prism(o + Vector3(0.12, 0.55, -0.02), 0.6, 0.5, 0.78, 0.06, 6)
			if rnd.randf() < 0.6:
				_prism(o + Vector3(-0.8, 0, 0.5), 0.36, 0.42, 0.7, -0.1, 5)


## 깎인 바위 기둥: n각 밑면 → 좁고 기운 윗면(위는 rock_top, 옆은 rock). 면마다 해 쪽은 밝게.
func _prism(c: Vector3, r: float, h: float, taper: float, lean: float, n: int) -> void:
	var a0 := rnd.randf() * TAU
	var bot: Array[Vector3] = []
	var top: Array[Vector3] = []
	var tilt := Vector2(rnd.randf_range(-0.25, 0.25), rnd.randf_range(0.05, 0.3))
	for i in n:
		var a := a0 + TAU * (i + rnd.randf_range(-0.22, 0.22)) / n
		var rr := r * rnd.randf_range(0.85, 1.12)
		var d := Vector3(cos(a), 0, sin(a) * 0.85)
		bot.append(c + d * rr)
		top.append(c + d * rr * taper + Vector3(lean * h, h - (d.x * tilt.x + d.z * tilt.y) * r, 0))
	var mid := Vector3.ZERO
	for p in top:
		mid += p / n
	for i in n:
		var j := (i + 1) % n
		var nn := (bot[i] + bot[j]) * 0.5 - c
		nn.y = 0.0
		var lit := 1.02 - 0.16 * nn.normalized().x  # 서쪽 면이 밝다(해는 북서)
		var hi := Color(lit, lit, lit)
		var lo := Color(lit * 0.62, lit * 0.62, lit * 0.64)
		_quad("rock", bot[i], bot[j], top[j], top[i], nn, [lo, lo, hi, hi])
		_tri("rock_top", mid, top[i], top[j], Vector3.UP, Color(1.05, 1.05, 1.03), Color(1.0, 1.0, 1.0), Color(1.0, 1.0, 1.0))


## 벽에 기댄 멈춘 물레: 바깥 테 두 겹·살 여덟·물받이 널. 몇 칸은 부러져 있다.
func _wheel(p: Dictionary) -> void:
	var r := float(p.get("r", 1.25))
	var c := Vector3(float(p["x"]), _y(p, float(p["x"]), float(p["z"])) + r * 0.94, float(p["z"]))
	var tone := Color(0.92, 0.88, 0.84)
	var N := 16
	for i in N:
		if i in [3, 4]:
			continue  # 부러진 테
		var a := TAU * (i + 0.5) / N
		var b := Basis(Vector3(0, 0, 1), a)
		for ring: float in [r, r * 0.74]:
			_box("timber", c + Vector3(cos(a), sin(a), 0) * ring, Vector3(0.055, ring * PI / N * 1.04, 0.09), b, tone, "timber")
		_box("planks", c + Vector3(cos(a), sin(a), 0.02) * r * 0.9, Vector3(r * 0.14, 0.03, 0.16), b, Color(0.8, 0.76, 0.72), "planks")
	for i in 8:
		if i == 2:
			continue
		var a := TAU * i / 8.0
		_box("timber", c + Vector3(cos(a), sin(a), 0) * r * 0.42, Vector3(r * 0.42, 0.05, 0.05), Basis(Vector3(0, 0, 1), a), Color(0.8, 0.77, 0.74), "timber")
	_box("iron", c + Vector3(0, 0, 0.08), Vector3(0.13, 0.13, 0.1), Basis(), Color.WHITE, "iron")

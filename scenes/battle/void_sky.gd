extends RefCounted
## 허공에 뜬 맵(2026-12-24 스테이지 개별화): 바닥 그림이 "void"인 칸은 땅을 그리지 않고 발밑에 하늘을 깐다.
## 맵 `art.void`: {"hi", "mid", "lo": 색, "drift": 구름 빠르기, "sun": [x, y, 반지름], "cliff": 낭떠러지 깊이(떠 있는 땅 대신), "mist": [안개 겹 높이…], "mist_col", "deep": 벼랑 밑동 색(곱)}. 규칙(못 지나감)은 칸 플래그 impassable이 정한다.

const SHADER := preload("res://scenes/battle/void_sky.gdshader")
const MIST := preload("res://scenes/battle/void_mist.gdshader")
const DEPTH := 12.0
const FLOOR := "void"


## 허공 칸 {칸: true}
static func cells(table: Dictionary) -> Dictionary:
	var out := {}
	var fl: PackedStringArray = table.get("floor", PackedStringArray())
	var w := int(table.get("w", 1))
	for i in fl.size():
		if fl[i] == FLOOR:
			out[Vector2i(i % w, i / w)] = true
	return out


## 바깥 본 지역(world_rect — 없으면 맵 전체)
static func rect(mv: Node3D) -> Rect2i:
	var wr: Array = mv.map.get("world_rect", [])
	return Rect2i(int(wr[0]), int(wr[1]), int(wr[2]), int(wr[3])) if wr.size() == 4 else Rect2i(Vector2i.ZERO, mv.grid.size)


static func build(mv: Node3D) -> void:
	var cfg: Dictionary = mv.art().get("void", {})
	if cfg.is_empty():
		return
	var r: Rect2 = Rect2(Vector2.ZERO, Vector2(mv.grid.size)).grow(60.0)
	var q := PlaneMesh.new()
	q.size = r.size
	var m := ShaderMaterial.new()
	m.shader = SHADER
	m.render_priority = 126
	for k: String in ["hi", "mid", "lo"]:
		if cfg.has(k):
			m.set_shader_parameter(k, Color.html(str(cfg[k])))
	m.set_shader_parameter("drift", float(cfg.get("drift", 0.0)))
	if cfg.has("sun"):
		var s: Array = cfg["sun"]
		m.set_shader_parameter("sun", Vector2(float(s[0]), float(s[1])))
		m.set_shader_parameter("sun_r", float(s[2]))
	var wr := rect(mv)
	if wr.end.x + 24 < mv.grid.size.x and not mv.art().has("sky"):
		m.set_shader_parameter("night_x", float(wr.end.x) + 22.0)
	var n := MeshInstance3D.new()
	n.name = "void_sky"
	n.mesh = q
	n.material_override = m
	n.position = Vector3(r.get_center().x, -DEPTH, r.get_center().y)
	n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mv.add_child(n)
	if cfg.has("mist"):
		_mist(mv, cfg)


## 낭떠러지 허리에 걸린 안개(허공 칸 위에만): "mist": [높이…] 층마다 한 겹
static func _mist(mv: Node3D, cfg: Dictionary) -> void:
	# 허공 둘레 두 칸 안쪽까지(땅 밑이라 가려진다) — 허공 칸에만 깔면 벼랑에 네모난 안개 끝이 보였다. 맵 밖 허공도 덮는다
	var cs := {}
	var wr: Rect2i = rect(mv)
	for c: Vector2i in cells(mv._table):
		for dy in range(-2, 3):
			for dx in range(-2, 3):
				cs[c + Vector2i(dx, dy)] = true
		for d: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
			if not wr.has_point(c + d):
				for q in 24:
					cs[c + d * q] = true
	# 판 끝에서 안쪽으로 몇 칸인가(0~3) — 셰이더가 끝으로 갈수록 안개를 뜯는다
	var deep := {}
	for c: Vector2i in cs:
		var d := 3
		for y in range(-2, 3):
			for x in range(-2, 3):
				if not cs.has(c + Vector2i(x, y)):
					d = mini(d, maxi(absi(x), absi(y)) - 1)
		deep[c] = d
	var at := func(c: Vector2i, v: Vector2) -> float:
		var q := c + Vector2i(v)
		return minf(minf(deep.get(q, 0), deep.get(q - Vector2i(1, 0), 0)), minf(deep.get(q - Vector2i(0, 1), 0), deep.get(q - Vector2i(1, 1), 0))) / 3.0
	for k in (cfg["mist"] as Array).size():
		var st := SurfaceTool.new()
		st.begin(Mesh.PRIMITIVE_TRIANGLES)
		for c: Vector2i in cs:
			for v: Vector2 in [Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 0), Vector2(1, 1), Vector2(0, 1)]:
				st.set_normal(Vector3.UP)
				st.set_color(Color(1, 1, 1, at.call(c, v)))
				st.add_vertex(Vector3(c.x + v.x, float(cfg["mist"][k]), c.y + v.y))
		var m := ShaderMaterial.new()
		m.shader = MIST
		m.render_priority = 127
		m.set_shader_parameter("col", Color.html(str(cfg.get("mist_col", "#c8d4dc"))))
		m.set_shader_parameter("seed", float(k) * 17.0)
		m.set_shader_parameter("speed", 0.12 + 0.1 * k)
		var mi := MeshInstance3D.new()
		mi.name = "void_mist_%d" % k
		mi.mesh = st.commit()
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mv.add_child(mi)

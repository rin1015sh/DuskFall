extends RefCounted
## 인형 옷자락(2026-12-23): 치마·로브·겉옷 판이 다리를 따라 부풀고, 망토·묶은 머리가 움직임을 한 박 늦게 따라온다.
## 자락은 뼈대가 아니라 재질(doll.gdshader cloth_*)이 꼭짓점을 민다 — 걸을 때 발이 치마를 뚫고 나오지 않는다. 바닥 아래로는 내려가지 않고 깔린다.
## 서 있기에서는 돌리지 않고 화면 1도트만 옮긴다(doll_dots — 지글거림 없음).

const Dots := preload("res://scenes/battle/doll_dots.gd")
## 동작마다 망토가 뒤로 젖는 각(도)과 흔들림
const SWING := {"idle": 0.0, "walk": 9.0, "run": 30.0, "jump": 34.0, "dodge": 22.0, "shove": 14.0}
const REST := 3.0  # 서 있을 때 뒤로 벌어진 각(+x 회전 = 늘어진 끝이 뒤로)


## 다리를 따르는 자락 재질. h = 자락 길이(엉덩이에서 아래로), depth0 = 자락 끝 앞뒤 반지름, zs = 그물 노드의 z 배율,
## all = 0 둘레(앞은 앞으로 뒤는 뒤로) · 1 앞 판 통째로 · -1 뒤 판, end = 자락 끝단(테)
static func mat(r: Node3D, c: Color, pattern: int, kind: int, h: float, depth0: float, zs := 1.0, all := 0.0, end := false) -> ShaderMaterial:
	var m: ShaderMaterial = r._mat(c, pattern, kind).duplicate()
	m.set_shader_parameter("cloth_h", h)
	m.set_shader_parameter("cloth_all", all)
	m.set_shader_parameter("cloth_end", end)
	r.cloth.append([m, h, depth0, zs])
	return m


## 망토: 어깨에서 두 마디(cloak → cloak2). 뒤 자락이 아랫마디째 흔들린다
static func cloak(r: Node3D, chest: Node3D, top: Vector3, r0: float, r1: float, h: float, m: Material) -> Node3D:
	var a: Node3D = r._joint("cloak", chest, top)
	a.rotation.x = deg_to_rad(REST)
	a.set_meta("rest", a.rotation)
	var hh := h * 0.5
	var rm := lerpf(r0, r1, 0.55)
	for i in 2:
		var cm := CylinderMesh.new()
		cm.top_radius = r0 if i == 0 else rm
		cm.bottom_radius = rm if i == 0 else r1
		cm.height = hh + (0.6 if i == 0 else 0.0)
		cm.radial_segments = 16
		cm.rings = 2
		var par := a
		if i == 1:
			par = r._joint("cloak2", a, Vector3(0, -hh, 0))
		var mi: MeshInstance3D = r._mesh(par, cm, m, Vector3(0, -hh * 0.5, 0), Vector3.ZERO, Vector3(1, 1, 0.34))
		mi.name = "cloak"
	return a


## 자세를 다 정한 뒤: 자락·망토·묶은 머리
static func apply(r: Node3D, name: String, tt: float, length: float) -> void:
	if not r.cloth.is_empty():
		var thigh: float = r._d("leg", 24) * 0.52
		var shin: float = r._d("leg", 24) - thigh - 1.0
		for e: Array in r.cloth:
			var h: float = e[1]
			var f := 0.0
			var b := 0.0
			for sd: String in ["r", "l"]:
				var a: float = r.j["hip_" + sd].rotation.x
				var k: float = r.j["knee_" + sd].rotation.x
				var zk := -sin(a) * minf(thigh, h / maxf(cos(a), 0.3))
				var ze := zk
				if h > thigh:
					ze = zk - sin(a + k) * minf(h - thigh * cos(a), shin)
				f = maxf(f, maxf(zk, ze))
				b = maxf(b, maxf(-zk, -ze))
			var lr: float = r._d("leg_r", 2.6) + 0.6
			var m: ShaderMaterial = e[0]
			m.set_shader_parameter("cloth_front", maxf(0.0, f + lr - float(e[2])) / float(e[3]))
			m.set_shader_parameter("cloth_back", maxf(0.0, b + lr - float(e[2])) / float(e[3]))
	var ph := tt / maxf(length, 0.01) * TAU
	var beat := Dots.beat(fposmod(tt / maxf(length, 0.01), 1.0))
	if r.j.has("cloak") and not name.begins_with("down") and not name in ["rise", "prone"]:
		if name == "idle":
			Dots.shift(r, "cloak2", Vector2([0, 0, 1, 1, 1, 0, 0, 0][beat], 0))
		else:
			var amp := float(SWING.get(name, 12.0))
			var bump := 1.0 if name in ["walk", "run"] else sin(clampf(tt / maxf(length, 0.01), 0.0, 1.0) * PI)
			r.j["cloak"].rotation.x = deg_to_rad(amp * 0.6 * bump + REST)
			r.j["cloak2"].rotation.x = deg_to_rad(amp * 0.7 * bump + (sin(ph * 2.0 - 1.0) * amp * 0.25 if name in ["walk", "run"] else 0.0))
	elif r.j.has("cloak") and name == "prone":  # 상체를 뒤로 젖힌 만큼 아랫마디를 되돌려 엉덩이를 따라 덮는다(윗옷 자락이 망토를 뚫고 나왔다)
		r.j["cloak2"].rotation.x = -r.j["chest"].rotation.x
	if r.j.has("hair_tail"):
		if name == "idle":
			Dots.shift(r, "hair_tail", Vector2([0, 0, 0, 1, 1, 0, 0, 0][beat], 0))
		elif name in ["walk", "run"]:
			r.j["hair_tail"].rotation = Vector3(deg_to_rad(8.0 if name == "walk" else 26.0), 0, deg_to_rad(sin(ph) * (5.0 if name == "walk" else 9.0)))

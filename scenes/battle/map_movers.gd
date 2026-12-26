extends Node3D
## 살아 있는 배경(그림만 — 2026-12-24 스테이지 개별화): 맵 `movers` [{"id"?, "kind", "cell": [x, y](실수 가능), "y": 바닥에서 높이, "when"?, ...종류별 값}]. 집 도면의 층에도 쓴다(도면 안 칸).
##   pendulum 진자 {len, r, amp(도), sec} · gear 톱니 {r, teeth, rpm, face, col} · chain 오르내리는 사슬 {len, speed, sz} · bell 종 {r, h, amp} · orrery 하늘 모형 {r, rpm}
##   lantern 떠 있는 등 {n, w, h, sz, col, still} · banner 천 {w, len, col, wind} · wheel 물레 {r, rpm} · shaft 빛기둥 {top, lean, w0, w1, col[4]} · isle 떠 있는 땅 {r, col, bob}
##   scaffold 비계 {w, d, tiers} · halo 후광 {r, col[4]} · numbers 떠도는 숫자 {n, w, h} · custom {file, fn} 그물 파일의 함수 하나(goddess_mesh 등 큰 볼거리)
## "follow": 시험의 방 등불 id(trials.gd) — 그 등불 자리를 따라간다
## "facade": 집 id = 그 집 바깥벽에 걸린 것(안을 볼 때 감춘다)
## 규칙은 모른다. 카메라 둘레 것만 초당 12번 움직인다. 컷신이 tell(id, 값)로 속도·모습을 바꾼다("speed" 0 = 멈춤, "show", "amount").

const V := preload("res://scenes/battle/view3d.gd")
const Meshes := preload("res://scenes/battle/mover_meshes.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Trials := preload("res://scripts/rules/trials.gd")
const BODY := preload("res://scenes/battle/mover.gdshader")
const GLOW := preload("res://scenes/battle/mover_glow.gdshader")
const FPS := 12.0
const NEAR := 26.0
const COLS := {"brass": Meshes.BRASS, "iron": Meshes.IRON, "stone": Meshes.STONE, "wood": Meshes.WOOD, "copper": Meshes.COPPER_G, "paper": Meshes.PAPER}

var view: Node3D
var world: Dictionary
var focus: Callable
var _list: Array = []  # {"d", "root", "parts": [Node3D], "t", "speed", "sig"}
var _body: ShaderMaterial
var _t := 0.0
var _tick := -1
var _sig := -1


func setup(v: Node3D, w: Dictionary) -> void:
	view = v
	world = w
	name = "map_movers"
	_body = ShaderMaterial.new()
	_body.shader = BODY
	for d: Dictionary in v.map.get("movers", []):
		_list.append({"d": d, "root": null, "parts": [], "speed": float(d.get("speed", 1.0)), "t": float(hash(d["cell"]) % 100) * 0.1, "show": bool(d.get("show", true))})
	_sync()


func _process(delta: float) -> void:
	_t += delta
	if int(_t * FPS) == _tick:
		return
	var dt := (int(_t * FPS) - _tick) / FPS if _tick >= 0 else 0.0
	_tick = int(_t * FPS)
	if _tick % 4 == 0:
		_sync()
	var f: Vector3 = focus.call() if focus.is_valid() else Vector3.ZERO
	for e: Dictionary in _list:
		if e["root"] == null:
			continue
		var r: Node3D = e["root"]
		if absf(r.position.x - f.x) > NEAR or absf(r.position.z - f.z) > NEAR + 10.0:
			continue
		if e["d"].has("facade"):
			r.visible = _facade_seen(str(e["d"]["facade"]))
		e["t"] += dt * float(e["speed"])
		if e["d"].has("follow"):
			_follow(e)
		_animate(e)


## 시험의 방 등불(trials.gd)을 따라 움직인다: "follow": 등불 id
func _follow(e: Dictionary) -> void:
	var t: Dictionary = Trials.find(world, str(e["d"]["follow"]))
	if not t.is_empty():
		var at := Trials.lamp_at(world, t)
		var c := V.pos(Vector2i.ZERO, 0.0)
		e["root"].position.x = at.x + c.x
		e["root"].position.z = at.y + c.z


## 바깥벽에 걸린 것: 지붕을 걷었거나 그 집 위층을 볼 때는 감춘다
func _facade_seen(house: String) -> bool:
	var bb: Variant = view.bld_b
	if bb == null or not bb.houses.has(house):
		return true
	return not bool(bb.list[bb.houses[house]]["open"]) and str((bb.view as Dictionary).get("house", "")) != house


## 깃발에 맞는 것만 둔다
func _sync() -> void:
	var sig := hash(world.get("flags", {}))
	if sig == _sig:
		return
	_sig = sig
	for e: Dictionary in _list:
		_place(e)
		if e["d"].has("turn_when"):
			_turn(e)


func _place(e: Dictionary) -> void:
	var want: bool = e["show"] and (bool(e.get("forced", false)) or Dialogue.requires_met(world, e["d"].get("when", [])))
	if want and e["root"] == null:
		_build(e)
		_animate(e)
	elif not want and e["root"] != null:
		(e["root"] as Node3D).queue_free()
		e["root"] = null
		e["parts"] = []


## 깃발에 따라 돌아가 있는 것(천문관 고리 길): "turn_when": {"when": [조건], "from": 도, "to": 도, "sec"} — 처음엔 그 자리, 바뀌면 천천히 돈다
func _turn(e: Dictionary) -> void:
	if e["root"] == null:
		return
	var w: Dictionary = e["d"]["turn_when"]
	var on: bool = Dialogue.requires_met(world, w["when"])
	var a := deg_to_rad(float(w["to"] if on else w.get("from", 0.0)))
	if e.has("turned") and e["turned"] != on:
		create_tween().tween_property(e["root"], "rotation:y", a, float(w.get("sec", 2.6))).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	elif not e.has("turned"):
		(e["root"] as Node3D).rotation.y = a
	e["turned"] = on


## 컷신·장치: 값 바꾸기 {"slide": 옆으로 밀 칸, "speed", "show", "amount"(빛 세기), "drop": 떨어뜨릴 높이, "sec"}
func tell(id: String, v: Dictionary) -> void:
	for e: Dictionary in _list:
		if str(e["d"].get("id", "")) != id:
			continue
		if v.has("speed"):
			e["speed"] = float(v["speed"])
		if v.has("show"):
			e["show"] = bool(v["show"])
			e["forced"] = bool(v["show"])  # 컷신이 꺼내 보이면 깃발이 서기 전에도 보인다
			_place(e)
		if e["root"] == null:
			continue
		if v.has("amount"):
			for m: ShaderMaterial in e.get("glow", []):
				create_tween().tween_method(func(x: float) -> void: m.set_shader_parameter("amount", x), float(m.get_shader_parameter("amount") if m.get_shader_parameter("amount") != null else 1.0), float(v["amount"]), float(v.get("sec", 1.0)))
		if v.has("slide"):
			create_tween().tween_property(e["root"], "position:x", (e["root"] as Node3D).position.x + float(v["slide"]), float(v.get("sec", 2.0))).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
		if v.has("drop"):
			create_tween().tween_property(e["root"], "position:y", (e["root"] as Node3D).position.y - float(v["drop"]), float(v.get("sec", 1.0))).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)


static func color(v: Variant, base: Color) -> Color:
	if v is String:
		return COLS.get(v, Color(v as String) if (v as String).begins_with("#") else base)
	if v is Array:
		return Color(float(v[0]), float(v[1]), float(v[2]), float(v[3]) if (v as Array).size() > 3 else 1.0)
	return base


## 모은 그물 → 노드 하나
func _node(m: Meshes, e: Dictionary, parent: Node3D) -> Node3D:
	var out := Node3D.new()
	parent.add_child(out)
	var ms := m.commit_all()
	for k: String in ms:
		var mi := MeshInstance3D.new()
		mi.mesh = ms[k]
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		if k == "glow":
			var g := ShaderMaterial.new()
			g.shader = GLOW
			g.render_priority = 24
			g.set_shader_parameter("streak", float(e["d"].get("streak", 0.55 if str(e["d"]["kind"]) == "shaft" else 0.0)))
			if not e.has("glow"):
				e["glow"] = []
			e["glow"].append(g)
			mi.material_override = g
		else:
			mi.material_override = _body
		out.add_child(mi)
	return out


func _build(e: Dictionary) -> void:
	var d: Dictionary = e["d"]
	var root := Node3D.new()
	var p := Vector2(float(d["cell"][0]) + 0.5, float(d["cell"][1]) + 0.5)
	var c := Vector2i(floori(p.x), floori(p.y))
	var g: float = float(world["grid"].height(c)) if world["grid"].in_bounds(c) else 0.0
	root.position = Vector3(p.x, g + float(d.get("y", 0.0)), p.y)
	add_child(root)
	e["root"] = root
	e["parts"] = []
	e["glow"] = []
	if str(d["kind"]) == "custom":  # 큰 볼거리 그물 파일(goddess_mesh.gd 등)의 함수 하나
		var big: Meshes = load("res://scenes/battle/%s.gd" % str(d["file"])).new()
		big.call(str(d["fn"]), d)
		e["parts"].append(_node(big, e, root))
		return
	var m := Meshes.new()
	var parts: Array = e["parts"]
	match str(d["kind"]):
		"pendulum":
			var ln := float(d.get("len", 6.0))
			var r := float(d.get("r", 0.9))
			m.bar(Vector3(0, -ln, 0), Vector3.ZERO, 0.06, Meshes.BRASS_D)
			m.disc(Vector3(0, -ln, 0.05), r, 0.12, Meshes.BRASS)
			m.disc(Vector3(0, -ln, 0.18), r * 0.42, 0.05, Meshes.BRASS * 1.25)
			parts.append(_node(m, e, root))
		"gear":
			m.gear(float(d.get("r", 1.5)), int(d.get("teeth", 12)), float(d.get("th", 0.14)), color(d.get("col"), Meshes.BRASS), bool(d.get("face", false)))
			parts.append(_node(m, e, root))
		"chain":
			var n := ceili(float(d.get("len", 6.0)) / (0.27 * float(d.get("sz", 1.0)))) + 1
			for i in n:
				m.link(i * 0.27 * float(d.get("sz", 1.0)), i % 2 == 0, float(d.get("sz", 1.0)))
			parts.append(_node(m, e, root))
		"bell":
			m.bell(float(d.get("r", 0.8)), float(d.get("h", 1.3)), color(d.get("col"), Meshes.BRASS))
			parts.append(_node(m, e, root))
		"orrery":
			_orrery(m, e, root, float(d.get("r", 3.0)))
		"lantern":
			var rnd := RandomNumberGenerator.new()
			rnd.seed = hash(d["cell"])
			var col := color(d.get("col"), Meshes.PAPER)
			for i in int(d.get("n", 1)):
				m.lantern(float(d.get("sz", 1.0)) * rnd.randf_range(0.8, 1.15), col * rnd.randf_range(0.85, 1.1))
				var q := _node(m, e, root)
				q.position = Vector3(rnd.randf_range(-0.5, 0.5) * float(d.get("w", 0.0)), rnd.randf_range(0.0, 1.0) * float(d.get("h", 0.0)), rnd.randf_range(-0.5, 0.5) * float(d.get("w", 0.0)) * 0.7)
				q.set_meta("at", q.position)
				q.set_meta("ph", rnd.randf() * TAU)
				parts.append(q)
		"banner":
			var w := float(d.get("w", 0.9))
			var ln := float(d.get("len", 2.4))
			var col := color(d.get("col"), Color(0.52, 0.2, 0.16))
			for i in 6:
				m.cloth(w, ln / 6.0 + 0.01, col * (1.05 - 0.05 * (i % 2)))
				var q := _node(m, e, root)
				q.position.y = -ln * i / 6.0
				parts.append(q)
		"wheel":
			var r := float(d.get("r", 2.0))
			for s: float in [-0.3, 0.3]:
				for i in 16:
					var a := TAU * i / 16.0
					var b := TAU * (i + 1) / 16.0
					m.bar(Vector3(cos(a) * r, sin(a) * r, s), Vector3(cos(b) * r, sin(b) * r, s), 0.08, Meshes.WOOD)
			for i in 8:
				var a := TAU * i / 8.0
				m.bar(Vector3.ZERO, Vector3(cos(a) * r, sin(a) * r, 0.3), 0.06, Meshes.WOOD_D)
				m.box(Vector3(cos(a) * r, sin(a) * r, 0), Vector3(0.05, 0.28, 0.34), Meshes.WOOD * 0.9, Basis(Vector3(0, 0, 1), a - PI * 0.5))
			parts.append(_node(m, e, root))
		"shaft":
			var top := float(d.get("top", 8.0))
			m.shaft(Vector3(float(d.get("lean", 0.0)), top, float(d.get("lean_z", 0.0))), Vector3.ZERO, float(d.get("w0", 1.0)), float(d.get("w1", 2.4)), color(d.get("col"), Color(1.0, 0.86, 0.55, 0.3)))
			parts.append(_node(m, e, root))
		"halo":
			m.halo(Vector3.ZERO, float(d.get("r", 2.0)), color(d.get("col"), Color(1.0, 0.8, 0.45, 0.3)))
			parts.append(_node(m, e, root))
		"isle":
			m.isle(float(d.get("r", 1.6)), color(d.get("col"), Color(0.42, 0.44, 0.26)), hash(d["cell"]))
			parts.append(_node(m, e, root))
		"scaffold":
			m.scaffold(float(d.get("w", 6.0)), float(d.get("d", 1.0)), d.get("tiers", [3.0]))
			parts.append(_node(m, e, root))
		"numbers":
			_numbers(m, e, root)
		_:
			push_warning("map_movers: 모르는 종류 " + str(d["kind"]))


## 하늘 모형: 기운 고리 셋 + 가운데 해 + 도는 별 셋
func _orrery(m: Meshes, e: Dictionary, root: Node3D, r: float) -> void:
	m.ball(Vector3.ZERO, r * 0.16, Color(1.3, 0.95, 0.45))
	m.halo(Vector3.ZERO, r * 0.6, Color(1.0, 0.75, 0.35, 0.28))
	m.bar(Vector3(0, -r * 0.9, 0), Vector3(0, -r * 0.16, 0), 0.07, Meshes.BRASS_D)
	_node(m, e, root)
	for i in 3:
		var q: float = r * [1.0, 0.72, 0.44][i]
		var tilt := Basis(Vector3(0, 0, 1), [0.18, -0.3, 0.42][i])
		m.ring(Vector3.ZERO, q, r * 0.05, 0.04, [Meshes.BRASS, Meshes.COPPER_G, Meshes.BRASS * 1.1][i], tilt)
		m.ball(tilt * Vector3(q, 0, 0), r * [0.1, 0.075, 0.05][i], [Color(0.55, 0.62, 0.72), Color(0.75, 0.5, 0.35), Color(0.85, 0.82, 0.7)][i])
		e["parts"].append(_node(m, e, root))


## 떠도는 숫자(글자 판)
func _numbers(_m: Meshes, e: Dictionary, root: Node3D) -> void:
	var d: Dictionary = e["d"]
	var rnd := RandomNumberGenerator.new()
	rnd.seed = hash(d["cell"])
	for i in int(d.get("n", 12)):
		var l := Label3D.new()
		l.text = str(rnd.randi_range(0, 9)) if rnd.randf() < 0.7 else ["∠", "−1", "×7", "½", "140"][rnd.randi() % 5]
		l.font = load("res://assets/fonts/SongMyung-Regular.ttf")
		l.font_size = 44
		l.pixel_size = 0.012
		l.outline_size = 0
		l.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		l.shaded = false
		l.modulate = color(d.get("col"), Color(1.0, 0.82, 0.45, 0.75))
		l.position = Vector3(rnd.randf_range(-0.5, 0.5) * float(d.get("w", 6.0)), rnd.randf_range(0.4, 1.0) * float(d.get("h", 3.0)), rnd.randf_range(-0.5, 0.5) * float(d.get("w", 6.0)) * 0.7)
		l.set_meta("at", l.position)
		l.set_meta("ph", rnd.randf() * TAU)
		root.add_child(l)
		e["parts"].append(l)


func _animate(e: Dictionary) -> void:
	var d: Dictionary = e["d"]
	var t: float = e["t"]
	var ps: Array = e["parts"]
	if ps.is_empty():
		return
	match str(d["kind"]):
		"pendulum":
			(ps[0] as Node3D).rotation.z = deg_to_rad(float(d.get("amp", 24.0))) * sin(TAU * t / float(d.get("sec", 5.0)))
		"gear":
			var a := TAU * t * float(d.get("rpm", 2.0)) / 60.0 + deg_to_rad(float(d.get("turn", 0.0)))
			if bool(d.get("face", false)):
				(ps[0] as Node3D).rotation.z = a
			else:
				(ps[0] as Node3D).rotation.y = a
		"wheel":
			(ps[0] as Node3D).rotation.z = -TAU * t * float(d.get("rpm", 3.0)) / 60.0
		"chain":
			(ps[0] as Node3D).position.y = fposmod(t * float(d.get("run", 0.0)), 0.54 * float(d.get("sz", 1.0))) - 0.27
		"bell":
			(ps[0] as Node3D).rotation.z = deg_to_rad(float(d.get("amp", 4.0))) * sin(TAU * t / float(d.get("sec", 3.0)))
		"orrery":
			for i in ps.size():
				(ps[i] as Node3D).rotation.y = TAU * t * float(d.get("rpm", 1.0)) / 60.0 * [1.0, -1.7, 2.6][i]
		"lantern", "numbers":
			if bool(d.get("still", false)):
				return
			for q: Node3D in ps:
				var at: Vector3 = q.get_meta("at")
				var ph: float = q.get_meta("ph")
				q.position = at + Vector3(sin(t * 0.35 + ph) * 0.22, sin(t * 0.6 + ph * 1.7) * 0.16, 0)
		"isle":
			(ps[0] as Node3D).position.y = sin(t * 0.5) * float(d.get("bob", 0.12))
		"banner":
			var wind := float(d.get("wind", 1.0))
			for i in ps.size():
				var q: Node3D = ps[i]
				q.position.x = sin(t * 1.6 - i * 0.7) * 0.05 * wind * i * 0.5
				q.scale.x = 1.0 - 0.05 * wind * absf(sin(t * 1.6 - i * 0.7))

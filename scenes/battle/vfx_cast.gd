extends RefCounted
## 시전 준비·탄 꼬리·맞은 자리·무거운 타격(2026-12-23 캐릭터 개편 — vfx.gd가 부른다). 판정·박자는 그대로 두고 그 사이를 채운다.
##   준비: 손을 드는 동안(CAST_RELEASE) 쥔 손에 원소 기운이 모이고(fx_charge), 1레벨 이상 주문은 발밑에 마법진이 그려졌다 나가는 순간 번쩍인다(fx_circle).
##         소마법은 손 기운만. 크기·고리 수는 주문 레벨로 — 센 주문일수록 준비도 커진다.
##   탄: 지나간 자리에 원소 도트가 남아 흩어진다(불씨는 오르고, 방울·서리는 떨어진다).
##   맞은 자리: 대상 발밑 한 칸 안에 원소 자국이 잠깐(그을음·서리·웅덩이).
##   무거운 무기: 두손 도끼·망치·곤봉은 맞는 순간 흙먼지 + 작은 흔들림.

const VFX := preload("res://scenes/battle/vfx.gd")
const Motion := preload("res://scenes/battle/actor_motion.gd")
const CIRCLE := preload("res://scenes/battle/fx_circle.gdshader")
const CHARGE := preload("res://scenes/battle/fx_charge.gdshader")
const AFTER := 0.55  # 나간 뒤 마법진이 남는 초
const CHARGE_PX := 28.0
const DOT := 1.0 / 32.0
## 자국을 남기는 원소(번개·광휘·비전·천둥은 터짐만)
const MARKS := ["fire", "cold", "acid", "poison", "necrotic"]
## 탄 꼬리: 꼬리 → 도트가 흐르는 쪽(위 +, 유닛/초), 흩어지는 폭(도트)
const TRAIL := {"fire": [0.9, 2.0], "cold": [-0.5, 2.0], "lightning": [0.0, 4.0], "radiant": [0.3, 1.5], "necrotic": [0.4, 3.0], "acid": [-1.4, 1.5],
	"poison": [-0.7, 2.5], "arcane": [0.0, 2.0], "thunder": [0.0, 3.5]}
const TRAIL_GAP := 0.028
const DUST := Color(0.72, 0.64, 0.52, 0.9)
const HEAVY_SHAPES := ["axe", "hammer", "mace", "club"]
static var _dot_tex: ImageTexture


## 주문 → 준비 색 꼬리: 피해 주문은 그 원소, 그 밖엔 학파 바닥 색
static func family(sp: Dictionary, d: Dictionary) -> String:
	var fam := str(d["family"])
	if str(d["kind"]) in ["shield", "buff", "hex", "charm"]:
		fam = str(VFX.Spells.look(sp)["floor"])
	return fam if VFX.FLOOR_STYLE.has(fam) else "arcane"


## 마법진 모습: [반지름(칸), 고리 수] — 소마법은 없음([0, 0])
static func circle_of(level: int) -> Array:
	if level <= 0:
		return [0.0, 0]
	return [0.62, 1] if level <= 2 else ([0.78, 2] if level <= 5 else [0.95, 3])


static func _ramp(fam: String) -> PackedVector3Array:
	var out := PackedVector3Array()
	for h: String in VFX.FLOOR_STYLE[fam][2]:
		var c := Color(h)
		out.append(Vector3(c.r, c.g, c.b))
	return out


static func _quad(fx: Node, mesh: Mesh, shader: Shader, fam: String, at: Vector3, life: float) -> Dictionary:
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	var m := ShaderMaterial.new()
	m.shader = shader
	m.render_priority = 127
	m.set_shader_parameter("ramp", _ramp(fam))
	m.set_shader_parameter("style", int(VFX.FLOOR_STYLE[fam][0]))
	mi.material_override = m
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.position = at
	fx.scene.add_child(mi)
	var e := {"node": mi, "name": "", "floor": m, "t": 0.0, "speed": 1.0, "life": life, "light": "", "power": 0.0, "radius": 1.0, "at": at}
	fx._sp.append(e)
	return e


## 시전 준비: cd = 주문이 나가는 초
static func windup(fx: Node, caster: Node, sp: Dictionary, d: Dictionary, cd: float) -> void:
	if not fx.scene.views.has(caster) or not fx.scene.views[caster].visible:
		return
	var view: Node3D = fx.scene.views[caster]
	var fam := family(sp, d)
	var level := int(sp.get("level", 0))
	var ci := circle_of(level)
	if int(ci[1]) > 0:
		var rad := float(ci[0]) * maxf(float(fx.scene.world["grid"].size_of(caster)), 1.0)
		var pm := PlaneMesh.new()
		pm.size = Vector2(rad, rad) * 2.6
		var foot: Vector3 = fx._foot(caster) + Vector3(0, 0.04, 0)
		var c := _quad(fx, pm, CIRCLE, fam, foot, cd + AFTER)
		var m: ShaderMaterial = c["floor"]
		m.set_shader_parameter("center", foot)
		m.set_shader_parameter("radius", rad)
		m.set_shader_parameter("rel", cd / (cd + AFTER))
		m.set_shader_parameter("rings", int(ci[1]))
	var qm := QuadMesh.new()
	qm.size = Vector2.ONE * CHARGE_PX * DOT
	var q := _quad(fx, qm, CHARGE, fam, Motion.hand_at(view), cd)
	(q["floor"] as ShaderMaterial).set_shader_parameter("size_px", CHARGE_PX)
	(q["floor"] as ShaderMaterial).set_shader_parameter("power", clampf(0.75 + 0.08 * level, 0.75, 1.3))
	q["light"] = fam
	q["power"] = 0.35 + 0.04 * level
	(q["node"] as Node3D).basis = fx._cam_basis()
	q["tick"] = func(e: Dictionary, _t: float) -> void:
		if is_instance_valid(view):
			(e["node"] as Node3D).position = Motion.hand_at(view)  # 손을 따라간다


## 탄 꼬리(vfx._bolt가 띄운 항목에 단다)
static func trail(fx: Node, e: Dictionary, fam: String) -> void:
	if e.is_empty() or not TRAIL.has(fam):
		return
	var last := [-1.0]
	e["tick"] = func(b: Dictionary, t: float) -> void:
		_clip_tail(b, t)
		if t - float(last[0]) >= TRAIL_GAP:
			last[0] = t
			_speck(fx, (b["node"] as Node3D).position, fam)


## 갓 떠난 탄의 긴 꼬리가 시전자 등 뒤로 뻗지 않게: 날아온 거리만큼만 꼬리를 보인다(시트 한 장에서 앞쪽만 잘라 그림)
static func _clip_tail(e: Dictionary, t: float) -> void:
	var n: Sprite3D = e["node"]
	var m := VFX.PFX.info(str(e["name"]))
	var w := float(m["size"][0])
	var h := float(m["size"][1])
	if not e.has("off0"):
		e["off0"] = n.offset
		n.hframes = 1
		n.vframes = 1
		n.region_enabled = true
	var f := maxi(VFX.PFX.frame_at(str(e["name"]), t), 0)
	var cols := int(m["columns"])
	var cut := clampf(float(m["pivot"][0]) - 6.0 - (n.position - (e["from"] as Vector3)).length() / DOT, 0.0, w - 8.0)
	n.region_rect = Rect2(float(f % cols) * w + cut, float(f / cols) * h, w - cut, h)
	n.offset = (e["off0"] as Vector2) + Vector2(cut * (-0.5 if n.flip_h else 0.5), 0)


## 탄은 몸 가운데가 아니라 든 손에서 떠난다 — 나가는 순간의 손 자리로
static func from_hand(e: Dictionary, view: Variant) -> void:
	if e.is_empty() or not e.has("tick") or not view is Node3D:
		return
	var go: Callable = e["tick"]
	var set0 := [false]
	e["tick"] = func(b: Dictionary, t: float) -> void:
		if not set0[0] and is_instance_valid(view):
			set0[0] = true
			b["from"] = Motion.hand_at(view)
			(b["node"] as Node3D).position = (b["from"] as Vector3).lerp(b["to"], clampf(t / maxf(float(b["life"]), 0.01), 0.0, 1.0))
		go.call(b, t)


static func _dot(cb: Basis, px: float) -> Sprite3D:
	if _dot_tex == null:
		var img := Image.create(2, 2, false, Image.FORMAT_RGBA8)
		img.fill(Color.WHITE)
		_dot_tex = ImageTexture.create_from_image(img)
	var s := Sprite3D.new()
	s.texture = _dot_tex
	s.pixel_size = px
	s.shaded = false
	s.no_depth_test = true
	s.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	s.render_priority = 126
	s.basis = cb
	s.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return s


static func _speck(fx: Node, at: Vector3, fam: String) -> void:
	var cfg: Array = TRAIL[fam]
	var cb: Basis = fx._cam_basis()
	var w := float(cfg[1]) * DOT
	var from := at + cb.x * randf_range(-w, w) + cb.y * randf_range(-w, w)
	var s := _dot(cb, DOT)
	s.position = from
	fx.scene.add_child(s)
	var ramp: Array = VFX.FLOOR_STYLE[fam][2]
	var life := randf_range(0.18, 0.34)
	fx._sp.append({"node": s, "name": "", "t": 0.0, "speed": 1.0, "life": life, "light": "", "power": 0.0, "radius": 0.5, "at": from,
		"tick": func(b: Dictionary, t: float) -> void:
			var u := t / life
			var n: Sprite3D = b["node"]
			n.position = from + cb.y * float(cfg[0]) * t
			n.modulate = Color(ramp[4 if u < 0.25 else (3 if u < 0.6 else 2)])
			n.pixel_size = DOT * (1.0 if u < 0.5 else 0.5)})


## 주문이 한 대상에 맞은 자리의 자국(대상 칸 안 — 범위로 오해하지 않게 반 칸)
static func mark(fx: Node, foot: Vector3, fam: String, delay: float) -> void:
	if not fam in MARKS:
		return
	var st: Array = VFX.FLOOR_STYLE[fam]
	fx._later(delay, func() -> void:
		fx._floor(foot, 0.5, int(st[0]), float(st[1]) * 0.8, st[2])
		fx._sp.back()["t"] = float(st[1]) * 0.8 * 0.4)  # 퍼지는 고리(범위 신호)는 건너뛰고 남은 얼룩만


## 무거운 무기가 맞는 순간: 흙먼지 + 작은 흔들림(치명타는 vfx가 더 크게 흔든다)
static func weight(fx: Node, attacker: Node, foot: Vector3, delay: float) -> void:
	var rig: Variant = fx.scene.views[attacker].get("_rig")
	if rig == null or not rig.get("look") is Dictionary:
		return
	var w: Dictionary = rig.look.get("weapon", {})
	if not str(w.get("shape", "")) in HEAVY_SHAPES or not bool(w.get("two_handed", false)):
		return
	fx._later(delay, func() -> void:
		dust(fx, foot, 9)
		fx.shake(0.035))


## 흙먼지: 발밑에서 옆으로 낮게 퍼지다 가라앉는 도트 몇 개
static func dust(fx: Node, foot: Vector3, n: int) -> void:
	var cb: Basis = fx._cam_basis()
	for i in n:
		var s := _dot(cb, DOT * (2.0 if i % 3 == 0 else 1.0))
		var ang := TAU * (float(i) + randf() * 0.6) / float(n)
		var dir := Vector3(cos(ang), 0, sin(ang)) * randf_range(0.28, 0.55)
		var up := randf_range(0.08, 0.2)
		var life := randf_range(0.28, 0.5)
		var from := foot + dir * 0.3
		s.position = from
		fx.scene.add_child(s)
		fx._sp.append({"node": s, "name": "", "t": 0.0, "speed": 1.0, "life": life, "light": "", "power": 0.0, "radius": 0.5, "at": from,
			"tick": func(b: Dictionary, t: float) -> void:
				var u := t / life
				var d: Sprite3D = b["node"]
				d.position = from + dir * (1.0 - pow(1.0 - u, 2.0)) + Vector3.UP * up * sin(u * PI)
				d.modulate = DUST if u < 0.6 else DUST.darkened(0.25)})

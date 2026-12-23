extends "res://scenes/battle/doll_rig.gd"
## 짐승·괴물 인형(2026-12-05): 사람 인형(doll_rig)과 같은 창구·카메라·음영(doll.gdshader)·안쪽 선을 쓰고 몸 모양만 다르다.
## 모습 body(몬스터 데이터 art.doll):
##   quad   — 네발(늑대·곰·고양이·멧돼지·소·말), front_legs "legs"(기본)·"none"(와이번 — 날개가 앞다리)·"arms"(두 발 도마뱀 — 짧은 팔)
##   spider — 거미(가슴·배 둘, 다리 여덟)   bird — 새(둥근 몸·날개·부리)   vortex — 정령 소용돌이 기둥   worm — 마디 긴 몸(다리 줄)
## 치수 shape(보통 크기 도트 — 몬스터 크기 배율은 actor_view가 곱한다): 몸 길이 len·굵기 girth·다리 leg·목 neck·머리 head_r·주둥이 snout·꼬리 tail 등.
## 부위 extras: ears_pointed·ears_round·mane·horns·horns_side·tusks·fangs·spines·wings·tail_tuft·beak·tufts·hump·eyes_glow·mandibles.
## 동작은 키 표 대신 코드로(시간 → 관절 각, 12fps로 끊어 도트 장면처럼): idle·walk·attack(물기·덮치기)·attack_ranged(숨결)·cast(앞발 들기)·hit·dodge·jump·down·rise.

const BEAST_FPS := 12.0
const BEAST_CANVAS := Vector2(128, 104)
const ANIM_META := {
	"idle": {"length": 1.6, "loop": true}, "walk": {"length": 0.6, "loop": true},
	"attack": {"length": 0.62, "loop": false}, "attack_ranged": {"length": 0.85, "loop": false},
	"cast": {"length": 0.7, "loop": false}, "breath": {"length": 1.1, "loop": false}, "hit": {"length": 0.35, "loop": false}, "dodge": {"length": 0.42, "loop": false},
	"jump": {"length": 0.6, "loop": false}, "down": {"length": 0.45, "loop": false, "hold": true}, "rise": {"length": 0.5, "loop": false},
}
const DEFAULTS := {
	"quad": {"len": 22.0, "girth": 5.5, "leg": 11.0, "leg_r": 1.8, "neck": 6.0, "neck_r": 2.6, "neck_tilt": 50.0, "head_r": 4.0, "snout": 4.0,
		"tail": 12.0, "tail_r": 1.2, "tail_tilt": -115.0, "wing": 0.0},
	"spider": {"len": 12.0, "girth": 5.0, "leg": 8.0, "leg_r": 1.2, "head_r": 3.2, "abdomen": 7.0},
	"bird": {"len": 8.0, "girth": 4.0, "leg": 4.0, "leg_r": 0.6, "head_r": 3.2, "wing": 9.0, "tail": 5.0},
	"vortex": {"len": 26.0, "girth": 9.5, "head_r": 4.5, "arm": 11.0, "arm_r": 2.0},
	"worm": {"len": 40.0, "girth": 5.0, "seg": 8.0, "head_r": 5.5, "leg": 3.5, "lift": 8.0},
}

var body_kind := "quad"
var _top := 30.0


func canvas_px() -> Vector2i:
	var k := _k()
	return Vector2i(int(ceil(BEAST_CANVAS.x * k * 0.5)) * 2, int(ceil(BEAST_CANVAS.y * k)))


func height_px() -> float:
	return _top * cos(deg_to_rad(PITCH)) * _k() / dot


func anims() -> Dictionary:
	return ANIM_META


func has_anim(name: String) -> bool:
	return ANIM_META.has(_anim_name(name))


static func _anim_name(name: String) -> String:
	if name.begins_with("attack_") and name != "attack_ranged":
		return "attack"
	if name == "shove" or name == "attack_melee":
		return "attack"
	if name == "cast_point":
		return "attack_ranged"
	return name


func play(name: String) -> void:
	super.play(_anim_name(name))


func apply_look(lk: Dictionary) -> void:
	if not look.is_empty() and str(look.get("key", "")) == str(lk.get("key", "")):
		return
	look = lk
	body_kind = str(lk.get("body", "quad"))
	tpl = {}
	dims = (DEFAULTS.get(body_kind, DEFAULTS["quad"]) as Dictionary).duplicate()
	var sh: Dictionary = lk.get("shape", {})
	for key: String in sh:
		dims[key] = float(sh[key])
	_build()


func _jr(name: String, parent: Node3D, pos: Vector3, rest_deg := Vector3.ZERO) -> Node3D:
	var n := _joint(name, parent, pos)
	var r := Vector3(deg_to_rad(rest_deg.x), deg_to_rad(rest_deg.y), deg_to_rad(rest_deg.z))
	_rest[name] = r
	n.rotation = r
	return n


## 관절 기준 +y로 뻗는 막대(캡슐)
func _up_bar(parent: Node3D, r: float, len: float, m: Material, r_end := -1.0) -> void:
	var cm := CapsuleMesh.new()
	cm.radius = r
	cm.height = len + r * 2.0
	cm.radial_segments = 10
	cm.rings = 3
	var mi := _mesh(parent, cm, m, Vector3(0, len * 0.5, 0))
	if r_end > 0.0:
		mi.scale = Vector3(1.0, 1.0, 1.0)


func _skin_kind() -> int:
	return {"metal": K.METAL, "stone": K.CLOTH, "leather": K.LEATHER, "hair": K.HAIR, "fur": K.HAIR, "wood": K.WOOD}.get(str(look.get("skin_kind", "")), K.SKIN)


# ---------- 만들기 ----------

func _build_body() -> void:
	_rest.clear()
	match body_kind:
		"spider":
			_build_spider()
		"bird":
			_build_bird()
		"vortex":
			_build_vortex()
		"worm":
			_build_worm()
		_:
			_build_quad()


func _cols() -> Array:
	var skin := Color(str(look.get("skin", "#7a6a58")))
	var belly := Color(str(look.get("skin2", skin.lightened(0.18).to_html())))
	var hair := Color(str(look.get("hair", skin.darkened(0.25).to_html())))
	if hair.a < 0.01:
		hair = skin.darkened(0.2)
	return [skin, belly, hair]


func _eyes(head: Node3D, hr: float, c: Vector3, fwd: float, spread := 0.42, size := 1.0) -> void:
	var glow := look.has("eye_color")
	var m_eye := _mat(Color(str(look.get("eye_color", "#141010"))).darkened(0.0 if glow else 0.2), 4)
	for sx: float in [-1.0, 1.0]:
		_box(head, Vector3(size, size, 1.0), m_eye, c + Vector3(sx * hr * spread, hr * 0.25, fwd))


func _build_quad() -> void:
	var cs := _cols()
	var skin: Color = cs[0]
	var kind := _skin_kind()
	var m := _mat(skin, 0, kind)
	var m_body := _mat(skin.darkened(0.05), 0, kind)
	var m_belly := _mat(cs[1], 0, kind)
	var m_hair := _mat(cs[2], 0, K.HAIR)
	var m_dark := _mat(Color(0.1, 0.08, 0.08), 4)
	var horn := _mat(Color(str(look.get("horn_color", "#d8cbb0"))), 0, K.WOOD)
	var ex: Array = look.get("extras", [])
	var L := _d("len", 22)
	var g := _d("girth", 5.5)
	var leg := _d("leg", 11)
	var lr := _d("leg_r", 1.8)
	var front := str(look.get("front_legs", "legs"))
	var body := _jr("body", root, Vector3(0, leg, 0))
	# 몸통: z로 누운 캡슐 + 가슴(앞)·엉덩이(뒤) 공, 배는 밝은 색
	var cm := CapsuleMesh.new()
	cm.radius = g
	cm.height = L
	cm.radial_segments = 14
	cm.rings = 4
	_mesh(body, cm, m_body, Vector3.ZERO, Vector3(90, 0, 0), Vector3(1, 1, 0.92))
	_ball(body, g * 1.08, m_body, Vector3(0, g * 0.12, L * 0.3), Vector3(1, 1.05, 1))
	_ball(body, g * 0.95, m_body, Vector3(0, 0, -L * 0.3))
	_ball(body, g * 0.85, m_belly, Vector3(0, -g * 0.38, L * 0.05), Vector3(0.95, 0.55, L / g * 0.42))
	if "hump" in ex:
		_ball(body, g * 0.8, m_body, Vector3(0, g * 0.6, L * 0.22), Vector3(1, 0.7, 1.5))  # 어깨 혹(곰·소)
	if "spines" in ex:
		for i in 5:
			var z := lerpf(L * 0.35, -L * 0.45, float(i) / 4.0)
			_cone(body, g * 0.22, g * 0.7, horn, Vector3(0, g * 0.95, z), Vector3(-20, 0, 0))
	# 다리: 앞 둘·뒤 둘(어깨 → 무릎 → 발)
	var specs: Array = [["br", -1.0, -1.0], ["bl", 1.0, -1.0]]
	if front == "legs":
		specs.append_array([["fr", -1.0, 1.0], ["fl", 1.0, 1.0]])
	var hip_y := -g * 0.35
	for sp: Array in specs:
		var sx: float = sp[1]
		var back: bool = float(sp[2]) < 0.0
		var z := (-L * 0.36 if back else L * 0.34)
		if front != "legs":
			z = -L * 0.05  # 두 발(와이번·도마뱀): 몸 가운데 아래
		var upper := (leg + hip_y) * 0.5
		var lower := leg + hip_y - upper - lr * 0.6
		var hip := _jr("leg_" + sp[0], body, Vector3(sx * g * 0.55, hip_y, z))
		if back:
			_ball(hip, lr * 2.0, m_body, Vector3(0, -lr * 0.5, 0), Vector3(1.0, 1.3, 1.3))  # 넓적다리 근육
		_limb(hip, lr * (1.25 if back else 1.1), upper, m)
		var knee := _jr("knee_" + sp[0], hip, Vector3(0, -upper, 0))
		_limb(knee, lr * 0.85, lower, m)
		var paw_m := horn if "hooves" in ex else m_hair
		_box(knee, Vector3(lr * 2.0, lr * 1.0, lr * 2.6), paw_m, Vector3(0, -lower - lr * 0.4, lr * 0.5))
	if front == "arms":
		for sx: float in [-1.0, 1.0]:
			var arm := _jr("arm_" + ("r" if sx < 0 else "l"), body, Vector3(sx * g * 0.6, 0, L * 0.45), Vector3(-40, 0, 0))
			_limb(arm, lr * 0.6, g * 0.9, m)
	# 목 → 머리
	var nl := _d("neck", 6)
	var tilt := _d("neck_tilt", 50)
	var neck := _jr("neck", body, Vector3(0, g * 0.35, L * 0.48), Vector3(tilt, 0, 0))
	_up_bar(neck, _d("neck_r", 2.6), nl, m_body)
	if "mane" in ex:  # 갈기: 목 뒤·위를 따라 털 덩어리 셋(목을 가리지 않게)
		var nr := _d("neck_r", 2.6)
		for i in 3:
			var f := float(i) / 2.0
			_ball(neck, nr * lerpf(1.35, 0.9, f), m_hair, Vector3(0, nl * lerpf(0.1, 0.9, f), -nr * 0.55), Vector3(1.1, 0.9, 0.8))
	var head := _jr("head", neck, Vector3(0, nl, 0), Vector3(-tilt, 0, 0))
	var hr := _d("head_r", 4)
	var sn := _d("snout", 4)
	_ball(head, hr, m, Vector3.ZERO, Vector3(0.95, 0.9, 1.0))
	if "beak" in ex:
		_cone(head, hr * 0.5, sn + hr * 0.4, horn, Vector3(0, -hr * 0.1, hr * 0.7 + sn * 0.4), Vector3(90, 0, 0))
	elif sn > 0.1:
		var scm := CapsuleMesh.new()
		scm.radius = hr * 0.52
		scm.height = sn + hr * 1.04
		scm.radial_segments = 10
		_mesh(head, scm, m, Vector3(0, -hr * 0.28, hr * 0.45 + sn * 0.5), Vector3(90, 0, 0), Vector3(1.0, 1.0, 0.8))
		_ball(head, hr * 0.26, m_dark, Vector3(0, -hr * 0.1, hr * 0.5 + sn + hr * 0.1))  # 코
		if "fangs" in ex:
			for sx: float in [-0.3, 0.3]:
				_cone(head, 0.5, hr * 1.1, _mat(Color("#ece2cc")), Vector3(hr * sx, -hr * 0.95, hr * 0.4 + sn), Vector3(180, 0, 0))
	_eyes(head, hr, Vector3.ZERO, hr * 0.82)
	if "ears_pointed" in ex or "tufts" in ex:
		for sx: float in [-1.0, 1.0]:
			_cone(head, hr * 0.32, hr * (0.9 if "tufts" in ex else 1.0), m_hair if "tufts" in ex else m, Vector3(sx * hr * 0.55, hr * 0.85, -hr * 0.15), Vector3(-10, 0, -sx * 18.0))
	if "ears_round" in ex:
		for sx: float in [-1.0, 1.0]:
			_ball(head, hr * 0.34, m, Vector3(sx * hr * 0.62, hr * 0.78, -hr * 0.1), Vector3(1, 1, 0.5))
	if "horns" in ex:
		for sx: float in [-1.0, 1.0]:
			_cone(head, hr * 0.28, hr * 1.5, horn, Vector3(sx * hr * 0.45, hr * 0.85, -hr * 0.5), Vector3(-60, 0, -sx * 15.0))
	if "horns_side" in ex:
		for sx: float in [-1.0, 1.0]:
			_cone(head, hr * 0.3, hr * 1.4, horn, Vector3(sx * hr * 1.1, hr * 0.5, 0), Vector3(-20, 0, -sx * 75.0))
	if "tusks" in ex:
		for sx: float in [-0.45, 0.45]:
			_cone(head, 0.6, hr * 0.9, horn, Vector3(hr * sx, -hr * 0.45, hr * 0.5 + sn * 0.8), Vector3(-30, 0, 0))
	# 꼬리
	var tl := _d("tail", 12)
	if tl > 0.1:
		var tail := _jr("tail", body, Vector3(0, g * 0.3, -L * 0.5), Vector3(_d("tail_tilt", -115), 0, 0))
		_up_bar(tail, _d("tail_r", 1.2), tl * 0.55, m_body)
		var tail2 := _jr("tail2", tail, Vector3(0, tl * 0.55, 0), Vector3(15, 0, 0))
		_up_bar(tail2, _d("tail_r", 1.2) * 0.75, tl * 0.45, m_body)
		if "tail_tuft" in ex:
			_ball(tail2, _d("tail_r", 1.2) * 1.8, m_hair, Vector3(0, tl * 0.45, 0))
		if "spines" in ex:
			_cone(tail2, _d("tail_r", 1.2) * 1.2, 2.5, horn, Vector3(0, tl * 0.47, 0))
	# 날개
	if "wings" in ex:
		var wc := Color(str(look.get("wing_color", skin.darkened(0.15).to_html())))
		var span := _d("wing", L * 0.9)
		_build_wings(body, Vector3(0, g * 0.8, L * (0.15 if front == "legs" else 0.25)), span, wc, g)
	_top = leg + g * 0.35 + nl * sin(deg_to_rad(tilt)) + hr * 1.6
	if "wings" in ex:
		_top = maxf(_top, leg + g + _d("wing", L * 0.9) * 0.45)


func _build_spider() -> void:
	var cs := _cols()
	var m := _mat(cs[0], 0, K.HAIR)
	var m_ab := _mat(cs[2], 0, K.HAIR)
	var m_mark := _mat(cs[1], 0, K.SKIN)
	var g := _d("girth", 5)
	var leg := _d("leg", 8)
	var lr := _d("leg_r", 0.9)
	var ab := _d("abdomen", 7)
	var body := _jr("body", root, Vector3(0, leg * 0.7, 0))
	_ball(body, g, m, Vector3(0, 0, g * 0.4), Vector3(1.0, 0.8, 1.1))
	_ball(body, ab, m_ab, Vector3(0, ab * 0.35, -g * 0.4 - ab * 0.8), Vector3(1.0, 0.85, 1.15))
	_ball(body, ab * 0.35, m_mark, Vector3(0, ab * 1.1, -g * 0.4 - ab * 0.8), Vector3(1.0, 0.4, 1.3))  # 등 무늬
	var hr := _d("head_r", 3.2)
	var head := _jr("head", body, Vector3(0, g * 0.1, g * 1.2))
	_ball(head, hr, m, Vector3.ZERO)
	var m_eye := _mat(Color(str(look.get("eye_color", "#c03020"))), 4)
	for i in 4:
		var sx := -1.0 if i % 2 == 0 else 1.0
		_box(head, Vector3(0.9, 0.9, 0.9), m_eye, Vector3(sx * hr * (0.25 + 0.2 * float(i / 2)), hr * (0.55 - 0.25 * float(i / 2)), hr * 0.85))
	for sx: float in [-0.35, 0.35]:
		_cone(head, 0.7, hr * 0.9, _mat(cs[2].darkened(0.4)), Vector3(hr * sx, -hr * 0.6, hr * 0.8), Vector3(160, 0, 0))
	# 다리 여덟: 몸 옆에서 바깥·위로(무릎) 뻗었다가 아래로
	for side: float in [-1.0, 1.0]:
		for i in 4:
			var nm := "%s%d" % ["r" if side < 0 else "l", i]
			var spread := lerpf(40.0, -50.0, float(i) / 3.0)
			var base := _jr("yaw_" + nm, body, Vector3(side * g * 0.7, 0, g * 0.4), Vector3(0, -side * spread, 0))
			var up := _jr("up_" + nm, base, Vector3.ZERO, Vector3(0, 0, -side * 62.0))  # 바깥·위로
			_up_bar(up, lr * 1.1, leg * 0.75, m)
			var kn := _jr("kn_" + nm, up, Vector3(0, leg * 0.75, 0), Vector3(0, 0, -side * 112.0))  # 무릎에서 아래로
			_up_bar(kn, lr * 0.85, leg * 1.15, m)
	_top = leg * 0.7 + ab * 1.3


func _build_bird() -> void:
	var cs := _cols()
	var m := _mat(cs[0], 0, K.HAIR)
	var m_belly := _mat(cs[1], 0, K.HAIR)
	var m_wing := _mat(cs[2], 0, K.HAIR)
	var beak := _mat(Color(str(look.get("horn_color", "#c8a040"))), 0, K.WOOD)
	var ex: Array = look.get("extras", [])
	var L := _d("len", 8)
	var g := _d("girth", 4)
	var leg := _d("leg", 4)
	var body := _jr("body", root, Vector3(0, leg + g * 0.8, 0), Vector3(-15, 0, 0))
	_ball(body, g, m, Vector3.ZERO, Vector3(1.0, 1.0, L / g * 0.6))
	_ball(body, g * 0.75, m_belly, Vector3(0, -g * 0.25, g * 0.35), Vector3(0.9, 0.9, 0.8))
	var hr := _d("head_r", 3.2)
	var head := _jr("head", body, Vector3(0, g * 0.75, L * 0.35), Vector3(15, 0, 0))
	_ball(head, hr, m, Vector3(0, hr * 0.5, 0))
	_cone(head, hr * 0.35, hr * 1.1, beak, Vector3(0, hr * 0.3, hr * 1.1), Vector3(100, 0, 0))
	_eyes(head, hr, Vector3(0, hr * 0.45, 0), hr * 0.85, 0.45, 1.4 if "big_eyes" in ex else 1.0)
	if "tufts" in ex:
		for sx: float in [-1.0, 1.0]:
			_cone(head, hr * 0.28, hr * 0.8, m_wing, Vector3(sx * hr * 0.55, hr * 1.35, -hr * 0.1), Vector3(0, 0, -sx * 20.0))
	for sx: float in [-1.0, 1.0]:
		var nm := "wing_" + ("r" if sx < 0 else "l")
		var w := _jr(nm, body, Vector3(sx * g * 0.85, g * 0.3, 0), Vector3(0, 0, sx * -70.0))
		_ball(w, g * 0.5, m_wing, Vector3(0, -_d("wing", 9) * 0.45, -g * 0.2), Vector3(0.35, _d("wing", 9) / g * 0.9, 1.4))
	var tail := _jr("tail", body, Vector3(0, 0, -L * 0.45), Vector3(-110, 0, 0))
	_box(tail, Vector3(g * 1.2, _d("tail", 5), 0.6), m_wing, Vector3(0, _d("tail", 5) * 0.5, 0))
	for sx: float in [-1.0, 1.0]:
		var lg := _jr("leg_" + ("r" if sx < 0 else "l"), body, Vector3(sx * g * 0.35, -g * 0.7, 0), Vector3(15, 0, 0))
		_limb(lg, _d("leg_r", 0.6), leg, beak)
		_box(lg, Vector3(1.6, 0.5, 2.0), beak, Vector3(0, -leg, 0.6))
	_top = leg + g * 1.8 + hr * 1.8


func _build_vortex() -> void:
	var cs := _cols()
	var m := _mat(cs[0], 0, _skin_kind())
	var m2 := _mat(cs[1], 0, _skin_kind())
	var L := _d("len", 26)
	var g := _d("girth", 7)
	var body := _jr("body", root, Vector3(0, 0, 0))
	var n := 5
	var prev := body
	for i in n:
		var u := float(i) / float(n - 1)
		var seg := _jr("seg_%d" % i, prev, Vector3(0, (L / float(n)) if i > 0 else 1.0, 0))
		var r := lerpf(g * 0.25, g, u)
		var cyl := CylinderMesh.new()
		cyl.bottom_radius = r * 0.8
		cyl.top_radius = r
		cyl.height = L / float(n) * 1.1
		cyl.radial_segments = 10
		_mesh(seg, cyl, m if i % 2 == 0 else m2, Vector3(0, L / float(n) * 0.5, 0), Vector3(0, 0, 0), Vector3(1, 1, 0.9))
		prev = seg
	var hr := _d("head_r", 4.5)
	var head := _jr("head", prev, Vector3(0, L / float(n), 0))
	_ball(head, hr, m2, Vector3(0, hr * 0.6, hr * 0.2))
	_eyes(head, hr, Vector3(0, hr * 0.6, 0), hr * 1.0, 0.4, 1.2)
	for sx: float in [-1.0, 1.0]:
		var arm := _jr("arm_" + ("r" if sx < 0 else "l"), prev, Vector3(sx * g * 0.9, L / float(n) * 0.6, 0), Vector3(20, 0, sx * -150.0))
		_up_bar(arm, _d("arm_r", 2), _d("arm", 11), m)
		_ball(arm, _d("arm_r", 2) * 1.4, m2, Vector3(0, _d("arm", 11) + 1.0, 0))
	_top = L + hr * 1.8


func _build_worm() -> void:
	var cs := _cols()
	var m := _mat(cs[0], 0, _skin_kind())
	var m_belly := _mat(cs[1], 0, _skin_kind())
	var spike := _mat(Color(str(look.get("horn_color", cs[2].to_html()))), 0, K.WOOD)
	var g := _d("girth", 5)
	var segs := int(_d("seg", 8))
	var step := _d("len", 40) / float(segs)
	var lift := _d("lift", 8)
	var body := _jr("body", root, Vector3(0, g, step * float(segs) * 0.35))
	var prev := body
	for i in segs:
		var nm := "seg_%d" % i
		var seg := _jr(nm, prev, Vector3(0, 0, -step) if i > 0 else Vector3.ZERO)
		var r := g * lerpf(1.0, 0.55, float(i) / float(segs))
		_ball(seg, r, m, Vector3.ZERO, Vector3(1.0, 0.9, step / r * 0.62))
		_ball(seg, r * 0.8, m_belly, Vector3(0, -r * 0.3, 0), Vector3(1.0, 0.6, step / r * 0.5))
		_cone(seg, r * 0.25, r * 0.8, spike, Vector3(0, r * 0.95, 0), Vector3(-15, 0, 0))
		for sx: float in [-1.0, 1.0]:
			_cone(seg, 0.6, _d("leg", 3.5) + r * 0.4, spike, Vector3(sx * r * 0.9, -r * 0.55, 0), Vector3(0, 0, sx * 150.0))
		prev = seg
	# 머리: 첫 마디 앞(들어 올림 — 동작이 더 든다)
	var hr := _d("head_r", 5.5)
	var head := _jr("head", body, Vector3(0, lift * 0.4, step * 0.6), Vector3(-25, 0, 0))
	_ball(head, hr, m, Vector3(0, 0, hr * 0.4), Vector3(1.0, 0.85, 1.1))
	_eyes(head, hr, Vector3(0, 0, hr * 0.4), hr * 0.9, 0.5)
	for sx: float in [-1.0, 1.0]:
		_cone(head, hr * 0.25, hr * 1.2, spike, Vector3(sx * hr * 0.5, -hr * 0.3, hr * 1.4), Vector3(90, sx * -20.0, 0))
	_top = g + lift * 0.4 + hr * 2.0


# ---------- 동작(코드) ----------

func _pose_key(name: String, t: float) -> String:
	var nm := name if ANIM_META.has(name) else "idle"
	var a: Dictionary = ANIM_META[nm]
	var length := float(a["length"])
	var tt := fmod(t, length) if a["loop"] else minf(t, length)
	var b := _Dots.beat(tt / length) if nm == "idle" and body_kind != "vortex" else int(floorf(tt * BEAST_FPS + 0.0001))
	return "%s|%d|%d|%.2f" % [nm, b, facing, turn_off()]


func pose(name: String, t: float) -> void:
	if not on_screen:  # 화면 밖은 그리지 않는다(doll_rig.on_screen)
		return
	var sig := _pose_key(name, t)
	if sig == _pose_sig:
		return
	_pose_sig = sig
	var vp := get_viewport()
	if vp is SubViewport and (vp as SubViewport).render_target_update_mode != SubViewport.UPDATE_ALWAYS:
		(vp as SubViewport).render_target_update_mode = SubViewport.UPDATE_ONCE
	var nm := name if ANIM_META.has(name) else "idle"
	var a: Dictionary = ANIM_META[nm]
	var length := float(a["length"])
	var tt := fmod(t, length) if a["loop"] else minf(t, length)
	var u0 := tt / length  # 박자로 끊기 전(서 있기 부위 박자용)
	tt = floorf(tt * BEAST_FPS + 0.0001) / BEAST_FPS
	var u := clampf(tt / length, 0.0, 1.0)
	for n: String in j:
		(j[n] as Node3D).rotation = _rest.get(n, Vector3.ZERO)
	_Dots.reset(self)
	root.rotation = Vector3(0, deg_to_rad(Facing8.yaw(facing)) + turn_off(), 0)
	var body: Node3D = j["body"]
	body.position = Vector3(0, body.position.y, 0)
	var base_y := _base_y()
	body.position.y = base_y
	var off := Vector3.ZERO  # 몸 이동(앞 +z·위 +y)
	var rx := 0.0  # 몸 들기(앞이 위로 = 음수)
	var head_x := 0.0
	var roll := 0.0
	match nm:
		"idle":
			pass  # 돌리지 않고 부위를 화면 도트 단위로만 옮긴다(맨 아래 _Dots.beast_idle — 도트가 지글거리지 않게)
		"walk":
			var ph := u * TAU
			off.y = absf(sin(ph * 2.0)) * 0.5
			_gait(ph)
			_sway(ph, 10.0)
			_flap(ph * 2.0, 14.0)
		"attack":
			var k1 := _bump(u, 0.0, 0.3, 0.42)  # 뒤로 웅크림
			var k2 := _bump(u, 0.3, 0.42, 1.0)  # 앞으로 덮침(맞는 순간 0.26초 ≈ u 0.42)
			off.z = -2.0 * k1 + 4.0 * k2
			rx = 8.0 * k1 - 6.0 * k2
			head_x = -15.0 * k1 + 25.0 * k2
			_attack_limbs(k1, k2)
			_flap(u * TAU * 2.0, 25.0 * k2)
		"attack_ranged":
			var k1 := _bump(u, 0.0, 0.45, 0.6)
			var k2 := _bump(u, 0.5, 0.62, 1.0)
			off.z = -1.5 * k1 + 2.0 * k2
			rx = 10.0 * k1 - 4.0 * k2
			head_x = -35.0 * k1 + 20.0 * k2
			_flap(u * TAU * 2.0, 30.0 * k1)
		"breath":  # 숨결(2026-12-13): 숨을 들이켜 가슴·목을 뒤로 젖혔다가(~0.38초 = vfx_monster.BREATH_RELEASE) 목을 앞으로 뻗어 내뿜으며 버팀
			var k1 := _bump(u, 0.0, 0.3, 0.36)
			var k2 := _bump(u, 0.3, 0.38, 0.85)
			off.z = -1.5 * k1 + 1.5 * k2
			off.y = 1.0 * k1
			rx = -12.0 * k1 + 5.0 * k2
			head_x = -30.0 * k1 + 18.0 * k2
			_rot("neck", -18.0 * k1 + 22.0 * k2)
			_flap(u * TAU * 2.0, 30.0 * k1 + 10.0 * k2)
		"cast":
			var k := _bump(u, 0.0, 0.4, 1.0)
			rx = -20.0 * k
			off.y = 1.5 * k
			head_x = -15.0 * k
			_flap(u * TAU * 3.0, 35.0 * k)
		"hit":
			var k := _bump(u, 0.0, 0.25, 1.0)
			off.z = -2.0 * k
			rx = -8.0 * k
			head_x = -20.0 * k
		"dodge":
			var k := _bump(u, 0.0, 0.35, 1.0)
			off.x = 3.0 * k
			off.y = 1.0 * k
		"jump":
			var k := sin(u * PI)
			off.y = 8.0 * k
			rx = -10.0 * k * (1.0 - u) + 8.0 * k * u
			_tuck(k)
			_flap(u * TAU * 3.0, 40.0 * k)
		"down":
			var k := clampf(u / 0.7, 0.0, 1.0)
			roll = 82.0 * k
			off.y = -base_y * 0.55 * k
			head_x = 10.0 * k
			_tuck(0.4 * k)
		"rise":
			var k := 1.0 - clampf(u / 0.8, 0.0, 1.0)
			roll = 82.0 * k
			off.y = -base_y * 0.55 * k
			_tuck(0.4 * k)
	body.position += off
	if body_kind == "vortex":
		_vortex_pose(u, nm, rx)
		body.rotation = Vector3(deg_to_rad(-rx * 0.5), 0, deg_to_rad(roll))
	elif body_kind == "worm":
		_worm_pose(u, nm, head_x)
		body.rotation.z = deg_to_rad(roll)
	else:
		body.rotation = _rest.get("body", Vector3.ZERO) + Vector3(deg_to_rad(rx), 0, deg_to_rad(roll))
		if j.has("head"):
			j["head"].rotation = _rest.get("head", Vector3.ZERO) + Vector3(deg_to_rad(head_x), 0, 0)
	if nm == "idle" and body_kind != "vortex":  # 소용돌이 정령은 몸 자체가 도는 기둥이라 그대로 돈다
		_Dots.beast_idle(self, u0)


func _base_y() -> float:
	match body_kind:
		"spider":
			return _d("leg", 8) * 0.7
		"bird":
			return _d("leg", 4) + _d("girth", 4) * 0.8
		"vortex":
			return 0.0
		"worm":
			return _d("girth", 5)
	return _d("leg", 11)


## a~b에서 0 → 1, b~c에서 1 → 0(부드럽게)
static func _bump(u: float, a: float, b: float, c: float) -> float:
	if u <= a or u >= c:
		return 0.0
	if u < b:
		return smoothstep(a, b, u)
	return 1.0 - smoothstep(b, c, u)


func _rot(name: String, dx: float, dy := 0.0, dz := 0.0) -> void:
	if j.has(name):
		j[name].rotation = _rest.get(name, Vector3.ZERO) + Vector3(deg_to_rad(dx), deg_to_rad(dy), deg_to_rad(dz))


func _sway(ph: float, amp: float) -> void:
	_rot("tail", 0, 0, sin(ph) * amp)
	_rot("tail2", 0, 0, sin(ph - 0.8) * amp * 1.3)


func _flap(ph: float, amp: float) -> void:
	if amp <= 0.0:
		return
	for sx: float in [-1.0, 1.0]:
		var nm := "wing_" + ("r" if sx < 0 else "l")
		if j.has(nm):
			var r: Vector3 = _rest[nm]
			j[nm].rotation = r + Vector3(0, 0, deg_to_rad(sx * sin(ph) * amp))


## 걷기: 네발은 대각 다리끼리(앞오른·뒤왼 / 앞왼·뒤오른), 두 발은 번갈아, 거미는 네 쌍이 엇갈리게, 새는 깡충
func _gait(ph: float) -> void:
	match body_kind:
		"spider":
			for side: String in ["r", "l"]:
				for i in 4:
					var p := ph + (PI if (i % 2 == 0) == (side == "r") else 0.0)
					var sgn := -1.0 if side == "r" else 1.0
					_rot("yaw_%s%d" % [side, i], 0, sin(p) * 12.0 * -sgn, 0)
					_rot("up_%s%d" % [side, i], 0, 0, -sgn * maxf(0.0, sin(p + PI * 0.5)) * 14.0)
		"bird":
			j["body"].position.y += absf(sin(ph)) * 1.5
		_:
			var amp := 26.0
			var pairs := {"fr": 0.0, "bl": 0.0, "fl": PI, "br": PI}
			if not j.has("leg_fr"):
				pairs = {"br": 0.0, "bl": PI}
			for leg: String in pairs:
				var p: float = ph + float(pairs[leg])
				_rot("leg_" + leg, sin(p) * amp)
				_rot("knee_" + leg, maxf(0.0, -cos(p)) * -30.0 if leg.begins_with("f") else maxf(0.0, cos(p)) * 30.0)


func _attack_limbs(k1: float, k2: float) -> void:
	# 앞발을 치켜들었다가 내려침(네발), 거미는 앞다리 둘을 들어 올림, 새는 날개를 펼침
	_rot("leg_fr", -30.0 * k1 - 50.0 * k2)
	_rot("leg_fl", -30.0 * k1 - 50.0 * k2)
	_rot("knee_fr", 40.0 * k1)
	_rot("knee_fl", 40.0 * k1)
	_rot("arm_r", -40.0 * k2)
	_rot("arm_l", -40.0 * k2)
	for side: String in ["r", "l"]:
		var sgn := -1.0 if side == "r" else 1.0
		_rot("up_%s0" % side, -20.0 * k1, 0, -sgn * 30.0 * (k1 + k2))


func _tuck(k: float) -> void:
	for leg: String in ["fr", "fl"]:
		_rot("leg_" + leg, -35.0 * k)
		_rot("knee_" + leg, 60.0 * k)
	for leg: String in ["br", "bl"]:
		_rot("leg_" + leg, 35.0 * k)
		_rot("knee_" + leg, -50.0 * k)


func _vortex_pose(u: float, nm: String, rx: float) -> void:
	var ph := u * TAU * (2.0 if nm == "walk" else 1.0)
	for i in 5:
		_rot("seg_%d" % i, sin(ph + float(i) * 0.9) * 5.0 + (rx * 0.15 if i > 2 else 0.0), float(i) * 25.0 + u * 360.0 * 0.25, cos(ph + float(i) * 0.9) * 4.0)
	var reach := 0.0
	if nm == "attack":
		reach = _bump(u, 0.15, 0.42, 0.9)
	elif nm in ["attack_ranged", "cast"]:
		reach = _bump(u, 0.1, 0.5, 1.0)
	_rot("arm_r", -70.0 * reach + sin(ph) * 8.0)
	_rot("arm_l", -70.0 * reach - sin(ph) * 8.0)


func _worm_pose(u: float, nm: String, head_x: float) -> void:
	var ph := u * TAU * (2.0 if nm == "walk" else 1.0)
	var amp := 14.0 if nm == "walk" else (0.0 if nm == "idle" else 5.0)
	for i in int(_d("seg", 8)):
		_rot("seg_%d" % i, 0, sin(ph - float(i) * 0.9) * amp, 0)
	_rot("head", head_x * 1.2, sin(ph) * amp * 0.6, 0)

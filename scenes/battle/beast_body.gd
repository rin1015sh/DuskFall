extends RefCounted
## 짐승 몸(2026-12-24 비주얼 개편): 공·캡슐로 이어 붙인 네발짐승을 갈비통·어깨·허리·넓적다리·발꿈치가 있는 몸과 종류별 머리로.
## 관절 이름은 beast_rig와 같다(동작 코드는 그대로). 몬스터 데이터 art.doll.anatomy로 고른다:
##   skull: canine 늑대·개 · feline 고양이·표범·검치호 · bear 곰 · badger 오소리 · boar 멧돼지 · bovine 들소 · equine 말 · dragon 용·와이번 · saurian 도마뱀 · lion 사자 갈기(키메라)
##   body: ruff 목 갈기 · shag 배·다리 긴 털 · bristle 등 억센 털 · scutes 배 비늘·등 가시 · crest 등 볏 · smoke 연기 꼬리털
##   feet: paw(기본) · claw · hoof    tail: brush 덥수룩 · whip(기본) · tuft · spike · spade
##   소용돌이 정령(body vortex)은 skull flame 불 · wave 물.
## 치수는 보통 크기 도트(beast_rig.DEFAULTS·shape). 앞 = +z, 오른쪽 = -x.

const MH := preload("res://scenes/battle/monster_head.gd")
const More := preload("res://scenes/battle/beast_more.gd")  # 전갈·게·딱정벌레·박쥐·말벌·뱀·지네·무른 몸·두꺼비·수리
enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }
const BONE := Color("#e4d8bc")


static func _an(r: Node3D) -> Dictionary:
	return r.look.get("anatomy", {})


static func _in(r: Node3D, part: String) -> bool:
	return part in (_an(r).get("body", []) as Array)


## 타원 덩이(반지름 셋을 바로 적는다)
static func _b(r: Node3D, p: Node3D, m: Material, at: Vector3, s: Vector3, rot := Vector3.ZERO) -> void:
	var mi: MeshInstance3D = r._ball(p, 1.0, m, at, s)
	mi.rotation_degrees = rot


static func _sp(r: Node3D, p: Node3D, m: Material, at: Vector3, dir: Vector3, rad: float, h: float) -> void:
	r.Gear._spike3(r, p, at, dir, rad, h, m)


## 끝이 가늘어지는 다리 마디(관절에서 dir 쪽)
static func _seg(r: Node3D, p: Node3D, m: Material, at: Vector3, to: Vector3, r1: float, r2: float) -> void:
	var cm := CylinderMesh.new()
	cm.bottom_radius = r1
	cm.top_radius = r2
	cm.height = (to - at).length()
	cm.radial_segments = 10
	cm.rings = 1
	var mi: MeshInstance3D = r._mesh(p, cm, m, (at + to) * 0.5)
	mi.basis = r.Gear._basis_up((to - at).normalized())
	_b(r, p, m, at, Vector3.ONE * r1)
	_b(r, p, m, to, Vector3.ONE * r2)


## 살갗 재질 → 등·어깨에 얹는 무늬(doll.gdshader — 9 털 · 10 가죽 비늘 · 11 돌 금). 매끈한 살갗은 없음
static func coat(kind: int) -> int:
	return {K.HAIR: 9, K.LEATHER: 10, K.CLOTH: 11}.get(kind, 0)


static func quad(r: Node3D) -> void:
	var cs: Array = r._cols()
	var skin: Color = cs[0]
	var sk: int = r._skin_kind()
	var pt := coat(sk)
	var m: Material = r._mat(skin, pt, sk)
	var up: Material = r._mat(skin.darkened(0.1), pt, sk)
	var lt: Material = r._mat(skin.lightened(0.07), pt, sk)
	var belly: Material = r._mat(cs[1], 0, sk)
	var hm: Material = r._mat(cs[2], 0, K.HAIR)
	var horn: Material = r._mat(Color(str(r.look.get("horn_color", "#d8cbb0"))), 0, K.WOOD)
	var L: float = r._d("len", 22)
	var g: float = r._d("girth", 5.5)
	var leg: float = r._d("leg", 11)
	var lr: float = r._d("leg_r", 1.8)
	var front := str(r.look.get("front_legs", "legs"))
	var body: Node3D = r._jr("body", r.root, Vector3(0, leg, 0))
	var heavy: bool = str(_an(r).get("skull", "")) in ["bear", "boar", "bovine", "badger"]
	# 몸통: 깊은 갈비통 → 잘록한 허리 → 엉덩이. 등은 짙고 배는 밝다.
	_b(r, body, m, Vector3(0, g * 0.02, L * 0.2), Vector3(g * 0.92, g * 1.06, L * 0.32))
	_b(r, body, m, Vector3(0, g * (0.05 if heavy else 0.18), -L * 0.1), Vector3(g * (0.92 if heavy else 0.78), g * (0.92 if heavy else 0.78), L * 0.34))
	_b(r, body, m, Vector3(0, g * 0.12, -L * 0.32), Vector3(g * 0.82, g * 0.84, L * 0.2))
	_b(r, body, up, Vector3(0, g * 0.42, -L * 0.04), Vector3(g * 0.6, g * 0.66, L * 0.46))
	_b(r, body, belly, Vector3(0, -g * 0.36, L * 0.16), Vector3(g * 0.7, g * 0.74, L * 0.32))
	for sx: float in [-1.0, 1.0]:
		if front == "legs":
			_b(r, body, lt, Vector3(sx * g * 0.62, g * 0.2, L * 0.3), Vector3(g * 0.42, g * 0.82, L * 0.13), Vector3(-14, 0, 0))  # 어깨뼈
	if "hump" in r.look.get("extras", []):
		_b(r, body, up, Vector3(0, g * 0.72, L * 0.24), Vector3(g * 0.72, g * 0.62, L * 0.2))
	# 다리
	var specs: Array = [["br", -1.0, true], ["bl", 1.0, true]]
	if front == "legs":
		specs.append_array([["fr", -1.0, false], ["fl", 1.0, false]])
	var hip_y := -g * 0.18
	for sp: Array in specs:
		var sx: float = sp[1]
		var back: bool = sp[2]
		var z := -L * 0.33 if back else L * 0.32
		if front != "legs":
			z = -L * 0.05
		var h := leg + hip_y - lr * 0.7  # 관절에서 발목까지
		var hip: Node3D
		var knee: Node3D
		if back:  # 넓적다리는 앞으로, 정강이는 뒤로, 발등은 곧게(발꿈치가 뜬 짐승 다리)
			var a := h * 0.46
			var b := h * 0.42
			hip = r._jr("leg_" + sp[0], body, Vector3(sx * g * 0.56, hip_y, z), Vector3(-26, 0, 0))
			_b(r, hip, m, Vector3(sx * lr * 0.1, -a * 0.35, -lr * 0.35), Vector3(lr * 1.5, a * 0.78, lr * 2.15))
			_seg(r, hip, m, Vector3(0, -a * 0.4, 0), Vector3(0, -a, 0), lr * 1.35, lr * 0.95)
			knee = r._jr("knee_" + sp[0], hip, Vector3(0, -a, 0), Vector3(58, 0, 0))
			_seg(r, knee, m, Vector3.ZERO, Vector3(0, -b, 0), lr * 1.0, lr * 0.62)
			var ft := Node3D.new()
			ft.position = Vector3(0, -b, 0)
			ft.rotation_degrees = Vector3(-32, 0, 0)
			knee.add_child(ft)
			var c := h - a * cos(deg_to_rad(26)) - b * cos(deg_to_rad(32))
			_seg(r, ft, m, Vector3.ZERO, Vector3(0, -c, 0), lr * 0.68, lr * 0.66)
			_foot(r, ft, Vector3(0, -c, 0), sx, lr, m, hm, horn)
		else:
			var a := h * 0.5
			hip = r._jr("leg_" + sp[0], body, Vector3(sx * g * 0.56, hip_y, z), Vector3(9, 0, 0))
			_seg(r, hip, m, Vector3(0, lr * 0.3, 0), Vector3(0, -a, 0), lr * 1.4, lr * 0.88)
			knee = r._jr("knee_" + sp[0], hip, Vector3(0, -a, 0), Vector3(-9, 0, 0))
			_seg(r, knee, m, Vector3.ZERO, Vector3(0, -(h - a), 0), lr * 0.86, lr * 0.68)
			_foot(r, knee, Vector3(0, -(h - a), 0), sx, lr, m, hm, horn)
		if _in(r, "shag"):
			for i in 3:
				_sp(r, hip, hm, Vector3(sx * lr * (0.2 + i * 0.3), -h * 0.12, (i - 1) * lr), Vector3(sx * 0.2, -1, -0.15), lr * 0.8, h * 0.34)
	if front == "arms":
		for sx: float in [-1.0, 1.0]:
			var arm: Node3D = r._jr("arm_" + ("r" if sx < 0 else "l"), body, Vector3(sx * g * 0.72, g * 0.05, L * 0.42), Vector3(-40, 0, 0))
			_seg(r, arm, m, Vector3.ZERO, Vector3(0, -g * 0.75, 0), lr * 0.8, lr * 0.55)
			_seg(r, arm, m, Vector3(0, -g * 0.75, 0), Vector3(0, -g * 0.95, g * 0.6), lr * 0.55, lr * 0.45)
			for i in 2:
				_sp(r, arm, horn, Vector3((i - 0.5) * lr * 0.6, -g * 0.95, g * 0.6), Vector3(0, -0.6, 1), 0.45, 1.8)
	# 목 → 머리: 목은 어깨에서 굵고 턱밑으로 가늘어진다
	var nl: float = r._d("neck", 6)
	var nr: float = r._d("neck_r", 2.6)
	var tilt: float = r._d("neck_tilt", 50)
	var neck: Node3D = r._jr("neck", body, Vector3(0, g * 0.35, L * 0.45), Vector3(tilt, 0, 0))
	_seg(r, neck, m, Vector3(0, -g * 0.15, 0), Vector3(0, nl, 0), maxf(nr * 1.25, g * 0.62), nr * 0.95)
	_seg(r, neck, belly, Vector3(0, -g * 0.1, nr * 0.35), Vector3(0, nl * 0.85, nr * 0.3), nr * 1.05, nr * 0.72)
	if _in(r, "ruff"):  # 목·가슴 갈기(털 다발이 겹겹이 뒤로 눕는다)
		var rr := maxf(nr * 1.2, g * 0.6)
		for row in 3:
			for i in 7:
				var a := TAU * (i + row * 0.5) / 7.0
				var rad := rr * (1.12 - row * 0.12)
				_sp(r, neck, hm if (i + row) % 2 == 0 else up, Vector3(sin(a) * rad * 0.75, nl * (0.95 - row * 0.42), cos(a) * rad * 0.75), Vector3(sin(a) * 0.75, -1, cos(a) * 0.75), rr * 0.42, nl * 0.5 + rr * 0.75)
	var head: Node3D = r._jr("head", neck, Vector3(0, nl, 0), Vector3(-tilt - 8.0, 0, 0))
	_head(r, head, cs, sk)
	_side_heads(r, neck, nl, nr, tilt, cs, sk)
	# 등: 가시·억센 털·볏
	if _in(r, "scutes"):
		for i in 7:
			var f := float(i) / 6.0
			_sp(r, body, horn, Vector3(0, g * (1.0 - absf(f - 0.35) * 0.35), lerpf(L * 0.42, -L * 0.46, f)), Vector3(0, 1, -0.7), g * 0.2, g * (0.75 - absf(f - 0.4) * 0.5))
		for i in 3:
			_sp(r, neck, horn, Vector3(0, nl * (0.2 + i * 0.3), -nr * 0.85), Vector3(0, -0.35, -1), nr * 0.3, nr * 0.95)
		for i in 5:  # 배 비늘
			_b(r, body, r._mat((cs[1] as Color).darkened(0.12 if i % 2 == 0 else 0.0), 0, sk), Vector3(0, -g * 0.46, lerpf(L * 0.42, -L * 0.2, i / 4.0)), Vector3(g * 0.62, g * 0.62, L * 0.09))
	if _in(r, "bristle"):
		for i in 7:
			var f := float(i) / 6.0
			_sp(r, body, hm, Vector3(0, g * (1.12 - f * 0.3), lerpf(L * 0.44, -L * 0.3, f)), Vector3(0, 1, -0.75), g * 0.26, g * (0.75 - f * 0.35))
	if _in(r, "crest"):
		for i in 9:
			var f := float(i) / 8.0
			_sp(r, body, hm if i % 2 == 0 else horn, Vector3(0, g * 0.85, lerpf(L * 0.42, -L * 0.48, f)), Vector3(0, 1, -0.45), g * 0.22, g * (0.55 + 0.7 * sin(f * PI)))
	if _in(r, "stripes"):  # 등허리를 감는 줄무늬
		for i in 6:
			_b(r, body, hm, Vector3(0, g * 0.24, lerpf(L * 0.36, -L * 0.42, i / 5.0)), Vector3(g * (0.95 - i * 0.02), g * 0.9, L * 0.022))
	if _in(r, "plates"):  # 겹쳐 덮은 등딱지(땅상어)
		for i in 5:
			_b(r, body, hm, Vector3(0, g * (0.42 + 0.12 * sin(i / 4.0 * PI)), lerpf(L * 0.4, -L * 0.4, i / 4.0)), Vector3(g * (0.98 - i * 0.04), g * 0.72, L * 0.13), Vector3(-16, 0, 0))
	_tail(r, body, Vector3(0, g * 0.32, -L * 0.46), m, hm, horn)
	if "wings" in r.look.get("extras", []):
		var wc := Color(str(r.look.get("wing_color", skin.darkened(0.12).to_html())))
		r._build_wings(body, Vector3(0, g * 0.8, L * (0.15 if front == "legs" else 0.25)), r._d("wing", L * 0.9), wc, g)
	r._top = leg + g * 0.35 + nl * sin(deg_to_rad(tilt)) + r._d("head_r", 4) * 1.6
	if "wings" in r.look.get("extras", []):
		r._top = maxf(r._top, leg + g + r._d("wing", L * 0.9) * 0.45)


static func _foot(r: Node3D, p: Node3D, at: Vector3, sx: float, lr: float, m: Material, hm: Material, horn: Material) -> void:
	match str(_an(r).get("feet", "paw")):
		"hoof":
			var cm := CylinderMesh.new()
			cm.top_radius = lr * 0.72
			cm.bottom_radius = lr * 1.0
			cm.height = lr * 1.0
			cm.radial_segments = 10
			r._mesh(p, cm, r._mat(Color("#2a2220"), 0, K.LEATHER), at + Vector3(0, -lr * 0.2, lr * 0.2))
			_b(r, p, hm, at + Vector3(0, lr * 0.55, 0), Vector3(lr * 0.95, lr * 0.6, lr * 0.95))
		var kind:
			_b(r, p, m, at + Vector3(0, -lr * 0.12, lr * 0.55), Vector3(lr * 1.05, lr * 0.58, lr * 1.25))
			for i in 3:
				var x := (i - 1) * lr * 0.62
				_b(r, p, m, at + Vector3(x, -lr * 0.25, lr * 1.5 - absf(x) * 0.3), Vector3(lr * 0.4, lr * 0.42, lr * 0.55))
				if kind == "claw":
					_sp(r, p, horn, at + Vector3(x, -lr * 0.25, lr * 1.8 - absf(x) * 0.3), Vector3(x * 0.1, -0.35, 1), lr * 0.26, lr * 0.95)


static func _tail(r: Node3D, body: Node3D, at: Vector3, m: Material, hm: Material, horn: Material) -> void:
	var tl: float = r._d("tail", 12)
	if tl < 0.1:
		return
	var tr: float = r._d("tail_r", 1.2)
	var kind := str(_an(r).get("tail", "whip"))
	var big := kind in ["spike", "spade"]
	var r0 := tr * (2.3 if big else 1.15)
	var t1: Node3D = r._jr("tail", body, at, Vector3(r._d("tail_tilt", -115), 0, 0))
	var a := tl * 0.55
	_seg(r, t1, m, Vector3.ZERO, Vector3(0, a, 0), r0, r0 * 0.66)
	var t2: Node3D = r._jr("tail2", t1, Vector3(0, a, 0), Vector3(15, 0, 0))
	var b := tl * 0.45
	_seg(r, t2, m, Vector3.ZERO, Vector3(0, b, 0), r0 * 0.66, r0 * 0.3)
	match kind:
		"brush":  # 덥수룩한 꼬리: 가운데가 통통하고 끝이 뾰족
			_b(r, t1, hm, Vector3(0, a * 0.7, 0), Vector3(tr * 1.5, a * 0.55, tr * 1.5))
			_b(r, t2, m, Vector3(0, b * 0.3, 0), Vector3(tr * 1.75, b * 0.7, tr * 1.75))
			_sp(r, t2, hm, Vector3(0, b * 0.6, 0), Vector3(0, 1, 0), tr * 1.4, b * 0.8)
		"tuft":
			_b(r, t2, hm, Vector3(0, b, 0), Vector3(tr * 1.4, tr * 2.1, tr * 1.4))
			_sp(r, t2, hm, Vector3(0, b + tr, 0), Vector3(0, 1, 0), tr * 1.1, tr * 2.4)
		"mane":  # 말꼬리
			for i in 5:
				_sp(r, t1, hm, Vector3((i - 2) * tr * 0.45, a * 0.15, 0), Vector3((i - 2) * 0.08, 1, 0.1), tr * 1.0, tl * (1.05 - absf(i - 2.0) * 0.1))
		"spike", "spade":
			for i in 3:
				_sp(r, t1, horn, Vector3(0, a * (0.15 + i * 0.3), -r0 * 0.7), Vector3(0, 0.6, -1), tr * 0.6, tr * (2.4 - i * 0.4))
			_sp(r, t2, horn, Vector3(0, b, 0), Vector3(0, 1, 0), tr * (1.7 if kind == "spade" else 0.8), tr * 3.4)
			if kind == "spade":
				_b(r, t2, horn, Vector3(0, b, 0), Vector3(tr * 1.7, tr * 0.9, tr * 0.6))


## 곁머리(키메라 2026-12-26): 모습 데이터 anatomy.side_heads [{"skull", "skin", "skin2", "horn_color"?, "eye_color"?, "side": -1|1, "size"?}] — 같은 목 밑동에서 양옆으로 갈라진 목과 머리
static func _side_heads(r: Node3D, neck: Node3D, nl: float, nr: float, tilt: float, cs: Array, sk: int) -> void:
	var keep: Dictionary = r.look
	for d: Dictionary in _an(r).get("side_heads", []):
		var sx := float(d["side"])
		var c2 := [Color(str(d["skin"])), Color(str(d.get("skin2", d["skin"]))), cs[2]]
		var out := Vector3(sx * nl * 0.95, nl * 0.8, -nr * 0.4)
		_seg(r, neck, r._mat(c2[0], 0, sk), Vector3(sx * nr * 0.5, 0, 0), out, nr * 1.05, nr * 0.75)
		var hd: Node3D = r._jr("head_l" if sx < 0.0 else "head_r", neck, out, Vector3(-tilt - 4.0, sx * 24.0, 0))
		hd.scale = Vector3.ONE * float(d.get("size", 0.85))
		var look := keep.duplicate()
		look["anatomy"] = (keep["anatomy"] as Dictionary).duplicate()
		look["anatomy"]["skull"] = d["skull"]
		for k: String in ["horn_color", "eye_color"]:
			if d.has(k):
				look[k] = d[k]
		r.look = look
		_head(r, hd, c2, sk)
	r.look = keep
	if "antlers" in r.look.get("extras", []):
		More.antlers(r, r.j["head"], r._d("head_r", 4) * 1.12)


## 종류별 머리. head 관절 = 머리 가운데. MH 도우미는 바닥 기준(가운데가 hr)이라 받침 노드를 hr만큼 내린다.
static func _head(r: Node3D, joint: Node3D, cs: Array, sk: int) -> void:
	var hr: float = r._d("head_r", 4) * 1.12
	var sn: float = r._d("snout", 4) / hr  # 주둥이 길이(머리 반지름 배수)
	var h := Node3D.new()
	h.position = Vector3(0, -hr, 0)
	joint.add_child(h)
	var skin: Color = cs[0]
	var m: Material = r._mat(skin, 0, sk)
	var dk: Material = r._mat(skin.darkened(0.24), 0, sk)
	var lt: Material = r._mat((cs[1] as Color).lerp(skin, 0.35), 0, sk)
	var hm: Material = r._mat(cs[2], 0, K.HAIR)
	var inn: Material = r._mat(skin.darkened(0.3).lerp(Color("#8a4a3e"), 0.35), 0, K.SKIN)
	var nose: Material = r._mat(Color("#1c1416"), 0, K.LEATHER)
	var bone: Material = r._mat(BONE, 0, K.SKIN)
	var horn: Material = r._mat(Color(str(r.look.get("horn_color", "#d8cbb0"))), 0, K.WOOD)
	var gum: Material = r._mat(Color("#6a2426"), 0, K.SKIN)
	var ex: Array = r.look.get("extras", [])
	var fh := MH._face(r)
	var co := MH._cols(r, skin)
	var eye: Array = ["LL", "EP"]
	if not r.look.has("eye_color"):  # 눈 색을 안 정한 짐승(곰·들소·멧돼지…): 어두운 갈색 눈
		co["E"] = Color("#8a5a2a")
	match str(_an(r).get("skull", "canine")):
		"frog", "beak", "husk", "mammoth", "rhino":
			More.head(r, h, hr, sn, m, dk, lt, hm, horn, skin)
		"canine":
			MH._e(r, h, hr, m, 0, 0.1, -0.1, 0.95, 0.86, 0.95)
			MH._e(r, h, hr, m, 0, -0.1, 0.62 + sn * 0.3, 0.44, 0.38, 0.4 + sn * 0.5)
			MH._e(r, h, hr, lt, 0, -0.36, 0.58 + sn * 0.24, 0.42, 0.24, 0.36 + sn * 0.44)
			MH._e(r, h, hr, nose, 0, 0.06, 0.98 + sn * 0.72, 0.24, 0.19, 0.2)
			MH._e(r, h, hr, dk, 0, 0.36, 0.6, 0.64, 0.17, 0.36)
			for sx: float in [-1.0, 1.0]:
				MH._s(r, h, hr, m, Vector3(sx * 0.5, 0.62, -0.15), Vector3(sx * 0.3, 1, -0.1), 0.36, 1.05)
				MH._s(r, h, hr, inn, Vector3(sx * 0.5, 0.64, 0.0), Vector3(sx * 0.3, 1, -0.05), 0.2, 0.75)
				MH._s(r, h, hr, lt, Vector3(sx * 0.66, -0.12, 0.2), Vector3(sx * 0.9, -0.7, -0.3), 0.4, 0.85)  # 볼 털
				MH._s(r, h, hr, bone, Vector3(sx * 0.27, -0.24, 0.86 + sn * 0.6), Vector3(sx * 0.1, -1, 0.1), 0.1, 0.62 if "fangs" in ex else 0.34)
			MH._eyes(r, fh, hr, eye, 0.48, 0.22, 0.66, co)
		"feline", "lion":
			MH._e(r, h, hr, m, 0, 0.08, -0.05, 0.98, 0.88, 0.92)
			MH._e(r, h, hr, lt, 0, -0.26, 0.7 + sn * 0.2, 0.52, 0.34, 0.34 + sn * 0.2)
			MH._e(r, h, hr, m, 0, 0.04, 0.72 + sn * 0.2, 0.26, 0.24, 0.36 + sn * 0.2)
			MH._e(r, h, hr, r._mat(Color("#7a3a36"), 0, K.SKIN), 0, 0.02, 1.04 + sn * 0.42, 0.17, 0.12, 0.13)
			for sx: float in [-1.0, 1.0]:
				MH._e(r, h, hr, m, sx * 0.6, 0.78, -0.1, 0.32, 0.4, 0.16, Vector3(0, 0, -sx * 20.0))
				MH._e(r, h, hr, inn, sx * 0.6, 0.76, 0.03, 0.18, 0.25, 0.1, Vector3(0, 0, -sx * 20.0))
				MH._e(r, h, hr, lt, sx * 0.28, -0.24, 0.94 + sn * 0.3, 0.3, 0.24, 0.24)  # 콧수염 볼
				if "fangs" in ex:
					MH._s(r, h, hr, bone, Vector3(sx * 0.3, -0.34, 0.84 + sn * 0.24), Vector3(sx * 0.05, -1, -0.12), 0.14, 1.05)
			if str(_an(r).get("skull", "")) == "lion":
				for row in 2:
					for i in 11:
						var a := TAU * i / 11.0 + row * 0.28
						MH._s(r, h, hr, hm if (i + row) % 2 == 0 else r._mat((cs[2] as Color).lightened(0.12), 0, K.HAIR), Vector3(sin(a) * 0.72, cos(a) * 0.66, 0.12 - row * 0.4), Vector3(sin(a), cos(a), -0.35 - row * 0.4), 0.4, 1.05 + row * 0.25)
				for sx: float in ([-1.0, 1.0] if _an(r).has("side_heads") else []):  # 염소·용이 섞인 키메라의 뿔
					MH._horn(r, h, hr, horn, Vector3(sx * 0.42, 0.75, -0.1), Vector3(sx * 0.5, 0.9, -0.5), Vector3(0, -0.2, -0.3), 0.2, 0.45, 4)
			MH._eyes(r, fh, hr, eye, 0.46, 0.14, 0.70, co)
			MH._mouth(r, fh, hr, ["LL"], -0.26, 1.24 + sn * 0.4, co)
		"bear", "badger":
			var bd := str(_an(r).get("skull", "")) == "badger"
			MH._e(r, h, hr, m, 0, 0.08, -0.08, 1.05, 0.95, 0.96)
			MH._e(r, h, hr, lt, 0, -0.2, 0.66 + sn * 0.3, 0.5, 0.4, 0.38 + sn * 0.42)
			MH._e(r, h, hr, nose, 0, 0.0, 1.0 + sn * 0.7, 0.28, 0.2, 0.2)
			MH._e(r, h, hr, dk, 0, -0.5, 0.58 + sn * 0.25, 0.38, 0.17, 0.3 + sn * 0.35)
			for sx: float in [-1.0, 1.0]:
				MH._e(r, h, hr, m, sx * 0.74, 0.74, -0.15, 0.33, 0.33, 0.18)
				MH._e(r, h, hr, inn, sx * 0.74, 0.72, 0.0, 0.18, 0.2, 0.1)
				MH._e(r, h, hr, m, sx * 0.62, -0.14, 0.2, 0.5, 0.52, 0.6)  # 두툼한 볼
				MH._s(r, h, hr, bone, Vector3(sx * 0.26, -0.36, 0.9 + sn * 0.55), Vector3(sx * 0.1, -1, 0.1), 0.09, 0.3)
				if bd:  # 오소리 얼굴 줄무늬: 흰 바탕에 눈을 지나는 검은 줄
					MH._e(r, h, hr, r._mat(Color("#1e1c1c"), 0, K.HAIR), sx * 0.42, 0.18, 0.56, 0.2, 0.6, 0.5, Vector3(-30, 0, 0))
			if bd:
				MH._e(r, h, hr, r._mat(cs[1], 0, K.HAIR), 0, 0.34, 0.42, 0.24, 0.62, 0.62, Vector3(-30, 0, 0))
			else:
				MH._e(r, h, hr, dk, 0, 0.36, 0.62, 0.62, 0.14, 0.3)
			MH._eyes(r, fh, hr, eye, 0.48, 0.18, 0.74, co)
		"boar":
			MH._e(r, h, hr, m, 0, 0.06, -0.1, 0.92, 0.95, 1.0)
			MH._e(r, h, hr, m, 0, -0.18, 0.6 + sn * 0.35, 0.5, 0.46, 0.42 + sn * 0.5)
			MH._e(r, h, hr, inn, 0, -0.14, 1.0 + sn * 0.82, 0.42, 0.38, 0.12)  # 코판
			for sx: float in [-1.0, 1.0]:
				MH._e(r, h, hr, nose, sx * 0.16, -0.12, 1.1 + sn * 0.82, 0.08, 0.12, 0.06)
				MH._s(r, h, hr, dk, Vector3(sx * 0.6, 0.6, -0.1), Vector3(sx * 0.75, 0.8, 0.25), 0.34, 0.9)
				MH._horn(r, h, hr, bone, Vector3(sx * 0.4, -0.38, 0.7 + sn * 0.5), Vector3(sx * 0.9, 0.1, 0.35), Vector3(-sx * 0.35, 0.55, 0), 0.15, 0.34, 3)
			for i in 4:
				MH._s(r, h, hr, hm, Vector3(0, 0.86, 0.35 - i * 0.35), Vector3(0, 1, -0.6), 0.26, 0.75)
			MH._eyes(r, fh, hr, eye, 0.52, 0.16, 0.66, co)
		"bovine":
			MH._e(r, h, hr, m, 0, 0.1, -0.05, 0.92, 0.95, 0.9)
			MH._e(r, h, hr, m, 0, -0.3, 0.55 + sn * 0.3, 0.6, 0.56, 0.45 + sn * 0.4)
			MH._e(r, h, hr, lt, 0, -0.42, 0.95 + sn * 0.55, 0.54, 0.42, 0.26)
			for sx: float in [-1.0, 1.0]:
				MH._e(r, h, hr, nose, sx * 0.24, -0.32, 1.16 + sn * 0.58, 0.13, 0.12, 0.08)
				MH._ear(r, h, hr, m, inn, Vector3(0.8, 0.28, -0.1), 0.72, 0.24, -14.0, sx)
				MH._horn(r, h, hr, horn, Vector3(sx * 0.62, 0.62, -0.05), Vector3(sx * 1, 0.12, 0.15), Vector3(-sx * 0.12, 0.36, 0.14), 0.25, 0.4, 5)
			for i in 5:  # 이마 털
				MH._s(r, h, hr, hm, Vector3((i - 2) * 0.24, 0.84, 0.3), Vector3((i - 2) * 0.2, -0.35, 1), 0.28, 0.75)
			MH._s(r, h, hr, hm, Vector3(0, -0.75, 0.55), Vector3(0, -1, 0.1), 0.34, 1.0)  # 턱수염
			MH._eyes(r, fh, hr, eye, 0.54, 0.08, 0.72, co)
		"equine":
			MH._e(r, h, hr, m, 0, 0.12, -0.05, 0.72, 0.84, 0.92)
			MH._e(r, h, hr, m, 0, -0.18, 0.62 + sn * 0.3, 0.44, 0.48, 0.5 + sn * 0.5, Vector3(18, 0, 0))
			MH._e(r, h, hr, dk, 0, -0.52, 0.95 + sn * 0.7, 0.42, 0.38, 0.34)
			for sx: float in [-1.0, 1.0]:
				MH._s(r, h, hr, m, Vector3(sx * 0.36, 0.72, -0.2), Vector3(sx * 0.25, 1, 0.1), 0.22, 0.85)
				MH._e(r, h, hr, nose, sx * 0.22, -0.46, 1.24 + sn * 0.7, 0.09, 0.12, 0.08)
			for i in 6:  # 이마에서 목으로 흐르는 갈기
				MH._s(r, h, hr, hm, Vector3(0, 0.85 - i * 0.32, 0.1 - i * 0.24), Vector3(0.75 if i % 2 == 0 else -0.6, -0.25, -0.6 if i > 1 else 0.7), 0.34, 1.3)
			MH._eyes(r, fh, hr, eye, 0.54, 0.16, 0.54, co)
		"dragon", "saurian":
			var dr := str(_an(r).get("skull", "")) == "dragon"
			MH._e(r, h, hr, m, 0, 0.12, -0.12, 0.86, 0.76, 1.0)
			MH._e(r, h, hr, m, 0, 0.0, 0.6 + sn * 0.4, 0.5, 0.33, 0.45 + sn * 0.55)  # 위턱
			MH._e(r, h, hr, gum, 0, -0.26, 0.55 + sn * 0.36, 0.4, 0.14, 0.4 + sn * 0.45)  # 벌어진 입안
			MH._e(r, h, hr, lt, 0, -0.46, 0.45 + sn * 0.32, 0.42, 0.17, 0.45 + sn * 0.45, Vector3(7, 0, 0))  # 아래턱
			MH._e(r, h, hr, m, 0, 0.2, 0.9 + sn * 0.75, 0.32, 0.2, 0.28)  # 콧등
			for sx: float in [-1.0, 1.0]:
				MH._e(r, h, hr, nose, sx * 0.17, 0.26, 1.12 + sn * 0.78, 0.08, 0.08, 0.08)
				MH._e(r, h, hr, dk, sx * 0.44, 0.44, 0.5, 0.26, 0.16, 0.46, Vector3(-10, 0, 0))  # 눈두덩
				for i in 3:
					MH._s(r, h, hr, bone, Vector3(sx * (0.3 + i * 0.05), -0.12, 0.95 + sn * 0.75 - i * 0.42), Vector3(sx * 0.12, -1, 0.05), 0.09, 0.34)
					MH._s(r, h, hr, bone, Vector3(sx * (0.27 + i * 0.05), -0.42, 0.78 + sn * 0.6 - i * 0.4), Vector3(sx * 0.12, 1, 0.05), 0.08, 0.26)
				if dr:
					MH._horn(r, h, hr, horn, Vector3(sx * 0.46, 0.55, -0.4), Vector3(sx * 0.4, 0.45, -1), Vector3(0, 0.2, 0.02), 0.24, 0.56, 4)
					MH._s(r, h, hr, horn, Vector3(sx * 0.74, 0.0, -0.3), Vector3(sx * 0.9, -0.05, -0.8), 0.18, 0.8)
					MH._s(r, h, hr, horn, Vector3(sx * 0.6, -0.4, -0.05), Vector3(sx * 0.7, -0.4, -0.8), 0.14, 0.55)
			if not dr:
				for i in 5:  # 부챗살 볏
					MH._s(r, h, hr, hm if i % 2 == 0 else horn, Vector3(0, 0.75 - i * 0.06, 0.35 - i * 0.26), Vector3(0, 1, -0.3 - i * 0.22), 0.22, 0.75 + 0.22 * i)
			else:
				MH._s(r, h, hr, horn, Vector3(0, 0.3, 0.95 + sn * 0.6), Vector3(0, 1, 0.2), 0.12, 0.42)
			MH._eyes(r, fh, hr, eye, 0.56, 0.22, 0.56, co)


static func spider(r: Node3D) -> void:
	if More.skull(r) in More.ARTHROPODS:
		More.arthropod(r)
		return
	var cs: Array = r._cols()
	var m: Material = r._mat(cs[0], 0, K.HAIR)
	var lt: Material = r._mat((cs[0] as Color).lightened(0.12), 0, K.HAIR)
	var ab_m: Material = r._mat(cs[2], 0, K.HAIR)
	var mark: Material = r._mat(cs[1], 0, K.SKIN)
	var g: float = r._d("girth", 5)
	var leg: float = r._d("leg", 8)
	var lr: float = r._d("leg_r", 0.9)
	var ab: float = r._d("abdomen", 7)
	var body: Node3D = r._jr("body", r.root, Vector3(0, leg * 0.7, 0))
	_b(r, body, m, Vector3(0, 0, g * 0.35), Vector3(g * 0.95, g * 0.62, g * 1.05))
	_b(r, body, lt, Vector3(0, g * 0.35, g * 0.45), Vector3(g * 0.55, g * 0.38, g * 0.7))
	var ac := Vector3(0, ab * 0.42, -g * 0.55 - ab * 0.75)
	_b(r, body, ab_m, ac, Vector3(ab * 0.92, ab * 0.8, ab * 1.12), Vector3(14, 0, 0))
	for i in 4:  # 등 무늬: 뒤로 갈수록 작아지는 갈매기 줄
		var z := lerpf(ab * 0.62, -ab * 0.72, i / 3.0)
		for sx: float in [-1.0, 1.0]:
			_b(r, body, mark, ac + Vector3(sx * ab * 0.2 * (1.0 - i * 0.16), ab * (0.72 - absf(i - 1.2) * 0.12), z), Vector3(ab * 0.24 * (1.0 - i * 0.14), ab * 0.16, ab * 0.11), Vector3(0, sx * 34.0, -sx * 18.0))
	for i in 12:  # 배 털
		var a := TAU * i / 12.0
		_sp(r, body, ab_m if i % 2 == 0 else m, ac + Vector3(sin(a) * ab * 0.8, cos(a) * ab * 0.66, -ab * 0.35), Vector3(sin(a), cos(a), -0.9), 0.7, ab * 0.4)
	_sp(r, body, m, ac + Vector3(0, -ab * 0.1, -ab * 1.0), Vector3(0, -0.2, -1), ab * 0.16, ab * 0.35)
	var hr: float = r._d("head_r", 3.2)
	var head: Node3D = r._jr("head", body, Vector3(0, g * 0.12, g * 1.25))
	_b(r, head, m, Vector3.ZERO, Vector3(hr * 0.95, hr * 0.85, hr * 0.85))
	var eye: Material = r._mat(Color(str(r.look.get("eye_color", "#e04a2a"))), 4)
	var spark: Material = r._mat(Color("#ffe8c0"), 4)
	for q: Array in [[0.26, 0.42, 0.82, 0.24], [0.66, 0.5, 0.56, 0.17], [0.2, 0.78, 0.5, 0.15], [0.56, 0.12, 0.76, 0.13]]:  # 크고 작은 눈 여덟
		for sx: float in [-1.0, 1.0]:
			_b(r, head, eye, Vector3(sx * hr * float(q[0]), hr * float(q[1]), hr * float(q[2])), Vector3.ONE * maxf(0.55, hr * float(q[3])))
	for sx: float in [-1.0, 1.0]:
		_b(r, head, spark, Vector3(sx * hr * 0.24, hr * 0.56, hr * 1.02), Vector3.ONE * 0.3)
		_b(r, head, lt, Vector3(sx * hr * 0.34, -hr * 0.4, hr * 0.85), Vector3(hr * 0.32, hr * 0.5, hr * 0.36))  # 독니 밑동
		_sp(r, head, r._mat(Color("#1a1014"), 0, K.LEATHER), Vector3(sx * hr * 0.36, -hr * 0.75, hr * 0.95), Vector3(-sx * 0.25, -1, 0.1), hr * 0.18, hr * 0.8)
		_seg(r, head, lt, Vector3(sx * hr * 0.75, -hr * 0.2, hr * 0.5), Vector3(sx * hr * 1.0, -hr * 0.7, hr * 1.7), 0.8, 0.6)  # 더듬이다리
	for side: float in [-1.0, 1.0]:
		for i in 4:
			var nm := "%s%d" % ["r" if side < 0 else "l", i]
			var base: Node3D = r._jr("yaw_" + nm, body, Vector3(side * g * 0.62, 0, g * (0.85 - i * 0.32)), Vector3(0, -side * lerpf(52.0, -56.0, i / 3.0), 0))
			var up: Node3D = r._jr("up_" + nm, base, Vector3.ZERO, Vector3(0, 0, -side * 55.0))
			_seg(r, up, m, Vector3.ZERO, Vector3(0, leg * 0.95, 0), lr * 1.15, lr * 0.85)
			_b(r, up, lt, Vector3(0, leg * 0.95, 0), Vector3.ONE * lr * 0.95)
			var kn: Node3D = r._jr("kn_" + nm, up, Vector3(0, leg * 0.95, 0), Vector3(0, 0, -side * 108.0))
			_seg(r, kn, m, Vector3.ZERO, Vector3(0, leg * 0.7, 0), lr * 0.85, lr * 0.6)
			_seg(r, kn, lt, Vector3(0, leg * 0.3, 0), Vector3(0, leg * 0.42, 0), lr * 0.86, lr * 0.82)  # 밝은 마디 띠
			_sp(r, kn, ab_m, Vector3(0, leg * 0.68, 0), Vector3(side * 0.18, 1, 0), lr * 0.6, leg * 0.62)
	r._top = leg * 0.7 + ab * 1.3


static func bird(r: Node3D) -> void:
	if More.skull(r) in More.FLYERS:
		More.flyer(r)
		return
	var cs: Array = r._cols()
	var m: Material = r._mat(cs[0], 0, K.HAIR)
	var belly: Material = r._mat(cs[1], 0, K.HAIR)
	var w1: Material = r._mat(cs[2], 0, K.HAIR)
	var w2: Material = r._mat((cs[2] as Color).darkened(0.25), 0, K.HAIR)
	var beak: Material = r._mat(Color(str(r.look.get("horn_color", "#c8a040"))), 0, K.WOOD)
	var ex: Array = r.look.get("extras", [])
	var L: float = r._d("len", 8)
	var g: float = r._d("girth", 4)
	var leg: float = r._d("leg", 4)
	var body: Node3D = r._jr("body", r.root, Vector3(0, leg + g * 0.8, 0), Vector3(-25, 0, 0))
	_b(r, body, m, Vector3.ZERO, Vector3(g, g * 0.95, L * 0.68))
	_b(r, body, belly, Vector3(0, -g * 0.2, g * 0.55), Vector3(g * 0.78, g * 0.8, g * 0.75))
	var hr: float = r._d("head_r", 3.2)
	var head: Node3D = r._jr("head", body, Vector3(0, g * 0.7, L * 0.4), Vector3(20, 0, 0))
	var hc := Vector3(0, hr * 0.5, 0)
	_b(r, head, m, hc, Vector3(hr, hr * 0.95, hr))
	var owl := "big_eyes" in ex
	var ec := Color(str(r.look.get("eye_color", "#d8d0b0")))
	if owl:
		for sx: float in [-1.0, 1.0]:
			_b(r, head, belly, hc + Vector3(sx * hr * 0.4, 0, hr * 0.62), Vector3(hr * 0.48, hr * 0.55, hr * 0.4))
			_b(r, head, r._mat(ec, 4), hc + Vector3(sx * hr * 0.4, hr * 0.08, hr * 0.98), Vector3(hr * 0.3, hr * 0.3, hr * 0.12))
			_b(r, head, r._mat(Color("#141010"), 4), hc + Vector3(sx * hr * 0.4, hr * 0.08, hr * 1.1), Vector3(hr * 0.15, hr * 0.17, hr * 0.08))
			_sp(r, head, w1, hc + Vector3(sx * hr * 0.5, hr * 0.6, 0), Vector3(sx * 0.5, 1, -0.1), hr * 0.3, hr * 0.95)
		_sp(r, head, beak, hc + Vector3(0, -hr * 0.05, hr * 0.9), Vector3(0, -0.8, 0.7), hr * 0.2, hr * 0.7)
	else:  # 까마귀: 길고 굵은 부리·목 깃
		_sp(r, head, beak, hc + Vector3(0, -hr * 0.05, hr * 0.7), Vector3(0, -0.12, 1), hr * 0.42, hr * 1.9)
		for sx: float in [-1.0, 1.0]:
			_b(r, head, r._mat(ec, 4), hc + Vector3(sx * hr * 0.62, hr * 0.25, hr * 0.68), Vector3.ONE * maxf(0.55, hr * 0.2))
		for i in 5:
			_sp(r, head, w1, hc + Vector3((i - 2) * hr * 0.35, -hr * 0.55, hr * 0.5), Vector3((i - 2) * 0.2, -1, 0.35), hr * 0.3, hr * 0.95)
	var wl: float = r._d("wing", 9)
	for sx: float in [-1.0, 1.0]:  # 접은 날개: 덮깃 + 층층이 겹친 긴 깃
		var w: Node3D = r._jr("wing_" + ("r" if sx < 0 else "l"), body, Vector3(sx * g * 0.85, g * 0.35, L * 0.12), Vector3(0, 0, sx * -6.0))
		_b(r, w, w1, Vector3(sx * g * 0.12, -g * 0.15, 0), Vector3(g * 0.3, g * 0.62, g * 0.75))
		for i in 5:
			_sp(r, w, w1 if i % 2 == 0 else w2, Vector3(sx * g * 0.18, g * (0.2 - i * 0.24), g * 0.2), Vector3(-sx * 0.1, -0.3 - i * 0.05, -1), g * 0.3, wl * (1.05 - i * 0.12))
	var tail: Node3D = r._jr("tail", body, Vector3(0, 0, -L * 0.45), Vector3(-100, 0, 0))
	for i in 5:
		r.Gear._bar3(r, tail, Vector3((i - 2) * g * 0.16, 0, 0), Vector3((i - 2) * 0.13, 1, 0), r._d("tail", 5) * (1.1 - absf(i - 2.0) * 0.08), g * 0.32, 0.6, w1 if i % 2 == 0 else w2)
	for sx: float in [-1.0, 1.0]:
		var lg: Node3D = r._jr("leg_" + ("r" if sx < 0 else "l"), body, Vector3(sx * g * 0.35, -g * 0.7, 0), Vector3(25, 0, 0))
		_b(r, lg, belly, Vector3(0, -leg * 0.15, 0), Vector3(g * 0.26, leg * 0.35, g * 0.26))
		r._limb(lg, r._d("leg_r", 0.6), leg, beak)
		for i in 3:
			_sp(r, lg, beak, Vector3(0, -leg, 0), Vector3((i - 1) * 0.6, -0.1, 1), 0.5, 2.2)
	r._top = leg + g * 1.8 + hr * 1.8


## 정령: 불(아래에서 위로 타오르는 혀) · 물(휘감긴 물결과 물마루). 마디 seg_0~4는 동작이 돌린다.
static func vortex(r: Node3D) -> void:
	var cs: Array = r._cols()
	var fire := str(_an(r).get("skull", "flame")) == "flame"
	var base: Color = cs[0]
	var hot: Color = cs[1]
	var pal: Array = [base.darkened(0.3), base, base.lerp(hot, 0.5), hot, hot.lightened(0.4)]
	var mats: Array = []
	for c: Color in pal:
		mats.append(r._mat(c, 4 if fire else 0, K.SKIN))
	var L: float = r._d("len", 26)
	var g: float = r._d("girth", 7)
	var body: Node3D = r._jr("body", r.root, Vector3.ZERO)
	var st := L / 5.0
	var prev := body
	var wid := [0.62, 0.5, 0.66, 0.95, 0.82]
	for i in 5:
		var seg: Node3D = r._jr("seg_%d" % i, prev, Vector3(0, st if i > 0 else 1.0, 0))
		var w: float = g * float(wid[i])
		_b(r, seg, mats[1 if fire else (i % 2)], Vector3(0, st * 0.5, 0), Vector3(w, st * 0.78, w * 0.85))
		if fire:
			_b(r, seg, mats[2], Vector3(0, st * 0.45, w * 0.35), Vector3(w * 0.68, st * 0.66, w * 0.68))
			if i > 1:
				_b(r, seg, mats[3], Vector3(0, st * 0.4, w * 0.6), Vector3(w * 0.4, st * 0.5, w * 0.5))
			for q in 6:
				var a := TAU * (q + i * 0.5) / 6.0
				_sp(r, seg, mats[[1, 2, 0][q % 3]], Vector3(sin(a) * w * 0.72, st * 0.25, cos(a) * w * 0.62), Vector3(sin(a) * 0.75, 1, cos(a) * 0.75), w * 0.36, st * (1.35 + 0.4 * (q % 2)))
		else:
			for q in 7:  # 비스듬히 감아 도는 물마루 띠
				var a := TAU * q / 7.0
				_b(r, seg, mats[2 if q % 2 == 0 else 3], Vector3(sin(a) * w * 0.86, st * (0.2 + 0.09 * q), cos(a) * w * 0.74), Vector3(w * 0.42, st * 0.17, w * 0.2), Vector3(0, rad_to_deg(a), 14))
			if i == 0:
				for q in 8:
					var a := TAU * q / 8.0
					_b(r, seg, mats[4 if q % 2 == 0 else 2], Vector3(sin(a) * g * 0.66, 0, cos(a) * g * 0.56), Vector3(g * 0.34, st * 0.24, g * 0.3))
		prev = seg
	var hr: float = r._d("head_r", 4.5)
	var head: Node3D = r._jr("head", prev, Vector3(0, st, 0))
	var c := Vector3(0, hr * 0.6, hr * 0.2)
	_b(r, head, mats[2], c, Vector3(hr * 0.9, hr, hr * 0.9))
	_b(r, head, mats[3], c + Vector3(0, -hr * 0.15, hr * 0.3), Vector3(hr * 0.68, hr * 0.74, hr * 0.68))
	for i in 7:
		var u := (i - 3) / 3.0
		if fire:  # 불꽃 머리
			_sp(r, head, mats[[1, 2, 3][i % 3]], c + Vector3(u * hr * 0.7, hr * (0.6 - absf(u) * 0.35), -hr * 0.1), Vector3(u * 0.55, 1, -0.2), hr * 0.42, hr * (2.1 - absf(u) * 0.9))
		else:  # 뒤로 넘어가는 물마루
			_b(r, head, mats[2 if i % 2 == 0 else 4], c + Vector3(u * hr * 0.6, hr * (0.95 - absf(u) * 0.5), -hr * 0.2), Vector3(hr * 0.3, hr * 0.42, hr * 0.62), Vector3(30, 0, -u * 30.0))
	var hole: Material = r._mat(base.darkened(0.72), 4)
	var eye: Material = r._mat(Color(str(r.look.get("eye_color", "#fff0b0"))), 4)
	for sx: float in [-1.0, 1.0]:
		_b(r, head, hole, c + Vector3(sx * hr * 0.36, hr * 0.12, hr * 0.8), Vector3(hr * 0.3, hr * 0.26, hr * 0.22), Vector3(0, 0, sx * 18.0))
		_b(r, head, eye, c + Vector3(sx * hr * 0.34, hr * 0.1, hr * 0.98), Vector3(hr * 0.17, hr * 0.13, hr * 0.1))
	_b(r, head, hole, c + Vector3(0, -hr * 0.42, hr * 0.86), Vector3(hr * 0.38, hr * 0.17, hr * 0.2))
	var al: float = r._d("arm", 11)
	var ar: float = r._d("arm_r", 2)
	for sx: float in [-1.0, 1.0]:
		var arm: Node3D = r._jr("arm_" + ("r" if sx < 0 else "l"), prev, Vector3(sx * g * 0.75, st * 0.6, 0), Vector3(20, 0, sx * -145.0))
		_b(r, arm, mats[1], Vector3.ZERO, Vector3.ONE * ar * 1.5)
		_seg(r, arm, mats[1], Vector3.ZERO, Vector3(0, al * 0.7, 0), ar * 1.15, ar * 1.0)
		_seg(r, arm, mats[2], Vector3(0, al * 0.7, 0), Vector3(0, al, ar * 0.4), ar * 1.2, ar * 1.45)
		for i in 4:
			_sp(r, arm, mats[3 if i % 2 == 0 else 2], Vector3((i - 1.5) * ar * 0.6, al, ar * 0.4), Vector3((i - 1.5) * 0.35, 1, 0.3), ar * 0.5, ar * 2.2)
		if fire:
			for i in 3:
				_sp(r, arm, mats[2 if i % 2 == 0 else 0], Vector3(0, al * (0.2 + i * 0.25), 0), Vector3(-sx * 0.9, -0.7, -0.4), ar * 0.7, ar * 2.4)
	r._top = L + hr * 1.8


static func worm(r: Node3D) -> void:
	if More.skull(r) in More.CRAWLERS:
		More.crawler(r)
		return
	var cs: Array = r._cols()
	var sk: int = r._skin_kind()
	var m: Material = r._mat(cs[0], 0, sk)
	var dk: Material = r._mat((cs[0] as Color).darkened(0.2), 0, sk)
	var belly: Material = r._mat(cs[1], 0, sk)
	var hc := Color(str(r.look.get("horn_color", cs[2].to_html())))
	var horn: Material = r._mat(hc, 0, K.WOOD)
	var glow: Material = r._mat(hc.lightened(0.15), 4)
	var g: float = r._d("girth", 5)
	var n := int(r._d("seg", 8))
	var step: float = r._d("len", 40) / float(n)
	var lift: float = r._d("lift", 8)
	var body: Node3D = r._jr("body", r.root, Vector3(0, g, step * n * 0.35))
	var prev := body
	for i in n:
		var seg: Node3D = r._jr("seg_%d" % i, prev, Vector3(0, 0, -step) if i > 0 else Vector3.ZERO)
		var w := g * lerpf(1.05, 0.42, pow(float(i) / n, 1.3))
		_b(r, seg, belly, Vector3(0, -w * 0.18, 0), Vector3(w * 0.86, w * 0.74, step * 0.72))
		_b(r, seg, glow, Vector3(0, w * 0.18, -step * 0.46), Vector3(w * 0.8, w * 0.68, step * 0.12))  # 마디 틈으로 비치는 열
		_b(r, seg, m, Vector3(0, w * 0.22, step * 0.06), Vector3(w * 1.02, w * 0.84, step * 0.56), Vector3(-10, 0, 0))  # 겹친 등판
		_b(r, seg, dk, Vector3(0, w * 0.36, -step * 0.2), Vector3(w * 0.98, w * 0.68, step * 0.26), Vector3(-10, 0, 0))
		for sx: float in [-1.0, 1.0]:
			_sp(r, seg, horn, Vector3(sx * w * 0.45, w * 0.92, -step * 0.05), Vector3(sx * 0.35, 1, -0.7), w * 0.2, w * 0.85)
			_seg(r, seg, dk, Vector3(sx * w * 0.8, -w * 0.25, 0), Vector3(sx * w * 1.35, -w * 0.12, step * 0.1), 0.9, 0.7)  # 꺾인 다리
			_sp(r, seg, horn, Vector3(sx * w * 1.35, -w * 0.1, step * 0.1), Vector3(sx * 0.35, -1, 0.1), 0.8, w * 0.85 + 0.6)
		prev = seg
	for sx: float in [-1.0, 1.0]:
		_sp(r, prev, horn, Vector3(sx * g * 0.2, 0, -step * 0.5), Vector3(sx * 0.4, 0.4, -1), g * 0.16, g * 1.1)
	var hr: float = r._d("head_r", 5.5)
	var head: Node3D = r._jr("head", body, Vector3(0, lift * 0.4, step * 0.6), Vector3(-25, 0, 0))
	_b(r, head, m, Vector3(0, hr * 0.12, hr * 0.35), Vector3(hr * 0.98, hr * 0.8, hr * 1.05))
	_b(r, head, dk, Vector3(0, hr * 0.5, hr * 0.1), Vector3(hr * 0.86, hr * 0.5, hr * 0.95))
	_b(r, head, r._mat(Color("#3a1414"), 4), Vector3(0, -hr * 0.2, hr * 1.12), Vector3(hr * 0.62, hr * 0.5, hr * 0.32))  # 둥근 입
	_b(r, head, glow, Vector3(0, -hr * 0.24, hr * 1.3), Vector3(hr * 0.3, hr * 0.22, hr * 0.16))
	for i in 9:  # 입 둘레 이빨
		var a := TAU * i / 9.0
		_sp(r, head, r._mat(BONE, 0, K.SKIN), Vector3(sin(a) * hr * 0.6, -hr * 0.2 + cos(a) * hr * 0.48, hr * 1.25), Vector3(-sin(a), -cos(a), 0.9), hr * 0.11, hr * 0.42)
	var eye: Material = r._mat(Color(str(r.look.get("eye_color", "#e0402a"))), 4)
	for sx: float in [-1.0, 1.0]:
		_b(r, head, r._mat(Color("#2a1a18"), 4), Vector3(sx * hr * 0.6, hr * 0.42, hr * 0.95), Vector3(hr * 0.24, hr * 0.24, hr * 0.18))
		_b(r, head, eye, Vector3(sx * hr * 0.61, hr * 0.44, hr * 1.06), Vector3(hr * 0.16, hr * 0.16, hr * 0.14))
		MH._horn(r, head, hr, horn, Vector3(sx * 0.72, -1.4, 0.95), Vector3(sx * 0.7, -0.15, 1), Vector3(-sx * 0.55, 0, 0.1), 0.24, 0.55, 4)  # 집게턱
		for i in 3:  # 머리 옆 막 볏
			_sp(r, head, horn if i % 2 == 0 else glow, Vector3(sx * hr * 0.82, hr * (0.45 - i * 0.3), -hr * 0.05), Vector3(sx * 1, 0.5 - i * 0.4, -0.9), hr * 0.24, hr * (1.3 - i * 0.2))
	r._top = g + lift * 0.4 + hr * 2.0

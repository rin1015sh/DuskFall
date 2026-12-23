extends RefCounted
## 몬스터 몸(2026-12-24 비주얼 개편): 사람 인형 위에 종족별 몸 부위·발·손·자세를 더한다. 머리는 monster_head.gd.
## 몬스터 데이터 art.doll.anatomy: {skull, horns, feet, hands, body: [...], stance: {crouch, splay, arms, neck}}. 없으면 옛 모습 그대로.
##   feet: bare 맨발(발가락) · claw 발톱 · hoof 발굽 · bone 뼈 · block 돌·쇠 덩이 · none(떠다님)
##   hands: claw 발톱 손 · fist 큰 주먹 · bone 뼈 손가락
##   body: muscle 가슴·어깨 근육 · belly 불룩한 배 · spines 등 가시 · mane 등 갈기 · fur 어깨·팔·정강이 털 · feathers 깃 · bones 갈비·등뼈(몸통을 비움)
##         plates 쇠판·대갈못 · blocks 돌 벽돌 몸 · rocks 바위 덩이 · wraith 다리 대신 해진 자락 · wounds 드러난 갈비·상처 · scales 배 비늘 · loin 허리 가죽
## 좌표: 오른쪽 = -x, 앞 = +z.

enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }  # doll_rig.K와 같은 순서
const Head := preload("res://scenes/battle/monster_head.gd")
const BONE := Color("#e4d8bc")


static func anatomy(r: Node3D) -> Dictionary:
	return r.look.get("anatomy", {})


static func has(r: Node3D, part: String) -> bool:
	return part in (anatomy(r).get("body", []) as Array)


## 뼈만 남은 몸·자락 몸은 사람 몸통을 그리지 않는다
static func hollow(r: Node3D) -> bool:
	return has(r, "bones")


static func legless(r: Node3D) -> bool:
	return has(r, "wraith")


## 맨발 짐승 발이면 장화를 신기지 않는다
static func own_feet(r: Node3D) -> bool:
	return anatomy(r).has("feet")


## 꼬리: 마디마다 가늘어지며 휘고, 끝은 종류대로(spade 창촉 · spike 가시 · 그 밖엔 뾰족). 관절 tail 아래에 만든다.
static func tail(r: Node3D, t: Node3D, m: Material) -> void:
	var kind := str(anatomy(r).get("tail", ""))
	var k := float(r.look.get("tail_k", 1.0))
	var horn: Material = r._mat(Color(str(r.look.get("horn_color", "#3a2e2a"))), 0, K.WOOD)
	var p := Vector3.ZERO
	var d := Vector3(0, -1, 0)
	var n := 7
	for i in n:
		var f := float(i) / float(n)
		var ln := 2.5 * k
		r.Gear._bar3(r, t, p, d, ln * 1.25, 3.0 * k * (1.0 - f * 0.72), 3.0 * k * (1.0 - f * 0.72), m)
		r._ball(t, 1.5 * k * (1.0 - f * 0.72), m, p)
		if kind == "spike" and i % 2 == 0:
			r.Gear._spike3(r, t, p + Vector3(0, 0, -0.6 * k), Vector3(0, -0.4, -1), 0.8 * k, 2.6 * k * (1.0 - f * 0.4), horn)
		p += d * ln
		d = (d + Vector3(sin(i * 1.3) * 0.16, 0.0, -0.16 if i < 3 else 0.42)).normalized()  # 밑은 처지고 끝은 들린다
	match kind:
		"spade":
			r._ball(t, 1.0, horn, p + d * 1.2 * k, Vector3(2.1 * k, 1.5 * k, 0.8 * k))
			r.Gear._spike3(r, t, p + d * 1.4 * k, d, 1.8 * k, 3.6 * k, horn)
		_:
			r.Gear._spike3(r, t, p, d, 0.9 * k, 3.2 * k, horn if kind == "spike" else m)


## 박쥐 날개 한 짝의 막: 손목에서 뻗은 손가락뼈 넷 사이에 오목하게 파인 막(양면). 관절 w 좌표에서 바깥 = +x*sx, 아래 = -y
static func wing(r: Node3D, w: Node3D, sx: float, span: float, col: Color) -> void:
	var bone: Material = r._mat(col.darkened(0.3), 0, K.LEATHER)
	var claw: Material = r._mat(Color(str(r.look.get("horn_color", "#3a2e2a"))).lerp(BONE, 0.35), 0, K.WOOD)
	var wrist := Vector3(sx * span * 0.42, span * 0.2, 0)
	var tips: Array = [Vector3(sx * span * 1.06, -span * 0.04, -0.6), Vector3(sx * span * 0.9, -span * 0.52, -1.0), Vector3(sx * span * 0.56, -span * 0.74, -1.2), Vector3(sx * span * 0.2, -span * 0.66, -1.0)]
	r.Gear._bar3(r, w, Vector3.ZERO, wrist, wrist.length(), 2.2, 2.2, bone)
	r._ball(w, 1.5, bone, wrist)
	r.Gear._spike3(r, w, wrist, Vector3(sx * 0.2, 1, 0.3), 0.9, 3.4, claw)
	var root_at := Vector3(0, -span * 0.42, -0.4)
	for i in tips.size():
		var t: Vector3 = tips[i]
		r.Gear._bar3(r, w, wrist, t - wrist, (t - wrist).length(), 1.3 - i * 0.12, 1.0, bone)
		r.Gear._spike3(r, w, t, t - wrist, 0.6, 1.8, claw)
	var edge: Array = [tips[0], tips[1], tips[2], tips[3], root_at]
	for i in edge.size() - 1:
		var a: Vector3 = edge[i]
		var b: Vector3 = edge[i + 1]
		var mid := (a + b) * 0.5
		var st := SurfaceTool.new()
		st.begin(Mesh.PRIMITIVE_TRIANGLES)
		var org := wrist
		var pts: Array = [a]
		for q in 5:  # 두 손가락 사이가 손목 쪽으로 파인다
			var u := (q + 1) / 6.0
			pts.append(a.lerp(b, u) + (org - mid) * 0.34 * sin(u * PI))
		pts.append(b)
		if i == edge.size() - 2:
			pts.append(Vector3.ZERO)
		for side: float in [1.0, -1.0]:
			for q in pts.size() - 1:
				var v0: Vector3 = pts[q]
				var v1: Vector3 = pts[q + 1]
				var nn := (v0 - org).cross(v1 - org).normalized()
				# 막은 손가락뼈에서 부풀어 빛을 달리 받는다
				var tilt := Vector3(sx * (0.45 - i * 0.22), 0.25, 0)
				for v: Vector3 in ([org, v0, v1] if side * nn.z < 0.0 else [org, v1, v0]):
					st.set_normal((Vector3(0, 0, side) + tilt).normalized())
					st.add_vertex(v)
		r._mesh(w, st.commit(), r._mat(col if i % 2 == 0 else col.darkened(0.12), 0, K.LEATHER), Vector3.ZERO)


## 깎인 바위 덩이(면 몇 장짜리 공)
static func rock(r: Node3D, p: Node3D, s: Vector3, m: Material, at: Vector3, rot: Vector3) -> void:
	var sm := SphereMesh.new()
	sm.radius = 1.0
	sm.height = 2.0
	sm.radial_segments = 6
	sm.rings = 2
	r._mesh(p, sm, m, at, rot, s)


static func feet(r: Node3D, foot: Node3D, sx: float, lr: float, m: Material, skin: Color) -> void:
	var g := Node3D.new()
	g.rotation_degrees.y = sx * 16.0
	foot.add_child(g)
	var claw: Material = r._mat(Color(str(r.look.get("horn_color", "#d0c4a4"))).lerp(BONE, 0.4), 0, K.WOOD)
	match str(anatomy(r).get("feet", "")):
		"bare", "claw":
			var cl := str(anatomy(r).get("feet", "")) == "claw"
			r._ball(g, lr * 0.85, m, Vector3(0, -lr * 0.3, 0), Vector3(1, 0.8, 1))
			r._ball(g, lr, m, Vector3(0, -lr * 0.55, lr * 0.9), Vector3(1.05, 0.5, 1.15))
			for i in 3:
				var x := (i - 1) * lr * 0.62
				r._ball(g, lr * 0.36, m, Vector3(x, -lr * 0.65, lr * 1.9 - absf(x) * 0.25), Vector3(1, 0.85, 1.3))
				if cl:
					r.Gear._spike3(r, g, Vector3(x, -lr * 0.62, lr * 2.1 - absf(x) * 0.25), Vector3(x * 0.12, -0.25, 1), lr * 0.26, lr * 0.95, claw)
		"hoof":
			var hoof: Material = r._mat(Color("#241c1a"), 0, K.LEATHER)
			var cm := CylinderMesh.new()
			cm.top_radius = lr * 0.72
			cm.bottom_radius = lr * 1.05
			cm.height = lr * 1.1
			cm.radial_segments = 10
			r._mesh(g, cm, hoof, Vector3(0, -lr * 0.35, lr * 0.35), Vector3.ZERO, Vector3(1, 1, 1.25))
			r._ball(g, lr * 0.95, r._mat(skin.darkened(0.3), 0, K.HAIR), Vector3(0, lr * 0.5, 0), Vector3(1, 0.8, 1))  # 발굽 위 털
			r._box(g, Vector3(0.5, lr * 0.9, lr * 0.5), r._mat(Color("#0e0a0a"), 4), Vector3(0, -lr * 0.4, lr * 1.5))
		"bone":
			r._ball(g, lr * 0.8, m, Vector3(0, -lr * 0.3, 0), Vector3(1, 0.7, 1.1))
			for i in 3:
				r._box(g, Vector3(lr * 0.42, lr * 0.4, lr * 2.0), m, Vector3((i - 1) * lr * 0.6, -lr * 0.6, lr * 1.0), Vector3(0, (i - 1) * 10.0, 0))
		"block":
			r._box(g, Vector3(lr * 2.1, lr * 1.0, lr * 2.7), m, Vector3(0, -lr * 0.35, lr * 0.45))
			r._box(g, Vector3(lr * 2.2, lr * 0.4, lr * 1.0), r._mat(skin.lightened(0.1), 0, K.METAL if str(r.look.get("skin_kind", "")) == "metal" else K.CLOTH), Vector3(0, lr * 0.1, lr * 1.0))


static func hands(r: Node3D, hand: Node3D, sx: float, ar: float, m: Material) -> void:
	var claw: Material = r._mat(Color(str(r.look.get("horn_color", "#d0c4a4"))).lerp(BONE, 0.45), 0, K.WOOD)
	match str(anatomy(r).get("hands", "")):
		"claw":
			for i in 3:
				var x := (i - 1) * ar * 0.62
				r.Gear._bar3(r, hand, Vector3(x, -ar * 0.9, 0.3), Vector3(x * 0.1, -1, 0.35), ar * 1.1, ar * 0.5, ar * 0.5, m)
				r.Gear._spike3(r, hand, Vector3(x * 1.1, -ar * 1.9, 0.3 + ar * 0.35), Vector3(x * 0.06, -1, 0.75), ar * 0.3, ar * 1.25, claw)
		"fist":
			r._ball(hand, ar * 1.35, m, Vector3(0, -ar * 0.5, 0.2), Vector3(1.05, 1.0, 1.0))
			for i in 3:
				r._ball(hand, ar * 0.42, m, Vector3((i - 1) * ar * 0.7, -ar * 1.2, ar * 0.75))
		"bone":
			for i in 3:
				r.Gear._bar3(r, hand, Vector3((i - 1) * ar * 0.8, -ar * 0.7, 0.2), Vector3((i - 1) * 0.12, -1, 0.3), ar * 2.0, ar * 0.42, ar * 0.42, m)


## 몸 부위(장비를 다 붙인 다음)
static func build(r: Node3D) -> void:
	var a := anatomy(r)
	if a.is_empty():
		return
	var lk: Dictionary = r.look
	var ch: Node3D = r.j["chest"]
	var hp: Node3D = r.j["hips"]
	var skin := Color(str(lk.get("skin", "#c99a7a")))
	var hair := Color(str(lk.get("hair", "#4a3222")))
	if hair.a < 0.01:
		hair = skin.darkened(0.38)
	var sk := int({"metal": K.METAL, "stone": K.CLOTH, "leather": K.LEATHER, "fur": K.HAIR}.get(str(lk.get("skin_kind", "")), K.SKIN))
	var m: Material = r._mat(skin, 0, sk)
	var lt: Material = r._mat(skin.lightened(0.09), 0, sk)
	var dk: Material = r._mat(skin.darkened(0.25), 0, sk)
	var hm: Material = r._mat(hair, 0, K.HAIR)
	var horn: Material = r._mat(Color(str(lk.get("horn_color", "#3a2e2a"))), 0, K.WOOD)
	var hole: Material = r._mat(Color("#160e10"), 4)
	var glow: Material = r._mat(Color(str(lk.get("eye_color", "#ffb030"))), 4)
	var to: float = r._d("torso", 17)
	var sh: float = r._d("shoulder", 7.5)
	var wa: float = r._d("waist", 5.5)
	var dp: float = r._d("depth", 4.2)
	var ar: float = r._d("arm_r", 2.1)
	var arm: float = r._d("arm", 17)
	var lr: float = r._d("leg_r", 2.6)
	var leg: float = r._d("leg", 24)
	for part: String in a.get("body", []):
		match part:
			"muscle":
				for sx: float in [-1.0, 1.0]:
					r._ball(ch, 1.0, lt, Vector3(sx * sh * 0.42, to * 0.72, dp * 0.72), Vector3(sh * 0.44, to * 0.17, dp * 0.42))  # 가슴
					r._ball(r.j["shoulder_" + ("r" if sx < 0 else "l")], ar * 1.45, m, Vector3(sx * ar * 0.25, -ar * 0.1, 0), Vector3(1, 1.05, 1.05))
					r._ball(r.j["elbow_" + ("r" if sx < 0 else "l")], ar * 1.15, m, Vector3(0, -arm * 0.12, 0), Vector3(1, 1.7, 1))
					r._ball(r.j["knee_" + ("r" if sx < 0 else "l")], lr * 1.05, m, Vector3(0, -leg * 0.12, -lr * 0.3), Vector3(1, 1.7, 1))
					r._ball(ch, 1.0, m, Vector3(sx * sh * 0.4, to * 0.98, -dp * 0.2), Vector3(sh * 0.4, to * 0.13, dp * 0.6))  # 목에서 어깨로
				for i in 2:
					r._box(ch, Vector3(wa * 1.05, 0.55, 0.5), dk, Vector3(0, to * (0.46 - i * 0.17), dp * (0.98 - i * 0.06)))
				r._box(ch, Vector3(0.55, to * 0.42, 0.5), dk, Vector3(0, to * 0.36, dp * 1.0))
			"belly":
				r._ball(ch, 1.0, m, Vector3(0, to * 0.26, dp * 0.42), Vector3(wa * 1.02, to * 0.36, dp * 0.98))
				r._ball(ch, 1.0, lt, Vector3(0, to * 0.32, dp * 0.72), Vector3(wa * 0.7, to * 0.24, dp * 0.74))
				r._box(ch, Vector3(1.0, 1.0, 0.6), hole, Vector3(0, to * 0.2, dp * 1.42))
			"spines":
				for i in 6:
					var f := float(i) / 5.0
					r.Gear._spike3(r, ch, Vector3(0, to * (1.0 - f * 0.92), -dp * (0.75 + 0.2 * sin(f * PI))), Vector3(0, 0.7, -1), 1.5 - f * 0.4, 4.2 - f * 1.6, horn)
			"mane":
				for i in 5:
					for sx: float in [-0.5, 0.5]:
						var f := float(i) / 4.0
						r.Gear._spike3(r, ch, Vector3(sx * sh * 0.4, to * (1.05 - f * 0.62), -dp * 0.7), Vector3(sx * 0.7, 0.55 - f * 0.7, -1), 1.9, 5.0 - f * 1.5, hm)
			"fur", "feathers":
				var fe := part == "feathers"
				for sx: float in [-1.0, 1.0]:
					var sd := "r" if sx < 0 else "l"
					for i in 5:  # 어깨 둘레 털
						var g := deg_to_rad(-70.0 + i * 35.0)
						r.Gear._spike3(r, r.j["shoulder_" + sd], Vector3(sx * ar * 0.7, ar * 0.5, sin(g) * ar * 1.1), Vector3(sx * 0.85, -0.8, sin(g) * 0.6), ar * 0.7, ar * (2.6 if fe else 2.2), hm if i % 2 == 0 else dk)
					for i in 4:
						r.Gear._spike3(r, r.j["elbow_" + sd], Vector3(sx * ar * 0.5, -arm * (0.06 + 0.1 * i), -ar * 0.4), Vector3(sx * 0.8, -1, -0.5), ar * 0.65, ar * (2.6 if fe else 1.7), hm)
					for i in 3:
						r.Gear._spike3(r, r.j["knee_" + sd], Vector3(sx * lr * 0.4, -leg * (0.08 + 0.1 * i), -lr * 0.3), Vector3(sx * 0.5, -1, -0.4), lr * 0.7, lr * 1.8, hm)
				for row in 3:  # 가슴 털·깃 층
					for i in 5:
						var u := (i - 2) / 2.0
						r.Gear._spike3(r, ch, Vector3(u * sh * 0.78 * (1.0 - row * 0.12), to * (0.95 - row * 0.24), dp * (0.95 - absf(u) * 0.4)), Vector3(u * 0.35, -1, 0.35), sh * 0.24, to * 0.3, lt if (i + row) % 2 == 0 else (m if fe else hm))
			"bones":
				var sp: Material = r._mat(skin.darkened(0.12), 0, K.SKIN)
				for i in 7:  # 등뼈 마디
					r._box(ch, Vector3(1.9, to * 0.1, 1.9), sp if i % 2 == 0 else m, Vector3(0, to * (0.06 + i * 0.14), -dp * 0.35))
				for i in 4:  # 갈비: 등에서 가슴뼈로 도는 고리(아래로 갈수록 좁게)
					var rr := sh * (0.86 - i * 0.09)
					var tm := TorusMesh.new()
					tm.inner_radius = rr - 1.15
					tm.outer_radius = rr
					tm.rings = 14
					tm.ring_segments = 4
					r._mesh(ch, tm, m, Vector3(0, to * (0.84 - i * 0.155), 0), Vector3(14, 0, 0), Vector3(1, 1.25, dp / sh * 1.25))
				r._box(ch, Vector3(1.8, to * 0.5, 1.0), lt, Vector3(0, to * 0.62, dp * 0.98), Vector3(-6, 0, 0))  # 가슴뼈
				for sx: float in [-1.0, 1.0]:
					r.Gear._bar3(r, ch, Vector3(sx * 0.8, to * 0.93, dp * 0.6), Vector3(sx, 0.1, -0.35), sh * 0.95, 1.4, 1.4, lt)  # 빗장뼈
					r._ball(ch, 1.0, m, Vector3(sx * sh * 0.55, to * 0.78, -dp * 0.75), Vector3(sh * 0.32, to * 0.2, 1.0))  # 어깨뼈
					r._ball(hp, 1.0, m, Vector3(sx * wa * 0.55, 0.6, 0), Vector3(wa * 0.55, 2.4, dp * 0.6), )  # 골반 날개
					for jn: String in ["shoulder_", "elbow_", "knee_"]:  # 관절 마디
						r._ball(r.j[jn + ("r" if sx < 0 else "l")], (ar if jn != "knee_" else lr) * 1.35, lt, Vector3.ZERO)
				r._box(hp, Vector3(2.0, 2.6, 1.6), sp, Vector3(0, -1.2, 0.4))
			"wounds":
				for i in 3:  # 옷이 찢겨 드러난 갈비
					r._box(ch, Vector3(wa * 0.8, 0.8, 0.8), r._mat(BONE.darkened(0.12), 0, K.SKIN), Vector3(wa * 0.42, to * (0.42 + i * 0.13), dp + 0.8), Vector3(0, 12, -8))
				r._ball(ch, 1.0, r._mat(Color("#5a2020"), 0, K.SKIN), Vector3(wa * 0.42, to * 0.54, dp + 0.05), Vector3(wa * 0.5, to * 0.22, 0.9))
				for sx: float in [-1.0, 1.0]:  # 해진 바짓단·소매
					for i in 3:
						r.Gear._spike3(r, r.j["knee_" + ("r" if sx < 0 else "l")], Vector3((i - 1) * lr * 0.7, -leg * 0.16, lr * 0.6), Vector3((i - 1) * 0.3, -1, 0.15), lr * 0.55, leg * 0.16, r._mat(Color(str(lk.get("tunic", "#4a4438"))).darkened(0.2), 0, K.CLOTH))
			"plates":
				var st: Material = r._mat(skin.lightened(0.12), 0, K.METAL)
				var br: Material = r._mat(Color("#8a6a3a"), 0, K.METAL)
				r._box(ch, Vector3(sh * 1.72, to * 0.62, dp * 1.9), m, Vector3(0, to * 0.66, 0.2))
				r._box(ch, Vector3(sh * 1.5, to * 0.42, 1.0), st, Vector3(0, to * 0.7, dp * 1.05), Vector3(-6, 0, 0))
				r._ball(ch, wa * 0.46, hole, Vector3(0, to * 0.68, dp * 1.12), Vector3(1, 1, 0.4))  # 화로 창
				r._ball(ch, wa * 0.32, glow, Vector3(0, to * 0.67, dp * 1.22), Vector3(1, 1, 0.4))
				for i in 3:
					r._box(ch, Vector3(0.7, wa * 0.9, 0.7), st, Vector3((i - 1) * wa * 0.26, to * 0.68, dp * 1.32))
				r._box(ch, Vector3(wa * 1.7, to * 0.2, dp * 1.5), br, Vector3(0, to * 0.18, 0))
				for sx: float in [-1.0, 1.0]:
					var sd := "r" if sx < 0 else "l"
					r._ball(r.j["shoulder_" + sd], ar * 1.75, st, Vector3(sx * ar * 0.3, ar * 0.3, 0), Vector3(1.05, 0.95, 1.05))
					r._box(r.j["shoulder_" + sd], Vector3(ar * 1.0, ar * 0.5, ar * 1.0), br, Vector3(sx * ar * 0.6, ar * 1.7, 0))
					r._box(r.j["elbow_" + sd], Vector3(ar * 2.5, arm * 0.36, ar * 2.5), m, Vector3(0, -arm * 0.24, 0))
					r._box(r.j["elbow_" + sd], Vector3(ar * 2.7, arm * 0.07, ar * 2.7), br, Vector3(0, -arm * 0.1, 0))
					r._box(r.j["knee_" + sd], Vector3(lr * 2.4, leg * 0.34, lr * 2.4), m, Vector3(0, -leg * 0.22, 0))
					r._box(r.j["knee_" + sd], Vector3(lr * 2.6, leg * 0.06, lr * 2.6), br, Vector3(0, -leg * 0.05, 0))
					for y: float in [0.5, 0.88]:
						r._box(ch, Vector3(1.0, 1.0, 0.8), br, Vector3(sx * sh * 0.68, to * y, dp * 1.18))
			"blocks":
				r._box(ch, Vector3(sh * 1.86, to * 0.42, dp * 2.0), m, Vector3(0, to * 0.76, 0))
				r._box(ch, Vector3(wa * 1.9, to * 0.36, dp * 1.7), dk, Vector3(0, to * 0.34, 0))
				r._box(ch, Vector3(sh * 1.1, to * 0.3, 1.0), lt, Vector3(0, to * 0.76, dp * 1.05))
				for q: Array in [[0.0, 0.76, 0.7, 3.4], [-0.28, 0.72, 2.0, 0.7], [0.28, 0.72, 2.0, 0.7]]:  # 새긴 문양 빛
					r._box(ch, Vector3(q[2], q[3], 0.6), glow, Vector3(float(q[0]) * sh, to * float(q[1]), dp * 1.05 + 0.6))
				for sx: float in [-1.0, 1.0]:
					var sd := "r" if sx < 0 else "l"
					r._box(r.j["shoulder_" + sd], Vector3(ar * 2.6, ar * 2.4, ar * 2.6), lt, Vector3(sx * ar * 0.4, 0, 0), Vector3(0, 0, sx * 8.0))
					r._box(r.j["shoulder_" + sd], Vector3(ar * 1.9, arm * 0.4, ar * 1.9), m, Vector3(0, -arm * 0.28, 0))
					r._box(r.j["elbow_" + sd], Vector3(ar * 2.5, arm * 0.42, ar * 2.5), lt, Vector3(0, -arm * 0.26, 0))
					r._box(r.j["elbow_" + sd], Vector3(ar * 2.55, 0.7, ar * 2.55), hole, Vector3(0, -arm * 0.3, 0))
					r._box(r.j["hip_" + sd], Vector3(lr * 2.0, leg * 0.42, lr * 2.0), m, Vector3(0, -leg * 0.24, 0))
					r._box(r.j["knee_" + sd], Vector3(lr * 2.4, leg * 0.36, lr * 2.4), lt, Vector3(0, -leg * 0.22, 0))
			"rocks":
				var moss: Material = r._mat(Color("#5a6a34"), 0, K.HAIR)
				var n := 0
				for q: Array in [[-0.95, 0.98, -0.1, 0.62], [0.95, 1.02, -0.1, 0.68], [0.0, 0.92, -0.9, 0.72], [-0.5, 0.62, 0.55, 0.5], [0.45, 0.6, 0.6, 0.54], [0.0, 0.3, 0.45, 0.6], [-0.55, 0.2, -0.4, 0.5], [0.55, 0.22, -0.4, 0.5]]:
					var s := sh * float(q[3])
					rock(r, ch, Vector3(s * 0.95, s * 0.78, s * 0.86), [m, lt, dk][n % 3], Vector3(float(q[0]) * sh, to * float(q[1]), float(q[2]) * dp), Vector3(n * 23.0, n * 37.0, n * 17.0))
					n += 1
				for sx: float in [-1.0, 1.0]:
					var sd := "r" if sx < 0 else "l"
					r._ball(ch, sh * 0.42, moss, Vector3(sx * sh * 0.9, to * 1.22, -0.5), Vector3(1.1, 0.34, 1.0))
					rock(r, r.j["elbow_" + sd], Vector3(ar * 1.45, arm * 0.24, ar * 1.4), lt, Vector3(0, -arm * 0.2, 0), Vector3(6, 24, 8))
					rock(r, r.j["elbow_" + sd], Vector3(ar * 1.8, arm * 0.19, ar * 1.7), m, Vector3(0, -arm * 0.46, 0), Vector3(-8, 50, -6))  # 바위 주먹
					rock(r, r.j["knee_" + sd], Vector3(lr * 1.5, leg * 0.24, lr * 1.5), dk, Vector3(0, -leg * 0.22, 0), Vector3(4, 28, 0))
					rock(r, r.j["hip_" + sd], Vector3(lr * 1.35, leg * 0.22, lr * 1.35), m, Vector3(0, -leg * 0.24, 0), Vector3(0, 14, 6))
			"wraith":
				for hn: String in ["hip_r", "hip_l"]:
					(r.j[hn] as Node3D).visible = false  # 다리 대신 자락
				var c := Color(str(lk.get("tunic", "#3a3040")))
				var cl: Material = r._mat(c, 7, K.CLOTH)
				var cm := CylinderMesh.new()
				cm.top_radius = wa * 1.05
				cm.bottom_radius = wa * 1.35
				cm.height = leg * 0.5
				cm.radial_segments = 14
				r._mesh(hp, cm, cl, Vector3(0, -leg * 0.22, 0), Vector3.ZERO, Vector3(1, 1, 0.85))
				for i in 10:  # 해진 끝자락: 뒤로 갈수록 길게 흩날린다
					var g := TAU * i / 10.0
					var bk := 0.5 - 0.5 * cos(g)
					r.Gear._spike3(r, hp, Vector3(sin(g) * wa * 1.1, -leg * 0.42, cos(g) * wa * 0.95), Vector3(sin(g) * 0.25, -1, -0.2 - bk * 0.7), wa * 0.42, leg * (0.3 + 0.24 * ((i * 7) % 3) / 2.0 + bk * 0.16), cl if i % 2 == 0 else r._mat(c.darkened(0.22), 0, K.CLOTH))
				for sx: float in [-1.0, 1.0]:  # 넓은 소매 자락
					for i in 3:
						r.Gear._spike3(r, r.j["elbow_" + ("r" if sx < 0 else "l")], Vector3((i - 1) * ar * 0.8, -arm * 0.12, -ar * 0.3), Vector3((i - 1) * 0.3, -1, -0.5), ar * 0.9, arm * 0.42, cl)
			"scales":
				for i in 5:
					r._box(ch, Vector3(wa * (1.15 + i * 0.06), to * 0.12, 0.8), lt if i % 2 == 0 else r._mat(skin.lightened(0.2), 0, sk), Vector3(0, to * (0.1 + i * 0.17), dp * 0.95 + i * 0.06))
			"loin":
				var hc := Color(str(lk.get("loin_color", "#4a3626")))
				var lm: Material = r._mat(hc, 0, K.LEATHER)
				r.Gear.Armor.ring(r, hp, wa + 0.6, wa + 0.9, 2.0, lm, Vector3(0, 0.6, 0), Vector3.ZERO, Vector3(1, 1, (dp + 0.8) / (wa + 0.6)), 14)
				for z: float in [1.0, -1.0]:
					r._box(hp, Vector3(wa * 1.15, leg * 0.34, 0.7), r._mat(hc.darkened(0.12), 0, K.LEATHER), Vector3(0, -leg * 0.16, z * (dp * 0.95)), Vector3(-z * 6.0, 0, 0))
					for i in 3:
						r.Gear._spike3(r, hp, Vector3((i - 1) * wa * 0.38, -leg * 0.31, z * (dp * 1.05)), Vector3(0, -1, z * 0.1), wa * 0.22, leg * 0.11, lm)


## 종족 자세: crouch 무릎 굽힘(도) · splay 다리 벌림 · arms 팔 벌림 · neck 목을 앞으로 뺌(도). 쓰러진 동작에는 쓰지 않는다.
static func stance(r: Node3D, name: String) -> void:
	var s: Dictionary = anatomy(r).get("stance", {})
	if s.is_empty() or name.begins_with("down") or name in ["rise", "prone"]:
		return
	var cr := deg_to_rad(float(s.get("crouch", 0.0)))
	var sp := deg_to_rad(float(s.get("splay", 0.0)))
	var ao := deg_to_rad(float(s.get("arms", 0.0)))
	var nk := deg_to_rad(float(s.get("neck", 0.0)))
	for sx: float in [-1.0, 1.0]:
		var sd := "r" if sx < 0 else "l"
		r.j["hip_" + sd].rotation.x -= cr
		r.j["knee_" + sd].rotation.x += cr * 2.0
		r.j["foot_" + sd].rotation.x -= cr
		r.j["hip_" + sd].rotation.z += sx * sp
		r.j["foot_" + sd].rotation.z -= sx * sp
		if ao != 0.0 and not (sd == "l" and r.j.has("weapon_r") and r.j["weapon_r"].has_meta("grip2")):
			r.j["shoulder_" + sd].rotation.z += sx * ao
	r.j["hips"].position.y -= r._d("leg", 24) * (1.0 - cos(cr) * cos(sp))
	r.j["neck"].rotation.x += nk
	r.j["head"].rotation.x -= nk


## 몸무게(anatomy.weight): 같은 동작 키라도 몸집에 맞게 — light 가볍게 튀며 파고듦 · heavy 좌우로 뒤뚱이며 크게 젖혔다 내려침 · rigid 통짜 몸통이 돌아가는 골렘 · float 떠서 흘러감.
## 맞는 순간(0.26초)은 바꾸지 않는다. 서 있기(idle)는 도트만 옮기므로 손대지 않는다.
static func heft(r: Node3D, name: String, t: float, length: float) -> void:
	var w := str(anatomy(r).get("weight", ""))
	if w == "":
		return
	var j: Dictionary = r.j
	var ph := t / maxf(length, 0.01) * TAU
	var f: float = r.force
	var gait := name in ["walk", "run", "sneak"]
	var melee: bool = name.begins_with("attack_") and not name in ["attack_ranged", "attack_crossbow", "attack_sling"]
	var back := _bump(t, 0.0, 0.16, 0.25) * f  # 젖힘
	var into := _bump(t, 0.17, 0.27, length * 0.95) * f  # 내리꽂고 버팀
	var hips: Node3D = j["hips"]
	var u: float = r._d("leg", 24) / 24.0
	match w:
		"light":
			if gait:
				hips.position.y += absf(sin(ph)) * 1.6 * u
				j["chest"].rotation.x += deg_to_rad(8.0 if name != "sneak" else 4.0)
				j["neck"].rotation.x -= deg_to_rad(6.0)
			elif melee:
				hips.position += Vector3(0, -1.5 * back + 1.0 * into, -1.5 * back + 4.5 * into) * u
				j["chest"].rotation.x += deg_to_rad(-6.0 * back + 12.0 * into)
			elif name in ["hit", "hit_back"]:
				hips.position.y += 1.5 * sin(clampf(t / length, 0, 1) * PI) * u
				j["chest"].rotation.x -= deg_to_rad(10.0 * _bump(t, 0.0, 0.1, length))
		"heavy", "rigid":
			var stiff := w == "rigid"
			if gait:
				var roll := sin(ph) * (4.0 if stiff else 7.0)
				hips.rotation.z += deg_to_rad(-roll * 0.45)
				hips.position += Vector3(sin(ph) * 1.4, -absf(cos(ph)) * 1.2, 0) * u  # 디딘 발 쪽으로 몸이 쏠린다
				j["chest"].rotation.z += deg_to_rad(roll * (0.45 if stiff else 0.9))
				j["chest"].rotation.y += deg_to_rad(sin(ph) * (13.0 if stiff else 7.0))
				if not stiff:
					j["neck"].rotation.z -= deg_to_rad(roll * 0.5)
			elif melee:
				hips.position += Vector3(0, 0.8 * back - 2.6 * into, -2.0 * back + 3.0 * into) * u
				j["chest"].rotation.x += deg_to_rad(-13.0 * back + (8.0 if stiff else 15.0) * into)
				if stiff:
					j["chest"].rotation.y += deg_to_rad(-22.0 * back + 20.0 * into)
				j["neck"].rotation.x -= deg_to_rad((-13.0 * back + 10.0 * into) * 0.6)
				for sd: String in ["r", "l"]:  # 무게를 받아 무릎이 꺾인다
					j["hip_" + sd].rotation.x -= deg_to_rad(12.0 * into)
					j["knee_" + sd].rotation.x += deg_to_rad(22.0 * into)
			elif name in ["hit", "hit_back"]:  # 큰 몸은 보통 한 방에 거의 밀리지 않는다
				for id: String in ["chest", "head", "hips", "hip_r", "hip_l", "knee_r", "knee_l"]:
					var n: Node3D = j[id]
					n.rotation *= 0.45
			elif name in ["hit_heavy", "hit_crit"]:  # 크게 맞으면 한 발 물러나 버틴다
				var k := _bump(t, 0.02, 0.18, length)
				hips.position += Vector3(0, -2.2, -3.0) * k * u
				j["chest"].rotation.z += deg_to_rad(9.0 * k)
				j["knee_l"].rotation.x += deg_to_rad(26.0 * k)
		"float":
			hips.position.y += (2.0 + sin(ph)) * u if not name.begins_with("down") else 0.0
			if gait:
				j["chest"].rotation.x += deg_to_rad(16.0 if name == "run" else 9.0)
				hips.rotation.x += deg_to_rad(14.0 if name == "run" else 8.0)
			elif melee:
				hips.position += Vector3(0, 2.0 * back, -2.0 * back + 6.0 * into) * u
				hips.rotation.x += deg_to_rad(16.0 * into)


static func _bump(u: float, a: float, b: float, c: float) -> float:
	if u <= a or u >= c:
		return 0.0
	return smoothstep(a, b, u) if u < b else 1.0 - smoothstep(b, c, u)

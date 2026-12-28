extends RefCounted
## 짐승·괴물 몸 더하기(2026-12-28 새 몬스터 — beast_body.gd가 커져 떼어 냄). anatomy.skull로 갈린다.
##   거미 몸(body spider): scorpion 전갈 · crab 게 · beetle 딱정벌레 · centipede는 worm · 관절 이름(yaw_·up_·kn_)이 거미와 같아 걸음·물기를 그대로 쓴다
##   새 몸(body bird): bat 박쥐 · wasp 말벌 · stinger 피 빠는 것(긴 주둥이) — 날개 관절 wing_r·wing_l
##   지렁이 몸(body worm): snake 뱀(다리 없음·들린 목) · centipede 지네(납작한 마디·긴 다리)
##   무른 몸(body ooze): blob 점액 · cube 젤라틴 덩이(속에 뼈와 칼) · chest 이빨 난 궤짝 · orb 도깨비불 · trunk 촉수 기둥 · blade 떠다니는 칼
##   네발 몸의 머리: frog 두꺼비 · beak 수리 · husk 말라붙은 머리뼈 · mammoth · rhino, extras antlers 가지 뿔
## 좌표: 오른쪽 = -x, 앞 = +z. 단위 = 도트.

enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }  # doll_rig.K와 같은 순서
const MH := preload("res://scenes/battle/monster_head.gd")
const BONE := Color("#e4d8bc")
const ARTHROPODS := ["scorpion", "crab", "beetle"]
const FLYERS := ["bat", "wasp", "stinger"]
const CRAWLERS := ["snake", "centipede"]


static func skull(r: Node3D) -> String:
	return str((r.look.get("anatomy", {}) as Dictionary).get("skull", ""))


static func _b(r: Node3D, p: Node3D, m: Material, at: Vector3, size: Vector3, rot := Vector3.ZERO) -> void:
	load("res://scenes/battle/beast_body.gd")._b(r, p, m, at, size, rot)


static func _sp(r: Node3D, p: Node3D, m: Material, at: Vector3, dir: Vector3, rad: float, h: float) -> void:
	r.Gear._spike3(r, p, at, dir, rad, h, m)


static func _seg(r: Node3D, p: Node3D, m: Material, at: Vector3, to: Vector3, r1: float, r2: float) -> void:
	load("res://scenes/battle/beast_body.gd")._seg(r, p, m, at, to, r1, r2)


## 얼굴 도트 눈 한 쌍(머리 관절 가운데 기준 — MH는 바닥 기준이라 받침을 내린다)
static func _eyes(r: Node3D, head: Node3D, hr: float, skin: Color, x: float, y: float, z: float) -> void:
	if not r.look.has("eye_color"):
		r.look["eye_color"] = "#e8c040"
	MH._eyes(r, MH._face(r), hr, ["LL", "EP"], x, y, z, MH._cols(r, skin))


# ---------- 거미 몸 ----------

static func arthropod(r: Node3D) -> void:
	var kind := skull(r)
	var cs: Array = r._cols()
	var m: Material = r._mat(cs[0], 0, K.LEATHER)
	var dk: Material = r._mat((cs[0] as Color).darkened(0.28), 0, K.LEATHER)
	var lt: Material = r._mat((cs[0] as Color).lightened(0.14), 0, K.LEATHER)
	var belly: Material = r._mat(cs[1], 0, K.SKIN)
	var horn: Material = r._mat(Color(str(r.look.get("horn_color", "#2a1c18"))), 0, K.WOOD)
	var g: float = r._d("girth", 5)
	var leg: float = r._d("leg", 8)
	var lr: float = r._d("leg_r", 1.0)
	var body: Node3D = r._jr("body", r.root, Vector3(0, leg * 0.7, 0))
	var hr: float = r._d("head_r", 3.2)
	var head: Node3D
	if kind == "crab":
		_b(r, body, m, Vector3(0, g * 0.1, 0), Vector3(g * 1.75, g * 0.72, g * 1.2))
		_b(r, body, lt, Vector3(0, g * 0.45, g * 0.1), Vector3(g * 1.4, g * 0.5, g * 0.9))
		_b(r, body, belly, Vector3(0, -g * 0.28, g * 0.25), Vector3(g * 1.4, g * 0.42, g * 0.95))
		for i in 7:
			_sp(r, body, horn, Vector3((i - 3) * g * 0.46, g * 0.3, g * (1.02 - absf(i - 3.0) * 0.1)), Vector3((i - 3) * 0.2, 0.2, 1), g * 0.14, g * 0.36)
		head = r._jr("head", body, Vector3(0, g * 0.3, g * 0.95))
		for sx: float in [-1.0, 1.0]:  # 눈자루
			_seg(r, head, dk, Vector3(sx * hr * 0.45, 0, 0), Vector3(sx * hr * 0.55, hr * 0.95, hr * 0.2), 0.6, 0.55)
			_b(r, head, r._mat(Color("#141010"), 4), Vector3(sx * hr * 0.55, hr * 1.15, hr * 0.25), Vector3.ONE * hr * 0.32)
			_b(r, head, belly, Vector3(sx * hr * 0.25, -hr * 0.35, hr * 0.3), Vector3(hr * 0.3, hr * 0.4, hr * 0.25))
		_eyes(r, head, hr, cs[0], 0.55, 1.15, 0.6)
	else:
		var beetle := kind == "beetle"
		_b(r, body, m, Vector3(0, 0, g * 0.3), Vector3(g * 1.05, g * 0.62, g * 1.0))
		_b(r, body, dk, Vector3(0, g * 0.3, g * 0.35), Vector3(g * 0.8, g * 0.4, g * 0.75))
		if beetle:
			for sx: float in [-1.0, 1.0]:  # 등딱지 둘
				_b(r, body, m, Vector3(sx * g * 0.5, g * 0.25, -g * 0.9), Vector3(g * 0.72, g * 0.85, g * 1.35), Vector3(0, sx * 4, -sx * 10))
				_b(r, body, lt, Vector3(sx * g * 0.62, g * 0.7, -g * 0.8), Vector3(g * 0.3, g * 0.36, g * 0.85))
			_b(r, body, dk, Vector3(0, g * 0.72, -g * 0.8), Vector3(g * 0.1, g * 0.4, g * 1.1))
			if r.look.has("glow"):
				for sx: float in [-1.0, 1.0]:
					_b(r, body, r._mat(Color(str(r.look["glow"])), 4), Vector3(sx * g * 0.35, g * 0.05, -g * 2.1), Vector3.ONE * g * 0.3)
		else:
			var prev := Vector3(0, 0, -g * 0.55)
			for i in 3:  # 배 마디
				var w := g * (0.95 - i * 0.16)
				_b(r, body, m if i % 2 == 0 else dk, prev, Vector3(w, g * 0.55, g * 0.5))
				prev += Vector3(0, g * 0.04, -g * 0.55)
		head = r._jr("head", body, Vector3(0, g * 0.05, g * 1.25))
		_b(r, head, m, Vector3.ZERO, Vector3(hr * 1.0, hr * 0.7, hr * 0.8))
		_b(r, head, dk, Vector3(0, hr * 0.42, -hr * 0.1), Vector3(hr * 0.8, hr * 0.4, hr * 0.7))
		for sx: float in [-1.0, 1.0]:
			MH._horn(r, head, hr, horn, Vector3(sx * 0.4, -1.25, 0.75), Vector3(sx * 0.55, -0.1, 1), Vector3(-sx * 0.55, 0, 0.1), 0.16, 0.45 if beetle else 0.24, 3)
		_eyes(r, head, hr, cs[0], 0.42, 0.2, 0.82)
		if kind == "scorpion":
			var t: Node3D = r._jr("tail", body, Vector3(0, g * 0.15, -g * 2.0))
			var p := Vector3.ZERO
			var d := Vector3(0, 0.55, -0.8)
			for i in 5:
				var q := p + d.normalized() * g * 0.85
				_seg(r, t, m if i % 2 == 0 else lt, p, q, g * (0.4 - i * 0.03), g * (0.36 - i * 0.03))
				p = q
				d += Vector3(0, 0.55 if i < 2 else -0.25, 0.62)
			_b(r, t, dk, p + d.normalized() * g * 0.2, Vector3.ONE * g * 0.42)
			_sp(r, t, horn, p + d.normalized() * g * 0.35, Vector3(0, -0.75, 1), g * 0.2, g * 0.95)
	if kind != "beetle":  # 집게발
		for sx: float in [-1.0, 1.0]:
			var arm: Node3D = r._jr("arm_" + ("r" if sx < 0 else "l"), body, Vector3(sx * g * 0.85, 0, g * 0.9))
			var el := Vector3(sx * g * 0.95, g * 0.35, g * 0.55)
			var wr := Vector3(sx * g * 0.75, g * 0.2, g * 1.55)
			_seg(r, arm, m, Vector3.ZERO, el, g * 0.26, g * 0.24)
			_seg(r, arm, m, el, wr, g * 0.26, g * 0.3)
			_b(r, arm, lt, wr + Vector3(0, 0, g * 0.3), Vector3(g * 0.46, g * 0.42, g * 0.62))
			_sp(r, arm, dk, wr + Vector3(sx * g * 0.2, 0, g * 0.65), Vector3(-sx * 0.12, 0, 1), g * 0.22, g * 0.85)
			_sp(r, arm, dk, wr + Vector3(-sx * g * 0.24, 0, g * 0.65), Vector3(sx * 0.25, 0, 1), g * 0.17, g * 0.7)
	var six := kind == "beetle"
	for side: float in [-1.0, 1.0]:
		for i in 4:
			var nm := "%s%d" % ["r" if side < 0 else "l", i]
			var wide := g * (1.35 if kind == "crab" else 0.75)
			var base: Node3D = r._jr("yaw_" + nm, body, Vector3(side * wide, 0, g * (0.6 - i * 0.42)), Vector3(0, -side * lerpf(34.0, -48.0, i / 3.0), 0))
			var up: Node3D = r._jr("up_" + nm, base, Vector3.ZERO, Vector3(0, 0, -side * 62.0))
			var kn: Node3D = r._jr("kn_" + nm, up, Vector3(0, leg * 0.8, 0), Vector3(0, 0, -side * 104.0))
			if six and i == 0:
				continue  # 딱정벌레는 여섯 다리
			_seg(r, up, m, Vector3.ZERO, Vector3(0, leg * 0.8, 0), lr * 1.2, lr)
			_seg(r, kn, dk, Vector3.ZERO, Vector3(0, leg * 0.6, 0), lr, lr * 0.7)
			_sp(r, kn, horn, Vector3(0, leg * 0.58, 0), Vector3(side * 0.12, 1, 0), lr * 0.7, leg * 0.5)
	r._top = leg * 0.7 + g * (3.4 if kind == "scorpion" else 1.8)


# ---------- 새 몸 ----------

static func flyer(r: Node3D) -> void:
	var kind := skull(r)
	var cs: Array = r._cols()
	var bug := kind != "bat"
	var m: Material = r._mat(cs[0], 0, K.LEATHER if bug else K.HAIR)
	var lt: Material = r._mat(cs[1], 0, K.LEATHER if bug else K.HAIR)
	var dk: Material = r._mat((cs[0] as Color).darkened(0.35), 0, K.LEATHER)
	var horn: Material = r._mat(Color(str(r.look.get("horn_color", "#2a1c18"))), 0, K.WOOD)
	var L: float = r._d("len", 8)
	var g: float = r._d("girth", 4)
	var leg: float = r._d("leg", 4)
	var hr: float = r._d("head_r", 3.2)
	var body: Node3D = r._jr("body", r.root, Vector3(0, leg + g * 0.8, 0), Vector3(-30 if not bug else -12, 0, 0))
	_b(r, body, m, Vector3.ZERO, Vector3(g, g * 0.95, g * 1.05))
	_b(r, body, lt, Vector3(0, -g * 0.15, g * 0.4), Vector3(g * 0.75, g * 0.8, g * 0.75))
	if not bug:
		_b(r, body, m, Vector3(0, -g * 0.2, -L * 0.5), Vector3(g * 0.75, g * 0.72, L * 0.55))
		for i in 8:  # 가슴 털
			var a := TAU * i / 8.0
			_sp(r, body, lt if i % 2 == 0 else m, Vector3(sin(a) * g * 0.6, cos(a) * g * 0.55, g * 0.7), Vector3(sin(a) * 0.7, cos(a) * 0.7, 0.6), g * 0.2, g * 0.5)
	var head: Node3D = r._jr("head", body, Vector3(0, g * 0.45, g * 0.95), Vector3(22 if not bug else 12, 0, 0))
	_b(r, head, m, Vector3.ZERO, Vector3(hr, hr * 0.92, hr * 0.95))
	if kind == "bat":
		_b(r, head, lt, Vector3(0, -hr * 0.3, hr * 0.7), Vector3(hr * 0.55, hr * 0.4, hr * 0.5))
		_b(r, head, r._mat(Color("#8a4a44"), 0, K.SKIN), Vector3(0, -hr * 0.02, hr * 1.1), Vector3(hr * 0.26, hr * 0.3, hr * 0.14))
		for sx: float in [-1.0, 1.0]:
			_sp(r, head, m, Vector3(sx * hr * 0.55, hr * 0.5, -hr * 0.1), Vector3(sx * 0.45, 1, 0), hr * 0.5, hr * 1.7)
			_sp(r, head, r._mat(Color("#8a5a54"), 0, K.SKIN), Vector3(sx * hr * 0.55, hr * 0.55, hr * 0.12), Vector3(sx * 0.45, 1, 0.05), hr * 0.3, hr * 1.25)
			_sp(r, head, r._mat(BONE, 0, K.SKIN), Vector3(sx * hr * 0.2, -hr * 0.5, hr * 1.0), Vector3(0, -1, 0.1), hr * 0.09, hr * 0.45)
		_eyes(r, head, hr, cs[0], 0.44, 0.22, 0.86)
		r._build_wings(body, Vector3(0, g * 0.5, 0), r._d("wing", 20), (cs[2] as Color), g * 0.7)
	else:
		for sx: float in [-1.0, 1.0]:
			_b(r, head, r._mat(Color(str(r.look.get("eye_color", "#d04030"))), 4), Vector3(sx * hr * 0.62, hr * 0.2, hr * 0.5), Vector3(hr * 0.42, hr * 0.6, hr * 0.42))
			_seg(r, head, dk, Vector3(sx * hr * 0.3, hr * 0.7, hr * 0.5), Vector3(sx * hr * 0.9, hr * 1.7, hr * 1.2), 0.5, 0.35)
		if kind == "stinger":
			_sp(r, head, horn, Vector3(0, -hr * 0.25, hr * 0.7), Vector3(0, -0.35, 1), hr * 0.34, hr * 3.0)
		else:
			for sx: float in [-1.0, 1.0]:
				_sp(r, head, horn, Vector3(sx * hr * 0.3, -hr * 0.55, hr * 0.7), Vector3(-sx * 0.3, -0.5, 1), hr * 0.2, hr * 0.8)
		_eyes(r, head, hr, cs[0], 0.62, 0.2, 0.92)
		var ab := Vector3(0, -g * 0.1, -g * 1.0)
		for i in 5:  # 줄무늬 배
			var w := g * (0.92 if kind == "wasp" else 1.05) * sin(PI * (0.28 + i * 0.13))
			_b(r, body, (lt if i % 2 == 0 else dk) if kind == "wasp" else m, ab, Vector3(w, w * 0.92, g * 0.42))
			ab += Vector3(0, -g * 0.18, -g * 0.46)
		if kind == "wasp":
			_sp(r, body, horn, ab + Vector3(0, g * 0.1, g * 0.3), Vector3(0, -0.6, -1), g * 0.2, g * 1.3)
		var film: Material = r._mat(cs[2], 0, K.CLOTH)
		var wl: float = r._d("wing", 12)
		for sx: float in [-1.0, 1.0]:  # 얇은 겹날개
			var w: Node3D = r._jr("wing_" + ("r" if sx < 0 else "l"), body, Vector3(sx * g * 0.4, g * 0.8, 0), Vector3(0, 0, sx * 28.0))
			_b(r, w, film, Vector3(sx * wl * 0.5, 0, -wl * 0.12), Vector3(wl * 0.52, 0.45, wl * 0.2), Vector3(0, sx * 14, 0))
			_b(r, w, film, Vector3(sx * wl * 0.36, -0.6, -wl * 0.4), Vector3(wl * 0.36, 0.4, wl * 0.15), Vector3(0, sx * 38, 0))
			for i in 3:
				_seg(r, w, dk, Vector3.ZERO, Vector3(sx * wl * (0.92 - i * 0.18), 0.4, -wl * (0.02 + i * 0.2)), 0.35, 0.25)
	for sx: float in [-1.0, 1.0]:
		var lg: Node3D = r._jr("leg_" + ("r" if sx < 0 else "l"), body, Vector3(sx * g * 0.4, -g * 0.7, 0), Vector3(20, 0, 0))
		for i in (3 if bug else 1):
			var at := Vector3(sx * g * 0.1, 0, g * (0.4 - i * 0.4))
			_seg(r, lg, dk, at, at + Vector3(sx * g * 0.45, -leg * 0.5, 0), 0.6, 0.5)
			_seg(r, lg, dk, at + Vector3(sx * g * 0.45, -leg * 0.5, 0), at + Vector3(sx * g * 0.3, -leg, -leg * 0.2), 0.5, 0.35)
	r._top = leg + g * 1.8 + hr * 1.8


# ---------- 기는 몸 ----------

static func crawler(r: Node3D) -> void:
	var snake := skull(r) == "snake"
	var cs: Array = r._cols()
	var sk: int = K.LEATHER
	var m: Material = r._mat(cs[0], 0, sk)
	var dk: Material = r._mat((cs[0] as Color).darkened(0.26), 0, sk)
	var mark: Material = r._mat(cs[2], 0, sk)
	var belly: Material = r._mat(cs[1], 0, sk)
	var horn: Material = r._mat(Color(str(r.look.get("horn_color", "#2a1c18"))), 0, K.WOOD)
	var g: float = r._d("girth", 4)
	var n := int(r._d("seg", 9))
	var step: float = r._d("len", 40) / float(n)
	var lift: float = r._d("lift", 12)
	var body: Node3D = r._jr("body", r.root, Vector3(0, g * (0.9 if snake else 1.1), step * n * 0.3))
	var prev := body
	for i in n:
		# 뱀은 마디마다 좌우로 휘어 S자로 눕는다
		var seg: Node3D = r._jr("seg_%d" % i, prev, Vector3(0, 0, -step) if i > 0 else Vector3.ZERO, Vector3(0, (38.0 if (i / 2) % 2 == 0 else -38.0) if snake and i > 0 else 0.0, 0))
		var f := float(i) / n
		var w := g * (lerpf(0.95, 0.3, pow(f, 1.6)) if snake else lerpf(1.05, 0.7, f))
		if snake:
			_b(r, seg, m, Vector3(0, 0, -step * 0.4), Vector3(w, w * 0.85, step * 0.78))
			_b(r, seg, belly, Vector3(0, -w * 0.35, -step * 0.4), Vector3(w * 0.8, w * 0.55, step * 0.7))
			_b(r, seg, mark if i % 2 == 0 else dk, Vector3(0, w * 0.55, -step * 0.4), Vector3(w * 0.6, w * 0.36, step * 0.34))
		else:
			_b(r, seg, dk, Vector3(0, 0, -step * 0.4), Vector3(w * 0.95, w * 0.6, step * 0.62))
			_b(r, seg, m, Vector3(0, w * 0.3, -step * 0.4), Vector3(w * 1.12, w * 0.42, step * 0.5))
			_b(r, seg, mark, Vector3(0, w * 0.55, -step * 0.62), Vector3(w * 0.9, w * 0.2, step * 0.12))
			for sx: float in [-1.0, 1.0]:
				_seg(r, seg, belly, Vector3(sx * w * 0.8, -w * 0.1, -step * 0.4), Vector3(sx * w * 1.7, w * 0.15, -step * 0.4), 0.7, 0.55)
				_sp(r, seg, belly, Vector3(sx * w * 1.7, w * 0.15, -step * 0.4), Vector3(sx * 0.35, -1, 0), 0.6, g * 1.3)
		prev = seg
	if not snake:
		for sx: float in [-1.0, 1.0]:
			_sp(r, prev, horn, Vector3(sx * g * 0.3, 0, -step * 0.8), Vector3(sx * 0.4, 0.3, -1), g * 0.16, g * 1.3)
	var hr: float = r._d("head_r", 4.5)
	var hj := Vector3(0, lift if snake else g * 0.2, step * (1.0 if snake else 0.7))
	if snake:  # 들어 올린 목
		var a := Vector3(0, 0, 0)
		for i in 4:
			var b := Vector3(0, lift * smoothstep(0.0, 1.0, (i + 1) / 4.0), step * sin((i + 1) / 4.0 * PI) * 0.75 + (i + 1) * 0.25 * step * 0.6)
			_seg(r, body, m, a, b, g * (0.92 - i * 0.05), g * (0.88 - i * 0.05))
			_b(r, body, belly, (a + b) * 0.5 + Vector3(0, 0, g * 0.45), Vector3(g * 0.6, lift * 0.16, g * 0.5))
			a = b
		hj = a
		if "hood" in r.look.get("extras", []):
			for sx: float in [-1.0, 1.0]:
				_b(r, body, m, a + Vector3(sx * g * 0.9, -lift * 0.18, 0), Vector3(g * 0.85, lift * 0.3, g * 0.32), Vector3(0, 0, sx * 16.0))
				_b(r, body, mark, a + Vector3(sx * g * 0.9, -lift * 0.16, -g * 0.22), Vector3(g * 0.35, lift * 0.16, g * 0.2))
	var head: Node3D = r._jr("head", body, hj + Vector3(0, 0, hr * 0.4), Vector3(12 if snake else 0, 0, 0))
	_b(r, head, m, Vector3(0, 0, hr * 0.2), Vector3(hr * 0.9, hr * 0.62, hr * 1.1))
	_b(r, head, dk, Vector3(0, hr * 0.32, 0), Vector3(hr * 0.72, hr * 0.38, hr * 0.85))
	_b(r, head, belly, Vector3(0, -hr * 0.34, hr * 0.3), Vector3(hr * 0.72, hr * 0.28, hr * 0.95))
	if snake:
		for sx: float in [-1.0, 1.0]:
			_sp(r, head, r._mat(BONE, 0, K.SKIN), Vector3(sx * hr * 0.32, -hr * 0.2, hr * 1.05), Vector3(0, -1, 0.15), hr * 0.1, hr * 0.6)
		_seg(r, head, r._mat(Color("#c03040"), 0, K.SKIN), Vector3(0, -hr * 0.15, hr * 1.2), Vector3(0, -hr * 0.35, hr * 2.1), 0.35, 0.25)
	else:
		for sx: float in [-1.0, 1.0]:
			MH._horn(r, head, hr, horn, Vector3(sx * 0.6, -1.15, 0.8), Vector3(sx * 0.7, -0.1, 1), Vector3(-sx * 0.6, 0, 0.1), 0.2, 0.45, 4)
			_seg(r, head, belly, Vector3(sx * hr * 0.4, hr * 0.4, hr * 0.8), Vector3(sx * hr * 1.4, hr * 1.2, hr * 2.4), 0.45, 0.25)
	_eyes(r, head, hr, cs[0], 0.5, 0.24, 0.92)
	r._top = g * 1.8 + (lift + hr if snake else hr)


# ---------- 무른 몸 ----------

static func ooze(r: Node3D) -> void:
	var kind := skull(r)
	var cs: Array = r._cols()
	var g: float = r._d("girth", 10)
	var h: float = r._d("len", 12)
	var body: Node3D = r._jr("body", r.root, Vector3.ZERO)
	var head: Node3D = r._jr("head", body, Vector3(0, h * 0.5, g * 0.5))
	var m: Material = r._mat(cs[0], 0, K.SKIN)
	var dk: Material = r._mat((cs[0] as Color).darkened(0.3), 0, K.SKIN)
	var lt: Material = r._mat(cs[1], 0, K.SKIN)
	var shine: Material = r._mat((cs[1] as Color).lightened(0.45), 4)
	var bone: Material = r._mat(BONE, 0, K.SKIN)
	match kind:
		"cube":
			_block(r, body, m, Vector3(0, h * 0.5, 0), Vector3(g * 2.0, h, g * 1.7))
			_block(r, body, lt, Vector3(0, h * 0.98, 0), Vector3(g * 1.86, h * 0.1, g * 1.56))
			for sx: float in [-1.0, 1.0]:  # 모서리 빛
				_block(r, body, lt, Vector3(sx * g * 0.98, h * 0.5, g * 0.84), Vector3(1.1, h * 1.02, 1.1))
				_block(r, body, lt, Vector3(0, h * (0.5 + sx * 0.48), g * 0.86), Vector3(g * 1.96, 1.0, 0.8))
			# 속에 떠 있는 것들: 머리뼈·갈비·칼
			_b(r, head, bone, Vector3(-g * 0.35, h * 0.14, g * 0.38), Vector3(g * 0.24, g * 0.24, 1.2))
			for sx: float in [-1.0, 1.0]:
				_b(r, head, r._mat(Color("#20241c"), 4), Vector3(-g * 0.35 + sx * g * 0.09, h * 0.15, g * 0.46), Vector3(g * 0.06, g * 0.07, 0.7))
			_b(r, head, bone, Vector3(g * 0.3, -h * 0.16, g * 0.38), Vector3(g * 0.34, 0.9, 0.8), Vector3(0, 0, 28))
			_b(r, head, bone, Vector3(g * 0.12, -h * 0.26, g * 0.38), Vector3(g * 0.3, 0.9, 0.8), Vector3(0, 0, -18))
			_b(r, head, r._mat(Color("#b8c0c8"), 0, K.METAL), Vector3(g * 0.38, h * 0.16, g * 0.36), Vector3(1.0, h * 0.26, 0.8), Vector3(0, 0, -34))
			_b(r, head, r._mat(Color("#c09040"), 0, K.METAL), Vector3(g * 0.22, h * 0.02, g * 0.4), Vector3(g * 0.16, 0.9, 0.8), Vector3(0, 0, -34))
		"chest":
			var wood: Material = r._mat(cs[0], 0, K.WOOD)
			var iron: Material = r._mat(cs[2], 0, K.METAL)
			_block(r, body, wood, Vector3(0, h * 0.28, 0), Vector3(g * 2.0, h * 0.56, g * 1.25))
			head.position = Vector3(0, h * 0.62, -g * 0.55)
			head.rotation.x = 0
			var lid := Node3D.new()
			lid.rotation = Vector3(deg_to_rad(-34.0), 0, 0)
			head.add_child(lid)
			_block(r, lid, wood, Vector3(0, h * 0.14, g * 0.6), Vector3(g * 2.0, h * 0.3, g * 1.25))
			_block(r, lid, iron, Vector3(0, h * 0.14, g * 1.24), Vector3(g * 0.42, h * 0.34, 1.0))
			_block(r, body, r._mat(Color("#5a1a20"), 0, K.SKIN), Vector3(0, h * 0.55, 0), Vector3(g * 1.84, h * 0.08, g * 1.1))
			for sx: float in [-1.0, 1.0]:
				_block(r, body, iron, Vector3(sx * g * 0.8, h * 0.28, 0), Vector3(1.6, h * 0.58, g * 1.3))
				_block(r, lid, iron, Vector3(sx * g * 0.8, h * 0.14, g * 0.6), Vector3(1.6, h * 0.33, g * 1.3))
			for i in 8:
				var x := (i - 3.5) * g * 0.24
				_sp(r, body, bone, Vector3(x, h * 0.55, g * 0.58), Vector3(0, 1, 0.05), g * 0.1, h * 0.24)
				_sp(r, lid, bone, Vector3(x + g * 0.1, 0, g * 1.16), Vector3(0, -1, 0.05), g * 0.1, h * 0.24)
			var tongue: Material = r._mat(Color("#b04050"), 0, K.SKIN)
			_b(r, body, tongue, Vector3(g * 0.2, h * 0.55, g * 0.7), Vector3(g * 0.26, 1.2, g * 0.6), Vector3(18, 0, 0))
			_b(r, body, tongue, Vector3(g * 0.24, h * 0.34, g * 1.22), Vector3(g * 0.22, h * 0.24, 1.2), Vector3(14, 0, 0))
			var hr := g * 0.42
			for sx: float in [-1.0, 1.0]:  # 뚜껑 그늘 속 눈
				_b(r, lid, r._mat(Color(str(r.look.get("eye_color", "#f0d040"))), 4), Vector3(sx * g * 0.4, -h * 0.05, g * 0.8), Vector3(hr * 0.34, hr * 0.28, hr * 0.3))
		"orb":
			var at := Vector3(0, h, 0)
			_b(r, body, r._mat(cs[0], 4), at, Vector3.ONE * g)
			_b(r, body, r._mat(cs[1], 4), at + Vector3(0, 0, g * 0.3), Vector3.ONE * g * 0.72)
			_b(r, body, shine, at + Vector3(0, 0, g * 0.62), Vector3.ONE * g * 0.42)
			for i in 9:
				var a := TAU * i / 9.0
				_sp(r, body, r._mat(cs[0] if i % 2 == 0 else cs[2], 4), at + Vector3(sin(a) * g * 0.7, cos(a) * g * 0.7, 0), Vector3(sin(a) * 0.6, cos(a) * 0.4 + 0.8, -0.2), g * 0.3, g * (1.2 + 0.5 * (i % 3)))
			head.position = at
		"blade":  # 저 혼자 나는 칼
			var steel: Material = r._mat(cs[0], 0, K.BLADE)
			var gold: Material = r._mat(cs[2], 0, K.METAL)
			head.position = Vector3(0, h * 0.5, 0)
			var w := Node3D.new()
			w.rotation_degrees = Vector3(28, 0, 0)
			head.add_child(w)
			_block(r, w, steel, Vector3(0, h * 0.42, 0), Vector3(g * 0.62, h * 0.78, g * 0.2))
			_block(r, w, lt, Vector3(0, h * 0.42, g * 0.06), Vector3(g * 0.16, h * 0.7, g * 0.14))
			_sp(r, w, steel, Vector3(0, h * 0.8, 0), Vector3(0, 1, 0), g * 0.36, h * 0.18)
			_block(r, w, gold, Vector3(0, 0, 0), Vector3(g * 1.7, h * 0.07, g * 0.34))
			_block(r, w, r._mat(Color("#4a3020"), 0, K.LEATHER), Vector3(0, -h * 0.14, 0), Vector3(g * 0.26, h * 0.24, g * 0.26))
			_b(r, w, gold, Vector3(0, -h * 0.28, 0), Vector3.ONE * g * 0.24)
			_b(r, w, r._mat(Color(str(r.look.get("eye_color", "#60d0ff"))), 4), Vector3(0, 0, g * 0.2), Vector3.ONE * g * 0.17)
		"trunk":
			for i in 6:
				var w := g * (1.25 - i * 0.12)
				_b(r, body, m if i % 2 == 0 else dk, Vector3(0, h * (0.08 + i * 0.16), 0), Vector3(w, h * 0.12, w * 0.92))
			_sp(r, body, dk, Vector3(0, h * 0.92, 0), Vector3(0, 1, -0.1), g * 0.62, h * 0.55)
			for i in 6:  # 밧줄 촉수
				var a := TAU * (i + 0.5) / 6.0
				var p := Vector3(sin(a) * g * 0.85, h * 0.62, cos(a) * g * 0.8)
				for q in 3:
					var e := p + Vector3(sin(a + q * 0.5) * g * 0.7, -h * (0.02 + q * 0.13), cos(a + q * 0.5) * g * 0.6)
					_seg(r, body, lt, p, e, 1.5 - q * 0.3, 1.3 - q * 0.3)
					p = e
			head.position = Vector3(0, h * 0.42, g * 0.92)
			_b(r, head, r._mat(Color("#4a1818"), 4), Vector3.ZERO, Vector3(g * 0.5, h * 0.12, g * 0.2))
			for i in 7:
				_sp(r, head, bone, Vector3((i - 3) * g * 0.13, h * (0.1 if i % 2 == 0 else -0.1), g * 0.14), Vector3(0, -1 if i % 2 == 0 else 1, 0.2), g * 0.06, h * 0.12)
			_b(r, body, r._mat(Color(str(r.look.get("eye_color", "#f0d040"))), 4), Vector3(0, h * 0.68, g * 0.82), Vector3(g * 0.26, g * 0.22, g * 0.14))
			_b(r, body, r._mat(Color("#141010"), 4), Vector3(0, h * 0.68, g * 0.94), Vector3(g * 0.08, g * 0.18, g * 0.08))
		_:
			_b(r, body, dk, Vector3(0, h * 0.12, 0), Vector3(g * 1.35, h * 0.2, g * 1.15))
			_b(r, body, m, Vector3(0, h * 0.34, 0), Vector3(g * 1.05, h * 0.46, g * 0.92))
			_b(r, body, m, Vector3(-g * 0.25, h * 0.62, -g * 0.05), Vector3(g * 0.6, h * 0.4, g * 0.58))
			_b(r, body, lt, Vector3(g * 0.3, h * 0.5, g * 0.42), Vector3(g * 0.42, h * 0.24, g * 0.3), Vector3(-20, 0, -14))
			_b(r, body, shine, Vector3(g * 0.36, h * 0.62, g * 0.62), Vector3(g * 0.14, h * 0.07, g * 0.08), Vector3(0, 0, -20))
			for i in 7:  # 흘러내린 자락
				var a := TAU * i / 7.0
				_b(r, body, m if i % 2 == 0 else dk, Vector3(sin(a) * g * 1.1, h * 0.08, cos(a) * g * 0.95), Vector3(g * 0.34, h * 0.13, g * 0.32))
			for i in 4:  # 녹다 만 것
				var a := 0.7 + i * 1.3
				_b(r, body, bone, Vector3(sin(a) * g * 0.7, h * (0.3 + 0.08 * i), cos(a) * g * 0.62 + g * 0.16), Vector3(g * 0.2, 0.9, 0.9), Vector3(0, rad_to_deg(a), i * 37))
			_seg(r, head, m, Vector3(g * 0.55, -h * 0.1, 0), Vector3(g * 1.15, h * 0.34, g * 0.75), g * 0.26, g * 0.14)  # 뻗은 팔
			_b(r, head, lt, Vector3(g * 1.15, h * 0.34, g * 0.75), Vector3.ONE * g * 0.2)
	if not kind in ["chest", "trunk", "blade"] and r.look.has("eye_color"):
		var ey := g * 0.4
		for sx: float in [-1.0, 1.0]:
			_b(r, body, r._mat(Color(str(r.look["eye_color"])), 4), Vector3(sx * ey, h * 0.55 if kind != "orb" else h, g * 0.9), Vector3(g * 0.1, g * 0.14, g * 0.08))
	r._top = h * (1.3 if kind != "orb" else 1.2) + (g if kind == "orb" else 0.0)


static func _block(r: Node3D, p: Node3D, m: Material, at: Vector3, size: Vector3) -> void:
	var bm := BoxMesh.new()
	bm.size = size
	r._mesh(p, bm, m, at)


# ---------- 네발 몸의 머리 ----------

## 가지 친 뿔(큰사슴): 머리 관절에 바로 단다
static func antlers(r: Node3D, h: Node3D, hr: float) -> void:
	var horn: Material = r._mat(Color(str(r.look.get("horn_color", "#c8b490"))), 0, K.WOOD)
	for sx: float in [-1.0, 1.0]:
		var p := Vector3(sx * hr * 0.3, hr * 0.6, -hr * 0.1)
		var pts := [Vector3(0.75, 0.55, -0.25), Vector3(0.7, 0.6, -0.1), Vector3(0.1, 0.75, 0.1), Vector3(-0.2, 0.6, 0.1)]
		for i in pts.size():
			var q := p + Vector3(sx * pts[i].x, pts[i].y, pts[i].z) * hr * 0.8
			_seg(r, h, horn, p, q, hr * (0.24 - i * 0.03), hr * (0.21 - i * 0.03))
			if i > 0:
				_seg(r, h, horn, p, p + Vector3(sx * 0.25, 0.55, 0.45) * hr * (1.0 - i * 0.15), hr * 0.17, hr * 0.08)
			p = q


static func head(r: Node3D, h: Node3D, hr: float, sn: float, m: Material, dk: Material, lt: Material, hm: Material, horn: Material, skin: Color) -> void:
	var bone: Material = r._mat(BONE, 0, K.SKIN)
	var nose: Material = r._mat(Color("#1c1416"), 0, K.LEATHER)
	match skull(r):
		"frog":
			MH._e(r, h, hr, m, 0, 0.0, 0.15, 1.25, 0.72, 1.05)
			MH._e(r, h, hr, lt, 0, -0.34, 0.25, 1.18, 0.42, 1.0)
			MH._e(r, h, hr, r._mat(Color("#6a2a30"), 0, K.SKIN), 0, -0.14, 0.42, 1.12, 0.07, 0.86)  # 넓은 입
			for sx: float in [-1.0, 1.0]:
				MH._e(r, h, hr, m, sx * 0.66, 0.62, 0.2, 0.42, 0.42, 0.42)
				MH._e(r, h, hr, nose, sx * 0.2, 0.16, 1.14, 0.08, 0.06, 0.06)
				for i in 3:
					MH._e(r, h, hr, dk, sx * (0.5 + 0.2 * i), 0.36 - i * 0.16, -0.35 - 0.12 * i, 0.16, 0.14, 0.16)  # 혹
			MH._eyes(r, MH._face(r), hr, ["LL", "EP"], 0.66, 0.66, 0.64, MH._cols(r, skin))
		"beak":
			MH._e(r, h, hr, m, 0, 0.08, -0.05, 0.86, 0.9, 0.95)
			MH._e(r, h, hr, lt, 0, -0.2, 0.35, 0.62, 0.55, 0.55)
			MH._horn(r, h, hr, horn, Vector3(0, 0.08, 0.7), Vector3(0, 0.12, 1), Vector3(0, -0.42, -0.06), 0.34, 0.42 + sn * 0.2, 4)
			MH._e(r, h, hr, dk, 0, 0.4, 0.55, 0.62, 0.14, 0.3)
			for sx: float in [-1.0, 1.0]:
				for i in 5:
					MH._s(r, h, hr, hm if i % 2 == 0 else m, Vector3(sx * (0.35 + 0.1 * i), 0.4 - i * 0.3, -0.35), Vector3(sx * 0.6, -0.2, -1), 0.26, 1.0)
			MH._eyes(r, MH._face(r), hr, ["LL", "EP"], 0.48, 0.2, 0.7, MH._cols(r, skin))
		"mammoth":
			MH._e(r, h, hr, m, 0, 0.25, -0.1, 1.0, 1.1, 0.95)
			MH._e(r, h, hr, hm, 0, 0.95, -0.1, 0.72, 0.5, 0.7)  # 정수리 털
			MH._e(r, h, hr, m, 0, -0.3, 0.5, 0.62, 0.62, 0.6)
			var p := Vector3(0, -0.35, 1.0)
			for i in 6:  # 코
				MH._e(r, h, hr, m if i % 2 == 0 else dk, p.x, p.y, p.z, 0.36 - i * 0.03, 0.32, 0.34 - i * 0.03)
				p += Vector3(0, -0.38, 0.14 - i * 0.05 if i < 4 else 0.2)
			for sx: float in [-1.0, 1.0]:
				MH._e(r, h, hr, dk, sx * 1.0, 0.1, -0.2, 0.16, 0.6, 0.5, Vector3(0, sx * 24, 0))
				MH._horn(r, h, hr, bone, Vector3(sx * 0.42, -0.6, 0.8), Vector3(sx * 0.35, -0.55, 1), Vector3(-sx * 0.12, 0.42, 0), 0.2, 0.62, 6)
			MH._eyes(r, MH._face(r), hr, ["LL", "EP"], 0.62, 0.2, 0.66, MH._cols(r, skin))
		"rhino":
			MH._e(r, h, hr, m, 0, 0.05, -0.1, 0.86, 0.86, 1.0)
			MH._e(r, h, hr, m, 0, -0.18, 0.75 + sn * 0.3, 0.58, 0.55, 0.55 + sn * 0.4)
			MH._e(r, h, hr, dk, 0, -0.5, 1.0 + sn * 0.4, 0.46, 0.2, 0.3)
			MH._horn(r, h, hr, horn, Vector3(0, 0.2, 1.05 + sn * 0.55), Vector3(0, 0.75, 0.75), Vector3(0, 0.2, -0.12), 0.32, 0.55, 4)
			MH._horn(r, h, hr, horn, Vector3(0, 0.45, 0.6 + sn * 0.2), Vector3(0, 1, 0.3), Vector3(0, 0.1, -0.05), 0.2, 0.3, 3)
			for sx: float in [-1.0, 1.0]:
				MH._ear(r, h, hr, m, dk, Vector3(0.6, 0.6, -0.35), 0.5, 0.24, 30.0, sx)
				MH._e(r, h, hr, nose, sx * 0.24, -0.16, 1.28 + sn * 0.7, 0.09, 0.1, 0.08)
			MH._eyes(r, MH._face(r), hr, ["LL", "EP"], 0.58, 0.12, 0.6, MH._cols(r, skin))
		"husk":
			MH._e(r, h, hr, m, 0, 0.14, -0.1, 0.7, 0.76, 0.9)
			MH._e(r, h, hr, m, 0, -0.16, 0.7 + sn * 0.3, 0.36, 0.34, 0.5 + sn * 0.5, Vector3(14, 0, 0))
			MH._e(r, h, hr, lt, 0, -0.52, 0.6 + sn * 0.3, 0.32, 0.12, 0.5 + sn * 0.45, Vector3(20, 0, 0))
			for sx: float in [-1.0, 1.0]:
				MH._e(r, h, hr, nose, sx * 0.44, 0.16, 0.5, 0.24, 0.26, 0.26)
				MH._e(r, h, hr, nose, sx * 0.13, -0.24, 1.2 + sn * 0.75, 0.08, 0.13, 0.1)
				for i in 4:
					MH._s(r, h, hr, bone, Vector3(sx * 0.22, -0.4, 1.1 + sn * 0.6 - i * 0.26), Vector3(0, -1, 0), 0.07, 0.22)
			for i in 5:
				MH._s(r, h, hr, hm, Vector3(0, 0.8 - i * 0.3, -0.1 - i * 0.24), Vector3(0.5 if i % 2 == 0 else -0.5, 0.1, -0.9), 0.24, 1.0)
			MH._eyes(r, MH._face(r), hr, ["EE", "EE"], 0.46, 0.14, 0.76, MH._cols(r, skin))


## 무른 몸의 움직임: 숨 쉬듯 부풀고, 궤짝은 뚜껑을 여닫고, 걸을 때 출렁인다
static func ooze_pose(r: Node3D, nm: String, u: float, head_x: float) -> void:
	var kind := skull(r)
	var bite := 0.0
	if nm.begins_with("attack"):
		bite = sin(clampf(u / 0.42, 0.0, 1.0) * PI)
	if kind == "blade":  # 허공에서 천천히 흔들리다 휘둘러 내린다
		r._rot("head", 78.0 * bite + sin(u * TAU) * 5.0, 0, sin(u * TAU) * 7.0)
		return
	if kind == "chest":
		r._rot("head", -22.0 * bite + (6.0 if nm == "idle" and u > 0.5 else 0.0))
		return
	var wob := sin(u * TAU * (2.0 if nm == "walk" else 1.0)) * (0.07 if nm == "walk" else 0.035)
	if kind != "cube":
		(r.j["body"] as Node3D).scale *= Vector3(1.0 + wob, 1.0 - wob, 1.0 + wob)
	r._rot("head", head_x * 0.4 - 30.0 * bite, 0, wob * 60.0)

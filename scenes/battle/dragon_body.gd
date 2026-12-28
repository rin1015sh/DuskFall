extends RefCounted
## 용의 몸(2026-12-28 — 네발짐승 틀에 날개만 단 옛 용을 새로 빚음): S자로 치켜든 긴 목·들린 가슴·굵은 앞다리·접었다 펴는 두 마디 날개·마디 꼬리.
## 몬스터 데이터 art.doll {"body": "dragon", "shape": {...}, "anatomy": {...}} — 색마다 뿔·볏·등·꼬리·체형이 다르다(이름은 보지 않는다).
##   shape: len 몸길이 · girth 굵기 · leg 다리 · neck 목 길이 · neck_r · head_r · snout · tail · wing · rise 가슴 들림(도) · heads 머리 수(1~5)
##   anatomy.horns: swept 뒤로 뻗은 두 쌍 · nose 코끝의 큰 뿔 · hook 앞으로 굽은 뿔 · crest 볏 · crown 관처럼 돋은 뿔 · stub 부러진 뿔
##   anatomy.ridge: blade 넓은 칼날 · spike 가시 · sail 돛 · ice 고드름 · none    anatomy.tail: spade · club · fan · whip · ice
##   anatomy.front: legs · none(와이번 — 날개가 앞다리)    anatomy.tatter 0~1 날개 막이 해진 정도    anatomy.gaunt true = 갈비가 드러남
## 관절: body · neck~neck5 · head · jaw · tail~tail6 · leg_xx·knee_xx(beast_rig와 같은 이름) · wing_r·wing_l(어깨) · hand_r·hand_l(손목 바깥). 곁머리는 nk<번호>_<마디>.

const L := preload("res://scenes/battle/loft.gd")
enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }
const NECK_N := 5
const TAIL_N := 6
## 목 마디마다 앞으로 기우는 각(도, 앞 마디에서 더하는 값): 뒤로 젖혔다가 앞으로 굽는다
const NECK_BEND := [30.0, -26.0, -14.0, 20.0, 34.0]


static func _an(r: Node3D) -> Dictionary:
	return r.look.get("anatomy", {})


static func canvas(r: Node3D) -> Vector2:
	var w: float = r._d("wing", 40)
	var body: float = r._d("len", 32) + r._d("neck", 26) + r._d("tail", 42)
	return Vector2(maxf(w * 3.3 + 34.0, body * 1.9), maxf(104.0 + r._d("neck", 24) + w * 0.9, 58.0 + body * 1.05))


static func build(r: Node3D) -> void:
	var cs: Array = r._cols()
	var skin: Color = cs[0]
	var g: float = r._d("girth", 7.5)
	var ln: float = r._d("len", 32)
	var leg: float = r._d("leg", 13)
	var wingy: bool = r._d("wing", 40) > 0.5
	var c := {
		"skin": r._mat(skin, 8), "plain": r._mat(skin), "dark": r._mat(skin.darkened(0.22), 8), "lite": r._mat(skin.lightened(0.1)),
		"belly": r._mat(cs[1]), "belly2": r._mat((cs[1] as Color).darkened(0.16)),
		"horn": r._mat(Color(str(r.look.get("horn_color", "#d8cbb0"))), 0, K.WOOD), "ridge": r._mat(cs[2], 0, K.LEATHER),
		"col": skin, "hair": cs[2],
	}
	var body: Node3D = r._jr("body", r.root, Vector3(0, leg, 0), Vector3(-r._d("rise", 9.0), 0, 0))
	_torso(r, body, c, g, ln)
	_legs(r, body, c, g, ln, leg)
	_necks(r, body, c, g, ln)
	_tail(r, body, c, g, ln)
	if wingy:
		_wings(r, body, c, g, ln)
	r._top = leg + g * 1.2 + r._d("neck", 24) * 0.8 + r._d("head_r", 4.5)


## 몸통: 엉덩이 → 잘록한 허리 → 깊은 갈비통 → 목 밑동. 가운데 선을 따라 두께가 이어진다.
static func _torso(r: Node3D, body: Node3D, c: Dictionary, g: float, ln: float) -> void:
	var gaunt := bool(_an(r).get("gaunt", false))
	var waist := 0.56 if gaunt else 0.8
	L.loft(r, body, c["plain"], [Vector3(0, g * 0.1, -ln * 0.56), Vector3(0, g * 0.16, -ln * 0.42), Vector3(0, g * 0.16, -ln * 0.24), Vector3(0, g * 0.2, -ln * 0.04),
		Vector3(0, g * 0.1, ln * 0.16), Vector3(0, g * 0.14, ln * 0.32), Vector3(0, g * 0.42, ln * 0.47)],
		[Vector2(g * 0.5, g * 0.5), Vector2(g * 0.92, g * 0.9), Vector2(g * 0.88, g * 0.86), Vector2(g * waist, g * waist), Vector2(g * 1.06, g * 1.18), Vector2(g * 1.0, g * 1.12), Vector2(g * 0.62, g * 0.7)], 14)
	# 등허리 짙은 비늘판(겹겹이 뒤로 눕는다)
	for i in 9:
		var f := i / 8.0
		L.ball(r, body, c["dark"] if i % 2 == 0 else c["skin"], Vector3(0, g * (0.62 + 0.18 * sin(f * PI)), lerpf(ln * 0.38, -ln * 0.44, f)), Vector3(g * (0.62 - f * 0.12), g * 0.5, ln * 0.085), Vector3(-14, 0, 0))
	# 배 비늘: 가슴에서 배까지 넓은 판
	for i in 8:
		var f := i / 7.0
		L.ball(r, body, c["belly"] if i % 2 == 0 else c["belly2"], Vector3(0, g * lerpf(-0.42, -0.24, f), lerpf(ln * 0.42, -ln * 0.3, f)), Vector3(g * lerpf(0.72, 0.5, f), g * (0.66 if not gaunt else 0.5), ln * 0.075), Vector3(18, 0, 0))
	for sx: float in [-1.0, 1.0]:
		L.ball(r, body, c["lite"], Vector3(sx * g * 0.6, g * 0.52, ln * 0.2), Vector3(g * 0.52, g * 0.62, ln * 0.17), Vector3(-10, 0, sx * -24.0))  # 날갯죽지 근육
		L.ball(r, body, c["plain"], Vector3(sx * g * 0.72, -g * 0.1, ln * 0.33), Vector3(g * 0.42, g * 0.8, ln * 0.12), Vector3(-12, 0, 0))
		if gaunt:  # 드러난 갈비
			for i in 5:
				var z := lerpf(ln * 0.24, -ln * 0.08, i / 4.0)
				L.loft(r, body, c["lite"], [Vector3(sx * g * 0.3, g * 0.92, z), Vector3(sx * g * 0.98, g * 0.45, z - 1.0), Vector3(sx * g * 0.98, -g * 0.3, z - 0.4), Vector3(sx * g * 0.45, -g * 0.8, z)], [0.5, 0.75, 0.7, 0.3], 6)
	_ridge(r, body, c, g, func(f: float) -> Vector3: return Vector3(0, g * (1.0 + 0.2 * sin(f * PI)), lerpf(ln * 0.42, -ln * 0.48, f)), 8, 0.75, 1.0)


## 등줄기 돌기: at(0~1) 자리마다 하나
static func _ridge(r: Node3D, p: Node3D, c: Dictionary, g: float, at: Callable, n: int, k0: float, k1: float, back := Vector3(0, 0.75, -0.65)) -> void:
	var kind := str(_an(r).get("ridge", "spike"))
	if kind == "none":
		return
	var tops: Array = []
	for i in n:
		var f := float(i) / maxf(n - 1, 1)
		var q: Vector3 = at.call(f)
		var h := g * lerpf(k0, k1, f)
		match kind:
			"blade":
				L.web(r, p, c["ridge"], q + back * h * 1.25, [q + Vector3(0, -g * 0.1, h * 0.42), q + Vector3(0, -g * 0.15, -h * 0.55)])
				L.spike(r, p, c["ridge"], q, back, g * 0.17, h * 1.25)
			"ice":
				for s: float in [-0.5, 0.0, 0.5]:
					L.spike(r, p, c["horn"], q + Vector3(s * g * 0.42, 0, 0), back + Vector3(s * 0.7, 0, 0), g * 0.13, h * (1.35 if s == 0.0 else 0.8))
			"sail":
				L.spike(r, p, c["horn"], q, back, g * 0.09, h * 1.9)
				tops.append([q, q + back.normalized() * h * 1.8])
			_:
				L.spike(r, p, c["horn"], q, back, g * 0.17, h)
	for i in tops.size() - 1:
		var a: Array = tops[i]
		var b: Array = tops[i + 1]
		L.web(r, p, c["ridge"], a[0], L.scallop(a[1], b[1], (a[0] + b[0]) * 0.5, 0.25, 4) + [b[0]])


static func _legs(r: Node3D, body: Node3D, c: Dictionary, g: float, ln: float, leg: float) -> void:
	var lr: float = r._d("leg_r", g * 0.34)
	var specs: Array = [["br", -1.0, true], ["bl", 1.0, true]]
	if str(_an(r).get("front", "legs")) == "legs":
		specs.append_array([["fr", -1.0, false], ["fl", 1.0, false]])
	var tilt := deg_to_rad(r._d("rise", 9.0))
	for sp: Array in specs:
		var sx: float = sp[1]
		var z := -ln * 0.3 if sp[2] else ln * 0.27
		if specs.size() == 2:
			z = -ln * 0.06
		var hip_y := g * 0.05
		var h := leg + (z * sin(tilt) + hip_y * cos(tilt)) - lr * 0.55  # 관절 높이에서 발까지
		var un := rad_to_deg(tilt)  # 몸이 들린 만큼 되돌려 다리는 곧게
		if sp[2]:
			var a := h * 0.5
			var b := h * 0.44
			var hip: Node3D = r._jr("leg_" + sp[0], body, Vector3(sx * g * 0.72, hip_y, z), Vector3(un - 38.0, 0, sx * 7.0))
			L.loft(r, hip, c["skin"], [Vector3(0, h * 0.16, -lr * 0.3), Vector3(0, -a * 0.25, -lr * 0.35), Vector3(0, -a * 0.75, 0), Vector3(0, -a * 1.02, 0)], [Vector2(lr * 1.3, lr * 1.7), Vector2(lr * 1.75, lr * 2.7), Vector2(lr * 1.35, lr * 1.75), lr * 1.0], 10)
			var knee: Node3D = r._jr("knee_" + sp[0], hip, Vector3(0, -a, 0), Vector3(78, 0, 0))
			L.loft(r, knee, c["skin"], [Vector3.ZERO, Vector3(0, -b * 0.4, -lr * 0.2), Vector3(0, -b, 0)], [lr * 1.05, lr * 0.95, lr * 0.6], 9)
			var ft := Node3D.new()
			ft.position = Vector3(0, -b, 0)
			ft.rotation_degrees = Vector3(-40, 0, 0)
			knee.add_child(ft)
			var rest := h - a * cos(deg_to_rad(38)) - b * cos(deg_to_rad(40))
			L.loft(r, ft, c["skin"], [Vector3.ZERO, Vector3(0, -rest, lr * 0.2)], [lr * 0.65, lr * 0.75], 8)
			_foot(r, ft, c, Vector3(0, -rest, lr * 0.4), lr * 1.15)
			L.spike(r, knee, c["horn"], Vector3(0, -b, -lr * 0.4), Vector3(0, 0.6, -1), lr * 0.3, lr * 1.5)  # 뒤꿈치 가시
		else:
			var a := h * 0.5
			var hip: Node3D = r._jr("leg_" + sp[0], body, Vector3(sx * g * 0.86, hip_y, z), Vector3(un + 24.0, 0, sx * 9.0))
			L.loft(r, hip, c["skin"], [Vector3(-sx * lr * 0.3, lr * 1.1, 0), Vector3(0, -a * 0.2, 0), Vector3(0, -a * 0.7, 0), Vector3(0, -a, 0)], [lr * 1.3, Vector2(lr * 1.6, lr * 1.95), lr * 1.25, lr * 1.0], 10)
			var knee: Node3D = r._jr("knee_" + sp[0], hip, Vector3(0, -a, 0), Vector3(-36, 0, -sx * 9.0))
			var b := (h - a * cos(deg_to_rad(24))) / cos(deg_to_rad(12))
			L.loft(r, knee, c["skin"], [Vector3(0, 0, -lr * 0.1), Vector3(0, -b * 0.35, 0), Vector3(0, -b, 0)], [lr * 1.05, lr * 1.2, lr * 0.75], 9)
			L.spike(r, knee, c["horn"], Vector3(0, 0, -lr * 0.7), Vector3(0, 0.35, -1), lr * 0.42, lr * 2.0)  # 팔꿈치 가시
			var ft := Node3D.new()
			ft.position = Vector3(0, -b, 0)
			ft.rotation_degrees = Vector3(12, 0, 0)
			knee.add_child(ft)
			_foot(r, ft, c, Vector3(0, 0, lr * 0.5), lr * 1.2)


static func _foot(r: Node3D, p: Node3D, c: Dictionary, at: Vector3, lr: float) -> void:
	L.ball(r, p, c["plain"], at, Vector3(lr * 1.05, lr * 0.6, lr * 1.05))
	for i in 4:
		var x := (i - 1.5) * 0.62
		var d := Vector3(x * 0.75, -0.08, 1.0).normalized()
		var tip := at + Vector3(x * lr, 0, lr * 0.4) + d * lr * 1.25
		L.loft(r, p, c["plain"], [at + Vector3(x * lr * 0.8, 0, lr * 0.3), tip + Vector3(0, lr * 0.12, 0), tip + d * lr * 0.2], [lr * 0.42, lr * 0.4, lr * 0.3], 7)
		L.horn(r, p, c["horn"], tip + d * lr * 0.1 + Vector3(0, lr * 0.12, 0), d + Vector3(0, 0.25, 0), Vector3(0, -1.5, 0), lr * 0.3, lr * 1.35, 4)


## 목(들): 첫째는 관절 neck~neck5·head, 나머지는 부채꼴로 벌어져 nk1_0…
static func _necks(r: Node3D, body: Node3D, c: Dictionary, g: float, ln: float) -> void:
	var heads := int(r._d("heads", 1))
	var order := [0.0, -1.0, 1.0, -2.0, 2.0]
	for i in heads:
		var side: float = order[i]
		_neck(r, body, c, g, ln, "" if i == 0 else "nk%d_" % i, side, 1.0 if i == 0 else 0.92 - 0.06 * absf(side))


static func _neck(r: Node3D, body: Node3D, c: Dictionary, g: float, ln: float, pre: String, side: float, k: float) -> void:
	var nl: float = r._d("neck", 24) * k / NECK_N
	var r0: float = r._d("neck_r", g * 0.6) * k
	var r1 := r0 * 0.62
	var parent := body
	var at := Vector3(side * g * 0.42, g * 0.42 - absf(side) * g * 0.12, ln * 0.42 - absf(side) * ln * 0.03)
	var sum: float = -r._d("rise", 9.0)
	for i in NECK_N:
		var bend: float = NECK_BEND[i] + (float(r._d("rise", 9.0)) if i == 0 else 0.0) + (float(r._d("low", 0.0)) if i == 0 else 0.0)
		sum += bend
		var nm := ("neck" if i == 0 else "neck%d" % (i + 1)) if pre == "" else pre + str(i)
		var nd: Node3D = r._jr(nm, parent, at, Vector3(bend, 0, -side * (18.0 if i == 0 else (8.0 if i == 1 else -6.0))))
		var a := lerpf(r0, r1, float(i) / NECK_N)
		var b := lerpf(r0, r1, float(i + 1) / NECK_N)
		L.loft(r, nd, c["skin"], [Vector3(0, -nl * 0.22, 0), Vector3(0, nl * 0.35, 0), Vector3(0, nl * 1.12, 0)], [Vector2(a, a * 1.12), Vector2(a * 0.98, a * 1.08), Vector2(b, b * 1.08)], 11)
		for q in 3:  # 목 앞 배 비늘
			var f := (q + 0.5) / 3.0
			var w := lerpf(a, b, f)
			L.ball(r, nd, c["belly"] if (q + i) % 2 == 0 else c["belly2"], Vector3(0, nl * f, w * 0.5), Vector3(w * 0.66, nl * 0.26, w * 0.72), Vector3(16, 0, 0))
		if pre == "" or i % 2 == 0:
			_ridge(r, nd, c, a * 1.15, func(f: float) -> Vector3: return Vector3(0, nl * (0.2 + f * 0.6), -a * 0.95), 2, 0.8, 0.8, Vector3(0, -0.25, -1.0))
		parent = nd
		at = Vector3(0, nl, 0)
	var head: Node3D = r._jr("head" if pre == "" else pre + "head", parent, at, Vector3(-sum + 12.0, side * 10.0, 0))
	head.scale = Vector3.ONE * k
	_head(r, head, c, "jaw" if pre == "" else pre + "jaw")


## 머리: 넓은 이마·솟은 눈두덩·길고 각진 주둥이·열리는 턱(이빨 두 줄)
static func _head(r: Node3D, head: Node3D, c: Dictionary, jaw_nm: String) -> void:
	var h: float = r._d("head_r", 4.6)
	var sn: float = r._d("snout", 9.0)
	var tooth: Material = r._mat(Color("#efe6cc"))
	var gum: Material = r._mat(Color("#5a1c1e"))
	var glow: Material = r._mat(Color(str(r.look.get("eye_color", "#ffc83a"))), 4)
	var pit: Material = r._mat((c["col"] as Color).darkened(0.62))
	L.loft(r, head, c["plain"], [Vector3(0, 0, -h * 0.75), Vector3(0, h * 0.14, -h * 0.1), Vector3(0, h * 0.12, h * 0.6), Vector3(0, -h * 0.02, h * 0.95 + sn * 0.25), Vector3(0, -h * 0.02, h * 0.95 + sn * 0.7), Vector3(0, -h * 0.1, h * 0.95 + sn)],
		[Vector2(h * 0.62, h * 0.55), Vector2(h * 0.98, h * 0.72), Vector2(h * 0.86, h * 0.62), Vector2(h * 0.56, h * 0.42), Vector2(h * 0.5, h * 0.38), Vector2(h * 0.36, h * 0.24)], 12)
	L.ball(r, head, c["dark"], Vector3(0, h * 0.52, h * 0.5), Vector3(h * 0.34, h * 0.24, h * 0.85), Vector3(10, 0, 0))  # 콧등 판
	for sx: float in [-1.0, 1.0]:
		L.ball(r, head, c["dark"], Vector3(sx * h * 0.55, h * 0.58, h * 0.36), Vector3(h * 0.38, h * 0.22, h * 0.62), Vector3(12, sx * 14.0, sx * -24.0))  # 눈두덩
		L.ball(r, head, pit, Vector3(sx * h * 0.74, h * 0.28, h * 0.52), Vector3(h * 0.24, h * 0.24, h * 0.36))
		L.ball(r, head, glow, Vector3(sx * h * 0.86, h * 0.3, h * 0.6), Vector3(h * 0.17, h * 0.18, h * 0.26))
		L.ball(r, head, c["lite"], Vector3(sx * h * 0.26, h * 0.26, h * 0.86 + sn * 0.86), Vector3(h * 0.2, h * 0.2, h * 0.3))  # 콧구멍 언덕
		L.ball(r, head, pit, Vector3(sx * h * 0.3, h * 0.3, h * 1.06 + sn * 0.86), Vector3(h * 0.09, h * 0.09, h * 0.1))
		for i in 6:  # 윗니
			var f := i / 5.0
			L.spike(r, head, tooth, Vector3(sx * h * lerpf(0.52, 0.3, f), -h * 0.28, h * 0.75 + sn * lerpf(0.1, 0.98, f)), Vector3(sx * 0.12, -1, 0.08), h * 0.09, h * (0.62 if i in [1, 5] else 0.36))
		for i in 3:  # 볼 가시
			L.spike(r, head, c["horn"], Vector3(sx * h * 0.8, -h * (0.05 + i * 0.22), -h * 0.2), Vector3(sx * 0.7, 0.1 - i * 0.25, -1), h * 0.17, h * (1.15 - i * 0.22))
	var jaw: Node3D = r._jr(jaw_nm, head, Vector3(0, -h * 0.3, -h * 0.05), Vector3(9, 0, 0))
	L.loft(r, jaw, c["plain"], [Vector3(0, 0, -h * 0.3), Vector3(0, -h * 0.12, h * 0.5), Vector3(0, -h * 0.12, h + sn * 0.45), Vector3(0, -h * 0.02, h * 0.9 + sn * 0.92)], [Vector2(h * 0.7, h * 0.3), Vector2(h * 0.62, h * 0.3), Vector2(h * 0.4, h * 0.22), Vector2(h * 0.26, h * 0.15)], 10)
	L.ball(r, jaw, gum, Vector3(0, h * 0.1, h * 0.7 + sn * 0.3), Vector3(h * 0.42, h * 0.1, h * 0.4 + sn * 0.46))
	for sx: float in [-1.0, 1.0]:
		for i in 5:
			var f := i / 4.0
			L.spike(r, jaw, tooth, Vector3(sx * h * lerpf(0.46, 0.22, f), h * 0.08, h * 0.65 + sn * lerpf(0.12, 0.88, f)), Vector3(sx * 0.1, 1, 0.05), h * 0.08, h * 0.36)
	L.spike(r, jaw, c["horn"], Vector3(0, -h * 0.3, h * 0.6 + sn * 0.6), Vector3(0, -1, -0.5), h * 0.16, h * 0.8)  # 턱 가시
	_horns(r, head, c, h, sn)


static func _horns(r: Node3D, head: Node3D, c: Dictionary, h: float, sn: float) -> void:
	var hm: Material = c["horn"]
	match str(_an(r).get("horns", "swept")):
		"swept":  # 뒤로 길게 뻗은 두 쌍(붉은 용)
			for sx: float in [-1.0, 1.0]:
				L.horn(r, head, hm, Vector3(sx * h * 0.55, h * 0.6, -h * 0.2), Vector3(sx * 0.45, 0.75, -1), Vector3(-sx * 0.25, 0.5, -0.2), h * 0.36, h * 4.0)
				L.horn(r, head, hm, Vector3(sx * h * 0.78, h * 0.2, -h * 0.3), Vector3(sx * 0.8, 0.1, -1), Vector3(-sx * 0.6, 0.5, 0), h * 0.24, h * 2.2, 5)
		"nose":  # 코끝에 앞으로 선 외뿔과 부챗살 귀(푸른 용)
			L.horn(r, head, hm, Vector3(0, h * 0.25, h * 0.7 + sn * 0.72), Vector3(0, 0.9, 0.75), Vector3(0, 0.6, -0.7), h * 0.4, h * 3.0)
			for sx: float in [-1.0, 1.0]:
				_fan(r, head, c, Vector3(sx * h * 0.75, h * 0.25, -h * 0.25), sx, h * 2.7)
		"hook":  # 관자놀이에서 앞으로 굽은 뿔(검은 용)
			for sx: float in [-1.0, 1.0]:
				L.horn(r, head, hm, Vector3(sx * h * 0.75, h * 0.45, -h * 0.35), Vector3(sx * 1.0, 0.5, -0.5), Vector3(-sx * 1.5, -0.35, 2.6), h * 0.4, h * 4.2, 9)
		"crest":  # 이마에서 목까지 선 볏(초록 용)
			var tops: Array = []
			for i in 6:
				var a := deg_to_rad(18.0 + i * 25.0)
				var root := Vector3(0, h * 0.55, h * (0.5 - i * 0.22))
				var tip := root + Vector3(0, sin(a) * 0.95, -cos(a) if i < 3 else -absf(cos(a)) - 0.3) * h * (1.2 + 1.3 * sin((i + 1) / 7.0 * PI))
				L.spike(r, head, hm, root, tip - root, h * 0.12, (tip - root).length())
				tops.append([root, tip])
			for i in 5:
				L.web(r, head, c["ridge"], tops[i][0], L.scallop(tops[i][1], tops[i + 1][1], tops[i][0], 0.22, 4) + [tops[i + 1][0]])
			for sx: float in [-1.0, 1.0]:
				L.horn(r, head, hm, Vector3(sx * h * 0.6, h * 0.5, -h * 0.3), Vector3(sx * 0.5, 0.35, -1), Vector3(0, 0.6, 0), h * 0.22, h * 2.4, 5)
		"crown":  # 관처럼 빙 둘러 돋은 뿔·고드름(흰 용)
			for i in 7:
				var a := deg_to_rad(-90.0 + i * 30.0)
				L.spike(r, head, hm, Vector3(sin(a) * h * 0.72, h * (0.45 + 0.2 * cos(a)), -h * 0.35), Vector3(sin(a) * 0.9, 0.55 + 0.5 * cos(a), -1.0), h * 0.22, h * (1.5 + 1.1 * cos(a)))
			for sx: float in [-1.0, 1.0]:
				for i in 3:
					L.spike(r, head, hm, Vector3(sx * h * 0.42, -h * 0.35, h * (0.3 + i * 0.35)), Vector3(sx * 0.2, -1, -0.3), h * 0.1, h * (1.1 - i * 0.2))
		"stub":  # 한쪽이 부러진 뿔
			L.horn(r, head, hm, Vector3(-h * 0.55, h * 0.6, -h * 0.2), Vector3(-0.45, 0.8, -1), Vector3(0.1, 0.9, 0), h * 0.36, h * 3.6)
			L.loft(r, head, hm, [Vector3(h * 0.55, h * 0.6, -h * 0.2), Vector3(h * 0.85, h * 1.15, -h * 0.9)], [h * 0.36, h * 0.3], 7)


## 귀 부챗살
static func _fan(r: Node3D, head: Node3D, c: Dictionary, at: Vector3, sx: float, s: float) -> void:
	var tips: Array = []
	for i in 4:
		var a := deg_to_rad(65.0 - i * 38.0)
		var t := at + Vector3(sx * 0.75 * cos(a) + sx * 0.25, sin(a), -0.75) * s * (1.0 - i * 0.1)
		L.spike(r, head, c["horn"], at, t - at, s * 0.05, (t - at).length())
		tips.append(t)
	for i in 3:
		L.web(r, head, c["ridge"], at, L.scallop(tips[i], tips[i + 1], at, 0.25, 4))


static func _tail(r: Node3D, body: Node3D, c: Dictionary, g: float, ln: float) -> void:
	var tl: float = r._d("tail", 42) / TAIL_N
	var parent := body
	var at := Vector3(0, g * 0.12, -ln * 0.5)
	for i in TAIL_N:
		var a := g * 0.66 * pow(1.0 - float(i) / TAIL_N, 0.85) + g * 0.06
		var b := g * 0.66 * pow(1.0 - float(i + 1) / TAIL_N, 0.85) + g * 0.06
		var nd: Node3D = r._jr("tail" if i == 0 else "tail%d" % (i + 1), parent, at, Vector3(-112.0 if i == 0 else [0.0, 4.0, 10.0, 12.0, 8.0, 6.0][i], 0, 0.0 if i < 2 else 9.0))
		L.loft(r, nd, c["skin"], [Vector3(0, -tl * 0.15, 0), Vector3(0, tl * 0.5, 0), Vector3(0, tl * 1.08, 0)], [a, (a + b) * 0.5, b], 10)
		L.ball(r, nd, c["belly"], Vector3(0, tl * 0.5, -a * 0.35), Vector3(a * 0.6, tl * 0.55, a * 0.62))
		_ridge(r, nd, c, a * 1.3, func(f: float) -> Vector3: return Vector3(0, tl * (0.15 + f * 0.6), a * 0.85), 2, 0.85, 0.75, Vector3(0, 0.6, 1.0))
		parent = nd
		at = Vector3(0, tl, 0)
	var e := g * 1.5
	match str(_an(r).get("tail", "spade")):
		"spade":
			for s: float in [-1.0, 1.0]:
				L.web(r, parent, c["ridge"], at, [at + Vector3(0, e * 1.9, 0), at + Vector3(s * e * 0.34, e * 0.95, 0), at + Vector3(s * e * 0.85, e * 0.1, 0), at + Vector3(s * e * 0.22, e * 0.22, 0)], Vector3(s * 0.4, 0, 0))
			L.spike(r, parent, c["horn"], at, Vector3.UP, g * 0.14, e * 1.95)
		"club":
			L.ball(r, parent, c["dark"], at + Vector3(0, e * 0.2, 0), Vector3(e * 0.45, e * 0.6, e * 0.4))
			for i in 8:
				var a := TAU * i / 8.0
				L.spike(r, parent, c["horn"], at + Vector3(0, e * (0.05 + 0.3 * (i % 2)), 0), Vector3(cos(a), 0.35, sin(a)), g * 0.15, e * 0.95)
		"fan":
			var tips: Array = []
			for i in 5:
				var a := deg_to_rad(-64.0 + i * 32.0)
				var t := at + Vector3(sin(a), cos(a), 0) * e * (1.6 if i == 2 else 1.35)
				L.spike(r, parent, c["horn"], at, t - at, g * 0.08, (t - at).length())
				tips.append(t)
			for i in 4:
				L.web(r, parent, c["ridge"], at, L.scallop(tips[i], tips[i + 1], at, 0.25, 4))
		"ice":
			for i in 7:
				var a := TAU * i / 7.0
				L.spike(r, parent, c["horn"], at, Vector3(cos(a) * 0.6, 1.0, sin(a) * 0.6), g * 0.16, e * (1.5 if i % 2 == 0 else 1.0))
		_:
			L.spike(r, parent, c["dark"], at, Vector3.UP, g * 0.1, e * 1.2)


## 날개: 어깨 → 팔꿈치 → 손목 → 손가락 넷. 손목 바깥(hand)은 따로 접힌다. 막은 손가락 사이가 파이고 뼈마다 색이 엇갈린다.
static func _wings(r: Node3D, body: Node3D, c: Dictionary, g: float, ln: float) -> void:
	var s: float = r._d("wing", 40)
	var col := Color(str(r.look.get("wing_color", (c["col"] as Color).darkened(0.12).to_html())))
	var tat := float(_an(r).get("tatter", 0.0))
	var arm: Material = r._mat((c["col"] as Color).darkened(0.12), 8)
	var bone: Material = r._mat((c["col"] as Color).darkened(0.34))
	var webs := [r._mat(col, 0, K.LEATHER), r._mat(col.darkened(0.14), 0, K.LEATHER), r._mat(col.lightened(0.07), 0, K.LEATHER)]
	var vein: Material = r._mat(col.darkened(0.3), 0, K.LEATHER)
	for sx: float in [-1.0, 1.0]:
		var side := "r" if sx < 0 else "l"
		var w: Node3D = r._jr("wing_" + side, body, Vector3(sx * g * 0.5, g * 0.85, ln * 0.2), Vector3(-6, sx * 14.0, sx * 6.0))
		var elbow := Vector3(sx * s * 0.3, s * 0.3, -s * 0.2)
		var wrist := Vector3(sx * s * 0.54, s * 0.62, s * 0.02)
		L.loft(r, w, arm, [Vector3.ZERO, elbow * 0.5 + Vector3(0, s * 0.02, 0), elbow], [g * 0.42, g * 0.36, g * 0.24], 9)
		L.loft(r, w, arm, [elbow, elbow.lerp(wrist, 0.35) + Vector3(sx * s * 0.015, 0, 0), wrist], [g * 0.24, g * 0.27, g * 0.18], 9)
		var hand: Node3D = r._jr("hand_" + side, w, wrist)
		L.ball(r, hand, arm, Vector3.ZERO, Vector3.ONE * g * 0.24)
		L.horn(r, hand, c["horn"], Vector3(0, g * 0.1, 0), Vector3(-sx * 0.2, 1, 0.7), Vector3(0, -0.4, 0.8), g * 0.2, s * 0.16, 5)
		var tips: Array = [Vector3(sx * s * 0.62, s * 0.12, -s * 0.2), Vector3(sx * s * 0.66, -s * 0.36, -s * 0.36), Vector3(sx * s * 0.42, -s * 0.72, -s * 0.52), Vector3(sx * s * 0.1, -s * 0.84, -s * 0.66)]
		for i in 4:
			var t: Vector3 = tips[i]
			var bow := Vector3(sx * s * 0.05, s * 0.07, 0) * (1.0 - i * 0.2)
			L.loft(r, hand, bone, [Vector3.ZERO, t * 0.5 + bow, t], [g * 0.15, g * 0.11, 0.25], 6)
			L.spike(r, hand, c["horn"], t, t, 0.5, s * 0.05)
		for i in 3:
			var edge := L.scallop(tips[i], tips[i + 1], Vector3.ZERO, 0.2 + tat * 0.22, 8)
			if tat > 0.0:  # 해진 막: 가장자리가 들쭉날쭉
				for q in range(1, edge.size() - 1):
					edge[q] = (edge[q] as Vector3) * (1.0 - tat * (0.32 if q % 2 == 0 else 0.0) * (0.6 + 0.4 * sin(q * 2.3 + i)))
			L.web(r, hand, webs[i], Vector3.ZERO, edge, Vector3(sx * (0.35 - i * 0.3), 0.3, 0.1))
			var mid: Vector3 = ((tips[i] as Vector3) + (tips[i + 1] as Vector3)) * 0.36
			L.loft(r, hand, vein, [mid * 0.25, mid], [0.32, 0.12], 5)
		# 팔 안쪽 막: 손목 → 넷째 손가락 끝 → 옆구리 뿌리
		var last: Vector3 = wrist + (tips[3] as Vector3)
		var root := Vector3(sx * g * 0.1, -g * 0.7, -ln * 0.52)
		L.web(r, w, webs[1], elbow, [wrist] + L.scallop(last, root, elbow, 0.22 + tat * 0.2, 8) + [Vector3.ZERO], Vector3(-sx * 0.3, 0.35, 0.15))
		L.web(r, w, webs[2], elbow, [wrist, Vector3(sx * s * 0.2, s * 0.3, s * 0.1), Vector3(0, g * 0.2, g * 0.3)], Vector3(0, 0.3, 0.5))


# ---------- 자세 덧씌우기(beast_moves.frame 다음) ----------

## 목·꼬리 마디가 물결치고 턱이 벌어지고 날개가 접혔다 펴진다. nm·u는 beast_rig.pose와 같다.
static func pose(r: Node3D, nm: String, u: float, aloft: bool) -> void:
	var ph := u * TAU
	var calm := nm in ["idle", "walk", "run"]
	var open := 0.0
	var M: Variant = r.Moves
	match nm:
		"attack", "attack_heavy":
			open = 34.0 * M.bump(u, 0.05, 0.3, 0.46)
		"attack_ranged", "breath":
			open = 8.0 + 30.0 * M.bump(u, 0.2, 0.4, 0.95)
		"cast":
			open = 36.0 * M.bump(u, 0.05, 0.4, 0.95)
		"hit", "hit_heavy":
			open = 18.0 * M.bump(u, 0.0, 0.3, 0.9)
	_add(r, "jaw", open)
	var reach := 0.0  # 목을 앞으로 뻗음(물기·숨결) / 뒤로 젖힘
	if nm in ["attack", "attack_heavy"]:
		reach = 22.0 * M.bump(u, 0.22, 0.42, 0.95) - 12.0 * M.bump(u, 0.0, 0.24, 0.4)
	elif nm in ["breath", "attack_ranged"]:
		reach = 20.0 * M.bump(u, 0.28, 0.4, 0.95) - 14.0 * M.bump(u, 0.0, 0.26, 0.36)
	for i in range(2, NECK_N + 1):
		_add(r, "neck%d" % i, (reach if i < 5 else -reach * 1.6) * 0.55 + (sin(ph - i * 0.7) * 1.6 if calm else 0.0), 0, sin(ph - i * 0.6) * (2.2 if calm else 0.8))
	if reach != 0.0:
		_add(r, "head", -reach * 0.8)
	for k in range(1, 5):  # 곁머리: 저마다 다른 박자, 공격은 하나씩 엇갈려 문다
		if not r.j.has("nk%d_0" % k):
			break
		var p2 := ph + k * 1.7
		for i in NECK_N:
			_add(r, "nk%d_%d" % [k, i], sin(p2 - i * 0.7) * 3.0 + (reach * 0.6 if i in [1, 2] else 0.0), 0, sin(p2 * 1.0 - i) * 3.0)
		_add(r, "nk%d_jaw" % k, open if k % 2 == 1 else open * 0.4 + 6.0 + 5.0 * sin(p2))
	for i in range(3, TAIL_N + 1):
		_add(r, "tail%d" % i, 0, 0, sin(ph - i * 0.75) * (7.0 if calm else 10.0))
	var fold := 0.0 if aloft else 16.0 + 3.0 * sin(ph)
	if nm in ["cast", "breath", "attack_heavy"]:
		fold -= 34.0 * M.bump(u, 0.0, 0.4, 1.0)  # 위협: 날개를 활짝
	elif nm in ["down", "down_fly"]:
		fold = -10.0 * u + 16.0
	for sx: float in [-1.0, 1.0]:
		var s := "r" if sx < 0 else "l"
		_add(r, "wing_" + s, 0, sx * fold * 1.5, -sx * fold * 0.2)
		_add(r, "hand_" + s, 0, sx * fold * 2.0, 0)


static func _add(r: Node3D, nm: String, x: float, y := 0.0, z := 0.0) -> void:
	if r.j.has(nm):
		r.j[nm].rotation += Vector3(deg_to_rad(x), deg_to_rad(y), deg_to_rad(z))

extends RefCounted
## 머리·손·발·망토 모형(2026-12-25): 디자인 부품(gear_designs.json) base(바탕 모양) + deco("+"로 잇는 덧부품)대로 관절에 짓는다.
## 덧부품은 모두 바탕에 붙어 자란다(떠 있는 볼 가리개·깃털·금 가시 없음). 디자인 없는 차림(몬스터·기본 장갑)은 gear_design.worn_from_look이 바탕 줄을 준다.
## 머리 좌표: 머리 공 가운데 = 원점, 반지름 6으로 환산(얼굴 +z, 눈 높이 y ≈ 0.6). 어휘·원칙: docs/art/GEAR_DESIGN.md

const Kit := preload("res://scenes/battle/gear_kit.gd")
const Suit := preload("res://scenes/battle/gear_suit.gd")
const Armor := preload("res://scenes/battle/doll_armor.gd")
const Cloth := preload("res://scenes/battle/doll_cloth.gd")
const Design := preload("res://scripts/rules/gear_design.gd")
enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }
const KIND := {"cloth": K.CLOTH, "leather": K.LEATHER, "metal": K.METAL, "wood": K.WOOD, "skin": K.SKIN, "fur": K.HAIR}
const PAT := {"": 0, "chain": 1, "scale": 2, "studs": 3, "quilt": 5, "bands": 6, "fold": 7}
const SIDES := {"r": -1.0, "l": 1.0}


static func mats(r: Node3D, d: Dictionary) -> Dictionary:
	var c: Dictionary = d.get("c", {})
	var kind: int = KIND.get(str(d.get("mk", "leather")), K.LEATHER)
	var pat: int = PAT.get(str(d.get("pat", "")), 0)
	var main := Design.color(str(c.get("main", "leather")))
	var c2 := Design.color(str(c.get("c2", c.get("main", "leather"))))
	var trim := Design.color(str(c.get("trim", "iron")))
	var ck: int = KIND.get(str(d.get("ck", "cloth")), K.CLOTH)
	var tk: int = KIND.get(str(d.get("tk", "metal")), K.METAL)
	return {"kind": kind, "main_c": main, "c2_c": c2, "trim_c": trim, "ck": ck,
		"main": r._mat(main, pat, kind), "plain": r._mat(main, 0, kind), "lite": r._mat(main.lightened(0.1), 0, kind), "shade": r._mat(main.darkened(0.22), 0, kind),
		"c2": r._mat(c2, 0, ck), "c2d": r._mat(c2.darkened(0.2), 0, ck), "trim": r._mat(trim, 0, tk),
		"gem": r._mat(Design.color(str(c.get("gem", "iron"))), 0, K.METAL), "glow": r._mat(Design.color(str(c.get("glow", c.get("gem", "amber")))), 4),
		"bone": r._mat(Design.color(str(c.get("bone", "bone"))), 0, K.SKIN), "fur": r._mat(Design.color(str(c.get("fur", "ash"))), 0, K.HAIR),
		"strap": r._mat(Color("#3a2a1e"), 0, K.LEATHER), "hole": r._mat(Color("#141018"), 4), "sole": r._mat(main.darkened(0.55), 0, K.LEATHER)}


static func _dome(r: Node3D, g: Node3D, rad: float, mt: Material, pos: Vector3, rot := Vector3.ZERO, scl := Vector3.ONE, seg := 12) -> void:
	var hm := SphereMesh.new()
	hm.radius = rad
	hm.height = rad
	hm.is_hemisphere = true
	hm.radial_segments = seg
	hm.rings = 5
	r._mesh(g, hm, mt, pos, rot, scl)


# ---------- 머리 ----------

static func head(r: Node3D, d: Dictionary, hr: float) -> void:
	var g := Node3D.new()
	g.position = Vector3(0, hr, 0)
	g.scale = Vector3.ONE * hr / 6.0
	r.j["head"].add_child(g)
	var m := mats(r, d)
	var tilt := Vector3(-22, 0, 0)  # 이마를 드러내고 뒤통수를 덮는 기울기
	match str(d.get("base", "half")):
		"cap":  # 덧댄 가죽 모자: 솔기 띠 + 귀덮개 + 턱끈
			_dome(r, g, 6.6, m["main"], Vector3(0, 0.9, -0.4), tilt)
			Armor.ring(r, g, 6.7, 6.8, 1.4, m["shade"], Vector3(0, 1.1, -0.4), tilt, Vector3.ONE, 14)
			for a: float in [0.0, 60.0, 120.0]:
				Kit.ring(r, g, Vector3(0, 0.9, -0.4), 6.6, 0.8, m["shade"], Vector3(90, a, 0))
			_ears(r, g, m["main"], 5.0)
		"skull":  # 천 납작모(성직자·학자)
			_dome(r, g, 6.5, m["main"], Vector3(0, 1.5, -0.5), tilt, Vector3(1, 0.9, 1))
			Armor.ring(r, g, 6.5, 6.6, 1.2, m["trim"], Vector3(0, 1.6, -0.5), tilt, Vector3.ONE, 14)
		"scholar":  # 네모판 학사모
			_dome(r, g, 6.5, m["main"], Vector3(0, 1.2, -0.4), Vector3(-14, 0, 0))
			Armor.ring(r, g, 6.6, 6.6, 1.6, m["c2"], Vector3(0, 1.6, -0.4), Vector3(-14, 0, 0), Vector3.ONE, 14)
			r._box(g, Vector3(12.4, 1.0, 12.4), m["main"], Vector3(0, 7.6, -1.6), Vector3(-14, 45, 0))
			Kit.seg(r, g, Vector3(0, 8.2, -1.6), Vector3(-6.6, 7.4, 1.0), 0.4, 0.4, m["trim"])
			Kit.rod(r, _at(g, Vector3(-6.7, 7.4, 1.0)), -4.2, 0.2, 0.9, 0.4, m["trim"])
		"half":  # 쇠 반투구: 판 이음 + 테
			Armor.facet_ball(r, g, 6.7, m["main"], Vector3(0, 0.9, -0.4), Vector3(1, 1, 1), 10, 5, true)
			Armor.ring(r, g, 6.9, 7.1, 1.5, m["trim"], Vector3(0, 1.7, -0.3), Vector3(-12, 0, 0), Vector3.ONE, 14)
		"kettle":  # 챙 넓은 쇠모자
			Armor.facet_ball(r, g, 6.6, m["main"], Vector3(0, 1.6, -0.3), Vector3(1, 0.95, 1), 10, 5, true)
			Armor.ring(r, g, 6.4, 9.6, 1.8, m["plain"], Vector3(0, 2.1, -0.3), Vector3(-6, 0, 0), Vector3.ONE, 14)
			Armor.ring(r, g, 9.6, 9.7, 0.7, m["trim"], Vector3(0, 1.2, -0.3), Vector3(-6, 0, 0), Vector3.ONE, 14)
		"spangen":  # 뾰족한 띠 투구
			_dome(r, g, 6.7, m["main"], Vector3(0, 1.2, -0.3), Vector3(-10, 0, 0), Vector3(1, 1.28, 1), 8)
			Armor.ring(r, g, 6.9, 7.0, 1.7, m["trim"], Vector3(0, 1.8, -0.3), Vector3(-10, 0, 0), Vector3.ONE, 14)
			r._box(g, Vector3(1.5, 8.0, 0.8), m["trim"], Vector3(0, 5.8, 5.0), Vector3(-46, 0, 0))
			r._ball(g, 1.1, m["trim"], Vector3(0, 9.6, -1.6))
		"sallet":  # 뒤가 길게 빠진 투구 + 들린 얼굴 가리개
			Armor.facet_ball(r, g, 6.9, m["main"], Vector3(0, 0.6, -0.3), Vector3(1, 1.02, 1.06), 10, 5, true)
			Suit.drape(r, g, 6.9, 8.4, 5.0, 66, 294, "tail", 2.4, m["main"], Vector3(0, -1.6, -0.5))
			r._box(g, Vector3(10.6, 1.4, 1.2), m["trim"], Vector3(0, 3.0, 5.9), Vector3(-16, 0, 0))
		"barbute":  # T자 틈 통투구
			_dome(r, g, 6.9, m["main"], Vector3(0, 0.8, -0.4), Vector3(-26, 0, 0), Vector3(1, 1.08, 1.03), 10)
			Suit.drape(r, g, 6.9, 6.3, 7.6, 30, 330, "", 0, m["main"], Vector3(0, -2.6, -0.2), Vector3(1, 1, 1.03))
			for s: float in [-1.0, 1.0]:
				r._box(g, Vector3(0.9, 8.4, 0.9), m["trim"], Vector3(s * 3.9, -1.4, 5.6), Vector3(-4, 0, 0))
			r._box(g, Vector3(8.6, 1.1, 0.9), m["trim"], Vector3(0, 4.6, 5.3), Vector3(-26, 0, 0))
		"bascinet":  # 뾰족 투구 + 사슬 목가리개
			_dome(r, g, 6.8, m["main"], Vector3(0, 0.7, -0.4), Vector3(-14, 0, 0), Vector3(1, 1.34, 1.02), 10)
			Suit.drape(r, g, 6.5, 8.2, 6.6, 34, 326, "", 0, r._mat(m["c2_c"], 1, K.METAL), Vector3(0, -3.6, -0.2))
			Armor.ring(r, g, 6.9, 7.0, 1.2, m["trim"], Vector3(0, 1.0, -0.3), Vector3(-14, 0, 0), Vector3.ONE, 14)
		"great":  # 통투구: 각진 통 + 눈 틈
			Armor.ring(r, g, 6.9, 7.0, 7.6, m["main"], Vector3(0, 2.0, 0), Vector3.ZERO, Vector3(1, 1, 1.05), 8)
			Armor.ring(r, g, 7.0, 5.2, 4.6, m["shade"], Vector3(0, -3.8, 0.3), Vector3.ZERO, Vector3(1, 1, 1.1), 8)
			Armor.facet_ball(r, g, 6.9, m["lite"], Vector3(0, 5.6, 0), Vector3(1, 0.42, 1.05), 8, 3, true)
			r._box(g, Vector3(9.4, 1.3, 1.0), m["hole"], Vector3(0, 0.9, 6.7))
			r._box(g, Vector3(1.3, 9.4, 0.8), m["trim"], Vector3(0, -0.6, 7.2))
			r._box(g, Vector3(10.4, 1.0, 0.8), m["trim"], Vector3(0, 2.2, 6.9))
		"burgonet":  # 앞챙·볏·볼판
			Armor.facet_ball(r, g, 6.8, m["main"], Vector3(0, 0.9, -0.4), Vector3(1, 1.02, 1.05), 10, 5, true)
			_comb(r, g, m["plain"], 1.6)
			Kit.plate(r, _at(g, Vector3(0, 3.0, 5.2), Vector3(-68, 0, 0)), Kit.pts([-5.2, 0, 5.2, 0, 3.4, 3.4, 0, 4.4, -3.4, 3.4]), m["trim"], 0.9)
			_ears(r, g, m["plain"], 6.0)
			Suit.drape(r, g, 6.6, 7.8, 2.6, 80, 280, "", 0, m["shade"], Vector3(0, -2.6, -0.4))
		"ribcage":  # 뼈를 엮은 투구
			_dome(r, g, 6.4, m["c2"], Vector3(0, 0.9, -0.4), tilt)
			r._box(g, Vector3(1.8, 1.4, 11.0), m["bone"], Vector3(0, 7.2, -1.2), Vector3(12, 0, 0))
			for k in 3:
				Kit.ring(r, g, Vector3(0, 0.6, 1.8 - k * 3.0), 6.9 - absf(k - 1) * 0.3, 1.3, m["bone"], Vector3(90, 0, 0))
			Armor.ring(r, g, 6.8, 7.0, 1.2, m["bone"], Vector3(0, 1.3, -0.4), tilt, Vector3.ONE, 14)
		"hood", "cowl":  # 두건: 얼굴 둘레 단 + 뒤로 처진 자루
			var deep := str(d["base"]) == "cowl"
			_dome(r, g, 7.3, m["main"], Vector3(0, 0.2, -1.0), Vector3(-34, 0, 0), Vector3(1, 1.04, 1.04), 12)
			Suit.drape(r, g, 7.2, 6.6, 7.0, 46 if deep else 58, 314 if deep else 302, "", 0, m["main"], Vector3(0, -2.4, -0.7))
			for s: float in [-1.0, 1.0]:
				Kit.seg(r, g, Vector3(s * 5.1, -5.4, 3.6), Vector3(s * 5.5, 0.8, 4.4 if deep else 3.4), 0.85, 0.85, m["trim"])
				Kit.seg(r, g, Vector3(s * 5.5, 0.8, 4.4 if deep else 3.4), Vector3(s * 3.0, 5.0, 4.6 if deep else 3.4), 0.85, 0.85, m["trim"])
			Kit.seg(r, g, Vector3(-3.2, 5.0, 4.6 if deep else 3.4), Vector3(3.2, 5.0, 4.6 if deep else 3.4), 0.85, 0.85, m["trim"])
			if deep:  # 눈 위까지 내려온 앞자락 + 그늘
				Kit.plate(r, _at(g, Vector3(0, 5.0, 4.4), Vector3(28, 0, 0)), Kit.pts([-4.6, 0.8, 4.6, 0.8, 3.2, -2.0, 0, -3.6, -3.2, -2.0]), m["main"], 0.9)
			Kit.spike(r, g, Vector3(0, 3.4, -5.6), Vector3(0, -0.2, -1), 3.6, 5.2, m["plain"])
		"wizard":  # 챙 넓은 뾰족모자(끝이 뒤로 꺾임)
			Armor.ring(r, g, 9.0, 9.6, 1.0, m["main"], Vector3(0, 3.6, -0.3), Vector3(-10, 0, 0), Vector3.ONE, 16)
			Armor.ring(r, g, 4.0, 6.2, 6.2, m["main"], Vector3(0, 6.6, -0.9), Vector3(-10, 0, 0), Vector3.ONE, 12)
			Armor.ring(r, g, 6.3, 6.5, 1.8, m["c2"], Vector3(0, 4.5, -0.5), Vector3(-10, 0, 0), Vector3.ONE, 14)
			Kit.bend(r, g, [[0.0, 9.0, 3.8], [1.4, 12.4, 2.6], [4.4, 14.0, 1.4], [6.6, 13.2, 0.4]], m["plain"], -1.8)
		"cavalier":  # 한쪽을 접은 깃털 모자
			Armor.ring(r, g, 9.2, 9.8, 1.0, m["main"], Vector3(0.6, 3.6, -0.3), Vector3(-10, 0, 9), Vector3.ONE, 16)
			r._ball(g, 6.2, m["main"], Vector3(0, 5.2, -0.7), Vector3(1, 0.74, 1))
			Armor.ring(r, g, 6.3, 6.5, 1.8, m["c2"], Vector3(0, 4.6, -0.5), Vector3(-10, 0, 6), Vector3.ONE, 14)
			Kit.plate(r, _at(g, Vector3(6.4, 5.4, -0.4), Vector3(0, 80, 0)), Kit.pts([-5.2, -1.4, 5.2, -1.4, 4.0, 2.8, 0, 4.2, -4.0, 2.8]), m["plain"], 0.8)
		"straw":  # 넓은 갓
			_dome(r, g, 10.4, m["main"], Vector3(0, 2.6, -0.4), Vector3(-6, 0, 0), Vector3(1, 0.62, 1), 14)
			for k in 3:
				Armor.ring(r, g, 9.8 - k * 3.0, 10.0 - k * 3.0, 0.6, m["trim"], Vector3(0, 4.3 + k * 1.9 - k * k * 0.2, -0.5), Vector3(-6, 0, 0), Vector3.ONE, 14)
		"mushroom":  # 버섯 갓
			_dome(r, g, 9.4, m["main"], Vector3(0, 2.4, -0.4), Vector3(-6, 0, 0), Vector3(1, 0.8, 1), 14)
			Armor.ring(r, g, 9.2, 6.4, 1.6, m["trim"], Vector3(0, 1.8, -0.3), Vector3(-6, 0, 0), Vector3.ONE, 14)
			for e: Array in [[0.0, 38.0, 1.9], [80.0, 52.0, 1.5], [200.0, 44.0, 1.8], [300.0, 58.0, 1.3], [140.0, 70.0, 1.4]]:
				var a := deg_to_rad(e[0])
				var b := deg_to_rad(e[1])
				r._ball(g, e[2], m["c2"], Vector3(sin(a) * cos(b) * 9.0, 2.6 + sin(b) * 7.2, cos(a) * cos(b) * 9.0 - 0.4), Vector3(1, 0.6, 1))
		"band":  # 이마띠
			_hoop(r, g, 6.5, 2.2, m["main"], Vector3(0, 2.6, -0.1), Vector3(-8, 0, 0))
			for s: float in [-1.0, 1.0]:
				_hoop(r, g, 6.6, 0.6, m["trim"], Vector3(0, 2.6 + s * 1.1, -0.1), Vector3(-8, 0, 0))
		"circlet":  # 가는 관
			_hoop(r, g, 6.6, 1.1, m["main"], Vector3(0, 2.8, -0.1), Vector3(-8, 0, 0))
		"diadem":  # 앞이 솟은 관
			_hoop(r, g, 6.6, 1.4, m["main"], Vector3(0, 2.8, -0.1), Vector3(-8, 0, 0))
			for k in 5:
				var a2 := (k - 2) * 24.0
				var h: float = [2.4, 4.0, 6.2, 4.0, 2.4][k]
				var n := _at(g, Vector3(sin(deg_to_rad(a2)) * 6.5, 3.6, cos(deg_to_rad(a2)) * 6.5), Vector3(0, a2, 0))
				Kit.plate(r, n, Kit.pts([-1.5, 0, 1.5, 0, 0.9, h * 0.55, 0, h, -0.9, h * 0.55]), m["main"], 0.8)
				r._ball(n, 0.8 if k != 2 else 1.2, m["gem"], Vector3(0, h * 0.32, 0.5))
		"crown":  # 둘레가 고른 왕관
			_hoop(r, g, 6.7, 2.2, m["main"], Vector3(0, 3.2, -0.1), Vector3(-6, 0, 0))
			for k in 8:
				var a3 := TAU * k / 8.0
				var n2 := _at(g, Vector3(sin(a3) * 6.6, 4.0, cos(a3) * 6.5), Vector3(0, rad_to_deg(a3), 0))
				Kit.plate(r, n2, Kit.pts([-1.5, 0, 1.5, 0, 0.5, 2.6 if k % 2 == 0 else 1.6, -0.5, 2.6 if k % 2 == 0 else 1.6]), m["main"], 0.8)
		"bonecrown":  # 갈비·이빨을 둘러 세운 관
			_hoop(r, g, 6.7, 1.6, m["c2"], Vector3(0, 2.8, -0.1), Vector3(-8, 0, 0))
			for k in 9:
				var a4 := TAU * k / 9.0
				Kit.spike(r, g, Vector3(sin(a4) * 6.7, 2.4, cos(a4) * 6.6), Vector3(sin(a4) * 0.2, 1, cos(a4) * 0.2), 1.1, 5.0 if k % 3 == 0 else 3.2, m["bone"])
		"flamecrown":  # 불꽃 모양으로 오려 낸 판 관
			_hoop(r, g, 6.7, 1.3, m["trim"], Vector3(0, 2.6, -0.1), Vector3(-8, 0, 0))
			for k in 7:
				var a5 := (k - 3) * 28.0
				var n3 := _at(g, Vector3(sin(deg_to_rad(a5)) * 6.6, 3.0, cos(deg_to_rad(a5)) * 6.5), Vector3(0, a5, 0))
				var h2: float = 5.6 - absf(k - 3) * 0.9
				Kit.plate(r, n3, Kit.pts([-1.6, 0, 1.6, 0, 1.7, h2 * 0.4, 0.7, h2 * 0.55, 1.0, h2, -0.8, h2 * 0.6, -1.7, h2 * 0.35]), m["main"] if k % 2 == 1 else m["c2"], 0.8)
		"mask":  # 온 얼굴 가면
			_face(r, g, m["main"], d, m)
		"halfmask":  # 눈 둘레만
			for s: float in [-1.0, 1.0]:
				Kit.plate(r, _at(g, Vector3(0, 0.6, 5.7), Vector3(0, s * 14.0, 0)), Kit.moved(Kit.pts([0, -1.2, 2.2, -1.8, 4.8, -0.6, 6.2, 2.4, 3.0, 2.2, 0, 1.6]), Vector2.ZERO, 1.0, s < 0), m["main"], 0.9)
				r._box(g, Vector3(1.8, 1.0, 0.8), m["glow"] if d.has("glow_eyes") else m["hole"], Vector3(s * 2.3, 0.6, 6.4))
			Armor.ring(r, g, 6.4, 6.4, 0.9, m["strap"], Vector3(0, 1.4, -0.1), Vector3.ZERO, Vector3.ONE, 14)
		"breather":  # 방독면: 둥근 유리 눈 + 약초 통
			_face(r, g, m["main"], {"noeyes": 1}, m)
			for s: float in [-1.0, 1.0]:
				Kit.ring(r, g, Vector3(s * 2.4, 0.8, 6.0), 1.7, 0.9, m["trim"])
				r._ball(g, 1.5, m["glow"], Vector3(s * 2.4, 0.8, 5.8), Vector3(1, 1, 0.5))
			Kit.seg(r, g, Vector3(0, -2.4, 5.4), Vector3(0, -4.2, 9.4), 2.2, 1.9, m["trim"])
			Kit.seg(r, g, Vector3(0, -4.2, 9.4), Vector3(0, -4.5, 10.0), 1.4, 1.4, m["hole"])
			Armor.ring(r, g, 6.5, 6.5, 1.0, m["strap"], Vector3(0, 2.4, -0.1), Vector3(-8, 0, 0), Vector3.ONE, 14)
	for e: String in str(d.get("deco", "")).split("+", false):
		_head_deco(r, g, d, m, e)


## 속이 빈 띠(높이 h) — 관·이마띠는 정수리가 뚫려 있다
static func _hoop(r: Node3D, g: Node3D, rad: float, h: float, mt: Material, pos: Vector3, rot: Vector3) -> void:
	Kit.ring(r, g, pos, rad, 0.9, mt, rot, Vector3(1, h / 0.9, 1))


static func _at(g: Node3D, pos: Vector3, rot := Vector3.ZERO) -> Node3D:
	var n := Node3D.new()
	n.position = pos
	n.rotation_degrees = rot
	g.add_child(n)
	return n


## 볼을 감싸는 판(투구 옆에서 이어 내려온다)
static func _ears(r: Node3D, g: Node3D, mt: Material, h: float) -> void:
	for s: float in [-1.0, 1.0]:
		var n := _at(g, Vector3(s * 5.9, 1.8, 1.0), Vector3(0, s * 72.0, 0))
		Kit.plate(r, n, Kit.moved(Kit.pts([-2.6, 0, 2.8, 0, 2.2, -h * 0.6, 0.6, -h, -1.0, -h * 0.8]), Vector2.ZERO, 1.0, s > 0), mt, 1.0)


static func _comb(r: Node3D, g: Node3D, mt: Material, h: float) -> void:
	var n := _at(g, Vector3(0, 0.9, -0.4), Vector3(0, 90, 0))
	var a := PackedVector2Array()
	for i in 11:
		var t := deg_to_rad(lerpf(35.0, 165.0, i / 10.0))
		a.append(Vector2(-cos(t), sin(t)) * (6.6 + h * sin(PI * i / 10.0)))
	for i in 11:
		var t2 := deg_to_rad(lerpf(165.0, 35.0, i / 10.0))
		a.append(Vector2(-cos(t2), sin(t2)) * 6.0)
	Kit.plate(r, n, a, mt, 1.0)


static func _face(r: Node3D, g: Node3D, mt: Material, d: Dictionary, m: Dictionary) -> void:
	r._ball(g, 5.7, mt, Vector3(0, -0.7, 2.2), Vector3(0.98, 1.06, 0.72))
	r._box(g, Vector3(1.2, 2.8, 1.2), m["lite"], Vector3(0, -0.8, 6.1), Vector3(-10, 0, 0))
	if not d.has("noeyes"):
		for s: float in [-1.0, 1.0]:
			r._box(g, Vector3(2.0, 1.1, 0.9), m["glow"] if d.has("glow_eyes") else m["hole"], Vector3(s * 2.3, 0.7, 5.8), Vector3(0, s * 14.0, -s * 6.0))
			r._box(g, Vector3(2.6, 0.7, 1.0), m["shade"], Vector3(s * 2.4, 1.9, 5.8), Vector3(0, s * 14.0, s * float(d.get("brow", 8.0))))
	Armor.ring(r, g, 6.4, 6.4, 0.9, m["strap"], Vector3(0, 1.6, -0.1), Vector3.ZERO, Vector3.ONE, 14)


static func _head_deco(r: Node3D, g: Node3D, _d: Dictionary, m: Dictionary, kind: String) -> void:
	match kind:
		"nose":
			r._box(g, Vector3(1.4, 5.0, 0.9), m["trim"], Vector3(0, 0.0, 6.7), Vector3(4, 0, 0))
		"goggles":  # 눈 둘레 테
			for s: float in [-1.0, 1.0]:
				Kit.ring(r, g, Vector3(s * 2.3, 0.6, 6.3), 1.7, 0.8, m["trim"], Vector3(90, 0, 0), Vector3(1, 1, 0.8))
			r._box(g, Vector3(1.4, 4.0, 0.9), m["trim"], Vector3(0, -1.0, 6.7))
		"cheeks":
			_ears(r, g, m["plain"], 6.6)
		"visor":  # 입·턱 가리개
			Suit.drape(r, g, 6.7, 5.6, 5.0, -62, 62, "", 0, m["shade"], Vector3(0, -3.4, 0.4))
			for k in 3:
				r._box(g, Vector3(0.7, 2.6, 0.6), m["hole"], Vector3((k - 1) * 1.7, -3.4, 7.0 - absf(k - 1) * 0.3))
		"visor_full":  # 눈 틈을 낸 얼굴 판
			Suit.drape(r, g, 6.9, 6.0, 8.6, -66, 66, "", 0, m["shade"], Vector3(0, -1.2, 0.3))
			r._box(g, Vector3(8.2, 1.2, 0.9), m["hole"], Vector3(0, 0.9, 6.9))
			r._box(g, Vector3(1.0, 7.4, 0.8), m["trim"], Vector3(0, -1.6, 7.3))
		"snout":  # 앞으로 나온 얼굴 가리개
			Kit.spike(r, g, Vector3(0, -1.0, 2.8), Vector3(0, -0.12, 1), 5.4, 7.6, m["plain"])
			r._box(g, Vector3(7.8, 1.1, 0.9), m["hole"], Vector3(0, 1.9, 6.1))
		"comb":
			_comb(r, g, m["trim"], 1.8)
		"fan":  # 부채꼴로 접은 볏(옆에서 넓다)
			var n := _at(g, Vector3(0, 5.6, -0.8), Vector3(0, 90, 0))
			for k in 6:
				var a := deg_to_rad(-62.0 + k * 25.0)
				Kit.plate(r, n, _turn(Kit.pts([-0.9, 0, 0.9, 0, 1.4, 5.2, 0, 6.2, -1.4, 5.2]), a), m["c2"] if k % 2 == 0 else m["trim"], 0.9, 0.12 * k)
		"tail":  # 정수리에서 뒤로 흘러내린 말총
			Kit.rod(r, g, 6.6, 9.0, 1.2, 0.9, m["trim"])
			Kit.seg(r, g, Vector3(0, 8.8, -0.2), Vector3(0, 9.2, -4.4), 1.2, 1.9, m["c2"])
			Kit.seg(r, g, Vector3(0, 9.2, -4.4), Vector3(0, 3.4, -8.4), 1.9, 1.7, m["c2"])
			Kit.seg(r, g, Vector3(0, 3.4, -8.4), Vector3(0, -3.4, -8.8), 1.7, 0.4, m["c2d"])
		"brush":  # 가로지른 솔 볏(지휘관)
			for k in 7:
				var a2 := deg_to_rad((k - 3) * 22.0)
				Kit.seg(r, g, Vector3(sin(a2) * 6.4, 0.9 + cos(a2) * 6.4, -0.8), Vector3(sin(a2) * 9.4, 0.9 + cos(a2) * 9.4, -1.1), 1.4, 1.5, m["c2"] if k % 2 == 0 else m["c2d"])
		"feather":  # 모자 띠에 꽂은 긴 깃 하나
			Kit.bend(r, g, [[5.6, 4.8, 0.5], [7.4, 8.4, 1.5], [6.6, 11.6, 1.2], [4.2, 13.0, 0.3]], m["c2"], -2.0)
			Kit.bend(r, g, [[5.6, 4.8, 0.35], [7.4, 8.4, 0.35], [6.6, 11.6, 0.3]], m["trim"], -0.8)
		"feathers":  # 뒤통수에 꽂은 깃 셋
			for k in 3:
				var n2 := _at(g, Vector3((k - 1) * 2.0, 3.6, -6.2), Vector3(-30, 0, -(k - 1) * 20.0))
				Kit.plate(r, n2, Kit.pts([-0.8, 0, 0.8, 0, 1.4, 4.4, 0, 7.8, -1.4, 4.4]), m["c2"] if k != 1 else m["trim"], 0.7)
		"bull":  # 옆에서 앞으로 굽은 굵은 뿔
			for s: float in [-1.0, 1.0]:
				Armor.ring(r, g, 1.9, 2.1, 1.2, m["trim"], Vector3(s * 6.6, 3.0, 0), Vector3(0, 0, -s * 78.0), Vector3.ONE, 8)
				Kit.seg(r, g, Vector3(s * 6.4, 3.0, 0), Vector3(s * 9.8, 4.4, 0.6), 1.8, 1.5, m["bone"])
				Kit.seg(r, g, Vector3(s * 9.8, 4.4, 0.6), Vector3(s * 11.2, 8.0, 1.6), 1.5, 0.9, m["bone"])
				Kit.seg(r, g, Vector3(s * 11.2, 8.0, 1.6), Vector3(s * 10.4, 10.8, 2.6), 0.9, 0.15, m["bone"])
		"ram":  # 귀 뒤로 말린 뿔
			for s: float in [-1.0, 1.0]:
				var prev := Vector3(s * 5.4, 5.0, -1.2)
				for k in 7:
					var a3 := deg_to_rad(100.0 + k * 46.0)
					var rr := 3.8 - k * 0.24
					var p := Vector3(s * (7.0 + k * 0.22), 2.2 + sin(a3) * rr, -1.8 + cos(a3) * rr)
					Kit.seg(r, g, prev, p, 1.8 - k * 0.2, 1.65 - k * 0.2, m["bone"] if k % 2 == 0 else m["c2"])
					prev = p
		"brow_horns":  # 이마의 짧은 뿔 둘
			for s: float in [-1.0, 1.0]:
				Kit.seg(r, g, Vector3(s * 3.0, 5.0, 4.0), Vector3(s * 3.8, 7.8, 4.6), 1.1, 0.8, m["bone"])
				Kit.seg(r, g, Vector3(s * 3.8, 7.8, 4.6), Vector3(s * 3.2, 10.0, 3.6), 0.8, 0.1, m["bone"])
		"thorn_comb":  # 정수리 줄기에 난 뼈 돌기
			for k in 4:
				var a4 := deg_to_rad(60.0 - k * 32.0)
				Kit.spike(r, g, Vector3(0, 0.8 + cos(a4) * 6.6, sin(a4) * 6.6 - 0.4), Vector3(0, cos(a4), sin(a4) - 0.5), 1.3, 3.0 + (1.2 if k == 1 else 0.0), m["bone"])
		"wing_sides":  # 투구 옆판에 붙은 깃 돋을새김(뒤로 눕는다)
			for s: float in [-1.0, 1.0]:
				var n3 := _at(g, Vector3(s * 7.0, 1.6, -0.6), Vector3(0, s * 90.0, 0))
				for k in 3:
					Kit.plate(r, n3, Kit.moved(Kit.pts([1.6, -0.6 + k * 1.3, 2.0, 1.0 + k * 1.3, -4.8 - k * 0.8, 2.4 + k * 1.4, -3.4 - k * 0.4, 0.4 + k * 1.3]), Vector2.ZERO, 0.86, s > 0), m["trim"] if k % 2 == 0 else m["lite"], 1.7, 0.3 * k - 0.5)
		"gem":
			_brow_node(r, g, m)
			Kit.gem(r, g, 1.4, m["gem"], Vector3(0, 3.7, 6.7))
		"eye":  # 이마의 눈
			r._ball(g, 1.9, m["bone"], Vector3(0, 3.7, 6.0), Vector3(1.3, 0.8, 0.5))
			r._ball(g, 1.0, m["glow"], Vector3(0, 3.7, 6.7), Vector3(1, 1, 0.5))
			Kit.ring(r, g, Vector3(0, 3.7, 6.2), 2.2, 0.7, m["trim"], Vector3(90, 0, 0), Vector3(1.2, 1, 0.8))
		"spark":  # 이마 유리 + 관자로 뻗은 줄
			_brow_node(r, g, m)
			r._ball(g, 1.3, m["glow"], Vector3(0, 3.7, 6.7), Vector3(1, 1, 0.6))
			for s: float in [-1.0, 1.0]:
				Armor.ring(r, g, 1.4, 1.4, 1.0, m["trim"], Vector3(s * 6.6, 2.4, 0), Vector3(0, 0, 90), Vector3.ONE, 8)
		"moon":
			Kit.plate(r, g, Kit.moved(Kit.pts([0, 2.8, 1.8, 2.4, 2.8, 0.6, 2.4, -1.4, 0.8, -2.6, -1.0, -2.4, 0.6, -1.4, 1.2, 0.2, 0.8, 1.8]), Vector2(-0.4, 4.6)), m["trim"], 0.9, 6.5)
		"star":
			Kit.plate(r, g, Kit.moved(Kit.pts([0, 2.8, 0.7, 0.7, 2.6, 0, 0.7, -0.7, 0, -2.8, -0.7, -0.7, -2.6, 0, -0.7, 0.7]), Vector2(0, 4.2)), m["trim"], 0.9, 6.6)
		"rays":  # 이마에서 부챗살로 선 판(햇살 — 투구에 붙음)
			for k in 5:
				var n4 := _at(g, Vector3(0, 4.0, 5.4), Vector3(-20, 0, 0))
				Kit.plate(r, n4, _turn(Kit.pts([-0.9, 1.0, 0.9, 1.0, 0.4, 6.4 - absf(k - 2) * 1.2, -0.4, 6.4 - absf(k - 2) * 1.2]), deg_to_rad((k - 2) * 27.0)), m["trim"], 0.8, 0.08 * k)
			r._ball(g, 1.5, m["gem"], Vector3(0, 4.2, 6.2), Vector3(1, 1, 0.6))
		"gear":  # 관자 톱니바퀴
			for s: float in [-1.0, 1.0]:
				for k in 6:
					var a5 := TAU * k / 6.0
					r._box(g, Vector3(0.9, 1.5, 1.5), m["trim"], Vector3(s * 7.2, 1.6 + sin(a5) * 2.4, cos(a5) * 2.4 - 0.2), Vector3(-rad_to_deg(a5), 0, 0))
				Armor.ring(r, g, 2.4, 2.4, 1.0, m["trim"], Vector3(s * 7.1, 1.6, -0.2), Vector3(0, 0, 90), Vector3.ONE, 10)
				r._ball(g, 1.1, m["glow"], Vector3(s * 7.5, 1.6, -0.2), Vector3(0.6, 1, 1))
		"rivets":
			for k in 8:
				var a6 := TAU * k / 8.0 + 0.39
				r._ball(g, 0.7, m["trim"], Vector3(sin(a6) * 7.1, 2.0, cos(a6) * 7.0 - 0.3))
		"cracks":  # 금 간 자리에서 새는 빛
			for e: Array in [[-3.4, 6.6, -1.2, 4.6], [-1.2, 4.6, 0.8, 5.6], [-1.2, 4.6, -2.0, 2.6], [0.8, 5.6, 2.8, 3.2]]:
				Kit.seg(r, g, _onball(e[0], e[1]), _onball(e[2], e[3]), 0.5, 0.4, m["glow"])
		"vines":  # 챙·띠를 감은 덩굴
			for k in 10:
				var a7 := TAU * k / 10.0
				var n5 := _at(g, Vector3(sin(a7) * 6.9, 4.4 + 0.7 * sin(a7 * 3.0), cos(a7) * 6.7 - 0.4), Vector3(0, rad_to_deg(a7), 40.0 * (1 if k % 2 == 0 else -1)))
				Kit.plate(r, n5, Kit.pts([0, -1.7, 1.4, 0, 0, 2.2, -1.4, 0]), m["c2"] if k % 3 != 0 else m["trim"], 0.7)
		"antlers":  # 짧은 사슴뿔(가지 하나씩)
			for s: float in [-1.0, 1.0]:
				Kit.seg(r, g, Vector3(s * 3.6, 5.2, -0.6), Vector3(s * 6.2, 9.0, -1.4), 0.9, 0.75, m["bone"])
				Kit.seg(r, g, Vector3(s * 6.2, 9.0, -1.4), Vector3(s * 5.8, 13.0, -1.0), 0.75, 0.2, m["bone"])
				Kit.seg(r, g, Vector3(s * 5.4, 7.8, -1.1), Vector3(s * 8.4, 9.2, 0.6), 0.65, 0.2, m["bone"])
		"veil":  # 눈 아래를 가린 천
			Suit.drape(r, g, 6.4, 6.9, 5.6, -72, 72, "peak", 1.8, m["c2"], Vector3(0, -3.6, 0.2))
			Suit.drape(r, g, 6.5, 6.5, 0.8, -72, 72, "", 0, m["trim"], Vector3(0, -1.0, 0.2))
		"blind":  # 눈을 가린 띠
			Armor.ring(r, g, 6.4, 6.4, 2.6, m["c2"], Vector3(0, 0.7, 0), Vector3.ZERO, Vector3.ONE, 14)
			r._box(g, Vector3(1.6, 5.4, 0.6), m["c2d"], Vector3(1.4, -2.4, -6.4), Vector3(8, 0, 10))
		"noose":  # 잘린 올가미
			Armor.ring(r, g, 5.4, 5.8, 1.5, m["trim"], Vector3(0, -6.2, 0.2), Vector3(4, 0, 0), Vector3.ONE, 14)
			Kit.seg(r, g, Vector3(2.0, -6.4, 5.4), Vector3(2.6, -10.8, 6.2), 0.8, 0.8, m["trim"])
		"ears":  # 두건에 꿰맨 짐승 귀
			for s: float in [-1.0, 1.0]:
				Kit.plate(r, _at(g, Vector3(s * 4.2, 5.6, -0.6), Vector3(0, 0, -s * 16.0)), Kit.pts([-1.9, 0, 1.9, 0, 0.4, 4.4]), m["c2"], 1.2)
		"runes":  # 둘레 글자
			for k in 5:
				var a8 := deg_to_rad((k - 2) * 24.0)
				r._box(g, Vector3(0.9 if k % 2 == 0 else 1.5, 1.4, 0.7), m["glow"], Vector3(sin(a8) * 6.9, 2.6, cos(a8) * 6.8 - 0.1), Vector3(0, rad_to_deg(a8), 0))
		"tears":  # 가면의 눈물 줄·판결 무늬
			for s: float in [-1.0, 1.0]:
				r._box(g, Vector3(0.8, 4.4, 0.6), m["trim"], Vector3(s * 2.3, -2.4, 6.0), Vector3(12, s * 14.0, 0))
			r._box(g, Vector3(1.0, 4.0, 0.7), m["trim"], Vector3(0, 3.4, 5.8), Vector3(-24, 0, 0))
		"brim_band":  # 이마 테 앞의 큰 문장 판
			Kit.plate(r, _at(g, Vector3(0, 3.0, 6.4), Vector3(-14, 0, 0)), Kit.pts([-2.8, 0, 0, -1.6, 2.8, 0, 2.2, 3.4, 0, 5.4, -2.2, 3.4]), m["trim"], 0.9)
			r._ball(g, 1.3, m["gem"], Vector3(0, 4.6, 6.8), Vector3(1, 1, 0.6))
		"laurel":  # 관자에서 앞으로 누운 잎
			for s: float in [-1.0, 1.0]:
				for k in 4:
					var a9 := deg_to_rad(s * (24.0 + k * 26.0))
					var n6 := _at(g, Vector3(sin(a9) * 6.9, 3.2, cos(a9) * 6.8), Vector3(0, rad_to_deg(a9), s * 52.0))
					Kit.plate(r, n6, Kit.pts([0, -1.8, 1.2, 0, 0, 2.6, -1.2, 0]), m["trim"], 0.7)


static func _brow_node(r: Node3D, g: Node3D, m: Dictionary) -> void:
	Kit.plate(r, g, Kit.moved(Kit.pts([-2.4, 0, 0, -1.8, 2.4, 0, 0, 2.4]), Vector2(0, 3.7)), m["trim"], 0.8, 6.3)


## 정수리 앞쪽 표면 위 점(x, y → 공 위)
static func _onball(x: float, y: float) -> Vector3:
	return Vector3(x, y, sqrt(maxf(7.0 * 7.0 - x * x - (y - 0.9) * (y - 0.9), 0.0)))


static func _turn(p: PackedVector2Array, a: float) -> PackedVector2Array:
	var out := PackedVector2Array()
	for v: Vector2 in p:
		out.append(v.rotated(-a))
	return out


# ---------- 손 ----------

static func hands(r: Node3D, d: Dictionary, ar: float, arm: float) -> void:
	var m := mats(r, d)
	var base := str(d.get("base", "glove"))
	for sd: String in ["r", "l"]:
		var s: float = SIDES[sd]
		var hn: Node3D = r.j["hand_" + sd]
		var el: Node3D = r.j["elbow_" + sd]
		var gk := 1.16 if base in ["gauntlet", "vambrace_g", "mitten"] else 1.0
		var f_m: Material = m["shade"]
		var fur_or: Material = m["c2"]
		if not base in ["bracer", "vambrace"]:
			var palm: Material = m["main"] if base != "wraps" else m["plain"]
			r._box(hn, Vector3(ar * 2.2, ar * 1.7, ar * 1.5) * gk, palm, Vector3(0, -0.6, 0.2))
			if r.look.has("photo"):  # 아이콘은 손가락까지(인형 키에서는 손 전체가 네 도트라 한 덩어리)
				_fingers(r, hn, s, ar * gk, base, m)
			elif base != "fingerless":
				r._box(hn, Vector3(ar * (2.0 if base != "mitten" else 2.2), ar * 1.1, ar * 1.3) * gk, f_m if base != "wraps" else m["c2"], Vector3(0, -0.6 - ar * 1.3 * gk, 0.55), Vector3(-22, 0, 0))
				r._box(hn, Vector3(ar * 0.7, ar * 1.1, ar * 0.7) * gk, m["plain"], Vector3(-s * ar * 1.2 * gk, -0.5, 0.7), Vector3(0, 0, -s * 20.0))
			else:
				Armor.ring(r, hn, ar * 1.3, ar * 1.3, 0.8, m["trim"], Vector3(0, -0.8 - ar * 0.7, 0.2), Vector3.ZERO, Vector3(1, 1, 0.8), 8)
		match base:
			"glove", "fingerless":
				Armor.ring(r, el, ar + 0.35, ar + 0.5, arm * 0.1, m["main"], Vector3(0, -arm * 0.4, 0), Vector3.ZERO, Vector3.ONE, 10)
			"long":  # 팔꿈치 가까이 올라온 장갑
				Armor.ring(r, el, ar + 0.9, ar + 0.4, arm * 0.26, m["main"], Vector3(0, -arm * 0.3, 0), Vector3.ZERO, Vector3.ONE, 10)
				Armor.ring(r, el, ar + 1.0, ar + 1.0, 1.1, m["trim"], Vector3(0, -arm * 0.18, 0), Vector3.ZERO, Vector3.ONE, 10)
			"wraps":  # 엇갈려 감은 천
				for k in 5:
					Armor.ring(r, el, ar + 0.4, ar + 0.5, 1.3, m["main"] if k % 2 == 0 else m["c2"], Vector3(0, -arm * 0.14 - k * 1.25, 0), Vector3(0, 0, 11.0 * (1 if k % 2 == 0 else -1)), Vector3.ONE, 10)
				Armor.ring(r, hn, ar * 1.25, ar * 1.25, 1.1, m["c2"], Vector3(0, -1.0, 0.2), Vector3(0, 0, 18), Vector3(1, 1, 0.85), 8)
			"mitten":
				Armor.ring(r, el, ar + 0.5, ar + 1.2, arm * 0.14, m["main"], Vector3(0, -arm * 0.36, 0), Vector3.ZERO, Vector3.ONE, 10)
			"bracer", "vambrace":  # 팔뚝만: 가죽 받침 + 판
				Armor.ring(r, el, ar + 0.8, ar + 0.45, arm * 0.3, m["main"], Vector3(0, -arm * 0.27, 0), Vector3.ZERO, Vector3.ONE, 10 if base == "bracer" else 6)
				for y: float in [0.14, 0.4]:
					Armor.ring(r, el, ar + 0.9, ar + 0.8, 1.0, m["trim"], Vector3(0, -arm * y, 0), Vector3.ZERO, Vector3.ONE, 10)
			"gauntlet":  # 판 건틀릿: 겹 손목 + 손등 판
				Armor.ring(r, el, ar + 1.5, ar + 0.5, arm * 0.2, m["plain"], Vector3(0, -arm * 0.34, 0), Vector3.ZERO, Vector3.ONE, 8)
				Armor.ring(r, el, ar + 1.6, ar + 1.6, 0.9, m["trim"], Vector3(0, -arm * 0.24, 0), Vector3.ZERO, Vector3.ONE, 8)
				r._box(hn, Vector3(ar * 2.5, ar * 1.5, 0.9), m["lite"], Vector3(0, -0.4, ar * 0.98), Vector3(4, 0, 0))
				for k in 3:
					r._box(hn, Vector3(ar * 0.66, ar * 1.0, 0.9), m["plain"], Vector3((k - 1) * ar * 0.78, -0.6 - ar * 1.4, ar * 0.95), Vector3(-22, 0, 0))
		var front := ar * 0.75 * gk + 0.35  # 손등(앞) 면
		if base in ["bracer", "vambrace"]:  # 손이 맨손이면 장식은 팔뚝 판에
			hn = _at(el, Vector3(0, -arm * 0.27, 0))
			front = ar + 0.85
		for e: String in str(d.get("deco", "")).split("+", false):
			match e:
				"flare":  # 나팔 깃
					Armor.ring(r, el, ar * 2.0, ar + 0.5, arm * 0.18, fur_or, Vector3(0, -arm * 0.3, 0), Vector3.ZERO, Vector3.ONE, 10)
					Armor.ring(r, el, ar * 2.05, ar * 2.05, 0.8, m["trim"], Vector3(0, -arm * 0.21, 0), Vector3.ZERO, Vector3.ONE, 10)
				"fur":
					for k in 6:
						var a := TAU * k / 6.0
						r._ball(el, 1.4, m["fur"], Vector3(sin(a) * (ar + 0.4), -arm * 0.3, cos(a) * (ar + 0.4)))
				"lace":  # 물결 소맷단
					Suit.drape(r, el, ar + 0.6, ar * 1.9, arm * 0.14, -180, 180, "points", 1.4, fur_or, Vector3(0, -arm * 0.28, 0), Vector3(1, -1, 1))
				"knuckles":  # 마디 쇠
					r._box(hn, Vector3(ar * 2.4, 1.2, 1.2), m["trim"], Vector3(0, -0.6 - ar * 0.7, front), Vector3(-8, 0, 0))
					for k in 3:
						r._ball(hn, 0.75, m["trim"], Vector3((k - 1) * ar * 0.8, -0.6 - ar * 0.7, front + 0.6))
				"brass":  # 두툼한 주먹 덮개
					r._box(hn, Vector3(ar * 2.7, ar * 1.3, 1.6), m["trim"], Vector3(0, -0.8 - ar * 0.5, front + 0.3), Vector3(-6, 0, 0))
				"claws":
					for k in 3:
						Kit.spike(r, hn, Vector3((k - 1) * ar * 0.7, -0.6 - ar * 1.7, 0.9), Vector3(0, -1, 0.45), 0.55, 2.4, m["bone"])
				"gem":
					Kit.ring(r, hn, Vector3(0, -0.5, front), 1.2, 0.7, m["trim"])
					r._ball(hn, 1.0, m["gem"], Vector3(0, -0.5, front + 0.1), Vector3(1, 1, 0.6))
				"eye":
					r._ball(hn, 1.3, m["bone"], Vector3(0, -0.5, front), Vector3(1.2, 0.8, 0.5))
					r._ball(hn, 0.7, m["glow"], Vector3(0, -0.5, front + 0.5), Vector3(1, 1, 0.6))
				"sun", "star":
					for k in (6 if e == "sun" else 4):
						var a2 := TAU * k / (6.0 if e == "sun" else 4.0)
						Kit.spike(r, hn, Vector3(sin(a2) * 0.7, -0.5 + cos(a2) * 0.7, front), Vector3(sin(a2), cos(a2), 0), 0.55, 1.6, m["trim"])
					r._ball(hn, 0.9, m["gem"], Vector3(0, -0.5, front + 0.1), Vector3(1, 1, 0.6))
				"veins":  # 손등에서 팔뚝으로 오르는 밝은 줄
					for k in 3:
						Kit.seg(r, hn, Vector3((k - 1) * 1.3, -0.6 - ar * 0.8, front), Vector3((k - 1) * 0.4, 0.9, front), 0.35, 0.35, m["glow"])
					Kit.seg(r, el, Vector3(0, -arm * 0.44, ar + 0.7), Vector3(0.3, -arm * 0.22, ar + 1.0), 0.4, 0.3, m["glow"])
				"cracks":
					Kit.seg(r, hn, Vector3(-1.4, 0.6, front), Vector3(0.2, -0.6, front), 0.4, 0.4, m["glow"])
					Kit.seg(r, hn, Vector3(0.2, -0.6, front), Vector3(1.4, -0.2, front), 0.4, 0.3, m["glow"])
					Kit.seg(r, hn, Vector3(0.2, -0.6, front), Vector3(-0.4, -2.2, front), 0.4, 0.3, m["glow"])
				"straps":
					for k in 2:
						Armor.ring(r, el, ar + 0.95, ar + 0.95, 0.9, m["c2"], Vector3(0, -arm * (0.24 + k * 0.12), 0), Vector3.ZERO, Vector3.ONE, 10)
						r._box(el, Vector3(1.2, 1.3, 0.6), m["trim"], Vector3(0, -arm * (0.24 + k * 0.12), ar + 1.1))
				"thorns":  # 감긴 가시 줄기
					for k in 3:
						Armor.ring(r, el, ar + 0.75, ar + 0.75, 0.7, fur_or, Vector3(0, -arm * (0.2 + k * 0.09), 0), Vector3(0, 0, 20), Vector3.ONE, 10)
						Kit.spike(r, el, Vector3(s * (ar + 0.7), -arm * (0.2 + k * 0.09), 0.6), Vector3(s, 0.4, 0.3), 0.45, 1.5, m["trim"])
				"bowguard":  # 시위 막이 긴 판
					Kit.plate(r, _at(el, Vector3(0, -arm * 0.28, ar + 0.7)), Kit.pts([-1.6, -3.4, 1.6, -3.4, 2.0, 2.0, 0, 3.8, -2.0, 2.0]), m["trim"], 0.8)
				"tabs":  # 손가락 덧댐(궁수·소매치기)
					for k in 2:
						r._box(hn, Vector3(ar * 0.66, ar * 0.9, 0.7), fur_or, Vector3((k - 0.5) * ar * 0.86, -0.8 - ar * 1.4, front - 0.1), Vector3(-22, 0, 0))
				"gears":
					Kit.ring(r, hn, Vector3(0, -0.4, front), 1.5, 0.9, m["trim"])
					for k in 6:
						var a3 := TAU * k / 6.0
						r._box(hn, Vector3(0.8, 0.8, 0.7), m["trim"], Vector3(sin(a3) * 2.0, -0.4 + cos(a3) * 2.0, front), Vector3(0, 0, -rad_to_deg(a3)))
					for k in 2:
						Kit.seg(r, el, Vector3((k - 0.5) * 2.0, -arm * 0.42, ar + 0.8), Vector3((k - 0.5) * 2.0, -arm * 0.16, ar + 1.0), 0.55, 0.55, m["trim"])
				"studs":
					for k in 4:
						r._ball(hn, 0.55, m["trim"], Vector3((k % 2 - 0.5) * 2.0, 0.2 - (k / 2) * 1.6, front))
				"feathers":  # 손목 깃
					for k in 4:
						var n := _at(el, Vector3(s * (ar + 0.4) * (0.4 + 0.2 * k), -arm * 0.36, 1.4 - k * 1.1), Vector3(0, s * (30.0 + k * 34.0), s * -14.0))
						Kit.plate(r, n, Kit.pts([-0.9, 0, 0.9, 0, 0.8, 3.6, 0, 5.0, -0.8, 3.6]), fur_or if k % 2 == 0 else m["trim"], 0.6)
				"seal":  # 손등 문장 판
					Kit.plate(r, _at(hn, Vector3(0, -0.5, front)), Kit.pts([-1.7, 1.4, 1.7, 1.4, 1.5, -0.8, 0, -2.0, -1.5, -0.8]), m["trim"], 0.7)
					r._ball(hn, 0.7, m["gem"], Vector3(0, -0.4, front + 0.5), Vector3(1, 1, 0.6))
				"shield":  # 손등에 겹친 둥근 작은 방패
					Armor.ring(r, el, 0.1, 3.4, 1.0, m["trim"], Vector3(0, -arm * 0.34, ar + 1.0), Vector3(90, 0, 0), Vector3.ONE, 10)
					r._ball(el, 1.1, m["gem"], Vector3(0, -arm * 0.34, ar + 1.6), Vector3(1, 1, 0.6))
				"notes":  # 소맷단 단추 줄
					for k in 3:
						r._ball(el, 0.6, m["trim"], Vector3(0, -arm * (0.2 + k * 0.08), ar + 0.9))
				"chain":
					Kit.chain(r, el, Vector3(-1.2, -arm * 0.2, ar + 0.9), Vector3(1.4, -arm * 0.46, ar + 0.9), 5, m["trim"])
				"bones":  # 손가락 뼈 덧그림
					for k in 3:
						Kit.seg(r, hn, Vector3((k - 1) * ar * 0.72, 0.4, front), Vector3((k - 1) * ar * 0.78, -0.6 - ar * 1.7, front + 0.2), 0.4, 0.4, m["bone"])
				"runes":
					for k in 3:
						r._box(el, Vector3(1.5 if k != 1 else 0.8, 0.8, 0.5), m["glow"], Vector3(0, -arm * (0.2 + k * 0.08), ar + 0.9))


static func _fingers(r: Node3D, hn: Node3D, s: float, a: float, base: String, m: Dictionary) -> void:
	var skin_tip := base == "fingerless"
	var mt: Material = m["c2"] if base == "wraps" else m["plain"]
	var ln := 0.55 if skin_tip else 1.0
	if base == "mitten":
		r._ball(hn, a * 1.12, m["plain"], Vector3(0, -0.6 - a * 1.5, 0.3), Vector3(1, 1.15, 0.72))
	else:
		for k in 4:
			var x := (k - 1.5) * a * 0.56
			var tip := (1.75 - absf(k - 1.4) * 0.22) * ln
			Kit.seg(r, hn, Vector3(x, -0.6 - a * 0.7, 0.2), Vector3(x * 1.16, -0.6 - a * (0.8 + tip), 0.4), a * 0.29, a * 0.25, mt if k % 2 == 0 else m["shade"])
			if skin_tip:
				Armor.ring(r, hn, a * 0.33, a * 0.33, 0.5, m["trim"], Vector3(x * 1.14, -0.6 - a * (0.8 + tip), 0.4), Vector3.ZERO, Vector3.ONE, 8)
	Kit.seg(r, hn, Vector3(-s * a * 0.9, -0.2, 0.4), Vector3(-s * a * 1.75, -0.6 - a * 0.85 * ln, 0.8), a * 0.34, a * 0.28, mt)


# ---------- 발 ----------

static func feet(r: Node3D, d: Dictionary, lr: float, shin: float) -> void:
	var m := mats(r, d)
	var base := str(d.get("base", "boots"))
	var c2: Material = m["c2"]
	for sd: String in ["r", "l"]:
		var s: float = SIDES[sd]
		var foot: Node3D = r.j["foot_" + sd]
		var kn: Node3D = r.j["knee_" + sd]
		var top := {"boots": 0.5, "tall": 0.86, "ankle": 0.22, "wraps": 0.7, "sabaton": 0.34, "greaves": 0.88, "shoes": 0.0, "slipper": 0.0, "sandal": 0.3}
		var h: float = shin * float(top.get(base, 0.5))
		var c := -shin + h * 0.5 + 0.8
		var rad := lr * 0.85
		if base != "sandal":
			r.foot_shape(foot, s, lr, 0.65, m["shade"] if not base in ["shoes", "slipper"] else m["plain"], m["sole"])
		match base:
			"boots", "tall", "ankle":
				Armor.ring(r, kn, rad + 1.0, rad + 0.5, h, m["main"], Vector3(0, c, 0), Vector3.ZERO, Vector3.ONE, 10)
				Armor.ring(r, kn, rad + 1.15, rad + 1.1, 1.2, m["trim"], Vector3(0, c + h * 0.5 - 0.4, 0), Vector3.ZERO, Vector3.ONE, 10)
			"wraps":
				for k in 5:
					Armor.ring(r, kn, rad + 0.7, rad + 0.7, 1.5, m["main"] if k % 2 == 0 else c2, Vector3(0, -shin + 1.4 + k * 1.45, 0), Vector3(0, 0, 10.0 * (1 if k % 2 == 0 else -1)), Vector3.ONE, 10)
			"sabaton":  # 겹판 쇠신
				Armor.ring(r, kn, rad + 1.0, rad + 0.6, h, m["plain"], Vector3(0, c, 0), Vector3.ZERO, Vector3.ONE, 8)
				_toe_plates(r, foot, s, lr, m)
			"greaves":  # 정강이판 + 무릎 덮개 + 쇠신
				Armor.ring(r, kn, rad + 1.1, rad + 0.5, h, m["plain"], Vector3(0, c, 0), Vector3.ZERO, Vector3.ONE, 8)
				r._box(kn, Vector3(1.2, h * 0.9, 0.9), m["lite"], Vector3(0, c, rad + 0.9))
				Armor.facet_ball(r, kn, lr * 1.2, m["trim"], Vector3(0, 0.1, lr * 0.45), Vector3(1.0, 0.95, 0.85), 6, 3)
				_toe_plates(r, foot, s, lr, m)
			"slipper":  # 끝이 말린 덧신
				var n := _at(foot, Vector3.ZERO, Vector3(0, s * 14.0, 0))
				Kit.seg(r, n, Vector3(0, -lr * 0.5, lr * 2.0), Vector3(0, 0.2, lr * 2.9), 1.2, 0.8, m["plain"])
				Kit.seg(r, n, Vector3(0, 0.2, lr * 2.9), Vector3(0, 1.6, lr * 2.5), 0.8, 0.4, m["plain"])
				r._ball(n, 0.7, m["trim"], Vector3(0, 1.8, lr * 2.4))
				Armor.ring(r, foot, rad + 0.8, rad + 0.7, 1.0, m["trim"], Vector3(0, 0.6, 0), Vector3.ZERO, Vector3.ONE, 10)
			"shoes":
				Armor.ring(r, foot, rad + 0.8, rad + 0.7, 1.6, m["trim"], Vector3(0, 0.7, 0), Vector3.ZERO, Vector3.ONE, 10)
			"sandal":  # 밑창 + 발등·정강이를 감은 끈(맨발이 보인다)
				var n2 := _at(foot, Vector3.ZERO, Vector3(0, s * 14.0, 0))
				r._box(n2, Vector3(lr * 1.7, 1.1, lr * 3.6), m["main"], Vector3(0, -lr * 0.85, lr * 0.55))
				for k in 2:
					Kit.ring(r, n2, Vector3(0, -lr * 0.35, lr * (0.4 + k * 0.8)), lr * 0.86, 0.8, c2, Vector3(70, 0, 0))
				for k in 2:
					Kit.ring(r, kn, Vector3(0, -shin + 1.2 + k * 1.3, 0), rad + 0.35, 0.9, c2, Vector3.ZERO)
				Kit.seg(r, n2, Vector3(0, -lr * 0.6, lr * 1.7), Vector3(0, 0.6, lr * 0.6), 0.4, 0.4, m["trim"])
		var ty := c + h * 0.5 if h > 0.0 else -shin + 1.6  # 목 높이(무릎 좌표)
		var fz := rad + 0.8
		if r.look.has("photo") and not base in ["sandal"]:  # 아이콘: 발 넣는 자리
			var hole_y := ty + 0.08
			Armor.ring(r, kn, rad + 0.35, rad + 0.35, 0.3, m["hole"], Vector3(0, hole_y if h > 0.0 else -shin + 0.65, 0), Vector3.ZERO, Vector3.ONE, 12)
		for e: String in str(d.get("deco", "")).split("+", false):
			match e:
				"cuff":  # 접어 내린 목
					Armor.ring(r, kn, rad + 1.9, rad + 1.5, 2.4, c2, Vector3(0, ty - 1.2, 0), Vector3.ZERO, Vector3.ONE, 10)
				"fur":
					for k in 7:
						var a := TAU * k / 7.0
						r._ball(kn, 1.5, m["fur"], Vector3(sin(a) * (rad + 0.8), ty - 0.4, cos(a) * (rad + 0.8)))
				"buckles":
					for k in 3:
						r._box(kn, Vector3(rad * 2.1, 0.9, 0.7), m["strap"], Vector3(0, ty - 1.4 - k * maxf(h * 0.27, 1.5), fz - 0.1))
						r._box(kn, Vector3(1.3, 1.3, 0.7), m["trim"], Vector3(s * 0.9, ty - 1.4 - k * maxf(h * 0.27, 1.5), fz + 0.25))
				"laces":
					for k in 4:
						r._box(kn, Vector3(2.4, 0.6, 0.6), c2, Vector3(0, ty - 1.2 - k * h * 0.2, fz), Vector3(0, 0, 24.0 * (1 if k % 2 == 0 else -1)))
				"flame":  # 목에서 위로 갈라진 혀 모양 단
					Suit.drape(r, kn, rad + 0.9, rad + 1.7, 1.4, -180, 180, "points", 2.4, c2, Vector3(0, ty + 0.2, 0), Vector3(1, -1, 1))
				"tatter":
					Suit.drape(r, kn, rad + 1.0, rad + 2.0, 2.0, -180, 180, "tatter", 3.2, c2, Vector3(0, ty - 0.8, 0))
				"leaf":
					Suit.drape(r, kn, rad + 0.9, rad + 1.9, 1.4, -180, 180, "leaf", 2.6, c2, Vector3(0, ty - 0.4, 0))
				"spur":
					Kit.seg(r, foot, Vector3(0, -lr * 0.2, -lr * 0.7), Vector3(0, 0.0, -lr * 1.5), 0.6, 0.5, m["trim"])
					Kit.ring(r, foot, Vector3(0, 0.0, -lr * 1.9), 0.9, 0.7, m["trim"], Vector3(0, 0, 90))
				"spring":  # 뒤꿈치 용수철
					for k in 3:
						Kit.ring(r, foot, Vector3(0, -lr * 0.95 - 0.1 + k * 0.95, -lr * 0.75), 1.3, 0.65, m["trim"], Vector3.ZERO)
				"wing":  # 발목 바깥에 붙은 깃 셋
					for k in 3:
						var n3 := _at(foot, Vector3(s * (rad + 0.7), 0.2 + k * 0.9, -0.2), Vector3(0, s * 104.0, 0))
						Kit.plate(r, n3, Kit.moved(Kit.pts([-0.8, 0, 1.0, -0.4, 3.6 + k * 0.5, 1.6 + k * 0.8, 1.6, 1.4 + k * 0.4]), Vector2.ZERO, 1.0, s < 0), c2 if k % 2 == 0 else m["trim"], 0.6)
				"spikes":  # 정강이 뼈 돌기
					for k in 3:
						Kit.spike(r, kn, Vector3(0, ty - 1.6 - k * h * 0.28, fz - 0.4), Vector3(0, 0.5, 1), 0.9, 2.6 - k * 0.4, m["bone"])
				"gem":
					Kit.ring(r, kn, Vector3(0, ty - 1.4, fz), 1.2, 0.7, m["trim"])
					r._ball(kn, 1.0, m["gem"], Vector3(0, ty - 1.4, fz + 0.1), Vector3(1, 1, 0.6))
				"veins":
					for k in 2:
						var x := (k - 0.5) * 2.2
						Kit.seg(r, kn, Vector3(x * 0.4, -shin + 1.4, fz - 0.2), Vector3(x, ty - 0.8, fz + 0.1), 0.4, 0.35, m["glow"])
				"runes":
					for k in 3:
						r._box(kn, Vector3(1.6 if k != 1 else 0.8, 0.9, 0.6), m["glow"], Vector3(0, ty - 1.4 - k * h * 0.24, fz + 0.1))
				"cracks":
					Kit.seg(r, kn, Vector3(-1.0, ty - 1.0, fz), Vector3(0.4, ty - h * 0.45, fz), 0.42, 0.42, m["glow"])
					Kit.seg(r, kn, Vector3(0.4, ty - h * 0.45, fz), Vector3(-0.6, ty - h * 0.85, fz - 0.2), 0.42, 0.3, m["glow"])
				"toe":  # 코 덧댐
					r._ball(_at(foot, Vector3.ZERO, Vector3(0, s * 14.0, 0)), lr * 0.8, m["trim"], Vector3(0, -lr * 0.42, lr * 1.55), Vector3(1, 0.75, 0.9))
				"heel":  # 높은 굽
					r._box(foot, Vector3(lr * 1.1, 1.8, lr * 0.9), m["trim"], Vector3(0, -lr * 0.8, -lr * 0.5))
				"scales":
					for k in 3:
						Armor.ring(r, kn, rad + 0.7 + k * 0.12, rad + 1.2 + k * 0.12, 1.7, r._mat(m["c2_c"], 2, m["ck"]), Vector3(0, -shin + 2.2 + k * h * 0.27, 0), Vector3.ZERO, Vector3.ONE, 10)
				"coil":  # 감아 오른 구리선
					for k in 4:
						Kit.ring(r, kn, Vector3(0, -shin + 2.2 + k * h * 0.2, 0), rad + 0.95, 0.6, m["trim"], Vector3(8, 0, 0))
				"plates":  # 앞면 겹판
					for k in 3:
						Kit.plate(r, _at(kn, Vector3(0, ty - 1.2 - k * h * 0.28, fz - 0.1), Vector3(-6, 0, 0)), Kit.pts([-rad * 0.95, 0.8, rad * 0.95, 0.8, rad * 0.7, -1.2, 0, -2.2, -rad * 0.7, -1.2]), m["trim"] if k % 2 == 0 else m["lite"], 0.8, -0.12 * k)


static func _toe_plates(r: Node3D, foot: Node3D, s: float, lr: float, m: Dictionary) -> void:
	var n := _at(foot, Vector3.ZERO, Vector3(0, s * 14.0, 0))
	for k in 3:
		r._ball(n, lr * (1.0 - k * 0.1), m["plain"] if k % 2 == 0 else m["lite"], Vector3(0, -lr * (0.28 + k * 0.08), lr * (0.35 + k * 0.62)), Vector3(1.0, 0.72, 0.62))
	r._ball(n, lr * 0.62, m["trim"], Vector3(0, -lr * 0.5, lr * 2.1), Vector3(1.0, 0.7, 0.8))


# ---------- 망토 ----------

static func cloak(r: Node3D, d: Dictionary, dm: Dictionary) -> void:
	var m := mats(r, d)
	var chest: Node3D = r.j["chest"]
	var sh: float = dm["sh"]
	var torso: float = dm["torso"]
	var depth: float = dm["depth"]
	var cut := str(d.get("base", "mid"))
	var ch := torso + float(dm["leg"]) * float({"short": 0.18, "mid": 0.55, "long": 0.85}.get(cut, 0.55))
	var w := sh * float({"short": 1.25, "mid": 1.4, "long": 1.6}.get(cut, 1.4))
	var pat: int = PAT.get(str(d.get("pat", "fold")), 7)
	Cloth.cloak(r, chest, Vector3(0, torso, -depth + 0.3), sh * 0.95, w, ch, r._mat(m["main_c"], pat, m["kind"]))
	var c1: Node3D = r.j["cloak"]
	var c2: Node3D = r.j["cloak2"]
	var sq := Vector3(1, 1, 0.34)
	r._box(chest, Vector3(sh * 1.9, 1.3, depth * 2.0 + 0.8), m["shade"], Vector3(0, torso - 0.4, 0))
	var hy := -ch * 0.5
	var deco := str(d.get("deco", "")).split("+", false)
	match str(d.get("hem", "")):
		"":
			Armor.ring(r, c2, w + 0.1, w + 0.2, 1.4, m["trim"], Vector3(0, hy + 0.7, 0), Vector3.ZERO, Vector3(1, 1, 0.35), 16)
		var hem:
			Suit.drape(r, c2, w * 0.98, w * 1.04, 2.0, -180, 180, hem, 4.0, r._mat(m["main_c"].darkened(0.1), 0, m["kind"]), Vector3(0, hy - 0.6, 0), Vector3(1, 1, 0.34))
	for e: String in deco:
		match e:
			"mantle":
				Suit.drape(r, chest, sh * 0.62, sh * 1.36, 5.0, -180, 180, str(d.get("shem", "")), 2.0, m["c2"], Vector3(0, torso - 1.3, -0.2), Vector3(1, 1, (depth + 1.8) / sh))
			"scale_mantle":
				for k in 3:
					Suit.drape(r, chest, sh * (0.6 + k * 0.2), sh * (0.9 + k * 0.22), 2.2, -180, 180, "points", 1.2, r._mat(m["c2_c"] if k % 2 == 0 else m["trim_c"], 0, m["ck"]), Vector3(0, torso + 0.4 - k * 1.7, -0.2), Vector3(1, 1, (depth + 1.8) / sh))
			"fur":
				for k in 10:
					var a := TAU * k / 10.0
					r._ball(chest, 2.5, m["fur"], Vector3(sin(a) * sh * 0.84, torso - 0.2, cos(a) * (depth + 0.4)), Vector3(1.05, 0.85, 1))
			"collar":
				Suit.drape(r, chest, sh * 0.92, sh * 0.6, 5.0, 44, 316, "", 0, m["c2"], Vector3(0, torso + 2.2, -0.5), Vector3(1, 1, 0.95))
			"clasp":
				Kit.ring(r, chest, Vector3(0, torso - 1.2, depth + 1.0), 1.5, 0.8, m["trim"])
				r._ball(chest, 1.2, m["gem"], Vector3(0, torso - 1.2, depth + 1.1), Vector3(1, 1, 0.6))
			"chain_clasp":
				for s: float in [-1.0, 1.0]:
					r._ball(chest, 1.4, m["trim"], Vector3(s * 4.4, torso - 1.4, depth + 0.8))
				Kit.chain(r, chest, Vector3(-3.8, torso - 1.8, depth + 1.1), Vector3(3.8, torso - 1.8, depth + 1.1), 6, m["trim"])
			"threads":  # 등에 놓은 밝은 실 무늬
				for k in 5:
					var x := (k - 2) * w * 0.34
					var zz := -w * 0.34 * sqrt(maxf(1.0 - pow(x / w, 2.0), 0.0)) - 0.35
					Kit.seg(r, c2, Vector3(x, hy + 1.4, zz), Vector3(x * 0.92, hy + 4.0 + (4.0 if k % 2 == 0 else 1.6), zz + 0.2), 0.42, 0.42, m["glow"])
			"emblem_sun", "emblem_shield", "emblem_star":  # 등 문장
				var n := _at(c1, Vector3(0, hy * 0.72, -sh * 0.44), Vector3(0, 180, 0))
				if e == "emblem_shield":
					Kit.plate(r, n, Kit.pts([-3.4, 3.4, 3.4, 3.4, 3.0, -1.4, 0, -4.6, -3.0, -1.4]), m["trim"], 0.6)
					Kit.plate(r, n, Kit.pts([-2.3, 2.4, 2.3, 2.4, 2.0, -0.9, 0, -3.2, -2.0, -0.9]), m["c2"], 0.6, 0.35)
				else:
					var nn := 8 if e == "emblem_sun" else 4
					for k in nn:
						var a2 := TAU * k / nn
						Kit.spike(r, n, Vector3(sin(a2) * 1.6, cos(a2) * 1.6, 0), Vector3(sin(a2), cos(a2), 0), 0.9, 3.0 if k % 2 == 0 or nn == 4 else 2.0, m["trim"])
					r._ball(n, 1.8, m["trim"], Vector3.ZERO, Vector3(1, 1, 0.4))
			"patches":  # 기운 자리
				for p: Array in [[-3.0, -4.0, 3.6, 3.2, 8.0], [3.4, -7.4, 3.0, 4.0, -10.0], [-1.0, -10.4, 4.0, 2.8, 4.0], [-5.0, -9.0, 2.6, 3.4, -6.0]]:
					var n2 := c1 if -p[1] < ch * 0.5 else c2
					var y: float = p[1] + (ch * 0.5 if n2 == c2 else 0.0)
					r._box(n2, Vector3(p[2], p[3], 0.7), m["c2"] if p[0] < 0 else m["trim"], Vector3(p[0], y, -sh * 0.42 - 0.2), Vector3(0, 0, p[4]))
			"split":  # 뒤트임(외투)
				Kit.plate(r, _at(c2, Vector3(0, hy, -w * 0.34 - 0.3), Vector3(0, 180, 0)), Kit.pts([-1.6, 0, 1.6, 0, 0, 7.0]), m["hole"], 0.5)

extends RefCounted
## 반지·목걸이 모형(2026-12-25 — 아이콘 사진, 카드의 손 그림 trinket_preview.gd). 인형(키 52도트)에는 목걸이만 줄과 펜던트로 간추려 건다(worn) —
## 반지는 한 도트가 되어 뜻 없는 점으로 보이므로 맵에는 찍지 않는다.
## 디자인 부품: band(고리)·cord(줄) + setting(물림 테) + motif(가운데 상징) + deco. 상징은 아이템 이름·효과에서 고른다.

const Kit := preload("res://scenes/battle/gear_kit.gd")
const Armor := preload("res://scenes/battle/doll_armor.gd")
const Design := preload("res://scripts/rules/gear_design.gd")
enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }


static func build(d: Node3D, pivot: Node3D, id: String, slot: String) -> void:
	var ds: Dictionary = Design.of(id, slot, RulesDB.get_entry("item", id), {"shape": slot})
	var c: Dictionary = ds.get("c", {})
	var col := func(k: String, f: String) -> Color: return Design.color(str(c.get(k, c.get(f, "silver"))))
	var mk: int = {"wood": K.WOOD, "bone": K.SKIN, "leather": K.LEATHER}.get(str(ds.get("mk", "")), K.METAL)
	var main: Color = col.call("main", "main")
	var m := {
		"main": d._mat(main, 0, mk), "dark": d._mat(main.darkened(0.3), 0, mk), "lite": d._mat(main.lightened(0.16), 0, mk),
		"c2": d._mat(col.call("c2", "main"), 0, K.CLOTH if str(ds.get("cord", "")) in ["ribbon", "cord", "braid"] else K.METAL), "trim": d._mat(col.call("trim", "main"), 0, K.METAL),
		"gem": d._mat(col.call("gem", "trim"), 0, K.METAL), "gem2": d._mat((col.call("gem", "trim") as Color).lightened(0.35), 4), "glow": d._mat(col.call("glow", "gem"), 4),
		"bone": d._mat(Design.color("bone"), 0, K.SKIN), "hole": d._mat(Color("#141018"), 4),
	}
	if slot == "ring":
		_ring(d, pivot, ds, m)
	else:
		_amulet(d, pivot, ds, m)


static func _n(p: Node3D, pos: Vector3, rot := Vector3.ZERO, k := 1.0) -> Node3D:
	var n := Node3D.new()
	n.position = pos
	n.rotation_degrees = rot
	n.scale = Vector3.ONE * k
	p.add_child(n)
	return n


# ---------- 반지 ----------

static func _ring(r: Node3D, pivot: Node3D, ds: Dictionary, m: Dictionary) -> void:
	var g := _n(pivot, Vector3.ZERO, Vector3(26, -30, 0))
	var R := 6.0
	var at := func(a: float, rad: float, z: float = 0.0) -> Vector3: return Vector3(sin(a) * rad, cos(a) * rad, z)
	match str(ds.get("band", "plain")):
		"plain":
			Kit.ring(r, g, Vector3.ZERO, R, 1.7, m["main"], Vector3(90, 0, 0), Vector3(1, 1.5, 1))
		"wide":  # 넓적한 띠 + 가장자리 단
			for i in 24:
				var a := TAU * i / 24.0
				r._box(g, Vector3(1.75, 0.9, 4.4), m["main"], at.call(a, R), Vector3(0, 0, -rad_to_deg(a)))
			for z: float in [-2.2, 2.2]:
				Kit.ring(r, g, Vector3(0, 0, z), R, 1.0, m["trim"])
		"twist":  # 두 가닥 꼬임
			for i in 20:
				var a := TAU * i / 20.0
				var b := TAU * (i + 1) / 20.0
				for s: float in [0.0, PI]:
					Kit.seg(r, g, at.call(a, R + cos(a * 5.0 + s) * 0.9, sin(a * 5.0 + s) * 1.1), at.call(b, R + cos(b * 5.0 + s) * 0.9, sin(b * 5.0 + s) * 1.1), 0.75, 0.75, m["main"] if s == 0.0 else m["c2"])
		"double":  # 나란한 두 고리
			for s: float in [-1.0, 1.0]:
				Kit.ring(r, g, Vector3(0, 0, s * 1.6), R, 1.4, m["main"] if s < 0 else m["c2"], Vector3(90, s * 9.0, 0))
		"split":  # 위가 갈라져 상징을 받침
			for i in 16:
				var a := lerpf(0.5, TAU - 0.5, i / 16.0)
				var b := lerpf(0.5, TAU - 0.5, (i + 1) / 16.0)
				Kit.seg(r, g, at.call(a, R), at.call(b, R), 1.0, 1.0, m["main"])
			for sx: float in [-1.0, 1.0]:
				for z: float in [-1.6, 1.6]:
					Kit.seg(r, g, at.call(sx * 0.9, R), Vector3(sx * 1.6, R + 1.6, z), 0.8, 0.6, m["main"])
		"coil":  # 뱀이 두 바퀴 감음
			for i in 30:
				var a := lerpf(0.0, TAU * 1.9, i / 30.0)
				var b := lerpf(0.0, TAU * 1.9, (i + 1) / 30.0)
				var th := lerpf(1.25, 0.5, i / 30.0)
				Kit.seg(r, g, at.call(a, R, 2.0 - i * 0.14), at.call(b, R, 2.0 - (i + 1) * 0.14), th, th, m["main"] if i % 3 != 0 else m["c2"])
			r._ball(g, 1.7, m["main"], Vector3(-1.0, R + 0.6, 2.4), Vector3(1.4, 0.8, 1))
			for s: float in [-1.0, 1.0]:
				r._ball(g, 0.5, m["glow"], Vector3(-1.6, R + 1.4, 2.4 + s * 0.9))
		"bead":  # 낟알 고리
			for i in 16:
				r._ball(g, 1.15, m["main"] if i % 2 == 0 else m["c2"], at.call(TAU * i / 16.0, R))
		"thorn":
			Kit.ring(r, g, Vector3.ZERO, R, 1.3, m["main"])
			for i in 9:
				var a := TAU * (i + 0.5) / 9.0
				Kit.spike(r, g, at.call(a, R + 0.3), at.call(a + 0.6, 1.0), 0.7, 1.9, m["c2"])
		"gear":
			Kit.ring(r, g, Vector3.ZERO, R, 1.8, m["main"], Vector3(90, 0, 0), Vector3(1, 1.4, 1))
			for i in 14:
				var a := TAU * i / 14.0
				r._box(g, Vector3(1.3, 1.4, 2.2), m["main"], at.call(a, R + 1.0), Vector3(0, 0, -rad_to_deg(a)))
		"broken":  # 끊긴 고리를 쇠테로 이음
			for i in 14:
				var a := lerpf(0.35, TAU - 0.35, i / 14.0)
				var b := lerpf(0.35, TAU - 0.35, (i + 1) / 14.0)
				Kit.seg(r, g, at.call(a, R), at.call(b, R), 1.1, 1.1, m["main"])
			for s: float in [-1.0, 1.0]:
				Kit.seg(r, g, at.call(s * 0.42, R), at.call(s * 0.6, R), 1.5, 1.5, m["trim"])
		"hammered":  # 두들긴 면
			for i in 12:
				var a := TAU * i / 12.0
				r._box(g, Vector3(3.3, 1.6, 3.0), m["main"] if i % 2 == 0 else (m["lite"] if i % 4 == 1 else m["dark"]), at.call(a, R), Vector3(0, 0, -rad_to_deg(a)))
		"knot":  # 끈을 맺은 매듭
			Kit.ring(r, g, Vector3.ZERO, R, 1.4, m["main"])
			for s: float in [-1.0, 1.0]:
				Kit.ring(r, g, Vector3(s * 1.5, R + 0.8, 0.6), 1.6, 0.9, m["main"] if s < 0 else m["c2"], Vector3(90, s * 24, 0))
		"leafy":
			Kit.ring(r, g, Vector3.ZERO, R, 1.1, m["main"])
			for i in 10:
				var a := TAU * i / 10.0
				Kit.plate(r, _n(g, at.call(a, R), Vector3(0, 0, -rad_to_deg(a) + (50.0 if i % 2 == 0 else -50.0))), Kit.pts([0, -1.4, 1.2, 0.2, 0, 2.4, -1.2, 0.2]), m["c2"], 0.8, 0.6)
		"links":  # 작은 사슬 고리
			for i in 12:
				var a := TAU * i / 12.0
				Kit.ring(r, g, at.call(a, R), 1.2, 0.75, m["main"] if i % 2 == 0 else m["c2"], Vector3(90 if i % 2 == 0 else 0, 0, -rad_to_deg(a)))
		"flame":  # 고리 바깥이 불혀
			Kit.ring(r, g, Vector3.ZERO, R, 1.4, m["main"])
			for i in 11:
				var a := TAU * i / 11.0
				Kit.plate(r, _n(g, at.call(a, R + 0.2), Vector3(0, 0, -rad_to_deg(a))), Kit.pts([-1.4, 0, 1.4, 0, 1.0, 1.4, 1.6, 2.6, -0.4, 1.6]), m["c2"], 0.8)
	var n := _n(g, Vector3(0, R + float(ds.get("lift", 1.6)), 0.6), Vector3(-12, 0, 0), float(ds.get("mk2", 0.8)))
	_setting(r, n, str(ds.get("setting", "none")), m)
	motif(r, n, str(ds.get("motif", "none")), m)


# ---------- 목걸이 ----------

## 인형에 건 목걸이(모습 amulet_look — gear_design.gd amulet_look): 끊기지 않는 V자 줄 하나와 세 도트 펜던트. 깃이 높으면 펜던트만 보인다
static func worn(r: Node3D, lk: Dictionary, dm: Dictionary, over: float) -> void:
	var f: Dictionary = lk["form"]
	var ch: Node3D = r.j["chest"]
	var z: float = float(dm["depth"]) + over
	var top := Vector3(float(dm["sh"]) * 0.44, float(dm["torso"]) * 0.98, z - 0.9)
	var at := Vector3(0, float(dm["torso"]) * 0.84, z)  # 가슴 문장 위쪽 — 겹치면 얼룩이 된다
	var cord: Material = r._mat(Color(str(f["main"])).darkened(0.1), 0, K.LEATHER)
	for s: float in [-1.0, 1.0]:
		Kit.seg(r, ch, Vector3(top.x * s, top.y, top.z), at, 0.62, 0.62, cord)
	var gem: Material = r._mat(Color(str(f["gem"])), 0, K.METAL)
	match str(f["pend"]):
		"round", "eye", "star":
			r._ball(ch, 1.55, gem, at + Vector3(0, -0.8, 0.2), Vector3(1, 1, 0.6))
		"square", "mask", "bell":
			r._box(ch, Vector3(2.6, 2.9, 0.9), gem, at + Vector3(0, -1.0, 0.2))
		_:
			r._ball(ch, 1.5, gem, at + Vector3(0, -1.0, 0.2), Vector3(0.85, 1.35, 0.6))


static func _amulet(r: Node3D, pivot: Node3D, ds: Dictionary, m: Dictionary) -> void:
	var g := _n(pivot, Vector3.ZERO, Vector3(0, -8, 0))
	var pt := func(t: float) -> Vector3:  # 목에 건 줄 모양(0 왼 위 ~ 1 오른 위), 가운데가 아래
		var a := lerpf(-2.5, 2.5, t)
		return Vector3(sin(a) * 6.6, 5.4 - cos(a) * 6.4 - maxf(cos(a), 0.0) * 1.8, 0)
	var N := 18
	match str(ds.get("cord", "chain")):
		"chain":
			for i in N:
				var p: Vector3 = pt.call((i + 0.5) / N)
				var q: Vector3 = pt.call((i + 1.0) / N)
				r._box(g, Vector3(0.9, 1.7, 0.9), m["main"] if i % 2 == 0 else m["dark"], p, Vector3(0, 0, rad_to_deg(atan2(q.y - p.y, q.x - p.x)) - 90))
		"cord", "ribbon", "braid":
			var th: float = {"cord": 0.5, "ribbon": 0.95, "braid": 0.8}[str(ds["cord"])]
			for i in N:
				Kit.seg(r, g, pt.call(float(i) / N), pt.call((i + 1.0) / N), th, th, m["c2"] if str(ds["cord"]) != "braid" or i % 2 == 0 else m["trim"])
		"beads":
			for i in 14:
				r._ball(g, 0.95 if i % 3 != 0 else 1.25, m["c2"] if i % 3 != 0 else m["trim"], pt.call((i + 0.5) / 14.0))
		"torc":  # 굵은 목테
			for i in N:
				var w := 0.8 + 0.7 * sin(PI * i / N)
				Kit.seg(r, g, pt.call(float(i) / N), pt.call((i + 1.0) / N), w, w, m["main"] if i % 2 == 0 else m["lite"])
			for t: float in [0.0, 1.0]:
				r._ball(g, 1.3, m["trim"], pt.call(t))
		"teeth":
			for i in N:
				Kit.seg(r, g, pt.call(float(i) / N), pt.call((i + 1.0) / N), 0.45, 0.45, m["c2"])
			for i in 7:
				if i != 3:
					Kit.spike(r, g, pt.call(0.2 + i * 0.1), Vector3(0, -1, 0.1), 0.7, 2.4, m["bone"])
		"double":
			for k in 2:
				for i in N:
					var p2: Vector3 = pt.call(float(i) / N)
					var q2: Vector3 = pt.call((i + 1.0) / N)
					var kk := 1.0 - k * 0.2
					Kit.seg(r, g, p2 * Vector3(kk, kk, 1), q2 * Vector3(kk, kk, 1), 0.45, 0.45, m["main"] if k == 0 else m["c2"])
	var k2 := float(ds.get("mk2", 1.25))
	var y := -3.4 - 2.6 * k2
	r._box(g, Vector3(1.3, 1.6, 1.2), m["trim"], Vector3(0, -2.9, 0.2))
	var n := _n(g, Vector3(0, y, 0.6), Vector3.ZERO, k2)
	_setting(r, n, str(ds.get("setting", "none")), m)
	motif(r, n, str(ds.get("motif", "none")), m)
	match str(ds.get("deco", "")):
		"drops":
			for s: float in [-1.0, 1.0]:
				Kit.seg(r, g, pt.call(0.5 + s * 0.12), pt.call(0.5 + s * 0.12) + Vector3(0, -2.2, 0), 0.35, 0.35, m["main"])
				r._ball(g, 0.95, m["gem"], pt.call(0.5 + s * 0.12) + Vector3(0, -2.8, 0), Vector3(0.9, 1.3, 0.9))
		"tassel":
			for x in 3:
				Kit.seg(r, g, Vector3(0, y - 2.6 * k2, 0.4), Vector3((x - 1) * 1.0, y - 2.6 * k2 - 3.4, 0.4), 0.5, 0.45, m["c2"])
		"leaves":
			for s: float in [-1.0, 1.0]:
				Kit.plate(r, _n(g, pt.call(0.5 + s * 0.14), Vector3(0, 0, s * 130.0)), Kit.pts([0, -0.6, 1.4, 1.2, 0, 3.8, -1.4, 1.2]), m["c2"], 0.7, 0.4)
		"feathers":
			for s: float in [-1.0, 1.0]:
				Kit.plate(r, _n(g, pt.call(0.5 + s * 0.13), Vector3(0, 0, 180 + s * 12.0)), Kit.pts([-0.7, 0, 0.7, 0, 1.1, 2.8, 0, 4.8, -1.1, 2.8]), m["c2"], 0.6, 0.3)


# ---------- 물림 테와 상징(반지·목걸이 함께) — 반지름 3 안팎, +z를 본다 ----------

static func _setting(r: Node3D, n: Node3D, kind: String, m: Dictionary) -> void:
	match kind:
		"bezel":
			Armor.ring(r, n, 3.1, 3.1, 1.2, m["trim"], Vector3.ZERO, Vector3(90, 0, 0), Vector3.ONE, 14)
			r._ball(n, 2.8, m["dark"], Vector3(0, 0, -0.2), Vector3(1, 1, 0.35))
		"claw":
			for i in 4:
				var a := TAU * (i + 0.5) / 4.0
				Kit.seg(r, n, Vector3(sin(a) * 1.4, cos(a) * 1.4, -0.9), Vector3(sin(a) * 2.5, cos(a) * 2.5, 1.2), 0.5, 0.35, m["trim"])
		"square":
			r._box(n, Vector3(5.8, 5.8, 1.2), m["trim"], Vector3(0, 0, -0.2))
			r._box(n, Vector3(4.4, 4.4, 1.3), m["dark"], Vector3.ZERO)
		"sun":
			for i in 10:
				var a := TAU * i / 10.0
				Kit.spike(r, n, Vector3(sin(a) * 2.4, cos(a) * 2.4, 0), Vector3(sin(a), cos(a), 0), 0.8, 1.9 if i % 2 == 0 else 1.2, m["trim"])
			r._ball(n, 2.7, m["trim"], Vector3.ZERO, Vector3(1, 1, 0.4))
		"shield":
			Kit.plate(r, n, Kit.pts([-3.0, 3.0, 3.0, 3.0, 2.8, -0.8, 0, -3.8, -2.8, -0.8]), m["trim"], 1.0)
			Kit.plate(r, n, Kit.pts([-2.1, 2.2, 2.1, 2.2, 1.9, -0.6, 0, -2.6, -1.9, -0.6]), m["dark"], 0.7, 0.4)
		"cage":
			for i in 5:
				var a := TAU * i / 5.0
				Kit.bend(r, _n(n, Vector3.ZERO, Vector3(0, rad_to_deg(a), 0)), [[0.4, 3.4, 0.4], [2.6, 1.4, 0.45], [2.6, -1.4, 0.45], [0.4, -3.4, 0.4]], m["trim"])
			for y: float in [3.4, -3.4]:
				r._ball(n, 0.9, m["trim"], Vector3(0, y, 0))
		"lozenge":
			Kit.plate(r, n, Kit.pts([0, 3.8, 3.0, 0, 0, -3.8, -3.0, 0]), m["trim"], 1.0)
		"plate":  # 고리에서 넓어진 도장 판
			Kit.plate(r, n, Kit.pts([-2.8, 1.6, -1.6, 2.6, 1.6, 2.6, 2.8, 1.6, 2.8, -1.6, 1.6, -2.6, -1.6, -2.6, -2.8, -1.6]), m["trim"], 1.2)


static func motif(r: Node3D, n: Node3D, kind: String, m: Dictionary) -> void:
	match kind:
		"round":
			r._ball(n, 2.3, m["gem"], Vector3(0, 0, 0.4), Vector3(1, 1, 0.8))
			r._ball(n, 0.8, m["gem2"], Vector3(-0.8, 0.9, 2.0), Vector3(1, 1, 0.5))
		"cut":  # 각진 보석
			Armor.facet_ball(r, n, 2.7, m["gem"], Vector3(0, 0, 0.3), Vector3(1, 1.1, 0.8), 6, 3)
			Kit.plate(r, n, Kit.pts([-1.0, 1.2, 1.0, 1.2, 1.2, 0, 0, -1.0, -1.2, 0]), m["gem2"], 0.4, 2.2)
		"long":
			Kit.gem(r, n, 1.9, m["gem"], Vector3(0, 0, 0.4), 1.9)
		"eye":
			Kit.plate(r, n, Kit.pts([-3.4, 0, -1.4, 1.9, 1.4, 1.9, 3.4, 0, 1.4, -1.9, -1.4, -1.9]), m["bone"], 0.9, 0.6)
			r._ball(n, 1.4, m["gem"], Vector3(0, 0, 1.0), Vector3(1, 1, 0.5))
			r._box(n, Vector3(0.7, 1.9, 0.5), m["hole"], Vector3(0, 0, 1.8))
		"closed_eye":
			Kit.plate(r, n, Kit.pts([-3.2, 0.4, -1.2, -1.4, 1.2, -1.4, 3.2, 0.4, 1.2, 1.6, -1.2, 1.6]), m["main"], 0.9, 0.6)
			for i in 5:
				Kit.seg(r, n, Vector3((i - 2) * 1.0, -0.8 + absf(i - 2) * 0.3, 1.2), Vector3((i - 2) * 1.4, -2.6 + absf(i - 2) * 0.4, 1.2), 0.35, 0.25, m["trim"])
			Kit.bend(r, n, [[-2.8, 0.3, 0.4], [-1.0, -0.8, 0.45], [1.0, -0.8, 0.45], [2.8, 0.3, 0.4]], m["hole"], 1.3)
		"bolt":
			Kit.plate(r, n, Kit.pts([0.8, 3.6, -2.2, -0.4, -0.3, -0.4, -1.2, -3.6, 2.2, 0.8, 0.3, 0.8]), m["glow"], 1.0, 0.8)
		"prism":
			for i in 4:
				Kit.plate(r, n, Kit.pts([(i - 2) * 1.3, 2.6, (i - 1) * 1.3, 2.6, (i - 1) * 1.3, -2.6, (i - 2) * 1.3, -2.6]), [m["gem"], m["glow"], m["c2"], m["trim"]][i], 1.0, 0.6)
		"foot":  # 발자국
			r._ball(n, 1.5, m["glow"], Vector3(-0.2, -1.2, 0.8), Vector3(0.9, 1.3, 0.5))
			for i in 4:
				r._ball(n, 0.6, m["glow"], Vector3(-1.5 + i * 0.95, 1.4 + (0.5 if i in [1, 2] else 0.0), 0.8), Vector3(1, 1.1, 0.6))
		"hand":
			r._box(n, Vector3(2.4, 2.6, 0.9), m["glow"], Vector3(0, -0.8, 0.8))
			for i in 4:
				Kit.seg(r, n, Vector3(-0.95 + i * 0.63, 0.4, 0.8), Vector3(-1.4 + i * 0.95, 2.6 - absf(i - 1.5) * 0.5, 0.8), 0.4, 0.32, m["glow"])
			Kit.seg(r, n, Vector3(1.0, -1.2, 0.8), Vector3(2.4, 0.4, 0.8), 0.45, 0.35, m["glow"])
		"wave":
			for k in 2:
				Kit.bend(r, n, [[-2.6, 0.9 - k * 1.8, 0.5], [-1.4, 1.8 - k * 1.8, 0.55], [0.0, 0.7 - k * 1.8, 0.55], [1.4, 1.8 - k * 1.8, 0.55], [2.6, 0.9 - k * 1.8, 0.4]], m["gem"] if k == 0 else m["glow"], 0.9)
		"drop":
			Kit.plate(r, n, Kit.pts([0, 3.4, 2.0, 0, 1.6, -2.0, 0, -2.8, -1.6, -2.0, -2.0, 0]), m["gem"], 1.4, 0.4)
			r._ball(n, 0.7, m["gem2"], Vector3(-0.6, -0.8, 1.6), Vector3(1, 1, 0.5))
		"skull":
			Kit.skull(r, n, Vector3(0, 0.6, 0.2), 2.2, m["bone"], m["hole"])
		"moon":
			Kit.plate(r, n, Kit.pts([0.6, 3.2, 2.4, 2.2, 3.2, 0, 2.4, -2.2, 0.6, -3.2, -1.6, -2.8, 0.4, -1.8, 1.2, 0, 0.4, 1.8, -1.6, 2.8]), m["gem"], 1.0, 0.5)
		"half":  # 해·달 반쪽씩
			Kit.plate(r, n, Kit.pts([0, 3.0, 2.2, 2.2, 3.0, 0, 2.2, -2.2, 0, -3.0]), m["gem"], 1.0, 0.5)
			Kit.plate(r, n, Kit.pts([0, 3.0, 0, -3.0, -2.2, -2.2, -3.0, 0, -2.2, 2.2]), m["c2"], 1.0, 0.5)
		"star":
			Kit.plate(r, n, Kit.pts([0, 3.8, 0.9, 0.9, 3.4, 0, 0.9, -0.9, 0, -3.8, -0.9, -0.9, -3.4, 0, -0.9, 0.9]), m["glow"], 1.0, 0.6)
		"heart":
			Kit.plate(r, n, Kit.pts([0, 1.4, 1.2, 2.6, 2.6, 2.0, 2.8, 0.4, 0, -3.2, -2.8, 0.4, -2.6, 2.0, -1.2, 2.6]), m["gem"], 1.4, 0.4)
		"lock":
			r._box(n, Vector3(4.0, 3.2, 1.6), m["trim"], Vector3(0, -0.8, 0.4))
			Kit.ring(r, n, Vector3(0, 0.9, 0.4), 1.5, 0.8, m["main"])
			r._box(n, Vector3(0.8, 1.5, 0.6), m["hole"], Vector3(0, -0.9, 1.4))
		"scale":  # 저울
			Kit.rod(r, n, -2.4, 2.4, 0.4, 0.4, m["trim"])
			Kit.seg(r, n, Vector3(-2.6, 1.8, 0.4), Vector3(2.6, 1.8, 0.4), 0.4, 0.4, m["trim"])
			for s: float in [-1.0, 1.0]:
				r._ball(n, 1.1, m["gem"], Vector3(s * 2.4, -0.4, 0.4), Vector3(1.1, 0.5, 0.8))
		"dice":
			r._box(n, Vector3(3.6, 3.6, 3.6), m["bone"], Vector3.ZERO, Vector3(24, 38, 0))
			var q := _n(n, Vector3.ZERO, Vector3(24, 38, 0))
			for p: Vector3 in [Vector3(-0.9, 0.9, 1.8), Vector3(0.9, -0.9, 1.8), Vector3(0, 0, 1.8), Vector3(-1.8, 0.7, 0.7), Vector3(-1.8, -0.7, -0.7), Vector3(0, 1.8, 0)]:
				r._ball(q, 0.5, m["hole"], p)
		"coin":
			Armor.ring(r, n, 2.8, 2.8, 0.9, m["gem"], Vector3.ZERO, Vector3(90, 0, 0), Vector3.ONE, 14)
			r._ball(n, 2.6, m["gem"], Vector3.ZERO, Vector3(1, 1, 0.2))
			r._box(n, Vector3(1.0, 2.6, 0.7), m["hole"], Vector3(0, 0, 0.6))
		"book":
			r._box(n, Vector3(4.6, 3.6, 0.8), m["c2"], Vector3(0, 0, 0.2))
			for s: float in [-1.0, 1.0]:
				r._box(n, Vector3(2.1, 3.0, 0.9), m["bone"], Vector3(s * 1.1, 0, 0.6), Vector3(0, -s * 12.0, 0))
		"compass":
			Kit.ring(r, n, Vector3(0, 0, 0.4), 2.5, 0.6, m["trim"])
			Kit.plate(r, n, Kit.pts([0, 2.8, 0.8, 0, -0.8, 0]), m["glow"], 0.7, 0.8)
			Kit.plate(r, n, Kit.pts([0, -2.8, 0.8, 0, -0.8, 0]), m["main"], 0.7, 0.8)
		"mask":  # 웃는 가면
			Kit.plate(r, n, Kit.pts([-2.6, 2.6, 2.6, 2.6, 2.4, -0.8, 0, -3.2, -2.4, -0.8]), m["gem"], 1.2, 0.4)
			for s: float in [-1.0, 1.0]:
				r._box(n, Vector3(1.2, 0.7, 0.5), m["hole"], Vector3(s * 1.1, 1.0, 1.4), Vector3(0, 0, s * 16.0))
			Kit.bend(r, n, [[-1.2, -0.6, 0.3], [0, -1.5, 0.35], [1.2, -0.6, 0.3]], m["hole"], 1.5)
		"feather":
			Kit.plate(r, n, Kit.pts([0.2, 3.8, 1.7, 1.6, 1.8, -1.2, 0.6, -2.6, 0, -4.2, -0.5, -2.6, -1.6, -1.0, -1.2, 1.6]), m["gem"], 0.9, 0.5)
			Kit.seg(r, n, Vector3(0, -4.0, 1.2), Vector3(0.2, 3.0, 1.2), 0.3, 0.2, m["trim"])
			for y: float in [1.2, -0.6]:
				r._box(n, Vector3(1.6, 0.5, 0.6), m["hole"], Vector3(1.0, y, 1.0), Vector3(0, 0, 28))
		"leaf":
			Kit.plate(r, n, Kit.pts([0, 3.6, 1.8, 1.6, 2.2, -0.6, 0.4, -2.6, 0, -3.6, -0.4, -2.6, -2.2, -0.6, -1.8, 1.6]), m["gem"], 0.9, 0.5)
			Kit.seg(r, n, Vector3(0, -3.4, 1.1), Vector3(0, 2.6, 1.1), 0.3, 0.2, m["trim"])
		"shard":  # 부러진 결정
			Kit.plate(r, n, Kit.pts([0.6, 4.0, 1.9, 1.0, 1.2, -2.4, 0, -3.8, -1.6, -1.0, -0.8, 1.6]), m["gem"], 1.6, 0.4)
			Kit.plate(r, n, Kit.pts([0.6, 3.4, 0.9, 0.6, 0.2, -2.6, -0.6, 0.4]), m["gem2"], 0.5, 1.4)
		"cluster":
			for e: Array in [[0.0, 0.4, 4.2], [-1.5, -0.4, 2.8], [1.4, -0.6, 3.2]]:
				Kit.spike(r, n, Vector3(e[0], -1.8, 0.4), Vector3(e[0] * 0.3, 1, 0.15), 1.2, e[2], m["gem"] if e[0] == 0.0 else m["glow"])
		"bell":
			Armor.ring(r, n, 1.0, 2.5, 3.6, m["gem"], Vector3(0, 0.2, 0.4), Vector3.ZERO, Vector3.ONE, 12)
			Armor.ring(r, n, 2.5, 2.8, 0.9, m["trim"], Vector3(0, -1.8, 0.4), Vector3.ZERO, Vector3.ONE, 12)
			r._ball(n, 1.1, m["gem"], Vector3(0, 2.0, 0.4))
			r._ball(n, 0.8, m["hole"], Vector3(0, -2.7, 0.4))
		"lantern":
			for y: float in [2.2, -2.2]:
				Armor.ring(r, n, 1.4, 1.9, 0.9, m["trim"], Vector3(0, y, 0.4), Vector3.ZERO if y > 0 else Vector3(180, 0, 0), Vector3.ONE, 8)
			r._ball(n, 1.6, m["glow"], Vector3(0, 0, 0.4), Vector3(1, 1.2, 1))
			for s: float in [-1.0, 1.0]:
				Kit.seg(r, n, Vector3(s * 1.6, -2.0, 0.6), Vector3(s * 1.6, 2.0, 0.6), 0.35, 0.35, m["trim"])
		"note":
			r._ball(n, 1.2, m["gem"], Vector3(-1.0, -1.8, 0.6), Vector3(1.2, 0.9, 0.7))
			Kit.seg(r, n, Vector3(0.0, -1.8, 0.6), Vector3(0.0, 3.0, 0.6), 0.4, 0.4, m["gem"])
			Kit.bend(r, n, [[0.0, 3.0, 0.6], [1.6, 1.8, 0.5], [1.4, 0.4, 0.25]], m["gem"], 0.6)
		"lips":  # 귀엣말: 입
			Kit.plate(r, n, Kit.pts([-3.0, 0.2, -1.0, 1.6, 0, 1.0, 1.0, 1.6, 3.0, 0.2]), m["gem"], 1.2, 0.5)
			Kit.plate(r, n, Kit.pts([-2.6, -0.3, 2.6, -0.3, 0.8, -1.8, -0.8, -1.8]), m["gem"], 1.2, 0.6)
		"ghost":
			Kit.plate(r, n, Kit.pts([-1.8, -1.2, -2.0, 1.4, 0, 3.4, 2.0, 1.4, 1.8, -1.2, 2.4, -3.4, 0.9, -2.2, 0, -3.6, -0.9, -2.2, -2.4, -3.4]), m["glow"], 1.0, 0.5)
			for s: float in [-1.0, 1.0]:
				r._ball(n, 0.55, m["hole"], Vector3(s * 0.8, 1.0, 1.4))
		"fist":
			r._box(n, Vector3(3.8, 3.2, 2.0), m["gem"], Vector3(0, 0, 0.4))
			for i in 4:
				r._ball(n, 0.65, m["trim"], Vector3(-1.45 + i * 0.97, 1.3, 1.5))
			r._box(n, Vector3(3.0, 1.0, 1.0), m["trim"], Vector3(0.2, -0.8, 1.6))
		"coil":
			for i in 14:
				var a := i * 0.62
				var b := (i + 1) * 0.62
				Kit.seg(r, n, Vector3(sin(a), cos(a), 0) * (3.2 - i * 0.2) + Vector3(0, 0, 0.6), Vector3(sin(b), cos(b), 0) * (3.0 - i * 0.2) + Vector3(0, 0, 0.6), 0.75 - i * 0.02, 0.75 - i * 0.02, m["gem"] if i % 3 != 2 else m["glow"])
		"shell":
			for i in 5:
				var a := deg_to_rad((i - 2) * 24.0)
				Kit.plate(r, n, Kit.pts([0, -2.4, sin(a - 0.2) * 5.4, -2.4 + cos(a - 0.2) * 5.2, sin(a) * 5.8, -2.4 + cos(a) * 5.8, sin(a + 0.2) * 5.4, -2.4 + cos(a + 0.2) * 5.2]), m["gem"] if i % 2 == 0 else m["trim"], 0.9, 0.5)
		"horn":  # 뿔피리
			Kit.bend(r, n, [[-2.8, 2.0, 0.4], [-1.6, -0.4, 0.8], [0.6, -1.6, 1.3], [3.0, -0.6, 1.9]], m["bone"], 0.6)
			Kit.seg(r, n, Vector3(2.8, -0.7, 0.6), Vector3(3.4, -0.3, 0.6), 2.0, 2.0, m["trim"])
		"hourglass":
			for s: float in [-1.0, 1.0]:
				Kit.plate(r, n, Kit.pts([-1.9, s * 2.4, 0, 0, 1.9, s * 2.4]) if s > 0 else Kit.pts([-1.9, -2.4, 1.9, -2.4, 0, 0]), m["glow"], 1.2, 0.4)
				r._box(n, Vector3(4.8, 1.0, 2.0), m["trim"], Vector3(0, s * 2.8, 0.4))
		"ear":
			Kit.plate(r, n, Kit.pts([-1.6, -3.2, 1.0, -2.8, 2.2, 0.4, 0.4, 4.2, -1.8, 1.0]), m["gem"], 1.1, 0.4)
			Kit.plate(r, n, Kit.pts([-0.8, -2.0, 0.6, -1.8, 1.0, 0.4, 0.2, 2.6, -0.8, 0.6]), m["hole"], 0.5, 1.0)
		"scroll":
			r._box(n, Vector3(3.8, 5.0, 0.8), m["bone"], Vector3(0, 0, 0.4))
			for y: float in [2.7, -2.7]:
				Kit.seg(r, n, Vector3(-2.5, y, 0.6), Vector3(2.5, y, 0.6), 0.85, 0.85, m["bone"])
			for i in 3:
				r._box(n, Vector3(2.6 - i * 0.5, 0.5, 0.4), m["hole"], Vector3(-0.2, 1.4 - i * 1.1, 1.0))
			r._ball(n, 0.9, m["gem"], Vector3(1.0, -2.0, 1.1), Vector3(1, 1, 0.5))
		"brain":  # 생각: 겹친 물결 고리
			for i in 3:
				Kit.ring(r, n, Vector3(0, 0, 0.4 + i * 0.3), 2.9 - i * 1.0, 0.55, m["glow"] if i % 2 == 0 else m["trim"])
			r._ball(n, 0.7, m["glow"], Vector3(0, 0, 1.4))
		"flame":
			Kit.plate(r, n, Kit.pts([0, -3.4, 2.2, -1.8, 2.4, 0.4, 1.4, 1.2, 1.6, 2.8, 0.4, 2.0, -0.4, 4.0, -1.4, 1.8, -2.4, 0.4, -2.2, -1.8]), m["glow"], 1.0, 0.5)
			Kit.plate(r, n, Kit.pts([0, -2.6, 1.0, -1.2, 0.4, 0.6, -0.4, 1.4, -1.0, -1.0]), m["gem2"], 0.6, 1.0)
		"lens":
			Kit.ring(r, n, Vector3(0, 0, 0.5), 2.8, 0.9, m["trim"])
			r._ball(n, 2.4, m["glow"], Vector3(0, 0, 0.4), Vector3(1, 1, 0.3))
			Kit.seg(r, n, Vector3(-1.2, 0.4, 1.2), Vector3(0.2, 1.6, 1.2), 0.35, 0.35, m["gem2"])
		"key":
			Kit.ring(r, n, Vector3(0, 2.0, 0.6), 1.4, 0.8, m["trim"])
			Kit.seg(r, n, Vector3(0, 0.8, 0.6), Vector3(0, -3.6, 0.6), 0.5, 0.5, m["trim"])
			for y: float in [-3.2, -1.8]:
				r._box(n, Vector3(1.6, 0.8, 0.9), m["trim"], Vector3(0.9, y, 0.6))
		"tooth":
			Kit.bend(r, n, [[0, 2.6, 1.3], [0.4, 0, 1.0], [-0.6, -3.4, 0.15]], m["bone"], 0.5)
			Armor.ring(r, n, 1.5, 1.5, 1.1, m["trim"], Vector3(0, 2.2, 0.5), Vector3.ZERO, Vector3.ONE, 10)
		"cross_blades":
			for s: float in [-1.0, 1.0]:
				Kit.seg(r, n, Vector3(-s * 2.4, -2.6, 0.5), Vector3(s * 2.6, 3.0, 0.5), 0.5, 0.35, m["trim"])
				Kit.seg(r, n, Vector3(-s * 2.5, -1.2, 0.7), Vector3(-s * 1.0, -2.4, 0.7), 0.4, 0.4, m["gem"])

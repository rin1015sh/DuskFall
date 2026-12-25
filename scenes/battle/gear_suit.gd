extends RefCounted
## 갑옷·옷 모형(2026-12-25): 디자인 부품(gear_designs.json)대로 몸통 body·자락 skirt·소매 arm·어깨 shoulder·깃 collar·가슴 chest·
## 다리 leg·허리띠 belt·등 back을 관절에 짓는다. 부품은 모두 몸에 붙어 있다(떠 있는 장식·등 가시·어깨 가시 없음).
## 가슴·어깨 판은 몸보다 1~3도트만 크다 — 팔 움직임을 막아 보이지 않게. 좌표: 오른쪽 = -x, 앞 = +z, chest 관절 = 허리 높이.

const Kit := preload("res://scenes/battle/gear_kit.gd")
const Armor := preload("res://scenes/battle/doll_armor.gd")
const Cloth := preload("res://scenes/battle/doll_cloth.gd")
const Design := preload("res://scripts/rules/gear_design.gd")
const Shields := preload("res://scenes/battle/gear_shields.gd")
enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }
const KIND := {"cloth": K.CLOTH, "leather": K.LEATHER, "metal": K.METAL, "wood": K.WOOD, "skin": K.SKIN, "fur": K.HAIR}
const PAT := {"": 0, "chain": 1, "scale": 2, "studs": 3, "quilt": 5, "bands": 6, "fold": 7}
const SIDES := {"r": -1.0, "l": 1.0}
const T := 0.7  # 껍데기 두께


## 자락 천: 앞(각 0)에서 a0 ~ a1(도)까지만 두른 원뿔 판, 끝단 모양 hem. 안팎이 모두 보인다. 가운데 = 원점(doll_cloth 셰이더 규칙)
static func drape(r: Node3D, parent: Node3D, r0: float, r1: float, h: float, a0: float, a1: float, hem: String, deep: float, mt: Material, pos: Vector3, scl := Vector3.ONE, rot := Vector3.ZERO) -> MeshInstance3D:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var n := maxi(4, int(round((a1 - a0) / 15.0)))
	if n % 2 == 1:
		n += 1
	var rows := 3
	var pt := func(i: int, k: int) -> Vector3:
		var a := deg_to_rad(lerpf(a0, a1, float(i) / n))
		var ext := 0.0
		match hem:
			"points":
				ext = deep if i % 2 == 1 else 0.0
			"tatter":
				ext = deep * [0.2, 0.9, 0.0, 0.6, 0.3, 1.0, 0.1, 0.7][i % 8]
			"leaf":
				ext = deep * (1.0 if i % 4 == 2 else (0.55 if i % 2 == 1 else 0.0))
			"tail":  # 뒤가 길다
				ext = deep * (1.0 - cos(a)) * 0.5
			"peak":  # 앞이 뾰족
				ext = deep * pow(maxf(cos(a), 0.0), 4.0)
		var t := float(k) / rows
		var y := h * 0.5 - (h + ext) * t
		var rr := lerpf(r0, r1, t * (h + ext) / h)
		return Vector3(sin(a) * rr, y, cos(a) * rr)
	for side: float in [1.0, -1.0]:
		for i in n:
			for k in rows:
				var p00: Vector3 = pt.call(i, k)
				var p10: Vector3 = pt.call(i + 1, k)
				var p01: Vector3 = pt.call(i, k + 1)
				var p11: Vector3 = pt.call(i + 1, k + 1)
				var q := [p00, p10, p11, p00, p11, p01]
				if side < 0.0:
					q.reverse()
				for v: Vector3 in q:
					var nn := Vector3(v.x, (r1 - r0) / h * 0.6 * maxf(r0, 1.0), v.z).normalized()
					st.set_normal(nn * side)
					st.add_vertex(v if side > 0.0 else v * Vector3(0.97, 1, 0.97))
	return r._mesh(parent, st.commit(), mt, pos, rot, scl)


static func build(r: Node3D, armor: Dictionary, dm: Dictionary) -> void:
	var d: Dictionary = armor["design"]
	var c: Dictionary = d.get("c", {})
	var kind: int = KIND.get(str(d.get("mk", "cloth")), K.CLOTH)
	var pat: int = PAT.get(str(d.get("pat", "")), 0)
	var main := Design.color(str(c.get("main", "wood")))
	var c2 := Design.color(str(c.get("c2", c.get("main", "wood"))))
	var trim := Design.color(str(c.get("trim", "iron")))
	if not r.look.has("photo") and trim.get_luminance() - main.get_luminance() > 0.1:
		trim = trim.lerp(main, 0.5)  # 인형에서 테는 한 도트가 안 된다 — 바탕과 너무 벌어지면 흰 점으로 끊겨 보인다
	var under := Design.color(str(c.get("under", "dark")))
	if r.look.has("tunic") and str(d.get("uk", "cloth")) == "cloth" and not armor.get("clothes", false):
		under = Color(str(r.look["tunic"])).darkened(0.08)  # 갑옷 밑 옷은 클래스 색 — 멀리서도 누가 누군지
	var tk: int = KIND.get(str(d.get("tk", "metal")), K.METAL)
	var m := {
		"main_c": main, "c2_c": c2, "trim_c": trim, "kind": kind, "tk": tk, "pat": pat,
		"main": r._mat(main, pat, kind), "plain": r._mat(main, 0, kind), "lite": r._mat(main.lightened(0.1), 0, kind), "shade": r._mat(main.darkened(0.24), 0, kind),
		"c2": r._mat(c2, 0, KIND.get(str(d.get("ck", "cloth")), K.CLOTH)), "trim": r._mat(trim, 0, tk), "trim2": r._mat(Design.color(str(c.get("trim2", c.get("trim", "iron")))), 0, K.METAL),
		"under": r._mat(under, PAT.get(str(d.get("up", "")), 0), KIND.get(str(d.get("uk", "cloth")), K.CLOTH)), "under_c": under,
		"gem": r._mat(Design.color(str(c.get("gem", "iron"))), 0, K.METAL), "glow": r._mat(Design.color(str(c.get("glow", c.get("gem", "amber")))), 4),
		"strap": r._mat(Color("#3a2a1e"), 0, K.LEATHER), "fur": r._mat(Design.color(str(c.get("fur", "ash"))), 0, K.HAIR),
		"bone": r._mat(Design.color(str(c.get("bone", "bone"))), 0, K.SKIN), "hole": r._mat(Color("#1a1418"), 4), "cloth": r._mat(c2, 0, K.CLOTH), "dark": r._mat(main.darkened(0.45), 0, kind),
		"grip": r._mat(Color("#3a2a1e"), 0, K.LEATHER), "has_gem": c.has("gem"),
		"soft": r._mat(trim.darkened(0.16), 0, K.CLOTH if tk != K.LEATHER else K.LEATHER), "buckle": r._mat(trim.darkened(0.08), 0, K.LEATHER),  # 단·버클: 번쩍이지 않는 쇠(흰 점이 줄지어 뜨지 않게)
	}
	var b := {"zs": (dm["depth"] + T) / (dm["sh"] + T), "zw": (dm["depth"] + T) / (dm["waist"] + T), "front": dm["depth"] + T}
	_legs(r, dm, d, m)
	_body(r, dm, d, m, b)
	_arms(r, dm, d, m)
	for s: String in str(d.get("skirt", "none")).split("+"):
		_skirt(r, dm, d, m, b, s)
	_belt(r, dm, d, m, b)
	for s: String in str(d.get("chest", "none")).split("+"):
		_chest(r, dm, m, b, s)
	_shoulder(r, dm, d, m, b)
	_collar(r, dm, d, m, b)
	_back(r, dm, d, m, b)


# ---------- 다리 ----------

static func _legs(r: Node3D, dm: Dictionary, d: Dictionary, m: Dictionary) -> void:
	var j: Dictionary = r.j
	var lr: float = dm["lr"]
	var pants: Material = r._mat((m["under_c"] as Color).lerp(Color("#454048"), 0.6) if not r.look.get("carved", false) else (m["main_c"] as Color).darkened(0.12), 0, K.CLOTH)  # carved = 통째로 깎은 석상
	r._ball(j["hips"], dm["waist"] + T * 0.6, pants, Vector3(0, -0.5, 0), Vector3(1.0, 0.72, (dm["depth"] + T) / (dm["waist"] + T)))
	for sd: String in ["r", "l"]:
		r._shell("hip_" + sd, lr + T * 0.5, dm["thigh"], pants)
		r._shell("knee_" + sd, lr * 0.85 + T * 0.5, dm["shin"] * 0.97, pants)
		var hip: Node3D = j["hip_" + sd]
		var knee: Node3D = j["knee_" + sd]
		match str(d.get("leg", "none")):
			"plate":  # 넓적다리 판 + 무릎 덮개 + 정강이
				r._shell("hip_" + sd, lr + T, dm["thigh"] * 0.86, m["shade"])
				r._shell("knee_" + sd, lr * 0.85 + T, dm["shin"] * 0.8, m["plain"])
				Armor.facet_ball(r, knee, lr * 1.22, m["lite"], Vector3(0, 0.2, lr * 0.45), Vector3(1.0, 1.0, 0.85), 6, 3)
				Armor.ring(r, knee, lr * 1.12, lr * 1.2, 0.9, m["trim"], Vector3(0, 1.5, 0.1))
			"heavy":  # 두꺼운 통 정강이 + 네모 무릎
				r._shell("hip_" + sd, lr + T * 1.2, dm["thigh"] * 0.86, m["shade"])
				Armor.ring(r, knee, lr * 1.15, lr * 1.5, dm["shin"] * 0.86, m["plain"], Vector3(0, -dm["shin"] * 0.5, 0), Vector3.ZERO, Vector3.ONE, 6)
				r._box(knee, Vector3(lr * 2.1, 3.2, 1.6), m["trim"], Vector3(0, 0.3, lr * 0.95))
			"mail":
				r._shell("hip_" + sd, lr + T, dm["thigh"] * 0.8, m["main"])
			"pads":  # 넓적다리 가죽 덮개
				r._shell("hip_" + sd, lr + T * 0.9, dm["thigh"] * 0.62, m["plain"])
				Armor.ring(r, hip, lr + T * 1.2, lr + T * 1.2, 0.9, m["strap"], Vector3(0, -dm["thigh"] * 0.5, 0), Vector3.ZERO, Vector3.ONE, 10)
			"wrap":  # 감은 천 각반
				for k in 4:
					Armor.ring(r, knee, lr * 0.85 + T, lr * 0.85 + T + 0.15, 1.3, m["c2"] if k % 2 == 0 else m["shade"], Vector3(0, -1.6 - k * 2.0, 0), Vector3(0, 0, 9.0 * (1 if k % 2 == 0 else -1)), Vector3.ONE, 10)
			"loose":  # 품 넓은 바지
				Armor.ring(r, hip, lr + 0.6, lr + 2.0, dm["thigh"], m["plain"], Vector3(0, -dm["thigh"] * 0.5, 0), Vector3.ZERO, Vector3.ONE, 10)
				Armor.ring(r, knee, lr + 2.0, lr + 0.4, dm["shin"] * 0.55, m["plain"], Vector3(0, -dm["shin"] * 0.26, 0), Vector3.ZERO, Vector3.ONE, 10)


# ---------- 몸통 ----------

static func _body(r: Node3D, dm: Dictionary, d: Dictionary, m: Dictionary, b: Dictionary) -> void:
	var ch: Node3D = r.j["chest"]
	var sh: float = dm["sh"]
	var wa: float = dm["waist"]
	var to: float = dm["torso"]
	var zs: float = b["zs"]
	var f: float = b["front"]
	var kind := str(d.get("body", "soft"))
	if kind == "bare":
		return
	var soft: Material = m["main"] if kind in ["soft", "mail", "wrap", "scales"] else m["under"]
	Armor.ring(r, ch, sh + T, wa + T, to + 0.6, soft, Vector3(0, to * 0.5 - 0.2, 0), Vector3.ZERO, Vector3(1, 1, zs), 14)
	Armor.facet_ball(r, ch, sh + T, soft, Vector3(0, to - 0.6, 0), Vector3(1, 0.42, zs), 14, 4)
	var o := T + 0.45
	var czs: float = (dm["depth"] + T + 0.7) / (sh + o)
	match kind:
		"wrap":  # 엇갈린 앞섶
			for s: float in [-1.0, 1.0]:
				r._box(ch, Vector3(2.6, to * 0.78, 0.6), m["c2"], Vector3(s * sh * 0.3, to * 0.66, f + (0.25 if s < 0 else 0.0)), Vector3(-6, 0, -s * 27.0))
		"vest":  # 앞이 열린 조끼(속옷이 가운데 보인다)
			drape(r, ch, sh + o, wa + o, to * 0.98, 24, 336, "", 0, m["main"], Vector3(0, to * 0.47, 0), Vector3(1, 1, czs))
			Armor.facet_ball(r, ch, sh + o, m["main"], Vector3(0, to - 0.8, -0.8), Vector3(1, 0.42, zs), 14, 4)
			for s: float in [-1.0, 1.0]:
				r._box(ch, Vector3(1.0, to * 0.84, 0.6), m["trim"], Vector3(s * 2.9, to * 0.5, f + 0.25), Vector3(-4, 0, -s * 2.0))
		"cuirass", "half", "fluted", "ridge":
			var full := kind != "half"
			var bot := lerpf(wa, sh, 0.35 if kind == "fluted" else 0.6) + o
			Armor.ring(r, ch, sh + o, bot, to * 0.52, m["main"], Vector3(0, to * 0.7, 0.15), Vector3.ZERO, Vector3(1, 1, czs))
			Armor.facet_ball(r, ch, sh + o, m["main"], Vector3(0, to * 0.95 - 0.4, 0.1), Vector3(1, 0.36, czs), 8, 3)
			Armor.rim(r, ch, bot - 0.05, m["trim"], Vector3(0, to * 0.45, 0.15), Vector3.ZERO, Vector3(1, 1, czs))
			if full:
				for i in 2:
					var a := lerpf(wa, sh, 0.42 - i * 0.18) + o
					Armor.ring(r, ch, a, a - 0.3, to * 0.13, m["shade"] if i == 0 else m["plain"], Vector3(0, to * (0.34 - i * 0.15), 0.12), Vector3.ZERO, Vector3(1, 1, (dm["depth"] + T + 0.55) / a))
			if kind == "fluted":  # 부챗살로 퍼진 골
				for k in 5:
					var x := (k - 2) * 1.0
					r._box(ch, Vector3(0.7, to * 0.46, 0.7), m["lite"] if k % 2 == 0 else m["shade"], Vector3(x * 1.7, to * 0.7, f + 0.75 - absf(x) * 0.35), Vector3(3, x * 9.0, -x * 9.0))
			elif kind == "ridge":
				Kit.plate(r, ch, Kit.pts([-1.1, to * 0.96, 1.1, to * 0.96, 0.9, to * 0.5, 0, to * 0.36, -0.9, to * 0.5]), m["trim"], 1.0, f + 0.55)
		"box":  # 성벽 같은 통판 — 넓고 곧다
			for i in 3:
				var a2 := sh + o + 0.7 - i * 0.75
				Armor.ring(r, ch, a2, a2 - 0.2, to * 0.31, m["main"] if i % 2 == 0 else m["shade"], Vector3(0, to * (0.82 - i * 0.31), 0.1), Vector3.ZERO, Vector3(1, 1, (dm["depth"] + T + 1.3) / a2), 6)
				Armor.ring(r, ch, a2 + 0.25, a2 + 0.25, 0.8, m["trim"], Vector3(0, to * (0.67 - i * 0.31), 0.1), Vector3.ZERO, Vector3(1, 1, (dm["depth"] + T + 1.4) / a2), 6)
			Armor.facet_ball(r, ch, sh + o + 0.6, m["main"], Vector3(0, to * 0.95, 0), Vector3(1, 0.34, czs), 6, 3)
		"lamellar":  # 끈으로 엮은 띠 갑옷
			for i in 5:
				var t := 1.0 - i / 5.0
				var a3 := lerpf(wa, sh, t) + o
				Armor.ring(r, ch, a3 - 0.15, a3 + 0.35, to * 0.15, m["main"], Vector3(0, to * (0.9 - i * 0.185), 0), Vector3.ZERO, Vector3(1, 1, czs), 14)
				Armor.ring(r, ch, a3 - 0.1, a3 - 0.1, 0.8, m["trim"], Vector3(0, to * (0.9 - i * 0.185) - to * 0.09, 0), Vector3.ZERO, Vector3(1, 1, czs), 14)
			Armor.facet_ball(r, ch, sh + o - 0.2, m["plain"], Vector3(0, to - 0.7, 0), Vector3(1, 0.4, zs), 14, 4)
		"bark":  # 겹쳐 댄 나무껍질
			for i in 9:
				var a4 := TAU * i / 9.0
				var up := to * (0.86 + 0.1 * sin(i * 2.7))
				var n := Node3D.new()
				n.position = Vector3(sin(a4) * (sh - 0.4), 0, cos(a4) * (dm["depth"] + 0.1))
				n.rotation.y = a4
				ch.add_child(n)
				Kit.plate(r, n, Kit.pts([-2.0, to * 0.06, -0.4, -0.6, 1.8, to * 0.1, 2.4, up * 0.7, 1.2, up, -0.6, up * 0.9, -2.3, up * 0.98]), m["main"] if i % 2 == 0 else m["shade"], 1.0, 0.7, 0.8)
		"ribs":  # 속옷 위 갈비 틀
			r._box(ch, Vector3(1.4, to * 0.78, 1.0), m["bone"], Vector3(0, to * 0.54, f + 0.3))
			for k in 4:
				var a5 := lerpf(wa, sh, 0.95 - k * 0.2) + T + 0.35
				Armor.ring(r, ch, a5, a5 - 0.2, 1.2, m["bone"], Vector3(0, to * (0.86 - k * 0.17), 0), Vector3(-6, 0, 0), Vector3(1, 1, czs), 12)
		"harness":  # 맨속옷 위 넓은 띠 두 줄
			for s: float in [-1.0, 1.0]:
				for z: float in [1.0, -1.0]:
					r._box(ch, Vector3(2.4, to * 1.06, 0.6), m["main"], Vector3(s * sh * 0.12, to * 0.52, z * (f + 0.2)), Vector3(0, 0, s * z * 30.0))
			Kit.ring(r, ch, Vector3(0, to * 0.52, f + 0.8), 1.5, 0.8, m["trim"])
		"coat", "doublet":
			drape(r, ch, sh + o - 0.2, wa + o, to * 1.0, -180, 180, "", 0, m["main"], Vector3(0, to * 0.47, 0), Vector3(1, 1, czs))
			Armor.facet_ball(r, ch, sh + o - 0.2, m["main"], Vector3(0, to - 0.7, 0), Vector3(1, 0.42, zs), 14, 4)
			r._box(ch, Vector3(0.7, to * 0.9, 0.5), m["dark"], Vector3(0.0 if kind == "doublet" else 1.4, to * 0.5, f + 0.5))
		"brig":  # 천을 씌운 판: 앞 두 짝 + 가로 못 줄
			drape(r, ch, sh + o, wa + o, to * 0.98, -180, 180, "", 0, m["main"], Vector3(0, to * 0.48, 0), Vector3(1, 1, czs))
			Armor.facet_ball(r, ch, sh + o, m["plain"], Vector3(0, to - 0.7, 0), Vector3(1, 0.42, zs), 12, 4)
			for k in 3:
				Armor.ring(r, ch, lerpf(wa, sh, 0.8 - k * 0.28) + o + 0.15, lerpf(wa, sh, 0.8 - k * 0.28) + o + 0.1, 0.7, m["trim"], Vector3(0, to * (0.78 - k * 0.24), 0), Vector3.ZERO, Vector3(1, 1, czs), 14)
			r._box(ch, Vector3(1.6, to * 0.86, 0.6), m["strap"], Vector3(0, to * 0.5, f + 0.5))
	if kind == "mail":
		Armor.ring(r, ch, sh * 0.55, sh * 0.84, 2.6, m["main"], Vector3(0, to + 0.2, -0.3), Vector3.ZERO, Vector3(1, 1, 0.95), 10)


# ---------- 팔 ----------

static func _arms(r: Node3D, dm: Dictionary, d: Dictionary, m: Dictionary) -> void:
	var ar: float = dm["ar"]
	var arm: float = dm["arm"]
	for sd: String in ["r", "l"]:
		var s: float = SIDES[sd]
		var el: Node3D = r.j["elbow_" + sd]
		var sj: Node3D = r.j["shoulder_" + sd]
		match str(d.get("arm", "short")):
			"bare":
				pass
			"none":  # 맨팔(어깨 구멍 단만)
				Armor.ring(r, sj, ar + 0.7, ar + 0.6, 1.2, m["shade"], Vector3(0, -0.2, 0), Vector3(0, 0, -s * 20.0), Vector3.ONE, 10)
			"short":
				r._shell("shoulder_" + sd, ar + T, arm * 0.3, m["plain"])
				Armor.ring(r, sj, ar + 1.0, ar + 1.1, 1.3, m["trim"] if m["tk"] != K.METAL else m["shade"], Vector3(0, -arm * 0.3 - ar * 0.75, 0), Vector3.ZERO, Vector3.ONE, 10)
			"long", "mail":
				var mt: Material = m["main"] if str(d["arm"]) == "mail" else m["plain"]
				r._shell("shoulder_" + sd, ar + T, arm * 0.5, mt)
				r._shell("elbow_" + sd, ar * 0.88 + T, arm * 0.36, mt)
				Armor.ring(r, el, ar + 0.75, ar + 0.85, 1.4, m["soft"], Vector3(0, -arm * 0.37, 0), Vector3.ZERO, Vector3.ONE, 10)
			"under":  # 속옷 소매 + 가죽 토시
				r._shell("shoulder_" + sd, ar + T * 0.8, arm * 0.5, m["under"])
				r._shell("elbow_" + sd, ar * 0.88 + T * 0.7, arm * 0.3, m["under"])
				Armor.ring(r, el, ar + 0.5, ar + 0.9, arm * 0.24, m["plain"], Vector3(0, -arm * 0.24, 0), Vector3.ZERO, Vector3.ONE, 10)
			"bell":  # 팔꿈치 아래로 벌어진 소매
				r._shell("shoulder_" + sd, ar + T, arm * 0.5, m["plain"])
				drape(r, el, ar + T, ar * 2.1, arm * 0.36, -180, 180, str(d.get("cuff", "")), 1.6, m["plain"], Vector3(0, -arm * 0.18, 0))
				if str(d.get("cuff", "")) == "":
					Armor.ring(r, el, ar * 2.05, ar * 2.15, 1.3, m["soft"], Vector3(0, -arm * 0.35, 0), Vector3.ZERO, Vector3.ONE, 12)
			"wide":  # 어깨부터 넓은 도포 소매
				r._shell("shoulder_" + sd, ar + T, arm * 0.3, m["plain"])  # 어깨 끝 살이 비치지 않게
				Armor.ring(r, sj, ar + T, ar * 1.7, arm * 0.5, m["plain"], Vector3(0, -arm * 0.25, 0), Vector3.ZERO, Vector3.ONE, 10)
				drape(r, el, ar * 1.6, ar * 2.4, arm * 0.4, -180, 180, "tail", 2.2, m["plain"], Vector3(0, -arm * 0.17, 0))
				Armor.ring(r, el, ar * 1.2, ar * 1.2, 1.0, m["c2"], Vector3(0, -arm * 0.34, 0), Vector3.ZERO, Vector3.ONE, 10)
			"puff":  # 부푼 어깨 + 붙은 팔(궁정 옷)
				Armor.facet_ball(r, sj, ar * 1.75, m["c2"], Vector3(s * 0.3, -1.6, 0), Vector3(1, 1.15, 1), 10, 5)
				for k in 3:
					r._box(sj, Vector3(0.8, ar * 3.2, 0.6), m["plain"], Vector3(s * 0.3 + (k - 1) * 1.7, -1.6, ar * 1.6 - absf(k - 1.0) * 0.8), Vector3(0, (k - 1) * 30.0, 0))
				r._shell("shoulder_" + sd, ar + T * 0.6, arm * 0.5, m["plain"])
				r._shell("elbow_" + sd, ar * 0.88 + T * 0.7, arm * 0.36, m["plain"])
				Armor.ring(r, el, ar + 0.4, ar + 1.2, 1.6, m["soft"], Vector3(0, -arm * 0.36, 0), Vector3.ZERO, Vector3.ONE, 10)
			"wraps":  # 감은 천
				r._shell("shoulder_" + sd, ar + T * 0.7, arm * 0.28, m["plain"])
				for k in 4:
					Armor.ring(r, el, ar + 0.35, ar + 0.5, 1.3, m["c2"] if k % 2 == 0 else m["shade"], Vector3(0, -0.8 - k * 1.7, 0), Vector3(0, 0, 10.0 * (1 if k % 2 == 0 else -1)), Vector3.ONE, 10)
			"plate":  # 판 팔: 위팔 → 팔꿈치 덮개 → 아래팔(칼과 헷갈리지 않게 짙은 단)
				# 앞으로 뻗은 팔은 빛을 바로 받아 칼날처럼 하얗게 보인다 — 번쩍임 없는 짙은 쇠 마디 + 마디 사이 가죽 줄
				var low: Material = r._mat((m["main_c"] as Color).darkened(0.42), 0, K.CLOTH)
				r._shell("shoulder_" + sd, ar + T, arm * 0.5, low)
				for k in 2:
					Armor.ring(r, el, ar + 0.55, ar + 0.95, arm * 0.13, low, Vector3(0, -arm * (0.13 + k * 0.17), 0), Vector3.ZERO, Vector3.ONE, 8)
					Armor.ring(r, el, ar + 0.6, ar + 0.6, arm * 0.05, m["strap"], Vector3(0, -arm * (0.215 + k * 0.14), 0), Vector3.ZERO, Vector3.ONE, 8)
				Armor.facet_ball(r, el, ar * 1.3, m["plain"], Vector3(0, 0, -ar * 0.3), Vector3(1.05, 0.9, 1.0), 6, 3)


# ---------- 자락 ----------

static func _cm(r: Node3D, m: Dictionary, key: String, pat: int, h: float, depth0: float, zs := 1.0, all := 0.0) -> Material:
	var kind: int = {"main": m["kind"], "trim": m["tk"], "c2": K.CLOTH}[key]
	return Cloth.mat(r, m[key + "_c"], pat, kind, h, depth0, zs, all)


static func _skirt(r: Node3D, dm: Dictionary, d: Dictionary, m: Dictionary, b: Dictionary, kind: String) -> void:
	var hp: Node3D = r.j["hips"]
	var wa: float = dm["waist"] + T
	var th: float = dm["thigh"]
	var zs: float = b["zw"]
	var z3 := Vector3(1, 1, zs)
	var hem := str(d.get("hem", ""))
	var deep := float(d.get("deep", 2.2))
	var fold: int = 7 if m["kind"] == K.CLOTH else int(m["pat"])
	var long: float = th + dm["shin"] * 0.62
	match kind:
		"short", "mid", "long":
			var h: float = {"short": th * 0.55, "mid": th * 0.95, "long": long}[kind]
			var fl: float = {"short": 1.8, "mid": 2.3, "long": 2.9}[kind]
			drape(r, hp, wa, wa + fl, h, -180, 180, hem, deep, _cm(r, m, "main", fold, h, (wa + fl) * zs, zs), Vector3(0, -h * 0.5, 0), z3)
			if hem == "":
				Armor.ring(r, hp, wa + fl, wa + fl + 0.2, 1.1, Cloth.mat(r, (m["trim_c"] as Color).darkened(0.16), 0, K.CLOTH, h, (wa + fl) * zs, zs, 0.0, true), Vector3(0, -h + 0.5, 0), Vector3.ZERO, z3, 20)
		"coat":  # 앞이 갈라진 긴 겉자락(걸을 때 앞이 열린다)
			drape(r, hp, wa + 0.3, wa + 3.0, long, 26, 334, hem, deep, _cm(r, m, "main", fold, long, (wa + 3.0) * zs, zs), Vector3(0, -long * 0.5, 0), z3)
			for s: float in [-1.0, 1.0]:
				drape(r, hp, wa + 0.45, wa + 3.15, long, s * 30.0 - 7.0, s * 30.0 + 7.0, "", 0, _cm(r, m, "trim", 0, long, (wa + 3.0) * zs, zs), Vector3(0, -long * 0.5, 0), z3)
		"tails":  # 뒤만 길게 늘어진 두 갈래
			var h2: float = th * 1.15
			for s: float in [-1.0, 1.0]:
				drape(r, hp, wa + 0.2, wa + 2.4, h2, 180 + s * 38 - 32, 180 + s * 38 + 32, "peak", 0, _cm(r, m, "main", fold, h2, (wa + 2.4) * zs, zs), Vector3(0, -h2 * 0.5, 0), z3)
			drape(r, hp, wa, wa + 1.2, th * 0.34, -180, 180, "", 0, _cm(r, m, "main", 0, th * 0.34, (wa + 1.2) * zs, zs), Vector3(0, -th * 0.17, 0), z3)
		"split":  # 앞뒤 두 폭 + 옆트임
			for a: float in [0.0, 180.0]:
				drape(r, hp, wa + 0.2, wa + 1.9, long * 0.92, a - 58, a + 58, hem, deep, _cm(r, m, "main", fold, long * 0.92, (wa + 1.9) * zs, zs), Vector3(0, -long * 0.46, 0), z3)
		"panel":  # 앞 한 폭(무늬 천)
			drape(r, hp, wa + 0.5, wa + 3.1, long * 0.95, -20, 20, "peak", 2.0, _cm(r, m, "c2", 0, long * 0.95, (wa + 3.1) * zs, zs), Vector3(0, -long * 0.475, 0.2), z3)
		"over":  # 겉에 짧게 한 겹 더
			drape(r, hp, wa + 0.45, wa + 2.7, th * 0.62, -180, 180, hem if hem != "" else "points", 2.6, _cm(r, m, "c2", 7, th * 0.62, (wa + 2.7) * zs, zs), Vector3(0, -th * 0.31, 0), z3)
		"tabard":  # 앞뒤 문장 천
			for a: float in [0.0, 180.0]:
				drape(r, hp, wa + 0.7, wa + 1.9, th * 1.05, a - 27, a + 27, "peak", 2.2, _cm(r, m, "c2", 0, th * 1.05, (wa + 1.9) * zs, zs), Vector3(0, -th * 0.52, 0), z3)
		"fauld":  # 겹친 쇠 띠 치마
			for i in 3:
				var a1 := wa + 0.5 + i * 0.75
				Armor.ring(r, hp, a1, a1 + 0.7, 2.3, m["plain"] if i % 2 == 0 else m["shade"], Vector3(0, -0.6 - i * 1.8, 0), Vector3.ZERO, z3, 10)
			Armor.ring(r, hp, wa + 2.75, wa + 2.75, 0.7, m["trim"], Vector3(0, -5.3, 0), Vector3.ZERO, z3, 10)
		"tassets":  # 넓적다리를 덮는 두 판(다리 관절에 붙어 같이 움직인다)
			for sd: String in ["r", "l"]:
				var s2: float = SIDES[sd]
				var n := Node3D.new()
				n.position = Vector3(s2 * 0.7, 0.2, dm["lr"] + 0.9)
				n.rotation_degrees = Vector3(-6, s2 * 16.0, 0)
				r.j["hip_" + sd].add_child(n)
				Kit.plate(r, n, Kit.pts([-2.7, 0.6, 2.7, 0.6, 3.0, -4.0, 1.6, -6.4, 0, -7.0, -1.6, -6.4, -3.0, -4.0]), m["trim"], 0.8, -0.15, 0.6)
				Kit.plate(r, n, Kit.pts([-2.2, 0.8, 2.2, 0.8, 2.4, -3.8, 1.2, -5.7, 0, -6.2, -1.2, -5.7, -2.4, -3.8]), m["plain"], 1.0, 0.2, 0.7)
			Armor.ring(r, hp, wa + 0.6, wa + 1.3, 2.4, m["shade"], Vector3(0, -0.9, 0), Vector3.ZERO, z3, 10)
		"scalehem":
			drape(r, hp, wa + 0.2, wa + 2.0, th * 0.6, -180, 180, "points", 1.8, _cm(r, m, "main", int(m["pat"]), th * 0.6, (wa + 2.0) * zs, zs), Vector3(0, -th * 0.3, 0), z3)
		"fringe":  # 가죽 술
			for i in 12:
				var a6 := TAU * i / 12.0
				r._box(hp, Vector3(1.5, 5.4 if i % 2 == 0 else 4.2, 0.6), Cloth.mat(r, (m["main_c"] as Color).darkened(0.12 if i % 2 == 0 else 0.0), 0, m["kind"], 6.0, wa * zs), Vector3(sin(a6) * (wa + 0.9), -3.0, cos(a6) * (wa + 0.9) * zs), Vector3(0, rad_to_deg(a6), 0))
		"strips":  # 병사 치마: 징 박은 띠
			for i in 10:
				var a7 := TAU * (i + 0.5) / 10.0
				var n2 := Node3D.new()
				n2.position = Vector3(sin(a7) * (wa + 0.8), -0.6, cos(a7) * (wa + 0.8) * zs)
				n2.rotation.y = a7
				hp.add_child(n2)
				Kit.plate(r, n2, Kit.pts([-1.5, 0.6, 1.5, 0.6, 1.4, -4.6, 0, -5.8, -1.4, -4.6]), Cloth.mat(r, m["main_c"], 0, m["kind"], 9.0, wa * zs), 0.7)
				r._box(n2, Vector3(2.7, 1.0, 0.5), m["soft"], Vector3(0, -3.6, 0.3))  # 끝 마감 쇠(띠마다 한 줄로 이어져 보인다)


static func _belt(r: Node3D, dm: Dictionary, d: Dictionary, m: Dictionary, b: Dictionary) -> void:
	var ch: Node3D = r.j["chest"]
	var wa: float = dm["waist"] + T + 0.6
	var z3 := Vector3(1, 1, (dm["depth"] + T + 0.75) / wa)
	var f: float = dm["depth"] + T + (2.5 if str(d.get("body", "")) == "box" else 0.8)  # 통판은 배가 더 나온다
	match str(d.get("belt", "leather")):
		"leather":
			Armor.ring(r, ch, wa, wa, 1.5, m["strap"], Vector3(0, 0.8, 0), Vector3.ZERO, z3, 14)
			_buckle(r, ch, Vector3(0, 0.8, f + 0.1), Vector2(2.6, 2.2), m)
		"wide":  # 넓은 가죽 허리 받침 + 큰 버클
			Armor.ring(r, ch, wa + 0.2, wa + 0.1, 4.0, m["strap"], Vector3(0, 1.8, 0), Vector3.ZERO, z3, 14)
			_buckle(r, ch, Vector3(0, 1.8, f + 0.4), Vector2(3.4, 3.0), m)
		"sash":  # 천 띠 + 옆 매듭
			Armor.ring(r, ch, wa + 0.1, wa, 2.4, m["c2"], Vector3(0, 1.0, 0), Vector3.ZERO, z3, 14)
			for k in 2:
				r._box(r.j["hips"], Vector3(1.4, 7.0 - k * 1.6, 0.5), Cloth.mat(r, (m["c2_c"] as Color).darkened(0.12 * k), 0, K.CLOTH, 8.0, f), Vector3(3.0 + k * 1.2, -3.2 + k * 0.6, f - 0.4), Vector3(-7, 0, 4 + k * 7))
		"rope":
			for y: float in [0.5, 1.7]:
				Armor.ring(r, ch, wa, wa, 0.8, r._mat(Color("#9a8258"), 6, K.CLOTH), Vector3(0, y, 0), Vector3(0, 0, 3.0), z3, 14)
			r._box(r.j["hips"], Vector3(0.9, 5.6, 0.6), r._mat(Color("#9a8258"), 0, K.CLOTH), Vector3(-2.4, -2.6, f - 0.2), Vector3(-7, 0, 0))
		"chain":
			for i in 14:
				var a := TAU * i / 14.0
				r._box(ch, Vector3(1.6, 1.1, 0.7), m["trim"], Vector3(sin(a) * wa, 0.9 - maxf(cos(a), 0.0) * 1.2, cos(a) * wa * z3.z), Vector3(0, rad_to_deg(a), 0))
			r._box(r.j["hips"], Vector3(1.0, 5.0, 0.7), m["trim"], Vector3(0, -3.0, f + 0.2), Vector3(-6, 0, 0))
		"plaque":  # 큰 장식 버클
			Armor.ring(r, ch, wa, wa, 2.0, m["strap"], Vector3(0, 0.9, 0), Vector3.ZERO, z3, 14)
			Kit.plate(r, ch, Kit.pts([-2.6, 0.9, 0, 3.2, 2.6, 0.9, 0, -1.6]), m["buckle"], 0.9, f + 0.3)
			if m["has_gem"]:
				r._ball(ch, 1.15, m["gem"], Vector3(0, 0.8, f + 0.9), Vector3(1, 1, 0.6))
			else:  # 돌 없는 장식판: 안쪽 새김
				Kit.plate(r, ch, Kit.pts([-1.3, 0.85, 0, 2.0, 1.3, 0.85, 0, -0.4]), m["strap"], 0.5, f + 0.75)


## 버클: 네모 테 + 속으로 보이는 가죽(점이 아니라 버클로 읽히게)
static func _buckle(r: Node3D, g: Node3D, at: Vector3, size: Vector2, m: Dictionary) -> void:
	r._box(g, Vector3(size.x, size.y, 0.6), m["buckle"], at)
	r._box(g, Vector3(size.x - 1.5, size.y - 1.4, 0.5), m["strap"], at + Vector3(0, 0, 0.2))


# ---------- 가슴 ----------

static func _chest(r: Node3D, dm: Dictionary, m: Dictionary, b: Dictionary, kind: String) -> void:
	var ch: Node3D = r.j["chest"]
	var sh: float = dm["sh"]
	var to: float = dm["torso"]
	var f: float = b["front"] + 0.75
	match kind:
		"none", "":
			pass
		"placket":  # 여밈선
			r._box(ch, Vector3(1.0, to * 0.6, 0.5), m["dark"], Vector3(0.5, to * 0.6, f))
		"laces":
			r._box(ch, Vector3(1.6, to * 0.52, 0.4), m["dark"], Vector3(0, to * 0.68, f - 0.3))
			for i in 4:
				r._box(ch, Vector3(2.6, 0.7, 0.5), m["trim"], Vector3(0, to * (0.48 + i * 0.13), f), Vector3(0, 0, 22.0 if i % 2 == 0 else -22.0))
		"buttons":
			for i in 5:
				r._box(ch, Vector3(1.25, 1.25, 0.6), m["soft"], Vector3(0, to * (0.24 + i * 0.155), f))
		"double_buttons":
			for s: float in [-1.0, 1.0]:
				for i in 3:
					r._box(ch, Vector3(1.25, 1.25, 0.6), m["soft"], Vector3(s * (1.8 + i * 0.5), to * (0.36 + i * 0.2), f))
		"buckles":
			for i in 3:
				r._box(ch, Vector3(6.0, 1.1, 0.5), m["strap"], Vector3(0, to * (0.34 + i * 0.2), f - 0.1))
				r._box(ch, Vector3(1.5, 1.5, 0.6), m["trim"], Vector3(1.4, to * (0.34 + i * 0.2), f + 0.2))
		"bandolier":  # 비낀 띠 + 작은 병·주머니
			for z: float in [1.0, -1.0]:
				r._box(ch, Vector3(1.9, to * 1.1, 0.5), m["strap"], Vector3(0, to * 0.52, z * f), Vector3(0, 0, -z * 34.0))
			for i in 3:
				r._box(ch, Vector3(1.5, 1.9, 1.0), m["c2"], Vector3(2.9 - i * 2.7, to * (0.76 - i * 0.22), f + 0.5), Vector3(0, 0, -34))
		"sashx":  # 어깨에서 허리로 비낀 넓은 천
			for z: float in [1.0, -1.0]:
				r._box(ch, Vector3(3.6, to * 1.08, 0.5), m["c2"], Vector3(0, to * 0.52, z * f), Vector3(0, 0, z * 33.0))
		"stole":  # 앞으로 늘어뜨린 두 폭
			for s: float in [-1.0, 1.0]:
				r._box(ch, Vector3(2.0, to * 0.94, 0.5), m["c2"], Vector3(s * 2.9, to * 0.5, f), Vector3(-4, 0, s * 2))
				r._box(ch, Vector3(2.1, 1.0, 0.6), m["trim"], Vector3(s * 2.7, to * 0.1, f + 0.4), Vector3(-4, 0, 0))
		"bib":  # 가슴받이 색동
			Kit.plate(r, ch, Kit.pts([-sh * 0.62, to * 0.98, sh * 0.62, to * 0.98, sh * 0.42, to * 0.6, 0, to * 0.42, -sh * 0.42, to * 0.6]), m["c2"], 0.7, f)
			Kit.plate(r, ch, Kit.pts([-sh * 0.34, to * 0.96, sh * 0.34, to * 0.96, 0, to * 0.6]), m["trim"], 0.7, f + 0.35)
		"cracks":
			for e: Array in [[-4.0, 0.9, -1.2, 0.66], [-1.2, 0.66, -2.4, 0.42], [-1.2, 0.66, 1.4, 0.56], [1.4, 0.56, 3.8, 0.74], [1.4, 0.56, 1.0, 0.3]]:
				Kit.seg(r, ch, Vector3(e[0], to * float(e[1]), f), Vector3(e[2], to * float(e[3]), f), 0.42, 0.34, m["glow"])
		"veins":  # 몸을 타고 오르는 밝은 줄 셋
			for i in 3:
				var x := (i - 1) * 3.0
				Kit.seg(r, ch, Vector3(x * 0.6, to * 0.12, f), Vector3(x, to * 0.5, f), 0.4, 0.4, m["glow"])
				Kit.seg(r, ch, Vector3(x, to * 0.5, f), Vector3(x * 1.25 + 0.6, to * 0.86, f - 0.4), 0.4, 0.25, m["glow"])
		"runes":
			for i in 4:
				r._box(ch, Vector3(1.0 if i % 2 == 0 else 2.0, 1.0, 0.5), m["glow"], Vector3(0 if i % 2 == 0 else 0.5, to * (0.26 + i * 0.17), f))
		"web":
			var o := Vector3(-3.6, to * 0.9, f)
			for i in 5:
				var a := lerpf(-1.75, 0.1, i / 4.0)
				Kit.seg(r, ch, o, o + Vector3(cos(a), sin(a), 0) * 8.6, 0.32, 0.26, m["trim"])
			for rr: float in [3.4, 6.4]:
				for i in 4:
					var a0 := lerpf(-1.75, 0.1, i / 4.0)
					var a1 := lerpf(-1.75, 0.1, (i + 1) / 4.0)
					Kit.seg(r, ch, o + Vector3(cos(a0), sin(a0), 0) * rr, o + Vector3(cos(a1), sin(a1), 0) * rr, 0.3, 0.3, m["trim"])
		"chains":
			for i in 3:
				for k in 7:
					var u := lerpf(-1.0, 1.0, k / 6.0)
					r._box(ch, Vector3(1.2, 0.9, 0.5), m["trim"], Vector3(u * sh * 0.66, to * (0.9 - i * 0.17) - (1.0 - u * u) * 2.2, f - absf(u) * 0.6))
		"feathers":  # 어깨 아래로 겹친 깃
			for i in 5:
				Kit.plate(r, ch, Kit.moved(Kit.pts([-1.3, 0, 1.3, 0, 1.0, -4.0, 0, -5.6, -1.0, -4.0]), Vector2((i - 2) * 2.3, to * 0.96 - absf(i - 2) * 0.6)), m["c2"] if i % 2 == 0 else m["trim"], 0.6, f - absf(i - 2) * 0.35)
		"leaves":
			for e: Array in [[-3.4, 0.86, -0.5], [2.6, 0.9, 0.6], [-0.6, 0.7, 0.2], [3.0, 0.56, -0.4], [-2.8, 0.5, 0.5], [0.8, 0.36, 0.1]]:
				var p := PackedVector2Array()
				for v: Vector2 in Kit.pts([0, 1.8, 1.5, 0.2, 0, -2.2, -1.5, 0.2]):
					p.append(v.rotated(e[2]))
				Kit.plate(r, ch, Kit.moved(p, Vector2(e[0], to * float(e[1]))), m["c2"], 0.6, f)
		"medal":  # 목줄에 건 큰 메달
			for s: float in [-1.0, 1.0]:
				Kit.seg(r, ch, Vector3(s * 3.4, to * 0.98, f - 0.8), Vector3(0, to * 0.66, f), 0.42, 0.42, m["trim"])
			Kit.ring(r, ch, Vector3(0, to * 0.6, f + 0.1), 1.6, 0.8, m["trim"])
			r._ball(ch, 1.2, m["gem"], Vector3(0, to * 0.6, f + 0.1), Vector3(1, 1, 0.6))
		"lining":  # 트인 앞섶 안감
			Kit.plate(r, ch, Kit.pts([-2.6, to * 1.0, 2.6, to * 1.0, 0, to * 0.34]), m["c2"], 0.6, f - 0.1)
		_:  # 문장: 방패 문장 그림을 작게(sun은 해살)
			var n := Node3D.new()
			n.position = Vector3(0, to * 0.64, f - (0.5 if kind != "moon" else -0.4))
			n.scale = Vector3.ONE * (1.4 if kind in ["anvil", "hand", "moon"] else 0.95)  # 잔 모양은 크게
			ch.add_child(n)
			if kind == "sun":
				for i in 8:
					var a2 := TAU * i / 8.0
					Kit.spike(r, n, Vector3(sin(a2) * 1.6, cos(a2) * 1.6, 0.6), Vector3(sin(a2), cos(a2), 0), 0.75, 2.8 if i % 2 == 0 else 1.7, m["trim2"])
				r._ball(n, 1.9, m["gem"], Vector3(0, 0, 0.6), Vector3(1, 1, 0.5))
			elif kind == "flame":
				Kit.plate(r, n, Kit.pts([0, -3.8, 2.6, -1.8, 2.6, 0.6, 1.4, 1.6, 1.8, 3.4, 0.4, 2.4, -0.4, 5.0, -1.4, 2.4, -2.8, 0.8, -2.4, -1.8]), m["glow"], 0.7, 0.6)
				Kit.plate(r, n, Kit.pts([0, -3.0, 1.2, -1.4, 0.6, 0.6, -0.4, 1.4, -1.2, -1.2]), m["trim2"], 0.7, 0.9)
			elif kind == "skull":
				Kit.skull(r, n, Vector3(0, 0.4, 0.2), 2.4, m["bone"], m["hole"])
			else:
				Shields._emblem(r, n, kind, 0.6, m)


# ---------- 어깨 ----------

static func _shoulder(r: Node3D, dm: Dictionary, d: Dictionary, m: Dictionary, b: Dictionary) -> void:
	var ch: Node3D = r.j["chest"]
	var sh: float = dm["sh"]
	var to: float = dm["torso"]
	var ar: float = dm["ar"]
	var z3 := Vector3(1, 1, (dm["depth"] + 1.6) / sh)
	var kind := str(d.get("shoulder", "none"))
	var hem := str(d.get("shem", ""))
	match kind:
		"mantle":  # 두 어깨를 덮는 어깨 망토
			drape(r, ch, sh * 0.6, sh * 1.3, 5.4, -180, 180, hem, 1.8, m["c2"], Vector3(0, to - 1.4, 0), z3)
			if hem == "":
				Armor.ring(r, ch, sh * 1.3, sh * 1.32, 0.9, m["trim"], Vector3(0, to - 4.0, 0), Vector3.ZERO, z3, 16)
			return
		"capelet":  # 왼 어깨만 덮는 반 망토
			drape(r, ch, sh * 0.5, sh * 1.05, to * 0.95, 20, 200, hem if hem != "" else "tail", 3.0, r._mat(m["c2_c"], 7, K.CLOTH), Vector3(sh * 0.42, to * 0.56, -0.4), Vector3(1, 1, 0.95), Vector3(0, 0, 6))
			r._ball(ch, 1.4, m["trim"], Vector3(sh * 0.1, to - 0.8, b["front"] + 0.6))
			Armor.pauldron(r, r.j["shoulder_r"], -1.0, ar, 0.9, 1, m["plain"], m["shade"], null)
			return
		"fur":
			for k in 9:
				var a := TAU * k / 9.0
				r._ball(ch, 2.7, m["fur"], Vector3(sin(a) * sh * 0.86, to - 0.6 + 0.3 * sin(k * 2.0), cos(a) * (dm["depth"] + 0.2)), Vector3(1.05, 0.9, 1))
			return
	for sd: String in ["r", "l"]:
		var s: float = SIDES[sd]
		var sj: Node3D = r.j["shoulder_" + sd]
		var g := Node3D.new()
		g.position = Vector3(s * 0.5, 0.6, 0)
		g.rotation_degrees = Vector3(0, 0, -s * 20.0)
		sj.add_child(g)
		match kind:
			"roll":  # 천 어깨 말이
				Armor.ring(r, g, ar + 1.5, ar + 1.3, 2.0, m["c2"], Vector3(0, -0.4, 0), Vector3.ZERO, Vector3.ONE, 12)
			"cap":  # 한 장 어깨 덮개
				Armor.facet_ball(r, g, ar * 1.75, m["plain"], Vector3(0, -0.6, 0), Vector3(1, 0.95, 1.05), 8, 3, true)
				Armor.ring(r, g, ar * 1.75, ar * 1.85, 0.9, m["trim"], Vector3(0, -0.9, 0))
			"lames":  # 겹 띠 어깨
				Armor.pauldron(r, sj, s, ar, 1.0, 3, m["lite"], m["shade"], m["trim"])
			"dome":  # 큰 둥근 어깨 + 넓은 테
				Armor.facet_ball(r, g, ar * 2.15, m["plain"], Vector3(s * 0.3, -1.2, 0), Vector3(1, 1.0, 1.0), 10, 4, true)
				Armor.ring(r, g, ar * 2.2, ar * 2.3, 1.2, m["trim"], Vector3(s * 0.3, -1.4, 0), Vector3.ZERO, Vector3.ONE, 10)
			"asym":  # 왼쪽만 큰 방패 어깨, 오른쪽은 작은 덮개
				if sd == "l":
					Armor.pauldron(r, sj, s, ar, 1.32, 3, m["lite"], m["shade"], m["trim"])
				else:
					Armor.facet_ball(r, g, ar * 1.55, m["shade"], Vector3(0, -0.6, 0), Vector3(1, 0.9, 1.05), 8, 3, true)
			"square":  # 성가퀴 네모 어깨
				r._box(g, Vector3(ar * 2.9, 3.4, ar * 3.2), m["plain"], Vector3(s * 0.8, -0.2, 0))
				r._box(g, Vector3(ar * 3.2, 0.9, ar * 3.5), m["trim"], Vector3(s * 0.8, -1.8, 0))
				r._box(g, Vector3(ar * 2.6, 2.4, ar * 2.8), m["shade"], Vector3(s * 0.8, -3.2, 0))
			"leaf":  # 겹친 잎 셋
				for k in 3:
					var n := Node3D.new()
					n.position = Vector3(s * 0.6, 1.0, 0)
					n.rotation_degrees = Vector3(0, 90 + (k - 1) * 40.0 * s, 0)
					g.add_child(n)
					Kit.plate(r, n, Kit.pts([0, 1.0, 2.2, -1.2, 1.6, -4.0, 0, -6.2, -1.6, -4.0, -2.2, -1.2]), m["c2"] if k != 1 else m["trim"], 0.7, s * (ar * 1.4 - absf(k - 1.0) * 0.3))
			"bark":
				for k in 2:
					Kit.plate(r, g, Kit.moved(Kit.pts([-0.6, 1.6, 2.4, 1.0, 3.8, -1.4, 3.0, -4.0, 1.8, -2.8, -0.2, -2.4]), Vector2(0, -k * 1.4), 1.0, s < 0), m["main"] if k == 0 else m["shade"], ar * 3.0 - k * 0.8)
			"scale":  # 비늘 어깨
				for k in 3:
					Armor.ring(r, g, ar * (1.0 + k * 0.32), ar * (1.35 + k * 0.32), 2.0, r._mat(m["main_c"], 2, m["kind"]) if k % 2 == 0 else m["shade"], Vector3(0, 1.0 - k * 1.5, 0), Vector3.ZERO, Vector3.ONE, 10)
			"fold":  # 접힌 날개 꼴 판(몸에 붙어 뒤로 눕는다)
				for k in 3:
					var n2 := Node3D.new()
					n2.rotation_degrees = Vector3(0, 90, 0)
					g.add_child(n2)
					Kit.plate(r, n2, Kit.pts([-2.6, 1.6, 2.6, 1.2, 4.6 + k * 0.6, -1.6 - k * 1.6, 1.4, -1.2 - k * 1.3, -2.6, -1.0 - k * 1.2]), m["trim"] if k == 1 else m["plain"], 0.8, s * (ar * 1.75 - k * 0.7))
				Armor.facet_ball(r, g, ar * 1.6, m["plain"], Vector3(0, -0.8, 0), Vector3(1, 0.9, 1.05), 8, 3, true)
			"skull":  # 짐승 해골을 엎은 어깨
				Kit.skull(r, g, Vector3(s * 0.5, 0.2, 0.2), ar * 1.35, m["bone"], m["hole"])
				Armor.ring(r, g, ar * 1.35, ar * 1.7, 2.4, m["shade"], Vector3(0, -1.6, 0))
			"shell":  # 조가비
				Armor.facet_ball(r, g, ar * 1.95, m["c2"], Vector3(s * 0.2, -0.9, 0), Vector3(1, 0.9, 1.1), 7, 3, true)
				for k in 5:
					r._box(g, Vector3(0.6, 0.6, ar * 3.6), m["trim"], Vector3(s * 0.2 + (k - 2) * 1.3, ar * 0.8 - absf(k - 2) * 0.55, 0))
			"spur":  # 앞으로 굽은 뿔 하나를 낸 판
				Armor.pauldron(r, sj, s, ar, 1.02, 2, m["lite"], m["shade"], m["trim"])
				Kit.bend(r, g, [[s * 1.6, 1.0, 1.1], [s * 3.8, 1.8, 0.85], [s * 4.6, 3.6, 0.25]], m["bone"])
			"flap":  # 겹친 가죽 두 장
				for k in 2:
					r._box(sj, Vector3(ar * 2.5 - k * 0.5, 0.8, ar * 2.7), m["plain"] if k == 0 else m["shade"], Vector3(s * (0.7 + k * 0.6), 1.0 - k * 1.7, 0), Vector3(0, 0, -s * (20.0 + k * 14.0)))


# ---------- 깃·등 ----------

static func _collar(r: Node3D, dm: Dictionary, d: Dictionary, m: Dictionary, b: Dictionary) -> void:
	var ch: Node3D = r.j["chest"]
	var sh: float = dm["sh"]
	var to: float = dm["torso"]
	var z3 := Vector3(1, 1, 0.95)
	match str(d.get("collar", "none")):
		"stand":
			Armor.ring(r, ch, sh * 0.54, sh * 0.66, 2.2, m["c2"], Vector3(0, to + 0.6, -0.1), Vector3.ZERO, z3, 12)
		"quilt":
			Armor.ring(r, ch, sh * 0.52, sh * 0.72, 2.2, r._mat((m["main_c"] as Color).darkened(0.18), 5, m["kind"]), Vector3(0, to + 0.3, -0.2), Vector3.ZERO, z3, 12)
		"high":  # 앞이 트이고 뒤가 선 깃
			drape(r, ch, sh * 0.86, sh * 0.62, 4.6, 48, 312, "", 0, m["c2"], Vector3(0, to + 2.0, -0.4), z3)
			drape(r, ch, sh * 0.9, sh * 0.84, 0.9, 48, 312, "", 0, m["trim"], Vector3(0, to + 4.2, -0.4), z3)
		"gorget":
			Armor.ring(r, ch, sh * 0.52, sh * 0.72, 2.2, m["plain"], Vector3(0, to + 0.4, -0.2), Vector3.ZERO, z3, 8)
			Armor.rim(r, ch, sh * 0.52, m["trim"], Vector3(0, to + 1.45, -0.2), Vector3.ZERO, z3, 0.4)
		"bevor":  # 턱까지 올라온 목 판
			Armor.ring(r, ch, sh * 0.6, sh * 0.8, 3.4, m["plain"], Vector3(0, to + 0.9, 0.2), Vector3(-8, 0, 0), z3, 8)
			Armor.rim(r, ch, sh * 0.6, m["trim"], Vector3(0, to + 2.6, 0.4), Vector3(-8, 0, 0), z3, 0.4)
		"cowl":  # 목 뒤로 젖힌 두건
			drape(r, ch, sh * 0.5, sh * 0.98, 3.2, -180, 180, "", 0, m["c2"], Vector3(0, to + 0.1, 0), Vector3(1, 1, 0.92))
			r._ball(ch, sh * 0.5, m["c2"], Vector3(0, to - 0.6, -dm["depth"] - 0.8), Vector3(1.25, 0.9, 0.7))
		"fur":
			for k in 8:
				var a := TAU * k / 8.0
				r._ball(ch, 2.0, m["fur"], Vector3(sin(a) * sh * 0.56, to + 0.5, cos(a) * sh * 0.52), Vector3(1.1, 0.9, 1))
		"ruff":  # 주름 깃
			for k in 12:
				var a2 := TAU * k / 12.0
				r._ball(ch, 1.25, m["trim"], Vector3(sin(a2) * sh * 0.62, to + 1.0, cos(a2) * sh * 0.6), Vector3(1, 0.8, 1))
		"scarf":
			Armor.ring(r, ch, sh * 0.6, sh * 0.76, 2.8, m["c2"], Vector3(0, to + 0.5, 0.2), Vector3(6, 0, 0), z3, 14)
			r._box(ch, Vector3(2.4, to * 0.42, 0.8), m["c2"], Vector3(2.2, to * 0.78, b["front"] + 0.9), Vector3(-5, 0, 6))
		"lapel":  # 접은 깃
			for s: float in [-1.0, 1.0]:
				Kit.plate(r, ch, Kit.moved(Kit.pts([0.4, to * 0.52, 3.8, to * 0.82, 3.0, to * 1.02, 1.4, to * 1.06]), Vector2.ZERO, 1.0, s < 0), m["c2"], 0.7, b["front"] + 0.7)
			Armor.ring(r, ch, sh * 0.58, sh * 0.7, 2.0, m["c2"], Vector3(0, to + 0.6, -0.4), Vector3(-6, 0, 0), z3, 12)
		"leafy":
			drape(r, ch, sh * 0.92, sh * 0.5, 3.0, -180, 180, "", 0, m["c2"], Vector3(0, to + 1.2, -0.2), z3)
			for k in 6:
				var a3 := TAU * k / 6.0 + 0.5
				var n := Node3D.new()
				n.position = Vector3(sin(a3) * sh * 0.8, to + 2.0, cos(a3) * sh * 0.76)
				n.rotation.y = a3
				ch.add_child(n)
				Kit.plate(r, n, Kit.pts([-1.4, -1.0, 1.4, -1.0, 0, 2.4]), m["c2"], 0.6)


static func _back(r: Node3D, dm: Dictionary, d: Dictionary, m: Dictionary, _b: Dictionary) -> void:
	var kind := str(d.get("back", "none"))
	if kind == "cape" and (r.look.get("cloak_look", {}) as Dictionary).is_empty() and not r.j.has("cloak"):  # 갑옷에 달린 짧은 망토(망토를 두르면 그쪽)
		Cloth.cloak(r, r.j["chest"], Vector3(0, dm["torso"], -dm["depth"] + 0.2), dm["sh"] * 0.95, dm["sh"] * 1.35, dm["torso"] + dm["leg"] * 0.5, r._mat(m["c2_c"], 7, K.CLOTH))
	elif kind == "quiver_straps":
		for s: float in [-1.0, 1.0]:
			r._box(r.j["chest"], Vector3(1.4, dm["torso"], 0.5), m["strap"], Vector3(s * 3.0, dm["torso"] * 0.5, -dm["depth"] - T - 0.3))

extends RefCounted
## 갑옷 계열 몸통(2026-12-12 — "깡통·흰 가죽옷" 고침): 한 통 원통 대신 계열마다 부위를 나눠 짓는다.
## 계열(form.family — scripts/rules/gear_form.gd ARMOR_FAMILY, 바탕 갑옷 id로 정함):
##   robe 천(누빔 갑옷 — 등급이 있으면 긴 로브·넓은 소매·허리 천·앞 자락) · leather 가죽(가죽·징 박은 — 접은 깃·앞 끈·멜빵)
##   hide 생가죽(털 어깨·끈) · medium 중갑(사슬 셔츠·비늘·흉갑·반판금 — 속옷 위 흉갑·배 판·작은 어깨)
##   heavy 중갑옷(고리·사슬·띠·판금 — 깎은 흉갑·배 판 2~3겹·목 가리개·겹 어깨·팔꿈치·무릎 판·허리 판)
## 판은 면 수를 줄여(8각) 깎은 면이 쇠 음영 띠로 또렷하게 갈리고, 판 사이 짙은 속(사슬·누빔)이 틈으로 보여 경계가 선다.
## 등급 장식(form.trim): 희귀↑ 청동 테, 매우 희귀↑ 금 테, 전설은 가슴 가운데 은은한 빛줄(form.accent).
## 좌표: 오른쪽 = -x, 앞 = +z. chest 관절 = 허리 높이(위로 torso), 어깨 관절 = 팔 시작.

enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }  # doll_rig.K와 같은 순서
const Cloth := preload("res://scenes/battle/doll_cloth.gd")
const SIDES := {"r": -1.0, "l": 1.0}
const GAMBESON := Color("#4e4034")  # 판 밑 누빔 옷
const LEATHER := Color("#4a3222")
const FUR := Color("#9a8a70")
## 바탕 갑옷마다 짜임: cuirass 흉갑 · lames 배 판 수 · gorget 목 가리개 · pauld 어깨 판 수(0 = 없음) · couter 팔꿈치 · poleyn 무릎 · tasset 허리 판
## under = 흉갑 밑(누빔 gambeson / 사슬 mail / 몸 그대로 self)
const STYLE := {
	"plate_armor": {"cuirass": true, "lames": 3, "gorget": true, "pauld": 3, "couter": true, "poleyn": true, "tasset": 2, "under": "mail"},
	"splint_armor": {"cuirass": true, "lames": 2, "gorget": true, "pauld": 2, "poleyn": true, "tasset": 2, "under": "mail", "bands": true},
	"half_plate_armor": {"cuirass": true, "lames": 1, "gorget": true, "pauld": 2, "tasset": 2, "under": "gambeson"},
	"breastplate": {"cuirass": true, "lames": 1, "under": "gambeson"},
	"chain_mail": {"coif": true, "flap": true, "strap": true},
	"ring_mail": {"flap": true, "strap": true, "jerkin": true},
	"scale_mail": {"pauld": 1, "strap": true},
	"chain_shirt": {"coif": true},
	"hide_armor": {"fur": true, "laces": true},
	"leather_armor": {"fold": true, "laces": true},
	"studded_leather_armor": {"fold": true, "bandolier": true},
	"padded_armor": {"quilt_collar": true},
}


static func _style(armor: Dictionary) -> Dictionary:
	var f: Dictionary = armor.get("form", {})
	return STYLE.get(str(f.get("base", "")), {})


## 깎은 공(면 수 적게 — 쇠 띠가 면마다 또렷하게)
static func facet_ball(r: Node3D, parent: Node3D, rad: float, m: Material, pos: Vector3, scl := Vector3.ONE, radial := 8, rings := 4, half := false) -> MeshInstance3D:
	var sm := SphereMesh.new()
	sm.radius = rad
	sm.height = rad if half else rad * 2.0
	sm.is_hemisphere = half
	sm.radial_segments = radial
	sm.rings = rings
	return r._mesh(parent, sm, m, pos, Vector3.ZERO, scl)


## 깎은 통(위 반지름 a, 아래 b)
static func ring(r: Node3D, parent: Node3D, a: float, b: float, h: float, m: Material, pos: Vector3, rot := Vector3.ZERO, scl := Vector3.ONE, radial := 8) -> MeshInstance3D:
	var cm := CylinderMesh.new()
	cm.top_radius = a
	cm.bottom_radius = b
	cm.height = h
	cm.radial_segments = radial
	cm.rings = 1
	return r._mesh(parent, cm, m, pos, rot, scl)


## 테(얇은 고리) — 판 가장자리 청동·금
static func rim(r: Node3D, parent: Node3D, rad: float, m: Material, pos: Vector3, rot := Vector3.ZERO, scl := Vector3.ONE, th := 0.45) -> void:
	var tm := TorusMesh.new()
	tm.inner_radius = rad
	tm.outer_radius = rad + th
	tm.rings = 16
	tm.ring_segments = 4
	r._mesh(parent, tm, m, pos, rot, scl)


## 겹 어깨(돔 + 아래로 벌어지는 띠 lames장): 바깥으로 기울어 팔을 덮는다. s = 옆(-1 오른쪽), k = 크기
static func pauldron(r: Node3D, sj: Node3D, s: float, ar: float, k: float, lames: int, m: Material, m2: Material, trim: Material) -> void:
	var rad := ar * 1.7 * k
	var tilt := Vector3(0, 0, -s * 24.0)
	var g := Node3D.new()
	g.position = Vector3(s * 0.5 * k, 0.5, 0)
	g.rotation_degrees = tilt
	sj.add_child(g)
	facet_ball(r, g, rad, m, Vector3.ZERO, Vector3(1.0, 0.85, 1.05), 8, 3, true)
	for i in lames:
		var a := rad * (1.0 + i * 0.07)
		ring(r, g, a, a + 0.35, 1.3, m2 if i % 2 == 0 else m, Vector3(0, -0.75 - i * 1.15, 0), Vector3.ZERO, Vector3(1, 1, 1.05))
	if trim != null:
		var last := rad * (1.0 + maxi(lames - 1, 0) * 0.07) + 0.35
		rim(r, g, last - 0.1, trim, Vector3(0, -1.4 - maxi(lames - 1, 0) * 1.15, 0), Vector3.ZERO, Vector3(1, 1, 1.05))


## 몸통을 계열대로 짓는다. 지었으면 true(옛 한 통 몸통은 건너뜀)
static func torso(r: Node3D, armor: Dictionary, dm: Dictionary, m: Material, col: Color, ak: int) -> bool:
	var st := _style(armor)
	if st.is_empty():
		return false
	var j: Dictionary = r.j
	var chest: Node3D = j["chest"]
	var sh: float = dm["sh"]
	var waist: float = dm["waist"]
	var depth: float = dm["depth"]
	var torso_h: float = dm["torso"]
	var t := 0.7
	var zs := (depth + t) / (sh + t)
	var form: Dictionary = armor.get("form", {})
	var rk := int(form.get("rank", 0))
	var trim: Material = _trim(r, form)
	# 속: 흉갑 밑이 누빔이면 누빔 천, 사슬이면 짙은 사슬, 아니면 갑옷 그대로
	var under: Material = m
	match str(st.get("under", "")):
		"gambeson":
			under = r._mat(GAMBESON, 5, K.CLOTH)
		"mail":
			under = r._mat(col.darkened(0.42), 1, K.METAL)
	ring(r, chest, sh + t, waist + t, torso_h + 0.6, under, Vector3(0, torso_h * 0.5 - 0.2, 0), Vector3.ZERO, Vector3(1, 1, zs), 12)
	facet_ball(r, chest, sh + t, under, Vector3(0, torso_h - 0.6, 0), Vector3(1, 0.42, zs), 12, 4)
	if st.get("cuirass", false):
		var pm: Material = r._mat(col, 6 if st.get("bands", false) else 0, ak)
		var pd: Material = r._mat(col.darkened(0.16), 0, ak)
		var ct := sh + t + 0.45
		var cb := lerpf(waist, sh, 0.6) + t + 0.4
		var czs := (depth + t + 0.7) / ct
		# 흉갑: 8각(앞 모서리 = 가운데 등줄), 위쪽은 깎은 어깨 판
		ring(r, chest, ct, cb, torso_h * 0.5, pm, Vector3(0, torso_h * 0.7, 0.15), Vector3.ZERO, Vector3(1, 1, czs))
		facet_ball(r, chest, ct, pm, Vector3(0, torso_h * 0.95 - 0.4, 0.1), Vector3(1, 0.36, czs), 8, 3)
		# 흉갑 아래 테: 등급 테(청동·금) 또는 짙은 쇠 — 흉갑과 배 판이 한 덩어리로 뭉치지 않게
		rim(r, chest, cb - 0.05, trim if trim != null else r._mat(col.darkened(0.55), 0, ak), Vector3(0, torso_h * 0.45, 0.15), Vector3.ZERO, Vector3(1, 1, czs))
		# 배 판: 아래로 갈수록 좁게, 사이 틈으로 속이 보이게
		for i in int(st.get("lames", 0)):
			var a := lerpf(waist, sh, 0.5 - i * 0.16) + t + 0.35
			ring(r, chest, a, a - 0.35, torso_h * 0.085, pd if i % 2 == 0 else pm, Vector3(0, torso_h * (0.38 - i * 0.125), 0.12), Vector3.ZERO, Vector3(1, 1, (depth + t + 0.55) / a))
		# 전설: 가슴 가운데 은은한 빛줄(등줄 따라)
		if rk >= 4:
			r._box(chest, Vector3(0.5, torso_h * 0.36, 0.4), r._mat(Color(str(form.get("accent", "#d8e0ea"))).darkened(0.15), 4), Vector3(0, torso_h * 0.72, (depth + t + 0.7) * 1.0 + 0.35))
	if st.get("gorget", false):
		var gm: Material = r._mat(col.lightened(0.04), 0, ak)
		ring(r, chest, sh * 0.5, sh * 0.66, 2.0, gm, Vector3(0, torso_h + 0.3, -0.2), Vector3.ZERO, Vector3(1, 1, 0.95))
		if trim != null:
			rim(r, chest, sh * 0.5, trim, Vector3(0, torso_h + 1.25, -0.2), Vector3.ZERO, Vector3(1, 1, 0.95), 0.35)
	if st.get("coif", false):  # 사슬 두건 깃(목 둘레)
		ring(r, chest, sh * 0.55, sh * 0.82, 2.6, r._mat(col.darkened(0.1), 1, K.METAL), Vector3(0, torso_h + 0.2, -0.3), Vector3.ZERO, Vector3(1, 1, 0.95), 10)
	if st.get("quilt_collar", false):  # 누빔 깃
		ring(r, chest, sh * 0.52, sh * 0.7, 2.2, r._mat(col.darkened(0.15), 5, K.CLOTH), Vector3(0, torso_h + 0.2, -0.2), Vector3.ZERO, Vector3(1, 1, 0.95), 10)
	if st.get("fold", false):  # 가죽 접은 깃 + 앞 여밈선
		var lm: Material = r._mat(col.darkened(0.25), 0, K.LEATHER)
		ring(r, chest, sh * 0.62, sh * 0.95, 1.8, lm, Vector3(0, torso_h - 0.2, 0), Vector3.ZERO, Vector3(1, 1, zs * 1.05), 10)
		r._box(chest, Vector3(0.6, torso_h * 0.8, 0.5), r._mat(col.darkened(0.45), 0, K.LEATHER), Vector3(0, torso_h * 0.48, depth + t + 0.2))
	if st.get("laces", false):  # 앞 끈(엇갈린 가로 줄)
		var cm: Material = r._mat(Color("#2e2018"), 0, K.LEATHER)
		for i in 4:
			r._box(chest, Vector3(2.2, 0.5, 0.5), cm, Vector3(0, torso_h * (0.3 + i * 0.13), depth + t + 0.25), Vector3(0, 0, 18.0 if i % 2 == 0 else -18.0))
	if st.get("fur", false):  # 털 어깨(두 어깨를 덮는 두툼한 털)
		var fm := TorusMesh.new()
		fm.inner_radius = sh * 0.42
		fm.outer_radius = sh * 1.05
		fm.rings = 12
		fm.ring_segments = 6
		r._mesh(chest, fm, r._mat(FUR, 0, K.HAIR), Vector3(0, torso_h - 0.4, 0), Vector3.ZERO, Vector3(1, 1.9, zs * 1.15))
	if st.get("strap", false) or st.get("bandolier", false):  # 어깨에서 허리로 비낀 멜빵(+ 징·버클)
		var sm: Material = r._mat(LEATHER, 0, K.LEATHER)
		var front := depth + t + 0.25
		r._box(chest, Vector3(1.4, torso_h * 1.05, 0.5), sm, Vector3(-sh * 0.1, torso_h * 0.52, front), Vector3(0, 0, -32.0))
		r._box(chest, Vector3(1.4, torso_h * 1.05, 0.5), sm, Vector3(sh * 0.1, torso_h * 0.52, -front), Vector3(0, 0, 32.0))
		var bm: Material = trim if trim != null else r._mat(Color("#8a8478"), 0, K.METAL)
		r._box(chest, Vector3(1.6, 1.4, 0.6), bm, Vector3(-sh * 0.15, torso_h * 0.55, front + 0.2), Vector3(0, 0, -32.0))
	if st.get("jerkin", false):  # 사슬 위 가죽 조끼(앞이 열린 두 판)
		var jm: Material = r._mat(LEATHER.lightened(0.08), 0, K.LEATHER)
		for s: float in [-1.0, 1.0]:
			r._box(chest, Vector3(sh * 0.62, torso_h * 0.8, 0.6), jm, Vector3(s * sh * 0.45, torso_h * 0.5, depth + t), Vector3(0, s * 18.0, 0))
	return true


## 팔·다리 판(어깨·팔꿈치·무릎·허리 판·소매·로브 자락) — 팔다리 껍데기를 그린 뒤. form에 어깨 부품이 있으면 어깨는 그쪽이 그린다
static func limbs(r: Node3D, armor: Dictionary, dm: Dictionary, col: Color, ak: int, look: Dictionary) -> void:
	var st := _style(armor)
	var form: Dictionary = armor.get("form", {})
	var j: Dictionary = r.j
	var ar: float = dm["ar"]
	var lr: float = dm["lr"]
	var waist: float = dm["waist"]
	var depth: float = dm["depth"]
	var thigh: float = dm["thigh"]
	var trim: Material = _trim(r, form)
	var pm: Material = r._mat(col, 0, ak)
	var pd: Material = r._mat(col.darkened(0.18), 0, ak)
	for sd: String in ["r", "l"]:
		var s: float = SIDES[sd]
		var np := int(st.get("pauld", 0))
		if np > 0 and not form.has("pauldron"):
			var k := 1.0 if np >= 3 else 0.85
			var sm: Material = pm if not st.get("bands", false) else r._mat(col, 6, ak)
			if str(form.get("base", "")) == "scale_mail":
				sm = r._mat(col, 2, ak)
			pauldron(r, j["shoulder_" + sd], s, ar, k, np - 1, sm, pd, trim)
		if st.get("flap", false) and not form.has("pauldron"):  # 가죽 어깨 덮개(겹친 두 장)
			var fm: Material = r._mat(LEATHER.lightened(0.05), 0, K.LEATHER)
			for i in 2:
				r._box(j["shoulder_" + sd], Vector3(ar * 2.4 - i * 0.6, 0.7, ar * 2.4), fm, Vector3(s * (0.6 + i * 0.5), 0.9 - i * 1.5, 0), Vector3(0, 0, -s * (20.0 + i * 12.0)))
		if st.get("couter", false):  # 팔꿈치 판(뒤로 둥근 덮개 + 옆 날개)
			facet_ball(r, j["elbow_" + sd], ar * 1.25, pd, Vector3(0, 0, -ar * 0.35), Vector3(1.05, 0.9, 1.0), 6, 3)
			r._box(j["elbow_" + sd], Vector3(0.5, ar * 2.0, ar * 1.8), pm, Vector3(s * ar * 1.1, 0, -0.2))
		if st.get("poleyn", false):  # 무릎 판(앞 돔 + 위아래 띠)
			facet_ball(r, j["knee_" + sd], lr * 1.25, pm, Vector3(0, 0.2, lr * 0.45), Vector3(1.0, 1.0, 0.85), 6, 3)
			ring(r, j["knee_" + sd], lr * 1.15, lr * 1.25, 0.9, pd, Vector3(0, 1.4, 0.1))
		var nt := int(st.get("tasset", 0))
		if nt > 0 and not form.has("tasset"):  # 허리 판: 앞 양옆에 두 장씩 겹쳐 내려온다
			for i in nt:
				var w := waist * (0.95 - i * 0.12)
				r._box(j["hips"], Vector3(w, thigh * 0.24, 0.7), pd if i % 2 == 0 else pm, Vector3(s * waist * 0.5, -thigh * (0.08 + i * 0.2), depth * 0.85 + 0.6 - i * 0.15), Vector3(-10, -s * 14.0, s * 6.0))
			if trim != null:
				r._box(j["hips"], Vector3(waist * 0.75, 0.4, 0.75), trim, Vector3(s * waist * 0.5, -thigh * (0.08 + nt * 0.2) + thigh * 0.08, depth * 0.85 + 0.45 - nt * 0.15), Vector3(-10, -s * 14.0, s * 6.0))
	# 로브(천 계열 + 등급 있음): 긴 자락·넓은 소매·허리 천·앞 자락·단 테
	if str(form.get("family", "")) == "robe" and int(form.get("rank", 0)) >= 1:
		robe(r, dm, col, form, look)


static func robe(r: Node3D, dm: Dictionary, col: Color, form: Dictionary, look: Dictionary) -> void:
	var j: Dictionary = r.j
	var waist: float = dm["waist"]
	var depth: float = dm["depth"]
	var thigh: float = dm["thigh"]
	var shin: float = dm["shin"]
	var ar: float = dm["ar"]
	var arm: float = dm["arm"]
	var t := 0.7
	var rk := int(form.get("rank", 1))
	var cm: Material = r._mat(col, 0, K.CLOTH)
	var trim: Material = _trim(r, form)
	var hem: Material = trim if trim != null else r._mat(col.darkened(0.5), 0, K.CLOTH)
	var h := thigh + shin * (0.45 + rk * 0.08)
	var top := waist + t
	var bot := waist + t + 2.6 + rk * 0.5
	var zs := (depth + t) / (waist + t)
	ring(r, j["hips"], top, bot, h, Cloth.mat(r, col, 7, K.CLOTH, h, bot * zs, zs), Vector3(0, -h * 0.5, 0), Vector3.ZERO, Vector3(1, 1, zs), 18)
	var hem_c := Color(str(form.get("trim", ""))) if str(form.get("trim", "")) != "" else col.darkened(0.5)
	ring(r, j["hips"], bot + 0.05, bot + 0.2, 1.1, Cloth.mat(r, hem_c, 0, K.METAL if trim != null else K.CLOTH, h, bot * zs, zs, 0.0, true), Vector3(0, -h + 0.5, 0), Vector3.ZERO, Vector3(1, 1, zs), 18)
	# 앞 자락(짙은 천, 아래로 넓어짐) — 자락 면 기울기만큼 눕힌다
	var slope := rad_to_deg(atan((bot - top) * zs / h))
	r._box(j["hips"], Vector3(waist * 0.75, h * 0.98, 0.5), Cloth.mat(r, col.darkened(0.35), 0, K.CLOTH, h, bot * zs, 1.0, 1.0), Vector3(0, -h * 0.5, (top + bot) * 0.5 * zs + 0.25), Vector3(-slope, 0, 0))
	# 허리 천: 매듭에서 늘어진 두 끈
	var sash: Material = r._mat(Color(str(look.get("tunic", "#6a3a3a"))).darkened(0.1), 0, K.CLOTH)
	for s: float in [-1.0, 1.0]:
		r._box(j["hips"], Vector3(1.0, thigh * 0.7, 0.45), sash, Vector3(s * 0.5 + waist * 0.35, -thigh * 0.33, (top + 0.6) * zs + 0.4), Vector3(-6, 0, s * 6.0))
	# 넓은 소매: 팔꿈치에서 아래로 벌어진다
	for sd: String in ["r", "l"]:
		ring(r, j["elbow_" + sd], ar * 0.95 + t, ar * (1.9 + rk * 0.15), arm * 0.38, cm, Vector3(0, -arm * 0.2, 0), Vector3.ZERO, Vector3.ONE, 8)
		ring(r, j["elbow_" + sd], ar * (1.9 + rk * 0.15) + 0.05, ar * (1.9 + rk * 0.15) + 0.2, 0.9, hem, Vector3(0, -arm * 0.39, 0), Vector3.ZERO, Vector3.ONE, 8)


## 등급 테 재질: 희귀 청동 · 매우 희귀↑ 금(없으면 null)
static func _trim(r: Node3D, form: Dictionary) -> Material:
	var tc := str(form.get("trim", ""))
	return null if tc == "" else r._mat(Color(tc), 0, K.METAL)

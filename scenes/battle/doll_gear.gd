extends RefCounted
## 인형 착용 장비(doll_rig._build_gear에서 떼어 냄 2026-12-12): 갑옷 cover 부위 껍데기·무늬, 투구·두건·모자·관·가면,
## 망토, 장갑·건틀릿·팔찌·감싼 천, 장화·신·각반, 무기(doll_weapon.gd)를 관절에 붙인다. 안 입은 곳은 맨몸.
## 형태 부품 form(scripts/rules/gear_form.gd — 등급·주제): 갑옷 어깨(겹·가시·날개·큰 원·망토 어깨)·등(망토·가시·날개·깃발)·
## 목깃·가슴(등줄·문장·갈비)·허리 자락, 투구 장식(뿔·날개·깃털·지느러미·왕관·사슴뿔·가시)·얼굴 가리개, 손목 깃·주먹 가시·발톱,
## 무릎 덮개·발꿈치 날개·박차, 망토 자락(긴·해진)·어깨 망토·털 깃·보석 걸쇠. 좌표: 오른쪽 = -x, 앞 = +z.

const Cutout := preload("res://scripts/rules/cutout.gd")
const Weapon := preload("res://scenes/battle/doll_weapon.gd")
const Armor := preload("res://scenes/battle/doll_armor.gd")
const Outfit := preload("res://scenes/battle/doll_outfit.gd")
enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }  # doll_rig.K와 같은 순서
const PATTERN := {"chain": 1, "scale": 2, "studs": 3, "quilt": 5, "bands": 6}
const UNDER := Color("#454048")  # 갑옷 밑 바지·속옷(가죽·신의 갈색과 갈리게 회색 천 — 옷 색이 조금 섞인다)
const Cloth := preload("res://scenes/battle/doll_cloth.gd")
## 머리카락을 덮는 머리 장비
const COVERS_HAIR := ["helmet", "greathelm", "hood", "hat", "cavalier"]  # 모자도 정수리 머리카락을 덮는다(뒤로 늘어진 머리만)
const SIDES := {"r": -1.0, "l": 1.0}


## 원뿔(밑동 at에서 dir 쪽으로 h) — 3D 방향
static func _spike3(r: Node3D, parent: Node3D, at: Vector3, dir: Vector3, rad: float, h: float, mt: Material) -> void:
	var d := dir.normalized()
	var mi: MeshInstance3D = r._cone(parent, rad, h, mt, at + d * h * 0.5)
	mi.basis = _basis_up(d)


## 상자(at에서 dir 쪽으로 len, 너비 wd·두께 th — 두께는 앞뒤 z 쪽)
static func _bar3(r: Node3D, parent: Node3D, at: Vector3, dir: Vector3, len: float, wd: float, th: float, mt: Material) -> void:
	var d := dir.normalized()
	var mi: MeshInstance3D = r._box(parent, Vector3(wd, len, th), mt, at + d * len * 0.5)
	mi.basis = _basis_up(d)


## +y를 d로 돌리는 기저(옆 축은 되도록 x 쪽 유지)
static func _basis_up(d: Vector3) -> Basis:
	var side := Vector3.FORWARD.cross(d) if absf(d.z) < 0.95 else Vector3.RIGHT
	if side.length() < 0.01:
		side = Vector3.RIGHT
	side = side.normalized()
	if side.x < 0.0:
		side = -side
	var fwd := side.cross(d).normalized()
	return Basis(side, d, fwd)


static func build(r: Node3D) -> void:
	var look: Dictionary = r.look
	var j: Dictionary = r.j
	var leg: float = r._d("leg", 24)
	var thigh := leg * 0.52
	var shin := leg - thigh - 1.0
	var torso: float = r._d("torso", 17)
	var sh: float = r._d("shoulder", 7.5)
	var waist: float = r._d("waist", 5.5)
	var depth: float = r._d("depth", 4.2)
	var hr: float = r._d("head_r", 6)
	var lr: float = r._d("leg_r", 2.6)
	var ar: float = r._d("arm_r", 2.1)
	var arm: float = r._d("arm", 17)
	var dm := {"leg": leg, "thigh": thigh, "shin": shin, "torso": torso, "sh": sh, "waist": waist, "depth": depth, "hr": hr, "lr": lr, "ar": ar, "arm": arm}
	var t := 0.7  # 껍데기 두께
	# 갑옷: 덮는 부위마다 껍데기, 나머지 다리는 바지
	var armor: Dictionary = look.get("armor", {})
	if armor.is_empty() and not look.get("bare", false):  # bare = 옷 없음(해골 등 몬스터 인형)
		# 기본 옷(갑옷이 없을 때): 클래스 색 윗옷(몸통·반소매·짧은 자락) + 바지 — 갑옷과 같은 길로 그린다
		armor = {"cover": ["torso", "upper_arm", "skirt"], "color": str(look.get("tunic", "#6b5a48")), "material": "mat_cloth", "clothes": true}
	if not armor.is_empty():
		var cover: Array = armor.get("cover", ["torso"])
		var col := Color(str(armor.get("color", "#808080")))
		var pat: int = PATTERN.get(str(armor.get("pattern", "")), 0)
		var ak: int = r._kind_of(armor, K.CLOTH)
		var m: Material = r._mat(col, pat, ak)
		var m_plain: Material = r._mat(col.darkened(0.08), 0, ak)
		var m_under: Material = r._mat(UNDER.lerp(Color(str(look.get("tunic", "#454048"))).darkened(0.45), 0.3) if not look.get("carved", false) else col.darkened(0.12), 0, K.CLOTH)  # carved = 통째로 깎은 석상(옷·신도 돌 빛)
		var form: Dictionary = armor.get("form", {})
		if "torso" in cover and Armor.torso(r, armor, dm, m, col, ak):
			pass  # 계열 몸통(doll_armor.gd)
		elif "torso" in cover:
			var tm := CylinderMesh.new()
			tm.top_radius = sh + t
			tm.bottom_radius = waist + t
			tm.height = torso + 0.6
			tm.radial_segments = 14
			tm.rings = 2
			r._mesh(j["chest"], tm, m, Vector3(0, torso * 0.5 - 0.2, 0), Vector3.ZERO, Vector3(1, 1, (depth + t) / (sh + t)))
			r._ball(j["chest"], sh + t, m, Vector3(0, torso - 0.6, 0), Vector3(1, 0.42, (depth + t) / (sh + t)))
		if "torso" in cover:
			# 허리띠: 갑옷을 입으면 클래스 색 천 띠(2026-11-29 — 멀리서도 누가 누군지 보이게), 기본 옷이면 가죽 띠
			var sash: bool = not armor.get("clothes", false) and look.has("tunic")
			var belt_m: Material = r._mat(Color(str(look.get("tunic", "#3a2a1c"))).lightened(0.1), 0, K.CLOTH) if sash else r._mat(Color("#3a2a1c"), 0, K.LEATHER)
			r._box(j["chest"], Vector3((waist + t) * 2.0 + 0.4, 1.9 if sash else 1.4, (depth + t) * 2.0 * waist / sh + 0.6), belt_m, Vector3(0, 1.0, 0))
		# 골반·다리: 바지(갑옷이 넓적다리를 덮으면 그 위에 갑옷)
		r._ball(j["hips"], waist + t * 0.6, m_under, Vector3(0, -0.5, 0), Vector3(1.0, 0.72, (depth + t) / (waist + t)))
		for sd: String in ["r", "l"]:
			r._shell("hip_" + sd, lr + t * 0.5, thigh, m_under)
			r._shell("knee_" + sd, lr * 0.85 + t * 0.5, shin * 0.97, m_under)
			if "upper_arm" in cover:
				# 가죽 갑옷: 소매는 옷 색 천(클래스 색이 팔에서 보이게 — 온몸이 갈색 한 덩어리가 되지 않게), 어깨만 가죽 덮개
				var sleeve: bool = ak == K.LEATHER and not armor.get("clothes", false) and look.has("tunic")
				r._shell("shoulder_" + sd, ar + t, arm * (0.3 if armor.get("clothes", false) else 0.5), r._mat(Color(str(look["tunic"])).darkened(0.06), 0, K.CLOTH) if sleeve else m)
				if sleeve:
					r._shell("elbow_" + sd, ar * 0.88 + t * 0.8, arm * 0.26, r._mat(Color(str(look["tunic"])).darkened(0.14), 0, K.CLOTH))
					r._ball(j["shoulder_" + sd], ar + t + 0.7, m, Vector3(0, -0.4, 0), Vector3(1.0, 0.85, 1.05))
			if "forearm" in cover:
				r._shell("elbow_" + sd, ar * 0.88 + t, arm * 0.42, m_plain)
			if "thigh" in cover:
				r._shell("hip_" + sd, lr + t, thigh * 0.95, m)
			if "shin" in cover:
				r._shell("knee_" + sd, lr * 0.85 + t, shin * 0.8, m_plain)
			if "pauldron" in cover and not form.has("pauldron") and int(Armor.STYLE.get(str(form.get("base", "")), {}).get("pauld", 0)) == 0:
				r._ball(j["shoulder_" + sd], ar * 1.7, r._mat(col.lightened(0.06), 0, ak), Vector3(0, 0.2, 0), Vector3(1.1, 0.8, 1.1))
		if "skirt" in cover:
			var skm := CylinderMesh.new()  # 허리에서 넓적다리 중간까지 퍼지는 자락(다리를 따라 부푼다 — doll_cloth)
			skm.top_radius = waist + t
			skm.bottom_radius = waist + t + 2.2
			skm.height = thigh * (0.72 if armor.get("clothes", false) else 0.55)
			skm.radial_segments = 16
			var szs := (depth + t) / (waist + t)
			var skirt_pat := pat if pat != 0 else (7 if ak == K.CLOTH else 0)
			r._mesh(j["hips"], skm, Cloth.mat(r, col, skirt_pat, ak, skm.height, skm.bottom_radius * szs, szs), Vector3(0, -skm.height * 0.5, 0), Vector3.ZERO, Vector3(1, 1, szs))
			if armor.get("clothes", false):  # 자락 끝 짙은 단
				var hm0 := CylinderMesh.new()
				hm0.top_radius = skm.bottom_radius - 0.1
				hm0.bottom_radius = skm.bottom_radius + 0.15
				hm0.height = 1.2
				hm0.radial_segments = 16
				r._mesh(j["hips"], hm0, Cloth.mat(r, col.darkened(0.32), 0, ak, skm.height, skm.bottom_radius * szs, szs, 0.0, true), Vector3(0, -skm.height + 0.3, 0), Vector3.ZERO, Vector3(1, 1, szs))
		if armor.get("clothes", false) and "torso" in cover:
			_clothes_detail(r, dm, col, "forearm" in cover)
		Armor.limbs(r, armor, dm, col, ak, look)
		_armor_form(r, form, col, ak, dm, look)
	Outfit.build(r, dm)  # 클래스 기본 복장 덧옷(doll_outfit.gd — 겉옷 판·끈·가리개·잎·화살통…)
	_head(r, dm)
	_cloak(r, dm)
	_hands(r, dm)
	_feet(r, dm)
	# 무기: 오른손(활은 왼손 — 활 동작이 왼팔로 겨눈다), 보조 손·방패는 왼손
	var w: Dictionary = look.get("weapon", {})
	var o: Dictionary = look.get("offhand", {})
	if not w.is_empty():
		Weapon.build(r, w, j["hand_l"] if str(w.get("shape", "")) == "bow" else j["hand_r"], str(w.get("shape", "")) == "bow")
	if not o.is_empty():
		Weapon.build(r, o, j["hand_l"], true)


## 갑옷 없는 옷의 바느질(2026-12-23): 세운 깃·앞트임 속옷·여밈 끈·소매 끝단 — 색만 다른 통옷으로 보이지 않게
static func _clothes_detail(r: Node3D, dm: Dictionary, col: Color, long_sleeve: bool) -> void:
	var chest: Node3D = r.j["chest"]
	var sh: float = dm["sh"]
	var torso: float = dm["torso"]
	var depth: float = dm["depth"]
	var ar: float = dm["ar"]
	var arm: float = dm["arm"]
	var dark: Material = r._mat(col.darkened(0.3), 0, K.CLOTH)
	Armor.ring(r, chest, sh * 0.56, sh * 0.7, 1.8, dark, Vector3(0, torso + 0.7, 0.2), Vector3(8, 0, 0), Vector3(1, 1, 0.95), 12)
	if not long_sleeve:
		r._box(chest, Vector3(3.8, torso * 0.12, 0.5), r._mat(col.lerp(Color("#cfc2a6"), 0.5), 0, K.CLOTH), Vector3(0, torso * 0.97, depth + 0.55), Vector3(-14, 0, 0))
	r._box(chest, Vector3(1.0, torso * 0.6, 0.5), dark, Vector3(0.5, torso * 0.6, depth + 0.85))  # 여밈선(도트 가운데에 맞춤)
	for sd: String in ["r", "l"]:
		if not long_sleeve:
			Armor.ring(r, r.j["shoulder_" + sd], ar + 1.0, ar + 1.1, 1.4, dark, Vector3(0, -arm * 0.3 - ar * 0.75, 0), Vector3.ZERO, Vector3.ONE, 10)


# ---------- 갑옷 형태 ----------

static func _armor_form(r: Node3D, form: Dictionary, col: Color, ak: int, dm: Dictionary, look: Dictionary) -> void:
	if form.is_empty():
		return
	var j: Dictionary = r.j
	var fs := float(form.get("scale", 1.0))
	var ar: float = dm["ar"]
	var sh: float = dm["sh"]
	var torso: float = dm["torso"]
	var depth: float = dm["depth"]
	var waist: float = dm["waist"]
	var thigh: float = dm["thigh"]
	var accent := Color(str(form.get("accent", "#d8e0ea")))
	var light: Material = r._mat(col.lightened(0.08), 0, ak)
	var dark: Material = r._mat(col.darkened(0.3), 0, ak)
	var metal: Material = r._mat(Color("#9aa0a8") if ak != K.METAL else col.lightened(0.12), 0, K.METAL)
	var acc: Material = r._mat(accent, 4)
	var trim: Material = Armor._trim(r, form)
	var chest: Node3D = j["chest"]
	# 어깨
	var pd := str(form.get("pauldron", ""))
	if pd == "mantle":  # 천 어깨 망토(두 어깨를 덮는 짧은 고깔)
		var mm := CylinderMesh.new()
		mm.top_radius = sh * 0.75
		mm.bottom_radius = sh * 1.22 * fs
		mm.height = 5.5 * fs
		mm.radial_segments = 14
		r._mesh(chest, mm, light, Vector3(0, torso - 1.6, 0), Vector3.ZERO, Vector3(1, 1, (depth + 1.2) / sh))
		r._box(chest, Vector3(1.0, 5.0 * fs, 0.6), acc, Vector3(0, torso - 2.4, depth + 1.0))  # 앞 여밈 줄
	elif pd != "":
		for sd: String in ["r", "l"]:
			var s: float = SIDES[sd]
			var sj: Node3D = j["shoulder_" + sd]
			match pd:
				"round_big":  # 큰 돔 + 넓은 테(2026-12-12 — 공 대신 깎은 겹 판)
					Armor.pauldron(r, sj, s, ar, 1.25 * fs, 2, light, dark, trim if trim != null else metal)
				"layered":  # 네 겹 판이 계단처럼
					Armor.pauldron(r, sj, s, ar, 1.05 * fs, 4, light, dark, trim)
				"spiked":  # 겹 판 + 위·바깥으로 솟은 가시 셋
					Armor.pauldron(r, sj, s, ar, 1.0 * fs, 2, light, dark, trim)
					for d: Vector3 in [Vector3(s * 0.4, 1, 0), Vector3(s * 0.9, 0.6, 0.35), Vector3(s * 0.9, 0.6, -0.35)]:
						_spike3(r, sj, Vector3(s * 0.8, 1.4, 0) + d.normalized() * ar * 1.2, d, 0.9 * fs, 3.6 * fs, metal)
				"winged":  # 겹 판 + 어깨에서 위로 솟은 깃 판
					Armor.pauldron(r, sj, s, ar, 0.95 * fs, 2, light, dark, trim)
					_bar3(r, sj, Vector3(s * ar * 1.2, 1.0, -0.6), Vector3(s * 0.5, 1, -0.2), 5.6 * fs, 1.2, 2.8, metal)
					_bar3(r, sj, Vector3(s * ar * 1.4, 0.2, -0.6), Vector3(s * 0.9, 0.7, -0.2), 4.2 * fs, 1.0, 2.4, metal)
	# 등
	match str(form.get("back", "")):
		"cape":  # 갑옷 색 짧은 망토
			if (look.get("cloak_look", {}) as Dictionary).is_empty():
				Cloth.cloak(r, chest, Vector3(0, torso, -depth + 0.2), sh * 0.95, sh * 1.4, torso + dm["leg"] * 0.62, r._mat(accent.darkened(0.55), 7, K.CLOTH))
		"spines":  # 등뼈 따라 뒤로 솟은 가시
			for k in 4:
				var y := torso * (0.3 + k * 0.22)
				_spike3(r, chest, Vector3(0, y, -depth - 0.2), Vector3(0, 0.55, -0.85), (1.0 + k * 0.2) * fs, (3.0 + k * 0.6) * fs, metal)
		"wings":  # 등에서 펼친 큰 날개(깃 네 장씩)
			var wc: Material = r._mat(accent.lerp(Color(0.9, 0.88, 0.82), 0.45) if str(form.get("theme", "")) in ["radiant", "frost", "storm"] else col.darkened(0.45), 0, K.CLOTH)
			for s: float in [-1.0, 1.0]:
				var base := Vector3(s * 1.6, torso * 0.8, -depth - 0.8)
				for k in 4:
					var d := Vector3(s * (0.55 + k * 0.18), 1.0 - k * 0.42, -0.35)
					_bar3(r, chest, base, d, (10.0 - k * 1.6) * fs, 2.2, 0.8, wc)
		"banner":  # 등에 꽂은 깃발
			var pole := Vector3(-1.5, torso * 0.4, -depth - 1.0)
			_bar3(r, chest, pole, Vector3(0, 1, -0.1), torso + 10.0, 0.8, 0.8, r._mat(Color("#5a3e26"), 0, K.WOOD))
			r._box(chest, Vector3(6.0 * fs, 5.0 * fs, 0.5), r._mat(accent.darkened(0.35), 0, K.CLOTH), pole + Vector3(-3.0 * fs, torso + 6.5, -1.0))
	# 목깃
	match str(form.get("collar", "")):
		"high":
			var cl := CylinderMesh.new()
			cl.top_radius = sh * 0.72
			cl.bottom_radius = sh * 0.82
			cl.height = 3.4
			cl.radial_segments = 12
			r._mesh(chest, cl, metal if ak == K.METAL else light, Vector3(0, torso + 0.9, -0.6), Vector3(-10, 0, 0), Vector3(1, 1, 0.9))
		"fur":
			var fm := TorusMesh.new()
			fm.inner_radius = sh * 0.45
			fm.outer_radius = sh * 0.95
			fm.rings = 14
			fm.ring_segments = 6
			r._mesh(chest, fm, r._mat(Color("#b8a88a"), 0, K.HAIR), Vector3(0, torso - 0.2, 0), Vector3.ZERO, Vector3(1, 1.6, (depth + 1.0) / sh))
	# 가슴
	var front := depth + 0.9
	match str(form.get("chest", "")):
		"ridge":
			r._box(chest, Vector3(1.4, torso * 0.75, 1.0), metal, Vector3(0, torso * 0.55, front))
			r._box(chest, Vector3(sh * 1.4, 1.2, 1.0), metal, Vector3(0, torso * 0.72, front - 0.2))
		"emblem":
			r._ball(chest, 2.2 * fs, acc, Vector3(0, torso * 0.62, front), Vector3(1, 1, 0.35))
			for a: float in [0.0, 90.0]:
				r._box(chest, Vector3(1.0, 6.0 * fs, 0.6), r._mat(accent.darkened(0.2), 0, K.METAL), Vector3(0, torso * 0.62, front + 0.2), Vector3(0, 0, a))
		"ribs":
			for k in 3:
				r._box(chest, Vector3(sh * (1.5 - k * 0.15), 1.1, 1.0), r._mat(Color("#d8ccb0"), 0, K.SKIN), Vector3(0, torso * (0.78 - k * 0.17), front - 0.2))
	# 허리 자락
	match str(form.get("tasset", "")):
		"plates":
			for x: float in [-1.0, -0.35, 0.35, 1.0]:
				r._box(j["hips"], Vector3(2.8, thigh * 0.55, 0.9), metal, Vector3(x * waist * 0.8, -thigh * 0.3, depth * 0.75 - absf(x) * 1.6), Vector3(-8, x * 25.0, 0))
		"tabard":
			r._box(j["hips"], Vector3(waist * 1.1, thigh * 0.95, 0.6), r._mat(Color(str(look.get("tunic", accent.to_html()))).darkened(0.1), 0, K.CLOTH), Vector3(0, -thigh * 0.42, depth + 0.6), Vector3(-6, 0, 0))


# ---------- 머리 ----------

static func _head(r: Node3D, dm: Dictionary) -> void:
	var look: Dictionary = r.look
	var head: Node3D = r.j["head"]
	var hr: float = dm["hr"]
	var hl: Dictionary = look.get("head_look", {})
	var hshape: String = r._head_shape()
	if hshape == "":
		return
	var hcol := Color(str(hl.get("color", Cutout.material_color(str(hl.get("material", "mat_steel"))))))
	var hk: int = r._kind_of(hl, K.METAL)
	var hc := Vector3(0, hr, 0)
	var form: Dictionary = hl.get("form", {})
	var fs := float(form.get("scale", 1.0))
	var accent := Color(str(form.get("accent", "#d8e0ea")))
	match hshape:
		"helmet":
			var hm := SphereMesh.new()
			hm.radius = hr * 1.07
			hm.height = hr * 1.07
			hm.is_hemisphere = true
			hm.radial_segments = 14
			hm.rings = 5
			# 앞을 들어 올려 이마까지만(얼굴이 보이게), 쇠는 살짝 어둡게(밝은 단이 하얗게 날지 않게)
			r._mesh(head, hm, r._mat(hcol.darkened(0.18), 0, K.METAL), hc + Vector3(0, hr * 0.2, -hr * 0.08), Vector3(-24, 0, 0))
			var rim := CylinderMesh.new()
			rim.top_radius = hr * 1.1
			rim.bottom_radius = hr * 1.12
			rim.height = 1.0
			rim.radial_segments = 14
			r._mesh(head, rim, r._mat(hcol.darkened(0.4), 0, K.METAL), hc + Vector3(0, hr * 0.2, -hr * 0.08), Vector3(-24, 0, 0))
		"greathelm":  # 머리 전체를 덮는 통투구 + 눈 틈
			r._ball(head, hr * 1.14, r._mat(hcol.darkened(0.15), 0, K.METAL), hc + Vector3(0, hr * 0.05, 0), Vector3(1, 1.08, 1))
			r._box(head, Vector3(hr * 1.3, hr * 0.22, 0.8), r._mat(Color("#141018"), 0, K.SKIN), hc + Vector3(0, hr * 0.15, hr * 1.08))
			r._box(head, Vector3(0.8, hr * 0.9, 0.8), r._mat(hcol.darkened(0.4), 0, K.METAL), hc + Vector3(0, -hr * 0.4, hr * 1.1))
		"hood":  # 두건: 정수리·뒤통수 + 등으로 늘어진 자락
			var hd := SphereMesh.new()
			hd.radius = hr * 1.2
			hd.height = hr * 1.2
			hd.is_hemisphere = true
			hd.radial_segments = 14
			hd.rings = 5
			var hm2: Material = r._mat(hcol, 0, K.CLOTH)
			r._mesh(head, hd, hm2, hc + Vector3(0, hr * 0.05, -hr * 0.2), Vector3(-38, 0, 0))
			r._box(head, Vector3(hr * 1.8, hr * 1.4, hr * 0.6), hm2, hc + Vector3(0, -hr * 0.7, -hr * 0.9), Vector3(10, 0, 0))
			_spike3(r, head, hc + Vector3(0, hr * 0.7, -hr * 0.9), Vector3(0, 0.3, -1), hr * 0.45, hr * 1.2, hm2)
		"hat":  # 넓은 챙 + 끝이 꺾인 뾰족 꼭대기
			var hm3: Material = r._mat(hcol, 0, K.CLOTH if hk != K.LEATHER else K.LEATHER)
			var brim := CylinderMesh.new()
			brim.top_radius = hr * 1.45
			brim.bottom_radius = hr * 1.55
			brim.height = 0.9
			brim.radial_segments = 16
			r._mesh(head, brim, hm3, hc + Vector3(0, hr * 0.66, -hr * 0.05), Vector3(-10, 0, 0))
			r._cone(head, hr * 0.95, hr * 1.5, hm3, hc + Vector3(0, hr * 1.3, -hr * 0.1))
			_spike3(r, head, hc + Vector3(0, hr * 1.95, -hr * 0.15), Vector3(0.3, 0.5, -1), hr * 0.42, hr * 1.1, hm3)
			r._box(head, Vector3(hr * 1.75, hr * 0.28, hr * 1.75), r._mat(accent.darkened(0.4), 0, K.CLOTH), hc + Vector3(0, hr * 0.72, -hr * 0.05), Vector3(-10, 0, 0))
		"cavalier":  # 넓은 챙 + 낮고 둥근 꼭대기(음유시인 깃털 모자 — form crest plume이면 옆에 깃털)
			var hm4: Material = r._mat(hcol, 0, K.CLOTH)
			var brim2 := CylinderMesh.new()
			brim2.top_radius = hr * 1.55
			brim2.bottom_radius = hr * 1.65
			brim2.height = 0.9
			brim2.radial_segments = 16
			r._mesh(head, brim2, hm4, hc + Vector3(0, hr * 0.6, -hr * 0.05), Vector3(-12, 0, 8))
			r._ball(head, hr * 0.98, hm4, hc + Vector3(0, hr * 0.85, -hr * 0.1), Vector3(1.0, 0.75, 1.0))
			r._box(head, Vector3(hr * 1.95, hr * 0.3, hr * 1.95), r._mat(accent.darkened(0.2), 0, K.CLOTH), hc + Vector3(0, hr * 0.72, -hr * 0.08), Vector3(-12, 0, 8))
		"circlet", "headband":
			var tm2 := TorusMesh.new()
			tm2.inner_radius = hr * 0.98
			tm2.outer_radius = hr * 1.12
			tm2.rings = 16
			tm2.ring_segments = 4
			r._mesh(head, tm2, r._mat(hcol, 0, hk), hc + Vector3(0, hr * 0.32, 0), Vector3(-8, 0, 0))
			if hshape == "circlet":
				r._ball(head, hr * 0.22, r._mat(accent, 4), hc + Vector3(0, hr * 0.42, hr * 1.08))
				_spike3(r, head, hc + Vector3(0, hr * 0.55, hr * 1.05), Vector3(0, 1, 0.2), hr * 0.18, hr * 0.5, r._mat(hcol, 0, hk))
		"mask":  # 얼굴 가면(눈구멍)
			r._ball(head, hr * 0.9, r._mat(hcol, 0, hk), hc + Vector3(0, 0, hr * 0.72), Vector3(1, 1.05, 0.4))
			for s: float in [-1.0, 1.0]:
				r._box(head, Vector3(hr * 0.3, hr * 0.18, 0.6), r._mat(accent, 4), hc + Vector3(s * hr * 0.35, hr * 0.12, hr * 1.08))
	# 장식
	for key: String in ["crest", "crest2"]:
		match str(form.get(key, "")):
			"horns":  # 옆에서 바깥·위로 휘어 솟은 뿔
				var bone: Material = r._mat(Color("#d8ccb0").darkened(0.1), 0, K.SKIN)
				for s: float in [-1.0, 1.0]:
					var b := hc + Vector3(s * hr * 0.75, hr * 0.55, 0)
					_spike3(r, head, b, Vector3(s * 0.9, 0.5, 0), hr * 0.32 * fs, hr * 1.0 * fs, bone)
					_spike3(r, head, b + Vector3(s * hr * 0.85 * fs, hr * 0.45 * fs, 0), Vector3(s * 0.25, 1, 0), hr * 0.2 * fs, hr * 1.0 * fs, bone)
			"wings":  # 옆으로 젖힌 날개
				var wm: Material = r._mat(Color("#e8e2d0") if form.get("theme", "") in ["radiant", "storm", "frost"] else hcol.lightened(0.1), 0, K.METAL)
				for s: float in [-1.0, 1.0]:
					_bar3(r, head, hc + Vector3(s * hr * 1.0, hr * 0.3, -hr * 0.1), Vector3(s * 0.55, 1, -0.45), hr * 1.6 * fs, 1.3, hr * 0.45, wm)
					_bar3(r, head, hc + Vector3(s * hr * 1.0, hr * 0.1, -hr * 0.2), Vector3(s * 0.9, 0.6, -0.5), hr * 1.2 * fs, 1.1, hr * 0.4, wm)
			"plume":  # 꼭대기에서 뒤로 넘어가는 깃털 장식
				var pm: Material = r._mat(accent.darkened(0.25), 0, K.CLOTH)
				var hat := hshape in ["hat", "cavalier"]  # 모자는 띠 옆에 꽂은 깃털이 위·뒤로
				for k in 4:
					var at := hc + (Vector3(hr * 1.1, hr * (0.9 + k * 0.35), -hr * (0.1 + k * 0.3)) if hat else Vector3(0, hr * (1.25 - k * 0.12), -hr * (0.1 + k * 0.42)))
					r._ball(head, hr * (0.45 - k * 0.05) * fs, pm, at, Vector3(0.6, 1.0, 1.0))
			"fin":  # 앞뒤로 긴 볏
				r._box(head, Vector3(0.9, hr * 0.8 * fs, hr * 1.9), r._mat(hcol.lightened(0.1), 0, K.METAL), hc + Vector3(0, hr * 1.25, -hr * 0.1))
			"crown":  # 정수리 왕관 가시
				var cm: Material = r._mat(Color("#d4b05a"), 0, K.METAL)
				var ring := TorusMesh.new()
				ring.inner_radius = hr * 0.75
				ring.outer_radius = hr * 0.92
				ring.rings = 14
				ring.ring_segments = 4
				r._mesh(head, ring, cm, hc + Vector3(0, hr * 0.8, 0))
				for k in 6:
					var a := TAU * float(k) / 6.0
					_spike3(r, head, hc + Vector3(sin(a) * hr * 0.82, hr * 0.85, cos(a) * hr * 0.82), Vector3(0, 1, 0), hr * 0.2, hr * 0.75 * fs, cm)
			"antlers":
				var am: Material = r._mat(Color("#7a5a3a"), 0, K.WOOD)
				for s: float in [-1.0, 1.0]:
					var b2 := hc + Vector3(s * hr * 0.55, hr * 0.8, 0)
					_bar3(r, head, b2, Vector3(s * 0.6, 1, -0.1), hr * 1.6 * fs, 0.9, 0.9, am)
					_spike3(r, head, b2 + Vector3(s * hr * 0.5, hr * 0.8, 0), Vector3(s * 1, 0.4, 0), hr * 0.15, hr * 0.8 * fs, am)
					_spike3(r, head, b2 + Vector3(s * hr * 0.85, hr * 1.35 * fs, 0), Vector3(s * 0.2, 1, 0), hr * 0.15, hr * 0.7 * fs, am)
			"spikes":  # 정수리를 가로지르는 가시 줄
				for k in 5:
					var a2 := lerpf(-1.0, 1.0, float(k) / 4.0)
					_spike3(r, head, hc + Vector3(0, hr * 0.9 * cos(a2 * 0.8), hr * 0.9 * sin(a2 * 0.8)), Vector3(0, cos(a2), sin(a2) * 0.8 - 0.3), hr * 0.22, hr * (0.9 - absf(a2) * 0.3) * fs, r._mat(Color("#d8ccb0"), 0, K.SKIN))
	if form.get("visor", "") != "" and hshape in ["helmet", "hood"]:  # 코 가리개 + 볼 가리개
		var vm: Material = r._mat(hcol.darkened(0.3), 0, K.METAL)
		r._box(head, Vector3(0.9, hr * 0.85, 0.7), vm, hc + Vector3(0, -hr * 0.05, hr * 1.06))
		for s: float in [-1.0, 1.0]:
			r._box(head, Vector3(hr * 0.35, hr * 0.8, hr * 0.7), vm, hc + Vector3(s * hr * 0.95, -hr * 0.35, hr * 0.35))


# ---------- 망토·손·발 ----------

static func _cloak(r: Node3D, dm: Dictionary) -> void:
	var look: Dictionary = r.look
	var cl: Dictionary = look.get("cloak_look", {})
	if cl.is_empty() and not look.get("cloak", false):
		return
	var chest: Node3D = r.j["chest"]
	var sh: float = dm["sh"]
	var torso: float = dm["torso"]
	var depth: float = dm["depth"]
	var form: Dictionary = cl.get("form", {})
	var ccol := Color(str(cl.get("color", "#3e2f4a")))
	var cut := str(form.get("cut", ""))
	var ch := torso + float(dm["leg"]) * (0.85 if cut == "long" else 0.5)
	Cloth.cloak(r, chest, Vector3(0, torso, -depth + 0.3), sh * 0.95, sh * (1.6 if cut == "long" else 1.35), ch, r._mat(ccol, 7, K.CLOTH))
	var hem: Node3D = r.j["cloak2"]
	Armor.ring(r, hem, sh * (1.6 if cut == "long" else 1.35), sh * (1.62 if cut == "long" else 1.37), 1.1, r._mat(ccol.darkened(0.3), 0, K.CLOTH), Vector3(0, -ch * 0.5 + 0.5, 0), Vector3.ZERO, Vector3(1, 1, 0.31), 16)
	r._box(chest, Vector3(sh * 2.0, 1.2, depth * 2.0 + 1.0), r._mat(ccol.darkened(0.12), 0, K.CLOTH), Vector3(0, torso - 0.4, 0))  # 어깨 덮개 깃
	if cut == "tattered":  # 해진 자락: 길이가 다른 조각이 늘어짐
		for k in 5:
			var x := lerpf(-1.0, 1.0, float(k) / 4.0) * sh * 1.2
			var ln := 3.0 + float((k * 7) % 5) * 1.2
			r._box(hem, Vector3(sh * 0.42, ln, 0.6), r._mat(ccol.darkened(0.08), 0, K.CLOTH), Vector3(x, -ch * 0.5 - ln * 0.5 + 1.0, 0))
	match str(form.get("mantle", "")):
		"mantle":
			var mm := CylinderMesh.new()
			mm.top_radius = sh * 0.7
			mm.bottom_radius = sh * 1.4
			mm.height = 4.0
			mm.radial_segments = 14
			r._mesh(chest, mm, r._mat(ccol.lightened(0.08), 0, K.CLOTH), Vector3(0, torso - 1.0, 0), Vector3.ZERO, Vector3(1, 1, (depth + 1.2) / sh))
		"fur":
			var fm := TorusMesh.new()
			fm.inner_radius = sh * 0.45
			fm.outer_radius = sh * 1.0
			fm.rings = 14
			fm.ring_segments = 6
			r._mesh(chest, fm, r._mat(Color("#b8a88a"), 0, K.HAIR), Vector3(0, torso - 0.2, 0), Vector3.ZERO, Vector3(1, 1.6, (depth + 1.0) / sh))
	if form.has("clasp"):
		r._ball(chest, 1.3, r._mat(Color(str(form.get("accent", "#d8e0ea"))), 4), Vector3(0, torso - 1.0, depth + 1.0))


static func _hands(r: Node3D, dm: Dictionary) -> void:
	var look: Dictionary = r.look
	var j: Dictionary = r.j
	var hd: Dictionary = look.get("hands_look", {})
	var hs := str(hd.get("shape", "gloves" if look.get("gloves", false) else ""))
	if hs == "":
		return
	var ar: float = dm["ar"]
	var arm: float = dm["arm"]
	var gcol := Color(str(hd.get("color", Cutout.material_color(str(hd.get("material", "mat_leather"))) if hd.has("material") else "#4a3424")))
	if hs == "gloves" and not hd.has("color"):
		gcol = Color("#4a3424")
	var gk: int = r._kind_of(hd, K.LEATHER)
	var form: Dictionary = hd.get("form", {})
	var fs := float(form.get("scale", 1.0))
	for sd: String in ["r", "l"]:
		var s: float = SIDES[sd]
		match hs:
			"bracers":
				r._shell("elbow_" + sd, ar * 0.88 + 0.6, arm * 0.2, r._mat(gcol, 0, gk), arm * 0.18)
			"wraps":  # 감싼 천: 팔뚝 아래 반 + 손
				r._shell("elbow_" + sd, ar * 0.88 + 0.35, arm * 0.22, r._mat(gcol.lightened(0.15), 0, K.CLOTH), arm * 0.22)
				r._ball(j["hand_" + sd], ar * 1.1, r._mat(gcol.lightened(0.15), 0, K.CLOTH), Vector3(0, -0.6, 0.2))
			_:
				# 장갑(2026-12-12 — 공 대신 손 모양): 손바닥 + 앞으로 굽은 손가락 + 엄지(몸 안쪽), 건틀릿은 손등 판·손가락 마디 판
				var hm: Material = r._mat(gcol, 0, gk)
				var hn: Node3D = j["hand_" + sd]
				var gk2 := 1.15 if hs == "gauntlets" else 1.0
				r._box(hn, Vector3(ar * 2.2, ar * 1.7, ar * 1.5) * gk2, hm, Vector3(0, -0.6, 0.2))
				r._box(hn, Vector3(ar * 2.0, ar * 1.1, ar * 1.3) * gk2, r._mat(gcol.darkened(0.15), 0, gk), Vector3(0, -0.6 - ar * 1.3 * gk2, 0.55), Vector3(-22, 0, 0))
				r._box(hn, Vector3(ar * 0.7, ar * 1.1, ar * 0.7) * gk2, hm, Vector3(-s * ar * 1.2 * gk2, -0.5, 0.7), Vector3(0, 0, -s * 20.0))
				if hs == "gauntlets":
					r._box(hn, Vector3(ar * 2.3, ar * 1.2, 0.5) * gk2, r._mat(gcol.lightened(0.12), 0, gk), Vector3(0, -0.4, -ar * 0.85), Vector3(8, 0, 0))  # 손등 판
					r._shell("elbow_" + sd, ar * 0.88 + 0.8, arm * 0.16, r._mat(gcol.darkened(0.08), 0, gk), arm * 0.28)
		var hand: Node3D = j["hand_" + sd]
		if form.has("cuff"):  # 손목에서 나팔처럼 벌어진 깃
			var cf := CylinderMesh.new()
			cf.top_radius = ar * 1.05
			cf.bottom_radius = ar * 1.9 * fs
			cf.height = arm * 0.16
			cf.radial_segments = 10
			r._mesh(j["elbow_" + sd], cf, r._mat(gcol.lightened(0.1), 0, gk), Vector3(0, -arm * 0.32, 0))
		match str(form.get("knuckle", "")):
			"spikes":
				for k in 3:
					_spike3(r, hand, Vector3((k - 1) * 0.8, -1.0, ar * 0.9), Vector3(0, -0.2, 1), 0.5, 1.8 * fs, r._mat(Color("#a8acb4"), 0, K.METAL))
			"claws":  # 손끝에서 길게 뻗은 발톱
				for k in 3:
					_spike3(r, hand, Vector3((k - 1) * 0.7, -1.8, 0.6), Vector3((k - 1) * 0.2 * -s, -1, 0.35), 0.45, 3.6 * fs, r._mat(Color("#2a2228"), 0, K.METAL))


static func _feet(r: Node3D, dm: Dictionary) -> void:
	var look: Dictionary = r.look
	var j: Dictionary = r.j
	var lr: float = dm["lr"]
	var shin: float = dm["shin"]
	var ft: Dictionary = look.get("feet_look", {})
	if (look.get("anatomy", {}) as Dictionary).has("feet"):
		return  # 짐승 발·발굽(monster_body.feet) — 신을 신기지 않는다
	if ft.is_empty() and not look.get("boots", false):
		var stone: bool = look.get("carved", false)
		var sc := Color(str(look.get("tunic", "#89836f"))).darkened(0.15)
		for sd: String in ["r", "l"]:  # 기본 신(장화 아이템이 없을 때): 발만 덮는 가죽 신
			r.foot_shape(j["foot_" + sd], SIDES[sd], lr, 0.45, r._mat(sc if stone else Color("#4a3626"), 0, K.LEATHER), r._mat(sc.darkened(0.4) if stone else Color("#231a14"), 0, K.LEATHER))
			Armor.ring(r, j["foot_" + sd], lr * 0.85 + 0.8, lr * 0.85 + 0.6, 1.6, r._mat(sc.lightened(0.05) if stone else Color("#5a4330"), 0, K.LEATHER), Vector3(0, 0.9, 0), Vector3.ZERO, Vector3.ONE, 10)
		return
	var fsh := str(ft.get("shape", "boots"))
	var bcol := Color(str(ft.get("color", "#3a2a1e" if fsh != "greaves" else Cutout.material_color("mat_steel"))))
	var bk := K.METAL if fsh == "greaves" else K.LEATHER
	var form: Dictionary = ft.get("form", {})
	var fs := float(form.get("scale", 1.0))
	for sd: String in ["r", "l"]:
		var s: float = SIDES[sd]
		var foot: Node3D = j["foot_" + sd]
		if fsh != "shoes":  # 무릎 덮개가 있으면 무릎까지 올라오는 긴 장화(덮개가 떠 보이지 않게)
			var tall: bool = fsh == "greaves" or form.has("knee")
			r._shell("knee_" + sd, lr * 0.85 + 0.8, shin * (0.8 if tall else 0.45), r._mat(bcol, 0, bk), shin * (0.12 if tall else 0.5))
		r.foot_shape(foot, s, lr, 0.65, r._mat(bcol.darkened(0.06), 0, bk), r._mat(bcol.darkened(0.55), 0, K.LEATHER))
		if form.has("knee") and fsh != "shoes":  # 무릎 덮개 + 앞 가시(신은 발목까지라 덮개가 떠 보여 뺀다)
			r._ball(j["knee_" + sd], lr * 1.25 * fs, r._mat(Color("#a8acb4"), 0, K.METAL), Vector3(0, 0, lr * 0.5), Vector3(1, 0.9, 0.8))
			_spike3(r, j["knee_" + sd], Vector3(0, 0, lr * 1.3), Vector3(0, 0.3, 1), 0.6, 1.8 * fs, r._mat(Color("#a8acb4"), 0, K.METAL))
		match str(form.get("heel", "")):
			"wings":  # 발목 날개
				for k in 2:
					_bar3(r, foot, Vector3(s * lr * 0.9, lr * 0.4, -lr * 0.2), Vector3(s * 0.6, 0.7 - k * 0.3, -0.6), (3.6 - k) * fs, 0.8, 1.6, r._mat(Color("#e8e2d0"), 0, K.CLOTH))
			"spurs":  # 발꿈치 박차
				_spike3(r, foot, Vector3(0, -lr * 0.2, -lr * 0.9), Vector3(0, 0.1, -1), 0.6, 2.4 * fs, r._mat(Color("#c9a24a"), 0, K.METAL))

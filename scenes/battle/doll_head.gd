extends RefCounted
## 인형 머리(doll_rig에서 떼어 냄 2026-12-23): 머리통·턱·귀·뿔·주둥이, 머리 모양(appearance.json hair_styles parts), 수염(beards parts).
## 눈·눈썹·코·입은 3D 상자가 아니라 도트에 맞춘 얼굴(doll_face.gd).

const Face := preload("res://scenes/battle/doll_face.gd")
enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }  # doll_rig.K와 같은 순서


static func build(r: Node3D, head: Node3D, hr: float, hair: Color, m_skin: Material, m_hair: Material, m_dark: Material) -> void:
	var extras: Array = r.look.get("extras", [])
	var c := Vector3(0, hr, 0)
	# 머리통 + 아래로 좁아지는 턱 + 옆모습에서 보이는 콧날. 면을 곱게(음영 단이 볼·턱을 나눈다)
	var sk := SphereMesh.new()
	sk.radius = hr
	sk.height = hr * 2.0
	sk.radial_segments = 14
	sk.rings = 7
	r._mesh(head, sk, m_skin, c + Vector3(0, hr * 0.06, -hr * 0.04), Vector3.ZERO, Vector3(0.92, 0.95, 0.95))
	var fem: bool = r.look.get("body_mul", {}).has("hip")
	var jm := CylinderMesh.new()
	jm.top_radius = hr * 0.86
	jm.bottom_radius = hr * (0.34 if fem else 0.48)
	jm.height = hr * 0.8
	jm.radial_segments = 10
	jm.rings = 1
	r._mesh(head, jm, m_skin, c + Vector3(0, -hr * 0.58, hr * 0.1), Vector3.ZERO, Vector3(0.95, 1, 0.9))
	if not bool(r.look.get("bare", false)):
		r._cone(head, hr * 0.15, hr * 0.32, m_skin, c + Vector3(0, -hr * 0.1, hr * 0.9), Vector3(100, 0, 0))
	Face.setup(r, hr, c, hair)
	if r.look.has("hair_parts"):
		if hair.a > 0.01:
			_hair(r, head, hr, c, hair, m_hair, r._head_covers())
	elif hair.a > 0.01 and not r._head_covers():
		# 머리카락: 정수리·뒤통수를 덮는 반구(앞은 이마까지) + 뒷머리
		var hm := SphereMesh.new()
		hm.radius = hr * 1.07
		hm.height = hr * 1.07
		hm.is_hemisphere = true
		hm.radial_segments = 9
		hm.rings = 3
		r._mesh(head, hm, m_hair, c + Vector3(0, hr * 0.24, -hr * 0.06), Vector3(-32, 0, 0))  # 이마·눈이 보이게 앞을 들어 올림
		r._ball(head, hr * 0.9, m_hair, c + Vector3(0, -hr * 0.1, -hr * 0.3), Vector3(1.05, 0.9, 0.85))
	if "ears_pointed" in extras:
		for sx: float in [-1.0, 1.0]:
			r._cone(head, hr * 0.28, hr * 0.9, m_skin, c + Vector3(sx * hr * 1.05, hr * 0.1, -hr * 0.1), Vector3(0, 0, -sx * 70.0))
	if "horns" in extras:
		var hc: Material = r._mat(Color(str(r.look.get("horn_color", "#3a2e2a"))), 0, K.WOOD)
		for sx: float in [-1.0, 1.0]:
			r._cone(head, hr * 0.3, hr * 1.1, hc, c + Vector3(sx * hr * 0.55, hr * 1.25, hr * 0.05), Vector3(-25, 0, -sx * 28.0))
	if "beard" in extras:
		r._ball(head, hr * 0.7, m_hair, c + Vector3(0, -hr * 0.62, hr * 0.48), Vector3(1.0, 1.0, 0.6))
	if r.look.has("beard_parts") and hair.a > 0.01:
		_beard(r, head, hr, c, hair, Color(str(r.look.get("skin", "#c99a7a"))))
	if "tusks" in extras:
		var tc: Material = r._mat(Color("#ece2cc"))
		for sx: float in [-0.4, 0.4]:
			r._cone(head, 0.6, 1.5, tc, c + Vector3(hr * sx, -hr * 0.4, hr * 0.85))
	if "beak" in extras:  # 아울베어 부리
		r._cone(head, hr * 0.45, hr * 1.1, r._mat(Color(str(r.look.get("horn_color", "#c8a860"))), 0, K.WOOD), c + Vector3(0, -hr * 0.15, hr * 1.2), Vector3(110, 0, 0))
	if "horns_big" in extras:  # 큰 뿔(악마): 옆으로 뻗었다 위로
		var hb: Material = r._mat(Color(str(r.look.get("horn_color", "#3a2e2a"))), 0, K.WOOD)
		for sx: float in [-1.0, 1.0]:
			r._cone(head, hr * 0.38, hr * 1.9, hb, c + Vector3(sx * hr * 0.9, hr * 0.9, -hr * 0.1), Vector3(-15, 0, -sx * 50.0))
	if "ears_big" in extras:  # 큰 귀(고블린): 옆으로 길게
		for sx: float in [-1.0, 1.0]:
			r._cone(head, hr * 0.32, hr * 1.5, m_skin, c + Vector3(sx * hr * 1.25, hr * 0.15, -hr * 0.1), Vector3(0, 0, -sx * 95.0))
	if "snout" in extras:
		var sl := float(r.look.get("snout_len", 1.0))  # 놀·코볼트는 길게
		r._box(head, Vector3(hr * 0.9, hr * 0.6, hr * 0.9 * sl), m_skin, c + Vector3(0, -hr * 0.25, hr * (0.55 + 0.45 * sl)))
		r._box(head, Vector3(hr * 0.4, hr * 0.3, hr * 0.3), m_dark, c + Vector3(0, -hr * 0.05, hr * (0.55 + 0.9 * sl)))


# ---------- 외형: 머리 모양·수염(appearance.json parts — 길이 단위 = 머리 반지름 hr) ----------
## 머리 기준 좌표: c = 머리 가운데, +z 앞, +y 위, 캐릭터 오른쪽 = -x. 투구를 쓰면 정수리 부품은 숨기고 뒤로 늘어진 부품만 남긴다.

const HAIR_UNDER_HELMET := ["back", "long", "side_locks", "drape", "tail", "braid"]


static func _hair(r: Node3D, head: Node3D, hr: float, c: Vector3, hair: Color, m: Material, helmet: bool) -> void:
	var m_tie: Material = r._mat(hair.darkened(0.45), 0, K.LEATHER)
	for part: Dictionary in r.look.get("hair_parts", []):
		var kind := str(part.get("part", ""))
		if helmet and not kind in HAIR_UNDER_HELMET:
			continue
		if helmet and kind in ["tail", "braid"] and str(part.get("at", "back")) == "top":
			continue
		var ln := float(part.get("len", 1.0))
		match kind:
			"crown":
				var hm := SphereMesh.new()
				var thin := bool(part.get("thin", false))
				hm.radius = hr * (1.015 if thin else 1.07)
				hm.height = hm.radius
				hm.is_hemisphere = true
				hm.radial_segments = 9  # 깎은 면(2026-12-12 — 구슬 같지 않게)
				hm.rings = 3
				var fr := float(part.get("fringe", 0.3))
				# 앞머리 선(fringe): 0 = 이마가 훤히, 0.3 = 보통, 0.45 = 눈썹 위까지 — 눈은 늘 보이게 반구 앞을 들어 올린다
				r._mesh(head, hm, r._mat(hair.lerp(Color(str(r.look.get("skin", "#c99a7a"))), 0.55), 0, K.HAIR) if thin else m,
					c + Vector3(0, hr * (0.12 if thin else 0.24), -hr * 0.06), Vector3(-32.0 - (0.3 - fr) * 60.0, 0, 0))
				var pt := str(part.get("parting", ""))
				if pt != "" and not thin:
					# 가르마: 정수리에서 이마로 내려오는 어두운 홈(앞에서 보이는 머리 결)
					var px := 0.0 if pt == "center" else hr * 0.32
					var m_pt: Material = r._mat(hair.darkened(0.4), 0, K.HAIR)
					for i in 3:
						var a := deg_to_rad(10.0 + i * 16.0)
						r._box(head, Vector3(0.7, 0.6, hr * 0.32), m_pt, c + Vector3(px, cos(a) * hr * 1.08 + hr * 0.2, sin(a) * hr * 1.08 - hr * 0.06), Vector3(-rad_to_deg(a), 0, 0))
			"back":
				r._ball(head, hr * 0.9, m, c + Vector3(0, -hr * (0.1 + (ln - 0.9) * 0.35), -hr * 0.3), Vector3(1.05, ln, 0.85))
			"long":
				var half := ln * 0.5
				r._ball(head, hr, m, c + Vector3(0, -hr * (half - 0.25), -hr * 0.5), Vector3(0.98, half, 0.55))
				if bool(part.get("wavy", false)):
					for i in 3:
						for sx: float in [-1.0, 1.0]:
							r._ball(head, hr * 0.32, m, c + Vector3(sx * hr * 0.82, -hr * (0.6 + i * ln * 0.28), -hr * 0.35))
			"side_locks":
				for sx: float in [-1.0, 1.0]:
					r._ball(head, hr, m, c + Vector3(sx * hr * 0.84, -hr * (ln * 0.5 - 0.2), -hr * 0.12), Vector3(0.28, ln * 0.5, 0.36))
			"bangs":
				# 앞머리 모양: straight 일자, side 한쪽으로 쓸어 넘김, part 가운데 갈라 양옆, short 짧은 일자
				match str(part.get("style", "straight")):
					"side":
						r._ball(head, hr, m, c + Vector3(-hr * 0.2, hr * 0.74, hr * 0.56), Vector3(0.72, 0.22, 0.3))
						r._ball(head, hr * 0.5, m, c + Vector3(-hr * 0.7, hr * 0.5, hr * 0.6), Vector3(0.6, 0.8, 0.5))
					"part":
						for sx: float in [-1.0, 1.0]:
							r._ball(head, hr, m, c + Vector3(sx * hr * 0.5, hr * 0.66, hr * 0.6), Vector3(0.42, 0.28, 0.3))
					"short":
						r._ball(head, hr, m, c + Vector3(0, hr * 0.74, hr * 0.56), Vector3(0.86, 0.18, 0.36))
					_:
						r._ball(head, hr, m, c + Vector3(0, hr * 0.74, hr * 0.56), Vector3(0.86, 0.22, 0.32))
			"drape":
				# 얼굴 옆에서 어깨 앞으로 늘어진 머리 다발(앞모습에서 긴 머리가 보이게)
				var wv := bool(part.get("wavy", false))
				for sx: float in [-1.0, 1.0]:
					var p0 := c + Vector3(sx * hr * 0.86, hr * 0.15, hr * 0.15)
					var n := maxi(3, int(ceil(ln / 0.3)))
					for i in n:
						var t := float(i) / float(n - 1)
						var w := hr * 0.12 * sin(t * PI * 3.0) if wv else 0.0
						var pos := p0 + Vector3(sx * (hr * 0.12 * t + w), -hr * ln * t, hr * 0.35 * t)
						r._ball(head, hr * (0.34 - t * 0.1) * (1.15 if wv else 1.0), m, pos, Vector3(0.9, 1.2, 0.8))
			"tuft":
				r._ball(head, hr, m, c + Vector3(0, hr * 0.82, -hr * 0.3), Vector3(0.86, 0.42, 0.95))
			"tail", "braid":
				var braid := kind == "braid"
				var at := str(part.get("at", "back"))
				var starts: Array = []
				var sw := float(part.get("swing", 0.0))  # 옆으로 흘러 앞에서도 끝이 보이게
				match at:
					"top": starts = [[Vector3(0, hr * 1.05, -hr * 0.45), Vector3(sw, 0.2, -1.0)]]
					"sides": starts = [[Vector3(hr * 0.95, hr * 0.35, -hr * 0.25), Vector3(0.35, -1.0, -0.2)], [Vector3(-hr * 0.95, hr * 0.35, -hr * 0.25), Vector3(-0.35, -1.0, -0.2)]]
					"shoulder": starts = [[Vector3(hr * 0.8, hr * 0.0, -hr * 0.3), Vector3(0.45, -0.6, 0.9)]]  # 한쪽 어깨 앞으로
					"front_sides": starts = [[Vector3(hr * 0.88, hr * 0.05, -hr * 0.1), Vector3(0.2, -0.7, 0.75)], [Vector3(-hr * 0.88, hr * 0.05, -hr * 0.1), Vector3(-0.2, -0.7, 0.75)]]
					_: starts = [[Vector3(0, hr * 0.15, -hr * 0.95), Vector3(sw, -0.85, -0.5)]]
				var fwd := at in ["shoulder", "front_sides"]
				for st: Array in starts:
					var p: Vector3 = c + (st[0] as Vector3)
					var dir: Vector3 = (st[1] as Vector3).normalized()
					r._ball(head, hr * 0.24, m_tie, p)  # 묶은 끈
					var n := maxi(2, int(ceil(ln / (0.34 if braid else 0.42))))
					for i in n:
						var t := float(i) / float(n)
						dir = dir.lerp(Vector3(dir.x * 0.4 + sw * 0.6, -1.0, 0.35 if fwd else -0.1), 0.5 if not fwd else 0.3).normalized()  # 늘어지며 아래로
						p += dir * hr * (0.34 if braid else 0.42)
						var br := hr * (0.27 if braid else 0.4) * (1.0 - t * 0.35)
						var off := Vector3(hr * 0.1 * (1.0 if i % 2 == 0 else -1.0), 0, 0) if braid else Vector3.ZERO
						r._ball(head, br, m, p + off, Vector3(1.0, 1.15, 0.9))
					if braid:
						r._ball(head, hr * 0.17, m_tie, p + dir * hr * 0.3)
			"bun":
				var r2 := hr * float(part.get("r", 0.5))
				match str(part.get("at", "back")):
					"top": r._ball(head, r2, m, c + Vector3(0, hr * 1.15, -hr * 0.15))
					"sides":
						for sx: float in [-1.0, 1.0]:
							r._ball(head, r2, m, c + Vector3(sx * hr * 0.78, hr * 0.85, -hr * 0.2))
					"back_high":
						r._ball(head, r2, m, c + Vector3(0, hr * 0.95, -hr * 0.78))  # 정수리 너머로 보이는 높은 쪽머리
						r._ball(head, r2 * 0.5, m_tie, c + Vector3(0, hr * 0.62, -hr * 0.62))
					_: r._ball(head, r2, m, c + Vector3(0, hr * 0.4, -hr * 1.0))
			"spikes":
				var n2 := int(part.get("n", 7))
				for i in n2:
					var a := TAU * float(i) / float(n2) + 0.3
					var pos := Vector3(cos(a) * hr * 0.55, hr * 0.85, sin(a) * hr * 0.55 - hr * 0.1)
					var tilt := Vector3(rad_to_deg(sin(a)) * 0.6, 0, -rad_to_deg(cos(a)) * 0.6)
					r._cone(head, hr * 0.28, hr * ln, m, c + pos, tilt)
				for i in int(part.get("front", 0)):
					# 이마 위로 삐친 앞머리 뾰족 다발(앞모습)
					var fx := lerpf(-0.55, 0.55, float(i) / float(maxi(int(part["front"]) - 1, 1)))
					r._cone(head, hr * 0.26, hr * ln * 0.9, m, c + Vector3(fx * hr, hr * 0.62, hr * 0.62), Vector3(70.0, 0, -fx * 50.0))
			"ridge":
				var n3 := int(part.get("n", 6))
				for i in n3:
					# 머리 둘레 위 점: 각 a2를 정수리에서 앞(+)·뒤(-)로 잰다(이마 50° → 뒤통수 -110°)
					var a2 := deg_to_rad(lerpf(50.0, -110.0, float(i) / float(maxi(n3 - 1, 1))))
					var nrm := Vector3(0, cos(a2), sin(a2))
					r._cone(head, hr * 0.34, hr * ln * (1.0 - absf(a2 + 0.5) * 0.25), m, c + nrm * hr * (0.95 + ln * 0.3), Vector3(rad_to_deg(a2), 0, 0))
			"curls":
				var n4 := int(part.get("n", 8))
				var rr := hr * float(part.get("r", 0.45))
				var ring := hr * float(part.get("ring", 1.0))
				for i in n4:
					var a3 := TAU * float(i) / float(n4)
					var y := hr * (0.35 if i % 2 == 0 else 0.7)
					var rad := ring * (0.95 if i % 2 == 0 else 0.7)
					r._ball(head, rr, m, c + Vector3(cos(a3) * rad, y, sin(a3) * rad - hr * 0.1))
				r._ball(head, rr * 1.2, m, c + Vector3(0, hr * 1.0, -hr * 0.1))
			"puff":
				var rp := hr * float(part.get("r", 1.5))
				r._ball(head, rp, m, c + Vector3(0, hr * 0.35, -hr * 0.25), Vector3(1.0, 0.85, 0.95))
				for i in 6:
					var a4 := TAU * float(i) / 6.0
					r._ball(head, rp * 0.4, m, c + Vector3(cos(a4) * rp * 0.8, hr * 0.5 + (i % 2) * hr * 0.4, sin(a4) * rp * 0.75 - hr * 0.25))


static func _beard(r: Node3D, head: Node3D, hr: float, c: Vector3, hair: Color, skin: Color) -> void:
	var m: Material = r._mat(hair, 0, K.HAIR)
	for part: Dictionary in r.look.get("beard_parts", []):
		var ln := float(part.get("len", 1.0))
		match str(part.get("part", "")):
			"jaw":
				if bool(part.get("thin", false)):
					r._ball(head, hr, r._mat(hair.lerp(skin, 0.45), 0, K.SKIN), c + Vector3(0, -hr * 0.42, hr * 0.36), Vector3(0.97, 0.52, 0.66))
				else:
					r._ball(head, hr, m, c + Vector3(0, -hr * 0.45, hr * 0.42), Vector3(0.93, 0.56, 0.62))
			"chin":
				r._ball(head, hr, m, c + Vector3(0, -hr * (0.72 + ln * 0.3), hr * 0.6), Vector3(0.55, 0.28 + ln * 0.42, 0.42))
			"chin_braid":
				var xs: Array = [0.0] if int(part.get("n", 1)) < 2 else [-0.28, 0.28]
				for bx: float in xs:
					var p := c + Vector3(hr * bx, -hr * 1.2, hr * 0.7)
					var n := maxi(2, int(ceil(ln / 0.32)))
					for i in n:
						p += Vector3(hr * bx * 0.1, -hr * 0.3, hr * 0.03)
						r._ball(head, hr * 0.2 * (1.0 - float(i) / float(n) * 0.3), m, p + Vector3(hr * 0.06 * (1.0 if i % 2 == 0 else -1.0), 0, 0))
					r._ball(head, hr * 0.15, r._mat(Color("#8a6a3a"), 0, K.METAL), p + Vector3(0, -hr * 0.22, 0))  # 수염 고리
			"fork":
				# 두 갈래 턱수염
				for sx: float in [-1.0, 1.0]:
					r._ball(head, hr, m, c + Vector3(sx * hr * 0.24, -hr * (0.8 + ln * 0.35), hr * 0.62), Vector3(0.26, 0.24 + ln * 0.4, 0.3))
			"mustache":
				# 콧수염: thin 가는·thick 두툼·handlebar 끝이 말려 올라감·walrus 입을 덮고 처짐
				var st := str(part.get("style", "thick"))
				var my := -hr * 0.24
				var mz := sqrt(maxf(0.0, 1.0 - 0.06)) * hr * 0.95 + 0.2
				match st:
					"thin": r._box(head, Vector3(hr * 0.5, 0.6, 0.9), m, c + Vector3(0, my, mz))
					"walrus": r._ball(head, hr, m, c + Vector3(0, my - hr * 0.08, mz - hr * 0.1), Vector3(0.42, 0.2, 0.22))
					_: r._box(head, Vector3(hr * 0.62, 1.0, 1.0), m, c + Vector3(0, my, mz))
				if st == "handlebar":
					for sx: float in [-1.0, 1.0]:
						r._box(head, Vector3(1.0, 1.4, 0.9), m, c + Vector3(sx * hr * 0.4, my + 0.8, mz - 0.4), Vector3(0, 0, sx * 30.0))
			"soul_patch":
				r._box(head, Vector3(1.0, 1.4, 1.0), m, c + Vector3(0, -hr * 0.58, hr * 0.84))
			"chin_strap":
				# 귀밑에서 턱 끝까지 가는 띠
				for i in 9:
					var a := deg_to_rad(lerpf(-75.0, 75.0, float(i) / 8.0))
					r._box(head, Vector3(1.1, 1.1, 1.0), m, c + Vector3(sin(a) * hr * 0.86, -hr * (0.15 + cos(a) * 0.62), cos(a) * hr * 0.62 + hr * 0.08))
			"sideburns":
				for sx: float in [-1.0, 1.0]:
					r._box(head, Vector3(1.2, hr * 0.42 * ln, 1.2), m, c + Vector3(sx * hr * 0.9, -hr * 0.1 * ln, hr * 0.22))
			"chops":
				# 구레나룻이 볼까지 넓게(턱 끝은 맨살)
				for sx: float in [-1.0, 1.0]:
					r._ball(head, hr, m, c + Vector3(sx * hr * 0.62, -hr * 0.36, hr * 0.52), Vector3(0.36, 0.42, 0.34))



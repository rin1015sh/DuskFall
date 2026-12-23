extends RefCounted
## 캐릭터 시안용 옷 부품(실루엣을 만드는 큰 덩어리만 — 2~8도트). 좌표: 앞 = +z, 캐릭터 오른쪽(무기 손) = -x. 게임은 쓰지 않는다.

const Armor := preload("res://scenes/battle/doll_armor.gd")
const Gear := preload("res://scenes/battle/doll_gear.gd")
enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }


static func build(r: Node3D, parts: Array) -> void:
	var j: Dictionary = r.j
	var sh: float = r._d("shoulder", 7.5)
	var to: float = r._d("torso", 17)
	var dp: float = r._d("depth", 4.2)
	var wa: float = r._d("waist", 5.5)
	var leg: float = r._d("leg", 24)
	var hr: float = r._d("head_r", 6)
	var ar: float = r._d("arm_r", 2.1)
	var arm: float = r._d("arm", 17)
	var lr: float = r._d("leg_r", 2.6)
	var ch: Node3D = j["chest"]
	var hp: Node3D = j["hips"]
	var hd: Node3D = j["head"]
	var hc := Vector3(0, hr, 0)
	var zs := (dp + 1.0) / (wa + 1.0)
	for p: Dictionary in parts:
		var c := Color(str(p.get("c", "#6a5a48")))
		var c2 := Color(str(p.get("c2", "#c9a24a")))
		var s := float(p.get("side", 1.0))
		var cloth: Material = r._mat(c, 0, K.CLOTH)
		var cloth_d: Material = r._mat(c.darkened(0.28), 0, K.CLOTH)
		var leather: Material = r._mat(c, 0, K.LEATHER)
		var metal: Material = r._mat(c2, 0, K.METAL)
		match str(p["p"]):
			"half_cape":  # 한쪽 어깨만 덮는 망토(어깨에서 허리 아래까지, 비대칭)
				Armor.ring(r, ch, sh * 0.5, sh * 0.98, to * 1.2, cloth, Vector3(s * sh * 0.62, to * 0.5, -0.4), Vector3(0, 0, s * 8.0), Vector3(1, 1, (dp + 3.4) / sh), 10)
				Armor.ring(r, ch, sh * 0.98, sh * 1.02, 1.5, r._mat(c.lightened(0.18), 0, K.CLOTH), Vector3(s * (sh * 0.62 + to * 0.085), -to * 0.09, -0.4), Vector3(0, 0, s * 8.0), Vector3(1, 1, (dp + 3.4) / sh), 10)
				r._ball(ch, 1.5, metal, Vector3(-s * sh * 0.25, to - 1.0, dp + 0.9))
			"scarf":  # 두툼한 목도리 + 뒤로 흐르는 끝
				r._ball(ch, sh * 0.78, cloth, Vector3(0, to + 0.2, 0.9), Vector3(1.08, 0.46, 0.95))
				r._box(ch, Vector3(3.0, 8.5, 1.4), cloth, Vector3(-s * 2.4, to - 4.2, dp + 2.0), Vector3(-4, 0, -s * 8.0))
				r._box(ch, Vector3(3.0, 1.2, 1.5), cloth_d, Vector3(-s * 2.9, to - 7.9, dp + 2.3), Vector3(-4, 0, -s * 8.0))
			"bedroll":  # 등에 가로로 멘 침낭
				var cm := CapsuleMesh.new()
				cm.radius = 2.7
				cm.height = sh * 2.9
				r._mesh(ch, cm, cloth, Vector3(0, to * 0.86, -dp - 2.4), Vector3(0, 0, 90))
				for x: float in [-0.55, 0.55]:
					Armor.ring(r, ch, 2.95, 2.95, 1.2, r._mat(Color("#3a2618"), 0, K.LEATHER), Vector3(x * sh, to * 0.86, -dp - 2.4), Vector3(0, 0, 90))
			"satchel":  # 허리 가방 + 어깨끈
				r._box(hp, Vector3(2.6, 5.0, 5.0), leather, Vector3(s * (wa + 2.0), -2.2, 0.4), Vector3(0, 0, s * 6.0))
				r._box(hp, Vector3(3.0, 1.6, 5.4), r._mat(c.lightened(0.12), 0, K.LEATHER), Vector3(s * (wa + 2.0), -0.4, 0.4), Vector3(0, 0, s * 6.0))
				Gear._bar3(r, ch, Vector3(s * wa * 0.9, 1.0, dp + 0.9), Vector3(-s * 0.72, 1.0, 0), to * 1.12, 1.5, 0.8, leather)
			"brigandine":  # 앞판 + 두 줄 못 + 어깨 덮개(허벅지 자락까지)
				Armor.ring(r, ch, sh + 0.6, wa + 1.2, to * 0.98, cloth, Vector3(0, to * 0.47, 0), Vector3.ZERO, Vector3(1, 1, (dp + 1.3) / (sh + 0.6)), 10)
				Armor.ring(r, hp, wa + 1.2, wa + 2.6, 6.4, cloth, Vector3(0, -2.6, 0), Vector3.ZERO, Vector3(1, 1, zs), 10)
				r._box(ch, Vector3(1.0, to * 0.86, 0.6), cloth_d, Vector3(0, to * 0.46, dp + 1.0), Vector3(-4, 0, 0))
				for y in 4:
					for x: float in [-1.0, 1.0]:
						r._box(ch, Vector3(1.1, 1.1, 0.6), metal, Vector3(x * (wa * 0.52), to * (0.14 + y * 0.22), dp + 1.35))
				for sd: float in [-1.0, 1.0]:
					Armor.ring(r, j["shoulder_r" if sd < 0 else "shoulder_l"], ar + 0.8, ar + 2.0, 5.2, cloth, Vector3(sd * 0.3, -1.4, 0), Vector3(0, 0, sd * 8.0), Vector3.ONE, 8)
				Armor.ring(r, ch, wa + 1.5, wa + 1.5, 1.8, r._mat(Color("#3a2618"), 0, K.LEATHER), Vector3(0, 1.0, 0), Vector3.ZERO, Vector3(1, 1, zs), 10)
			"kettle":  # 챙 넓은 쇠모자
				Armor.ring(r, hd, hr * 1.1, hr * 1.7, 1.5, r._mat(c2.darkened(0.25), 0, K.METAL), hc + Vector3(0, hr * 0.62, -hr * 0.1), Vector3(-14, 0, 0), Vector3.ONE, 14)
				Armor.ring(r, hd, hr * 0.42, hr * 1.06, hr * 0.8, metal, hc + Vector3(0, hr * 1.05, -hr * 0.15), Vector3(-14, 0, 0), Vector3.ONE, 10)
			"greathelm_plume":  # 각진 통투구 + 십자 눈 틈 + 뒤로 넘어가는 깃
				Armor.ring(r, hd, hr * 1.02, hr * 1.18, hr * 2.0, metal, hc + Vector3(0, hr * 0.02, 0), Vector3.ZERO, Vector3.ONE, 8)
				Armor.ring(r, hd, hr * 0.5, hr * 1.02, hr * 0.42, metal, hc + Vector3(0, hr * 1.2, 0), Vector3.ZERO, Vector3.ONE, 8)
				var gold: Material = r._mat(Color("#b8923e"), 0, K.METAL)
				var slit: Material = r._mat(Color("#100c10"), 4)
				r._box(hd, Vector3(1.1, hr * 1.8, 0.8), gold, hc + Vector3(0, -hr * 0.05, hr * 1.12))
				r._box(hd, Vector3(hr * 1.75, 1.3, 0.8), slit, hc + Vector3(0, hr * 0.28, hr * 1.1))
				for k in 5:
					r._ball(hd, hr * (0.52 - k * 0.04), cloth, hc + Vector3(0, hr * (1.55 + 0.32 * sin(k * 0.8)), -hr * (0.05 + 0.42 * k)), Vector3(0.6, 1.0, 1.0))
			"great_pauldrons":  # 두 겹 큰 어깨 판
				for sd: float in [-1.0, 1.0]:
					var sj: Node3D = j["shoulder_r" if sd < 0 else "shoulder_l"]
					Armor.pauldron(r, sj, sd, ar, 1.42, 3, metal, r._mat(c2.darkened(0.3), 0, K.METAL), r._mat(Color("#b8923e"), 0, K.METAL))
			"surcoat":  # 갑옷 위 긴 겉옷(앞뒤 판 + 단 + 문장)
				for z: float in [1.0, -1.0]:
					r._box(ch, Vector3(wa * 1.5, to * 0.86, 0.8), cloth, Vector3(0, to * 0.44, z * (dp + 1.5)), Vector3(-z * 4.0, 0, 0))
					r._box(hp, Vector3(wa * 1.6, leg * 0.62, 0.8), cloth, Vector3(0, -leg * 0.3, z * (dp + 1.7)), Vector3(-z * 5.0, 0, 0))
					r._box(hp, Vector3(wa * 1.6, 1.4, 1.0), metal, Vector3(0, -leg * 0.59, z * (dp + 2.9)), Vector3(-z * 5.0, 0, 0))
				_emblem(r, ch, str(p.get("mark", "tower")), Vector3(0, to * 0.56, dp + 2.3), metal)
				Armor.ring(r, ch, wa + 1.6, wa + 1.6, 1.8, r._mat(Color("#3a2618"), 0, K.LEATHER), Vector3(0, 0.8, 0), Vector3.ZERO, Vector3(1, 1, (dp + 2.2) / (wa + 1.6)), 10)
			"deep_hood":  # 얼굴에 그늘이 지는 뾰족 두건 + 어깨 덮개
				var dark: Material = r._mat(Color("#0e0b10"), 4)
				r._ball(hd, hr * 1.22, cloth, hc + Vector3(0, hr * 0.18, -hr * 0.18), Vector3(1.0, 1.1, 1.08))
				r._ball(hd, hr * 0.92, dark, hc + Vector3(0, -hr * 0.08, hr * 0.36), Vector3(0.86, 0.98, 0.9))
				Gear._spike3(r, hd, hc + Vector3(0, hr * 0.95, -hr * 0.55), Vector3(0, 0.75, -1.0), hr * 0.62, hr * 1.5, cloth)
				for x: float in [-1.0, 1.0]:
					r._box(hd, Vector3(1.5, 1.0, 0.8), r._mat(c2, 4), hc + Vector3(x * hr * 0.34, hr * 0.02, hr * 1.2), Vector3(0, 0, x * 12.0))
				Armor.ring(r, ch, sh * 0.5, sh * 1.18, 5.2, cloth, Vector3(0, to - 0.6, 0), Vector3.ZERO, Vector3(1, 1, (dp + 1.8) / sh), 10)
			"split_tails":  # 뒤가 갈라져 뾰족하게 떨어지는 긴 옷자락
				for x: float in [-1.0, 1.0]:
					Gear._bar3(r, hp, Vector3(x * wa * 0.62, 1.0, -dp - 0.6), Vector3(x * 0.16, -1.0, -0.16), leg * 0.62, wa * 0.95, 0.9, cloth)
					Gear._spike3(r, hp, Vector3(x * (wa * 0.62 + leg * 0.09), 1.0 - leg * 0.58, -dp - 0.6 - leg * 0.09), Vector3(x * 0.16, -1.0, -0.16), wa * 0.52, leg * 0.3, cloth_d)
			"knife_belt":  # 어깨에서 허리로 비스듬한 칼 띠
				Gear._bar3(r, ch, Vector3(s * wa * 0.95, 1.4, dp + 0.9), Vector3(-s * 0.75, 1.0, 0), to * 1.1, 1.7, 0.8, leather)
				for k in 3:
					r._box(ch, Vector3(0.9, 2.6, 0.7), r._mat(Color("#b8bcc4"), 0, K.BLADE), Vector3(s * wa * (0.6 - k * 0.5), 4.0 + k * 3.6, dp + 1.5), Vector3(0, 0, -s * 20.0))
			"slouch_hat":  # 챙이 크고 끝이 옆으로 꺾인 마법사 모자
				Armor.ring(r, hd, hr * 1.0, hr * 2.05, 1.3, cloth, hc + Vector3(0, hr * 0.86, -hr * 0.3), Vector3(-24, 0, 5), Vector3.ONE, 14)
				Armor.ring(r, hd, hr * 0.62, hr * 1.02, hr * 1.1, cloth, hc + Vector3(0, hr * 1.32, -hr * 0.45), Vector3(-16, 0, 4), Vector3.ONE, 10)
				Armor.ring(r, hd, hr * 0.3, hr * 0.62, hr * 0.8, cloth, hc + Vector3(s * hr * 0.2, hr * 2.1, -hr * 0.65), Vector3(-6, 0, -s * 24.0), Vector3.ONE, 8)
				Gear._spike3(r, hd, hc + Vector3(s * hr * 0.42, hr * 2.4, -hr * 0.65), Vector3(s, -0.25, 0), hr * 0.34, hr * 1.1, cloth_d)
				Armor.ring(r, hd, hr * 1.06, hr * 1.1, 1.6, r._mat(c2, 0, K.CLOTH), hc + Vector3(0, hr * 1.0, -hr * 0.34), Vector3(-20, 0, 4), Vector3.ONE, 12)
			"layer_robe":  # 겹 로브: 앞이 트인 겉로브 + 속로브 + 넓은 소매 + 단
				Armor.ring(r, hp, wa + 0.8, wa + 4.4, leg * 0.88, r._mat(c2.darkened(0.25), 0, K.CLOTH), Vector3(0, -leg * 0.42, 0), Vector3.ZERO, Vector3(1, 1, zs), 12)
				for x: float in [-1.0, 1.0]:
					r._box(hp, Vector3(wa * 0.9, leg * 0.92, 1.4), cloth, Vector3(x * wa * 0.86, -leg * 0.4, dp * 0.72 + 1.2), Vector3(-10, x * 26.0, x * 5.0))
					r._box(ch, Vector3(1.5, to * 0.95, 0.8), r._mat(c2, 0, K.CLOTH), Vector3(x * wa * 0.42, to * 0.48, dp + 1.1), Vector3(-3, 0, x * 7.0))
				Armor.ring(r, hp, wa + 1.4, wa + 5.0, leg * 0.8, cloth, Vector3(0, -leg * 0.36, -1.6), Vector3(3, 0, 0), Vector3(1, 1, zs * 0.86), 12)
				for sd: String in ["r", "l"]:
					Armor.ring(r, j["elbow_" + sd], ar + 0.9, ar * 2.5, arm * 0.42, cloth, Vector3(0, -arm * 0.18, 0), Vector3.ZERO, Vector3.ONE, 8)
					Armor.ring(r, j["elbow_" + sd], ar * 2.5, ar * 2.55, 1.1, r._mat(c2, 0, K.CLOTH), Vector3(0, -arm * 0.39, 0), Vector3.ZERO, Vector3.ONE, 8)
				Armor.ring(r, ch, sh * 0.5, sh * 1.2, 4.6, cloth, Vector3(0, to - 0.8, 0), Vector3.ZERO, Vector3(1, 1, (dp + 1.6) / sh), 10)
			"kerchief":  # 머릿수건(뒤에서 묶음)
				Armor.facet_ball(r, hd, hr * 1.16, cloth, hc + Vector3(0, hr * 0.12, -hr * 0.14), Vector3(1.0, 1.0, 1.0), 12, 5, true).rotation_degrees.x = -40
				r._ball(hd, hr * 0.98, cloth, hc + Vector3(0, -hr * 0.05, -hr * 0.34), Vector3(1.02, 1.0, 0.8))
				Gear._spike3(r, hd, hc + Vector3(0, -hr * 0.1, -hr * 1.0), Vector3(0, -1, -0.5), hr * 0.6, hr * 1.2, cloth_d)
			"dress_apron":  # 넓은 치마 + 앞치마
				Armor.ring(r, hp, wa + 0.8, wa + 5.2, leg * 0.86, cloth, Vector3(0, -leg * 0.4, 0), Vector3.ZERO, Vector3(1, 1, 0.92), 12)
				r._box(hp, Vector3(wa * 1.7, leg * 0.7, 0.9), r._mat(c2, 0, K.CLOTH), Vector3(0, -leg * 0.35, wa * 0.82 + 3.0), Vector3(-11, 0, 0))
				r._box(ch, Vector3(wa * 1.25, to * 0.55, 0.9), r._mat(c2, 0, K.CLOTH), Vector3(0, to * 0.36, dp + 1.0), Vector3(-4, 0, 0))
				Armor.ring(r, ch, wa + 1.4, wa + 1.4, 1.5, r._mat(c2.darkened(0.2), 0, K.CLOTH), Vector3(0, 0.6, 0), Vector3.ZERO, Vector3(1, 1, zs), 10)
			"basket":  # 팔에 건 바구니
				var hn: Node3D = j["elbow_l"]
				Armor.ring(r, hn, 4.6, 3.4, 4.0, r._mat(c, 0, K.WOOD), Vector3(1.6, -arm * 0.62, 1.5), Vector3.ZERO, Vector3.ONE, 10)
				for k in 4:
					r._ball(hn, 1.7, r._mat([c2, Color("#a8402e"), c2.darkened(0.1), Color("#8a9a48")][k], 0, K.SKIN), Vector3(1.6 + [-1.7, 1.7, 0.0, 0.2][k], -arm * 0.62 + 2.4, 1.5 + [0.2, 0.0, 1.7, -1.6][k]))
			"vestment":  # 성직 겉옷: 사슬 위 넓은 앞뒤 판, 테 두 줄, 해 문장, 어깨띠
				for z: float in [1.0, -1.0]:
					r._box(ch, Vector3(wa * 1.55, to * 0.92, 0.8), cloth, Vector3(0, to * 0.46, z * (dp + 1.3)), Vector3(-z * 4.0, 0, 0))
					r._box(hp, Vector3(wa * 1.75, leg * 0.66, 0.8), cloth, Vector3(0, -leg * 0.32, z * (dp + 1.7)), Vector3(-z * 6.0, 0, 0))
					for x: float in [-1.0, 1.0]:
						r._box(ch, Vector3(1.0, to * 0.9, 0.6), metal, Vector3(x * wa * 0.7, to * 0.46, z * (dp + 1.75)), Vector3(-z * 4.0, 0, 0))
						r._box(hp, Vector3(1.0, leg * 0.62, 0.6), metal, Vector3(x * wa * 0.8, -leg * 0.31, z * (dp + 2.2)), Vector3(-z * 6.0, 0, 0))
					r._box(hp, Vector3(wa * 1.75, 1.1, 0.7), metal, Vector3(0, -leg * 0.6, z * (dp + 3.3)), Vector3(-z * 6.0, 0, 0))
				_emblem(r, ch, "sun", Vector3(0, to * 0.62, dp + 2.2), metal)
				Armor.ring(r, ch, sh * 0.5, sh * 1.12, 3.6, r._mat(c.darkened(0.5), 0, K.CLOTH), Vector3(0, to - 0.4, 0), Vector3.ZERO, Vector3(1, 1, (dp + 1.8) / sh), 10)
				Armor.ring(r, ch, sh * 1.12, sh * 1.15, 0.9, metal, Vector3(0, to - 2.2, 0), Vector3.ZERO, Vector3(1, 1, (dp + 1.8) / sh), 10)
				Armor.ring(r, ch, wa + 1.6, wa + 1.6, 1.3, r._mat(Color("#4a2e1c"), 0, K.LEATHER), Vector3(0, 0.8, 0), Vector3.ZERO, Vector3(1, 1, (dp + 1.9) / (wa + 1.6)), 10)
				r._box(ch, Vector3(1.6, 1.6, 0.8), metal, Vector3(0, 0.8, dp + 2.1))
				r._box(hp, Vector3(2.4, 3.4, 1.4), r._mat(Color("#5a2a22"), 0, K.LEATHER), Vector3(-wa * 0.95, -3.2, dp * 0.7), Vector3(0, -30, 0))
			"fur_beast":  # 짐승 가죽 어깨 덮개: 뭉친 털 + 한쪽에 짐승 머리뼈
				for k in 11:
					var a := TAU * k / 11.0
					r._ball(ch, 2.5 + (k % 3) * 0.4, r._mat(c.lightened(0.08 * (k % 2)), 0, K.HAIR), Vector3(cos(a) * sh * 0.95, to - 0.6 - absf(cos(a)) * 1.6, sin(a) * (dp + 0.9)), Vector3(1.05, 1.15, 0.9))
				var bone: Material = r._mat(Color("#cfc3a4"), 0, K.SKIN)
				var b := Vector3(s * (sh + 0.8), to + 0.6, 1.0)
				r._ball(ch, 2.6, bone, b, Vector3(0.9, 0.85, 1.1))
				r._box(ch, Vector3(1.9, 1.6, 3.4), bone, b + Vector3(0, -0.7, 2.6))
				r._box(ch, Vector3(1.1, 1.1, 0.8), r._mat(Color("#1a1210"), 4), b + Vector3(-0.8 * s, 0.4, 2.2))
			"hide_skirt":  # 갈라진 가죽 치마 + 앞 천
				for k in 7:
					var a := TAU * k / 7.0 + 0.2
					Gear._bar3(r, hp, Vector3(cos(a) * wa * 0.95, 0.4, sin(a) * dp * 1.05), Vector3(cos(a) * 0.3, -1, sin(a) * 0.3), leg * (0.4 + 0.07 * (k % 3)), 4.0, 1.0, leather if k % 2 == 0 else r._mat(c.darkened(0.15), 0, K.LEATHER))
				Armor.ring(r, ch, wa + 1.1, wa + 1.3, 2.4, r._mat(Color("#4a2e1c"), 0, K.LEATHER), Vector3(0, 0.4, 0), Vector3.ZERO, Vector3(1, 1, zs), 10)
				r._ball(ch, 1.8, metal, Vector3(0, 0.6, dp + 1.4), Vector3(1.1, 1.0, 0.6))
			"warpaint":
				for x: float in [-1.0, 1.0]:
					r._box(hd, Vector3(0.9, 1.8, 0.6), r._mat(c, 4), hc + Vector3(x * hr * 0.4, -hr * 0.3, hr * 0.84))
			"high_coat":  # 깃을 세운 긴 외투(앞이 열리고 아래로 퍼짐)
				Armor.ring(r, ch, sh + 0.8, wa + 1.4, to, cloth, Vector3(0, to * 0.5, -0.5), Vector3.ZERO, Vector3(1, 1, (dp + 1.4) / (sh + 0.8)), 10)
				for x: float in [-1.0, 1.0]:
					r._box(ch, Vector3(1.6, hr * 1.35, 4.6), cloth, Vector3(x * sh * 0.66, to + hr * 0.42, -0.8), Vector3(0, x * 24.0, -x * 16.0))
					r._box(hp, Vector3(wa * 1.05, leg * 0.8, 1.2), cloth, Vector3(x * wa * 0.95, -leg * 0.37, dp * 0.5), Vector3(-7, x * 30.0, x * 9.0))
					r._box(ch, Vector3(1.0, to * 0.9, 0.7), metal, Vector3(x * wa * 0.42, to * 0.5, dp + 1.9), Vector3(-4, 0, x * 6.0))
				for sd: String in ["r", "l"]:
					r._shell("shoulder_" + sd, ar + 0.9, arm * 0.5, cloth)
					Armor.ring(r, j["elbow_" + sd], ar + 0.9, ar + 1.9, arm * 0.4, cloth, Vector3(0, -arm * 0.18, 0), Vector3.ZERO, Vector3.ONE, 8)
					Armor.ring(r, j["elbow_" + sd], ar + 2.0, ar + 2.1, 1.2, metal, Vector3(0, -arm * 0.37, 0), Vector3.ZERO, Vector3.ONE, 8)
				r._box(ch, Vector3(sh * 1.3, hr * 1.35, 1.2), cloth_d, Vector3(0, to + hr * 0.42, -dp - 0.6), Vector3(8, 0, 0))
				Armor.ring(r, hp, wa + 1.4, wa + 4.6, leg * 0.8, cloth, Vector3(0, -leg * 0.36, -2.4), Vector3(4, 0, 0), Vector3(1, 1, zs * 0.75), 10)
				r._box(ch, Vector3(wa * 0.75, to * 0.86, 0.7), r._mat(Color("#cbb98e"), 0, K.CLOTH), Vector3(0, to * 0.5, dp + 1.6), Vector3(-4, 0, 0))
				Armor.ring(r, ch, wa + 1.8, wa + 1.8, 1.6, r._mat(Color("#2a1c16"), 0, K.LEATHER), Vector3(0, 0.8, 0), Vector3.ZERO, Vector3(1, 1, zs * 1.05), 10)
			"ram_horns":  # 귀 옆으로 말려 내려오는 굵은 뿔
				var hm: Material = r._mat(c, 0, K.WOOD)
				for x: float in [-1.0, 1.0]:
					for k in 7:
						var a := -1.9 + k * 0.62
						r._ball(hd, hr * (0.4 - k * 0.035), hm, hc + Vector3(x * hr * (1.0 + 0.09 * k), hr * (0.4 + 0.55 * cos(a + 1.2)), -hr * 0.45 + hr * 0.6 * sin(a + 0.4)))
			"big_pack":  # 몸집만 한 배낭: 자루 + 침낭 + 등불 + 냄비
				r._ball(ch, sh * 0.95, leather, Vector3(0, to * 0.58, -dp - 4.4), Vector3(1.0, 1.15, 0.72))
				var roll := CapsuleMesh.new()
				roll.radius = 3.0
				roll.height = sh * 3.1
				r._mesh(ch, roll, r._mat(c2, 0, K.CLOTH), Vector3(0, to + 3.4, -dp - 3.6), Vector3(0, 0, 90))
				for x: float in [-1.0, 1.0]:
					r._box(ch, Vector3(1.6, to * 0.9, 0.9), r._mat(Color("#3a2618"), 0, K.LEATHER), Vector3(x * sh * 0.52, to * 0.55, dp + 0.9), Vector3(-3, 0, 0))
				var lan := Vector3(s * (sh + 3.4), to * 0.62, -dp - 1.0)
				r._box(ch, Vector3(3.4, 4.4, 3.4), r._mat(Color("#ffcf6a"), 4), lan)
				r._box(ch, Vector3(4.2, 1.2, 4.2), r._mat(Color("#4a3a2c"), 0, K.METAL), lan + Vector3(0, 2.6, 0))
				r._box(ch, Vector3(4.2, 1.0, 4.2), r._mat(Color("#4a3a2c"), 0, K.METAL), lan + Vector3(0, -2.5, 0))
				r._ball(ch, 3.0, r._mat(Color("#5a5a5e"), 0, K.METAL), Vector3(-s * (sh + 2.4), to * 0.4, -dp - 3.0), Vector3(1, 0.8, 0.9))
			"great_beard":  # 가슴까지 내려오는 땋은 수염(고리 셋)
				var hb: Material = r._mat(Color(str(r.look.get("hair", "#8a3e1e"))), 0, K.HAIR)
				r._ball(hd, hr * 0.95, hb, hc + Vector3(0, -hr * 0.62, hr * 0.5), Vector3(1.08, 0.82, 0.66))
				for x: float in [-0.5, 0.0, 0.5]:
					var ln := 5 if x == 0.0 else 4
					for k in ln:
						r._ball(hd, hr * (0.36 - k * 0.03), hb, hc + Vector3(hr * x * (1.0 + 0.12 * k), -hr * (1.05 + k * 0.36), hr * 0.86))
					Armor.ring(r, hd, hr * 0.26, hr * 0.26, 1.2, metal, hc + Vector3(hr * x * 1.5, -hr * (0.98 + ln * 0.36), hr * 0.9), Vector3.ZERO, Vector3.ONE, 8)
			"cap_flaps":  # 귀덮개 털모자
				r._ball(hd, hr * 1.12, leather, hc + Vector3(0, hr * 0.62, -hr * 0.28), Vector3(1, 0.84, 1))
				Armor.ring(r, hd, hr * 1.16, hr * 1.2, 2.0, r._mat(c2, 0, K.HAIR), hc + Vector3(0, hr * 0.62, -hr * 0.16), Vector3(-20, 0, 0), Vector3.ONE, 12)
				for x: float in [-1.0, 1.0]:
					r._ball(hd, hr * 0.5, r._mat(c2, 0, K.HAIR), hc + Vector3(x * hr * 1.08, -hr * 0.22, 0), Vector3(0.55, 1.25, 0.9))
			"big_hands":  # 굵은 장갑·장화
				for sd: String in ["r", "l"]:
					r._ball(j["hand_" + sd], ar * 1.55, leather, Vector3(0, -0.8, 0.2))
					Armor.ring(r, j["elbow_" + sd], ar * 1.35, ar * 1.75, 3.6, leather, Vector3(0, -arm * 0.33, 0), Vector3.ZERO, Vector3.ONE, 8)
					r._ball(j["foot_" + sd], lr * 1.5, leather, Vector3(0, -lr * 0.1, lr * 0.5), Vector3(0.95, 0.75, 1.35))
			"ranger_cloak":  # 뒤 망토 + 앞으로 넘긴 어깨 덮개(잎 모양 단)
				Armor.ring(r, ch, sh * 0.95, sh * 1.5, to + leg * 0.6, cloth, Vector3(0, to - (to + leg * 0.6) * 0.5, -dp - 0.6), Vector3(-7, 0, 0), Vector3(1, 1, 0.34), 10)
				Armor.ring(r, ch, sh * 0.6, sh * 1.36, 6.2, cloth, Vector3(0, to - 1.2, 0), Vector3.ZERO, Vector3(1, 1, (dp + 1.8) / sh), 10)
				for k in 5:
					var a := lerpf(0.35, PI - 0.35, k / 4.0)
					Gear._spike3(r, ch, Vector3(cos(a) * sh * 1.24, to - 3.8, sin(a) * (dp + 2.6)), Vector3(cos(a) * 0.15, -1, sin(a) * 0.1), 1.9, 3.8, cloth_d)
				r._ball(ch, 1.5, metal, Vector3(0, to - 0.6, dp + 1.7))


static func _emblem(r: Node3D, parent: Node3D, mark: String, at: Vector3, m: Material) -> void:
	match mark:
		"sun":
			r._ball(parent, 1.9, m, at, Vector3(1, 1, 0.4))
			for k in 8:
				var a := TAU * k / 8.0
				r._box(parent, Vector3(0.9, 0.9, 0.5), m, at + Vector3(cos(a) * 3.1, sin(a) * 3.1, 0))
		"tower":
			r._box(parent, Vector3(3.4, 4.6, 0.6), m, at + Vector3(0, -0.6, 0))
			for x: float in [-1.7, 0.0, 1.7]:
				r._box(parent, Vector3(1.0, 1.4, 0.6), m, at + Vector3(x, 2.4, 0))

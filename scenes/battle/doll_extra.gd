extends RefCounted
## 인물 전용 덧옷(2026-12-23): 이름 있는 인물(appearance.json people·몬스터 art.doll outfit_parts)이 실루엣으로 구분되게 하는 부품.
##   muffler 목도리 · half_cape 한쪽 어깨 망토 · satchel 어깨 가방 · bedroll 등 침낭 · apron 앞치마 · shawl 숄 · high_collar 세운 깃 ·
##   great_pauldrons 두 겹 큰 어깨 판 · bell 허리 종 · glove_left 왼손 장갑 · lute 등에 멘 류트 · chain 어깨 사슬 · stole 목에 건 긴 띠
## 표현만 — 규칙·장비 수치와 상관없다. 좌표: 오른쪽 = -x, 앞 = +z.

enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }  # doll_rig.K와 같은 순서
const Armor := preload("res://scenes/battle/doll_armor.gd")
const Cloth := preload("res://scenes/battle/doll_cloth.gd")


static func add(r: Node3D, dm: Dictionary, part: String, c: Color, c2: Color, t: float) -> void:
	var ch: Node3D = r.j["chest"]
	var hp: Node3D = r.j["hips"]
	var sh: float = dm["sh"]
	var to: float = dm["torso"]
	var dp: float = dm["depth"]
	var wa: float = dm["waist"]
	var ar: float = dm["ar"]
	var arm: float = dm["arm"]
	var leg: float = dm["leg"]
	var cloth: Material = r._mat(c, 0, K.CLOTH)
	var dark: Material = r._mat(c.darkened(0.3), 0, K.CLOTH)
	var strap: Material = r._mat(Color("#3a2618"), 0, K.LEATHER)
	match part:
		"muffler":  # 두툼한 목도리 + 앞으로 늘어진 끝
			Armor.ring(r, ch, sh * 0.62, sh * 0.78, 2.8, cloth, Vector3(0, to + 0.5, 0.5), Vector3(6, 0, 0), Vector3(1, 1, 0.92), 14)
			r._box(ch, Vector3(2.8, to * 0.46, 0.9), cloth, Vector3(2.0, to * 0.74, dp + t + 0.9), Vector3(-5, 0, 6))
			r._box(ch, Vector3(2.9, 1.2, 1.0), dark, Vector3(2.0 + to * 0.024, to * 0.5, dp + t + 1.1), Vector3(-5, 0, 6))
		"half_cape":  # 왼 어깨만 덮는 짧은 망토
			var cp: MeshInstance3D = Armor.ring(r, ch, sh * 0.5, sh * 0.95, to * 1.05, r._mat(c, 7, K.CLOTH), Vector3(sh * 0.62, to * 0.52, -0.5), Vector3(0, 0, 8), Vector3(1, 1, (dp + 3.0) / sh), 14)
			cp.name = "cloak"
			Armor.ring(r, ch, sh * 0.95, sh * 0.98, 1.2, r._mat(c2, 0, K.CLOTH), Vector3(sh * 0.62 + to * 0.07, to * 0.02, -0.5), Vector3(0, 0, 8), Vector3(1, 1, (dp + 3.0) / sh), 14)
			r._ball(ch, 1.3, r._mat(c2, 0, K.METAL), Vector3(sh * 0.1, to - 0.8, dp + t + 0.8))
		"satchel":  # 허리 가방 + 가슴을 가로지른 끈
			r._box(hp, Vector3(2.4, 4.6, 4.8), r._mat(c, 0, K.LEATHER), Vector3(wa + t + 1.4, -1.8, 0.2), Vector3(0, 0, 6))
			r._box(hp, Vector3(2.8, 1.6, 5.2), r._mat(c.lightened(0.14), 0, K.LEATHER), Vector3(wa + t + 1.4, -0.1, 0.2), Vector3(0, 0, 6))
			var a := Vector3(-sh * 0.7, to - 0.6, 0)
			var b := Vector3(wa * 0.9, 1.0, 0)
			for zs: float in [1.0, -1.0]:
				r._box(ch, Vector3(1.2, (a - b).length(), 0.5), strap, (a + b) * 0.5 + Vector3(0, 0, zs * (dp + t + 0.3)), Vector3(0, 0, -rad_to_deg(atan2(a.x - b.x, a.y - b.y))))
		"bedroll":  # 등에 가로로 멘 침낭
			var cm := CapsuleMesh.new()
			cm.radius = 2.3
			cm.height = sh * 2.7
			var z := -dp - (3.6 if not (r.look.get("cloak_look", {}) as Dictionary).is_empty() else 2.2)
			r._mesh(ch, cm, cloth, Vector3(0, to * 0.84, z), Vector3(0, 0, 90))
			for x: float in [-0.55, 0.55]:
				Armor.ring(r, ch, 2.5, 2.5, 1.1, strap, Vector3(x * sh, to * 0.84, z), Vector3(0, 0, 90), Vector3.ONE, 10)
		"apron":  # 앞치마(가슴받이 + 앞자락)
			var ah := leg * 0.5
			r._box(ch, Vector3(wa * 1.15, to * 0.55, 0.5), cloth, Vector3(0, to * 0.4, dp + t + 0.45), Vector3(-4, 0, 0))
			r._box(hp, Vector3(wa * 1.5, ah, 0.5), Cloth.mat(r, c, 0, K.CLOTH, ah, dp + 1.6, 1.0, 1.0), Vector3(0, -ah * 0.44, dp + t + 1.5), Vector3(-8, 0, 0))
			Armor.ring(r, ch, wa + t + 0.35, wa + t + 0.35, 1.2, dark, Vector3(0, 0.7, 0), Vector3.ZERO, Vector3(1, 1, (dp + t + 0.35) / (wa + t + 0.35)), 14)
		"shawl":  # 어깨를 두른 숄
			Armor.ring(r, ch, sh * 0.55, sh * 1.16, to * 0.34, r._mat(c, 7, K.CLOTH), Vector3(0, to * 0.88, 0), Vector3.ZERO, Vector3(1, 1, (dp + 1.8) / sh), 14)
			Armor.ring(r, ch, sh * 1.16, sh * 1.18, 1.0, r._mat(c2, 0, K.CLOTH), Vector3(0, to * 0.71, 0), Vector3.ZERO, Vector3(1, 1, (dp + 1.8) / sh), 14)
		"high_collar":  # 뒤로 세운 깃(귀족·점등인)
			for x: float in [-1.0, 1.0]:
				r._box(ch, Vector3(1.1, 5.4, 3.6), cloth, Vector3(x * sh * 0.66, to + 1.8, -1.0), Vector3(0, x * 26.0, -x * 14.0))
			r._box(ch, Vector3(sh * 1.15, 5.4, 1.0), dark, Vector3(0, to + 1.6, -dp - 0.4), Vector3(10, 0, 0))
		"great_pauldrons":  # 두 겹 큰 어깨 판
			for sd: float in [-1.0, 1.0]:
				Armor.pauldron(r, r.j["shoulder_r" if sd < 0 else "shoulder_l"], sd, ar, 1.3, 3, r._mat(c2, 0, K.METAL), r._mat(c2.darkened(0.3), 0, K.METAL), r._mat(c, 0, K.METAL))
		"bell":  # 허리의 종(장례)
			Armor.ring(r, hp, 0.7, 1.9, 2.8, r._mat(c, 0, K.METAL), Vector3(-wa * 0.75, -2.6, dp + t + 0.6), Vector3.ZERO, Vector3.ONE, 10)
			r._box(hp, Vector3(0.7, 2.0, 0.7), strap, Vector3(-wa * 0.75, -0.6, dp + t + 0.5))
		"glove_left":
			r._shell("hand_l", ar * 1.25, 3.0, r._mat(c, 0, K.LEATHER))
			Armor.ring(r, r.j["elbow_l"], ar + 0.8, ar + 1.3, 2.6, r._mat(c.darkened(0.15), 0, K.LEATHER), Vector3(0, -arm * 0.36, 0), Vector3.ZERO, Vector3.ONE, 10)
		"lute":  # 등에 비스듬히 멘 류트
			var lz := -dp - (3.8 if not (r.look.get("cloak_look", {}) as Dictionary).is_empty() else 2.2)
			r._ball(ch, 3.9, r._mat(c, 0, K.WOOD), Vector3(sh * 0.3, to * 0.3, lz), Vector3(1.0, 1.2, 0.45))
			r._box(ch, Vector3(1.2, to * 0.75, 0.9), r._mat(c.darkened(0.35), 0, K.WOOD), Vector3(-sh * 0.34, to * 0.85, lz), Vector3(0, 0, 32))
			r._box(ch, Vector3(2.4, 2.0, 0.9), r._mat(c.darkened(0.5), 0, K.WOOD), Vector3(-sh * 0.78, to * 1.17, lz), Vector3(0, 0, 32))
		"chain":  # 가슴의 직위 사슬
			for k in 7:
				var a2 := lerpf(-1.0, 1.0, k / 6.0)
				r._box(ch, Vector3(1.3, 1.3, 0.6), r._mat(c, 0, K.METAL), Vector3(a2 * sh * 0.72, to * (0.62 + 0.3 * a2 * a2), dp + t + 0.8))
			r._ball(ch, 1.6, r._mat(c2, 4), Vector3(0, to * 0.52, dp + t + 0.9), Vector3(1, 1, 0.5))
		"stole":  # 목에 걸어 앞으로 늘어뜨린 띠
			for x: float in [-1.0, 1.0]:
				r._box(ch, Vector3(1.9, to * 0.92, 0.5), cloth, Vector3(x * sh * 0.4, to * 0.5, dp + t + 0.5), Vector3(-4, 0, 0))
				r._box(hp, Vector3(1.9, leg * 0.34, 0.5), Cloth.mat(r, c, 0, K.CLOTH, leg * 0.34, dp + 1.6, 1.0, 1.0), Vector3(x * sh * 0.4, -leg * 0.15, dp + t + 0.9), Vector3(-6, 0, 0))
				r._box(hp, Vector3(2.0, 1.2, 0.6), Cloth.mat(r, c2, 0, K.CLOTH, leg * 0.34, dp + 1.6, 1.0, 1.0, true), Vector3(x * sh * 0.4, -leg * 0.31, dp + t + 1.2), Vector3(-6, 0, 0))

extends RefCounted
## 몬스터 머리(2026-12-24 비주얼 개편): 공 하나에 귀만 붙이던 머리를 종족마다 다른 두개골로 — 눈썹뼈·코·주둥이·턱·이빨·귀·뿔·갈기.
## 몬스터 데이터 art.doll.anatomy.skull 값으로 고른다(종족 이름을 코드에서 검사하지 않는다 — 여러 몬스터가 같은 두개골을 쓴다):
##   goblin 넓적한 머리·매부리코·접힌 큰 귀 · orc 각진 턱·엄니 · shaggy 털북숭이 큰 코 · hyena 하이에나 주둥이·둥근 귀·갈기 · drake 작은 용 주둥이·뒤로 뻗은 뿔
##   brute 작고 납작한 이마·큰 아래턱 · troll 긴 매부리코·늘어진 귀·이끼 머리 · giant 굵은 눈썹뼈·주먹코 · skull 해골 · corpse 썩은 얼굴·늘어진 턱 · gaunt 움푹한 볼·찢어진 입
##   owl 둥근 얼굴판·부리·귀깃 · devil 뿔 관·송곳니·긴 턱 · insect 곤충 턱·이마 볏 · helm 쇠 가면 · block 돌 머리 · rock 바위 덩이 · mushroom 버섯 갓(hair 색 갓·점) · shade 두건 속 빛나는 눈
## 좌표: c = 머리 가운데(0, hr, 0), +z 앞, +y 위, 캐릭터 오른쪽 = -x. 길이는 머리 반지름 hr 배수.

const Face := preload("res://scenes/battle/doll_face.gd")
enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }  # doll_rig.K와 같은 순서
const BONE := Color("#e4d8bc")


static func _e(r: Node3D, p: Node3D, hr: float, m: Material, x: float, y: float, z: float, sx: float, sy: float, sz: float, rot := Vector3.ZERO) -> MeshInstance3D:
	var mi: MeshInstance3D = r._ball(p, hr, m, Vector3(x * hr, hr + y * hr, z * hr), Vector3(sx, sy, sz))
	mi.rotation_degrees = rot
	return mi


## 뿔·이빨·가시: 밑동에서 dir 쪽으로 h(머리 반지름 배수)
static func _s(r: Node3D, p: Node3D, hr: float, m: Material, at: Vector3, dir: Vector3, rad: float, h: float) -> void:
	r.Gear._spike3(r, p, Vector3(0, hr, 0) + at * hr, dir, rad * hr, h * hr, m)


## 휘어 자란 뿔: 마디마다 방향을 튼다
static func _horn(r: Node3D, p: Node3D, hr: float, m: Material, at: Vector3, dir: Vector3, turn: Vector3, rad: float, seg: float, n: int) -> void:
	var a := at
	var d := dir.normalized()
	for i in n:
		var t := float(i) / float(n)
		if i == n - 1:
			_s(r, p, hr, m, a, d, rad * (1.0 - t * 0.75), seg * 1.3)
		else:
			r.Gear._bar3(r, p, Vector3(0, hr, 0) + a * hr, d, seg * hr * 1.15, rad * 2.0 * hr * (1.0 - t * 0.6), rad * 2.0 * hr * (1.0 - t * 0.6), m)
		a += d * seg
		d = (d + turn).normalized()


static func _box(r: Node3D, p: Node3D, hr: float, m: Material, at: Vector3, size: Vector3, rot := Vector3.ZERO) -> void:
	r._box(p, size * hr, m, Vector3(0, hr, 0) + at * hr, rot)


## 귀 한 짝: 납작한 잎 모양 + 안쪽 살
static func _ear(r: Node3D, p: Node3D, hr: float, m: Material, m_in: Material, at: Vector3, len: float, wide: float, tilt: float, sx: float) -> void:
	var g := Node3D.new()
	g.position = Vector3(0, hr, 0) + Vector3(at.x * sx, at.y, at.z) * hr
	g.rotation_degrees = Vector3(0, sx * 42.0, sx * tilt * 0.75)  # 뒤로 눕혀 옆모습에서 뿔처럼 솟지 않게
	p.add_child(g)
	r._ball(g, hr, m, Vector3(sx * len * 0.42 * hr, 0, 0), Vector3(len * 0.5, wide, 0.2))
	r._cone(g, wide * 0.8 * hr, len * 0.6 * hr, m, Vector3(sx * len * 0.95 * hr, 0, 0), Vector3(0, 0, -sx * 90.0)).scale = Vector3(1, 1, 0.3)
	r._ball(g, hr, m_in, Vector3(sx * len * 0.4 * hr, 0, 0.13 * hr), Vector3(len * 0.36, wide * 0.55, 0.14))


## 얼굴 도트 등록(doll_face 도트 — 어느 방향·배율에서도 또렷하다)
static func _face(r: Node3D) -> Node3D:
	var old: Node = r.get_node_or_null("face")
	if old != null:
		old.free()
	var h := Node3D.new()
	h.name = "face"
	r.add_child(h)
	r.face = []
	return h


static func _cols(r: Node3D, skin: Color) -> Dictionary:
	var c: Dictionary = Face._cols(r, Color(0, 0, 0, 0))
	c["B"] = skin.darkened(0.55)
	c["L"] = skin.darkened(0.82).lerp(Color("#1a0c0c"), 0.5)
	c["M"] = Color("#4a1418")
	c["T"] = BONE
	c["H"] = c["E"].lightened(0.45)
	c["P"] = Color("#120c10")
	return c


static func _eyes(r: Node3D, h: Node3D, hr: float, rows: Array, x: float, y: float, z: float, cols: Dictionary) -> void:
	var k: float = r._k()
	if k >= 1.5:  # 큰 생물: 도트를 키우지 않고 눈을 더 자세히(픽셀 밀도를 맞춘다)
		var brow := str(rows[0])[0]
		var glow := not "P" in str(rows)
		if str(rows[0]) != "PP":
			if rows.size() == 1:
				rows = ["EHE"] if k < 2.2 else ["EHHE", "LEEL"]
			elif k < 2.2:
				rows = [brow.repeat(3), "EHE" if glow else "EPE"]
			else:
				rows = [brow.repeat(5), "LEHEL" if glow else "LEPEL", "LEEEL"]
		else:
			rows = ["PPP", "PEP", "PPP"]
	var nx := 0.95 if x >= 0.4 else 0.25  # 눈이 머리 옆에 달린 짐승: 비스듬히 보면 먼 쪽 눈은 콧등에 가려진다(허공에 뜨지 않게)
	for sx: float in [-1.0, 1.0]:
		Face._part(r, h, "eye", rows, [Vector3(sx * x * hr, hr + y * hr, z * hr), Vector3(sx * nx, 0.05, 1.0).normalized()], Vector3(sx * 0.9, 0, -0.44), cols)
		r.face[-1]["u"] = 1


static func _mouth(r: Node3D, h: Node3D, hr: float, rows: Array, y: float, z: float, cols: Dictionary) -> void:
	var k: float = r._k()
	if k >= 1.5:
		var big: Array = []
		for l: String in rows:
			var w := ""
			for c in l:
				w += c.repeat(2 if k < 2.2 else 3)
			big.append(w)
			if k >= 2.2:
				big.append(w)
		rows = big
	Face._part(r, h, "mouth", rows, [Vector3(0, hr + y * hr, z * hr), Vector3(0, -0.05, 1.0).normalized()], Vector3.RIGHT, cols)
	r.face[-1]["u"] = 1


static func build(r: Node3D, head: Node3D, hr: float, kind: String, skin: Color, hair: Color, sk: int) -> void:
	var lk: Dictionary = r.look
	var m: Material = r._mat(skin, 0, sk)
	var dk: Material = r._mat(skin.darkened(0.22), 0, sk)
	var lt: Material = r._mat(skin.lightened(0.1), 0, sk)
	var inn: Material = r._mat(skin.darkened(0.35).lerp(Color("#7a3a34"), 0.35), 0, sk)
	var hm: Material = r._mat(hair if hair.a > 0.01 else skin.darkened(0.4), 0, K.HAIR)
	var bone: Material = r._mat(BONE, 0, K.SKIN)
	var hole: Material = r._mat(Color("#140e12"), 4)
	var hc := Color(str(lk.get("horn_color", "#3a2e2a")))
	var horn: Material = r._mat(hc, 0, K.WOOD)
	var h := _face(r)
	var co := _cols(r, skin)
	var cap: bool = r._head_covers()  # 투구·두건: 정수리 부품은 뺀다
	match kind:
		"goblin":
			_e(r, head, hr, m, 0, 0.16, -0.1, 1.02, 0.8, 0.95)
			_e(r, head, hr, m, 0, -0.42, 0.22, 0.7, 0.5, 0.7)  # 좁은 아래턱
			_e(r, head, hr, lt, 0, -0.22, 0.62, 0.62, 0.3, 0.36)  # 광대
			_e(r, head, hr, dk, 0, 0.36, 0.64, 0.8, 0.16, 0.34)  # 눈썹뼈
			_s(r, head, hr, lt, Vector3(0, 0.22, 0.8), Vector3(0, -0.62, 0.78), 0.2, 0.72)  # 매부리코
			for sx: float in [-1.0, 1.0]:
				_ear(r, head, hr, m, inn, Vector3(0.86, 0.12, -0.05), 1.35, 0.36, 2.0, sx)
				_s(r, head, hr, bone, Vector3(sx * 0.3, -0.62, 0.78), Vector3(sx * 0.1, 1, 0.1), 0.1, 0.4)  # 아래 송곳니
			_eyes(r, h, hr, ["BB", "EP"], 0.26, 0.1, 0.95, co)
			_mouth(r, h, hr, ["LLLL"], -0.5, 0.92, co)
		"orc":
			_e(r, head, hr, m, 0, 0.14, -0.06, 0.92, 0.92, 0.95)
			_e(r, head, hr, m, 0, -0.45, 0.24, 0.82, 0.48, 0.72)  # 넓은 턱
			_e(r, head, hr, dk, 0, 0.3, 0.7, 0.78, 0.14, 0.3)
			_e(r, head, hr, lt, 0, -0.08, 0.92, 0.26, 0.2, 0.22)  # 납작코
			for sx: float in [-1.0, 1.0]:
				_ear(r, head, hr, m, inn, Vector3(0.84, 0.12, -0.1), 0.72, 0.24, 24.0, sx)
				_s(r, head, hr, bone, Vector3(sx * 0.42, -0.55, 0.82), Vector3(sx * 0.15, 1, 0.05), 0.11, 0.42)
			if not cap and hair.a > 0.01:
				_e(r, head, hr, hm, 0, 0.5, -0.3, 0.9, 0.62, 0.85)
				_e(r, head, hr, hm, 0, 0.75, -0.95, 0.3, 0.3, 0.5)  # 높이 묶은 머리
			_eyes(r, h, hr, ["BB", "WE"], 0.28, 0.06, 0.95, co)
			_mouth(r, h, hr, ["LLLL"], -0.5, 0.94, co)
		"shaggy":
			_e(r, head, hr, hm, 0, 0.1, -0.2, 1.18, 1.05, 1.0)  # 털 뭉치
			_e(r, head, hr, m, 0, -0.05, 0.3, 0.84, 0.78, 0.72)
			_e(r, head, hr, lt, 0, -0.35, 0.78, 0.5, 0.36, 0.48)  # 짧은 주둥이
			_e(r, head, hr, r._mat(Color("#2a1c18"), 0, K.LEATHER), 0, -0.14, 1.18, 0.26, 0.18, 0.18)  # 곰 코
			_e(r, head, hr, dk, 0, 0.32, 0.78, 0.76, 0.14, 0.26)
			for sx: float in [-1.0, 1.0]:
				_ear(r, head, hr, m, inn, Vector3(0.92, 0.3, -0.15), 0.95, 0.38, 30.0, sx)
				for i in 3:  # 볼 털
					_s(r, head, hr, hm, Vector3(sx * (0.75 + i * 0.08), -0.1 - i * 0.28, 0.35 - i * 0.12), Vector3(sx * 0.7, -0.75, 0.2), 0.3, 0.75)
				_s(r, head, hr, bone, Vector3(sx * 0.26, -0.68, 1.05), Vector3(sx * 0.1, 1, 0.1), 0.09, 0.36)
			for i in 3:
				_s(r, head, hr, hm, Vector3((i - 1) * 0.35, 0.85, 0.1), Vector3((i - 1) * 0.4, 0.8, 0.5), 0.3, 0.6)
			_eyes(r, h, hr, ["BB", "EP"], 0.3, 0.08, 1.0, co)
			_mouth(r, h, hr, ["LLLL"], -0.62, 1.18, co)
		"hyena":
			_e(r, head, hr, m, 0, 0.14, -0.1, 0.9, 0.86, 0.95)
			_e(r, head, hr, lt, 0, -0.18, 0.92, 0.48, 0.36, 0.72)  # 긴 주둥이
			_e(r, head, hr, r._mat(skin.darkened(0.62), 0, K.LEATHER), 0, -0.1, 1.42, 0.36, 0.28, 0.3)  # 검은 코끝
			_e(r, head, hr, dk, 0, -0.52, 0.78, 0.4, 0.18, 0.62)  # 아래턱
			for sx: float in [-1.0, 1.0]:
				_e(r, head, hr, m, sx * 0.72, 0.86, -0.12, 0.34, 0.44, 0.16, Vector3(0, 0, -sx * 22.0))  # 둥근 귀
				_e(r, head, hr, inn, sx * 0.72, 0.84, 0.02, 0.2, 0.28, 0.12, Vector3(0, 0, -sx * 22.0))
				_e(r, head, hr, dk, sx * 0.5, -0.05, 0.62, 0.24, 0.3, 0.3)  # 볼 얼룩
				_s(r, head, hr, bone, Vector3(sx * 0.28, -0.3, 1.36), Vector3(sx * 0.1, -1, 0.1), 0.09, 0.4)
				_s(r, head, hr, bone, Vector3(sx * 0.32, -0.3, 0.98), Vector3(sx * 0.1, -1, 0.1), 0.08, 0.3)
			for i in 6:  # 정수리에서 등으로 서는 갈기
				var a := deg_to_rad(28.0 - i * 28.0)
				_s(r, head, hr, hm, Vector3(0, cos(a) * 0.86, sin(a) * 0.86), Vector3(0, cos(a) + 0.2, sin(a) - 0.35), 0.34, 0.85)
			_eyes(r, h, hr, ["BB", "EP"], 0.36, 0.26, 0.86, co)
		"drake":
			_e(r, head, hr, m, 0, 0.14, -0.12, 0.84, 0.76, 0.98)
			_e(r, head, hr, m, 0, -0.08, 0.86, 0.5, 0.34, 0.78)  # 위턱
			_e(r, head, hr, lt, 0, -0.42, 0.72, 0.42, 0.16, 0.7)  # 밝은 아래턱
			for sx: float in [-1.0, 1.0]:
				_e(r, head, hr, dk, sx * 0.42, 0.42, 0.5, 0.26, 0.16, 0.42)  # 눈두덩 비늘
				_horn(r, head, hr, horn, Vector3(sx * 0.46, 0.55, -0.4), Vector3(sx * 0.35, 0.5, -1), Vector3(0, 0.22, 0), 0.17, 0.42, 3)
				_s(r, head, hr, horn, Vector3(sx * 0.72, -0.1, -0.3), Vector3(sx * 1.0, 0.1, -0.7), 0.14, 0.5)  # 볼 가시
				_e(r, head, hr, hole, sx * 0.2, 0.06, 1.56, 0.07, 0.07, 0.07)
				for i in 2:
					_s(r, head, hr, bone, Vector3(sx * 0.34, -0.26, 1.3 - i * 0.36), Vector3(sx * 0.1, -1, 0), 0.07, 0.26)
			_eyes(r, h, hr, ["BB", "EP"], 0.42, 0.24, 0.72, co)
		"brute":
			_e(r, head, hr, m, 0, 0.02, -0.1, 0.92, 0.78, 0.9)  # 낮은 이마
			_e(r, head, hr, m, 0, -0.5, 0.34, 0.98, 0.52, 0.8)  # 튀어나온 큰 아래턱
			_e(r, head, hr, lt, 0, -0.78, 0.72, 0.62, 0.26, 0.42)
			_e(r, head, hr, dk, 0, 0.24, 0.7, 0.86, 0.17, 0.32)
			_e(r, head, hr, lt, 0, -0.1, 0.98, 0.34, 0.26, 0.28)  # 주먹코
			for sx: float in [-1.0, 1.0]:
				_e(r, head, hr, m, sx * 0.94, 0.0, -0.1, 0.2, 0.34, 0.26)
				_s(r, head, hr, bone, Vector3(sx * 0.46, -0.52, 1.0), Vector3(sx * 0.2, 1, 0.05), 0.16, 0.56)  # 위로 솟은 엄니
			if not cap and hair.a > 0.01:
				_s(r, head, hr, hm, Vector3(0, 0.6, -0.15), Vector3(0, 1, -0.5), 0.36, 0.8)  # 꼭대기 상투
				_e(r, head, hr, hm, 0, 0.42, -0.45, 0.78, 0.5, 0.66)
			_eyes(r, h, hr, ["BB", "WP"], 0.3, 0.02, 0.96, co)
			_mouth(r, h, hr, ["LLLLLL", "LTLTLL"], -0.66, 1.1, co)
		"troll":
			_e(r, head, hr, m, 0, 0.12, -0.08, 0.78, 0.95, 0.9)  # 길쭉한 머리
			_e(r, head, hr, m, 0, -0.62, 0.36, 0.66, 0.56, 0.66)
			_e(r, head, hr, dk, 0, 0.28, 0.68, 0.74, 0.18, 0.3)
			_s(r, head, hr, lt, Vector3(0, 0.26, 0.82), Vector3(0, -0.85, 0.52), 0.25, 1.1)  # 길게 처진 코
			_e(r, head, hr, lt, 0, -0.42, 1.2, 0.2, 0.24, 0.2)
			for sx: float in [-1.0, 1.0]:
				_ear(r, head, hr, m, inn, Vector3(0.7, 0.12, -0.1), 1.25, 0.26, -18.0, sx)  # 옆으로 처진 긴 귀
				_s(r, head, hr, bone, Vector3(sx * 0.4, -0.72, 0.86), Vector3(sx * 0.25, 1, 0.1), 0.12, 0.6)
			for i in 7:  # 이끼 같은 머리 다발
				var u := (i - 3) / 3.0
				_s(r, head, hr, hm, Vector3(u * 0.62, 0.78 - absf(u) * 0.3, -0.22), Vector3(u * 0.9, 0.25 - absf(u) * 0.6, -0.8), 0.26, 1.15)
			_eyes(r, h, hr, ["BB", "EP"], 0.28, 0.06, 0.94, co)
			_mouth(r, h, hr, ["LLLLL", "TLTLT"], -0.74, 1.02, co)
		"giant":
			_e(r, head, hr, m, 0, 0.14, -0.06, 0.92, 0.94, 0.94)
			_e(r, head, hr, m, 0, -0.46, 0.22, 0.86, 0.52, 0.74)
			_e(r, head, hr, dk, 0, 0.3, 0.72, 0.8, 0.16, 0.3)
			_e(r, head, hr, lt, 0, -0.08, 0.96, 0.24, 0.32, 0.26)
			_e(r, head, hr, lt, 0, -0.24, 0.6, 0.72, 0.2, 0.36)
			for sx: float in [-1.0, 1.0]:
				_e(r, head, hr, m, sx * 0.92, 0.02, -0.08, 0.16, 0.3, 0.24)
			if hair.a > 0.01:
				if not cap:
					_e(r, head, hr, hm, 0, 0.46, -0.3, 1.0, 0.72, 0.92)
				_e(r, head, hr, hm, 0, -0.2, -0.62, 1.0, 1.0, 0.5)
				for i in 7:  # 두툼한 수염 다발(끝이 갈라져 가슴까지)
					var u := (i - 3) / 3.0
					_s(r, head, hr, hm, Vector3(u * 0.66, -0.48 + absf(u) * 0.26, 0.72 - absf(u) * 0.3), Vector3(u * 0.32, -1, 0.42), 0.34, 1.35 - absf(u) * 0.45)
				for sx: float in [-1.0, 1.0]:
					_e(r, head, hr, hm, sx * 0.24, -0.36, 0.98, 0.3, 0.13, 0.18, Vector3(0, 0, -sx * 18.0))
			else:
				_mouth(r, h, hr, ["LLLL"], -0.52, 0.96, co)
			_eyes(r, h, hr, ["BB", "WI"], 0.28, 0.06, 0.96, co)
		"skull":
			_e(r, head, hr, m, 0, 0.22, -0.14, 0.92, 0.84, 0.98)  # 뇌머리뼈
			_e(r, head, hr, lt, 0, 0.3, 0.52, 0.72, 0.4, 0.36)  # 이마
			_e(r, head, hr, m, 0, -0.3, 0.42, 0.56, 0.4, 0.5)  # 위턱
			_box(r, head, hr, dk, Vector3(0, -0.82, 0.42), Vector3(0.86, 0.26, 0.7), Vector3(8, 0, 0))  # 벌어진 아래턱
			_box(r, head, hr, hole, Vector3(0, -0.62, 0.5), Vector3(0.72, 0.2, 0.6))
			for sx: float in [-1.0, 1.0]:
				_e(r, head, hr, lt, sx * 0.56, -0.12, 0.48, 0.24, 0.13, 0.36)  # 광대 활
				_box(r, head, hr, dk, Vector3(sx * 0.46, -0.6, 0.1), Vector3(0.16, 0.6, 0.26))
				_e(r, head, hr, hole, sx * 0.34, 0.02, 0.78, 0.25, 0.24, 0.16)  # 눈구멍
			_eyes(r, h, hr, ["PP", "HP"] if not bool((lk.get("eye_doll", {}) as Dictionary).get("white", true)) and Color(str(lk.get("eye_color", "#000000"))).v > 0.4 else ["PP", "PP"], 0.2, -0.04, 0.98, co)
			_mouth(r, h, hr, ["PP"], -0.16, 0.98, co)  # 코 구멍
			_mouth(r, h, hr, ["TLTLT", "LLLLL", "TLTLT"], -0.74, 0.96, co)
		"corpse":
			_e(r, head, hr, m, 0, 0.14, -0.06, 0.9, 0.93, 0.94)
			_e(r, head, hr, m, 0, -0.62, 0.3, 0.6, 0.5, 0.56)  # 늘어진 턱
			_e(r, head, hr, dk, 0, 0.26, 0.74, 0.7, 0.14, 0.24)
			_e(r, head, hr, r._mat(Color("#6e2a28"), 0, K.SKIN), 0.52, 0.3, 0.5, 0.3, 0.34, 0.3)  # 벗겨진 살
			for sx: float in [-1.0, 1.0]:
				_e(r, head, hr, m, sx * 0.9, 0.02, -0.06, 0.13, 0.26, 0.2)
			if hair.a > 0.01:
				for i in 6:  # 듬성듬성한 머리 가닥
					var u := (i - 2.5) / 2.5
					_s(r, head, hr, hm, Vector3(u * 0.6, 0.86 - u * u * 0.3, -0.05 - (i % 2) * 0.4), Vector3(u * 1.1, -0.5, 0.35 if i % 2 == 0 else -0.6), 0.2, 0.75)
			_eyes(r, h, hr, ["LL", "EE"], 0.27, 0.06, 0.95, co)
			_mouth(r, h, hr, ["LLLL", "LMML", "TLLT"], -0.72, 0.9, co)
		"gaunt":
			_e(r, head, hr, m, 0, 0.22, -0.12, 0.88, 0.84, 1.0)
			_e(r, head, hr, m, 0, -0.42, 0.34, 0.56, 0.5, 0.62)
			_e(r, head, hr, lt, 0, 0.32, 0.56, 0.72, 0.3, 0.34)
			for sx: float in [-1.0, 1.0]:
				_e(r, head, hr, lt, sx * 0.5, -0.14, 0.6, 0.2, 0.14, 0.3)
				_e(r, head, hr, dk, sx * 0.46, -0.38, 0.56, 0.18, 0.2, 0.26)  # 움푹한 볼
				_ear(r, head, hr, m, inn, Vector3(0.8, 0.14, -0.15), 0.75, 0.22, 34.0, sx)
			if hair.a > 0.01 and not cap:
				_e(r, head, hr, hm, 0, 0.42, -0.42, 0.9, 0.7, 0.8)
			if hair.a > 0.01:
				for i in 4:
					_s(r, head, hr, hm, Vector3((i - 1.5) * 0.5, 0.0, -0.7), Vector3((i - 1.5) * 0.3, -1, -0.15), 0.3, 1.5)
			_eyes(r, h, hr, ["LL", "HE", "LL"], 0.27, -0.02, 0.96, co)
			_mouth(r, h, hr, ["LLLLL", "TLTLT"], -0.56, 0.95, co)
		"owl":
			var pale: Material = r._mat(skin.lightened(0.22).lerp(Color("#c8a878"), 0.35), 0, K.HAIR)
			_e(r, head, hr, m, 0, 0.1, -0.12, 1.1, 1.0, 1.0)
			for sx: float in [-1.0, 1.0]:
				_e(r, head, hr, pale, sx * 0.42, 0.06, 0.62, 0.5, 0.56, 0.36)  # 얼굴판
				_e(r, head, hr, dk, sx * 0.42, 0.5, 0.72, 0.46, 0.14, 0.3, Vector3(0, 0, sx * 20.0))
				_s(r, head, hr, hm, Vector3(sx * 0.6, 0.72, 0.1), Vector3(sx * 0.6, 1, -0.1), 0.32, 0.95)  # 귀깃
				_s(r, head, hr, dk, Vector3(sx * 0.85, 0.2, -0.1), Vector3(sx * 1, -0.5, -0.1), 0.36, 0.7)
			_s(r, head, hr, horn, Vector3(0, 0.12, 0.92), Vector3(0, -0.8, 0.6), 0.3, 0.95)  # 갈고리 부리
			_eyes(r, h, hr, ["LEE", "LPE", "LEE"], 0.24, 0.0, 1.02, co)
		"devil":
			_e(r, head, hr, m, 0, 0.12, -0.08, 0.86, 0.92, 0.94)
			_e(r, head, hr, m, 0, -0.52, 0.32, 0.64, 0.52, 0.66)
			_e(r, head, hr, dk, 0, 0.3, 0.72, 0.8, 0.2, 0.32)
			_e(r, head, hr, lt, 0, -0.14, 0.94, 0.2, 0.24, 0.2)
			_s(r, head, hr, m, Vector3(0, -0.85, 0.72), Vector3(0, -1, 0.5), 0.2, 0.4)  # 뾰족 턱
			for sx: float in [-1.0, 1.0]:
				_ear(r, head, hr, m, inn, Vector3(0.76, 0.02, -0.1), 0.8, 0.22, 30.0, sx)
				_s(r, head, hr, bone, Vector3(sx * 0.24, -0.4, 0.92), Vector3(sx * 0.05, -1, 0.12), 0.08, 0.34)
			var hs := str((lk.get("anatomy", {}) as Dictionary).get("horns", "up"))
			for sx: float in [-1.0, 1.0]:
				match hs:
					"ram":  # 뒤로 감기는 숫양 뿔
						_horn(r, head, hr, horn, Vector3(sx * 0.62, 0.6, -0.05), Vector3(sx * 0.8, 0.7, -0.5), Vector3(sx * 0.12, -0.42, 0.22), 0.3, 0.5, 5)
					"wide":  # 옆으로 뻗었다 위로 꺾이는 황소 뿔
						_horn(r, head, hr, horn, Vector3(sx * 0.6, 0.55, 0.05), Vector3(sx * 1, 0.15, 0.1), Vector3(-sx * 0.12, 0.42, 0.06), 0.32, 0.5, 5)
					_:
						_horn(r, head, hr, horn, Vector3(sx * 0.5, 0.7, 0.1), Vector3(sx * 0.75, 0.8, 0), Vector3(-sx * 0.16, 0.22, -0.08), 0.25, 0.5, 4)
						_s(r, head, hr, horn, Vector3(sx * 0.3, 0.66, 0.55), Vector3(sx * 0.3, 1, 0.4), 0.13, 0.5)
			_eyes(r, h, hr, ["BB", "HE"], 0.28, 0.04, 0.96, co)
			_mouth(r, h, hr, ["LLLL"], -0.52, 0.96, co)
		"insect":
			_e(r, head, hr, m, 0, 0.12, 0.0, 0.7, 0.72, 1.05)
			_e(r, head, hr, lt, 0, 0.45, -0.5, 0.62, 0.42, 0.8, Vector3(-18, 0, 0))  # 뒤로 뻗은 뒤통수
			_e(r, head, hr, dk, 0, -0.32, 0.66, 0.42, 0.36, 0.5)
			for sx: float in [-1.0, 1.0]:
				_horn(r, head, hr, bone, Vector3(sx * 0.36, -0.42, 0.8), Vector3(sx * 0.7, -0.5, 0.8), Vector3(-sx * 0.55, 0, 0.1), 0.15, 0.36, 3)  # 집게 턱
				_e(r, head, hr, r._mat(co["E"], 4), sx * 0.52, 0.16, 0.5, 0.26, 0.34, 0.36)  # 겹눈
				_horn(r, head, hr, lt, Vector3(sx * 0.22, 0.6, 0.4), Vector3(sx * 0.4, 1, 0.4), Vector3(sx * 0.15, -0.2, 0.35), 0.06, 0.45, 3)  # 더듬이
			for i in 4:
				_s(r, head, hr, lt, Vector3(0, 0.72 - i * 0.1, 0.2 - i * 0.36), Vector3(0, 1, -0.4), 0.18, 0.6)
			_eyes(r, h, hr, ["EE", "HE"], 0.34, 0.1, 0.92, co)
		"helm":
			var steel: Material = r._mat(skin.lightened(0.12), 0, K.METAL)
			_box(r, head, hr, m, Vector3(0, 0.08, -0.05), Vector3(1.5, 1.5, 1.5))
			_e(r, head, hr, steel, 0, 0.62, -0.05, 0.84, 0.5, 0.84)
			_box(r, head, hr, steel, Vector3(0, 0.36, 0.76), Vector3(1.6, 0.28, 0.3))  # 이마 챙
			_box(r, head, hr, hole, Vector3(0, 0.08, 0.72), Vector3(1.28, 0.3, 0.12))
			_box(r, head, hr, steel, Vector3(0, -0.36, 0.76), Vector3(1.3, 0.6, 0.26), Vector3(-6, 0, 0))
			for i in 3:  # 입 창살
				_box(r, head, hr, hole, Vector3((i - 1) * 0.34, -0.38, 0.92), Vector3(0.12, 0.42, 0.1), Vector3(-6, 0, 0))
			_box(r, head, hr, r._mat(Color("#8a6a3a"), 0, K.METAL), Vector3(0, 0.95, -0.05), Vector3(0.2, 0.42, 1.5))  # 놋쇠 볏
			for sx: float in [-1.0, 1.0]:
				_e(r, head, hr, steel, sx * 0.8, 0.02, 0, 0.18, 0.3, 0.3)
			_eyes(r, h, hr, ["HE"], 0.26, 0.05, 0.92, co)
		"block":
			_box(r, head, hr, m, Vector3(0, 0.1, 0), Vector3(1.56, 1.5, 1.4))
			_box(r, head, hr, lt, Vector3(0, 0.42, 0.62), Vector3(1.66, 0.32, 0.44))  # 이마 돌
			_box(r, head, hr, lt, Vector3(0, -0.02, 0.82), Vector3(0.3, 0.6, 0.3))  # 코 돌
			_box(r, head, hr, dk, Vector3(0, -0.56, 0.5), Vector3(1.36, 0.36, 0.76))  # 턱
			_box(r, head, hr, hole, Vector3(0, -0.36, 0.72), Vector3(0.9, 0.12, 0.2))
			_eyes(r, h, hr, ["LL", "HE"], 0.3, 0.06, 0.86, co)
		"rock":
			for q: Array in [[0.0, 0.1, 0.0, 0.86, 0.7, 0.8, 12.0], [0.5, 0.4, -0.2, 0.5, 0.5, 0.5, 40.0], [-0.5, 0.34, -0.1, 0.46, 0.44, 0.5, -30.0], [0.0, -0.36, 0.42, 0.68, 0.36, 0.5, 8.0]]:
				_box(r, head, hr, m if float(q[6]) > 0 else dk, Vector3(q[0], q[1], q[2]), Vector3(q[3], q[4], q[5]) * 1.7, Vector3(float(q[6]) * 0.4, q[6], float(q[6]) * 0.6))
			_box(r, head, hr, lt, Vector3(0, 0.36, 0.6), Vector3(1.3, 0.26, 0.4), Vector3(8, 0, 4))
			_eyes(r, h, hr, ["HE", "EE"], 0.3, 0.02, 0.96, co)
		"mushroom":  # 버섯 머리: 두꺼운 갓(hair 색)·갓 밑 주름·자루 얼굴·점무늬
			_e(r, head, hr, lt, 0, -0.2, 0.0, 0.62, 0.86, 0.6)
			_e(r, head, hr, inn, 0, 0.42, 0.0, 1.5, 0.26, 1.4)  # 갓 밑 주름
			_e(r, head, hr, hm, 0, 0.72, -0.04, 1.72, 0.66, 1.6, Vector3(-5, 0, 4))
			_e(r, head, hr, hm, 0.1, 1.12, -0.1, 1.0, 0.5, 0.96)
			for q: Array in [[0.7, 0.98, 0.86, 0.26], [-0.62, 1.12, 0.8, 0.32], [0.1, 1.34, 0.62, 0.3], [-1.15, 0.86, 0.5, 0.24], [1.2, 0.9, 0.1, 0.28], [-0.2, 1.5, -0.4, 0.34]]:
				_e(r, head, hr, bone, q[0], q[1], q[2], q[3], q[3] * 0.5, q[3])  # 점
			_eyes(r, h, hr, ["HE", "EE"], 0.24, -0.12, 0.72, co)
			_mouth(r, h, hr, ["LLL"], -0.56, 0.7, co)
		"shade":
			var cl := Color(str(lk.get("tunic", "#2a2630")))
			var ho: Material = r._mat(cl.lightened(0.06), 0, K.CLOTH)
			_e(r, head, hr, ho, 0, 0.16, -0.24, 1.12, 1.08, 1.0)  # 두건
			_s(r, head, hr, ho, Vector3(0, 0.7, -0.6), Vector3(0, 0.35, -1), 0.6, 1.2)
			_e(r, head, hr, ho, 0, 0.72, 0.42, 0.86, 0.34, 0.5, Vector3(-18, 0, 0))
			_e(r, head, hr, r._mat(skin.darkened(0.72), 4), 0, -0.02, 0.5, 0.74, 0.74, 0.42)  # 얼굴 자리의 어둠
			_e(r, head, hr, r._mat(skin.darkened(0.3), 0, sk), 0, -0.42, 0.66, 0.42, 0.24, 0.3)  # 아래로 드러난 턱
			_eyes(r, h, hr, ["HE"], 0.26, 0.04, 0.98, co)

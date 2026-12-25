extends RefCounted
## 장대·지팡이 끝 모형(2026-12-25): 창·미늘창·언월도·삼지창 머리와 지팡이 머리. y = 자루 끝 높이, 날은 -x.

const Kit := preload("res://scenes/battle/gear_kit.gd")
const Hafts := preload("res://scenes/battle/gear_hafts.gd")


static func _rib(r: Node3D, g: Node3D, a: Array, b: Array, mt: Material, one := false, th := 1.2) -> void:
	Kit.ribbon(r, g, Kit.pts(a), Kit.pts(b), mt, th, 0.0, one)


static func head(r: Node3D, g: Node3D, kind: String, y: float, k: float, m: Dictionary) -> void:
	var b: Material = m["blade"]
	var t: Material = m["trim"]
	Kit.rod(r, g, y - 2.6, y + 0.4, 0.95, 1.25, t, 0.0, 7)  # 자루에 끼운 쇠
	match kind:
		"spike":  # 긴 송곳(파이크)
			_rib(r, g, [0.7, y, 0.6 * k, y + 5 * k, 0, y + 9 * k], [-0.7, y, -0.6 * k, y + 5 * k, 0, y + 9 * k], b)
			Kit.box(r, g, Vector3(2.4, 0.7, 1.4), t, Vector3(0, y, 0))
		"ram_spike":  # 성벽 깨는 네모 송곳
			Kit.rod(r, g, y, y + 3 * k, 1.7 * k, 1.5 * k, t, 0.0, 4)
			Kit.rod(r, g, y + 3 * k, y + 8 * k, 1.5 * k, 0.1, b, 0.0, 4)
		"ghost_spike":  # 끊긴 채 떠 있는 유령 창
			for i in 3:
				Kit.plate(r, g, Kit.pts([-(1.6 - i * 0.4) * k, y + (0.4 + i * 2.9) * k, 0, y + (2.6 + i * 3.1) * k, (1.6 - i * 0.4) * k, y + (0.4 + i * 2.9) * k, 0, y + (1.2 + i * 2.9) * k]), m["glow"] if i > 0 else b, 1.0)
		"arrow":  # 되돌아오는 화살 꼴
			_rib(r, g, [2.9 * k, y - 0.4, 1.5 * k, y + 3.6 * k, 0, y + 7.4 * k], [-2.9 * k, y - 0.4, -1.5 * k, y + 3.6 * k, 0, y + 7.4 * k], b)
			Kit.ring(r, g, Vector3(0, y - 3.4, 0), 1.7, 0.6, t)
		"needle_eye":  # 눈 찌르개: 고리 난 가는 창
			_rib(r, g, [0.6, y + 3.4 * k, 0.6 * k, y + 6 * k, 0, y + 9 * k], [-0.6, y + 3.4 * k, -0.6 * k, y + 6 * k, 0, y + 9 * k], b)
			Kit.ring(r, g, Vector3(0, y + 1.9 * k, 0), 1.5 * k, 0.8, t)
			Kit.ball(r, g, 0.8 * k, m["gem"], Vector3(0, y + 1.9 * k, 0))
		"flame":
			_rib(r, g, [0.7, y, 2.6 * k, y + 1.6 * k, 0.9 * k, y + 3.4 * k, 1.9 * k, y + 5.0 * k, 0.4 * k, y + 6.6 * k, 0, y + 8.8 * k], [-0.7, y, -1.6 * k, y + 1.6 * k, -2.3 * k, y + 3.4 * k, -0.8 * k, y + 5.0 * k, -1.2 * k, y + 6.6 * k, 0, y + 8.8 * k], b)
		"moon":  # 초승달이 창끝을 감싼다
			_rib(r, g, [0.6, y, 1.0 * k, y + 3.4 * k, 0, y + 8.0 * k], [-0.6, y, -1.0 * k, y + 3.4 * k, 0, y + 8.0 * k], b)
			var a := PackedVector2Array()
			var c := PackedVector2Array()
			for i in 9:
				var u := lerpf(-1.0, 1.0, i / 8.0)
				var ang := u * 2.25 + PI
				a.append(Vector2(sin(ang) * 3.0 * k, y + 3.6 * k + cos(ang) * 3.4 * k))
				var w := 3.0 * k + (1.5 * k) * (1.0 - u * u)
				c.append(Vector2(sin(ang) * w, y + 3.6 * k + cos(ang) * (w + 0.4 * k)))
			Kit.ribbon(r, g, a, c, m["trim2"], 1.1, 0.0, true)
		"talon":  # 번개 맺힌 발톱 셋
			for s: float in [-1.0, 0.0, 1.0]:
				Kit.plate(r, g, Kit.pts([s * 0.9 - 0.6, y - 0.2, s * 0.9 + 0.6, y - 0.2, s * 2.9 * k + 0.5, y + 3.6 * k, s * 1.2 * k, y + (7.4 if s == 0.0 else 6.4) * k, s * 2.2 * k - 0.4, y + 3.6 * k]), b, 1.2)
			Kit.ball(r, g, 0.9 * k, m["glow"], Vector3(0, y + 2.4 * k, 0.8))
		"shade":  # 그림자 창: 한쪽으로 흩날리는 날
			_rib(r, g, [0.6, y, 1.5 * k, y + 4 * k, 0, y + 9.6 * k], [-0.8, y, -1.7 * k, y + 4 * k, 0, y + 9.6 * k], b)
			for i in 3:
				Kit.plate(r, g, Kit.pts([1.0, y + i * 1.7 * k, (4.4 - i * 0.7) * k, y + (2.6 + i * 1.7) * k, 1.1, y + (1.4 + i * 1.7) * k]), m["trim2"], 0.8)
		"trident", "storm_trident", "tide_trident":
			var o := 1.0 if kind == "trident" else 1.15
			Kit.pair(r, g, Kit.pts([0, y - 0.2, 2.2 * k * o, y + 0.6 * k, 3.4 * k * o, y + 2.2 * k, 3.1 * k * o, y + 6.0 * k, 2.3 * k * o, y + 3.0 * k, 1.6 * k, y + 1.7 * k, 0, y + 1.2 * k]), b if kind == "trident" else t, 1.2)
			_rib(r, g, [0.7, y, 1.0 * k, y + 5.4 * k, 0, y + 8.6 * k], [-0.7, y, -1.0 * k, y + 5.4 * k, 0, y + 8.6 * k], b)
			if kind == "storm_trident":  # 갈래 사이에 갇힌 번개
				for s: float in [-1.0, 1.0]:
					Kit.plate(r, g, Kit.moved(Kit.pts([1.0 * k, y + 5.6 * k, 2.6 * k, y + 4.4 * k, 2.1 * k, y + 4.1 * k, 3.6 * k, y + 2.0 * k, 1.5 * k, y + 3.7 * k, 2.0 * k, y + 4.0 * k]), Vector2.ZERO, 1.0, s < 0), m["glow"], 0.8, 0.7)
				Kit.gem(r, g, 1.2, m["gem"], Vector3(0, y + 0.6, 0.6))
			elif kind == "tide_trident":  # 조가비와 산호 가지
				Kit.plate(r, g, Kit.pts([0, y - 1.8, 1.7, y - 0.9, 2.1, y + 0.8, 1.0, y + 1.4, 0, y + 1.8, -1.0, y + 1.4, -2.1, y + 0.8, -1.7, y - 0.9]), m["trim2"], 1.8, 0.4, 0.8)
				for s2: float in [-1.0, 1.0]:
					Kit.spike(r, g, Vector3(s2 * 3.2 * k * o, y + 2.0 * k, 0), Vector3(s2, 0.8, 0), 0.5, 2.0 * k, m["trim2"])
		"glaive":  # 언월도: 크게 휜 외날
			_rib(r, g, [0.7, y, 1.1 * k, y + 3 * k, 1.0 * k, y + 6.5 * k, -0.6 * k, y + 10 * k], [-0.9, y, -2.0 * k, y + 3 * k, -2.4 * k, y + 6.5 * k, -0.8 * k, y + 10 * k], b, true)
		"glaive_wide":  # 등에 가시 돋은 넓은 언월도
			_rib(r, g, [0.8, y - 0.4, 1.3 * k, y + 3 * k, 1.0 * k, y + 7 * k, -1.4 * k, y + 9.4 * k], [-1.0, y - 0.4, -3.6 * k, y + 3 * k, -3.4 * k, y + 7 * k, -1.6 * k, y + 9.4 * k], b, true)
			Kit.plate(r, g, Kit.pts([1.0 * k, y + 4.6 * k, 3.4 * k, y + 6.2 * k, 1.2 * k, y + 6.2 * k]), b, 1.0)
		"glaive_drake":  # 용 아가리에서 뻗은 날
			_rib(r, g, [0.9, y + 1.2, 1.4 * k, y + 4 * k, 0.6 * k, y + 7.4 * k, -1.6 * k, y + 10 * k], [-0.9, y + 1.2, -2.0 * k, y + 4 * k, -2.6 * k, y + 7.4 * k, -1.8 * k, y + 10 * k], b, true)
			Kit.pair(r, g, Kit.pts([0, y - 1.6, 1.8, y - 1.2, 2.5, y + 0.4, 2.0, y + 2.6, 1.3, y + 1.2, 0, y + 1.0]), t, 2.0)
			Kit.spike(r, g, Vector3(1.6, y - 0.8, 0), Vector3(1, -0.7, 0), 0.6, 2.4, t)
			Kit.ball(r, g, 0.5, m["gem"], Vector3(0.9, y + 0.4, 1.0))
		"glaive_hook":  # 짐승 잡는 갈고리 언월도
			_rib(r, g, [0.7, y, 1.0 * k, y + 4 * k, 0.4 * k, y + 8.6 * k], [-0.9, y, -2.4 * k, y + 4 * k, 0.2 * k, y + 8.6 * k], b, true)
			Kit.plate(r, g, Kit.pts([0.8, y + 0.6, 4.0 * k, y + 2.6 * k, 3.6 * k, y - 1.6, 2.8 * k, y + 0.6, 0.8, y - 0.8]), t, 1.2)
		"glaive_double":  # 위아래로 날이 둘
			_rib(r, g, [0.7, y + 1.6 * k, 0.8 * k, y + 6 * k, -0.4 * k, y + 9.8 * k], [-0.8, y + 1.6 * k, -2.6 * k, y + 5 * k, -0.6 * k, y + 9.8 * k], b, true)
			_rib(r, g, [-0.4, y + 1.2 * k, 0.4, y - 1.2 * k, -0.2, y - 5 * k], [0.5, y + 1.2 * k, 2.6 * k, y - 0.6 * k, 0.6 * k, y - 5 * k], m["trim2"], true)
		"halberd":
			Hafts.bit(r, g, "bit", y + 1.6 * k, k * 0.9, m)
			_rib(r, g, [0.6, y + 2.4 * k, 0.6 * k, y + 5 * k, 0, y + 9 * k], [-0.6, y + 2.4 * k, -0.6 * k, y + 5 * k, 0, y + 9 * k], b)
			Kit.plate(r, g, Kit.pts([0.6, y + 2.6 * k, 3.8 * k, y + 0.4 * k, 0.6, y + 0.6 * k]), b, 1.3)
			Kit.box(r, g, Vector3(2.0, 3.6 * k, 1.9), t, Vector3(0, y + 1.6 * k, 0))
		"halberd_beard":  # 수염처럼 늘어진 날
			Hafts.bit(r, g, "bearded", y + 2.2 * k, k * 1.05, m)
			_rib(r, g, [0.6, y + 3.4 * k, 0.7 * k, y + 6 * k, 0, y + 9 * k], [-0.6, y + 3.4 * k, -0.7 * k, y + 6 * k, 0, y + 9 * k], b)
			Kit.plate(r, g, Kit.pts([0.6, y + 3.4 * k, 2.4 * k, y + 5.0 * k, 3.4 * k, y + 1.4 * k, 1.6 * k, y + 2.0 * k, 0.6, y + 1.0 * k]), t, 1.4)
		"halberd_coil":  # 구리선이 감긴 도끼창
			Hafts.bit(r, g, "fan", y + 1.8 * k, k, m)
			_rib(r, g, [0.6, y + 2.0 * k, 0.5 * k, y + 6 * k, 0, y + 9 * k], [-0.6, y + 2.0 * k, -0.5 * k, y + 6 * k, 0, y + 9 * k], b)
			for i in 4:
				Kit.ring(r, g, Vector3(0, y - 0.6 + i * 1.3 * k, 0), 1.5, 0.6, m["trim2"], Vector3(14, 0, 0))
			Kit.ball(r, g, 1.0, m["glow"], Vector3(1.9 * k, y + 1.8 * k, 0))
		"halberd_saw":  # 살을 찢는 톱니
			_rib(r, g, [0.5, y, 0.5, y + 1.4 * k, 0.5, y + 1.5 * k, 0.5, y + 3 * k, 0.5, y + 3.1 * k, 0.5, y + 4.6 * k], [-3.0 * k, y - 1.4 * k, -4.8 * k, y + 1.4 * k, -3.0 * k, y + 1.5 * k, -4.6 * k, y + 3.4 * k, -2.8 * k, y + 3.4 * k, -3.6 * k, y + 5.6 * k], b, true)
			Kit.spike(r, g, Vector3(0, y + 3.4 * k, 0), Vector3.UP, 0.9, 5.0 * k, b)
		"halberd_will":  # 곧은 의지: 십자
			Hafts.bit(r, g, "tomb", y + 2 * k, k * 0.95, m)
			Hafts.bit(r, g, "tomb", y + 2 * k, k * 0.55, m, 1.0)
			_rib(r, g, [1.0, y + 3 * k, 0.9 * k, y + 6 * k, 0, y + 9.4 * k], [-1.0, y + 3 * k, -0.9 * k, y + 6 * k, 0, y + 9.4 * k], b)
			Kit.ball(r, g, 0.9, m["gem"], Vector3(0, y + 2 * k, 0.8))
		"halberd_watch":  # 지켜보는 눈
			Hafts.bit(r, g, "wingbit", y + 1.8 * k, k, m)
			Kit.plate(r, g, Kit.pts([0.6, y - 0.4, 3.4 * k, y + 0.6 * k, 5.0 * k, y + 5.0 * k, 3.2 * k, y + 3.4 * k, 2.6 * k, y + 4.8 * k, 1.6 * k, y + 3.0 * k, 0.6, y + 3.2 * k]), t, 1.1)
			_rib(r, g, [0.6, y + 3.4 * k, 0.6 * k, y + 6 * k, 0, y + 9 * k], [-0.6, y + 3.4 * k, -0.6 * k, y + 6 * k, 0, y + 9 * k], b)
			Kit.ball(r, g, 1.3 * k, m["gem"], Vector3(0, y + 1.6 * k, 0.3))
		"feathered":  # 잎 창끝 + 깃 묶음
			head(r, g, "leaf", y, k, m)
			for s: float in [-1.0, 1.0]:
				Kit.plate(r, g, Kit.pts([s * 0.6, y - 1.0, s * 2.6, y - 4.0, s * 1.6, y - 6.0, s * 0.7, y - 3.4]), m["cloth"], 0.6)
		_:  # leaf
			_rib(r, g, [0.7, y, 2.0 * k, y + 2.6 * k, 1.2 * k, y + 5 * k, 0, y + 7.6 * k], [-0.7, y, -2.0 * k, y + 2.6 * k, -1.2 * k, y + 5 * k, 0, y + 7.6 * k], b)


# ---------- 지팡이 머리 ----------

static func top(r: Node3D, g: Node3D, kind: String, y: float, m: Dictionary) -> void:
	var w: Material = m["wood"]
	var t: Material = m["trim"]
	match kind:
		"cap":  # 쇠 마개
			Kit.rod(r, g, y - 1.4, y + 0.6, 1.5, 1.6, t)
		"crook":  # 목자 지팡이
			Kit.bend(r, g, [[0, y - 1, 1.1], [0, y + 2.4, 1.1], [-1.0, y + 5.2, 1.05], [-3.4, y + 6.2, 1.0], [-5.2, y + 4.4, 0.9], [-4.6, y + 2.2, 0.8], [-3.0, y + 2.2, 0.55]], w)
			Kit.ball(r, g, 0.9, m["gem"], Vector3(-2.8, y + 4.0, 0))
		"fork":  # Y자 가지에 끼운 구슬
			for s: float in [-1.0, 1.0]:
				Kit.bend(r, g, [[0, y - 0.6, 1.1], [s * 2.0, y + 1.4, 0.95], [s * 2.6, y + 3.8, 0.75], [s * 1.6, y + 5.8, 0.3]], w)
			Kit.ball(r, g, 1.7, m["gem"], Vector3(0, y + 3.0, 0))
		"claw_orb":  # 구슬을 쥔 발톱
			Kit.ball(r, g, 1.9, m["gem"], Vector3(0, y + 2.6, 0))
			for i in 4:
				var n: Node3D = Hafts._node(g, 45.0 + 90.0 * i)
				Kit.bend(r, n, [[0.4, y - 0.6, 0.7], [2.2, y + 1.0, 0.65], [2.4, y + 3.2, 0.5], [1.0, y + 5.0, 0.15]], t)
		"root_cage":  # 뿌리가 감싼 빛
			Kit.ball(r, g, 1.7, m["glow"], Vector3(0, y + 3.2, 0))
			for i in 5:
				var n2: Node3D = Hafts._node(g, 72.0 * i)
				Kit.bend(r, n2, [[0.5, y - 0.8, 0.75], [2.5, y + 2.0, 0.65], [2.1, y + 4.6, 0.5], [0.2, y + 6.4, 0.3]], w)
		"skull":
			Kit.skull(r, g, Vector3(0, y + 2.2, 0), 2.1, m["bone"], m["hole"])
			Kit.rod(r, g, y - 1.4, y + 0.4, 1.3, 1.6, t)
		"horned_skull":  # 뿔 난 짐승 해골
			top(r, g, "skull", y, m)
			for s: float in [-1.0, 1.0]:
				Kit.bend(r, g, [[s * 1.6, y + 3.0, 0.8], [s * 3.8, y + 3.4, 0.7], [s * 4.8, y + 5.4, 0.5], [s * 4.0, y + 7.2, 0.15]], m["bone"])
		"antlers":
			for s: float in [-1.0, 1.0]:
				Kit.bend(r, g, [[0, y - 0.6, 1.0], [s * 2.4, y + 1.6, 0.8], [s * 3.4, y + 4.4, 0.6], [s * 2.6, y + 7.4, 0.2]], w)
				Kit.bend(r, g, [[s * 2.6, y + 2.0, 0.6], [s * 5.0, y + 3.6, 0.2]], w)
				Kit.bend(r, g, [[s * 3.3, y + 4.4, 0.5], [s * 5.2, y + 6.4, 0.15]], w)
			Kit.ball(r, g, 1.1, m["gem"], Vector3(0, y + 1.6, 0.4))
		"crystal":  # 큰 결정 하나와 곁가지
			Kit.gem(r, g, 1.9, m["gem"], Vector3(0, y + 3.8, 0), 2.0)
			for s: float in [-1.0, 1.0]:
				Kit.spike(r, g, Vector3(s * 0.9, y + 0.4, 0), Vector3(s * 0.7, 1, 0), 0.8, 3.8, m["gem"])
			Kit.rod(r, g, y - 1.4, y + 0.8, 1.2, 1.8, t, 0.0, 6)
		"ice_bloom":  # 얼음 가시 꽃
			for i in 7:
				var a := lerpf(-1.3, 1.3, i / 6.0)
				Kit.spike(r, g, Vector3(0, y + 0.6, 0), Vector3(sin(a), cos(a), 0.25 if i % 2 == 0 else -0.25), 0.9, 6.4 - absf(a) * 2.2, m["gem"])
			Kit.rod(r, g, y - 1.4, y + 1.0, 1.2, 1.7, t, 0.0, 6)
		"sun":
			Kit.ball(r, g, 1.7, m["glow"], Vector3(0, y + 3.6, 0), Vector3(1, 1, 0.7))
			Kit.ring(r, g, Vector3(0, y + 3.6, 0), 2.6, 0.9, t)
			for i in 8:
				var a2 := TAU * i / 8.0
				Kit.spike(r, g, Vector3(sin(a2) * 2.7, y + 3.6 + cos(a2) * 2.7, 0), Vector3(sin(a2), cos(a2), 0), 0.75, 2.4 if i % 2 == 0 else 1.4, t)
		"torch":  # 꺼지지 않는 불
			Kit.rod(r, g, y - 1.0, y + 1.4, 1.2, 2.3, t, 0.0, 6)
			for e: Array in [[0.0, 0.0, 6.0, 1.4], [-1.0, 0.3, 4.2, 1.0], [1.1, -0.3, 4.6, 1.0]]:
				Kit.spike(r, g, Vector3(e[0], y + 1.0, e[1]), Vector3(e[0] * 0.2, 1, 0), e[3], e[2], m["glow"])
			for i in 4:
				var n3: Node3D = Hafts._node(g, 90.0 * i)
				Kit.bend(r, n3, [[2.0, y + 1.2, 0.5], [2.9, y + 3.4, 0.4], [2.0, y + 5.2, 0.15]], t)
		"moon":
			Kit.plate(r, g, Kit.pts([1.4, y + 7.6, -1.6, y + 7.2, -3.6, y + 5.0, -3.6, y + 2.6, -1.6, y + 0.6, 1.4, y + 0.0, -0.4, y + 1.8, -1.2, y + 3.8, -0.4, y + 5.8]), t, 1.3)
			Kit.gem(r, g, 1.1, m["gem"], Vector3(1.0, y + 3.8, 0), 1.6)
		"drake":  # 새끼 용이 똬리를 틀었다
			Kit.bend(r, g, [[0.9, y - 5.0, 0.4], [-1.4, y - 3.2, 0.7], [1.4, y - 1.2, 0.9], [-1.4, y + 0.8, 1.1], [0.6, y + 3.0, 1.2], [-0.6, y + 5.0, 1.0], [-2.8, y + 5.4, 0.8], [-4.4, y + 4.6, 0.4]], t)
			Kit.pair(r, g, Kit.pts([0.6, y + 2.4, 2.4, y + 5.4, 5.4, y + 6.4, 4.2, y + 4.4, 4.6, y + 3.0, 3.0, y + 3.0, 2.8, y + 1.6]), m["trim2"], 0.7)
			Kit.ball(r, g, 0.45, m["gem"], Vector3(-2.6, y + 5.8, 0.6))
		"bells":  # 가로대에 매단 종
			Kit.box(r, g, Vector3(7.6, 1.0, 1.2), w, Vector3(0, y + 3.2, 0))
			Kit.rod(r, g, y - 1, y + 4.6, 1.1, 0.9, w)
			for s: float in [-1.0, 1.0]:
				Kit.rod(r, g, y - 0.4, y + 2.2, 1.35, 0.55, t, s * 2.8)
				Kit.ball(r, g, 0.45, m["dark"], Vector3(s * 2.8, y - 0.6, 0))
		"lantern":
			Kit.bend(r, g, [[0, y - 1, 1.0], [0, y + 4.0, 0.9], [-1.6, y + 5.8, 0.8], [-3.4, y + 5.4, 0.6]], w)
			Kit.ball(r, g, 1.2, m["glow"], Vector3(-3.4, y + 2.4, 0))
			Kit.rod(r, g, y + 3.4, y + 4.8, 1.7, 0.4, t, -3.4, 6)
			Kit.rod(r, g, y + 0.6, y + 1.2, 1.5, 1.6, t, -3.4, 6)
			for x: float in [-1.4, 1.4]:
				Kit.box(r, g, Vector3(0.45, 2.6, 0.45), t, Vector3(-3.4 + x, y + 2.3, 0))
		"vine":  # 새순 돋은 가지
			Kit.bend(r, g, [[0, y - 1, 1.1], [-0.9, y + 1.8, 1.0], [0.4, y + 4.2, 0.8], [-0.4, y + 7.0, 0.3]], w)
			for e2: Array in [[-0.9, 1.6, -1], [0.3, 3.6, 1], [-0.2, 5.4, -1], [0.0, 0.0, 1]]:
				var s2: float = e2[2]
				Kit.plate(r, g, Kit.moved(Kit.pts([0, 0, 1.6, 0.4, 3.6, 2.4, 1.4, 2.0]), Vector2(e2[0], y + e2[1]), 1.0, s2 < 0), m["cloth"], 0.6)
		"snare":  # 서로 얽힌 가시 가지
			for s: float in [-1.0, 1.0]:
				Kit.bend(r, g, [[0, y - 2, 0.9], [s * 2.2, y + 0.8, 0.8], [-s * 1.4, y + 3.4, 0.7], [s * 1.8, y + 5.8, 0.5], [s * 0.4, y + 7.4, 0.15]], w)
				Kit.spike(r, g, Vector3(s * 1.9, y + 1.0, 0), Vector3(s, 0.4, 0), 0.45, 2.0, w)
				Kit.spike(r, g, Vector3(s * 1.6, y + 5.4, 0), Vector3(s, 0.2, 0), 0.4, 1.7, w)
		"cloud":  # 비구름: 뭉게뭉게 + 물방울
			for e3: Array in [[-2.0, 3.6, 1.8], [0.2, 4.6, 2.2], [2.3, 3.7, 1.7]]:
				Kit.ball(r, g, e3[2], m["cloth"], Vector3(e3[0], y + e3[1], 0), Vector3(1, 0.85, 0.8))
			for x2: float in [-2.2, 2.2]:
				Kit.gem(r, g, 0.6, m["gem"], Vector3(x2, y + 1.0, 0), 1.7)
			Kit.rod(r, g, y - 1.2, y + 2.6, 1.2, 1.2, t)
		"drum":  # 우레: 북 고리
			Kit.ring(r, g, Vector3(0, y + 3.8, 0), 3.4, 1.0, t)
			for i in 6:
				var a3 := TAU * i / 6.0
				Kit.ball(r, g, 0.95, m["trim2"], Vector3(sin(a3) * 3.4, y + 3.8 + cos(a3) * 3.4, 0))
			Kit.plate(r, g, Kit.pts([-0.6, y + 6.2, 1.4, y + 6.2, 0.4, y + 4.4, 1.4, y + 4.2, -0.8, y + 1.2, -0.2, y + 3.4, -1.2, y + 3.6]), m["glow"], 0.9)
		"broken":  # 부러진 서약: 갈라진 끝을 끈으로 동여맴
			Kit.plate(r, g, Kit.pts([-1.1, y - 1, 1.1, y - 1, 1.3, y + 2.4, 0.5, y + 1.6, 0.2, y + 5.0, -0.5, y + 2.6, -1.2, y + 3.6]), w, 1.8)
			Kit.wraps(r, g, y - 3.4, y - 0.4, 1.5, 3, m["cloth"])
			Kit.plate(r, g, Kit.pts([-1.0, y - 2.4, -3.4, y - 4.6, -2.8, y - 6.6, -1.6, y - 4.0]), m["cloth"], 0.6)
		"grave_lamp":  # 무덤 창살 안의 넋
			top(r, g, "censer", y, m)
		"censer":
			Kit.ball(r, g, 1.6, m["glow"], Vector3(0, y + 2.6, 0))
			Kit.rod(r, g, y - 0.6, y + 0.8, 1.2, 2.2, t, 0.0, 6)
			for i in 6:
				var a4 := TAU * i / 6.0
				Kit.box(r, g, Vector3(0.6, 3.6, 0.6), t, Vector3(cos(a4) * 2.0, y + 2.4, sin(a4) * 2.0))
			Kit.rod(r, g, y + 4.2, y + 6.8, 2.4, 0.2, t, 0.0, 6)
		"spirits":  # 넋 셋이 맴돈다
			Kit.gem(r, g, 1.3, m["gem"], Vector3(0, y + 2.0, 0), 1.6)
			for i in 3:
				var a5 := TAU * i / 3.0 + 0.5
				Kit.ball(r, g, 0.95, m["glow"], Vector3(sin(a5) * 3.0, y + 3.6 + cos(a5) * 2.4, 0))
				Kit.spike(r, g, Vector3(sin(a5) * 3.0, y + 3.6 + cos(a5) * 2.4, 0), Vector3(cos(a5), -sin(a5), 0), 0.7, 2.2, m["glow"])
			Kit.ring(r, g, Vector3(0, y + 3.6, 0), 2.9, 0.4, t, Vector3(70, 0, 0))
		"reaper":  # 영혼 낫
			Kit.ribbon(r, g, Kit.pts([0.8, y - 0.4, 1.0, y + 2.6, -1.6, y + 5.0, -4.8, y + 5.4, -7.6, y + 3.2]), Kit.pts([-0.8, y - 0.4, -1.0, y + 1.4, -2.2, y + 2.8, -4.8, y + 3.6, -7.7, y + 3.0]), m["blade"], 1.2, 0.0, true)
			Kit.skull(r, g, Vector3(0.6, y + 1.6, 0.3), 1.4, m["bone"], m["hole"])
		"orrery":  # 천구의: 엇갈린 고리와 구슬
			Kit.ball(r, g, 1.4, m["glow"], Vector3(0, y + 4.0, 0))
			Kit.ring(r, g, Vector3(0, y + 4.0, 0), 3.4, 0.7, t, Vector3(90, 0, 0))
			Kit.ring(r, g, Vector3(0, y + 4.0, 0), 2.6, 0.6, m["trim2"], Vector3(25, 0, 20))
			for a6: float in [0.7, 2.9, 4.8]:
				Kit.ball(r, g, 0.7, m["gem"], Vector3(sin(a6) * 3.4, y + 4.0 + cos(a6) * 3.4, 0))
		"prism":  # 삼각 유리 — 색이 셋으로 갈라진다
			Kit.plate(r, g, Kit.pts([-3.2, y + 0.8, 3.2, y + 0.8, 0, y + 6.6]), m["gem"], 2.2, 0.0, 0.9)
			Kit.plate(r, g, Kit.pts([-1.3, y + 1.9, 1.3, y + 1.9, 0, y + 4.4]), m["glow"], 2.5)
			Kit.ribbon(r, g, Kit.pts([-3.9, y + 0.2, 0, y + 7.6, 3.9, y + 0.2]), Kit.pts([-3.1, y + 0.6, 0, y + 6.5, 3.1, y + 0.6]), t, 1.4)
			Kit.seg(r, g, Vector3(-6.0, y + 1.6, 0), Vector3(-1.8, y + 3.4, 0), 0.3, 0.3, m["glow"])  # 들어가는 흰 빛 → 갈라져 나가는 세 빛
			for e4: Array in [[5.6, "gem2"], [3.6, "gem3"], [1.6, "gem4"]]:
				Kit.seg(r, g, Vector3(1.5, y + 3.2, 0), Vector3(6.2, y + e4[0], 0), 0.25, 0.75, m.get(e4[1], m["gem"]))
		"ram":  # 두드리는 쇠머리
			Kit.box(r, g, Vector3(4.2, 5.0, 4.2), m["blade"], Vector3(0, y + 1.6, 0))
			for yy: float in [-0.4, 3.6]:
				Kit.box(r, g, Vector3(4.9, 0.9, 4.9), t, Vector3(0, y + yy, 0))
			for z: float in [-1.0, 1.0]:
				Kit.ball(r, g, 0.9, m["gem"], Vector3(0, y + 1.6, z * 2.1), Vector3(1, 1, 0.5))
		"abacus":  # 조합장의 주판: 네모 틀에 셈알 세 줄
			for x3: float in [-2.8, 2.8]:
				Kit.box(r, g, Vector3(0.9, 7.0, 1.3), t, Vector3(x3, y + 3.2, 0))
			for y3: float in [0.0, 6.6]:
				Kit.box(r, g, Vector3(6.6, 0.9, 1.5), t, Vector3(0, y + y3, 0))
			for i in 3:
				Kit.box(r, g, Vector3(5.0, 0.35, 0.5), m["dark"], Vector3(0, y + 1.5 + i * 1.75, 0))
				for k in 3:
					Kit.ball(r, g, 0.75, m["gem"] if (i + k) % 3 == 0 else m["trim2"], Vector3([-1.8, -0.5, 1.7][k] * (1 if i != 1 else -1), y + 1.5 + i * 1.75, 0))
		"tear":  # 슬픔: 고리에 맺힌 눈물
			Kit.ring(r, g, Vector3(0, y + 3.4, 0), 2.8, 0.9, t)
			Kit.gem(r, g, 1.4, m["gem"], Vector3(0, y + 3.0, 0), 1.9)
			for s: float in [-1.0, 1.0]:
				Kit.bend(r, g, [[s * 2.7, y + 3.6, 0.45], [s * 3.8, y + 1.4, 0.4], [s * 3.4, y - 1.4, 0.15]], t)
		"tyrant":  # 폭군의 관을 꿴 지팡이
			Kit.rod(r, g, y + 0.4, y + 2.4, 2.2, 2.6, t, 0.0, 8)
			for i in 6:
				var a7 := TAU * i / 6.0
				Kit.spike(r, g, Vector3(cos(a7) * 2.3, y + 2.2, sin(a7) * 2.3), Vector3(cos(a7) * 0.2, 1, sin(a7) * 0.2), 0.8, 2.8, t)
			Kit.spike(r, g, Vector3(0, y + 1.0, 0), Vector3.UP, 1.0, 7.2, m["blade"])
		"gnawed":  # 거인이 씹다 버린 통나무
			Kit.rod(r, g, y - 5.0, y + 2.6, 1.6, 2.4, w, 0.0, 7)
			for d: Vector3 in [Vector3(-0.8, 1, 0), Vector3(0.6, 1, 0.4), Vector3(0.1, 1, -0.6)]:
				Kit.spike(r, g, Vector3(d.x * 1.4, y + 2.0, d.z), d, 0.9, 3.2, w)
			for i in 3:
				Kit.box(r, g, Vector3(1.4, 0.7, 5.0), m["dark"], Vector3(-1.9, y - 2.6 + i * 1.9, 0), Vector3(0, 0, 24))
		"book":  # 중얼대는 마법사: 묶어 둔 책장
			Kit.plate(r, g, Kit.pts([0, y + 1.2, 3.8, y + 2.0, 3.8, y + 6.2, 0, y + 5.4, -3.8, y + 6.2, -3.8, y + 2.0]), m["cloth"], 1.2)
			Kit.box(r, g, Vector3(0.9, 4.6, 1.8), m["grip"], Vector3(0, y + 3.2, 0))
			Kit.rod(r, g, y - 1.2, y + 1.6, 1.3, 1.3, t)
		"arch":  # 마력의 문: 겹친 아치
			for i in 3:
				var h := 7.4 - i * 1.9
				var x3 := 3.4 - i * 1.05
				Kit.ribbon(r, g, Kit.pts([-x3, y, -x3, y + h * 0.55, 0, y + h, x3, y + h * 0.55, x3, y]), Kit.pts([-x3 + 0.7, y, -x3 + 0.7, y + h * 0.5, 0, y + h - 1.1, x3 - 0.7, y + h * 0.5, x3 - 0.7, y]), t if i != 1 else m["glow"], 1.0)
			Kit.gem(r, g, 0.9, m["gem"], Vector3(0, y + 1.6, 0), 1.6)
		"halo":  # 축복: 후광 고리와 날개
			Kit.ring(r, g, Vector3(0, y + 4.6, 0), 2.3, 0.8, t)
			Kit.pair(r, g, Kit.pts([0.5, y - 0.6, 2.4, y + 0.4, 4.4, y + 3.6, 2.8, y + 2.8, 2.4, y + 3.8, 1.4, y + 2.0, 0.5, y + 1.8]), t, 1.0)
			Kit.ball(r, g, 0.9, m["gem"], Vector3(0, y + 4.6, 0))
		"null":  # 주문 끊는 갈라진 쇠고리
			Kit.ribbon(r, g, Kit.pts([1.2, y + 0.2, 3.6, y + 2.0, 3.8, y + 5.0, 1.4, y + 7.2]), Kit.pts([1.0, y + 1.6, 2.2, y + 2.8, 2.3, y + 4.6, 1.0, y + 5.6]), t, 1.3)
			Kit.ribbon(r, g, Kit.pts([-1.2, y + 0.2, -3.6, y + 2.0, -3.8, y + 5.0, -1.4, y + 7.2]), Kit.pts([-1.0, y + 1.6, -2.2, y + 2.8, -2.3, y + 4.6, -1.0, y + 5.6]), t, 1.3)
			Kit.box(r, g, Vector3(0.9, 9.0, 0.9), m["blade"], Vector3(0, y + 3.4, 0), Vector3(0, 0, 38))
		_:
			top(r, g, "cap", y, m)

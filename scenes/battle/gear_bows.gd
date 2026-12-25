extends RefCounted
## 활·쇠뇌 모형(2026-12-25). 활 좌표는 doll_bow(+y 위 끝, +z 배) — 시위가 걸리는 끝은 늘 (0, ±L/2, -belly)로 같다(당기기 동작 그대로).
## 쇠뇌는 +y가 앞, 활대가 x. 값 이름은 gear_designs.json의 limb(활대)·prod(쇠뇌 활대)·stock(몸통).

const Kit := preload("res://scenes/battle/gear_kit.gd")

## 활대 옆모습: 줌통 → 끝, [높이 0~1, 뒤로 물러남(belly 배수), 굵기]. 마지막 점은 (1, 1) 근처 — 시위 고리
const LIMB := {
	"self": [[0, 0, 1.1], [0.35, 0.14, 1.05], [0.7, 0.5, 0.9], [1, 1, 0.6]],
	"recurve": [[0, 0, 1.1], [0.25, 0.08, 1.1], [0.55, 0.42, 1.0], [0.8, 0.92, 0.9], [0.93, 1.1, 0.8], [1, 1, 0.75], [1.08, 0.62, 0.6]],
	"horn": [[0, 0.15, 1.1], [0.2, -0.12, 1.25], [0.5, 0.25, 1.15], [0.82, 1.0, 1.0], [1, 1, 0.8], [1.13, 0.4, 0.3]],
	"angular": [[0, 0.3, 1.0], [0.38, -0.22, 1.1], [0.44, -0.14, 1.1], [1, 1, 0.7]],
	"branch": [[0, 0, 1.1], [0.24, 0.18, 1.0], [0.42, 0.1, 1.05], [0.68, 0.6, 0.9], [0.84, 0.66, 0.8], [1, 1, 0.6]],
	"bone": [[0, 0, 0.9], [0.3, 0.08, 1.3], [0.36, 0.15, 0.85], [0.64, 0.45, 1.2], [0.7, 0.55, 0.8], [1, 1, 0.9]],
	"wing": [[0, 0, 1.1], [0.4, 0.05, 1.2], [0.75, 0.5, 1.0], [1, 1, 0.7]],
	"blade": [[0, 0, 1.1], [0.4, 0.12, 1.1], [0.75, 0.5, 0.9], [1, 1, 0.7]],
	"sinew": [[0, 0, 1.5], [0.25, 0.02, 1.7], [0.6, 0.35, 1.4], [0.88, 0.92, 1.1], [1, 1, 0.9], [1.06, 0.75, 0.8]],
	"star": [[0, 0.2, 1.1], [0.2, -0.12, 1.1], [0.5, 0.1, 1.05], [0.8, 0.75, 0.9], [1, 1, 0.7], [1.1, 0.65, 0.35]],
	"withered": [[0, 0.15, 1.0], [0.2, 0.0, 1.15], [0.33, 0.24, 0.85], [0.55, 0.22, 1.0], [0.78, 0.75, 0.75], [1, 1, 0.5]],
}


## 활대. g 아래에 z-y 면 마디를 하나 두고 그린다(마디 x = 배 쪽 +z)
static func limbs(r: Node3D, g: Node3D, kind: String, L: float, belly: float, m: Dictionary) -> void:
	var n := Node3D.new()
	n.rotation_degrees.y = -90
	g.add_child(n)
	var path: Array = LIMB.get(kind, LIMB["self"])
	var mt: Material = m["bone"] if kind == "bone" else m["wood"]
	for s: float in [1.0, -1.0]:
		var p := []
		for e: Array in path:
			p.append([-float(e[1]) * belly, s * float(e[0]) * L * 0.5, float(e[2])])
		Kit.bend(r, n, p, mt)
		var end := Vector3(-belly, s * L * 0.5, 0)
		match kind:
			"self":
				Kit.ball(r, n, 0.95, m["trim"], end)
			"recurve":
				_band(r, n, path, s, 0.5, L, belly, 1.45, m["trim"])
				_band(r, n, path, s, 0.62, L, belly, 1.4, m["trim"])
			"horn":
				_band(r, n, path, s, 0.36, L, belly, 1.6, m["trim"])
				Kit.spike(r, n, Vector3(-belly * 0.55, s * L * 0.55, 0), Vector3(1, s * 0.6, 0), 0.8, 2.6, m["bone"])
			"angular":
				_band(r, n, path, s, 0.4, L, belly, 1.7, m["trim"])
			"branch":
				for e2: Array in [[0.24, 0.3, 2.6], [0.42, -0.1, 2.2], [0.68, 0.6, 2.4]]:
					Kit.spike(r, n, Vector3(_x(path, float(e2[0])) * belly, s * L * 0.5 * float(e2[0]), 0), Vector3(1, s * 0.9, 0), 0.7, e2[2], m["wood"])
				Kit.plate(r, n, Kit.moved(Kit.pts([0, 0, 1.6, 0.2, 3.0, 1.6, 1.2, 1.4]), Vector2(-belly * 0.4, s * L * 0.34), 1.0), m["cloth"], 0.7)
			"bone":
				Kit.ball(r, n, 1.2, m["bone"], end)
			"wing":  # 활대에서 앞으로 펼친 깃
				for k in 4:
					var y0 := L * (0.1 + k * 0.085)
					var x0 := _x(path, y0 / (L * 0.5)) * belly
					Kit.plate(r, n, Kit.pts([x0, s * y0, x0 + 4.8 - k * 0.8, s * (y0 + 2.4), x0 + 2.6 - k * 0.4, s * (y0 + 2.6), x0 - 1.0, s * (y0 + 2.4)]), m["trim"], 0.9)
			"blade":  # 끝이 칼날인 활
				Kit.ribbon(r, n, Kit.pts([-belly * 0.35, s * L * 0.3, -belly * 0.4, s * L * 0.42, belly * 0.3, s * L * 0.6]), Kit.pts([0.6, s * L * 0.26, 1.6, s * L * 0.42, belly * 0.35, s * L * 0.6]), m["blade"], 1.1, 0.0, true)
			"sinew":
				for t: float in [0.3, 0.5, 0.7]:
					_band(r, n, path, s, t, L, belly, 1.95, m["cloth"])
				Kit.ball(r, n, 1.4, m["bone"], end)
			"star":  # 별 고리가 활대를 문다
				Kit.ring(r, n, Vector3(belly * 0.25, s * L * 0.14, 0), 1.9, 0.7, m["trim"])
				Kit.gem(r, n, 0.9, m["gem"], Vector3(belly * 0.25, s * L * 0.14, 0), 1.4)
				Kit.plate(r, n, Kit.pts([-belly * 0.3, s * L * 0.33, 2.6, s * L * 0.46, -belly * 0.6, s * L * 0.42]), m["trim"], 0.9)
			"withered":
				Kit.spike(r, n, Vector3(_x(path, 0.34) * belly, s * L * 0.17, 0), Vector3(1, s * 0.5, 0), 0.6, 2.6, m["wood"])
				Kit.ball(r, n, 1.1, m["glow"], Vector3(_x(path, 0.55) * belly, s * L * 0.275, 0))
	match str(m.get("riser", "")):
		"gem":
			Kit.gem(r, n, 1.3, m["gem"], Vector3(1.4, 0, 0), 1.3)
		"sight":  # 겨눔 고리
			Kit.ring(r, n, Vector3(2.0, 3.0, 0), 1.3, 0.5, m["trim"])
		"skull":
			Kit.skull(r, n, Vector3(1.2, 0, 0), 1.6, m["bone"], m["hole"])
		"sun":
			for k2 in 5:
				var a := lerpf(-1.1, 1.1, k2 / 4.0)
				Kit.spike(r, n, Vector3(1.0, 0, 0), Vector3(cos(a), sin(a), 0), 0.7, 4.2 if k2 % 2 == 0 else 2.8, m["trim"])
			Kit.ball(r, n, 1.4, m["glow"], Vector3(1.2, 0, 0))
		"fur":
			Kit.wraps(r, n, -3.4, 3.4, 1.9, 4, m["cloth"])


## 활대의 자리 t(0 줌통 ~ 1 끝)에서 옆 밀림(배수, 배 쪽 +)
static func _x(path: Array, t: float) -> float:
	for i in path.size() - 1:
		if t <= float(path[i + 1][0]):
			return -lerpf(path[i][1], path[i + 1][1], (t - float(path[i][0])) / maxf(float(path[i + 1][0]) - float(path[i][0]), 0.01))
	return -1.0


## 활대를 감은 띠
static func _band(r: Node3D, n: Node3D, path: Array, s: float, t: float, L: float, belly: float, rad: float, mt: Material) -> void:
	var a := Vector3(_x(path, t - 0.03) * belly, s * (t - 0.03) * L * 0.5, 0)
	var b := Vector3(_x(path, t + 0.03) * belly, s * (t + 0.03) * L * 0.5, 0)
	Kit.seg(r, n, a, b, rad, rad, mt)


## 쇠뇌. L = 온 길이, kind_p = 활대, kind_s = 몸통
static func crossbow(r: Node3D, g: Node3D, kind_p: String, kind_s: String, L: float, m: Dictionary) -> void:
	var w: Material = m["wood"]
	var t: Material = m["trim"]
	var y1 := L * 0.68  # 앞 끝
	var y0 := -L * 0.12
	match kind_s:
		"rifle":  # 어깨받침이 벌어진 사냥 쇠뇌
			Kit.box(r, g, Vector3(1.9, y1 - y0, 2.0), w, Vector3(0, (y0 + y1) * 0.5, 0))
			Kit.plate(r, g, Kit.pts([-1.0, y0 + 2.0, 1.0, y0 + 2.0, 2.4, y0 - 3.6, -2.4, y0 - 3.6]), w, 1.8)
			Kit.box(r, g, Vector3(4.9, 0.9, 2.1), t, Vector3(0, y0 - 3.8, 0))
		"engine":  # 태엽통이 달린 기관 쇠뇌
			Kit.box(r, g, Vector3(2.2, y1 - y0, 2.4), w, Vector3(0, (y0 + y1) * 0.5, 0))
			Kit.box(r, g, Vector3(4.0, L * 0.26, 3.2), t, Vector3(0, L * 0.2, 0))
			for s: float in [-1.0, 1.0]:
				Kit.ring(r, g, Vector3(s * 2.9, L * 0.2, 0.4), 1.6, 0.9, m["trim2"])
				Kit.ball(r, g, 0.8, m["glow"], Vector3(s * 2.9, L * 0.2, 0.4))
			Kit.box(r, g, Vector3(1.2, L * 0.2, 0.6), m["glow"], Vector3(0, L * 0.2, 1.7))
		"coffin":  # 관 뚜껑 같은 몸통
			Kit.plate(r, g, Kit.pts([-1.1, y1, 1.1, y1, 2.6, L * 0.3, 1.5, y0 - 1.6, -1.5, y0 - 1.6, -2.6, L * 0.3]), w, 2.2, 0.0, 0.3)
			Kit.box(r, g, Vector3(0.7, L * 0.34, 0.5), t, Vector3(0, L * 0.26, 1.3))
			Kit.box(r, g, Vector3(2.2, 0.7, 0.5), t, Vector3(0, L * 0.32, 1.3))
		"spine":  # 등뼈로 이은 몸통
			for i in 7:
				Kit.ball(r, g, 1.35 - i * 0.05, m["bone"], Vector3(0, lerpf(y0, y1, i / 6.0), 0), Vector3(1.1, 0.9, 1))
			Kit.rod(r, g, y0, y1, 0.8, 0.8, w)
		"grip":  # 손쇠뇌: 짧은 몸통 + 굽은 손잡이
			Kit.box(r, g, Vector3(1.7, y1 - L * 0.1, 1.8), w, Vector3(0, (y1 + L * 0.1) * 0.5, 0))
			Kit.plate(r, g, Kit.pts([-0.9, L * 0.16, 0.9, L * 0.16, 2.0, -L * 0.14, 0.4, -L * 0.18]), m["grip"], 1.5)
		_:
			Kit.box(r, g, Vector3(1.8, y1 - y0, 2.0), w, Vector3(0, (y0 + y1) * 0.5, 0))
			Kit.box(r, g, Vector3(2.6, L * 0.16, 2.2), w, Vector3(0, y0, 0))
	Kit.box(r, g, Vector3(2.4, 1.2, 2.3), t, Vector3(0, L * 0.6, 0))  # 활대를 문 쇠
	Kit.box(r, g, Vector3(0.6, L * 0.34, 0.6), m["blade"], Vector3(0, L * 0.5, 1.2))  # 얹은 화살
	var hw := L * 0.42  # 활대 반 길이
	var y := L * 0.6
	var tip := Vector2(hw, y - L * 0.13)
	match kind_p:
		"steel":  # 강철 활대: 넓은 띠
			Kit.pair(r, g, Kit.pts([0, y - 0.8, hw * 0.6, y - 1.1, hw, tip.y - 0.4, hw + 0.5, tip.y + 0.6, hw * 0.6, y + 0.9, 0, y + 1.1]), m["blade"], 1.4)
		"horned":  # 뿔 활대
			for s: float in [-1.0, 1.0]:
				Kit.bend(r, g, [[0, y, 1.3], [s * hw * 0.5, y + 1.2, 1.2], [s * hw, tip.y, 0.9], [s * (hw + 1.8), tip.y + 2.6, 0.2]], m["bone"])
		"bat":  # 박쥐 날개 활대
			Kit.pair(r, g, Kit.pts([0, y + 1.2, hw * 0.5, y + 2.4, hw + 1.2, y + 1.0, hw, tip.y, hw * 0.75, tip.y + 1.2, hw * 0.5, tip.y - 0.2, hw * 0.3, y - 0.9, 0, y - 0.6]), t, 1.0)
		"double":  # 겹 활대
			for d: float in [0.0, 3.2]:
				Kit.pair(r, g, Kit.pts([0, y - 0.6 - d, hw * 0.6, y - 0.9 - d, hw - d * 0.3, tip.y - 0.3 - d * 0.4, hw - d * 0.3, tip.y + 0.6 - d * 0.4, hw * 0.6, y + 0.5 - d, 0, y + 0.7 - d]), m["blade"] if d == 0.0 else t, 1.2)
		"rays":  # 빛살 활대
			Kit.pair(r, g, Kit.pts([0, y - 0.7, hw * 0.6, y - 0.7, hw, tip.y - 0.2, hw + 0.4, tip.y + 0.7, hw * 0.6, y + 0.8, 0, y + 0.9]), t, 1.3)
			for i2 in 5:
				var a2 := lerpf(-1.0, 1.0, i2 / 4.0)
				Kit.spike(r, g, Vector3(a2 * 2.4, y + 0.6, 0), Vector3(a2, 1, 0), 0.7, 3.6 if i2 % 2 == 0 else 2.4, t)
		"claw":  # 갈고리 활대
			Kit.pair(r, g, Kit.pts([0, y - 0.7, hw * 0.55, y - 0.4, hw, tip.y - 0.4, hw + 1.4, tip.y + 2.4, hw * 0.8, y + 0.4, hw * 0.6, y + 2.2, hw * 0.4, y + 0.9, 0, y + 0.9]), m["blade"], 1.3)
		_:
			for s2: float in [-1.0, 1.0]:
				Kit.bend(r, g, [[0, y, 1.1], [s2 * hw * 0.55, y - 0.4, 1.0], [s2 * hw, tip.y, 0.75]], w)
	var sm: Material = r._mat(Color(0.86, 0.82, 0.74), 4)
	var catch := Vector3(0, L * 0.34, 0.6)
	for s3: float in [-1.0, 1.0]:
		Kit.seg(r, g, Vector3(s3 * tip.x, tip.y, 0), catch, 0.32, 0.32, sm)

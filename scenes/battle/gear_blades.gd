extends RefCounted
## 칼 모형(2026-12-25): 날 윤곽·코등이·자루 끝. 값 이름은 data/rules/gear_designs.json의 blade·guard·pommel.
## 무기 좌표: +y 칼끝, 원점 = 쥔 손, 날(베는 쪽) = -x(오른손 바깥). 날은 y 1.9에서 시작한다.

const Kit := preload("res://scenes/battle/gear_kit.gd")
const BASE_Y := 1.9

## 날 윤곽: [자리 0~1, 칼등 쪽, 날 쪽(반 너비 배수), 가운데 밀림(반 너비 배수)]
const PROFILE := {
	"straight": [[0, -1, 1], [0.86, -0.88, 0.88], [1, 0, 0]],
	"taper": [[0, -1.35, 1.35], [0.12, -1.2, 1.2], [0.6, -0.8, 0.8], [1, 0, 0]],
	"leaf": [[0, -0.75, 0.75], [0.2, -0.7, 0.7], [0.58, -1.4, 1.4], [0.82, -0.95, 0.95], [1, 0, 0]],
	"broad": [[0, -1.35, 1.35], [0.82, -1.25, 1.25], [1, 0, 0]],
	"falchion": [[0, -0.8, 0.8], [0.45, -0.85, 1.05], [0.74, -0.9, 1.9], [0.86, -0.4, 1.8], [1, 0.9, 1.0]],
	"cleaver": [[0, -0.9, 0.7], [0.12, -1.0, 1.7], [0.9, -1.0, 1.9], [1, -0.8, 1.2]],
	"needle": [[0, -0.9, 0.9], [0.1, -0.6, 0.6], [0.9, -0.42, 0.42], [1, 0, 0]],
	"flamberge": [[0, -1, 1], [0.1, -0.7, 1.35], [0.22, -1.35, 0.7], [0.34, -0.7, 1.35], [0.46, -1.35, 0.7], [0.58, -0.65, 1.25], [0.7, -1.2, 0.6], [0.82, -0.5, 1.0], [1, 0, 0]],
	"kris": [[0, -1.7, 1.1], [0.12, -1.2, 1.0], [0.26, -0.3, 1.5], [0.42, -1.5, 0.3], [0.58, -0.2, 1.4], [0.74, -1.2, 0.3], [0.88, -0.2, 0.8], [1, 0, 0]],
	"saw": [[0, -1, 0.9], [0.1, -1, 0.9], [0.12, -1, 1.8], [0.24, -1, 0.9], [0.26, -1, 1.8], [0.38, -1, 0.9], [0.4, -1, 1.8], [0.52, -1, 0.9], [0.54, -1, 1.8], [0.66, -1, 0.9], [0.68, -0.95, 1.7], [0.82, -0.8, 0.8], [1, 0, 0]],
	"executioner": [[0, -1.15, 1.15], [0.94, -1.25, 1.25], [1, -1.05, 1.05]],
	"shard": [[0, -0.7, 0.9], [0.18, -1.5, 0.9], [0.24, -0.9, 1.0], [0.42, -0.9, 1.7], [0.5, -1.0, 1.0], [0.68, -1.5, 0.8], [0.76, -0.8, 0.8], [1, 0.1, 0.1]],
	"fang": [[0, -1.5, 1.5, 0], [0.3, -1.3, 1.2, -0.3], [0.6, -1.0, 0.8, -0.3], [0.85, -0.55, 0.35, 0.3], [1, 0, 0, 1.0]],
	"khopesh": [[0, -0.7, 0.7, 0], [0.34, -0.7, 0.7, 0], [0.48, -0.8, 0.9, -1.6], [0.66, -0.9, 1.1, -1.9], [0.84, -0.8, 0.9, -0.8], [0.95, -0.5, 0.5, 0.8], [1, -0.1, 0.1, 1.6]],
	"thorn": [[0, -0.9, 0.9], [0.14, -0.7, 0.7], [0.2, -1.9, 0.6], [0.26, -0.7, 0.7], [0.38, -0.65, 1.9], [0.44, -0.6, 0.6], [0.56, -1.7, 0.6], [0.62, -0.55, 0.55], [0.74, -0.5, 1.5], [0.8, -0.45, 0.45], [1, 0, 0]],
	"slab": [[0, -1.2, 1.2], [0.05, -1.75, 1.75], [0.5, -1.75, 1.7], [0.54, -1.75, 1.35], [0.6, -1.75, 1.7], [0.88, -1.7, 1.6], [1, -1.3, 0.5]],
	"feather": [[0, -0.5, 0.5], [0.1, -1.3, 1.3], [0.3, -1.6, 1.6], [0.33, -1.6, 0.8], [0.42, -0.9, 1.6], [0.56, -1.55, 1.5], [0.6, -0.8, 1.5], [0.8, -1.1, 1.0], [1, 0, 0]],
	"scalpel": [[0, -0.6, 0.6], [0.4, -0.6, 0.6], [0.46, -0.7, 1.25], [0.8, -0.7, 1.15], [1, -0.7, -0.6]],
	"petal": [[0, -0.6, 0.6], [0.3, -1.1, 1.1], [0.55, -1.75, 1.75], [0.72, -1.5, 1.5], [0.9, -0.55, 0.55], [1, 0, 0]],
	"bone": [[0, -1.4, 1.3], [0.08, -0.9, 0.9], [0.4, -0.8, 1.2], [0.75, -0.9, 0.8], [0.9, -0.6, 0.4], [1, 0, 0]],
	"yatagan": [[0, -0.8, 0.8, 0], [0.3, -0.85, 0.85, 0.7], [0.6, -0.9, 1.2, -0.2], [0.85, -0.7, 0.9, -1.2], [1, 0, 0, -1.4]],
	"clip": [[0, -1, 1], [0.7, -1, 1.15], [0.72, -0.2, 1.15], [0.86, 0.1, 0.95], [1, 0.4, 0.4]],
}


## 날. d = 설계(blade·curve), len 길이, w 온 너비. 돌려줌: 칼끝 높이
static func blade(r: Node3D, g: Node3D, kind: String, len: float, w: float, curve: float, m: Dictionary) -> float:
	var bm: Material = m["blade"]
	match kind:
		"fork":  # 두 갈래 끝
			_prof(r, g, [[0, -1, 1], [0.6, -1.1, 1.1], [0.66, -1.2, 1.2]], len, w, curve, bm)
			for s: float in [-1.0, 1.0]:
				_strip(r, g, [[s * w * 0.32, 0.62, 0.3], [s * w * 0.62, 0.78, 0.26], [s * w * 0.42, 1.0, 0.0]], len, w, bm)
		"twin":  # 나란한 두 날, 사이에 가로대
			for s: float in [-1.0, 1.0]:
				_strip(r, g, [[s * w * 0.42, 0.0, 0.26], [s * w * 0.42, 0.84 if s > 0 else 0.74, 0.24], [s * w * 0.25, 1.0 if s > 0 else 0.88, 0.0]], len, w, bm)
			for t: float in [0.06, 0.4, 0.62]:
				Kit.box(r, g, Vector3(w * 0.7, 0.9, 0.9), m["trim"], Vector3(0, BASE_Y + len * t, 0))
		"tuning":  # 소리굽쇠: 가운데가 길게 빈 두 가지
			_prof(r, g, [[0, -0.7, 0.7], [0.18, -0.8, 0.8], [0.26, -1.2, 1.2]], len, w, 0.0, bm)
			for s: float in [-1.0, 1.0]:
				_strip(r, g, [[s * w * 0.4, 0.24, 0.22], [s * w * 0.44, 0.9, 0.2], [s * w * 0.3, 1.0, 0.0]], len, w, bm)
		"window":  # 날 가운데를 길게 파낸 칼
			for s: float in [-1.0, 1.0]:
				_strip(r, g, [[s * w * 0.4, 0.0, 0.24], [s * w * 0.42, 0.14, 0.22], [s * w * 0.42, 0.5, 0.22], [s * w * 0.36, 0.62, 0.26]], len, w, bm)
			_prof(r, g, [[0.58, -1.15, 1.15], [0.66, -1.25, 1.25], [0.86, -0.8, 0.8], [1, 0, 0]], len, w, 0.0, bm)
			Kit.box(r, g, Vector3(w * 0.9, 0.8, 0.9), m["trim"], Vector3(0, BASE_Y + len * 0.3, 0))
		"broken":  # 부러진 날 — 끊긴 뒤는 빛으로 이어진다
			_prof(r, g, [[0, -1.1, 1.1], [0.42, -1.05, 1.05], [0.5, -1.05, 0.2], [0.56, -0.9, -0.5]], len, w, 0.0, bm)
			for f: Array in [[-0.25, 0.62, 0.72, 0.5], [0.35, 0.56, 0.7, 0.34], [0.05, 0.76, 1.0, 0.42]]:
				Kit.plate(r, g, Kit.pts([f[0] * w - f[3] * w * 0.5, BASE_Y + len * f[1], f[0] * w + f[3] * w * 0.4, BASE_Y + len * (f[1] + 0.03), f[0] * w + f[3] * w * 0.2, BASE_Y + len * f[2], f[0] * w - f[3] * w * 0.3, BASE_Y + len * (f[2] - 0.05)]), m["glow"], 0.7)
		"zwei":  # 밑동 가늘고 갈고리 받침이 달린 두손 큰 칼
			_prof(r, g, [[0, -0.75, 0.75], [0.17, -0.75, 0.75], [0.2, -1.15, 1.15], [0.9, -0.95, 0.95], [1, 0, 0]], len, w, 0.0, bm)
			Kit.pair(r, g, Kit.pts([w * 0.3, BASE_Y + len * 0.15, w * 1.15, BASE_Y + len * 0.25, w * 0.95, BASE_Y + len * 0.17, w * 0.35, BASE_Y + len * 0.1]), m["trim"], 1.2)
		"hook":  # 끝이 갈고리로 되감긴 칼
			_prof(r, g, [[0, -0.9, 0.9], [0.7, -0.9, 1.1], [0.84, -0.6, 1.0], [1, 0.3, 0.3]], len, w, curve, bm)
			Kit.plate(r, g, Kit.pts([w * 0.2, BASE_Y + len * 0.86, w * 1.5, BASE_Y + len * 0.74, w * 1.25, BASE_Y + len * 0.62, w * 0.95, BASE_Y + len * 0.7, w * 0.35, BASE_Y + len * 0.72]), bm, 1.0)
		"arc":  # 낫: 둥글게 휜 날
			var a := PackedVector2Array()
			var b := PackedVector2Array()
			var rad := len * 0.46
			var c := Vector2(-rad * 0.55, BASE_Y + len * 0.42)
			for i in 9:
				var t := float(i) / 8.0
				var ang := lerpf(-0.75, 3.5, t)
				var wd := w * lerpf(0.55, 1.25, sin(t * PI * 0.8)) * (1.0 - t * t * 0.9) * 0.5
				var dir := Vector2(cos(ang), sin(ang) * 1.12)
				a.append(c + dir * (rad + wd))
				b.append(c + dir * (rad - wd))
			Kit.ribbon(r, g, a, b, bm, 1.2, 0.0, true)
		"none":
			return BASE_Y
		_:
			_prof(r, g, PROFILE.get(kind, PROFILE["straight"]), len, w, curve, bm)
	return BASE_Y + len


static func _prof(r: Node3D, g: Node3D, prof: Array, len: float, w: float, curve: float, bm: Material) -> void:
	var a := PackedVector2Array()
	var b := PackedVector2Array()
	var p: Array = prof
	if curve != 0.0 and p.size() < 6:  # 휘려면 마디가 더 필요하다
		p = []
		for i in prof.size() - 1:
			for k in 3:
				var t := float(k) / 3.0
				p.append([lerpf(prof[i][0], prof[i + 1][0], t), lerpf(prof[i][1], prof[i + 1][1], t), lerpf(prof[i][2], prof[i + 1][2], t)])
		p.append(prof[-1])
	for e: Array in p:
		var t := float(e[0])
		var off := (float(e[3]) if e.size() > 3 else 0.0) * w * 0.5
		off += curve * len * (t * t * 0.55 - t * 0.12)  # 칼등 쪽(+x)으로 젖는다
		var y := BASE_Y + len * (t - absf(curve) * t * t * 0.08)
		a.append(Vector2(off - float(e[1]) * w * 0.5, y))
		b.append(Vector2(off - float(e[2]) * w * 0.5, y))
	Kit.ribbon(r, g, a, b, bm, 1.3)


## 가는 가지 하나: [[가운데 x, 자리, 반 너비(온 너비 배수)] …]
static func _strip(r: Node3D, g: Node3D, sec: Array, len: float, w: float, bm: Material) -> void:
	var a := PackedVector2Array()
	var b := PackedVector2Array()
	for e: Array in sec:
		a.append(Vector2(float(e[0]) + float(e[2]) * w, BASE_Y + len * float(e[1])))
		b.append(Vector2(float(e[0]) - float(e[2]) * w, BASE_Y + len * float(e[1])))
	Kit.ribbon(r, g, a, b, bm, 1.2)


# ---------- 코등이 ----------

## h = 한쪽 길이(가운데에서). 모두 y 1.4 둘레
static func guard(r: Node3D, g: Node3D, kind: String, h: float, m: Dictionary) -> void:
	var t: Material = m["trim"]
	var y := 1.4
	match kind:
		"none":
			pass
		"bar":
			Kit.box(r, g, Vector3(h * 1.4, 1.1, 1.6), t, Vector3(0, y, 0))
		"cross":
			Kit.pair(r, g, Kit.pts([0, y - 0.6, h * 0.85, y - 0.5, h, y - 0.85, h, y + 0.85, h * 0.85, y + 0.5, 0, y + 0.6]), t, 1.6)
		"down":  # 날 쪽으로 굽은 팔(기사 칼)
			Kit.pair(r, g, Kit.pts([0, y - 0.7, h * 0.6, y - 0.2, h, y + 1.5, h * 0.8, y + 1.9, h * 0.5, y + 0.8, 0, y + 0.7]), t, 1.5)
		"up":  # 손 쪽으로 굽은 팔
			Kit.pair(r, g, Kit.pts([0, y - 0.7, h * 0.55, y - 0.9, h * 0.85, y - 2.4, h * 1.05, y - 2.1, h * 0.7, y + 0.3, 0, y + 0.7]), t, 1.5)
		"disc":
			Kit.ring(r, g, Vector3(0, y, 0), h * 0.45, h * 0.6, t, Vector3.ZERO)
			Kit.rod(r, g, y - 0.45, y + 0.45, h * 0.75, h * 0.75, t, 0.0, 10)
		"cup":  # 손을 감싸는 종지
			var cup := SphereMesh.new()
			cup.radius = h * 0.8
			cup.height = h * 0.8
			cup.is_hemisphere = true
			cup.radial_segments = 12
			cup.rings = 4
			r._mesh(g, cup, t, Vector3(0, y + 0.3, 0), Vector3(180, 0, 0))
			Kit.pair(r, g, Kit.pts([0, y, h * 1.15, y + 0.15, h * 1.15, y + 0.75, 0, y + 0.8]), t, 0.9)
		"swept":  # 손을 휘감는 고리 여럿(레이피어)
			Kit.pair(r, g, Kit.pts([0, y - 0.4, h * 1.1, y - 0.3, h * 1.1, y + 0.5, 0, y + 0.6]), t, 1.0)
			Kit.bend(r, g, [[-h, y, 0.42], [-h * 1.0, y - 1.8, 0.42], [-h * 0.6, y - 3.4, 0.42], [0, y - 4.0, 0.4]], t)
			Kit.bend(r, g, [[h * 0.8, y, 0.4], [h * 0.5, y - 1.6, 0.4], [-h * 0.4, y - 2.0, 0.4], [-h, y - 0.8, 0.4]], t, 0.8)
			Kit.ring(r, g, Vector3(0, y + 0.9, 0.5), h * 0.42, 0.55, t)
		"knuckle":  # 손등을 가리는 활 모양 판
			Kit.pair(r, g, Kit.pts([0, y - 0.6, h * 0.8, y - 0.4, h * 0.9, y + 0.5, 0, y + 0.6]), t, 1.4)
			Kit.plate(r, g, Kit.pts([-h * 0.7, y, -h * 1.1, y - 1.2, -h * 1.0, y - 3.0, -0.3, y - 4.4, -0.3, y - 3.7, -h * 0.62, y - 2.7, -h * 0.68, y - 1.2]), t, 1.2)
		"wings":
			Kit.pair(r, g, Kit.pts([0, y - 0.8, h * 0.5, y - 0.4, h * 0.95, y + 0.5, h * 1.35, y + 2.5, h * 1.0, y + 1.9, h * 0.95, y + 2.6, h * 0.65, y + 1.7, h * 0.55, y + 2.2, h * 0.3, y + 1.0, 0, y + 0.8]), t, 1.3)
		"bat":  # 아래로 접힌 막 날개
			Kit.pair(r, g, Kit.pts([0, y + 0.8, h * 0.6, y + 1.0, h * 1.3, y + 0.2, h * 1.35, y - 2.2, h * 1.0, y - 0.9, h * 0.8, y - 2.0, h * 0.55, y - 0.7, h * 0.3, y - 1.5, 0, y - 0.6]), t, 1.1)
		"horns":
			Kit.pair(r, g, Kit.pts([0, y - 0.8, h * 0.8, y - 0.9, h * 1.25, y + 0.2, h * 1.15, y + 2.6, h * 0.9, y + 0.9, h * 0.6, y + 0.4, 0, y + 0.7]), t, 1.6)
		"crescent":  # 날을 품은 초승달
			Kit.plate(r, g, Kit.pts([-h * 1.1, y + 2.4, -h * 0.95, y + 0.3, -h * 0.45, y - 0.9, h * 0.45, y - 0.9, h * 0.95, y + 0.3, h * 1.1, y + 2.4, h * 0.6, y + 0.9, h * 0.2, y + 0.4, -h * 0.2, y + 0.4, -h * 0.6, y + 0.9]), t, 1.3)
		"vine":  # 가시덩굴
			for s: float in [-1.0, 1.0]:
				Kit.bend(r, g, [[0, y, 0.7], [s * h * 0.5, y - 0.6, 0.6], [s * h * 0.95, y + 0.3, 0.5], [s * h * 0.85, y + 1.5, 0.4], [s * h * 0.5, y + 1.3, 0.25]], m["trim"])
				Kit.spike(r, g, Vector3(s * h * 0.55, y - 0.5, 0), Vector3(s * 0.4, -1, 0), 0.4, 1.3, m["trim"])
		"leaves":
			Kit.pair(r, g, Kit.pts([0, y - 0.7, h * 0.5, y - 0.9, h * 1.15, y + 0.4, h * 1.3, y + 1.5, h * 0.7, y + 1.1, 0, y + 0.7]), t, 1.0)
			Kit.pair(r, g, Kit.pts([0, y - 0.2, h * 0.4, y - 1.7, h * 0.95, y - 1.9, h * 0.6, y - 0.6]), t, 0.8, 0.3)
		"skull":
			Kit.pair(r, g, Kit.pts([0, y - 0.6, h, y - 0.2, h * 1.05, y + 0.6, 0, y + 0.6]), t, 1.3)
			Kit.skull(r, g, Vector3(0, y + 0.2, 0.2), 1.5, m["bone"], m["hole"])
		"ribs":  # 갈비뼈
			for k in 3:
				Kit.pair(r, g, Kit.pts([0, y + k * 1.1 - 0.9, h * (0.9 - k * 0.15), y + k * 1.1 - 0.4, h * (1.05 - k * 0.15), y + k * 1.1 + 0.7, h * (0.8 - k * 0.15), y + k * 1.1 + 0.1, 0, y + k * 1.1 - 0.3]), m["bone"], 0.9)
		"ring":
			Kit.ring(r, g, Vector3(0, y + 0.6, 0), h * 0.8, 0.9, t)
		"antler":
			for s: float in [-1.0, 1.0]:
				Kit.bend(r, g, [[0, y, 0.7], [s * h * 0.7, y + 0.1, 0.6], [s * h * 1.15, y + 1.4, 0.45], [s * h * 1.1, y + 3.0, 0.15]], m["bone"])
				Kit.bend(r, g, [[s * h * 0.75, y + 0.2, 0.45], [s * h * 0.6, y + 1.9, 0.12]], m["bone"])
		"eye":
			Kit.plate(r, g, Kit.pts([-h * 1.1, y, -h * 0.5, y + 1.2, h * 0.5, y + 1.2, h * 1.1, y, h * 0.5, y - 1.2, -h * 0.5, y - 1.2]), t, 1.3)
			Kit.ball(r, g, 0.95, m["gem"], Vector3(0, y, 0), Vector3(1, 1, 0.95))
		"claws":  # 날을 움켜쥔 발톱
			Kit.box(r, g, Vector3(h * 1.1, 1.2, 1.7), t, Vector3(0, y - 0.3, 0))
			for s: float in [-1.0, 1.0]:
				Kit.plate(r, g, Kit.moved(Kit.pts([0.2, 0, 1.4, 0.4, 1.6, 1.9, 0.5, 3.6, 0.8, 1.9]), Vector2(s * h * 0.35, y - 0.4), 1.0, s < 0), t, 1.2)
		"sun":
			Kit.rod(r, g, y - 0.5, y + 0.5, 1.2, 1.2, t)
			for k in 7:
				var a := lerpf(-1.75, 1.75, k / 6.0)
				Kit.spike(r, g, Vector3(sin(a) * 1.0, y + cos(a) * 0.8, 0), Vector3(sin(a), cos(a) * 0.8, 0), 0.55, h * (0.95 if k % 2 == 0 else 0.6), t)
			Kit.ball(r, g, 1.0, m["gem"], Vector3(0, y, 0), Vector3(1.1, 1.1, 1.0))
		"shell":
			Kit.plate(r, g, Kit.pts([0, y - 1.3, h * 0.7, y - 0.8, h * 1.05, y + 0.4, h * 0.75, y + 1.5, h * 0.35, y + 1.2, 0, y + 1.8, -h * 0.35, y + 1.2, -h * 0.75, y + 1.5, -h * 1.05, y + 0.4, -h * 0.7, y - 0.8]), t, 1.3, 0.0, 0.8)
		"anchor":
			Kit.plate(r, g, Kit.pts([-h, y + 1.6, -h * 1.2, y - 0.2, -h * 0.4, y - 0.9, h * 0.4, y - 0.9, h * 1.2, y - 0.2, h, y + 1.6, h * 0.75, y + 0.3, 0.6, y, -0.6, y, -h * 0.75, y + 0.3]), t, 1.4)
		"serpent":  # S자로 몸을 튼 뱀
			Kit.bend(r, g, [[-h * 1.1, y - 1.6, 0.25], [-h * 1.0, y + 0.1, 0.5], [-h * 0.4, y + 0.4, 0.7], [h * 0.4, y - 0.4, 0.7], [h * 1.0, y, 0.55], [h * 1.05, y + 1.5, 0.5], [h * 0.7, y + 1.9, 0.7]], t)
		"gear":  # 톱니바퀴
			Kit.rod(r, g, y - 0.5, y + 0.5, h * 0.55, h * 0.55, t, 0.0, 12)
			for k in 8:
				var a2 := TAU * k / 8.0
				Kit.box(r, g, Vector3(0.9, 0.9, 1.2), t, Vector3(cos(a2) * h * 0.72, y + sin(a2) * h * 0.72 * 0.9, 0), Vector3(0, 0, rad_to_deg(a2)))
			Kit.ring(r, g, Vector3(0, y, 0), h * 0.5, 0.8, t)
		"harp":  # 수금: 양팔이 위로 굽고 줄이 걸렸다
			Kit.pair(r, g, Kit.pts([0, y - 0.8, h * 0.7, y - 0.5, h * 1.2, y + 1.0, h * 0.95, y + 3.0, h * 1.2, y + 3.4, h * 0.85, y + 3.4, h * 0.72, y + 1.2, h * 0.4, y + 0.3, 0, y + 0.3]), t, 1.0)
		"scales":  # 저울: 가로대 양 끝에 접시
			Kit.box(r, g, Vector3(h * 2.4, 0.8, 1.0), t, Vector3(0, y + 0.4, 0))
			for s: float in [-1.0, 1.0]:
				Kit.plate(r, g, Kit.pts([s * h * 1.2 - 1.2, y - 1.2, s * h * 1.2 + 1.2, y - 1.2, s * h * 1.2 + 0.6, y - 2.1, s * h * 1.2 - 0.6, y - 2.1]), t, 1.6)
				Kit.box(r, g, Vector3(0.35, 1.6, 0.35), t, Vector3(s * h * 1.2, y - 0.4, 0))
		"yoke":  # 크고 네모난 멍에(거인 무기)
			Kit.plate(r, g, Kit.pts([-h, y - 1.1, h, y - 1.1, h * 1.1, y + 1.2, h * 0.7, y + 2.2, h * 0.6, y + 0.8, -h * 0.6, y + 0.8, -h * 0.7, y + 2.2, -h * 1.1, y + 1.2]), t, 2.2)
			for s: float in [-1.0, 1.0]:
				Kit.ball(r, g, 0.55, m["trim2"], Vector3(s * h * 0.8, y + 0.2, 1.1))
		"beak":  # 까마귀 머리
			Kit.plate(r, g, Kit.pts([-h * 1.3, y - 0.9, -h * 0.5, y + 1.3, h * 0.2, y + 1.5, h * 0.8, y + 0.6, h * 0.9, y - 0.4, 0, y - 0.8, -h * 0.5, y - 0.4]), t, 1.6)
			Kit.ball(r, g, 0.45, m["gem"], Vector3(-h * 0.2, y + 0.5, 0.8))
		"lotus":
			for k in 5:
				var a3 := lerpf(-1.35, 1.35, k / 4.0)
				Kit.plate(r, g, Kit.moved(_rot(Kit.pts([-0.8, 0, 0.8, 0, 1.0, 1.6, 0, 3.0, -1.0, 1.6]), -a3), Vector2(0, y - 0.6), h / 3.4), t, 1.0, 0.1 * (2 - absi(k - 2)))
		_:
			guard(r, g, "cross", h, m)


static func _rot(p: PackedVector2Array, a: float) -> PackedVector2Array:
	var out := PackedVector2Array()
	for v: Vector2 in p:
		out.append(v.rotated(a))
	return out


# ---------- 자루 끝 ----------

static func pommel(r: Node3D, g: Node3D, kind: String, y: float, m: Dictionary) -> void:
	var t: Material = m["trim"]
	match kind:
		"none":
			pass
		"disc":
			Kit.ring(r, g, Vector3(0, y - 0.8, 0), 0.75, 1.1, t)
		"gem":
			Kit.rod(r, g, y - 0.2, y + 0.6, 1.0, 0.8, t)
			Kit.gem(r, g, 1.25, m["gem"], Vector3(0, y - 1.1, 0), 1.0)
		"spike":
			Kit.ball(r, g, 0.85, t, Vector3(0, y, 0))
			Kit.spike(r, g, Vector3(0, y - 0.3, 0), Vector3(0, -1, 0), 0.75, 2.4, t)
		"ring":
			Kit.ring(r, g, Vector3(0, y - 1.3, 0), 1.0, 0.65, t)
		"skull":
			Kit.skull(r, g, Vector3(0, y - 0.6, 0), 1.2, m["bone"], m["hole"])
		"claw":
			for d: float in [-0.55, 0.0, 0.55]:
				Kit.spike(r, g, Vector3(d, y + 0.2, 0), Vector3(d, -1, 0), 0.5, 2.2, t)
		"moon":
			Kit.plate(r, g, Kit.pts([-1.6, y + 0.2, -1.5, y - 1.3, 0, y - 2.2, 1.5, y - 1.3, 1.6, y + 0.2, 0.8, y - 0.9, 0, y - 1.2, -0.8, y - 0.9]), t, 1.0)
		"cube":
			Kit.box(r, g, Vector3(2.2, 2.0, 2.0), t, Vector3(0, y - 0.7, 0), Vector3(0, 45, 0))
		"tassel":  # 술
			Kit.ball(r, g, 0.75, t, Vector3(0, y, 0))
			Kit.plate(r, g, Kit.pts([-0.4, y - 0.4, 0.4, y - 0.4, 1.1, y - 3.6, 0.3, y - 3.2, -0.2, y - 3.9, -0.9, y - 3.3]), m["cloth"], 0.9)
		"bird":  # 새 머리
			Kit.plate(r, g, Kit.pts([-0.8, y + 0.4, 0.8, y + 0.4, 1.0, y - 0.9, 0.2, y - 1.6, -1.9, y - 1.4, -0.9, y - 0.6]), t, 1.4)
		"bell":
			Kit.rod(r, g, y - 2.0, y + 0.2, 1.4, 0.6, t)
			Kit.ball(r, g, 0.45, m["dark"], Vector3(0, y - 2.2, 0))
		"nut":  # 두툼한 통쇠
			Kit.rod(r, g, y - 1.2, y + 0.3, 1.15, 1.15, t, 0.0, 6)
		_:
			Kit.ball(r, g, 0.95, t, Vector3(0, y - 0.2, 0))

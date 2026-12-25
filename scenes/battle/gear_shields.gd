extends RefCounted
## 방패 모형(2026-12-25): 윤곽(form)·면 나눔(field)·문장(emblem). x-y 면이 앞면(+z가 바깥), 원점 = 팔이 잡는 자리.
## 값 이름은 gear_designs.json의 form·field·emblem.

const Kit := preload("res://scenes/battle/gear_kit.gd")

const OUTLINE := {
	"heater": [-5.2, 5.6, 0, 6.2, 5.2, 5.6, 5.3, 0.6, 3.6, -3.8, 0, -7.4, -3.6, -3.8, -5.3, 0.6],
	"kite": [-3.4, 7.0, 0, 7.8, 3.4, 7.0, 4.8, 4.0, 3.8, -1.6, 0, -9.4, -3.8, -1.6, -4.8, 4.0],
	"tower": [-4.9, 7.4, 0, 8.2, 4.9, 7.4, 5.2, 0, 4.9, -7.6, 0, -8.4, -4.9, -7.6, -5.2, 0],
	"bark": [-3.6, 7.2, -1.2, 6.2, 0.6, 7.8, 3.2, 6.4, 4.6, 3.0, 4.2, -1.4, 4.9, -4.0, 2.4, -7.0, 0.4, -6.2, -1.4, -8.2, -4.0, -5.0, -3.9, -1.0, -5.0, 2.6],
	"notched": [-5.4, 6.0, -2.6, 5.2, 0, 6.4, 2.6, 5.2, 5.4, 6.0, 4.6, 2.6, 5.2, -0.6, 3.2, -4.8, 0, -7.6, -3.2, -4.8, -5.2, -0.6, -4.6, 2.6],
	"gate": [-5.0, 5.8, -5.0, 8.6, -3.0, 8.6, -3.0, 7.0, -1.0, 7.0, -1.0, 8.6, 1.0, 8.6, 1.0, 7.0, 3.0, 7.0, 3.0, 8.6, 5.0, 8.6, 5.0, 5.8, 5.4, -7.6, 0, -9.0, -5.4, -7.6],
	"leaf": [0, 8.4, 3.2, 5.0, 4.8, 0.6, 3.6, -4.2, 0, -8.4, -3.6, -4.2, -4.8, 0.6, -3.2, 5.0],
	"crystal": [-2.0, 7.8, 1.4, 6.6, 3.0, 8.4, 5.4, 3.0, 4.2, -1.0, 4.4, -4.4, 0.6, -9.0, -3.0, -5.0, -5.4, -1.4, -4.4, 3.6],
	"hex": [-3.4, 6.2, 3.4, 6.2, 6.4, 0, 3.4, -6.2, -3.4, -6.2, -6.4, 0],
	"bat": [-5.8, 6.8, -3.0, 5.2, 0, 6.6, 3.0, 5.2, 5.8, 6.8, 5.2, 1.6, 3.8, -1.6, 3.6, -4.4, 1.6, -5.0, 0, -8.2, -1.6, -5.0, -3.6, -4.4, -3.8, -1.6, -5.2, 1.6],
}


static func outline(kind: String) -> PackedVector2Array:
	if OUTLINE.has(kind):
		return Kit.pts(OUTLINE[kind])
	var p := PackedVector2Array()  # round · buckler · oval
	var rx := 5.9 if kind != "oval" else 4.8
	var ry := 5.9 if kind != "oval" else 7.6
	for i in 18:
		var a := TAU * i / 18.0
		p.append(Vector2(cos(a) * rx, sin(a) * ry))
	return p


static func build(r: Node3D, f: Node3D, d: Dictionary, m: Dictionary) -> void:
	var p := outline(str(d.get("form", "round")))
	var face: Material = m["face"]
	var rim := PackedVector2Array()
	for v: Vector2 in p:
		rim.append(v + v.normalized() * 0.75)
	if str(d.get("rim", "band")) != "none":
		Kit.plate(r, f, rim, m["trim"], 1.1, -0.35, 0.5)
	Kit.plate(r, f, p, face, 1.1, 0.15, 0.42)
	Kit.box(r, f, Vector3(1.4, 6.4, 0.8), m["grip"], Vector3(0, 0, -1.1))  # 뒤 팔끈
	var z := 0.85
	match str(d.get("field", "")):
		"planks":  # 널빤지 이음
			for x: float in [-2.9, 0.0, 2.9]:
				Kit.plate(r, f, _clip(p, Rect2(x - 0.28, -20, 0.56, 40)), m["dark"], 0.3, z)
		"halves":  # 세로로 두 빛
			Kit.plate(r, f, _clip(p, Rect2(0, -20, 20, 40)), m["cloth"], 0.3, z)
		"quarter":  # 네 칸 엇갈림
			Kit.plate(r, f, _clip(p, Rect2(0, 0.6, 20, 20)), m["cloth"], 0.3, z)
			Kit.plate(r, f, _clip(p, Rect2(-20, -20, 20, 20.6)), m["cloth"], 0.3, z)
		"pale":  # 가운데 세로 띠
			Kit.plate(r, f, _clip(p, Rect2(-1.5, -20, 3.0, 40)), m["cloth"], 0.35, z)
		"chief":  # 윗부분 띠
			Kit.plate(r, f, _clip(p, Rect2(-20, 3.0, 40, 20)), m["cloth"], 0.35, z)
		"bands":  # 가로 쇠띠 둘
			for y: float in [3.6, -3.4]:
				Kit.plate(r, f, _clip(p, Rect2(-20, y - 0.7, 40, 1.4)), m["trim"], 0.6, z)
		"inset":  # 안쪽 한 겹 더 두꺼운 판
			var q := PackedVector2Array()
			for v2: Vector2 in p:
				q.append(v2 * 0.68)
			Kit.plate(r, f, q, m["cloth"], 0.8, z, 0.5)
		"cracks":  # 달아오른 금
			for c: Array in [[-3.4, 3.6, -0.4, 1.0], [-0.4, 1.0, 1.4, -3.6], [-0.4, 1.0, 3.6, 2.6], [1.4, -3.6, 0.2, -6.0], [1.2, -1.4, 3.8, -3.0]]:
				Kit.seg(r, f, Vector3(c[0], c[1], z), Vector3(c[2], c[3], z), 0.36, 0.3, m["glow"])
		"studs":
			for i in p.size():
				if i % maxi(1, p.size() / 8) == 0:
					Kit.ball(r, f, 0.6, m["trim2"], Vector3(p[i].x * 0.86, p[i].y * 0.86, z), Vector3(1, 1, 0.6))
	_emblem(r, f, str(d.get("emblem", "boss")), z + 0.35, m)


static func _emblem(r: Node3D, f: Node3D, kind: String, z: float, m: Dictionary) -> void:
	var t: Material = m["trim2"]
	match kind:
		"none":
			pass
		"spike":
			Kit.ball(r, f, 2.0, t, Vector3(0, 0.6, z), Vector3(1, 1, 0.5))
			Kit.spike(r, f, Vector3(0, 0.6, z + 0.6), Vector3(0, 0, 1), 1.1, 3.4, t)
		"eye":
			Kit.plate(r, f, Kit.pts([-3.7, 0.6, -1.6, 2.5, 1.6, 2.5, 3.7, 0.6, 1.6, -1.3, -1.6, -1.3]), t, 0.7, z)
			Kit.ball(r, f, 1.35, m["gem"], Vector3(0, 0.6, z + 0.2), Vector3(1, 1, 0.6))
		"open_eye":  # 눈꺼풀 겹이 둘인 늘 뜬 눈
			Kit.plate(r, f, Kit.pts([-4.4, 0.4, -2.6, 3.4, 0, 4.4, 2.6, 3.4, 4.4, 0.4, 2.6, -2.6, 0, -3.6, -2.6, -2.6]), t, 0.6, z)
			Kit.plate(r, f, Kit.pts([-3.4, 0.4, 0, 3.0, 3.4, 0.4, 0, -2.2]), m["bone"], 0.6, z + 0.25)
			Kit.ball(r, f, 1.4, m["gem"], Vector3(0, 0.4, z + 0.5), Vector3(1, 1, 0.5))
			Kit.box(r, f, Vector3(0.6, 2.2, 0.4), m["hole"], Vector3(0, 0.4, z + 1.2))
		"horn_call":  # 부름 나팔
			Kit.bend(r, f, [[-2.8, 2.6, 0.45], [-2.4, 0.0, 0.7], [0.0, -1.4, 0.95], [2.6, 0.4, 1.35], [3.2, 2.6, 1.7]], t, z)
		"tower":  # 망루
			Kit.plate(r, f, Kit.pts([-1.6, -3.4, 1.6, -3.4, 1.2, 1.4, 2.2, 1.8, 2.2, 3.8, 1.2, 3.8, 1.2, 2.8, 0.5, 2.8, 0.5, 3.8, -0.5, 3.8, -0.5, 2.8, -1.2, 2.8, -1.2, 3.8, -2.2, 3.8, -2.2, 1.8, -1.2, 1.4]), t, 0.7, z)
			Kit.box(r, f, Vector3(0.9, 1.6, 0.5), m["glow"], Vector3(0, 0, z + 0.4))
		"thorns":  # 가시가 앞으로 돋음
			for e: Array in [[-2.4, 3.4], [1.8, 4.0], [0.2, 0.8], [-2.8, -1.6], [2.6, -1.2], [0.0, -4.4]]:
				Kit.spike(r, f, Vector3(e[0], e[1], z - 0.4), Vector3(float(e[0]) * 0.18, 0.3, 1), 0.75, 2.8, m["trim"])
			Kit.plate(r, f, Kit.moved(Kit.pts([0, 0, 1.8, 0.2, 3.4, 2.4, 1.2, 2.0]), Vector2(-4.4, 5.4)), m["cloth"], 0.6, z)
		"fist":  # 움켜쥔 주먹
			for i in 4:
				Kit.box(r, f, Vector3(1.1, 1.7, 0.9), t, Vector3(-1.8 + i * 1.2, 1.6, z))
			Kit.box(r, f, Vector3(4.6, 2.2, 0.8), t, Vector3(0, -0.4, z))
			Kit.box(r, f, Vector3(2.6, 2.4, 0.7), t, Vector3(0.4, -2.4, z))
		"moon":
			Kit.plate(r, f, Kit.pts([1.6, 4.4, -1.0, 4.0, -2.9, 1.8, -2.9, -0.8, -1.0, -3.0, 1.6, -3.4, 0.0, -1.6, -0.6, 0.5, 0.0, 2.6]), t, 0.7, z)
		"knot":  # 맺은 매듭(주문결속)
			for a: float in [0.0, 120.0, 240.0]:
				var v := Vector2(0, 1.5).rotated(deg_to_rad(a))
				Kit.ring(r, f, Vector3(v.x, v.y + 0.2, z), 1.9, 0.6, t)
			Kit.gem(r, f, 0.9, m["gem"], Vector3(0, 0.2, z + 0.2), 1.0)
		"hand":  # 막아서는 손바닥
			Kit.plate(r, f, Kit.pts([-1.7, -3.2, 1.5, -3.2, 1.9, -0.4, 3.0, 1.0, 2.5, 1.8, 1.7, 1.0, 1.6, 3.6, 0.9, 3.8, 0.7, 1.6, 0.5, 4.6, -0.3, 4.6, -0.4, 1.6, -0.8, 4.0, -1.5, 3.8, -1.4, 1.2, -2.0, 2.8, -2.6, 2.5, -2.0, -0.4]), t, 0.7, z)
		"anvil":
			Kit.plate(r, f, Kit.pts([-3.4, 1.8, 3.2, 1.8, 1.6, 0.4, 0.9, -0.6, 2.0, -2.2, -2.0, -2.2, -0.9, -0.6, -1.6, 0.6, -3.0, 0.8]), t, 0.8, z)
		"heart":  # 불꽃 심장
			Kit.plate(r, f, Kit.pts([0, -3.6, 2.8, -0.4, 3.0, 1.6, 1.6, 2.8, 0, 1.6, -1.6, 2.8, -3.0, 1.6, -2.8, -0.4]), m["gem"], 0.9, z, 0.9)
			for i2 in 3:
				Kit.spike(r, f, Vector3((i2 - 1) * 1.2, 2.2, z), Vector3((i2 - 1) * 0.3, 1, 0), 0.6, 2.8 if i2 == 1 else 1.9, t)
		"gate":  # 쇠창살 문
			for x: float in [-2.4, -0.8, 0.8, 2.4]:
				Kit.box(r, f, Vector3(0.6, 8.6, 0.6), t, Vector3(x, -1.4, z))
				Kit.spike(r, f, Vector3(x, -5.4, z), Vector3(0, -1, 0), 0.5, 1.4, t)
			for y: float in [2.0, -0.8, -3.6]:
				Kit.box(r, f, Vector3(6.2, 0.6, 0.5), t, Vector3(0, y, z + 0.1))
			Kit.box(r, f, Vector3(7.6, 1.6, 1.0), m["trim"], Vector3(0, 4.0, z))
		"frost":
			for i3 in 6:
				var a3 := TAU * i3 / 6.0
				Kit.seg(r, f, Vector3(0, 0.4, z), Vector3(sin(a3) * 3.6, 0.4 + cos(a3) * 3.6, z), 0.4, 0.25, m["gem"])
			Kit.gem(r, f, 1.1, m["gem"], Vector3(0, 0.4, z + 0.3), 1.2)
		"star":
			var sp := PackedVector2Array()
			for i4 in 8:
				var a4 := TAU * i4 / 8.0
				sp.append(Vector2(sin(a4), cos(a4)) * (3.9 if i4 % 2 == 0 else 1.2) + Vector2(0, 0.4))
			Kit.plate(r, f, sp, t, 0.7, z)
		_:  # 가운데 쇠 돌기
			Kit.ball(r, f, 1.7, t, Vector3(0, 0.2, z - 0.2), Vector3(1, 1, 0.6))


static func _clip(p: PackedVector2Array, rc: Rect2) -> PackedVector2Array:
	var box := PackedVector2Array([rc.position, rc.position + Vector2(rc.size.x, 0), rc.end, rc.position + Vector2(0, rc.size.y)])
	var out := Geometry2D.intersect_polygons(p, box)
	return out[0] if not out.is_empty() else box

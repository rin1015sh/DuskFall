extends RefCounted
## 종루 앞면(지붕 데이터 "belfry": [창 수, 창 높이] — building_roofs.gd가 부른다, 2026-12-24 올루네 사원):
## 꼭대기 층 남쪽 벽에 큰 아치 틈을 내고 그 안에 기운 종을 단다. 층 벽 위에 덧그리므로 벽 도면은 그대로 둔다.

const BRONZE := Color(0.78, 0.62, 0.36)
## 종 옆모습: [위에서부터 높이 비율, 반폭 비율]
const PROFILE := [[0.0, 0.16], [0.06, 0.42], [0.18, 0.54], [0.5, 0.62], [0.74, 0.76], [0.9, 0.98], [1.0, 1.0]]
const TILT := [-0.42, 0.34, -0.3, 0.4]  # 울리지 못하고 기운 채 멈췄다


static func build(m, d: Array, x0: float, x1: float, z: float, y: float) -> void:
	var S := load("res://scenes/battle/building_styles.gd")
	var n := int(d[0])
	var h := float(d[1])
	var step := (x1 - x0) / n
	var hw := minf(1.3, step * 0.36)
	var ya := y - h - 0.35
	var tip := y - 0.35
	var sp := ya + h * 0.6
	m.panel("block_top", x0 - 0.05, x1 + 0.05, ya - 0.2, ya - 0.04, z, 0.16)
	for k in n:
		var cx := x0 + step * (k + 0.5)
		S._pointed(m, "block_top", cx, ya - 0.04, sp, hw + 0.2, tip + 0.2, z + 0.05, Color(1.03, 1.03, 1.0))
		S._pointed(m, "void", cx, ya, sp, hw, tip, z + 0.07, Color(0.16, 0.15, 0.17))
		m.panel("timber", cx - hw * 0.86, cx + hw * 0.86, sp + 0.1, sp + 0.24, z + 0.07, 0.03)
		_bell(m, Vector3(cx, sp + 0.1, z + 0.09), hw * 0.62, h * 0.46, float(TILT[k % TILT.size()]))
		# 난간
		m.panel("block_top", cx - hw, cx + hw, ya + 0.42, ya + 0.52, z + 0.07, 0.05)
		for i in 5:
			var bx := lerpf(cx - hw + 0.12, cx + hw - 0.12, i / 4.0)
			m.panel("block_top", bx - 0.05, bx + 0.05, ya, ya + 0.42, z + 0.07, 0.04, Color(0.92, 0.92, 0.92), false)


## 남쪽에서 본 종 하나(top = 매단 자리). 서쪽이 밝고 동쪽이 어둡다.
static func _bell(m, top: Vector3, hw: float, h: float, tilt: float) -> void:
	var at := func(u: float, v: float) -> Vector3:
		var p := Vector2(u * hw, -v * h).rotated(tilt)
		return top + Vector3(p.x, p.y, 0)
	var bands := [[-1.0, -0.62, 0.92], [-0.62, -0.2, 1.3], [-0.2, 0.3, 1.02], [0.3, 0.72, 0.76], [0.72, 1.0, 0.54]]
	for j in PROFILE.size() - 1:
		var a: Array = PROFILE[j]
		var b: Array = PROFILE[j + 1]
		var ring := 0.8 if j == 3 else 1.0  # 새긴 띠
		for q: Array in bands:
			var c := BRONZE * (float(q[2]) * ring)
			c.a = 1.0
			m._quad1("block_top", at.call(float(q[0]) * float(a[1]), a[0]), at.call(float(q[1]) * float(a[1]), a[0]),
				at.call(float(q[1]) * float(b[1]), b[0]), at.call(float(q[0]) * float(b[1]), b[0]), Vector3(0, 0, 1), c)
	var dark := BRONZE * 0.4
	dark.a = 1.0
	m._quad1("block_top", at.call(-0.12, 1.0), at.call(0.12, 1.0), at.call(0.16, 1.16), at.call(-0.16, 1.16), Vector3(0, 0, 1), dark)

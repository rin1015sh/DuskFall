extends "res://scenes/battle/mover_meshes.gd"
## 바르탄 영지의 큰 볼거리(2026-12-24 스테이지 개별화). map_movers "custom" {"file": "march_mesh", "fn"}:
##   glasshouse {w, d, h, broken} 유리 온실(쇠 뼈대 + 비치는 유리 — 남쪽이 앞) · curtain {len, h, fold, seed, flip} 하늘까지 선 빛의 벽 한 폭(남북으로 접힌 장막)

const RIB := Color(0.3, 0.33, 0.29)
const RIB2 := Color(0.17, 0.2, 0.18)
const SILL := Color(0.34, 0.31, 0.26)
const PANE := Color(0.42, 0.72, 0.62, 0.1)
const SHINE := Color(0.95, 0.92, 0.7, 0.2)


func _pane(a: Vector3, b: Vector3, c: Vector3, d: Vector3, col: Color) -> void:
	_tri("glow", a, b, c, Vector3(0, 0, 1), col, col, col * Color(1, 1, 1, 1.5))
	_tri("glow", a, c, d, Vector3(0, 0, 1), col, col * Color(1, 1, 1, 1.5), col)


func glasshouse(d: Dictionary) -> void:
	var w := float(d.get("w", 8.0)) * 0.5
	var dp := float(d.get("d", 12.0)) * 0.5
	var h := float(d.get("h", 2.2))
	var rise := w * 0.8
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(d.get("seed", 5))
	var broken := float(d.get("broken", 0.25))
	var door := 1.0
	for s: float in [-1.0, 1.0]:  # 낮은 돌 턱
		box(Vector3(s * w, 0.22, 0), Vector3(0.18, 0.22, dp), SILL)
		box(Vector3(s * (w + door) * 0.5, 0.22, dp), Vector3((w - door) * 0.5, 0.22, 0.18), SILL)
	box(Vector3(0, 0.22, -dp), Vector3(w, 0.22, 0.18), SILL)
	var arc := 8
	var pt := func(k: int, z: float) -> Vector3:
		var t := PI * k / arc
		return Vector3(-cos(t) * w, h + sin(t) * rise, z)
	var bays := maxi(2, roundi(dp * 2.0 / 2.0))
	for i in bays + 1:
		var z := lerpf(-dp, dp, float(i) / bays)
		var end := i == 0 or i == bays
		for s: float in [-1.0, 1.0]:
			bar(Vector3(s * w, 0.4, z), Vector3(s * w, h, z), 0.075 if end else 0.05, RIB)
		for k in arc:
			bar(pt.call(k, z), pt.call(k + 1, z), 0.075 if end else 0.045, RIB if k < arc / 2 else RIB2)
		if end:
			bar(Vector3(-w, h, z), Vector3(w, h, z), 0.06, RIB)
			for q: float in [-0.75, -0.5, -0.25, 0.25, 0.5, 0.75]:
				bar(Vector3(q * w, 0.4, z), Vector3(q * w, h + rise * sqrt(1.0 - q * q), z), 0.04, RIB2)
	for k in [0, 2, 4, 6, 8]:
		bar(pt.call(k, -dp), pt.call(k, dp), 0.05 if k != 4 else 0.09, RIB)
	for i in bays:
		var z0 := lerpf(-dp, dp, float(i) / bays)
		var z1 := lerpf(-dp, dp, float(i + 1) / bays)
		for k in arc:
			if rnd.randf() < broken:
				continue
			_pane(pt.call(k, z0), pt.call(k, z1), pt.call(k + 1, z1), pt.call(k + 1, z0), SHINE if (k + i) % 5 == 1 else PANE)
	for q in 8:  # 앞면 유리
		var x0 := lerpf(-w, w, q / 8.0)
		var x1 := lerpf(-w, w, (q + 1) / 8.0)
		if q in [3, 4] or rnd.randf() < broken:
			continue
		_pane(Vector3(x0, 0.4, dp), Vector3(x1, 0.4, dp), Vector3(x1, h, dp), Vector3(x0, h, dp), PANE)
	for s: float in [-1.0, 1.0]:  # 문틀
		box(Vector3(s * door, h * 0.5, dp), Vector3(0.09, h * 0.5, 0.09), RIB)


func curtain(d: Dictionary) -> void:
	var ln := float(d.get("len", 14.0))
	var h := float(d.get("h", 13.0))
	var fold := float(d.get("fold", 2.4))
	var n := 28
	var z0 := float((d.get("cell", [0, 0]) as Array)[1])
	var at := func(t: float) -> Vector3:  # 줄 전체가 구불구불 흐른다(맵 자리로 이어 — 조각끼리 끊기지 않게). 곧으면 겹친 빛이 네모난 띠로 보인다
		var z := (t - 0.5) * ln
		var w := z0 + z
		return Vector3(sin(w * 0.13) * 1.7 + sin(w * 0.31 + 1.3) * 1.0 + (sin(t * TAU * 2.0) * fold + sin(t * TAU * 5.0) * fold * 0.4) * (0.6 + 0.4 * sin(w * 0.21)), 0, z)
	var steps := [[0.0, 0.0], [0.07, 0.34], [0.16, 0.6], [0.35, 0.42], [0.65, 0.2], [1.0, 0.0]]  # 밑변은 0에서 — 0.5로 시작하면 땅에 곧은 금이 보였다
	for i in n:
		var a: Vector3 = at.call(float(i) / n)
		var b: Vector3 = at.call(float(i + 1) / n)
		# 꺾이는 끝은 빛이 겹쳐 곧은 변으로 보이므로 옅게(점마다 기울기로)
		var ka: float = pow(clampf(absf(at.call(float(i) / n + 0.01).x - at.call(float(i) / n - 0.01).x) * 1.5, 0.0, 1.0), 1.6) * 0.55
		var kb: float = pow(clampf(absf(at.call(float(i + 1) / n + 0.01).x - at.call(float(i + 1) / n - 0.01).x) * 1.5, 0.0, 1.0), 1.6) * 0.55
		for k in steps.size() - 1:
			var y0: float = steps[k][0] * h
			var y1: float = steps[k + 1][0] * h
			var c0 := Color(1.0, 0.7, 0.32, float(steps[k][1]))
			var c1 := Color(1.0, 0.62 + 0.1 * k, 0.34 + 0.08 * k, float(steps[k + 1][1]))
			var a0 := Color(c0, c0.a * ka)
			var b0 := Color(c0, c0.a * kb)
			var a1 := Color(c1, c1.a * ka)
			var b1 := Color(c1, c1.a * kb)
			var u0 := float(i) / n
			var u1 := float(i + 1) / n
			var up0 := Vector3(0, y0, 0)
			var up1 := Vector3(0, y1, 0)
			_tri("glow", a + up0, b + up0, b + up1, Vector3(0, 0, 1), a0, b0, b1, Vector2(u0, 0), Vector2(u1, 0), Vector2(u1, 1))
			_tri("glow", a + up0, b + up1, a + up1, Vector3(0, 0, 1), a0, b1, a1, Vector2(u0, 0), Vector2(u1, 1), Vector2(u0, 1))
	var half := ln * 0.5
	var side := -1.0 if bool(d.get("flip", false)) else 1.0  # flip = 너머가 서쪽(먹힌 바르탄 — 장막이 지나갔다)
	var cols := [[-7.0, 0.0], [-2.5, 0.12], [0.0, 0.42], [1.0, 0.62], [3.0, 0.5], [30.0, 0.62]]  # 너머가 빛에 잠긴다(왼쪽 = 이쪽)
	for layer: Array in [[0.5, 0.7], [15.0, 0.8]]:
		var y: float = layer[0]
		for k in cols.size() - 1:
			if y > 1.0 and k == 0:
				continue
			var x0: float = float(cols[k][0]) * side
			var x1: float = float(cols[k + 1][0]) * side
			var c0 := Color(1.0, 0.66, 0.3, float(cols[k][1]) * float(layer[1]) * (0.0 if y > 1.0 and k == 1 else 1.0))
			var c1 := Color(1.0, 0.66, 0.3, float(cols[k + 1][1]) * float(layer[1]))
			var u := Vector2(0.5, 0.5)
			_tri("glow", Vector3(x0, y, -half), Vector3(x1, y, -half), Vector3(x1, y, half), Vector3.UP, c0, c1, c1, u, u, u)
			_tri("glow", Vector3(x0, y, -half), Vector3(x1, y, half), Vector3(x0, y, half), Vector3.UP, c0, c1, c0, u, u, u)

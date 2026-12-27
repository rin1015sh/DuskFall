extends "res://scenes/battle/ruin_props.gd"
## 맵마다 하나뿐인 큰 볼거리(맵 `art.ruin_build`에 같이 쓴다 — 2026-12-24 스테이지 개별화, docs/maps/STAGE_IDENTITY.md). 그림만, 막힘은 맵 데이터가 정한다.
##   toppled 쓰러진 둥근 탑 {x0, y0, z0(부러진 끝) → x1, y1, z1(머리), r, "windows"·"bands": [끝에서 거리…], "flare": 머리 쪽 성가퀴 띠} — 서쪽(x0)이 부러진 밑동, 동쪽(x1)이 탑 머리
##   stump 부러진 탑 밑동 {x, z, r, h}
##   upfall 거꾸로 흐르는 물 {x0, x1, top, bot, z, col} · cradle 요람 {x, z} · throne 높은 돌 왕좌 {x, z, s} · slab 떠 있는 디딤돌(void 칸 위의 다리) {cells: [[x, y]…]}


func _p_toppled(p: Dictionary) -> void:
	var a0 := Vector3(float(p["x0"]), float(p["y0"]), float(p["z0"]))
	var a1 := Vector3(float(p["x1"]), float(p["y1"]), float(p["z1"]))
	var r := float(p["r"])
	var ax := (a1 - a0).normalized()
	var ln := a0.distance_to(a1)
	var fr := ax.cross(Vector3.UP).normalized()  # 앞(남쪽)
	if fr.z < 0.0:
		fr = -fr
	var up := fr.cross(ax).normalized()
	if up.y < 0.0:
		up = -up
	var n := 22
	var rr := RandomNumberGenerator.new()
	rr.seed = 5
	var dir := func(i: int) -> Vector3: return up * sin(TAU * i / n) + fr * cos(TAU * i / n)
	var pt := func(t: float, i: int, k: float) -> Vector3: return a0 + ax * t + (dir.call(i) as Vector3) * r * k
	# 둥근 몸: 위는 해를 받고 배로 갈수록 어둡다
	var lit := func(i: int) -> Color:
		var h := sin(TAU * i / n)
		var k := lerpf(0.5, 1.22, clampf(h * 0.5 + 0.5, 0.0, 1.0))
		return Color(k * 1.02, k, k * 0.96)
	var cuts: Array = []
	for i in n:
		cuts.append(rr.randf_range(-0.6, 1.4))
	var m := ceili(ln / 1.5)
	for i in n:
		var hint: Vector3 = ((dir.call(i) as Vector3) + (dir.call(i + 1) as Vector3)).normalized()
		if hint.z < -0.6 and hint.y < 0.2:
			continue  # 카메라에 안 보이는 뒤 밑
		var j := (i + 1) % n
		var ci: Color = lit.call(i)
		var cj: Color = lit.call(j)
		for k in m:
			var a := ln * k / m
			var b := ln * (k + 1) / m
			_quad("ashlar", pt.call(a + (float(cuts[i]) if k == 0 else 0.0), i, 1.0), pt.call(b, i, 1.0), pt.call(b, j, 1.0), pt.call(a + (float(cuts[j]) if k == 0 else 0.0), j, 1.0), hint, [ci, ci, cj, cj])
		for q: float in p.get("bands", []):  # 돌띠
			_quad("carved", pt.call(q - 0.2, i, 1.06), pt.call(q + 0.2, i, 1.06), pt.call(q + 0.2, j, 1.06), pt.call(q - 0.2, j, 1.06), hint, [ci, ci, cj, cj])
			_quad1("ashlar", pt.call(q + 0.2, i, 1.002), pt.call(q + 0.42, i, 1.002), pt.call(q + 0.42, j, 1.002), pt.call(q + 0.2, j, 1.002), hint, ci * 0.62)
		if p.has("flare"):  # 탑 머리: 넓은 띠 + 성가퀴 이
			var f := ln - 1.3
			_quad("ashlar", pt.call(f - 0.6, i, 1.0), pt.call(f, i, 1.25), pt.call(f, j, 1.25), pt.call(f - 0.6, j, 1.0), hint, [ci * 0.7, ci * 0.7, cj * 0.7, cj * 0.7])
			_quad("masonry", pt.call(f, i, 1.25), pt.call(ln, i, 1.25), pt.call(ln, j, 1.25), pt.call(f, j, 1.25), hint, [ci, ci, cj, cj])
			_quad1("block_top", pt.call(ln, i, 1.25), pt.call(ln, j, 1.25), pt.call(ln, j, 0.98), pt.call(ln, i, 0.98), ax, Color.WHITE * 0.8)
			if i % 2 == 0:
				var mid: Vector3 = (pt.call(ln + 0.32, i, 1.13) + pt.call(ln + 0.32, j, 1.13)) * 0.5
				_box("masonry", mid, Vector3(0.34, 0.15, 0.3), Basis(ax, hint, ax.cross(hint).normalized()), ci, "masonry")
		for e: Array in [[1.1, -1.0], [ln - 0.15, 1.0]]:  # 두 끝의 어두운 속
			_tri("void", a0 + ax * float(e[0]), pt.call(e[0], i, 0.99), pt.call(e[0], j, 0.99), ax * float(e[1]), Color.WHITE, Color.WHITE, Color.WHITE)
		_quad1("block_top", pt.call(float(cuts[i]), i, 1.0), pt.call(float(cuts[j]), j, 1.0), pt.call(float(cuts[j]) + 0.12, j, 0.82), pt.call(float(cuts[i]) + 0.12, i, 0.82), -ax, Color.WHITE)
	for q: float in p.get("windows", []):
		var th := deg_to_rad(38.0)
		var nrm := up * sin(th) + fr * cos(th)
		var v := up * cos(th) - fr * sin(th)
		var o := a0 + ax * q + nrm * (r + 0.02)
		_box("void", o, Vector3(0.4, 0.2, 0.02), Basis(ax, v, nrm), Color.WHITE, "void")
		for s: float in [-1.0, 1.0]:
			_box("carved", o + v * 0.29 * s, Vector3(0.56, 0.09, 0.08), Basis(ax, v, nrm), Color.WHITE * 1.05, "carved")
			_box("carved", o + ax * 0.48 * s, Vector3(0.09, 0.22, 0.08), Basis(ax, v, nrm), Color.WHITE * 0.95, "carved")
	for i in int(p.get("ivy", 0)):
		var t := rr.randf_range(2.0, ln - 2.5)
		_ivy(a0 + ax * t + fr * (r + 0.02), ax, Vector3(0, 0.5, 0.8), (a0 + ax * t).y + r * 0.45, rr.randf_range(1.2, 2.2), rnd)
	for i in 7:
		_rubble(Vector3(a0.x + rr.randf_range(-1.0, 1.0), 0.05 + gy(a0.x, a0.z), a0.z + rr.randf_range(-1.0, 2.4)), 2, 0.4)


func _p_stump(p: Dictionary) -> void:
	var o := Vector3(float(p["x"]), _y(p, float(p["x"]), float(p["z"])), float(p["z"]))
	var r := float(p["r"])
	var h := float(p["h"])
	var n := 20
	var rr := RandomNumberGenerator.new()
	rr.seed = int(p.get("seed", 3))
	var tops: Array = []
	for i in n:
		tops.append(h * (0.45 + 0.55 * absf(sin(PI * i / n + 0.4))) + rr.randf_range(-0.25, 0.25))
	for i in n:
		var a := TAU * i / n
		var b := TAU * (i + 1) / n
		var d0 := Vector3(cos(a), 0, sin(a))
		var d1 := Vector3(cos(b), 0, sin(b))
		var t := Vector3(0, float(tops[i]), 0)
		var mid := (d0 + d1).normalized()
		_quad("ashlar", o + d0 * r, o + d1 * r, o + d1 * r + t, o + d0 * r + t, mid, [Color.WHITE.darkened(0.25), Color.WHITE.darkened(0.25), Color.WHITE, Color.WHITE])
		_quad1("inner_stone" if mv._mats.has("rt_inner_stone") else "masonry", o + d0 * (r - 0.4), o + d1 * (r - 0.4), o + d1 * (r - 0.4) + t, o + d0 * (r - 0.4) + t, -mid, Color.WHITE.darkened(0.42))
		_quad1("block_top", o + d0 * (r - 0.4) + t, o + d1 * (r - 0.4) + t, o + d1 * r + t, o + d0 * r + t, Vector3.UP, Color.WHITE)
		for e: Array in [[d0, tops[(i + n - 1) % n], -1.0], [d1, tops[(i + 1) % n], 1.0]]:  # 높이가 다른 옆면
			if float(e[1]) < float(tops[i]):
				var d: Vector3 = e[0]
				_quad1("masonry", o + d * (r - 0.4) + Vector3(0, float(e[1]), 0), o + d * r + Vector3(0, float(e[1]), 0), o + d * r + t, o + d * (r - 0.4) + t, (d1 - d0) * float(e[2]), Color.WHITE.darkened(0.18))
	_rubble(o + Vector3(r * 0.4, 0.05, r + 0.5), 6, 0.8)


func _p_upfall(p: Dictionary) -> void:
	var n := _fall_sheet(float(p["x0"]), float(p["x1"]), float(p["top"]), float(p["bot"]), float(p["z"]), float(p.get("out", 0.1)))
	var m: ShaderMaterial = n.material_override
	m.shader = MIST_SHADER  # 결만 남아 하늘로 오르는 물(ruin_falls.gdshader grey)
	m.set_shader_parameter("tex", load("res://assets/ruin_tex/falls.png"))
	m.set_shader_parameter("time_off", float(p["x0"]) * 0.37)
	m.set_shader_parameter("speed", -float(p.get("speed", 0.55)))
	m.render_priority = 127  # 발밑 하늘(void_sky 126) 뒤에
	m.set_shader_parameter("grey", 1.0)
	m.set_shader_parameter("tint", Color.html(str(p.get("col", "#e8c890"))))
	mv.add_child(n)


## 요람: 흔들 다리 둘 + 배 모양 통 + 차양
func _p_cradle(p: Dictionary) -> void:
	var o := Vector3(float(p["x"]), _y(p, float(p["x"]), float(p["z"])), float(p["z"]))
	for s: float in [-0.42, 0.42]:
		for i in 7:
			var a := lerpf(-0.9, 0.9, i / 6.0)
			_box("planks", o + Vector3(s, 0.34 - 0.3 * cos(a), sin(a) * 0.42), Vector3(0.05, 0.05, 0.09), Basis(Vector3.RIGHT, -a), Color.WHITE * 0.8, "planks")
	for s: float in [-1.0, 1.0]:
		_box("planks", o + Vector3(0, 0.46, 0.3 * s), Vector3(0.6, 0.2, 0.04), Basis(Vector3.RIGHT, 0.25 * s), Color.WHITE, "planks")
		_box("planks", o + Vector3(0.6 * s, 0.52, 0), Vector3(0.04, 0.26, 0.3), Basis(), Color.WHITE * 0.92, "planks")
	_box("plaster", o + Vector3(0.05, 0.46, 0), Vector3(0.5, 0.06, 0.26), Basis(), Color(1.15, 1.08, 0.95), "plaster")
	_box("plaster", o + Vector3(-0.34, 0.56, 0), Vector3(0.14, 0.05, 0.18), Basis(), Color(1.25, 1.2, 1.1), "plaster")
	for i in 5:  # 차양
		var a := lerpf(-1.1, 1.1, i / 4.0)
		_box("planks", o + Vector3(-0.42, 0.66 + 0.34 * cos(a), 0.3 * sin(a)), Vector3(0.22, 0.025, 0.1), Basis(Vector3.RIGHT, a), Color.WHITE * 0.9, "planks")


func _p_throne(p: Dictionary) -> void:
	var s := float(p.get("s", 1.0))
	var o := Vector3(float(p["x"]), _y(p, float(p["x"]), float(p["z"])), float(p["z"]))
	_box("masonry", o + Vector3(0, 0.12, 0.1) * s, Vector3(1.0, 0.12, 0.8) * s, Basis(), Color.WHITE, "block_top")
	_box("carved", o + Vector3(0, 0.45, 0) * s, Vector3(0.52, 0.22, 0.42) * s, Basis(), Color.WHITE, "block_top")
	_box("carved", o + Vector3(0, 1.4, -0.4) * s, Vector3(0.56, 1.2, 0.12) * s, Basis(), Color.WHITE, "block_top")
	for q: float in [-1.0, 1.0]:
		_box("carved", o + Vector3(0.52 * q, 0.75, 0.02) * s, Vector3(0.1, 0.34, 0.4) * s, Basis(), Color.WHITE * 0.95, "block_top")
		_cyl("carved", o + Vector3(0.62 * q, 0.2, -0.42) * s, 0.12 * s, 2.7 * s, 8, 0.8)
	for i in 7:  # 등받이의 해살
		var a := PI * (i + 0.5) / 7.0
		_box("carved", o + Vector3(cos(a) * 0.62, 2.55 + sin(a) * 0.5, -0.4) * s, Vector3(0.05, 0.3 + 0.08 * (i % 2), 0.05) * s, Basis(Vector3(0, 0, 1), a - PI * 0.5), Color(1.25, 1.02, 0.6), "carved")

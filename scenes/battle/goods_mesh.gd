extends "res://scenes/battle/store_mesh.gd"
## 입체 상점·살림 물건(2027-01-02 — 시각 리워크 P1 나머지·P2): 계산대·술통 받침·진열장·신도석·책상·상점 진열대·선반·장비 상·서랍장·나무 상자·궤짝·수레·노점. solid_props.gd TABLE이 부른다.
## 옛 그림은 나뭇결이 형태를 덮고 절반 가까이가 새까매 배율 1에서 이름을 맞히기 어려웠다. 크기·발 자리는 키트 그림과 같다(solid_rects.json). 1도트 = 1/32칸.

const STEEL := Color(0.235, 0.235, 0.25)
const LINEN := Color(0.68, 0.62, 0.5)
const BURLAP := Color(0.72, 0.56, 0.35)
const STRAW := Color(0.66, 0.5, 0.21)
const INSIDE := Color(0.17, 0.115, 0.08)  # 가구 속: 어둡되 새까맣지 않게
const POTS := [Color(0.5, 0.3, 0.2), Color(0.34, 0.4, 0.42), Color(0.52, 0.44, 0.3), Color(0.42, 0.24, 0.18)]
const PHIALS := [Color(0.62, 0.16, 0.14), Color(0.2, 0.42, 0.5), Color(0.3, 0.5, 0.22), Color(0.66, 0.5, 0.2), Color(0.44, 0.26, 0.5)]
const AWNING := [Color(0.55, 0.17, 0.13), Color(0.24, 0.36, 0.42), Color(0.56, 0.42, 0.16), Color(0.3, 0.38, 0.2)]


## 나무뿌리·밑동 흙은 먹선 없이(2027-01-02): 2~3도트 굵기에 검은 테까지 두르니 나무 밑에 새까만 거미 같은 얼룩이 됐다
func tree_foot(v: String, o: Dictionary) -> void:
	_plain(func() -> void: super.tree_foot(v, o))


## 먹선 없이 그리는 묶음(상 위 물건·무늬)
func _plain(f: Callable) -> void:
	var was := _food
	_food = true
	f.call()
	_food = was


func _pot(p: Vector3, k := 1.0) -> void:
	_crock(p, 0.095 * k, 0.19 * k, _pick(POTS))


func _phial(p: Vector3, k := 1.0) -> void:
	var c: Color = _pick(PHIALS)
	lathe("m", p, [[0.055 * k, 0.0], [0.065 * k, 0.08 * k], [0.026, 0.13 * k], [0.026, 0.19 * k]], 8, c)
	box(p + Vector3(-0.02, 0.07 * k, 0.06 * k), Vector3(0.016, 0.03 * k, 0.006), c * 2.0)
	box(p + Vector3(0, 0.2 * k, 0), Vector3(0.026, 0.018, 0.026), LINEN * 0.8)


func _sack(p: Vector3, k := 1.0, col := BURLAP) -> void:
	lathe("m", p, [[0.13 * k, 0.0], [0.175 * k, 0.07 * k], [0.16 * k, 0.2 * k], [0.06 * k, 0.33 * k], [0.05 * k, 0.37 * k], [0.1 * k, 0.46 * k]], 10, col * 1.1)
	_plain(func() -> void: box(p + Vector3(0, 0.35 * k, 0.05 * k), Vector3(0.06 * k, 0.02, 0.02), ROAST * 1.2))


## 윗면 널 이음(x를 따라 n장)
func _seams(c: Vector3, hw: float, hd: float, n: int, col: Color) -> void:
	_plain(func() -> void:
		for i in range(1, n):
			box(c + Vector3(0, 0.003, -hd + hd * 2.0 * i / n), Vector3(hw - 0.02, 0.003, 0.016), col))


# ── 계산대 ─────────────────────────────────────────
## 널판 계산대. v: straight · side 옆으로 놓임 · corner ㄱ자 · end_closed · end_open 드나드는 문
func counter(v: String, _o: Dictionary) -> void:
	var wood := _wood(true)
	var h := 0.95
	_stand_at(SOUTH)
	var parts: Array = {"side": [[0.0, -0.12, 0.25, 0.5]], "corner": [[0.0, 0.0, 0.52, 0.25], [0.27, -0.42, 0.25, 0.3]], "end_open": [[-0.12, 0.0, 0.4, 0.25]]}.get(v, [[0.0, 0.0, 0.56, 0.25]])
	for p: Array in parts:
		var c := Vector3(p[0], 0, p[1])
		box(c + Vector3(0, h * 0.5 - 0.03, 0), Vector3(float(p[2]) - 0.03, h * 0.5 - 0.05, float(p[3]) - 0.04), wood * 0.95)
		for i in 3:
			box(c + Vector3((i - 1) * (float(p[2]) - 0.07), h * 0.45, float(p[3]) - 0.03), Vector3(0.04, h * 0.42, 0.025), wood * 1.25)
		_bar_top(c + Vector3(0, h, 0), p[2], p[3], wood)
		_seams(c + Vector3(0, h + 0.002, -0.05), p[2], p[3], 2 if v != "side" else 3, wood * 1.05)
	if v == "end_open":
		box(Vector3(0.36, 0.5, -0.1), Vector3(0.03, 0.4, 0.2), wood * 1.2)
	_ground(SOUTH, _box_pts(0.54, 0.25, h * 0.8))


# ── 술통 받침 ──────────────────────────────────────
## v: empty 빈 틀 · full 통 넷 · tapped 아래 둘에 꼭지
func keg_rack(v: String, _o: Dictionary) -> void:
	var wood := _wood()
	var hw := 0.64
	var h := 1.62
	_low_top = h
	_stand_at(SOUTH)
	for x: float in [-hw + 0.04, hw - 0.04]:
		for z: float in [-0.2, 0.2]:
			box(Vector3(x, h * 0.5, z), Vector3(0.045, h * 0.5, 0.045), wood * 1.1)
		box(Vector3(x, h - 0.04, 0), Vector3(0.04, 0.04, 0.2), wood * 1.4)
	for y: float in [0.16, 0.86]:
		for z: float in [-0.2, 0.2]:
			box(Vector3(0, y, z), Vector3(hw - 0.04, 0.045, 0.04), wood * 1.35)
		if v == "empty":
			for i in 3:
				box(Vector3((i - 1) * 0.36, y - 0.02, 0), Vector3(0.05, 0.03, 0.18), wood * 0.8)
			continue
		for s: float in [-1.0, 1.0]:
			var was := xf
			xf = was * Transform3D(Basis.from_scale(Vector3.ONE * 1.36), Vector3(s * 0.285, y + 0.01, -0.03))
			_keg(Vector3.ZERO, wood * (1.05 if s < 0.0 else 0.95), v == "tapped" and y < 0.5)
			xf = was
	_ground(SOUTH, _box_pts(hw, 0.22, h * 0.7))


# ── 진열장 ─────────────────────────────────────────
## 유리문 진열장. v: empty · curios 수집품 · broken 오른쪽 문이 떨어짐
func glass_case(v: String, _o: Dictionary) -> void:
	var wood := _wood()
	var hw := 0.5
	var h := 2.05
	var z1 := 0.17
	_low_top = h
	_stand_at(SOUTH)
	box(Vector3(0, h * 0.5, -0.19), Vector3(hw, h * 0.5, 0.03), INSIDE * 1.5)
	for s: float in [-1.0, 1.0]:
		box(Vector3(s * (hw - 0.035), h * 0.5, 0), Vector3(0.045, h * 0.5, 0.2), wood * 1.15)
	box(Vector3(0, 0.17, 0.01), Vector3(hw + 0.02, 0.17, 0.21), wood * 1.1)
	box(Vector3(0, h, 0.02), Vector3(hw + 0.05, 0.06, 0.24), wood * 1.55)
	_seams(Vector3(0, h + 0.06, 0.02), hw + 0.05, 0.24, 3, wood * 1.1)
	_plain(func() -> void:
		for s: float in [-1.0, 1.0]:  # 밑 서랍 둘
			box(Vector3(s * 0.25, 0.18, 0.225), Vector3(0.2, 0.09, 0.008), wood * 1.45)
			box(Vector3(s * 0.25, 0.18, 0.24), Vector3(0.05, 0.02, 0.012), GOLD)
		for i in 3:
			var y := 0.4 + i * 0.5
			if i > 0:
				box(Vector3(0, y - 0.02, 0), Vector3(hw - 0.07, 0.025, 0.15), wood * 1.3)
			if v == "empty":
				continue
			for q in 3:
				if v == "broken" and (q == 2 or _r.randf() < 0.4):
					continue
				var p := Vector3(-0.28 + q * 0.28, y + 0.01, 0.04)
				match (i * 3 + q + seed_v) % 6:
					0: lathe("m", p, [[0.05, 0.0], [0.03, 0.06], [0.1, 0.18], [0.1, 0.21]], 10, GOLD * 0.9)  # 잔
					1: _pot(p, 1.15)
					2: ball_sq(p + Vector3(0, 0.11, 0), Vector3(0.1, 0.11, 0.09), IVORY * 0.9)  # 두개골
					3:
						box(p + Vector3(0, 0.05, 0), Vector3(0.1, 0.05, 0.07), Color(0.42, 0.14, 0.12))
						box(p + Vector3(0, 0.115, 0), Vector3(0.085, 0.016, 0.06), IVORY)
					4: ball_sq(p + Vector3(0, 0.12, 0), Vector3(0.1, 0.1, 0.09), Color(0.26, 0.44, 0.5))  # 구슬
					5: _phial(p, 1.25)
	)
	for s: float in [-1.0, 1.0]:  # 유리문: 틀과 비낀 빛 두 줄
		if v == "broken" and s > 0.0:
			continue
		var c := Vector3(s * 0.235, 1.15, z1 + 0.02)
		for q: float in [-1.0, 1.0]:
			box(c + Vector3(q * 0.205, 0, 0), Vector3(0.032, 0.8, 0.02), wood * 1.4)
			box(c + Vector3(0, q * 0.77, 0), Vector3(0.2, 0.035, 0.02), wood * 1.4)
		_plain(func() -> void:
			for q: float in [0.36, -0.3]:
				bar(c + Vector3(-0.1, q - 0.1, 0.02), c + Vector3(0.09, q + 0.14, 0.02), 0.02, Color(0.62, 0.68, 0.68)))
	if v == "broken":
		_stand_at(SOUTH)
		_plain(func() -> void:
			for p: Vector3 in [Vector3(0.1, 0.02, 0.42), Vector3(0.36, 0.02, 0.54), Vector3(-0.12, 0.02, 0.56), Vector3(0.52, 0.02, 0.36)]:
				box(p, Vector3(0.06, 0.016, 0.035), Color(0.55, 0.62, 0.62), Basis(Vector3.UP, p.x * 9.0)))
		box(Vector3(0.62, 0.42, 0.18), Vector3(0.03, 0.42, 0.2), wood * 1.2, Basis(Vector3.BACK, 0.2))
	_ground(SOUTH, _box_pts(hw, 0.2, h * 0.5))


# ── 신도석 ─────────────────────────────────────────
## v: facing_s 이쪽을 봄 · facing_n 등을 보임 · books 기도서 · short 짧은 것(등을 보임)
func pew(v: String, _o: Dictionary) -> void:
	var wood := _wood(true)
	var hw := 0.52 if v == "short" else 0.96
	var back := v in ["facing_n", "short"]
	var h := 1.1
	_low_top = h
	_stand_at(SOUTH, Transform3D(Basis(Vector3.UP, PI if back else 0.0), Vector3.ZERO))
	for s: float in [-1.0, 1.0]:  # 양 끝 판: 위가 둥글게 솟음
		box(Vector3(s * (hw - 0.04), 0.35, 0.0), Vector3(0.045, 0.35, 0.25), wood * 1.15)
		box(Vector3(s * (hw - 0.04), h * 0.5 + 0.06, -0.2), Vector3(0.045, h * 0.5 + 0.06, 0.06), wood * 1.25)
		ball_sq(Vector3(s * (hw - 0.04), h + 0.15, -0.2), Vector3(0.065, 0.06, 0.065), wood * 1.7)
	box(Vector3(0, 0.44, 0.0), Vector3(hw - 0.08, 0.035, 0.22), wood * 1.6)  # 앉는 판
	box(Vector3(0, 0.2, -0.06), Vector3(hw - 0.08, 0.2, 0.03), wood * 0.7)
	box(Vector3(0, 0.74, -0.2), Vector3(hw - 0.08, 0.32, 0.028), wood * (1.2 if back else 0.95))
	box(Vector3(0, h, -0.2), Vector3(hw - 0.06, 0.045, 0.05), wood * 1.65)  # 등받이 윗대
	_plain(func() -> void:
		var z := -0.24 if back else -0.165
		for i in (3 if v == "short" else 5):  # 세로 널 이음
			var n := 3.0 if v == "short" else 5.0
			box(Vector3(lerpf(-hw + 0.24, hw - 0.24, i / (n - 1.0)), 0.74, z), Vector3(0.016, 0.29, 0.008), wood * 0.66)
		if v == "books":
			for x: float in [-0.52, 0.3]:
				box(Vector3(x, 0.51, 0.04), Vector3(0.1, 0.035, 0.075), Color(0.4, 0.14, 0.12), Basis(Vector3.UP, x))
				box(Vector3(x, 0.552, 0.04), Vector3(0.05, 0.008, 0.02), GOLD, Basis(Vector3.UP, x)))
	_ground(SOUTH, _box_pts(hw, 0.24, h * 0.75))


# ── 책상 ───────────────────────────────────────────
## 오른쪽에 서랍 셋. v: intact · cluttered 종이·책·초 · broken 왼쪽 다리가 나감
func desk(v: String, _o: Dictionary) -> void:
	var wood := _wood()
	var hw := 0.8
	var hd := 0.36
	var h := 0.72
	var body := Transform3D(Basis(Vector3.BACK, 0.34), Vector3(0.06, -0.06, 0)) if v == "broken" else Transform3D()
	_stand_at(SOUTH, body)
	box(Vector3(0.02, 0.44, -hd + 0.06), Vector3(hw - 0.06, 0.22, 0.02), wood * 0.55)
	box(Vector3(hw - 0.27, 0.34, 0.0), Vector3(0.22, 0.34, hd - 0.05), wood * 1.05)  # 서랍 몸
	for q: float in [-1.0, 1.0] if v != "broken" else [-1.0]:
		box(Vector3(-hw + 0.08, 0.34, q * (hd - 0.08)), Vector3(0.055, 0.34, 0.055), wood * 0.95)
	box(Vector3(-0.2, h - 0.12, hd - 0.07), Vector3(hw - 0.28, 0.05, 0.025), wood * 0.9)
	_plain(func() -> void:
		for i in 3:
			box(Vector3(hw - 0.27, 0.15 + i * 0.19, hd - 0.04), Vector3(0.185, 0.07, 0.012), wood * 1.4)
			box(Vector3(hw - 0.27, 0.16 + i * 0.19, hd - 0.02), Vector3(0.045, 0.018, 0.012), GOLD * 0.95))
	for i in 3:
		var w := hd * 2.0 / 3.0
		box(Vector3(0, h - 0.035, -hd + w * (i + 0.5)), Vector3(hw, 0.035, w * 0.5), wood * [1.6, 1.48, 1.64][i])
	_plain(func() -> void:
		box(Vector3(0, h + 0.003, hd - 0.03), Vector3(hw, 0.004, 0.022), wood * 1.95)
		if v == "broken":
			return
		box(Vector3(-0.1, h + 0.004, 0.02), Vector3(0.3, 0.005, 0.2), Color(0.2, 0.25, 0.19))  # 가죽 깔판
		if v == "cluttered":
			box(Vector3(-0.17, h + 0.016, 0.03), Vector3(0.14, 0.006, 0.11), CREAM * 1.45, Basis(Vector3.UP, 0.2))
			box(Vector3(0.05, h + 0.022, 0.07), Vector3(0.12, 0.006, 0.1), CREAM * 1.25, Basis(Vector3.UP, -0.3))
			for i in 3:
				box(Vector3(-0.18, h + 0.026, -0.03 + i * 0.05), Vector3(0.09, 0.003, 0.012), INSIDE * 2.2, Basis(Vector3.UP, 0.2))
			for i in 3:
				box(Vector3(0.55, h + 0.045 + i * 0.075, -0.1), Vector3(0.15 - i * 0.015, 0.035, 0.11), [Color(0.4, 0.14, 0.12), Color(0.2, 0.3, 0.36), Color(0.42, 0.34, 0.16)][i], Basis(Vector3.UP, 0.2 * i))
			lathe("m", Vector3(0.28, h, -0.14), [[0.055, 0.0], [0.06, 0.06], [0.035, 0.09]], 8, Color(0.16, 0.17, 0.22))  # 잉크병과 깃
			bar(Vector3(0.28, h + 0.08, -0.14), Vector3(0.38, h + 0.3, -0.16), 0.022, IVORY * 1.1)
			_candle(Vector3(-0.58, h, -0.14), false)
		else:
			_pot(Vector3(0.52, h, -0.08), 1.1))
	_stand_at(SOUTH)
	if v == "broken":
		for p: Vector3 in [Vector3(-0.86, 0.04, 0.3), Vector3(-0.5, 0.04, 0.5), Vector3(-0.15, 0.04, 0.48)]:
			box(p, Vector3(0.15, 0.035, 0.05), wood * 1.4, Basis(Vector3.UP, p.x * 2.0))
	_ground(SOUTH, _box_pts(hw, hd, h * 0.8))


# ── 상점 진열대 ────────────────────────────────────
## 앞이 트인 두 칸 선반. v: busy · tidy · closed 천을 덮음
func shop_counter(v: String, _o: Dictionary) -> void:
	var wood := _wood()
	var hw := 0.88
	var hd := 0.29
	var h := 0.92
	_low_top = h
	_stand_at(SOUTH)
	box(Vector3(0, h * 0.5, -hd + 0.06), Vector3(hw - 0.04, h * 0.5 - 0.02, 0.02), INSIDE * 1.5)
	box(Vector3(0, 0.06, 0), Vector3(hw, 0.06, hd), wood * 1.05)
	for x: float in [-hw + 0.045, 0.0, hw - 0.045]:
		box(Vector3(x, h * 0.5, 0), Vector3(0.045, h * 0.5 - 0.03, hd - 0.02), wood * 1.25)
	box(Vector3(0, 0.47, 0), Vector3(hw - 0.06, 0.025, hd - 0.05), wood * 1.3)
	_r.seed = seed_v * 7 + 2
	_plain(func() -> void:
		for y: float in [0.12, 0.5]:
			for s: float in [-1.0, 1.0]:
				for i in 3:
					if _r.randf() < (0.15 if v == "busy" else 0.4):
						continue
					_ware(Vector3(s * 0.44 + (i - 1) * 0.23, y, 0.1), ["pot", "phial", "box"][_r.randi() % 3], 0.95))
	_bar_top(Vector3(0, h, 0), hw + 0.02, hd + 0.02, wood)
	if v == "closed":  # 덮은 천: 윗면과 앞으로 늘어진 자락(주름마다 명암)
		box(Vector3(0.04, h + 0.03, -0.01), Vector3(0.76, 0.03, hd), LINEN * 1.2)
		ball_sq(Vector3(-0.24, h + 0.05, -0.04), Vector3(0.2, 0.15, 0.15), LINEN * 1.1)
		ball_sq(Vector3(0.3, h + 0.05, 0.0), Vector3(0.24, 0.1, 0.16), LINEN * 1.1)
		for i in 8:
			var x := -0.72 + (i + 0.5) * 0.19
			var ln := 0.15 + 0.03 * ((i * 5 + seed_v) % 3)
			box(Vector3(x, h - ln + 0.05, hd + 0.035), Vector3(0.095, ln, 0.022), LINEN * [1.05, 0.82][i % 2])
	else:
		_plain(func() -> void:
			_scales(Vector3(-0.56, h, -0.02))
			box(Vector3(0.0, h + 0.012, 0.08), Vector3(0.13, 0.008, 0.09), CREAM * 1.35, Basis(Vector3.UP, -0.15))  # 장부
			box(Vector3(0.0, h + 0.022, 0.08), Vector3(0.012, 0.004, 0.09), INSIDE * 2.5, Basis(Vector3.UP, -0.15))
			for i in 3:
				disc_flat(Vector3(0.25 + 0.045 * (i % 2), h + 0.02 + i * 0.012, 0.1 - 0.05 * i), 0.045, GOLD_L * 0.8)
			if v == "busy":
				_ware(Vector3(0.44, h, -0.05), "pot", 1.2)
				_ware(Vector3(0.62, h, 0.05), "phial", 1.1)
				_ware(Vector3(0.76, h, -0.06), "phial", 1.25))
	_ground(SOUTH, _box_pts(hw, hd, h * 0.8))


func _scales(p: Vector3) -> void:
	lathe("m", p, [[0.08, 0.0], [0.08, 0.025], [0.02, 0.04]], 8, GOLD * 0.7)
	bar(p + Vector3(0, 0.03, 0), p + Vector3(0, 0.36, 0), 0.02, GOLD)
	bar(p + Vector3(-0.17, 0.33, 0), p + Vector3(0.17, 0.33, 0), 0.02, GOLD_L * 0.9)
	for s: float in [-1.0, 1.0]:
		lathe("m", p + Vector3(s * 0.17, 0.14, 0), [[0.02, 0.0], [0.075, 0.045]], 8, GOLD * 0.85)
		box(p + Vector3(s * 0.17, 0.25, 0), Vector3(0.016, 0.07, 0.01), GOLD * 0.6)


## 선반 물건 하나
func _ware(p: Vector3, kind: String, k := 1.0) -> void:
	match kind:
		"pot": _pot(p, k)
		"phial": _phial(p, k)
		"box":
			var c: Color = _pick([Color(0.44, 0.3, 0.17), Color(0.36, 0.17, 0.13), Color(0.26, 0.32, 0.3)])
			box(p + Vector3(0, 0.07 * k, 0), Vector3(0.09, 0.07, 0.07) * k, c)
			box(p + Vector3(0, 0.145 * k, 0), Vector3(0.095, 0.016, 0.075) * k, c * 1.5)
		"loaf": _loaf(p, 0.11 * k)
		"cheese": _cheese(p)
		"sack": ball_sq(p + Vector3(0, 0.1 * k, 0), Vector3(0.11, 0.11, 0.09) * k, LINEN)
		"bundle":  # 묶은 말린 것
			ball_sq(p + Vector3(0, 0.07 * k, 0), Vector3(0.11, 0.07, 0.07) * k, GREEN * 0.9)
		"coil":
			lathe("m", p, [[0.1 * k, 0.0], [0.11 * k, 0.04], [0.1 * k, 0.1 * k]], 10, STRAW * 0.8)
			disc_flat(p + Vector3(0, 0.1 * k, 0), 0.1 * k, STRAW * 1.1)
			disc_flat(p + Vector3(0, 0.105 * k, 0), 0.045 * k, INSIDE)
		"tool":
			bar(p + Vector3(-0.05, 0.02, 0), p + Vector3(0.02, 0.26 * k, -0.02), 0.022, _wood() * 1.4)
			box(p + Vector3(0.02, 0.25 * k, 0), Vector3(0.075, 0.035, 0.03) * k, STEEL * 2.0)
		_:
			box(p + Vector3(0, 0.1 * k, 0), Vector3(0.05, 0.1, 0.05) * k, STEEL * 1.6)
			box(p + Vector3(0, 0.21 * k, 0), Vector3(0.06, 0.02, 0.06) * k, STEEL * 2.3)


# ── 상점 선반 ──────────────────────────────────────
## v: provisions 먹을 것 · potions 물약 · hardware 연장 · sparse 거의 빔 · empty
func goods_shelf(v: String, _o: Dictionary) -> void:
	var wood := _wood()
	var hw := 0.7
	var h := 2.2
	_low_top = h
	_stand_at(SOUTH)
	box(Vector3(0, h * 0.5, -0.18), Vector3(hw, h * 0.5, 0.025), wood * 0.5)
	for s: float in [-1.0, 1.0]:
		box(Vector3(s * (hw - 0.04), h * 0.5, 0), Vector3(0.045, h * 0.5, 0.19), wood * 1.2)
	box(Vector3(0, h, 0.01), Vector3(hw + 0.04, 0.05, 0.23), wood * 1.55)
	_seams(Vector3(0, h + 0.05, 0.01), hw + 0.04, 0.23, 3, wood * 1.1)
	box(Vector3(0, 0.05, 0.01), Vector3(hw + 0.01, 0.05, 0.2), wood * 0.95)
	var kinds: Array = {"provisions": ["loaf", "pot", "sack", "cheese", "bundle"], "potions": ["phial", "phial", "phial", "pot"], "hardware": ["tool", "coil", "box", "lamp", "pot"]}.get(v, ["pot", "box", "sack"])
	var fill: float = {"sparse": 0.25, "empty": 0.0}.get(v, 0.94)
	_r.seed = seed_v * 13 + 5
	for i in 4:
		var y := 0.13 + i * 0.52
		box(Vector3(0, y - 0.03, 0.01), Vector3(hw - 0.07, 0.03, 0.17), wood * 1.45)
		_plain(func() -> void:
			var x := -hw + 0.2
			while x < hw - 0.12:
				var kd: String = kinds[_r.randi() % kinds.size()]
				if _r.randf() < fill:
					_ware(Vector3(x, y, 0.06), kd, _r.randf_range(1.05, 1.35) if i > 0 else 1.35)
				x += 0.17 if kd == "phial" else 0.25)
	_ground(SOUTH, _box_pts(hw, 0.2, h * 0.5))


# ── 장비 상 ────────────────────────────────────────
## v: full 투구·방패·검 · picked 거의 팔린 상
func gear_table(v: String, _o: Dictionary) -> void:
	var wood := _wood()
	var hw := 0.78
	var hd := 0.34
	var h := 0.74
	_stand_at(SOUTH)
	_legs(hw, hd, h, wood)
	_top(hw, hd, h, wood)
	_plain(func() -> void:
		box(Vector3(0, h + 0.006, 0), Vector3(0.62, 0.006, hd - 0.02), Color(0.36, 0.13, 0.12))  # 깔개 천
		lathe("m", Vector3(0.5, h, -0.1), [[0.13, 0.0], [0.14, 0.1], [0.1, 0.2], [0.02, 0.26]], 10, PEWTER * 1.05)  # 투구
		box(Vector3(0.5, h + 0.09, 0.035), Vector3(0.075, 0.018, 0.012), INSIDE)
		bar(Vector3(-0.56, h + 0.035, 0.18), Vector3(0.2, h + 0.035, 0.12), 0.024, PEWTER * 1.7)  # 검
		bar(Vector3(0.2, h + 0.035, 0.04), Vector3(0.22, h + 0.035, 0.2), 0.022, GOLD)
		bar(Vector3(0.21, h + 0.035, 0.12), Vector3(0.36, h + 0.035, 0.11), 0.022, ROAST * 1.4)
		if v == "full":
			disc_flat(Vector3(-0.38, h + 0.03, -0.08), 0.19, Color(0.24, 0.34, 0.42))  # 방패
			inlay_at(Vector3(-0.38, h + 0.035, -0.08), 0.2, PEWTER * 1.3)
			disc_flat(Vector3(-0.38, h + 0.05, -0.08), 0.05, GOLD_L * 0.8)
			bar(Vector3(0.0, h + 0.035, -0.18), Vector3(0.2, h + 0.035, -0.08), 0.022, PEWTER * 1.6))
	_ground(SOUTH, _box_pts(hw, hd, h))


# ── 서랍장 ─────────────────────────────────────────
## v: closed · open 가운데 서랍이 열려 옷이 보임
func dresser(v: String, _o: Dictionary) -> void:
	var wood := _wood()
	var hw := 0.49
	var hd := 0.24
	var h := 1.0
	_low_top = h
	_stand_at(SOUTH)
	for s: float in [-1.0, 1.0]:
		box(Vector3(s * (hw - 0.07), 0.05, hd - 0.06), Vector3(0.05, 0.05, 0.05), wood * 0.9)
	box(Vector3(0, h * 0.5 + 0.03, 0), Vector3(hw - 0.02, h * 0.5 - 0.05, hd - 0.02), wood * 1.0)
	box(Vector3(0, h, 0.01), Vector3(hw + 0.03, 0.045, hd + 0.03), wood * 1.6)
	_seams(Vector3(0, h + 0.045, 0.01), hw + 0.03, hd + 0.03, 2, wood * 1.15)
	for i in 3:
		var y := 0.24 + i * 0.28
		var out := 0.15 if v == "open" and i == 1 else 0.0
		if out > 0.0:
			box(Vector3(0, y, hd + out * 0.5), Vector3(hw - 0.08, 0.1, out * 0.5), wood * 1.3)
			_plain(func() -> void:
				box(Vector3(0, y + 0.1, hd + out * 0.45), Vector3(hw - 0.11, 0.02, out * 0.4), INSIDE)
				ball_sq(Vector3(-0.12, y + 0.11, hd + out * 0.45), Vector3(0.17, 0.05, 0.06), Color(0.24, 0.34, 0.46))
				ball_sq(Vector3(0.2, y + 0.11, hd + out * 0.45), Vector3(0.12, 0.05, 0.06), LINEN * 1.2))
		_plain(func() -> void:
			if out == 0.0:
				box(Vector3(0, y, hd - 0.012), Vector3(hw - 0.07, 0.125, 0.006), wood * 0.55)  # 서랍 둘레 틈
			box(Vector3(0, y, hd + out), Vector3(hw - 0.1, 0.095, 0.014), wood * 1.38)
			for s: float in [-1.0, 1.0]:
				box(Vector3(s * 0.2, y, hd + out + 0.025), Vector3(0.045, 0.024, 0.014), GOLD))
	_plain(func() -> void:
		box(Vector3(0, h + 0.047, -0.02), Vector3(0.2, 0.004, 0.13), LINEN * 1.25)
		_pot(Vector3(-0.3, h + 0.045, -0.04), 1.05)
		_candle(Vector3(0.3, h + 0.045, -0.04), false))
	_ground(SOUTH, _box_pts(hw, hd, h * 0.7))


# ── 나무 상자 ──────────────────────────────────────
## v: intact · open 뚜껑 열린 상자 · broken 부서짐 · stack 셋을 쌓음
func crate(v: String, _o: Dictionary) -> void:
	var wood := _wood() * 1.06
	if v == "stack":
		_low_top = 1.35
		for p: Array in [[-0.36, 0.0, 0.0, 0.33], [0.35, 0.0, 0.05, 0.31], [-0.1, 0.66, -0.05, 0.29]]:
			_stand_at(SOUTH - 0.06, Transform3D(Basis(Vector3.UP, 0.05 * (p[0] + 0.3)), Vector3(p[0], p[1], p[2])))
			_crate_body(p[3], float(p[3]) * 2.0, wood * (1.0 if p[0] < 0.0 else 0.92), "")
		_ground(SOUTH - 0.06, _box_pts(0.66, 0.3, 0.9))
		return
	_stand_at(SOUTH)
	_low_top = 0.9
	_crate_body(0.32, 0.64, wood, v)
	_stand_at(SOUTH)
	match v:
		"open":  # 뚜껑을 옆에 기대 둠
			box(Vector3(0.43, 0.27, 0.12), Vector3(0.03, 0.27, 0.27), wood * 1.25, Basis(Vector3.BACK, 0.32))
		"broken":
			for p: Vector3 in [Vector3(-0.58, 0.03, 0.02), Vector3(-0.36, 0.03, 0.5), Vector3(0.14, 0.03, 0.58), Vector3(0.6, 0.03, 0.34)]:
				box(p, Vector3(0.17, 0.028, 0.05), wood * 1.45, Basis(Vector3.UP, p.x * 3.1 + 0.4))
	_ground(SOUTH, _box_pts(0.31, 0.3, 0.6))


## 상자 몸: 널 세 장 위에 밝은 틀과 빗장(앞면), 윗면 널 셋
func _crate_body(r: float, h: float, wood: Color, v: String) -> void:
	var top := h * (0.62 if v == "broken" else 1.0)
	box(Vector3(0, top * 0.5, 0), Vector3(r - 0.025, top * 0.5, r - 0.025), wood * 0.72)
	_plain(func() -> void:
		for i in 2:
			box(Vector3((i - 0.5) * r * 0.66, top * 0.5, r - 0.02), Vector3(0.016, top * 0.5 - 0.06, 0.006), wood * 0.4))
	for s: float in [-1.0, 1.0]:  # 앞 틀
		var hh := h if v != "broken" or s < 0.0 else top
		box(Vector3(s * (r - 0.04), hh * 0.5, r - 0.02), Vector3(0.05, hh * 0.5, 0.03), wood * 1.12)
		box(Vector3(s * (r - 0.03), top * 0.5, 0), Vector3(0.032, top * 0.5, r - 0.03), wood * 1.1)
	box(Vector3(0, 0.05, r - 0.02), Vector3(r - 0.05, 0.05, 0.028), wood * 1.0)
	box(Vector3(0, top - 0.05, r - 0.02), Vector3(r - 0.05, 0.05, 0.028), wood * 1.15)
	_plain(func() -> void: bar(Vector3(-r + 0.1, 0.1, r + 0.0), Vector3(r - 0.1, top - 0.1, r + 0.0), 0.04, wood * 1.02))
	if v in ["open", "broken"]:
		_plain(func() -> void:
			box(Vector3(0, top + 0.003, 0), Vector3(r - 0.07, 0.004, r - 0.07), INSIDE)
			if v == "open":
				ball_sq(Vector3(-0.05, top, 0), Vector3(0.2, 0.06, 0.18), STRAW * 1.1)
				for p: Vector3 in [Vector3(-0.12, top + 0.05, 0.04), Vector3(0.02, top + 0.06, -0.06), Vector3(0.08, top + 0.04, 0.08)]:
					ball_sq(p, Vector3(0.065, 0.06, 0.06), APPLE * 1.2)
			else:
				ball_sq(Vector3(0.0, top - 0.02, 0), Vector3(0.18, 0.06, 0.16), STRAW * 0.8))
	else:
		for i in 3:
			box(Vector3(0, top + 0.02, (i - 1) * r * 0.64), Vector3(r, 0.022, r * 0.32), wood * [1.38, 1.26, 1.42][i])
		_seams(Vector3(0, top + 0.042, 0), r, r * 0.96, 3, wood * 0.7)
		for x: float in [-r + 0.05, r - 0.05]:  # 덮개 양 끝의 덧댄 널
			box(Vector3(x, top + 0.05, 0), Vector3(0.05, 0.014, r), wood * 1.55)
		_plain(func() -> void:  # 뚜껑 밑 그늘 한 줄: 윗면과 앞면을 가른다
			box(Vector3(0, top - 0.016, r + 0.012), Vector3(r - 0.01, 0.02, 0.006), wood * 0.3)
			if v == "":  # 쌓은 상자: 옆 상자와 붙는 모서리에도 어두운 줄
				for s: float in [-1.0, 1.0]:
					box(Vector3(s * (r - 0.012), top * 0.5, r + 0.012), Vector3(0.016, top * 0.5, 0.006), wood * 0.62)
				box(Vector3(0, 0.014, r + 0.012), Vector3(r, 0.016, 0.006), wood * 0.62))


# ── 궤짝 ───────────────────────────────────────────
## 둥근 뚜껑에 쇠테 셋. v: closed · locked 자물쇠 · open 금화가 보임 · empty 열린 빈 궤 · broken
func chest(v: String, _o: Dictionary) -> void:
	var wood := _wood() * Color(1.05, 0.98, 0.9)
	var hw := 0.38
	var hd := 0.22
	var h := 0.34
	_low_top = 0.9
	_stand_at(SOUTH)
	box(Vector3(0, h * 0.5, 0), Vector3(hw, h * 0.5, hd), wood * 1.2)
	box(Vector3(0, 0.03, 0), Vector3(hw + 0.02, 0.03, hd + 0.02), STEEL * 1.1)
	_plain(func() -> void:
		for x: float in [-hw + 0.06, hw - 0.06]:
			box(Vector3(x, h * 0.5 + 0.02, hd), Vector3(0.035, h * 0.5 - 0.02, 0.014), STEEL * 1.7)
		box(Vector3(0, h * 0.52, hd), Vector3(hw - 0.1, 0.016, 0.008), wood * 0.7))
	var was := xf
	if v in ["closed", "locked"]:
		xf = was * Transform3D(Basis(Vector3.BACK, PI * 0.5), Vector3(hw, h, 0))
		lathe("m", Vector3.ZERO, [[0.0, 0.0], [hd, 0.0], [hd, hw * 2.0], [0.0, hw * 2.0]], 14, wood * 1.5)
		_plain(func() -> void:
			for y: float in [0.025, hw * 2.0 - 0.095]:
				lathe("m", Vector3.ZERO, [[hd, y], [hd + 0.03, y + 0.004], [hd + 0.03, y + 0.07], [hd, y + 0.074]], 14, STEEL * 1.9))
		xf = was
		box(Vector3(0, h, hd), Vector3(hw + 0.01, 0.026, 0.022), STEEL * 1.5)
		_plain(func() -> void:
			var k := 1.35 if v == "locked" else 1.0
			box(Vector3(0, h - 0.03, hd + 0.03), Vector3(0.06, 0.07, 0.02) * k, GOLD * 1.05)
			box(Vector3(0, h - 0.045, hd + 0.055), Vector3(0.018, 0.03, 0.006), INSIDE))
	else:
		_plain(func() -> void: box(Vector3(0, h + 0.002, 0), Vector3(hw - 0.04, 0.004, hd - 0.04), INSIDE))
		if v != "broken":  # 뒤로 젖힌 뚜껑: 속이 이쪽을 봄
			box(Vector3(0, h + 0.15, -hd - 0.05), Vector3(hw, 0.16, 0.05), wood * 1.3, Basis(Vector3.RIGHT, -0.22))
			_plain(func() -> void: box(Vector3(0, h + 0.15, -hd + 0.01), Vector3(hw - 0.05, 0.11, 0.008), wood * 0.55, Basis(Vector3.RIGHT, -0.22)))
		if v == "open":
			_plain(func() -> void:
				ball_sq(Vector3(0, h, 0), Vector3(hw - 0.07, 0.08, hd - 0.05), GOLD * 0.95)
				_r.seed = seed_v + 3
				for i in 9:
					box(Vector3(_r.randf_range(-0.24, 0.24), h + 0.06 + _r.randf() * 0.02, _r.randf_range(-0.08, 0.12)), Vector3(0.03, 0.018, 0.026), GOLD_L * _r.randf_range(0.75, 1.1))
				box(Vector3(0.14, h + 0.085, 0.02), Vector3(0.035, 0.03, 0.03), Color(0.75, 0.16, 0.16)))
		elif v == "broken":
			_stand_at(SOUTH)
			box(Vector3(0.5, 0.14, 0.34), Vector3(hw * 0.85, 0.05, 0.19), wood * 1.35, Basis(Vector3.UP, -0.35) * Basis(Vector3.RIGHT, 0.5))
			box(Vector3(-0.5, 0.03, 0.3), Vector3(0.12, 0.028, 0.045), wood * 1.45, Basis(Vector3.UP, 0.5))
			_plain(func() -> void: disc_flat(Vector3(-0.2, 0.02, 0.44), 0.045, GOLD_L * 0.8))
	_stand_at(SOUTH)
	_ground(SOUTH, _box_pts(hw, hd, 0.5))


# ── 수레 ───────────────────────────────────────────
## 손잡이는 왼쪽(서). v: empty · sacks · barrels · hay · broken 바퀴가 빠져 기움
func cart(v: String, _o: Dictionary) -> void:
	var wood := _wood()
	var hw := 0.82
	var hd := 0.33
	var y0 := 0.5
	_low_top = 1.2
	var body := Transform3D(Basis(Vector3.BACK, -0.2), Vector3(0.1, -0.2, 0)) if v == "broken" else Transform3D(Basis(), Vector3(0.1, 0, 0))
	_stand_at(SOUTH, body)
	box(Vector3(0, y0, 0), Vector3(hw, 0.035, hd), wood * 1.4)  # 바닥 널
	_plain(func() -> void:
		for i in 2:
			box(Vector3(0, y0 + 0.037, (i - 0.5) * hd * 0.7), Vector3(hw - 0.04, 0.003, 0.016), wood * 0.85))
	_slats(Vector3(0, y0, -hd), hw, wood * 1.15)
	_cart_load(v, y0, hw, wood)
	_slats(Vector3(0, y0, hd), hw, wood * 1.35)
	for s: float in [-1.0, 1.0]:
		box(Vector3(s * hw, y0 + 0.15, 0), Vector3(0.035, 0.15, hd), wood * (1.2 if s < 0.0 else 1.0))
		if v != "broken" or s < 0.0:
			bar(Vector3(-hw + 0.1, y0 - 0.02, s * 0.2), Vector3(-1.7, 0.3, s * 0.22), 0.042, wood * 1.5)  # 채
	if v != "broken":
		bar(Vector3(-1.62, 0.33, -0.22), Vector3(-1.62, 0.33, 0.22), 0.036, wood * 1.3)
		box(Vector3(-1.05, 0.2, 0.2), Vector3(0.032, 0.21, 0.032), wood * 0.9)  # 받침 다리
		_wheel(Transform3D(Basis(Vector3.RIGHT, PI * 0.5), Vector3(0.2, 0.43, -hd - 0.06)), wood)
		_wheel(Transform3D(Basis(Vector3.RIGHT, PI * 0.5), Vector3(0.2, 0.43, hd + 0.09)), wood)
	else:
		bar(Vector3(-hw + 0.1, y0 - 0.02, 0.2), Vector3(-1.1, 0.36, 0.22), 0.042, wood * 1.5)
		_stand_at(SOUTH)
		_wheel(Transform3D(Basis(Vector3.RIGHT, 0.12), Vector3(0.66, 0.07, 0.62)), wood)
		_sack(Vector3(-0.3, 0, 0.62), 0.9)
		_plain(func() -> void: disc_flat(Vector3(-0.1, 0.015, 0.74), 0.12, STRAW))
	_ground(SOUTH, _box_pts(0.95, 0.4, 0.75))


## 수레 옆 널: 아래위 두 줄과 기둥 넷
func _slats(c: Vector3, hw: float, col: Color) -> void:
	box(c + Vector3(0, 0.08, 0), Vector3(hw, 0.055, 0.025), col)
	box(c + Vector3(0, 0.25, 0), Vector3(hw, 0.055, 0.025), col * 1.15)
	for i in 4:
		box(c + Vector3(lerpf(-hw + 0.05, hw - 0.05, i / 3.0), 0.17, 0.03 if c.z > 0.0 else 0.0), Vector3(0.04, 0.19, 0.025), col * 0.85)


func _wheel(at: Transform3D, wood: Color) -> void:
	var was := xf
	xf = was * at
	var r := 0.42
	lathe("m", Vector3.ZERO, [[r - 0.075, -0.035], [r, -0.035], [r, 0.035], [r - 0.075, 0.035], [r - 0.075, -0.035]], 18, wood * 1.25)
	for i in 4:
		var d := Vector3(cos(PI * i / 4.0 + 0.2), 0, sin(PI * i / 4.0 + 0.2)) * (r - 0.05)
		bar(-d, d, 0.026, wood * 1.55)
	lathe("m", Vector3.ZERO, [[0.0, -0.06], [0.08, -0.06], [0.08, 0.06], [0.0, 0.06]], 8, STEEL * 1.6)
	xf = was


func _cart_load(v: String, y0: float, hw: float, wood: Color) -> void:
	match v:
		"sacks":
			for i in 4:
				_sack(Vector3(-0.54 + i * 0.36, y0 + 0.04, -0.06 + 0.1 * (i % 2)), 1.12, [BURLAP, BURLAP * 0.82, LINEN, BURLAP * 0.93][i])
		"barrels":
			var was := xf
			for i in 3:
				xf = was * Transform3D(Basis(), Vector3(-0.52 + i * 0.52, y0 + 0.03, 0))
				_cask_body(0.23, 0.56, wood * [1.1, 1.0, 1.15][i], "lid")
			xf = was
		"hay":
			for p: Array in [[Vector3(-0.38, 0.3, 0), Vector3(0.44, 0.28, 0.32)], [Vector3(0.36, 0.3, 0), Vector3(0.46, 0.3, 0.32)], [Vector3(0.0, 0.5, -0.02), Vector3(0.5, 0.26, 0.28)]]:
				ball_sq(p[0] + Vector3(0, y0, 0), p[1], STRAW * 1.05)
			_r.seed = seed_v + 9
			_plain(func() -> void:
				for i in 46:  # 짚 다발: 더미 겉에 비낀 줄 두 단
					var m: Array = [[Vector3(-0.38, 0.3, 0), Vector3(0.44, 0.28, 0.32)], [Vector3(0.36, 0.3, 0), Vector3(0.46, 0.3, 0.32)], [Vector3(0.0, 0.5, -0.02), Vector3(0.5, 0.26, 0.28)]][i % 3]
					var d := Vector3(_r.randf_range(-0.9, 0.9), _r.randf_range(0.0, 1.0), _r.randf_range(0.0, 1.0)).normalized()
					var q: Vector3 = m[0] + Vector3(0, y0, 0) + d * m[1] * 1.03
					bar(q, q + Vector3(_r.randf_range(-0.1, 0.1), -0.07, 0.03), 0.018, STRAW * _pick([1.5, 1.35, 0.7])))
			bar(Vector3(-0.3, y0 + 0.5, -0.05), Vector3(-0.66, y0 + 0.98, -0.16), 0.03, wood * 1.5)  # 꽂아 둔 갈퀴 자루
		"broken":
			_sack(Vector3(-0.5, y0 + 0.04, 0), 0.9, BURLAP * 0.85)


# ── 노점 ───────────────────────────────────────────
## 줄무늬 차양 밑의 상. v: produce · bread · pottery · fish · cloth · empty · wrecked. opts "col": 차양 색(#rrggbb)
func market_stall(v: String, o: Dictionary) -> void:
	var wood := _wood()
	var hw := 0.92
	var h := 0.8
	var dye: Color = _c(o.get("col"), AWNING[({"produce": 3, "bread": 2, "pottery": 1, "fish": 1, "cloth": 0}.get(v, seed_v)) % 4])
	if v == "wrecked":
		_stall_wreck(wood, dye)
		return
	_low_top = 2.6
	_stand_at(SOUTH)
	for s: float in [-1.0, 1.0]:
		box(Vector3(s * (hw - 0.05), 1.26, -0.38), Vector3(0.045, 1.26, 0.045), wood * 0.95)
		box(Vector3(s * (hw - 0.05), 0.98, 0.4), Vector3(0.045, 0.98, 0.045), wood * 1.2)
	box(Vector3(0, h * 0.5, -0.3), Vector3(hw - 0.1, h * 0.5, 0.02), wood * 0.5)
	box(Vector3(0, h - 0.04, 0.02), Vector3(hw, 0.04, 0.36), wood * 1.5)
	box(Vector3(0, h - 0.24, 0.36), Vector3(hw - 0.08, 0.16, 0.022), wood * 1.15)  # 앞 가림판
	_plain(func() -> void:
		for i in 4:
			box(Vector3((i - 1.5) * 0.42, h - 0.24, 0.384), Vector3(0.016, 0.15, 0.006), wood * 0.75)
		box(Vector3(0, h + 0.002, 0.35), Vector3(hw, 0.004, 0.024), wood * 1.9)
		if v != "empty":
			_stall_goods(v, h))
	# 차양: 남쪽으로 숙인 줄무늬 널판과 앞자락
	var a := Vector3(0, 2.6, -0.5)
	var b := Vector3(0, 1.98, 0.54)
	var slope := Basis(Vector3.RIGHT, atan2(a.y - b.y, b.z - a.z))
	var mid := (a + b) * 0.5
	var ln := (b - a).length() * 0.5
	var n := 8
	var half := (hw + 0.06) / n
	for i in n:
		var x := -hw - 0.06 + half * (2 * i + 1)
		var col := LINEN * 1.12 if i % 2 == 0 else dye
		if v == "empty":
			col = LINEN * (1.05 if i % 2 == 0 else 0.97)
		box(mid + Vector3(x, 0, 0), Vector3(half, 0.025, ln), col * 1.18, slope)
		box(b + Vector3(x, -0.07, 0.01), Vector3(half, 0.07, 0.02), col * 0.88)
		_plain(func() -> void: box(b + Vector3(x, -0.16, 0.01), Vector3(half * 0.55, 0.026, 0.02), col * 0.92))
	_ground(SOUTH, _box_pts(hw, 0.42, 1.2))


func _stall_goods(v: String, h: float) -> void:
	_r.seed = seed_v * 5 + 1
	match v:
		"produce", "bread", "fish":
			for i in 3:  # 얕은 나무 그릇 셋에 담아 둠
				var c := Vector3(-0.58 + i * 0.58, h, 0.08)
				box(c + Vector3(0, 0.03, 0), Vector3(0.25, 0.03, 0.2), _wood() * 1.1)
				box(c + Vector3(0, 0.062, 0), Vector3(0.22, 0.004, 0.17), INSIDE * 1.6)
				for q in 6:
					var p := c + Vector3((q % 3 - 1) * 0.14, 0.07, 0.07 - 0.13 * (q / 3))
					match v:
						"produce": ball_sq(p + Vector3(0, 0.05, 0), Vector3(0.07, 0.065, 0.06), [APPLE, GREEN * 1.15, Color(0.86, 0.52, 0.14)][i] * (1.15 if q % 2 == 0 else 1.0))
						"bread":
							if q % 2 == 0:
								_loaf(p + Vector3(0, 0, 0.0 if q < 3 else -0.02), 0.11)
						_:
							ball_sq(p + Vector3(0, 0.03, 0), Vector3(0.1, 0.035, 0.035), Color(0.5, 0.58, 0.6) * (1.2 if q % 2 == 0 else 0.95))
							box(p + Vector3(0.1, 0.03, 0), Vector3(0.025, 0.035, 0.016), Color(0.36, 0.44, 0.48))
		"pottery":
			for i in 6:
				_pot(Vector3(-0.7 + i * 0.28, h, 0.14 - 0.16 * (i % 2)), _r.randf_range(1.15, 1.6))
		"cloth":
			for i in 5:  # 둘둘 만 천
				var col: Color = [Color(0.5, 0.15, 0.14), Color(0.22, 0.34, 0.46), Color(0.58, 0.42, 0.15), Color(0.28, 0.38, 0.22), Color(0.42, 0.25, 0.44)][(i + seed_v) % 5]
				bar(Vector3(-0.66 + i * 0.33, h + 0.08, -0.16), Vector3(-0.66 + i * 0.33, h + 0.08, 0.26), 0.11, col)
				box(Vector3(-0.66 + i * 0.33, h + 0.08, 0.27), Vector3(0.06, 0.05, 0.01), col * 1.6)


func _stall_wreck(wood: Color, dye: Color) -> void:
	_stand_at(SOUTH, Transform3D(Basis(Vector3.BACK, 0.16), Vector3(0.1, 0.12, -0.05)))
	box(Vector3(0, 0.5, 0), Vector3(0.84, 0.04, 0.3), wood * 1.5)
	_stand_at(SOUTH)
	for p: Array in [[Vector3(0.9, 0, -0.2), Vector3(1.0, 1.5, -0.3), 0.045], [Vector3(0.72, 0, 0.22), Vector3(0.76, 0.62, 0.2), 0.045], [Vector3(-0.62, 0, -0.18), Vector3(-0.64, 0.5, -0.2), 0.045], [Vector3(0.96, 1.3, -0.3), Vector3(0.5, 0.72, 0.0), 0.04]]:
		bar(p[0], p[1], p[2], wood * 1.1)
	for i in 6:  # 내려앉은 차양
		var col := LINEN * 1.1 if i % 2 == 0 else dye
		box(Vector3(-0.92 + i * 0.22, 0.2 - 0.02 * absf(i - 2.0), 0.36 - 0.02 * i), Vector3(0.11, 0.025, 0.34), col * 1.15, Basis(Vector3.RIGHT, 0.34))
	box(Vector3(0.66, 0.03, 0.5), Vector3(0.18, 0.03, 0.05), wood * 1.4, Basis(Vector3.UP, 0.5))
	_ground(SOUTH, _box_pts(0.9, 0.36, 0.5))

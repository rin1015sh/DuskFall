extends "res://scenes/battle/grand_mesh.gd"
## 입체 소품 그물(2026-12-28): scenes/kit/solid_props.gd TABLE이 부른다 — 함수(갈래 v, opts).
## 좌표: 원점 = 칸 가운데 바닥, 1 = 한 칸, z 남(카메라 쪽). 색은 맵 옷(theme)과 자리(seed_v)로 갈린다.

var seed_v := 0
var theme := ""
var xf := Transform3D()
var _r := RandomNumberGenerator.new()


## 씨앗을 주지 않은 난수는 맵을 열 때마다 다르다 — 거인 계단의 돌 배치가 매번 바뀌었다
func reseed(v: int) -> void:
	seed_v = v
	_r.seed = v + 1

const BOOKS := [Color(0.3, 0.05, 0.05), Color(0.05, 0.1, 0.27), Color(0.06, 0.2, 0.1), Color(0.44, 0.27, 0.07), Color(0.17, 0.06, 0.22), Color(0.2, 0.1, 0.05), Color(0.56, 0.47, 0.32), Color(0.05, 0.21, 0.23), Color(0.07, 0.06, 0.07), Color(0.36, 0.14, 0.06)]
## 이불·천 색: 지역마다 다르다 [바탕, 무늬]
const QUILTS := {
	"": [["#6b5a3c", "#c2a878"], ["#4a5a4a", "#9aa888"], ["#6a3f30", "#c08a60"], ["#565266", "#a8a0b8"]],
	"royal": [["#7a2036", "#e0b860"], ["#1f5560", "#d8c890"], ["#e4dcc4", "#8a6a3a"], ["#4b2f63", "#d0b0d8"], ["#2f5a3a", "#d8c070"]],
	"amber": [["#b0772a", "#f0d890"], ["#7a4a24", "#e0b060"], ["#8a8a3a", "#e8e0a0"], ["#a04a2a", "#f0c070"], ["#d8c8a0", "#a06a34"]],
	"gate": [["#4a4238", "#9a8a70"], ["#5a2a22", "#a88860"], ["#3a4448", "#8a9aa0"]],
	"marsh": [["#3f5a58", "#a0b8a8"], ["#5c5a40", "#b8b088"], ["#6a7a80", "#d0d8d0"], ["#4a3a4a", "#a890a0"]],
	"bazaar": [["#c0562a", "#f0c860"], ["#1f7a78", "#f0e0a0"], ["#9a2f6a", "#f0a0b0"], ["#d0a030", "#7a2a3a"], ["#4a3a8a", "#d8b060"]],
	"evening": [["#3a3560", "#b8a8d8"], ["#5a4468", "#d8b8c8"], ["#2f4460", "#a8b8d8"], ["#8a7a90", "#e8dce8"], ["#d8d0dc", "#7a6a90"]],
	"debt": [["#2a2326", "#b08a3a"], ["#5a1a20", "#c8a050"], ["#d8c8a8", "#6a4a2a"], ["#3a3a2a", "#a89848"]],
	"noon": [["#e8d8a8", "#c08a2a"], ["#d8a83a", "#fff0c0"], ["#b8b0a0", "#e0c060"], ["#f0e8d8", "#a08a58"]],
	"tide": [["#2a6a6a", "#b0dcd0"], ["#d8e0d8", "#4a8a8a"], ["#4a6a8a", "#c0d8e8"]],
	"snow": [["#7a6a5a", "#d8ccb8"], ["#8a3a2a", "#e8d8c0"], ["#4a5a6a", "#d0d8e0"]],
	"gnomon": [["#7a1420", "#e8c060"], ["#2a3a70", "#e0c878"], ["#d8d0c0", "#a08040"]]}
const FRAMES := [Color(0.3, 0.17, 0.08), Color(0.2, 0.12, 0.08), Color(0.42, 0.28, 0.14), Color(0.33, 0.24, 0.17), Color(0.14, 0.09, 0.07)]


func _tri(key: String, a: Vector3, b: Vector3, c: Vector3, hint: Vector3, ca: Color, cb: Color, cc: Color, ua := Vector2.ZERO, ub := Vector2.ZERO, uc := Vector2.ZERO) -> void:
	super(key, xf * a, xf * b, xf * c, xf.basis * hint, ca, cb, cc, ua, ub, uc)


func _begin(o: Dictionary) -> void:
	_r.seed = seed_v
	if String(o.get("dir", "")) == "w":  # 머리가 서쪽
		xf = Transform3D(Basis(Vector3.UP, PI * 0.5), Vector3.ZERO)
	elif String(o.get("dir", "")) == "e":
		xf = Transform3D(Basis(Vector3.UP, -PI * 0.5), Vector3.ZERO)


func _pick(a: Array) -> Variant:
	return a[_r.randi() % a.size()]


func _cloth(o: Dictionary) -> Array:
	var q: Array = _pick(QUILTS.get(theme, QUILTS[""]))
	return [_c(o.get("quilt", q[0]), Color.WHITE), _c(o.get("accent", q[1]), Color.WHITE)]


# ── 침대 ───────────────────────────────────────────
## opts: "size" [너비, 길이](칸 — 북서 칸이 원점), "dir" "w"·"e"(머리 쪽), "style" plain·posts·panel·drawer·cot·straw·canopy·iron·fur, "quilt"·"accent" 색, "pattern" 0~4
func bed(v: String, o: Dictionary) -> void:
	_begin(o)
	var sz: Array = o.get("size", [])
	var ax := Vector3(-0.44, 0, -0.44)
	var w := 0.88
	var l := 1.5
	if sz.size() == 2:
		w = float(sz[0]) - 0.14
		l = float(sz[1]) - 0.14
		if o.has("dir"):  # 눕힌 침대: 데이터 크기는 맵 기준(가로, 세로)
			w = float(sz[1]) - 0.14
			l = float(sz[0]) - 0.14
			ax = Vector3(-w + 0.43, 0, -0.43) if String(o["dir"]) == "w" else Vector3(-0.43, 0, -l + 0.43)
		else:
			ax = Vector3(-0.43, 0, -0.43)
	else:  # 크기 없는 옛 자리: 가로로 1.5칸
		xf = Transform3D(Basis(Vector3.UP, PI * 0.5), Vector3(-0.3, 0, 0))
		ax = Vector3(-0.42, 0, -0.45)
	xf = xf * Transform3D(Basis(), ax + Vector3(w * 0.5, 0, 0))
	var style := String(o.get("style", ""))
	if style == "":
		style = _pick({"royal": ["panel", "posts", "drawer", "canopy"], "bazaar": ["posts", "drawer", "panel"], "marsh": ["plain", "drawer", "cot"], "gate": ["plain", "iron", "cot"],
			"evening": ["iron", "panel", "posts"], "debt": ["panel", "iron", "posts"], "noon": ["plain", "cot", "panel"], "snow": ["fur", "plain"]}.get(theme, ["plain", "posts", "drawer", "panel"]))
	var cl := _cloth(o)
	var fr: Color = _c(o.get("frame"), _pick(FRAMES))
	var hw := w * 0.5
	var y := 0.34
	match style:
		"canopy":
			xf = xf * Transform3D(Basis(), Vector3(0, 0, 0.02))
			royal_bed({"w": w, "l": l, "quilt": o.get("quilt", [cl[0].r, cl[0].g, cl[0].b]), "cloth": o.get("cloth", [cl[1].r * 0.5, cl[1].g * 0.45, cl[1].b * 0.5]), "h": 2.4})
			return
		"straw":
			box(Vector3(0, 0.1, l * 0.5), Vector3(hw, 0.1, l * 0.5), Color(0.5, 0.36, 0.13))
			for i in 16:
				var p := Vector3(_r.randf_range(-hw, hw), _r.randf_range(0.04, 0.2), l * _r.randf_range(0.0, 1.0))
				bar(p, p + Vector3(_r.randf_range(-0.2, 0.2), 0.02, _r.randf_range(-0.2, 0.2)), 0.012, Color(0.62, 0.48, 0.2))
			y = 0.12
		"cot":
			for z: float in [0.12, l - 0.12]:
				bar(Vector3(-hw, 0, z), Vector3(hw, 0.36, z), 0.03, fr)
				bar(Vector3(hw, 0, z), Vector3(-hw, 0.36, z), 0.03, fr)
			for s: float in [-1.0, 1.0]:
				bar(Vector3(s * hw, 0.36, 0), Vector3(s * hw, 0.36, l), 0.035, fr)
			y = 0.26
		"iron":
			for z: float in [0.0, l]:
				var h := 1.05 if z == 0.0 else 0.66
				for i in 5:
					var x := lerpf(-hw, hw, i / 4.0)
					bar(Vector3(x, 0, z), Vector3(x, h if i in [0, 4] else h - 0.08, z), 0.022, IRON * 1.2)
				bar(Vector3(-hw, h - 0.08, z), Vector3(hw, h - 0.08, z), 0.026, IRON * 1.3)
				for s: float in [-1.0, 1.0]:
					ball(Vector3(s * hw, h + 0.05, z), 0.06, GOLD)
			box(Vector3(0, 0.26, l * 0.5), Vector3(hw, 0.05, l * 0.5), IRON)
			y = 0.32
		"fur":
			for s: float in [-1.0, 1.0]:
				bar(Vector3(s * hw, 0.24, -0.05), Vector3(s * hw, 0.24, l + 0.08), 0.1, fr)
			for z: float in [0.0, l]:
				bar(Vector3(-hw - 0.12, 0.3, z), Vector3(hw + 0.12, 0.3, z), 0.1, fr * 1.15)
		_:
			box(Vector3(0, 0.2, l * 0.5), Vector3(hw, 0.16, l * 0.5), fr)
			var hh: float = {"panel": 0.62, "posts": 0.42, "drawer": 0.36}.get(style, 0.3)
			box(Vector3(0, y + hh * 0.5, 0.0), Vector3(hw + 0.02, hh * 0.5 + 0.16, 0.05), fr * 1.15)
			box(Vector3(0, y + 0.02, l), Vector3(hw + 0.02, 0.14, 0.05), fr * 1.1)
			if style == "panel":  # 둥근 머리판
				for i in 8:
					var a := PI * i / 8.0
					var b := PI * (i + 1) / 8.0
					var c := Vector3(0, y + hh + 0.14, 0.05)
					_tri("m", c, c + Vector3(cos(a) * hw * 0.8, sin(a) * 0.34, 0), c + Vector3(cos(b) * hw * 0.8, sin(b) * 0.34, 0), Vector3(0, 0, 1), fr * 1.3, fr * 1.2, fr * 1.2)
				disc(Vector3(0, y + hh + 0.12, 0.06), 0.11, 0.02, cl[1], 12)
			if style == "posts":
				for s: float in [-1.0, 1.0]:
					for z: float in [0.0, l]:
						lathe("m", Vector3(s * hw, 0, z), [[0.06, 0.0], [0.06, y + (0.7 if z == 0.0 else 0.3)], [0.09, y + (0.74 if z == 0.0 else 0.34)], [0.0, y + (0.9 if z == 0.0 else 0.5)]], 8, fr * 1.3)
			if style == "drawer":
				for i in 2:
					var x := lerpf(-hw, hw, (i + 0.5) / 2.0)
					box(Vector3(x, 0.16, l + 0.055), Vector3(hw * 0.4, 0.08, 0.01), fr * 0.7)
					box(Vector3(x, 0.17, l + 0.07), Vector3(0.05, 0.015, 0.01), GOLD)
	var linen := IVORY * (0.94 if v != "bare" else 0.66)
	box(Vector3(0, y + 0.07, l * 0.5), Vector3(hw - 0.05, 0.08, l * 0.5 - 0.06), linen)
	if v == "bare":
		for i in 4:
			box(Vector3(0, y + 0.152, l * (0.2 + 0.2 * i)), Vector3(hw - 0.07, 0.004, 0.015), linen * 0.6)
		return
	var np := 2 if w > 1.4 else 1
	for i in np:
		var x := 0.0 if np == 1 else (hw * 0.47 * (-1.0 if i == 0 else 1.0))
		ball_sq(Vector3(x, y + 0.19, 0.24), Vector3(hw / np * 0.78, 0.09, 0.15), IVORY * 1.15 if i % 2 == 0 else (cl[1] as Color).lerp(IVORY, 0.5))
	var z0 := 0.46
	var top := y + 0.2
	if v == "messy":
		z0 = 0.62
		ball_sq(Vector3(hw * 0.3, top + 0.03, z0 + 0.05), Vector3(hw * 0.62, 0.09, 0.2), (cl[0] as Color) * 1.12)
	elif style == "fur":
		cl[0] = Color(0.3, 0.21, 0.13)
	box(Vector3(0, top - 0.05, (z0 + l) * 0.5 - 0.02), Vector3(hw - 0.01, 0.075, (l - z0) * 0.5 - 0.02), cl[0])
	_pattern(cl, hw - 0.02, z0, l - 0.06, top + 0.028, int(o.get("pattern", _r.randi() % 5)), style == "fur")
	if v == "made":
		box(Vector3(0, top + 0.02, z0 + 0.05), Vector3(hw - 0.005, 0.02, 0.085), IVORY * 1.05)
		if w > 1.4 and _r.randf() < 0.6:  # 발치 담요
			box(Vector3(0, top + 0.035, l - 0.34), Vector3(hw - 0.0, 0.025, 0.15), (cl[1] as Color) * 0.85)


func _pattern(cl: Array, hw: float, z0: float, z1: float, y: float, kind: int, fur: bool) -> void:
	var ac: Color = cl[1]
	if fur:
		for i in 26:
			var p := Vector3(_r.randf_range(-hw, hw), y, _r.randf_range(z0, z1))
			bar(p, p + Vector3(0.02, 0.0, 0.1), 0.014, Color(0.46, 0.35, 0.23) * _r.randf_range(0.6, 1.2))
		return
	match kind:
		0:  # 세로줄
			var n := maxi(3, roundi(hw * 2.0 / 0.26))
			for i in n:
				box(Vector3(lerpf(-hw, hw, (i + 0.5) / n), y, (z0 + z1) * 0.5), Vector3(0.035, 0.004, (z1 - z0) * 0.5), ac)
		1:  # 바둑무늬 조각 이불
			var nx := maxi(3, roundi(hw * 2.0 / 0.22))
			var nz := maxi(3, roundi((z1 - z0) / 0.22))
			for i in nx:
				for j in nz:
					if (i + j) % 2 == 0:
						var k := _r.randf_range(0.7, 1.1)
						box(Vector3(lerpf(-hw, hw, (i + 0.5) / nx), y, lerpf(z0, z1, (j + 0.5) / nz)), Vector3(hw / nx, 0.003, (z1 - z0) * 0.5 / nz), ac * k)
		2:  # 가로 띠
			for q: float in [0.2, 0.32, 0.72, 0.84]:
				box(Vector3(0, y, lerpf(z0, z1, q)), Vector3(hw, 0.004, 0.03), ac)
		3:  # 테두리 + 가운데 마름모
			for s: float in [-1.0, 1.0]:
				box(Vector3(s * (hw - 0.08), y, (z0 + z1) * 0.5), Vector3(0.025, 0.004, (z1 - z0) * 0.5 - 0.06), ac)
				box(Vector3(0, y, z0 + 0.07 if s < 0.0 else z1 - 0.07), Vector3(hw - 0.08, 0.004, 0.025), ac)
			var c := Vector3(0, y + 0.004, (z0 + z1) * 0.5)
			_quad1("m", c - Vector3(0, 0, 0.26), c + Vector3(0.18, 0, 0), c + Vector3(0, 0, 0.26), c - Vector3(0.18, 0, 0), Vector3.UP, ac)
		_:  # 점무늬
			for i in int(hw * 22.0):
				var p := Vector3(_r.randf_range(-hw * 0.9, hw * 0.9), y, _r.randf_range(z0 + 0.06, z1 - 0.05))
				box(p, Vector3(0.028, 0.003, 0.028), ac)


func bunk(v: String, o: Dictionary) -> void:
	_begin(o)
	var fr: Color = _pick(FRAMES)
	var cl := _cloth(o)
	var w := 0.44
	for lv: float in [0.3, 1.25]:
		box(Vector3(0, lv, 0.42), Vector3(w, 0.05, 0.86), fr)
		box(Vector3(0, lv + 0.1, 0.42), Vector3(w - 0.04, 0.06, 0.82), IVORY * 0.9)
		box(Vector3(0, lv + 0.16, 0.66), Vector3(w - 0.03, 0.05, 0.56), (cl[0] as Color) * (1.0 if lv < 1.0 else 1.15))
		ball_sq(Vector3(0, lv + 0.2, -0.22), Vector3(w * 0.75, 0.07, 0.13), IVORY * 1.1)
		if v == "messy":
			ball_sq(Vector3(0.1, lv + 0.22, 0.3), Vector3(w * 0.6, 0.07, 0.14), (cl[0] as Color) * 1.15)
		cl.reverse()
	for sx: float in [-1.0, 1.0]:
		for z: float in [-0.45, 1.28]:
			box(Vector3(sx * w, 0.92, z), Vector3(0.05, 0.92, 0.05), fr * 1.15)
	for i in 4:
		bar(Vector3(w - 0.24, 0.3 + 0.28 * i, 1.34), Vector3(w, 0.3 + 0.28 * i, 1.34), 0.025, fr * 1.3)
	bar(Vector3(w - 0.24, 0, 1.34), Vector3(w - 0.24, 1.5, 1.34), 0.03, fr * 1.2)


# ── 책장 ───────────────────────────────────────────
## opts: "h" 키, "back" true = 뒤도 책(양면 서가), "wood" 색. 옆 칸 책장과 맞닿으면 한 벌로 이어진다.
func shelf(v: String, o: Dictionary) -> void:
	_begin(o)
	var tall := String(o.get("_id", "")) == "bookshelf_tall"
	var h := float(o.get("h", 2.35 if tall else 1.35))
	var wood: Color = _c(o.get("wood"), {"royal": Color(0.23, 0.145, 0.085), "evening": Color(0.17, 0.12, 0.13), "gnomon": Color(0.2, 0.1, 0.06)}.get(theme, FRAMES[0]))
	var z0 := -0.46
	var z1 := -0.04
	var hw := 0.5
	box(Vector3(0, h * 0.5, z0 + 0.02), Vector3(hw, h * 0.5, 0.02), wood * 0.32)
	for s: float in [-1.0, 1.0]:
		box(Vector3(s * (hw - 0.03), h * 0.5, (z0 + z1) * 0.5), Vector3(0.035, h * 0.5, (z1 - z0) * 0.5), wood * 1.1)
	box(Vector3(0, 0.06, (z0 + z1) * 0.5 + 0.02), Vector3(hw, 0.06, (z1 - z0) * 0.5 + 0.02), wood * 0.8)
	box(Vector3(0, h, (z0 + z1) * 0.5 + 0.02), Vector3(hw + 0.015, 0.05, (z1 - z0) * 0.5 + 0.05), wood * 1.35)
	if tall:
		box(Vector3(0, h - 0.1, z1 + 0.02), Vector3(hw - 0.02, 0.06, 0.02), wood * 1.2)
		disc(Vector3(0, h - 0.1, z1 + 0.05), 0.05, 0.01, GOLD, 8)
	var rows := maxi(2, roundi((h - 0.25) / 0.42))
	var fill: float = {"full": 0.97, "full_b": 0.92, "ladder": 0.94, "half": 0.55, "empty": 0.06, "broken": 0.35}.get(v, 0.8)
	for i in rows:
		var y := 0.12 + (h - 0.3) * i / rows
		var rh := (h - 0.3) / rows
		var tilt := 0.07 if v == "broken" and i == 1 else 0.0
		bar(Vector3(-hw + 0.05, y - tilt, (z0 + z1) * 0.5), Vector3(hw - 0.05, y + tilt, (z0 + z1) * 0.5), 0.02, wood)
		box(Vector3(0, y - 0.005, (z0 + z1) * 0.5), Vector3(hw - 0.05, 0.022, (z1 - z0) * 0.5), wood * 1.25)
		_books(Vector3(-hw + 0.07, y + 0.02, z1 - 0.05), hw * 2.0 - 0.14, rh - 0.07, fill)
	# 위에 얹은 것
	if _r.randf() < 0.45 and v != "empty":
		match _r.randi() % 3:
			0:
				for i in 3:
					box(Vector3(-0.15, h + 0.08 + 0.055 * i, -0.24), Vector3(0.16 - 0.02 * i, 0.027, 0.12), _pick(BOOKS))
			1:
				for i in 3:
					bar(Vector3(-0.22 + 0.13 * i, h + 0.1, -0.36), Vector3(-0.16 + 0.13 * i, h + 0.1, -0.06), 0.05, IVORY * (0.8 + 0.1 * i))
			_:
				ball(Vector3(0.15, h + 0.22, -0.24), 0.13, Color(0.14, 0.27, 0.35))
				bar(Vector3(0.15, h + 0.04, -0.24), Vector3(0.15, h + 0.38, -0.24), 0.02, GOLD)
	if v == "ladder":
		for s: float in [-1.0, 1.0]:
			bar(Vector3(0.2 * s, 0.0, z1 + 0.42), Vector3(0.17 * s, h + 0.08, z1 + 0.05), 0.03, Color(0.45, 0.3, 0.14))
		for i in 7:
			var t := (i + 0.7) / 7.5
			bar(Vector3(-0.19, h * t, z1 + 0.42 - 0.37 * t), Vector3(0.19, h * t, z1 + 0.42 - 0.37 * t), 0.024, Color(0.5, 0.34, 0.17))
		bar(Vector3(-hw, h - 0.02, z1 + 0.08), Vector3(hw, h - 0.02, z1 + 0.08), 0.02, GOLD_D * 1.4)


## 한 단의 책: 높이·두께·색이 다른 책등, 눕힌 더미, 빈틈, 두루마리·작은 물건
func _books(p: Vector3, w: float, h: float, fill: float) -> void:
	var x := 0.0
	var run: Color = _pick(BOOKS)
	while x < w - 0.04:
		if _r.randf() > fill:
			x += _r.randf_range(0.08, 0.2)
			continue
		var kind := _r.randf()
		if kind < 0.09 and x < w - 0.24:  # 눕힌 더미
			for i in 2 + _r.randi() % 2:
				box(p + Vector3(x + 0.1, 0.03 + 0.055 * i, -0.02), Vector3(0.095 - 0.01 * i, 0.026, 0.1), _pick(BOOKS))
			x += 0.21
			continue
		if kind < 0.13 and x < w - 0.12:  # 단지
			lathe("m", p + Vector3(x + 0.06, 0, -0.03), [[0.045, 0.0], [0.055, 0.1], [0.03, 0.15], [0.04, 0.18]], 7, _pick([IVORY, COPPER_G, Color(0.5, 0.2, 0.1)]))
			x += 0.13
			continue
		if _r.randf() < 0.3:
			run = _pick(BOOKS)
		var bw := _r.randf_range(0.04, 0.085)
		if x + bw > w:
			break
		var bh := h * _r.randf_range(0.66, 0.97)
		var col := run * _r.randf_range(0.8, 1.25)
		var inset := _r.randf_range(0.0, 0.04)
		box(p + Vector3(x + bw * 0.5, bh * 0.5, -0.1 - inset), Vector3(bw * 0.5 - 0.004, bh * 0.5, 0.1), col)
		var zf := p.z - inset + 0.002
		for t: float in ([0.2, 0.8] if _r.randf() < 0.5 else [0.72]):  # 책등 금박
			_quad1("m", Vector3(p.x + x + 0.008, p.y + bh * t - 0.012, zf), Vector3(p.x + x + bw - 0.008, p.y + bh * t - 0.012, zf), Vector3(p.x + x + bw - 0.008, p.y + bh * t + 0.012, zf), Vector3(p.x + x + 0.008, p.y + bh * t + 0.012, zf), Vector3(0, 0, 1), GOLD * 0.9)
		x += bw + (0.0 if _r.randf() < 0.85 else 0.03)


# ── 거울 ───────────────────────────────────────────
## active 깨어 있는 거울 · dormant 잠든 거울 · broken 깨진 거울. opts "tall": 키, "gild" 테 색
func mirror(v: String, o: Dictionary) -> void:
	_begin(o)
	var h := float(o.get("tall", 2.1))
	var rx := h * 0.31
	var ry := h * 0.44
	var gild: Color = _c(o.get("gild"), {"noon": Color(0.95, 0.68, 0.24), "tide": Color(0.42, 0.62, 0.55), "evening": Color(0.5, 0.46, 0.6)}.get(theme, GOLD))
	var c := Vector3(0, ry + 0.42, 0)
	var back := 0.06
	var n := 36
	var p := func(a: float, k: float, z: float) -> Vector3: return c + Vector3(sin(a) * rx * k, cos(a) * ry * k, z)
	var live := Color(1, 1, 1, 0.4 if v == "dormant" else 1.0)
	for i in n:
		var a := TAU * i / n
		var b := TAU * (i + 1) / n
		var uv := func(t: float) -> Vector2: return Vector2(0.5 + sin(t) * 0.5, 0.5 - cos(t) * 0.5)
		if v != "broken" or _r.randf() < 0.62:
			_tri("glass", p.call(0.0, 0.0, 0.03), p.call(a, 1.0, 0.03), p.call(b, 1.0, 0.03), Vector3(0, 0, 1), live, live, live, Vector2(0.5, 0.5), uv.call(a), uv.call(b))
		else:
			_tri("m", p.call(0.0, 0.0, 0.02), p.call(a, 1.0, 0.02), p.call(b, 1.0, 0.02), Vector3(0, 0, 1), DARK, DARK, DARK)
		var lit := 1.0 + 0.35 * cos(a - 5.6)
		for q: Array in [[1.0, 1.05, 0.1, 0.12, 0.5], [1.05, 1.14, 0.12, 0.15, 1.15], [1.14, 1.2, 0.15, 0.06, 0.75]]:  # 두툼한 두 겹 테
			_quad1("m", p.call(a, q[0], q[2]), p.call(b, q[0], q[2]), p.call(b, q[1], q[3]), p.call(a, q[1], q[3]), Vector3(0, 0, 1), gild * float(q[4]) * lit)
		_quad1("m", p.call(a, 1.2, -back), p.call(b, 1.2, -back), p.call(b, 1.2, 0.06), p.call(a, 1.2, 0.06), p.call(a, 1.0, 0.0) - c, gild * 0.45)
		if i % 3 == 0:  # 테의 구슬 새김
			ball(p.call((a + b) * 0.5, 1.1, 0.15), h * 0.018, gild * 1.45)
	# 머리 장식: 해와 두 날개
	var t := c + Vector3(0, ry * 1.22, 0.05)
	sun_face(t + Vector3(0, h * 0.04, 0.03), h * 0.12)
	for s: float in [-1.0, 1.0]:
		for i in 3:
			_tri("m", t + Vector3(s * 0.06 * h, 0.0, 0.0), t + Vector3(s * (0.13 + 0.05 * i) * h, h * (0.07 - 0.035 * i), 0.0), t + Vector3(s * (0.1 + 0.05 * i) * h, -h * 0.03 * (i + 1), 0.0), Vector3(0, 0, 1), gild, gild * 1.3, gild * 0.6)
		# 버팀 기둥과 발
		lathe("m", Vector3(s * rx * 1.42, 0, -0.02), [[0.07, 0.0], [0.05, 0.1], [0.045, ry + 0.4], [0.075, ry + 0.45], [0.0, ry + 0.62]], 8, gild * 0.85)
		bar(Vector3(s * rx * 1.42, ry + 0.42, 0), Vector3(s * rx * 1.16, ry + 0.42, 0.0), 0.045, gild)
		bar(Vector3(s * rx * 1.42, 0.07, -0.3), Vector3(s * rx * 1.42, 0.07, 0.34), 0.06, gild * 0.7)
		ball(Vector3(s * rx * 1.42, 0.08, 0.36), 0.075, gild)
	bar(Vector3(-rx * 1.42, 0.24, 0), Vector3(rx * 1.42, 0.24, 0), 0.045, gild * 0.7)
	if v == "broken":
		for i in 5:
			var q := Vector3(_r.randf_range(-0.5, 0.5), 0.02, _r.randf_range(0.2, 0.5))
			var s := _r.randf_range(0.05, 0.12)
			_tri("glass", q, q + Vector3(s, 0, s * 0.4), q + Vector3(s * 0.2, 0, s * 1.2), Vector3.UP, live, live, live, Vector2(0.1, 0.1), Vector2(0.5, 0.2), Vector2(0.3, 0.6))
	elif v == "active":
		halo(c + Vector3(0, 0, 0.2), h * 0.62, Color(0.75, 0.88, 1.0, 0.16))


# ── 종 ─────────────────────────────────────────────
const BELL := Color(0.52, 0.36, 0.14)
const PATINA := Color(0.2, 0.42, 0.34)


## 종 하나: 아래 테가 원점, 꼭지가 위. at 자리에 b 기울기로
func bell3(at: Transform3D, r: float, h: float, col: Color, old := 0.4) -> void:
	var keep := xf
	xf = xf * at
	var n := 26
	var prof := [[1.0, 0.0], [1.06, 0.03], [1.0, 0.1], [0.86, 0.2], [0.73, 0.38], [0.66, 0.6], [0.6, 0.78], [0.5, 0.9], [0.3, 0.985], [0.0, 1.0]]
	for j in prof.size() - 1:
		for i in n:
			var a := TAU * i / n
			var b := TAU * (i + 1) / n
			var u := Vector3(cos(a), 0, sin(a))
			var w := Vector3(cos(b), 0, sin(b))
			var lit := 1.0 + 0.42 * sin(a - 0.9 + PI)  # 왼쪽 위에서 받는 빛
			var rust := clampf((sin(a * 3.0 + j * 1.7) + sin(a * 7.0 + 2.0)) * 0.4 + old, 0.0, 1.0)
			var c := col.lerp(PATINA, rust) * lit
			c.a = 1.0
			_quad1("m", u * r * prof[j][0] + Vector3(0, h * prof[j][1], 0), w * r * prof[j][0] + Vector3(0, h * prof[j][1], 0), w * r * prof[j + 1][0] + Vector3(0, h * prof[j + 1][1], 0), u * r * prof[j + 1][0] + Vector3(0, h * prof[j + 1][1], 0), (u + w) + Vector3(0, 0.6, 0), c)
	for i in n:  # 속(어둠)과 두 줄 띠
		var a := TAU * i / n
		var b := TAU * (i + 1) / n
		var u := Vector3(cos(a), 0, sin(a))
		var w := Vector3(cos(b), 0, sin(b))
		_quad1("m", u * r * 0.93 + Vector3(0, 0.0, 0), w * r * 0.93, w * r * 1.03, u * r * 1.03, Vector3.DOWN, col * 1.2)
		_tri("m", Vector3(0, h * 0.72, 0), u * r * 0.93, w * r * 0.93, -(u + w) + Vector3.DOWN, DARK * 0.6, DARK * 1.6, DARK * 1.6)
		for q: Array in [[0.24, 0.835, 0.03], [0.62, 0.66, 0.025], [0.74, 0.615, 0.018]]:
			_quad1("m", u * r * (float(q[1]) + 0.03) + Vector3(0, h * (float(q[0]) - q[2]), 0), w * r * (float(q[1]) + 0.03) + Vector3(0, h * (float(q[0]) - q[2]), 0), w * r * (float(q[1]) + 0.02) + Vector3(0, h * (float(q[0]) + q[2]), 0), u * r * (float(q[1]) + 0.02) + Vector3(0, h * (float(q[0]) + q[2]), 0), u + w, col * 1.5)
	for i in 8:  # 배의 새김(해 조각)
		var a := TAU * i / 8.0 + 0.2
		var u := Vector3(cos(a), 0, sin(a))
		box(u * r * 0.73 + Vector3(0, h * 0.44, 0), Vector3(0.035, 0.07, 0.05) * r * 1.6, col * 1.45, Basis(Vector3.UP, -a))
	bar(Vector3(0, h * 0.7, 0), Vector3(0, -0.02 * h, 0), 0.04 * r * 1.6, IRON)
	ball(Vector3(0, -0.02 * h, 0), 0.14 * r, IRON)
	for s: float in [-1.0, 1.0]:  # 꼭지 고리
		bar(Vector3(0.0, h * 0.97, 0), Vector3(s * r * 0.2, h * 1.12, 0), 0.05 * r * 1.4, col)
		bar(Vector3(s * r * 0.2, h * 1.12, 0), Vector3(0, h * 1.22, 0), 0.05 * r * 1.4, col * 1.1)
	xf = keep


func _mound(r: float, h: float, col: Color, at := Vector3.ZERO) -> void:
	var n := 40
	var nz := []
	for i in n:  # 느린 물결 셋 — 빠른 물결 하나면 별 모양이 된다
		var w := TAU * i / n
		nz.append(1.0 + 0.09 * sin(w * 2.0 + seed_v) + 0.07 * sin(w * 3.0 + seed_v * 1.7) + 0.04 * sin(w * 7.0 + seed_v * 0.6) + _r.randf_range(-0.02, 0.02))
	var prof := [[0.0, 1.0], [0.3, 0.97], [0.52, 0.82], [0.72, 0.52], [0.88, 0.2], [1.05, -0.03]]
	for i in n:
		var j := (i + 1) % n
		var a := TAU * i / n
		var b := TAU * (i + 1) / n
		for q in prof.size() - 1:
			var ps := []
			var cs := []
			for e: Array in [[a, nz[i], q], [b, nz[j], q], [b, nz[j], q + 1], [a, nz[i], q + 1]]:
				var pr: Array = prof[e[2]]
				ps.append(at + Vector3(cos(e[0]) * r * pr[0] * e[1], h * pr[1], sin(e[0]) * r * pr[0] * e[1]))
				var up: float = 1.0 - absf(float(pr[0])) * 0.35  # 꼭짓점마다 다른 밝기 → 각진 면이 부드럽게 이어진다
				cs.append(col * (0.75 + 0.55 * up - 0.24 * cos(e[0]) * pr[0]))
			_quad("m", ps[0], ps[1], ps[2], ps[3], Vector3(cos(a), 1.6, sin(a)), cs)
	for i in 9:  # 흙덩이·돌
		var a := _r.randf() * TAU
		var q := _r.randf_range(0.55, 1.05)
		var y := h * lerpf(0.75, 0.0, clampf((q - 0.55) / 0.45, 0.0, 1.0))
		ball_sq(at + Vector3(cos(a) * r * q, y, sin(a) * r * q), Vector3(0.09, 0.06, 0.08) * _r.randf_range(0.6, 1.5), (col * 1.25 if i % 3 else Color(0.32, 0.32, 0.3)))


## leaning 땅에 반쯤 묻힌 큰 종(흙더미·금 간 자리·이끼) · hung_l·hung_r 틀에 매여 흔들리는 종. opts "r": 반지름
func great_bell(v: String, o: Dictionary) -> void:
	_begin(o)
	var r := float(o.get("r", 0.72))
	if v == "leaning":
		var soil: Color = _c(o.get("soil"), Color(0.27, 0.21, 0.15) if o.get("rubble", false) else Color(0.16, 0.12, 0.08))
		_mound(r * 1.75, r * 0.34, soil)
		var b := Basis(Vector3(0, 0, 1), -0.42) * Basis(Vector3(1, 0, 0), 0.34)
		bell3(Transform3D(b, Vector3(-0.12 * r, -0.18 * r, -0.1)), r, r * 1.75, BELL, 0.55)
		if o.get("rubble", false):  # 큰 종: 무너져 내린 매단 들보와 돌무더기
			for q: Array in [[-1.5, 0.55, 0.5, 0.62], [1.25, 0.95, -0.35, 0.5], [0.4, 1.35, 0.15, 0.4]]:
				var c := Vector3(float(q[0]) * r, 0.1, float(q[1]) * r)
				var w := Vector3(cos(float(q[2])), 0.12, -sin(float(q[2]))) * r * float(q[3])
				bar(c - w, c + w, 0.13, WOOD * 0.8)
				bar(c - w * 0.5 + Vector3(0, 0.1, 0), c - w * 0.4 + Vector3(0, 0.12, 0), 0.17, IRON)
			for i in 16:
				var a := _r.randf_range(-0.3, PI + 0.3)
				var k := _r.randf_range(0.12, 0.3)
				var c := Vector3(cos(a) * r * _r.randf_range(1.35, 1.9), k * 0.5, sin(a) * r * _r.randf_range(1.2, 1.7))
				ball_sq(c, Vector3(k, k * 0.75, k * 0.8), STONE * _r.randf_range(0.6, 0.95))
		for i in 9:  # 종 밑동을 덮은 흙덩이와 돌
			var a := PI * (-0.15 + 1.3 * i / 8.0)
			ball_sq(Vector3(cos(a) * r * 1.12, r * 0.16, sin(a) * r * 1.05), Vector3(0.2, 0.13, 0.17) * r * _r.randf_range(0.8, 1.5), soil * _r.randf_range(0.8, 1.5) if i % 3 else STONE * 0.7)
		for i in 7:  # 풀
			var a := _r.randf_range(0.0, PI)
			var g := Vector3(cos(a) * r * 1.4, r * 0.05, sin(a) * r * 1.35)
			for k in 3:
				_tri("m", g + Vector3(-0.03 + 0.05 * k, 0, 0), g + Vector3(0.02 + 0.05 * k, 0, 0), g + Vector3(0.05 * k + _r.randf_range(-0.06, 0.06), 0.2, 0), Vector3(0, 0, 1), Color(0.1, 0.15, 0.05), Color(0.1, 0.15, 0.05), Color(0.25, 0.34, 0.12))
		return
	_frame(r * 1.5, r * 3.1)
	var tilt := 0.32 if v == "hung_l" else (-0.32 if v == "hung_r" else 0.0)
	var top := Vector3(0, r * 2.86, 0)
	var b := Basis(Vector3(0, 0, 1), tilt)
	bell3(Transform3D(b, top - b * Vector3(0, r * 1.95, 0)), r, r * 1.65, BELL, 0.3)


## 커다란 종루 틀: {"w": 너비, "d": 깊이, "h", "bells": [[dx, 반지름, 흔들림(라디안)]…], "gap": 빈자리 dx}. 굵은 떡갈 들보 + 큰 종 여럿
func bell_loft(d: Dictionary) -> void:
	var w := float(d.get("w", 8.0)) * 0.5
	var dp := float(d.get("d", 2.4)) * 0.5
	var h := float(d.get("h", 3.4))
	var wood := Color(0.27, 0.17, 0.1)
	for s: float in [-1.0, 1.0]:
		for z: float in [-dp, dp]:
			box(Vector3(s * w, h * 0.5, z), Vector3(0.17, h * 0.5, 0.17), wood * (1.1 if z > 0.0 else 0.8))
			box(Vector3(s * w, 0.12, z), Vector3(0.3, 0.13, 0.3), STONE * 0.8)
			box(Vector3(s * w, h * 0.55, z), Vector3(0.2, 0.07, 0.2), IRON)
			bar(Vector3(s * w, h * 0.6, z), Vector3(s * (w - 0.9), h - 0.1, z), 0.1, wood * 0.85)
		bar(Vector3(s * w, h * 0.12, -dp), Vector3(s * w, h * 0.9, dp), 0.08, wood * 0.75)
		box(Vector3(s * w, h, 0), Vector3(0.18, 0.17, dp + 0.35), wood * 1.15)
	for z: float in [-dp, dp]:
		box(Vector3(0, h + 0.12, z), Vector3(w + 0.45, 0.17, 0.16), wood * (1.3 if z > 0.0 else 0.95))
	for q: Array in d.get("bells", []):
		var x := float(q[0])
		var r := float(q[1])
		var b := Basis(Vector3(0, 0, 1), float(q[2]))
		var top := Vector3(x, h - 0.12, 0)
		box(Vector3(x, h + 0.1, 0), Vector3(r * 0.62, 0.15, 0.16), wood * 0.9)
		box(Vector3(x, h + 0.02, 0), Vector3(0.1, 0.17, dp), IRON)
		for s: float in [-1.0, 1.0]:
			bar(top + Vector3(s * r * 0.4, 0.16, 0.12), top + Vector3(s * r * 0.24, -r * 0.3, 0.05), 0.05, IRON * 1.3)
		bell3(Transform3D(b, top - b * Vector3(0, r * 2.0, 0)), r, r * 1.72, BELL * float(q[3] if q.size() > 3 else 1.0), 0.25 + 0.1 * float(int(absf(x)) % 3))
	if d.has("gap"):  # 떼어 간 종의 자리: 끊어진 쇠와 늘어진 줄
		var x := float(d["gap"])
		box(Vector3(x, h + 0.02, 0), Vector3(0.1, 0.17, dp), IRON * 0.8)
		for s: float in [-1.0, 1.0]:
			bar(Vector3(x + s * 0.25, h, 0.1), Vector3(x + s * 0.34, h - 0.5, 0.15), 0.05, IRON)
		bar(Vector3(x, h, 0.1), Vector3(x + 0.1, h - 1.7, 0.2), 0.035, Color(0.6, 0.47, 0.28))


## 종줄 방의 줄 한 벌: {"at": [[dx, dz]…] 줄 자리, "wheel": 위 바퀴} — 천장 도르래·들보에서 내려온 홍백 손잡이 줄과 돌 눌림돌
func rope_ring(d: Dictionary) -> void:
	var h := float(d.get("h", 4.2))
	var w := float(d.get("w", 4.4))
	box(Vector3(0, h, 0), Vector3(w, 0.16, 0.18), Color(0.27, 0.17, 0.1))
	for q: Array in d["at"]:
		var keep := xf
		xf = xf * Transform3D(Basis(), Vector3(float(q[0]), 0, float(q[1])))
		var c := Vector3(0, h - 0.05, 0.25)
		for i in 14:
			var a := TAU * i / 14.0
			var b := TAU * (i + 1) / 14.0
			bar(c + Vector3(cos(a), sin(a), 0) * 0.5, c + Vector3(cos(b), sin(b), 0) * 0.5, 0.06, WOOD)
		for i in 3:
			var a := PI * i / 3.0
			bar(c - Vector3(cos(a), sin(a), 0) * 0.48, c + Vector3(cos(a), sin(a), 0) * 0.48, 0.035, WOOD_D)
		disc(c + Vector3(0, 0, 0.05), 0.12, 0.05, GOLD, 10)
		lathe("m", Vector3.ZERO, [[0.62, 0.0], [0.62, 0.1], [0.5, 0.16], [0.0, 0.16]], 12, STONE * 0.85)
		inlay(0.34, 0.42, 0.165, GOLD_D, 24)
		temple_bell("rope", {"h": h - 0.3})
		xf = keep


func _frame(hw: float, h: float, wood := Color(0.3, 0.19, 0.1)) -> void:
	for s: float in [-1.0, 1.0]:
		for z: float in [-0.3, 0.3]:
			bar(Vector3(s * hw * 1.08, 0, z), Vector3(s * hw * 0.96, h, z * 0.25), 0.075, wood)
		box(Vector3(s * hw * 1.05, 0.06, 0), Vector3(0.11, 0.07, 0.44), wood * 0.7)
		bar(Vector3(s * hw * 1.0, h * 0.68, 0), Vector3(s * hw * 0.5, h * 0.97, 0), 0.05, wood * 0.8)
		box(Vector3(s * hw, h * 0.45, 0), Vector3(0.05, 0.05, 0.2), wood * 0.8)
	box(Vector3(0, h, 0), Vector3(hw * 1.25, 0.1, 0.13), wood * 1.25)
	for s: float in [-1.0, 1.0]:
		box(Vector3(s * hw * 0.96, h, 0), Vector3(0.05, 0.13, 0.16), IRON)


## frame 틀에 매단 종 · rope 종줄(홍백 손잡이가 달린 굵은 줄 — 한눈에 보이게) · opts "h": 줄이 내려오는 높이
func temple_bell(v: String, o: Dictionary) -> void:
	_begin(o)
	if v != "rope":
		_frame(0.52, 1.72)
		bell3(Transform3D(Basis(), Vector3(0, 0.56, 0)), 0.36, 0.72, BELL, 0.2)
		return
	var h := float(o.get("h", 4.0))
	var rope := Color(0.62, 0.48, 0.28)
	for i in int(h / 0.16):  # 꼬인 줄
		var y := 0.55 + i * 0.16
		if y > h:
			break
		bar(Vector3(-0.045, y, 0), Vector3(0.045, y + 0.15, 0.0), 0.05, rope * (1.0 if i % 2 == 0 else 0.7))
	for i in 7:  # 손잡이 술(세일리)
		var c := Color(0.62, 0.08, 0.07) if i % 2 == 0 else IVORY * 1.05
		lathe("m", Vector3(0, 1.02 + 0.13 * i, 0), [[0.1 + 0.035 * sin(PI * i / 6.0), 0.0], [0.12 + 0.045 * sin(PI * i / 6.0), 0.065], [0.1 + 0.035 * sin(PI * i / 6.0), 0.13]], 10, c)
	lathe("m", Vector3(0, 0.2, 0), [[0.02, 0.0], [0.13, 0.08], [0.08, 0.3], [0.05, 0.38]], 10, Color(0.62, 0.08, 0.07))
	for q: Array in [[0.42, 0.05], [0.34, 0.09], [0.24, 0.13]]:  # 바닥에 사린 줄
		ring(Vector3(0.0, q[1], 0.0), q[0], 0.07, 0.03, rope * 0.85, Basis(), 20)


# ── 석상·비석 ──────────────────────────────────────
## intact 두 손 모은 두건 상 · weeping 얼굴을 가린 상
func robed(v: String, o: Dictionary) -> void:
	_begin(o)
	var st: Color = _c(o.get("stone"), {"evening": Color(0.42, 0.42, 0.5), "noon": Color(0.62, 0.52, 0.34), "tide": Color(0.42, 0.52, 0.48), "royal": Color(0.62, 0.6, 0.53)}.get(theme, Color(0.45, 0.44, 0.39)))
	if v not in ["intact", "weeping"]:
		_kept(v, st * _r.randf_range(0.86, 1.14))
		return
	var weep := v == "weeping"
	box(Vector3(0, 0.12, 0), Vector3(0.4, 0.12, 0.36), st * 0.7)
	box(Vector3(0, 0.3, 0), Vector3(0.33, 0.08, 0.29), st * 0.85)
	var b := Vector3(0, 0.38, 0)
	lathe("m", b, [[0.31, 0.0], [0.26, 0.25], [0.2, 0.7], [0.19, 0.9], [0.24, 1.08], [0.2, 1.22], [0.08, 1.3]], 14, st, 0.78)
	for i in 7:
		var a := PI * (0.1 + 0.8 * i / 6.0)
		var u := Vector3(cos(a), 0, sin(a) * 0.78)
		bar(b + u * 0.315 + Vector3(0, 0.02, 0), b + u * 0.205 + Vector3(0, 0.7, 0), 0.02, st * 0.55)
	var hd := b + Vector3(0, 1.4, 0.05 if not weep else 0.12)
	ball_sq(hd, Vector3(0.17, 0.2, 0.17), st * 0.95)
	_quad("m", hd + Vector3(-0.1, -0.12, 0.13), hd + Vector3(0.1, -0.12, 0.13), hd + Vector3(0.085, 0.1, 0.165), hd + Vector3(-0.085, 0.1, 0.165), Vector3(0, 0, 1), [st * 0.55, st * 0.55, st * 0.25, st * 0.25])  # 두건 속 그늘
	for s: float in [-1.0, 1.0]:
		var sh := b + Vector3(s * 0.23, 1.06, 0.02)
		var el := b + Vector3(s * 0.25, 0.78, 0.16)
		var hn := (hd + Vector3(s * 0.06, -0.03, 0.2)) if weep else (b + Vector3(s * 0.04, 0.9, 0.27))
		bar(sh, el, 0.075, st)
		bar(el, hn, 0.06, st * 1.08)
		ball(hn, 0.06, st * 1.15)


## 굳은 사람들(저녁의 집 쉼터): kneel 무릎 꿇음 · sit 걸터앉음 · child · elder 지팡이 · pair 손잡은 둘 · family 셋 · lie 누운 이(돌 침상) · crumbled 허물어짐 · reach 손 뻗음
func _kept(v: String, st: Color) -> void:
	xf = xf * Transform3D(Basis(Vector3.UP, _r.randf_range(-0.35, 0.35)), Vector3(_r.randf_range(-0.08, 0.08), 0, _r.randf_range(-0.08, 0.05)))
	match v:
		"kneel":
			ball_sq(Vector3(0, 0.05, 0), Vector3(0.4, 0.06, 0.34), Color(0.2, 0.13, 0.18))
			lathe("m", Vector3(0, 0.05, 0), [[0.33, 0.0], [0.32, 0.16], [0.21, 0.4], [0.24, 0.66], [0.17, 0.8], [0.07, 0.86]], 12, st, 0.95)
			_head(Vector3(0, 0.95, 0.13), 1.0, st, true)
			for s: float in [-1.0, 1.0]:
				bar(Vector3(s * 0.2, 0.68, 0.06), Vector3(s * 0.04, 0.6, 0.3), 0.07, st * 1.08)
			ball(Vector3(0, 0.61, 0.33), 0.07, st * 1.2)
		"sit":
			box(Vector3(0, 0.2, -0.06), Vector3(0.5, 0.2, 0.24), st * 0.6)
			box(Vector3(0, 0.42, -0.06), Vector3(0.55, 0.05, 0.28), st * 0.8)
			lathe("m", Vector3(0, 0.44, -0.08), [[0.25, 0.0], [0.19, 0.35], [0.23, 0.6], [0.07, 0.78]], 12, st, 0.8)
			for s: float in [-1.0, 1.0]:
				bar(Vector3(s * 0.12, 0.52, 0.02), Vector3(s * 0.13, 0.5, 0.34), 0.1, st * 1.05)
				bar(Vector3(s * 0.13, 0.5, 0.34), Vector3(s * 0.12, 0.06, 0.38), 0.085, st * 0.85)
				bar(Vector3(s * 0.2, 1.0, 0.0), Vector3(s * 0.08, 0.66, 0.24), 0.065, st * 1.1)
			_head(Vector3(0, 1.32, 0.02), 1.0, st, seed_v % 2 == 0)
		"lie":
			box(Vector3(0, 0.2, 0.0), Vector3(0.42, 0.2, 0.92), st * 0.55)
			box(Vector3(0, 0.43, 0.0), Vector3(0.48, 0.05, 0.98), st * 0.8)
			var cl := [Color(0.3, 0.2, 0.34), Color(0.18, 0.25, 0.36), Color(0.34, 0.31, 0.26), Color(0.2, 0.28, 0.24)][seed_v % 4] as Color
			ball_sq(Vector3(0, 0.55, 0.12), Vector3(0.25, 0.16, 0.66), cl * 1.2)
			ball_sq(Vector3(0, 0.56, 0.7), Vector3(0.19, 0.17, 0.12), cl)
			box(Vector3(0, 0.52, -0.72), Vector3(0.24, 0.05, 0.15), Color(0.5, 0.48, 0.46))
			ball_sq(Vector3(0, 0.62, -0.66), Vector3(0.13, 0.13, 0.15), st * 1.15)
			ball(Vector3(0, 0.71, -0.1), 0.07, st * 1.2)
			for s: float in [-1.0, 1.0]:
				bar(Vector3(s * 0.2, 0.62, -0.42), Vector3(s * 0.03, 0.71, -0.1), 0.06, st)
		"crumbled":
			box(Vector3(0, 0.08, 0), Vector3(0.38, 0.08, 0.33), st * 0.7)
			lathe("m", Vector3(0, 0.14, 0), [[0.31, 0.0], [0.26, 0.25], [0.21, 0.5]], 12, st, 0.8)
			for i in 5:
				ball_sq(Vector3(_r.randf_range(-0.13, 0.13), 0.64 + 0.05 * (i % 2), _r.randf_range(-0.1, 0.1)), Vector3(0.1, 0.09, 0.1), st * _r.randf_range(0.7, 1.05))
			for i in 7:
				var a := _r.randf_range(-0.3, PI + 0.3)
				ball_sq(Vector3(cos(a) * 0.52, 0.06, sin(a) * 0.42), Vector3(1, 0.75, 1) * _r.randf_range(0.06, 0.13), st * _r.randf_range(0.7, 1.05))
			_head(Vector3(0.44, 0.14, 0.4), 0.95, st, false)
		"pair":
			_stand(Vector3(-0.22, 0, 0), 1.0, st, 0.1, 0)
			_stand(Vector3(0.24, 0, 0.06), 0.9, st * 1.08, -0.12, 1)
			ball(Vector3(0.02, 0.78, 0.2), 0.07, st * 1.2)
		"family":
			_stand(Vector3(-0.26, 0, -0.06), 1.0, st, 0.08, 0)
			_stand(Vector3(0.28, 0, -0.02), 0.93, st * 1.06, -0.1, 1)
			_stand(Vector3(0.02, 0, 0.26), 0.55, st * 1.14, 0.0, 2)
		"child":
			_stand(Vector3.ZERO, 0.6, st, 0.0, 2)
			ball(Vector3(0.24, 0.1, 0.22), 0.1, Color(0.34, 0.16, 0.13))
		"elder":
			_stand(Vector3.ZERO, 0.9, st, 0.0, 3)
			bar(Vector3(0.3, 0, 0.26), Vector3(0.24, 1.12, 0.2), 0.03, WOOD)
		_:  # reach
			_stand(Vector3.ZERO, 1.0, st, 0.0, 4)


## 선 사람 하나: way 0 두 손 모음 · 1 고개 숙임(긴 머리) · 2 아이 · 3 굽은 등 · 4 한 손을 앞으로 뻗음
func _stand(p: Vector3, k: float, st: Color, lean: float, way: int) -> void:
	var keep := xf
	xf = xf * Transform3D(Basis(Vector3(0, 0, 1), -lean) * Basis(Vector3(1, 0, 0), 0.16 if way == 3 else 0.0) * Basis().scaled(Vector3.ONE * k), p)
	lathe("m", Vector3.ZERO, [[0.29, 0.0], [0.24, 0.3], [0.18, 0.78], [0.18, 0.96], [0.23, 1.14], [0.18, 1.28], [0.07, 1.36]] if way != 1 else [[0.33, 0.0], [0.27, 0.35], [0.15, 0.86], [0.17, 1.0], [0.2, 1.14], [0.07, 1.34]], 12, st, 0.78)
	for i in 5:
		var a := PI * (0.14 + 0.72 * i / 4.0)
		bar(Vector3(cos(a) * 0.29, 0.02, sin(a) * 0.23), Vector3(cos(a) * 0.19, 0.76, sin(a) * 0.15), 0.012, st * 0.5)
	lathe("m", Vector3.ZERO, [[0.195, 0.82], [0.195, 0.88]], 12, st * 0.55, 0.78)
	for s: float in [-1.0, 1.0]:
		var hn := Vector3(s * 0.05, 0.92, 0.27)
		if way == 4 and s > 0.0:
			hn = Vector3(0.3, 1.2, 0.48)
		elif way == 2:
			hn = Vector3(s * 0.26, 0.7, 0.1)
		var el := Vector3(s * 0.27, 0.92, 0.12)
		bar(Vector3(s * 0.21, 1.17, 0.0), el, 0.07, st)
		bar(el, hn, 0.055, st * 1.08)
		ball(hn, 0.055, st * 1.18)
	_head(Vector3(0, 1.48, 0.1 if way in [1, 3] else 0.03), 1.0, st, way in [0, 3])
	if way == 1:
		ball_sq(Vector3(0, 1.4, -0.07), Vector3(0.17, 0.27, 0.12), st * 0.6)
	xf = keep


func _head(c: Vector3, k: float, st: Color, hood: bool) -> void:
	ball_sq(c, Vector3(0.15, 0.18, 0.15) * k, st * 1.1)
	if hood:
		ball_sq(c + Vector3(0, 0.03, -0.04) * k, Vector3(0.19, 0.21, 0.17) * k, st * 0.8)
	else:
		ball_sq(c + Vector3(0, 0.08, -0.04) * k, Vector3(0.165, 0.14, 0.15) * k, st * 0.62)
	for s: float in [-1.0, 1.0]:
		box(c + Vector3(s * 0.055, -0.01, 0.145) * k, Vector3(0.028, 0.008, 0.01) * k, st * 0.3)


## 비석(저녁의 집 묘지 — 같은 상이 되풀이되던 것을 갈래로): slab 둥근 머리 판 · ledger 누운 판 · obelisk · sun 해 비석 · broken 부러진 판 · lantern 등롱 비석 · mound 흙무덤과 꽃 · urn 단지
func grave(v: String, o: Dictionary) -> void:
	_begin(o)
	var st: Color = (_c(o.get("stone"), Color(0.4, 0.41, 0.47))) * _r.randf_range(0.82, 1.18)
	var moss := Color(0.13, 0.19, 0.08)
	var lean := Basis(Vector3(0, 0, 1), _r.randf_range(-0.09, 0.09)) * Basis(Vector3(1, 0, 0), _r.randf_range(-0.12, 0.04))
	xf = xf * Transform3D(Basis(Vector3.UP, _r.randf_range(-0.08, 0.08)), Vector3(_r.randf_range(-0.07, 0.07), 0, _r.randf_range(-0.08, 0.04)))
	if v in ["slab", "broken", "sun", "mound"]:
		_mound(0.42, 0.1, Color(0.12, 0.1, 0.07), Vector3(0, 0, 0.34))
	var base := xf
	xf = xf * Transform3D(lean, Vector3(0, 0, -0.12))
	match v:
		"slab", "broken":
			var w := _r.randf_range(0.26, 0.34)
			var h := _r.randf_range(0.62, 0.95) * (0.55 if v == "broken" else 1.0)
			box(Vector3(0, 0.06, 0), Vector3(w + 0.09, 0.07, 0.15), st * 0.75)
			box(Vector3(0, h * 0.5, 0), Vector3(w, h * 0.5, 0.08), st)
			if v == "slab":
				var n := 10
				for i in n:
					var a := PI * i / n
					var b := PI * (i + 1) / n
					var k := 0.75 if seed_v % 2 == 0 else 1.0
					var p := Vector3(cos(a) * w, h + sin(a) * w * k, 0.08)
					var q := Vector3(cos(b) * w, h + sin(b) * w * k, 0.08)
					_tri("m", Vector3(0, h, 0.08), p, q, Vector3(0, 0, 1), st, st, st)
					_quad1("m", p, q, q - Vector3(0, 0, 0.16), p - Vector3(0, 0, 0.16), Vector3(cos(a), sin(a) + 0.2, 0), st * 1.2)
				disc(Vector3(0, h + 0.04, 0.085), w * 0.42, 0.012, st * 1.25, 12)
			else:
				for i in 3:
					_tri("m", Vector3(-w + i * w * 0.66, h, 0.08), Vector3(-w + (i + 1) * w * 0.66, h, 0.08), Vector3(-w + (i + 0.4) * w * 0.66, h + 0.08 + 0.09 * (i % 2), 0.0), Vector3(0, 0, 1), st, st, st * 1.2)
				box(Vector3(0.24, 0.05, 0.42), Vector3(0.2, 0.05, 0.13), st * 0.9, Basis(Vector3.UP, 0.5))
			for i in 3:
				box(Vector3(0, h * (0.72 - 0.18 * i), 0.085), Vector3(w * (0.7 - 0.12 * (i % 2)), 0.012, 0.004), st * 0.42)
		"ledger":
			box(Vector3(0, 0.1, 0.24), Vector3(0.36, 0.1, 0.58), st * 0.8)
			box(Vector3(0, 0.22, 0.24), Vector3(0.31, 0.04, 0.52), st * 1.12)
			disc_flat(Vector3(0, 0.265, 0.02), 0.13, st * 0.55)
			for i in 3:
				box(Vector3(0, 0.262, 0.28 + 0.13 * i), Vector3(0.2, 0.004, 0.014), st * 0.45)
		"obelisk":
			box(Vector3(0, 0.1, 0), Vector3(0.32, 0.1, 0.28), st * 0.75)
			box(Vector3(0, 0.27, 0), Vector3(0.24, 0.08, 0.21), st * 0.9)
			var h := _r.randf_range(1.15, 1.6)
			lathe("m", Vector3(0, 0.34, 0), [[0.24, 0.0], [0.16, h], [0.0, h + 0.2]], 4, st)
			for i in 4:
				box(Vector3(0, 0.55 + 0.16 * i, 0.17 - 0.012 * i), Vector3(0.07, 0.012, 0.01), st * 0.4)
		"sun":
			box(Vector3(0, 0.3, 0), Vector3(0.09, 0.32, 0.08), st)
			box(Vector3(0, 0.06, 0), Vector3(0.24, 0.07, 0.17), st * 0.75)
			ring(Vector3(0, 0.84, 0), 0.24, 0.09, 0.07, st * 1.1, Basis(Vector3(1, 0, 0), PI * 0.5), 20)
			disc(Vector3(0, 0.84, 0), 0.1, 0.07, st * 1.2, 12)
			for i in 8:
				var a := TAU * i / 8.0
				bar(Vector3(cos(a) * 0.08, 0.84 + sin(a) * 0.08, 0), Vector3(cos(a) * 0.24, 0.84 + sin(a) * 0.24, 0), 0.025, st)
		"lantern":
			box(Vector3(0, 0.08, 0), Vector3(0.26, 0.08, 0.24), st * 0.75)
			lathe("m", Vector3(0, 0.16, 0), [[0.1, 0.0], [0.08, 0.5], [0.2, 0.58], [0.2, 0.64]], 8, st)
			for s: float in [-1.0, 1.0]:
				for z: float in [-1.0, 1.0]:
					box(Vector3(s * 0.13, 0.94, z * 0.12), Vector3(0.03, 0.15, 0.03), st)
			box(Vector3(0, 0.92, 0), Vector3(0.09, 0.1, 0.09), Color(1.3, 0.85, 0.4))
			lathe("m", Vector3(0, 1.08, 0), [[0.3, 0.0], [0.24, 0.06], [0.05, 0.24], [0.06, 0.3], [0.0, 0.36]], 8, st * 1.1)
			halo(Vector3(0, 0.92, 0.2), 0.6, Color(1.0, 0.72, 0.35, 0.3))
		"urn":
			box(Vector3(0, 0.22, 0), Vector3(0.26, 0.22, 0.24), st * 0.85)
			box(Vector3(0, 0.47, 0), Vector3(0.31, 0.04, 0.29), st * 1.1)
			lathe("m", Vector3(0, 0.51, 0), [[0.09, 0.0], [0.08, 0.06], [0.2, 0.26], [0.16, 0.42], [0.1, 0.48], [0.13, 0.52], [0.0, 0.62]], 12, st * 1.05)
		"mound":
			xf = base
			_mound(0.46, 0.2, Color(0.14, 0.11, 0.07), Vector3(0, 0, 0.12))
			bar(Vector3(0, 0, -0.34), Vector3(0.03, 0.7, -0.36), 0.045, WOOD)
			bar(Vector3(-0.18, 0.5, -0.33), Vector3(0.2, 0.53, -0.33), 0.04, WOOD)
	xf = base
	if v != "lantern":
		for i in 2 + seed_v % 3:  # 이끼와 놓고 간 꽃
			ball_sq(Vector3(_r.randf_range(-0.34, 0.34), 0.03, _r.randf_range(0.02, 0.2)), Vector3(0.09, 0.05, 0.06), moss * _r.randf_range(0.8, 1.6))
	if seed_v % 3 == 0:
		for i in 5:
			var p := Vector3(-0.14 + 0.06 * i, 0.14, 0.42 + 0.04 * (i % 2))
			bar(p - Vector3(0.0, 0.07, -0.1), p, 0.01, Color(0.14, 0.22, 0.08))
			ball(p, 0.045, [Color(0.85, 0.8, 0.72), Color(0.62, 0.42, 0.7), Color(0.85, 0.55, 0.25)][(seed_v / 3) % 3])


func disc_flat(c: Vector3, r: float, col: Color) -> void:
	for i in 12:
		var a := TAU * i / 12.0
		var b := TAU * (i + 1) / 12.0
		_tri("m", c, c + Vector3(cos(a), 0, sin(a)) * r, c + Vector3(cos(b), 0, sin(b)) * r, Vector3.UP, col, col, col)


# ── 창살·문 ────────────────────────────────────────
## 한 칸 쇠창살. opts "axis": "z"면 남북으로 선다. post = 남북 한 칸. h = 키
func bars(v: String, o: Dictionary) -> void:
	_begin(o)
	if String(o.get("axis", "z" if v == "post" else "x")) == "z":
		xf = xf * Transform3D(Basis(Vector3.UP, PI * 0.5), Vector3.ZERO)
	if v == "door":
		_bar_door(o)
		return
	var h := float(o.get("h", 2.0))
	var col := Color(0.17, 0.175, 0.19) if v != "rusty" else Color(0.26, 0.13, 0.07)
	box(Vector3(0, 0.06, 0), Vector3(0.5, 0.06, 0.13), STONE * 0.6)
	for y: float in [0.24, h * 0.52, h]:
		box(Vector3(0, y, 0), Vector3(0.5, 0.045, 0.055), col * 0.85)
	for i in 6:
		var x := -0.5 + (i + 0.5) / 6.0
		if v == "bent" and i in [2, 3]:  # 벌려 놓은 두 살
			var s := -1.0 if i == 2 else 1.0
			bar(Vector3(x, 0.1, 0), Vector3(x + s * 0.13, h * 0.5, 0.05), 0.033, col)
			bar(Vector3(x + s * 0.13, h * 0.5, 0.05), Vector3(x, h + 0.12, 0), 0.033, col)
			continue
		if v == "rusty" and i == 3:
			bar(Vector3(x, 0.1, 0), Vector3(x + 0.04, h * 0.42, 0.0), 0.033, col * 1.3)
			continue
		bar(Vector3(x, 0.1, 0), Vector3(x, h + 0.12, 0), 0.033, col * (1.0 + 0.12 * (i % 2)))
		_tri("m", Vector3(x - 0.05, h + 0.12, 0), Vector3(x + 0.05, h + 0.12, 0), Vector3(x, h + 0.28, 0), Vector3(0, 0, 1), col, col, col * 1.5)


func _bar_door(o: Dictionary) -> void:
	var h := float(o.get("h", 2.0))
	var col := Color(0.19, 0.195, 0.21)
	for s: float in [-1.0, 1.0]:
		box(Vector3(s * 0.46, h * 0.5 + 0.06, 0), Vector3(0.055, h * 0.5 + 0.1, 0.085), Color(0.12, 0.12, 0.13))
	box(Vector3(0, h + 0.1, 0), Vector3(0.5, 0.06, 0.085), Color(0.12, 0.12, 0.13))
	var keep := xf
	if bool(o.get("open", false)):
		xf = xf * Transform3D(Basis(Vector3.UP, -1.45), Vector3(-0.4, 0, 0))
	else:
		xf = xf * Transform3D(Basis(), Vector3(-0.4, 0, 0))
	for y: float in [0.14, h * 0.5, h - 0.02]:
		box(Vector3(0.4, y, 0), Vector3(0.39, 0.05, 0.05), col)
	for i in 5:
		var x := 0.06 + 0.17 * i
		bar(Vector3(x, 0.1, 0), Vector3(x, h, 0), 0.034, col * (1.0 + 0.12 * (i % 2)))
	box(Vector3(0.7, h * 0.5, 0.04), Vector3(0.11, 0.15, 0.05), IRON * 1.7)
	box(Vector3(0.7, h * 0.49, 0.095), Vector3(0.022, 0.045, 0.006), DARK)
	for y: float in [0.3, h - 0.2]:
		box(Vector3(0.0, y, 0.0), Vector3(0.07, 0.08, 0.09), IRON * 1.5)
	xf = keep


## 문(벽 틈에 맞물린다): opts "axis" x(북·남을 보는 문)·z(동·서를 보는 문), "gap" 틈 너비, "h" 틈 높이, "open"
## iron_barred·iron_unbarred 쇠띠 문 · wood_* 널문 · double 두 짝 · bars 창살문
func door(v: String, o: Dictionary) -> void:
	_begin(o)
	var h := float(o.get("h", 2.1))
	var g := float(o.get("gap", 1.0)) * 0.5
	if String(o.get("axis", "x")) == "z":
		xf = xf * Transform3D(Basis(Vector3.UP, PI * 0.5), Vector3.ZERO)
	var open := bool(o.get("open", false)) or v.begins_with("open")
	if bool(o.get("stub", false)):  # 벽을 걷어 보는 중: 잘린 문설주와 문짝 밑동
		var sc := IRON if String(o.get("style", "")) == "bars" else Color(0.3, 0.18, 0.09)
		for s: float in [-1.0, 1.0]:
			box(Vector3(s * (g - 0.06), h * 0.5, 0), Vector3(0.07, h * 0.5, 0.2), sc * 0.72)
		if not open:
			box(Vector3(0, h * 0.5, 0.02), Vector3(g - 0.14, h * 0.5, 0.06), sc)
		return
	if String(o.get("style", "")) == "bars":
		o["open"] = open
		if g > 0.55:
			for s: float in [-1.0, 1.0]:
				box(Vector3(s * (g + 0.5) * 0.5, h * 0.5, 0), Vector3((g - 0.5) * 0.5, h * 0.5, 0.09), IRON * 0.7)
		_bar_door(o)
		return
	var iron := v.begins_with("iron") or v == "reinforced"
	var wood: Color = {"royal": Color(0.3, 0.13, 0.06), "bazaar": Color(0.12, 0.3, 0.3), "evening": Color(0.2, 0.16, 0.24), "noon": Color(0.45, 0.28, 0.1), "marsh": Color(0.24, 0.25, 0.2), "gnomon": Color(0.26, 0.13, 0.06)}.get(theme, Color(0.3, 0.18, 0.09))
	if iron:
		wood = Color(0.17, 0.14, 0.12)
	var jamb := wood * 0.72
	for s: float in [-1.0, 1.0]:
		box(Vector3(s * (g - 0.06), h * 0.5, 0), Vector3(0.07, h * 0.5, 0.2), jamb)
	box(Vector3(0, h - 0.05, 0), Vector3(g, 0.08, 0.2), jamb * 1.25)
	box(Vector3(0, 0.02, 0), Vector3(g, 0.025, 0.2), STONE * 0.7)
	var leaves := [[-g + 0.13, 2.0 * g - 0.26, 1.0]] if v != "double" and g < 0.95 else [[-g + 0.13, g - 0.135, 1.0], [g - 0.13, g - 0.135, -1.0]]
	for lf: Array in leaves:
		var keep := xf
		xf = xf * Transform3D(Basis(Vector3.UP, (-1.5 * float(lf[2])) if open else 0.0), Vector3(lf[0], 0, 0.02 if not open else 0.12))
		_leaf(float(lf[1]), h - 0.16, float(lf[2]), wood, iron, v)
		xf = keep


func _leaf(w: float, h: float, s: float, wood: Color, iron: bool, v: String) -> void:
	var n := maxi(3, roundi(w / 0.2))
	for i in n:
		box(Vector3(s * w * (i + 0.5) / n, h * 0.5 + 0.03, 0), Vector3(w * 0.5 / n - 0.008, h * 0.5, 0.05), wood * (0.9 + 0.16 * float((i * 5 + seed_v) % 3)))
	for y: float in ([0.2, 0.5, 0.82] if iron else [0.2, 0.8]):
		for z: float in [-0.058, 0.058]:
			box(Vector3(s * w * 0.47, h * y, z), Vector3(w * 0.47, 0.055, 0.012), IRON * 1.5)
			for i in 4:
				box(Vector3(s * w * (0.12 + 0.24 * i), h * y, z * 1.25), Vector3(0.022, 0.022, 0.008), IRON * 2.6)
	for z: float in [-0.08, 0.08]:
		ring(Vector3(s * w * 0.84, h * 0.48, z), 0.075, 0.03, 0.02, GOLD_D * 1.6, Basis(Vector3(1, 0, 0), PI * 0.5), 10)
	if v in ["iron_barred", "reinforced"]:
		box(Vector3(s * w * 0.5, h * 0.62, 0.11), Vector3(w * 0.52, 0.07, 0.04), IRON * 1.2)
	elif v == "wood_chained":
		for i in 9:
			box(Vector3(s * w * (0.08 + 0.1 * i), h * 0.5 + 0.03 * absf(i - 4.0), 0.08), Vector3(0.045, 0.02 if i % 2 else 0.032, 0.02), IRON * 2.2)
		box(Vector3(s * w * 0.5, h * 0.42, 0.1), Vector3(0.07, 0.08, 0.03), GOLD_D * 1.5)
	elif not iron:
		var c := Vector3(s * w * 0.5, h * 0.7, 0.058)  # 작은 살창
		box(c, Vector3(0.12, 0.12, 0.006), DARK)
		for i in 3:
			box(c + Vector3(-0.07 + 0.07 * i, 0, 0.008), Vector3(0.012, 0.12, 0.006), IRON * 1.6)


# ── 뿌리 ───────────────────────────────────────────
## 땅에서 솟았다 다시 박히는 굵은 뿌리. knot = 엉킨 마디(크게)
func roots(v: String, o: Dictionary) -> void:
	_begin(o)
	var bark := Color(0.2, 0.13, 0.08)
	var n := 7 if v == "knot" else 5
	var k := float(o.get("k", 1.25 if v == "knot" else 1.0))
	if v == "knot":
		_blob("m", Vector3(0, 0.16, -0.05) * k, Vector3(0.36, 0.3, 0.3) * k, seed_v, 0.35, 7, 12, bark)
	for i in n:
		var a := TAU * i / n + _r.randf_range(-0.3, 0.3)
		root_arm(Vector3(cos(a), 0, sin(a)) * 0.12 * k + Vector3(0, 0.2 * k, 0), a, _r.randf_range(0.55, 0.95) * k, 0.12 * k, bark)


## 뿌리 한 갈래: from에서 a 쪽으로 구불거리며 가늘어지다 땅으로 들어간다. 둘레에 솟은 흙
func root_arm(from: Vector3, a: float, ln: float, r: float, bark: Color) -> void:
	var prev := from
	var pr := r
	var steps := 7
	var bend := _r.randf_range(-0.7, 0.7)
	for i in steps:
		var t := float(i + 1) / steps
		var d := Vector3(cos(a + bend * t), 0, sin(a + bend * t))
		var q := from + d * ln * t
		q.y = from.y * (1.0 - t) + 0.07 * sin(t * PI * 1.6) * (1.0 - t * 0.5) - 0.05 * t
		var r1 := r * (1.0 - 0.75 * t)
		_tube(prev, q, pr, r1, bark * (1.0 + 0.2 * (i % 2)))
		prev = q
		pr = r1
	ball_sq(Vector3(prev.x, 0.0, prev.z), Vector3(0.14, 0.05, 0.11), Color(0.13, 0.1, 0.06))


func _tube(a: Vector3, b: Vector3, r0: float, r1: float, col: Color) -> void:
	var d := (b - a).normalized()
	var u := d.cross(Vector3.UP).normalized()
	if u.length() < 0.5:
		u = Vector3.RIGHT
	var w := u.cross(d).normalized()
	for i in 7:
		var t := TAU * i / 7.0
		var e := TAU * (i + 1) / 7.0
		var n0 := u * cos(t) + w * sin(t)
		var n1 := u * cos(e) + w * sin(e)
		var lit := 0.72 + 0.5 * maxf(0.0, (n0 + n1).normalized().dot(Vector3(-0.5, 0.8, 0.2)))
		_quad1("m", a + n0 * r0, a + n1 * r0, b + n1 * r1, b + n0 * r1, n0 + n1, col * lit)

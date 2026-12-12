extends RefCounted
## 인형 무기 형태 부품(2026-12-12): 날 모양·코등이·자루 끝·장식·도끼/둔기/창/지팡이 머리·활 끝·방패 모양과 문장.
## 부품 이름은 scripts/rules/gear_form.gd PARTS 값. 모든 부품은 무기 관절 g의 x-y 면(칼 면 — 실루엣이 보이는 면)에 놓는다.
## 도트가 작으니(장검 ≈ 17도트) 부품은 2~5도트 덩어리로 굵게 — 실루엣이 읽히게.

enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }  # doll_rig.K와 같은 순서


## x-y 면 방향 dir로 +y를 돌리는 z 회전(도)
static func _rz(dir: Vector2) -> float:
	return rad_to_deg(atan2(-dir.x, dir.y))


## 막대(p0에서 dir 쪽으로 len)
static func _bar(r: Node3D, g: Node3D, p0: Vector3, dir: Vector2, len: float, wd: float, th: float, mt: Material) -> void:
	var d := dir.normalized()
	r._box(g, Vector3(wd, len, th), mt, p0 + Vector3(d.x, d.y, 0) * len * 0.5, Vector3(0, 0, _rz(d)))


## 뿔·가시(밑동 p0에서 dir 쪽으로 h)
static func _spike(r: Node3D, g: Node3D, p0: Vector3, dir: Vector2, rad: float, h: float, mt: Material) -> void:
	var d := dir.normalized()
	r._cone(g, rad, h, mt, p0 + Vector3(d.x, d.y, 0) * h * 0.5, Vector3(0, 0, _rz(d)))


## 고리(축 z — 칼 면에서 동그라미로 보인다)
static func _ring(r: Node3D, g: Node3D, at: Vector3, rad: float, th: float, mt: Material) -> void:
	var tm := TorusMesh.new()
	tm.inner_radius = rad
	tm.outer_radius = rad + th
	tm.rings = 16
	tm.ring_segments = 4
	r._mesh(g, tm, mt, at, Vector3(90, 0, 0))


## 해골(공 + 눈구멍 + 턱)
static func _skull(r: Node3D, g: Node3D, at: Vector3, rad: float, m: Dictionary) -> void:
	r._ball(g, rad, m["bone"], at, Vector3(1.0, 1.05, 0.9))
	for s: float in [-1.0, 1.0]:  # 눈구멍: 앞·옆(무기가 돌아가도 어느 쪽에서든 보이게)
		r._ball(g, rad * 0.32, m["hole"], at + Vector3(s * rad * 0.4, rad * 0.05, rad * 0.72))
		r._ball(g, rad * 0.28, m["hole"], at + Vector3(s * rad * 0.8, rad * 0.05, rad * 0.25))
	r._box(g, Vector3(rad * 1.1, rad * 0.5, rad * 1.2), m["bone"], at + Vector3(0, -rad * 0.8, 0.1))
	for k in 3:  # 이빨 틈
		r._box(g, Vector3(0.5, rad * 0.45, rad * 1.25), m["hole"], at + Vector3((k - 1) * rad * 0.32, -rad * 0.8, 0.12))


# ---------- 칼 ----------

## 코등이(가운데 y = 1.4)
static func guard(r: Node3D, g: Node3D, kind: String, bw: float, out: float, m: Dictionary) -> void:
	var t: Material = m["trim"]
	var c := Vector3(0, 1.4, 0)
	match kind:
		"cup":
			var cup := SphereMesh.new()
			cup.radius = 1.9
			cup.height = 1.9
			cup.is_hemisphere = true
			r._mesh(g, cup, t, c, Vector3(180, 0, 0))
		"bar":
			r._box(g, Vector3(2.6, 1.0, 1.5), t, c)
		"wide":
			r._box(g, Vector3(bw * 2.6, 1.3, 1.8), t, c)
			r._ball(g, 0.8, t, c + Vector3(bw * 1.3, 0, 0))
			r._ball(g, 0.8, t, c + Vector3(-bw * 1.3, 0, 0))
		"none":
			pass
		"horns":  # 양 끝에서 위로 휘는 뿔
			r._box(g, Vector3(bw * 1.7, 1.4, 1.8), t, c)
			for s: float in [-1.0, 1.0]:
				var b := c + Vector3(s * bw * 0.8, 0, 0)
				_spike(r, g, b, Vector2(s * 0.75, 0.66), 1.0, 3.2 + bw * 0.4, t)
				_spike(r, g, b + Vector3(s * 2.2, 2.0, 0), Vector2(s * 0.15, 1.0), 0.6, 2.4, t)
		"wings":  # 위로 젖힌 날개 두 겹
			r._box(g, Vector3(bw * 1.2, 1.4, 1.8), t, c)
			for s: float in [-1.0, 1.0]:
				_bar(r, g, c + Vector3(s * 0.5, 0, 0), Vector2(s * 0.82, 0.57), bw * 1.4 + 3.0, 1.7, 1.2, t)
				_bar(r, g, c + Vector3(s * 0.5, -0.5, 0), Vector2(s * 0.97, 0.22), bw * 1.0 + 2.2, 1.2, 1.1, t)
		"bat":  # 아래로 처진 박쥐 날개 + 끝 갈고리
			r._box(g, Vector3(bw * 1.2, 1.4, 1.8), t, c)
			for s: float in [-1.0, 1.0]:
				_bar(r, g, c, Vector2(s * 0.9, -0.42), bw * 1.3 + 2.6, 1.7, 1.2, t)
				_spike(r, g, c + Vector3(s * (bw * 1.2 + 2.2), -1.0 - bw * 0.4, 0), Vector2(s * 0.2, -1.0), 0.7, 2.0, t)
		"crescent":  # 칼끝 쪽으로 열린 초승달
			var rad := bw * 0.9 + 1.4
			for k in 5:
				var a := lerpf(-1.25, 1.25, float(k) / 4.0)
				r._box(g, Vector3(1.9, 1.3, 1.5), t, c + Vector3(sin(a) * rad, (1.0 - cos(a)) * rad * 0.9, 0), Vector3(0, 0, -rad_to_deg(a) * 0.7))
		"skull":
			r._box(g, Vector3(bw * 1.8, 1.1, 1.6), t, c)
			_skull(r, g, c + Vector3(0, -0.2, 0.3), 1.9, m)
		"thorn":
			r._box(g, Vector3(bw * 1.6, 1.2, 1.6), t, c)
			for d: Vector2 in [Vector2(0.9, 0.4), Vector2(-0.9, 0.4), Vector2(0.7, -0.7), Vector2(-0.7, -0.7)]:
				_spike(r, g, c + Vector3(d.x * bw * 0.6, 0, 0), d, 0.7, 2.6, t)
		"crystal":
			r._box(g, Vector3(bw * 1.6, 1.2, 1.6), t, c)
			for s: float in [-1.0, 1.0]:
				_spike(r, g, c + Vector3(s * bw * 0.8, 0, 0), Vector2(s * 0.55, 0.83), 1.1, 4.0, m["accent"])
				_spike(r, g, c + Vector3(s * bw * 0.8, 0, 0), Vector2(s * 0.95, -0.2), 0.8, 2.4, m["accent"])
		"ring":
			r._box(g, Vector3(bw * 1.6, 1.2, 1.6), t, c)
			_ring(r, g, c + Vector3(0, 1.4 + bw * 0.4, 0), bw * 0.85 + 0.6, 1.1, t)
		_:
			r._box(g, Vector3(bw * 2.0, 1.3, 1.8), t, c)


## 자루 끝(아래 끝 at)
static func pommel(r: Node3D, g: Node3D, kind: String, at: Vector3, m: Dictionary) -> void:
	var t: Material = m["trim"]
	match kind:
		"spike":
			r._ball(g, 0.8, t, at)
			_spike(r, g, at, Vector2(0, -1), 0.85, 3.0, t)
		"gem":
			r._ball(g, 1.5, m["accent"], at + Vector3(0, -0.4, 0))
			r._box(g, Vector3(2.0, 0.7, 1.4), t, at + Vector3(0, 0.6, 0))
		"ring":
			_ring(r, g, at + Vector3(0, -1.4, 0), 0.8, 0.8, t)
		"claw":
			r._ball(g, 0.8, t, at)
			for d: Vector2 in [Vector2(-0.55, -0.83), Vector2(0, -1), Vector2(0.55, -0.83)]:
				_spike(r, g, at, d, 0.55, 2.4, t)
		"skull":
			_skull(r, g, at + Vector3(0, -0.8, 0), 1.4, m)
		_:
			r._ball(g, 0.95, t, at)


## 날(밑동 y = 1.9에서 bl). 모양: straight·broad·cleaver·leaf·flame·serrated·hooked·forked·crystal
static func blade(r: Node3D, g: Node3D, kind: String, bl: float, bw: float, curve: float, out: float, rune: bool, m: Dictionary) -> void:
	var bm: Material = m["blade"]
	var prof: Array = [1.0]
	var wiggle := 0.0
	match kind:
		"broad":
			bw *= 1.4
		"cleaver":
			bw *= 1.6
		"crystal":
			bw *= 1.25
		"leaf":
			prof = [0.8, 1.2, 1.55, 1.3, 0.85]
		"flame":
			prof = [1.1, 1.1, 1.1, 1.1, 1.1, 1.1, 1.1]
			wiggle = 16.0
	var segs := prof.size()
	if curve > 0.0 and segs == 1:
		segs = 5
		prof = [1.0, 1.0, 1.0, 1.0, 1.0]
	var p := Vector3(0, 1.9, 0)
	var ang := 0.0
	var pts: Array = []  # [자리, 방향 Vector2, 너비]
	for i in segs:
		var seg := bl / float(segs)
		ang += curve * (6.0 + i * 8.0) * out
		var a2 := ang + (wiggle if i % 2 == 0 else -wiggle) * (0.0 if i == 0 else 1.0)
		var dir := Vector3(-sin(deg_to_rad(a2)), cos(deg_to_rad(a2)), 0)
		var wi := bw * float(prof[i]) * (1.0 - i * 0.06 * curve)
		r._box(g, Vector3(wi, seg + (0.5 if segs > 1 else 0.0), 1.3), bm, p + dir * seg * 0.5, Vector3(0, 0, a2))
		if rune or segs == 1:
			r._box(g, Vector3(0.6, seg * 0.85, 1.45), m["glow"] if rune else m["fuller"], p + dir * seg * 0.45, Vector3(0, 0, a2))  # 피홈·날 빛줄
		pts.append([p + dir * seg * 0.5, Vector2(dir.x, dir.y), wi])
		p += dir * seg
	var tip_dir := Vector2(-sin(deg_to_rad(ang)), cos(deg_to_rad(ang)))
	match kind:
		"cleaver":  # 비스듬히 잘린 넓은 끝
			r._box(g, Vector3(bw, bw * 0.55, 1.3), bm, p + Vector3(0, bw * 0.1, 0), Vector3(0, 0, out * 28.0))
		"forked":  # 두 갈래 끝
			for s: float in [-1.0, 1.0]:
				_spike(r, g, p - Vector3(0, 0.4, 0), tip_dir.rotated(s * 0.42), bw * 0.42, bw * 1.5 + 1.0, bm)
		_:
			r._cone(g, bw * 0.55, bw * 1.1, bm, p + Vector3(tip_dir.x, tip_dir.y, 0) * bw * 0.5, Vector3(0, 0, _rz(tip_dir)))  # 칼끝
	match kind:
		"serrated":  # 칼등 톱니
			for i in 4:
				var e: Array = _along(pts, (float(i) + 0.6) / 4.6)
				var d: Vector2 = e[1]
				var side := Vector2(d.y, -d.x) * (-out)
				_spike(r, g, e[0] + Vector3(side.x, side.y, 0) * float(e[2]) * 0.45, side * 0.85 + d * 0.5, 0.8, 2.0, bm)
		"hooked":  # 끝 가까이 뒤로 젖힌 갈고리 + 홈
			var e2: Array = _along(pts, 0.78)
			var d2: Vector2 = e2[1]
			var back := Vector2(d2.y, -d2.x) * (-out)
			_spike(r, g, e2[0] + Vector3(back.x, back.y, 0) * float(e2[2]) * 0.4, back * 0.7 - d2 * 0.7, 1.1, 3.4, bm)
			var e3: Array = _along(pts, 0.35)
			_spike(r, g, e3[0] + Vector3(back.x, back.y, 0) * float(e3[2]) * 0.4, back * 0.8 + d2 * 0.3, 0.8, 2.0, bm)
		"crystal":  # 날 양쪽으로 돋은 빛 수정
			for i in 3:
				var e4: Array = _along(pts, 0.25 + i * 0.25)
				var d4: Vector2 = e4[1]
				var s4 := 1.0 if i % 2 == 0 else -1.0
				var sd := Vector2(d4.y, -d4.x) * s4
				_spike(r, g, e4[0] + Vector3(sd.x, sd.y, 0) * float(e4[2]) * 0.4, sd * 0.8 + d4 * 0.6, 1.0, 3.2, m["accent"])


static func _along(pts: Array, frac: float) -> Array:
	if pts.size() == 1:
		var e: Array = pts[0]
		return [_lin(e, frac), e[1], e[2]]
	return pts[clampi(int(frac * pts.size()), 0, pts.size() - 1)]


## 한 토막 날에서 frac 자리(토막 가운데 ± 반 길이 — 길이는 모르니 가운데 기준 비율로)
static func _lin(e: Array, frac: float) -> Vector3:
	var c: Vector3 = e[0]
	var d: Vector2 = e[1]
	return c + Vector3(d.x, d.y, 0) * (frac - 0.5) * (c.y - 1.9) * 2.0


## 장식(축 y0~y1, 반너비 hw): spines·fins·chain·orbs·halo·shards·thorns
static func adorn(r: Node3D, g: Node3D, kind: String, y0: float, y1: float, hw: float, out: float, m: Dictionary) -> void:
	match kind:
		"spines":  # 칼등을 따라 돋은 가시
			for i in 4:
				var y := lerpf(y0, y1, 0.15 + i * 0.22)
				_spike(r, g, Vector3(-out * hw * 0.5, y, 0), Vector2(-out * 0.8, 0.6), 0.8, 2.6, m["dark"])
		"fins":  # 밑동에서 퍼지는 지느러미 두 쌍
			for s: float in [-1.0, 1.0]:
				_bar(r, g, Vector3(s * hw * 0.4, y0, 0), Vector2(s * 0.75, 0.66), hw * 0.8 + 3.0, 1.5, 0.9, m["trim"])
				_bar(r, g, Vector3(s * hw * 0.4, y0 + 1.6, 0), Vector2(s * 0.6, 0.8), hw * 0.6 + 2.0, 1.1, 0.9, m["trim"])
		"chain":  # 코등이에서 늘어진 사슬 + 방울
			for i in 4:
				r._ball(g, 0.6, m["dark"], Vector3(out * (hw * 0.6 + 0.4 * i), y0 - 2.2 - i * 1.3, 0.3))
			r._ball(g, 1.0, m["trim"], Vector3(out * (hw * 0.6 + 1.8), y0 - 7.6, 0.3))
		"orbs":  # 날 곁에 떠 있는 빛 구슬
			for i in 3:
				var s := 1.0 if i % 2 == 0 else -1.0
				r._ball(g, 1.5, m["accent"], Vector3(s * (hw * 0.5 + 2.6), lerpf(y0, y1, 0.25 + i * 0.3), 0.4))
		"halo":  # 날을 두른 빛 고리
			_ring(r, g, Vector3(0, lerpf(y0, y1, 0.62), 0), hw * 0.7 + 1.8, 1.5, m["accent"])
		"shards":  # 끝을 감싼 떠 있는 조각
			for s: float in [-1.0, 1.0]:
				_spike(r, g, Vector3(s * (hw * 0.5 + 2.0), y1 - 2.0, 0), Vector2(s * 0.4, 0.9), 0.8, 3.0, m["accent"])
			_spike(r, g, Vector3(0, y1 + 1.6, 0), Vector2(0, 1), 0.7, 2.4, m["accent"])
		"thorns":  # 양쪽 잔가시
			for i in 6:
				var s2 := 1.0 if i % 2 == 0 else -1.0
				_spike(r, g, Vector3(s2 * hw * 0.5, lerpf(y0, y1, 0.1 + i * 0.15), 0), Vector2(s2 * 0.9, 0.35), 0.55, 1.8, m["dark"])


# ---------- 도끼·둔기·곤봉 ----------

static func blunt_head(r: Node3D, g: Node3D, head: String, L: float, wd: float, y: float, out: float, has_trim: bool, rune: String, m: Dictionary) -> void:
	var blade: Material = m["blade"]
	var dark: Material = m["dark"]
	var t: Material = m["trim"] if has_trim else dark
	var bw2 := (L * 0.36 + 1.6) * wd
	var bh := (L * 0.32 + 1.4) * wd
	var mr := (2.8 + L * 0.09) * wd
	var hw := (2.8 + L * 0.06) * wd
	match head:
		"single", "double":
			axe_head(r, g, bw2, bh, y, out, blade, dark, rune)
			if head == "double":
				axe_head(r, g, bw2, bh, y, -out, blade, dark, rune)
			r._box(g, Vector3(1.9, 1.7, 1.7), t, Vector3(0, y, 0))
		"crescent":  # 큰 초승달 날: 넓은 날 + 위·아래로 휘어 뻗은 뿔 끝
			axe_head(r, g, bw2 * 1.05, bh * 1.25, y, out, blade, dark, rune)
			for s: float in [-1.0, 1.0]:
				var tip := Vector3(out * bw2 * 0.95, y + s * bh * 0.55, 0)
				_spike(r, g, tip, Vector2(-out * 0.45, s), bh * 0.28, bh * 0.75, blade)
			r._box(g, Vector3(1.9, 1.7, 1.7), t, Vector3(0, y, 0))
		"bearded":  # 아래로 길게 늘어진 수염 날 + 갈고리
			r._box(g, Vector3(bw2 * 0.55, bh * 0.5, 1.5), blade, Vector3(out * bw2 * 0.3, y, 0))
			r._box(g, Vector3(bw2 * 0.8, bh * 0.85, 1.4), blade, Vector3(out * bw2 * 0.65, y - bh * 0.45, 0))
			r._box(g, Vector3(0.7, bh * 1.4, 1.55), r._mat(Color(0.86, 0.86, 0.84), 0, K.METAL) if rune == "" else m["glow"], Vector3(out * (bw2 * 1.05), y - bh * 0.35, 0))
			_spike(r, g, Vector3(out * bw2 * 0.95, y - bh * 0.95, 0), Vector2(-out * 0.6, -0.8), 0.9, 2.6, blade)
			_spike(r, g, Vector3(-out * 0.8, y, 0), Vector2(-out, 0.15), 0.8, 3.0, dark)
			r._box(g, Vector3(1.9, 1.7, 1.7), t, Vector3(0, y, 0))
		"winged":  # 양날 + 끝이 위로 솟은 날개
			for s: float in [-1.0, 1.0]:
				axe_head(r, g, bw2, bh, y, s, blade, dark, rune)
				_spike(r, g, Vector3(s * bw2 * 0.95, y + bh * 0.4, 0), Vector2(s * 0.35, 0.94), 1.0, 3.6, blade)
			_spike(r, g, Vector3(0, y + 0.8, 0), Vector2(0, 1), 0.9, 3.4, dark)
			r._box(g, Vector3(1.9, 1.7, 1.7), t, Vector3(0, y, 0))
		"pick":
			r._box(g, Vector3(L * 0.5, 1.3, 1.3), blade, Vector3(out * L * 0.22, y, 0), Vector3(0, 0, out * 12.0))
			r._box(g, Vector3(1.8, 1.8, 1.8), dark, Vector3(-out * 1.0, y, 0))
		"hammer", "maul":
			r._box(g, Vector3(hw * (1.6 if head == "maul" else 1.2), hw, hw), blade, Vector3(out * hw * 0.3, y, 0))
			if head != "maul":
				r._cone(g, hw * 0.4, hw * 1.1, dark, Vector3(-out * hw * 0.85, y, 0), Vector3(0, 0, -out * 90.0))
			r._box(g, Vector3(hw * 1.3, 0.5, hw * 1.1), t, Vector3(out * hw * 0.3, y + hw * 0.5, 0))
		"anvil":  # 모루 같은 큰 머리 + 뿔
			r._box(g, Vector3(hw * 2.1, hw * 1.1, hw * 1.1), blade, Vector3(0, y, 0))
			r._box(g, Vector3(hw * 2.5, hw * 0.45, hw * 1.25), t, Vector3(0, y + hw * 0.7, 0))
			_spike(r, g, Vector3(out * hw * 1.0, y + hw * 0.2, 0), Vector2(out, 0.1), hw * 0.4, hw * 1.3, blade)
			r._box(g, Vector3(hw * 1.2, hw * 0.4, hw * 1.15), dark, Vector3(0, y - hw * 0.65, 0))
		"winged_h":  # 망치 + 위로 젖힌 날개
			r._box(g, Vector3(hw * 1.6, hw, hw), blade, Vector3(0, y, 0))
			for s: float in [-1.0, 1.0]:
				_bar(r, g, Vector3(s * hw * 0.5, y + hw * 0.3, 0), Vector2(s * 0.6, 0.8), hw * 1.4 + 2.0, 1.6, 1.0, t)
				_bar(r, g, Vector3(s * hw * 0.6, y, 0), Vector2(s * 0.85, 0.5), hw * 1.0 + 1.6, 1.2, 1.0, t)
		"beak":  # 짧은 망치 면 + 길게 휜 부리
			r._box(g, Vector3(hw * 1.0, hw, hw), blade, Vector3(out * hw * 0.3, y, 0))
			var p := Vector3(-out * hw * 0.3, y, 0)
			for k in 3:
				var d := Vector2(-out, -0.25 - k * 0.3)
				_bar(r, g, p, d, hw * 0.8, hw * (0.75 - k * 0.18), 1.2, blade)
				p += Vector3(d.normalized().x, d.normalized().y, 0) * hw * 0.8
			_spike(r, g, p, Vector2(-out * 0.4, -1), hw * 0.25, hw * 0.9, blade)
		"spiked", "flail":
			var hc := Vector3(0, y, 0)
			if head == "flail":
				for i in 3:
					r._ball(g, 0.6, dark, Vector3(out * (0.6 + i * 0.9), L * 0.95 - i * 1.2, 0))
				hc = Vector3(out * 3.2, L * 0.95 - 4.4, 0)
			var big := head == "spiked" and absf(L) > 0.0  # 가시 철퇴: 작은 공 + 굵고 긴 가시(공처럼만 보이지 않게)
			r._ball(g, mr * (0.72 if big else 1.0), blade, hc)
			for k3: Vector3 in [Vector3.RIGHT, Vector3.LEFT, Vector3.UP, Vector3.DOWN, Vector3.BACK, Vector3.FORWARD]:
				r._cone(g, 1.1 if big else 0.6, mr * 1.1 if big else 1.8, dark, hc + k3 * mr * (0.9 if big else 0.95), cone_rot(k3))
			if big:
				for k in 4:
					var a := TAU * (float(k) + 0.5) / 4.0
					_spike(r, g, hc + Vector3(cos(a), sin(a), 0) * mr * 0.5, Vector2(cos(a), sin(a)), 1.0, mr * 1.0, dark)
		"crown":  # 위로 솟은 왕관 가시 고리
			r._ball(g, mr * 0.75, blade, Vector3(0, y, 0))
			_ring(r, g, Vector3(0, y - mr * 0.1, 0), mr * 0.7, 1.4, t)
			for k in 5:
				var a := lerpf(-1.0, 1.0, float(k) / 4.0)
				_spike(r, g, Vector3(sin(a) * mr * 0.75, y + mr * 0.3, 0), Vector2(sin(a) * 0.6, 1), 1.2, mr * (1.1 if k != 2 else 1.6), dark)
		"star":  # 사방으로 뻗은 긴 가시 별(앞뒤로도)
			r._ball(g, mr * 0.7, blade, Vector3(0, y, 0))
			for k in 8:
				var a := TAU * float(k) / 8.0
				_spike(r, g, Vector3(0, y, 0) + Vector3(cos(a), sin(a), 0) * mr * 0.5, Vector2(cos(a), sin(a)), 1.2, mr * 1.4, dark)
			for k3: Vector3 in [Vector3.BACK, Vector3.FORWARD]:
				r._cone(g, 1.2, mr * 1.4, dark, Vector3(0, y, 0) + k3 * mr * 0.9, cone_rot(k3))
		"skull":  # 뿔 달린 해골 머리
			_skull(r, g, Vector3(0, y, 0), mr * 1.1, m)
			for s: float in [-1.0, 1.0]:
				_spike(r, g, Vector3(s * mr * 0.8, y + mr * 0.4, 0), Vector2(s * 0.8, 0.6), 0.9, mr * 1.1, dark)
		_:  # 철퇴: 쇠뭉치 + 날개
			r._ball(g, mr, blade, Vector3(0, y, 0))
			for a2: float in [0.0, 45.0, 90.0, 135.0]:
				r._box(g, Vector3(mr * 2.6, mr * 1.5, 0.9), blade, Vector3(0, y, 0), Vector3(0, a2, 0))
			if rune != "":
				r._box(g, Vector3(mr * 2.1, 0.6, mr * 2.1), m["glow"], Vector3(0, y, 0))


static func club_head(r: Node3D, g: Node3D, head: String, L: float, top_r: float, out: float, m: Dictionary) -> void:
	match head:
		"studded":  # 쇠 징
			for k in 6:
				var a := TAU * float(k) / 6.0
				_spike(r, g, Vector3(cos(a) * top_r * 0.8, L * 0.8 + sin(a) * 1.5, 0), Vector2(cos(a), 0.3), 0.7, 2.4, m["dark"])
			_spike(r, g, Vector3(0, L * 0.92, 0), Vector2(0, 1), 0.9, 2.6, m["dark"])
		"root":  # 뒤틀린 뿌리 혹
			for k in 3:
				r._ball(g, top_r * 0.55, r._mat(Color("#4e3420"), 0, K.WOOD), Vector3(out * (k - 1) * top_r * 0.6, L * 0.9 + k * 0.6, 0.3))
			_spike(r, g, Vector3(-out * top_r * 0.6, L * 0.85, 0), Vector2(-out, 0.8), 0.7, 3.0, r._mat(Color("#5a3e26"), 0, K.WOOD))


## 도끼날: 자루에서 바깥쪽으로 넓어지는 쐐기 + 벼린 날 끝(rune이면 날 끝이 빛 색)
static func axe_head(r: Node3D, g: Node3D, bw: float, bh: float, y: float, side: float, blade: Material, dark: Material, rune: String) -> void:
	r._box(g, Vector3(bw, bh * 0.7, 1.5), blade, Vector3(side * bw * 0.5, y, 0))
	r._box(g, Vector3(bw * 0.4, bh, 1.4), blade, Vector3(side * bw * 0.85, y, 0))
	r._box(g, Vector3(0.7, bh * 1.02, 1.55), r._mat(Color(rune), 4) if rune != "" else r._mat(Color(0.86, 0.86, 0.84), 0, K.METAL), Vector3(side * (bw + 0.1), y, 0))
	r._box(g, Vector3(bw * 0.5, 0.5, 1.6), dark, Vector3(side * bw * 0.3, y - bh * 0.32, 0))


static func cone_rot(dir: Vector3) -> Vector3:
	if dir == Vector3.UP:
		return Vector3.ZERO
	if dir == Vector3.DOWN:
		return Vector3(180, 0, 0)
	if dir == Vector3.RIGHT:
		return Vector3(0, 0, -90)
	if dir == Vector3.LEFT:
		return Vector3(0, 0, 90)
	return Vector3(90 if dir == Vector3.BACK else -90, 0, 0)


# ---------- 창·지팡이 ----------

static func pole_head(r: Node3D, g: Node3D, head: String, top: float, wd: float, out: float, rune: String, m: Dictionary) -> void:
	var blade: Material = m["blade"]
	match head:
		"glaive":
			r._box(g, Vector3(2.6 * wd, 6.0, 1.0), blade, Vector3(out * 0.6, top + 3.0, 0), Vector3(0, 0, out * 10.0))
			r._cone(g, 1.3, 2.4, blade, Vector3(out * 1.0, top + 6.8, 0), Vector3(0, 0, out * 10.0))
		"halberd":
			r._cone(g, 0.9, 4.0, blade, Vector3(0, top + 2.0, 0))
			axe_head(r, g, 3.6 * wd, 4.0 * wd, top - 0.5, out, blade, m["dark"], rune)
			r._cone(g, 0.6, 2.2, m["dark"], Vector3(-out * 1.4, top - 0.5, 0), Vector3(0, 0, out * 90.0))
		"cone":
			r._cone(g, 1.9, 7.0, blade, Vector3(0, top + 3.5, 0))
			var gd := CylinderMesh.new()
			gd.top_radius = 0.9
			gd.bottom_radius = 2.4
			gd.height = 2.4
			r._mesh(g, gd, m["trim"], Vector3(0, 1.6, 0))
		"spike":
			r._cone(g, 0.9, 4.0, blade, Vector3(0, top + 2.0, 0))
		"trident":
			for x: float in [-1.6, 0.0, 1.6]:
				r._cone(g, 0.55, 3.4 if x == 0.0 else 2.8, blade, Vector3(x, top + 2.0, 0))
			r._box(g, Vector3(4.0, 0.9, 0.9), blade, Vector3(0, top + 0.4, 0))
		"winged":  # 잎 날 + 밑동에서 솟은 날개 두 쪽
			_leaf(r, g, top, wd, rune, m)
			for s: float in [-1.0, 1.0]:
				_spike(r, g, Vector3(s * 0.6, top + 0.6, 0), Vector2(s * 0.8, 0.55), 1.0, 3.8 * wd, blade)
		"forked":  # 두 갈래 창끝
			for s: float in [-1.0, 1.0]:
				_bar(r, g, Vector3(0, top + 0.4, 0), Vector2(s * 0.38, 0.92), 5.4 * wd, 1.4, 1.1, blade)
				_spike(r, g, Vector3(s * 2.0 * wd, top + 5.3 * wd, 0), Vector2(s * 0.2, 1), 0.8, 2.6, blade)
			if rune != "":
				r._ball(g, 0.9, m["glow"], Vector3(0, top + 2.4, 0))
		"crescent":  # 한쪽으로 크게 휜 달 날 + 끝 가시
			var rad := 4.2 * wd
			for k in 6:
				var a := lerpf(-1.2, 1.2, float(k) / 5.0)
				r._box(g, Vector3(1.9, rad * 0.55, 1.2), blade, Vector3(out * (cos(a) * rad * 0.7), top + rad + sin(a) * rad, 0), Vector3(0, 0, out * rad_to_deg(a)))
			r._cone(g, 0.8, 3.6, blade, Vector3(0, top + rad * 2.0 + 1.0, 0))
			_bar(r, g, Vector3(0, top, 0), Vector2(0, 1), rad * 2.0, 1.1, 1.0, m["dark"])
		"flame":  # 물결치는 긴 날
			var p := Vector3(0, top + 0.4, 0)
			for k in 6:
				var a := (14.0 if k % 2 == 0 else -14.0)
				var d := Vector2(-sin(deg_to_rad(a)), cos(deg_to_rad(a)))
				r._box(g, Vector3(2.4 * wd, 1.9, 1.1), blade, p + Vector3(d.x, d.y, 0) * 0.95, Vector3(0, 0, a))
				p += Vector3(d.x, d.y, 0) * 1.7
			r._cone(g, 1.1 * wd, 2.6, blade, p + Vector3(0, 1.2, 0))
			if rune != "":
				r._box(g, Vector3(0.5, 8.0, 1.25), m["glow"], Vector3(0, top + 4.6, 0))
		"crystal":  # 빛 수정 창끝
			r._cone(g, 2.0 * wd, 8.0, m["accent"], Vector3(0, top + 4.0, 0))
			for s: float in [-1.0, 1.0]:
				_spike(r, g, Vector3(s * 0.8, top + 0.6, 0), Vector2(s * 0.5, 0.86), 0.9, 3.4, m["accent"])
		_:  # 나뭇잎 날
			_leaf(r, g, top, wd, rune, m)


static func _leaf(r: Node3D, g: Node3D, top: float, wd: float, rune: String, m: Dictionary) -> void:
	var lw := 2.4 * wd
	r._box(g, Vector3(lw, 5.0, 1.1), m["blade"], Vector3(0, top + 2.5, 0))
	r._cone(g, lw * 0.55, 2.4, m["blade"], Vector3(0, top + 6.2, 0))
	if rune != "":
		r._box(g, Vector3(0.5, 4.2, 1.25), m["glow"], Vector3(0, top + 2.5, 0))


## 머리 아래 날개(미늘창·언월도·지팡이 — 아래로 젖힌 두 쪽)
static func lugs(r: Node3D, g: Node3D, y: float, wd: float, m: Dictionary) -> void:
	for s: float in [-1.0, 1.0]:
		_bar(r, g, Vector3(s * 0.6, y, 0), Vector2(s * 0.85, -0.5), 3.6 * wd + 1.0, 1.3, 1.0, m["trim"])
		_spike(r, g, Vector3(s * (3.4 * wd + 1.4), y - 2.0 * wd - 0.6, 0), Vector2(s * 0.3, -1), 0.6, 1.8, m["trim"])


## 지팡이 머리(위 끝 y)
static func staff_top(r: Node3D, g: Node3D, kind: String, y: float, out: float, m: Dictionary) -> void:
	var wood: Material = r._mat(Color("#5a3e26"), 0, K.WOOD)
	match kind:
		"crook":  # 위에서 말려 내려온 갈고리
			var c := Vector3(out * 2.4, y + 2.6, 0)
			_bar(r, g, Vector3(0, y, 0), Vector2(0, 1), 2.8, 1.6, 1.4, wood)
			for k in 8:
				var a := lerpf(0.0, PI + 0.5, float(k) / 7.0)  # 자루 쪽(0) → 꼭대기(π/2) → 바깥 아래
				r._box(g, Vector3(1.7, 1.7, 1.4), wood, c + Vector3(-out * cos(a), sin(a), 0) * 2.5, Vector3(0, 0, out * rad_to_deg(a)))
			r._ball(g, 1.1, m["accent"], c + Vector3(0, -0.2, 0))
		"orb_cage":  # 갈퀴 손가락이 감싼 빛 구슬
			r._ball(g, 1.9, m["accent"], Vector3(0, y + 3.4, 0))
			for s: float in [-1.0, 1.0]:
				_bar(r, g, Vector3(s * 0.4, y, 0), Vector2(s * 0.6, 0.8), 3.2, 1.0, 1.0, m["trim"])
				_bar(r, g, Vector3(s * 2.3, y + 2.5, 0), Vector2(-s * 0.4, 0.92), 3.4, 0.9, 1.0, m["trim"])
			_bar(r, g, Vector3(0, y, 0.0), Vector2(0, 1), 1.4, 1.2, 1.2, m["trim"])
		"antlers":  # 갈래진 뿔
			for s: float in [-1.0, 1.0]:
				_bar(r, g, Vector3(s * 0.4, y, 0), Vector2(s * 0.55, 0.83), 5.6, 1.1, 1.1, wood)
				_spike(r, g, Vector3(s * 1.9, y + 2.4, 0), Vector2(s * 0.95, 0.3), 0.6, 2.8, wood)
				_spike(r, g, Vector3(s * 2.6, y + 3.6, 0), Vector2(s * 0.1, 1), 0.6, 2.6, wood)
				_spike(r, g, Vector3(s * 3.1, y + 4.6, 0), Vector2(s * 0.7, 0.7), 0.5, 2.2, wood)
		"crystal":  # 큰 빛 수정 + 곁가지 수정
			r._cone(g, 1.9, 7.0, m["accent"], Vector3(0, y + 3.7, 0))
			for s: float in [-1.0, 1.0]:
				_spike(r, g, Vector3(s * 0.8, y + 0.6, 0), Vector2(s * 0.45, 0.9), 1.0, 4.2, m["accent"])
			_bar(r, g, Vector3(0, y - 0.6, 0), Vector2(0, 1), 1.4, 2.6, 2.0, m["trim"])
		"sun":  # 빛 원반 + 빛살
			r._ball(g, 1.6, m["accent"], Vector3(0, y + 3.2, 0))
			_ring(r, g, Vector3(0, y + 3.2, 0), 2.4, 0.8, m["trim"])
			for k in 8:
				var a := TAU * float(k) / 8.0
				_spike(r, g, Vector3(0, y + 3.2, 0) + Vector3(cos(a), sin(a), 0) * 3.1, Vector2(cos(a), sin(a)), 0.6, 2.2, m["accent"])
		"moon":  # 초승달 + 안의 빛
			var c2 := Vector3(0, y + 3.4, 0)
			for k in 7:
				var a := lerpf(0.6, TAU - 0.6, float(k) / 6.0) * (1.0 if out > 0 else -1.0)
				r._box(g, Vector3(1.6, 1.8, 1.2), m["trim"], c2 + Vector3(-cos(a), sin(a), 0) * 2.8, Vector3(0, 0, rad_to_deg(a)))
			r._ball(g, 1.0, m["accent"], c2 + Vector3(-out * 0.4, 0, 0))
		"skull":
			_skull(r, g, Vector3(0, y + 2.6, 0), 2.2, m)
			for s: float in [-1.0, 1.0]:
				_spike(r, g, Vector3(s * 1.6, y + 3.4, 0), Vector2(s * 0.8, 0.6), 0.8, 3.0, m["dark"])


# ---------- 활·석궁 ----------

static func bow_extras(r: Node3D, g: Node3D, form: Dictionary, L: float, m: Dictionary, bm: Material) -> void:
	var tip := L * 0.47
	var kind := str(form.get("tips", ""))
	for s: float in [-1.0, 1.0]:
		var at := Vector3(0, s * tip, 0.4)
		match kind:
			"recurve":  # 끝이 앞으로 꺾임
				r._box(g, Vector3(1.3, 3.2, 1.3), bm, at + Vector3(0, s * 1.0, 1.4), Vector3(-s * 60.0, 0, 0))
			"horned":
				r._cone(g, 1.0, 3.8, m["trim"], at + Vector3(0, s * 1.8, -0.6), Vector3(0 if s > 0 else 180, 0, 0) + Vector3(-s * 20.0, 0, 0))
			"blade":  # 끝에 칼날
				r._box(g, Vector3(1.0, 4.2, 2.6), m["blade"], at + Vector3(0, s * 1.6, 1.0), Vector3(-s * 25.0, 0, 0))
				r._cone(g, 0.9, 2.2, m["blade"], at + Vector3(0, s * 4.0, 1.8), Vector3((0 if s > 0 else 180) - s * 25.0, 0, 0))
			"wing":  # 깃털 세 장
				for k in 3:
					r._box(g, Vector3(1.6, 3.6 - k * 0.6, 0.8), m["trim"], at + Vector3((k - 1) * 0.9, s * 1.6, -1.0 - k * 0.6), Vector3(-s * (30.0 + k * 22.0), 0, (k - 1) * 18.0))
		if form.has("tips2"):
			r._cone(g, 0.7, 2.2, m["dark"], Vector3(0, s * L * 0.22, 3.6), Vector3(90, 0, 0))
	if form.has("riser"):
		r._ball(g, 1.4, m["accent"], Vector3(0, 0, 3.9))
	for ad: String in ["adorn", "adorn2"]:
		if form.has(ad):
			adorn(r, g, str(form[ad]), -L * 0.3, L * 0.3, 2.2, 1.0, m)


static func crossbow_extras(r: Node3D, g: Node3D, form: Dictionary, L: float, m: Dictionary) -> void:
	if form.has("prongs"):
		for s: float in [-1.0, 1.0]:
			_spike(r, g, Vector3(s * L * 0.37, L * 0.6, 0), Vector2(s * 0.3, 1), 0.9, 3.4, m["blade"])
		_spike(r, g, Vector3(0, L * 0.68, 0), Vector2(0, 1), 1.0, 4.0, m["blade"])
	if form.has("riser"):
		r._ball(g, 1.3, m["accent"], Vector3(0, L * 0.3, 1.2))
	for ad: String in ["adorn", "adorn2"]:
		if form.has(ad):
			adorn(r, g, str(form[ad]), L * 0.05, L * 0.6, 2.0, 1.0, m)


# ---------- 방패 ----------

const SHIELD_YAW := -75.0

## 방패 면 f(팔뚝 바깥에 세움): 면 = f의 x-z, 앞(바깥) = -y, 위(팔꿈치 쪽) = -z. 모양 form·문장 emblem·가장자리 가시 rim
static func shield(r: Node3D, g: Node3D, c: Color, has_trim: bool, m: Dictionary, form: Dictionary, w: Dictionary) -> void:
	var yaw := Node3D.new()  # 면을 앞쪽으로 돌려(팔뚝 축) 앞모습에서도 방패 면이 보이게(2026-12-12)
	yaw.rotation_degrees = Vector3(0, SHIELD_YAW, 0)
	g.add_child(yaw)
	var f := Node3D.new()
	f.position = Vector3(1.4, 2.6, 0.6)
	f.rotation_degrees = Vector3(90, 0, 75)
	f.scale = Vector3.ONE * float(form.get("scale", 1.0))
	yaw.add_child(f)
	var kind_m: int = int({"mat_wood": K.WOOD, "mat_steel": K.METAL, "mat_gold": K.METAL}.get(str(w.get("material", "")), K.WOOD))
	var face: Material = r._mat(c, 0, kind_m)
	var steel: Material = r._mat(Color("#8a8e96"), 0, K.METAL)
	var t: Material = m["trim"] if has_trim else steel
	var rim_r := 5.6
	match str(form.get("form", "round")):
		"kite":  # 위가 넓고 아래가 뾰족한 연 모양
			r._box(f, Vector3(9.0, 1.0, 4.4), face, Vector3(0, 0, -3.6))
			var n := Node3D.new()
			n.scale = Vector3(1, 1, 1.7)
			n.position = Vector3(0, 0, 0.6)
			f.add_child(n)
			r._box(n, Vector3(6.4, 1.0, 6.4), face, Vector3.ZERO, Vector3(0, 45, 0))
			r._box(f, Vector3(9.4, 1.2, 0.9), t, Vector3(0, 0, -5.8))
			rim_r = 6.4
		"heater":  # 다리미 모양(곧은 위 + 둥근 아래)
			r._box(f, Vector3(10.0, 1.0, 5.6), face, Vector3(0, 0, -2.6))
			var n2 := Node3D.new()
			n2.scale = Vector3(1, 1, 1.15)
			n2.position = Vector3(0, 0, 0.8)
			f.add_child(n2)
			r._box(n2, Vector3(7.0, 1.0, 7.0), face, Vector3.ZERO, Vector3(0, 45, 0))
			r._box(f, Vector3(10.4, 1.2, 0.9), t, Vector3(0, 0, -5.4))
			rim_r = 6.2
		"tower":  # 몸을 가리는 큰 사각 방패
			r._box(f, Vector3(10.4, 1.0, 15.0), face, Vector3.ZERO)
			for z: float in [-7.4, 7.4]:
				r._box(f, Vector3(10.8, 1.3, 0.9), t, Vector3(0, 0, z))
			for x: float in [-5.2, 5.2]:
				r._box(f, Vector3(0.9, 1.3, 15.0), t, Vector3(x, 0, 0))
			rim_r = 7.0
		_:  # 둥근 방패(spiked도 둥근 바탕)
			var sm := CylinderMesh.new()
			sm.top_radius = 5.6
			sm.bottom_radius = 5.6
			sm.height = 1.0
			sm.radial_segments = 16
			r._mesh(f, sm, face, Vector3.ZERO)
			var rim := TorusMesh.new()
			rim.inner_radius = 5.2
			rim.outer_radius = 6.0
			rim.rings = 16
			rim.ring_segments = 4
			r._mesh(f, rim, t if has_trim else r._mat(Color("#8a8e96").darkened(0.35), 0, K.METAL), Vector3.ZERO)
	var front := Vector3(0, -0.7, 0)
	if str(form.get("form", "")) == "spiked":  # 가운데 큰 쇠뿔
		r._cone(f, 2.0, 6.0, steel, Vector3(0, -3.4, 0), Vector3(180, 0, 0))
	elif not form.has("emblem"):
		r._ball(f, 1.4, t, front)  # 가운데 쇠 돌기
	match str(form.get("emblem", "")):
		"sun":
			r._ball(f, 1.5, m["accent"], front, Vector3(1, 0.4, 1))
			for k in 8:
				var a := TAU * float(k) / 8.0
				r._box(f, Vector3(0.9, 0.5, 2.2), m["accent"], front + Vector3(sin(a), 0, cos(a)) * 3.0, Vector3(0, rad_to_deg(a), 0))
		"skull":
			r._ball(f, 2.2, m["bone"], front, Vector3(1, 0.35, 1.05))
			for s: float in [-1.0, 1.0]:
				r._box(f, Vector3(0.9, 0.5, 0.9), m["hole"], front + Vector3(s * 0.8, -0.6, -0.2))
		"horns":
			for s: float in [-1.0, 1.0]:
				r._cone(f, 1.0, 4.4, t, front + Vector3(s * 1.6, -0.2, -1.4), Vector3(90, s * 125.0, 0))
			r._ball(f, 1.3, t, front, Vector3(1, 0.4, 1))
		"star":
			for a2: float in [0.0, 45.0, 90.0, 135.0]:
				r._box(f, Vector3(0.9, 0.5, 6.4 if int(a2) % 90 == 0 else 4.2), m["accent"], front, Vector3(0, a2, 0))
		"tree":
			r._box(f, Vector3(1.0, 0.5, 4.0), r._mat(Color("#5a3e26"), 0, K.WOOD), front + Vector3(0, 0, 1.2))
			r._ball(f, 2.4, m["accent"], front + Vector3(0, 0, -1.6), Vector3(1, 0.3, 0.8))
		"eye":
			r._ball(f, 2.4, m["bone"], front, Vector3(1, 0.3, 0.55))
			r._ball(f, 0.9, m["accent"], front + Vector3(0, -0.4, 0), Vector3(1, 0.5, 1))
	if form.has("rim"):
		for k in 8:
			var a3 := TAU * (float(k) + 0.5) / 8.0
			r._cone(f, 0.7, 2.6, steel, Vector3(sin(a3), 0, cos(a3)) * (rim_r + 1.0), Vector3(90, rad_to_deg(a3), 0))

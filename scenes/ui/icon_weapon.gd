extends RefCounted
## 무기·방패 도트 아이콘(2026-12-12 2차 — 32×32, icon_paint.gd에서 부름): 외형 데이터(cutout_looks 모양·머리·코등이·폭·휨 + gear_form 형태 부품)를
## 2D로 직접 찍는다. 입은 모습(doll_weapon.gd)과 같은 데이터라 같은 무기는 같은 모양.
## 원거리 무기는 icon_ranged.gd. 구도: 모든 무기는 한 대각선 — 손잡이 왼쪽 아래 → 끝 오른쪽 위(축 좌표 s = 손잡이 끝에서 잰 칸, t = 축에서 오른쪽 아래로 잰 칸).
## 짧은 무기도 같은 축 길이를 채우고 비율(손잡이·날)로 구별한다. 방패는 가운데 앞모습.
## 칼날 = 능선 단면(빛 쪽 절반 밝음·반대 절반 그늘·빛 쪽 날 끝 흰 줄), 금속 머리 = 모서리 깎기, 자루 = 통.

const P := preload("res://scenes/ui/icon_paint.gd")
const R := preload("res://scenes/ui/icon_ranged.gd")
const A0 := Vector2(3.5, 28.5)
const U := Vector2(0.70710678, -0.70710678)
const NN := Vector2(0.70710678, 0.70710678)
const WOOD := Color("#7a5a36")
const GRIP := Color("#4a3226")
const IRON := Color("#7c766e")
const BONE := Color("#d8ccb0")

static var _a := A0
static var _len := 35.36


## 축 정하기: k = 축 길이 비율(1 = 대각선 전체), 가운데 정렬
static func axis(k := 1.0) -> void:
	_len = 35.36 * k
	_a = A0 + U * (35.36 - _len) * 0.5


static func W(s: float, t: float) -> Vector2:
	return _a + U * s + NN * t


static func wp(pts: Array) -> PackedVector2Array:
	var out := PackedVector2Array()
	for q: Vector2 in pts:
		out.append(W(q.x, q.y))
	return out


static func st(p: Vector2i) -> Vector2:
	var q := Vector2(p.x + 0.5, p.y + 0.5) - _a
	return Vector2(q.dot(U), q.dot(NN))


static func _col(look: Dictionary, key: String, def: Color) -> Color:
	var f: Dictionary = look.get("form", {})
	return Color(str(f[key])) if f.has(key) else def


static func _metal(look: Dictionary) -> Color:
	var m := str(look.get("material", ""))
	if m in ["mat_wood", "mat_bone", "mat_leather", "mat_cloth"]:
		return Color("#a6aeb8")
	return Color(str(look.get("color", "#a6aeb8")))


static func _wood(look: Dictionary) -> Color:
	return Color(str(look.get("color", "#7a5a36"))) if str(look.get("material", "")) == "mat_wood" else WOOD


static func _trim(look: Dictionary) -> Color:
	return _col(look, "trim", IRON)


static func _acc(look: Dictionary) -> Color:
	return _col(look, "accent", Color("#d8e0ea")).darkened(0.1)


static func _kind(look: Dictionary) -> String:
	var lid := str(look.get("id", "")).trim_prefix("look_")
	if lid in ["whip", "dart", "blowgun", "musket", "pistol", "sickle", "lance"]:
		return lid
	return str(look.get("shape", "sword"))


# ---------- 공용 부품 ----------

## 손잡이(감은 가죽 줄)
static func grip(im: Image, s0: float, s1: float, r := 1.1, c := GRIP) -> void:
	P.rod(im, W(s0, 0), W(s1, 0), r, c)
	var s := s0 + 1.0
	while s < s1:
		P.px(im, int(W(s, -0.3).x), int(W(s, -0.3).y), c.darkened(0.45))
		s += 2.0


## 자루(통 + 나뭇결 점)
static func shaft(im: Image, s0: float, s1: float, r: float, c: Color) -> void:
	P.rod(im, W(s0, 0), W(s1, 0), r, c)
	var s := s0 + 3.0
	while s < s1 - 1.0:
		var q := W(s, 0.5)
		P.px(im, int(q.x), int(q.y), c.darkened(0.3))
		s += 5.0


static func pommel(im: Image, s: float, kind: String, look: Dictionary) -> void:
	var m := _trim(look) if _trim(look) != IRON else _metal(look)
	var q := W(s, 0)
	match kind:
		"ring":
			P.ellipse(im, q.x, q.y, 2.4, 2.4, m, 1.0, true)
			P.hole(im, q.x - 0.7, q.y + 0.7, 0.9, 0.9)
		"spike":
			P.ridge(im, wp([Vector2(s + 1, -1.4), Vector2(s + 1, 1.4), Vector2(s - 3, 0)]), W(s + 1, 0), W(s - 3, 0), m)
		"gem", "claw":
			P.ellipse(im, q.x, q.y, 2.0, 2.0, m, 1.0, true)
			P.ellipse(im, q.x, q.y, 1.3, 1.3, _acc(look), 1.0, true, false)
			if kind == "claw":
				for t: float in [-2.0, 2.0]:
					P.line(im, W(s + 1, t), W(s - 1.5, t * 0.5), m.darkened(0.2))
			P.glint(im, int(q.x - 0.6), int(q.y - 0.6))
		"skull":
			P.ellipse(im, q.x, q.y, 2.3, 2.0, BONE, 1.0)
			P.px(im, int(q.x) - 1, int(q.y), P.INK)
			P.px(im, int(q.x) + 1, int(q.y), P.INK)
		_:
			P.ellipse(im, q.x, q.y, 1.8, 1.8, m, 1.0, true)


## 칼날(축 좌표 화소 단위로 판정): prof(f) = Vector3(lo, hi, gap) — 축 아래(-t, 빛 쪽) 폭·위(+t) 폭·가운데 틈(갈래 날),
## bend(f) = 축에서 벗어난 정도(휜 칼). 능선 = 날 가운데, 빛 쪽 날 끝 = 가장 밝은 단, 반대 날 끝 = 짙은 단.
static func blade(im: Image, s0: float, s1: float, prof: Callable, bend: Callable, c: Color, fuller := false, rune := Color(0, 0, 0, 0)) -> void:
	var r := P.ramp(c)
	var span := s1 - s0
	for y in P.N:
		for x in P.N:
			var q := st(Vector2i(x, y))
			var f := (q.x - s0) / span
			if f < 0.0 or f > 1.0:
				continue
			var pr: Vector3 = prof.call(f)
			var t: float = q.y - float(bend.call(f))
			if t < -pr.x or t > pr.y or absf(t - (pr.y - pr.x) * 0.5) < pr.z:
				continue
			var mid := (pr.y - pr.x) * 0.5
			if pr.z > 0.0:
				mid = -pr.x * 0.5 - pr.z * 0.5 if t < mid else pr.y * 0.5 + pr.z * 0.5
			var side := t - mid
			var col: Color = r[2]
			if absf(side) < 0.5 and pr.x + pr.y > 2.2:
				col = r[3]  # 능선
			elif side < 0.0:
				col = r[3] if t < -pr.x + 1.0 else r[2]  # 빛 쪽 면 — 날 끝은 밝은 줄
				if t < -pr.x + 1.0 and f > 0.1:
					col = r[4]
				if fuller and f < 0.62 and side > -1.5 and pr.x + pr.y > 3.4:
					col = r[1]  # 홈
			else:
				col = r[1] if t < pr.y - 1.0 else r[0]
			if rune.a > 0.0 and absf(side) < 0.5 and f > 0.1 and f < 0.7 and int(q.x) % 3 == 0:
				col = rune
			P._put(im, x, y, col)


## 날 모양 → 폭 함수(hw = 바탕 반폭, 끝 25%가 좁아짐)
static func blade_prof(kind: String, hw: float, single := false) -> Callable:
	var tip := 0.22
	match kind:
		"broad":
			return func(f: float) -> Vector3:
				var w := hw * 1.3 * (1.0 if f < 0.8 else (1.0 - f) / 0.2 + 0.05)
				return Vector3(w, w, 0)
		"leaf":
			return func(f: float) -> Vector3:
				var w := hw * (0.85 + 0.55 * sin(clampf(f, 0.0, 1.0) * PI * 0.85)) * (1.0 if f < 0.82 else (1.0 - f) / 0.18 + 0.05)
				return Vector3(w, w, 0)
		"serrated":
			return func(f: float) -> Vector3:
				var w := hw * (1.0 if f < 0.78 else (1.0 - f) / 0.22 + 0.05)
				var tooth := 1.1 * fposmod(f * 9.0, 1.0) if f < 0.75 else 0.0
				return Vector3(w + tooth, w, 0)
		"cleaver":
			return func(f: float) -> Vector3:
				var w := hw * (1.0 + f * 0.9)
				return Vector3(w * (1.0 if f < 0.9 else (1.0 - f) / 0.1 * 0.6 + 0.4), hw * 0.8, 0)
		"hooked":
			return func(f: float) -> Vector3:
				var w := hw * (1.0 if f < 0.8 else (1.0 - f) / 0.2 + 0.05)
				var hook := 2.2 * clampf(1.0 - absf(f - 0.72) / 0.1, 0.0, 1.0)
				return Vector3(w, w + hook, 0)
		"flame":
			return func(f: float) -> Vector3:
				var w := hw * (1.0 + 0.35 * sin(f * TAU * 3.0)) * (1.0 if f < 0.8 else (1.0 - f) / 0.2 + 0.05)
				return Vector3(w, w, 0)
		"crystal":
			return func(f: float) -> Vector3:
				var w := hw * (0.7 + 0.6 * absf(fposmod(f * 3.0, 1.0) - 0.5) * 2.0) * (1.0 if f < 0.75 else (1.0 - f) / 0.25 + 0.05)
				return Vector3(w, w, 0)
		"forked":
			return func(f: float) -> Vector3:
				var w := hw * 1.2 * (1.0 if f < 0.85 else (1.0 - f) / 0.15 + 0.3)
				return Vector3(w, w, 0.0 if f < 0.7 else 0.6)
	if single:
		return func(f: float) -> Vector3:
			var w := hw * (1.0 if f < 0.75 else (1.0 - f) / 0.25 + 0.05)
			return Vector3(w * 1.3, w * 0.55, 0)
	return func(f: float) -> Vector3:
		var w := hw * (1.0 if f < 1.0 - tip else (1.0 - f) / tip + 0.04)
		return Vector3(w, w, 0)


static func _straight() -> Callable:
	return func(_f: float) -> float: return 0.0


static func _curve(k: float) -> Callable:
	return func(f: float) -> float: return -k * 4.5 * f * f


## 코등이(축 s에 가로로). hw = 날 반폭
static func guard(im: Image, s: float, kind: String, look: Dictionary, hw: float) -> void:
	var m := _trim(look) if _trim(look) != IRON else _metal(look).darkened(0.1)
	var w := maxf(4.5, hw * 2.6)
	match kind:
		"none":
			return
		"cup":
			var q := W(s, 0)
			P.ellipse(im, q.x, q.y, 3.6, 3.6, m, 0.8, true)
			P.line(im, W(s, 3.0), W(s - 7.0, 2.2), m.darkened(0.15))  # 손 보호 활
			P.glint(im, int(q.x - 1), int(q.y - 1))
		"bar":
			P.bevel(im, wp([Vector2(s - 1, -w * 0.7), Vector2(s + 1, -w * 0.7), Vector2(s + 1, w * 0.7), Vector2(s - 1, w * 0.7)]), m, 1.0)
		"wide":
			P.bevel(im, wp([Vector2(s - 1.2, -w - 1.5), Vector2(s + 2.2, -w - 2.5), Vector2(s + 1.2, 0), Vector2(s + 2.2, w + 2.5), Vector2(s - 1.2, w + 1.5)]), m, 1.2)
		"horns":
			for sg: float in [-1.0, 1.0]:
				P.ridge(im, wp([Vector2(s - 1, sg * 1.5), Vector2(s + 1, sg * 1.5), Vector2(s + 6, sg * 6.5), Vector2(s + 2.5, sg * 5.5)]), W(s, sg), W(s + 6, sg * 6.5), BONE.darkened(0.15))
		"crystal":
			P.bevel(im, wp([Vector2(s - 0.8, -3), Vector2(s + 0.8, -3), Vector2(s + 0.8, 3), Vector2(s - 0.8, 3)]), m, 1.0)
			for sg: float in [-1.0, 1.0]:
				P.ridge(im, wp([Vector2(s, sg * 2.5), Vector2(s + 2, sg * 4.5), Vector2(s, sg * 7), Vector2(s - 2, sg * 4.5)]), W(s, sg * 2.5), W(s, sg * 7), _acc(look))
		"bat", "wings":
			for sg: float in [-1.0, 1.0]:
				var tip := -3.0 if kind == "bat" else 4.0
				P.bevel(im, wp([Vector2(s - 1, sg * 1.5), Vector2(s + 1.5, sg * 1.5), Vector2(s + tip, sg * 7.5), Vector2(s - 1.5, sg * 5.5), Vector2(s - 2.5, sg * 3.5)]), m, 1.0)
				if kind == "wings":
					P.line(im, W(s - 0.5, sg * 3), W(s + 2.5, sg * 6), m.darkened(0.4))
		"crescent":
			for i in 9:
				var a := lerpf(-1.0, 1.0, i / 8.0)
				P.ellipse(im, W(s + a * a * 4.0, a * 7.0).x, W(s + a * a * 4.0, a * 7.0).y, 1.2, 1.2, m, 1.0, true, false)
		"ring":
			var q := W(s, 0)
			P.ellipse(im, q.x, q.y, 4.0, 4.0, m, 1.0, true)
			P.hole(im, q.x, q.y, 2.2, 2.2)
		"skull":
			P.bevel(im, wp([Vector2(s - 1, -w * 0.8), Vector2(s + 1, -w * 0.8), Vector2(s + 1, w * 0.8), Vector2(s - 1, w * 0.8)]), m, 1.0)
			var q := W(s, 0)
			P.ellipse(im, q.x, q.y, 2.6, 2.4, BONE, 1.0)
			P.px(im, int(q.x) - 1, int(q.y), P.INK)
			P.px(im, int(q.x) + 1, int(q.y), P.INK)
		"thorn":
			P.bevel(im, wp([Vector2(s - 1, -w), Vector2(s + 1, -w), Vector2(s + 1, w), Vector2(s - 1, w)]), m, 1.0)
			for t: float in [-w, -w * 0.4, w * 0.4, w]:
				P.line(im, W(s, t), W(s + 2.5, t * 1.15), m.darkened(0.2))
		_:  # cross
			P.bevel(im, wp([Vector2(s - 1, -w), Vector2(s + 1, -w - 0.6), Vector2(s + 1, w + 0.6), Vector2(s - 1, w)]), m, 1.0)
			P.ellipse(im, W(s, -w - 0.5).x, W(s, -w - 0.5).y, 1.3, 1.3, m, 1.0, true, false)
			P.ellipse(im, W(s, w + 0.5).x, W(s, w + 0.5).y, 1.3, 1.3, m, 1.0, true, false)


## 장식(form adorn·adorn2) — 날·머리 근처 s, 축에서 폭 hw
static func adorn(im: Image, kind: String, s: float, hw: float, look: Dictionary) -> void:
	var acc := _acc(look)
	var m := _trim(look)
	match kind:
		"orbs":
			var q := W(s, 0)
			P.ellipse(im, q.x, q.y, 1.8, 1.8, acc, 1.0, true)
			P.glint(im, int(q.x - 0.5), int(q.y - 0.5))
		"halo":
			for i in 10:
				var a := i * TAU / 10.0
				var q := W(s + cos(a) * 1.5, sin(a) * (hw + 2.0))
				P.px(im, int(q.x), int(q.y), acc.lightened(0.2))
		"shards":
			for sg: float in [-1.0, 1.0]:
				var q := W(s + 4, sg * (hw + 3.5))
				P.ridge(im, PackedVector2Array([q + Vector2(0, -2), q + Vector2(1.2, 0), q + Vector2(0, 2), q + Vector2(-1.2, 0)]), q + Vector2(0, -2), q + Vector2(0, 2), acc)
		"fins":
			for sg: float in [-1.0, 1.0]:
				P.bevel(im, wp([Vector2(s, sg * hw), Vector2(s + 4, sg * hw), Vector2(s + 1, sg * (hw + 3))]), m, 1.0)
		"spines":
			for i in 3:
				var b := s + 2 + i * 4
				P.line(im, W(b, hw), W(b + 1.5, hw + 2.5), m.lightened(0.1))
		"chain":
			for i in 4:
				var q := W(1.0 - i * 0.6, 2.0 + i * 1.7)
				P.ellipse(im, q.x, q.y, 1.0, 1.0, IRON.lightened(0.1), 1.0, true)
		"thorns":
			for i in 5:
				var q := W(s - 3 + i * 2.2, (1.0 if i % 2 else -1.0) * (hw + 0.6))
				P.px(im, int(q.x), int(q.y), Color("#4e6a34"))


# ---------- 무기 ----------

static func weapon(im: Image, look: Dictionary) -> void:
	var f: Dictionary = look.get("form", {})
	match _kind(look):
		"sword", "sickle":
			sword(im, look, f)
		"dagger":
			sword(im, look, f, true)
		"dart":
			R.dart(im, look)
		"axe":
			axe(im, look, f)
		"hammer":
			hammer(im, look, f)
		"mace":
			mace(im, look, f)
		"club":
			club(im, look, f)
		"spear", "lance":
			spear(im, look, f)
		"staff":
			staff(im, look, f)
		"blowgun":
			R.blowgun(im, look)
		"bow":
			R.bow(im, look, f)
		"crossbow":
			R.crossbow(im, look, f)
		"sling":
			R.sling(im, look)
		"whip":
			R.whip(im, look)
		"musket":
			R.musket(im, look)
		"pistol":
			R.pistol(im, look)
		_:
			sword(im, look, f)


static func _blade_col(look: Dictionary) -> Color:
	var c := _col(look, "blade_tint", _metal(look))
	if look.has("glow"):
		c = c.lerp(Color(str(look["glow"])), 0.55)
	return c


static func sword(im: Image, look: Dictionary, f: Dictionary, dagger := false) -> void:
	var length := float(look.get("length", 40))
	var big := length >= 58
	axis(0.86 if dagger or length <= 26 else 1.0)
	var hw := clampf(2.3 * float(look.get("width", 1.0)), 1.2, 3.6)
	var g := 10.0 if not big else 12.0
	if dagger:
		g = 11.0
	var curve := float(look.get("curve", 0.0))
	var rank := int(f.get("rank", 0))
	var rune := _acc(look).lightened(0.2) if rank >= 4 else Color(0, 0, 0, 0)
	grip(im, 2.5, g, 1.5 if big else 1.35)
	var bk := str(f.get("blade", ""))
	var prof := blade_prof(bk, hw, curve > 0.0 and bk == "")
	blade(im, g + 0.5, _len - 0.3, prof, _curve(curve) if curve > 0.0 else _straight(), _blade_col(look), hw >= 1.6 and curve == 0.0, rune)
	if look.has("glow"):
		_glow(im, Color(str(look["glow"])))
	guard(im, g, str(f.get("guard", look.get("guard", "cross"))), look, hw)
	pommel(im, 2.0, str(f.get("pommel", "")), look)
	if f.has("adorn"):
		adorn(im, str(f["adorn"]), g + 2.0, hw, look)
	if f.has("adorn2"):
		adorn(im, str(f["adorn2"]), g + 4.0, hw, look)


## 불꽃·어둠 칼: 칼날 둘레에 빛 테
static func _glow(im: Image, c: Color) -> void:
	var src := im.duplicate() as Image
	for y in P.N:
		for x in P.N:
			if src.get_pixel(x, y).a > 0.5:
				continue
			for o: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
				var q := Vector2i(x, y) + o
				if q.x >= 0 and q.y >= 0 and q.x < P.N and q.y < P.N and src.get_pixel(q.x, q.y).a > 0.5 and st(q).x > 12.0:
					im.set_pixel(x, y, Color(c, 1.0) if (x + y) % 2 == 0 else c.darkened(0.25))
					break


static func axe(im: Image, look: Dictionary, f: Dictionary) -> void:
	axis(1.0)
	var length := float(look.get("length", 40))
	var head := str(f.get("head", look.get("head", "single")))
	var m := _col(look, "blade_tint", _metal(look))
	var hs := _len - 8.0  # 머리 가운데
	var sc := 0.85 if length <= 26 else (1.15 if length >= 58 else 1.0)
	shaft(im, 1.5, _len - 3.0, 1.4 if length < 58 else 1.6, _wood(look) if str(look.get("material", "")) == "mat_wood" else WOOD)
	grip(im, 1.5, 7.0, 1.55)
	var sides := [-1.0]
	if head == "double":
		sides = [-1.0, 1.0]
	for sg: float in sides:
		var pts: Array
		match head:
			"pick":
				pts = [Vector2(hs - 1.2, sg * 1.0), Vector2(hs + 1.2, sg * 1.0), Vector2(hs - 2.5, sg * 9.5)]
			"bearded":
				pts = [Vector2(hs - 1.5, sg), Vector2(hs + 2.5, sg), Vector2(hs + 4.5, sg * 7.5), Vector2(hs - 2.0, sg * 8.5), Vector2(hs - 8.5, sg * 6.5), Vector2(hs - 5.5, sg * 3.0)]
			"crescent":
				pts = [Vector2(hs - 1.5, sg), Vector2(hs + 1.5, sg), Vector2(hs + 6.0, sg * 5.5), Vector2(hs + 3.0, sg * 8.5), Vector2(hs - 3.0, sg * 9.0), Vector2(hs - 7.5, sg * 6.5), Vector2(hs - 3.0, sg * 4.0)]
			"winged":
				pts = [Vector2(hs - 1.5, sg), Vector2(hs + 1.5, sg), Vector2(hs + 6.5, sg * 8.0), Vector2(hs + 1.0, sg * 7.0), Vector2(hs - 1.5, sg * 8.5), Vector2(hs - 6.5, sg * 8.0), Vector2(hs - 2.5, sg * 4.0)]
			_:
				pts = [Vector2(hs - 1.5, sg), Vector2(hs + 1.5, sg), Vector2(hs + 4.0, sg * 7.5), Vector2(hs - 4.0, sg * 7.5)]
		var scaled: Array = []
		for q: Vector2 in pts:
			scaled.append(Vector2(hs + (q.x - hs) * sc, q.y * sc))
		var poly := wp(scaled)
		P.bevel(im, poly, m, 1.3)
		if head != "pick":  # 날 끝 밝은 줄(바깥 변)
			var e0: Vector2 = scaled[2]
			var e1: Vector2 = scaled[scaled.size() - 1] if head == "single" or head == "double" else scaled[scaled.size() - 2]
			P.line(im, W(e0.x - 0.3, e0.y - sg * 0.6), W(e1.x + 0.3, e1.y - sg * 0.6), P.ramp(m)[4] if sg < 0 else P.ramp(m)[3])
	if head != "double":  # 뒤 망치·가시
		var bk := 3.5 if f.get("spike", "") == "" else 5.5
		P.bevel(im, wp([Vector2(hs - 1.3, 1.0), Vector2(hs + 1.3, 1.0), Vector2(hs + 0.6, bk), Vector2(hs - 0.6, bk)]), m.darkened(0.15), 1.0)
	P.bevel(im, wp([Vector2(hs - 2.0, -1.6), Vector2(hs + 2.0, -1.6), Vector2(hs + 2.0, 1.6), Vector2(hs - 2.0, 1.6)]), _trim(look) if _trim(look) != IRON else m.darkened(0.25), 1.0)
	if f.has("adorn"):
		adorn(im, str(f["adorn"]), hs - 6.0, 1.3, look)
	pommel(im, 1.5, str(f.get("pommel", "")), look)


static func hammer(im: Image, look: Dictionary, f: Dictionary) -> void:
	axis(1.0)
	var length := float(look.get("length", 40))
	var head := str(f.get("head", look.get("head", "hammer")))
	var m := _col(look, "blade_tint", _metal(look))
	var big := head == "maul" or length >= 58
	var hs := _len - 7.0
	var hw := 4.5 if big else 3.2  # 머리 반두께(축 방향)
	var ext := 5.5 if big else 4.0  # 머리 길이(축 옆)
	if length <= 26:
		hw = 2.6
		ext = 3.5
	shaft(im, 1.5, _len - 3.5, 1.4 if not big else 1.6, WOOD)
	grip(im, 1.5, 7.5, 1.6)
	match head:
		"anvil":
			P.bevel(im, wp([Vector2(hs - hw, -ext - 1.5), Vector2(hs + hw, -ext - 1.5), Vector2(hs + hw * 0.6, -1), Vector2(hs + hw * 0.6, ext), Vector2(hs - hw * 0.6, ext), Vector2(hs - hw * 0.6, -1)]), m, 1.4)
		"beak":
			P.bevel(im, wp([Vector2(hs - hw, -ext), Vector2(hs + hw, -ext), Vector2(hs + hw, 1.2), Vector2(hs - hw, 1.2)]), m, 1.4)
			P.ridge(im, wp([Vector2(hs - 1.5, 1), Vector2(hs + 1.5, 1), Vector2(hs - 3.0, ext + 5.5)]), W(hs, 1), W(hs - 3, ext + 5.5), m)
		_:
			P.bevel(im, wp([Vector2(hs - hw, -ext), Vector2(hs + hw, -ext), Vector2(hs + hw, ext), Vector2(hs - hw, ext)]), m, 1.5)
			if not big:  # 전쟁 망치: 뒤 가시
				P.ridge(im, wp([Vector2(hs - 1.2, ext), Vector2(hs + 1.2, ext), Vector2(hs - 1.0, ext + 4.0)]), W(hs, ext), W(hs - 1, ext + 4), m)
	# 머리 띠(쇠 고리) + 날개
	P.line(im, W(hs - hw + 0.5, -ext + 0.5), W(hs + hw - 0.5, -ext + 0.5), P.ramp(m)[4])
	P.bevel(im, wp([Vector2(hs - hw - 0.3, -1.6), Vector2(hs + hw + 0.3, -1.6), Vector2(hs + hw + 0.3, 1.6), Vector2(hs - hw - 0.3, 1.6)]), _trim(look) if _trim(look) != IRON else m.darkened(0.2), 1.0)
	if head == "winged_h":
		for sg: float in [-1.0, 1.0]:
			P.bevel(im, wp([Vector2(hs + hw, sg * 2), Vector2(hs + hw + 4.5, sg * 4.5), Vector2(hs + hw, sg * 5)]), _acc(look), 1.0)
	P.ridge(im, wp([Vector2(hs + hw, -1.2), Vector2(hs + hw, 1.2), Vector2(hs + hw + 3.0, 0)]), W(hs + hw, 0), W(hs + hw + 3, 0), m)
	if f.has("adorn"):
		adorn(im, str(f["adorn"]), hs - 9.0, 1.3, look)
	pommel(im, 1.5, str(f.get("pommel", "")), look)


static func mace(im: Image, look: Dictionary, f: Dictionary) -> void:
	axis(1.0)
	var head := str(f.get("head", look.get("head", "flanged")))
	var m := _col(look, "blade_tint", _metal(look))
	if str(look.get("head", "")) == "flail":  # 도리깨: 짧은 자루 + 사슬 + 가시 공
		shaft(im, 1.5, 15.0, 1.4, WOOD)
		grip(im, 1.5, 7.0, 1.6)
		P.bevel(im, wp([Vector2(14, -1.6), Vector2(16, -1.6), Vector2(16, 1.6), Vector2(14, 1.6)]), IRON, 1.0)
		for i in 5:
			var q := W(16.5 + i * 1.6, -0.8 * sin(i * 0.9) - i * 0.6)
			P.ellipse(im, q.x, q.y, 0.9, 0.9, IRON.lightened(0.15), 1.0, true, false)
		_ball(im, W(28.0, -4.0), 4.2, m, "spiked" if head in ["flail", "spiked"] else head, look)
		return
	shaft(im, 1.5, _len - 6.0, 1.4, m.darkened(0.25) if str(look.get("material", "")) != "mat_wood" else WOOD)
	grip(im, 1.5, 8.0, 1.6)
	_ball(im, W(_len - 6.5, 0), 4.4, m, head, look)
	if f.has("adorn"):
		adorn(im, str(f["adorn"]), _len - 14.0, 1.3, look)
	pommel(im, 1.5, str(f.get("pommel", "")), look)


## 철퇴 머리(공 + 날개·가시·왕관·해골)
static func _ball(im: Image, c: Vector2, r: float, m: Color, head: String, look: Dictionary) -> void:
	match head:
		"flanged":
			for i in 6:
				var d := Vector2.RIGHT.rotated(i * TAU / 6.0 + 0.4)
				var pr := Vector2(-d.y, d.x)
				P.bevel(im, PackedVector2Array([c + pr * 0.9, c + d * (r + 1.6) + pr * 0.9, c + d * (r + 1.6) - pr * 0.9, c - pr * 0.9]), m.darkened(0.1), 1.0)
			P.ellipse(im, c.x, c.y, r * 0.8, r * 0.8, m, 1.0, true)
		"spiked", "star":
			var n := 8 if head == "spiked" else 6
			for i in n:
				var d := Vector2.RIGHT.rotated(i * TAU / n + 0.2)
				var pr := Vector2(-d.y, d.x)
				var ln := r + (3.0 if head == "spiked" else 4.5)
				P.ridge(im, PackedVector2Array([c + d * (r - 1) + pr * 1.2, c + d * ln, c + d * (r - 1) - pr * 1.2]), c, c + d * ln, m.lightened(0.05))
			P.ellipse(im, c.x, c.y, r, r, m.darkened(0.08), 1.0, true)
		"crown":
			P.ellipse(im, c.x, c.y, r, r, m, 1.0, true)
			for i in 5:
				var d := Vector2.RIGHT.rotated(-PI * 0.75 + i * PI * 0.25)
				P.ridge(im, PackedVector2Array([c + d * r + Vector2(-d.y, d.x) * 1.2, c + d * (r + 3.0), c + d * r - Vector2(-d.y, d.x) * 1.2]), c, c + d * (r + 3), _trim(look) if _trim(look) != IRON else m)
		"skull":
			P.ellipse(im, c.x, c.y, r, r * 0.95, BONE, 1.0)
			P.ellipse(im, c.x - 1.5, c.y, 1.1, 1.2, P.INK, 0.0, false, false)
			P.ellipse(im, c.x + 1.5, c.y, 1.1, 1.2, P.INK, 0.0, false, false)
			for x in 3:
				P.px(im, int(c.x) - 1 + x, int(c.y + r * 0.6), BONE.darkened(0.5))
			return
		_:
			P.ellipse(im, c.x, c.y, r, r, m, 1.0, true)
	P.glint(im, int(c.x - r * 0.4), int(c.y - r * 0.45), true)


static func club(im: Image, look: Dictionary, f: Dictionary) -> void:
	axis(1.0)
	var big := float(look.get("width", 1.0)) > 1.1
	var c := _wood(look)
	var rr := 4.2 if big else 3.3
	var body := {}
	for i in 10:  # 굵어지는 몸통(구간마다 통)
		var s0 := 6.0 + i * 2.6
		if P.look != "":
			body.merge(P.rod_cells(W(s0, 0), W(s0 + 3.0, 0), lerpf(1.3, rr, i / 9.0)))  # 한 덩어리로(마디 그늘 없이)
		else:
			P.rod(im, W(s0, 0), W(s0 + 3.0, 0), lerpf(1.3, rr, i / 9.0), c)
	P._fill(im, body, c)
	P.ellipse(im, W(_len - 2.5, 0).x, W(_len - 2.5, 0).y, rr, rr, c, 1.0)
	grip(im, 1.5, 7.0, 1.2)
	var head := str(f.get("head", ""))
	if head == "studded" or big:
		for p: Vector2 in [Vector2(_len - 4, -2.0), Vector2(_len - 8, 1.5), Vector2(_len - 11, -1.0), Vector2(_len - 3, 2.0)]:
			var q := W(p.x, p.y)
			P.ellipse(im, q.x, q.y, 1.0, 1.0, IRON.lightened(0.2), 1.0, true, false)
	elif head == "root":
		for p: Vector2 in [Vector2(_len - 6, -rr), Vector2(_len - 10, rr - 0.5), Vector2(_len - 2, rr * 0.7)]:
			var q := W(p.x, p.y)
			P.ellipse(im, q.x, q.y, 1.6, 1.6, c.darkened(0.1), 1.0)
	else:  # 나뭇결 옹이
		P.px(im, int(W(_len - 7, -0.5).x), int(W(_len - 7, -0.5).y), c.darkened(0.4))
		P.px(im, int(W(_len - 12, 0.8).x), int(W(_len - 12, 0.8).y), c.darkened(0.4))
	if f.has("adorn"):
		adorn(im, str(f["adorn"]), _len - 14.0, 2.0, look)


static func spear(im: Image, look: Dictionary, f: Dictionary) -> void:
	axis(1.0)
	var head := str(look.get("head", "leaf"))
	var m := _col(look, "blade_tint", _metal(look))
	if _kind(look) == "lance" or head == "cone":  # 기창: 굵은 원뿔 + 손 가리개 원판
		var cells := {}
		for y in P.N:
			for x in P.N:
				var q2 := st(Vector2i(x, y))
				var fr := (q2.x - 9.0) / (_len - 9.3)
				if fr < 0.0 or fr > 1.0:
					continue
				var rr := 3.6 * (1.0 - fr) + 0.5
				if absf(q2.y) <= rr:
					var u := q2.y / rr
					var n2 := NN * u
					cells[Vector2i(x, y)] = Vector3(n2.x, n2.y, sqrt(maxf(0.0, 1.0 - u * u)))
		var lc := Color(str(look.get("color", "#8a7a6a")))
		P._fill(im, cells, lc if str(look.get("material", "")) == "mat_wood" else _metal(look), true, false)
		for k in 3:  # 나선 띠(칠한 기창)
			P.line(im, W(12.0 + k * 6.5, -2.6 + k * 0.7), W(14.5 + k * 6.5, 2.6 - k * 0.7), _acc(look).darkened(0.3))
		var q := W(8.0, 0)
		P.bevel(im, wp([Vector2(6.5, -5.5), Vector2(9, -6), Vector2(9, 6), Vector2(6.5, 5.5)]), m, 1.4)
		grip(im, 1.5, 6.5, 1.5)
		P.glint(im, int(q.x - 2), int(q.y - 2))
		return
	shaft(im, 1.0, _len - 8.0, 1.3, WOOD)
	P.bevel(im, wp([Vector2(0.5, -1.3), Vector2(2.5, -1.3), Vector2(2.5, 1.3), Vector2(0.5, 1.3)]), IRON, 1.0)  # 물미
	var hs := _len - 10.0
	match head:
		"glaive":
			blade(im, hs - 2.0, _len - 0.3, func(fr: float) -> Vector3: return Vector3(3.4 * (1.0 if fr < 0.6 else (1.0 - fr) / 0.4 + 0.05), 1.0, 0), _curve(0.35), m)
		"halberd":
			blade(im, hs + 2.0, _len - 0.3, blade_prof("", 1.2), _straight(), m)
			P.bevel(im, wp([Vector2(hs - 1, -1), Vector2(hs + 4.5, -1), Vector2(hs + 6, -7.5), Vector2(hs - 2.5, -7.5)]), m, 1.3)
			P.line(im, W(hs + 5.6, -7.0), W(hs - 2.0, -7.0), P.ramp(m)[4])
			P.ridge(im, wp([Vector2(hs, 1), Vector2(hs + 3, 1), Vector2(hs + 3, 5.5)]), W(hs + 1, 1), W(hs + 3, 5.5), m)
		"trident":
			P.bevel(im, wp([Vector2(hs - 1, -4.6), Vector2(hs + 1, -4.6), Vector2(hs + 1, 4.6), Vector2(hs - 1, 4.6)]), m, 1.0)
			for t: float in [-3.8, 0.0, 3.8]:
				var e := _len - (1.5 if t == 0.0 else 3.5)
				P.rod(im, W(hs, t), W(e - 1.5, t), 0.75, m, true, false)
				P.ridge(im, wp([Vector2(e - 2.5, t - 1.3), Vector2(e - 2.5, t + 1.3), Vector2(e, t)]), W(e - 2.5, t), W(e, t), m)
		"spike":
			blade(im, hs - 1.0, _len - 0.3, func(fr: float) -> Vector3: return Vector3(1.4 * (1.0 - fr) + 0.4, 1.4 * (1.0 - fr) + 0.4, 0), _straight(), m)
		_:
			var hk := str(f.get("head", ""))
			blade(im, hs, _len - 0.3, blade_prof("flame" if hk == "flame" else ("crystal" if hk == "crystal" else ("forked" if hk == "forked" else "leaf")), 1.9), _straight(), m)
			if hk == "winged":
				for sg: float in [-1.0, 1.0]:
					P.bevel(im, wp([Vector2(hs - 1, sg), Vector2(hs + 1.5, sg), Vector2(hs - 2.5, sg * 5)]), m, 1.0)
			elif hk == "crescent":
				for i in 7:
					var a := lerpf(-1.0, 1.0, i / 6.0)
					var q := W(hs - 2 + a * a * 3.5, a * 5.5)
					P.ellipse(im, q.x, q.y, 1.1, 1.1, m, 1.0, true, false)
	P.bevel(im, wp([Vector2(hs - 2.5, -1.4), Vector2(hs - 0.5, -1.4), Vector2(hs - 0.5, 1.4), Vector2(hs - 2.5, 1.4)]), _trim(look), 1.0)  # 목 고리
	if f.get("lugs", "") == "wings":
		for sg: float in [-1.0, 1.0]:
			P.bevel(im, wp([Vector2(hs - 4, sg), Vector2(hs - 2.5, sg), Vector2(hs - 6, sg * 4.5)]), m.darkened(0.1), 1.0)
	if f.has("adorn"):
		adorn(im, str(f["adorn"]), hs - 8.0, 1.0, look)


static func staff(im: Image, look: Dictionary, f: Dictionary) -> void:
	var length := float(look.get("length", 58))
	var wand := length <= 26
	axis(0.78 if wand else 1.0)
	var c := _wood(look)
	var top := str(f.get("top", ""))
	var plain := str(look.get("item", "")) == "quarterstaff" or (top == "" and int(f.get("rank", 0)) == 0 and not wand)
	var end := _len - (0.5 if plain else 6.0)
	shaft(im, 0.5, end, 1.1 if wand else 1.4, c)
	if plain:  # 막대: 양 끝 쇠 고리 + 가운데 감은 손잡이
		for s: float in [1.0, _len - 2.5]:
			P.bevel(im, wp([Vector2(s - 0.5, -1.4), Vector2(s + 1.5, -1.4), Vector2(s + 1.5, 1.4), Vector2(s - 0.5, 1.4)]), IRON, 1.0)
		grip(im, _len * 0.42, _len * 0.58, 1.6)
		return
	if not wand:
		grip(im, _len * 0.35, _len * 0.5, 1.6)
	var acc := _acc(look)
	var tc := W(_len - 3.5, 0)
	match top:
		"crook":
			for i in 12:
				var a := i / 11.0 * PI * 1.3
				var q := W(end + sin(a) * 4.0, -(1.0 - cos(a)) * 3.2)
				P.ellipse(im, q.x, q.y, 1.2, 1.2, c, 1.0, false, false)
		"orb_cage":
			for sg: float in [-1.0, 0.0, 1.0]:
				P.line(im, W(end - 1, sg * 1.0), W(_len - 0.5, sg * 2.8), c.darkened(0.15), 1.0)
			P.ellipse(im, tc.x, tc.y, 2.6, 2.6, acc, 1.0, true)
			P.glint(im, int(tc.x - 1), int(tc.y - 1))
		"crystal":
			P.ridge(im, wp([Vector2(end - 1, -1.8), Vector2(_len - 2.5, -2.4), Vector2(_len + 0.5, 0), Vector2(_len - 2.5, 2.4), Vector2(end - 1, 1.8)]), W(end - 1, 0), W(_len + 0.5, 0), acc)
		"moon":
			P.ellipse(im, tc.x, tc.y, 4.0, 4.0, acc, 1.0, true)
			P.hole(im, tc.x + 1.8, tc.y - 1.8, 3.2, 3.2)
		"sun":
			for i in 8:
				var d := Vector2.RIGHT.rotated(i * TAU / 8.0)
				P.line(im, tc + d * 2.5, tc + d * 4.6, acc.darkened(0.1))
			P.ellipse(im, tc.x, tc.y, 2.6, 2.6, acc, 1.0, true)
			P.glint(im, int(tc.x - 1), int(tc.y - 1))
		"antlers":
			for sg: float in [-1.0, 1.0]:
				P.line(im, W(end, 0), W(_len, sg * 4.0), BONE.darkened(0.1), 1.0)
				P.line(im, W(end + 2.5, sg * 2.0), W(end + 2.0, sg * 5.5), BONE.darkened(0.1), 1.0)
		"skull":
			P.ellipse(im, tc.x, tc.y, 3.2, 3.0, BONE, 1.0)
			P.px(im, int(tc.x) - 1, int(tc.y), P.INK)
			P.px(im, int(tc.x) + 1, int(tc.y), P.INK)
		_:  # 옹이 머리 + 보석
			P.ellipse(im, tc.x, tc.y, 3.0, 3.0, c, 1.0)
			P.ellipse(im, tc.x - 0.5, tc.y - 0.5, 1.6, 1.6, acc, 1.0, true, false)
			P.glint(im, int(tc.x - 1), int(tc.y - 1))
	if f.has("adorn"):
		adorn(im, str(f["adorn"]), end - 6.0, 1.2, look)
	if f.has("pommel"):
		pommel(im, 1.0, str(f["pommel"]), look)


# ---------- 방패 ----------

## 방패(앞모습, 가운데): 모양(둥근·연·히터·탑·가시) = form.form, 나무 판 + 쇠 테두리(trim) + 가운데 혹 + 문장(form.emblem — 주제 색)
static func shield(im: Image, look: Dictionary) -> void:
	var f: Dictionary = look.get("form", {})
	var kind := str(f.get("form", "round"))
	var c := Color(str(look.get("color", "#7a5a36")))
	var metal := str(look.get("material", "")) not in ["mat_wood", "mat_hide", "mat_leather"]
	var rim := _col(look, "trim", IRON)
	var pts := PackedVector2Array()
	match kind:
		"kite":
			pts = PackedVector2Array([Vector2(6, 5), Vector2(16, 2.5), Vector2(26, 5), Vector2(25, 14), Vector2(16, 30), Vector2(7, 14)])
		"heater":
			pts = PackedVector2Array([Vector2(5, 3.5), Vector2(27, 3.5), Vector2(27, 13), Vector2(23, 23), Vector2(16, 29.5), Vector2(9, 23), Vector2(5, 13)])
		"tower":
			pts = PackedVector2Array([Vector2(7, 5), Vector2(16, 2.5), Vector2(25, 5), Vector2(25, 29.5), Vector2(7, 29.5)])
		_:
			for i in 24:
				var a := i * TAU / 24.0
				pts.append(Vector2(16, 16.5) + Vector2(cos(a), sin(a)) * 12.8)
	if kind == "spiked" or f.get("rim", "") == "spikes":
		for i in 8:
			var d := Vector2.RIGHT.rotated(i * TAU / 8.0 + 0.39)
			var q := Vector2(16, 16.5) + d * (12.0 if kind in ["spiked", "round"] else 10.5)
			P.ridge(im, PackedVector2Array([q + Vector2(-d.y, d.x) * 1.4, q + d * 3.0, q - Vector2(-d.y, d.x) * 1.4]), q, q + d * 3.0, IRON.lightened(0.15))
	P.bevel(im, pts, rim, 2.0, true)  # 테두리 판
	var inner := PackedVector2Array()
	var ctr := Vector2(16, 16.5)
	for q in pts:
		inner.append(ctr + (q - ctr) * 0.84)
	P.bevel(im, inner, c, 1.6 if metal else 1.0, metal, false, Vector3(-0.08, -0.1, 1))
	if not metal:  # 나무 판 줄
		for x: int in [11, 16, 21]:
			for y in P.N:
				if Geometry2D.is_point_in_polygon(Vector2(x + 0.5, y + 0.5), inner):
					P.px(im, x, y, c.darkened(0.3))
	var em := str(f.get("emblem", ""))
	var acc := _acc(look)
	match em:
		"sun":
			for i in 8:
				var d := Vector2.RIGHT.rotated(i * TAU / 8.0)
				P.line(im, ctr + d * 3.5, ctr + d * 6.5, acc)
		"star":
			var sp := PackedVector2Array()
			for i in 10:
				sp.append(ctr + Vector2.UP.rotated(i * PI / 5.0) * (7.0 if i % 2 == 0 else 3.0))
			P.poly(im, sp, acc, P.FACE, false)
		"horns":
			for sg: float in [-1.0, 1.0]:
				P.ridge(im, PackedVector2Array([ctr + Vector2(sg * 2, 1), ctr + Vector2(sg * 4, 1), ctr + Vector2(sg * 7.5, -7)]), ctr + Vector2(sg * 3, 1), ctr + Vector2(sg * 7.5, -7), BONE.darkened(0.1))
		"eye":
			P.ellipse(im, ctr.x, ctr.y, 6.5, 3.2, Color("#d8ccb0"), 0.3, false, false)
			P.ellipse(im, ctr.x, ctr.y, 2.4, 2.4, acc, 1.0, true, false)
			P.px(im, int(ctr.x), int(ctr.y), P.INK)
			return
		"skull":
			P.ellipse(im, ctr.x, ctr.y - 1, 4.5, 4.0, BONE, 1.0)
			P.ellipse(im, ctr.x - 1.8, ctr.y - 1, 1.2, 1.3, P.INK, 0.0, false, false)
			P.ellipse(im, ctr.x + 1.8, ctr.y - 1, 1.2, 1.3, P.INK, 0.0, false, false)
			P.rect(im, int(ctr.x) - 2, int(ctr.y) + 3, 5, 2, BONE.darkened(0.2), "h")
			return
		"tree":
			P.line(im, ctr + Vector2(0, 7), ctr + Vector2(0, -2), Color("#5a3e26"), 2.0)
			P.ellipse(im, ctr.x, ctr.y - 3.5, 5.0, 3.8, acc, 1.0)
			return
	# 가운데 쇠 혹(공 + 반짝임)
	P.ellipse(im, ctr.x, ctr.y, 3.4, 3.4, rim if rim != IRON else Color("#a6aeb8"), 1.0, true)
	P.glint(im, int(ctr.x - 1), int(ctr.y - 1))

extends RefCounted
## 초상 옷·갑옷·망토·머리 장비: 필드 인형과 같은 모습 데이터(armor·head_look·cloak_look·outfit)를 읽는다.

const C := preload("res://scenes/ui/portrait/pcanvas.gd")
const Style := preload("res://scenes/ui/portrait/pstyle.gd")
const PFace := preload("res://scenes/ui/portrait/pface.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const NECK := 17.5  # 머리 가운데 → 어깨선
const HATS := ["hat", "cavalier"]
const COVERS := ["helmet", "greathelm", "hood", "hat", "cavalier"]  # 정수리 머리카락을 덮는다(doll_gear COVERS_HAIR와 같게)


static func color_of(lk: Dictionary, def: Color) -> Color:
	if lk.has("color"):
		return Color(str(lk["color"]))
	if lk.has("material"):
		return Color(Cutout.material_color(str(lk["material"])))
	return def


static func kind_of(lk: Dictionary, def := 1) -> int:
	var m := str(lk.get("material", ""))
	if m.contains("steel") or m.contains("iron") or m.contains("mithril") or m.contains("gold") or m.contains("metal") or m.contains("bronze"):
		return C.METAL
	return C.LEATHER if m.contains("leather") or m.contains("hide") else (C.CLOTH if m.contains("cloth") else def)


static func _sh(lk: Dictionary) -> Dictionary:
	var bm: Dictionary = lk.get("body_mul", {})
	var k := clampf(float(bm.get("shoulder", 1.0)), 0.8, 1.25)
	match str(lk.get("template", "medium")):
		"small":
			k *= 0.84
		"dwarf":
			k *= 1.1
	return {"k": k, "x": 3.0, "y": NECK}


## 어깨·가슴 겉면(화면 좌표): 목에서 어깨 끝까지 한 줄로 내려오는 옆모습 선 + 팔 갈림 홈
static func _bust(cv: C, lk: Dictionary, grow := 0.0) -> Dictionary:
	var s := _sh(lk)
	var half: float = 22.5 * float(s["k"]) + grow
	var o := cv.origin + Vector2(s["x"], s["y"])
	var out := {}
	for x in range(maxi(0, int(o.x - half) - 1), mini(C.N, int(o.x + half) + 2)):
		var u := (x + 0.5 - o.x) / half
		var a := absf(u)
		if a >= 1.0:
			continue
		var top := o.y + 1.0 - grow + 9.0 * a ** 1.5 + (0.0 if a < 0.66 else 13.0 * (1.0 - sqrt(maxf(0.0, 1.0 - ((a - 0.66) / 0.34) ** 2))))
		for y in range(maxi(0, ceili(top)), C.N):
			var dn := y + 0.5 - top
			var ny := -0.95 * maxf(0.0, 1.0 - dn / 8.0) ** 1.3
			var nx := signf(u) * (0.22 * a + 0.72 * clampf((a - 0.62) / 0.38, 0.0, 1.0) ** 1.4)
			if dn > 9.0 and a > 0.6:  # 팔: 따로 둥글다
				nx = clampf((a - 0.82) / 0.2, -1.0, 1.0) * signf(u) * 0.75
			out[y * C.N + x] = [Vector3(nx, ny, sqrt(maxf(0.05, 1.0 - minf(0.95, nx * nx + ny * ny)))).normalized(), 0.0]
	return out


static func neck(cv: C, lk: Dictionary, f: Dictionary, skin: Color) -> void:
	var under := C.mul(skin, 0.6).lerp(Color(0.42, 0.14, 0.18), 0.2)
	var r := C.ramp(skin, C.SKIN)
	var w: float = f["neck"]
	var o := cv.origin
	var a := Vector2(o.x + 1.5, o.y + 8.0)
	var b := Vector2(o.x + 3.0, o.y + NECK + 7.0)
	for y in range(int(a.y), int(b.y)):
		var t := (y - a.y) / (b.y - a.y)
		var c := lerpf(a.x, b.x, t)
		var hw := w * (1.0 + maxf(0.0, t - 0.7) * 1.6)
		for x in range(roundi(c - hw), roundi(c + hw)):
			var u := (x + 0.5 - c) / hw
			var d := Vector3(u, 0.1, sqrt(maxf(0.0, 1.0 - u * u))).dot(C.LIGHT) - 0.08
			if y < o.y + 18.5 + u * 2.0:
				d -= 0.4  # 턱 그림자
			if y < o.y + 18.5 + u * 2.0 and not Style.cur.is_empty():  # 단순한 얼굴: 턱 그림자를 한 색으로 또렷이(턱과 목이 붙어 보이지 않게)
				cv.put(x, y, under)
				continue
			cv.put(x, y, r[C.step(d, C.SKIN)])
	if not Style.cur.is_empty():
		return
	# 목 힘줄·쇄골
	for i in 5:
		cv.shade(int(b.x) - 3 + i / 2, int(o.y) + int(NECK) + i, 0.82, Color(0.4, 0.14, 0.16))


static func body(cv: C, lk: Dictionary, skin: Color) -> void:
	var ar: Dictionary = lk.get("armor", {}) if lk.get("armor") is Dictionary else {}
	var outfit: Dictionary = lk.get("outfit", {})
	var parts: Array = outfit.get("parts", [])
	var tunic := C._hex(lk.get("tunic"), "#6b5a48")
	var accent := C._hex(outfit.get("accent"), "#c9a24a")
	var o := cv.origin + Vector2(3, NECK)
	var cover: Array = ar.get("cover", [])
	var bare_top: bool = bool(lk.get("bare", false)) or (bool(ar.get("clothes", false)) and not "torso" in cover)
	var robe: bool = str((ar.get("form", {}) as Dictionary).get("family", "")) == "robe"
	var worn := not ar.is_empty() and not bare_top
	var pat := str(ar.get("pattern", ""))
	var col := color_of(ar, tunic) if worn else (skin if bare_top else tunic)
	var kind := (kind_of(ar) if worn else (C.SKIN if bare_top else C.CLOTH))
	var plate := worn and kind == C.METAL and pat == ""
	var r := C.ramp(col, kind)
	var surf := _bust(cv, lk)
	var hide := str(lk.get("skin_kind", "")) if bare_top else ""
	if hide != "":
		kind = C.METAL if hide == "metal" else C.LEATHER
		r = C.ramp(col, kind)
	cv.fill(surf, r, kind, func(x: int, y: int, n: Vector3, _z: float) -> float:
		if hide != "":
			return PFace.hide_tex(hide, x, y, n)
		match pat:
			"chain":
				if y % 2 == 0:
					return -0.2 if (x + (y / 2) % 2) % 2 == 0 else -0.04
			"scale":
				var q := (x + (2 if (y / 3) % 2 == 0 else 0)) % 4
				return -0.3 if y % 3 == 2 or q == 0 else (0.14 if y % 3 == 0 and q == 1 else 0.0)
			"studs":
				return 0.7 if (x + (3 if (y / 4) % 2 == 0 else 0)) % 6 == 0 and y % 4 == 0 else 0.0
			"quilt":
				return -0.24 if (x + y) % 7 == 0 or (x - y + 70) % 7 == 0 else 0.0
			"bands":
				return -0.3 if y % 4 == 3 else 0.0
		if kind == C.CLOTH:  # 어깨에서 가슴으로 모이는 주름
			var a := (x - o.x) * 0.5 + (y - o.y) * 0.12 * signf(x - o.x)
			return -0.16 if absf(a - roundf(a / 4.0) * 4.0) < 0.45 and y > o.y + 9.0 else 0.0
		if kind == C.SKIN:
			return -0.18 if n.y > 0.1 and absf(x - o.x) < 1.2 else 0.0
		return 0.0)
	if bare_top and hide == "":
		for i in 9:  # 쇄골
			cv.shade(int(o.x) - 2 - i, int(o.y) + 9 - i / 4, 0.8, Color(0.4, 0.14, 0.16))
			cv.shade(int(o.x) + 2 + i, int(o.y) + 9 - i / 4, 0.8, Color(0.4, 0.14, 0.16))
	if plate:  # 흉갑: 가운데 등줄·목 가리개·어깨 판
		for y in range(int(o.y) + 9, C.N):
			cv.put(int(o.x) - 1, y, r[6])
			cv.put(int(o.x), y, r[2])
		for sx: float in [-1.0, 1.0]:
			var k: float = _sh(lk)["k"]
			for j in [2, 1, 0]:
				var p := cv.surface([[Vector3(o.x + sx * (17.0 * k + j * 0.8), o.y + 9.5 + j * 4.0, 4 - j), Vector3(8.0 * k, 6.0, 7.0)]], false)
				cv.fill(p, r, C.METAL, func(_x: int, y: int, _n: Vector3, _z: float) -> float: return -0.3 if y == int(o.y + 14.5 + j * 4.0) else 0.04)
	if worn and (ar.has("form") or plate) and str((ar.get("form", {}) as Dictionary).get("trim", "")) != "":
		accent = Color(str(ar["form"]["trim"]))
	# 목둘레: 맨살이 보이는 V + 접힌 깃(갑옷이면 밑옷)
	if not bare_top:
		var under := C.ramp(tunic if worn else C.mul(tunic, 1.12), C.CLOTH)
		var sk := C.ramp(skin, C.SKIN)
		for y in range(int(o.y), int(o.y) + 13):
			var t := (y - o.y) / 12.0
			var hw := 6.6 * (1.0 - t)
			for x in range(roundi(o.x - hw - 2.6), roundi(o.x + hw + 2.6)):
				var u := x + 0.5 - o.x
				if absf(u) <= hw - (1.6 if worn else 0.0):
					cv.put(x, y, sk[1 if y < o.y + 3.0 else (2 if u > -1.0 or y > o.y + 8.0 else 3)])
				elif absf(u) <= hw + 2.4:
					cv.put(x, y, under[(5 if absf(u) > hw + 1.0 else 4) if u < 0.0 else (3 if absf(u) > hw + 1.0 else 1)])
	if robe:  # 로브: 겹친 앞섶 + 단
		var tr := C.ramp(accent, C.CLOTH)
		for i in 26:
			for d: Array in [[-1.0, 0], [1.0, 1]]:
				var x := o.x + float(d[0]) * (9.0 - i * 0.42)
				var y := o.y + 2.0 + i
				cv.put(int(x), int(y), tr[4 if d[1] == 0 else 2])
				cv.put(int(x) + 1, int(y), tr[3 if d[1] == 0 else 1])
	_outfit(cv, lk, parts, tunic, accent, C._hex(outfit.get("accent2"), "#d0b870"), o)


static func _outfit(cv: C, lk: Dictionary, parts: Array, tunic: Color, accent: Color, accent2: Color, o: Vector2) -> void:
	var ac := C.ramp(accent, C.CLOTH)
	for p: String in parts:
		match p:
			"tabard":
				var tr := C.ramp(tunic, C.CLOTH)
				for y in range(int(o.y) + 3, C.N):
					var hw2 := 8.0 + maxf(0.0, y - o.y - 9.0) * 0.12
					for x in range(int(o.x - hw2), int(o.x + hw2) + 1):
						var u := (x + 0.5 - o.x) / hw2
						if absf(u) > 1.0 or cv.solid[y * C.N + x] == 0 or absf(u) * hw2 < 7.6 - (y - o.y - 3.0) * 0.62:
							continue  # 목둘레는 파여 있다
						var c: Color = tr[4 if u < -0.5 else (3 if u < 0.3 else 2)]
						if absf(u) > 0.84:
							c = ac[4 if u < 0.0 else 2]
						cv.put(x, y, c)
			"emblem_sun":
				var g := C.ramp(accent, C.METAL)
				var e := o + Vector2(0, 17.5)
				for i in 8:
					var d := Vector2.from_angle(i * TAU / 8.0)
					for l in range(3, 6):
						cv.put(int(e.x + d.x * l), int(e.y + d.y * l), g[3])
				cv.fill(cv.surface([[Vector3(e.x, e.y, 0), Vector3(3.2, 3.2, 3.2)]], false), g, C.METAL)
			"strap", "straps_x", "quiver", "lute", "satchel", "bedroll":
				var l := C.ramp(Color("#5a3e28"), C.LEATHER)
				for i in 34:
					for w in 4:
						for dir: int in ([1, -1] if p == "straps_x" else [1]):
							var x := int(o.x) - dir * 14 + dir * i
							var y := int(o.y) + 9 + int(i * 0.62) + w
							if cv.solid[clampi(y, 0, 63) * 64 + clampi(x, 0, 63)] == 1 and y < 64 and y > o.y + 5.0:
								cv.put(x, y, l[5 if w == 0 else (3 if w < 3 else 1)])
				if p == "straps_x":
					cv.fill(cv.surface([[Vector3(o.x + 1.0, o.y + 19.5, 0), Vector3(2.4, 2.4, 2.0)]], false), C.ramp(Color("#a89878"), C.METAL), C.METAL)
			"fur_mantle":
				var fr := C.ramp(Color("#8a7256"), C.HAIR)
				for i in 30:
					var a := lerpf(-1.0, 1.0, C.h1(i * 1.7))
					var top := o + Vector2(a * 22.0, 6.0 + a * a * 7.0 + C.h1(i + 9.0) * 6.0)
					cv.lock(top, top + Vector2(a * 2.0, 3.0), top + Vector2(a * 4.0, 7.0), 5.0, 1.0, fr, C.h1(i + 3.0) * 0.3 - 0.2, 0.2, 0.2)
			"leaves":
				for i in 16:
					var a := lerpf(-1.0, 1.0, (i + 0.5) / 16.0)
					var p0 := o + Vector2(a * 19.0, 7.0 + a * a * 6.0 + (i % 3) * 2.0)
					cv.lock(p0, p0 + Vector2(a * 2.0 - 1.0, 3.0), p0 + Vector2(a * 3.0, 6.5), 4.4, 0.8, C.ramp(Color("#6f8a3e") if i % 3 else Color("#8a9a4a"), C.CLOTH), -0.05 * (i % 3), -1.0, 0.6)
			"sash":
				for i in 30:
					for w in 5:
						cv.put(int(o.x) + 13 - i, int(o.y) + 10 + int(i * 0.7) + w, ac[5 if w == 0 else (3 if w < 3 else (2 if w < 4 else 1))])
			"high_collar":
				var hr := C.ramp(C.mul(tunic, 1.05), C.CLOTH)
				for sx: float in [-1.0, 1.0]:
					cv.lock(o + Vector2(sx * 3.0, 12.0), o + Vector2(sx * 10.0, 5.0), o + Vector2(sx * 11.5, -6.0), 8.0, 4.0, hr, 0.04 if sx < 0.0 else -0.2, -1.0, 0.3)
					cv.lock(o + Vector2(sx * 6.5, 7.0), o + Vector2(sx * 8.0, 1.0), o + Vector2(sx * 9.4, -5.0), 1.4, 1.2, C.ramp(accent2, C.METAL), 0.1)
			"chain":
				var g2 := C.ramp(accent2, C.METAL)
				for i in 21:
					var t := i / 20.0
					cv.put(int(o.x - 9.0 + t * 18.0), int(o.y + 8.0 + sin(t * PI) * 9.0), g2[6 if i % 3 == 0 else 3])
				cv.fill(cv.surface([[Vector3(o.x, o.y + 19.0, 0), Vector3(2.2, 2.6, 2)]], false), g2, C.METAL)
			"stole":
				for sx: int in [-1, 1]:
					for y in range(int(o.y) + 5, C.N):
						for w in 5:
							var x := int(o.x) + sx * (6 + int((y - o.y) * 0.12)) + (w - 2)
							cv.put(x, y, C.ramp(accent2, C.CLOTH)[5 if w == 0 else (3 if w < 4 else 1)] if (y % 9) > 1 else ac[3])
			"half_cape":
				_drape(cv, lk, C.ramp(accent, C.CLOTH), [1])
				cv.fill(cv.surface([[Vector3(o.x + 2.0, o.y + 9.0, 0), Vector3(2.6, 2.6, 2.4)]], false), C.ramp(accent2, C.METAL), C.METAL)
			"muffler":
				var mr := C.ramp(accent, C.CLOTH)
				for i in 4:
					cv.lock(o + Vector2(-10.0, 4.0 + i * 2.2), o + Vector2(0.0, 9.0 + i * 2.6), o + Vector2(11.0, 2.0 + i * 2.4), 5.0, 4.6, mr, 0.05 - i * 0.05, -1.0, 0.3)


## 망토: 어깨 뒤 덩어리(behind) / 어깨를 덮고 앞이 벌어진 자락 + 걸쇠
static func cloak(cv: C, lk: Dictionary, behind: bool) -> void:
	var cl: Dictionary = lk.get("cloak_look", {})
	if cl.is_empty():
		return
	var r := C.ramp(color_of(cl, Color("#4e3a5e")), C.CLOTH)
	var o := cv.origin + Vector2(3, NECK)
	if behind:
		cv.fill(_bust(cv, lk, 2.6), r, C.CLOTH, func(_x: int, _y: int, _n: Vector3, _z: float) -> float: return -0.2)
		return
	_drape(cv, lk, r, [-1, 1])
	var g := C.ramp(Color(str((cl.get("form", {}) as Dictionary).get("trim", "#c0a060"))), C.METAL)
	cv.fill(cv.surface([[Vector3(o.x, o.y + 9.5, 0), Vector3(2.6, 2.6, 2.4)]], false), g, C.METAL)


## 어깨를 덮은 천: 걸쇠에서 부챗살로 퍼지는 주름, 앞 가장자리는 접혀 밝다
static func _drape(cv: C, lk: Dictionary, r: Array, sides: Array) -> void:
	var o := cv.origin + Vector2(3, NECK)
	cv.fill(_bust(cv, lk, 2.6), r, C.CLOTH, func(x: int, y: int, _n: Vector3, _z: float) -> float:
		var dx := x + 0.5 - o.x
		var s := 1 if dx > 0.0 else -1
		if not s in sides:
			return INF
		var dy := y - o.y - 8.0
		var inner := maxf(0.0, dy) * 0.42 + (1.0 if dy > 0.0 else maxf(0.0, -dy * 1.1 - 0.5))
		var e := absf(dx) - inner
		if e < 0.0:
			return INF
		if e < 1.4:
			return 0.2 if s < 0 else 0.1
		if e < 2.8:
			return -0.24
		var a := rad_to_deg(atan2(maxf(dy, -4.0) + 7.0, absf(dx))) / 24.0
		var t := a - floorf(a)
		return -0.24 if t < 0.24 else (0.08 if t < 0.6 else 0.0))


# ---------- 머리 장비 ----------

static func head(cv: C, lk: Dictionary, f: Dictionary) -> void:
	var hl: Dictionary = lk.get("head_look", {}) if lk.get("head_look") is Dictionary else {}
	var shape := str(hl.get("shape", "helmet" if bool(lk.get("helmet", false)) else ""))
	if shape == "" and hl.is_empty():
		return
	var form: Dictionary = hl.get("form", {})
	var acc := Color(str(form.get("accent", "#d0b870")))
	var trim := Color(str(form.get("trim", "#8a7a5a")))
	var o := cv.origin
	var hw: float = f["head_w"]
	match shape:
		"hood":
			_hood(cv, C.ramp(color_of(hl, Color("#3e4a34")), C.CLOTH), hw)
		"hat":
			_hat(cv, color_of(hl, Color("#283c74")), acc, hw, false)
		"cavalier":
			_hat(cv, color_of(hl, Color("#4a2a5a")), acc, hw, true)
		"circlet", "headband", "crown":
			var band := shape == "headband"
			var col := color_of(hl, Color("#d8b04a"))
			var r := C.ramp(col, C.CLOTH if band else C.METAL)
			_band(cv, r, hw, -9.6 if not band else -10.2, 2.0 if not band else 3.6)
			if band:
				for i in 2:
					cv.lock(o + Vector2(hw + 1.0, -8.5), o + Vector2(hw + 5.5, -6.5 + i * 2.0), o + Vector2(hw + 6.5 - i, 1.0 + i * 3.0), 3.0, 1.8, r, -0.1)
			else:
				var gp := cv.at(Vector3(0, -9.4, 14.6))
				if str(form.get("crest", "")) == "crown" or shape == "crown":
					for a: float in [-48.0, -24.0, 0.0, 24.0, 48.0]:
						var q := cv.at(Vector3(sin(deg_to_rad(a)) * (hw + 1.4), -10.0, cos(deg_to_rad(a)) * 14.0))
						cv.lock(Vector2(q.x, q.y + 1.0), Vector2(q.x, q.y - 2.0), Vector2(q.x, q.y - 5.5), 3.6, 0.8, r, 0.05)
				cv.fill(cv.surface([[Vector3(gp.x, gp.y, 0), Vector3(2.4, 2.4, 2.0)]], false), C.ramp(acc, C.METAL), C.METAL)
				cv.put(int(gp.x) - 1, int(gp.y) - 1, Color(1, 1, 0.95))
		"mask":
			_mask(cv, C.ramp(color_of(hl, Color("#c8b070")), C.METAL), f)
		"greathelm":
			_helm(cv, C.ramp(color_of(hl, Color("#9a9ea6")), C.METAL), hw, trim, form, true)
		_:
			_helm(cv, C.ramp(color_of(hl, Color("#9a9ea6")), C.METAL), hw, trim, form, false)
	_crest(cv, str(form.get("crest", "")), shape, acc, hw)


static func _shell(cv: C, ce: Vector3, rad: Vector3, r: Array, kind: int, fn: Callable) -> Dictionary:
	var surf := cv.surface([[ce, rad]], true)
	var done := {}
	for i: int in surf:
		var x := i % C.N
		var y := i / C.N
		var p := cv.unrot(x + 0.5 - cv.origin.x, y + 0.5 - cv.origin.y, float(surf[i][1]))
		var m: float = fn.call(rad_to_deg(atan2(p.x - ce.x, p.z - ce.z)), p)
		if m == INF:
			continue
		cv.px[i] = r[C.step((surf[i][0] as Vector3).dot(C.LIGHT) + m, kind)]
		cv.solid[i] = 1
		done[i] = true
	for i: int in done:  # 얼굴에 떨어지는 그림자
		for o: Array in [[0, 1, 0.66], [0, 2, 0.8], [0, 3, 0.92], [1, 1, 0.86]]:
			var x := i % C.N + int(o[0])
			var y := i / C.N + int(o[1])
			if x < C.N and y < C.N and not done.has(y * C.N + x):
				cv.shade(x, y, float(o[2]), Color(0.28, 0.1, 0.18))
	return done


static func _band(cv: C, r: Array, hw: float, y0: float, h: float) -> void:
	_shell(cv, Vector3(0, -5.0, -0.8), Vector3(hw + 3.7, 17.4, 17.6), r, C.METAL if h < 3.0 else C.CLOTH, func(az: float, p: Vector3) -> float:
		var y := y0 + absf(az) * 0.02
		return 0.06 if p.y > y - h * 0.5 and p.y < y + h * 0.5 and absf(az) < 100.0 else INF)


static func _hood(cv: C, r: Array, hw: float) -> void:
	var o := cv.origin
	var rad := Vector3(hw + 6.0, 21.0, 18.0)
	var fn := func(az: float, p: Vector3) -> float:
		var aa := absf(az)
		var e := aa / (44.0 if az < 0.0 else 48.0)
		if p.y < -3.0:
			e = Vector2(e, (p.y + 3.0) / 11.0).length()
		if e < 1.0:
			return INF
		if e < 1.17:
			return 0.26  # 접힌 가장자리
		if e < 1.3:
			return -0.3
		var q := (aa + p.y * 1.6) / 17.0
		return -0.22 if q - floorf(q) < 0.18 else 0.04
	# 어깨로 내려오는 자락 먼저
	var os := o + Vector2(3, NECK)
	for y in range(int(o.y) + 4, C.N):
		var t := clampf((y - o.y - 4.0) / 24.0, 0.0, 1.0)
		var out := lerpf(hw + 4.6, 23.0, t * t)
		for x in range(int(os.x - out) - 1, int(os.x + out) + 2):
			var c := lerpf(o.x, os.x, t)
			var u := (x + 0.5 - c) / out
			var inner := lerpf(0.72, 0.3, clampf(t * 1.6, 0.0, 1.0)) if y < os.y + 8.0 else 0.3 + (y - os.y - 8.0) * 0.012
			if absf(u) > 1.0 or absf(u) < inner:
				continue
			var e := (absf(u) - inner) * out
			var d := Vector3(u * 0.8, -0.2 * t, sqrt(1.0 - 0.64 * u * u)).normalized().dot(C.LIGHT)
			d += 0.24 if e < 1.4 else (-0.26 if e < 2.8 else 0.0)
			var q := absf(u) * 4.0 + t * 0.6
			d += -0.22 if q - floorf(q) < 0.2 else 0.02
			cv.put(x, y, r[C.step(d, C.CLOTH)])
	_shell(cv, Vector3(0.0, -2.5, -1.5), rad, r, C.CLOTH, fn)
	# 뒤로 처진 끝
	cv.lock(o + Vector2(9.0, -17.0), o + Vector2(19.0, -17.0), o + Vector2(20.5, -9.0), 9.0, 2.4, r, -0.2, -1.0, 0.1)


static func _hat(cv: C, col: Color, acc: Color, hw: float, low: bool) -> void:
	var r := C.ramp(col, C.CLOTH)
	var o := cv.origin
	var ba := C.ramp(acc, C.CLOTH)
	# 꼭대기
	if low:
		cv.fill(cv.surface([[Vector3(o.x + 1.5, o.y - 14.0, 0), Vector3(hw + 1.2, 9.5, 12)], [Vector3(o.x + 6.0, o.y - 18.0, 0), Vector3(8.0, 6.0, 9)]], false, 2.0), r, C.CLOTH, func(x: int, _y: int, _n: Vector3, _z: float) -> float: return -0.16 if x == int(o.x) + 1 else 0.0)
	else:
		var pts := [Vector2(1.0, -9.0), Vector2(1.5, -17.0), Vector2(4.5, -24.0), Vector2(11.0, -29.0), Vector2(17.0, -27.5), Vector2(20.0, -23.0)]
		var ws := [hw + 1.0, 10.0, 7.2, 4.8, 3.2, 1.4]
		var balls: Array = []
		for i in pts.size() - 1:
			for j in 4:
				var t := j / 4.0
				var p: Vector2 = o + (pts[i] as Vector2).lerp(pts[i + 1], t)
				var w := lerpf(ws[i], ws[i + 1], t)
				balls.append([Vector3(p.x, p.y, 0), Vector3(w, maxf(w * 0.7, 1.6), w)])
		cv.fill(cv.surface(balls, false, 3.0), r, C.CLOTH, func(x: int, y: int, _n: Vector3, _z: float) -> float:
			return -0.24 if (y - int(o.y) + 40 + (x - int(o.x)) / 3) % 7 == 0 and y < o.y - 16.0 else 0.0)
	# 챙: 납작한 타원(뒤는 꼭대기에 가림 → 앞만), 앞 가장자리가 밝다
	var rx := hw + (11.0 if not low else 12.5)
	var ry := 5.6
	var c := o + Vector2(0.5, -9.4)
	var tilt := -0.10 if low else 0.07
	for y in range(int(c.y - 10), int(c.y + 11)):
		for x in range(int(c.x - rx - 1), int(c.x + rx + 2)):
			var q := (Vector2(x + 0.5, y + 0.5) - c).rotated(-tilt)
			q.y += absf(q.x) ** 2 / rx / rx * (2.0 if low else -1.6)
			var e := (q.x / rx) ** 2 + (q.y / ry) ** 2
			if e > 1.0 or (q.y < -1.5 and absf(q.x) < hw + 0.5):
				continue
			var s := 3 if q.x < -4.0 else 2
			if e > 0.8 and q.y > 0.0:
				s = 5 if q.x < 2.0 else 3
			elif q.y > 1.6:
				s -= 1
			cv.put(x, y, r[s])
	# 챙 그림자
	for x in range(int(o.x - hw), int(o.x + hw)):
		var yy := int(c.y + ry) + 0
		for k in 4:
			cv.shade(x, yy + k, [0.62, 0.72, 0.84, 0.93][k], Color(0.26, 0.1, 0.2))
	# 띠 + 버클
	for x in range(int(o.x - hw - 0.5), int(o.x + hw + 2.0)):
		var u := (x + 0.5 - o.x - 0.7) / (hw + 1.2)
		var by := o.y - 12.6 + (1.0 - u * u) * 1.8
		for k in 3:
			cv.put(x, int(by) + k, ba[(5 if u < -0.2 else 3) - k])


static func _helm(cv: C, r: Array, hw: float, trim: Color, form: Dictionary, great: bool) -> void:
	var tr := C.ramp(trim, C.METAL)
	var visor := str(form.get("visor", ""))
	_shell(cv, Vector3(0, -4.0, -0.6), Vector3(hw + 3.6, 17.6 if not great else 20.0, 17.0), r, C.METAL, func(az: float, p: Vector3) -> float:
		var aa := absf(az)
		if great:
			if p.y > 0.0 and p.y < 2.4 and aa < 62.0:
				return -2.0  # 눈 틈
			if p.y > 5.0 and aa > 8.0 and aa < 46.0 and int(p.y) % 3 == 0 and int(aa / 6.0) % 2 == 0:
				return -1.4  # 숨구멍
			return 0.3 if aa < 2.6 else (-0.26 if aa < 5.0 else 0.0)
		var line := -7.6 if aa < 64.0 else 9.5  # 이마 위까지 + 귀 덮개
		if aa >= 58.0 and aa < 68.0 and p.y > -7.6 and p.y < 9.5:
			return 0.12
		if visor != "" and aa < 5.0 and p.y < 5.0:
			return 0.2  # 코 가리개
		if p.y > line:
			return INF
		return 0.24 if aa < 2.6 else (-0.2 if aa < 5.0 else 0.0))
	if not great:
		_shell(cv, Vector3(0, -4.0, -0.6), Vector3(hw + 4.2, 18.2, 17.8), tr, C.METAL, func(az: float, p: Vector3) -> float:
			return 0.05 if p.y > -9.6 and p.y < -7.2 and absf(az) < 100.0 else INF)
		for i in 5:
			var q := cv.at(Vector3(sin(deg_to_rad(-60.0 + i * 30.0)) * (hw + 3.6), -8.4, cos(deg_to_rad(-60.0 + i * 30.0)) * 17.0))
			cv.put(int(q.x), int(q.y), tr[6])


static func _mask(cv: C, r: Array, f: Dictionary) -> void:
	var e1 := cv.at(Vector3(4.9, f["eye_y"], 11.0))
	var e2 := cv.at(Vector3(-4.9, f["eye_y"], 11.0))
	var surf := cv.surface([[Vector3(0, 1.5, 2.0), Vector3(float(f["head_w"]) - 0.4, 15.0, 13.0)], [Vector3(0, 4.0, 12.0), Vector3(2.0, 5.0, 3.5)]], true, 0.8)
	for i: int in surf:
		var x := i % C.N
		var y := i / C.N
		var p := Vector2(x + 0.5, y + 0.5)
		if ((p - Vector2(e1.x, e1.y)) / Vector2(4.2, 2.6)).length() < 1.0 or ((p - Vector2(e2.x, e2.y)) / Vector2(3.6, 2.6)).length() < 1.0:
			continue
		var h := cv.unrot(x + 0.5 - cv.origin.x, y + 0.5 - cv.origin.y, float(surf[i][1]))
		if h.y < -11.0:
			continue
		var d := (surf[i][0] as Vector3).dot(C.LIGHT)
		cv.put(x, y, r[C.step(d - (0.9 if absf(h.x) < 4.0 and absf(h.y - 10.5) < 0.6 else 0.0), C.METAL)])


static func _crest(cv: C, crest: String, shape: String, acc: Color, hw: float) -> void:
	var o := cv.origin
	var hat := shape in HATS
	match crest:
		"plume":
			var r := C.ramp(acc, C.HAIR)
			var a := o + (Vector2(hw - 1.0, -13.0) if hat else Vector2(2.0, -20.0))
			for i in 5:
				cv.lock(a, a + Vector2(6.0 + i, -10.0 + i * 1.6), a + Vector2(13.0 + i * 0.6, -6.0 + i * 3.4), 5.0, 1.4, r, 0.06 - i * 0.07, 0.4, 0.8)
		"horns":
			for sx: float in [-1.0, 1.0]:
				cv.lock(o + Vector2(sx * (hw + 1.0), -10.0), o + Vector2(sx * (hw + 9.0), -11.0), o + Vector2(sx * (hw + 9.0), -21.0), 5.4, 1.0, C.ramp(Color("#d8ccb0"), C.LEATHER), 0.0, -1.0, 0.0)
		"wings":
			for sx: float in [-1.0, 1.0]:
				for i in 3:
					cv.lock(o + Vector2(sx * hw, -9.0 + i * 2.0), o + Vector2(sx * (hw + 6.0), -12.0 + i * 3.0), o + Vector2(sx * (hw + 9.0 - i * 2.0), -20.0 + i * 5.0), 4.0, 1.0, C.ramp(Color("#e4dcc8"), C.CLOTH), -0.1 * i, -1.0, 0.4)
		"spikes", "ridge", "mane":
			var r2 := C.ramp(acc, C.HAIR if crest == "mane" else C.METAL)
			for i in 6:
				cv.lock(o + Vector2(-5.0 + i * 2.6, -20.0 + absf(i - 1.5) * 0.8), o + Vector2(-4.0 + i * 3.0, -24.0), o + Vector2(0.0 + i * 3.4, -26.0 + i * 1.4), 4.0, 0.9, r2, 0.0, 0.4, 0.3)


## 목도리 복면(코 아래를 덮음 — 인형 scarf와 같게)
static func scarf(cv: C, lk: Dictionary, f: Dictionary) -> void:
	var col := C.mul(C._hex(lk.get("tunic"), "#2e2a34"), 1.1).lerp(C._hex((lk.get("outfit", {}) as Dictionary).get("accent"), "#6a5a7a"), 0.3)
	var r := C.ramp(col, C.CLOTH)
	_shell(cv, Vector3(0, 7.0, 2.0), Vector3(float(f["head_w"]) + 0.8, 14.0, 13.6), r, C.CLOTH, func(az: float, p: Vector3) -> float:
		var line := 4.6 + absf(az) * 0.012
		if p.y < line:
			return INF
		return 0.12 if p.y < line + 1.6 else (-0.22 if int(p.y * 0.8 + absf(az) * 0.1) % 4 == 0 else 0.0))
	var o := cv.origin + Vector2(3, NECK)
	for i in 3:
		cv.lock(o + Vector2(-11.0, 1.0 + i * 3.0), o + Vector2(0.0, 5.0 + i * 3.4), o + Vector2(12.0, 0.0 + i * 3.0), 5.4, 5.0, r, 0.02 - i * 0.06, -1.0, 0.3)

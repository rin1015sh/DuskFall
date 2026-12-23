extends RefCounted
## 초상 짐승·괴물 머리: 주둥이 머리(늑대·곰·용·드래곤본·놀·코볼트), 부리(올빼미·까마귀), 거미, 벌레, 소용돌이 정령, 해골.
## 필드 인형(beast_rig·doll_head)과 같은 데이터 — shape(head_r·snout), extras(ears_*·horns*·mane·spines·tusks·fangs·beak), skin·skin2·skin_kind.

const C := preload("res://scenes/ui/portrait/pcanvas.gd")
const Face := preload("res://scenes/ui/portrait/pface.gd")


## 짐승 몸(quad·bird·spider·worm·vortex) 한 장
static func beast(cv: C, lk: Dictionary) -> void:
	match str(lk.get("body", "")):
		"spider":
			_spider(cv, lk)
		"worm":
			_worm(cv, lk)
		"vortex":
			_vortex(cv, lk)
		"bird":
			cv.pose(Vector2(32, 29), 30.0, 0.0)
			_neck(cv, lk, 13.0, 22.0, 2.0)
			beak_head(cv, lk, 14.5)
		_:
			var sh: Dictionary = lk.get("shape", {})
			var long := float(sh.get("neck", 6)) >= 8.0
			cv.pose(Vector2(38, 27 if not long else 25), 42.0, -3.0)
			_neck(cv, lk, 10.5 if long else 13.5, 17.0 if long else 25.0, 7.0 if long else 4.0)
			muzzle_head(cv, lk, 12.0, clampf(float(sh.get("snout", 4)) / maxf(1.0, float(sh.get("head_r", 4))), 0.3, 1.5))


static func _kind(lk: Dictionary) -> int:
	return C.FUR if str(lk.get("skin_kind", "")) == "fur" or str(lk.get("body", "")) == "bird" else C.LEATHER


## 털·비늘 결
static func _tex(kind: int, x: int, y: int) -> float:
	if kind == C.FUR:
		var col := x / 2
		var row := (y + int(C.h1(col) * 5.0)) / 5
		var j := C.h1(col * 3.1 + row * 7.7)
		return -0.2 if j < 0.16 else (0.14 if j > 0.88 else 0.0)
	var q := (x + (2 if (y / 3) % 2 == 0 else 0)) % 4
	return -0.13 if y % 3 == 2 or q == 0 else (0.08 if q == 2 and y % 3 == 0 else 0.0)


## 목·가슴: 머리 뒤에서 아래로 굵어진다. 앞쪽은 배 색(skin2)
static func _neck(cv: C, lk: Dictionary, w0: float, w1: float, dx: float) -> void:
	var kind := _kind(lk)
	var ra := C.ramp(C._hex(lk.get("skin"), "#6a5a48"), kind)
	var rb := C.ramp(C._hex(lk.get("skin2"), "#a89878"), kind)
	var ex: Array = lk.get("extras", [])
	var o := cv.origin
	if "spines" in ex or "mane" in ex:
		var rs := C.ramp(C._hex(lk.get("horn_color") if "spines" in ex else lk.get("hair"), "#3a322a"), C.LEATHER if "spines" in ex else C.HAIR)
		for i in 7:
			var t := i / 6.0
			var p := o + Vector2(lerpf(6.0, dx + w1 - 3.0, sqrt(t)), lerpf(-9.0, 34.0, t))
			if "spines" in ex:
				cv.lock(p + Vector2(-3, 1), p + Vector2(3, -2), p + Vector2(9.0 - t * 2.0, -4.0), 6.0, 1.0, rs, -0.05, -1.0, 0.0)
			else:
				cv.lock(p + Vector2(-6, -2), p + Vector2(4, 0), p + Vector2(6.0, 9.0), 9.0, 1.6, rs, -0.04 * (i % 3), 0.35, 0.3)
	for y in range(int(o.y) - 4, C.N):
		var t := clampf((y - o.y + 4.0) / 38.0, 0.0, 1.0)
		var left := o.x + 2.0 - w0 + sin(minf(t * 1.5, 1.0) * PI) * 4.0 - (w1 - w0 - dx) * t * t * 1.15
		var right := o.x + 2.0 + w0 + (w1 - w0 + dx) * sqrt(t) * 1.05
		var c := (left + right) * 0.5
		var hw := (right - left) * 0.5
		for x in range(roundi(c - hw), roundi(c + hw)):
			var u := (x + 0.5 - c) / hw
			var d := Vector3(u, 0.05, sqrt(maxf(0.0, 1.0 - u * u))).dot(C.LIGHT) + _tex(kind, x, y)
			d -= 0.3 * clampf(1.0 - (y - o.y - 6.0) / 9.0, 0.0, 1.0)  # 턱 그림자
			var front := u < -0.52 + (C.h1(y / 2) * 0.22 if kind == C.FUR else 0.0) + t * 0.1
			if front and kind != C.FUR and y % 5 == 0:
				d -= 0.3  # 배 비늘 마디
			cv.put(x, y, (rb if front else ra)[C.step(d, kind)])
	if "mane" in ex:
		var rh := C.ramp(C._hex(lk.get("hair"), "#3a322a"), C.HAIR)
		for i in 18:
			var a := lerpf(-0.5, 1.0, C.h1(i * 1.3 + 0.5))
			var y := lerpf(2.0, 27.0, i / 17.0)
			var c2 := o + Vector2(3.0 + dx * (y / 38.0) + a * lerpf(w0, w1, y / 38.0) * 0.8, y)
			cv.lock(c2, c2 + Vector2(1.0, 4.0), c2 + Vector2(a * 3.0, 10.0), 4.6, 0.8, rh, -0.02 - 0.14 * float(a > 0.4) + (C.h1(i + 4.0) - 0.5) * 0.16, 0.25, 0.2)


## 주둥이 머리. big = 머리뼈 반지름, ratio = 주둥이 길이 / 머리
static func muzzle_head(cv: C, lk: Dictionary, big: float, ratio: float) -> void:
	var ex: Array = lk.get("extras", [])
	var kind := _kind(lk)
	var skin := C._hex(lk.get("skin"), "#6a5a48")
	var skin2 := C._hex(lk.get("skin2"), "#" + skin.lightened(0.22).to_html(false))
	var ra := C.ramp(skin, kind)
	var rb := C.ramp(skin2, kind)
	var sl := 14.0 * ratio
	var z0 := big * 0.62
	var sw := lerpf(7.2, 5.6, clampf(ratio - 0.4, 0.0, 1.0))
	var fur := kind == C.FUR
	var cat := fur and ratio < 0.6
	var hoof := "hooves" in ex
	if cat:
		sl = 3.0
		sw = 6.0
	elif hoof:
		sl = 15.0 if ratio > 1.0 else 12.0
		sw = 5.2 if ratio > 1.0 else 7.4
	elif fur and ratio < 0.8:  # 곰·오소리: 굵고 네모난 주둥이
		sl = 9.0
		sw = 6.8
	_ears(cv, lk, big, ra, true)
	_side_horns(cv, lk, big, true)
	Face.horns(cv, lk, true)
	var balls := [
		[Vector3(0, -3.5, -2.0), Vector3(big, big * 0.92, big * 1.05)],
		[Vector3(-5.2, -5.0, big * 0.55), Vector3(4.6, 2.8, 4.6)], [Vector3(5.2, -5.0, big * 0.55), Vector3(4.6, 2.8, 4.6)],
		[Vector3(0, 0.6, z0 + 1.0), Vector3(sw, 5.6, 6.0)],
		[Vector3(0, 2.2, z0 + sl * 0.5), Vector3(sw * 0.9, 4.8, 4.0 + sl * 0.3)],
		[Vector3(0, 3.0, z0 + sl), Vector3(sw * (0.82 if not hoof else 0.96), 4.2, 4.4)],
	]
	if cat:  # 볼록한 수염 자리 둘
		balls.append([Vector3(-3.0, 4.6, z0 + sl + 1.6), Vector3(3.6, 3.2, 3.2)])
		balls.append([Vector3(3.0, 4.6, z0 + sl + 1.6), Vector3(3.6, 3.2, 3.2)])
	if fur:
		balls.append([Vector3(-big * 0.55, 3.4, 1.0), Vector3(big * 0.56, big * 0.55, big * 0.6)])
		balls.append([Vector3(big * 0.55, 3.4, 1.0), Vector3(big * 0.56, big * 0.55, big * 0.6)])
	else:
		balls.append([Vector3(big * 0.42, 5.0, 0.0), Vector3(big * 0.5, 5.4, big * 0.7)])
	# 아래턱 먼저(위턱이 덮는다)
	var jaw := cv.surface([
		[Vector3(0, 7.6, z0 - 1.0), Vector3(sw * 0.96, 3.8, 7.0)], [Vector3(0, 8.0, z0 + sl * 0.5), Vector3(sw * 0.74, 3.0, 4.0 + sl * 0.35)],
		[Vector3(0, 7.8, z0 + sl * 0.86), Vector3(sw * 0.62, 2.6, 3.4)]], true, 1.6)
	C.smooth(jaw, 1)
	cv.fill(jaw, rb, kind, func(x: int, y: int, _n: Vector3, _z: float) -> float: return _tex(kind, x, y) - 0.12)
	var surf := cv.surface(balls, true, 1.7)
	C.smooth(surf, 2)
	for i: int in surf:
		var x := i % C.N
		var y := i / C.N
		var p := cv.unrot(x + 0.5 - cv.origin.x, y + 0.5 - cv.origin.y, float(surf[i][1]))
		var d := (surf[i][0] as Vector3).dot(C.LIGHT) + _tex(kind, x, y)
		var pale := (p.y > 2.6 - clampf(p.z - z0, 0.0, 8.0) * 0.12 and p.z > 2.0) if fur else p.y > 5.2
		cv.px[i] = (rb if pale else ra)[C.step(d, kind)]
		cv.solid[i] = 1
	# 입 줄 + 이빨
	var a := cv.at(Vector3(sw * 0.2, 6.0, z0 + sl + 3.2))
	var b := cv.at(Vector3(sw * 0.95, 6.2, z0 - 3.0))
	var n := maxi(2, int(b.x - a.x))
	var dark := C.mul(skin, 0.2).lerp(Color(0.12, 0.04, 0.07), 0.5)
	var fangs := ("fangs" in ex or not fur) and not hoof
	for i in n + 1:
		var t := float(i) / n
		var y := roundi(lerpf(a.y, b.y, t) + sin(t * PI) * 1.4 - (1.6 * maxf(0.0, t - 0.8) / 0.2))
		var x := int(a.x) + i
		cv.put(x, y, dark)
		if fangs and t < 0.86:
			cv.put(x, y + 1, Color(0.93, 0.88, 0.76) if i % 3 == 1 else C.mul(dark, 1.3))
			if i % 3 == 1 and (i < 5 or not fur):
				cv.put(x, y + 2, Color(0.84, 0.77, 0.64))
	if "fangs" in ex and fur and ratio < 0.8:  # 검치
		for x: int in [int(a.x) + 2, int(a.x) + 7]:
			for k in 8:
				cv.put(x, int(a.y) + 1 + k, Color(0.95, 0.91, 0.8) if k < 6 else Color(0.8, 0.72, 0.58))
				if k < 5:
					cv.put(x + 1, int(a.y) + 1 + k, Color(0.72, 0.64, 0.52))
	if "tusks" in ex:
		var tk := cv.at(Vector3(sw * 0.9, 7.0, z0 + sl * 0.55))
		cv.lock(Vector2(tk.x, tk.y + 2), Vector2(tk.x + 2.0, tk.y - 2.0), Vector2(tk.x - 1.0, tk.y - 7.0), 4.0, 1.0, C.ramp(Color("#e4dac0"), C.LEATHER))
	# 코
	var nose := cv.at(Vector3(0, 0.6, z0 + sl + 3.4))
	if hoof:  # 넓은 콧구멍
		for d: int in [-1, 1]:
			var np := cv.at(Vector3(d * sw * 0.5, 1.6, z0 + sl + 3.6))
			for k: Array in [[0, 0], [1, 0], [0, 1], [1, 1], [1, 2]]:
				cv.put(int(np.x) + int(k[0]), int(np.y) + int(k[1]), dark)
	elif fur:
		var nr := C.ramp(Color("#2e2628") if skin.get_luminance() > 0.16 else Color("#4a4044"), C.LEATHER)
		cv.fill(cv.surface([[Vector3(nose.x + 0.6, nose.y + 0.4, 0), Vector3(2.6 if cat else 3.6, 1.9 if cat else 2.5, 3.0)]], false), nr, C.LEATHER)
		cv.put(int(nose.x) - 1, int(nose.y) - 1, C.mul(nr[6], 1.5))
		cv.put(int(nose.x) - 1, int(nose.y) + 1, nr[0])
		cv.put(int(nose.x) + 2, int(nose.y) + 1, nr[0])
	else:
		for d: int in [-2, 2]:
			var np := cv.at(Vector3(d * 1.1, -0.2, z0 + sl + 2.4))
			cv.put(int(np.x), int(np.y), dark)
			cv.put(int(np.x) + 1, int(np.y), dark)
			cv.put(int(np.x), int(np.y) - 1, ra[5])
	if cat:  # 수염
		var wk := cv.at(Vector3(4.6, 4.6, z0 + sl + 3.0))
		for i in 7:
			for k: Array in [[0.0, 0.1], [2.0, 0.45]]:
				cv.put(int(wk.x) + 2 + i, roundi(wk.y + float(k[0]) + i * float(k[1])), Color(0.92, 0.88, 0.8, 0.55))
	for near: bool in [false, true]:
		var s := 1.0 if near else -1.0
		var e := cv.at(Vector3(s * big * 0.52, -3.0, big * 0.78))
		_eye(cv, lk, Vector2(e.x, e.y), near, skin, not fur or "fangs" in ex)
	Face.horns(cv, lk, false)
	_side_horns(cv, lk, big, false)
	_ears(cv, lk, big, ra, false)
	if not fur and not "horns_big" in ex:  # 볼 뒤 지느러미 가시
		var rh := C.ramp(skin.darkened(0.18), C.LEATHER)
		for i in 4:
			var p := cv.at(Vector3(big * 0.92, -5.0 + i * 3.6, -2.0))
			cv.lock(Vector2(p.x - 2, p.y), Vector2(p.x + 3, p.y - 0.5 + i * 0.5), Vector2(p.x + 8.0 - absf(i - 1.2), p.y - 2.5 + i * 1.4), 4.4, 0.9, rh, -0.04 * i, -1.0, 0.1)


static func _eye(cv: C, lk: Dictionary, e: Vector2, near: bool, skin: Color, fierce: bool) -> void:
	var iris := C._hex(lk.get("eye_color"), "#c89030")
	var dark := C.mul(skin, 0.2).lerp(Color(0.06, 0.04, 0.06), 0.5)
	var w := 3 if near else 2
	var x := int(e.x)
	var y := int(e.y)
	for i in range(-w, w + 1):
		cv.put(x + i, y - 1 + (1 if fierce and i < -w + 2 else 0), dark)
		cv.put(x + i, y + 2, dark if absi(i) < w else cv.get_px(x + i, y + 2))
		if fierce:  # 처진 눈두덩
			cv.shade(x + i, y - 2 + (1 if i < 0 else 0), 0.6)
	for i in range(-w + 1, w):
		cv.put(x + i, y, C.mul(iris, 0.82))
		cv.put(x + i, y + 1, iris.lightened(0.16))
	cv.put(x - w, y + 1, dark)
	cv.put(x + w, y, dark)
	cv.put(x - (1 if near else 0), y, Color(0.05, 0.04, 0.06))
	cv.put(x - (1 if near else 0), y + 1, Color(0.05, 0.04, 0.06))
	cv.put(x - w + 1, y, Color(1, 1, 0.94))


static func _ears(cv: C, lk: Dictionary, big: float, r: Array, far: bool) -> void:
	var ex: Array = lk.get("extras", [])
	var s := -1.0 if far else 1.0
	var dark := C.ramp(C.mul(r[1], 0.9), C.FUR)
	if "ears_pointed" in ex or "tufts" in ex or "ears_big" in ex:
		var a := cv.at(Vector3(s * big * 0.62, -big * 0.82, -2.0))
		var short := "beak" in ex or str(lk.get("body", "")) == "bird" or float((lk.get("shape", {}) as Dictionary).get("snout", 4)) < 2.0
		var b := cv.at(Vector3(s * big * (0.95 if not short else 1.05), -big * (1.95 if not short else 1.5), -5.0))
		Face._leaf(cv, Vector2(a.x, a.y + 2), Vector2(b.x, b.y), 9.5 if not far else 7.5, r, dark)
	elif "ears_round" in ex:
		var c := cv.at(Vector3(s * big * 0.8, -big * 1.02, -3.0))
		cv.fill(cv.surface([[Vector3(c.x, c.y, 0), Vector3(5.0, 5.0, 4.0)]], false), r, C.FUR)
		cv.fill(cv.surface([[Vector3(c.x - 0.6, c.y + 1.0, 0), Vector3(2.8, 3.0, 2.0)]], false), dark, C.FUR, func(_x: int, _y: int, _n: Vector3, _z: float) -> float: return -0.5)


static func _side_horns(cv: C, lk: Dictionary, big: float, far: bool) -> void:
	if not "horns_side" in lk.get("extras", []):
		return
	var r := C.ramp(C._hex(lk.get("horn_color"), "#d8cbb0"), C.LEATHER)
	var s := -1.0 if far else 1.0
	var a := cv.at(Vector3(s * big * 0.8, -big * 0.75, 0.0))
	cv.lock(Vector2(a.x, a.y), Vector2(a.x + s * 11.0, a.y - 1.0), Vector2(a.x + s * 10.0, a.y - 13.0), 6.4, 1.0, r, 0.0, -1.0, 0.05)


# ---------- 부리 ----------

static func beak_head(cv: C, lk: Dictionary, big: float) -> void:
	var ex: Array = lk.get("extras", [])
	var skin := C._hex(lk.get("skin"), "#6a5a48")
	var skin2 := C._hex(lk.get("skin2"), "#" + skin.lightened(0.25).to_html(false))
	var r := C.ramp(skin, C.FUR)
	var r2 := C.ramp(skin2, C.FUR)
	var owl := "big_eyes" in ex or "ears_pointed" in ex
	_ears(cv, lk, big, r, true)
	var surf := cv.surface([[Vector3(0, -2.0, -1.0), Vector3(big, big * 0.95, big)], [Vector3(0, 5.0, 0.0), Vector3(big * 0.95, big * 0.8, big * 0.9)]], true, 2.0)
	var eyes: Array = [cv.at(Vector3(-big * 0.44, -2.5, big * 0.8)), cv.at(Vector3(big * 0.44, -2.5, big * 0.8))]
	for i: int in surf:
		var x := i % C.N
		var y := i / C.N
		var d := (surf[i][0] as Vector3).dot(C.LIGHT)
		# 깃: 물고기 비늘처럼 겹친 둥근 끝
		var fx := (x + (3 if (y / 4) % 2 == 0 else 0)) % 6
		d += -0.24 if (y % 4 == 3 and fx > 0 and fx < 5) or (y % 4 == 2 and (fx == 0 or fx == 5)) else 0.05
		var disk := false
		if owl:
			for e: Vector3 in eyes:
				var q := Vector2(x + 0.5 - e.x, y + 0.5 - e.y).length()
				if q < 7.4:
					disk = true
					d = 0.62 - 0.4 * float(q > 6.2) + 0.1 * float(int(q * 2.0 + Vector2(x - e.x, y - e.y).angle() * 3.0) % 2)
		cv.px[i] = (r2 if disk else r)[C.step(d, C.FUR)]
		cv.solid[i] = 1
	# 부리: 굽은 위 부리 + 아래 부리
	var br := C.ramp(C._hex(lk.get("horn_color"), "#c8a040"), C.LEATHER)
	var a := cv.at(Vector3(0, 1.0, big * 0.9))
	var long := 1.0 if owl else 1.9
	cv.lock(Vector2(a.x + 1, a.y + 4), Vector2(a.x - 3.0 * long, a.y + 5.0), Vector2(a.x - 6.0 * long, a.y + 6.5), 4.6, 1.2, br, -0.35, -1.0, 0.0)
	cv.lock(Vector2(a.x + 2, a.y - 1), Vector2(a.x - 5.0 * long, a.y - 1.0), Vector2(a.x - 7.0 * long, a.y + 8.0), 8.4, 1.0, br, 0.08, 0.3, 0.05)
	cv.put(int(a.x) - 1, int(a.y) + 0, br[0])
	cv.put(int(a.x) - 2, int(a.y) + 0, br[0])
	for k in 2:
		var e: Vector3 = eyes[k]
		var rad := (3.9 if k == 1 else 3.3) if owl else (2.6 if k == 1 else 2.0)
		var iris := C._hex(lk.get("eye_color"), "#d8a030" if owl else "#a8743a")
		for y in range(int(e.y - 6), int(e.y + 7)):
			for x in range(int(e.x - 6), int(e.x + 7)):
				var q := Vector2(x + 0.5 - e.x, y + 0.5 - e.y).length()
				if q < rad + (1.0 if owl else 0.4):
					cv.put(x, y, Color(0.07, 0.05, 0.07) if q > rad or q < rad * 0.5 else (C.mul(iris, 0.8) if y < e.y else iris.lightened(0.14)))
		cv.put(int(e.x) - 1, int(e.y) - 2, Color(1, 1, 0.95))
		if not owl:
			continue
		for i in range(-5, 6):  # 치켜 내린 눈두덩
			cv.put(int(e.x) + i, int(e.y - rad - 1.2) + (int((5 - i) * 0.3) if k == 1 else int((i + 5) * 0.3)), r[0])
	_ears(cv, lk, big, r, false)


# ---------- 거미·벌레·정령 ----------

static func _spider(cv: C, lk: Dictionary) -> void:
	var skin := C._hex(lk.get("skin"), "#4a3e34")
	var r := C.ramp(skin.lightened(0.06), C.FUR)
	var r2 := C.ramp(C._hex(lk.get("skin2"), "#8a6a4a"), C.FUR)
	cv.pose(Vector2(30, 36), 14.0, 0.0)
	for far: bool in [true, false]:  # 다리: 위로 솟아 밖으로 꺾인다
		for s: float in [-1.0, 1.0]:
			for i in 2:
				var k := i + (0 if far else 2)
				var a := cv.origin + Vector2(s * 9.0, -2.0 + k * 2.4)
				cv.lock(a, a + Vector2(s * (13.0 + k * 1.6), -30.0 + k * 9.0), a + Vector2(s * (24.0 + k * 1.2), 8.0 + k * 9.0), 4.2, 3.0, r, -0.24 if far else -0.02, -1.0, 0.1)
	cv.fill(cv.surface([[Vector3(38, 19, -8), Vector3(18, 16, 14)]], false), r, C.FUR, func(x: int, y: int, _n: Vector3, _z: float) -> float: return _tex(C.FUR, x, y) - 0.1)
	for i in 5:  # 배 무늬
		cv.lock(Vector2(38.0 - i * 1.6, 7.0 + i * 4.2), Vector2(38, 9.0 + i * 4.2), Vector2(38.0 + i * 1.8, 7.0 + i * 4.2), 2.4, 2.4, r2, 0.0)
	var surf := cv.surface([[Vector3(0, 0, 0), Vector3(14, 11.5, 12)], [Vector3(0, 6.0, 5.0), Vector3(9.5, 8.0, 8.0)]], true, 2.0)
	cv.fill(surf, r, C.FUR, func(x: int, y: int, _n: Vector3, _z: float) -> float: return _tex(C.FUR, x, y))
	for s: float in [-1.0, 1.0]:  # 위턱과 독니
		var a := cv.at(Vector3(s * 4.2, 10.0, 11.0))
		cv.fill(cv.surface([[Vector3(a.x, a.y + 1.5, 0), Vector3(4.2, 6.4, 4.0)]], false), r, C.FUR)
		cv.lock(Vector2(a.x, a.y + 6), Vector2(a.x + s * 1.6, a.y + 10), Vector2(a.x - s * 1.6, a.y + 14), 3.0, 0.9, C.ramp(Color("#1e1618"), C.METAL), 0.1)
		cv.lock(Vector2(a.x + s * 6.0, a.y - 1), Vector2(a.x + s * 11.0, a.y + 4), Vector2(a.x + s * 8.0, a.y + 14), 3.4, 2.4, r, -0.1)
	var eye := C._hex(lk.get("eye_color"), "#b03028")
	for e: Array in [[-3.6, -1.0, 2.7], [3.6, -1.0, 2.9], [-9.0, -3.0, 1.7], [9.0, -3.0, 1.9], [-6.6, -7.0, 1.2], [6.4, -7.0, 1.3], [-2.0, 4.6, 1.2], [2.6, 4.6, 1.2]]:
		var p := cv.at(Vector3(e[0], e[1], sqrt(maxf(1.0, 150.0 - float(e[0]) ** 2 - float(e[1]) ** 2))))
		var rad: float = e[2]
		for y in range(int(p.y - 4), int(p.y + 5)):
			for x in range(int(p.x - 4), int(p.x + 5)):
				var q := Vector2(x + 0.5 - p.x, y + 0.5 - p.y).length()
				if q < rad + 0.6:
					cv.put(x, y, Color(0.05, 0.03, 0.05) if q > rad - 0.4 else C.mul(eye.lerp(Color("#b03028"), 0.4), 0.7 if y < p.y else 1.1))
		cv.put(int(p.x - rad * 0.4), int(p.y - rad * 0.4), Color(1, 0.95, 0.9))


static func _worm(cv: C, lk: Dictionary) -> void:
	var r := C.ramp(C._hex(lk.get("skin"), "#d8d0c0"), C.LEATHER)
	var rh := C.ramp(C._hex(lk.get("hair"), "#d8502a"), C.LEATHER)
	cv.pose(Vector2(28, 28), 24.0, 0.0)
	for i in range(7, -1, -1):  # 마디 몸: 뒤에서 앞으로
		var t := i / 7.0
		var c := Vector2(30.0 + sin(t * 2.6) * 14.0, 26.0 + t * 38.0)
		var w := 15.0 + t * 5.0
		for s: float in [-1.0, 1.0]:
			cv.lock(c + Vector2(s * w * 0.8, 1), c + Vector2(s * (w + 6.0), 2), c + Vector2(s * (w + 8.0), 10), 4.0, 1.0, r, -0.1)
		cv.fill(cv.surface([[Vector3(c.x, c.y, 0), Vector3(w, 8.0, 12)]], false), r, C.LEATHER, func(_x: int, y: int, _n: Vector3, _z: float) -> float: return -0.35 if y > c.y + 4.5 else 0.0)
		cv.lock(c + Vector2(4, -3), c + Vector2(6, -9), c + Vector2(11, -12), 5.0, 1.0, rh, 0.05)
	cv.fill(cv.surface([[Vector3(0, -2, 0), Vector3(17, 14.5, 14)], [Vector3(0, 6, 5), Vector3(14, 9, 9)]], true, 2.0), r, C.LEATHER, func(x: int, y: int, _n: Vector3, _z: float) -> float: return _tex(C.LEATHER, x, y))
	var m := cv.at(Vector3(0, 7.0, 13.0))
	for y in range(int(m.y - 9), int(m.y + 11)):  # 쩍 벌린 입 + 둥글게 난 이빨
		for x in range(int(m.x - 12), int(m.x + 13)):
			var q := Vector2((x + 0.5 - m.x) / 10.5, (y + 0.5 - m.y) / 7.8)
			var l := q.length()
			if l < 1.0:
				var a := fposmod(q.angle() / TAU * 14.0, 1.0)
				var tooth := l > 0.62 + absf(a - 0.5) * 0.7
				cv.put(x, y, (Color(0.94, 0.89, 0.78) if y < m.y else Color(0.78, 0.7, 0.58)) if tooth else (Color(0.5, 0.12, 0.1) if l > 0.5 else Color(0.2, 0.04, 0.06)))
	for s: float in [-1.0, 1.0]:
		var e := cv.at(Vector3(s * 9.5, -5.0, 10.0))
		_eye(cv, lk, Vector2(e.x, e.y), s > 0.0, Color("#6a4a3a"), true)
		var h := cv.at(Vector3(s * 9.0, -12.0, 2.0))
		cv.lock(Vector2(h.x, h.y), Vector2(h.x + s * 7.0, h.y - 5.0), Vector2(h.x + s * 7.0, h.y - 14.0), 5.0, 1.0, rh)
		var j := cv.at(Vector3(s * 12.0, 8.0, 8.0))
		cv.lock(Vector2(j.x, j.y), Vector2(j.x + s * 5.0, j.y + 8.0), Vector2(j.x - s * 3.0, j.y + 14.0), 5.0, 1.0, rh)


static func _vortex(cv: C, lk: Dictionary) -> void:
	var a := C._hex(lk.get("skin"), "#d8642a")
	var b := C._hex(lk.get("skin2"), "#f0b040")
	var water := a.b > a.r
	cv.pose(Vector2(32, 34), 12.0, 0.0)
	var hot := b.lightened(0.45)
	var layers := [[C.mul(a, 0.6), 1.0, 0.0], [a, 0.84, 5.0], [b, 0.6, 11.0], [hot, 0.34, 17.0]]
	for li in layers.size():
		var l: Array = layers[li]
		var k: float = l[1]
		var rr: Array = [C.mul(l[0], 0.7), C.mul(l[0], 0.8), C.mul(l[0], 0.9), l[0], C.mul(l[0], 1.06), C.mul(l[0], 1.14), C.mul(l[0], 1.24)]
		cv.fill(cv.surface([[Vector3(32, 42 + float(l[2]) * 0.3, 0), Vector3(21.0 * k, 19.0 * k, 12)], [Vector3(32, 66, 0), Vector3(34.0 * k, 22.0 * k, 12)]], false, 4.0), rr, C.CLOTH)
		for i in 7:  # 혀(불) / 물마루(물)
			var u := (i - 3) / 3.0
			var h := (31.0 - absf(u) * 13.0 + (C.h1(i + li * 3.0) - 0.5) * 10.0) * (0.55 + 0.45 * k)
			var base := Vector2(32.0 + u * 18.0 * k, 38.0 + float(l[2]) * 0.4 + absf(u) * 6.0)
			var curl := 9.0 if water else (4.0 if i % 2 == 0 else -4.0)
			cv.lock(base, base + Vector2(-curl * 0.7, -h * 0.6), base + Vector2(curl, -h * (0.8 if water else 1.0)), 10.0 * (0.6 + 0.4 * k), 1.0, rr, 0.05, -1.0, 0.1)
	var eye := C._hex(lk.get("eye_color"), "#fff0b0")
	var dark := C.mul(a, 0.28)
	for s: int in [-1, 1]:  # 사나운 눈·벌린 입
		for i in 7:
			for h in 4:
				var x := 30 + s * 4 + s * i
				var y := 37 - int(i * 0.5) + h
				cv.put(x, y, dark if h == 0 or i == 6 or i == 0 else eye)
	for i in range(-7, 8):
		var hh := 4 - absi(i) / 3 + (1 if i % 3 == 0 else 0)
		for h in hh:
			cv.put(30 + i, 48 + h + absi(i) / 4, dark)


# ---------- 해골 ----------

static func skull(cv: C, lk: Dictionary) -> void:
	var bone := C._hex(lk.get("skin"), "#d8d0b8")
	var r := C.ramp(bone, C.LEATHER)
	var hole := Color(0.1, 0.07, 0.09)
	var o := cv.origin
	for i in 6:  # 목뼈
		var y := o.y + 11.0 + i * 3.2
		cv.fill(cv.surface([[Vector3(o.x + 3.0, y, 0), Vector3(3.6, 1.9, 3)]], false), r, C.LEATHER, func(_x: int, _y: int, _n: Vector3, _z: float) -> float: return -0.2)
	var c := o + Vector2(3, 17.5)
	cv.lock(c + Vector2(0, 6), c + Vector2(0, 26), c + Vector2(0, 46), 4.0, 4.0, r, -0.1)
	for s: float in [-1.0, 1.0]:  # 빗장뼈·갈비뼈·위팔뼈
		cv.lock(c + Vector2(s * 1.0, 6.0), c + Vector2(s * 9.0, 3.0), c + Vector2(s * 18.0, 6.5), 3.0, 3.4, r, 0.0)
		for i in 4:
			cv.lock(c + Vector2(s * 1.0, 11.0 + i * 5.2), c + Vector2(s * 15.0, 8.0 + i * 5.2), c + Vector2(s * (12.0 - i), 17.0 + i * 5.2), 2.6, 2.0, r, -0.05 - 0.06 * float(s > 0.0), -1.0, 0.1)
		cv.fill(cv.surface([[Vector3(c.x + s * 18.5, c.y + 8.5, 0), Vector3(4.2, 4.2, 4)]], false), r, C.LEATHER)
		cv.lock(c + Vector2(s * 19.0, 9.0), c + Vector2(s * 20.0, 26.0), c + Vector2(s * 19.5, 46.0), 3.4, 3.0, r, -0.08)
	var surf := cv.surface([
		[Vector3(0, -5, -1), Vector3(12.8, 12.6, 13.5)], [Vector3(0, 2.6, 5), Vector3(9.4, 7.0, 8.0)],
		[Vector3(-7, 3.4, 6.5), Vector3(4.0, 2.6, 4.0)], [Vector3(7, 3.4, 6.5), Vector3(4.0, 2.6, 4.0)], [Vector3(0, -3.6, 8.6), Vector3(8.8, 2.4, 4.0)]], true, 1.0)
	C.smooth(surf, 1)
	# 아래턱
	cv.fill(cv.surface([[Vector3(0, 12.2, 5.0), Vector3(7.0, 4.4, 7.6)], [Vector3(6.6, 8.0, 0.0), Vector3(2.6, 6.0, 3.4)]], true, 1.0), r, C.LEATHER, func(_x: int, _y: int, _n: Vector3, _z: float) -> float: return -0.1)
	cv.fill(surf, r, C.LEATHER)
	for s: float in [-1.0, 1.0]:
		var e := cv.at(Vector3(s * 4.9, 0.6, 11.0))
		var rx := 3.9 if s > 0.0 else 3.2
		for y in range(int(e.y - 5), int(e.y + 6)):
			for x in range(int(e.x - 5), int(e.x + 6)):
				var q := Vector2((x + 0.5 - e.x) / rx, (y + 0.5 - e.y) / 3.6).length()
				if q < 1.0:
					cv.put(x, y, hole if q < 0.72 or y < e.y else r[1])
		var g := C._hex(lk.get("eye_color"), "#e0a040")
		if g.get_luminance() > 0.3:
			cv.put(int(e.x), int(e.y), g.lightened(0.4))
			cv.put(int(e.x) + 1, int(e.y), g)
	var nz := cv.at(Vector3(0, 5.6, 12.4))
	for d: Array in [[0, -1], [-1, 0], [0, 0], [1, 0], [-1, 1], [1, 1]]:
		cv.put(int(nz.x) + int(d[0]), int(nz.y) + int(d[1]), hole)
	var t0 := cv.at(Vector3(-5.0, 9.4, 10.0))
	var t1 := cv.at(Vector3(5.8, 9.4, 9.0))
	for x in range(int(t0.x), int(t1.x) + 1):
		for k in 5:
			var gap := (x - int(t0.x)) % 2 == 1
			cv.put(x, int(t0.y) - 1 + k, hole if k == 2 else (r[1] if gap else r[5 if k < 2 else 4]))
	for i in 5:  # 금 간 자리
		cv.put(int(o.x) + 5 + i / 2, int(o.y) - 15 + i, r[1])

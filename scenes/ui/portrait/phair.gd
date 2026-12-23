extends RefCounted
## 초상 머리카락·수염: 머리 모양 데이터(appearance.json hair_styles·beards parts — 필드 인형 doll_head와 같은 부품)를 가닥 다발로 옮긴다.
## 겉면(shell) = 머리뼈를 감싼 타원체. 화소마다 머리 둘레 각(az, 0 = 이마 앞, + = 화면 오른쪽)과 높이로 가닥 번호를 얻어 다발마다 볼록하게, 정수리 아래로 빛 띠를 두른다.

const C := preload("res://scenes/ui/portrait/pcanvas.gd")


static func info(parts: Array) -> Dictionary:
	var d := {"parts": parts, "cap": false, "thin": false, "covers_ear": false}
	for p: Dictionary in parts:
		match str(p.get("part", "")):
			"crown":
				d["cap"] = true
				d["thin"] = bool(p.get("thin", false))
			"side_locks", "drape", "curls", "puff":
				d["covers_ear"] = true
	return d


static func _find(parts: Array, kind: String) -> Dictionary:
	for p: Dictionary in parts:
		if str(p.get("part", "")) == kind:
			return p
	return {}


## 겉면 화소마다 fn(x, y, az, 머리 좌표, 법선) → 밝기 더할 값 또는 INF(비움). 칠한 화소 목록을 돌려준다
static func _shell(cv: C, ce: Vector3, rad: Vector3, r: Array, fn: Callable) -> Dictionary:
	var surf := cv.surface([[ce, rad]], true)
	var done := {}
	for i: int in surf:
		var x := i % C.N
		var y := i / C.N
		var n: Vector3 = surf[i][0]
		var p := cv.unrot(x + 0.5 - cv.origin.x, y + 0.5 - cv.origin.y, float(surf[i][1]))
		var m: float = fn.call(x, y, rad_to_deg(atan2(p.x - ce.x, p.z - ce.z)), p, n)
		if m == INF:
			continue
		cv.px[i] = r[C.step(n.dot(C.LIGHT) + m, C.HAIR)]
		cv.solid[i] = 1
		done[i] = true
	return done


## 머리카락이 얼굴에 떨구는 그림자(아래·오른쪽 1~2도트)
static func _drop(cv: C, done: Dictionary) -> void:
	for i: int in done:
		var x := i % C.N
		var y := i / C.N
		for o: Array in [[0, 1, 0.74], [0, 2, 0.88], [1, 1, 0.9]]:
			var j: int = (y + int(o[1])) * C.N + x + int(o[0])
			if y + int(o[1]) < C.N and x + int(o[0]) < C.N and not done.has(j) and cv.solid[j] == 1:
				cv.shade(x + int(o[0]), y + int(o[1]), float(o[2]), Color(0.36, 0.12, 0.16))


## 가닥 밝기: 다발 가로 볼록 + 다발 사이 골 + 빛 띠
static func _strand(az: float, y: float, w: float, slant: float, seed: float, n := Vector3(0, 0, 1)) -> Array:
	var a := (az + (y + 10.0) * slant + 360.0) / w
	var id := floorf(a)
	var t := a - id
	var j := C.h1(id + seed)
	# 정수리·옆 가장자리에서는 가닥이 한 도트보다 가늘어진다 → 골을 풀어 점으로 부서지지 않게
	var g := clampf((n.z - 0.3) * 2.2, 0.0, 1.0) * clampf((y + 17.5) / 5.0, 0.0, 1.0)
	var m := ((0.46 - t) * 0.36 + (j - 0.5) * 0.18) * g
	if t > 0.8:
		m -= 0.3 * g
	m += 0.3 * maxf(0.0, 1.0 - absf(y + 12.0 - (j - 0.5) * 3.0 * g) / 2.6)
	return [m, j, t]


## 뒤쪽(몸·목보다 먼저): 긴 머리 덩어리·묶은 꼬리·쪽머리
static func back(cv: C, f: Dictionary, parts: Array, hair: Color, helmet: bool) -> void:
	var r := C.ramp(hair, C.HAIR)
	var o := cv.origin
	var hw: float = f["head_w"]
	for p: Dictionary in parts:
		var ln := float(p.get("len", 1.0))
		var at := str(p.get("at", "back"))
		match str(p.get("part", "")):
			"long":
				var by := o.y + 8.0 + ln * 9.0
				var wavy := bool(p.get("wavy", false))
				for i in [0, 10, 1, 9, 2, 8, 3, 7, 4, 6, 5]:
					var t: float = i / 10.0
					var x0 := lerpf(-hw * 0.8, hw * 0.95, t)
					var out := lerpf(-hw - 2.5, hw + 5.5, t)
					var j := C.h1(i + 2.0)
					var mid := Vector2(o.x + out + (2.0 * (1.0 if i % 2 == 0 else -1.0) if wavy else 0.0), o.y + 9.0)
					cv.lock(Vector2(o.x + x0, o.y - 6.0), mid, Vector2(o.x + out * 0.92 + (j - 0.5) * 3.0, by - j * 5.0), 6.5, 2.2, r, -0.3 if t > 0.2 and t < 0.8 else -0.1, 0.45, 0.2)
			"back":
				if ln >= 1.15 and not helmet:
					for i in 6:
						var x1 := lerpf(-hw * 0.7, hw * 1.02, i / 5.0)
						cv.lock(Vector2(o.x + x1, o.y - 2.0), Vector2(o.x + x1 * 1.06, o.y + 6.0), Vector2(o.x + x1 * 0.98, o.y + 9.0 + ln * 5.0 + C.h1(i) * 2.0), 6.0, 2.4, r, -0.3, -1.0, 0.2)
			"tail", "braid":
				var braid := str(p["part"]) == "braid"
				if at == "back":
					var tie := o + Vector2(hw + 1.0, -6.0)
					_tail(cv, r, [tie, tie + Vector2(7.5, 1.0), tie + Vector2(5.0, 5.0 + ln * 10.0)], 7.0, braid)
				elif at == "sides":
					for sx: float in [-1.0, 1.0]:
						var tie := o + Vector2(sx * hw + 0.5, -5.0)
						_tail(cv, r, [tie, tie + Vector2(sx * 6.5, 1.0), tie + Vector2(sx * 5.0, 6.0 + ln * 9.0)], 6.0, braid)
			"bun":
				if not helmet and at.begins_with("back"):
					_bun(cv, r, o + (Vector2(10.5, -15.0) if at == "back_high" else Vector2(hw + 1.5, -7.0)), 5.6)


## 묶은 꼬리(가닥 다섯) 또는 땋은 머리
static func _tail(cv: C, r: Array, pts: Array, w: float, braid: bool) -> void:
	if braid:
		_braid(cv, r, pts, w * 0.8)
		return
	for i in [0, 4, 1, 3, 2]:
		var k: float = (i - 2) / 2.0
		cv.lock(pts[0], (pts[1] as Vector2) + Vector2(k * w * 0.42, 0), (pts[2] as Vector2) + Vector2(k * w * 0.36, -absf(k) * 3.5), w * 0.42, 1.2, r, -0.06 * absf(k) - (0.12 if k > 0.0 else 0.0), 0.3, 0.7)
	_tie(cv, r, pts[0], 2)


static func _tie(cv: C, r: Array, p: Vector2, hw: int) -> void:
	for x in range(-hw, hw):
		for y in range(-1, 1):
			cv.put(int(p.x) + x, int(p.y) + y, r[1] if y < 0 else r[0])


static func _braid(cv: C, r: Array, pts: Array, w: float) -> void:
	var a: Vector2 = pts[0]
	var b: Vector2 = pts[1]
	var c: Vector2 = pts[2]
	var L := a.distance_to(b) + b.distance_to(c)
	var n := maxi(3, int(L / 3.2))
	for i in n:
		var t := (i + 0.5) / n
		var p := a.lerp(b, t).lerp(b.lerp(c, t), t)
		var s := 1.0 if i % 2 == 0 else -1.0
		var ww := w * (1.0 - t * 0.35)
		cv.lock(p + Vector2(s * ww * 0.5, -2.0), p + Vector2(s * ww * 0.35, 0.8), p + Vector2(-s * ww * 0.3, 2.6), ww * 0.55, 1.4, r, 0.05 if s < 0 else -0.14, 0.35, 0.5)
	cv.lock(c, c + Vector2(0, 2), c + Vector2(-0.5, 4.5), 3.0, 1.0, r, -0.1)
	_tie(cv, r, c + Vector2(0, 0.5), 1)


static func _bun(cv: C, r: Array, p: Vector2, rad: float) -> void:
	var surf := cv.surface([[Vector3(p.x, p.y, 0), Vector3(rad, rad * 0.92, rad)]], false)
	cv.fill(surf, r, C.HAIR, func(x: int, y: int, _n: Vector3, _z: float) -> float:
		var q := Vector2(x + 0.5, y + 0.5) - p
		var sw := q.length() / rad * 2.4 + q.angle() / TAU * 1.0  # 감아 올린 결
		return -0.3 if sw - floorf(sw) > 0.76 else 0.06)


## 정수리·이마선·앞머리·옆머리(얼굴 다음). under_gear = 모자가 덮음(솟는 부품은 뺌), clip = 이 높이 위는 모자 속
static func front(cv: C, f: Dictionary, parts: Array, hair: Color, skin: Color, under_gear: bool, clip := -99.0) -> void:
	var r := C.ramp(hair, C.HAIR)
	var hw: float = f["head_w"]
	var o := cv.origin
	var crown := _find(parts, "crown")
	var bangs := _find(parts, "bangs")
	var back_p := _find(parts, "back")
	var long := not _find(parts, "long").is_empty()
	var tied := false
	for p: Dictionary in parts:
		if str(p.get("part", "")) in ["tail", "braid", "bun"]:
			tied = true
	if not crown.is_empty():
		var thin := bool(crown.get("thin", false))
		var fr := float(crown.get("fringe", 0.3))
		var parting := str(crown.get("parting", ""))
		var rr := C.ramp(hair.lerp(skin, 0.42), C.HAIR) if thin else r
		var slant := 0.0
		var pole := 0.0
		if parting == "side" or str(bangs.get("style", "")) == "side":
			slant = 1.7
			pole = 24.0
		var top := -12.5 + fr * 7.0  # 이마선
		var side_y := 3.0 if long or float(back_p.get("len", 0.9)) > 1.0 else 0.5
		var grow := 0.5 if thin else (2.0 if tied or str(bangs.get("style", "")) == "short" else 3.0)
		var done := _shell(cv, Vector3(0, -5.2, -1.2), Vector3(hw + grow, 13.8 + grow, 13.8 + grow), rr, func(_x: int, _y: int, az: float, p: Vector3, n: Vector3) -> float:
			if p.y < clip:
				return INF
			var s := _strand(az - pole, p.y, 15.0 if not thin else 8.0, slant, 1.0, n)
			var aa := absf(az)
			var line := top
			if aa < 34.0:
				line = top + aa * 0.02
			elif aa < 62.0:
				line = lerpf(top + 0.7, -5.5, (aa - 34.0) / 28.0)
			elif aa < 80.0:
				line = lerpf(-5.5, side_y, (aa - 62.0) / 14.0) if aa < 76.0 else side_y
			else:
				line = 6.0 + (aa - 80.0) * 0.12
			line += (absf(float(s[2]) - 0.5) * -2.2 + 1.0) if not thin else 0.0
			if p.y > line:
				return INF
			if thin:
				return float(s[0]) * 0.35 - 0.06
			var m: float = s[0]
			if parting != "" and absf(az - (0.0 if parting == "center" else 24.0)) < 3.4 and p.y < -8.0:
				m -= 0.55  # 가르마
			if tied and aa > 55.0:
				m += 0.08
			return m - 0.22 * maxf(0.0, 1.0 - (line - p.y) / 2.0))
		if not thin:
			_drop(cv, done)
	for p: Dictionary in parts:
		var ln := float(p.get("len", 1.0))
		match str(p.get("part", "")):
			"tuft":
				if not under_gear:
					for i in 6:  # 위로 넘긴 앞머리 덩어리
						var x0 := lerpf(-10.0, 5.0, i / 5.0)
						cv.lock(o + Vector2(x0 - 3.5, -11.5), o + Vector2(x0 - 1.0, -21.5 - (i % 2)), o + Vector2(x0 + 9.0, -18.5), 6.4, 2.0, r, 0.02 - i * 0.03, 0.4, 0.3)
			"spikes":
				if not under_gear:
					var n := int(p.get("n", 7))
					for i in n:
						var k := float(i) / maxi(n - 1, 1)
						var a := lerpf(-2.75, -0.35, k)
						var d := Vector2(cos(a), sin(a))
						var root := o + Vector2(0, -6.0) + d * Vector2(hw + 0.5, 13.5)
						cv.lock(root - d * 3.0, root + d * 2.0, root + d * (3.0 + ln * 4.0 + (i % 2) * 1.6) + Vector2(1.6, 0.6), 6.0, 1.0, r, 0.0, 0.3, 0.1)
					for i in int(p.get("front", 0)):  # 이마로 흘러내린 뾰족 가닥
						var x2 := lerpf(-11.0, 4.0, float(i) / 3.0)
						cv.lock(o + Vector2(x2 + 1.5, -14.5), o + Vector2(x2, -10.0), o + Vector2(x2 - 1.8 + (i % 2), -5.4 - (i % 2) * 2.0), 5.4, 0.9, r, 0.0, 0.25, 0.2)
			"ridge":
				if not under_gear:
					for i in 8:
						var k := i / 7.0
						var root := o + Vector2(lerpf(-7.5, 10.5, k), -13.5 - sin(k * PI) * 5.0 + k * 1.5)
						cv.lock(root + Vector2(0, 3), root + Vector2(-0.5, -4.0 * ln), root + Vector2(3.0 + k * 3.0, (-9.5 + absf(k - 0.4) * 5.0) * ln), 5.0, 1.2, r, 0.04, 0.35, 0.3)
			"curls":
				if not under_gear:
					_curls(cv, r, hw, 26 if int(p.get("n", 8)) >= 9 else 14, 3.3, 1.5, not long)
			"puff":
				if not under_gear:
					_shell(cv, Vector3(0, -6.0, -3.0), Vector3(hw + 7.0, 20.0, 17.0), r, func(_x: int, _y: int, az: float, p: Vector3, _n: Vector3) -> float:
						return -0.3 if p.y < (-9.5 if absf(az) < 52.0 else 9.0) else INF)
					_curls(cv, r, hw, 96, 3.7, 6.4, true)
			"bun":
				if not under_gear:
					match str(p.get("at", "")):
						"top":
							_bun(cv, r, o + Vector2(3.0, -21.5), 4.6)
							_tie(cv, r, o + Vector2(3.0, -17.6), 3)
						"sides":
							_bun(cv, r, o + Vector2(-hw + 2.0, -15.5), 4.6)
							_bun(cv, r, o + Vector2(hw - 0.5, -15.5), 5.2)
			"tail", "braid":
				if str(p.get("at", "")) == "top" and not under_gear:
					var tie := o + Vector2(5.0, -19.5)
					_tail(cv, r, [tie, tie + Vector2(13.0, -3.0), tie + Vector2(14.0, 6.0 + ln * 9.0)], 7.0, str(p["part"]) == "braid")
	if not bangs.is_empty():
		_bangs(cv, r, hw, str(bangs.get("style", "straight")), clip)
	var sl := _find(parts, "side_locks")
	if not sl.is_empty():
		var by := 3.0 + float(sl.get("len", 1.0)) * 7.0
		cv.lock(o + Vector2(-hw + 1.2, -7.0), o + Vector2(-hw - 1.2, 2.0), o + Vector2(-hw + 0.8, by - 1.0), 4.2, 1.6, r, 0.0, 0.35, 0.2)
		for i in 3:
			cv.lock(o + Vector2(hw - 5.5 + i * 2.6, -7.0), o + Vector2(hw - 3.6 + i * 2.6, 2.0), o + Vector2(hw - 5.4 + i * 2.4, by + i), 4.6, 1.6, r, -0.1 - i * 0.06, 0.35, 0.25)


## 얼굴 옆에서 어깨 앞으로 늘어진 다발·어깨 땋은 머리(옷 다음에)
static func drapes(cv: C, f: Dictionary, parts: Array, hair: Color) -> void:
	var r := C.ramp(hair, C.HAIR)
	var hw: float = f["head_w"]
	var o := cv.origin
	for p: Dictionary in parts:
		var ln := float(p.get("len", 1.0))
		var kind := str(p.get("part", ""))
		if kind == "drape":
			var wv := 2.4 if bool(p.get("wavy", false)) else 0.0
			var by := minf(10.0 + ln * 9.5, 33.0)
			for i in 3:
				cv.lock(o + Vector2(hw - 1.0 + i * 1.4, -4.0), o + Vector2(hw + 2.4 + i * 1.5 + wv, 11.0), o + Vector2(hw - 1.5 + i * 2.6 - wv, by - i * 1.5), 5.0, 1.8, r, -0.1 - i * 0.06, 0.42, 0.3)
			for i in 2:
				cv.lock(o + Vector2(-hw + 0.6 - i, -4.0), o + Vector2(-hw - 2.0 - i * 1.4 - wv, 11.0), o + Vector2(-hw + 0.5 - i * 1.5 + wv, by - 2.0 - i * 2.0), 4.4, 1.6, r, 0.04 - i * 0.1, 0.42, 0.3)
		elif kind in ["tail", "braid"]:
			match str(p.get("at", "")):
				"shoulder":
					_tail(cv, r, [o + Vector2(hw - 1.0, 8.0), o + Vector2(hw + 1.5, 17.0), o + Vector2(hw - 4.0, minf(12.0 + ln * 8.5, 32.0))], 7.6, kind == "braid")
				"front_sides":
					_tail(cv, r, [o + Vector2(hw - 1.0, 4.0), o + Vector2(hw + 1.5, 13.0), o + Vector2(hw - 1.0, minf(12.0 + ln * 8.5, 32.0))], 6.6, kind == "braid")
					_tail(cv, r, [o + Vector2(-hw + 1.0, 4.0), o + Vector2(-hw - 2.0, 13.0), o + Vector2(-hw + 0.5, minf(11.0 + ln * 8.0, 31.0))], 5.8, kind == "braid")


## 두건 앞으로 흘러나온 긴 머리(필드 인형과 같게)
static func hood_locks(cv: C, f: Dictionary, parts: Array, hair: Color) -> void:
	var ln := 0.0
	for p: Dictionary in parts:
		if str(p.get("part", "")) in ["drape", "long"] or (str(p.get("part", "")) in ["tail", "braid"] and str(p.get("at", "")) in ["shoulder", "front_sides", "sides"]):
			ln = maxf(ln, float(p.get("len", 1.0)))
	if ln <= 0.0:
		return
	var r := C.ramp(hair, C.HAIR)
	var o := cv.origin
	var hw: float = f["head_w"]
	for sx: float in [-1.0, 1.0]:
		for i in 3:
			cv.lock(o + Vector2(sx * (hw - 0.4) + 0.5 * i, 8.0), o + Vector2(sx * (hw - 0.6 - i) + 1.6, 16.0), o + Vector2(sx * (10.0 - i * 1.4) + 3.0, minf(17.0 + ln * 7.0, 32.0) - i * 2.0), 3.6, 1.6, r, 0.02 if sx < 0.0 else -0.12, 0.45, 0.25)


static func _bangs(cv: C, r: Array, hw: float, style: String, clip: float) -> void:
	if style == "short":
		var o := cv.origin
		for i in 6:
			var x := lerpf(5.5, -hw + 0.5, i / 5.0)
			var top := maxf(-16.5 + absf(x + 3.0) * 0.18, clip)
			cv.lock(o + Vector2(x + 4.0, top), o + Vector2(x + 2.0, -11.5), o + Vector2(x - 1.6, -7.4 + (i % 2) * 1.8 + (1.6 if i == 5 else 0.0)), 6.2, 1.0, r, 0.02 - (0.08 if i % 2 else 0.0), 0.35, 0.15)
		return
	var slant := 0.0
	var w := 15.0
	match style:
		"side":
			slant = 3.4
			w = 17.0
		"part":
			w = 14.0
	var done := _shell(cv, Vector3(0, -5.0, -0.4), Vector3(hw + 3.3, 17.0, 17.4), r, func(_x: int, _y: int, az: float, p: Vector3, n: Vector3) -> float:
		if absf(az) > 74.0 or p.y < maxf(-17.5, clip):
			return INF
		var s := _strand(az, p.y, w, slant, 7.0, n)
		var tip := (0.5 - absf(float(s[2]) - 0.42)) * 5.0 - 1.2 + (float(s[1]) - 0.5) * 2.0  # 가닥 끝이 뾰족
		var line := -5.4 + tip
		match style:
			"side":
				line = lerpf(-3.4, -12.5, clampf((az + 62.0) / 90.0, 0.0, 1.0)) + tip * 0.7
				if az > 30.0:
					line = -10.0
			"part":
				var aa := absf(az - 4.0)
				line = -14.5 + aa * 0.24 + tip * 0.5 if aa < 52.0 else 1.0 + tip
		if p.y > line:
			return INF
		return float(s[0]) + 0.03 - 0.2 * maxf(0.0, 1.0 - (line - p.y) / 1.6))
	_drop(cv, done)


## 곱슬: 겉면에 뿌린 작은 고리 덩이(뒤 → 앞)
static func _curls(cv: C, r: Array, hw: float, n: int, rad: float, grow: float, all: bool) -> void:
	var list: Array = []
	for i in n:
		var k := (i + 0.5) / n
		var y := lerpf(1.0, 0.0 if all else 0.1, k)  # 위에서 아래로 고르게(피보나치 구)
		var lat := acos(1.0 - 1.35 * k)
		var az := fposmod(i * 137.5, 360.0) - 180.0
		var p := Vector3(sin(deg_to_rad(az)) * sin(lat), -cos(lat), cos(deg_to_rad(az)) * sin(lat))
		var limit := -8.0 if absf(az) < 48.0 else (3.0 if absf(az) < 80.0 else 8.0)
		var q := Vector3(p.x * (hw + grow), p.y * (14.0 + grow) - 5.0, p.z * (13.5 + grow) - 1.0)
		if q.y > limit + grow * 0.4 * y:
			continue
		var s := cv.at(q)
		if s.z < -6.0:
			continue
		list.append([s, C.h1(i + 0.5)])
	list.sort_custom(func(a: Array, b: Array) -> bool: return (a[0] as Vector3).z < (b[0] as Vector3).z)
	for e: Array in list:
		var s: Vector3 = e[0]
		var rr := rad * (0.85 + float(e[1]) * 0.4)
		var shade := (s.x - cv.origin.x) * -0.012 - maxf(0.0, s.y - cv.origin.y + 6.0) * 0.02
		var surf := cv.surface([[Vector3(s.x, s.y, 0), Vector3(rr, rr, rr)]], false)
		cv.fill(surf, r, C.HAIR, func(x: int, y: int, _n: Vector3, _z: float) -> float:
			var q := Vector2(x + 0.5 - s.x, y + 0.5 - s.y) / rr
			var hole := q.distance_to(Vector2(0.15, 0.2))
			return shade + (-0.34 if hole < 0.3 else (0.06 if hole < 0.62 else -0.08)))


# ---------- 수염 ----------

static func beard(cv: C, f: Dictionary, parts: Array, hair: Color, skin: Color, mouth_low: int) -> void:
	if parts.is_empty():
		return
	var r := C.ramp(hair, C.HAIR)
	var o := cv.origin
	var m := cv.at(Vector3(0, 10.2, 12.0))
	var chin := cv.at(Vector3(0, f["chin_y"], 9.5))
	for p: Dictionary in parts:
		var ln := float(p.get("len", 1.0))
		match str(p.get("part", "")):
			"jaw":
				_jaw(cv, f, C.ramp(hair.lerp(skin, 0.6), C.HAIR) if bool(p.get("thin", false)) else r, bool(p.get("thin", false)), false, mouth_low)
			"chin_strap":
				_jaw(cv, f, r, false, true, mouth_low)
			"chin":
				var wd: float = f["chin"] + 2.6 + ln * 1.4
				for i in [0, 6, 1, 5, 2, 4, 3]:
					var k: float = (i - 3) / 3.0
					cv.lock(Vector2(chin.x + k * wd * 0.8, chin.y - 3.0 + absf(k)), Vector2(chin.x + k * wd * 1.05, chin.y + 2.0 + ln * 3.0),
						Vector2(chin.x + k * wd * 0.42, chin.y + 1.5 + ln * 7.5 - absf(k) * 3.5 * ln), 4.6, 1.2, r, 0.05 - (0.14 if k > 0.3 else 0.0), 0.3, 0.3)
			"chin_braid":
				var xs: Array = [0.0] if int(p.get("n", 1)) < 2 else [-3.8, 3.8]
				for x: float in xs:
					_braid(cv, r, [Vector2(chin.x + x, chin.y + 4.0), Vector2(chin.x + x * 1.2, chin.y + 8.0), Vector2(chin.x + x, chin.y + 5.0 + ln * 8.0)], 5.4)
			"fork":
				for sx: float in [-1.0, 1.0]:
					for i in 3:
						cv.lock(Vector2(chin.x + sx * (1.0 + i * 1.6), chin.y - 2.0), Vector2(chin.x + sx * (3.0 + i * 1.8), chin.y + 4.0), Vector2(chin.x + sx * 5.6, chin.y + 3.0 + ln * 6.0 - i), 4.0, 1.0, r, -0.06 if sx > 0 else 0.04, 0.3, 0.3)
			"mustache":
				_mustache(cv, r, m, str(p.get("style", "thick")))
			"soul_patch":
				cv.lock(Vector2(m.x + 0.5, m.y + 3.4), Vector2(m.x + 0.5, m.y + 4.6), Vector2(m.x + 0.5, m.y + 6.0), 3.0, 1.4, r)
			"sideburns":
				for i in 2:
					cv.lock(o + Vector2(float(f["head_w"]) - 4.6 + i * 2.0, -4.0), o + Vector2(float(f["head_w"]) - 5.4 + i * 2.0, 2.0), o + Vector2(float(f["head_w"]) - 6.6 + i * 2.0, 3.0 + ln * 4.5), 3.4, 1.8, r, -0.12)
				cv.lock(o + Vector2(-float(f["head_w"]) + 1.4, -3.0), o + Vector2(-float(f["head_w"]) + 1.0, 2.0), o + Vector2(-float(f["head_w"]) + 1.8, 6.5), 2.4, 1.4, r)
			"chops":
				for i in 3:
					cv.lock(o + Vector2(float(f["head_w"]) - 3.4, -3.0 + i * 2.0), o + Vector2(float(f["head_w"]) - 4.6, 6.0 + i), o + Vector2(m.x - o.x + 6.2 + i, m.y - o.y + 0.5 + i * 1.6), 5.0, 2.4, r, -0.12 + i * 0.03, 0.4)
				cv.lock(o + Vector2(-float(f["head_w"]) + 1.4, -1.0), o + Vector2(-float(f["head_w"]) + 1.4, 6.0), Vector2(m.x - 5.0, m.y + 2.0), 3.6, 2.0, r)


static func _jaw(cv: C, f: Dictionary, r: Array, thin: bool, strap: bool, mouth_low: int) -> void:
	var g := 0.3 if thin else 1.5
	var balls := [
		[Vector3(0, f["jaw_y"], 2.0), Vector3(float(f["jaw_w"]) + g, 7.0 + g, 9.0 + g)],
		[Vector3(0, f["chin_y"], 7.0), Vector3(float(f["chin"]) + g + 0.8, 3.4 + g, 4.4 + g)],
		[Vector3(0, 9.6, 9.0), Vector3(5.2, 3.8, 3.6 + g)],
		[Vector3(0, 2.0, 1.5), Vector3(float(f["head_w"]) - 1.6 + g * 0.6, 11.0, 11.4)],
	]
	var m := cv.at(Vector3(0, 10.2, 12.0))
	var surf := cv.surface(balls, true, 1.2)
	var done := {}
	for i: int in surf:
		var x := i % C.N
		var y := i / C.N
		var n: Vector3 = surf[i][0]
		var p := cv.unrot(x + 0.5 - cv.origin.x, y + 0.5 - cv.origin.y, float(surf[i][1]))
		var az := absf(rad_to_deg(atan2(p.x, p.z)))
		var line := 13.6 if az < 20.0 else (lerpf(13.0, 6.6, (az - 20.0) / 22.0) if az < 42.0 else (lerpf(6.6, -1.0, (az - 42.0) / 26.0) if az < 68.0 else -1.0))
		if strap:
			line = 15.8 if az < 26.0 else (lerpf(15.0, 9.5, (az - 26.0) / 24.0) if az < 50.0 else lerpf(9.5, -1.0, clampf((az - 50.0) / 18.0, 0.0, 1.0)))
		elif az < 24.0:
			line = 9.0 if absf(x + 0.5 - m.x) > 4.0 else 12.6  # 입 둘레는 비운다(콧수염은 따로)
		var a := (rad_to_deg(atan2(p.x, p.z)) + 180.0) / 13.0
		var t := a - floorf(a)
		var j := C.h1(floorf(a) + 3.0)
		if p.y < line + (j - 0.5) * 1.6 or az > 92.0:
			continue
		if absf(x + 0.5 - m.x) < 3.6 and y >= int(m.y) - 1 and y <= int(m.y) + mouth_low:
			continue
		if thin:
			cv.px[i] = cv.px[i].lerp(r[2], 0.4)
			continue
		var g2 := clampf((n.z - 0.3) * 2.0, 0.0, 1.0)
		var d := n.dot(C.LIGHT) + 0.06 + ((0.45 - t) * 0.3 + (j - 0.5) * 0.2 - (0.24 if t > 0.8 else 0.0)) * g2
		cv.px[i] = r[maxi(1, C.step(d, C.HAIR))]
		cv.solid[i] = 1
		done[i] = true
	_drop(cv, done)


static func _mustache(cv: C, r: Array, m: Vector3, style: String) -> void:
	var y := m.y - 1.6
	var w := 5.6
	var th := 3.0
	var dy := 2.0
	match style:
		"thin":
			th = 1.3
			dy = 0.6
			w = 4.4
		"handlebar":
			th = 2.4
			w = 7.0
			dy = -2.4
		"walrus":
			th = 4.4
			dy = 4.6
			w = 5.6
	for sx: float in [-1.0, 1.0]:
		var k := 0.8 if sx < 0.0 else 1.0
		cv.lock(Vector2(m.x + 0.4 + sx * 0.4, y), Vector2(m.x + 0.4 + sx * w * 0.6 * k, y + (0.2 if dy > 0.0 else 1.6)), Vector2(m.x + 0.4 + sx * w * k, y + dy), th, 1.0, r, 0.06 if sx < 0.0 else -0.08, 0.3, 0.3)
		if style == "walrus":
			cv.lock(Vector2(m.x + 0.4 + sx * 0.6, y + 0.6), Vector2(m.x + 0.4 + sx * 2.4, y + 2.0), Vector2(m.x + 0.4 + sx * 3.0 * k, y + 4.4), 3.0, 1.4, r, -0.06, 0.3)

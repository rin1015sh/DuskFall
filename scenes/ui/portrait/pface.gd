extends RefCounted
## 초상 얼굴: 골격(두개골·광대·콧등·턱)을 타원체로 쌓고, 눈·눈썹·입은 도트 표로 얹는다. 표정(mood)은 눈꺼풀·눈썹·입꼬리·시선으로만 바꾼다.
## 눈 모양은 외형 데이터 eye_style(appearance.json) 이름 — 필드 인형과 같은 값을 읽는다.

const C := preload("res://scenes/ui/portrait/pcanvas.gd")
const Style := preload("res://scenes/ui/portrait/pstyle.gd")

## 눈 벌어진 모양(가까운 눈, 안쪽 0 → 바깥쪽 6칸): 줄마다 [처음, 끝]
const EYES := {
	"eye_round": {"open": [[1, 5], [0, 6], [1, 5]]},
	"eye_almond": {"open": [[2, 6], [0, 5]], "flick": 1},
	"eye_narrow": {"open": [[1, 6], [1, 4]]},
	"eye_sleepy": {"open": [[1, 5], [1, 5]], "lid": 2},
	"eye_sharp": {"open": [[3, 6], [0, 5]], "flick": 1, "brow": 1},
	"eye_wide": {"open": [[1, 5], [0, 6], [0, 6], [1, 5]]},
	"eye_lashes": {"open": [[1, 5], [0, 6], [2, 5]], "flick": 2, "lash": 2},
	"eye_fierce": {"open": [[2, 6], [0, 5]], "brow": 2},
}
## 표정: lid 위 눈꺼풀이 내려온 줄 · wide 눈을 크게 · low 아래 눈꺼풀이 올라온 줄 · brow_in/brow_out 눈썹 안쪽·바깥쪽이 내려온 도트(음수 = 올라감)
##   · mouth 입 모양 이름 · gaze 시선 가로 도트 · tilt 고개 기울기(도) · yaw 고개 돌림에 더함
const MOODS := {
	"calm": {"mouth": "calm"},
	"smile": {"mouth": "smile", "brow_in": -1, "brow_out": 0, "tilt": -3},
	"grin": {"mouth": "grin", "low": 1, "brow_in": -1, "tilt": -5, "yaw": -3},
	"proud": {"mouth": "smirk", "lid": 0, "brow_in": 1, "brow_out": -1, "tilt": 3, "yaw": 4},
	"stern": {"mouth": "flat", "brow_in": 1, "brow_out": 0},
	"angry": {"mouth": "snarl", "brow_in": 2, "brow_out": -1, "low": 0, "yaw": -4},
	"wary": {"mouth": "flat", "low": 0, "brow_in": 1, "gaze": 1, "yaw": 7, "tilt": 2},
	"sad": {"mouth": "frown", "brow_in": -2, "brow_out": 1, "lid": 0, "tilt": -4},
	"tired": {"mouth": "flat", "lid": 1, "brow_in": -1, "brow_out": 1, "bags": true},
	"pain": {"mouth": "clench", "brow_in": 2, "brow_out": 0, "wince": true, "tilt": -6},
	"fear": {"mouth": "open", "wide": 1, "brow_in": -2, "brow_out": 0, "yaw": 5},
	"surprise": {"mouth": "open", "wide": 1, "brow_in": -2, "brow_out": -2},
	"closed": {"mouth": "calm", "shut": true, "tilt": -8},
}
## 입: 먼 쪽(왼쪽) → 가까운 쪽(오른쪽) 도트마다 높이. teeth = 이 보임
const MOUTHS := {
	"calm": {"y": [0, 0, 0, 0, 0, 0]},
	"flat": {"y": [1, 0, 0, 0, 0, 1]},
	"smile": {"y": [-1, 0, 0, 0, 0, -1, -2]},
	"smirk": {"y": [0, 0, 0, 0, -1, -2]},
	"frown": {"y": [2, 1, 0, 0, 0, 1, 2]},
	"grin": {"y": [-1, 0, 0, 0, 0, 0, -2], "teeth": 2},
	"snarl": {"y": [1, 0, 0, 0, 0, 0, 1], "teeth": 2},
	"clench": {"y": [0, 0, 0, 0, 0, 0], "teeth": 1},
	"open": {"y": [0, 0, 0, 0], "gape": 3},
}
## 종족 얼굴 틀(종족 부위 extras·체형 틀로 고른다 — 종족 이름을 코드에 적지 않는다)
const BASE := {"jaw_w": 9.2, "jaw_y": 9.8, "chin": 4.8, "chin_y": 14.8, "cheek": 5.2, "nose": 1.0, "brow": 1.0, "head_w": 12.6, "neck": 6.4, "eye_y": 1.0}


static func shape_of(lk: Dictionary) -> Dictionary:
	var f := BASE.duplicate()
	var ex: Array = lk.get("extras", [])
	var fem: bool = lk.get("body_mul", {}).has("hip")
	match str(lk.get("template", "medium")):
		"small":  # 작은 종족: 둥근 볼·짧은 턱
			f.merge({"jaw_w": 9.6, "jaw_y": 9.2, "chin_y": 13.2, "cheek": 7.8, "head_w": 13.4, "neck": 5.4, "nose": 1.15}, true)
		"dwarf":  # 넓은 얼굴·굵은 코와 눈썹뼈
			f.merge({"jaw_w": 10.4, "jaw_y": 9.6, "chin": 6.0, "chin_y": 13.6, "cheek": 8.2, "head_w": 13.8, "neck": 8.2, "nose": 1.5, "brow": 1.5}, true)
	if "ears_pointed" in ex and str(lk.get("template", "")) == "medium":  # 요정 피: 갸름한 턱·높은 광대
		f["jaw_w"] -= 1.0
		f["chin"] -= 0.7
		f["cheek"] += 0.4
		f["nose"] = 0.85
	if "tusks" in ex:  # 엄니: 앞으로 나온 넓은 턱·무거운 눈썹뼈·납작한 코
		f.merge({"jaw_w": 11.0, "chin": 6.6, "chin_y": 15.6, "brow": 1.9, "nose": 1.35, "neck": 8.6}, true)
	if "ears_big" in ex:  # 큰 귀 종족(고블린·버그베어): 길고 굵은 코·넓은 입·뾰족 턱
		f.merge({"nose": 1.7, "brow": 1.7, "jaw_w": 9.6, "chin": 3.8, "chin_y": 14.2, "cheek": 7.4}, true)
	if "horns_big" in ex:  # 큰 뿔 악마: 무거운 눈썹뼈·넓은 턱
		f.merge({"brow": 2.4, "nose": 1.5, "jaw_w": 10.6, "chin": 5.6, "cheek": 7.4, "neck": 10.0}, true)
	if "snout" in ex or "beak" in ex:
		f["neck"] = 9.4
	if fem:
		f["jaw_w"] -= 1.2
		f["chin"] -= 0.9
		f["neck"] -= 1.4
		f["nose"] *= 0.82
		f["brow"] *= 0.7
	var bm: Dictionary = lk.get("body_mul", {})
	for k: String in Style.cur.get("shape", {}):
		f[k] += float(Style.cur["shape"][k])
	f["head_w"] *= clampf(sqrt(float(bm.get("head_r", 1.0))), 0.92, 1.1)
	return f


static func head_balls(f: Dictionary, lk: Dictionary) -> Array:
	var ex: Array = lk.get("extras", [])
	var hw: float = f["head_w"]
	var out := [
		[Vector3(0, -5, -1), Vector3(hw, 13.5, 13.5)],  # 머리뼈
		[Vector3(0, 3.0, 2.0), Vector3(hw - 1.2, 13.0, 11.6)],  # 얼굴
		[Vector3(0, f["jaw_y"], 2.0), Vector3(f["jaw_w"], 6.8, 9.0)],  # 턱뼈
		[Vector3(0, f["chin_y"], 7.0), Vector3(f["chin"], 3.4, 4.4)],  # 턱 끝
		[Vector3(-f["cheek"], 5.0, 5.8), Vector3(4.2, 5.2, 4.6)],  # 볼: 얼굴 겉면에 거의 묻혀 턱까지 완만하게 잇는다(앞으로 내밀면 광대뼈가 혹처럼 튀어나온다)
		[Vector3(f["cheek"], 5.0, 5.8), Vector3(4.2, 5.2, 4.6)],
		[Vector3(0, -3.6, 9.2), Vector3(8.6, 1.6 + 0.8 * f["brow"], 3.0 + 0.9 * f["brow"])],  # 눈썹뼈
	]
	out.append([Vector3(0, 9.6, 9.0), Vector3(4.8, 3.6, 3.6)])  # 입 언저리
	return out


## 코(얼굴 위에 따로 얹어 옆모습 선이 선다)
static func nose_balls(f: Dictionary) -> Array:
	var k: float = f["nose"]
	return [
		[Vector3(0, 0.5, 11.8), Vector3(1.3 + 0.35 * k, 4.6, 2.6)],
		[Vector3(0, 5.0, 13.0), Vector3(1.7 + 0.6 * k, 2.0 + 0.3 * k, 2.4 + 0.6 * k)],
		[Vector3(-1.9 * k, 5.6, 11.8), Vector3(1.3 * k, 1.3, 1.8)],
		[Vector3(1.9 * k, 5.6, 11.8), Vector3(1.3 * k, 1.3, 1.8)],
	]


## 돌·쇠·나무 살갗의 결(골렘·정령·허수아비)
static func hide_tex(kind: String, x: int, y: int, n: Vector3) -> float:
	match kind:
		"stone":  # 면으로 깎인 덩어리 + 금
			var f := Vector3(roundf(n.x * 2.2) / 2.2, roundf(n.y * 2.2) / 2.2, n.z)
			var cell := C.h1(floorf((x + y * 0.35) / 7.0) + floorf((y - x * 0.25) / 6.0) * 13.0)
			var a := (x + y * 0.35) / 7.0
			var b := (y - x * 0.25) / 6.0
			return (f - n).dot(C.LIGHT) * 0.9 + (cell - 0.5) * 0.3 - (0.34 if a - floorf(a) < 0.15 and cell > 0.35 or b - floorf(b) < 0.17 and cell < 0.7 else 0.0)
		"metal":  # 판 이음새·못
			return -0.5 if x % 11 == 5 or y % 13 == 4 else (0.5 if x % 11 == 7 and y % 13 == 6 else 0.0)
		"wood":
			var g := x + int(sin(y * 0.3) * 1.5)
			return -0.26 if g % 4 == 0 else (0.1 if g % 4 == 2 else 0.0)
	return 0.0


static func paint(cv: C, lk: Dictionary, f: Dictionary, mood: Dictionary, skin: Color, hair: Color, covered: bool) -> void:
	var hide := str(lk.get("skin_kind", ""))
	var kind := C.METAL if hide == "metal" else (C.LEATHER if hide != "" else C.SKIN)
	var r := C.ramp(skin, kind)
	var ex: Array = lk.get("extras", [])
	var surf := cv.surface(head_balls(f, lk), true, 1.5)
	C.smooth(surf)
	var eye := cv.at(Vector3(4.9, f["eye_y"], 11.0))
	var eye2 := cv.at(Vector3(-4.9, f["eye_y"], 11.0))
	var plain := float(Style.cur.get("plain", 0.0)) if hide == "" else 0.0
	var sock := 0.2 * float(Style.cur.get("socket", 1.0))
	cv.fill(surf, r, kind, func(x: int, y: int, n: Vector3, _z: float) -> float:
		var m := hide_tex(hide, x, y, n) if hide != "" else 0.0
		if plain > 0.0:
			var n2 := Style.egg(cv, f, x, y)
			m += (n2.dot(C.LIGHT) + float(Style.cur.get("lift", 0.0)) - n.dot(C.LIGHT)) * plain
			n = n2 if plain > 0.9 else n
		# 눈구멍 그늘(눈썹뼈 밑)
		for e: Vector3 in [eye, eye2]:
			var q := Vector2((x + 0.5 - e.x) / 4.6, (y + 0.5 - e.y + 0.6) / 3.2).length()
			if q < 1.0:
				m -= sock * (1.0 - q * 0.8)
		if n.y > 0.35:
			m -= 0.12  # 아래를 보는 면(턱 밑)
		return m)
	# 볼 붉은 기
	if hide == "" and not bool(lk.get("bare", false)):
		for sx: float in [-1.0, 1.0]:
			var ck := cv.at(Vector3(sx * 6.6, 6.4, 10.0))
			for y in range(int(ck.y) - 2, int(ck.y) + 3):
				for x in range(int(ck.x) - 3, int(ck.x) + 4):
					if Vector2((x + 0.5 - ck.x) / 3.2, (y + 0.5 - ck.y) / 2.0).length() < 1.0 and x >= 0 and x < C.N and cv.solid[y * C.N + x] == 1:
						cv.put(x, y, cv.get_px(x, y).lerp(Color(0.72, 0.26, 0.22), float(Style.cur.get("blush", 0.1))))
	if hide != "" and bool(lk.get("bare", false)):  # 만들어진 것(골렘·허수아비): 새긴 눈 틈과 입 틈만
		_carved(cv, lk, r, hide)
		return
	if Style.cur.has("nose"):
		Style.nose(cv, f, r, skin)
	else:
		_nose(cv, f, r)
	if not "ears_pointed" in ex and not "ears_big" in ex:
		_ears(cv, lk, f, r, skin)
	if covered:
		return
	for near: bool in [false, true]:
		_eye(cv, lk, f, mood, near, r, skin, hair)
	_mouth(cv, lk, f, mood, r, skin)
	_marks(cv, lk, f, skin)


static func _carved(cv: C, lk: Dictionary, r: Array, hide: String) -> void:
	var dark := C.mul(r[0], 0.5)
	var glow: bool = lk.has("eye_doll")
	var ic := C._hex(lk.get("eye_color"), "#2a2018")
	for s: float in [-1.0, 1.0]:
		var e := cv.at(Vector3(s * 5.0, 0.6, 11.0))
		var w := 3 if s > 0.0 else 2
		for x in range(-w - 1, w + 2):
			for y in range(-2, 3):
				var edge := absi(x) > w or absi(y) > 1
				var slope := (1 if (x * s) > 1.0 else 0) if hide == "metal" else 0
				if glow:
					cv.put(int(e.x) + x, int(e.y) + y - slope, dark if edge else (ic.lightened(0.5) if y == 0 else ic))
				elif absi(x) == absi(y) or absi(x) == absi(y) + 1 and x > 0:  # 허수아비: 실로 꿰맨 ×
					cv.put(int(e.x) + x, int(e.y) + y, dark)
		if glow:
			for x in range(-w - 2, w + 3):
				cv.put(int(e.x) + x, int(e.y) - 3, r[5] if s < 0.0 else r[4])
	var m := cv.at(Vector3(0, 10.0, 11.6))
	for x in range(-5, 7):
		cv.put(int(m.x) + x, int(m.y), dark)
		if hide == "wood":
			if x % 2 == 0:
				cv.put(int(m.x) + x, int(m.y) - 1, dark)
				cv.put(int(m.x) + x, int(m.y) + 1, dark)
		else:
			cv.put(int(m.x) + x, int(m.y) + 1, dark if x % 3 != 0 else r[2])
			cv.put(int(m.x) + x, int(m.y) + 2, r[4])
	if hide != "wood":  # 콧등 마루
		var n := cv.at(Vector3(0, 0.0, 12.0))
		for y in range(0, 7):
			cv.put(int(n.x), int(n.y) + y, r[5])
			cv.put(int(n.x) + 1, int(n.y) + y, r[3])
			cv.put(int(n.x) + 2, int(n.y) + y, r[1])


static func _nose(cv: C, f: Dictionary, r: Array) -> void:
	var surf := cv.surface(nose_balls(f), true, 0.9)
	cv.fill(surf, r, C.SKIN, func(_x: int, _y: int, n: Vector3, _z: float) -> float: return 0.1 if n.x < 0.15 else -0.12)
	# 콧등: 빛 받는 앞줄 + 가까운 쪽 옆면 그늘(눈썹 사이에서 콧방울까지 넓어진다)
	var k: float = f["nose"]
	var top := cv.at(Vector3(0, -2.0, 11.6))
	var tip := cv.at(Vector3(0, 5.2, 14.4 + 0.8 * k))
	var n := int(tip.y) - int(top.y)
	for i in n + 1:
		var t := float(i) / maxi(n, 1)
		var x := roundi(lerpf(top.x, tip.x, t * t * 0.5 + t * 0.5))
		var y := int(top.y) + i
		cv.put(x, y, r[5] if t > 0.25 else r[4])
		cv.put(x + 1, y, r[4] if t > 0.6 else r[3])
		cv.put(x + 2, y, r[2])
		if t > 0.55 or t < 0.2:
			cv.put(x + 3, y, r[2])
		if t < 0.5:
			cv.put(x - 1, y, r[2])
	var x1 := roundi(tip.x)
	var y1 := int(tip.y)
	cv.put(x1, y1 - 1, r[6])
	cv.put(x1 + 3, y1, r[2])
	cv.put(x1 + 3 + int(k > 1.2), y1, r[1])
	# 콧방울 밑: 콧구멍 둘과 그 사이
	for i in range(-1, 4 + int(k > 1.2)):
		cv.put(x1 + i, y1 + 1, r[1])
	cv.put(x1 - 1, y1 + 1, r[0])
	cv.put(x1 + 2, y1 + 1, r[0])
	for i in range(0, 4):
		cv.shade(x1 + i, y1 + 2, 0.86, Color(0.4, 0.12, 0.14))


static func _lash(skin: Color) -> Color:
	return C.mul(skin, 0.2).lerp(Color(0.1, 0.06, 0.09), 0.6)


static func _eye(cv: C, lk: Dictionary, f: Dictionary, mood: Dictionary, near: bool, r: Array, skin: Color, hair: Color) -> void:
	var st: Dictionary = EYES.get(str(lk.get("eye_style", "eye_almond" if lk.get("body_mul", {}).has("hip") else "eye_round")), EYES["eye_round"])
	var open: Array = (st["open"] as Array).duplicate(true)
	for i in int(mood.get("wide", 0)):
		open.insert(open.size() / 2, [0, 6])
	for i in int(mood.get("lid", 0)):
		if open.size() > 1:
			open.pop_front()
	for i in int(mood.get("low", 0)):
		if open.size() > 2:
			open.pop_back()
	var glow: bool = lk.has("eye_doll") and not bool(lk["eye_doll"].get("white", true)) and not lk.has("eye_style")
	var c := cv.at(Vector3(4.9 if near else -4.9, f["eye_y"], 11.0))
	var sgn := 1 if near else -1
	# 안쪽 눈구석 칸(가까운 눈은 왼쪽, 먼 눈은 오른쪽). 먼 눈은 한 칸 좁다
	var x0 := int(round(c.x)) - 3 if near else int(round(c.x)) + 2
	var y0 := int(round(c.y)) - open.size() / 2
	var col := func(u: int) -> int:
		var v := u if near else (u if u < 3 else u - 1)
		return x0 + sgn * v
	var lash := _lash(skin)
	var iris := C._hex(lk.get("eye_color"), "#5a3a22")
	var white := Color(0.93, 0.9, 0.85).lerp(skin, 0.12)
	if bool(mood.get("shut", false)) or (bool(mood.get("wince", false)) and near):
		for u in range(0, 7):
			var yy := y0 + 1 + (1 if u in [2, 3, 4] else 0) * (1 if not mood.has("wince") else -1)
			cv.put(col.call(u), yy, lash)
			cv.put(col.call(u), yy - 1, r[2])
		_brow(cv, mood, st, col, y0, near, hair, skin, r)
		return
	if glow:
		for i in open.size():
			for u in range(int(open[i][0]) + 1, int(open[i][1])):
				cv.put(col.call(u), y0 + i, iris.lightened(0.35) if i == 0 or u == 3 else iris)
		for u in range(0, 7):
			cv.shade(col.call(u), y0 - 1, 0.45)
			cv.shade(col.call(u), y0 + open.size(), 0.6)
		_brow(cv, mood, st, col, y0, near, hair, skin, r)
		return
	var kind := str(Style.cur.get("eye", "full"))
	if kind == "doll":
		Style.doll_eye(cv, x0, y0, sgn, near, clampi(open.size(), 2, 3), iris, lash, white)
		_brow(cv, mood, st, col, y0, near, hair, skin, r)
		return
	if kind == "big":
		open.insert(open.size() / 2, [0, 6])
		y0 -= 1
	var top := {}
	var bot := {}
	for i in open.size():
		for u in range(int(open[i][0]), int(open[i][1]) + 1):
			cv.put(col.call(u), y0 + i, white if i > 0 or open.size() == 1 else C.mul(white, 0.8))
			if not top.has(u):
				top[u] = y0 + i
			bot[u] = y0 + i
	# 눈동자: 보는 쪽(화면 왼쪽)으로 치우침. 세로는 눈꺼풀에 살짝 가린다
	var gz := int(mood.get("gaze", 0))
	var ic := (2 if near else 4) + gz * sgn
	var tall := open.size() >= 3
	for i in open.size():
		for u in range(ic - 1, ic + 2):
			if u < int(open[i][0]) or u > int(open[i][1]):
				continue
			var edge: bool = u != ic
			var cc := C.mul(iris, 0.72) if i == 0 else (iris.lightened(0.12) if not edge or i == open.size() - 1 else iris)
			if u == ic and (i == (open.size() - 1) / 2 or (not tall and i == 0)):
				cc = Color(0.06, 0.05, 0.08)  # 동공
			cv.put(col.call(u), y0 + i, cc)
	cv.put(col.call(ic - 1 if near else ic + 1), y0, Color(1, 1, 0.97))  # 반짝임
	# 윗속눈썹·눈꼬리·쌍꺼풀 그늘
	for u: int in top:
		cv.put(col.call(u), int(top[u]) - 1, lash)
		if int(st.get("lash", 1)) > 1 and u >= 3:
			cv.put(col.call(u), int(top[u]) - 2, lash)
		elif int(st.get("lid", 0)) > 0:
			cv.put(col.call(u), int(top[u]) - 2, r[2])
			cv.put(col.call(u), int(top[u]) - 3, r[1])
		elif kind == "full":
			cv.shade(col.call(u), int(top[u]) - 2, 0.84, Color(0.4, 0.14, 0.16))
	for i in int(st.get("flick", 0)):
		cv.put(col.call(6 + (i if near else 0)), int(top.get(6, top.get(5, y0))) - 1 - i, lash)
	for u: int in bot:
		if u >= 1 and u <= 5 and (kind == "full" or bool(mood.get("bags", false))):
			cv.shade(col.call(u), int(bot[u]) + 1, 0.78 if u > 2 else 0.86, Color(0.4, 0.14, 0.16))
			if bool(mood.get("bags", false)):
				cv.shade(col.call(u), int(bot[u]) + 2, 0.86, Color(0.3, 0.2, 0.35))
	_brow(cv, mood, st, col, y0, near, hair, skin, r)


static func _brow(cv: C, mood: Dictionary, st: Dictionary, col: Callable, y0: int, near: bool, hair: Color, skin: Color, _r: Array) -> void:
	var bc := C.mul(hair, 0.62).lerp(skin, 0.12) if hair.a > 0.01 else C.mul(skin, 0.5)
	if hair.a > 0.01 and hair.get_luminance() > skin.get_luminance():
		bc = C.mul(hair, 0.66).lerp(C.mul(skin, 0.6), 0.35)
	var bi := float(mood.get("brow_in", 0)) + float(st.get("brow", 0)) * 0.8
	var bo := float(mood.get("brow_out", 0)) - float(st.get("brow", 0)) * 0.5
	if bool(mood.get("raise_one", false)) and near:
		bo -= 1.0
	for u in range(0, 8):
		var t := u / 7.0
		var y := y0 - 4.4 + lerpf(bi, bo, t) - sin(t * PI) * 0.9 + (0.8 if u == 7 else 0.0)
		var yi := roundi(y)
		cv.put(col.call(u), yi, bc)
		if u >= 1 and u <= 4 and hair.a > 0.01:
			cv.put(col.call(u), yi + 1, C.mul(bc, 0.86))


static func _mouth(cv: C, lk: Dictionary, _f: Dictionary, mood: Dictionary, _r: Array, skin: Color) -> void:
	var m: Dictionary = MOUTHS.get(str(mood.get("mouth", "calm")), MOUTHS["calm"])
	var ys: Array = m["y"]
	var fem: bool = lk.get("body_mul", {}).has("hip")
	var c := cv.at(Vector3(0, 10.2, 12.0))
	var x0 := int(round(c.x)) - ys.size() / 2
	var y := int(round(c.y))
	if Style.cur.has("mouth"):
		Style.mouth(cv, m, skin, fem)
		_tusks(cv, lk, x0, y, ys)
		return
	var line := C.mul(skin, 0.36).lerp(Color(0.3, 0.07, 0.1), 0.45)
	var lip := skin.lerp(Color(0.68, 0.22, 0.24), 0.46 if fem else 0.24)
	var gape := int(m.get("gape", 0))
	var teeth := int(m.get("teeth", 0))
	for i in ys.size():
		var x := x0 + i
		var yy := y + int(ys[i])
		var inner := i > 0 and i < ys.size() - 1
		cv.put(x, yy, line)
		if inner:
			cv.put(x, yy - 1, C.mul(lip, 0.84))  # 윗입술(그늘)
		if gape > 0:
			for k in range(1, gape + 1):
				if k < gape or inner:
					cv.put(x, yy + k, Color(0.2, 0.05, 0.08))
			cv.put(x, yy + gape + 1, lip)
		elif teeth > 0 and inner:
			for k in teeth:
				cv.put(x, yy + 1 + k, Color(0.92, 0.87, 0.77) if k == 0 else Color(0.8, 0.73, 0.64))
			cv.put(x, yy + teeth + 1, line)
			cv.put(x, yy + teeth + 2, lip)
		elif inner:
			cv.put(x, yy + 1, lip.lightened(0.1) if i < ys.size() / 2 + 1 else lip)
	# 입꼬리 그늘·아랫입술 밑 그늘
	var low := y + 2 + gape + (teeth + 1 if teeth > 0 else 0)
	for i in range(1, ys.size() - 1):
		cv.shade(x0 + i, low, 0.84, Color(0.4, 0.12, 0.14))
	cv.shade(x0 + ys.size(), y + int(ys[-1]), 0.8, Color(0.4, 0.12, 0.14))
	_tusks(cv, lk, x0, y, ys)


static func _tusks(cv: C, lk: Dictionary, x0: int, y: int, ys: Array) -> void:
	if "tusks" in lk.get("extras", []):
		for tx: int in [x0 - 1, x0 + ys.size() - 1]:
			var ty := y + 1
			for k in 4:
				cv.put(tx, ty - k, Color(0.86, 0.79, 0.64) if k < 2 else Color(0.98, 0.94, 0.82))
				if k < 2:
					cv.put(tx + 1, ty - k, Color(0.62, 0.53, 0.42))


## 뾰족·큰 귀는 머리카락 위로 솟는다
static func ears_over(cv: C, lk: Dictionary, f: Dictionary, skin: Color) -> void:
	var ex: Array = lk.get("extras", [])
	if "ears_pointed" in ex or "ears_big" in ex:
		_ears(cv, lk, f, C.ramp(skin, C.SKIN), skin)


static func _ears(cv: C, lk: Dictionary, f: Dictionary, r: Array, skin: Color) -> void:
	var ex: Array = lk.get("extras", [])
	if str(lk.get("skin_kind", "")) != "" or (bool(lk.get("bare", false)) and not "ears_pointed" in ex):
		return
	var hw: float = f["head_w"]
	var base := cv.at(Vector3(hw - 1.4, 2.6, -0.4))
	var b := Vector2(base.x, base.y)
	var dark := C.ramp(C.mul(skin, 0.86), C.SKIN)
	if "ears_pointed" in ex or "ears_big" in ex:
		var big := "ears_big" in ex
		var tip := b + (Vector2(13, -4) if big else Vector2(8.5, -9.5))
		_leaf(cv, b, tip, 7.5 if big else 6.0, r, dark)
		var far := cv.at(Vector3(-hw + 1.6, 2.0, -1.0))
		if big:
			_leaf(cv, Vector2(far.x, far.y), Vector2(far.x - 9, far.y - 4), 5.5, r, dark)
		return
	var surf := cv.surface([[Vector3(hw - 0.4, 2.8, -0.4), Vector3(2.7, 4.6, 2.0)]], true)
	cv.fill(surf, r, C.SKIN, func(_x: int, _y: int, _n: Vector3, _z: float) -> float: return -0.08)
	for k in range(-2, 3):
		cv.put(int(b.x) + 1, int(b.y) + k, r[1])
	cv.put(int(b.x) + 2, int(b.y) - 2, r[1])


## 뾰족 귀: 뿌리 → 끝, 안쪽 골이 짙다
static func _leaf(cv: C, a: Vector2, tip: Vector2, w: float, r: Array, dark: Array) -> void:
	var d := (tip - a)
	var L := d.length()
	var t := d / L
	var s := Vector2(-t.y, t.x)
	if s.y < 0:
		s = -s
	for y in range(floori(minf(a.y, tip.y) - w), ceili(maxf(a.y, tip.y) + w) + 1):
		for x in range(floori(minf(a.x, tip.x) - w), ceili(maxf(a.x, tip.x) + w) + 1):
			var q := Vector2(x + 0.5, y + 0.5) - a
			var l := q.dot(t) / L
			if l < -0.12 or l > 1.0:
				continue
			var hw := w * 0.5 * (1.0 - clampf(l, 0.0, 1.0)) ** 0.75
			var u := q.dot(s) / maxf(hw, 0.6)
			if absf(u) > 1.0:
				continue
			var inner := u > -0.35 and u < 0.45 and l < 0.72
			cv.put(x, y, dark[1] if inner else (r[4] if u < -0.35 else r[2]))


static func _marks(cv: C, lk: Dictionary, _f: Dictionary, skin: Color) -> void:
	# 흉터·칠(face_marks — 인형과 같은 데이터: x −1 캐릭터 오른쪽 볼 ~ 1, y −1 아래 ~ 1 위)
	for mk: Dictionary in lk.get("face_marks", []):
		var x := float(mk.get("x", 0.5))
		var p := cv.at(Vector3(x * 9.0, -float(mk.get("y", 0.0)) * 12.0 + 3.0, sqrt(maxf(0.0, 1.0 - x * x)) * 12.0))
		var col := Color(str(mk.get("color", "#a04038")))
		var rows: Array = mk.get("rows", ["R"])
		for ry in rows.size() * 3 + 2:
			var xx := int(p.x) + (ry / 3)
			var src := cv.get_px(xx, int(p.y) + ry)
			cv.put(xx, int(p.y) + ry, src.lerp(col, 0.75))
			cv.put(xx + 1, int(p.y) + ry, src.lerp(skin.lightened(0.25), 0.35))


## 뿔(티플링·드래곤본·악마): 이마 옆에서 뒤로 굽는다
static func horns(cv: C, lk: Dictionary, behind: bool) -> void:
	var ex: Array = lk.get("extras", [])
	if not ("horns" in ex or "horns_big" in ex):
		return
	var big := "horns_big" in ex
	var hc := C._hex(lk.get("horn_color"), "#3a2e2a")
	var r := C.ramp(hc.lightened(0.08), C.LEATHER)
	var sx := -1.0 if behind else 1.0
	var a := cv.at(Vector3(sx * 7.0, -12.5, 7.0))
	var b := cv.at(Vector3(sx * (13.0 if big else 10.0), -21.0, 3.0))
	var c := cv.at(Vector3(sx * (17.0 if big else 12.0), -26.0 if big else -22.0, -8.0 if big else -9.0))
	cv.lock(Vector2(a.x, a.y), Vector2(b.x, b.y), Vector2(c.x, c.y), 6.5 if big else 5.0, 1.2, r, 0.0, -1.0, 0.0)
	# 마디
	for i in range(1, 6):
		var t := i / 7.0
		var p := Vector2(a.x, a.y).lerp(Vector2(b.x, b.y), t).lerp(Vector2(b.x, b.y).lerp(Vector2(c.x, c.y), t), t)
		for w in range(-2, 3):
			if cv.solid[clampi(int(p.y) + w / 2, 0, 63) * 64 + clampi(int(p.x) + w, 0, 63)] == 1 and i % 2 == 1:
				cv.shade(int(p.x) + w, int(p.y) + w / 2, 0.72)

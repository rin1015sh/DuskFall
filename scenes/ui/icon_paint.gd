extends RefCounted
## 아이템 도트 아이콘 그리기(2026-12-12 — 32×32): 모든 아이템을 2D 도트로 직접 찍는다.
##   장비 = 외형 데이터(cutout_looks + gear_form 형태 — 입은 모습과 같은 모양·부품·색) → icon_weapon.gd(무기·방패)·icon_wear.gd(갑옷·머리·손·발·망토)
##   나머지 = 종류 틀 + 이름 낱말·주제·등급 변형(물약·두루마리·던지는 것·독·화살·도구·금화·반지·목걸이, 음식 = icon_food.gd)
## 구도(2026-12-12 2차): 긴 것(무기·화살)은 왼쪽 아래 → 오른쪽 위 한 대각선, 나머지는 가운데 26칸 틀·바닥 줄 y≈29.
## 빛은 왼쪽 위 — 법선(공·통·평면·모서리 깎기 bevel·날 능선 ridge)으로 5단 색 계단(그늘 = 차가운 보라, 밝은 쪽 = 따뜻한 흰),
## 금속·유리는 반짝임 점(glint). 마지막에 바깥 외곽선(outline). 색은 채도를 낮춘 해질녘 톤(ART_DIRECTION 4절).

const Food := preload("res://scenes/ui/icon_food.gd")
const Weapon := preload("res://scenes/ui/icon_weapon.gd")
const Wear := preload("res://scenes/ui/icon_wear.gd")
const GearForm := preload("res://scripts/rules/gear_form.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const Eq := preload("res://scripts/rules/equipment.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const N := 32
const LIGHT := Vector3(-0.55, -0.62, 0.56)
const INK := Color("#160f14")
const SHADE := Color("#241a34")
const WARM := Color("#fff2d6")
const FACE := Vector3(0, 0, 1)
const Tone := preload("res://scenes/ui/icon_tone.gd")

## 명암 방식(2026-12-23 사용자: "soft" 채택): "soft" = 새 캐릭터 명암 + 그늘 쪽에만 옅은 제 색 선, "clean" = 선 없음, "" = 옛 방식(검은 테두리)
static var look := "soft"


static func blank() -> Image:
	var im := Image.create(N, N, false, Image.FORMAT_RGBA8)
	im.fill(Color(0, 0, 0, 0))
	return im


## 색 계단(어두움 → 밝음): 그늘은 차가운 보라 쪽, 밝은 쪽은 따뜻한 흰 쪽
static func ramp(c: Color) -> Array:
	if look != "":
		return Tone.ramp(c)
	return [c.darkened(0.62).lerp(SHADE, 0.38), c.darkened(0.34).lerp(SHADE, 0.16), c,
		c.lightened(0.28).lerp(WARM, 0.12), c.lightened(0.62).lerp(WARM, 0.4)]


static func light_of(n: Vector3) -> float:
	return n.normalized().dot(LIGHT.normalized())


## 법선 → 계단 칸. 평면(0,0,1) = 바탕 색, 빛을 마주 보면 밝게, 등지면 그늘
static func tone(n: Vector3, c: Color, spec := false) -> Color:
	if look != "":
		return Tone.tone(n, c, spec)
	var d := light_of(n)
	var r := ramp(c)
	var i := 0 if d < -0.15 else (1 if d < 0.3 else (2 if d < 0.66 else (3 if d < 0.9 or not spec else 4)))
	return r[i]


static func _put(im: Image, x: int, y: int, c: Color) -> void:
	if x >= 0 and y >= 0 and x < N and y < N:
		if c.a >= 0.99:
			im.set_pixel(x, y, c)
		elif c.a > 0.0:
			im.set_pixel(x, y, im.get_pixel(x, y).blend(c))


## 칠할 칸 모음(dict Vector2i → 법선)에 색을 입힌다. edge = 도형 둘레(아래·오른쪽 = 가장 짙은 단, 위·왼쪽 = 짙은 단)
static func _fill(im: Image, cells: Dictionary, c: Color, spec := false, edge := true) -> void:
	var r := ramp(c)
	for p: Vector2i in cells:
		var col := tone(cells[p], c, spec)
		if edge:
			for o: Vector2i in [Vector2i(1, 0), Vector2i(0, 1), Vector2i(-1, 0), Vector2i(0, -1)]:
				if not cells.has(p + o):
					if look != "" and not cells.has(p - o):
						break  # 한 줄짜리 가는 선은 둘레가 아니다(활대·지팡이가 점선처럼 끊기지 않게)
					col = Tone.edge(col, o, c) if look != "" else (r[0] if (o.x > 0 or o.y > 0) else r[1])
					break
		_put(im, p.x, p.y, Color(col, c.a))


## 타원(공 법선 — flat 0 = 평면 ~ 1 = 공)
static func ellipse(im: Image, cx: float, cy: float, rx: float, ry: float, c: Color, flat := 1.0, spec := false, edge := true) -> void:
	_fill(im, ell_cells(cx, cy, rx, ry, flat), c, spec, edge)


static func ell_cells(cx: float, cy: float, rx: float, ry: float, flat := 1.0) -> Dictionary:
	var cells := {}
	for y in range(int(floor(cy - ry)) - 1, int(ceil(cy + ry)) + 1):
		for x in range(int(floor(cx - rx)) - 1, int(ceil(cx + rx)) + 1):
			var u := (x + 0.5 - cx) / rx
			var v := (y + 0.5 - cy) / ry
			var q := u * u + v * v
			if q <= 1.0:
				cells[Vector2i(x, y)] = Vector3(u * flat, v * flat, sqrt(1.0 - q) + (1.0 - flat))
	return cells


## 네모(axis "h" = 가로 통 — 위아래로 둥근 법선, "v" = 세로 통, "f" = 평면)
static func rect(im: Image, x0: int, y0: int, w: int, h: int, c: Color, axis := "f", spec := false, edge := true) -> void:
	var cells := {}
	for y in range(y0, y0 + h):
		for x in range(x0, x0 + w):
			var u := ((x + 0.5 - x0) / w - 0.5) * 2.0
			var v := ((y + 0.5 - y0) / h - 0.5) * 2.0
			var n := FACE
			if axis == "h":
				n = Vector3(-0.1, v, sqrt(maxf(0.0, 1.0 - v * v)))
			elif axis == "v":
				n = Vector3(u, -0.1, sqrt(maxf(0.0, 1.0 - u * u)))
			cells[Vector2i(x, y)] = n
	_fill(im, cells, c, spec, edge)


## 다각형 안 칸
static func poly_cells(pts: PackedVector2Array) -> Array:
	var lo := Vector2(INF, INF)
	var hi := -lo
	for p in pts:
		lo = lo.min(p)
		hi = hi.max(p)
	var out: Array = []
	for y in range(maxi(0, int(floor(lo.y))), mini(N, int(ceil(hi.y)) + 1)):
		for x in range(maxi(0, int(floor(lo.x))), mini(N, int(ceil(hi.x)) + 1)):
			if Geometry2D.is_point_in_polygon(Vector2(x + 0.5, y + 0.5), pts):
				out.append(Vector2i(x, y))
	return out


## 다각형(평면 — 법선 n)
static func poly(im: Image, pts: PackedVector2Array, c: Color, n := FACE, edge := true, spec := false) -> void:
	var cells := {}
	for p: Vector2i in poly_cells(pts):
		cells[p] = n
	_fill(im, cells, c, spec, edge)


## 모서리를 깎은 판(bevel): 가장자리 bw칸 안은 법선이 가장 가까운 변 쪽으로 기운다 — 위·왼쪽 변은 밝은 날, 아래·오른쪽은 그늘.
## 갑옷 판·방패·도끼 머리·망치 머리처럼 두께 있는 금속 판
static func bevel(im: Image, pts: PackedVector2Array, c: Color, bw := 1.6, spec := true, edge := false, face := FACE) -> void:
	var cells := {}
	for p: Vector2i in poly_cells(pts):
		var q := Vector2(p.x + 0.5, p.y + 0.5)
		var best := INF
		var out := Vector2.ZERO
		for i in pts.size():
			var a := pts[i]
			var b := pts[(i + 1) % pts.size()]
			var cp := Geometry2D.get_closest_point_to_segment(q, a, b)
			var d := q.distance_to(cp)
			if d < best:
				best = d
				out = (cp - q).normalized() if d > 0.01 else Vector2(b.y - a.y, a.x - b.x).normalized()
		var k := clampf(1.0 - best / bw, 0.0, 1.0)
		cells[p] = face.normalized().lerp(Vector3(out.x, out.y, 0.4).normalized(), k * 0.9)
	_fill(im, cells, c, spec, edge)


## 날 능선(ridge): a → b 능선을 경계로 한쪽은 빛을 받고 한쪽은 그늘(마름모 단면 칼날·창날·뿔)
static func ridge(im: Image, pts: PackedVector2Array, a: Vector2, b: Vector2, c: Color, spec := true, edge := false, tilt := 0.85) -> void:
	var d := (b - a).normalized()
	var perp := Vector2(-d.y, d.x)
	var cells := {}
	for p: Vector2i in poly_cells(pts):
		var q := Vector2(p.x + 0.5, p.y + 0.5) - a
		var side := q.dot(perp)
		var s := signf(side) if absf(side) > 0.35 else 0.0
		var n2 := perp * s * tilt
		cells[p] = Vector3(n2.x, n2.y, 1.0 - tilt * 0.4 * absf(s))
	_fill(im, cells, c, spec, edge)


## 굵기 w 선(색 그대로)
static func line(im: Image, a: Vector2, b: Vector2, c: Color, w := 1.0) -> void:
	var steps := int(ceil(a.distance_to(b) * 2.0)) + 1
	for i in steps + 1:
		var p := a.lerp(b, float(i) / float(steps))
		if w <= 1.0:
			_put(im, int(floor(p.x)), int(floor(p.y)), c)
		else:
			for dy in range(-1, 2):
				for dx in range(-1, 2):
					if Vector2(dx, dy).length() <= w * 0.5:
						_put(im, int(floor(p.x)) + dx, int(floor(p.y)) + dy, c)


## 굵은 막대(통 법선 — a에서 b로, 반지름 r)
static func rod(im: Image, a: Vector2, b: Vector2, r: float, c: Color, spec := false, edge := true) -> void:
	_fill(im, rod_cells(a, b, r), c, spec, edge)


static func rod_cells(a: Vector2, b: Vector2, r: float) -> Dictionary:
	var d := (b - a)
	var L := d.length()
	var cells := {}
	if L < 0.01:
		return cells
	var t := d / L
	var nrm := Vector2(-t.y, t.x)
	var lo := a.min(b) - Vector2(r + 1, r + 1)
	var hi := a.max(b) + Vector2(r + 1, r + 1)
	for y in range(int(lo.y), int(hi.y) + 1):
		for x in range(int(lo.x), int(hi.x) + 1):
			var p := Vector2(x + 0.5, y + 0.5) - a
			var along := p.dot(t)
			var side := p.dot(nrm)
			if along >= -0.2 and along <= L + 0.2 and absf(side) <= r:
				var u := side / r
				var n2 := nrm * u
				cells[Vector2i(x, y)] = Vector3(n2.x, n2.y, sqrt(maxf(0.0, 1.0 - u * u)))
	return cells


static func px(im: Image, x: int, y: int, c: Color) -> void:
	_put(im, x, y, c)


## 반짝임 점(금속·유리·보석 — 빛 쪽 한 칸 흰 + 큰 것은 십자 반투명)
static func glint(im: Image, x: int, y: int, big := false) -> void:
	_put(im, x, y, WARM)
	if big:
		for o: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
			_put(im, x + o.x, y + o.y, Color(WARM, 0.55))


## 칸 지우기(타원 구멍)
static func hole(im: Image, cx: float, cy: float, rx: float, ry: float) -> void:
	for p: Vector2i in ell_cells(cx, cy, rx, ry):
		if p.x >= 0 and p.y >= 0 and p.x < N and p.y < N:
			im.set_pixel(p.x, p.y, Color(0, 0, 0, 0))


## 바깥 외곽선: 빈 칸 중 옆에 그림이 있으면 그 그림 색의 아주 짙은 단(선택 외곽선 — 검정 한 색보다 부드럽게)
static func outline(im: Image) -> void:
	if look != "":
		Tone.outline(im, look)
		return
	var src := im.duplicate() as Image
	for y in N:
		for x in N:
			if src.get_pixel(x, y).a > 0.5:
				continue
			var nb := Color(0, 0, 0, 0)
			for o: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
				var q := Vector2i(x, y) + o
				if q.x >= 0 and q.y >= 0 and q.x < N and q.y < N and src.get_pixel(q.x, q.y).a > 0.5:
					nb = src.get_pixel(q.x, q.y)
					break
			if nb.a > 0.0:
				im.set_pixel(x, y, Color(nb.darkened(0.8).lerp(INK, 0.5), 1.0))


static func h(id: String, k := 0) -> int:
	return absi(hash(id + str(k)))


## 아이템 칸(장비 그림 갈래): weapon·shield·armor·head·hands·feet·cloak, 그 밖 ""
static func slot_of(id: String) -> String:
	match Eq.kind_of(id):
		"weapon":
			return "weapon"
		"armor":
			return "armor"
		"shield":
			return "shield"
	var s := str(RulesDB.get_entry("item", id).get("slot", ""))
	return s if s in ["head", "hands", "feet", "cloak"] else ""


## 아이템 id → 32×32 그림(외곽선 포함). 장비는 외형 데이터, 나머지는 종류 틀
static func paint_id(id: String) -> Image:
	var slot := slot_of(id)
	if slot != "":
		var lk := Cutout.item_look(id)
		if not lk.is_empty():
			var im := blank()
			if slot == "weapon":
				Weapon.weapon(im, lk)
			elif slot == "shield":
				Weapon.shield(im, lk)
			else:
				Wear.paint(im, lk, slot)
			outline(im)
			return im
	return paint(Eq.entry(id))


# ---------- 종류 틀 ----------

## 아이템 → 32×32 그림(외곽선 포함). 그릴 틀이 없으면 빈 그림 대신 자루.
static func paint(e: Dictionary) -> Image:
	var im := blank()
	var id := str(e.get("id", ""))
	var cat := str(e.get("category", ""))
	var slot := str(e.get("slot", ""))
	if slot == "ring":
		ring(im, e)
	elif slot == "amulet":
		amulet(im, e)
	elif id == "goodberry":
		Food.paint(im, e)
	elif cat == "potion":
		potion(im, e)
	elif cat == "scroll":
		scroll(im, e)
	elif cat == "food":
		Food.paint(im, e)
	elif cat == "currency":
		coins(im)
	elif cat == "tool":
		tool(im, id)
	elif cat == "gear":
		gear(im, id)
	elif id == "dawn_shard":
		sun_shard(im)
	else:
		Food.sack(im, Color("#7a6248"))
	outline(im)
	return im


## 물약: 병 모양(둥근·긴·네모·원뿔) = 이름·등급, 액체 색 = 효과
const POTION_COL := {"heal": "#a8383c", "acid": "#8aa040", "cold": "#7aa8c8", "fire": "#c8703a", "lightning": "#8a96d0",
	"necrotic": "#5a6a50", "poison": "#6a8a3a", "psychic": "#a066a0", "radiant": "#d4bc6c", "universal": "#b8bcc8",
	"giant": "#a07848", "bark": "#6e5a38", "hero": "#c8a040", "flying": "#9cbcd4", "invis": "#c0ccd4", "sleep": "#6a6aa8",
	"speed": "#d0a040", "feather": "#d0ccb8", "antidote": "#7aa880", "basilisk": "#8a8a5e", "remedial": "#c08080",
	"vault": "#9cc49c", "guile": "#8a7aa8", "vicious": "#8a3040", "vigil": "#9ca0d0"}


static func _potion_col(id: String) -> Color:
	for k: String in POTION_COL:
		if id.contains(k):
			return Color(POTION_COL[k])
	if id.contains("resistance"):
		return Color("#b0b0b8")
	return Color(POTION_COL["heal"]) if id.contains("heal") else Color("#8a7aa0")


## 물약(2026-12-12 2차 — 입체): 병 몸통 = 공·통·원뿔 법선, 둘레 1칸 = 두꺼운 유리, 속 = 액체(아래)·빈 유리(위, 어두운 속),
## 액체 = 빛 쪽 밝고 반대쪽 그늘 + 아래·오른쪽 반사광 띠, 수면 = 밝은 줄, 유리 왼쪽 위 = 흰 반달 빛 + 반짝임 점.
## 병 모양(둥근·큰·긴·네모·원뿔·장식) = 이름·등급, 액체 색 = 효과
static func potion(im: Image, e: Dictionary) -> void:
	var id := str(e.get("id", ""))
	var liq := _potion_col(id)
	var shape := "round"
	if id.begins_with("elixir"):
		shape = ["tall", "cone", "square"][h(id) % 3]
	elif id.contains("greater"):
		shape = "round_big"
	elif id.contains("superior"):
		shape = "square"
	elif id.contains("supreme"):
		shape = "ornate"
	elif not id.contains("healing"):
		shape = ["round", "tall", "cone"][h(id) % 3]
	flask(im, shape, liq)


const GLASS := Color("#9fb4c2")
const CORK := Color("#8a6440")
const BRASS := Color("#b0884a")


## 병 하나(물약·기름·산 병이 같이 쓴다). shape 위 참고
static func flask(im: Image, shape: String, liq: Color, cork := CORK) -> void:
	var body := {}
	var top := 12
	match shape:
		"round", "ornate":
			body = ell_cells(16, 20.5, 8.5, 8.5)
		"round_big":
			body = ell_cells(16, 20, 9.8, 9.5)
		"tall":
			for p: Vector2i in poly_cells(PackedVector2Array([Vector2(10, 13), Vector2(12, 10), Vector2(20, 10), Vector2(22, 13), Vector2(22, 29), Vector2(10, 29)])):
				var u := (p.x + 0.5 - 16.0) / 6.0
				body[p] = Vector3(u, -0.25 if p.y < 13 else 0.05, sqrt(maxf(0.05, 1.0 - u * u)))
			top = 10
		"square":
			for p: Vector2i in poly_cells(PackedVector2Array([Vector2(9, 14), Vector2(12, 11), Vector2(20, 11), Vector2(23, 14), Vector2(23, 29), Vector2(9, 29)])):
				var u := (p.x + 0.5 - 16.0) / 7.0
				body[p] = Vector3(signf(u) * clampf(absf(u) * 3.0 - 2.0, 0.0, 1.0) * 0.9, -0.4 if p.y < 14 else 0.0, 0.8)
			top = 11
		"cone":
			for p: Vector2i in poly_cells(PackedVector2Array([Vector2(13, 11), Vector2(19, 11), Vector2(26, 27), Vector2(25, 29), Vector2(7, 29), Vector2(6, 27)])):
				var hw := lerpf(3.0, 10.0, clampf((p.y + 0.5 - 11.0) / 17.0, 0.0, 1.0))
				var u := clampf((p.x + 0.5 - 16.0) / hw, -1.0, 1.0)
				body[p] = Vector3(u * 0.9, -0.3, sqrt(maxf(0.05, 1.0 - u * u)))
			top = 11
	var lo := 0
	for p: Vector2i in body:
		lo = maxi(lo, p.y)
	var level := int(lerpf(float(top), float(lo), 0.36 if shape != "cone" else 0.5))
	# 목 + 입술 + 마개
	var nx := 13
	rect(im, nx, top - 6, 6, 7, GLASS, "v", true)
	for y in range(top - 5, top):
		px(im, nx + 1, y, Color(WARM, 0.7))
	rect(im, nx - 1, top - 6, 8, 2, GLASS.lightened(0.1), "h", true)
	if shape == "ornate":
		cork = BRASS
	rect(im, nx, top - 10, 6, 5, cork, "v", shape == "ornate")
	ellipse(im, 16, top - 10, 3, 1.2, cork.lightened(0.2), 0.3, false, false)
	vessel(im, body, level, liq)
	if shape == "round_big" or shape == "ornate":
		rect(im, 11, top - 1, 10, 2, BRASS, "h", true)  # 놋 고리
	if shape == "ornate":
		ellipse(im, 16, 30, 6, 1.6, BRASS, 0.6, true)
		for x: int in [10, 22]:
			ellipse(im, x, 21, 1.6, 1.6, BRASS, 1.0, true)
	if shape == "square":
		rect(im, 11, 19, 10, 6, Color("#d8c8a0"), "f")  # 꼬리표
		line(im, Vector2(13, 21), Vector2(19, 21), Color("#8a7a5a"))
		line(im, Vector2(13, 23), Vector2(17, 23), Color("#8a7a5a"))


## 유리 그릇 칠하기(body = 칸 → 법선, level = 수면 y)
static func vessel(im: Image, body: Dictionary, level: int, liq: Color) -> void:
	var lr := ramp(liq)
	var gr := ramp(GLASS)
	var inside := GLASS.darkened(0.55).lerp(liq, 0.12).lerp(SHADE, 0.3)
	for p: Vector2i in body:
		var n: Vector3 = body[p]
		var d := light_of(n)
		var rim := false
		for o: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
			if not body.has(p + o):
				rim = true
		var col: Color
		if rim:
			col = gr[3] if d > 0.55 else (gr[2] if d > 0.1 else gr[1])
		elif look != "" and p.y > level:  # 새 명암: 빛이 액체를 지나 오른쪽 아래에 둥글게 모인다
			var g := Vector2(n.x - 0.3, n.y - 0.42).length()
			col = lr[3] if g < 0.3 else (lr[2] if g < 0.68 else (lr[2].lerp(lr[1], 0.55) if g < 1.0 else lr[1]))
		elif p.y > level:
			col = lr[3] if d > 0.72 else (lr[2] if d > 0.3 else lr[1])
			if n.x > 0.4 and n.y > 0.15:
				col = lr[2].lerp(lr[3], 0.4)  # 반사광(아래·오른쪽 둘레 안쪽)
		elif p.y == level:
			col = lr[3]  # 수면
		else:
			col = inside.lightened(0.18) if d > 0.6 else inside
		_put(im, p.x, p.y, col)
	# 흰 반달 빛(왼쪽 위 유리) + 반짝임
	for p: Vector2i in body:
		var n: Vector3 = body[p]
		if n.x < -0.42 and n.x > -0.78 and n.y < 0.2 and n.y > -0.7 and n.z > 0.2:
			_put(im, p.x, p.y, Color(WARM, 0.72))
	var best := Vector2i(-1, -1)
	var bd := -9.0
	for p: Vector2i in body:
		var n: Vector3 = body[p]
		var d := Vector2(n.x, n.y).dot(Vector2(-0.28, -0.5)) - Vector2(n.x, n.y).length() * 0.2
		if d > bd and p.y > level:
			bd = d
			best = p
	if best.x >= 0:
		glint(im, best.x + 1, best.y, false)


## 두루마리: 위아래 굴대 + 펼친 종이 + 봉인(학파 색 — ui_style.SCHOOL_COL을 바래게). 레벨이 높을수록 굴대 끝이 청동 → 금, 표지 천
static func scroll(im: Image, e: Dictionary) -> void:
	var sp := RulesDB.get_entry("spell", str(e.get("spell", "")))
	var lv := int(sp.get("level", 1))
	var sc: Color = S.SCHOOL_COL.get(str(sp.get("school", "")), Color("#b07060"))
	var seal := sc.lerp(Color(0.5, 0.48, 0.46), 0.35).darkened(0.25)
	var paper := Color("#d8c8a0")
	var cap := Color("#6a4a2e") if lv <= 2 else (Color("#9a7444") if lv <= 5 else Color("#c09a4e"))
	# 펼친 종이(가운데가 살짝 볼록 — 세로 통) + 글줄
	var cells := {}
	for y in range(8, 25):
		for x in range(8, 24):
			var u := (x + 0.5 - 16.0) / 8.0
			cells[Vector2i(x, y)] = Vector3(u * 0.6, 0.0, 1.0)
	_fill(im, cells, paper, false, true)
	for i in 4:
		line(im, Vector2(10, 11 + i * 3), Vector2(21 - (i % 2) * 4, 11 + i * 3), paper.darkened(0.5))
	if lv >= 6:  # 높은 레벨: 짙은 천 표지 띠
		rect(im, 8, 8, 16, 2, seal.darkened(0.2), "h")
	# 위·아래 말린 두루마리(굵은 통 + 반짝임) + 굴대 끝
	for y0: int in [3, 23]:
		rect(im, 6, y0, 20, 6, paper.darkened(0.06), "h", true)
		line(im, Vector2(7, y0 + 4), Vector2(24, y0 + 4), paper.darkened(0.35))
		for x: int in [3, 26]:
			rect(im, x, y0 + 1, 3, 4, cap, "h", true)
			px(im, x + 1, y0 + 2, ramp(cap)[4])
	# 끈 + 밀랍 봉인
	line(im, Vector2(18, 19), Vector2(21, 30), seal.darkened(0.15), 2.0)
	ellipse(im, 18, 19, 3.4, 3.4, seal, 1.0, true)
	ellipse(im, 18, 19, 1.8, 1.8, seal.darkened(0.25), 0.5, false, false)
	glint(im, 17, 18)


## 던지는 것·독·기름·화살
static func gear(im: Image, id: String) -> void:
	if id.contains("arrow"):
		arrow(im, id)
	elif id in ["caltrops"]:
		for i in 5:
			var cx := 9 + (i * 5) % 15
			var cy := 12 + (i * 7) % 12
			for d: Vector2 in [Vector2(0, -4), Vector2(3.5, 2), Vector2(-3.5, 2)]:
				line(im, Vector2(cx, cy), Vector2(cx, cy) + d, Color("#8a8e96"), 2.0)
			px(im, cx, cy, Color("#c8ccd2"))
	elif id == "ball_bearings":
		Food.sack(im, Color("#6e5a42"))
		for p: Vector2 in [Vector2(8, 26), Vector2(12, 28), Vector2(22, 27), Vector2(25, 24)]:
			ellipse(im, p.x, p.y, 2, 2, Color("#9aa0a8"), 1.0, true)
	elif id.contains("bomb") or id.contains("grenade") or id in ["flashblinder", "spiked_bulb"]:
		var col := Color("#5a5a5e")
		if id.contains("web"):
			col = Color("#b8b4a8")
		elif id.contains("slime"):
			col = Color("#6a8a3a")
		elif id.contains("smoke"):
			col = Color("#6a6a72")
		elif id.contains("flash"):
			col = Color("#c8b878")
		elif id.contains("spiked"):
			col = Color("#5e7048")
		ellipse(im, 15, 19, 9, 9, col, 1.0, true)
		rect(im, 13, 7, 6, 4, Color("#4a4440"), "v")
		line(im, Vector2(16, 7), Vector2(21, 3), Color("#a08a5a"))
		px(im, 22, 2, Color("#e0a050"))
		if id.contains("spiked") or id.contains("concussion"):
			for a in 6:
				var dv := Vector2.RIGHT.rotated(a * TAU / 6.0)
				line(im, Vector2(15, 19) + dv * 8.0, Vector2(15, 19) + dv * 11.0, col.darkened(0.3), 2.0)
	elif id in ["acid_vial", "holy_water", "alchemists_fire", "oil_flask", "grease_bottle"] or id.begins_with("oil_of") or id.contains("oil"):
		var c := {"acid_vial": "#8aa040", "holy_water": "#a8c4d8", "alchemists_fire": "#c8703a", "oil_flask": "#b08a3a", "grease_bottle": "#7a6a48"}
		var liq := Color(str(c.get(id, "#a8a070")))
		if id == "alchemists_fire":  # 심지 천 마개
			flask(im, "round", liq, Color("#c8b48a"))
			poly(im, PackedVector2Array([Vector2(14, 3), Vector2(18, 3), Vector2(22, 0), Vector2(17, 1)]), Color("#c8b48a"))
			glint(im, 22, 0)
		else:
			flask(im, "cone" if id == "acid_vial" else "round", liq)
		if id == "holy_water":
			line(im, Vector2(16, 18), Vector2(16, 26), Color("#f0e0b0"))
			line(im, Vector2(13, 21), Vector2(19, 21), Color("#f0e0b0"))
	elif id.contains("jelly") or id.contains("mucus") or id.contains("slime"):
		rect(im, 9, 10, 14, 18, Color(0.62, 0.7, 0.76), "v", true)
		rect(im, 10, 15, 12, 12, Color("#b08a3a") if id.contains("ochre") else Color("#7a9a5a"), "v", false, false)
		rect(im, 8, 7, 16, 4, Color("#6a5a48"), "h")
	else:  # 독: 긴 검은 병 + 해골 표
		flask(im, "tall", Color("#4a3e56") if id.contains("purple") else Color("#4e6a3a"), Color("#4a3a2e"))
		rect(im, 11, 18, 10, 8, Color("#d8ccb0"), "f")
		ellipse(im, 16, 21, 2.6, 2.2, Color("#efe6d0"), 0.6, false, false)
		px(im, 15, 21, INK)
		px(im, 17, 21, INK)
		line(im, Vector2(14, 24), Vector2(18, 24), Color("#6a5e4a"))


## 새벽 조각: 호박빛 해 조각 — 세로로 쪼개진 수정 한 덩이와 곁 조각
static func sun_shard(im: Image) -> void:
	poly(im, PackedVector2Array([Vector2(17, 3), Vector2(23, 13), Vector2(20, 28), Vector2(16, 26)]), Color("#b06a28"), Vector3(0.6, 0.2, 0.7))
	poly(im, PackedVector2Array([Vector2(17, 3), Vector2(16, 26), Vector2(12, 28), Vector2(9, 14)]), Color("#e0a040"), Vector3(-0.5, -0.4, 0.8), true, true)
	poly(im, PackedVector2Array([Vector2(8, 18), Vector2(11, 28), Vector2(6, 28), Vector2(5, 23)]), Color("#c88434"), Vector3(-0.3, -0.3, 0.9))
	line(im, Vector2(15, 9), Vector2(13, 20), Color("#f8e0a0"))
	glint(im, 14, 9, true)


## 화살: 대각선 자루 + 촉(원소 색) + 깃
static func arrow(im: Image, id: String) -> void:
	var head := Color("#9aa0a8")
	for k: String in ["acid:#8aa040", "fire:#c8703a", "ice:#9cc4dc", "lightning:#8a96d0", "darkness:#4a4058", "thunder:#7a8aa8",
			"arcane:#a88ad0", "sorrow:#6a7a8a", "slaying:#b8964a", "many:#b0a070", "smoke:#6a6a72"]:
		if id.contains(k.get_slice(":", 0)):
			head = Color(k.get_slice(":", 1))
	rod(im, Vector2(5, 27), Vector2(24, 8), 1.0, Color("#7a5a3a"))
	poly(im, PackedVector2Array([Vector2(22, 6), Vector2(29, 3), Vector2(26, 10)]), head, Vector3(-0.3, -0.3, 1))
	poly(im, PackedVector2Array([Vector2(4, 24), Vector2(8, 24), Vector2(5, 29), Vector2(2, 29)]), Color("#c8b8a0"))
	poly(im, PackedVector2Array([Vector2(7, 21), Vector2(11, 23), Vector2(8, 27)]), Color("#a89880"))
	if id.contains("barbed") or id.contains("piercing"):
		line(im, Vector2(21, 9), Vector2(20, 6), head.darkened(0.3))


static func tool(im: Image, id: String) -> void:
	if id == "thieves_tools":  # 가죽 말이 위 자물쇠 따개
		rect(im, 4, 14, 24, 12, Color("#6e4a2e"), "h")
		for i in 5:
			rod(im, Vector2(7 + i * 4, 21), Vector2(8 + i * 4, 6 + (i % 2) * 2), 0.8, Color("#9aa0a8"), true)
		rect(im, 4, 19, 24, 2, Color("#4a3220"), "h")
	else:  # 함정 해체 도구: 작은 상자 + 걸쇠
		rect(im, 5, 11, 22, 16, Color("#6a5038"), "f")
		rect(im, 5, 9, 22, 4, Color("#7a5e42"), "h")
		rect(im, 14, 15, 4, 4, Color("#9a7a48"), "f", true)
		line(im, Vector2(9, 9), Vector2(9, 26), Color("#4a3624"))
		line(im, Vector2(22, 9), Vector2(22, 26), Color("#4a3624"))


static func coins(im: Image) -> void:
	var g := Color("#c09a48")
	for i in 4:
		ellipse(im, 12, 25 - i * 3, 8, 3, g, 0.6, true)
	ellipse(im, 22, 25, 6, 2.5, g, 0.6, true)
	ellipse(im, 21, 14, 6, 6, g, 0.7, true)
	px(im, 21, 14, g.darkened(0.4))


## 반지: 띠(등급 = 쇠 → 은 → 금 → 짙은 금 → 흰 금) + 보석(주제 색)
const RING_METAL := {"common": "#8a8e96", "uncommon": "#b4bac2", "rare": "#c09a48", "very_rare": "#a8803a", "legendary": "#d8c890"}


static func ring(im: Image, e: Dictionary) -> void:
	var id := str(e.get("id", ""))
	var metal := Color(str(RING_METAL.get(str(e.get("rarity", "uncommon")), "#b4bac2")))
	var th := GearForm.theme_of(id, str(e.get("name", {}).get("en", "")) if e.get("name") is Dictionary else "")
	var gem := Color(str(GearForm.THEME_COL.get(th, "#7a9ab8"))).darkened(0.1)
	ellipse(im, 16, 20, 10, 8, metal, 1.0, true)
	ellipse(im, 16, 20.5, 6.5, 4.5, Color(0, 0, 0, 0), 1.0, false, false)
	for y in N:  # 안쪽 구멍 지우기
		for x in N:
			var u := (x + 0.5 - 16.0) / 6.5
			var v := (y + 0.5 - 20.5) / 4.5
			if u * u + v * v <= 1.0:
				im.set_pixel(x, y, Color(0, 0, 0, 0))
	var big := str(e.get("rarity", "")) in ["very_rare", "legendary"]
	if big:  # 받침 발톱
		poly(im, PackedVector2Array([Vector2(10, 12), Vector2(22, 12), Vector2(19, 16), Vector2(13, 16)]), metal.darkened(0.15))
	ellipse(im, 16, 10, 4.5 if big else 3.5, 4.0 if big else 3.0, gem, 1.0, true)
	px(im, 15, 9, Color(1, 1, 1, 0.8))


## 목걸이: V자 사슬 + 펜던트(둥근·물방울·네모 — 이름 해시) + 보석
static func amulet(im: Image, e: Dictionary) -> void:
	var id := str(e.get("id", ""))
	var metal := Color(str(RING_METAL.get(str(e.get("rarity", "uncommon")), "#b4bac2")))
	var th := GearForm.theme_of(id, str(e.get("name", {}).get("en", "")) if e.get("name") is Dictionary else "")
	var gem := Color(str(GearForm.THEME_COL.get(th, "#7a9ab8"))).darkened(0.1)
	for i in 12:  # 사슬 고리
		var t := float(i) / 11.0
		var pL := Vector2(4, 3).lerp(Vector2(14, 17), t)
		var pR := Vector2(28, 3).lerp(Vector2(18, 17), t)
		px(im, int(pL.x), int(pL.y), metal.darkened(0.2 if i % 2 else 0.0))
		px(im, int(pR.x), int(pR.y), metal.darkened(0.2 if i % 2 else 0.0))
	match h(id) % 3:
		0:
			ellipse(im, 16, 23, 7, 7, metal, 1.0, true)
		1:
			poly(im, PackedVector2Array([Vector2(16, 15), Vector2(23, 23), Vector2(16, 31), Vector2(9, 23)]), metal)
		2:
			ellipse(im, 16, 24, 6, 7, metal, 1.0, true)
			poly(im, PackedVector2Array([Vector2(12, 19), Vector2(16, 14), Vector2(20, 19)]), metal)
	ellipse(im, 16, 23, 3.5, 3.5, gem, 1.0, true)
	px(im, 15, 22, Color(1, 1, 1, 0.8))

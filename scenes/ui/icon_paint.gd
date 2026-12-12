extends RefCounted
## 아이템 도트 아이콘 그리기(2026-12-12 — 32×32): 3D 외형이 없는 아이템(물약·두루마리·던지는 것·독·화살·도구·금화·반지·목걸이·음식)을
## 종류 틀 + 이름 낱말·주제·등급 변형으로 직접 찍는다. 장비(무기·갑옷·방패·머리·손·발·망토)는 인형 부품으로 굽는다(scenes/battle/doll_icon.gd).
## 빛은 왼쪽 위 — 도형마다 법선(공·통·평면)으로 5단 색 계단, 도형 테두리는 짙은 단(부품 경계), 마지막에 바깥 외곽선(outline).
## 색은 채도를 낮춘 해질녘 톤(쨍한 원색 금지 — ART_DIRECTION 4절 2026-12-12).

const Food := preload("res://scenes/ui/icon_food.gd")
const GearForm := preload("res://scripts/rules/gear_form.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const N := 32
const LIGHT := Vector3(-0.55, -0.62, 0.56)
const INK := Color("#160f14")


static func blank() -> Image:
	var im := Image.create(N, N, false, Image.FORMAT_RGBA8)
	im.fill(Color(0, 0, 0, 0))
	return im


## 색 계단(어두움 → 밝음): 그늘은 차갑게, 밝은 쪽은 따뜻하게
static func ramp(c: Color) -> Array:
	return [c.darkened(0.58).lerp(Color("#241e36"), 0.3), c.darkened(0.3).lerp(Color("#30304a"), 0.12), c,
		c.lightened(0.24).lerp(Color("#fff0d4"), 0.1), c.lightened(0.55).lerp(Color("#fffaf0"), 0.3)]


static func tone(n: Vector3, c: Color, spec := false) -> Color:
	var d := n.normalized().dot(LIGHT.normalized())
	var r := ramp(c)
	var i := 0 if d < -0.12 else (1 if d < 0.28 else (2 if d < 0.62 else (3 if d < 0.9 or not spec else 4)))
	return r[i]


static func _put(im: Image, x: int, y: int, c: Color) -> void:
	if x >= 0 and y >= 0 and x < N and y < N:
		if c.a >= 0.99:
			im.set_pixel(x, y, c)
		else:
			im.set_pixel(x, y, im.get_pixel(x, y).blend(c))


## 칠할 칸 모음(dict Vector2i → 법선)에 색을 입힌다. edge = 도형 둘레를 짙은 단으로
static func _fill(im: Image, cells: Dictionary, c: Color, spec := false, edge := true) -> void:
	var r := ramp(c)
	for p: Vector2i in cells:
		var col := tone(cells[p], c, spec)
		if edge:
			for o: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
				if not cells.has(p + o):
					col = r[0] if (o.x > 0 or o.y > 0) else r[1]
					break
		_put(im, p.x, p.y, Color(col, c.a))


## 타원(공 법선 — flat 0 = 평면 ~ 1 = 공)
static func ellipse(im: Image, cx: float, cy: float, rx: float, ry: float, c: Color, flat := 1.0, spec := false, edge := true) -> void:
	var cells := {}
	for y in range(int(floor(cy - ry)) - 1, int(ceil(cy + ry)) + 1):
		for x in range(int(floor(cx - rx)) - 1, int(ceil(cx + rx)) + 1):
			var u := (x + 0.5 - cx) / rx
			var v := (y + 0.5 - cy) / ry
			var q := u * u + v * v
			if q <= 1.0:
				cells[Vector2i(x, y)] = Vector3(u * flat, v * flat, sqrt(1.0 - q) + (1.0 - flat))
	_fill(im, cells, c, spec, edge)


## 네모(axis "h" = 가로 통 — 위아래로 둥근 법선, "v" = 세로 통, "f" = 평면)
static func rect(im: Image, x0: int, y0: int, w: int, h: int, c: Color, axis := "f", spec := false, edge := true) -> void:
	var cells := {}
	for y in range(y0, y0 + h):
		for x in range(x0, x0 + w):
			var u := ((x + 0.5 - x0) / w - 0.5) * 2.0
			var v := ((y + 0.5 - y0) / h - 0.5) * 2.0
			var n := Vector3(-0.2, -0.25, 1.0)
			if axis == "h":
				n = Vector3(-0.15, v, sqrt(maxf(0.0, 1.0 - v * v)))
			elif axis == "v":
				n = Vector3(u, -0.15, sqrt(maxf(0.0, 1.0 - u * u)))
			cells[Vector2i(x, y)] = n
	_fill(im, cells, c, spec, edge)


## 다각형(평면 — 법선 n)
static func poly(im: Image, pts: PackedVector2Array, c: Color, n := Vector3(-0.2, -0.25, 1.0), edge := true) -> void:
	var lo := Vector2(INF, INF)
	var hi := -lo
	for p in pts:
		lo = lo.min(p)
		hi = hi.max(p)
	var cells := {}
	for y in range(int(floor(lo.y)), int(ceil(hi.y)) + 1):
		for x in range(int(floor(lo.x)), int(ceil(hi.x)) + 1):
			if Geometry2D.is_point_in_polygon(Vector2(x + 0.5, y + 0.5), pts):
				cells[Vector2i(x, y)] = n
	_fill(im, cells, c, false, edge)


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
static func rod(im: Image, a: Vector2, b: Vector2, r: float, c: Color, spec := false) -> void:
	var d := (b - a)
	var L := d.length()
	if L < 0.01:
		return
	var t := d / L
	var nrm := Vector2(-t.y, t.x)
	var cells := {}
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
	_fill(im, cells, c, spec, true)


static func px(im: Image, x: int, y: int, c: Color) -> void:
	_put(im, x, y, c)


## 바깥 외곽선: 빈 칸 중 옆에 그림이 있으면 그 그림 색의 아주 짙은 단(선택 외곽선 — 검정 한 색보다 부드럽게)
static func outline(im: Image) -> void:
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
				im.set_pixel(x, y, Color(nb.darkened(0.78).lerp(INK, 0.45), 1.0))


static func h(id: String, k := 0) -> int:
	return absi(hash(id + str(k)))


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


static func potion(im: Image, e: Dictionary) -> void:
	var id := str(e.get("id", ""))
	var liq := _potion_col(id)
	var glass := Color(0.62, 0.7, 0.76, 1.0)
	var cork := Color("#7a5a3a")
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
	match shape:
		"round", "round_big":
			var r := 8.0 if shape == "round" else 9.5
			rect(im, 13, 6, 6, 6, glass, "v")
			ellipse(im, 16, 20, r, r, glass, 1.0, true)
			ellipse(im, 16, 21.5, r - 1.5, r - 3.0, liq, 1.0, true, false)
			rect(im, 12, 3, 8, 4, cork, "h")
			if shape == "round_big":
				rect(im, 12, 10, 8, 2, Color("#9a7a48"), "h", true)  # 놋 고리
		"tall":
			rect(im, 13, 4, 6, 5, glass, "v")
			rect(im, 10, 9, 12, 20, glass, "v", true)
			rect(im, 11, 14, 10, 14, liq, "v", true, false)
			rect(im, 12, 2, 8, 3, cork, "h")
		"square":
			rect(im, 13, 5, 6, 4, glass, "v")
			poly(im, PackedVector2Array([Vector2(9, 12), Vector2(13, 8.5), Vector2(19, 8.5), Vector2(23, 12)]), glass)
			rect(im, 9, 12, 14, 17, glass, "f")
			rect(im, 10, 15, 12, 13, liq, "f", false, false)
			rect(im, 12, 2, 8, 4, cork, "h")
			rect(im, 11, 18, 10, 5, Color("#d8c8a0"), "f")  # 꼬리표
		"cone":
			rect(im, 13, 4, 6, 7, glass, "v")
			poly(im, PackedVector2Array([Vector2(13, 10), Vector2(19, 10), Vector2(26, 29), Vector2(6, 29)]), glass, Vector3(-0.1, -0.2, 1))
			poly(im, PackedVector2Array([Vector2(10.5, 18), Vector2(21.5, 18), Vector2(25, 28), Vector2(7, 28)]), liq, Vector3(-0.15, -0.2, 1), false)
			rect(im, 12, 2, 8, 3, cork, "h")
		"ornate":
			rect(im, 13, 5, 6, 5, glass, "v")
			ellipse(im, 16, 20, 9, 9, glass, 1.0, true)
			ellipse(im, 16, 21, 7.5, 6.5, liq, 1.0, true, false)
			rect(im, 11, 2, 10, 4, Color("#b8964a"), "h", true)  # 금 마개
			rect(im, 9, 10, 14, 2, Color("#b8964a"), "h", true)
			ellipse(im, 16, 30, 5, 1.5, Color("#b8964a"), 0.6)
	# 유리 반짝임
	px(im, 11, 15, Color(1, 1, 1, 0.85))
	px(im, 11, 16, Color(1, 1, 1, 0.55))


## 두루마리: 위아래 굴대 + 펼친 종이 + 봉인(학파 색 — ui_style.SCHOOL_COL을 바래게). 레벨이 높을수록 굴대 끝이 청동 → 금, 표지 천
static func scroll(im: Image, e: Dictionary) -> void:
	var sp := RulesDB.get_entry("spell", str(e.get("spell", "")))
	var lv := int(sp.get("level", 1))
	var sc: Color = S.SCHOOL_COL.get(str(sp.get("school", "")), Color("#b07060"))
	var seal := sc.lerp(Color(0.5, 0.48, 0.46), 0.4).darkened(0.32)
	var paper := Color("#d4c49c")
	var cap := Color("#6a4a2e") if lv <= 2 else (Color("#9a7444") if lv <= 5 else Color("#b8964a"))
	rect(im, 9, 7, 14, 18, paper, "f")
	for i in 4:  # 글줄
		line(im, Vector2(11, 11 + i * 3), Vector2(20 - (i % 2) * 3, 11 + i * 3), paper.darkened(0.45))
	if lv >= 6:  # 높은 레벨: 짙은 천 표지 띠
		rect(im, 9, 7, 14, 3, seal.darkened(0.25), "h")
	rect(im, 7, 4, 18, 4, paper.darkened(0.08), "h")
	rect(im, 7, 24, 18, 4, paper.darkened(0.08), "h")
	for x: int in [5, 25]:
		rect(im, x, 4, 2, 4, cap, "h", true)
		rect(im, x, 24, 2, 4, cap, "h", true)
	# 끈 + 밀랍 봉인
	line(im, Vector2(16, 20), Vector2(14, 29), seal.darkened(0.2), 2.0)
	ellipse(im, 16, 20, 3.2, 3.2, seal, 1.0, true)
	px(im, 16, 20, seal.darkened(0.45))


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
		var glass := Color(0.62, 0.7, 0.76)
		ellipse(im, 16, 20, 8, 8, glass, 1.0, true)
		ellipse(im, 16, 21.5, 6.5, 5.5, liq, 1.0, true, false)
		rect(im, 13, 6, 6, 7, glass, "v")
		if id == "alchemists_fire":  # 심지 천
			poly(im, PackedVector2Array([Vector2(13, 6), Vector2(19, 6), Vector2(21, 1), Vector2(15, 3)]), Color("#c8b48a"))
		else:
			rect(im, 12, 3, 8, 4, Color("#7a5a3a"), "h")
		if id == "holy_water":
			line(im, Vector2(16, 17), Vector2(16, 25), Color("#f0e0b0"))
			line(im, Vector2(13, 20), Vector2(19, 20), Color("#f0e0b0"))
		px(im, 11, 16, Color(1, 1, 1, 0.8))
	elif id.contains("jelly") or id.contains("mucus") or id.contains("slime"):
		rect(im, 9, 10, 14, 18, Color(0.62, 0.7, 0.76), "v", true)
		rect(im, 10, 15, 12, 12, Color("#b08a3a") if id.contains("ochre") else Color("#7a9a5a"), "v", false, false)
		rect(im, 8, 7, 16, 4, Color("#6a5a48"), "h")
	else:  # 독: 작은 검은 병 + 해골 표
		rect(im, 13, 5, 6, 5, Color("#3e4448"), "v")
		ellipse(im, 16, 20, 8, 9, Color("#3e4a3e") if not id.contains("purple") else Color("#4a3e56"), 1.0, true)
		rect(im, 12, 2, 8, 4, Color("#5a4a3a"), "h")
		ellipse(im, 16, 19, 3, 3, Color("#d8ccb0"), 0.8)
		px(im, 15, 19, INK)
		px(im, 17, 19, INK)
		line(im, Vector2(14, 23), Vector2(18, 23), Color("#d8ccb0"))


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


## 손 장비(2026-12-12 — 인형 손은 32칸에서 덩어리로 보여 2D로): 외형 데이터(모양 gloves·gauntlets·bracers·wraps, 색, 형태 cuff·knuckle·trim·accent)로
## 손등 쪽에서 본 손(손바닥 + 손가락 넷 + 엄지 + 손목 깃)을 그린다
static func hands(look: Dictionary) -> Image:
	var im := blank()
	var hs := str(look.get("shape", "gloves"))
	var form: Dictionary = look.get("form", {})
	var metal := hs == "gauntlets" or str(look.get("material", "")) in ["mat_steel", "mat_plate", "mat_chain"]
	var c := Color(str(look.get("color", "#4a3424")))
	if hs == "gloves" and not look.has("color"):
		c = Color("#5a4030")
	var trim := Color(str(form.get("trim", ""))) if form.has("trim") else c.darkened(0.3)
	if hs == "bracers":
		rect(im, 9, 4, 14, 24, c, "v", metal)
		for y: int in [8, 22]:
			rect(im, 9, y, 14, 2, trim, "v", true)
		for p: Vector2i in [Vector2i(12, 15), Vector2i(16, 13), Vector2i(20, 15)]:
			px(im, p.x, p.y, c.lightened(0.45))
	else:
		var cuff_w := 9 if form.has("cuff") else 6
		poly(im, PackedVector2Array([Vector2(16 - cuff_w, 30), Vector2(16 + cuff_w, 30), Vector2(21, 23), Vector2(11, 23)]), c.darkened(0.12), Vector3(-0.2, 0.2, 1))
		rect(im, 16 - cuff_w, 28, cuff_w * 2, 2, trim, "h", true)
		rect(im, 10, 13, 12, 11, c, "v", metal)  # 손바닥(손등)
		for i in 4:  # 손가락: 가운데가 길게
			var fh: int = [7, 9, 8, 6][i]
			rect(im, 10 + i * 3, 13 - fh, 3, fh + 1, c.lightened(0.05) if i % 2 == 0 else c, "v", metal)
		rod(im, Vector2(10.5, 20), Vector2(5.5, 13.5), 1.6, c, metal)  # 엄지
		if metal:  # 건틀릿: 손가락 마디 판·손등 판
			for y: int in [8, 11]:
				line(im, Vector2(10, y), Vector2(21, y), c.darkened(0.45))
			rect(im, 11, 15, 10, 5, c.lightened(0.15), "h", true)
		if hs == "wraps":
			for i in 4:
				line(im, Vector2(10, 14 + i * 3), Vector2(21, 16 + i * 3), c.darkened(0.3))
		match str(form.get("knuckle", "")):
			"spikes":
				for i in 3:
					poly(im, PackedVector2Array([Vector2(11 + i * 4, 13), Vector2(13 + i * 4, 13), Vector2(12 + i * 4, 8)]), Color("#a8acb4"))
			"claws":
				for i in 4:
					line(im, Vector2(11 + i * 3, 6 - [0, 2, 1, -1][i]), Vector2(12 + i * 3, 0 - [0, 2, 1, -1][i] + 1), Color("#2a2228"), 1.0)
		if int(form.get("rank", 0)) >= 3:
			ellipse(im, 16, 17.5, 2, 2, Color(str(form.get("accent", "#d8e0ea"))).darkened(0.15), 1.0, true)
	outline(im)
	return im

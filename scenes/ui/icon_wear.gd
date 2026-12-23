extends RefCounted
## 입는 장비 도트 아이콘(2026-12-12 2차 — 32×32, icon_paint.gd에서 부름): 갑옷·머리·손·발·망토를 외형 데이터(바탕 갑옷 base·family·색·form 부품)로 2D로 찍는다.
## 갑옷 = 온몸 대신 가슴·어깨 반신 확대(목 구멍 + 어깨 + 몸통 + 허리띠 + 아랫자락) — 바탕 갑옷마다 재질 무늬(판·사슬·비늘·띠·가죽·누빔·털)와
## 부품(어깨 겹판·높은 깃·털 깃·가슴 능선·문장·갈비·등 망토·깃발·날개·가시·허리 판·앞자락)이 보이게.
## 머리 = 앞모습(투구 돔 + 볼 가리개 + 콧대·얼굴 가리개, 통 투구, 두건, 챙 모자, 관·머리띠, 가면), 발 = 옆모습 한 켤레, 망토 = 걸린 앞모습.

const P := preload("res://scenes/ui/icon_paint.gd")
const IRON := Color("#7c766e")
const BONE := Color("#d8ccb0")
const FUR := Color("#b8a488")
const BELT := Color("#4a3226")

## 바탕 갑옷 → 2D 생김새: mat = 몸통 무늬, pauld = 어깨(0 없음·1 작은 판·2 겹판·3 큰 겹판), gorget = 쇠 깃, lames = 배 띠 수, sleeve = 소매 색 쪽
const LOOK := {
	"plate_armor": {"mat": "plate", "pauld": 3, "gorget": true, "lames": 3, "tasset": "plates"},
	"splint_armor": {"mat": "bands", "pauld": 2, "gorget": true, "lames": 0, "tasset": "plates"},
	"half_plate_armor": {"mat": "plate", "pauld": 2, "gorget": true, "lames": 1, "under": "cloth"},
	"breastplate": {"mat": "plate", "pauld": 0, "lames": 1, "under": "cloth"},
	"chain_mail": {"mat": "chain", "pauld": 1, "coif": true, "tasset": "chain"},
	"ring_mail": {"mat": "rings", "pauld": 1, "tasset": "chain"},
	"scale_mail": {"mat": "scale", "pauld": 1, "tasset": "chain"},
	"chain_shirt": {"mat": "chain", "pauld": 0, "coif": true},
	"hide_armor": {"mat": "hide", "pauld": 0, "fur": true},
	"leather_armor": {"mat": "leather", "pauld": 1},
	"studded_leather_armor": {"mat": "studs", "pauld": 1},
	"padded_armor": {"mat": "quilt", "pauld": 0},
}


static func paint(im: Image, look: Dictionary, slot: String) -> void:
	match slot:
		"armor":
			armor(im, look)
		"head":
			head(im, look)
		"hands":
			hands(im, look)
		"feet":
			feet(im, look)
		"cloak":
			cloak(im, look)


static func _form(look: Dictionary) -> Dictionary:
	return look.get("form", {})


static func _trim(look: Dictionary, def: Color) -> Color:
	var f := _form(look)
	return Color(str(f["trim"])) if f.has("trim") else def


static func _acc(look: Dictionary) -> Color:
	return Color(str(_form(look).get("accent", "#d8e0ea"))).darkened(0.1)


# ---------- 갑옷 ----------

## 몸통 칸(통 법선 — 가운데가 앞으로 나온 가슴, 위는 어깨 쪽으로 기움)
static func _torso_cells(pts: PackedVector2Array, round := 1.0) -> Dictionary:
	var cells := {}
	for p: Vector2i in P.poly_cells(pts):
		var u := clampf((p.x + 0.5 - 16.0) / 10.5, -1.0, 1.0)
		var v := clampf((p.y + 0.5 - 6.0) / 6.0, 0.0, 1.0)
		cells[p] = Vector3(u * 0.95 * round, -0.45 * (1.0 - v) - 0.08, sqrt(maxf(0.05, 1.0 - u * u)))
	return cells


static func armor(im: Image, look: Dictionary) -> void:
	var f := _form(look)
	var base := str(f.get("base", "leather_armor"))
	var lk: Dictionary = LOOK.get(base, LOOK["leather_armor"])
	var c := Color(str(look.get("color", "#6e4a2e")))
	var trim := _trim(look, c.darkened(0.3))
	var acc := _acc(look)
	var robe := base == "padded_armor" and str(look.get("item", "")).contains("robe")
	var mat := str(lk["mat"])
	var metal := mat in ["plate", "bands", "chain", "rings", "scale"]
	# 1) 등 뒤(망토·깃발·날개·가시)
	_back(im, str(f.get("back", "")), c, acc, trim)
	# 2) 몸통
	var body := PackedVector2Array([Vector2(10, 3.5), Vector2(22, 3.5), Vector2(27, 7.5), Vector2(25.5, 26), Vector2(6.5, 26), Vector2(5, 7.5)])
	if robe:
		body = PackedVector2Array([Vector2(10, 3.5), Vector2(22, 3.5), Vector2(27, 7.5), Vector2(26.5, 30), Vector2(5.5, 30), Vector2(5, 7.5)])
	var under := str(lk.get("under", ""))
	if under == "cloth":  # 가슴판 밑 누빔옷(어깨·소매)
		P._fill(im, _torso_cells(PackedVector2Array([Vector2(4, 8), Vector2(9, 4), Vector2(23, 4), Vector2(28, 8), Vector2(29, 17), Vector2(3, 17)])), Color("#6b5a48"), false, true)
	_body(im, _torso_cells(body, 0.9 if metal else 0.7), c, mat, robe)
	if mat == "plate":  # 가슴 능선 + 배 띠
		P.line(im, Vector2(16, 6), Vector2(16, 19), P.ramp(c)[4])
		P.line(im, Vector2(17, 7), Vector2(17, 19), P.ramp(c)[1])
		for i in int(lk.get("lames", 0)):
			var y := 21 + i * 2 - int(lk.get("lames", 0)) + 1
			P.line(im, Vector2(7, y), Vector2(25, y), P.ramp(c)[0])
			P.line(im, Vector2(7, y + 1), Vector2(25, y + 1), P.ramp(c)[3])
	# 3) 허리띠 + 아랫자락
	if not robe:
		_tasset(im, str(f.get("tasset", lk.get("tasset", ""))), c, trim, acc, metal)
		P.rect(im, 6, 24, 20, 3, BELT, "h")
		P.bevel(im, PackedVector2Array([Vector2(14, 23.5), Vector2(18, 23.5), Vector2(18, 27.5), Vector2(14, 27.5)]), trim if f.has("trim") else IRON, 1.0)
	else:  # 두루마기: 앞섶 + 띠
		P.line(im, Vector2(12, 5), Vector2(17, 21), trim)
		P.line(im, Vector2(20, 5), Vector2(17, 21), trim.darkened(0.2))
		P.line(im, Vector2(17, 21), Vector2(17, 29), c.darkened(0.45))
		P.rect(im, 6, 19, 20, 3, acc.darkened(0.35), "h")
	# 4) 가슴(능선·문장·갈비)
	match str(f.get("chest", "")):
		"emblem":
			P.ellipse(im, 16, 13, 3.4, 3.4, trim if f.has("trim") else acc, 1.0, true)
			P.ellipse(im, 16, 13, 1.8, 1.8, acc, 1.0, true, false)
			P.glint(im, 15, 12)
		"ribs":
			for i in 3:
				for sg: float in [-1.0, 1.0]:
					P.line(im, Vector2(16 + sg, 10 + i * 3), Vector2(16 + sg * 7, 12 + i * 3), BONE)
		"ridge":
			P.line(im, Vector2(16, 5), Vector2(16, 22), trim)
	if mat == "studs":
		for p: Vector2i in [Vector2i(9, 11), Vector2i(12, 13), Vector2i(20, 13), Vector2i(23, 11), Vector2i(9, 18), Vector2i(12, 20), Vector2i(20, 20), Vector2i(23, 18)]:
			P.px(im, p.x, p.y, Color("#c8ccd2"))
			P.px(im, p.x + 1, p.y + 1, Color("#3a3438"))
	# 5) 목 구멍 + 깃
	var collar := str(f.get("collar", ""))
	if lk.get("coif", false):
		P.ellipse(im, 16, 4.5, 7.5, 3.5, c.darkened(0.05), 1.0)
		_chain(im, P.ell_cells(16, 4.5, 7.5, 3.5), c)
	if lk.get("fur", false) or collar == "fur":
		for i in 9:
			var x := 6.0 + i * 2.5
			P.ellipse(im, x, 5.5 + absf(x - 16.0) * 0.18, 2.6, 2.4, FUR.lerp(c, 0.25), 1.0)
	if lk.get("gorget", false) or collar == "high":
		P.bevel(im, PackedVector2Array([Vector2(9, 1.5), Vector2(23, 1.5), Vector2(24, 6), Vector2(8, 6)]), trim if collar == "high" else c, 1.2)
	P.ellipse(im, 16, 3.5, 4.2, 1.8, Color("#1e1820"), 0.0, false, false)  # 목 구멍(빈 갑옷 속)
	# 6) 어깨
	var pk := str(f.get("pauldron", ""))
	var pl := int(lk.get("pauld", 0))
	if pk == "" and pl > 0:
		pk = "layered" if pl >= 2 else "pad"
	if robe and pk == "":
		pk = "sleeve"
	_pauldron(im, pk, pl, c, trim, acc, metal or pk in ["spiked", "winged", "round_big", "layered"], f.has("trim"))


## 몸통 칠하기 + 재질 무늬
static func _body(im: Image, cells: Dictionary, c: Color, mat: String, robe: bool) -> void:
	P._fill(im, cells, c, mat in ["plate", "bands", "scale"], true)
	var r := P.ramp(c)
	match mat:
		"chain", "rings":
			_chain(im, cells, c, mat == "rings")
		"scale":
			for p: Vector2i in cells:
				var row := int(p.y / 3)
				var x := p.x + (2 if row % 2 else 0)
				if p.y % 3 == 2 or x % 4 == 0:
					P.px(im, p.x, p.y, r[0] if p.y % 3 == 2 else r[1])
				elif p.y % 3 == 0 and x % 4 == 1:
					P.px(im, p.x, p.y, r[4])
		"bands":
			for p: Vector2i in cells:
				if p.y < 7:
					continue
				var k := (p.x - 4) % 4
				if k == 0:
					P.px(im, p.x, p.y, r[0])
				elif k == 1 and p.y % 5 != 0:
					P.px(im, p.x, p.y, r[3])
				if p.y % 6 == 0 and k == 2:
					P.px(im, p.x, p.y, Color("#c8ccd2"))  # 못
		"quilt":
			if not robe:
				for p: Vector2i in cells:
					if (p.x + p.y) % 5 == 0 or (p.x - p.y + 40) % 5 == 0:
						P.px(im, p.x, p.y, r[1])
		"leather", "studs":
			for p: Vector2i in cells:  # 가운데 박음질 줄 + 가슴 판 경계
				if (p.x == 11 or p.x == 21) and p.y > 7 and p.y % 2 == 0:
					P.px(im, p.x, p.y, r[3])
				if p.y == 17 and p.x % 2 == 0:
					P.px(im, p.x, p.y, r[0])
		"hide":
			for p: Vector2i in cells:  # 기운 가죽 조각 + 끈
				var h := (p.x * 7 + p.y * 13) % 23
				if h == 0:
					P.px(im, p.x, p.y, r[3])
				elif h == 5:
					P.px(im, p.x, p.y, r[1])
			for y in range(9, 23, 3):
				P.line(im, Vector2(15, y), Vector2(17, y + 1), Color("#c0a880"))


## 사슬 무늬(고리 = 밝은 점 + 그늘 점)
static func _chain(im: Image, cells: Dictionary, c: Color, rings := false) -> void:
	var r := P.ramp(c)
	for p: Vector2i in cells:
		var odd := (p.y % 2) == 1
		var k := (p.x + (1 if odd else 0)) % 2
		if rings:
			if p.y % 3 == 0 and p.x % 3 == 1:
				P.px(im, p.x, p.y, r[4])
			elif p.y % 3 == 1 and p.x % 3 == 1:
				P.px(im, p.x, p.y, r[0])
		elif P.look != "":  # 새 명암: 고리 줄 — 바탕 명암 위에 두 줄마다 반 고리씩 어긋난 그늘(바둑판 없음)
			if p.y % 3 == 0:
				P.px(im, p.x, p.y, P.Tone.mul(im.get_pixelv(p), 0.62 if (p.x + int(p.y / 3) * 2) % 4 < 2 else 0.84))
		elif k == 0:
			var lit := P.light_of(cells[p]) > 0.4
			P.px(im, p.x, p.y, r[3] if lit else r[2])
		else:
			P.px(im, p.x, p.y, r[1] if P.light_of(cells[p]) > 0.2 else r[0])


static func _tasset(im: Image, kind: String, c: Color, trim: Color, acc: Color, metal: bool) -> void:
	match kind:
		"plates":
			for x: int in [6, 16]:
				P.bevel(im, PackedVector2Array([Vector2(x + 0.5, 26), Vector2(x + 9.5, 26), Vector2(x + 9, 31), Vector2(x + 1, 31)]), c, 1.2)
				P.line(im, Vector2(x + 1, 30), Vector2(x + 9, 30), trim)
		"tabard":
			P.poly(im, PackedVector2Array([Vector2(11, 26), Vector2(21, 26), Vector2(20, 31), Vector2(12, 31)]), acc.darkened(0.35), Vector3(0, 0.1, 1))
			P.line(im, Vector2(11, 26), Vector2(12, 31), trim)
			P.line(im, Vector2(21, 26), Vector2(20, 31), trim)
		"chain":
			var cells := {}
			for p: Vector2i in P.poly_cells(PackedVector2Array([Vector2(6.5, 26), Vector2(25.5, 26), Vector2(26.5, 30.5), Vector2(5.5, 30.5)])):
				cells[p] = Vector3((p.x - 16.0) / 11.0, 0.1, 1)
			P._fill(im, cells, c.darkened(0.08), false, true)
			_chain(im, cells, c.darkened(0.08))
		_:
			if not metal:  # 가죽 자락 두 장
				for x: int in [7, 16]:
					P.poly(im, PackedVector2Array([Vector2(x, 26), Vector2(x + 9, 26), Vector2(x + 8.5, 30.5), Vector2(x + 0.5, 30.5)]), c.darkened(0.12), Vector3(0, 0.1, 1))


## 어깨: pad(작은 판)·layered(겹판)·round_big(큰 돔)·spiked(가시)·winged(날개 깃)·mantle(천 어깨)·sleeve(두루마기 소매)·fur
static func _pauldron(im: Image, kind: String, lv: int, c: Color, trim: Color, acc: Color, metal: bool, rich: bool) -> void:
	if kind == "":
		return
	for sg: float in [-1.0, 1.0]:
		var cx := 16.0 + sg * 10.5
		match kind:
			"sleeve", "mantle":
				var cl := c if kind == "sleeve" else c.darkened(0.12)
				P.poly(im, PackedVector2Array([Vector2(16 + sg * 7, 4), Vector2(16 + sg * 13, 8), Vector2(16 + sg * 15.5, 20), Vector2(16 + sg * 10, 19), Vector2(16 + sg * 8, 10)]), cl, Vector3(sg * 0.6, -0.2, 0.8))
				P.line(im, Vector2(16 + sg * 15.5, 20), Vector2(16 + sg * 10, 19), trim)
			"pad":
				P.ellipse(im, cx, 9.5, 5.2, 4.2, c.darkened(0.05), 1.0, metal)
				P.line(im, Vector2(cx - 4, 12.5), Vector2(cx + 4, 12.5), trim)
			"round_big":
				P.ellipse(im, cx + sg * 0.5, 9, 6.5, 5.8, c, 1.0, true)
				P.line(im, Vector2(cx - 5, 13.5), Vector2(cx + 5, 13.5), trim)
				P.glint(im, int(cx - 2), 6, true)
			"layered", "spiked", "winged":
				var n := 3 if lv >= 3 else 2
				for i in range(n - 1, -1, -1):  # 아래 겹부터
					P.ellipse(im, cx + sg * i * 0.6, 12.0 + i * 2.6, 6.0 - i * 0.4, 3.0, c.darkened(0.06 * i), 1.0, true)
					if rich:
						P.line(im, Vector2(cx - 4.5, 14.2 + i * 2.6), Vector2(cx + 4.5, 14.2 + i * 2.6), trim)
				P.ellipse(im, cx, 8.5, 6.0, 4.6, c, 1.0, true)
				P.glint(im, int(cx - 2), 6)
				if kind == "spiked":
					for k in 3:
						var b := Vector2(cx - sg * 2.0 + sg * k * 2.5, 6.0 + k * 0.4)
						P.ridge(im, PackedVector2Array([b + Vector2(-1.2, 1), b + Vector2(1.2, 1), b + Vector2(sg * 1.5, -5.5)]), b, b + Vector2(sg * 1.5, -5.5), IRON.lightened(0.2))
				elif kind == "winged":
					P.bevel(im, PackedVector2Array([Vector2(cx - sg * 1, 5), Vector2(cx + sg * 4, 4), Vector2(cx + sg * 6.5, -0.5), Vector2(cx + sg * 2, 3)]), trim if rich else acc, 1.0)


## 등 뒤 부품(몸통보다 먼저 — 어깨 너머로 보인다)
static func _back(im: Image, kind: String, c: Color, acc: Color, trim: Color) -> void:
	match kind:
		"cape":
			var cl := acc.darkened(0.45)
			P.poly(im, PackedVector2Array([Vector2(3, 9), Vector2(29, 9), Vector2(31, 31), Vector2(1, 31)]), cl, Vector3(0, 0.2, 1))
			for x: int in [3, 28]:
				P.line(im, Vector2(x, 12), Vector2(x - (1 if x < 16 else -1), 30), cl.darkened(0.3))
		"banner":
			P.line(im, Vector2(25, 0), Vector2(25, 12), IRON, 1.0)
			P.poly(im, PackedVector2Array([Vector2(26, 0.5), Vector2(31, 1), Vector2(30, 7), Vector2(26, 7)]), acc.darkened(0.25))
		"wings":
			for sg: float in [-1.0, 1.0]:
				var pts := PackedVector2Array([Vector2(16 + sg * 8, 8), Vector2(16 + sg * 15.5, 0.5), Vector2(16 + sg * 15, 10), Vector2(16 + sg * 13, 16)])
				P.poly(im, pts, Color("#d8ccb8") if acc.get_luminance() > 0.45 else Color("#3e3442"), Vector3(sg * 0.3, -0.5, 1))
				for k in 3:
					P.line(im, Vector2(16 + sg * (10 + k * 2), 5 + k * 3), Vector2(16 + sg * (14 + k * 0.5), 2 + k * 4), Color(0, 0, 0, 0.3))
		"spines":
			for sg: float in [-1.0, 1.0]:
				for k in 3:
					var b := Vector2(16 + sg * (6 + k * 3.5), 6.0 + k * 0.5)
					P.ridge(im, PackedVector2Array([b + Vector2(-1.4, 1), b + Vector2(1.4, 1), b + Vector2(sg * 1.0, -5.5 + k)]), b, b + Vector2(sg, -5.5 + k), BONE.darkened(0.15))


# ---------- 머리 ----------

static func head(im: Image, look: Dictionary) -> void:
	var f := _form(look)
	var hs := str(look.get("shape", "helmet"))
	var c := Color(str(look.get("color", "#a6aeb8")))
	var trim := _trim(look, c.darkened(0.25))
	var acc := _acc(look)
	var crest := str(f.get("crest", ""))
	# 뒤에 보이는 장식(깃털·날개·뿔은 투구 뒤에서 솟는다)
	if hs not in ["circlet", "headband", "hat"]:
		_crest(im, crest, acc, trim, hs, true)
	match hs:
		"greathelm":
			var cells := {}
			for p: Vector2i in P.poly_cells(PackedVector2Array([Vector2(7, 9), Vector2(10, 4.5), Vector2(16, 3), Vector2(22, 4.5), Vector2(25, 9), Vector2(25, 28), Vector2(7, 28)])):
				var u := (p.x + 0.5 - 16.0) / 9.5
				cells[p] = Vector3(u, -0.6 if p.y < 8 else -0.05, sqrt(maxf(0.05, 1.0 - u * u)))
			P._fill(im, cells, c, true, true)
			P.rect(im, 8, 14, 16, 2, P.INK.lightened(0.05), "f", false, false)  # 눈 틈
			P.rect(im, 15, 14, 2, 8, P.INK.lightened(0.05), "f", false, false)  # 십자 틈
			P.line(im, Vector2(9, 13), Vector2(23, 13), P.ramp(c)[4])
			for y in range(19, 26, 2):  # 숨구멍
				P.px(im, 20, y, P.INK)
				P.px(im, 22, y, P.INK)
			P.rect(im, 7, 26, 18, 2, trim, "h", true)
			P.glint(im, 11, 7, true)
		"hood":
			var cl := c
			P.poly(im, PackedVector2Array([Vector2(16, 1), Vector2(25, 9), Vector2(27, 24), Vector2(30, 30), Vector2(2, 30), Vector2(5, 24), Vector2(7, 9)]), cl, Vector3(-0.1, -0.2, 1))
			var cells := P.ell_cells(16, 16.5, 7.0, 8.5)
			for p: Vector2i in cells:
				var v := (p.y + 0.5 - 16.5) / 8.5
				P.px(im, p.x, p.y, Color("#1a1420").lerp(cl.darkened(0.6), clampf(-v, 0.0, 1.0) * 0.5))
			for p: Vector2i in P.ell_cells(16, 16.5, 8.2, 9.6):  # 얼굴 둘레 접힘
				if not cells.has(p):
					P.px(im, p.x, p.y, P.ramp(cl)[3] if p.x < 16 else P.ramp(cl)[1])
			P.line(im, Vector2(16, 1), Vector2(9, 8), P.ramp(cl)[3])
			P.line(im, Vector2(6, 25), Vector2(26, 25), trim)
			if crest != "":
				P.px(im, 13, 16, acc.lightened(0.3))
				P.px(im, 19, 16, acc.lightened(0.3))
		"hat":
			P.ellipse(im, 16, 21, 14.5, 5.2, c.darkened(0.08), 0.6)  # 챙
			var cells := {}
			for p: Vector2i in P.poly_cells(PackedVector2Array([Vector2(9, 20), Vector2(10, 9), Vector2(14, 5), Vector2(19, 5), Vector2(22, 9), Vector2(23, 20)])):
				var u := (p.x + 0.5 - 16.0) / 7.0
				cells[p] = Vector3(u, -0.3 if p.y < 9 else 0.0, sqrt(maxf(0.05, 1.0 - u * u)))
			P._fill(im, cells, c, false, true)
			P.rect(im, 9, 16, 14, 3, acc.darkened(0.3) if f.has("trim") else c.darkened(0.45), "h")  # 띠
			P.line(im, Vector2(4, 23), Vector2(28, 23), c.darkened(0.45))
			_crest(im, crest if crest != "" else "plume", acc, trim, hs, false)
		"circlet", "headband":
			var band := 2.6 if hs == "circlet" else 3.4
			var cy := 20.0
			var cells := {}
			for p: Vector2i in P.ell_cells(16, cy, 13.5, 6.5):
				var u := (p.x + 0.5 - 16.0) / 13.5
				var v := (p.y + 0.5 - cy) / 6.5
				var iu := (p.x + 0.5 - 16.0) / 11.5
				var iv := (p.y + 0.5 - cy + 1.0) / (6.5 - band)
				if iu * iu + iv * iv > 1.0:
					cells[p] = Vector3(u * 0.8, v * 0.6 - 0.25, 1)
			var back := {}
			for p: Vector2i in cells:
				if p.y < cy - 1:
					back[p] = cells[p]
			P._fill(im, back, c.darkened(0.25), false, true)  # 뒤쪽 테(그늘)
			if crest == "crown" or hs == "circlet":
				for k in 5:
					var x := 16.0 + (k - 2) * 4.8
					var dx := (x - 16.0) / 11.5
					var y := cy - 1.0 + (6.5 - band) * sqrt(maxf(0.0, 1.0 - dx * dx))
					var hgt := 6.5 if k == 2 else (4.5 if k % 2 == 1 else 3.5)
					P.ridge(im, PackedVector2Array([Vector2(x - 1.8, y + 0.5), Vector2(x + 1.8, y + 0.5), Vector2(x, y - hgt)]), Vector2(x, y), Vector2(x, y - hgt), c)
					if k != 2:
						P.ellipse(im, x, y - hgt - 0.5, 1.0, 1.0, acc, 1.0, true, false)
			var front := {}
			for p: Vector2i in cells:
				if p.y >= cy - 1:
					front[p] = cells[p]
			P._fill(im, front, c, true, true)
			for x in range(5, 28, 3):  # 무늬 줄
				var dx := (x + 0.5 - 16.0) / 12.5
				var y := int(cy + 5.0 * sqrt(maxf(0.0, 1.0 - dx * dx)) - band * 0.4)
				P.px(im, x, y, P.ramp(c)[4])
			var gy := cy + 6.5 - band * 0.6
			P.ellipse(im, 16, gy - 1.0, 2.8, 2.8, trim, 1.0, true)
			P.ellipse(im, 16, gy - 1.0, 1.9, 1.9, acc, 1.0, true, false)
			P.glint(im, 15, int(gy) - 2, true)
			return
		"mask":
			var cells := {}
			for p: Vector2i in P.ell_cells(16, 16, 9.5, 12.0, 0.8):
				cells[p] = P.ell_cells(16, 16, 9.5, 12.0, 0.8)[p]
			P._fill(im, cells, c, true, true)
			for sg: float in [-1.0, 1.0]:
				P.poly(im, PackedVector2Array([Vector2(16 + sg * 2, 13), Vector2(16 + sg * 7, 12), Vector2(16 + sg * 6, 15)]), Color("#1a1420"), P.FACE, false)
			P.line(im, Vector2(16, 10), Vector2(16, 20), P.ramp(c)[4])
			P.line(im, Vector2(17, 11), Vector2(17, 20), P.ramp(c)[1])
			P.line(im, Vector2(13, 23), Vector2(19, 23), Color("#1a1420"))
			P.line(im, Vector2(9, 7), Vector2(23, 7), trim)
			P.glint(im, 11, 9, true)
		_:  # 투구: 돔 + 볼 가리개 + 콧대(또는 얼굴 가리개)
			P._fill(im, P.ell_cells(16, 13, 10.0, 10.0), c, true, true)
			for sg: float in [-1.0, 1.0]:
				var pts := PackedVector2Array([Vector2(16 + sg * 10, 13), Vector2(16 + sg * 10, 24), Vector2(16 + sg * 7.5, 28), Vector2(16 + sg * 4.5, 27), Vector2(16 + sg * 4.5, 17)])
				P.bevel(im, pts, c.darkened(0.08), 1.4)
			if f.get("visor", "") == "visor":
				P.bevel(im, PackedVector2Array([Vector2(7, 16), Vector2(25, 16), Vector2(23, 26), Vector2(16, 29), Vector2(9, 26)]), c, 1.4)
				P.rect(im, 9, 18, 14, 2, P.INK, "f", false, false)
				P.line(im, Vector2(16, 20), Vector2(16, 28), P.ramp(c)[4])
				for k in 3:
					P.px(im, 19 + k, 23, P.INK)
			else:
				P.rect(im, 11, 16, 10, 11, Color("#1a1420"), "f", false, false)  # 얼굴 자리(속 그늘)
				P.bevel(im, PackedVector2Array([Vector2(14.8, 12), Vector2(17.2, 12), Vector2(17.2, 23), Vector2(14.8, 23)]), c, 1.0)
			P.bevel(im, PackedVector2Array([Vector2(5.5, 14), Vector2(26.5, 14), Vector2(26.5, 16.5), Vector2(5.5, 16.5)]), trim, 1.0)
			for x: int in [8, 12, 20, 24]:
				P.px(im, x, 15, P.ramp(trim)[4])
			P.line(im, Vector2(16, 3), Vector2(16, 13), P.ramp(c)[4])  # 돔 능선
			P.glint(im, 11, 7, true)
	if hs not in ["hat", "circlet", "headband"]:
		_crest(im, crest, acc, trim, hs, false)


## 투구 장식. behind = 투구 뒤에 그릴 것(깃털·날개·뿔 밑동), 아니면 앞(왕관·지느러미·가시)
static func _crest(im: Image, kind: String, acc: Color, trim: Color, hs: String, behind: bool) -> void:
	var top := 3.0 if hs != "hat" else 6.0
	match kind:
		"plume":
			if behind or hs == "hat":
				var pc := acc.darkened(0.25) if hs != "hat" else acc
				for i in 7:
					var a := i / 6.0
					var q := Vector2(lerpf(16.0, 27.0, a), top - 1.0 + a * a * 9.0 - sin(a * PI) * 3.0) if hs != "hat" else Vector2(lerpf(21.0, 29.0, a), lerpf(10.0, 1.5, a))
					P.ellipse(im, q.x, q.y, 2.4 - a * 0.9, 2.0 - a * 0.6, pc, 1.0)
		"horns":
			if behind:
				for sg: float in [-1.0, 1.0]:
					P.ridge(im, PackedVector2Array([Vector2(16 + sg * 7, 10), Vector2(16 + sg * 10, 13), Vector2(16 + sg * 14.5, 6), Vector2(16 + sg * 13.5, 0.5), Vector2(16 + sg * 12.5, 5.5)]), Vector2(16 + sg * 8, 12), Vector2(16 + sg * 13.5, 0.5), BONE.darkened(0.1))
		"wings":
			if behind:
				for sg: float in [-1.0, 1.0]:
					P.poly(im, PackedVector2Array([Vector2(16 + sg * 8, 13), Vector2(16 + sg * 15.5, 2), Vector2(16 + sg * 14.5, 9), Vector2(16 + sg * 12, 15)]), Color("#d8ccb8"), Vector3(sg * 0.3, -0.5, 1))
					P.line(im, Vector2(16 + sg * 10, 10), Vector2(16 + sg * 14.5, 4), Color("#a89c88"))
		"antlers":
			if behind:
				for sg: float in [-1.0, 1.0]:
					P.line(im, Vector2(16 + sg * 6, 7), Vector2(16 + sg * 12, 0), BONE.darkened(0.15), 2.0)
					P.line(im, Vector2(16 + sg * 9.5, 3.5), Vector2(16 + sg * 14, 4), BONE.darkened(0.15), 1.0)
					P.line(im, Vector2(16 + sg * 8, 5), Vector2(16 + sg * 8, 0), BONE.darkened(0.15), 1.0)
		"fin":
			if not behind:
				P.bevel(im, PackedVector2Array([Vector2(14.5, 6), Vector2(17.5, 6), Vector2(20, 0.5), Vector2(15.5, 0.5)]), trim, 1.0)
		"crown":
			if not behind:
				for k in 3:
					var x := 11.0 + k * 5.0
					P.ridge(im, PackedVector2Array([Vector2(x - 1.6, 6 + absf(k - 1)), Vector2(x + 1.6, 6 + absf(k - 1)), Vector2(x, 0.5 + absf(k - 1) * 1.5)]), Vector2(x, 6), Vector2(x, 1), trim)
		"spikes":
			if not behind:
				for k in 3:
					var x := 11.0 + k * 5.0
					P.ridge(im, PackedVector2Array([Vector2(x - 1.3, 5 + absf(k - 1) * 1.5), Vector2(x + 1.3, 5 + absf(k - 1) * 1.5), Vector2(x, 0.5 + absf(k - 1) * 2.0)]), Vector2(x, 5), Vector2(x, 1), IRON.lightened(0.2))


# ---------- 손 ----------

## 손 장비: 손등 쪽에서 본 손(손바닥 + 손가락 넷 + 엄지 + 손목 깃). 모양 gloves·gauntlets·bracers·wraps, 형태 cuff·knuckle·trim·accent
static func hands(im: Image, look: Dictionary) -> void:
	var hs := str(look.get("shape", "gloves"))
	var form := _form(look)
	var metal := hs == "gauntlets" or str(look.get("material", "")) in ["mat_steel", "mat_plate", "mat_chain", "mat_gold"]
	var c := Color(str(look.get("color", "#4a3424")))
	if hs == "gloves" and not look.has("color"):
		c = Color("#5a4030")
	var trim := _trim(look, c.darkened(0.3))
	if hs == "bracers":  # 팔목 가리개 한 쌍(비스듬히)
		for k in 2:
			var ox := k * 9
			P.bevel(im, PackedVector2Array([Vector2(4 + ox, 6 + k * 3), Vector2(13 + ox, 4 + k * 3), Vector2(15 + ox, 27 + k * 2), Vector2(6 + ox, 29 + k * 2)]), c.darkened(0.12 * (1 - k)), 1.6, metal)
			P.line(im, Vector2(5 + ox, 9 + k * 3), Vector2(13 + ox, 7 + k * 3), trim)
			P.line(im, Vector2(6 + ox, 26 + k * 2), Vector2(14 + ox, 24 + k * 2), trim)
			P.ellipse(im, 9.5 + ox, 17 + k * 2.5, 1.6, 1.6, _acc(look), 1.0, true)
		P.glint(im, 15, 10, true)
		return
	var cuff_w := 9 if form.has("cuff") else 6
	P.bevel(im, PackedVector2Array([Vector2(16 - cuff_w, 30), Vector2(16 + cuff_w, 30), Vector2(21, 23), Vector2(11, 23)]), c.darkened(0.12), 1.2, metal)
	P.rect(im, 16 - cuff_w, 28, cuff_w * 2, 2, trim, "h", true)
	P.rect(im, 10, 13, 12, 11, c, "v", metal)  # 손등
	for i in 4:  # 손가락: 가운데가 길게
		var fh: int = [7, 9, 8, 6][i]
		P.rect(im, 10 + i * 3, 13 - fh, 3, fh + 1, c.lightened(0.06) if i % 2 == 0 else c, "v", metal)
	P.rod(im, Vector2(10.5, 20), Vector2(5.5, 13.5), 1.6, c, metal)  # 엄지
	if metal:  # 건틀릿: 손가락 마디 판·손등 판
		for y: int in [8, 11]:
			P.line(im, Vector2(10, y), Vector2(21, y), c.darkened(0.45))
		P.bevel(im, PackedVector2Array([Vector2(11, 15), Vector2(21, 15), Vector2(21, 20), Vector2(11, 20)]), c.lightened(0.1), 1.2)
		P.glint(im, 12, 16)
	if hs == "wraps":
		for i in 4:
			P.line(im, Vector2(10, 14 + i * 3), Vector2(21, 16 + i * 3), c.darkened(0.3))
	match str(form.get("knuckle", "")):
		"spikes":
			for i in 3:
				P.ridge(im, PackedVector2Array([Vector2(11 + i * 4, 14), Vector2(13.5 + i * 4, 14), Vector2(12.2 + i * 4, 9.5)]), Vector2(12 + i * 4, 14), Vector2(12 + i * 4, 9.5), Color("#a8acb4"))
		"claws":
			for i in 4:
				P.line(im, Vector2(11 + i * 3, 6 - [0, 2, 1, -1][i]), Vector2(12 + i * 3, 1 - [0, 2, 1, -1][i]), Color("#77707a") if P.look != "" else Color("#2a2228"))
	if int(form.get("rank", 0)) >= 3:
		P.ellipse(im, 16, 18, 2, 2, _acc(look), 1.0, true)
		P.glint(im, 15, 17)


# ---------- 발 ----------

## 신발 한 켤레(옆모습 — 앞코 왼쪽, 뒤짝은 오른쪽 위로 비켜 짙게): boots = 긴 목 + 접은 깃, greaves = 쇠 정강이 판 + 무릎 돔 + 발등 겹판, shoes = 낮은 신
static func feet(im: Image, look: Dictionary) -> void:
	var hs := str(look.get("shape", "boots"))
	var f := _form(look)
	var c := Color(str(look.get("color", "#6e4a2e")))
	var trim := _trim(look, c.darkened(0.3))
	var metal := hs == "greaves"
	for k in [1, 0]:
		var o := Vector2(6.0 * k, -2.0 * k)
		var col := c.darkened(0.22 * k)
		var top := 4.0 if hs != "shoes" else 16.0
		# 목(정강이)
		P.bevel(im, PackedVector2Array([o + Vector2(9, top), o + Vector2(18, top), o + Vector2(18, 25), o + Vector2(9, 25)]), col, 1.6, metal)
		# 발(앞코 왼쪽)
		P.bevel(im, PackedVector2Array([o + Vector2(9, 21), o + Vector2(18, 21), o + Vector2(19, 28), o + Vector2(3, 28), o + Vector2(2.5, 25.5), o + Vector2(5, 23)]), col, 1.4, metal)
		P.rect(im, int(o.x) + 3, int(o.y) + 28, 16, 2, Color("#2e2420").lerp(col, 0.2), "h")  # 밑창
		if metal:
			P.line(im, o + Vector2(13.5, top + 2), o + Vector2(13.5, 21), P.ramp(col)[4])
			for y in [22.5, 24.5]:
				P.line(im, o + Vector2(4, y + 1), o + Vector2(12, y), col.darkened(0.4))
			if f.has("knee") or k == 0:
				P.ellipse(im, o.x + 13.5, o.y + top + 1.0, 5.0, 3.6, col, 1.0, true)
				P.glint(im, int(o.x + 12), int(o.y + top), k == 0)
		elif hs == "boots":
			P.bevel(im, PackedVector2Array([o + Vector2(8, top - 1), o + Vector2(19, top - 1), o + Vector2(19, top + 4), o + Vector2(8, top + 4)]), col.lightened(0.1), 1.2, false)  # 접은 깃
			P.line(im, o + Vector2(8.5, top + 4), o + Vector2(18.5, top + 4), trim)
			for y in range(int(top) + 7, 21, 3):  # 끈
				P.line(im, o + Vector2(10, y), o + Vector2(12, y + 1), col.lightened(0.3))
		else:
			P.line(im, o + Vector2(9, top + 1), o + Vector2(18, top + 1), trim)
			P.line(im, o + Vector2(8, 23), o + Vector2(12, 22), col.lightened(0.3))
		match str(f.get("heel", "")):
			"wings":
				P.poly(im, PackedVector2Array([o + Vector2(18, 18), o + Vector2(24, 12), o + Vector2(23, 18), o + Vector2(19, 21)]), Color("#d8ccb8"), Vector3(0.3, -0.5, 1))
			"spurs":
				P.line(im, o + Vector2(19, 25), o + Vector2(22, 25), IRON.lightened(0.2))
				P.ellipse(im, o.x + 23, o.y + 25, 1.4, 1.4, IRON.lightened(0.2), 1.0, true, false)
	if int(f.get("rank", 0)) >= 3:
		P.ellipse(im, 13.5, 13, 1.8, 1.8, _acc(look), 1.0, true)


# ---------- 망토 ----------

## 망토(걸린 앞모습): 뒤로 넘긴 두건 + 어깨 + 아래로 벌어지는 자락(주름 띠) + 목 걸쇠. cut = long·tattered·mantle
static func cloak(im: Image, look: Dictionary) -> void:
	var f := _form(look)
	var c := Color(str(look.get("color", "#4e3a5e")))
	var trim := _trim(look, Color("#9a7a48"))
	var cut := str(f.get("cut", "long"))
	var bottom := 30.0 if cut != "mantle" else 21.0
	P.ellipse(im, 16, 5.5, 7.0, 4.5, c.darkened(0.12), 1.0)  # 두건(뒤)
	var pts := PackedVector2Array([Vector2(9, 5), Vector2(23, 5), Vector2(27, 10), Vector2(30, bottom), Vector2(2, bottom), Vector2(5, 10)])
	var cells := {}
	for p: Vector2i in P.poly_cells(pts):
		var fold := sin((p.x + 0.5) * 0.9 + (p.y * 0.08))
		cells[p] = Vector3(fold * 0.75 * clampf((p.y - 8.0) / 8.0, 0.0, 1.0) + (p.x - 16.0) / 22.0, -0.3 if p.y < 10 else 0.1, 0.8)
	P._fill(im, cells, c, false, true)
	# 앞섶(안감 틈)
	P.poly(im, PackedVector2Array([Vector2(15.5, 9), Vector2(16.5, 9), Vector2(18.5, bottom), Vector2(13.5, bottom)]), c.darkened(0.55).lerp(P.SHADE, 0.3), P.FACE, false)
	if cut == "tattered":  # 해진 끝
		for x in range(2, 31):
			var d := (x * 7) % 4
			for y in range(int(bottom) - d, int(bottom) + 1):
				im.set_pixel(x, y, Color(0, 0, 0, 0))
	else:
		P.line(im, Vector2(3, bottom - 0.5), Vector2(29, bottom - 0.5), trim.darkened(0.2) if f.has("trim") else c.darkened(0.4))
	# 걸쇠
	P.ellipse(im, 16, 9, 2.6, 2.6, trim, 1.0, true)
	P.ellipse(im, 16, 9, 1.4, 1.4, _acc(look), 1.0, true, false)
	P.glint(im, 15, 8)
	if f.has("mantle"):
		P.poly(im, PackedVector2Array([Vector2(6, 9), Vector2(26, 9), Vector2(28, 15), Vector2(4, 15)]), FUR.lerp(c, 0.3), Vector3(0, -0.2, 1))

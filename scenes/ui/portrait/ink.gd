extends RefCounted
## 굵은 도트 초상 그리개(2026-12-24): 구운 부품(assets/portrait/parts.png — 화소 = 색 자리 × 7 + 명암 단 + 1)을 겹치고 고른 색을 입힌다.
## 부품 이름 = 게임 데이터 이름(hair_*·beard_*·eye_*·armor.pattern·form.pauldron·outfit.parts·head_look.shape·anatomy.skull).
## 부품 그림은 tools/art/portrait_ink/*.py에서 고치고 bake.py로 다시 굽는다. 색 계산은 여기 ramp 하나.

const Cutout := preload("res://scripts/rules/cutout.gd")
const W := 96
const H := 112
const FIX := 0
const SKIN := 1
const MARK := 16
const CLEAR := 20
const SLOTS := 24  # 20 = 지움, 21 갑옷 둘째 색, 22 돌·상징, 23 목걸이 쇠·줄
const INK := Color(0.04, 0.03, 0.05)

## 사람 얼굴이 아닌 머리(anatomy.skull → 부품). 나머지 해골 모양은 사람 얼굴에 부위를 얹는다(_face_skull)
const HEADS := {"hyena": "hyena", "drake": "drake", "owl": "owl", "insect": "insect", "skull": "skull", "helm": "helm", "block": "block", "rock": "rock", "shaggy": "shaggy"}
const QUADS := {"canine": "canine", "feline": "feline", "lion": "lion", "bear": "bear", "badger": "badger", "boar": "boar", "bovine": "bovine", "equine": "equine", "dragon": "dragon", "saurian": "saurian", "flame": "flame", "wave": "wave", "shade": "shade",
	"beak": "raven", "snake": "snake", "frog": "frog", "bat": "bat", "stinger": "stinger", "wasp": "wasp", "beetle": "bug", "centipede": "bug", "scorpion": "bug", "crab": "crab", "mammoth": "mammoth", "rhino": "rhino", "husk": "husk",
	"blob": "blob", "cube": "cube", "chest": "chest", "orb": "orb", "trunk": "trunk", "blade": "blade"}  # 뒤 두 줄 = 2026-12-28 새 몸 종류(beasts_more.py)
const HATS := ["hat", "cavalier"]
const LOW_EARS := ["", "circlet", "headband", "mask", "hat", "cavalier"]  # 뾰족 귀가 밖으로 나오는 머리 장비
const TALL := {"hair_mohawk": 5, "hair_high_tail": 4, "hair_topknot": 5, "hair_afro": 4, "hair_messy": 3, "hair_twin_buns": 2}  # 위로 솟은 머리: 얼굴을 그만큼 내린다
const BACK_PARTS := ["quiver", "lute", "bedroll"]  # 등에 멘 것: 목 뒤
const BODY_PARTS := ["tabard", "stole", "strap", "satchel", "straps_x", "sash", "chain", "emblem_sun", "half_cape", "shawl", "muffler", "high_collar", "fur_mantle", "leaves", "great_pauldrons"]  # 그리는 차례
const PARTS_DIR := "res://assets/portrait/"

static var _px := PackedByteArray()
static var _aw := 0
static var _parts := {}
static var _chin := {}

var buf := PackedByteArray()  # 0 = 빈 곳, 아니면 색 자리 × 7 + 단 + 1
var dy := 0
const HEAD_DROP := 4  # 머리를 몸보다 이만큼 내려 목을 짧게


## 부품 그림 읽기(처음 한 번 — 작업 스레드를 띄우기 전에 부른다)
static func prepare() -> void:
	if not _px.is_empty():
		return
	var meta: Dictionary = (load(PARTS_DIR + "parts.json") as JSON).data
	_parts = meta["parts"]
	_chin = meta["chin"]
	var im: Image = load(PARTS_DIR + "parts.png")
	_aw = im.get_width()
	_px = im.get_data()


static func has_part(n: String) -> bool:
	prepare()
	return _parts.has(n)


func _init() -> void:
	prepare()
	buf.resize(W * H)


## 부품 하나 얹기
func lay(n: String, oy := 0) -> void:
	var r: Array = _parts.get(n, [])
	if r.is_empty():
		return
	var ax := int(r[0])
	var w := int(r[2])
	var x0 := int(r[4])
	var y0 := int(r[5]) + dy + oy
	for y in range(maxi(0, -y0), mini(int(r[3]), H - y0)):
		var s := (int(r[1]) + y) * _aw + ax
		var d := (y0 + y) * W + x0
		for x in w:
			var v := _px[s + x]
			if v != 0:
				buf[d + x] = v if v <= CLEAR * 7 or v > CLEAR * 7 + 7 else 0


## 부품이 살에 드리우는 그늘: (ox, oy)만큼 밀린 자리의 살을 한 단 어둡게
func cast(n: String, ox: int, oy: int) -> void:
	var r: Array = _parts.get(n, [])
	if r.is_empty():
		return
	var w := int(r[2])
	var h := int(r[3])
	var x0 := int(r[4]) + ox
	var y0 := int(r[5]) + dy + oy
	for y in range(maxi(0, -y0), mini(h, H - y0)):
		var s := (int(r[1]) + y) * _aw + int(r[0])
		var d := (y0 + y) * W + x0
		for x in range(0, mini(w, W - x0)):
			if _px[s + x] == 0:
				continue
			var v := buf[d + x]
			if v > SKIN * 7 + 2 and v <= SKIN * 7 + 7:
				buf[d + x] = v - 1 if v < SKIN * 7 + 7 else SKIN * 7 + 3


## 흉터·칠(face_marks: x −1 캐릭터 오른쪽 볼 ~ 1, y −1 아래 ~ 1 위): 비스듬한 줄, 살 위에만
func mark(mk: Dictionary) -> void:
	var x := float(mk.get("x", 0.5))
	var cx := 41.0 + x * (25.0 if x > 0.0 else 17.0)
	var cy := 53.0 - float(mk.get("y", 0.0)) * 16.0 + dy
	var n := (mk.get("rows", ["R"]) as Array).size() * 4 + 5
	for i in n:
		var px := int(cx + (i - n * 0.5) * 0.34)
		var py := int(cy + i - n * 0.5)
		for k in 2:
			var j := py * W + px + k
			if j >= 0 and j < buf.size() and buf[j] >= SKIN * 7 + 2 and buf[j] <= SKIN * 7 + 7:
				buf[j] = MARK * 7 + 1 + k if i > 0 and i < n - 1 or k == 1 else buf[j]


# ---------- 색 ----------

static func hex(v: Variant, def: String) -> Color:
	var s := str(v) if v != null and str(v) != "" else def
	return Color(s)


static func _m(c: Color, k: float) -> Color:
	return Color(c.r * k, c.g * k, c.b * k)


## 채도 올리기(레퍼런스처럼 또렷한 색)
static func _vivid(c: Color, k: float) -> Color:
	var g := c.get_luminance()
	return Color(g + (c.r - g) * k, g + (c.g - g) * k, g + (c.b - g) * k).clamp()


## 색을 어둡게 하면서 tint 쪽으로 돌린다(그늘은 붉은 보라·푸른 보라)
static func _sh(c: Color, k: float, tint: Color, t: float) -> Color:
	return _m(c, k).lerp(_m(tint, k), t)


## 재질마다 다른 일곱 단: 0 윤곽 · 1 깊은 그늘 · 2 그늘 · 3 제 색 · 4 빛 · 5 센 빛 · 6 찬 가장자리 빛.
## 그늘로 갈수록 보라 쪽, 빛으로 갈수록 노란 쪽으로 색이 돈다(단마다 밝기 차이가 또렷하게).
static func ramp(c: Color, kind: String) -> Array:
	if kind != "skin":
		c = _vivid(c, 1.22)
	match kind:
		"skin":
			c = _vivid(c, 1.14)
			var plum := Color(0.82, 0.16, 0.36)
			if c.r < maxf(c.g, c.b):  # 초록·푸른·잿빛 살은 제 색 옆의 찬 그늘
				plum = _vivid(c, 1.5).lerp(Color(0.12, 0.2, 0.5), 0.45)
			return [_sh(c, 0.2, plum, 0.45).lerp(Color(0.07, 0.03, 0.08), 0.45), _sh(c, 0.5, plum, 0.42), _sh(c, 0.76, plum, 0.26), _sh(c, 0.98, Color(1, 0.5, 0.35), 0.08),
				_m(c, 1.12).lerp(Color(1, 0.84, 0.6), 0.32), _m(c, 1.16).lerp(Color(1, 0.95, 0.84), 0.62), _m(c, 0.8).lerp(Color(0.5, 0.62, 0.9), 0.5)]
		"hair":
			c = _m(c, minf(1.0, 0.74 / maxf(c.get_luminance(), 0.05)))  # 흰머리도 다발 명암이 남게
			c = c.lerp(Color(0.3, 0.26, 0.36), clampf(0.5 - c.get_luminance() * 3.0, 0.0, 0.5))  # 검은 머리는 띠가 보이게 조금 든다
			return [_m(c, 0.18).lerp(Color(0.06, 0.03, 0.09), 0.55), _sh(c, 0.42, Color(0.5, 0.2, 0.5), 0.35), _sh(c, 0.7, Color(0.6, 0.3, 0.5), 0.16), c,
				_m(c, 1.35).lerp(Color(1, 0.82, 0.55), 0.24), _m(c, 1.55).lerp(Color(1, 0.94, 0.8), 0.48), _m(c, 0.75).lerp(Color(0.45, 0.58, 0.9), 0.5)]
		"metal":
			return [_m(c, 0.14).lerp(Color(0.05, 0.04, 0.1), 0.5), _sh(c, 0.36, Color(0.25, 0.22, 0.5), 0.45), _sh(c, 0.62, Color(0.45, 0.42, 0.7), 0.25), _m(c, 0.92),
				_m(c, 1.2).lerp(Color(0.9, 0.95, 1), 0.3), c.lerp(Color(1, 0.99, 0.94), 0.86), _m(c, 0.7).lerp(Color(0.4, 0.6, 0.95), 0.6)]
		"leather":
			return [_m(c, 0.16).lerp(Color(0.07, 0.03, 0.06), 0.5), _sh(c, 0.45, Color(0.5, 0.14, 0.26), 0.35), _sh(c, 0.72, Color(0.6, 0.24, 0.24), 0.18), c,
				_m(c, 1.3).lerp(Color(1, 0.72, 0.4), 0.24), _m(c, 1.45).lerp(Color(1, 0.88, 0.66), 0.48), _m(c, 0.75).lerp(Color(0.45, 0.55, 0.85), 0.45)]
		"hide":  # 짐승 가죽·돌: 붉은 기 적은 그늘
			return [_m(c, 0.16).lerp(Color(0.05, 0.04, 0.09), 0.5), _sh(c, 0.44, Color(0.3, 0.22, 0.5), 0.35), _sh(c, 0.72, Color(0.5, 0.4, 0.6), 0.16), c,
				_m(c, 1.24).lerp(Color(1, 0.9, 0.66), 0.2), _m(c, 1.4).lerp(Color(1, 0.96, 0.84), 0.42), _m(c, 0.76).lerp(Color(0.45, 0.58, 0.9), 0.48)]
	return [_m(c, 0.16).lerp(Color(0.05, 0.03, 0.1), 0.5), _sh(c, 0.44, Color(0.3, 0.16, 0.55), 0.35), _sh(c, 0.72, Color(0.5, 0.3, 0.6), 0.16), c,
		_m(c, 1.25).lerp(Color(1, 0.9, 0.65), 0.18), _m(c, 1.42).lerp(Color(1, 0.96, 0.84), 0.4), _m(c, 0.78).lerp(Color(0.45, 0.62, 0.95), 0.5)]


static func look_color(l: Dictionary, def: Color) -> Color:
	if l.has("color"):
		return Color(str(l["color"]))
	return Color(Cutout.material_color(str(l["material"]))) if l.has("material") else def


static func look_kind(l: Dictionary, def := "cloth") -> String:
	var m := str(l.get("material", ""))
	for k: String in ["steel", "iron", "mithril", "gold", "metal", "bronze", "plate", "chain", "scale"]:
		if m.contains(k):
			return "metal"
	return "leather" if m.contains("leather") or m.contains("hide") else ("cloth" if m.contains("cloth") else def)


static func _palette(lk: Dictionary, skin_kind: String) -> PackedInt32Array:
	var skin := hex(lk.get("skin"), "#c99a7a")
	var hair := hex(lk.get("hair"), "#4a3222")
	if hair.a < 0.01:
		hair = _m(skin, 0.6)
	var fem := female(lk)
	var eye := hex(lk.get("eye_color"), "#5a3a22")
	var tunic := hex(lk.get("tunic"), "#6b5a48")
	var outfit: Dictionary = lk.get("outfit", {})
	var acc := hex(outfit.get("accent"), "#c9a24a")
	var ar: Dictionary = lk.get("armor", {}) if lk.get("armor") is Dictionary else {}
	var hl: Dictionary = lk.get("head_look", {}) if lk.get("head_look") is Dictionary else {}
	var hf: Dictionary = hl.get("form", {})
	var cl: Dictionary = lk.get("cloak_look", {})
	var shape := head_shape(lk)
	var hk := "cloth" if shape in ["hood", "hat", "cavalier", "headband"] else "metal"
	var hdef: Color = {"hood": Color("#3e4a34"), "hat": Color("#283c74"), "cavalier": Color("#4a2a5a"), "headband": Color("#8a2e2a"), "circlet": Color("#d8b04a"), "crown": Color("#d8b04a"), "mask": Color("#c8b070")}.get(shape, Color("#9a9ea6"))
	var af: Dictionary = ar.get("form", {})
	var gc: Dictionary = (lk.get("amulet_look", {}) as Dictionary).get("form", {})
	var trim := str(af.get("trim", ""))
	var e := _m(eye, 1.25)
	e = Color(e.r + 0.05, e.g + 0.05, e.b + 0.05)
	var white := Color(0.86, 0.84, 0.8).lerp(skin, 0.12)
	var mc := Color("#8a4038")
	for mk: Dictionary in lk.get("face_marks", []):
		mc = Color(str(mk.get("color", "#8a4038")))
	var rows: Array = [
		[INK, Color.WHITE, white, _m(white, 0.6), Color(0.2, 0.05, 0.08), Color(0.93, 0.89, 0.8), Color(0.62, 0.55, 0.45)],
		ramp(skin, skin_kind), ramp(hair, "hair"), ramp(_m(hair, 0.8), "hair"),
		[_m(eye, 0.4), _m(eye, 0.62), e, _m(eye, 1.3).lerp(Color.WHITE, 0.55), eye, eye, eye],
		[_m(skin, 0.56).lerp(Color(0.42, 0.1, 0.12), 0.45), _m(skin, 0.82).lerp(Color(0.62, 0.2, 0.2), 0.42 if fem else 0.22), _m(skin, 1.1).lerp(Color(1, 0.72, 0.66), 0.45), skin.lerp(Color(0.75, 0.3, 0.28), 0.5), skin, skin, skin],
		ramp(tunic, "cloth"), ramp(acc, "cloth"), ramp(hex(outfit.get("accent2"), "#d0b870"), "metal"),
		ramp(look_color(ar, tunic if not ar.is_empty() else Color("#98a2b0")), look_kind(ar, "metal" if ar.has("cover") or ar.is_empty() else "cloth")), ramp(Color(trim) if trim != "" else acc, "metal"),
		ramp(Color("#6a4426"), "leather"), ramp(hex(lk.get("horn_color"), "#5a4a4c"), "leather"),
		ramp(look_color(hl, hdef), look_kind(hl, hk)), ramp(Color(str(hf.get("accent", hf.get("trim", "#d0b870")))), "metal" if str(hf.get("crest", "")) != "plume" else "cloth"),
		ramp(look_color(cl, Color("#4e3a5e")), "cloth"), [skin.lerp(_m(mc, 0.62), 0.8), skin.lerp(mc, 0.85), _m(skin, 1.1).lerp(Color(1, 0.85, 0.75), 0.3), skin, skin, skin, skin],
		ramp(_m(skin, 1.12).lerp(Color(0.92, 0.84, 0.68), 0.32), "hide"), ramp(Color(str(af.get("bone", "#8a7256"))), "hide" if af.has("bone") else "hair"), ramp(Color("#6f8a3e"), "cloth"),
		ramp(skin, "skin"), ramp(Color(str(af.get("c2", "#5a5060"))), "cloth"), ramp(Color(str(gc.get("gem", af.get("gem", "#c9a24a")))), "metal"), ramp(Color(str(gc.get("main", "#c9a24a"))), "metal")]
	var out := PackedInt32Array()
	out.resize(SLOTS * 7 + 1)
	for s in rows.size():
		for k in 7:
			out[s * 7 + k + 1] = (rows[s][k] as Color).clamp().to_abgr32()
	return out


static func female(lk: Dictionary) -> bool:
	return (lk.get("body_mul", {}) as Dictionary).has("hip")


static func head_shape(lk: Dictionary) -> String:
	var hl: Dictionary = lk.get("head_look", {}) if lk.get("head_look") is Dictionary else {}
	return str(hl.get("shape", "helmet" if bool(lk.get("helmet", false)) or not hl.is_empty() else ""))


# ---------- 조립 ----------

## 얼굴 틀: 종족·성별 → 부품 이름 끝(face.py BUILDS)
static func build_of(lk: Dictionary) -> String:
	var ex: Array = lk.get("extras", [])
	var sk := str((lk.get("anatomy", {}) as Dictionary).get("skull", ""))
	var b := ""
	if "tusks" in ex or "horns_big" in ex or sk in ["orc", "brute", "giant", "troll", "devil"]:
		b = "o"
	elif str(lk.get("template", "")) == "dwarf":
		b = "d"
	elif str(lk.get("template", "")) == "small":
		b = "s"
	elif "ears_pointed" in ex:
		b = "e"
	return b + ("f" if female(lk) else "m")


static func _size(lk: Dictionary, build: String) -> String:
	if build.begins_with("s") or female(lk) and not build[0] in ["o", "d"]:
		return "_s"
	return "_l" if build[0] in ["o", "d"] else "_m"


static func hair_id(lk: Dictionary, seed: int) -> String:
	if hex(lk.get("hair"), "#4a3222").a < 0.01 or bool(lk.get("bare", false)):
		return "hair_none"
	if lk.has("hair_style"):
		return str(lk["hair_style"])
	return ["hair_short", "hair_messy", "hair_ponytail", "hair_swept"][seed % (4 if not "beard" in lk.get("extras", []) else 2)]


## 사람 얼굴을 몇 도트 내려 그리나: 모자·투구·뿔·솟은 머리만큼
static func head_y(lk: Dictionary, seed: int) -> int:
	var b := build_of(lk)
	var hs := head_shape(lk)
	var crest := str(((lk.get("head_look", {}) as Dictionary).get("form", {}) as Dictionary).get("crest", "")) if lk.get("head_look") is Dictionary else ""
	var ex: Array = lk.get("extras", [])
	var y := 3 if b[0] == "s" else (1 if b[0] == "d" else 0)
	if hs == "hat":
		return 11
	if hs in ["helmet", "greathelm"]:
		return maxi(y, 9 if crest != "" else 3)
	if crest != "" or "horns" in ex or "horns_big" in ex:
		return maxi(y, 4)
	return maxi(y, int(TALL.get(hair_id(lk, seed), 0))) if hs == "" else y


## 짐승·괴물 머리 그림의 가운데(도트). 없으면 FACE_AT
const FACE_AT := Vector2(50, 48)
const HEAD_AT := {"dragon": Vector2(42, 42), "saurian": Vector2(42, 44), "canine": Vector2(44, 48), "bear": Vector2(42, 46), "badger": Vector2(42, 46), "boar": Vector2(40, 46), "bovine": Vector2(42, 48),
	"equine": Vector2(42, 48), "feline": Vector2(48, 48), "saber": Vector2(48, 48), "lion": Vector2(48, 48), "spider": Vector2(50, 54), "worm": Vector2(38, 42), "raven": Vector2(40, 42), "owlbird": Vector2(48, 44),
	"flame": Vector2(48, 50), "wave": Vector2(48, 46), "shade": Vector2(50, 50), "drake": Vector2(42, 48), "hyena": Vector2(42, 46), "owl": Vector2(48, 46), "skull": Vector2(48, 50), "helm": Vector2(50, 46), "insect": Vector2(48, 46)}


## 얼굴 한가운데(눈과 코 사이)의 도트 자리 — 게임 화면의 초상 칸은 여기를 가운데로 자른다(pixel_portrait.framed)
static func face_center(lk: Dictionary, seed: int) -> Vector2:
	var n := creature_of(lk)
	if n != "":
		return HEAD_AT.get(n, FACE_AT)
	return FACE_AT + Vector2(0, head_y(lk, seed) + HEAD_DROP)


## 사람 얼굴이 아닌 그림의 이름(m_<이름>), 사람이면 ""
static func creature_of(lk: Dictionary) -> String:
	var ex: Array = lk.get("extras", [])
	var sk := str((lk.get("anatomy", {}) as Dictionary).get("skull", ""))
	var quad := str(QUADS.get(sk, {"spider": "spider", "worm": "worm", "bird": "owlbird" if "big_eyes" in ex else "raven", "quad": "canine", "vortex": "flame"}.get(str(lk.get("body", "")), "")))
	if quad != "":
		return "saber" if quad == "feline" and "fangs" in ex else quad
	var head := str(HEADS.get(sk, ""))
	if head == "":
		head = "skull" if "ribs" in ex else ("drake" if "snout" in ex else ("owl" if "beak" in ex else ("dummy" if str(lk.get("skin_kind", "")) == "wood" else "")))
	return head


## 모습 → 96×112 그림. m = 표정(pixel_portrait.MOODS 한 줄)
static func paint(lk: Dictionary, seed: int, m: Dictionary) -> Image:
	var baked := "res://assets/portrait/form/%s.png" % lk.get("portrait", "")
	if ResourceLoader.exists(baked):  # 용: 게임 인형의 얼굴을 찍어 둔 것(tools/monster_shots.gd --portrait)
		var pic: Image = (load(baked) as Texture2D).get_image()
		if pic.is_compressed():
			pic.decompress()
		pic.convert(Image.FORMAT_RGBA8)
		return pic
	var cv: RefCounted = new()
	var ex: Array = lk.get("extras", [])
	var sk := str((lk.get("anatomy", {}) as Dictionary).get("skull", ""))
	var kind := "skin"
	match str(lk.get("skin_kind", "")):
		"metal":
			kind = "metal"
		"fur", "leather", "stone", "wood":
			kind = "hide"
	var head := creature_of(lk)
	if head in QUADS.values() or head in ["spider", "worm", "raven", "owlbird", "saber"]:
		cv.dy = 1
		cv.lay("m_" + head)
		return cv.image(lk, "hide")
	if head != "":
		kind = "skin" if head == "skull" else ("metal" if kind == "metal" else "hide")
		var sz := "_s" if str(lk.get("template", "")) == "small" or female(lk) else "_m"
		cv.dy = 3 if head in ["insect", "owl", "drake"] else 0
		cv.body(lk, sz, true)
		cv.lay("m_" + head)
		cv.head_gear(lk)
		return cv.image(lk, kind)
	if sk in ["gaunt", "corpse"]:
		kind = "hide"  # 핏기 없는 살
	cv.person(lk, seed, m, sk)
	return cv.image(lk, kind)


func person(lk: Dictionary, seed: int, m: Dictionary, sk: String) -> void:
	var ex: Array = lk.get("extras", [])
	var b := build_of(lk)
	var sz := _size(lk, b)
	var fem := female(lk)
	var hs := head_shape(lk)
	var hair := hair_id(lk, seed)
	var beard := str(lk.get("beard", "beard_full" if "beard" in ex else "beard_none"))
	var chin := int(_chin.get(b, 0))
	var my := roundi(chin * 0.4)
	var hood := hs == "hood"
	var great := hs == "greathelm"
	var wide := ("0" if fem else "1") if b[0] in ["d", "o"] else ("2" if fem else "0")
	var horn := ""
	if "horns" in ex or "horns_big" in ex:
		horn = "horn_" + str((lk.get("anatomy", {}) as Dictionary).get("horns", "small" if not "horns_big" in ex else "wide"))
	dy = head_y(lk, seed)
	var by := dy  # 몸 자리
	dy += HEAD_DROP
	var big := "ears_big" in ex
	var point := "ears_pointed" in ex or sk in ["devil", "gaunt"]
	if horn != "":
		lay(horn + "_far")
	if big:
		lay("ear_far")
	if hood:
		lay("cloak_back" + sz if not (lk.get("cloak_look", {}) as Dictionary).is_empty() else "", -HEAD_DROP)
		lay("hood_back")
	else:
		if not (lk.get("cloak_look", {}) as Dictionary).is_empty():
			lay("cloak_back" + sz, -HEAD_DROP)
		if not great:
			lay(hair + "_back")
	dy = by
	for p: String in BACK_PARTS:
		if p in (lk.get("outfit", {}) as Dictionary).get("parts", []):
			lay(p + sz)
	lay("neck_" + b)
	body(lk, sz, false)
	dy += HEAD_DROP
	if not great:
		lay("skull")
		if not (point or big):
			lay("ear_round")
		lay("head_" + b)
		for mk: Dictionary in lk.get("face_marks", []):
			mark(mk)
		_face(lk, m, sk, fem, b, my)
		lay(beard + "_" + wide, roundi(chin * 0.8))
		lay("mouth_%s_%s" % [str(m.get("mouth", "calm")), "f" if fem else ("b" if b[0] == "o" or big else "m")], my)
		if sk == "devil":
			lay("f_devil")
		if sk == "troll":
			lay("f_troll")
		if "tusks" in ex:
			lay("tusks", my)
		lay(beard + "_up_" + wide, my)
		var front := "hood_fringe" if hood and hair not in ["hair_none", "hair_shaved"] else (hair + "_front" if not hood else "")
		cast(front, 1, 2)
		lay(front)
	var under := hs in HATS  # 챙 넓은 모자는 귀를 덮는다(챙이 귀에 끊겨 보이지 않게)
	if not under:
		head_gear(lk)
	if point and hs in LOW_EARS:
		lay("ear_point")
	if big:
		lay("ear_big")
	if under:
		head_gear(lk)
	if horn != "":
		lay(horn)
	if not hood and not great:
		lay(hair + "_over")
	if "scarf" in (lk.get("outfit", {}) as Dictionary).get("parts", []):
		lay("scarf")


func _face(lk: Dictionary, m: Dictionary, sk: String, fem: bool, b: String, _my: int) -> void:
	var style := str(lk.get("eye_style", "eye_fierce" if b[0] == "o" or sk in ["goblin", "corpse"] else "eye_round"))
	if sk in ["gaunt", "corpse"]:
		lay("f_gaunt")
	if sk == "corpse":
		lay("f_stitch")
	if sk in ["gaunt", "devil"] and str(m.get("eyes", "open")) != "shut":
		lay("glow")
	else:
		lay("%s_%s" % [style, str(m.get("eyes", "open"))])
	if sk not in ["gaunt", "devil"]:
		lay("brow_%d_%d_%s%d" % [int(m.get("brow_in", 0)), int(m.get("brow_out", 0)), "f" if fem else "m", 1 if style == "eye_fierce" else 0])


## 옷·갑옷·망토. creature = 짐승 머리(목은 머리 그림에 있다)
func body(lk: Dictionary, sz: String, creature: bool) -> void:
	var ar: Dictionary = lk.get("armor", {}) if lk.get("armor") is Dictionary else {}
	var parts: Array = (lk.get("outfit", {}) as Dictionary).get("parts", [])
	var form: Dictionary = ar.get("form", {})
	var fam := str(form.get("family", ""))
	var bare: bool = bool(lk.get("bare", false)) or (bool(ar.get("clothes", false)) and not "torso" in ar.get("cover", []))
	if bare:
		var hide: String = {"fur": "fur", "leather": "scales", "metal": "metal", "stone": "stone"}.get(str(lk.get("skin_kind", "")), "bare")
		if str(lk.get("skin_kind", "")) == "wood":
			hide = "fur"
		elif "ribs" in lk.get("extras", []):
			hide = "ribs"
		elif creature and hide == "bare":
			hide = "scales"
		lay(hide + sz)
	elif ar.is_empty():
		lay(("fur" if str(lk.get("skin_kind", "")) == "fur" else "tunic") + sz)
	else:
		var pat := str(ar.get("pattern", ""))
		if fam == "robe" and int(form.get("rank", 0)) > 0:
			pat = "robe"
		elif pat == "":
			pat = "plate" if look_kind(ar, "metal") == "metal" else ("hide" if fam == "hide" or str(ar.get("material", "")).contains("hide") else "leather")
		var bd := "b_" + str(form.get("body", "")) + sz  # 디자인 몸통(tools/art/portrait_ink/gear.py), 없으면 무늬
		lay(bd if has_part(bd) else pat + sz)
		lay("chest_" + str(form.get("chest", "")) + sz)
		var collar := str(form.get("collar", ""))
		lay(("neck_" if has_part("neck_" + collar + sz) else "collar_") + collar + sz)
		var paul := str(form.get("pauldron", ""))
		if has_part("paul_" + paul + sz):
			lay("paul_" + paul + sz)
		elif pat == "plate" and fam in ["", "heavy"]:
			lay("paul_layered" + sz)
	for p: String in BODY_PARTS:
		if p in parts and not (p == "emblem_sun" and not (lk.get("cloak_look", {}) as Dictionary).is_empty()):  # 망토 걸쇠 자리
			lay(("chain_jewel" if p == "chain" else p) + sz)
	if not (lk.get("cloak_look", {}) as Dictionary).is_empty():
		lay("cloak" + sz)
	var am: Dictionary = (lk.get("amulet_look", {}) as Dictionary).get("form", {})
	if not am.is_empty():
		lay("cord_" + str(am["cord"]) + sz)
		lay("pend_" + str(am["pend"]) + sz)


func head_gear(lk: Dictionary) -> void:
	var hs := head_shape(lk)
	if hs == "":
		return
	var form: Dictionary = (lk.get("head_look", {}) as Dictionary).get("form", {}) if lk.get("head_look") is Dictionary else {}
	var crest := str(form.get("crest", ""))
	if hs == "hood":
		cast("hood_fringe", 1, 3)
	if hs == "crown" or hs == "circlet" and crest == "crown":
		lay("circlet")
		lay("crown_ring")
	elif hs == "helmet":
		lay("helmet_visor" if str(form.get("visor", "")) != "" else "helmet")
	elif has_part(hs):
		lay(hs)
	else:
		lay("helmet")
	if crest == "crown":
		crest = "" if hs in ["circlet", "crown"] else "spikes"
	if crest != "":
		if hs in HATS and crest == "plume":
			crest = "plume_hat"
		elif not has_part("crest_" + crest):
			crest = "spikes"
		lay("crest_" + crest)


# ---------- 바탕·마무리 ----------

## 바깥 둘레: 검은 윤곽 한 줄 + 그늘 쪽(오른쪽) 안쪽에 찬 가장자리 빛
func _rim() -> void:
	for y in range(1, H):
		var row := y * W
		for x in range(1, W - 1):
			var i := row + x
			var v := buf[i]
			if v == 0 or v <= 7:
				continue
			if buf[i + 1] == 0 and buf[i - 1] == 0 and buf[i - W] == 0 and (y == H - 1 or buf[i + W] == 0):
				buf[i] = 0  # 모자에 가리고 남은 외톨이 점
				continue
			var base := v - (v - 1) % 7
			if buf[i + 1] == 0 or buf[i - 1] == 0 or buf[i - W] == 0:
				buf[i] = base
		for x in range(W - 3, 40, -1):
			var i := row + x
			var v := buf[i]
			if v > 7 and buf[i + 1] != 0 and buf[i + 2] == 0 and (v - 1) % 7 > 0:
				buf[i] = v - (v - 1) % 7 + 6


func image(lk: Dictionary, skin_kind: String) -> Image:
	_rim()
	var pal := _palette(lk, skin_kind)
	# 윤곽이 어두운 인물(검은 머리·두건)은 바탕을 밝혀 실루엣이 서게 한다
	var lum := 0.0
	var cnt := 0
	for y in range(5, 78, 2):
		for x in range(3, W - 3):
			var i := y * W + x
			if buf[i] != 0 and (buf[i + 1] == 0 or buf[i - 1] == 0):
				var j := i + 2 if buf[i - 1] == 0 else i - 3
				lum += Color.hex(_swap(pal[buf[clampi(j, 0, buf.size() - 1)]])).get_luminance()
				cnt += 1
	lum /= maxi(cnt, 1)
	var bg := Color(0.5, 0.5, 0.54).lerp(hex(lk.get("tunic"), "#6b5a48"), 0.4)
	bg = _m(bg, (0.33 if lum < 0.2 else (0.27 if lum < 0.34 else 0.21)) / maxf(bg.get_luminance(), 0.05))
	var ring := [_m(bg, 1.3).to_abgr32(), _m(bg, 1.12).to_abgr32(), _m(bg, 0.94).to_abgr32(), _m(bg, 0.78).to_abgr32()]
	var out := PackedInt32Array()
	out.resize(W * H)
	for y in H:
		var v := (y - 40) / 70.5
		for x in W:
			var i := y * W + x
			var k := buf[i]
			if k != 0:
				out[i] = pal[k]
			else:
				var u := (x - 36) / 61.3
				var d := u * u + v * v
				out[i] = ring[0 if d < 0.176 else (1 if d < 0.436 else (2 if d < 0.81 else 3))]
	return Image.create_from_data(W, H, false, Image.FORMAT_RGBA8, out.to_byte_array())


static func _swap(v: int) -> int:
	return ((v & 0xff) << 24) | ((v >> 8 & 0xff) << 16) | ((v >> 16 & 0xff) << 8) | 0xff

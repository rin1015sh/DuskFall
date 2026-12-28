extends Control
## 행동·주문·기능 아이콘(표현 계층). 그림은 구운 그림판 한 장(assets/icons/skills.png + skills.json — tools/art/skill_icons/bake.py):
##   스킬마다 '큰 문양 + 작은 문양 + 속성 색' 하나씩(tools/art/skill_icons/recipes.txt). 색 = 피해 종류·학파·클래스, 큰 문양 = 무엇을 하나.
##   그림판에 없는 스킬·"glyph:<문양>:<#색>"은 같은 그림판의 흰 문양 원판(m:<문양>)에 계열 색을 입힌다.
## 아래 붓획 문양(_motif)은 클래스 인장(crest_icon.gd)이 전용 문장이 없을 때만 쓴다.
## kind = 행동 키(attack, wa_sweep, feature:second_wind, spell:fireball, drink:potion_of_healing ...).

const S := preload("res://scenes/ui/ui_style.gd")

## 계열 색
const FAM_BASE := {
	"common": Color(1.0, 0.74, 0.32), "cunning": Color(0.74, 0.52, 1.0), "weapon": Color(0.62, 0.82, 0.98), "item": Color(1.0, 0.45, 0.42),
	"physical": Color(0.82, 0.84, 0.88), "heal": Color(0.45, 1.0, 0.6),
	"stealth": Color(0.68, 0.69, 0.72),  # 숨기(은신) — 회색(2026-12-12 사용자)
}
## 피해 종류·학파 색은 ui_style 단일 출처(검토 P2-12)
static var FAM: Dictionary = FAM_BASE.merged(S.DAMAGE_COL).merged(S.SCHOOL_COL)

## 공용·무기·아이템·기능·존재 행동: [문양, 계열]
const ACTIONS := {
	"attack": ["sword", "common"], "ranged_attack": ["bow", "common"], "offhand_attack": ["dagger", "common"], "jump": ["jump", "common"],
	"shove": ["shove", "common"], "throw": ["throw", "common"], "dash": ["chevrons", "common"], "disengage": ["shield", "common"],
	"hide": ["eye_slash", "stealth"], "help": ["plus", "common"], "dip": ["drop", "common"], "stand_up": ["up_arrow", "common"], "break_free": ["up_arrow", "common"],
	"switch_weapons": ["swap", "common"],
	"cunning_dash": ["chevrons", "cunning"], "cunning_disengage": ["shield", "cunning"], "cunning_hide": ["eye_slash", "cunning"],
	"sneak_melee": ["dagger_eye", "cunning"], "sneak_ranged": ["bow_eye", "cunning"],
	"drink": ["flask", "item"], "feed": ["flask_hand", "item"], "throw_potion": ["flask_arc", "item"], "shoot_arrow": ["bow", "item"], "coat": ["drop", "item"],
	"entity:spiritual_weapon": ["sword", "force"], "entity:flaming_sphere": ["orb", "fire"], "entity:mage_hand": ["hand", "conjuration"],
}

## 클래스 기능: 기능 데이터 glyph(문양)와 클래스 데이터 color(색). 종족 기능은 공용 색.
static func _feature_icon(fid: String) -> Array:
	for cls: Dictionary in RulesDB.entries("class"):
		var feats: Array = cls.get("features", []).duplicate()
		for sc: Dictionary in cls.get("subclasses", []):
			feats.append_array(sc.get("features", []))
		for f: Dictionary in feats:
			if f["id"] == fid:
				return [str(f.get("glyph", "sparkle")), Color(str(cls.get("color", "#ffbd52")))]
	return ["sparkle", FAM["common"]]



var kind := ""
var dim := false
var _c := Vector2.ZERO
var _k := 1.0
var _col := Color.WHITE


# ---------- 구운 그림판(2026-12-28) ----------
const SHEET := "res://assets/icons/skills.png"
const SHEET_JSON := "res://assets/icons/skills.json"
## 데이터의 옛 문양 이름 → 그림판 문양
const ALIAS := {"sweep": "arcslash", "topple": "faller", "hamstring": "boot", "pommel": "stars", "surge": "bolt2", "breath": "wind", "crosshair": "target",
	"skull_rays": "skull_rays", "heart_plus": "heart_beat", "heal_cross": "cross", "up_arrows": "ups", "down_arrows": "downs", "swirl": "vortex",
	"voice_slash": "lips_x", "mend": "cycle", "resize": "bigsmall", "spike": "thorn", "darts": "rays3", "rays": "rays3", "flame_cone": "flamefan",
	"shard": "icicle", "spore": "spores", "run": "runner", "up_arrow": "up", "flask_hand": "flask", "flask_arc": "flask", "jump": "jumper",
	"dagger_eye": "dagger", "bow_eye": "bow"}
static var _sheet := {}  # skills.json
static var _tex: Texture2D
var _box: StyleBoxFlat


static func _load_sheet() -> void:
	if _sheet.is_empty():
		_sheet = JSON.parse_string(FileAccess.get_file_as_string(SHEET_JSON))
		_tex = load(SHEET)


## 그림판에서 이 스킬의 칸 번호(없으면 -1)
static func cell_of(key: String) -> int:
	_load_sheet()
	var at: Dictionary = _sheet["at"]
	if at.has(key):
		return int(at[key])
	var base := key.get_slice(":", 0)  # drink:<물약> → drink
	return int(at[base]) if base != key and base != "glyph" and at.has(base) else -1


static func glyph_cell(glyph: String) -> int:
	_load_sheet()
	return int(_sheet["at"].get("m:" + str(ALIAS.get(glyph, glyph)), _sheet["at"]["m:sparkle"]))


static func _region(i: int) -> Rect2:
	var c := float(_sheet["cell"])
	return Rect2(i % int(_sheet["cols"]) * c, i / int(_sheet["cols"]) * c, c, c)


## 스킬의 대표 색(설명 카드 테두리 등)
static func color_of(key: String) -> Color:
	_load_sheet()
	var col: Dictionary = _sheet["color"]
	var k := key if col.has(key) else key.get_slice(":", 0)
	return Color(str(col[k])) if col.has(k) else spec(key)[1]


## 그림 조각(다른 화면 — 설명 카드의 흐린 큰 그림)
static func texture_of(key: String) -> AtlasTexture:
	var i := cell_of(key)
	var a := AtlasTexture.new()
	a.region = _region(i if i >= 0 else glyph_cell(str(spec(key)[0])))
	a.atlas = _tex
	return a


func _draw_sheet() -> void:
	var d := minf(size.x, size.y)
	var r := Rect2((size - Vector2(d, d)) / 2.0, Vector2(d, d))
	var i := cell_of(kind)
	var tint := Color.WHITE
	if i < 0:
		var sp := spec(kind)
		i = glyph_cell(str(sp[0]))
		tint = (sp[1] as Color).lerp(Color.WHITE, 0.12)
		if _box == null:
			_box = StyleBoxFlat.new()
		_box.bg_color = Color(0.03, 0.03, 0.04).lerp(sp[1], 0.14)
		_box.set_corner_radius_all(int(d * 0.14))
		draw_style_box(_box, r.grow(-d * 0.045))
	if dim:
		tint *= Color(0.42, 0.42, 0.46, 0.7)
	draw_texture_rect_region(_tex, r, _region(i), tint)


static func has_icon(_key: String) -> bool:
	return true  # 모든 행동·주문(모르는 것은 계열 색 별 문양)


## 행동 키 → [문양, 색]
static func spec(key: String) -> Array:
	if key.begins_with("glyph:"):  # 문양 직접: glyph:<문양>:<#색> (생성 화면 클래스 아이콘 — 클래스 데이터 glyph·color)
		return [key.get_slice(":", 1), Color(key.get_slice(":", 2))]
	if ACTIONS.has(key):
		return [ACTIONS[key][0], FAM[ACTIONS[key][1]]]
	var base := key.get_slice(":", 0)
	if ACTIONS.has(base):
		return [ACTIONS[base][0], FAM[ACTIONS[base][1]]]
	if key.begins_with("wa_"):
		return [str(RulesDB.get_entry("weapon_action", key).get("glyph", "sword")), FAM["weapon"]]  # 무기 액션 데이터 glyph
	if key.begins_with("spell:"):
		var sid := key.trim_prefix("spell:")
		var sp := RulesDB.get_entry("spell", sid)
		if sp.has("icon"):
			return [str(sp["icon"]["glyph"]), FAM.get(str(sp["icon"]["family"]), FAM["evocation"])]  # 주문 데이터 icon
		return ["star", FAM.get(sp.get("school", ""), FAM["evocation"])]
	if key.begins_with("feature:"):
		return _feature_icon(key.trim_prefix("feature:"))
	return ["star", FAM["common"]]


# ---------- 구운 아이콘(렉 줄이기 2026-11-29) ----------
# 붓획 아이콘은 선·원 수십 개라 매 프레임 그리면 아이콘 하나에 그리기 호출 ~25번(단축 막대만 600번↑).
# 처음 한 번 작은 창(SubViewport)에 그려 그림으로 구워 두고, 그다음부터는 그림 한 장(미리 곱한 알파)을 붙인다.
# 굽기 전·화면이 없는 실행(헤드리스)에서는 붓획을 그대로 그린다.
static var bake := true
static var _baked := {}  # 키 → Texture2D
static var _pending := {}  # 키 → 기다리는 아이콘들
static var _premult: CanvasItemMaterial
var baking := false


func _bake_key() -> String:
	return "%s|%s|%dx%d" % [kind, dim, int(size.x), int(size.y)]


## 굽기용 사본에 더 넘길 것(상속 — CrestIcon.style)
func _setup_copy(_ic: Control) -> void:
	pass


func _request_bake(key: String) -> void:
	if _pending.has(key):
		(_pending[key] as Array).append(weakref(self))
		return
	_pending[key] = [weakref(self)]
	var vp := SubViewport.new()
	vp.transparent_bg = true
	vp.size = Vector2i(maxi(int(size.x), 1), maxi(int(size.y), 1))
	vp.render_target_update_mode = SubViewport.UPDATE_ONCE
	var ic: Control = (get_script() as Script).new()
	ic.kind = kind
	ic.dim = dim
	ic.baking = true
	ic.size = size
	_setup_copy(ic)
	vp.add_child(ic)
	get_tree().root.add_child.call_deferred(vp)
	var done := func() -> void:
		var img := vp.get_texture().get_image()
		if img != null and not img.is_empty():
			_baked[key] = ImageTexture.create_from_image(img)
		for w: WeakRef in _pending.get(key, []):
			var o: Object = w.get_ref()
			if o != null:
				(o as CanvasItem).queue_redraw()
		_pending.erase(key)
		vp.queue_free()
	# 그 창이 그려진 뒤(두 번째 프레임 끝) 그림을 가져간다
	var st := {"wait": 2, "fn": null}
	st["fn"] = func() -> void:
		st["wait"] = int(st["wait"]) - 1
		if int(st["wait"]) <= 0:
			RenderingServer.frame_post_draw.disconnect(st["fn"])
			done.call()
	RenderingServer.frame_post_draw.connect(st["fn"])


func _init() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS


func _draw() -> void:
	_draw_sheet()
	_c = size / 2.0
	_k = minf(size.x, size.y) / 40.0
	_col = Color(1, 1, 1, 0.45 if dim else 1.0)
	_shape_mark(shape_of(kind))


## 붓획으로(인장이 이어 쓴다)
func _draw_strokes() -> void:
	if bake and not baking and size.x >= 1.0 and DisplayServer.get_name() != "headless" and is_inside_tree():
		var key := _bake_key()
		if _baked.has(key):
			if _premult == null:
				_premult = CanvasItemMaterial.new()
				_premult.blend_mode = CanvasItemMaterial.BLEND_MODE_PREMULT_ALPHA
			material = _premult
			draw_texture(_baked[key], Vector2.ZERO)
			return
		_request_bake(key)
	material = null
	var sp := spec(kind)
	_c = size / 2.0
	_k = minf(size.x, size.y) / 40.0
	_col = sp[1]
	if dim:
		_col = Color(_col.lerp(Color(0.5, 0.5, 0.5), 0.6), 0.45)
	# 바탕: 검은 원 + 아주 옅은 계열 색 안개
	draw_circle(_c, 19.5 * _k, Color(0.02, 0.02, 0.025))
	draw_circle(_c, 15.0 * _k, Color(_col, 0.07))
	_motif(sp[0])


## 주문 범위 모양(2026-12-25 C12): 같은 문양을 쓰는 주문(불꽃 7종 등)을 모양으로 가른다 — 원·원뿔·선·네모. 단일 대상은 없음
static func shape_of(key: String) -> String:
	if not key.begins_with("spell:"):
		return ""
	var area: Variant = RulesDB.get_entry("spell", key.trim_prefix("spell:")).get("area")
	if area == null:
		return ""
	return {"sphere": "ring", "cylinder": "ring", "emanation": "aura", "cone": "cone", "line": "line", "cube": "square"}.get(str((area as Dictionary).get("shape", "")), "")


## 오른쪽 위 모서리에 작게(주문 레벨 숫자는 오른쪽 아래, 비용 점은 왼쪽 위라 비어 있다)
func _shape_mark(shape: String) -> void:
	if shape == "":
		return
	var c := _p(13.2, -13.2)
	var r := 4.6 * _k
	var col := Color(0.96, 0.9, 0.76, _col.a)
	draw_circle(c, r + 2.6 * _k, Color(0.02, 0.02, 0.025, 0.92))
	var w := maxf(1.2, 1.5 * _k)
	match shape:
		"ring":
			draw_arc(c, r, 0.0, TAU, 20, col, w, true)
		"aura":  # 나를 둘러싼 범위 — 가운데 점
			draw_arc(c, r, 0.0, TAU, 20, col, w, true)
			draw_circle(c, r * 0.36, col)
		"cone":
			draw_colored_polygon(PackedVector2Array([c + Vector2(-r, r * 0.9), c + Vector2(-r * 0.1, -r), c + Vector2(r, r * 0.1)]), col)
		"line":
			draw_line(c + Vector2(-r, r), c + Vector2(r, -r), col, w * 1.6, true)
		"square":
			draw_rect(Rect2(c - Vector2(r, r) * 0.85, Vector2(r, r) * 1.7), col, false, w)


# ---------- 붓획 도구(빛 번짐 3겹 + 심) ----------

func _p(x: float, y: float) -> Vector2:
	return _c + Vector2(x, y) * _k


func L(pts: Array, w: float = 1.0) -> void:
	var pv := PackedVector2Array()
	for q: Vector2 in pts:
		pv.append(_p(q.x, q.y))
	var base := 2.7 * _k * w
	draw_polyline(pv, Color(_col, 0.10 * _col.a), base * 3.4, true)
	draw_polyline(pv, Color(_col, 0.22 * _col.a), base * 2.0, true)
	draw_polyline(pv, _col, base, true)
	draw_polyline(pv, Color(_col.lightened(0.65), 0.85 * _col.a), base * 0.38, true)
	# 붓끝: 끝점을 둥글게
	for q: Vector2 in [pts[0], pts[pts.size() - 1]]:
		draw_circle(_p(q.x, q.y), base * 0.5, _col)


func A(x: float, y: float, r: float, a0: float, a1: float, w: float = 1.0) -> void:
	var pts: Array = []
	var n := maxi(8, int(absf(a1 - a0) * 8))
	for i in n + 1:
		var a := lerpf(a0, a1, float(i) / n)
		pts.append(Vector2(x + cos(a) * r, y + sin(a) * r))
	L(pts, w)


func D(x: float, y: float, r: float) -> void:
	draw_circle(_p(x, y), r * _k * 2.2, Color(_col, 0.15 * _col.a))
	draw_circle(_p(x, y), r * _k, _col)
	draw_circle(_p(x, y), r * _k * 0.45, Color(_col.lightened(0.7), _col.a))


func V2(x: float, y: float) -> Vector2:
	return Vector2(x, y)


# ---------- 문양 ----------

func _motif(m: String) -> void:
	match m:
		"sword":
			L([V2(-11, 11), V2(10, -10)]); L([V2(-13, 5), V2(-5, 13)]); L([V2(-14, 14), V2(-10, 10)], 1.2)
		"bow":
			A(-4, 0, 13, -1.25, 1.25); L([V2(0, -12), V2(0, 12)], 0.5); L([V2(-9, 0), V2(13, 0)], 0.8); L([V2(9, -4), V2(13, 0), V2(9, 4)], 0.8)
		"dagger":
			L([V2(-8, 8), V2(9, -9)]); L([V2(-11, 4), V2(-4, 11)]); D(-11, 11, 1.6)
		"dagger_eye":
			L([V2(-10, 10), V2(6, -6)]); L([V2(-12, 6), V2(-6, 12)]); _eye(6, -6, 0.55)
		"bow_eye":
			A(-6, 0, 12, -1.2, 1.2); L([V2(-10, 0), V2(9, 0)], 0.8); _eye(8, 8, 0.5)
		"jump":
			A(0, 9, 13, PI + 0.35, TAU - 0.35); L([V2(8, 1), V2(12, 5), V2(15, -1)], 0.8); L([V2(-14, 13), V2(14, 13)], 0.5)
		"shove":
			for y: float in [-6.0, 0.0, 6.0]:
				L([V2(-13, y), V2(3, y)], 0.7)
			L([V2(3, -11), V2(13, 0), V2(3, 11)])
		"throw":
			A(0, 11, 14, PI + 0.45, TAU - 0.7, 0.7); D(10, -5, 3.2)
		"chevrons":
			L([V2(-12, -10), V2(-3, 0), V2(-12, 10)]); L([V2(-1, -10), V2(8, 0), V2(-1, 10)]); L([V2(9, -6), V2(13, 0), V2(9, 6)], 0.6)
		"shield":
			L([V2(0, -14), V2(11, -9), V2(9, 5), V2(0, 14), V2(-9, 5), V2(-11, -9), V2(0, -14)]); L([V2(0, -8), V2(0, 8)], 0.6)
		"eye":
			_eye(0, 0, 1.0)
		"eye_slash":
			_eye(0, 0, 1.0); L([V2(-13, 11), V2(13, -11)], 0.8)
		"plus":
			L([V2(0, -12), V2(0, 12)]); L([V2(-12, 0), V2(12, 0)])
		"drop":
			L([V2(0, -14), V2(8, 2), V2(7, 8), V2(0, 12), V2(-7, 8), V2(-8, 2), V2(0, -14)])
		"drops":
			for q: Vector2 in [V2(-7, -4), V2(6, -7), V2(0, 7)]:
				L([q + V2(0, -6), q + V2(4, 1), q + V2(0, 4), q + V2(-4, 1), q + V2(0, -6)], 0.75)
		"up_arrow":
			L([V2(0, 13), V2(0, -10)]); L([V2(-8, -3), V2(0, -12), V2(8, -3)])
		"swap":
			L([V2(-12, -5), V2(10, -5)], 0.8); L([V2(6, -10), V2(12, -5), V2(6, 0)], 0.8)
			L([V2(12, 6), V2(-10, 6)], 0.8); L([V2(-6, 1), V2(-12, 6), V2(-6, 11)], 0.8)
		"flask", "flask_hand", "flask_arc":
			var s := 0.65 if m == "flask_arc" else 1.0
			var o := V2(6, -3) if m == "flask_arc" else V2(0, 0)
			L([o + V2(-3, -12) * s, o + V2(-3, -4) * s, o + V2(-10, 6) * s, o + V2(-6, 12) * s, o + V2(6, 12) * s, o + V2(10, 6) * s, o + V2(3, -4) * s, o + V2(3, -12) * s])
			L([o + V2(-7, 5) * s, o + V2(7, 5) * s], 0.6)
			if m == "flask_hand":
				A(0, 14, 9, PI + 0.3, TAU - 0.3, 0.6)
			elif m == "flask_arc":
				A(-4, 12, 12, PI + 0.6, TAU - 1.1, 0.6)
		"sweep":
			L([V2(-9, 9), V2(9, -9)]); A(0, 0, 14, -2.8, -0.2, 0.8)
		"hamstring":
			L([V2(-12, -2), V2(10, -2)]); L([V2(-6, 4), V2(-2, 10), V2(2, 4)], 0.7); L([V2(4, 4), V2(8, 10), V2(12, 4)], 0.7)
		"pommel":
			D(0, 0, 4.0)
			for i in 8:
				var a := TAU * i / 8.0
				L([V2(cos(a) * 8, sin(a) * 8), V2(cos(a) * 13, sin(a) * 13)], 0.6)
		"topple":
			L([V2(-11, -11), V2(6, 6)]); L([V2(-12, 12), V2(12, 12)], 0.8); L([V2(6, 0), V2(6, 6), V2(0, 6)], 0.8)
		"spear":
			L([V2(-13, 13), V2(9, -9)]); L([V2(6, -13), V2(13, -13), V2(13, -6)]); L([V2(7, -7), V2(13, -13)], 0.6)
		"breath":
			A(-3, -2, 8, -0.5, 4.2); A(5, 4, 6, 2.6, 7.0, 0.8); D(-11, 10, 2.0)
		"surge":
			L([V2(-12, 12), V2(-4, 2), V2(-8, 2), V2(2, -12)]); L([V2(3, 12), V2(9, 3), V2(6, 3), V2(13, -8)], 0.7)
		"crosshair":
			A(0, 0, 10, 0, TAU, 0.8); L([V2(0, -15), V2(0, -6)], 0.7); L([V2(0, 6), V2(0, 15)], 0.7)
			L([V2(-15, 0), V2(-6, 0)], 0.7); L([V2(6, 0), V2(15, 0)], 0.7); D(0, 0, 1.6)
		"sparkle":
			L([V2(0, -14), V2(0, 14)], 0.7); L([V2(-14, 0), V2(14, 0)], 0.7)
			L([V2(-8, -8), V2(8, 8)], 0.5); L([V2(8, -8), V2(-8, 8)], 0.5); D(0, 0, 2.5)
		"skull", "skull_rays":
			A(0, -2, 9, PI * 0.85, PI * 2.15)
			L([V2(-7, 4), V2(-5, 11), V2(5, 11), V2(7, 4)], 0.8)
			D(-4, -2, 2.2); D(4, -2, 2.2)
			if m == "skull_rays":
				for i in 5:
					var a := -PI * 0.9 + i * 0.45
					L([V2(cos(a) * 13, sin(a) * 13 - 2), V2(cos(a) * 17, sin(a) * 17 - 2)], 0.5)
		"heart", "heart_plus":
			L([V2(0, 12), V2(-11, 1), V2(-11, -6), V2(-6, -11), V2(0, -6), V2(6, -11), V2(11, -6), V2(11, 1), V2(0, 12)])
			if m == "heart_plus":
				L([V2(0, -4), V2(0, 5)], 0.6); L([V2(-4, 0), V2(4, 0)], 0.6)
		"heal_cross":
			L([V2(-4, -13), V2(4, -13), V2(4, -4), V2(13, -4), V2(13, 4), V2(4, 4), V2(4, 13), V2(-4, 13), V2(-4, 4), V2(-13, 4), V2(-13, -4), V2(-4, -4), V2(-4, -13)], 0.8)
		"up_arrows", "down_arrows":
			var d := 1.0 if m == "down_arrows" else -1.0
			for x: float in [-7.0, 7.0]:
				L([V2(x, -10 * d), V2(x, 9 * d)], 0.7); L([V2(x - 5, 4 * d), V2(x, 10 * d), V2(x + 5, 4 * d)], 0.7)
		"moon":
			A(0, 0, 12, 0.6, 5.7); A(5, -2, 9, 1.2, 5.1, 0.7)
		"spiral":
			var pts: Array = []
			for i in 40:
				var a := i * 0.4
				pts.append(V2(cos(a) * (2 + i * 0.32), sin(a) * (2 + i * 0.32)))
			L(pts, 0.75)
		"mask":
			L([V2(-14, -6), V2(14, -6), V2(12, 4), V2(4, 7), V2(0, 3), V2(-4, 7), V2(-12, 4), V2(-14, -6)], 0.85)
			D(-6, -1, 2.0); D(6, -1, 2.0)
		"chains":
			for q: Vector2 in [V2(-7, -7), V2(0, 0), V2(7, 7)]:
				A(q.x, q.y, 5, 0, TAU, 0.6)
		"lock":
			A(0, -5, 6, PI, TAU, 0.8); L([V2(-9, -3), V2(9, -3), V2(9, 12), V2(-9, 12), V2(-9, -3)]); D(0, 5, 1.8)
		"key":
			A(-6, -6, 6, 0, TAU, 0.8); L([V2(-2, -2), V2(12, 12)]); L([V2(8, 8), V2(12, 4)], 0.7); L([V2(5, 5), V2(9, 1)], 0.7)
		"counter":
			A(0, 0, 12, 0, TAU, 0.9); L([V2(-9, 9), V2(9, -9)])
		"rune":
			L([V2(0, -13), V2(0, 13)]); L([V2(0, -6), V2(8, -12)], 0.7); L([V2(0, 2), V2(-8, -4)], 0.7); L([V2(0, 8), V2(8, 13)], 0.7)
			A(0, 0, 16, 0, TAU, 0.4)
		"wing":
			L([V2(-13, 8), V2(-6, -4), V2(4, -11), V2(13, -12)])
			L([V2(-10, 9), V2(-2, 2), V2(9, -3)], 0.7); L([V2(-7, 11), V2(1, 8), V2(8, 6)], 0.6)
		"feather":
			L([V2(-12, 13), V2(10, -11)], 0.7)
			for i in 5:
				var t := -6.0 + i * 3.5
				L([V2(t, -t), V2(t - 7 + i, -t - 3 - i)], 0.5)
				L([V2(t, -t), V2(t + 3 + i, -t + 7 - i)], 0.5)
		"swirl":
			A(0, 0, 11, 0.3, 5.0); A(0, 0, 6, 3.4, 7.8, 0.7); D(0, 0, 1.6)
		"cloud":
			A(-6, 2, 6, 1.6, 4.9); A(1, -3, 7, 3.4, 6.2); A(8, 2, 5, 4.4, 7.9); L([V2(-6, 8), V2(9, 8)], 0.8)
		"wind":
			for y: float in [-7.0, 0.0, 7.0]:
				L([V2(-13, y), V2(6, y)], 0.7)
				A(6, y - 3, 3, -PI / 2, PI / 2, 0.6)
		"waves":
			for r: float in [5.0, 10.0, 15.0]:
				A(-8, 0, r, -0.9, 0.9, 0.8)
		"web":
			for i in 6:
				var a := TAU * i / 6.0
				L([V2(0, 0), V2(cos(a) * 14, sin(a) * 14)], 0.5)
			A(0, 0, 6, 0, TAU, 0.5); A(0, 0, 11, 0, TAU, 0.5)
		"voice":
			L([V2(-12, -4), V2(-6, -4), V2(0, -10), V2(0, 10), V2(-6, 4), V2(-12, 4), V2(-12, -4)], 0.8)
			A(2, 0, 6, -0.8, 0.8, 0.6); A(2, 0, 11, -0.8, 0.8, 0.6)
		"voice_slash":
			L([V2(-12, -4), V2(-6, -4), V2(0, -10), V2(0, 10), V2(-6, 4), V2(-12, 4), V2(-12, -4)], 0.8); L([V2(-14, 12), V2(14, -12)], 0.7)
		"hand":
			L([V2(-6, 13), V2(-8, 0), V2(-8, -8)], 0.8); L([V2(-3, -1), V2(-3, -13)], 0.7); L([V2(2, -1), V2(2, -14)], 0.7)
			L([V2(7, 0), V2(7, -11)], 0.7); L([V2(8, 4), V2(12, -3)], 0.7); L([V2(-6, 13), V2(6, 13), V2(9, 5)], 0.8)
		"book":
			L([V2(0, -9), V2(-12, -12), V2(-12, 10), V2(0, 13), V2(12, 10), V2(12, -12), V2(0, -9), V2(0, 13)], 0.8)
		"resize":
			L([V2(-12, -12), V2(12, 12)], 0.7); L([V2(-12, -4), V2(-12, -12), V2(-4, -12)], 0.7); L([V2(12, 4), V2(12, 12), V2(4, 12)], 0.7)
		"spike":
			L([V2(-12, 12), V2(10, -10)]); L([V2(5, -12), V2(12, -12), V2(12, -5)], 0.8); A(-4, 4, 5, 0, TAU, 0.5)
		"arrow":
			L([V2(-12, 12), V2(11, -11)]); L([V2(4, -12), V2(12, -12), V2(12, -4)]); L([V2(-12, 6), V2(-9, 9), V2(-6, 12)], 0.6)
		"leaf":
			L([V2(-11, 12), V2(-4, 0), V2(4, -8), V2(12, -12)], 0.6); A(4, 4, 11, -2.4, -0.2, 0.9); A(-4, -4, 11, 0.7, 2.9, 0.9)
		"mend":
			L([V2(-12, 12), V2(12, -12)], 0.8); L([V2(-12, -12), V2(12, 12)], 0.8); A(0, 0, 5, 0, TAU, 0.6)
		"dome":
			A(0, 6, 13, PI, TAU); L([V2(-15, 6), V2(15, 6)], 0.8); D(0, 2, 2.0)
		"sun":
			A(0, 0, 6, 0, TAU, 0.9)
			for i in 8:
				var a := TAU * i / 8.0
				L([V2(cos(a) * 10, sin(a) * 10), V2(cos(a) * 14, sin(a) * 14)], 0.6)
		"star":
			L([V2(0, -14), V2(4, -4), V2(14, 0), V2(4, 4), V2(0, 14), V2(-4, 4), V2(-14, 0), V2(-4, -4), V2(0, -14)], 0.8)
		"flame":
			L([V2(0, 13), V2(-9, 4), V2(-7, -4), V2(-2, -1), V2(-3, -13), V2(6, -5), V2(9, 4), V2(0, 13)])
			L([V2(0, 10), V2(-3, 4), V2(0, -1), V2(3, 4), V2(0, 10)], 0.6)
		"flame_cone":
			# 손에서 부채꼴로 뻗는 불꽃 혀 셋
			for a: float in [-1.15, -0.7, -0.25]:
				var d := V2(cos(a), sin(a))
				var n := V2(-d.y, d.x)
				var b := V2(-12, 11)
				L([b, b + d * 9 + n * 3, b + d * 14 - n * 2, b + d * 22], 0.7)
		"fireball":
			A(2, -2, 8, 0, TAU, 1.0); L([V2(-4, 4), V2(-13, 13)], 0.8); L([V2(-2, 8), V2(-9, 14)], 0.5); L([V2(-8, 0), V2(-14, 6)], 0.5)
		"orb":
			A(0, 0, 9, 0, TAU, 1.0); A(0, 0, 14, 0.5, 2.0, 0.5); A(0, 0, 14, 3.6, 5.1, 0.5); D(-3, -3, 2.0)
		"snowflake":
			for i in 3:
				var a := PI * i / 3.0
				L([V2(cos(a) * 13, sin(a) * 13), V2(-cos(a) * 13, -sin(a) * 13)], 0.7)
			for i in 6:
				var a := TAU * i / 6.0
				var tip := V2(cos(a) * 9, sin(a) * 9)
				L([tip + V2(cos(a + 2.4) * 4, sin(a + 2.4) * 4), tip, tip + V2(cos(a - 2.4) * 4, sin(a - 2.4) * 4)], 0.5)
		"shard":
			L([V2(-12, 12), V2(-4, -2), V2(8, -13), V2(4, 2), V2(-12, 12)], 0.85); L([V2(-4, -2), V2(4, 2)], 0.5)
		"bolt":
			L([V2(3, -14), V2(-6, 1), V2(2, 1), V2(-4, 14)]); L([V2(8, -6), V2(4, 0), V2(9, 0), V2(5, 7)], 0.6)
		"darts":
			for y: float in [-8.0, 0.0, 8.0]:
				L([V2(-12, y + 4), V2(10, y - 3)], 0.7)
				D(10, y - 3, 1.7)
		"rays":
			for y: float in [-8.0, 0.0, 8.0]:
				L([V2(-13, y + 6), V2(13, y - 6)], 0.7)
		# 하위 클래스 문양(2026-12-06 — 레벨 업·생성 화면 하위 클래스 칸, 클래스 데이터 subclasses[].glyph)
		"axe":
			L([V2(-10, 13), V2(8, -9)]); L([V2(2, -14), V2(13, -9), V2(13, -2), V2(6, -3), V2(2, -14)], 0.85)
		"paw":
			A(0, 5, 6, 0, TAU, 0.85)
			for q: Vector2 in [V2(-9, -4), V2(-3, -10), V2(4, -10), V2(10, -4)]:
				D(q.x, q.y, 2.4)
		"mountain":
			L([V2(-14, 11), V2(-4, -7), V2(1, 0), V2(6, -11), V2(14, 11), V2(-14, 11)], 0.85)
			L([V2(3, -6), V2(6, -11), V2(9, -6)], 0.5)
		"skull":
			A(0, -3, 10, PI * 0.85, PI * 2.15, 0.85)
			L([V2(-8, 3), V2(-6, 9), V2(6, 9), V2(8, 3)], 0.85)
			D(-4, -2, 2.4); D(4, -2, 2.4); L([V2(-3, 12), V2(-3, 9)], 0.5); L([V2(3, 12), V2(3, 9)], 0.5)
		"spore":
			A(0, 0, 12, PI, TAU, 0.9); L([V2(-12, 0), V2(12, 0)], 0.8); L([V2(-3, 0), V2(-3, 12), V2(3, 12), V2(3, 0)], 0.75)
			D(-6, -5, 1.6); D(3, -8, 1.6); D(8, -3, 1.4)
		"crown":
			L([V2(-12, 8), V2(-13, -7), V2(-6, 0), V2(0, -11), V2(6, 0), V2(13, -7), V2(12, 8), V2(-12, 8)], 0.85)
			D(0, 3, 1.8)
		"tentacle":
			var tp: Array = []
			for i in 24:
				var t := i / 23.0
				tp.append(V2(-10 + t * 16 + sin(t * 7.0) * 4, 13 - t * 24))
			L(tp, 0.9); A(6, -11, 3, 0, TAU, 0.6)
			A(-6, 4, 2, 0, TAU, 0.4); A(-1, -3, 2, 0, TAU, 0.4)
		_:
			L([V2(0, -14), V2(4, -4), V2(14, 0), V2(4, 4), V2(0, 14), V2(-4, 4), V2(-14, 0), V2(-4, -4), V2(0, -14)], 0.8)


func _eye(x: float, y: float, s: float) -> void:
	var pts: Array = []
	for i in 13:
		var a := i / 12.0
		pts.append(V2(x + lerpf(-13, 13, a) * s, y - sin(a * PI) * 8 * s))
	for i in 13:
		var a := 1.0 - i / 12.0
		pts.append(V2(x + lerpf(-13, 13, a) * s, y + sin(a * PI) * 8 * s))
	L(pts, 0.8 if s >= 1.0 else 0.55)
	D(x, y, 3.0 * s)

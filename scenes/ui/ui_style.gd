extends RefCounted
## 화면 공통 스타일(표현 계층). BG3 화면의 '어두운 갈색 바탕 + 청동·금 테두리 + 둥근 장식 틀' 느낌을
## 채도를 낮춘 색과 둥근 모서리로 만든다. 그림 에셋 없이 StyleBoxFlat과 _draw로 그린다.

## 색(채도 낮춤)
const BG := Color(0.075, 0.062, 0.052, 0.94)
const BG_DEEP := Color(0.045, 0.037, 0.032, 0.97)
const BG_SLOT := Color(0.11, 0.095, 0.08, 1.0)
const BRONZE := Color(0.50, 0.39, 0.24)
const BRONZE_DARK := Color(0.30, 0.23, 0.14)
const GOLD := Color(0.78, 0.64, 0.38)
const GOLD_SOFT := Color(0.66, 0.55, 0.36)
const TEXT := Color(0.86, 0.80, 0.68)
const TEXT_DIM := Color(0.60, 0.55, 0.46)
const HP := Color(0.55, 0.16, 0.13)
const HP_ENEMY := Color(0.55, 0.16, 0.13)
const HP_ALLY := Color(0.30, 0.48, 0.27)
const DIVIDER := Color(0.50, 0.39, 0.24)  # 청동(2027-01-02 — 붉은 선이 칸보다 먼저 보였다)
## 턴 자원(BG3: 행동 초록 원, 보너스 주황 삼각, 반응 보라 마름모, 이동 노랑)
const ACTION := Color(0.36, 0.55, 0.30)
const BONUS := Color(0.72, 0.47, 0.20)
const REACTION := Color(0.50, 0.36, 0.62)
const MOVE := Color(0.72, 0.60, 0.28)
const FREE := Color(0.52, 0.52, 0.50)
## 경고·실패 글(채도 낮춘 붉은색)
const WARN := Color(0.88, 0.45, 0.38)
## 색 표 단일 출처(검토 P2-12 — 피해 종류·학파·등급이 화면마다 따로 있었다). 밝은 색 = 글·아이콘·빛, 짙은 색은 *_deep()로.
const DAMAGE_COL := {"fire": Color(1.0, 0.55, 0.2), "cold": Color(0.6, 0.85, 1.0), "lightning": Color(0.7, 0.72, 1.0),
	"acid": Color(0.66, 0.92, 0.28), "poison": Color(0.5, 0.85, 0.38), "necrotic": Color(0.66, 0.5, 0.78), "radiant": Color(1.0, 0.9, 0.5),
	"force": Color(0.8, 0.6, 1.0), "psychic": Color(0.95, 0.52, 0.85), "thunder": Color(0.7, 0.68, 1.0)}
const SCHOOL_COL := {"abjuration": Color(0.4, 0.72, 1.0), "conjuration": Color(1.0, 0.75, 0.35), "divination": Color(0.6, 0.95, 1.0),
	"enchantment": Color(1.0, 0.55, 0.78), "evocation": Color(1.0, 0.7, 0.5), "illusion": Color(0.68, 0.5, 1.0),
	"necromancy": Color(0.5, 0.9, 0.55), "transmutation": Color(1.0, 0.65, 0.4)}
## 등급 색(BG3 — 일반 무색·고급 초록·희귀 파랑·매우 희귀 분홍·전설 노랑, 2026-12-08 사용자 확인)
const RARITY_COL := {"common": Color(0.82, 0.8, 0.76), "uncommon": Color(0.38, 0.78, 0.42), "rare": Color(0.36, 0.6, 0.95),
	"very_rare": Color(0.92, 0.42, 0.78), "legendary": Color(0.96, 0.8, 0.28), "artifact": Color(0.95, 0.35, 0.3)}
## 생성 화면·레벨 업 창 바탕(해질녘 — 어두운 보라 갈색 + 가운데 호박빛 둥근 빛), 강조 단추 청동(옛 청록 — 게임 화면과 같은 톤, 검토 P2-12)
const SCREEN_BG := Color("17131a")
const SCREEN_GLOW := Color(0.42, 0.28, 0.18, 0.75)
const SCREEN_GLOW_EDGE := Color(0.09, 0.07, 0.11, 0.0)
const ACCENT := Color(0.40, 0.30, 0.15)
const ACCENT_HOVER := Color(0.50, 0.38, 0.19)
## 단상(생성 화면 인형 발밑) 돌 색
const STAGE := Color(0.62, 0.5, 0.32)

const Ornate := preload("res://scenes/ui/ornate_box.gd")  # 장식 틀(2026-12-08 UI 보강)
const FONT_BODY := "res://assets/fonts/NotoSansKR-Regular.otf"
const FONT_TITLE := "res://assets/fonts/SongMyung-Regular.ttf"

static var _theme: Theme = null


## 짙은 학파 색(행동 칸 원 바탕 — 밝은 색을 바탕색 쪽으로)
static func school_deep(school: String) -> Color:
	return SCHOOL_COL.get(school, Color(0.6, 0.62, 0.66)).lerp(BG_DEEP, 0.55).lerp(Color(0.5, 0.45, 0.4), 0.15)


## 짙은 등급 색(소지품 칸 바탕·테). 보통은 청동.
static func rarity_deep(rar: String) -> Color:
	if rar == "common" or not RARITY_COL.has(rar):
		return BRONZE_DARK
	return RARITY_COL[rar].lerp(BG_DEEP, 0.5)


static func cost_color(cost: String) -> Color:
	return {"action": ACTION, "attack": ACTION, "bonus": BONUS, "reaction": REACTION, "free": FREE}.get(cost, FREE)


static func title_font() -> Font:
	return load(FONT_TITLE) if ResourceLoader.exists(FONT_TITLE) else ThemeDB.fallback_font


## 둥근 판(창·막대 바탕). radius가 크면 BG3처럼 둥근 틀.
static func panel(radius: int = 14, border: Color = BRONZE, bg: Color = BG, width: int = 2) -> Ornate:
	var sb := Ornate.new()
	sb.kind = "window" if width >= 2 else "tooltip"  # 장식 틀(ornate_box.gd — 그라데이션·겹선·모서리 문양)
	sb.bg_color = bg
	sb.border_color = border
	sb.set_border_width_all(width)
	sb.set_corner_radius_all(radius)
	sb.set_content_margin_all(10)
	sb.shadow_color = Color(0, 0, 0, 0.55)
	sb.shadow_size = 6
	return sb


## 아이콘 칸: 어두운 바탕, 가는 청동 테두리, 살짝 둥근 모서리.
static func slot(border: Color = BRONZE_DARK, selected: bool = false) -> Ornate:
	var sb := Ornate.new()
	sb.kind = "slot"  # 오목한 칸(위 어둡게·아래 밝은 테), 고르면 금빛 + 모서리 마름모
	sb.bg_color = BG_SLOT
	sb.border_color = GOLD if selected else border
	sb.set_border_width_all(2 if selected else 1)
	sb.set_corner_radius_all(5)
	sb.glow = 1.0 if selected else 0.0
	sb.set_content_margin_all(3)  # 그림이 테두리 안에(테두리 밖으로 삐져나오지 않게)
	return sb


## 아이템 칸: 등급 색 테두리 + 바탕에도 같은 색을 옅게(일반은 보통 칸)
static func item_slot(rar: String) -> Ornate:
	var sb := slot(rarity_deep(rar))
	if rar != "common" and RARITY_COL.has(rar):
		sb.bg_color = BG_SLOT.lerp(RARITY_COL[rar], 0.17)
	return sb


## 알약 모양 탭·버튼
static func pill(active: bool = false) -> Ornate:
	var sb := Ornate.new()
	sb.kind = "pill"  # 볼록한 단추(위 밝게·빛 줄), 켜진 것은 양끝 마름모
	sb.glow = 1.0 if active else 0.0
	sb.bg_color = Color(0.20, 0.15, 0.11) if active else Color(0.10, 0.085, 0.07)
	sb.border_color = GOLD_SOFT if active else BRONZE_DARK
	sb.set_border_width_all(1)
	sb.set_corner_radius_all(12)
	sb.content_margin_left = 14
	sb.content_margin_right = 14
	sb.content_margin_top = 3
	sb.content_margin_bottom = 3
	return sb


## 눌린 버튼(검토 2026-12-06 P1-4): 한 단계 어둡게 + 글자 1px 내려감 — hover와 다르게(iPad는 hover가 없다)
static func pill_pressed() -> Ornate:
	var sb := pill(true)
	sb.bg_color = Color(0.075, 0.06, 0.045)
	sb.border_color = GOLD
	sb.content_margin_top = 4
	sb.content_margin_bottom = 2
	sb.shadow_size = 0
	return sb


## 쓸 수 없는 버튼: 어둡게·테두리 없음
static func pill_disabled() -> Ornate:
	var sb := pill(false)
	sb.bg_color = Color(0.07, 0.06, 0.05, 0.75)
	sb.border_color = Color(BRONZE_DARK, 0.25)
	return sb


## 쓸 수 없는 아이콘 칸(단축 막대): 어두운 바탕·테두리 없음
static func slot_off() -> Ornate:
	var sb := slot()
	sb.bg_color = Color(0.04, 0.035, 0.03, 0.85)
	sb.border_color = Color(BRONZE_DARK, 0.2)
	return sb


## 눌린 아이콘 칸: 어둡게 + 금 테두리
static func slot_pressed() -> Ornate:
	var sb := slot(GOLD, true)
	sb.bg_color = Color(0.03, 0.025, 0.02)
	sb.shadow_size = 0
	return sb


static func bar_fill(color: Color) -> StyleBox:
	return Ornate.fill_box(color, 3)  # 볼록한 채움(위 밝게)


static func bar_bg() -> Ornate:
	var sb := Ornate.new()
	sb.kind = "bar"  # 파인 홈
	sb.bg_color = Color(0.05, 0.04, 0.035)
	sb.border_color = BRONZE_DARK
	sb.set_border_width_all(1)
	sb.set_corner_radius_all(3)
	return sb


## 진행 막대(HP·이동·무게) 하나 만들기
static func bar(color: Color, size: Vector2) -> ProgressBar:
	var b := ProgressBar.new()
	b.custom_minimum_size = size
	b.show_percentage = false
	b.add_theme_stylebox_override("fill", bar_fill(color))
	b.add_theme_stylebox_override("background", bar_bg())
	b.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return b


static func title(text: String, size: int = 18) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_override("font", title_font())
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", GOLD)
	return l


## 덩굴 달린 가운데 제목(BG3 '〰 상태 〰' — ornate_parts.SectionTitle). 창 안 소제목은 이것으로.
static func section(text: String, size: int = 15) -> Control:
	return load("res://scenes/ui/ornate_parts.gd").SectionTitle.new(text, size)


## 화면 전체에 쓰는 테마: 글꼴·글자색·버튼·툴팁·스크롤 막대.
static func theme() -> Theme:
	if _theme != null:
		return _theme
	var t := Theme.new()
	if ResourceLoader.exists(FONT_BODY):
		t.default_font = load(FONT_BODY)
	t.default_font_size = 14
	for cls: String in ["Label", "Button", "CheckBox", "RichTextLabel"]:
		t.set_color("font_color", cls, TEXT)
	t.set_color("default_color", "RichTextLabel", TEXT)
	t.set_color("font_hover_color", "Button", Color(1, 0.93, 0.78))
	t.set_color("font_pressed_color", "Button", GOLD)
	t.set_color("font_disabled_color", "Button", TEXT_DIM)
	t.set_color("font_color", "CheckBox", TEXT)
	t.set_stylebox("normal", "Button", pill(false))
	t.set_stylebox("hover", "Button", pill(true))
	t.set_stylebox("pressed", "Button", pill_pressed())
	t.set_stylebox("disabled", "Button", pill_disabled())
	t.set_stylebox("focus", "Button", StyleBoxEmpty.new())
	t.set_stylebox("panel", "PanelContainer", panel())
	var le := pill(false)  # 글 입력칸(검색 — BG3: 가는 테 칸)
	le.bg_color = Color(0.04, 0.033, 0.028)
	le.content_margin_left = 10
	t.set_stylebox("normal", "LineEdit", le)
	var lef := le.duplicate()
	lef.border_color = GOLD_SOFT
	t.set_stylebox("focus", "LineEdit", lef)
	t.set_color("font_color", "LineEdit", TEXT)
	t.set_color("font_placeholder_color", "LineEdit", TEXT_DIM)
	var sep := Ornate.new()
	sep.kind = "sep"
	sep.border_color = BRONZE
	t.set_stylebox("separator", "HSeparator", sep)
	t.set_constant("separation", "HSeparator", 10)
	var tip := panel(10, BRONZE, BG_DEEP, 1)
	tip.set_content_margin_all(8)
	t.set_stylebox("panel", "TooltipPanel", tip)
	t.set_color("font_color", "TooltipLabel", TEXT)
	t.set_font_size("font_size", "TooltipLabel", 13)
	var grab := pill(false)  # 스크롤 손잡이도 볼록하게
	grab.bg_color = BRONZE_DARK
	grab.border_color = BRONZE
	grab.set_corner_radius_all(3)
	grab.set_content_margin_all(0)
	t.set_stylebox("grabber", "VScrollBar", grab)
	t.set_stylebox("grabber_highlight", "VScrollBar", grab)
	var sc := bar_bg()
	sc.bg_color = Color(0.03, 0.025, 0.02, 0.6)
	sc.set_corner_radius_all(3)
	t.set_stylebox("scroll", "VScrollBar", sc)
	_theme = t
	return t


## 걷기 시트 앞모습에서 얼굴·상반신을 잘라 초상으로 쓴다(전용 초상 그림이 없어서).
static func portrait_tex(c: Node, region: Rect2 = Rect2(144 + 14, 6, 44, 44)) -> Texture2D:
	# 인형으로 그리는 몬스터(art.doll)도 같은 화가가 그린다(2026-12-23). 옛 그림: --portrait=classic
	var classic := "--portrait=classic" in OS.get_cmdline_user_args()
	var doll_ok: bool = load("res://scripts/rules/cutout.gd").enabled_for(c) and not (classic and c.has_meta("monster"))
	if doll_ok and region.size.y < 100 and load("res://scenes/battle/cutout_rig.gd").pixel:
		# 도트 화면 얼굴 초상: 코드로 그린 도트 흉상(scenes/ui/pixel_portrait.gd — 필드 인형과 같은 모습 데이터)
		return load("res://scenes/ui/pixel_portrait%s.gd" % ("_classic" if classic else "")).texture_for(c)
	if doll_ok:
		# 컷아웃(룰북 1단계): 숨은 앞모습 그림에서 얼굴(작은 영역) 또는 전신(큰 영역)을 잘라 쓴다
		var tex: Texture2D = load("res://scenes/battle/cutout_portraits.gd").texture_for(c)
		if tex != null:
			var at2 := AtlasTexture.new()
			at2.atlas = tex
			var Cut: Variant = load("res://scripts/rules/cutout.gd")
			var regs: Dictionary = Cut.portrait_regions(str(Cut.look(c)["template"]))
			var reg: Rect2 = regs["body"] if region.size.y >= 100 else regs["face"]
			var k: float = load("res://scenes/battle/cutout_portraits.gd").dot_scale()
			at2.region = Rect2(reg.position * k, reg.size * k)  # 도트 그림 초상은 줄여 그렸다
			return at2
	var art: Dictionary = c.get_meta("art", {})
	if art.has("sheet") and ResourceLoader.exists(art["sheet"]):
		var at := AtlasTexture.new()
		at.atlas = load(art["sheet"])
		at.region = region
		return at
	if art.has("image") and ResourceLoader.exists(art["image"]):
		return load(art["image"])
	return null


## 작은 칸(턴 순서·이니셔티브·탭)에 넣는 얼굴 그림. 도트 초상이 아니면 portrait_tex 그대로.
static func face_tex(c: Node) -> Texture2D:
	return framed_tex(c, Vector2(68, 74), 3.0)


## 얼굴이 가운데에 오게 자른 초상(size = 보여 줄 도트, low = 아래 HP 글자에 가리는 만큼 — pixel_portrait.framed)
static func framed_tex(c: Node, size: Vector2, low := 0.0) -> Texture2D:
	var t := portrait_tex(c)
	var P: GDScript = load("res://scenes/ui/pixel_portrait.gd")
	return P.framed(c, size, low) if t is ImageTexture and t.get_width() == P.W * P.UP else t


## 초상 그림 칸의 필터(4배 도트 + 밉맵 → 어떤 크기에서도 도트가 고르다)
static func crisp(t: CanvasItem) -> void:
	t.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS


## 장식 틀: 둥근 바탕 + 바깥 청동선 + 안쪽 가는 금선 + 위·아래 가운데 마름모 장식.
class OrnateFrame extends Control:
	var radius := 16.0
	var fill := BG
	var ornaments := true

	func _draw() -> void:
		var sb := Ornate.new()  # 장식 틀(ornate_box — 겹선·모서리 문양·위아래 마름모)
		sb.bg_color = fill
		sb.border_color = BRONZE
		sb.set_border_width_all(2)
		sb.set_corner_radius_all(int(radius))
		sb.shadow_size = 8
		sb.ornament = ornaments
		draw_style_box(sb, Rect2(Vector2.ZERO, size))


## 원형 초상: 원 안에 그림, 청동 고리 두 겹, 아래에 HP 글자.
class CirclePortrait extends Control:
	var texture: Texture2D
	var ring := BRONZE
	var hp_text := ""
	var hp_ratio := 1.0

	func _draw() -> void:
		var c := size / 2.0
		var r := minf(size.x, size.y) / 2.0 - 4
		draw_circle(c, r + 3, Color(0, 0, 0, 0.6))
		draw_circle(c, r, BG_SLOT)
		if texture != null:
			_draw_circle_texture(c, r - 1)
		# HP 고리(아래 반원에서 빨간 호)
		draw_arc(c, r - 1, deg_to_rad(90 - 180 * hp_ratio), deg_to_rad(90 + 180 * hp_ratio), 48, Color(HP, 0.9), 4.0, true)
		draw_arc(c, r + 1, 0, TAU, 64, ring, 3.0, true)
		draw_arc(c, r + 5, 0, TAU, 64, Color(GOLD, 0.5), 1.5, true)
		if hp_text != "":
			var f: Font = ThemeDB.fallback_font
			var w := 70.0
			var box := Rect2(Vector2(c.x - w / 2, size.y - 20), Vector2(w, 18))
			var sb := Ornate.new()  # 볼록한 알약 칸(명암·끝 마름모)
			sb.kind = "pill"
			sb.bg_color = BG_DEEP
			sb.border_color = BRONZE
			sb.set_border_width_all(1)
			sb.set_corner_radius_all(9)
			sb.glow = true
			draw_style_box(sb, box)
			draw_string(f, Vector2(box.position.x, box.position.y + 14), hp_text, HORIZONTAL_ALIGNMENT_CENTER, w, 13, TEXT)

	## 원 모양 다각형에 그림을 입힌다(아틀라스면 그 영역의 UV로).
	func _draw_circle_texture(c: Vector2, r: float) -> void:
		var tex: Texture2D = texture
		var uv_rect := Rect2(0, 0, 1, 1)
		if texture is AtlasTexture:
			var at := texture as AtlasTexture
			tex = at.atlas
			var full := Vector2(tex.get_size())
			uv_rect = Rect2(at.region.position / full, at.region.size / full)
		var shown := uv_rect.size * Vector2(tex.get_size())
		if shown.y > shown.x:  # 세로로 긴 초상은 얼굴이 있는 위쪽을 정사각으로 잘라 넣는다(눌리지 않게)
			uv_rect.size.y *= shown.x / shown.y
		var pts := PackedVector2Array()
		var uvs := PackedVector2Array()
		for i in 48:
			var a := TAU * i / 48.0
			var d := Vector2(cos(a), sin(a))
			pts.append(c + d * r)
			uvs.append(uv_rect.position + (d * 0.5 + Vector2(0.5, 0.5)) * uv_rect.size)
		draw_polygon(pts, PackedColorArray([Color.WHITE]), uvs, tex)


## 아이콘을 차분하게(채도를 낮추고 따뜻한 색을 조금 섞음). dim = 쓸 수 없을 때 더 어둡게.
## 행동·상태 그림 전용 — 아이템 도트 아이콘에는 쓰지 않는다(색이 죽는다, 2026-12-23).
static func icon_material(dim: bool = false) -> ShaderMaterial:
	var sh := Shader.new()
	sh.code = """shader_type canvas_item;
uniform float sat = 0.55;
uniform float bright = 0.95;
void fragment() {
	vec4 c = texture(TEXTURE, UV) * COLOR;
	float g = dot(c.rgb, vec3(0.299, 0.587, 0.114));
	vec3 m = mix(vec3(g), c.rgb, sat) * vec3(1.0, 0.95, 0.86) * bright;
	COLOR = vec4(m, c.a);
}"""
	var m := ShaderMaterial.new()
	m.shader = sh
	m.set_shader_parameter("sat", 0.15 if dim else 0.55)
	m.set_shader_parameter("bright", 0.45 if dim else 0.95)
	return m


## 아이템 아이콘(BG3식 정사각형 클로즈업, 2026-11-30): 아이템 데이터 icon(assets/items/<icon>.webp — 세로로 긴 그림이 많다)에서
## 투명 여백을 잘라 내고 정사각형 칸을 꽉 채우게 자른다. 초점 = 아이콘 이름으로 — 칼·단검은 손잡이, 도끼·둔기·창·지팡이는 머리,
## 갑옷·투구는 목·어깨(위), 활·석궁·장갑·장화는 가운데. 정사각형에 가까운 그림(물약·반지)은 여백만 자른다. 캐시.
static var _icon_cache := {}
const ICON_HILT := ["sword", "dagger", "blade", "knife", "rapier", "scimitar", "sabre", "saber", "sickle", "katana"]
const ICON_HEAD := ["axe", "mace", "hammer", "club", "spear", "halberd", "staff", "pike", "glaive", "trident", "spike", "flail", "morningstar", "maul", "javelin", "lance", "wand", "rod"]
const ICON_TOP := ["chainmail", "plate", "armor", "armour", "mail", "robe", "tunic", "vest", "coat", "cloak", "leather", "helm", "hood", "hat", "brigandine", "cuirass", "breastplate"]


static func icon_focus(icon: String) -> String:
	var n := icon.to_lower()
	for k: String in ICON_HILT:
		if n.contains(k):
			return "hilt"
	for k: String in ICON_TOP:
		if n.contains(k):
			return "top"
	for k: String in ICON_HEAD:
		if n.contains(k):
			return "head"
	return "mid"


## 그림 하나를 정사각형 클로즈업 영역으로: 돌려줌 = 원본 그림 안 Rect2i(밖으로 나가면 투명으로 채운다)
static func icon_square(used: Rect2i, focus: String) -> Rect2i:
	var w := used.size.x
	var h := used.size.y
	if h <= w * 1.25 and w <= h * 1.25:
		var s0 := maxi(w, h)
		return Rect2i(used.position + Vector2i((w - s0) / 2, (h - s0) / 2), Vector2i(s0, s0))
	var s := maxi(mini(w, h), int(maxf(w, h) * 0.42))
	var cx := used.position.x + w / 2
	var cy := used.position.y + h / 2
	if h > w:
		match focus:
			"hilt":
				cy = used.position.y + int(h * 0.8)
			"head", "top":
				cy = used.position.y + s / 2
	var x0 := cx - s / 2
	var y0 := clampi(cy - s / 2, used.position.y, used.end.y - s) if h >= s else cy - s / 2
	return Rect2i(x0, y0, s, s)


## 도트 아이콘 아틀라스(48×48, tools/icon_bake.gd가 굽는다: 장비 = 입은 모형 사진, 나머지 = 종류 틀)
const ICON_ATLAS := "res://assets/icons/items.png"
const ICON_INDEX := "res://assets/icons/items.json"
static var _atlas: Texture2D
static var _atlas_idx := {}
static var _atlas_cell := 48
static var _atlas_cols := 32


## 아이템 도트 아이콘: 아틀라스 칸 → (아직 안 구운 새 장비) 바탕 모양의 칸 → (안 구운 소모품) 실행 중 종류 틀로 그림 → null(옛 그림으로)
static func pixel_icon(item: String) -> Texture2D:
	if _atlas == null and ResourceLoader.exists(ICON_ATLAS):
		_atlas = load(ICON_ATLAS)
		var f := FileAccess.open(ICON_INDEX, FileAccess.READ)
		if f != null:
			var d: Dictionary = JSON.parse_string(f.get_as_text())
			_atlas_idx = d.get("index", {})
			_atlas_cell = int(d.get("cell", 32))
			_atlas_cols = int(d.get("cols", 32))
	var key := "px:" + item
	if _icon_cache.has(key):
		return _icon_cache[key]
	var tex: Texture2D = null
	var Eq := preload("res://scripts/rules/equipment.gd")
	var cell := item if _atlas_idx.has(item) else Eq.base_of(item)
	if _atlas != null and _atlas_idx.has(cell):
		var n := int(_atlas_idx[cell])
		var at := AtlasTexture.new()
		at.atlas = _atlas
		at.region = Rect2((n % _atlas_cols) * _atlas_cell, int(n / _atlas_cols) * _atlas_cell, _atlas_cell, _atlas_cell)
		tex = at
	else:
		var e: Dictionary = Eq.entry(item)
		if not e.is_empty() and str(e.get("icon_path", "")) == "":
			tex = ImageTexture.create_from_image(load("res://scenes/ui/icon_paint.gd").paint_id(item))  # 새 아이템(아직 안 구움)
	_icon_cache[key] = tex
	return tex


static func item_icon(item: String) -> Texture2D:
	var px_tex := pixel_icon(item)
	if px_tex != null:
		return px_tex
	var Eq := preload("res://scripts/rules/equipment.gd")
	var e: Dictionary = Eq.entry(item)
	var ic := str(e.get("icon", Eq.entry(Eq.base_of(item)).get("icon", "")))
	var path := "res://assets/items/%s.webp" % ic
	if str(e.get("icon_path", "")) != "" and ResourceLoader.exists(str(e["icon_path"])):
		path = str(e["icon_path"])  # 시체 아이템 = 몬스터 그림
		ic = ""
	elif ic == "" or not ResourceLoader.exists(path):
		path = "res://assets/items/ration.webp"
	if _icon_cache.has(path):
		return _icon_cache[path]
	var src: Texture2D = load(path)
	var img := src.get_image()
	if img == null:
		_icon_cache[path] = src
		return src
	if img.is_compressed():
		img.decompress()
	img.convert(Image.FORMAT_RGBA8)
	var used := img.get_used_rect()
	if used.size.x <= 0:
		_icon_cache[path] = src
		return src
	var r := icon_square(used, icon_focus(ic))
	var out := Image.create(r.size.x, r.size.y, false, Image.FORMAT_RGBA8)
	out.fill(Color(0, 0, 0, 0))
	var src_r := r.intersection(Rect2i(Vector2i.ZERO, img.get_size()))
	out.blit_rect(img, src_r, src_r.position - r.position)
	var tex := ImageTexture.create_from_image(out)
	_icon_cache[path] = tex
	return tex

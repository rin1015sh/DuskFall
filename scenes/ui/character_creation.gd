extends Control
## 캐릭터 생성 화면(BG3 배치 — 2026-12-04): 왼쪽 진행 목록(오리진 → 종족 → 하위 종족 → 직업 → 하위 직업 → 배경 → 능력치 → 기능 → 주문 → 외형 → 이름),
## 왼쪽 큰 창(아이콘 격자·설명), 가운데 실제 게임 인형(doll_rig — 같은 창 1화소 = 그림 1도트, 화면 외곽선처럼 제 색 sel-out, 돌려 보기),
## 오른쪽 요약(초상·종족 클래스·능력치·HP/AC·특성·주문·숙련), 아래 [외형 수정]·[진행]·무작위 외모.
## 외형(appearance.json)은 spec.appearance에 담기고 게임에서도 같은 값으로 인형·초상을 그린다(Cutout.look).
## 실행: godot --path . res://scenes/ui/character_creation.tscn  (-- --shot=<png> --step=<id> --demo --class= --species=)
## 완료하면 created(spec)를 보낸다. 상태·검증은 creation_model.gd(CharacterBuilder). 화면 글은 한국어·영어(UiText.lang).

signal created(spec: Dictionary)

const Model := preload("res://scenes/ui/creation_model.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const Appearance := preload("res://scripts/rules/appearance.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const Doll := preload("res://scenes/battle/doll_rig.gd")
const Portrait := preload("res://scenes/ui/pixel_portrait.gd")
const ActionIcons := preload("res://scenes/ui/action_icons.gd")
const CrestIcon := preload("res://scenes/ui/crest_icon.gd")

const SKILL_NAMES := {"acrobatics": ["곡예", "Acrobatics"], "animal_handling": ["동물 조련", "Animal Handling"], "arcana": ["비전", "Arcana"],
	"athletics": ["운동", "Athletics"], "deception": ["기만", "Deception"], "history": ["역사", "History"], "insight": ["통찰", "Insight"],
	"intimidation": ["위협", "Intimidation"], "investigation": ["조사", "Investigation"], "medicine": ["의학", "Medicine"], "nature": ["자연", "Nature"],
	"perception": ["지각", "Perception"], "performance": ["공연", "Performance"], "persuasion": ["설득", "Persuasion"], "religion": ["종교", "Religion"],
	"sleight_of_hand": ["손재주", "Sleight of Hand"], "stealth": ["은신", "Stealth"], "survival": ["생존", "Survival"]}
const ABIL := {"str": ["근력", "STR"], "dex": ["민첩", "DEX"], "con": ["건강", "CON"], "int": ["지능", "INT"], "wis": ["지혜", "WIS"], "cha": ["매력", "CHA"]}
## 진행 단계: id → 이름
const STEP_NAMES := {"origin": ["오리진", "Origin"], "species": ["종족", "Race"], "lineage": ["하위 종족", "Subrace"], "class": ["직업", "Class"],
	"subclass": ["하위 직업", "Subclass"], "background": ["출신", "Background"], "abilities": ["능력치", "Abilities"], "skills": ["기술", "Skills"],
	"spells": ["주문", "Spells"], "appearance": ["외형", "Appearance"], "name": ["이름·완료", "Name & Finish"]}
const APP_TABS := {"body": ["체형", "Body"], "skin": ["피부", "Skin"], "hair_style": ["머리 모양", "Hair"], "hair_color": ["머리 색", "Hair Colour"],
	"eye_style": ["눈", "Eyes"], "eye_color": ["눈 색", "Eye Colour"], "beard": ["수염", "Facial Hair"], "horn_color": ["뿔 색", "Horns"]}
## 미리보기 인형 배율(창 1화소 → 화면 화소, 정수 — 도트가 고르게)
const DOLL_SCALE := 6
const RotateButton := preload("res://scenes/ui/rotate_button.gd")
const FACING_ORDER: Array = preload("res://scenes/battle/facing8.gd").ORDER  # 8방향 돌려 보기
## 무기·갑옷 훈련 이름(요약 창)
const TRAINING := {"simple": ["단순 무기", "Simple weapons"], "martial": ["군용 무기", "Martial weapons"], "light": ["경갑", "Light"],
	"medium": ["평갑", "Medium"], "heavy": ["중갑", "Heavy"], "shield": ["방패", "Shields"]}

const OUTLINE_SHADER := """
shader_type canvas_item;
// 화면 외곽선(pixel_outline)과 같은 sel-out: 윤곽 안쪽 1도트를 제 색의 어두운 쪽으로
void fragment() {
	vec4 c = texture(TEXTURE, UV);
	if (c.a > 0.5) {
		vec2 p = TEXTURE_PIXEL_SIZE;
		float e = texture(TEXTURE, UV + vec2(p.x, 0.0)).a * texture(TEXTURE, UV - vec2(p.x, 0.0)).a
			* texture(TEXTURE, UV + vec2(0.0, p.y)).a * texture(TEXTURE, UV - vec2(0.0, p.y)).a;
		if (e < 0.5) { c.rgb = mix(c.rgb * 0.55, vec3(0.10, 0.08, 0.14), 0.2); }
	}
	COLOR = c;
}
"""

var model := Model.new("fighter")
var step := "origin"
var app_tab := "body"
var visited := {"origin": true}
var _rng := RandomNumberGenerator.new()
var _args := {}
var _frames := 0
var _facing_i := 0
# 화면 조각
var _steps_box: VBoxContainer
var _panel_title: Label
var _panel_body: VBoxContainer
var _right_box: VBoxContainer
var _doll: Node3D
var _doll_vp: SubViewport
var _doll_rect: TextureRect
var _next_btn: Button
var _prev_btn: Button
var _look: Dictionary = {}
var _info: Dictionary = {}
var _icon_cache := {}


static func T(ko: String, en: String) -> String:
	return en if UiText.lang == "en" else ko


static func _tn(pair: Array) -> String:
	return T(str(pair[0]), str(pair[1]))


func _ready() -> void:
	model = Model.new("fighter")  # RulesDB가 _ready에서 데이터를 읽은 뒤에 만든다(씬을 바로 실행하면 멤버 초기화가 더 먼저)
	_rng.randomize()
	for a: String in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		_args[kv[0]] = kv[1] if kv.size() > 1 else "true"
	if _args.has("lang"):
		UiText.lang = _args["lang"]
	set_anchors_preset(Control.PRESET_FULL_RECT)
	theme = S.theme()
	_build_frame()
	if _args.has("demo"):
		_demo()
	if _args.has("class"):
		model.set_class(_args["class"])
	if _args.has("species"):
		model.set_species(_args["species"])
	if _args.has("lineage"):
		model.set_lineage(_args["lineage"])
	if _args.has("step"):
		step = _args["step"]
		for s: String in _steps():
			visited[s] = true
	if _args.has("tab"):
		app_tab = _args["tab"]
	_refresh()


## 재분배(캠프지기 — BG3): 옛 캐릭터의 이름·종족·배경·외형을 채워 연다. 취소하면 created({}) — 값을 치르지 않는다.
func start_respec(old: Dictionary) -> void:
	model.load_respec(old)
	var cancel := Button.new()
	cancel.text = T("취소", "Cancel")
	cancel.custom_minimum_size = Vector2(92, 40)
	cancel.pressed.connect(func() -> void: created.emit({}))
	_prev_btn.get_parent().add_child(cancel)
	_prev_btn.get_parent().move_child(cancel, 0)
	_refresh()


## 캡처용 예시 선택
func _demo() -> void:
	_demo_into(model)


## 예시 캐릭터 명세(battle_scene --create_demo 캡처 — 게임 화면에서 외형 확인)
static func demo_spec() -> Dictionary:
	var m := Model.new("fighter")
	_demo_into(m)
	m.appearance()
	return m.spec.duplicate(true)


static func _demo_into(model: RefCounted) -> void:
	model.set_class("sorcerer")
	model.set_species("drow")
	model.apply_recommended_scores()
	model.toggle_skill("arcana")
	model.toggle_skill("insight")
	model.set_appearance("body", "body_f")
	model.set_appearance("hair_style", "hair_long_bangs")
	model.set_appearance("eye_style", "eye_lashes")
	model.spec["name"] = {"ko": "엘라", "en": "Ella"}


func _process(_delta: float) -> void:
	_frames += 1
	if _args.has("shot") and _frames == 24:
		get_viewport().get_texture().get_image().save_png(_args["shot"])
		get_tree().quit()


# ---------- 틀 ----------

func _build_frame() -> void:
	# 바탕: 해질녘 빛 — 어두운 보라 갈색에 가운데 호박빛 둥근 빛
	var bg := ColorRect.new()
	bg.color = S.SCREEN_BG
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bg)
	var glow := TextureRect.new()
	var gt := GradientTexture2D.new()
	gt.fill = GradientTexture2D.FILL_RADIAL
	gt.fill_from = Vector2(0.5, 0.42)
	gt.fill_to = Vector2(0.5, 1.05)
	var g := Gradient.new()
	g.set_color(0, S.SCREEN_GLOW)
	g.set_color(1, S.SCREEN_GLOW_EDGE)
	gt.gradient = g
	glow.texture = gt
	glow.set_anchors_preset(Control.PRESET_FULL_RECT)
	glow.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(glow)
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	for side: String in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 14)
	add_child(margin)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	margin.add_child(row)
	# 1) 진행 목록
	_steps_box = VBoxContainer.new()
	_steps_box.custom_minimum_size = Vector2(140, 0)
	_steps_box.add_theme_constant_override("separation", 2)
	row.add_child(_steps_box)
	# 2) 왼쪽 큰 창
	var left := PanelContainer.new()
	left.custom_minimum_size = Vector2(372, 0)
	left.add_theme_stylebox_override("panel", S.panel(16))
	row.add_child(left)
	var lv := VBoxContainer.new()
	lv.add_theme_constant_override("separation", 8)
	left.add_child(lv)
	_panel_title = S.title("", 22)
	_panel_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lv.add_child(_panel_title)
	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	lv.add_child(scroll)
	_panel_body = VBoxContainer.new()
	_panel_body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_panel_body.add_theme_constant_override("separation", 10)
	scroll.add_child(_panel_body)
	# 3) 가운데: 인형 + 단상 + 아래 버튼
	var mid := VBoxContainer.new()
	mid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(mid)
	var stage := Control.new()
	stage.size_flags_vertical = Control.SIZE_EXPAND_FILL
	stage.mouse_filter = Control.MOUSE_FILTER_PASS
	mid.add_child(stage)
	var plat := Platform.new()
	plat.set_anchors_preset(Control.PRESET_FULL_RECT)
	plat.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage.add_child(plat)
	_doll_vp = SubViewport.new()
	_doll_vp.transparent_bg = true
	_doll_vp.own_world_3d = true
	_doll_vp.msaa_3d = Viewport.MSAA_DISABLED
	_doll_vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	add_child(_doll_vp)
	_doll = Doll.new()
	_doll.dot = Doll.BASE_DOT
	_doll_vp.add_child(_doll)
	_doll_rect = TextureRect.new()
	_doll_rect.texture = _doll_vp.get_texture()
	_doll_rect.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_doll_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_doll_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	var sm := ShaderMaterial.new()
	var sh := Shader.new()
	sh.code = OUTLINE_SHADER
	sm.shader = sh
	_doll_rect.material = sm
	_doll_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage.add_child(_doll_rect)
	stage.resized.connect(func() -> void: _place_doll(stage))
	# 돌려 보기
	var turn := HBoxContainer.new()
	turn.alignment = BoxContainer.ALIGNMENT_CENTER
	turn.add_theme_constant_override("separation", 8)
	mid.add_child(turn)
	for d: int in [-1, 1]:
		var b: Button = RotateButton.make(d)
		b.tooltip_text = T("돌려 보기", "Rotate")
		b.custom_minimum_size = Vector2(44, 32)
		b.pressed.connect(func() -> void:
			_facing_i = posmod(_facing_i + d, FACING_ORDER.size())
			_doll.set_facing(FACING_ORDER[_facing_i]))
		turn.add_child(b)
	var bar := HBoxContainer.new()
	bar.alignment = BoxContainer.ALIGNMENT_CENTER
	bar.add_theme_constant_override("separation", 10)
	mid.add_child(bar)
	_prev_btn = Button.new()
	_prev_btn.text = T("◀ 이전", "◀ Back")
	_prev_btn.custom_minimum_size = Vector2(92, 40)
	_prev_btn.pressed.connect(func() -> void: _go(-1))
	bar.add_child(_prev_btn)
	var app_btn := Button.new()
	app_btn.text = T("외형 수정", "Edit Appearance")
	app_btn.custom_minimum_size = Vector2(112, 40)
	app_btn.pressed.connect(func() -> void: _goto("appearance"))
	bar.add_child(app_btn)
	_next_btn = Button.new()
	_next_btn.custom_minimum_size = Vector2(128, 40)
	_next_btn.add_theme_stylebox_override("normal", _accent(false))
	_next_btn.add_theme_stylebox_override("hover", _accent(true))
	_next_btn.add_theme_stylebox_override("pressed", _accent(true))
	_next_btn.pressed.connect(func() -> void: _go(1))
	bar.add_child(_next_btn)
	var rnd := Button.new()
	rnd.text = T("무작위 외모", "Random Look")
	rnd.custom_minimum_size = Vector2(110, 32)
	rnd.pressed.connect(func() -> void:
		model.randomize_appearance(_rng)
		_refresh())
	turn.add_child(rnd)
	# 4) 오른쪽 요약
	var right := PanelContainer.new()
	right.custom_minimum_size = Vector2(262, 0)
	right.add_theme_stylebox_override("panel", S.panel(16))
	row.add_child(right)
	var rs := ScrollContainer.new()
	rs.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	right.add_child(rs)
	_right_box = VBoxContainer.new()
	_right_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_right_box.add_theme_constant_override("separation", 8)
	rs.add_child(_right_box)


func _accent(hover: bool) -> StyleBox:
	var sb := S.pill(true)
	sb.bg_color = S.ACCENT if not hover else S.ACCENT_HOVER
	sb.border_color = S.GOLD
	return sb


## 인형을 단상 위 가운데에(정수 배율 — 도트가 고르게)
func _place_doll(stage: Control) -> void:
	var px := _doll_vp.size
	var k := float(DOLL_SCALE)
	var fit := floorf(minf(stage.size.y * 0.95 / float(px.y), stage.size.x / float(px.x)))
	k = clampf(fit, 3.0, float(DOLL_SCALE + 1))
	var sz := Vector2(px) * k
	_doll_rect.size = sz
	_doll_rect.position = Vector2((stage.size.x - sz.x) * 0.5, stage.size.y * 0.9 - sz.y + _doll.foot_px() * k)


class Platform extends Control:
	## 인형이 선 둥근 단상(BG3 생성 화면의 원형 돌 단)
	func _draw() -> void:
		var c := Vector2(size.x * 0.5, size.y * 0.9)
		var rx := minf(size.x * 0.38, 190.0)
		for i in 4:
			var k := 1.0 - i * 0.18
			var col := Color(S.STAGE, 0.10 + i * 0.05) if i < 3 else Color(0.07, 0.06, 0.08, 0.55)
			_ellipse(c, rx * k, rx * k * 0.28, col)
		draw_arc(c, 1.0, 0, TAU, 2, Color.TRANSPARENT)

	func _ellipse(c: Vector2, rx: float, ry: float, col: Color) -> void:
		var pts := PackedVector2Array()
		for i in 48:
			var a := TAU * i / 48.0
			pts.append(c + Vector2(cos(a) * rx, sin(a) * ry))
		draw_colored_polygon(pts, col)


# ---------- 단계 ----------

func _steps() -> Array:
	var out: Array = ["origin", "species"]
	if not model.lineages(str(model.spec["species"])).is_empty() or not model.species_choices().is_empty():
		out.append("lineage")
	out.append("class")
	if not _subclasses().is_empty() or not model.class_choices().is_empty():
		out.append("subclass")
	out.append_array(["background", "abilities", "skills"])
	if not (_info.get("spells", []) as Array).is_empty():
		out.append("spells")
	out.append_array(["appearance", "name"])
	return out


func _subclasses() -> Array:
	var cls := RulesDB.get_entry("class", str(model.spec["class"]))
	return (cls.get("subclasses", []) as Array).filter(func(sc: Dictionary) -> bool: return int(sc.get("level", 3)) <= 1)


func _step_done(s: String) -> bool:
	if not visited.has(s):
		return false
	match s:
		"abilities":
			return model.points_left() == 0 and not (model.spec["bonus"] as Dictionary).is_empty()
		"skills":
			return (model.spec["skills"] as Array).size() == int(RulesDB.get_entry("class", str(model.spec["class"]))["skills"]["choose"])
		"name":
			return str(model.spec["name"].get("ko", "")) != "" and model.errors().is_empty()
	return true


func _goto(s: String) -> void:
	step = s
	visited[s] = true
	_refresh()


func _go(d: int) -> void:
	var st := _steps()
	var i := st.find(step)
	if d > 0 and i == st.size() - 1:
		_finish()
		return
	_goto(str(st[clampi(i + d, 0, st.size() - 1)]))


func _finish() -> void:
	if str(model.spec["name"].get("ko", "")).strip_edges() == "":
		model.spec["name"] = (RulesDB.get_entry("class", str(model.spec["class"]))["name"] as Dictionary).duplicate()  # 이름이 비면 직업 이름
	if model.errors().is_empty():
		model.appearance()
		created.emit(model.spec.duplicate(true))
	else:
		_goto("name")


# ---------- 다시 그리기 ----------

func _refresh() -> void:
	_update_info()
	var st := _steps()
	if not step in st:
		step = "origin"
	for ch in _steps_box.get_children():
		ch.queue_free()
	var head := S.title(T("캐릭터 생성", "Create Character"), 17)
	_steps_box.add_child(head)
	for s: String in st:
		var b := Button.new()
		var done := _step_done(s)
		b.text = ("◆ " if done else "◇ ") + _tn(STEP_NAMES[s]) + _step_hint(s)
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.custom_minimum_size = Vector2(140, 34)
		b.add_theme_stylebox_override("normal", S.pill(s == step))
		b.add_theme_color_override("font_color", S.GOLD if s == step else (S.TEXT if done else S.TEXT_DIM))
		b.add_theme_font_size_override("font_size", 13)
		b.pressed.connect(_goto.bind(s))
		_steps_box.add_child(b)
	for ch in _panel_body.get_children():
		ch.queue_free()
	_panel_title.text = _tn(STEP_NAMES[step])
	call("_page_" + step)
	_build_right()
	_doll.apply_look(_look)
	_doll_vp.size = _doll.canvas_px()
	_doll.set_facing(FACING_ORDER[_facing_i])
	var stage: Control = _doll_rect.get_parent()
	_place_doll(stage)
	var last := st.find(step) == st.size() - 1
	_next_btn.text = T("완료 ✓", "Finish ✓") if last else T("진행 ▶", "Continue ▶")
	_prev_btn.disabled = st.find(step) == 0


func _step_hint(s: String) -> String:
	match s:
		"abilities":
			return "  %d/27" % (27 - model.points_left())
		"skills":
			var cls := RulesDB.get_entry("class", str(model.spec["class"]))
			return "  %d/%d" % [(model.spec["skills"] as Array).size(), int(cls["skills"]["choose"])]
	return ""


## 명세로 생물을 한 번 만들어 미리보기 정보·인형 모습을 얻는다(실제 게임과 같은 장비·외형)
func _update_info() -> void:
	model.appearance()
	var r := Builder.build(model.spec)
	var c: Node = r.get("creature")
	if c == null:
		_info = {"errors": r.get("errors", [])}
		var sid := str(model.spec.get("lineage", "")) if str(model.spec.get("lineage", "")) != "" else str(model.spec["species"])
		_look = Cutout.look_for(sid, model.spec["appearance"], str(model.spec["class"]))
		return
	_look = Cutout.look(c)
	var feats: Array = []
	for fid: String in c.feature_data:
		feats.append(UiText.name_of(c.feature_data[fid].get("name", {"ko": fid, "en": fid})))
	_info = {"hp": c.hp_max, "ac": c.ac(), "speed": c.speed_tiles, "darkvision": c.darkvision_tiles, "abilities": c.abilities.duplicate(),
		"spells": c.spells.duplicate(), "features": feats, "errors": r.get("errors", [])}
	c.free()


# ---------- 공용 조각 ----------

## 아이콘 카드(격자 한 칸): 아이콘 + 이름, 고르면 금테
func _card(icon: Control, text: String, selected: bool, on_press: Callable, w := 84.0, tip := "") -> Button:
	var b := Button.new()
	b.custom_minimum_size = Vector2(w, w + 22.0)
	b.tooltip_text = tip if tip != "" else text
	b.add_theme_stylebox_override("normal", S.slot(S.BRONZE_DARK, selected))
	b.add_theme_stylebox_override("hover", S.slot(S.BRONZE, selected))
	b.add_theme_stylebox_override("pressed", S.slot(S.GOLD, true))
	b.pressed.connect(on_press)
	var v := VBoxContainer.new()
	v.set_anchors_preset(Control.PRESET_FULL_RECT)
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	v.add_theme_constant_override("separation", 2)
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(v)
	icon.custom_minimum_size = Vector2(w - 18.0, w - 18.0)
	icon.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(icon)
	var l := Label.new()
	l.text = text
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_font_size_override("font_size", 11)
	l.add_theme_color_override("font_color", S.GOLD if selected else S.TEXT)
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	l.custom_minimum_size = Vector2(w - 6.0, 0)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(l)
	return b


func _tex_icon(tex: Texture2D) -> TextureRect:
	var t := TextureRect.new()
	t.texture = tex
	t.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	t.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	return t


## 클래스·하위 클래스 인장(금속 메달 — crest_icon.gd)
func _crest(key: String, style: String) -> Control:
	var ic: Control = CrestIcon.new()
	ic.kind = key
	ic.style = style
	return ic


func _glyph_icon(key: String) -> Control:
	var ic: Control = ActionIcons.new()
	ic.kind = key
	return ic


## 도트 초상 그림(모습 → 40×40) — 같은 모습은 캐시
func _portrait(lk: Dictionary) -> Texture2D:
	var key := str(lk.get("key", JSON.stringify(lk)))
	if not _icon_cache.has(key):
		_icon_cache[key] = ImageTexture.create_from_image(Portrait.paint(lk, 0))
	return _icon_cache[key]


## 지금 외형에서 key 하나만 바꾼 초상
func _portrait_with(species: String, changes: Dictionary) -> Texture2D:
	var app: Dictionary = model.appearance().duplicate()
	app.merge(changes, true)
	var lk := Cutout.look_for(species, Appearance.normalized(app, species, str(model.spec.get("lineage", ""))), str(model.spec["class"]))
	return _portrait(lk)


func _grid(cols: int) -> GridContainer:
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", 6)
	g.add_theme_constant_override("v_separation", 6)
	_panel_body.add_child(g)
	return g


func _text(t: String, size := 13, col: Color = S.TEXT) -> Control:
	var l: Control = load("res://scenes/ui/term_text.gd").make(t, size, col, 360)  # 용어 링크(살펴보기 T)
	_panel_body.add_child(l)
	return l


func _sub(t: String) -> void:
	_panel_body.add_child(S.section(t, 15))


func _option_row(label: String, ids: Array, current: String, on_pick: Callable, name_fn: Callable) -> void:
	var h := HBoxContainer.new()
	var l := Label.new()
	l.text = label
	l.custom_minimum_size = Vector2(140, 0)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	h.add_child(l)
	var ob := OptionButton.new()
	ob.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	for i in ids.size():
		ob.add_item(name_fn.call(ids[i]), i)
		if ids[i] == current:
			ob.select(i)
	ob.item_selected.connect(func(i: int) -> void: on_pick.call(ids[i]))
	h.add_child(ob)
	_panel_body.add_child(h)


func _swatches(colors: Array, current: String, on_pick: Callable, names: Array = []) -> void:
	var g := _grid(8)
	for i in colors.size():
		var col := str(colors[i])
		var b := Button.new()
		b.custom_minimum_size = Vector2(38, 38)
		b.tooltip_text = names[i] if i < names.size() else col
		var on := Color(col).is_equal_approx(Color(current))
		for st: String in ["normal", "hover", "pressed"]:
			var sb := S.slot(S.BRONZE_DARK if st == "normal" else S.BRONZE, on)
			sb.bg_color = Color(col)
			sb.set_corner_radius_all(19)
			b.add_theme_stylebox_override(st, sb)
		b.pressed.connect(on_pick.bind(col))
		g.add_child(b)


func _training_name(x: String) -> String:
	if TRAINING.has(x):
		return _tn(TRAINING[x])
	var w := RulesDB.get_entry("weapon", x)
	return UiText.name_of(w["name"]) if w.has("name") else UiText.choice_name(x)


func _skill_name(s: String) -> String:
	return _tn(SKILL_NAMES[s]) if SKILL_NAMES.has(s) else s


func _feature_names(e: Dictionary) -> String:
	var names: Array = []
	for f: Dictionary in e.get("features", []):
		if int(f.get("level", 1)) <= 1:
			names.append(UiText.name_of(f.get("name", {"ko": str(f["id"]), "en": str(f["id"])})))
	return " · ".join(names)


# ---------- 단계별 창 ----------

func _page_origin() -> void:
	_text(T("직접 만든 모험가로 시작한다. 단계마다 고르거나, 한 번에 무작위로 정할 수 있다.",
		"Start as an adventurer of your own making. Choose step by step, or roll everything at once."), 13, S.TEXT_DIM)
	var g := _grid(3)
	g.add_child(_card(_tex_icon(_portrait(_look)), T("커스텀", "Custom"), true, func() -> void: _go(1), 110.0))
	var dice := _glyph_icon("glyph:swap:#c9a24a")
	g.add_child(_card(dice, T("무작위 설정", "Randomise"), false, func() -> void:
		model.randomize_all(_rng)
		for s: String in _steps():
			visited[s] = true
		_refresh(), 110.0, T("종족·직업·출신·능력치·기술·외형을 한꺼번에", "Race, class, background, abilities, skills and look at once")))


func _page_species() -> void:
	var g := _grid(4)
	for sid: String in model.species_list():
		var e := RulesDB.get_entry("species", sid)
		var body := str(model.appearance().get("body", "body_m"))
		var lk := Cutout.look_for(sid, Appearance.defaults(sid, Builder.lineage_of({"species": sid}), body), str(model.spec["class"]))
		g.add_child(_card(_tex_icon(_portrait(lk)), UiText.name_of(e["name"]), sid == str(model.spec["species"]), func() -> void:
			model.set_species(sid)
			_refresh()))
	var sp := RulesDB.get_entry("species", str(model.spec["species"]))
	_sub(UiText.name_of(sp["name"]))
	if sp.has("summary"):
		_text(UiText.name_of(sp["summary"]))
	_text(T("크기 %s · 속도 %d칸 · 암시야 %d칸", "Size %s · Speed %d tiles · Darkvision %d tiles") % [
		{"medium": T("보통", "Medium"), "small": T("작음", "Small")}.get(str(sp.get("size", "medium")), str(sp.get("size", ""))),
		int(sp.get("speed_tiles", 6)), int(sp.get("darkvision_tiles", 0))], 12, S.TEXT_DIM)
	var fn := _feature_names(sp)
	if fn != "":
		_sub(T("종족 특성", "Racial Traits"))
		_text(fn, 12)


func _page_lineage() -> void:
	var sid := str(model.spec["species"])
	var lins: Array = model.lineages(sid)
	if not lins.is_empty():
		var g := _grid(4)
		for lid: String in lins:
			var e := RulesDB.get_entry("species", lid)
			g.add_child(_card(_tex_icon(_portrait_with(sid, {"skin": str(Appearance.entry("lineage_colors").get("map", {}).get(lid, model.appearance()["skin"]))})),
				UiText.name_of(e["name"]), lid == str(model.spec.get("lineage", "")), func() -> void:
					model.set_lineage(lid)
					_refresh()))
		var le := RulesDB.get_entry("species", str(model.spec.get("lineage", "")))
		if not le.is_empty():
			_sub(UiText.name_of(le["name"]))
			var fn := _feature_names(le)
			if fn != "":
				_text(fn, 12)
	for f: Dictionary in model.species_choices():
		var fid := str(f["id"])
		if not model.spec.has(fid):
			model.spec[fid] = str(f["choices"][0])
		var is_spell := str(f.get("choice_kind", "")) == "spell_pick"
		_option_row(UiText.name_of(f["name"]), f["choices"], str(model.spec[fid]), func(id: String) -> void:
			model.spec[fid] = id
			_refresh(), func(id: String) -> String:
				if is_spell:
					return UiText.name_of(RulesDB.get_entry("spell", id).get("name", {"ko": id, "en": id}))
				return _tn(ABIL[id]) if ABIL.has(id) else id)
	var sp := RulesDB.get_entry("species", sid)
	if sp.has("skill_choice"):
		var from: Variant = sp["skill_choice"].get("from", "any")
		var opts: Array = Builder.SKILL_ABILITY.keys() if str(from) == "any" else from
		if not str(model.spec.get("species_skill", "")) in opts:
			model.spec["species_skill"] = str(opts[0])
		_option_row(T("종족 기술", "Racial Skill"), opts, str(model.spec["species_skill"]), func(id: String) -> void:
			model.spec["species_skill"] = id
			_refresh(), _skill_name)
	if sp.has("size_choice"):
		_option_row(T("크기", "Size"), sp["size_choice"], str(model.spec.get("size", "medium")), func(id: String) -> void:
			model.spec["size"] = id
			_refresh(), func(id: String) -> String: return {"medium": T("보통", "Medium"), "small": T("작음", "Small")}.get(id, id))


func _page_class() -> void:
	var g := _grid(4)
	for cid: String in RulesDB.ids("class"):
		var e := RulesDB.get_entry("class", cid)
		g.add_child(_card(_crest("glyph:%s:%s" % [str(e.get("glyph", "star")), str(e.get("color", "#ffbd52"))], "class"), UiText.name_of(e["name"]),
			cid == str(model.spec["class"]), func() -> void:
				model.set_class(cid)
				_refresh()))
	var cls := RulesDB.get_entry("class", str(model.spec["class"]))
	_sub(UiText.name_of(cls["name"]))
	if cls.has("summary"):
		_text(UiText.name_of(cls["summary"]))
	var prim: Array = (cls.get("primary", []) as Array).map(func(a: String) -> String: return _tn(ABIL[a]) if ABIL.has(a) else a)
	var saves: Array = (cls.get("saves", []) as Array).map(func(a: String) -> String: return _tn(ABIL[a]) if ABIL.has(a) else a)
	_text(T("생명 주사위 d%d · 주 능력 %s · 내성 %s", "Hit die d%d · Primary %s · Saves %s") % [int(cls.get("hit_die", 8)), ", ".join(prim), ", ".join(saves)], 12, S.TEXT_DIM)
	var fn := _feature_names(cls)
	if fn != "":
		_sub(T("직업 특성", "Class Features"))
		_text(fn, 12)


func _page_subclass() -> void:
	var cls := RulesDB.get_entry("class", str(model.spec["class"]))
	var subs := _subclasses()
	if not subs.is_empty():
		var ids: Array = subs.map(func(sc: Dictionary) -> String: return str(sc["id"]))
		if not str(model.spec.get("subclass", "")) in ids:
			model.spec["subclass"] = ids[0]
		var g := _grid(4)
		for sc: Dictionary in subs:
			var scid := str(sc["id"])
			g.add_child(_card(_crest("glyph:%s:%s" % [str(sc.get("glyph", cls.get("glyph", "star"))), str(cls.get("color", "#ffbd52"))], "subclass"),
				UiText.name_of(sc["name"]), scid == str(model.spec["subclass"]), func() -> void:
					model.spec["subclass"] = scid
					_refresh()))
		for sc: Dictionary in subs:
			if str(sc["id"]) == str(model.spec["subclass"]):
				_sub(UiText.name_of(sc["name"]))
				var fn := _feature_names(sc)
				if fn != "":
					_text(fn, 12)
	for f: Dictionary in model.class_choices():
		var cfid := str(f["id"])
		if not str(model.spec.get(cfid, "")) in f["choices"]:
			model.spec[cfid] = str(f["choices"][0])
		var ckind := str(f.get("choice_kind", "option"))
		_option_row(UiText.name_of(f["name"]), f["choices"], str(model.spec[cfid]), func(id: String) -> void:
			model.spec[cfid] = id
			_refresh(), func(id: String) -> String:
				return str(load("res://scenes/ui/choice_info.gd").info(ckind, cfid, id)["name"]))  # 이름 데이터(id 그대로 보이지 않게)
		var cur := load("res://scenes/ui/choice_info.gd").info(ckind, cfid, str(model.spec[cfid])) as Dictionary
		if str(cur["desc"]) != "":
			_text(str(cur["desc"]), 12)  # 고른 선택지 설명(용어 링크 — 살펴보기 T)


func _page_background() -> void:
	var g := _grid(3)
	for bid: String in RulesDB.ids("background"):
		var e := RulesDB.get_entry("background", bid)
		var on := bid == str(model.spec["background"])
		var b := Button.new()
		b.text = UiText.name_of(e["name"])
		b.custom_minimum_size = Vector2(118, 40)
		b.add_theme_stylebox_override("normal", S.slot(S.BRONZE_DARK, on))
		b.add_theme_stylebox_override("hover", S.slot(S.BRONZE, on))
		b.add_theme_color_override("font_color", S.GOLD if on else S.TEXT)
		b.pressed.connect(func() -> void:
			model.spec["background"] = bid
			_refresh())
		g.add_child(b)
	var bg := RulesDB.get_entry("background", str(model.spec["background"]))
	_sub(UiText.name_of(bg["name"]))
	_text(T("숙련 기술: ", "Skills: ") + ", ".join((bg.get("skills", []) as Array).map(_skill_name)), 13)


func _page_abilities() -> void:
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 8)
	var left := Label.new()
	left.text = T("남은 포인트 %d / 27", "Points left %d / 27") % model.points_left()
	left.add_theme_color_override("font_color", S.GOLD if model.points_left() == 0 else S.TEXT)
	left.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(left)
	var rec := Button.new()
	rec.text = T("추천 배분", "Recommended")
	rec.pressed.connect(func() -> void:
		model.apply_recommended_scores()
		_refresh())
	top.add_child(rec)
	_panel_body.add_child(top)
	var hdr := HBoxContainer.new()
	for t: String in [T("능력", "Ability"), "", T("값", "Score"), "", "+2", "+1", T("최종", "Total")]:
		var l := Label.new()
		l.text = t
		l.custom_minimum_size = Vector2(44 if t != T("능력", "Ability") else 90, 0)
		l.add_theme_color_override("font_color", S.TEXT_DIM)
		l.add_theme_font_size_override("font_size", 12)
		hdr.add_child(l)
	_panel_body.add_child(hdr)
	var bonus: Dictionary = model.spec["bonus"]
	for a: String in model.ABILITIES:
		var h := HBoxContainer.new()
		h.add_theme_constant_override("separation", 4)
		var l := Label.new()
		l.text = _tn(ABIL[a])
		l.custom_minimum_size = Vector2(90, 0)
		h.add_child(l)
		var minus := Button.new()
		minus.text = "−"
		minus.custom_minimum_size = Vector2(40, 32)
		minus.disabled = int(model.spec["scores"][a]) <= 8
		minus.pressed.connect(func() -> void:
			model.lower(a)
			_refresh())
		h.add_child(minus)
		var v := Label.new()
		v.text = str(int(model.spec["scores"][a]))
		v.custom_minimum_size = Vector2(36, 0)
		v.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		h.add_child(v)
		var plus := Button.new()
		plus.text = "+"
		plus.custom_minimum_size = Vector2(40, 32)
		plus.disabled = not model.can_raise(a)
		plus.pressed.connect(func() -> void:
			model.raise(a)
			_refresh())
		h.add_child(plus)
		for amt: int in [2, 1]:
			var bb := Button.new()
			var on := int(bonus.get(a, 0)) == amt
			bb.text = "●" if on else "○"
			bb.custom_minimum_size = Vector2(40, 32)
			bb.add_theme_color_override("font_color", S.GOLD if on else S.TEXT_DIM)
			bb.pressed.connect(func() -> void:
				_set_bonus(a, amt)
				_refresh())
			h.add_child(bb)
		var fin := Label.new()
		var score := model.final_score(a)
		fin.text = "%d (%+d)" % [score, floori((score - 10) / 2.0)]
		fin.add_theme_color_override("font_color", S.GOLD)
		h.add_child(fin)
		_panel_body.add_child(h)
	_text(T("포인트 27점으로 8~15 사이를 산다. 출신 보너스 +2 하나와 +1 하나를 서로 다른 능력에.",
		"Buy scores 8–15 with 27 points. Put a +2 and a +1 bonus on two different abilities."), 12, S.TEXT_DIM)


## +2/+1 보너스 칸 누르기: 같은 능력에 둘이 겹치면 다른 쪽을 옮긴다
func _set_bonus(a: String, amt: int) -> void:
	var cur2 := ""
	var cur1 := ""
	for k: String in (model.spec["bonus"] as Dictionary):
		if int(model.spec["bonus"][k]) == 2:
			cur2 = k
		elif int(model.spec["bonus"][k]) == 1:
			cur1 = k
	if amt == 2:
		cur2 = a
		if cur1 == a or cur1 == "":
			cur1 = "con" if a != "con" else "dex"
	else:
		cur1 = a
		if cur2 == a or cur2 == "":
			cur2 = "dex" if a != "dex" else "con"
	model.set_bonus_two_one(cur2, cur1)


func _page_skills() -> void:
	var cls := RulesDB.get_entry("class", str(model.spec["class"]))
	var bg := RulesDB.get_entry("background", str(model.spec["background"]))
	_text(T("직업 기술 %d개를 고른다(출신 기술: %s).", "Choose %d class skills (background: %s).") % [int(cls["skills"]["choose"]),
		", ".join((bg.get("skills", []) as Array).map(_skill_name))], 13, S.TEXT_DIM)
	var g := _grid(2)
	for s: String in cls["skills"]["from"]:
		var on: bool = s in model.spec["skills"]
		var b := Button.new()
		b.text = ("● " if on else "○ ") + _skill_name(s) + "  (%s)" % _tn(ABIL[Builder.SKILL_ABILITY.get(s, "str")])
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.custom_minimum_size = Vector2(178, 34)
		b.disabled = s in bg.get("skills", [])
		b.add_theme_stylebox_override("normal", S.pill(on))
		b.add_theme_color_override("font_color", S.GOLD if on else S.TEXT)
		b.pressed.connect(func() -> void:
			model.toggle_skill(s)
			_refresh())
		g.add_child(b)


func _page_spells() -> void:
	_text(T("직업 추천 주문으로 시작한다(전투 밖에서 주문서 K 창으로 바꿀 수 있다).",
		"You start with the class's recommended spells (change them outside combat in the spellbook, K)."), 12, S.TEXT_DIM)
	var g := _grid(5)
	for sp: String in _info.get("spells", []):
		var e := RulesDB.get_entry("spell", sp)
		var lv := int(e.get("level", 0))
		g.add_child(_card(_glyph_icon("spell:" + sp), UiText.name_of(e.get("name", {"ko": sp, "en": sp})), false, func() -> void: pass, 66.0,
			"%s — %s" % [UiText.name_of(e.get("name", {"ko": sp, "en": sp})), T("소마법", "Cantrip") if lv == 0 else T("%d레벨", "Level %d") % lv]))


func _page_appearance() -> void:
	var sid := str(model.spec["species"])
	var app := model.appearance()
	var tabs := HFlowContainer.new()
	tabs.add_theme_constant_override("h_separation", 4)
	tabs.add_theme_constant_override("v_separation", 4)
	_panel_body.add_child(tabs)
	var avail: Array = ["body", "skin"]
	if Appearance.has_hair(sid):
		avail.append_array(["hair_style", "hair_color"])
	avail.append_array(["eye_style", "eye_color"])
	if Appearance.can_beard(sid):
		avail.append("beard")
	if Appearance.has_horns(sid):
		avail.append("horn_color")
	if not app_tab in avail:
		app_tab = "body"
	for t: String in avail:
		var b := Button.new()
		b.text = _tn(APP_TABS[t])
		b.add_theme_stylebox_override("normal", S.pill(t == app_tab))
		b.add_theme_color_override("font_color", S.GOLD if t == app_tab else S.TEXT)
		b.pressed.connect(func() -> void:
			app_tab = t
			_refresh())
		tabs.add_child(b)
	var pick := func(key: String, val: String) -> void:
		model.set_appearance(key, val)
		_refresh()
	match app_tab:
		"body":
			var g := _grid(2)
			for e: Dictionary in Appearance.list("body_"):
				var bid := str(e["id"])
				var lk := Cutout.look_for(sid, Appearance.normalized(Appearance.defaults(sid, str(model.spec.get("lineage", "")), bid).merged(
					{"skin": app["skin"], "hair_color": app["hair_color"], "eye_color": app["eye_color"]}, true), sid), str(model.spec["class"]))
				g.add_child(_card(_tex_icon(_portrait(lk)), UiText.name_of(e["name"]), bid == str(app["body"]), pick.bind("body", bid), 120.0))
			_text(T("체형은 종족마다 성별 하나씩. 그림만 바뀌고 능력치·규칙에는 영향이 없다.", "One body per sex for each race. Looks only — no effect on rules."), 12, S.TEXT_DIM)
		"skin":
			var cols: Array = Appearance.skins(sid).duplicate()
			var lc: Dictionary = Appearance.entry("lineage_colors").get("map", {})
			if lc.has(str(model.spec.get("lineage", ""))) and not str(lc[model.spec["lineage"]]) in cols:
				cols.push_front(str(lc[model.spec["lineage"]]))
			_swatches(cols, str(app["skin"]), pick.bind("skin"))
		"hair_style":
			var g := _grid(4)
			for e: Dictionary in Appearance.list("hair_"):
				var hid := str(e["id"])
				g.add_child(_card(_tex_icon(_portrait_with(sid, {"hair_style": hid})), UiText.name_of(e["name"]), hid == str(app["hair_style"]), pick.bind("hair_style", hid)))
		"hair_color":
			var hcs := Appearance.list("hc_")
			_swatches(hcs.map(func(e: Dictionary) -> String: return str(e["color"])), str(app["hair_color"]), pick.bind("hair_color"),
				hcs.map(func(e: Dictionary) -> String: return UiText.name_of(e["name"])))
		"eye_style":
			var g := _grid(4)
			for e: Dictionary in Appearance.list("eye_"):
				var eid := str(e["id"])
				var at := AtlasTexture.new()
				at.atlas = _portrait_with(sid, {"eye_style": eid})
				at.region = Rect2(10, 11, 20, 12)  # 눈 둘레만 크게
				g.add_child(_card(_tex_icon(at), UiText.name_of(e["name"]), eid == str(app["eye_style"]), pick.bind("eye_style", eid)))
		"eye_color":
			var ecs := Appearance.list("ec_")
			_swatches(ecs.map(func(e: Dictionary) -> String: return str(e["color"])), str(app["eye_color"]), pick.bind("eye_color"),
				ecs.map(func(e: Dictionary) -> String: return UiText.name_of(e["name"])))
		"beard":
			var g := _grid(4)
			for e: Dictionary in Appearance.list("beard_"):
				var bdid := str(e["id"])
				var at2 := AtlasTexture.new()
				at2.atlas = _portrait_with(sid, {"beard": bdid})
				at2.region = Rect2(6, 8, 28, 28)
				g.add_child(_card(_tex_icon(at2), UiText.name_of(e["name"]), bdid == str(app["beard"]), pick.bind("beard", bdid)))
		"horn_color":
			_swatches(Appearance.entry("horn_colors").get("colors", []), str(app["horn_color"]), pick.bind("horn_color"))


func _page_name() -> void:
	var h := HBoxContainer.new()
	var l := Label.new()
	l.text = T("이름", "Name")
	l.custom_minimum_size = Vector2(60, 0)
	h.add_child(l)
	var le := LineEdit.new()
	le.text = str(model.spec["name"].get(UiText.lang, model.spec["name"].get("ko", "")))
	le.placeholder_text = T("모험가 이름", "Adventurer's name")
	le.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	le.max_length = 24
	le.text_changed.connect(func(t: String) -> void:
		model.spec["name"] = {"ko": t, "en": t})
	le.text_submitted.connect(func(_t: String) -> void: _refresh())
	h.add_child(le)
	_panel_body.add_child(h)
	var errs := model.errors()
	if errs.is_empty():
		_text(T("준비 완료. [완료]를 누르면 이 모험가가 파티를 이끈다.", "Ready. Press [Finish] and this adventurer will lead the party."), 13, S.GOLD_SOFT)
	else:
		_text(T("고칠 것:", "To fix:"), 13, S.WARN)
		for e: String in errs:
			_text("· " + e, 12, S.WARN)


# ---------- 오른쪽 요약 ----------

func _build_right() -> void:
	for ch in _right_box.get_children():
		ch.queue_free()
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 10)
	_right_box.add_child(top)
	var por := _tex_icon(_portrait(_look))
	por.custom_minimum_size = Vector2(96, 96)
	top.add_child(por)
	var tv := VBoxContainer.new()
	tv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(tv)
	var cls := RulesDB.get_entry("class", str(model.spec["class"]))
	var lid := str(model.spec.get("lineage", ""))
	var sp_name := UiText.name_of(RulesDB.get_entry("species", lid if lid != "" else str(model.spec["species"]))["name"])
	var nm := str(model.spec["name"].get(UiText.lang, ""))
	var title := S.title(nm if nm != "" else sp_name, 17)
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	tv.add_child(title)
	var sub := Label.new()
	sub.text = "%s\n%s %s" % [sp_name, T("1레벨", "Level 1"), UiText.name_of(cls["name"])]
	for sc: Dictionary in _subclasses():
		if str(sc["id"]) == str(model.spec.get("subclass", "")):
			sub.text += "\n" + UiText.name_of(sc["name"])
	sub.add_theme_font_size_override("font_size", 12)
	sub.add_theme_color_override("font_color", S.TEXT_DIM)
	tv.add_child(sub)
	# 능력치 6칸
	var rows: Array = []
	for a: String in model.ABILITIES:  # BG3 배치: 내성 숙련 = 육각, 주문 능력 = 별, 주 능력치 = 금색
		rows.append([_tn(ABIL[a]), int(_info.get("abilities", {}).get(a, model.final_score(a))), a in cls.get("saves", []),
			str(cls.get("spellcasting", {}).get("ability", "")) == a, S.GOLD if a in cls.get("primary", []) else S.TEXT])
	_right_box.add_child(load("res://scenes/ui/ornate_parts.gd").ability_row(rows))
	if _info.has("hp"):
		var st := Label.new()
		st.text = T("HP %d · 방어도 %d · 속도 %d칸", "HP %d · AC %d · Speed %d") % [int(_info["hp"]), int(_info["ac"]), int(_info["speed"])]
		if int(_info.get("darkvision", 0)) > 0:
			st.text += T(" · 암시야", " · Darkvision")
		st.add_theme_font_size_override("font_size", 13)
		_right_box.add_child(st)
	var spells: Array = _info.get("spells", [])
	if not spells.is_empty():
		_right_box.add_child(S.section(T("주문", "Spells"), 14))
		var sg := HFlowContainer.new()
		sg.add_theme_constant_override("h_separation", 3)
		sg.add_theme_constant_override("v_separation", 3)
		_right_box.add_child(sg)
		for sp: String in spells.slice(0, 12):
			var ic := _glyph_icon("spell:" + sp)
			ic.custom_minimum_size = Vector2(34, 34)
			ic.mouse_filter = Control.MOUSE_FILTER_STOP
			ic.tooltip_text = UiText.name_of(RulesDB.get_entry("spell", sp).get("name", {"ko": sp, "en": sp}))
			sg.add_child(ic)
	_right_box.add_child(S.section(T("숙련", "Proficiencies"), 14))
	var skills: Array = (RulesDB.get_entry("background", str(model.spec["background"])).get("skills", []) as Array).duplicate()
	skills.append_array(model.spec["skills"])
	if str(model.spec.get("species_skill", "")) != "" and RulesDB.get_entry("species", str(model.spec["species"])).has("skill_choice"):
		skills.append(model.spec["species_skill"])
	var prof := Label.new()
	prof.text = T("기술 — ", "Skills — ") + ", ".join(skills.map(_skill_name))
	var wt: Array = cls.get("weapon_training", [])
	var at: Array = cls.get("armor_training", [])
	prof.text += "\n" + T("무기 — ", "Weapons — ") + ", ".join(wt.map(_training_name))
	if not at.is_empty():
		prof.text += "\n" + T("갑옷 — ", "Armour — ") + ", ".join(at.map(_training_name))
	prof.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	prof.custom_minimum_size = Vector2(260, 0)
	prof.add_theme_font_size_override("font_size", 12)
	_right_box.add_child(prof)
	var feats: Array = _info.get("features", [])
	if not feats.is_empty():
		_right_box.add_child(S.section(T("특성", "Features"), 14))
		var fl := Label.new()
		fl.text = " · ".join(feats.slice(0, 14))
		fl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		fl.custom_minimum_size = Vector2(260, 0)
		fl.add_theme_font_size_override("font_size", 12)
		fl.add_theme_color_override("font_color", S.TEXT_DIM)
		_right_box.add_child(fl)

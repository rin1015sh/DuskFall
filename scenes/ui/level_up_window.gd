extends Control
## 레벨 업 창(BG3식 — 2026-12-06 사용자 '레벨 업 메뉴를 캐릭터 생성과 비슷하게'): 생성 화면과 같은 배치.
##   왼쪽 진행 목록(직업 → 하위 직업 → 기능 선택 → 재주 → 주문 → 확인) · 왼쪽 큰 창(아이콘 격자·설명)
##   가운데 인형(단상 위) · 오른쪽 요약(초상·직업 레벨·능력치·HP/방어도, 바뀌는 값은 금빛 화살표).
## 직업 단계에서 지금 직업 + 새 직업(멀티클래스 — 선행 조건 없음 BG3식)을 고른다. 하위 직업은 생성 화면처럼 문양 아이콘(클래스 데이터 subclasses[].glyph).
## 규칙은 scripts/rules/level_up_plan.gd(무엇을 묻나·고른 값 → Progression.level_up extra). 확정하면 closed(true).

signal closed(applied: bool)

const CC := preload("res://scenes/ui/character_creation.gd")
const Plan := preload("res://scripts/rules/level_up_plan.gd")
const Progression := preload("res://scripts/rules/progression.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const Doll := preload("res://scenes/battle/doll_rig.gd")
const ActionIcons := preload("res://scenes/ui/action_icons.gd")
const CrestIcon := preload("res://scenes/ui/crest_icon.gd")
const FeatPage := preload("res://scenes/ui/level_up_feat_page.gd")
const Detail := preload("res://scenes/ui/level_up_detail.gd")
const ChoiceInfo := preload("res://scenes/ui/choice_info.gd")
const InfoCard := preload("res://scenes/ui/info_card.gd")

const STEP_NAMES := {"class": ["레벨 업", "Level Up"], "subclass": ["하위 직업", "Subclass"], "features": ["기능 선택", "Features"],
	"feat": ["재주", "Feat"], "spells": ["주문", "Spells"], "prepare": ["주문 준비", "Prepare Spells"], "summary": ["확인", "Review"]}
const ABILS := ["str", "dex", "con", "int", "wis", "cha"]

var world: Dictionary
var c: Node
var picks: Dictionary = {}
var step := "class"
var visited := {"class": true}
var _plan: Dictionary = {}
var _choices: Array = []
var _feat_cache: Dictionary = {}  # 클래스 → feat_choices
var _info: Dictionary = {}  # 미리보기(새 HP·방어도·능력치·새 기능·새 주문)
var _focus: Dictionary = {}  # 옆 설명 창에 보일 칸(level_up_detail.gd)
var mc_open := false  # 멀티클래스 고르기 창(직업 단계 왼쪽 위 버튼 — 2026-12-06 BG3식, 기본은 지금 직업 바로 올리기)

var _steps_box: VBoxContainer
var _panel_title: Label
var _panel_body: VBoxContainer
var _detail: PanelContainer  # 재주 단계 옆 설명 창(BG3 — FeatPage.detail)
var _detail_body: VBoxContainer
var _right_box: VBoxContainer
var _doll: Node3D
var _doll_vp: SubViewport
var _doll_rect: TextureRect
var _next_btn: Button
var _prev_btn: Button
var _mc_btn: Button


static func T(ko: String, en: String) -> String:
	return CC.T(ko, en)


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	_build_frame()


## 창 열기: 그 캐릭터의 다음 레벨(기본은 주 클래스 + 추천 선택)
func open(w: Dictionary, who: Node) -> void:
	world = w
	c = who
	_feat_cache.clear()  # 다른 파티원·다음 향상 레벨에 옛 재주 목록이 남지 않게(감사 D6)
	visited = {"class": true}
	step = "class"
	mc_open = false
	_set_class(str(c.class_id))
	visible = true


func _set_class(cid: String) -> void:
	_focus = {}
	picks = Plan.default_picks(c, cid)
	_plan = Plan.plan(c, cid)
	_choices = Plan.choices(c, cid, str(picks["subclass"]))
	_refresh()


# ---------- 틀 ----------

func _build_frame() -> void:
	var bg := ColorRect.new()
	bg.color = Color(0.06, 0.05, 0.07, 0.86)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)
	var glow := TextureRect.new()
	var gt := GradientTexture2D.new()
	gt.fill = GradientTexture2D.FILL_RADIAL
	gt.fill_from = Vector2(0.5, 0.45)
	gt.fill_to = Vector2(0.5, 1.05)
	var g := Gradient.new()
	g.set_color(0, Color(S.SCREEN_GLOW, 0.55))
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
	_steps_box = VBoxContainer.new()
	_steps_box.custom_minimum_size = Vector2(140, 0)
	_steps_box.add_theme_constant_override("separation", 2)
	row.add_child(_steps_box)
	var left := PanelContainer.new()
	left.custom_minimum_size = Vector2(380, 0)
	left.add_theme_stylebox_override("panel", S.panel(16))
	row.add_child(left)
	var lv := VBoxContainer.new()
	lv.add_theme_constant_override("separation", 8)
	left.add_child(lv)
	var trow := HBoxContainer.new()
	lv.add_child(trow)
	# 멀티클래스 버튼(왼쪽 위 — BG3식): 누르면 직업 단계가 새 직업 고르기로 바뀐다
	_mc_btn = Button.new()
	_mc_btn.custom_minimum_size = Vector2(40, 40)
	_mc_btn.tooltip_text = T("멀티클래스 — 다른 직업 고르기", "Multiclass — choose another class")
	_mc_btn.add_theme_stylebox_override("normal", S.slot(S.BRONZE_DARK, false))
	_mc_btn.add_theme_stylebox_override("hover", S.slot(S.BRONZE, false))
	_mc_btn.add_theme_stylebox_override("pressed", S.slot(S.GOLD, true))
	var mic: Control = CrestIcon.new()
	mic.kind = "glyph:plus:#c9a24a"
	mic.style = "subclass"
	mic.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mic.offset_left = 3
	mic.offset_top = 3
	mic.offset_right = -3
	mic.offset_bottom = -3
	mic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_mc_btn.add_child(mic)
	_mc_btn.pressed.connect(toggle_multiclass)
	trow.add_child(_mc_btn)
	_panel_title = S.title("", 22)
	_panel_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_panel_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	trow.add_child(_panel_title)
	var tpad := Control.new()
	tpad.custom_minimum_size = Vector2(40, 40)
	trow.add_child(tpad)
	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	lv.add_child(scroll)
	_panel_body = VBoxContainer.new()
	_panel_body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_panel_body.add_theme_constant_override("separation", 10)
	scroll.add_child(_panel_body)
	_detail = PanelContainer.new()
	_detail.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_detail.add_theme_stylebox_override("panel", S.panel(16))
	var dscroll := ScrollContainer.new()
	dscroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_detail.add_child(dscroll)
	_detail_body = VBoxContainer.new()
	_detail_body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_detail_body.add_theme_constant_override("separation", 4)
	dscroll.add_child(_detail_body)
	# 가운데: 인형 + 단상 + 버튼
	var mid := VBoxContainer.new()
	mid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(mid)
	mid.add_child(_detail)  # 재주 단계에서는 인형 자리에 설명 창(BG3)
	var stage := Control.new()
	stage.size_flags_vertical = Control.SIZE_EXPAND_FILL
	mid.add_child(stage)
	var plat: Control = CC.Platform.new()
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
	sh.code = CC.OUTLINE_SHADER
	sm.shader = sh
	_doll_rect.material = sm
	_doll_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage.add_child(_doll_rect)
	stage.resized.connect(func() -> void: _place_doll(stage))
	var bar := HBoxContainer.new()
	bar.alignment = BoxContainer.ALIGNMENT_CENTER
	bar.add_theme_constant_override("separation", 10)
	mid.add_child(bar)
	var cancel := Button.new()
	cancel.text = T("취소", "Cancel")
	cancel.custom_minimum_size = Vector2(84, 40)
	cancel.pressed.connect(close.bind(false))
	bar.add_child(cancel)
	_prev_btn = Button.new()
	_prev_btn.text = T("◀ 이전", "◀ Back")
	_prev_btn.custom_minimum_size = Vector2(92, 40)
	_prev_btn.pressed.connect(func() -> void: _go(-1))
	bar.add_child(_prev_btn)
	_next_btn = Button.new()
	_next_btn.custom_minimum_size = Vector2(128, 40)
	var acc := S.pill(true)
	acc.bg_color = S.ACCENT
	acc.border_color = S.GOLD
	var acc_h = acc.duplicate()  # 장식 틀(ornate_box) 복사
	acc_h.bg_color = S.ACCENT_HOVER
	_next_btn.add_theme_stylebox_override("normal", acc)
	_next_btn.add_theme_stylebox_override("hover", acc_h)
	_next_btn.add_theme_stylebox_override("pressed", acc_h)
	_next_btn.pressed.connect(func() -> void: _go(1))
	bar.add_child(_next_btn)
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


func _place_doll(stage: Control) -> void:
	var px := _doll_vp.size
	var k := clampf(floorf(minf(stage.size.y * 0.95 / float(px.y), stage.size.x / float(px.x))), 3.0, 7.0)
	var sz := Vector2(px) * k
	_doll_rect.size = sz
	_doll_rect.position = Vector2((stage.size.x - sz.x) * 0.5, stage.size.y * 0.9 - sz.y + _doll.foot_px() * k)


func close(applied: bool) -> void:
	visible = false
	closed.emit(applied)


func _unhandled_key_input(event: InputEvent) -> void:
	if visible and event is InputEventKey and event.pressed and (event as InputEventKey).keycode == KEY_ESCAPE:
		close(false)
		get_viewport().set_input_as_handled()


# ---------- 단계 ----------

func steps() -> Array:
	var out: Array = ["class"]
	if not (_plan.get("subclass_options", []) as Array).is_empty():
		out.append("subclass")
	if not _choices.is_empty():
		out.append("features")
	if _plan.get("asi", false):
		out.append("feat")
	if int(_plan.get("cantrips_n", 0)) > 0 or int(_plan.get("spells_n", 0)) > 0 or int(_plan.get("swap_n", 0)) > 0:
		out.append("spells")
	if int(_plan.get("prepare_n", 0)) > 0:
		out.append("prepare")  # BG3 레벨 업 '주문 준비' 탭(준비형·주문서형)
	out.append("summary")
	return out


## 멀티클래스 고르기 창 켜고 끄기(직업 단계로 간다)
func toggle_multiclass() -> void:
	mc_open = not mc_open
	_goto("class")


func _pick_class(cid: String) -> void:
	mc_open = false
	_set_class(cid)


func _goto(s: String) -> void:
	if s.begins_with("feat:"):  # 캡처: --level_step=feat:<재주 id> — 그 재주를 고른 재주 단계
		step = "feat"
		visited["feat"] = true
		FeatPage.choose(self, s.trim_prefix("feat:"))
		return
	if step != s:
		_focus = {}
	step = s
	visited[s] = true
	_refresh()


func _go(d: int) -> void:
	var st := steps()
	var i := st.find(step)
	if d > 0 and i == st.size() - 1:
		confirm()
		return
	_goto(str(st[clampi(i + d, 0, st.size() - 1)]))


## 확정: 레벨을 올리고 닫는다(규칙에 안 맞으면 확인 단계에 이유).
func confirm() -> bool:
	if _info.has("error"):
		_goto("summary")
		return false
	if _plan.get("asi", false) and not FeatPage.done(picks, c):
		_goto("feat")  # 재주·능력치 배정이 덜 됐다(BG3 '선택 보류 중')
		return false
	if Plan.apply(world, c, picks):
		close(true)
		return true
	_info["error"] = T("레벨을 올릴 수 없다", "Can't level up")
	_goto("summary")
	return false


func _step_done(s: String) -> bool:
	if not visited.has(s):
		return false
	match s:
		"features":
			for ch: Dictionary in _choices:
				var v: Variant = picks["choices"].get(ch["id"])
				if ch["many"] and (v as Array).size() < int(ch["n"]):
					return false
		"spells":
			return (picks["learn_cantrips"] as Array).size() == int(_plan["cantrips_n"]) and (picks["learn_spells"] as Array).size() == int(_plan["spells_n"]) \
				and (str(picks.get("swap_out", "")) == "") == (str(picks.get("swap_in", "")) == "")  # 바꾸기는 둘 다 고르거나 둘 다 안 고름
		"feat":
			return FeatPage.done(picks, c)
		"prepare":
			return (picks.get("prepare", []) as Array).size() == mini(int(_plan["prepare_n"]), _prepare_pool().size())
	return true


# ---------- 다시 그리기 ----------

func _refresh() -> void:
	_update_info()
	var st := steps()
	if not step in st:
		step = "class"
	for ch in _steps_box.get_children():
		ch.queue_free()
	_steps_box.add_child(S.title(T("레벨 업", "Level Up"), 17))
	var lvl := Label.new()
	lvl.text = T("%d레벨 → %d레벨", "Level %d → %d") % [c.level, c.level + 1]
	lvl.add_theme_font_size_override("font_size", 12)
	lvl.add_theme_color_override("font_color", S.TEXT_DIM)
	_steps_box.add_child(lvl)
	for s: String in st:
		var b := Button.new()
		var done := _step_done(s)
		b.text = ("◆ " if done else "◇ ") + CC._tn(STEP_NAMES[s]) + _step_hint(s)
		if s == "class":
			b.text += "\n    " + UiText.name_of(RulesDB.get_entry("class", str(picks["class"]))["name"])
			b.custom_minimum_size = Vector2(140, 46)
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.custom_minimum_size = Vector2(140, 34)
		b.add_theme_stylebox_override("normal", S.pill(s == step))
		b.add_theme_color_override("font_color", S.GOLD if s == step else (S.TEXT if done else S.TEXT_DIM))
		b.add_theme_font_size_override("font_size", 13)
		b.pressed.connect(_goto.bind(s))
		_steps_box.add_child(b)
	for ch in _panel_body.get_children():
		_panel_body.remove_child(ch)
		ch.queue_free()
	_panel_title.text = T("멀티클래스", "Multiclass") if step == "class" and mc_open else CC._tn(STEP_NAMES[step])
	_mc_btn.visible = step == "class" and Progression.level_up_choices(c).size() > 1
	_mc_btn.add_theme_stylebox_override("normal", S.slot(S.GOLD if mc_open else S.BRONZE_DARK, mc_open))
	for ch in _detail_body.get_children():
		_detail_body.remove_child(ch)
		ch.queue_free()
	var side := step == "feat" or Detail.wanted(self)  # 인형 자리에 설명 창(BG3)
	_detail.visible = side
	_doll_rect.get_parent().visible = not side
	InfoCard.close_popup(self)
	call("_page_" + step)
	if Detail.wanted(self):
		Detail.fill(self, _detail_body)
	_build_right()
	_doll.apply_look(Cutout.look(c))
	_doll_vp.size = _doll.canvas_px()
	_doll.set_facing(0)
	_place_doll(_doll_rect.get_parent())
	var last := st.find(step) == st.size() - 1
	_next_btn.text = T("확정 ✓", "Accept ✓") if last else T("진행 ▶", "Continue ▶")
	_next_btn.disabled = last and _info.has("error")
	if step == "feat" and not FeatPage.done(picks, c):
		_next_btn.text = T("선택 보류 중!", "Choices pending!")  # BG3
		_next_btn.disabled = true
	_prev_btn.disabled = st.find(step) == 0


func _step_hint(s: String) -> String:
	if s == "prepare":
		return "  %d/%d" % [(picks.get("prepare", []) as Array).size(), int(_plan["prepare_n"])]
	if s == "spells":
		return "  %d/%d" % [(picks["learn_cantrips"] as Array).size() + (picks["learn_spells"] as Array).size(), int(_plan["cantrips_n"]) + int(_plan["spells_n"])]
	return ""


## 고른 값으로 한 번 만들어 본다(새 HP·방어도·능력치·새 기능·새 주문)
func _update_info() -> void:
	_info = {}
	var pp := picks
	if FeatPage.selected(picks) == FeatPage.ASI and (picks["asi_pick"] as Dictionary).is_empty():
		pp = picks.duplicate()
		pp["asi_pick"] = {"str": 0}  # 아직 배정 전: 엔진 기본 배정 대신 지금 값으로 미리보기
	var spec := Plan.preview_spec(c, pp)
	if spec.is_empty():
		_info["error"] = T("이 선택으로는 규칙에 맞지 않는다", "This choice doesn't fit the rules")
		var errs := Builder.validate(Progression.next_spec(c, str(picks["class"]), {}))
		if not errs.is_empty():
			_info["error"] += "\n" + str(errs[0])
		return
	var r := Builder.build(spec)
	var p: Node = r.get("creature")
	if p == null:
		_info["error"] = str(r.get("errors", [""])[0]) if not (r.get("errors", []) as Array).is_empty() else T("만들 수 없다", "Can't build")
		return
	var feats: Array = []
	var fids: Array = []
	for fid: String in p.feature_data:
		if not c.feature_data.has(fid):
			feats.append(UiText.name_of(p.feature_data[fid].get("name", {"ko": fid, "en": fid})))
			fids.append(fid)
	var new_spells: Array = []
	for sid: String in p.spells + p.spellbook:
		if not sid in c.spells and not sid in c.spellbook and not sid in new_spells:
			new_spells.append(sid)
	_info = {"hp": p.hp_max, "ac": p.ac(), "abilities": p.abilities.duplicate(), "features": feats, "feature_ids": fids, "spells": new_spells,
		"slots": _slot_max(p),
		"classes": p.class_levels.duplicate(), "subclass_ids": p.subclass_ids.duplicate()}
	p.free()


# ---------- 공용 조각 ----------

func _card(icon: Control, text: String, selected: bool, on_press: Callable, w := 84.0, tip := "") -> Button:
	var b := Button.new()
	b.custom_minimum_size = Vector2(w, w + 22.0) if icon != null else Vector2(w, 52.0)  # 글자만 있는 칸(기능 선택지·재주)은 낮게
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
	if icon != null:
		icon.custom_minimum_size = Vector2(w - 18.0, w - 18.0)
		icon.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		v.add_child(icon)
	var l := Label.new()
	l.text = text
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_font_size_override("font_size", 11)
	l.add_theme_color_override("font_color", S.GOLD if selected else S.TEXT)
	if icon != null:
		l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	else:
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.custom_minimum_size = Vector2(w - 6.0, 0)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(l)
	return b


## 클래스·하위 클래스 인장(금속 메달 — crest_icon.gd)
func _crest(key: String, style: String) -> Control:
	var ic: Control = CrestIcon.new()
	ic.kind = key
	ic.style = style
	return ic


func _glyph(key: String) -> Control:
	var ic: Control = ActionIcons.new()
	ic.kind = key
	return ic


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


func _class_glyph(cid: String) -> String:
	var e := RulesDB.get_entry("class", cid)
	return "glyph:%s:%s" % [str(e.get("glyph", "star")), str(e.get("color", "#ffbd52"))]


func _feature_list(feats: Array, lv: int) -> String:
	var names: Array = []
	for f: Dictionary in feats:
		if int(f.get("level", 1)) == lv:
			names.append(UiText.name_of(f.get("name", {"ko": str(f["id"]), "en": str(f["id"])})))
	return " · ".join(names)


## 여러 개 고르기: 넘치면 가장 먼저 고른 것을 뺀다
static func toggle_many(list: Array, id: String, n: int) -> Array:
	var out := list.duplicate()
	if id in out:
		out.erase(id)
	else:
		out.append(id)
		while out.size() > n:
			out.pop_front()
	return out


# ---------- 단계별 창 ----------

func _page_class() -> void:
	if mc_open:
		_page_multiclass()
	else:
		_page_overview()


## 기본 직업 단계(BG3식): 고른 직업(처음엔 지금 직업)을 바로 올린다 — 큰 인장·레벨, 그 레벨에 얻는 것을 칸마다 간단히.
func _page_overview() -> void:
	var cid := str(picks["class"])
	var cls := RulesDB.get_entry("class", cid)
	var head := VBoxContainer.new()
	head.alignment = BoxContainer.ALIGNMENT_CENTER
	head.add_theme_constant_override("separation", 0)
	_panel_body.add_child(head)
	var cr := _crest(_class_glyph(cid), "class")
	cr.custom_minimum_size = Vector2(92, 92)
	cr.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	head.add_child(cr)
	var nm := S.title("%s  Lv %d" % [UiText.name_of(cls["name"]), int(_plan["to"])], 18)
	nm.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	head.add_child(nm)
	if _plan["new_class"]:
		var mc := Label.new()
		mc.text = T("멀티클래스 — 새 직업 1레벨", "Multiclass — new class at level 1")
		mc.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		mc.add_theme_font_size_override("font_size", 12)
		mc.add_theme_color_override("font_color", S.WARN)
		head.add_child(mc)
		var back := Button.new()
		back.text = T("지금 직업으로 되돌리기", "Back to current class")
		back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		back.pressed.connect(_pick_class.bind(str(c.class_id)))
		head.add_child(back)
	if _info.has("error"):
		_text(str(_info["error"]), 13, S.WARN)
		return
	var hp := _section(T("체력 상승", "Hit Points"))
	hp.add_child(_center_label(T("♥ %d → ♥ %d", "♥ %d → ♥ %d") % [c.hp_max, int(_info["hp"])], 15, S.GOLD))
	var fids: Array = _info.get("feature_ids", [])
	if not fids.is_empty():
		var fs := _section(T("클래스 특성", "Class Features"))
		var fl := HFlowContainer.new()
		fl.alignment = FlowContainer.ALIGNMENT_CENTER
		fl.add_theme_constant_override("h_separation", 4)
		fl.add_theme_constant_override("v_separation", 4)
		fs.add_child(fl)
		for i in fids.size():
			var ic := _glyph("feature:" + str(fids[i]))
			ic.custom_minimum_size = Vector2(34, 34)
			ic.tooltip_text = str(_info["features"][i])
			InfoCard.clickable(ic, self, world, c, "feature:" + str(fids[i]))  # 누르면 전투 화면 설명 창
			fl.add_child(ic)
		fs.add_child(_center_label(" · ".join(_info["features"]), 12, S.TEXT))
	if _plan["new_class"]:
		var gives: Array = []
		var mcd: Dictionary = cls.get("multiclass", {})
		for t: String in mcd.get("armor_training", []) + mcd.get("weapon_training", []):
			gives.append(CC.TRAINING[t][0 if UiText.lang != "en" else 1] if CC.TRAINING.has(t) else t)
		if int(mcd.get("skills", {}).get("choose", 0)) > 0:
			gives.append(T("기술 %d개", "%d skill(s)") % int(mcd["skills"]["choose"]))
		if not gives.is_empty():
			_section(T("숙련", "Proficiencies")).add_child(_center_label(", ".join(gives), 12, S.TEXT))
	var slots := _slot_change()
	if slots != "":
		_section(T("주문 슬롯", "Spell Slots")).add_child(_center_label(slots, 12, S.TEXT))
	var sps: Array = _info.get("spells", [])
	var n_learn := int(_plan.get("cantrips_n", 0)) + int(_plan.get("spells_n", 0))
	if not sps.is_empty() or n_learn > 0:
		var ss := _section(T("주문 획득", "Spells Gained"))
		if n_learn > 0:
			ss.add_child(_center_label(T("배울 주문 %d개 고르기", "Learn %d spell(s)") % n_learn, 12, S.TEXT))
		var sg := HFlowContainer.new()
		sg.alignment = FlowContainer.ALIGNMENT_CENTER
		sg.add_theme_constant_override("h_separation", 4)
		ss.add_child(sg)
		for sp: String in sps.slice(0, 10):
			var ic := _glyph("spell:" + sp)
			ic.custom_minimum_size = Vector2(30, 30)
			ic.tooltip_text = UiText.name_of(RulesDB.get_entry("spell", sp).get("name", {"ko": sp, "en": sp}))
			InfoCard.clickable(ic, self, world, c, "spell:" + sp)
			sg.add_child(ic)
	var todo: Array = []
	if not (_plan.get("subclass_options", []) as Array).is_empty():
		todo.append(T("하위 직업 고르기", "Choose a subclass"))
	for ch: Dictionary in _choices:
		todo.append(T("%s 고르기", "Choose %s") % UiText.name_of(ch["name"]))
	if _plan.get("asi", false):
		todo.append(T("재주·능력치 향상", "Feat / ability increase"))
	if not todo.is_empty():
		_section(T("고를 것", "Choices")).add_child(_center_label(" · ".join(todo), 12, S.TEXT))


static func _slot_max(who: Node) -> Dictionary:
	var out := {}
	for lv in range(1, 10):
		var m := int((who.resources.get("spell_slot_%d" % lv, {}) as Dictionary).get("max", 0))
		if m > 0:
			out[lv] = m
	return out


## 주문 슬롯 늘어난 것("1레벨 2 → 3 · 2레벨 0 → 2"), 없으면 ""
func _slot_change() -> String:
	var now := _slot_max(c)
	var nxt: Dictionary = _info.get("slots", {})
	var parts: Array = []
	for k: Variant in nxt:
		var a := int(now.get(k, 0))
		var b := int(nxt[k])
		if b != a:
			parts.append(T("%s레벨 %d → %d", "Lv %s: %d → %d") % [str(k), a, b])
	return " · ".join(parts)


## 칸 하나(제목 + 내용) — BG3 레벨 업 창처럼 얻는 것을 칸마다
func _section(title: String) -> VBoxContainer:
	var p := PanelContainer.new()
	var sb := S.panel(8, S.BRONZE_DARK, S.BG_DEEP, 1)
	sb.set_content_margin_all(8)
	p.add_theme_stylebox_override("panel", sb)
	_panel_body.add_child(p)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 4)
	p.add_child(v)
	v.add_child(S.section(title, 14))  # 덩굴 제목(ornate_parts)
	return v


func _center_label(t: String, size: int, col: Color) -> Label:
	var l := Label.new()
	l.text = t
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.custom_minimum_size = Vector2(320, 0)
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", col)
	return l


## 멀티클래스 고르기(왼쪽 위 버튼): 지금 직업들 + 새 직업. 고르면 레벨 업 창으로 돌아간다.
func _page_multiclass() -> void:
	_text(T("올릴 직업을 고른다. 다른 직업을 고르면 멀티클래스 — 그 직업 1레벨부터(선행 조건 없음).",
		"Pick a class to advance. A different class multiclasses into it at level 1 (no prerequisites)."), 12, S.TEXT_DIM)
	var mine: Array = Progression.level_up_choices(c).filter(func(k: String) -> bool: return Plan.cur_level(c, k) > 0)
	_sub(T("지금 직업", "Current Classes"))
	var g := _grid(4)
	for cid: String in mine:
		var lv := Plan.cur_level(c, cid)
		g.add_child(_card(_crest(_class_glyph(cid), "class"), "%s %d→%d" % [UiText.name_of(RulesDB.get_entry("class", cid)["name"]), lv, lv + 1],
			cid == str(picks["class"]), _pick_class.bind(cid)))
	_sub(T("새 직업", "Add Class"))
	var g2 := _grid(4)
	for cid: String in Progression.level_up_choices(c):
		if cid in mine:
			continue
		var cls := RulesDB.get_entry("class", cid)
		g2.add_child(_card(_crest(_class_glyph(cid), "class"), UiText.name_of(cls["name"]), cid == str(picks["class"]),
			_pick_class.bind(cid), 76.0, UiText.name_of(cls.get("summary", cls["name"]))))


func _page_subclass() -> void:
	var cls := RulesDB.get_entry("class", str(picks["class"]))
	_text(T("%s %d레벨 — 하위 직업을 고른다(나중에 바꿀 수 없다).", "%s level %d — choose a subclass (permanent).") % [UiText.name_of(cls["name"]), int(_plan["to"])], 12, S.TEXT_DIM)
	var g := _grid(4)
	var col := str(cls.get("color", "#ffbd52"))
	for sc: Dictionary in _plan["subclass_options"]:
		var scid := str(sc["id"])
		g.add_child(_card(_crest("glyph:%s:%s" % [str(sc.get("glyph", cls.get("glyph", "star"))), col], "subclass"), UiText.name_of(sc["name"]),
			scid == str(picks["subclass"]), func() -> void:
				picks["subclass"] = scid
				_choices = Plan.choices(c, str(picks["class"]), scid)
				for ch: Dictionary in _choices:
					if not picks["choices"].has(ch["id"]):
						picks["choices"][ch["id"]] = ch["default"]
				_refresh()))
	for sc: Dictionary in _plan["subclass_options"]:
		if str(sc["id"]) == str(picks["subclass"]):
			_sub(UiText.name_of(sc["name"]))
			if sc.has("summary"):
				_text(UiText.name_of(sc["summary"]), 12)
			var names: Array = []
			for f: Dictionary in sc.get("features", []):
				names.append("%s(%d)" % [UiText.name_of(f.get("name", {"ko": str(f["id"]), "en": str(f["id"])})), int(f.get("level", 1))])
			if not names.is_empty():
				_text(T("특성: ", "Features: ") + " · ".join(names), 12)


func _page_features() -> void:
	for ch: Dictionary in _choices:
		var n := int(ch["n"])
		_sub(UiText.name_of(ch["name"]) + ("  (%d)" % n if ch["many"] else ""))
		var g := _grid(4)
		var cur: Variant = picks["choices"].get(ch["id"], [] if ch["many"] else "")
		for o: Variant in ch["options"]:
			var oid := str(o)
			var on: bool = (oid in cur) if ch["many"] else oid == str(cur)
			var fid := str(ch["id"])
			var kind := str(ch["kind"])
			var ci := ChoiceInfo.info(kind, fid, oid)  # 이름·아이콘(id 그대로 보이지 않게 — 2026-12-18)
			var icon: Control = _glyph(str(ci["icon"]))
			var many: bool = ch["many"]
			g.add_child(_card(icon, str(ci["name"]), on, func() -> void:
				var was: bool = (oid in picks["choices"].get(fid, [])) if many else str(picks["choices"].get(fid, "")) == oid
				var focused := str(_focus.get("oid", "")) == oid and str(_focus.get("fid", "")) == fid
				_focus = {"kind": kind, "fid": fid, "oid": oid}
				if many:
					if not was or focused:  # 고른 칸을 처음 누르면 설명만, 한 번 더 누르면 빼기
						picks["choices"][fid] = toggle_many(picks["choices"].get(fid, []), oid, n)
				else:
					picks["choices"][fid] = oid
				_refresh(), 76.0, str(ci["name"])))


func _page_feat() -> void:
	var cid := str(picks["class"])
	if not _feat_cache.has(cid):
		_feat_cache[cid] = Progression.feat_choices(c, cid)
	var valid: Array = [FeatPage.ASI]
	for fc: Dictionary in _feat_cache[cid]:
		if (fc["pick"] as Dictionary).has("feat"):
			valid.append(str(fc["pick"]["feat"]))
	FeatPage.list(self, _panel_body, valid)
	FeatPage.detail(self, _detail_body)


func _page_spells() -> void:
	var t := str(_plan.get("spell_type", ""))
	if t == "spellbook":
		_text(T("주문서에 새 주문을 적는다. 준비는 전투 밖 언제든 주문서(K)에서.", "Copy new spells into your spellbook. Prepare them any time out of combat (K)."), 12, S.TEXT_DIM)
	elif t == "known":
		_text(T("새로 배울 주문을 고른다.", "Pick the new spells you learn."), 12, S.TEXT_DIM)
	if int(_plan.get("swap_n", 0)) > 0:
		_swap_section()  # 아는 주문 바꾸기를 먼저(BG3 — 목록이 길어 아래에 두면 안 보인다)
	for part: Array in [["learn_cantrips", "cantrips_n", "cantrip_pool", T("소마법", "Cantrips")], ["learn_spells", "spells_n", "spell_pool", T("주문", "Spells")]]:
		var key: String = part[0]
		var n := int(_plan[part[1]])
		if n <= 0:
			continue
		_sub("%s  %d/%d" % [part[3], (picks[key] as Array).size(), n])
		var g := _grid(5)
		for sid: String in _plan[part[2]]:
			if sid == str(picks.get("swap_in", "")):
				continue
			var e := RulesDB.get_entry("spell", sid)
			var nm := UiText.name_of(e.get("name", {"ko": sid, "en": sid}))
			var lv := int(e.get("level", 0))
			g.add_child(_card(_glyph("spell:" + sid), nm, sid in picks[key], func() -> void:
				if not (sid in picks[key]) or str(_focus.get("action", "")) == "spell:" + sid:
					picks[key] = toggle_many(picks[key], sid, n)
				_focus = {"action": "spell:" + sid}
				_refresh(), 66.0, "%s — %s" % [nm, T("소마법", "Cantrip") if lv == 0 else T("%d레벨", "Level %d") % lv]))



## 아는 주문 하나 바꾸기(BG3 레벨 업 — 고르지 않아도 된다): 뺄 주문 → 넣을 주문
func _swap_section() -> void:
	_sub(T("주문 바꾸기 (선택)", "Replace a Spell (optional)"))
	_text(T("아는 주문 하나를 빼고 다른 주문을 배운다.", "Forget one known spell and learn another instead."), 12, S.TEXT_DIM)
	var g := _grid(5)
	for sid: String in _plan["swap_out_pool"]:
		var nm := UiText.name_of(RulesDB.get_entry("spell", sid).get("name", {"ko": sid, "en": sid}))
		g.add_child(_card(_glyph("spell:" + sid), nm, sid == str(picks.get("swap_out", "")), func() -> void:
			_focus = {"action": "spell:" + sid}
			picks["swap_out"] = "" if picks.get("swap_out", "") == sid else sid
			if picks["swap_out"] == "":
				picks["swap_in"] = ""
			_refresh(), 66.0, T("뺄 주문: ", "Forget: ") + nm))
	if str(picks.get("swap_out", "")) == "":
		return
	_sub(T("대신 배울 주문", "Learn Instead"))
	var g2 := _grid(5)
	for sid: String in _plan["spell_pool"]:
		if sid in picks["learn_spells"]:
			continue
		var e := RulesDB.get_entry("spell", sid)
		var nm := UiText.name_of(e.get("name", {"ko": sid, "en": sid}))
		g2.add_child(_card(_glyph("spell:" + sid), nm, sid == str(picks.get("swap_in", "")), func() -> void:
			_focus = {"action": "spell:" + sid}
			picks["swap_in"] = "" if picks.get("swap_in", "") == sid else sid
			_refresh(), 66.0, "%s — %s" % [nm, T("%d레벨", "Level %d") % int(e.get("level", 0))]))


## 준비할 수 있는 주문: 계획의 목록 + (주문서형) 이번에 배우는 것. 배우기에서 뺀 주문은 준비에서도 뺀다.
func _prepare_pool() -> Array:
	var pool: Array = (_plan.get("prepare_pool", []) as Array).duplicate()
	if str(_plan.get("spell_type", "")) == "spellbook":
		for s: String in picks.get("learn_spells", []):
			if not s in pool:
				pool.append(s)
	picks["prepare"] = (picks.get("prepare", []) as Array).filter(func(s: String) -> bool: return s in pool)
	return pool


## BG3 '주문 준비' 탭: 새 레벨의 준비 수만큼 고른다(전투 밖 언제든 주문서 K에서도 바꾼다)
func _page_prepare() -> void:
	var n := int(_plan["prepare_n"])
	var pool := _prepare_pool()
	_text(T("준비할 주문을 고른다. 전투 밖에서는 언제든 주문서(K)에서 바꿀 수 있다.", "Choose your prepared spells. You can change them any time out of combat (K)."), 12, S.TEXT_DIM)
	_sub(T("준비한 주문  %d/%d", "Prepared  %d/%d") % [(picks["prepare"] as Array).size(), n])
	var g := _grid(5)
	for sid: String in pool:
		var e := RulesDB.get_entry("spell", sid)
		var nm := UiText.name_of(e.get("name", {"ko": sid, "en": sid}))
		g.add_child(_card(_glyph("spell:" + sid), nm, sid in picks["prepare"], func() -> void:
			if not (sid in picks["prepare"]) or str(_focus.get("action", "")) == "spell:" + sid:
				picks["prepare"] = toggle_many(picks["prepare"], sid, n)
			_focus = {"action": "spell:" + sid}
			_refresh(), 66.0, "%s — %s" % [nm, T("%d레벨", "Level %d") % int(e.get("level", 0))]))


func _page_summary() -> void:
	if _info.has("error"):
		_text(str(_info["error"]), 13, S.WARN)
		return
	var cls := RulesDB.get_entry("class", str(picks["class"]))
	_sub("%s %d" % [UiText.name_of(cls["name"]), int(_plan["to"])])
	_text(T("♥ 최대 체력 %d → %d", "♥ Max HP %d → %d") % [c.hp_max, int(_info["hp"])], 15, S.GOLD)
	if int(_info["ac"]) != c.ac():
		_text(T("방어도 %d → %d", "AC %d → %d") % [c.ac(), int(_info["ac"])], 13)
	for sc: Dictionary in _plan["subclass_options"]:
		if str(sc["id"]) == str(picks["subclass"]):
			_text(T("하위 직업: ", "Subclass: ") + UiText.name_of(sc["name"]), 13)
	if not (picks["asi_pick"] as Dictionary).is_empty() and _plan.get("asi", false):
		var pk: Dictionary = picks["asi_pick"]
		var parts: Array = []
		if pk.has("feat"):
			parts.append(UiText.name_of(RulesDB.get_entry("feat", str(pk["feat"])).get("name", {"ko": pk["feat"], "en": pk["feat"]})))
		for a: String in pk:
			if a in ABILS:
				parts.append("%s +%d" % [CC._tn(CC.ABIL[a]), int(pk[a])])
		_text(T("재주: ", "Feat: ") + ", ".join(parts), 13)
	var feats: Array = _info.get("features", [])
	if not feats.is_empty():
		_sub(T("새 특성", "New Features"))
		_text(" · ".join(feats), 12)
	var sps: Array = _info.get("spells", [])
	if not sps.is_empty():
		_sub(T("새 주문 %d", "New Spells %d") % sps.size())
		var g := _grid(6)
		for sid: String in sps:
			var nm := UiText.name_of(RulesDB.get_entry("spell", sid).get("name", {"ko": sid, "en": sid}))
			g.add_child(_card(_glyph("spell:" + sid), nm, false, func() -> void: InfoCard.popup(self, InfoCard.from_action(world, c, "spell:" + sid)), 54.0))


func _build_right() -> void:
	for ch in _right_box.get_children():
		_right_box.remove_child(ch)
		ch.queue_free()
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 10)
	_right_box.add_child(top)
	var por := TextureRect.new()
	por.texture = S.portrait_tex(c)
	por.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	por.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	por.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	por.custom_minimum_size = Vector2(80, 80)
	top.add_child(por)
	var tv := VBoxContainer.new()
	tv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(tv)
	var title := S.title(c.label(), 17)
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	tv.add_child(title)
	var sub := Label.new()
	var cl: Dictionary = _info.get("classes", c.class_levels)
	if cl.is_empty():
		cl = {str(c.class_id): c.level + (1 if _info.has("hp") else 0)}
	var parts: Array = []
	for k: String in cl:
		var nm := UiText.name_of(RulesDB.get_entry("class", k).get("name", {"ko": k, "en": k}))
		var scid := str((_info.get("subclass_ids", c.subclass_ids) as Dictionary).get(k, ""))
		for sc: Dictionary in RulesDB.get_entry("class", k).get("subclasses", []):
			if str(sc["id"]) == scid:
				nm = "%s(%s)" % [nm, UiText.name_of(sc["name"])]
		parts.append("%s %d" % [nm, int(cl[k])])
	sub.text = T("%d레벨\n", "Level %d\n") % (c.level + 1) + "\n".join(parts)
	sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	sub.custom_minimum_size = Vector2(150, 0)
	sub.add_theme_font_size_override("font_size", 12)
	sub.add_theme_color_override("font_color", S.TEXT_DIM)
	tv.add_child(sub)
	var newab: Dictionary = _info.get("abilities", c.abilities)
	var rows: Array = []
	for a: String in ABILS:  # BG3 배치: 내성 숙련 = 육각, 주문 능력 = 별, 오른 값 = 금색
		var nv := int(newab.get(a, c.abilities[a]))
		rows.append([CC._tn(CC.ABIL[a]), nv, c.save_proficiencies.has(a), str(c.spellcasting_ability) == a, S.GOLD if nv != int(c.abilities[a]) else S.TEXT])
	_right_box.add_child(load("res://scenes/ui/ornate_parts.gd").ability_row(rows))
	var hp := Label.new()
	hp.text = T("최대 HP %d → %d", "Max HP %d → %d") % [c.hp_max, int(_info.get("hp", c.hp_max))] + T(" · 방어도 %d", " · AC %d") % int(_info.get("ac", c.ac()))
	hp.add_theme_font_size_override("font_size", 13)
	hp.add_theme_color_override("font_color", S.GOLD)
	_right_box.add_child(hp)
	var feats: Array = _info.get("features", [])
	if not feats.is_empty():
		_right_box.add_child(S.section(T("새 특성", "New Features"), 14))
		var fids: Array = _info.get("feature_ids", [])
		for i in mini(feats.size(), 14):  # 아이콘 + 이름 — 누르면 전투 화면 설명 창(2026-12-18)
			var chip := HBoxContainer.new()
			chip.add_theme_constant_override("separation", 6)
			var ic := _glyph("feature:" + str(fids[i]))
			ic.custom_minimum_size = Vector2(26, 26)
			ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
			chip.add_child(ic)
			var fl := Label.new()
			fl.text = str(feats[i])
			fl.add_theme_font_size_override("font_size", 12)
			chip.add_child(fl)
			chip.tooltip_text = str(feats[i])
			InfoCard.clickable(chip, self, world, c, "feature:" + str(fids[i]))
			_right_box.add_child(chip)
	var sps: Array = _info.get("spells", [])
	if not sps.is_empty():
		_right_box.add_child(S.section(T("새 주문", "New Spells"), 14))
		var sg := HFlowContainer.new()
		sg.add_theme_constant_override("h_separation", 3)
		sg.add_theme_constant_override("v_separation", 3)
		_right_box.add_child(sg)
		for sp: String in sps.slice(0, 12):
			var ic := _glyph("spell:" + sp)
			ic.custom_minimum_size = Vector2(34, 34)
			ic.tooltip_text = UiText.name_of(RulesDB.get_entry("spell", sp).get("name", {"ko": sp, "en": sp}))
			InfoCard.clickable(ic, self, world, c, "spell:" + sp)
			sg.add_child(ic)
	if _info.has("error"):
		var er := Label.new()
		er.text = str(_info["error"])
		er.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		er.custom_minimum_size = Vector2(240, 0)
		er.add_theme_color_override("font_color", S.WARN)
		_right_box.add_child(er)

extends RefCounted
## 컷신 틀기(2026-12-24 — 규칙은 scripts/rules/cutscenes.gd). 위아래 검은 띠 + 자막, 카메라 이동·확대, 빛·소리·흔들림·효과, 인물 동작.
## steps 한 줄의 열쇠(여럿을 같이 적으면 같이 시작): 기다리는 시간은 "wait"(없으면 cam·text의 sec 중 긴 것).
##   "cam": [x, y] | "party" | 생물·굳은 사람 이름, "zoom", "sec", "lift": 위로 더 올려다볼 칸 · "cut": true(바로 자르기)
##   "text": {ko, en}, "who": {ko, en}(말하는 이) · "title": {ko, en}, "sub": {ko, en}
##   "light": {exposure, tint, shadow, sat}, "light_sec" · "sfx" · "hush": 온 소리 죽임(끝나면 되살림) · "shake": 세기 · "fx": 효과 이름, "at": [x, y]
##   "plate": 일러스트 id("" = 걷기, plate_view.gd — 자막 뒤에 깔린다)
##   "anim": {이름: 동작 키} · "face": {이름: [x, y]} · "place": {이름: [x, y]} · "mover": {id: {값}} · "fade": 0(보임)~1(검정)
## 글은 한 문장씩 타자 치듯 나오고 넘겨야 다음 문장(talk_text.gd). 누르면(클릭·터치·Space) 다음으로, 건너뛰기 단추·Esc는 끝까지. 끝나면 카메라·빛을 돌려놓고 finish로 결과를 남긴다.
## 캡처: --cutscene=<id> [--cut_step=<n>] 그 장면을 n번째 줄부터 튼다.

const V := preload("res://scenes/battle/view3d.gd")
const Cutscenes := preload("res://scripts/rules/cutscenes.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const TalkText := preload("res://scenes/ui/talk_text.gd")
const TypeLabel := preload("res://scenes/ui/type_label.gd")
const PlateView := preload("res://scenes/ui/plate_view.gd")
const FAR := 30.0
const BAR := 0.11       # 띠 높이(화면 비율)
const LINE_SEC := 1.2   # 자막 기본 + 글자마다
const CHAR_SEC := 0.055

var s: BattleScene
var playing := false
var _layer: CanvasLayer
var _bars: Array[ColorRect] = []
var _text: RichTextLabel
var _who: Label
var _more: Label
var _title: Label
var _sub: Label
var _black: ColorRect
var _pic: PlateView
var _next := false
var _skip := false
var _tw: Tween


func _init(scene: BattleScene) -> void:
	s = scene


## 틀 장면이 있으면 튼다(battle_scene._check_combat·턴 사이). 화면이 없거나 빠른 실행이면 결과만 남긴다.
func check() -> bool:
	if playing or s.world.is_empty():
		return playing
	var d := Cutscenes.due(s.world)
	if d.is_empty():
		return false
	if not wanted():
		Cutscenes.finish(s.world, d)
		return false
	play(d)
	return true


func wanted() -> bool:
	return DisplayServer.get_name() != "headless" and not s.args.has("autoplay") and not s.args.has("fast") and (not s.args.has("shot") or s.args.has("cutscene"))


func play(d: Dictionary) -> void:
	if s.flow.boss_ui != null:
		s.flow.boss_ui.done()  # 우두머리 등장이 아직이면 접고(화면 단추를 되돌려) 시작한다
	playing = true
	_skip = false
	if s.explore != null:
		s.explore.stop_all()
	_build()
	var back := {"pos": s.cam_target, "zoom": s.cam_zoom, "follow": s.follow, "ui": s.ui.visible}
	s.follow = false
	s.ui.visible = false
	_bars_hidden(true)
	var tw := s.create_tween().set_parallel(true)
	for b: ColorRect in _bars:
		tw.tween_property(b, "custom_minimum_size:y", _h() * BAR, 0.5).set_trans(Tween.TRANS_SINE)
	var steps: Array = d["steps"]
	var i := int(s.args.get("cut_step", "0"))
	while i < steps.size() and not _skip and is_instance_valid(s) and s.is_inside_tree():
		await _step(steps[i])
		i += 1
	Sfx.hush(false)
	if not is_instance_valid(s) or not s.is_inside_tree():
		return
	Cutscenes.finish(s.world, d)
	for st: Dictionary in steps:  # 건너뛴 줄의 배경 상태도 남긴다
		_movers(st)
	if _tw != null:
		_tw.kill()
	var mood := _mood()
	if mood != null:
		mood.pop(0.8)
	var out := s.create_tween().set_parallel(true)
	out.tween_property(_layer.get_child(0), "modulate:a", 0.0, 0.35)
	if s.selected != null and s.views.has(s.selected):
		out.tween_property(s, "cam_target", s.views[s.selected].position + s.FOLLOW_UP, 0.6).set_trans(Tween.TRANS_SINE)
	out.tween_property(s, "cam_zoom", back["zoom"], 0.6).set_trans(Tween.TRANS_SINE)
	await out.finished
	_layer.queue_free()
	_layer = null
	s.follow = true
	s.ui.visible = back["ui"]
	_bars_hidden(false)
	playing = false
	s._refresh()
	s._check_combat()


## 장면 중 입력: 받았으면 true
func input(e: InputEvent) -> bool:
	if not playing:
		return false
	if e is InputEventKey and e.pressed and not e.echo:
		if e.physical_keycode == KEY_ESCAPE:
			_skip = true
		_next = true
	elif e is InputEventMouseButton and e.pressed or e is InputEventScreenTouch and e.pressed:
		_next = true
	return true


func _step(st: Dictionary) -> void:
	_next = false
	var hold := 0.0
	if st.has("fade"):
		s.create_tween().tween_property(_black, "modulate:a", float(st["fade"]), float(st.get("fade_sec", 0.6)))
	if st.has("light"):
		var mood := _mood()
		if mood != null:
			mood.push(st["light"], float(st.get("light_sec", st.get("sec", 1.5))))
	if st.has("place"):
		for id: String in st["place"]:
			var c := _who_is(id)
			var to := Vector2i(int(st["place"][id][0]), int(st["place"][id][1]))
			if c != null and s.world["grid"].creature_at(to) == null:
				s.world["grid"].move_creature(c, to)
				s.views[c].sync()
	for id: String in st.get("face", {}):
		var c := _who_is(id)
		if c != null:
			s.views[c].face_toward(Vector2i(int(st["face"][id][0]), int(st["face"][id][1])))
	for id: String in st.get("anim", {}):
		var c := _who_is(id)
		if c != null and s.views[c].has_rig():
			s.views[c].play_motion(str(st["anim"][id]))
	_movers(st)
	if st.has("plate"):
		_plate(str(st["plate"]))
	if st.has("hush"):
		Sfx.hush(bool(st["hush"]))
	if st.has("sfx"):
		Sfx.play(str(st["sfx"]))
	if st.has("shake"):
		s.vfx.shake(float(st["shake"]))
	if st.has("fx"):
		s.vfx._play(str(st["fx"]), _at(st.get("at", "party")), {})
	if st.has("cam"):
		var sec := 0.0 if bool(st.get("cut", false)) else float(st.get("sec", 2.0))
		var to := _at(st["cam"]) + Vector3(0, float(st.get("lift", 0.0)), 0)
		if Vector2(to.x - s.cam_target.x, to.z - s.cam_target.z).length() > FAR:
			sec = 0.0  # 다른 층(격자에서 멀리 떼어 둔 구역)으로는 바로 자른다
		if _tw != null:
			_tw.kill()
		if sec <= 0.0:
			s.cam_target = to
			s.cam_zoom = float(st.get("zoom", s.cam_zoom))
		else:
			_tw = s.create_tween().set_parallel(true).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
			_tw.tween_property(s, "cam_target", to, sec)
			_tw.tween_property(s, "cam_zoom", float(st.get("zoom", s.cam_zoom)), sec)
		hold = float(st.get("sec", 2.0))
	_text.clear()
	_who.text = ""
	if st.has("title"):
		_title.text = UiText.name_of(st["title"])
		_sub.text = UiText.name_of(st["sub"]) if st.has("sub") else ""
		var tt := s.create_tween()
		tt.tween_property(_title.get_parent(), "modulate:a", 1.0, 0.7)
		tt.tween_interval(maxf(1.4, float(st.get("wait", 2.6)) - 1.4))
		tt.tween_property(_title.get_parent(), "modulate:a", 0.0, 0.7)
		hold = maxf(hold, 2.8)
	if st.has("text"):
		await _read(st)
		if not is_instance_valid(s) or not s.is_inside_tree():
			return
		if st.has("cam") and _tw != null and _tw.is_running():
			_tw.custom_step(99.0)
		return
	hold = float(st.get("wait", hold))
	var t := 0.0
	while t < hold and not _next and not _skip:
		await s.get_tree().process_frame
		if not is_instance_valid(s) or not s.is_inside_tree():
			return
		t += s.get_process_delta_time()
	if _next and st.has("cam") and _tw != null and _tw.is_running():
		_tw.custom_step(99.0)


## 일러스트를 자막 뒤에 깐다("" = 걷기). 그림 파일이 없으면 맵이 그대로 보인다
func _plate(id: String) -> void:
	if id == "":
		_pic.close()
	elif PlateView.ready_to_show(RulesDB.get_entry("plate", id)):
		_pic.world = s.world
		_pic.open(RulesDB.get_entry("plate", id))


## 자막: 한 문장씩 타자 치듯, 넘겨야 다음 문장(카메라는 그동안 제 갈 길을 간다). 캡처 때는 시간만큼만 기다린다.
func _read(st: Dictionary) -> void:
	var who := UiText.name_of(st["who"]) if st.has("who") else ""
	for p: Dictionary in TalkText.pages(UiText.name_of(st["text"])):
		_who.text = p["who"] if p["who"] != "" else who
		_text.play(p, _who.text)
		_next = false
		var t := 0.0
		while not _skip:
			await s.get_tree().process_frame
			if not is_instance_valid(s) or not s.is_inside_tree():
				return
			t += s.get_process_delta_time()
			_more.modulate.a = 0.0 if _text.typing else 0.55 + 0.45 * sin(t * 5.0)
			if _next and _text.typing:
				_text.finish()
				_next = false
			elif _next or (s.args.has("shot") and t > LINE_SEC + CHAR_SEC * str(p["text"]).length()):
				break
		_more.modulate.a = 0.0
	_next = false


## 머리 위 HP 막대도 장면 중에는 감춘다
func _bars_hidden(on: bool) -> void:
	preload("res://scenes/battle/actor_view.gd").Hud.off = on
	for c: Node in s.views:
		if s.views[c].hud != null:
			s.views[c].hud.queue_redraw()


func _movers(st: Dictionary) -> void:
	var m: Node = s.map_view.get_node_or_null("map_movers")
	if m != null:
		for id: String in st.get("mover", {}):
			m.tell(id, st["mover"][id])


func _mood() -> Node:
	return s.map_view.get_node_or_null("map_mood")


func _who_is(id: String) -> Node:
	if id == "leader":
		return s.selected if s.selected != null else s.party[0]
	for c: Node in s.views:
		if str(c.name) == id or str(c.get_meta("story_id", "")) == id:
			return c
	return null


## 자리: [x, y] · "party" · 이름(생물 → 굳은 사람)
func _at(v: Variant) -> Vector3:
	if v is Array:
		var p := Vector2(float(v[0]) + 0.5, float(v[1]) + 0.5)
		return Vector3(p.x, s.map_view.ground_at(p) if s.world["grid"].in_bounds(Vector2i(int(v[0]), int(v[1]))) else 0.0, p.y)
	var c := _who_is("leader" if str(v) == "party" else str(v))
	if c != null:
		return s.views[c].position
	for f: Dictionary in RulesDB.get_entry("map", str(s.world["map_id"])).get("figures", []):
		if str(f["id"]) == str(v):
			return _at(f["cell"])
	return s.cam_target


func _h() -> float:
	return s.get_viewport().get_visible_rect().size.y


func _build() -> void:
	_layer = CanvasLayer.new()
	_layer.layer = 60
	s.add_child(_layer)
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_layer.add_child(root)
	_black = ColorRect.new()
	_black.color = Color(0.02, 0.018, 0.02)
	_black.set_anchors_preset(Control.PRESET_FULL_RECT)
	_black.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_black.modulate.a = 0.0
	root.add_child(_black)
	_pic = PlateView.new()
	root.add_child(_pic)
	_bars = []
	for top: bool in [true, false]:
		var b := ColorRect.new()
		b.color = Color(0.02, 0.018, 0.02)
		b.set_anchors_preset(Control.PRESET_TOP_WIDE if top else Control.PRESET_BOTTOM_WIDE)
		b.grow_vertical = Control.GROW_DIRECTION_END if top else Control.GROW_DIRECTION_BEGIN
		b.mouse_filter = Control.MOUSE_FILTER_IGNORE
		root.add_child(b)
		_bars.append(b)
	var box := VBoxContainer.new()
	box.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	box.grow_horizontal = Control.GROW_DIRECTION_BOTH
	box.grow_vertical = Control.GROW_DIRECTION_BEGIN
	box.offset_bottom = -_h() * BAR - 14.0
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(box)
	_who = _label(box, 17, S.GOLD)
	_text = TypeLabel.new(23)
	_text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_text.custom_minimum_size = Vector2(minf(900.0, s.get_viewport().get_visible_rect().size.x * 0.8), 72)
	_text.add_theme_color_override("font_outline_color", Color(0.02, 0.018, 0.02))
	_text.add_theme_constant_override("outline_size", 6)
	box.add_child(_text)
	_more = _label(box, 13, S.GOLD_SOFT)
	_more.text = UiText.t("talk_next")
	_more.modulate.a = 0.0
	var tb := VBoxContainer.new()
	tb.anchor_left = 0.5
	tb.anchor_right = 0.5
	tb.anchor_top = 0.73
	tb.anchor_bottom = 0.73
	tb.grow_horizontal = Control.GROW_DIRECTION_BOTH
	tb.grow_vertical = Control.GROW_DIRECTION_BOTH
	tb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tb.modulate.a = 0.0
	root.add_child(tb)
	_title = S.title("", 46)
	_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_title.add_theme_color_override("font_outline_color", Color.BLACK)
	_title.add_theme_constant_override("outline_size", 8)
	tb.add_child(_title)
	_sub = _label(tb, 18, S.TEXT)
	var skip := Button.new()
	skip.text = UiText.t("cut_skip")
	skip.flat = true
	skip.focus_mode = Control.FOCUS_NONE
	skip.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	skip.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	skip.offset_right = -18.0
	skip.offset_top = 8.0
	skip.custom_minimum_size = Vector2(110, 44)
	skip.pressed.connect(func() -> void: _skip = true)
	root.add_child(skip)


func _label(box: Control, px: int, col: Color) -> Label:
	var l := Label.new()
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_font_size_override("font_size", px)
	l.add_theme_color_override("font_color", col)
	l.add_theme_color_override("font_outline_color", Color.BLACK)
	l.add_theme_constant_override("outline_size", 6)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.custom_minimum_size.x = minf(900.0, s.get_viewport().get_visible_rect().size.x - 80.0)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(l)
	return l

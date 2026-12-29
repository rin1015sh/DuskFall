extends Node
## 대화창(2026-12-26, 사용자가 고른 5번): 초상이 창 위로 튀어나오고, 서술은 화면 위 띠에, 말은 아래 창에 — 누구의 글인지 자리로 가른다.
## 노드 글을 말하는 사람마다 한 차례로 묶어(talk_text.gd turns) 타자 치듯 보이고, 다 읽으면 선택지를 연다. 편지([letter])는 양피지(letter_view.gd)로 펼친다.
## 넘기기: Space·Enter·→ 또는 화면 아무 곳 누르기. 나오는 중이면 마저 보이고, 다 나왔으면 다음 차례. [건너뛰기] = 선택지까지 한꺼번에.
## 표정: 말에 단 표식([grin]…) → 어조([shout]·[shake]·[tremble]·[fade]) → 노드 몸짓 → 평소 얼굴.
## 선택지가 열리면 숫자키 1~9로도 고른다. 같은 대화에서 이미 읽은 글로 돌아오면 다시 읽히지 않고 바로 선택지를 연다.

signal opened  # 선택지를 보일 차례

const TalkText := preload("res://scenes/ui/talk_text.gd")
const TypeLabel := preload("res://scenes/ui/type_label.gd")
const LetterView := preload("res://scenes/ui/letter_view.gd")
const Portrait := preload("res://scenes/ui/pixel_portrait.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const Settings := preload("res://scenes/ui/game_settings.gd")
const TEXT_MAX := 230.0
const FACE := Vector2(150, 175)  # 초상(96×112도트 비율)
const RISE := 112.0              # 초상이 창 위로 나온 높이
const GUARD := 0.22  # 마지막 문장을 넘기던 손이 선택지를 누르지 않게
const POSE_MOOD := {"startle": "surprise", "fold": "stern", "shake": "stern"}  # 몸짓(talk_pose.gd) → 얼굴

var s: BattleScene
var pages: Array = []  # 차례들(TalkText.turns)
var at := 0
var name_label: Label
var next_label: Label
var tools: Control
var roll: ScrollContainer  # 말 자리
var caption: PanelContainer  # 위쪽 서술
var tale: RichTextLabel
var letter: Control
var skip_btn: Button
var again_btn: Button
var speaker := ""
var _cur: RichTextLabel  # 지금 나오는 글(말 또는 서술)
var _plate: Control
var _gap: Control  # 초상이 창 안에서 차지하는 자리
var _open := false
var _since := 0.0
var _read := {}     # 이 대화에서 읽은 글
var _dlg: RefCounted
var _next_face: Texture2D
var _shown_who := ""
var _key := ""


func _init(scene: BattleScene) -> void:
	s = scene
	name = "dialog_pages"


func setup(col: VBoxContainer, root: Control) -> void:
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 0)
	col.add_child(head)
	_gap = Control.new()
	_gap.custom_minimum_size = Vector2(FACE.x + 22, FACE.y - RISE + 4)
	head.add_child(_gap)
	roll = ScrollContainer.new()
	roll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	roll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(roll)
	s.dlg_text = TypeLabel.new(16)
	s.dlg_text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	roll.add_child(s.dlg_text)
	_cur = s.dlg_text
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	tools = row
	next_label = Label.new()
	next_label.text = UiText.t("talk_next")
	next_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	next_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	next_label.add_theme_color_override("font_color", S.GOLD_SOFT)
	next_label.add_theme_font_size_override("font_size", 13)
	row.add_child(next_label)
	skip_btn = _tool("talk_skip", skip)
	row.add_child(skip_btn)
	col.add_child(row)
	again_btn = _tool("letter_again", _read_again)
	again_btn.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	again_btn.add_theme_color_override("font_color", S.GOLD_SOFT)
	col.add_child(again_btn)
	_build_face()
	_build_caption(root)
	letter = LetterView.new()
	letter.closed.connect(_letter_closed)
	for l: RichTextLabel in [s.dlg_text, tale]:
		l.typed.connect(_on_typed)
		l.shouted.connect(_kick)


## 창 위로 튀어나온 초상과 이름판
func _build_face() -> void:
	var over := Control.new()  # 판의 안쪽 자리를 덮는 빈 판 — 그 밖으로 나가 그린다
	over.mouse_filter = Control.MOUSE_FILTER_IGNORE
	s.dlg_panel.add_child(over)
	var pf := PanelContainer.new()
	pf.add_theme_stylebox_override("panel", S.slot(S.GOLD, false))
	pf.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pf.position = Vector2(0, -RISE)
	over.add_child(pf)
	s.dlg_portrait = TextureRect.new()
	s.dlg_portrait.custom_minimum_size = FACE
	s.dlg_portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	s.dlg_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	s.dlg_portrait.mouse_filter = Control.MOUSE_FILTER_IGNORE
	S.crisp(s.dlg_portrait)
	pf.add_child(s.dlg_portrait)
	_plate = PanelContainer.new()
	var sb := S.panel(6, S.BRONZE, S.BG_DEEP, 2)
	sb.content_margin_left = 18
	sb.content_margin_right = 18
	sb.content_margin_top = 3
	sb.content_margin_bottom = 3
	_plate.add_theme_stylebox_override("panel", sb)
	_plate.mouse_filter = Control.MOUSE_FILTER_IGNORE
	over.add_child(_plate)
	name_label = S.title("", 19)
	_plate.add_child(name_label)


## 서술 자리: 화면 위 가운데의 어두운 띠
func _build_caption(root: Control) -> void:
	caption = PanelContainer.new()
	var g := GradientTexture2D.new()
	g.gradient = Gradient.new()
	g.gradient.offsets = PackedFloat32Array([0.0, 0.14, 0.86, 1.0])
	var dark := Color(0.047, 0.035, 0.027, 0.92)
	g.gradient.colors = PackedColorArray([Color(dark, 0.0), dark, dark, Color(dark, 0.0)])
	var sb := StyleBoxTexture.new()
	sb.texture = g
	sb.content_margin_left = 70
	sb.content_margin_right = 70
	sb.content_margin_top = 12
	sb.content_margin_bottom = 12
	caption.add_theme_stylebox_override("panel", sb)
	caption.mouse_filter = Control.MOUSE_FILTER_IGNORE
	caption.anchor_left = 0.5
	caption.anchor_right = 0.5
	caption.offset_left = -370
	caption.offset_right = 370
	caption.offset_top = 64
	tale = TypeLabel.new(16)
	tale.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	tale.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	caption.add_child(tale)
	caption.visible = false
	root.add_child(caption)


func _tool(key: String, f: Callable) -> Button:
	var b := Button.new()
	b.text = UiText.t(key)
	b.flat = true
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = Vector2(110, 34)
	b.add_theme_font_size_override("font_size", 13)
	b.pressed.connect(f)
	return b


## 노드 글(과 숨은 판정으로 알게 된 것)을 튼다. 같은 자리를 다시 그리는 것이면(말하는 사람 바꾸기) 글을 그대로 둔다.
func start(dlg: RefCounted, who: String) -> void:
	speaker = who
	if dlg != _dlg:
		_dlg = dlg
		_read = {}
		_key = ""
		pages = []
		_blank()
	var text := UiText.name_of(dlg.text())
	var key := "%s|%d|%s" % [dlg.node_id, dlg.history.size(), text]
	if key == _key:
		if _open:
			opened.emit()
		return
	_key = key
	var fresh: Array = [] if _read.has(text) and not dlg.finished and not pages.is_empty() else TalkText.pages(text)
	_read[text] = true
	for l: Dictionary in dlg.extra_lines:
		fresh += TalkText.insight(str(l.get("skill", "")), UiText.name_of(l))
	if fresh.is_empty():
		_done()  # 읽은 글이거나 글이 없다 — 하던 말을 띄워 둔 채 선택지만 다시 연다
		return
	pages = TalkText.turns(fresh)
	_open = false
	for p: Dictionary in pages:  # 이 노드에 나올 얼굴을 미리 그려 둔다
		var c := _find(p["who"] if p["who"] != "" else speaker)
		if c != null and p["speech"]:
			_face(c, p["mood"])
	_blank()
	if s.args.has("shot"):  # 캡처: 마지막 차례(또는 --page=<n>)까지 다 보인 채로
		_show(0)
		_upto(clampi(int(s.args.get("page", str(pages.size() - 1))), 0, pages.size() - 1))
		return
	_show(0)


## 앞 노드의 글을 지운다
func _blank() -> void:
	for l: RichTextLabel in [s.dlg_text, tale]:
		l.typing = false
		l.clear()
	roll.custom_minimum_size.y = 0.0


func _show(i: int, unfold := true) -> void:
	at = i
	roll.scroll_vertical = 0
	var p: Dictionary = pages[i]
	_since = 0.0
	tools.visible = not _open
	again_btn.visible = false
	next_label.modulate.a = 0.0
	_dress(i)
	if p.get("letter", false):
		if unfold:
			letter.open(p["papers"], p["who"])
		return
	_cur = s.dlg_text if p["speech"] else tale
	var lead := ""
	if p.get("insight", false) and p["who"] != "":
		lead = "[color=#%s]%s[/color]  " % [TalkText.INSIGHT.to_html(false), p["who"]]
	_cur.play(p, _name_at(i) if p["speech"] else "", false, lead)


func _name_at(i: int) -> String:
	return pages[i]["who"] if pages[i]["who"] != "" else speaker


## 초상·이름판: 말하는 사람. 서술이 나올 때는 방금(없으면 다음에) 말하는 사람을 어둡게 둔다
func _dress(i: int) -> void:
	var k := i
	var talk: Callable = func(n: int) -> bool: return pages[n]["speech"] and not pages[n].get("letter", false)
	while k >= 0 and not talk.call(k):
		k -= 1
	if k < 0:
		k = i
		while k < pages.size() and not talk.call(k):
			k += 1
	var who: String = _name_at(k) if k < pages.size() else speaker
	var mood: String = pages[k]["mood"] if k < pages.size() else ""
	if mood == "" and who == speaker:
		mood = POSE_MOOD.get(str(s.dlg.node().get("pose", "")), "")
	var c := _find(who)
	var face: Texture2D = _face(c, mood) if c != null else (_figure_face(mood) if who == speaker else null)
	_next_face = null
	if face != null and who == _shown_who and s.dlg_portrait.texture != null and Portrait.pending(face):
		_next_face = face  # 새 표정이 다 그려질 때까지 하던 얼굴
	else:
		s.dlg_portrait.texture = face
	_shown_who = who
	var seen: bool = face != null
	s.dlg_portrait.get_parent().visible = seen
	_gap.visible = seen
	_plate.position = Vector2(FACE.x + 22 if seen else 0.0, -36)
	name_label.text = c.label() if c != null and who != speaker else who
	_plate.reset_size()
	var live := k == i or k >= pages.size()
	s.dlg_portrait.modulate = Color.WHITE if live else Color(0.55, 0.52, 0.5)
	s.dlg_text.modulate.a = 1.0 if live else 0.45


## 이름으로 찾은 생물: 대화 상대 → 파티 → 이 맵에 선 사람. "토르방"은 "토르방 하르크", "살로메 바인"은 "조합장 살로메 바인"
func _find(who: String) -> Node:
	var npc: Node = s.dlg.npc
	if who == speaker and npc != null and is_instance_valid(npc):
		return npc
	if who == "" or s.world.get("grid") == null:
		return null
	for c: Node in s.world.get("party", []) + s.world["grid"].creatures():
		if is_instance_valid(c) and (c.label().ends_with(who) or c.label().begins_with(who + " ")):
			return c
	return null


## 표정을 적지 않은 말은 담담한 얼굴(calm) — 다쳤거나 모습 데이터에 평소 표정(mood)이 있으면 그 얼굴
static func _face(c: Node, mood := "") -> Texture2D:
	var t := S.portrait_tex(c)
	if not (t is ImageTexture and t.get_width() == Portrait.W * Portrait.UP):
		return t
	if mood == "" and Portrait.mood_of(c) == "" and not Portrait.Cutout.look(c).has("mood"):
		mood = "calm"
	return Portrait.texture_for(c, mood) if mood != "" else t


## 대화 상대가 생물이 아닐 때: 맵에 놓인 모습(figures) 또는 대화 데이터 speaker_look(꿈속의 노인)
func _figure_face(mood: String) -> Texture2D:
	var fig: Dictionary = s.dialog_ui._speaker_figure()
	var look: Dictionary = fig.get("look", s.dlg.data.get("speaker_look", {}))
	if look.is_empty():
		return null
	var doll := look_node(look)
	var t := _face(doll, mood)
	doll.free()
	return t


## 겉모습 계산용(생물 아님 — map_figures와 같음). 쓰고 나서 free
static func look_node(look: Dictionary) -> Node:
	var n := Node.new()
	n.set_meta("monster", "figure")
	n.set_meta("art", {"doll": look})
	return n


## 말 자리의 높이를 글에 맞춘다(TEXT_MAX를 넘으면 그 안에서 굴린다). 매 프레임 본다 — minimum_size_changed는 앞 글과 줄 수가 같으면
## 오지 않아, 그때마다 자리가 0으로 접힌 채 말이 보이지 않았다(2026-12-29)
func _fit() -> void:
	var h: float = s.dlg_text.get_combined_minimum_size().y if s.dlg_text.get_total_character_count() > 0 else 0.0
	if is_equal_approx(roll.custom_minimum_size.y, minf(h, TEXT_MAX)):
		return
	roll.custom_minimum_size.y = minf(h, TEXT_MAX)
	roll.scroll_vertical = 0
	s.dialog_ui._fit_options.call_deferred()


func reading() -> bool:
	return s.dlg != null and s.dlg_panel.visible and not _open


func advance() -> void:
	if _cur.typing:
		_cur.finish()
	elif at < pages.size() - 1:
		_show(at + 1)


func skip() -> void:
	_upto(pages.size() - 1)


## i번째 차례까지 한꺼번에. 지나온 편지는 펼치지 않는다([편지 다시 펼치기]로 본다)
func _upto(i: int) -> void:
	_cur.finish()
	while at < i:
		_show(at + 1, false)
		_cur.finish()
	if pages[at].get("letter", false) and at >= pages.size() - 1 and not letter.visible:
		_done()


func _on_typed() -> void:
	if at >= pages.size() - 1:
		_done()


func _letter_closed() -> void:
	if not reading():
		_since = 0.0
	elif at >= pages.size() - 1:
		_done()
	else:
		_show(at + 1)


func _read_again() -> void:
	for p: Dictionary in pages:
		if p.get("letter", false):
			letter.open(p["papers"], p["who"])
			return


func _done() -> void:
	_open = true
	_since = 0.0
	tools.visible = false
	again_btn.visible = pages.any(func(p: Dictionary) -> bool: return p.get("letter", false))
	opened.emit()


## 고함: 창이 한 번 튄다
func _kick() -> void:
	var amp := 9.0 * Settings.shake
	if amp <= 0.0 or not is_inside_tree():
		return
	var tw := create_tween()
	for k in 6:
		tw.tween_property(s.dlg_panel, "pivot_offset", s.dlg_panel.size / 2.0, 0.0)
		tw.tween_property(s.dlg_panel, "rotation", (0.006 if k % 2 == 0 else -0.006) * (1.0 - k / 6.0) * Settings.shake, 0.035)
	tw.tween_property(s.dlg_panel, "rotation", 0.0, 0.04)
	s.vfx.shake(0.05)


func _process(delta: float) -> void:
	_since += delta
	if _next_face != null and not Portrait.pending(_next_face):
		s.dlg_portrait.texture = _next_face
		_next_face = null
	caption.offset_top = 12 if s.dialog_ui.plate_win.showing != "" else 64  # 그림이 화면을 덮으면 위쪽 단추 자리가 빈다
	caption.visible = s.dlg != null and s.dlg_panel.visible and tale.get_total_character_count() > 0 and not letter.visible and s._roll_ctx.is_empty()
	if s.dlg != null and s.dlg_panel.visible:
		_fit()
	if reading() and not _cur.typing:
		next_label.modulate.a = 0.55 + 0.45 * sin(_since * 5.0)


func _input(e: InputEvent) -> void:
	if letter.visible or s.dlg == null or not s.dlg_panel.visible or s.cut.playing or not s._roll_ctx.is_empty():
		return
	if s.dialog_ui.plate_win.settling():  # 그림만 보이는 동안 누르면 대화창부터
		if e.is_pressed() and (e is InputEventKey or e is InputEventMouseButton or e is InputEventScreenTouch):
			s.dialog_ui.plate_win.hurry()
			get_viewport().set_input_as_handled()
		return
	if e is InputEventKey and e.pressed and not e.echo:
		var key: Key = e.physical_keycode if e.physical_keycode != KEY_NONE else e.keycode
		if not _open and key in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER, KEY_RIGHT]:
			advance()
		elif _open and key >= KEY_1 and key <= KEY_9:
			_pick(int(key - KEY_1))
		elif _open and key in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER] and s.dlg.finished:
			_pick(0)
		else:
			return
		get_viewport().set_input_as_handled()
	elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
		if _open:
			if _since < GUARD:
				get_viewport().set_input_as_handled()
			return
		if skip_btn.is_visible_in_tree() and skip_btn.get_global_rect().has_point(skip_btn.get_global_mouse_position()):
			return
		advance()
		get_viewport().set_input_as_handled()


func _pick(i: int) -> void:
	if _since < GUARD:
		return
	var live: Array = s.dlg_options.get_children().filter(func(b: Node) -> bool: return b is Button and not b.is_queued_for_deletion())
	if i < live.size():
		live[i].pressed.emit()

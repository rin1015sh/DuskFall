extends Node
## 대화창의 글 넘기기(2026-12-25): 노드 글을 한 문장짜리 줄로 잘라(talk_text.gd) 대화창에 한 줄씩 타자 치듯 쌓고, 다 읽으면 선택지를 연다.
## 넘기기: Space·Enter·→ 또는 화면 아무 곳 누르기. 나오는 중이면 마저 보이고, 다 나왔으면 다음 줄. [건너뛰기] = 선택지까지 한꺼번에.
## 글이 길면 글 자리(TEXT_MAX)만 굴러간다.
## 선택지가 열리면 숫자키 1~9로도 고른다. 같은 대화에서 이미 읽은 글로 돌아오면 다시 읽히지 않고 바로 선택지를 연다.

signal opened  # 선택지를 보일 차례

const TalkText := preload("res://scenes/ui/talk_text.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const Settings := preload("res://scenes/ui/game_settings.gd")
const TEXT_MAX := 230.0
const GUARD := 0.22  # 마지막 문장을 넘기던 손이 선택지를 누르지 않게

var s: BattleScene
var pages: Array = []
var at := 0
var name_label: Label
var next_label: Label
var tools: Control
var roll: ScrollContainer  # 글 자리
var skip_btn: Button
var speaker := ""
var _said := ""  # 방금 말한 사람
var _face: Texture2D  # 대화 상대의 초상
var _open := false
var _since := 0.0
var _read := {}     # 이 대화에서 읽은 글
var _dlg: RefCounted
var _key := ""


func _init(scene: BattleScene) -> void:
	s = scene
	name = "dialog_pages"


func setup(col: VBoxContainer) -> void:
	name_label = S.title("", 19)
	col.add_child(name_label)
	col.move_child(name_label, 0)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	tools = row
	next_label = Label.new()
	next_label.text = UiText.t("talk_next")
	next_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	next_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	next_label.add_theme_color_override("font_color", S.GOLD_SOFT)
	next_label.add_theme_font_size_override("font_size", 13)
	row.add_child(next_label)
	skip_btn = _tool("talk_skip", skip)
	row.add_child(skip_btn)
	col.add_child(row)
	roll = ScrollContainer.new()
	roll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	col.add_child(roll)
	col.move_child(roll, 1)
	s.dlg_text.reparent(roll)
	s.dlg_text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.move_child(row, 2)
	s.dlg_text.minimum_size_changed.connect(_fit)
	s.dlg_text.typed.connect(_on_typed)
	s.dlg_text.shouted.connect(_kick)


func _tool(key: String, f: Callable) -> Button:
	var b := Button.new()
	b.text = UiText.t(key)
	b.flat = true
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = Vector2(110, 34)
	b.add_theme_font_size_override("font_size", 13)
	b.pressed.connect(f)
	return b


## 노드 글(과 숨은 판정으로 알게 된 것)을 튼다. 같은 자리를 다시 그리는 것이면(말하는 사람 바꾸기) 쪽을 그대로 둔다.
func start(dlg: RefCounted, who: String) -> void:
	speaker = who
	_face = s.dlg_portrait.texture
	if dlg != _dlg:
		_dlg = dlg
		_read = {}
		_key = ""
		pages = []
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
	pages = fresh
	_open = false
	name_label.text = speaker
	_said = speaker
	if s.args.has("shot"):  # 캡처: 마지막 줄(또는 --page=<n>)까지 다 보인 채로
		_show(0)
		_upto(clampi(int(s.args.get("page", str(pages.size() - 1))), 0, pages.size() - 1))
		return
	_show(0)


func _show(i: int) -> void:
	at = i
	var p: Dictionary = pages[i]
	var other: Texture2D = _face_of(p["who"]) if p["speech"] and p["who"] != speaker else null
	s.dlg_portrait.texture = other if other != null else _face
	s.dlg_portrait.get_parent().visible = s.dlg_portrait.texture != null
	_since = 0.0
	tools.visible = not _open
	next_label.modulate.a = 0.0
	var who: String = p["who"] if p["who"] != "" else (speaker if p["speech"] else "")
	s.dlg_text.play(p, who, i > 0, _lead(p, who, i))


## 줄 앞의 이름: 말하는 사람이 위 이름표(대화 상대)가 아니거나 방금과 바뀌었을 때만
func _lead(p: Dictionary, who: String, i: int) -> String:
	if p.get("insight", false):
		return "[color=#%s]%s[/color]  " % [TalkText.INSIGHT.to_html(false), who] if who != "" and (i == 0 or pages[i - 1]["who"] != who) else ""
	if not p["speech"]:
		return ""
	var fresh: bool = who != _said or (who != speaker and not pages[i - 1]["speech"])
	_said = who
	return "[color=#%s]%s:[/color] " % [S.GOLD_SOFT.to_html(false), who] if fresh else ""


## 글 자리의 높이를 글에 맞추고 새 줄이 보이게 끝으로 굴린다
func _fit() -> void:
	var h: float = s.dlg_text.get_combined_minimum_size().y
	if is_equal_approx(roll.custom_minimum_size.y, minf(h, TEXT_MAX)) and h <= TEXT_MAX:
		return
	roll.custom_minimum_size.y = minf(h, TEXT_MAX)
	s.dialog_ui._fit_options.call_deferred()
	await get_tree().process_frame
	if is_instance_valid(roll):
		roll.scroll_vertical = int(h)


## 끼어든 사람의 얼굴(이 맵에 서 있는 생물이면)
func _face_of(who: String) -> Texture2D:
	if who == "" or s.world.get("grid") == null:
		return null
	for c: Node in s.world["grid"].creatures():
		if is_instance_valid(c) and c.label().ends_with(who):  # "조합장 살로메 바인"도 "살로메 바인"으로
			return S.framed_tex(c, Vector2(86, 86), 4.0)
	return null


func reading() -> bool:
	return s.dlg != null and s.dlg_panel.visible and not _open


func advance() -> void:
	if s.dlg_text.typing:
		s.dlg_text.finish()
	elif at < pages.size() - 1:
		_show(at + 1)


func skip() -> void:
	_upto(pages.size() - 1)


func _upto(i: int) -> void:
	s.dlg_text.finish()
	while at < i:
		_show(at + 1)
		s.dlg_text.finish()


func _on_typed() -> void:
	if at >= pages.size() - 1:
		_done()


func _done() -> void:
	_open = true
	_since = 0.0
	tools.visible = false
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
	if reading() and not s.dlg_text.typing:
		next_label.modulate.a = 0.55 + 0.45 * sin(_since * 5.0)


func _input(e: InputEvent) -> void:
	if s.dlg == null or not s.dlg_panel.visible or s.cut.playing or not s._roll_ctx.is_empty() or (s.dialog_ui.plate_win != null and s.dialog_ui.plate_win.showing != ""):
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

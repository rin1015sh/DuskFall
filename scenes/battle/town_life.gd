extends Node
## 마을 사람들의 하루를 화면에(daily.gd·bells.gd 신호만 듣는다 — 2026-12-25):
##   일감 동작(chore_* 고리 — tools/base_motions.py) · 머리 위 말(주고받는 말, 한 줄씩) · 종이 울리면 소리와 소식.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Bells := preload("res://scripts/rules/bells.gd")
const Daily := preload("res://scripts/rules/daily.gd")
const IdleLife := preload("res://scenes/battle/idle_life.gd")
const Tools := preload("res://scenes/battle/doll_tools.gd")
const LINE_SEC := 2.6      # 짧은 말이 머무는 시간
const SEC_PER_CHAR := 0.07
const NEWS_GAP := 2.4
const BELL_TAIL := 4.5     # 마지막 종의 여운 — 그 뒤로 아무 소리도 없다
const CALL_SEC := 6.0  # 증원을 부르는 이의 표시

var s: BattleScene
var _busy := {}     # 생물 → 남은 초
var _bubble: PanelContainer
var _label: Label
var _who: Object
var _queue: Array = []  # [생물, 글, 초]
var _left := 0.0
var _calling := false  # 싸움 중에도 지우지 않는 표시(증원을 부르는 이)


func _init(scene: BattleScene) -> void:
	s = scene
	name = "town_life"


func _ready() -> void:
	s.add_child(IdleLife.new(s))  # 일감표가 없는 사람들의 제자리 동작
	s.add_child(preload("res://scenes/battle/volley_view.gd").new(s))  # 멈춘 전장
	s.add_child(preload("res://scenes/battle/held_tools.gd").new(s))  # 등을 든 행렬
	s.add_child(preload("res://scenes/battle/late_shadow.gd").new(s))  # 낙인이 번진 주인공의 늦는 그림자
	EventBus.on_chore.connect(_on_chore)
	EventBus.on_gossip.connect(_on_gossip)
	EventBus.on_wave.connect(_on_wave)
	EventBus.on_bell.connect(_on_bell)
	if Bells.now(s.world) >= Bells.LAST:
		Sfx.fall_silent()  # 마지막 종 뒤의 저장을 열었거나 맵을 넘어왔다
	else:
		Sfx.end_silence()
	if s.args.has("daily"):
		_show_all.call_deferred()


func _exit_tree() -> void:
	Sfx.end_silence()


## 캡처용 --daily=1: 맵의 마을 사람들이 첫 일감을 하고 있고, 첫 말을 주고받는다
func _show_all() -> void:
	var who := {}
	for c: Node in s.world["grid"].creatures():
		who[str(c.name)] = c
	var i := 0
	for d: Dictionary in Daily.of_map(str(s.world["map_id"])):
		if who.has(str(d["who"])):
			_on_chore({"creature": who[str(d["who"])], "act": str(d["round"][i % 2]["act"]), "sec": 60.0})
			who[str(d["who"])].set_meta("chore_wait", 60.0)
			i += 1
	for g: Dictionary in RulesDB.entries_ro("gossip"):
		if str(g["map"]) == str(s.world["map_id"]) and g["who"].all(func(n: String) -> bool: return who.has(n)):
			_on_gossip(g["who"].map(func(n: String) -> Node: return who[n]), g["lines"])
			return


func _on_chore(ctx: Dictionary) -> void:
	var c: Object = ctx["creature"]
	if not s.views.has(c) or s.views[c]._rig == null:
		return
	var rig: Node = s.views[c]._rig
	if str(ctx["act"]) == "carry":  # 짐을 안아 들고 다음 자리까지 그대로 걸어간다(actor_motion.gait_name — hauling)
		s.views[c].play_motion("pickup")
		rig.set_meta("hauling", true)
		Tools.show(rig, "carry")
		return
	rig.remove_meta("hauling")
	s.views[c].play_motion("chore_" + str(ctx["act"]))
	Tools.show(rig, str(ctx["act"]))
	_busy[c] = float(ctx["sec"])


func _on_gossip(cast: Array, lines: Array) -> void:
	_queue.clear()
	_left = 0.0
	for l: Dictionary in lines:
		var text := UiText.name_of(l["text"])
		_queue.append([cast[int(l["by"])], text, maxf(LINE_SEC, text.length() * SEC_PER_CHAR)])
	for i in cast.size():  # 서로 본다
		if s.views.has(cast[i]) and not s.explore.walks.has(cast[i]):
			s.views[cast[i]].face_toward(s.world["grid"].cell_of(cast[(i + 1) % cast.size()]))


## 증원을 부르는 이의 머리 위에 표시 — 예고 글의 '그자'가 누구인지 보이게(이름이 옆의 적과 같을 때가 많다)
func _on_wave(ctx: Dictionary) -> void:
	if ctx.has("caller"):
		_queue = [[ctx["caller"], UiText.t("wave_caller"), CALL_SEC]]
		_left = 0.0
		_calling = true


func _on_bell(ctx: Dictionary) -> void:
	Sfx.play("far_bell")
	if int(ctx["n"]) == Bells.LAST:
		Sfx.fall_silent(BELL_TAIL)
	s.notify.big("bell", UiText.t("bell_rings"), 0, S.GOLD_SOFT, 3.6)
	var news: Array = ctx["news"]
	if not news.is_empty():
		get_tree().create_timer(NEWS_GAP).timeout.connect(func() -> void:
			if is_inside_tree():
				s.notify.push("news", UiText.t("journal_updated") % UiText.t("news_title"), 0, S.GOLD_SOFT)
				Sfx.play("page"))


func _process(delta: float) -> void:
	for c: Object in _busy.keys():
		_busy[c] = float(_busy[c]) - delta
		if not is_instance_valid(c):
			_busy.erase(c)
		elif _busy[c] <= 0.0 or not s.exploring:
			_busy.erase(c)
			if s.views.has(c) and s.views[c]._rig != null and str(s.views[c]._rig.anim).begins_with("chore_"):
				s.views[c].play_motion("idle")
			if s.views.has(c) and s.views[c]._rig != null and not s.views[c]._rig.has_meta("hauling"):
				Tools.clear(s.views[c]._rig)
	_talk(delta)


func _talk(delta: float) -> void:
	_left -= delta
	var stop: bool = (not s.exploring and not _calling) or s.dlg != null or s.cut.playing
	if stop:
		_queue.clear()
		_left = 0.0
	if _left <= 0.0:
		_who = null
		_calling = _calling and not _queue.is_empty()
		if not _queue.is_empty():
			var q: Array = _queue.pop_front()
			if is_instance_valid(q[0]) and not q[0].dead and s.views.has(q[0]):
				_say(q[0], str(q[1]), float(q[2]))
	if _bubble == null:
		return
	_bubble.visible = _who != null and is_instance_valid(_who) and s.views.has(_who) and s.views[_who].visible
	if _bubble.visible:
		var at := s.camera.unproject_position(s.views[_who].global_position + Vector3(0, 1.9, 0))
		var vp := _bubble.get_viewport_rect().size
		if _calling and not Rect2(Vector2.ZERO, vp).has_point(at):
			_bubble.visible = false  # 화면 밖이면 가장자리에 붙이지 않는다(단추와 겹침) — 카메라가 가면 보인다
			return
		_bubble.position = (at - Vector2(_bubble.size.x * 0.5, _bubble.size.y + 6)).clamp(Vector2(8, 8), vp - _bubble.size - Vector2(8, 8))


func _say(c: Object, text: String, sec: float) -> void:
	if _bubble == null:
		_bubble = PanelContainer.new()
		var sb := S.panel(8, Color(S.GOLD_SOFT, 0.35), Color(S.BG_DEEP, 0.86), 1)
		sb.content_margin_left = 10
		sb.content_margin_right = 10
		sb.content_margin_top = 4
		sb.content_margin_bottom = 5
		sb.shadow_size = 0
		_bubble.add_theme_stylebox_override("panel", sb)
		_bubble.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_label = Label.new()
		_label.add_theme_font_size_override("font_size", 14)
		_label.add_theme_color_override("font_color", S.TEXT)
		_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_bubble.add_child(_label)
		var root: Node = s.ui.get_child(0)
		root.add_child(_bubble)
		root.move_child(_bubble, 0)  # 창·막대 아래
	_who = c
	_left = sec
	_label.autowrap_mode = TextServer.AUTOWRAP_OFF
	_label.custom_minimum_size = Vector2.ZERO
	_label.text = text
	if _label.get_minimum_size().x > 300.0:
		_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		_label.custom_minimum_size = Vector2(300, 0)
	_bubble.reset_size()


## 지금 보이는 말(시험·캡처용)
func now_saying() -> String:
	return _label.text if _bubble != null and _bubble.visible else ""

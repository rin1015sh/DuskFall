extends Control
## 판정 창(2026-12-28 — 보이는 굴림): 장면을 어둡게 덮고 화면 가운데 크게 띄운다.
##   위: 고른 말 · 기술 이름 · 어느 능력 판정인가 / 가운데 틀: 난이도와 주사위 / 아래: 받는 점수가 한 장씩 카드로, 그 밑에 합과 성공 확률.
## 흐름: before(도움을 고르고 주사위를 누른다) → rolling(dice_roll.gd) → tally(카드가 차례로 빛나며 합계에 더해진다) → done(다시 굴리기·받아들이기).
## 굴림과 도움 시전은 규칙이 한다(Interact.visible_check · CheckParts.aid). 이 창은 부르고 보여 줄 뿐이다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const DiceRoll := preload("res://scenes/ui/dice_roll.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const CheckParts := preload("res://scripts/rules/check_parts.gd")
const TalkTokens := preload("res://scripts/rules/talk_tokens.gd")
const Card := preload("res://scenes/ui/roll_card.gd")
const Frame := preload("res://scenes/ui/roll_frame.gd")

const FRAME := Vector2(424, 372)
const HEAD := 140.0  # 틀 위 글 자리
const GOOD := Color(0.45, 0.86, 0.5)

var world: Dictionary
var ctx: Dictionary  # {c, ability, skill, dc, title, cb, result, help}
var phase := "before"
var instant := false
var parts: Dictionary = {}
var picked: Array = []  # 고른 도움(CheckParts.helpers 줄)
var offers: Array = []

var stage: Control  # 1280×720 기준 자리 — 큰 화면에서는 키운다
var frame: Control
var dice: Control
var head: VBoxContainer
var dc_num: Label
var total: Label
var verdict: Label
var adv: Label
var go: Button
var cards: HBoxContainer
var foot: Label
var buttons: HBoxContainer
var _cards: Array = []
var _tally: Tween
var _sum := 0


func _init() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP


func _ready() -> void:
	stage = Control.new()
	stage.size = Vector2(1280, 720)
	stage.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(stage)
	head = VBoxContainer.new()
	head.position = Vector2(140, 12)
	head.size = Vector2(1000, HEAD - 14)
	head.alignment = BoxContainer.ALIGNMENT_END
	head.add_theme_constant_override("separation", 0)
	stage.add_child(head)
	frame = Frame.new()
	frame.position = Vector2((1280 - FRAME.x) / 2.0, HEAD)
	frame.size = FRAME
	stage.add_child(frame)
	_in_frame(S.section(UiText.t("roll_need"), 17), 34)
	dc_num = _in_frame(_label("", 58, S.TEXT.lightened(0.25), true), 50)
	total = _in_frame(_label("", 27, S.TEXT.lightened(0.2), true), 268)
	verdict = _in_frame(_label("", 38, S.TEXT, true), 300)
	adv = _in_frame(_label("", 18, GOOD, true), 322)
	go = Button.new()
	go.text = UiText.t("roll_go")
	go.position = Vector2(92, 278)
	go.size = Vector2(FRAME.x - 184, 38)
	go.set_meta("sfx", "")
	go.pressed.connect(roll)
	frame.add_child(go)
	cards = HBoxContainer.new()
	cards.alignment = BoxContainer.ALIGNMENT_CENTER
	cards.add_theme_constant_override("separation", 6)
	cards.position = Vector2(0, HEAD + FRAME.y + 8)
	cards.size = Vector2(1280, Card.SIZE.y)
	stage.add_child(cards)
	foot = _label("", 19, S.TEXT, true)
	foot.position = Vector2(0, HEAD + FRAME.y + Card.SIZE.y + 16)
	foot.size = Vector2(1280, 30)
	stage.add_child(foot)
	buttons = HBoxContainer.new()
	buttons.alignment = BoxContainer.ALIGNMENT_CENTER
	buttons.add_theme_constant_override("separation", 10)
	buttons.position = foot.position + Vector2(0, -4)
	buttons.size = Vector2(1280, 40)
	stage.add_child(buttons)
	dice = DiceRoll.new()  # 화면 밖에서 굴러오므로 틀이 아니라 화면 전체 층에
	dice.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(dice)
	dice.finished.connect(_landed)
	resized.connect(_fit)
	_fit()


func _label(text: String, px: int, col: Color, fancy := false) -> Label:
	var l := Label.new()
	l.text = text
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_font_size_override("font_size", px)
	l.add_theme_color_override("font_color", col)
	if fancy:
		l.add_theme_font_override("font", S.title_font())
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l


func _in_frame(n: Control, y: float) -> Control:
	n.position = Vector2(0, y)
	n.size = Vector2(FRAME.x, 0)
	n.mouse_filter = Control.MOUSE_FILTER_IGNORE
	frame.add_child(n)
	return n


func _fit() -> void:
	var k := clampf(minf(size.x / 1000.0, size.y / 720.0), 0.6, 1.4)
	stage.scale = Vector2(k, k)
	stage.position = (size - Vector2(1280, 720) * k) / 2.0
	dice.place(stage.position + (frame.position + Vector2(FRAME.x / 2.0, 200)) * k, _die_r() * k)
	queue_redraw()


func _die_r() -> float:
	return 60.0 if parts.get("mode", 0) != 0 else 68.0


## 어두운 바탕 — 가운데로 갈수록 덜 어둡다(장면이 비친다)
func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.02, 0.012, 0.03, 0.64))
	var y := size.y * 0.66  # 아래쪽(단축 막대 자리)은 카드와 겹치니 짙게 가린다
	draw_polygon(PackedVector2Array([Vector2(0, y), Vector2(size.x, y), Vector2(size.x, size.y * 0.8), Vector2(0, size.y * 0.8)]),
		PackedColorArray([Color(0.02, 0.012, 0.03, 0.0), Color(0.02, 0.012, 0.03, 0.0), Color(0.02, 0.012, 0.03, 0.88), Color(0.02, 0.012, 0.03, 0.88)]))
	draw_rect(Rect2(0, size.y * 0.8, size.x, size.y * 0.2), Color(0.02, 0.012, 0.03, 0.88))
	for i in 5:
		var w := size.x * (0.30 - i * 0.055)
		draw_rect(Rect2(0, 0, w, size.y), Color(0, 0, 0, 0.08))
		draw_rect(Rect2(size.x - w, 0, w, size.y), Color(0, 0, 0, 0.08))


# ---------- 굴리기 전 ----------

func open(w: Dictionary, c: Dictionary, now := false) -> void:
	world = w
	ctx = c
	instant = now
	picked.clear()
	phase = "before"
	visible = true
	offers = CheckParts.helpers(world, ctx["c"], ctx["ability"], ctx["skill"])
	_heading()
	_before()
	if not instant:
		modulate.a = 0.0
		create_tween().tween_property(self, "modulate:a", 1.0, 0.18)
	else:
		modulate.a = 1.0


func _skill_name(skill: String) -> String:
	return TalkTokens.SKILLS.get(skill, skill) if UiText.lang == "ko" else skill.capitalize()


func _heading() -> void:
	for n in head.get_children():
		n.queue_free()
	var sk := _skill_name(ctx["skill"])
	var ab := UiText.ability_name(ctx["ability"])
	var line := str(ctx.get("title", ""))
	if line != "" and line != sk:
		var q := _label(line, 19, S.TEXT, true)
		q.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		q.max_lines_visible = 2
		head.add_child(q)
		var sep := Frame.Flourish.new()
		head.add_child(sep)
	head.add_child(_label(sk if sk != "" else ab, 34, S.TEXT.lightened(0.3), true))
	head.add_child(_label("%s · %s" % [ctx["c"].label(), UiText.t("roll_title") % ab], 17, S.GOLD_SOFT, true))


func _before() -> void:
	_recount()
	dc_num.text = str(int(ctx["dc"]))
	total.text = ""
	verdict.text = ""
	go.visible = true
	foot.visible = true
	_clear_buttons()
	dice.rest(2 if parts["mode"] != 0 else 1)
	_fit()
	frame.glow(Color.TRANSPARENT)


## 지금 붙는 것 + 고른 도움으로 카드·합·확률을 다시 낸다
func _recount() -> void:
	parts = CheckParts.of(ctx["c"], ctx["ability"], ctx["skill"], int(ctx["dc"]), ctx.get("help", {}), picked)
	_show_adv(parts["mode"])
	for n in cards.get_children():
		cards.remove_child(n)
		n.queue_free()
	_cards.clear()
	for r: Dictionary in parts["rows"]:
		_add_card(r, r in picked)
	if phase == "before":
		var left: Array = offers.filter(func(r: Dictionary) -> bool: return not r in picked)
		if not left.is_empty():
			var gap := VSeparator.new()
			gap.modulate.a = 0.5
			cards.add_child(gap)
		for r: Dictionary in left:
			_add_card(r, false, true)
	var lo := int(parts["min"])
	var hi := int(parts["max"])
	foot.text = "%s   ·   %s" % [UiText.t("roll_bonus") % ("%+d" % lo if lo == hi else "%+d ~ %+d" % [lo, hi]), UiText.t("roll_chance") % roundi(float(parts["chance"]) * 100)]


func _add_card(r: Dictionary, mine: bool, offer := false) -> Control:
	var card: Control = Card.new()
	card.fill(r, _card_name(r), offer, mine)
	cards.add_child(card)
	_cards.append(card)
	if offer or mine:
		card.pressed.connect(_toggle.bind(r))
	return card


func _card_name(r: Dictionary) -> String:
	match r["kind"]:
		"ability":
			return UiText.ability_name(r["id"])
		"proficiency":
			return UiText.t("roll_prof") % _skill_name(r["id"])
		"expertise":
			return UiText.t("roll_expert") % _skill_name(r["id"])
	var n := UiText.name_of(r.get("name", {}))
	return n if n != "" else UiText.t("roll_extra")


## 도움을 고르거나 물린다. 한 사람은 집중 주문 하나만 붙들 수 있다.
func _toggle(r: Dictionary) -> void:
	if phase != "before":
		return
	if r in picked:
		picked.erase(r)
	else:
		if r["conc"]:
			picked = picked.filter(func(o: Dictionary) -> bool: return not (o["conc"] and is_same(o["caster"], r["caster"])))
		picked.append(r)
	_before()


func _show_adv(mode: int) -> void:
	adv.text = "" if mode == 0 else ("▲ " + UiText.t("roll_adv") if mode > 0 else "▼ " + UiText.t("roll_dis"))
	adv.add_theme_color_override("font_color", GOOD if mode > 0 else S.WARN)


func _gui_input(e: InputEvent) -> void:
	if phase == "before" and e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
		if e.position.distance_to(dice.spot) < dice.radius * (2.6 if parts["mode"] != 0 else 1.5):
			roll()


# ---------- 굴리기 ----------

func roll() -> void:
	if phase != "before":
		return
	for r: Dictionary in picked:
		CheckParts.aid(world, ctx["c"], ctx["ability"], r)
	picked.clear()
	phase = "rolling"
	_recount()  # 걸린 주문이 제 이름으로 붙는다. 굴림이 쓰고 사라질 것(혼돈의 물결 등)도 카드에는 남긴다
	_throw(Interact.visible_check(world, ctx["c"], ctx["ability"], ctx["skill"], int(ctx["dc"]), ctx.get("help", {})))


## 결과 하나를 굴려 보인다(첫 굴림·영감 재굴림)
func _throw(res: Dictionary) -> void:
	ctx["result"] = res
	phase = "rolling"
	go.visible = false
	foot.visible = false
	total.text = ""
	verdict.text = ""
	_clear_buttons()
	frame.glow(Color.TRANSPARENT)
	_show_adv(int(res.get("mode", 0)))
	adv.visible = true
	for card: Control in _cards:
		card.reset()
	parts["mode"] = int(res.get("mode", 0))
	_fit()
	var nat := int(res["natural"])
	var rolls: Array = [nat]
	var pair: Array = res.get("rolls", [])
	if pair.size() == 2 and parts["mode"] != 0:  # 함께 굴린 나머지 하나 — 멎으면 흐려진다
		var kept: int = pair.max() if parts["mode"] > 0 else pair.min()
		rolls.append(int(pair[1]) if int(pair[0]) == kept else int(pair[0]))
	dice.instant = instant
	dice.roll_many(rolls, 0, res["success"])


func _landed() -> void:
	if phase != "rolling":
		return
	phase = "tally"
	adv.visible = false
	var res: Dictionary = ctx["result"]
	_sum = int(res["natural"])
	total.text = str(_sum)
	var steps := _steps(res)
	if _tally != null:
		_tally.kill()
	if instant or dice.skipped or int(res["natural"]) in [1, 20]:
		for st: Array in steps:
			_add(st[0], st[1])
		_done()
		return
	_tally = create_tween()
	_tally.tween_interval(0.35)
	for st: Array in steps:
		_tally.tween_callback(func() -> void:
			_add(st[0], st[1])
			Sfx.play("ui_move"))
		_tally.tween_interval(0.2)
	_tally.tween_interval(0.12)
	_tally.tween_callback(_done)


## [[카드 또는 null, 값]…] — 다 더하면 규칙이 낸 합계와 꼭 같다
func _steps(res: Dictionary) -> Array:
	var out: Array = []
	var added: Array = res.get("dice_added", []).duplicate()
	for card: Control in _cards:
		var r: Dictionary = card.row
		if r.has("add"):
			out.append([card, int(r["add"])])
		elif r.has("dice") and not r.get("late", false):
			if not added.is_empty():
				out.append([card, int(added.pop_front())])
		elif r.get("late", false) and r["id"] == "bardic_inspiration" and int(res.get("inspired", 0)) > 0:
			out.append([card, int(res["inspired"])])
	var rest: int = int(res["total"]) - int(res["natural"])
	for st: Array in out:
		rest -= int(st[1])
	if rest != 0:  # 눈을 10으로 올려 주는 재능 등
		out.append([null, rest])
	return out


func _add(card: Control, v: int) -> void:
	_sum += v
	total.text = str(_sum)
	if card != null:
		card.light(v, instant)
	if not instant and is_inside_tree():
		total.pivot_offset = total.size / 2.0
		total.scale = Vector2(1.25, 1.25)
		create_tween().tween_property(total, "scale", Vector2.ONE, 0.16)


func _done() -> void:
	phase = "done"
	var res: Dictionary = ctx["result"]
	var ok: bool = res["success"]
	var nat := int(res["natural"])
	total.text = UiText.t("roll_nat20") if nat == 20 else UiText.t("roll_nat1") if nat == 1 and not ok else UiText.t("roll_total") % int(res["total"])
	verdict.text = UiText.t("success" if ok else "failure")
	verdict.add_theme_color_override("font_color", Color(1.0, 0.82, 0.42) if nat == 20 else GOOD if ok else S.WARN)
	frame.glow(Color(0.95, 0.72, 0.3) if nat == 20 else Color(0.3, 0.72, 0.38) if ok else Color(0.78, 0.18, 0.12))
	if not instant:
		Sfx.play("ui_confirm" if ok else "ui_denied")
		verdict.pivot_offset = Vector2(FRAME.x / 2.0, 26)
		verdict.scale = Vector2(1.5, 1.5)
		create_tween().tween_property(verdict, "scale", Vector2.ONE, 0.22).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	_clear_buttons()
	for opt: String in Interact.reroll_options(world, ctx["c"], res):
		var insp := opt == "inspiration"
		_button(UiText.t("roll_inspiration") % int(world.get("inspiration", 0)) if insp
			else UiText.t("roll_tactical") % ctx["c"].resource(ctx["c"].cap_resource("check_boost_d10")), _again.bind(opt))
	_button(UiText.t("roll_accept"), _accept)


func _again(opt: String) -> void:
	var res := Interact.reroll(world, ctx["c"], ctx["result"], opt)
	if opt == "inspiration":
		_throw(res)
		return
	# 전술적 판단: 주사위는 그대로 두고 1d10만 더한다
	var card := _add_card({"kind": "feature", "id": "tactical_mind", "name": {}, "dice": "1d10"}, false)
	card.fill(card.row, UiText.t("roll_tactical_name"), false, false)
	card.light(int(res["tactical_roll"]), instant)
	ctx["result"] = res
	_done()


func _accept() -> void:
	visible = false
	phase = "closed"
	var cb: Callable = ctx["cb"]
	var final: Dictionary = ctx["result"]
	ctx = {}
	cb.call(final)


func _clear_buttons() -> void:
	for n in buttons.get_children():
		buttons.remove_child(n)
		n.queue_free()


func _button(text: String, f: Callable) -> void:
	var b := Button.new()
	b.text = text
	b.custom_minimum_size = Vector2(180, 40)
	b.pressed.connect(f)
	buttons.add_child(b)


## 셈이 올라가는 중에 누르면 바로 끝까지
func _input(e: InputEvent) -> void:
	if phase == "tally" and visible and e is InputEventMouseButton and e.pressed and _tally != null and _tally.is_valid():
		_tally.kill()
		for card: Control in _cards:
			card.reset()
		_sum = int(ctx["result"]["natural"])
		for st: Array in _steps(ctx["result"]):
			_add(st[0], st[1])
		_done()
		get_viewport().set_input_as_handled()

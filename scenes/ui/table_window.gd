extends PanelContainer
## 내기 놀이 창(2026-12-26): 세 돌 잇기·높은 눈. 규칙은 scripts/rules/table_games.gd, 상대와 말은 data/content/tables.json.
##   판돈 고르기 → 판 → 끝(한 판 더·일어나기). 모든 것은 누르기로만: 돌은 놓을 칸을, 밀 때는 돌 → 칸을 누른다. 주사위는 버릴 하나를 누른다.
##   화면은 판(g)을 보여 줄 뿐이다. 판이 열린 채 닫으면 진 것으로 친다(건 돈은 이미 나갔다).

signal closed

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Games := preload("res://scripts/rules/table_games.gd")
const CELL := 84.0
const FOE_WAIT := 0.65
const W := {
	"stones": {"ko": "세 돌 잇기", "en": "Three Stones"}, "high_eye": {"ko": "높은 눈", "en": "High Eye"},
	"stones_how": {"ko": "번갈아 돌을 셋씩 놓습니다. 첫 돌은 가운데에 못 놓습니다. 다 놓으면 돌을 눌러 이웃한 빈칸으로 밉니다. 한 줄을 먼저 만들면 이깁니다.",
		"en": "Take turns placing three stones each. The first can't go in the centre. Once all are down, press a stone and slide it to an empty space beside it. First to make a line wins."},
	"high_eye_how": {"ko": "20면체 셋 중 하나를 버리고 둘을 더합니다. 21을 넘으면 집니다. 더 높은 쪽이 이깁니다. 하나는 한 번 다시 굴릴 수 있습니다.",
		"en": "Drop one of three twenty-sided dice and add the other two. Go over 21 and you lose. The higher total wins. You may reroll one die, once."},
	"stake": {"ko": "무엇을 걸까요?", "en": "What's the stake?"}, "free": {"ko": "그냥 둔다", "en": "Just for fun"}, "gold": {"ko": "금화 %d", "en": "%d gold"},
	"none": {"ko": "지금은 걸 수 있는 것이 없습니다. 하룻밤 자고 오면 다시 끼워 줄 것입니다.", "en": "There's nothing to play for right now. Sleep a night, and you'll be welcome again."},
	"your_turn": {"ko": "당신 차례", "en": "Your move"}, "their_turn": {"ko": "상대가 생각합니다", "en": "Thinking..."},
	"you": {"ko": "나", "en": "You"}, "hint": {"ko": "%s에게 묻기", "en": "Ask %s"}, "cheat": {"ko": "손장난", "en": "Cheat"},
	"raise": {"ko": "두 배로 올리기", "en": "Double it"}, "reroll": {"ko": "이 눈 다시 굴리기", "en": "Reroll this die"}, "show": {"ko": "이걸 버리고 열기", "en": "Drop it and show"},
	"pick": {"ko": "버릴 주사위를 누르세요", "en": "Press the die you want to drop"}, "sum": {"ko": "합 %s", "en": "Total %s"}, "bust": {"ko": "넘침", "en": "bust"},
	"again": {"ko": "한 판 더", "en": "Another game"}, "leave": {"ko": "일어난다", "en": "Get up"}, "give_up": {"ko": "판을 접는다", "en": "Give up the game"},
	"won": {"ko": "이겼습니다", "en": "You win"}, "lost": {"ko": "졌습니다", "en": "You lose"}, "draw": {"ko": "비겼습니다", "en": "A draw"}, "caught": {"ko": "들켰습니다", "en": "Caught"},
	"slid": {"ko": "손재주 %d / %d — 아무도 못 봤습니다", "en": "Sleight of Hand %d / %d. Nobody saw"}, "seen": {"ko": "손재주 %d / %d — 눈이 마주쳤습니다", "en": "Sleight of Hand %d / %d. Your eyes meet"},
	"fold": {"ko": "상대가 접었습니다", "en": "They fold"}, "call": {"ko": "상대가 받았습니다", "en": "They call"},
}

var world: Dictionary
var id := ""
var player: Node
var g: Dictionary = {}
var paid: Dictionary = {}
var picked := -1     # 밀 돌 또는 버릴 주사위
var advice: Dictionary = {}
var note := ""       # 아래 한 줄
var said := ""       # 상대의 말
var _wait := -1.0
var _shown := {}


static func t(k: String) -> String:
	return UiText.name_of(W[k])


static func open(sc: Node, w: Dictionary, table: String, who: Node, on_close: Callable) -> Control:
	var win: PanelContainer = load("res://scenes/ui/table_window.gd").new()
	win.world = w
	win.id = table
	win.player = who
	win.closed.connect(on_close)
	sc.ui.get_child(0).add_child(win)
	return win


func _ready() -> void:
	add_theme_stylebox_override("panel", S.panel(18, S.BRONZE, S.BG_DEEP, 2))
	mouse_filter = Control.MOUSE_FILTER_STOP
	for side: String in ["anchor_left", "anchor_right", "anchor_top", "anchor_bottom"]:
		set(side, 0.5)
	grow_horizontal = Control.GROW_DIRECTION_BOTH
	grow_vertical = Control.GROW_DIRECTION_BOTH
	custom_minimum_size = Vector2(620, 0)
	said = _line("start")
	_paint()


func _entry() -> Dictionary:
	return RulesDB.get_entry("table", id)


func _line(k: String) -> String:
	return UiText.name_of(_entry()["lines"][k]) if _entry()["lines"].has(k) else ""


## 훈수를 둘 곁의 동료(캠프의 상대 본인은 빼고)와 그 말
func _friend() -> Node:
	for c: Node in world.get("party", []):
		var tid := Games.of_companion(str(c.name))
		if c != player and not c.dead and tid != "" and tid != id:
			return c
	return null


func _process(d: float) -> void:
	if _wait < 0.0:
		return
	_wait -= d
	if _wait <= 0.0:
		_wait = -1.0
		Games.foe_move(g)
		_after()


func close() -> void:
	if not g.is_empty() and g["over"] == "":
		g["over"] = "lost"
		Games.settle(world, g, player)
	queue_free()
	closed.emit()


# ---------- 그리기 ----------

func _label(text: String, size := 15, col := S.TEXT, wrap := false) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", col)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	if wrap:
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.custom_minimum_size = Vector2(580, 0)
	return l


func _button(text: String, cb: Callable, off := false) -> Button:
	var b := Button.new()
	b.text = text
	b.disabled = off
	b.custom_minimum_size = Vector2(0, 40)
	b.pressed.connect(cb)
	return b


func _row() -> HBoxContainer:
	var r := HBoxContainer.new()
	r.alignment = BoxContainer.ALIGNMENT_CENTER
	r.add_theme_constant_override("separation", 10)
	return r


func _paint() -> void:
	if not is_inside_tree():
		return
	for c in get_children():
		c.queue_free()
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 12)
	add_child(v)
	var gold := int(g.get("gold", 0))
	var title := S.title("%s — %s" % [t(_entry()["game"]), UiText.name_of(_entry()["foe"])] + ("   ·   " + t("gold") % gold if gold > 0 else ""), 20)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(title)
	v.add_child(_label("「%s」" % said if UiText.lang == "ko" else "\"%s\"" % said, 16, S.GOLD_SOFT, true))
	if g.is_empty():
		_stake_page(v)
	elif g["game"] == "stones":
		_stones_page(v)
	else:
		_dice_page(v)
	if note != "":
		v.add_child(_label(note, 14, S.TEXT_DIM, true))
	if not g.is_empty():
		_tools(v)


func _stake_page(v: VBoxContainer) -> void:
	v.add_child(_label(t(_entry()["game"] + "_how"), 14, S.TEXT_DIM, true))
	var list := Games.stakes(world, id, player)
	v.add_child(_label(t("stake") if not list.is_empty() else t("none"), 15, S.TEXT, true))
	var r := _row()
	v.add_child(r)
	for s: Dictionary in list:
		var name_: String = UiText.name_of(s["name"]) if s.has("name") else t("gold") % int(s["gold"]) if int(s.get("gold", 0)) > 0 else t("free")
		r.add_child(_button(name_, _begin.bind(int(s["index"]))))
	r.add_child(_button(t("leave"), close))


func _begin(stake: int) -> void:
	g = Games.begin(world, id, stake, player)
	picked = -1
	advice = {}
	paid = {}
	note = ""
	said = _line("start")
	_after()


func _stones_page(v: VBoxContainer) -> void:
	var mine: bool = g["over"] == "" and int(g["turn"]) == 1
	var hands := _row()
	hands.add_child(_label("%s  %s" % [UiText.name_of(_entry()["foe"]), "●".repeat(int(g["hand"][2]))], 15, Color(0.86, 0.5, 0.4)))
	hands.add_child(_label("     "))
	hands.add_child(_label("%s  %s" % [t("you"), "●".repeat(int(g["hand"][1]))], 15, S.GOLD))
	v.add_child(hands)
	var ms := Games.moves(g, 1) if mine else []
	var goal := {}
	for m: Array in ms:
		if int(m[0]) == -1 or int(m[0]) == picked:
			goal[m[1]] = m
	var mid := _row()
	v.add_child(mid)
	var board := GridContainer.new()
	board.columns = 3
	board.add_theme_constant_override("h_separation", 6)
	board.add_theme_constant_override("v_separation", 6)
	mid.add_child(board)
	for i in 9:
		var b := Button.new()
		b.custom_minimum_size = Vector2(CELL, CELL)
		var side := int(g["board"][i])
		var told: bool = advice.has("move") and i in advice["move"]
		b.add_theme_stylebox_override("normal", S.slot(S.GOLD if told else S.BRONZE if goal.has(i) else S.BRONZE_DARK, i == picked))
		b.add_theme_font_size_override("font_size", 46)
		b.text = "●" if side != 0 else ("·" if goal.has(i) else "")
		for st: String in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color", "font_disabled_color"]:
			b.add_theme_color_override(st, S.GOLD if side == 1 else Color(0.86, 0.5, 0.4) if side == 2 else S.TEXT_DIM)
		var movable: bool = mine and side == 1 and ms.any(func(m: Array) -> bool: return int(m[0]) == i)
		b.disabled = not (goal.has(i) or movable)
		b.pressed.connect(_press_cell.bind(i, goal.get(i, [])))
		board.add_child(b)
	if g["over"] == "":
		v.add_child(_label(t("your_turn") if mine else t("their_turn"), 14, S.TEXT if mine else S.TEXT_DIM))


func _press_cell(i: int, m: Array) -> void:
	if m.is_empty():
		picked = -1 if picked == i else i
		_paint()
		return
	Games.play(g, m)
	picked = -1
	advice = {}
	note = ""
	_after()


func _dice_page(v: VBoxContainer) -> void:
	var done: bool = g["over"] != ""
	var opened: bool = not (g["kept"] as Array).is_empty()
	var rows := [[UiText.name_of(_entry()["foe"]), g["theirs"], g["kept"][1] if opened else -1, false], [t("you"), g["mine"], g["kept"][0] if opened else picked, not done]]
	for row: Array in rows:
		var r := _row()
		v.add_child(r)
		var n := _label(row[0], 15, S.GOLD if row[3] or row[0] == t("you") else Color(0.86, 0.5, 0.4))
		n.custom_minimum_size = Vector2(120, 0)
		r.add_child(n)
		for i in 3:
			var hidden: bool = row[0] != t("you") and not opened and i > 0  # 상대는 하나만 보인다
			var b := Button.new()
			b.custom_minimum_size = Vector2(CELL, CELL * 0.8)
			b.text = "?" if hidden else str(int(row[1][i]))
			b.add_theme_font_size_override("font_size", 30)
			b.add_theme_stylebox_override("normal", S.slot(S.GOLD if int(advice.get("drop", -1)) == i and row[3] else S.BRONZE, i == row[2]))
			b.modulate.a = 0.4 if i == row[2] else 1.0
			b.disabled = not row[3]
			for st: String in ["font_disabled_color"]:
				b.add_theme_color_override(st, S.TEXT)
			b.pressed.connect(func() -> void:
				picked = -1 if picked == i else i
				_paint())
			r.add_child(b)
		var sum := "?"
		if opened or (row[3] and picked >= 0):
			var k := Games.score(row[1], row[2])
			sum = str(k) if k > 0 else t("bust")
		var sl := _label(t("sum") % sum, 17)
		sl.custom_minimum_size = Vector2(110, 0)
		r.add_child(sl)
	if not done:
		if picked < 0:
			v.add_child(_label(t("pick"), 14, S.TEXT_DIM))
		var a := _row()
		v.add_child(a)
		a.add_child(_button(t("reroll"), func() -> void:
			Games.reroll(g, picked)
			picked = -1
			advice = {}
			_paint(), picked < 0 or g["rerolled"]))
		a.add_child(_button(t("show"), func() -> void:
			Games.reveal(g, picked)
			_after(), picked < 0))


func _tools(v: VBoxContainer) -> void:
	var r := _row()
	v.add_child(r)
	if g["over"] != "":
		if not Games.stakes(world, id, player).is_empty():
			r.add_child(_button(t("again"), func() -> void:
				g = {}
				note = ""
				_paint()))
		r.add_child(_button(t("leave"), close))
		return
	var f := _friend()
	if f != null and not g["hinted"]:
		r.add_child(_button(t("hint") % f.label(), _ask.bind(f), g["game"] == "stones" and int(g["turn"]) != 1))
	if not g["cheated"]:
		r.add_child(_button("%s  %d%%" % [t("cheat"), roundi(_cheat_chance() * 100)], _cheat, g["game"] == "stones" and int(g["turn"]) != 1))
	if g["game"] == "high_eye" and int(g["gold"]) > 0 and not g["raised"]:
		r.add_child(_button(t("raise"), _raise, Games.Interact.count(world, "gold", player) < int(g["gold"])))
	r.add_child(_button(t("give_up"), close))


func _cheat_chance() -> float:
	return Games.Interact.preview_check(player, "dex", "sleight_of_hand", int(_entry()["insight"]))["chance"]


func _ask(f: Node) -> void:
	advice = Games.hint(g)
	picked = int(advice.get("drop", -1))
	if advice.has("move"):
		picked = int(advice["move"][0]) if int(advice["move"][0]) >= 0 else -1
	note = "%s: 「%s」" % [f.label(), UiText.name_of(RulesDB.get_entry("table", Games.of_companion(str(f.name)))["lines"]["hint"])]
	_paint()


func _cheat() -> void:
	var r := Games.cheat(world, g, player)
	note = (t("slid") if r["success"] else t("seen")) % [int(r["total"]), int(_entry()["insight"])]
	advice = {}
	_after()


func _raise() -> void:
	var a := Games.raise(world, g, player)
	note = t(a) if a != "" else ""
	if _line(a if a != "" else "start") != "":
		said = _line(a)
	_after()


## 한 수가 끝났다: 끝난 판이면 셈하고, 상대 차례면 잠깐 뒤에 둔다
func _after() -> void:
	if g["over"] != "" and paid.is_empty():
		paid = Games.settle(world, g, player)
		var k := str(g["over"])
		said = _line({"won": "lose", "lost": "win"}.get(k, k)) if note != t("fold") or _line("fold") == "" else said
		var gold := int(paid["gold"])
		note = t(k) + (" · %+d" % gold + ("" if UiText.lang == "en" else " 금화") if gold != 0 else "")
		if paid.has("prize"):
			note += " · " + UiText.name_of(RulesDB.get_entry("item", paid["prize"])["name"])
	elif g["over"] == "" and g["game"] == "stones" and int(g["turn"]) == 2:
		_wait = FOE_WAIT
	_paint()

extends Control
## 일지 창(J 키·왼쪽 위 버튼). 왼쪽 = 묶음(본편·동료·고장·끝난 일)과 들려온 것(소식·이름의 책·사람들), 오른쪽 = 고른 것.
## 내용은 규칙 쪽이 세계 상태에서 만든다(Quests.journal · quest_track.gd · bells.gd · names_book.gd · deeds.gd). 2026-12-25 두 단으로(C14).

const FavorFeed := preload("res://scenes/ui/favor_feed.gd")
const Bonds := preload("res://scripts/rules/bonds.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Track := preload("res://scripts/rules/quest_track.gd")
const Deeds := preload("res://scripts/rules/deeds.gd")
const Tutor := preload("res://scripts/rules/tutor.gd")
const Settings := preload("res://scenes/ui/game_settings.gd")
const GROUPS := ["main", "companion", "place", "over"]
const TOUCH := 44.0  # 손가락 크기

var body: VBoxContainer  # 오른쪽
var side: VBoxContainer  # 왼쪽
var picked := ""  # 퀘스트 id 또는 "news"·"names"·"people"
var shut := {}  # 접은 묶음
var _world: Dictionary = {}
var _side_scroll: ScrollContainer


func _ready() -> void:
	anchor_left = 0.5
	anchor_right = 0.5
	anchor_top = 0.5
	anchor_bottom = 0.5
	offset_left = -440
	offset_right = 440
	offset_top = -270
	offset_bottom = 230
	var frame := S.OrnateFrame.new()
	frame.set_anchors_preset(Control.PRESET_FULL_RECT)
	frame.radius = 18
	frame.fill = S.BG_DEEP
	add_child(frame)
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	for e: String in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + e, 22)
	add_child(margin)
	var root := VBoxContainer.new()
	root.add_theme_constant_override("separation", 8)
	margin.add_child(root)
	root.add_child(S.title(UiText.t("journal"), 22))
	var cols := HBoxContainer.new()
	cols.size_flags_vertical = Control.SIZE_EXPAND_FILL
	cols.add_theme_constant_override("separation", 18)
	root.add_child(cols)
	side = _column(cols, 280)
	_side_scroll = side.get_parent()
	cols.add_child(VSeparator.new())
	body = _column(cols, 0)
	var close := Button.new()
	close.text = "×"
	close.anchor_left = 1.0
	close.anchor_right = 1.0
	close.offset_left = -58
	close.offset_top = 12
	close.custom_minimum_size = Vector2(TOUCH, TOUCH)
	close.pressed.connect(func() -> void: visible = false)
	add_child(close)
	visible = false


func _column(to: Control, width: float) -> VBoxContainer:
	var scroll := ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.custom_minimum_size = Vector2(width, 0)
	if width <= 0:
		scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	to.add_child(scroll)
	var v := VBoxContainer.new()
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.add_theme_constant_override("separation", 6)
	scroll.add_child(v)
	return v


## 퀘스트 묶음: id 말머리(mq_ 본편, cq_ 동료, 나머지 고장). 끝났거나 못 하게 된 일은 "over"
static func group_of(q: Dictionary) -> String:
	if q["done"] or q["failed"]:
		return "over"
	return str({"mq": "main", "cq": "companion"}.get(str(q["id"]).get_slice("_", 0), "place"))


func show_for(world: Dictionary) -> void:
	_world = world
	Track.refresh(world)
	var list := Quests.journal(world)
	if picked == "" or not (picked in ["news", "names", "people", "learned"] or list.any(func(q: Dictionary) -> bool: return q["id"] == picked)):
		var tr := str(world.get("tracked", ""))
		picked = tr if list.any(func(q: Dictionary) -> bool: return q["id"] == tr) else str(list[0]["id"]) if not list.is_empty() else "people"
	_fill_side(list)
	_fill_body(list)
	visible = true


func _pick(id: String) -> void:
	picked = id
	var at := _side_scroll.scroll_vertical
	show_for(_world)
	(body.get_parent() as ScrollContainer).scroll_vertical = 0
	_side_scroll.set_deferred("scroll_vertical", at)


func _fill_side(list: Array) -> void:
	_clear(side)
	for g: String in GROUPS:
		var mine := list.filter(func(q: Dictionary) -> bool: return group_of(q) == g)
		if mine.is_empty():
			continue
		var closed: bool = shut.get(g, g == "over")  # 끝난 일은 접어 둔다
		var h := _row("%s %s  %d" % ["▶" if closed else "▼", UiText.t("journal_" + g), mine.size()], S.GOLD, false)
		h.pressed.connect(func() -> void:
			shut[g] = not closed
			_pick(picked))
		side.add_child(h)
		if closed:
			continue
		for q: Dictionary in mine:
			var tick := "✓ " if q["done"] else "× " if q["failed"] else "◆ " if str(_world.get("tracked", "")) == q["id"] else ""
			var b := _row("   " + tick + UiText.name_of(q["name"]), S.TEXT_DIM if g == "over" else S.TEXT, picked == q["id"])
			b.pressed.connect(_pick.bind(str(q["id"])))
			side.add_child(b)
	side.add_child(HSeparator.new())
	var extra := [["people", "journal_people"]]
	if not _world.get("news", []).is_empty():
		extra.push_front(["news", "news_title"])
	if not load("res://scripts/rules/names_book.gd").met(_world, "none"):
		extra.append(["names", "names_title"])
	if not Tutor.learned(_world).is_empty():
		extra.append(["learned", "tutor_title"])
	for e: Array in extra:
		var b := _row(UiText.t(e[1]), S.GOLD_SOFT, picked == e[0])
		b.pressed.connect(_pick.bind(str(e[0])))
		side.add_child(b)


func _row(text: String, col: Color, on: bool) -> Button:
	var b := Button.new()
	b.text = text
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	b.custom_minimum_size = Vector2(0, TOUCH)
	b.flat = not on
	b.add_theme_font_size_override("font_size", 15)
	b.add_theme_color_override("font_color", S.GOLD if on else col)
	return b


func _fill_body(list: Array) -> void:
	_clear(body)
	match picked:
		"news":
			_news(_world)
			return
		"names":
			_names(_world)
			return
		"people":
			_people(_world)
			return
		"learned":
			_learned(_world)
			return
	for q: Dictionary in list:
		if q["id"] == picked:
			_quest(q)
			return
	_line(UiText.t("journal_empty"), S.TEXT_DIM)


func _quest(q: Dictionary) -> void:
	body.add_child(S.title(("✓ " if q["done"] else "") + UiText.name_of(q["name"]), 20))
	body.add_child(load("res://scenes/ui/term_text.gd").make(UiText.name_of(q["desc"]), 14, S.TEXT_DIM))  # 용어 링크(살펴보기 T)
	if not q["done"] and not q["failed"]:
		_follow(q)
	body.add_child(HSeparator.new())
	for i in range(q["steps"].size() - 1, -1, -1):  # 가장 가까운 일이 위
		_line("· " + UiText.name_of(q["steps"][i]["text"]), S.TEXT if i == q["steps"].size() - 1 else S.TEXT_DIM)
	if q["failed"]:
		_line(UiText.t("journal_failed"), S.TEXT_DIM, 13)


## 따라가기: 다음 자리를 지도·미니맵에 점 하나로. 다른 맵이면 그 맵 이름을 말한다
func _follow(q: Dictionary) -> void:
	var on: bool = str(_world.get("tracked", "")) == str(q["id"])
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	var b := Button.new()
	b.text = UiText.t("journal_unfollow" if on else "journal_follow")
	b.custom_minimum_size = Vector2(130, TOUCH)
	b.pressed.connect(func() -> void:
		Track.follow(_world, str(q["id"]))
		_pick(str(q["id"])))
	row.add_child(b)
	if on:
		var at := Track.target(_world, str(q["id"]))
		var l := Label.new()
		l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		l.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.add_theme_font_size_override("font_size", 14)
		l.add_theme_color_override("font_color", S.GOLD_SOFT)
		l.text = UiText.t("journal_nowhere") if at.is_empty() else UiText.t("journal_camp") if at["map"] == Track.CAMP else UiText.t("journal_here") if at["map"] == str(_world.get("map_id", "")) \
			else UiText.t("journal_there") % UiText.name_of(RulesDB.get_entry("map", at["map"]).get("name", {}))
		row.add_child(l)
	body.add_child(row)


# ---------- 들려온 것 ----------

## 종이 울릴 때마다 들려온 소식(bells.gd) — 새것이 위
func _news(world: Dictionary) -> void:
	var list: Array = world.get("news", [])
	body.add_child(S.title(UiText.t("news_title"), 20))
	for i in range(list.size() - 1, -1, -1):
		if i < list.size() - 1 and int(list[i]["bell"]) != int(list[i + 1]["bell"]):
			body.add_child(HSeparator.new())
		_line(UiText.name_of(list[i]["text"]), S.TEXT if int(list[i]["bell"]) == int(list[-1]["bell"]) else S.TEXT_DIM)


## 이름의 책(names_book.gd) — 읽어 준 이름은 흐리게
func _names(world: Dictionary) -> void:
	var all: Array = load("res://scripts/rules/names_book.gd").written(world)
	body.add_child(S.title(UiText.t("names_title"), 20))
	for n: Dictionary in all:
		_line("%s%s — %s" % ["— " if n["read"] else "", UiText.name_of(n["name"]), UiText.name_of(n["text"])], S.TEXT_DIM if n["read"] else S.TEXT)
	if all.any(func(n: Dictionary) -> bool: return not n["read"]):
		_line(UiText.t("names_hint"), S.TEXT_DIM, 13)


## 배운 것(배움 카드 — tutor.gd): 읽은 카드를 다시, 새 설명 켜고 끄기
func _learned(world: Dictionary) -> void:
	body.add_child(S.title(UiText.t("tutor_title"), 20))
	var b := _row(UiText.t("tutor_on" if Tutor.is_on(world) else "tutor_off"), S.GOLD_SOFT, true)
	b.pressed.connect(func() -> void:
		Tutor.set_on(world, not Tutor.is_on(world))
		_pick("learned"))
	body.add_child(b)
	for t: Dictionary in Tutor.learned(world):
		body.add_child(S.title(UiText.name_of(t["name"]), 16))
		body.add_child(load("res://scenes/ui/tutor_card.gd").body_of(t, 0))


## 사람들: 동료가 나를 어떻게 보는지(문장), 만나 본 고장이 나를 어떻게 부르는지(한 낱말과 까닭)
func _people(world: Dictionary) -> void:
	body.add_child(S.title(UiText.t("journal_people"), 20))
	var any := false
	for c: Variant in world.get("party", []) + world.get("roster", []):
		if is_instance_valid(c) and RulesDB.has_entry("regard", str(c.name)):
			any = true
			_line(c.label(), S.GOLD_SOFT, 16)
			body.add_child(FavorFeed.bar(FavorFeed.Favor.value(world, str(c.name)), 220.0, Bonds.in_love(world, str(c.name))))
			if Deeds.strongest(world, str(c.name)) != "":
				_line(UiText.name_of(Deeds.regard_line(world, str(c.name))), S.TEXT)
	if not any:
		_line(UiText.t("journal_alone"), S.TEXT_DIM)
	var known: Array = RulesDB.entries_ro("community").filter(func(k: Dictionary) -> bool: return world.get("standing", {}).has(k["id"]))
	if known.is_empty():
		return
	body.add_child(HSeparator.new())
	for k: Dictionary in known:
		_line("%s — %s" % [UiText.name_of(k["name"]), UiText.name_of(Deeds.STEPS[Deeds.step(world, str(k["id"]))])], S.GOLD_SOFT, 16)
		for w: Dictionary in world["standing"][k["id"]].get("why", []):
			_line("· " + UiText.name_of(w), S.TEXT_DIM)


func _line(text: String, col: Color, size: int = 14) -> void:
	var l := Label.new()
	l.text = text
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.add_theme_font_size_override("font_size", Settings.reading_px(size))
	l.add_theme_color_override("font_color", col)
	body.add_child(l)


static func _clear(v: Control) -> void:
	for ch in v.get_children():
		v.remove_child(ch)
		ch.queue_free()

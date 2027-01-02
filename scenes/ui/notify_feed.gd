extends Control
## 화면 알림(BG3식, 2026-12-06): 기록 창을 보지 않아도 결과가 보이게.
##   오른쪽 알림 줄 — 아이템 획득(아이콘·등급 색·×개수 합침)·금화·일지 갱신·저장. 희귀 이상 장비는 그림이 크고 등급이 붙는다(_grand), 전설은 큰 글도.
##     나타나(0.18초 페이드) 2.6초 머물고 0.4초에 사라진다. 최대 5줄(넘치면 오래된 것부터), 같은 알림은 ×n으로 합침.
##   굵은 글(2026-12-06 사용자 '경험치·레벨 업은 굵은 글로') — 화면 위 가운데 큰 명조 글 "+300 경험치"·"레벨 업!":
##     떠올라 2.2초 머물고 사라진다. 같은 열쇠(경험치)는 숫자를 더해 한 줄.
##   가운데 실패 글 — 단축 막대 위에 '너무 무겁다'·'남은 횟수가 없다' 같은 이유를 1.6초.
## 소리는 부르는 쪽이 낸다(Sfx). 규칙은 모른다 — battle_scene이 EventBus·결과를 보고 부른다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const ItemCard := preload("res://scenes/ui/item_card.gd")
const GearForm := preload("res://scripts/rules/gear_form.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")

const STAY := 2.6
const MAX_ROWS := 5
const ROW_W := 260.0

var feed: VBoxContainer
var favor: VBoxContainer  # 왼쪽 위: 동료의 호감도(favor_feed.gd)
var big_box: VBoxContainer
var _big: Dictionary = {}  # 열쇠 → {label, n, base, timer}
var error_label: Label
var _rows: Dictionary = {}  # 합칠 열쇠 → {row, label, n, base, timer}
var blocked := Callable()  # 큰 창이 열려 있는가 — 열린 동안은 감추고 시간도 멈춘다(창 글자를 덮지 않게, 닫으면 이어서 보인다)
var _hold := 0.0  # 큰 알림을 미루는 남은 시간(전투 시작 연출이 같은 자리를 쓴다)
var _later: Array = []  # 미뤄 둔 큰 알림 [key, text, n, col, secs]
var _err_t := 0.0  # 실패 글 남은 시간(초)


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	feed = VBoxContainer.new()
	feed.anchor_left = 1.0
	feed.anchor_right = 1.0
	feed.anchor_top = 1.0
	feed.anchor_bottom = 1.0
	feed.offset_left = -ROW_W - 16
	feed.offset_right = -16
	feed.offset_bottom = -196  # 오른쪽 아래 메뉴 칸·기록 창 위
	feed.grow_vertical = Control.GROW_DIRECTION_BEGIN
	feed.alignment = BoxContainer.ALIGNMENT_END
	feed.add_theme_constant_override("separation", 4)
	feed.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(feed)
	favor = preload("res://scenes/ui/favor_feed.gd").new()
	favor.position = Vector2(94, 92)  # 파티 초상 줄 오른쪽
	add_child(favor)
	big_box = VBoxContainer.new()
	big_box.anchor_left = 0.5
	big_box.anchor_right = 0.5
	big_box.offset_left = -360
	big_box.offset_right = 360
	big_box.offset_top = 150  # 이니셔티브 줄·대상 막대 아래
	big_box.alignment = BoxContainer.ALIGNMENT_BEGIN
	big_box.add_theme_constant_override("separation", 2)
	big_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(big_box)
	EventBus.on_goal.connect(_on_goal)
	error_label = S.title("", 20)
	error_label.anchor_left = 0.5
	error_label.anchor_right = 0.5
	error_label.anchor_top = 1.0
	error_label.anchor_bottom = 1.0
	error_label.offset_left = -300
	error_label.offset_right = 300
	error_label.offset_top = -214
	error_label.offset_bottom = -186
	error_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	error_label.add_theme_color_override("font_color", S.WARN)
	error_label.add_theme_color_override("font_outline_color", Color.BLACK)
	error_label.add_theme_constant_override("outline_size", 5)
	error_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	error_label.modulate.a = 0.0
	add_child(error_label)


## 아이템 획득. 금화는 "+N 금화"로 합친다.
func item(id: String, n: int) -> void:
	if id == "gold":
		push("gold", UiText.t("gold"), n, S.GOLD, S.item_icon("gold"), true)
		return
	var e := entry_of(id)
	var rar := str(e.get("rarity", "common"))
	var col: Color = ItemCard.RARITY_COLOR.get(rar, S.TEXT)
	var nm := UiText.name_of(e.get("name", {"ko": id, "en": id}))
	var key := "item:" + id
	var fresh := not (_rows.has(key) and is_instance_valid(_rows[key]["row"]))
	push(key, nm, n, col, S.item_icon(id))
	var rk := GearForm.rank_of(rar)
	if fresh and rk >= 2 and Equipment.kind_of(id) != "":
		_grand(_rows[key], rar, rk, col)
		if rk >= 4:  # 전설: 화면 위 큰 글에도 이름을 한 번
			big("gear:" + id, nm, 0, col, 2.4)


## 희귀 이상 장비: 그림을 제 크기(48도트)로 키우고 등급을 적는다. 그림이 한 번 커졌다 제자리로 — 0.3초로 끝난다
func _grand(r: Dictionary, rar: String, rk: int, col: Color) -> void:
	r["timer"] = STAY + 0.6 * (rk - 1)
	var h: HBoxContainer = (r["row"] as Control).get_child(0)
	var tr: TextureRect = h.get_child(0)
	tr.custom_minimum_size = Vector2(48, 48)
	tr.pivot_offset = Vector2(24, 24)
	tr.scale = Vector2.ONE * 1.35
	tr.create_tween().tween_property(tr, "scale", Vector2.ONE, 0.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	var lb: Label = r["label"]
	h.remove_child(lb)
	var v := VBoxContainer.new()
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	v.add_theme_constant_override("separation", 0)
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	lb.add_theme_font_size_override("font_size", 16)
	v.add_child(lb)
	var sub := Label.new()
	sub.text = "◆".repeat(rk) + " " + UiText.t("rarity_" + rar)
	sub.add_theme_font_size_override("font_size", 12)
	sub.add_theme_color_override("font_color", col.lerp(S.TEXT, 0.35))
	sub.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(sub)
	h.add_child(v)


## 아무 글(경험치·레벨 업·일지·저장). key가 같으면 숫자를 더해 합친다(count > 0일 때).
func push(key: String, text: String, n: int = 0, col: Color = S.TEXT, icon: Texture2D = null, plus_first := false) -> void:
	if _rows.has(key) and is_instance_valid(_rows[key]["row"]):
		var r: Dictionary = _rows[key]
		r["n"] = int(r["n"]) + n
		r["label"].text = _line(r["base"], int(r["n"]), plus_first)
		r["timer"] = STAY
		_pulse(r["row"])
		return
	var row := PanelContainer.new()
	var sb := S.panel(8, Color(col, 0.55), Color(S.BG_DEEP, 0.82), 1)
	sb.shadow_size = 0
	sb.content_margin_left = 8
	sb.content_margin_right = 10
	sb.content_margin_top = 3
	sb.content_margin_bottom = 3
	row.add_theme_stylebox_override("panel", sb)
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.size_flags_horizontal = Control.SIZE_SHRINK_END
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 6)
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(h)
	if icon != null:
		var tr := TextureRect.new()
		tr.texture = icon
		tr.custom_minimum_size = Vector2(24, 24)
		tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		h.add_child(tr)
	var lb := Label.new()
	lb.text = _line(text, n, plus_first)
	lb.add_theme_font_size_override("font_size", 14)
	lb.add_theme_color_override("font_color", col)
	lb.add_theme_color_override("font_outline_color", Color.BLACK)
	lb.add_theme_constant_override("outline_size", 3)
	lb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	h.add_child(lb)
	row.set_meta("label", lb)
	feed.add_child(row)
	_rows[key] = {"row": row, "label": lb, "n": n, "base": text, "timer": STAY}
	while feed.get_child_count() > MAX_ROWS:
		var old := feed.get_child(0)
		feed.remove_child(old)
		old.queue_free()
	# 나타남: 0.15초 페이드 + 살짝 밝게(위치는 상자가 오른쪽 정렬로 잡으니 건드리지 않는다)
	row.modulate = Color(1.3, 1.3, 1.3, 0.0)
	row.create_tween().tween_property(row, "modulate", Color.WHITE, 0.18).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)


## 굵은 글(경험치·레벨 업). n > 0이면 "+n 글"이고 같은 열쇠는 더한다.
func big(key: String, text: String, n: int = 0, col: Color = S.GOLD, secs: float = 2.2) -> void:
	if _hold > 0.0:
		_later.append([key, text, n, col, secs])
		return
	if _big.has(key) and is_instance_valid(_big[key]["label"]) and not _big[key].has("leaving"):
		var r: Dictionary = _big[key]
		r["n"] = int(r["n"]) + n
		r["label"].text = _big_line(r["base"], int(r["n"]))
		r["timer"] = secs
		_pulse(r["label"])
		return
	var lb := S.title(_big_line(text, n), 30)
	lb.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lb.add_theme_color_override("font_color", col)
	lb.add_theme_color_override("font_outline_color", Color(0.05, 0.03, 0.02))
	lb.add_theme_constant_override("outline_size", 8)
	lb.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.6))
	lb.add_theme_constant_override("shadow_offset_y", 3)
	lb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART  # 긴 글(증원 예고)은 두 줄로
	big_box.add_child(lb)
	_big[key] = {"label": lb, "n": n, "base": text, "timer": secs}
	lb.pivot_offset = Vector2(360, 18)
	lb.scale = Vector2(1.25, 1.25)
	lb.modulate = Color(1.4, 1.4, 1.4, 0.0)
	var tw := lb.create_tween().set_parallel()
	tw.tween_property(lb, "modulate", Color.WHITE, 0.2)
	tw.tween_property(lb, "scale", Vector2.ONE, 0.25).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


## 큰 알림을 secs초 미룬다. 이미 떠 있는 것도 거두었다가 뒤에 다시 띄운다(증원 예고가 우선권 카드에 가려 읽히지 않았다, 2027-01-02)
func wait_big(secs: float) -> void:
	_hold = maxf(_hold, secs)
	for key: String in _big:
		var b: Dictionary = _big[key]
		if is_instance_valid(b["label"]) and not b.has("leaving"):
			_later.append([key, b["base"], b["n"], b["label"].get_theme_color("font_color"), b["timer"]])
	hush()


func _big_line(text: String, n: int) -> String:
	return "+%d %s" % [n, text] if n > 0 else text


## 지금 보이는 굵은 글(시험용).
## 배경 목표를 이룸(goals.gd)
func _on_goal(owner_c: Object, title: Dictionary, points: int) -> void:
	big("goal_" + str(title["ko"]), "%s · %s" % [owner_c.label(), UiText.name_of(title)], 0, S.GOLD_SOFT, 3.4)
	if points > 0:
		big("inspiration", UiText.t("inspiration_got"), points, S.GOLD, 3.4)


func big_texts() -> Array:
	var out: Array = []
	for lb: Node in big_box.get_children():
		if not lb.is_queued_for_deletion():
			out.append(lb.text)
	return out


## 떠 있는 굵은 글을 바로 지운다(전체 화면 창을 열 때).
func hush() -> void:
	for lb: Node in big_box.get_children():
		lb.queue_free()
	_big.clear()


## 실패 이유(가운데, 단축 막대 위).
func error(text: String) -> void:
	if text == "":
		return
	error_label.text = text
	error_label.modulate.a = 1.0
	_err_t = 1.6


func _process(delta: float) -> void:
	# 맵을 짓느라 멈춘 뒤 첫 프레임은 delta가 몇 초 — 알림이 보이기도 전에 지나가지 않게 한 프레임 몫을 묶는다
	delta = minf(delta, 0.1)
	if _err_t > 0.0:
		_err_t -= delta
		error_label.modulate.a = clampf(_err_t / 0.3, 0.0, 1.0)
	if _hold > 0.0:
		_hold -= delta
		if _hold <= 0.0:
			var late := _later
			_later = []
			for a: Array in late:
				big.callv(a)
	var covered: bool = blocked.is_valid() and blocked.call()
	feed.visible = not covered
	big_box.visible = not covered
	if covered:
		return
	for key: String in _big.keys():
		var b: Dictionary = _big[key]
		if not is_instance_valid(b["label"]):
			_big.erase(key)
			continue
		b["timer"] = float(b["timer"]) - delta
		if float(b["timer"]) <= 0.0 and not b.has("leaving"):
			b["leaving"] = true
			var lb: Control = b["label"]
			var tw2 := lb.create_tween()
			tw2.tween_property(lb, "modulate:a", 0.0, 0.5)
			tw2.tween_callback(lb.queue_free)
	for key: String in _rows.keys():
		var r: Dictionary = _rows[key]
		if not is_instance_valid(r["row"]):
			_rows.erase(key)
			continue
		r["timer"] = float(r["timer"]) - delta
		if float(r["timer"]) <= 0.0 and not r.has("leaving"):
			r["leaving"] = true
			var row: Control = r["row"]
			var tw := row.create_tween()
			tw.tween_property(row, "modulate:a", 0.0, 0.4)
			tw.tween_callback(row.queue_free)


func _line(text: String, n: int, plus_first: bool) -> String:
	if plus_first:
		return "+%d %s" % [n, text]
	return text if n <= 1 else "%s ×%d" % [text, n]


func _pulse(row: Control) -> void:
	row.modulate = Color(1.4, 1.4, 1.4, 1.0)
	row.create_tween().tween_property(row, "modulate", Color.WHITE, 0.25)


static func entry_of(id: String) -> Dictionary:
	return Equipment.entry(id)


## 지금 보이는 알림 글(시험용).
func texts() -> Array:
	var out: Array = []
	for r: Node in feed.get_children():
		if not r.is_queued_for_deletion():
			out.append((r.get_meta("label") as Label).text)
	return out

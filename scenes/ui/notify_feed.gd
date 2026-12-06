extends Control
## 화면 알림(BG3식, 2026-12-06): 기록 창을 보지 않아도 결과가 보이게.
##   오른쪽 알림 줄 — 아이템 획득(아이콘·등급 색·×개수 합침)·금화·경험치·레벨 업 가능·일지 갱신·저장.
##     나타나(0.18초 페이드) 2.6초 머물고 0.4초에 사라진다. 최대 5줄(넘치면 오래된 것부터), 같은 알림은 ×n으로 합침.
##   가운데 실패 글 — 단축 막대 위에 '너무 무겁다'·'남은 횟수가 없다' 같은 이유를 1.6초.
## 소리는 부르는 쪽이 낸다(Sfx). 규칙은 모른다 — battle_scene이 EventBus·결과를 보고 부른다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const ItemCard := preload("res://scenes/ui/item_card.gd")

const STAY := 2.6
const MAX_ROWS := 5
const ROW_W := 260.0

var feed: VBoxContainer
var error_label: Label
var _rows: Dictionary = {}  # 합칠 열쇠 → {row, label, n, base, timer}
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
	push("item:" + id, UiText.name_of(e.get("name", {"ko": id, "en": id})), n, col, S.item_icon(id))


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
	feed.add_child(row)
	_rows[key] = {"row": row, "label": lb, "n": n, "base": text, "timer": STAY}
	while feed.get_child_count() > MAX_ROWS:
		var old := feed.get_child(0)
		feed.remove_child(old)
		old.queue_free()
	# 나타남: 0.15초 페이드 + 살짝 밝게(위치는 상자가 오른쪽 정렬로 잡으니 건드리지 않는다)
	row.modulate = Color(1.3, 1.3, 1.3, 0.0)
	row.create_tween().tween_property(row, "modulate", Color.WHITE, 0.18).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)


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
	return preload("res://scripts/rules/equipment.gd").entry(id)


## 지금 보이는 알림 글(시험용).
func texts() -> Array:
	var out: Array = []
	for r: Node in feed.get_children():
		if not r.is_queued_for_deletion():
			out.append(r.get_child(0).get_child(r.get_child(0).get_child_count() - 1).text)
	return out

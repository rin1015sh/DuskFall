extends PanelContainer
## 상점 창. 규칙은 scripts/rules/shop.gd — 이 창은 결과만 보여 준다.
## 2026-12-25 다시 씀(기획서 A4 — 물건이 화면을 넘쳐 아래쪽 마법 물품과 닫기 단추를 누를 수 없었다):
##   왼쪽 상인 물건 · 가운데 고른 물건 카드와 사기/팔기 단추 · 오른쪽 우리 소지품. 두 목록은 저마다 스크롤, 위에 갈래 탭.
##   눌러서 고르고, 가운데 단추로 확정한다(두 번 눌러 두 번 사는 일이 없다 — 미리보기 → 확정).

signal notify_result(r: Dictionary)
signal closed

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const ItemCard := preload("res://scenes/ui/item_card.gd")
const ItemEffectText := preload("res://scenes/ui/item_effect_text.gd")
const EquipCompare := preload("res://scenes/ui/equip_compare.gd")
const RarityMark := preload("res://scenes/ui/rarity_mark.gd")
const Shop := preload("res://scripts/rules/shop.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")

const TABS := ["all", "weapon", "armor", "magic", "use", "other"]
const ROW_H := 46
const LIST_W := 330
const CARD_W := 380

var world: Dictionary
var shop_id := ""
var trader: Node
var tab := "all"
var picked := ""  # 고른 물건
var picked_side := "buy"  # buy = 상인 것, sell = 우리 것
var _keep := {}  # 다시 그릴 때 스크롤 자리


func _ready() -> void:
	add_theme_stylebox_override("panel", S.panel(18, S.BRONZE, S.BG_DEEP, 2))
	for side: String in ["anchor_left", "anchor_right", "anchor_top", "anchor_bottom"]:
		set(side, 0.5)
	grow_horizontal = Control.GROW_DIRECTION_BOTH
	grow_vertical = Control.GROW_DIRECTION_BOTH
	_center()


## 화면 가운데(글이 바뀌어 크기가 달라져도)
func _center() -> void:
	for side: String in ["offset_left", "offset_right", "offset_top", "offset_bottom"]:
		set(side, 0.0)


func open(w: Dictionary, id: String, c: Node, pick := "") -> void:
	world = w
	shop_id = id
	trader = c
	tab = "all"
	picked = pick
	picked_side = "buy"
	_keep.clear()
	_fill()
	visible = true


func close() -> void:
	visible = false
	closed.emit()


## 갈래: 무기 · 방어구(갑옷·방패·의복) · 마법 · 쓰는 것(물약·두루마리·음식·투척) · 그 밖
static func tab_of(item: String) -> String:
	var e := Shop.entry(item)
	if str(e.get("category", "")) == "magic":
		return "magic"
	var k := Equipment.kind_of(item)
	if k == "weapon":
		return "weapon"
	if k in ["armor", "shield"]:
		return "armor"
	if e.has("use") or str(e.get("category", "")) in ["potion", "scroll", "food", "supply", "consumable", "ammo"]:
		return "use"
	return "other"


func list_height() -> float:
	return clampf(get_viewport_rect().size.y - 250.0, 260.0, 470.0) if is_inside_tree() else 420.0


func _fill() -> void:
	for ch in get_children():
		remove_child(ch)
		ch.queue_free()
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	add_child(v)
	v.add_child(_head())
	var trait_txt: Dictionary = RulesDB.get_entry("shop", shop_id).get("trait", {})
	if not trait_txt.is_empty():
		v.add_child(_info(UiText.name_of(trait_txt)))
	v.add_child(_tab_row())
	var cols := HBoxContainer.new()
	cols.add_theme_constant_override("separation", 14)
	v.add_child(cols)
	var theirs: Array = Shop.stock(world, shop_id, trader).filter(func(r: Dictionary) -> bool: return int(r["count"]) > 0)
	var ours: Array = []
	for item: String in trader.inventory.keys():
		if Interact.count(world, item, trader) > 0 and Shop.sellable(item):
			ours.append({"item": item, "count": Interact.count(world, item, trader), "price": Shop.sell_price(shop_id, item, world, trader)})
	cols.add_child(_list("buy", UiText.t("buy"), theirs))
	cols.add_child(_middle(theirs, ours))
	cols.add_child(_list("sell", UiText.t("sell"), ours))
	_center()


func _head() -> Control:
	var shop := RulesDB.get_entry("shop", shop_id)
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 18)
	head.add_child(S.title(UiText.name_of(shop.get("name", {"ko": shop_id, "en": shop_id})), 22))
	var mg := Shop.merchant_gold(world, shop_id)
	if mg >= 0:
		head.add_child(_info("%s %d" % [UiText.t("shop_merchant_gold"), mg]))  # 상인 금화(BG3)
	var mod := _info(UiText.t("shop_price_mod") % Shop.price_mod(world, shop_id, trader))  # BG3 거래 배율 — 사기 ×, 팔기 ÷
	mod.tooltip_text = UiText.t("shop_trust_tip")
	mod.mouse_filter = Control.MOUSE_FILTER_STOP
	head.add_child(mod)
	head.add_child(_info(UiText.t("shop_trust") % Shop.attitude(world, shop_id, trader)))
	var cost := Shop.trust_price(world) * 5
	var gift := Button.new()
	gift.text = UiText.t("shop_gift") % cost
	gift.tooltip_text = UiText.t("shop_trust_tip")
	gift.disabled = Shop.attitude(world, shop_id, trader) >= 100 or Interact.count(world, "gold", trader) < cost
	gift.pressed.connect(func() -> void:
		notify_result.emit(Shop.gift(world, shop_id, trader))
		_fill())
	head.add_child(gift)
	var gap := Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(gap)
	head.add_child(_info("%s · %s %d" % [trader.label(), UiText.t("gold"), Interact.count(world, "gold", trader)]))  # 거래하는 캐릭터의 금화
	var x := Button.new()
	x.text = "×"
	x.tooltip_text = UiText.t("close")
	x.custom_minimum_size = Vector2(44, 44)
	x.pressed.connect(close)
	head.add_child(x)
	return head


func _info(t: String) -> Label:
	var l := Label.new()
	l.text = t
	l.add_theme_color_override("font_color", S.GOLD)
	l.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	return l


func _tab_row() -> Control:
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 6)
	for id: String in TABS:
		var b := Button.new()
		b.text = UiText.t("shop_tab_" + id)
		b.toggle_mode = true
		b.button_pressed = id == tab
		b.custom_minimum_size = Vector2(92, 44)
		b.pressed.connect(func() -> void:
			tab = id
			_keep.clear()
			_fill())
		h.add_child(b)
	return h


func _list(side: String, title: String, rows: Array) -> Control:
	var v := VBoxContainer.new()
	v.custom_minimum_size = Vector2(LIST_W, 0)
	v.add_child(S.title(title, 16))
	var sc := ScrollContainer.new()
	sc.name = "Scroll_" + side
	sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	sc.custom_minimum_size = Vector2(LIST_W, list_height())
	v.add_child(sc)
	var box := VBoxContainer.new()
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	box.add_theme_constant_override("separation", 3)
	sc.add_child(box)
	for row: Dictionary in rows:
		if tab == "all" or tab_of(str(row["item"])) == tab:
			box.add_child(_row(side, row))
	if box.get_child_count() == 0:
		var l := Label.new()
		l.text = UiText.t("shop_none")
		l.add_theme_color_override("font_color", S.TEXT_DIM)
		box.add_child(l)
	sc.get_v_scroll_bar().value_changed.connect(func(x: float) -> void: _keep[side] = x)
	if _keep.has(side):
		var at: float = _keep[side]
		(func() -> void:
			if is_instance_valid(sc):
				sc.scroll_vertical = int(at)).call_deferred()
	return v


func _row(side: String, row: Dictionary) -> Control:
	var item := str(row["item"])
	var b := Button.new()
	b.custom_minimum_size = Vector2(0, ROW_H)
	b.toggle_mode = true
	b.button_pressed = item == picked and side == picked_side
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.pressed.connect(func() -> void:
		picked = item
		picked_side = side
		_fill())
	var h := HBoxContainer.new()
	h.set_anchors_preset(Control.PRESET_FULL_RECT)
	h.offset_left = 6
	h.offset_right = -10
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	h.add_theme_constant_override("separation", 8)
	b.add_child(h)
	var ic := TextureRect.new()
	ic.texture = S.item_icon(item)
	ic.custom_minimum_size = Vector2(36, 36)
	ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ic.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	h.add_child(ic)
	var nm := Label.new()
	nm.text = UiText.name_of(Shop.entry(item).get("name", {"ko": item, "en": item})) + ("" if int(row["count"]) <= 1 else " ×%d" % int(row["count"]))
	nm.add_theme_color_override("font_color", S.RARITY_COL.get(RarityMark.rarity_of(item), S.TEXT))
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nm.clip_text = true
	nm.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	h.add_child(nm)
	if row.get("special", false):
		h.add_child(_tag("◆", S.GOLD))
	if row.get("sold_back", false):
		h.add_child(_tag(UiText.t("shop_sold_back"), S.TEXT_DIM))
	var poor := side == "buy" and Interact.count(world, "gold", trader) < int(row["price"])
	h.add_child(_tag(str(int(row["price"])), S.WARN if poor else S.GOLD))
	return b


func _tag(t: String, col: Color) -> Label:
	var l := Label.new()
	l.text = t
	l.add_theme_color_override("font_color", col)
	return l


## 가운데: 고른 물건의 카드(효과·장착 비교)와 확정 단추
func _middle(theirs: Array, ours: Array) -> Control:
	var v := VBoxContainer.new()
	v.custom_minimum_size = Vector2(CARD_W, 0)
	v.add_theme_constant_override("separation", 8)
	var hit: Array = (theirs if picked_side == "buy" else ours).filter(func(r: Dictionary) -> bool: return str(r["item"]) == picked)
	if hit.is_empty():
		picked = ""
		var l := Label.new()
		l.text = UiText.t("shop_pick")
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		l.size_flags_vertical = Control.SIZE_EXPAND_FILL
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.add_theme_color_override("font_color", S.TEXT_DIM)
		v.add_child(l)
		return v
	var row: Dictionary = hit[0]
	var sc := ScrollContainer.new()
	sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	sc.custom_minimum_size = Vector2(CARD_W, list_height() - 30.0)
	v.add_child(sc)
	var card := ItemCard.new()
	card.show_hint = false
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sc.add_child(card)
	var extra: Array = EquipCompare.lines(world, trader, picked) if Equipment.kind_of(picked) != "" and picked_side == "buy" else []
	card.show_item(picked, int(row["count"]), ItemEffectText.lines(picked) + extra, trader)
	var why := ""
	if picked_side == "buy" and Interact.count(world, "gold", trader) < int(row["price"]):
		why = UiText.t("shop_no_gold")
	elif Shop.closed_to(world, shop_id, trader) != "":
		why = Shop.closed_to(world, shop_id, trader)
	elif picked_side == "sell" and Shop.refuses(world, shop_id, picked) != "":
		why = Shop.refuses(world, shop_id, picked)
	elif picked_side == "sell":
		var mg := Shop.merchant_gold(world, shop_id)
		if mg >= 0 and mg < int(row["price"]):
			why = UiText.t("shop_trader_no_gold")
	var b := Button.new()
	b.name = "Confirm"
	b.custom_minimum_size = Vector2(0, 50)
	b.text = "%s — %d %s" % [UiText.t(picked_side), int(row["price"]), UiText.t("gold")] if why == "" else why
	b.disabled = why != ""
	b.pressed.connect(func() -> void:
		notify_result.emit(Shop.buy(world, shop_id, picked, trader) if picked_side == "buy" else Shop.sell(world, shop_id, picked, trader))
		_fill())
	v.add_child(b)
	return v

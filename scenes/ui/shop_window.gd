extends PanelContainer
## 상점 창(battle_scene에서 떼어 냄 2026-12-11). 규칙은 scripts/rules/shop.gd — 이 창은 결과만 보여 준다.

signal notify_result(r: Dictionary)
signal closed

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Shop := preload("res://scripts/rules/shop.gd")
const Interact := preload("res://scripts/rules/interact.gd")

var world: Dictionary
var shop_id := ""
var trader: Node


func _ready() -> void:
	add_theme_stylebox_override("panel", S.panel(18, S.BRONZE, S.BG_DEEP, 2))
	anchor_left = 0.5
	anchor_right = 0.5
	anchor_top = 0.5
	anchor_bottom = 0.5
	offset_left = -330
	offset_right = 330
	offset_top = -220
	offset_bottom = 200


func open(w: Dictionary, id: String, c: Node) -> void:
	world = w
	shop_id = id
	trader = c
	_fill()
	visible = true


func close() -> void:
	visible = false
	closed.emit()


func _fill() -> void:
	for ch in get_children():
		ch.queue_free()
	var shop := RulesDB.get_entry("shop", shop_id)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	add_child(v)
	var head := HBoxContainer.new()
	head.add_child(S.title(UiText.name_of(shop.get("name", {"ko": shop_id, "en": shop_id})), 20))
	var gold := Label.new()
	gold.text = "   %s · %s %d" % [trader.label(), UiText.t("gold"), Interact.count(world, "gold", trader)]  # 거래하는 캐릭터의 금화
	gold.add_theme_color_override("font_color", S.GOLD)
	head.add_child(gold)
	var mg := Shop.merchant_gold(world, shop_id)
	if mg >= 0:
		var ml := Label.new()
		ml.text = "   %s %d" % [UiText.t("shop_merchant_gold"), mg]  # 상인 금화(BG3)
		ml.add_theme_color_override("font_color", S.GOLD)
		head.add_child(ml)
	var pl := Label.new()
	pl.text = "   " + UiText.t("shop_price_mod") % Shop.price_mod(world, shop_id, trader)  # BG3 거래 배율 — 사기 ×, 팔기 ÷
	pl.add_theme_color_override("font_color", S.GOLD)
	head.add_child(pl)
	v.add_child(head)
	var cols := HBoxContainer.new()
	cols.add_theme_constant_override("separation", 20)
	v.add_child(cols)
	var buy := VBoxContainer.new()
	buy.custom_minimum_size = Vector2(300, 0)
	buy.add_child(S.title(UiText.t("buy"), 15))
	for row: Dictionary in Shop.stock(world, shop_id, trader):
		var b := Button.new()
		b.text = "%s ×%d — %dgp" % [UiText.name_of(Shop.entry(row["item"]).get("name", {})), int(row["count"]), int(row["price"])]
		b.disabled = int(row["count"]) <= 0 or Interact.count(world, "gold", trader) < int(row["price"])
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.pressed.connect(func() -> void:
			notify_result.emit(Shop.buy(world, shop_id, row["item"], trader))
			_fill())
		buy.add_child(b)
	cols.add_child(buy)
	var sell := VBoxContainer.new()
	sell.custom_minimum_size = Vector2(300, 0)
	sell.add_child(S.title(UiText.t("sell"), 15))
	for item: String in trader.inventory.keys():
		if Interact.count(world, item, trader) <= 0 or not Shop.sellable(item):
			continue
		var b := Button.new()
		b.text = "%s ×%d — %dgp" % [UiText.name_of(Shop.entry(item).get("name", {})), Interact.count(world, item, trader), Shop.sell_price(shop_id, item, world, trader)]
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.pressed.connect(func() -> void:
			notify_result.emit(Shop.sell(world, shop_id, item, trader))
			_fill())
		sell.add_child(b)
	cols.add_child(sell)
	var x := Button.new()
	x.text = UiText.t("close")
	x.pressed.connect(close)
	v.add_child(x)

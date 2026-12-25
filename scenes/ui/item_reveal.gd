extends Control
## 귀한 물건을 손에 넣은 순간(2026-12-25, 기획서 6-4 (나) 5): 전설과 이름 있는 보상(unique, 희귀 이상)만.
## 화면이 0.5초 어두워지고 아이템 카드가 가운데 뜬다(입은 모습이 있으면 함께). 아무 데나 누르면 넘어간다. 여럿이면 차례로.
## 전투 중에는 띄우지 않는다(끝난 뒤 획득 알림에만).

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const ItemCard := preload("res://scenes/ui/item_card.gd")
const ItemEffectText := preload("res://scenes/ui/item_effect_text.gd")
const WearPreview := preload("res://scenes/ui/wear_preview.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")
const RANK := ["common", "uncommon", "rare", "very_rare", "legendary"]

var queue: Array = []  # [{item, who}]
var _seen := {}
var _tw: Tween


static func worthy(item: String) -> bool:
	var e := Equipment.entry(item)
	var r := RANK.find(str(e.get("rarity", "")))
	return r == 4 or (r >= 2 and bool(e.get("unique", false)) and str(e.get("category", "")) == "magic")


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	visible = false


func add(item: String, who: Node) -> void:
	if not worthy(item) or _seen.has(item):
		return
	_seen[item] = true  # 한 판에 한 번(되사거나 건네받을 때 다시 뜨지 않게)
	queue.append({"item": item, "who": who})
	if not visible:
		_next()


func _next() -> void:
	for ch in get_children():
		ch.queue_free()
	if queue.is_empty():
		visible = false
		return
	var q: Dictionary = queue.pop_front()
	var dim := ColorRect.new()
	dim.color = Color(0.02, 0.01, 0.03, 0.78)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(dim)
	var c := CenterContainer.new()
	c.set_anchors_preset(Control.PRESET_FULL_RECT)
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(c)
	var who: Node = q["who"] if is_instance_valid(q["who"]) else null
	var card := ItemCard.new()
	card.show_hint = false
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var pv: Control = WearPreview.make(who, q["item"]) if who != null and Equipment.kind_of(q["item"]) != "" else null
	c.add_child(card)
	card.show_item(q["item"], 1, ItemEffectText.lines(q["item"]), who, pv)
	visible = true
	modulate.a = 0.0
	if _tw != null:
		_tw.kill()
	_tw = create_tween()
	_tw.tween_property(self, "modulate:a", 1.0, 0.5)
	await get_tree().process_frame
	if is_instance_valid(card):
		card.fit(get_viewport_rect().size.y - 40.0)


func _gui_input(e: InputEvent) -> void:
	if (e is InputEventMouseButton and e.pressed) or (e is InputEventScreenTouch and e.pressed):
		accept_event()
		_next()


## Esc·Enter로도 넘긴다
func _unhandled_key_input(e: InputEvent) -> void:
	if visible and e.is_pressed() and not e.is_echo():
		get_viewport().set_input_as_handled()
		_next()

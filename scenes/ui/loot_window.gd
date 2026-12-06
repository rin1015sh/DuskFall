extends PanelContainer
## BG3식 전리품 창(2026-11-30): 상자·시체를 열면 작은 격자 창 — 칸을 누르면 그 아이템을 고른 캐릭터가 가져가고,
## [모두 가져가기]는 전부, 시체면 [시체 챙기기]로 시체를 통째로 소지품에(Interact.pick_up_corpse). 닫기 ×·Esc.
## 아이템 그림은 정사각형 클로즈업(ui_style.item_icon), 설명은 소지품 창과 같은 툴팁.

const S := preload("res://scenes/ui/ui_style.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const COLS := 5
const MIN_SLOTS := 10
const SLOT := 52

signal taken(result: Dictionary)
signal closed

var scene: Node  # battle_scene(world·selected·sheet 툴팁)
var cell := Vector2i(-1, -1)  # 상자 칸
var corpse: Node = null  # 시체


func _ready() -> void:
	add_theme_stylebox_override("panel", S.panel(14, S.BRONZE, S.BG_DEEP, 2))
	anchor_left = 0.5
	anchor_right = 0.5
	anchor_top = 0.5
	anchor_bottom = 0.5
	offset_left = -170
	offset_right = 170
	offset_top = -210
	offset_bottom = -200  # 내용 크기만큼 아래로 자란다
	mouse_filter = Control.MOUSE_FILTER_STOP
	visible = false


func open_object(sc: Node, at: Vector2i) -> void:
	scene = sc
	cell = at
	corpse = null
	_build()


func open_corpse(sc: Node, c: Node) -> void:
	scene = sc
	corpse = c
	cell = Vector2i(-1, -1)
	_build()


func close() -> void:
	if visible:
		visible = false
		closed.emit()


## 지금 담긴 것: {아이템: 개수}
func contents() -> Dictionary:
	if corpse != null:
		return Interact.corpse_contents(corpse)
	if scene != null and cell.x >= 0:
		return scene.world["grid"].object_at(cell).get("loot", {})
	return {}


func _title() -> String:
	if corpse != null:
		return "%s" % corpse.label()
	var obj: Dictionary = scene.world["grid"].object_at(cell)
	var nm: Variant = obj.get("name", null)
	if nm is Dictionary:
		return scene.UiText.name_of(nm)
	return scene.UiText.t("container")


func _build() -> void:
	for ch in get_children():
		ch.queue_free()
	visible = true
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	add_child(v)
	var head := HBoxContainer.new()
	var t := S.title(_title(), 17)
	t.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(t)
	var x := Button.new()
	x.text = "×"
	x.flat = true
	x.pressed.connect(close)
	head.add_child(x)
	v.add_child(head)
	var grid := GridContainer.new()
	grid.columns = COLS
	grid.add_theme_constant_override("h_separation", 4)
	grid.add_theme_constant_override("v_separation", 4)
	v.add_child(grid)
	var items: Dictionary = contents()
	var keys: Array = items.keys()
	var n := maxi(MIN_SLOTS, int(ceil(keys.size() / float(COLS))) * COLS)
	for i in n:
		grid.add_child(_slot(keys[i] if i < keys.size() else "", int(items[keys[i]]) if i < keys.size() else 0))
	var foot := HBoxContainer.new()
	foot.add_theme_constant_override("separation", 8)
	var all := Button.new()
	all.text = scene.UiText.t("take_all")
	all.disabled = keys.is_empty()
	all.pressed.connect(func() -> void: _take(""))
	foot.add_child(all)
	if corpse != null and Interact.corpse_item(corpse) != "":
		var pick := Button.new()
		pick.text = scene.UiText.t("pick_corpse") % Interact._item_kg(Interact.corpse_item(corpse))
		pick.pressed.connect(_pick_corpse)
		foot.add_child(pick)
	v.add_child(foot)
	if keys.is_empty():
		var l := Label.new()
		l.text = scene.UiText.t("loot_empty")
		l.add_theme_color_override("font_color", S.TEXT_DIM)
		v.add_child(l)


## 전리품 칸: 누르면 고른 캐릭터가 가져가고, 끌어서 소지품 칸·장비 칸·파티 초상에 놓으면 그 사람이 가져간다(BG3, 2026-12-06).
class LootSlot extends Button:
	var win: Control
	var item := ""

	func _get_drag_data(_at: Vector2) -> Variant:
		if item == "" or disabled:
			return null
		var prev := TextureRect.new()
		prev.texture = win.S.item_icon(item)
		prev.custom_minimum_size = Vector2(40, 40)
		prev.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		set_drag_preview(prev)
		return {"kind": "loot", "item": item, "slot": "", "window": win}


func _slot(item: String, count: int) -> Control:
	var b := LootSlot.new()
	b.win = self
	b.item = item
	b.custom_minimum_size = Vector2(SLOT, SLOT)
	b.add_theme_stylebox_override("normal", S.slot())
	b.add_theme_stylebox_override("hover", S.slot(S.GOLD))
	b.add_theme_stylebox_override("pressed", S.slot(S.GOLD, true))
	b.add_theme_stylebox_override("disabled", S.slot())
	if item == "":
		b.disabled = true
		return b
	var tr := TextureRect.new()
	tr.texture = S.item_icon(item)
	tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	tr.material = S.icon_material()
	tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tr.set_anchors_preset(Control.PRESET_FULL_RECT)
	tr.offset_left = 4
	tr.offset_top = 4
	tr.offset_right = -4
	tr.offset_bottom = -4
	b.add_child(tr)
	if count > 1:
		var l := Label.new()
		l.text = str(count)
		l.add_theme_font_size_override("font_size", 11)
		l.add_theme_color_override("font_outline_color", Color.BLACK)
		l.add_theme_constant_override("outline_size", 4)
		l.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
		l.offset_left = -18
		l.offset_top = -18
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(l)
	if scene.sheet != null and scene.sheet.has_method("_tooltip"):
		b.tooltip_text = scene.sheet._tooltip(item) + ("" if count <= 1 else " ×%d" % count)
	b.set_meta("sfx", "")  # 줍기 소리는 _picked가(금화·희귀 구별)
	b.pressed.connect(func() -> void: _take(item))
	return b


## 끌어 놓기: 아이템을 who가 가져간다(놓은 칸의 주인). 결과는 take와 같다.
func take_to(item: String, who: Node) -> Dictionary:
	var picked: Array = [item] if item != "" else contents().keys()
	var r: Dictionary
	if corpse != null:
		r = Interact.take_from_corpse(scene.world, who, corpse, item)
	else:
		r = Interact.take_loot(scene.world, who, cell, item)
	_picked(r, picked)
	taken.emit(r)
	if contents().is_empty() and corpse == null:
		close()
	elif visible:
		_build()
	return r


func _take(item: String) -> void:
	var picked: Array = [item] if item != "" else contents().keys()
	var r: Dictionary
	if corpse != null:
		r = Interact.take_from_corpse(scene.world, scene.selected, corpse, item)
	else:
		r = Interact.take_loot(scene.world, scene.selected, cell, item)
	_picked(r, picked)
	taken.emit(r)
	if contents().is_empty() and corpse == null:
		close()
	elif visible:
		_build()


## 가져간 것에 맞는 소리(가벼운 줍기·동전·보물). 실패는 battle_scene._notify가 거부음.
func _picked(r: Dictionary, items: Array) -> void:
	if r.get("ok", false):
		Sfx.play(Sfx.pickup_key(items))


func _pick_corpse() -> void:
	var r := Interact.pick_up_corpse(scene.world, scene.selected, corpse)
	_picked(r, ["corpse"])
	taken.emit(r)
	if r.get("ok", false):
		close()

extends BoxContainer
## 장착 전·후 겉모습 나란히(2026-12-25 — 아이템 카드 아래): 왼쪽 = 지금 모습, 오른쪽 = 이 장비를 입은 모습. 누르면 둘 다 돌아간다.
## 반지는 손을, 목걸이는 초상의 목 자리를 크게 보여 준다(trinket_preview.gd). 지금과 같은 모습이면 만들지 않는다(make → null). 장비는 실제로 바꾸지 않는다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Stage := preload("res://scenes/ui/doll_stage.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")
const EquipCompare := preload("res://scenes/ui/equip_compare.gd")
const CC := preload("res://scenes/ui/character_creation.gd")
const Trinket := preload("res://scenes/ui/trinket_preview.gd")
const TEXT := {"now": {"ko": "지금", "en": "Now"}, "then": {"ko": "장착하면", "en": "Equipped"}}
const BOX := Vector2(178, 168)

var stages: Array = []
var arrow: Label


## [지금 모습, 바꾼 모습] — 달라지지 않으면 []
static func looks(c: Node, item: String) -> Array:
	if c == null or c.has_meta("monster") or Equipment.kind_of(item) == "":
		return []
	var slot := Equipment.pick_slot(c, item)
	if slot == "":
		return []
	if slot.begins_with("ring"):  # 반지 칸의 지금 반지 → 새 반지(손 그림)
		var on := str(c.equipment.get(slot, ""))
		var skin := str(Cutout.look(c)["skin"])
		return [] if on == item else [{"ring": on, "skin": skin}, {"ring": item, "skin": skin}]
	var set_name: String = slot.get_slice("_", 0) if slot.get_slice("_", 0) in ["melee", "ranged"] else ""
	var now := Cutout.look_with(c, c.equipment, set_name)
	var then := Cutout.look_with(c, EquipCompare.swapped(c, item, slot), set_name)
	return [] if now["key"] == then["key"] else [now, then]


static func make(c: Node, item: String) -> Control:
	var lk := looks(c, item)
	var side := Equipment.kind_of(item) == "weapon"  # 무기는 옆모습이 가장 잘 보인다
	if lk.is_empty():
		return null
	var slot := str(Equipment.entry(item).get("slot", ""))
	var p := new()
	p.alignment = BoxContainer.ALIGNMENT_CENTER
	p.add_theme_constant_override("separation", 6)
	for i in 2:
		var v := VBoxContainer.new()
		v.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var st := _stage(lk[i], slot, side)
		if st.has_method("turn"):
			p.stages.append(st)
		v.add_child(st)
		var l := Label.new()
		var t: Dictionary = TEXT["now" if i == 0 else "then"]
		l.text = t.get(UiText.lang, t["en"])
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.add_theme_font_size_override("font_size", 12)
		l.add_theme_color_override("font_color", S.TEXT_DIM if i == 0 else S.GOLD)
		v.add_child(l)
		p.add_child(v)
		if i == 0:
			var ar := S.title("›", 26)
			ar.add_theme_color_override("font_color", S.GOLD_SOFT)
			p.arrow = ar
			p.add_child(ar)
	p.gui_input.connect(func(e: InputEvent) -> void:
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for s: Control in p.stages:
				s.turn(1))
	return p


static func _stage(lk: Dictionary, slot: String, side: bool) -> Control:
	if slot == "ring":
		return Trinket.hand(str(lk["skin"]), str(lk["ring"]), BOX)
	if slot == "amulet":
		return Trinket.bust(lk, BOX)
	var st := Stage.new()
	st.custom_minimum_size = BOX
	st.min_scale = 3.0
	st.max_scale = 3.0
	st.show_look(lk)
	if side:
		st.turn(CC.FACING_ORDER.find(2))
	return st


## 세로로 쌓기(글이 긴 카드 — 카드 오른쪽에 세운다)
func stack() -> void:
	vertical = true
	arrow.visible = false

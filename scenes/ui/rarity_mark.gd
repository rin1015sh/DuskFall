extends Control
## 아이템 칸의 등급 표시(2026-12-25): 칸 바탕에 등급 색을 옅게 깔고(ui_style.item_slot), 왼쪽 아래에 마름모를 등급만큼 찍는다
## (고급 1 · 희귀 2 · 매우 희귀 3 · 전설 4) — 테두리 색을 못 가려도 개수로 읽힌다. 일반은 아무것도 없다.

const S := preload("res://scenes/ui/ui_style.gd")
const GearForm := preload("res://scripts/rules/gear_form.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")
const PIP := 3  # 마름모 반지름(px)

var rank := 0
var col := Color.WHITE


static func rarity_of(item: String) -> String:
	return str(Equipment.entry(item).get("rarity", "common"))


## 칸(slot)에 등급 마름모를 단다. 일반이면 아무것도 달지 않는다
static func attach(slot: Control, item: String) -> void:
	var rar := rarity_of(item)
	var n := GearForm.rank_of(rar)
	if n <= 0:
		return
	var m := new()
	m.name = "rarity_mark"
	m.rank = n
	m.col = S.RARITY_COL.get(rar, Color.WHITE)
	m.mouse_filter = Control.MOUSE_FILTER_IGNORE
	m.set_anchors_preset(Control.PRESET_FULL_RECT)
	slot.add_child(m)


func _draw() -> void:
	for i in mini(rank, 4):
		var c := Vector2(PIP + 1 + i * (PIP * 2 + 1), size.y - PIP - 1)
		for g: Array in [[PIP + 1, Color(0.04, 0.03, 0.03, 0.95)], [PIP - 0.5, col]]:
			var r: float = g[0]
			draw_colored_polygon(PackedVector2Array([c + Vector2(0, -r), c + Vector2(r, 0), c + Vector2(0, r), c + Vector2(-r, 0)]), g[1])

extends "res://tests/test_case.gd"
## 아이템 도트 아이콘(2026-12-12 — 32×32 아틀라스 assets/icons/items.png, tools/icon_bake.gd):
## 굽는 아이템은 모두 아틀라스에 있고(새 아이템을 더하면 다시 굽기), 모든 그림(장비 2D·종류 틀)은 비어 있지 않고 외곽선이 있다.

const Bake := preload("res://tools/icon_bake.gd")
const Paint := preload("res://scenes/ui/icon_paint.gd")
const S := preload("res://scenes/ui/ui_style.gd")


func _index() -> Dictionary:
	var f := FileAccess.open(S.ICON_INDEX, FileAccess.READ)
	assert_true(f != null, "아이콘 색인이 있다(tools/icon_bake.tscn으로 굽기)")
	if f == null:
		return {}
	return (JSON.parse_string(f.get_as_text()) as Dictionary).get("index", {})


func test_every_item_is_baked() -> void:
	var idx := _index()
	var missing: Array = []
	for id: String in Bake.all_ids():
		if not idx.has(id):
			missing.append(id)
	assert_true(missing.is_empty(), "아틀라스에 없는 아이템(다시 굽기 — xvfb-run -a godot --path . --rendering-driver opengl3 res://tools/icon_bake.tscn): %s" % str(missing.slice(0, 10)))
	var img: Image = load(S.ICON_ATLAS).get_image()
	assert_true(img.get_height() >= int(ceil(float(idx.size()) / 32.0)) * 32, "아틀라스가 색인 칸을 모두 담는다")


func test_painted_icons_have_shape_and_outline() -> void:
	var n := 0
	for id: String in Bake.all_ids():
		var im := Paint.paint_id(id)
		var solid := 0
		var dark_edge := false
		for y in 32:
			for x in 32:
				var c := im.get_pixel(x, y)
				if c.a > 0.5:
					solid += 1
					if c.get_luminance() < 0.12:
						dark_edge = true
		assert_true(solid >= 60, "%s: 그림이 너무 작거나 비었다(%d칸)" % [id, solid])
		assert_true(dark_edge, "%s: 외곽선이 있다" % id)
		n += 1
	assert_true(n > 900, "장비·종류 틀 모두 그린다(%d)" % n)


## 같은 갈래라도 모양이 다르다(2026-12-12 2차 — 원거리 무기가 활 하나로 보이던 것): 석궁 셋·무릿매·채찍·다트·바람총·총 둘이 서로 다른 그림
func test_ranged_weapons_differ() -> void:
	var ids := ["shortbow", "longbow", "light_crossbow", "hand_crossbow", "heavy_crossbow", "sling", "whip", "dart", "blowgun", "musket", "pistol"]
	var seen := {}
	for id: String in ids:
		var key := Marshalls.raw_to_base64(Paint.paint_id(id).get_data())
		assert_false(seen.has(key), "%s 그림이 %s와 같다" % [id, seen.get(key, "")])
		seen[key] = id


func test_ui_uses_pixel_atlas() -> void:
	var t := S.item_icon("titanfeller_greatsword")
	assert_true(t is AtlasTexture, "장비 아이콘 = 아틀라스 칸")
	assert_eq(int(t.get_width()), 32, "32×32")
	assert_true(S.item_icon("potion_of_healing") is AtlasTexture, "물약도 아틀라스")
	assert_eq(Paint.slot_of("hellforged_plate"), "armor", "갑옷 칸")
	assert_eq(Paint.slot_of("potion_of_healing"), "", "물약은 종류 틀")

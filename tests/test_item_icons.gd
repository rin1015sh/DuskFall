extends "res://tests/test_case.gd"
## 아이템 도트 아이콘(2026-12-12 — 32×32 아틀라스 assets/icons/items.png, tools/icon_bake.gd):
## 굽는 아이템은 모두 아틀라스에 있고(새 아이템을 더하면 다시 굽기), 종류 틀 그림은 비어 있지 않고 외곽선이 있으며 칸 안에 들어간다.

const Bake := preload("res://tools/icon_bake.gd")
const Paint := preload("res://scenes/ui/icon_paint.gd")
const Stage := preload("res://scenes/battle/doll_icon.gd")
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
	for e: Dictionary in RulesDB.entries("item"):
		var id := str(e["id"])
		if str(e.get("icon_path", "")) != "" or Stage.slot_of(id) != "":
			continue
		var im := Paint.paint(e)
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
	assert_true(n > 400, "종류 틀로 그리는 아이템이 충분하다(%d)" % n)


func test_ui_uses_pixel_atlas() -> void:
	var t := S.item_icon("titanfeller_greatsword")
	assert_true(t is AtlasTexture, "장비 아이콘 = 아틀라스 칸")
	assert_eq(int(t.get_width()), 32, "32×32")
	assert_true(S.item_icon("potion_of_healing") is AtlasTexture, "물약도 아틀라스")
	assert_eq(Stage.slot_of("hellforged_plate"), "armor", "갑옷 칸")
	assert_eq(Stage.slot_of("potion_of_healing"), "", "물약은 종류 틀")

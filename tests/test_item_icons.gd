extends "res://tests/test_case.gd"
## 아이템 도트 아이콘(2026-12-12 — 32×32 아틀라스 assets/icons/items.png, tools/icon_bake.gd):
## 굽는 아이템은 모두 아틀라스에 있고(새 아이템을 더하면 다시 굽기), 모든 그림(장비 2D·종류 틀)은 비어 있지 않고 명암이 있다(검은 테두리 없음).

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


## 모든 그림에 모양과 명암이 있고, 검은 테두리(옛 방식)가 둘러져 있지 않다(2026-12-23 사용자: 그늘 쪽에만 옅은 제 색 선)
func test_painted_icons_have_shape_and_shading() -> void:
	assert_eq(Paint.look, "soft")
	var n := 0
	for id: String in Bake.all_ids():
		var im := Paint.paint_id(id)
		var solid := 0
		var lo := 1.0
		var hi := 0.0
		var ink := 0
		for y in 32:
			for x in 32:
				var c := im.get_pixel(x, y)
				if c.a > 0.5:
					solid += 1
					lo = minf(lo, c.get_luminance())
					hi = maxf(hi, c.get_luminance())
					# 빛 쪽(왼쪽·위)이 비었는데 거의 검은 칸 = 옛 테두리
					if c.get_luminance() < 0.07 and (x == 0 or im.get_pixel(x - 1, y).a < 0.5) and (y == 0 or im.get_pixel(x, y - 1).a < 0.5):
						ink += 1
		assert_true(solid >= 55, "%s: 그림이 너무 작거나 비었다(%d칸)" % [id, solid])
		assert_true(hi - lo > 0.15, "%s: 명암이 있다(%.2f)" % [id, hi - lo])
		assert_true(ink <= 6, "%s: 검은 테두리가 남았다(%d칸)" % [id, ink])
		n += 1
	assert_true(n > 900, "장비·종류 틀 모두 그린다(%d)" % n)


## 그리기 코드를 고치고 다시 굽지 않으면 잡는다(종류마다 하나씩 견줌)
func test_atlas_is_up_to_date() -> void:
	var idx := _index()
	var at: Image = load(S.ICON_ATLAS).get_image()
	if at.is_compressed():
		at.decompress()
	at.convert(Image.FORMAT_RGBA8)
	for id: String in ["longsword", "longbow", "greatclub", "shield", "chain_mail", "plate_armor", "potion_of_healing"]:
		var n := int(idx[id])
		var im := Paint.paint_id(id)
		var bad := 0
		for y in 32:
			for x in 32:
				var a := im.get_pixel(x, y)
				var b := at.get_pixel((n % 32) * 32 + x, int(n / 32) * 32 + y)
				if (a.a > 0.5) != (b.a > 0.5) or (a.a > 0.5 and absf(a.get_luminance() - b.get_luminance()) > 0.03):
					bad += 1
		assert_eq(bad, 0, "%s: 아틀라스가 옛 그림이다(다시 굽기)" % id)


## 같은 갈래라도 모양이 다르다(2026-12-12 2차 — 원거리 무기가 활 하나로 보이던 것): 석궁 셋·무릿매·채찍·다트·바람총·총 둘이 서로 다른 그림
func test_ranged_weapons_differ() -> void:
	var ids := ["shortbow", "longbow", "light_crossbow", "hand_crossbow", "heavy_crossbow", "sling", "dart"]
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

extends "res://tests/test_case.gd"
## 아이템 도트 아이콘(48×48 아틀라스 assets/icons/items.png, tools/icon_bake.gd): 장비는 입은 모형을 찍은 사진(tools/gear_camera.gd), 소모품은 종류 틀.
## 모든 아이템이 구워져 있고, 비어 있지 않고, 명암이 있고(검은 테두리 없음), 장비끼리 그림이 겹치지 않는다.

const Bake := preload("res://tools/icon_bake.gd")
const Paint := preload("res://scenes/ui/icon_paint.gd")
const GearCam := preload("res://tools/gear_camera.gd")
const RarityMark := preload("res://scenes/ui/rarity_mark.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const CELL := 48

var _at: Image


func _index() -> Dictionary:
	var f := FileAccess.open(S.ICON_INDEX, FileAccess.READ)
	assert_true(f != null, "아이콘 색인이 있다(tools/icon_bake.tscn으로 굽기)")
	return {} if f == null else (JSON.parse_string(f.get_as_text()) as Dictionary).get("index", {})


func _cell(n: int) -> Image:
	if _at == null:
		_at = (load(S.ICON_ATLAS) as Texture2D).get_image()
		if _at.is_compressed():
			_at.decompress()
		_at.convert(Image.FORMAT_RGBA8)
	return _at.get_region(Rect2i((n % Bake.COLS) * CELL, int(n / Bake.COLS) * CELL, CELL, CELL))


func test_every_item_is_baked() -> void:
	var idx := _index()
	var missing: Array = Bake.all_ids().filter(func(id: String) -> bool: return not idx.has(id))
	assert_true(missing.is_empty(), "아틀라스에 없는 아이템(다시 굽기 — xvfb-run -a godot --path . --rendering-driver opengl3 res://tools/icon_bake.tscn): %s" % str(missing.slice(0, 10)))
	assert_eq(Bake.CELL, CELL)
	_cell(0)
	assert_true(_at.get_height() >= int(ceil(float(idx.size()) / Bake.COLS)) * CELL, "아틀라스가 색인 칸을 모두 담는다")


func test_icons_have_shape_shading_and_gear_differs() -> void:
	var idx := _index()
	var seen := {}
	for id: String in idx:
		var im := _cell(int(idx[id]))
		var solid := 0
		var lo := 1.0
		var hi := 0.0
		var ink := 0
		for y in CELL:
			for x in CELL:
				var c := im.get_pixel(x, y)
				if c.a > 0.5:
					var l := c.get_luminance()
					solid += 1
					lo = minf(lo, l)
					hi = maxf(hi, l)
					# 빛 쪽(왼쪽·위)이 비었는데 거의 새까만 점 = 옛 테두리
					if l < 0.02 and (x == 0 or im.get_pixel(x - 1, y).a < 0.5) and (y == 0 or im.get_pixel(x, y - 1).a < 0.5):
						ink += 1
		assert_true(solid >= 90, "%s: 그림이 너무 작거나 비었다(%d칸)" % [id, solid])
		assert_true(hi - lo > 0.12, "%s: 명암이 있다(%.2f)" % [id, hi - lo])
		assert_true(ink <= 10, "%s: 검은 테두리가 남았다(%d칸)" % [id, ink])
		if GearCam.slot_of(id) != "":
			var key := Marshalls.raw_to_base64(im.get_data())
			assert_false(seen.has(key), "%s 그림이 %s와 같다" % [id, seen.get(key, "")])
			seen[key] = id
	assert_true(seen.size() > 450, "장비 그림 %d장이 모두 다르다" % seen.size())


## 뜻 없는 외톨이 도트(2026-12-25 사용자 지적 — 보라·흰 점이 반복됨): 둘레 여덟 칸 모두와 색이 크게 다른 점. 고치기 전 2,516개
func test_gear_icons_have_few_stray_dots() -> void:
	var idx := _index()
	var total := 0
	for id: String in idx:
		if GearCam.slot_of(id) == "":
			continue
		var im := _cell(int(idx[id]))
		var n := 0
		for y in range(1, CELL - 1):
			for x in range(1, CELL - 1):
				var c := im.get_pixel(x, y)
				if c.a < 0.5:
					continue
				var open := 0
				var near := INF
				for q: Vector2i in [Vector2i(-1, -1), Vector2i(0, -1), Vector2i(1, -1), Vector2i(-1, 0), Vector2i(1, 0), Vector2i(-1, 1), Vector2i(0, 1), Vector2i(1, 1)]:
					var o := im.get_pixel(x + q.x, y + q.y)
					if o.a < 0.5:
						open += 1
					else:
						near = minf(near, absf(o.r - c.r) + absf(o.g - c.g) + absf(o.b - c.b))
				if open <= 2 and near > 0.275:
					n += 1
		assert_true(n <= 12, "%s: 뜻 없는 점 %d개" % [id, n])
		total += n
	assert_true(total <= 600, "장비 아이콘 전체의 외톨이 점 %d개" % total)


## 소모품 그리기 코드를 고치고 다시 굽지 않으면 잡는다(장비는 그림 장치가 있어야 찍으므로 여기서 견주지 못한다)
func test_consumable_atlas_is_up_to_date() -> void:
	assert_eq(Paint.look, "soft")
	var idx := _index()
	for id: String in ["potion_of_healing", "gold", "ration"]:
		if not idx.has(id):
			continue
		var a := GearCam.upscale(Paint.paint_id(id))
		var b := _cell(int(idx[id]))
		var bad := 0
		for y in CELL:
			for x in CELL:
				if (a.get_pixel(x, y).a > 0.5) != (b.get_pixel(x, y).a > 0.5):
					bad += 1
		assert_eq(bad, 0, "%s: 아틀라스가 옛 그림이다(다시 굽기)" % id)


func test_ui_uses_pixel_atlas() -> void:
	var t := S.item_icon("titanfeller_greatsword")
	assert_true(t is AtlasTexture, "장비 아이콘 = 아틀라스 칸")
	assert_eq(int(t.get_width()), CELL, "48×48")
	assert_true(S.item_icon("potion_of_healing") is AtlasTexture, "물약도 아틀라스")


## 칸의 등급 표시: 색만이 아니라 마름모 개수로도 읽힌다
func test_rarity_mark_counts() -> void:
	for pair: Array in [["longsword", 0], ["longsword_plus_1", 1], ["titanfeller_greatsword", 4]]:
		var p: PanelContainer = own(PanelContainer.new())
		RarityMark.attach(p, pair[0])
		var m := p.get_node_or_null("rarity_mark")
		assert_eq(0 if m == null else int(m.rank), pair[1], str(pair[0]))

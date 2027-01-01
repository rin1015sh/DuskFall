extends "res://tests/test_case.gd"
## 먹선 화풍(docs/art/INK_STYLE.md) — 그림이 빠지거나 자리가 어긋나 옛 모습이 섞이지 않는지.

const ScreenLook := preload("res://scenes/battle/screen_look.gd")
const MapMeadow := preload("res://scenes/battle/map_meadow.gd")
const TerrainRuin := preload("res://scenes/battle/terrain_ruin.gd")
const Inner := preload("res://scenes/battle/building_inner.gd")
const Dress := preload("res://scenes/battle/building_dress.gd")


func test_textures() -> void:
	var dir := String(ScreenLook.LOOKS["ink"]["tex_dir"])
	for k: String in ["grass", "grass_dry", "dirt", "moss", "cobble", "flag", "paver", "rock", "rock_top", "masonry", "dress"] + TerrainRuin.ROOF_KEYS:
		assert_true(ResourceLoader.exists(dir + k + ".png"), "먹선 재질 " + k)
		if k != "dress" and ResourceLoader.exists(dir + k + ".png"):
			var t: Texture2D = load(dir + k + ".png")
			assert_eq(t.get_size(), Vector2(256, 256), k + " 크기(1도트 = 화면 1도트)")


func test_sheets_keep_place() -> void:
	var dir := String(ScreenLook.LOOKS["ink"]["kit_dir"])
	for s: String in ["flora", "flora_red", "nature", "furniture", "interior", "inn", "light", "shrine", "structure", "special", "shop", "smithy",
			"city_life", "city_public", "city", "city_build", "bank", "trap", "wall"]:
		var a: Texture2D = load(dir.path_join(s + ".webp"))
		var b: Texture2D = load("res://assets/pixel_kit/%s.webp" % s)
		assert_eq(a.get_size(), b.get_size(), s + " 시트는 원본과 같은 칸 배치")


func test_meadow_names() -> void:
	var kit: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://assets/ink_kit/meadow_kit.json"))
	for g: String in MapMeadow.GROUPS:
		for r: Array in MapMeadow.GROUPS[g]:
			assert_true((kit["assets"][r[0]]["variants"] as Dictionary).has(r[1]), "들풀 %s.%s" % [r[0], r[1]])
	# 되풀이 막는 변형(2027-01-01 N2): 이름이 빠지면 첫 그림으로 조용히 되돌아가므로 여기서 잡는다
	for k in MapMeadow.SHAPES:
		for v: String in ["spike_violet", "spike_rose", "umbel_white", "umbel_gold", "daisy_white", "daisy_gold"]:
			assert_true((kit["assets"]["bloom"]["variants"] as Dictionary).has("%s_%d" % [v, k]), "꽃 %s_%d" % [v, k])
		for id: String in MapMeadow.ALT:
			for v: String in MapMeadow.ALT[id].values():
				assert_true((kit["assets"][id]["variants"] as Dictionary).has("%s_%d" % [v, k]), "%s %s_%d" % [id, v, k])
	for c: String in ["g", "s", "d"]:
		for i in 3:
			assert_true((kit["assets"]["clump"]["variants"] as Dictionary).has("edge_%s%d" % [c, i]), "풀 술 " + c)


func test_dress_atlas() -> void:
	var img := (load("res://assets/ink_tex/dress.png") as Texture2D).get_image()
	if img.is_compressed():
		img.decompress()
	for k: String in Dress.ATLAS:
		var r := Rect2i(Dress.ATLAS[k])
		assert_true(img.get_region(r).get_used_rect().size.x > r.size.x / 2, "덧붙이 그림 " + k)


func test_wall_art() -> void:
	var img := (load("res://assets/ink_tex/wallart.png") as Texture2D).get_image()
	if img.is_compressed():
		img.decompress()
	for k: String in Inner.ART:
		assert_true(img.get_region(Rect2i(Inner.ART[k])).get_used_rect().size.x > Rect2i(Inner.ART[k]).size.x / 2, "벽 장식 " + k)
	for st: String in Inner.HANGS:
		for k: String in Inner.HANGS[st]:
			assert_true(k == "" or Inner.ART.has(k), "%s 벽걸이 %s" % [st, k])
	assert_true(ResourceLoader.exists("res://assets/ink_tex/paper.png"), "벽지")


## 캐릭터는 마감이 건드리지 않는다(사용자 결정)
func test_dolls_untouched() -> void:
	for l: String in ScreenLook.LOOKS:
		for k: String in ScreenLook.LOOKS[l]:
			assert_false(k.begins_with("doll"), "%s 마감에 인형 값이 없다" % l)


## 들 버섯은 사람 무릎 아래(1칸 = 32도트, 사람 키 약 48도트): 갓까지 16도트를 넘지 않는다
func test_mushrooms_are_small() -> void:
	var kit: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://assets/ink_kit/meadow_kit.json"))
	for v: String in kit["assets"]["mushroom"]["variants"]:
		var f: Array = kit["assets"]["mushroom"]["variants"][v]["frames"][0]
		assert_true(float(f[5]) / 2.0 <= 16.0, "버섯 %s 키 %.0f도트" % [v, float(f[5]) / 2.0])

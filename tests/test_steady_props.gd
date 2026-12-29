extends "res://tests/test_case.gd"
## 붙박이 물건이 떨리지 않는다(2026-12-29 사용자 — 감방의 등잔·벽돌더미): 한 장으로 세운 것과, 불꽃만 움직이는 것의 몸체.

const Kit := preload("res://scenes/kit/dungeon_kit.gd")


func test_still_props_have_one_frame() -> void:
	var dk := Kit.open()
	for key: String in Kit.STILL:
		var id := key.get_slice(".", 0)
		assert_true(dk.variants(id).has(key.get_slice(".", 1)), "키트에 있는 이름 %s" % key)
		assert_eq(dk.frame_count(id, key.get_slice(".", 1)), 1, key)
	assert_true(dk.frame_count("torch_stand", "lit") > 1 and dk.frame_count("firepit", "lit") > 1, "횃불·모닥불의 불길은 움직인다")


## 불을 얹은 물건의 아래쪽 몸체는 모든 장이 같은 그림(발 자리를 맞춰 비교). 키트 시트를 다시 구우면 tools/steady_frames.py를 돌려야 한다.
func test_flame_props_keep_body() -> void:
	var dk := Kit.open()
	for key: String in ["torch_stand.lit", "candelabra.lit", "candlestick.lit", "brazier.lit", "street_lamp.lit", "tavern_table.candle"]:
		var id := key.get_slice(".", 0)
		var vn := key.get_slice(".", 1)
		var sheet := str(dk.info(id)["sheet"])
		for dir: String in ["res://assets/ink_kit", "res://assets/pixel_kit"]:
			var im: Image = (load("%s/%s.webp" % [dir, sheet]) as Texture2D).get_image()
			var fr: Array = dk._frames(id, vn)
			var bad := 0
			var seen := 0
			for y in range(-10, 1):
				for x in range(-12, 13):
					var first := _at(im, fr[0], x, y)
					if first.a < 0.8:
						continue
					seen += 1
					for n in range(1, fr.size()):
						if not _at(im, fr[n], x, y).is_equal_approx(first):
							bad += 1
			assert_true(seen > 20, "%s 몸체를 찾음" % key)
			assert_eq(bad, 0, "%s %s 밑동이 장마다 같다" % [dir.get_file(), key])


static func _at(im: Image, f: Array, x: int, y: int) -> Color:
	var px := int(f[4]) + x
	var py := int(f[5]) + y
	if px < 0 or py < 0 or px >= int(f[2]) or py >= int(f[3]):
		return Color(0, 0, 0, 0)
	return im.get_pixel(int(f[0]) + px, int(f[1]) + py)


## 바닥 재질(특히 돌마다 번호·가운데를 적은 _id 그림)은 무손실로 가져온다 — 손실 압축이면 돌 한 장이 조각조각 잘려 두 바닥이 얼룩으로 겹친다(2026-12-29).
func test_ground_textures_are_lossless() -> void:
	for dir: String in ["res://assets/ink_tex/", "res://assets/ruin_tex/"]:
		for f: String in DirAccess.get_files_at(dir):
			if f.ends_with(".png.import"):
				assert_true(FileAccess.get_file_as_string(dir + f).contains("compress/mode=0"), "%s 무손실" % f)

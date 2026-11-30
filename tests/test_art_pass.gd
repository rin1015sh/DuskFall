extends "res://tests/test_case.gd"
## 아트 정리(2026-11-29): 도트 초상 화가(scenes/ui/pixel_portrait.gd) — 같은 모습이면 같은 그림, 종족 부위·수염·투구가 그림에 나온다.

const P := preload("res://scenes/ui/pixel_portrait.gd")


func _look(extra: Dictionary = {}) -> Dictionary:
	var lk := {"skin": "#c99a7a", "hair": "#4a3222", "tunic": "#6b2e48", "extras": [], "armor": {}, "helmet": false}
	lk.merge(extra, true)
	return lk


func test_portrait_is_deterministic_and_opaque() -> void:
	var a: Image = P.paint(_look(), 3)
	var b: Image = P.paint(_look(), 3)
	assert_eq(a.get_size(), Vector2i(40, 40))
	assert_eq(a.get_data(), b.get_data(), "같은 모습·씨앗이면 같은 그림")
	assert_true(a.get_pixel(0, 0).a > 0.99, "바탕까지 칠한다(클래스 색 빛)")
	# 눈 흰자(밝은 점)가 얼굴 높이에 있다
	assert_true(a.get_pixel(14, 17).get_luminance() > 0.7, "눈 흰자")


func test_portrait_extras_show() -> void:
	var plain: Image = P.paint(_look(), 0)
	var beard: Image = P.paint(_look({"extras": ["beard"]}), 0)
	var hair := Color("#4a3222")
	var n := 0
	for y in range(25, 30):
		for x in range(12, 27):
			if beard.get_pixel(x, y) != plain.get_pixel(x, y):
				n += 1
	assert_true(n > 20, "수염이 턱을 덮는다 (%d)" % n)
	var elf: Image = P.paint(_look({"extras": ["ears_pointed"]}), 0)
	assert_true(elf.get_pixel(29, 12) != plain.get_pixel(29, 12), "뾰족 귀")
	var helm: Image = P.paint(_look({"helmet": true}), 0)
	var c := helm.get_pixel(19, 8)
	assert_true(absf(c.r - c.b) < 0.12, "투구는 쇠 색(머리카락 대신)")
	assert_false(c.is_equal_approx(hair))


## 해질녘 보정(ART_DIRECTION 1.3): 맵 art.time — 기본 dusk 1, day 0, 숫자는 그 세기. 후처리 셰이더에 보정이 있다.
func test_dusk_grade_strength() -> void:
	var MapView := preload("res://scenes/battle/map_view.gd")
	var mv: Node = MapView.new()
	mv.map = {}
	assert_eq(mv._grade_strength(), 1.0, "기본은 해질녘")
	mv.map = {"art": {"time": "day"}}
	assert_eq(mv._grade_strength(), 0.0, "맑은 낮은 끔")
	mv.map = {"art": {"time": 0.5}}
	assert_eq(mv._grade_strength(), 0.5)
	mv.free()
	var sh: Shader = load("res://scenes/battle/pixel_post.gdshader")
	assert_true(sh.code.contains("uniform float grade") and sh.code.contains("g_shadow") and sh.code.contains("g_light"), "후처리 해질녘 보정")
	var pal: Variant = JSON.parse_string(FileAccess.get_file_as_string("res://assets/pixel/dusk_palette.json"))
	assert_eq(String(pal["tint"]["light"]), "#f2c977", "보정 빛 색 = 팔레트 tint.light")
	assert_eq(String(pal["tint"]["shadow"]), "#3d3b52", "보정 그늘 색 = 팔레트 tint.shadow")

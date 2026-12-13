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


## 해질녘 그림자(ART_DIRECTION 5절 2): 낮은 해 — 물체 그림자가 길고(나무는 조금 짧게), 그림자 색은 검정이 아니라 푸른 보라.
func test_dusk_shadows() -> void:
	var K3 := preload("res://scenes/kit/kit3d.gd")
	var MapView := preload("res://scenes/battle/map_view.gd")
	assert_true(K3.CAST_LEN >= 1.0 and K3.CAST_LEN_TREE < K3.CAST_LEN, "그림자 길이 %f·나무 %f" % [K3.CAST_LEN, K3.CAST_LEN_TREE])
	assert_true(MapView.SUN_TAN < 0.9, "해가 낮다")
	var code: String = (load("res://scenes/kit/cast_shadow.gdshader") as Shader).code
	var i := code.find("uniform vec3 tint = vec3(")
	assert_true(i >= 0, "그림자 색 uniform")
	var nums := code.substr(i + 25, code.find(")", i) - i - 25).split(",")
	var t := Vector3(float(nums[0]), float(nums[1]), float(nums[2]))
	assert_true(t.z > t.x and t.z > t.y, "그림자 색은 푸른 쪽 %s" % t)


## 아이템 아이콘(BG3식 정사각형 클로즈업): 초점 — 칼은 손잡이, 도끼·창은 머리, 갑옷은 위, 결과는 정사각형.
func test_item_icon_square_closeup() -> void:
	var S := preload("res://scenes/ui/ui_style.gd")
	assert_eq(S.icon_focus("ark_sword"), "hilt")
	assert_eq(S.icon_focus("idium_spear"), "head")
	assert_eq(S.icon_focus("ark_chainmail"), "top")
	assert_eq(S.icon_focus("antidote"), "mid")
	var sword := S.icon_square(Rect2i(20, 0, 40, 240), "hilt")
	assert_eq(sword.size.x, sword.size.y, "정사각형")
	assert_true(sword.position.y > 120, "칼은 아래쪽(손잡이) %s" % sword)
	var spear := S.icon_square(Rect2i(20, 0, 40, 320), "head")
	assert_eq(spear.position.y, 0, "창은 머리(위)")
	for item: String in ["longsword", "chain_mail", "potion_of_healing"]:
		var t: Texture2D = S.item_icon(item)
		assert_true(t != null and t.get_width() == t.get_height(), "%s 아이콘 정사각형" % item)


## 주문 슬롯 표시(BG3 — 로마 숫자 + 회색 칸 안에 파란 네모 두 줄): 레벨마다 최대 슬롯 수만큼 네모, 슬롯이 없으면 숨김.
func test_spell_slot_pips() -> void:
	var Hotbar := preload("res://scenes/ui/hotbar.gd")
	var p: Control = Hotbar.SpellSlotPips.new()
	p.set_slots([[1, 3, 4], [2, 1, 3]])
	assert_true(p.visible)
	assert_eq(p.groups.size(), 2)
	var w := p.custom_minimum_size.x
	assert_true(w >= 2 * p.NUM_W + p.box_w(4) + p.box_w(3), "로마 숫자 둘 + 회색 칸 둘 폭 %f" % w)
	assert_eq(p.cols(4), 2, "4개는 2열 2줄")
	assert_eq(p.cols(3), 2, "3개는 2열(위 2·아래 1)")
	assert_eq(p.cols(1), 1)
	assert_eq(p.ROMAN[3], "III")
	p.set_slots([])
	assert_false(p.visible, "슬롯 없으면 숨김")
	p.free()

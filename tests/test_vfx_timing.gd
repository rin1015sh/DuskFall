extends "res://tests/test_case.gd"
## 범위 주문 연출 박자(2026-12-05, ⑦ 그래픽 점검): 피해 숫자·쓰러짐은 바닥 고리가 그 대상에 닿을 때.
## 고리가 퍼지는 시간 area_reach는 원 안 작은 효과(area_burst)와 피해 숫자가 같이 쓴다.

const Vfx := preload("res://scenes/battle/vfx.gd")


func test_area_reach_grows_with_distance() -> void:
	assert_eq(Vfx.area_reach("fire", 0.0), 0.0, "가운데는 바로")
	var mid := Vfx.area_reach("fire", 0.5)
	var rim := Vfx.area_reach("fire", 1.0)
	assert_true(mid > 0.0 and rim > mid, "멀수록 늦게: %s < %s" % [mid, rim])
	assert_eq(Vfx.area_reach("fire", 3.0), rim, "범위 밖도 가장자리까지만")
	# 불 고리(fx_floor.gdshader style 0)는 진행 0.3에 가장자리 — 수명 2.2초 × 0.3 ≈ 0.66초 근처
	assert_true(absf(rim - 0.66) < 0.1, "불 고리 가장자리 도달 %s초" % rim)


func test_area_reach_unknown_family_uses_default() -> void:
	assert_true(Vfx.area_reach("nonexistent", 1.0) > 0.0, "모르는 꼬리도 기본 박자")
	assert_true(Vfx.area_reach("lightning", 1.0) < Vfx.area_reach("fire", 1.0), "번개는 거의 한꺼번에")


## 화살 그림(2026-12-05): 방향마다 1도트 선 — 오른쪽(0)은 가로로 눕고, 위(1/4 바퀴)는 세로로 선다. 쇠 촉은 가리키는 쪽 끝.
func test_arrow_texture_points_its_way() -> void:
	var right: Image = Vfx.arrow_texture(0).get_image()
	var up: Image = Vfx.arrow_texture(Vfx.ARROW_DIRS / 4).get_image()
	var ur := right.get_used_rect()
	var uu := up.get_used_rect()
	assert_true(ur.size.x > ur.size.y * 2, "오른쪽 화살은 가로로 길다")
	assert_true(uu.size.y > uu.size.x * 2, "위쪽 화살은 세로로 길다")
	assert_true(ur.size.x <= Vfx.ARROW_LEN + 2, "화살 길이는 캐릭터 키의 1/3쯤")
	var tip := right.get_pixel(ur.end.x - 1, right.get_height() / 2)
	assert_true(tip.is_equal_approx(Vfx.ARROW_COL["tip"]), "오른쪽 끝이 쇠 촉")


## 머리 위 상태 효과는 그림의 가장 아래 줄(index span)로 머리에 맞춘다 — 모든 머리 위 효과에 span이 있다
func test_head_status_fx_have_span() -> void:
	const PFX := preload("res://scenes/battle/pixel_fx.gd")
	for id: String in Vfx.STATUS_FX:
		var pair: Array = Vfx.STATUS_FX[id]
		if pair[1]:
			var span: Array = PFX.info(str(pair[0])).get("span", [])
			assert_eq(span.size(), 2, "%s span" % pair[0])

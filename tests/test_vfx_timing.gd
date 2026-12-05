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

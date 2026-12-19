extends "res://tests/test_case.gd"
## 자연 지형 층(scripts/rules/map_terrain.gd — 2026-12-19 맵 전면 개편): 봉우리·고원·골짜기·터 닦기·경사별 재질, 높이 0~16.

const MapShapes := preload("res://scripts/rules/map_shapes.gd")


func _map(features: Array, extra := {}) -> Dictionary:
	var layer := {"type": "terrain", "base": 3, "warp": 0.0, "noise": {"amp": 0.0}, "features": features}
	layer.merge(extra, true)
	return {"schema": "map_v2", "size": [40, 30], "seed": 3, "layers": [{"type": "fill", "material": "grass", "height": 0}, layer]}


func _h(t: Dictionary, x: int, y: int) -> int:
	return int(t["height"][y * int(t["w"]) + x])


func test_base_and_clamp() -> void:
	var t := MapShapes.bake(_map([{"kind": "peak", "at": [20, 15], "height": 30, "radius": 10}]))
	assert_eq(_h(t, 1, 1), 3, "기본 높이")
	assert_eq(_h(t, 20, 15), 16, "봉우리는 16에서 멈춘다(높이 상한)")
	assert_true(_h(t, 25, 15) > 3 and _h(t, 25, 15) < 16, "봉우리 둘레는 비탈")


func test_plateau_flat_top_and_cliff() -> void:
	var t := MapShapes.bake(_map([{"kind": "plateau", "points": [[10, 10], [30, 10], [30, 20], [10, 20]], "height": 9, "soft": 0.3}],
		{"paint": {"steep": {"material": "stone", "floor": "street_gravel"}, "scree": {"material": "earth"}}}))
	for x in range(12, 28):
		assert_eq(_h(t, x, 15), 9, "고원 윗면은 평평하다")
	assert_true(_h(t, 20, 8) <= 3, "고원 밖은 그대로")
	# 가장자리: 이웃과 2단계 넘게 차이 → 절벽(바위 재질)·발치(흙)
	var steep := 0
	var scree := 0
	for i in int(t["w"]) * int(t["h"]):
		if String(t["material"][i]) == "stone":
			steep += 1
		elif String(t["material"][i]) == "earth":
			scree += 1
	assert_true(steep > 20, "절벽 마루는 바위 재질")
	assert_true(scree > 20, "절벽 발치는 흙 재질")


func test_valley_descends_and_flat_levels() -> void:
	var t := MapShapes.bake(_map([
		{"kind": "ridge", "points": [[0, 15], [40, 15]], "height": 10, "width": 14},
		{"kind": "valley", "points": [[20, 0], [20, 30]], "height": [6, 1], "width": 8, "soft": 1},
		{"kind": "flat", "points": [[2, 2], [9, 2], [9, 8], [2, 8]], "height": 5, "soft": 0.3}]))
	assert_true(_h(t, 20, 15) < _h(t, 10, 15), "골짜기가 능선을 끊는다")
	assert_true(_h(t, 20, 3) >= _h(t, 20, 27), "골짜기는 시작에서 끝으로 낮아진다")
	assert_eq(_h(t, 5, 5), 5, "터 닦은 곳은 그 높이로 고른다")


func test_same_seed_same_terrain() -> void:
	var m := _map([{"kind": "ridge", "points": [[0, 5], [40, 25]], "height": 8, "width": 10}], {"warp": 2.5, "noise": {"amp": 1.0, "scale": 8}})
	MapShapes._cache.clear()
	var a: PackedInt32Array = MapShapes.bake(m)["height"]
	MapShapes._cache.clear()
	var b: PackedInt32Array = MapShapes.bake(m)["height"]
	assert_eq(a, b, "같은 seed면 같은 지형")


## 강 height: 띠 전체가 물높이 하나(깎기 높이가 오르내리며 물이 계단처럼 보이지 않게)
func test_river_level_height() -> void:
	var MS := preload("res://scripts/rules/map_shapes.gd")
	var map := {"schema": "map_v2", "size": [40, 20], "seed": 3, "layers": [
		{"type": "fill", "material": "grass", "height": 4},
		{"type": "terrain", "base": 4, "noise": {"amp": 2.0, "scale": 4}},
		{"type": "river", "points": [[0, 10], [40, 10]], "width": 4, "height": 1}]}
	var t: Dictionary = MS.bake(map)
	var hs := {}
	for i: int in t["surface"]:
		hs[int(t["height"][i])] = true
	assert_eq(hs.keys(), [1], "물 칸은 모두 높이 1")

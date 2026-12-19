extends "res://tests/test_case.gd"
## 맵 장치 2(contraptions.gd — 2026-12-19): 쏟기 연결·굴러가는 바위(쐐기 on_break)·무너지는 바닥(무게·연결·불러오기).

const Devices := preload("res://scripts/rules/devices.gd")
const Plates := preload("res://scripts/rules/plates.gd")
const Contraptions := preload("res://scripts/rules/contraptions.gd")


func _world() -> Dictionary:
	var w := make_world(["........", "........", "........"])
	w["surfaces"].world_ref = w
	return w


func _boulder(dir: Array) -> Dictionary:
	return {"id": "boulder", "material": "stone", "hp": 60, "ac": 17, "art": "boulder_mossy.a",
		"roll": {"dir": dir, "max": 10, "damage": "10", "damage_type": "bludgeoning"}}


func test_spill_link_places_surface() -> void:
	var w := _world()
	Devices.apply_link(w, {"surface": "water", "cell": [3, 1], "radius": 1}, true)
	var s: Variant = w["grid"].surface(Vector2i(3, 1))
	assert_true(s is Dictionary and str(s.get("id", "")) == "water", "레버로 물을 쏟는다")
	assert_true(w["grid"].surface(Vector2i(3, 0)) != null, "반지름 1 안도 젖는다")
	assert_eq(w["grid"].surface(Vector2i(6, 1)), null, "멀리는 그대로")
	Devices.apply_link(w, {"surface": "oil", "cell": [6, 1], "radius": 0}, false)
	assert_eq(w["grid"].surface(Vector2i(6, 1)), null, "꺼질 때는 쏟지 않는다")


func test_boulder_rolls_when_wedge_breaks() -> void:
	var w := _world()
	var g: Node = w["grid"]
	var foe := make_creature({"team": "enemy", "hp": 40, "max_hp": 40})
	g.place(foe, Vector2i(3, 1))
	g.place_object(Vector2i(0, 1), _boulder([1, 0]))
	g.place_object(Vector2i(0, 0), {"id": "wedge", "material": "wood", "hp": 1, "ac": 10, "blocks_movement": false,
		"on_break": [{"roll": "boulder"}]})
	w["surfaces"].break_object(Vector2i(0, 0))
	assert_true(g.object_at(Vector2i(0, 1)).is_empty(), "바위가 자리를 떴다")
	assert_eq(str(g.object_at(Vector2i(7, 1)).get("id", "")), "boulder", "맵 끝까지 굴러가 멈춘다")
	assert_false(g.object_at(Vector2i(7, 1)).has("roll"), "한 번만 구른다")
	assert_eq(foe.hp, 30, "지나간 생물 — 피해 전부(내성 없음)")
	assert_true(foe.has_condition("prone"), "넘어진다")


func test_boulder_stops_uphill_and_at_blocking_object() -> void:
	var w := _world()
	var g: Node = w["grid"]
	g.set_height(Vector2i(4, 1), 2)
	g.place_object(Vector2i(0, 1), _boulder([1, 0]))
	Contraptions.roll(w, "boulder")
	assert_eq(str(g.object_at(Vector2i(3, 1)).get("id", "")), "boulder", "오르막 앞에서 멈춘다")
	g.place_object(Vector2i(0, 2), _boulder([1, 0]))
	g.objects[Vector2i(0, 2)]["id"] = "boulder2"
	g.place_object(Vector2i(5, 2), {"id": "oil_barrel", "material": "wood", "hp": 4, "ac": 15, "contents": {"surface": "oil", "radius": 0}})
	Contraptions.roll(w, "boulder2")
	assert_eq(str(g.object_at(Vector2i(4, 2)).get("id", "")), "boulder2", "길 막는 물체 앞에서 멈춘다")
	assert_true(g.object_at(Vector2i(5, 2)).is_empty(), "부딪힌 통은 깨진다")
	assert_true(g.surface(Vector2i(5, 2)) != null, "통 내용물이 쏟아진다")


func test_rotten_floor_collapses_under_weight() -> void:
	var w := _world()
	var g: Node = w["grid"]
	for c in g.all_cells():
		g.set_height(c, 3)
	w["collapses"] = [{"id": "rot", "cells": [[3, 1], [4, 1]], "drop": 2, "max_kg": 100.0}]
	var a := make_creature({"team": "party", "hp": 30, "max_hp": 30})
	var b := make_creature({"team": "party", "hp": 30, "max_hp": 30})
	g.place(a, Vector2i(3, 1))
	Plates.update(w)
	assert_eq(g.height(Vector2i(3, 1)), 3, "한 명(70kg)은 버틴다")
	g.place(b, Vector2i(4, 1))
	Plates.update(w)
	assert_eq(g.height(Vector2i(3, 1)), 1, "둘이면 무너진다")
	assert_eq(g.height(Vector2i(2, 1)), 3, "다른 칸은 그대로")
	assert_true(w["collapses"][0]["done"], "한 번 무너지면 끝")
	for c in [Vector2i(3, 1), Vector2i(4, 1)]:
		g.set_height(c, 3)  # 불러오기: 맵은 JSON에서 새로 짓는다
	Contraptions.restore(w)
	assert_eq(g.height(Vector2i(4, 1)), 1, "불러오면 다시 내려간다")


func test_collapse_link_from_support_break() -> void:
	var w := _world()
	var g: Node = w["grid"]
	for c in g.all_cells():
		g.set_height(c, 2)
	w["collapses"] = [{"id": "bridge", "cells": [[5, 0], [5, 1]], "drop": 2, "surface": "water"}]
	g.place_object(Vector2i(6, 0), {"id": "prop", "material": "wood", "hp": 1, "ac": 10, "on_break": [{"collapse": "bridge"}]})
	w["surfaces"].break_object(Vector2i(6, 0))
	assert_eq(g.height(Vector2i(5, 1)), 0, "받침을 부수면 다리가 내려앉는다")
	var s: Variant = g.surface(Vector2i(5, 0))
	assert_true(s is Dictionary and str(s.get("id", "")) == "water", "내려앉은 자리에 물")

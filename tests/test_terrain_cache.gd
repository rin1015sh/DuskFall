extends "res://tests/test_case.gd"
## 자연 지형 미리 굽기(2026-12-13): res://data/terrain_cache가 지금 계산 코드·맵과 맞는지.
## 실패하면 다시 굽는다: godot --headless --path . -s res://tools/bake_terrain.gd

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const TN := preload("res://scenes/battle/terrain_natural.gd")
const Bake := preload("res://tools/bake_terrain.gd")
const DIR := "res://data/terrain_cache"


func _index() -> Dictionary:
	var v: Variant = JSON.parse_string(FileAccess.get_file_as_string(DIR + "/index.txt"))
	return v if v is Dictionary else {}


func test_baked_terrain_matches_source() -> void:
	var idx := _index()
	assert_false(idx.is_empty(), "index.txt이 있다")
	assert_eq(String(idx.get("src_md5", "")), TN.src_md5(), "terrain_natural.gd가 바뀌었다 — tools/bake_terrain.gd로 다시 굽기")


func test_baked_terrain_covers_natural_maps() -> void:
	var idx := _index()
	var maps: Dictionary = idx.get("maps", {})
	for id: String in Bake.natural_maps(RulesDB):
		assert_true(maps.has(id), "%s 굽기 없음 — tools/bake_terrain.gd" % id)
		if not maps.has(id):
			continue
		var b := WorldBuilder.build(id)
		for n: Node in b["nodes"]:
			own(n)
		var key := TN.key_for(b["world"]["grid"])
		assert_eq(key, String(maps[id]), "%s 높이·벽이 바뀌었다 — tools/bake_terrain.gd로 다시 굽기" % id)
		assert_true(FileAccess.file_exists("%s/%s.bin" % [DIR, key]), "%s 굽기 파일" % id)


func test_cached_terrain_is_read_without_compute() -> void:
	var b := WorldBuilder.build("forest_ford")
	for n: Node in b["nodes"]:
		own(n)
	# 2026-12-20: 이야기·시험 맵이 모두 유적 지형이라 미리 구운 파일이 없다 — 첫 계산이 기억에 넣은 것을 두 번째가 꺼내는지로 본다
	TN._mem.clear()
	TN._mem_order.clear()
	var was: bool = TN.cache_on
	TN.cache_on = true
	var first: RefCounted = TN.new(b["world"]["grid"])
	var nat: RefCounted = TN.new(b["world"]["grid"])
	TN.cache_on = false
	var fresh: RefCounted = TN.new(b["world"]["grid"])
	TN.cache_on = was
	assert_false(first.from_cache, "첫 번째는 계산")
	assert_true(nat.from_cache, "두 번째는 기억에서 읽는다")
	assert_false(fresh.from_cache)
	for k: String in ["_h", "_pos", "_nrm", "_steep", "_ao", "_shadow", "_vals", "_calm", "_sun_max"]:
		assert_eq(hash(nat.get(k)), hash(fresh.get(k)), "구운 것 = 새로 계산한 것: " + k)
	assert_eq(nat.vh.size(), fresh.vh.size(), "비탈 층")

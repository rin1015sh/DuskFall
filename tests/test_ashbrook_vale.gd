extends "res://tests/test_case.gd"
## 잿개울 골짜기(ashbrook_vale) — 스테이지 개별화(2026-12-24)

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const MapCheck := preload("res://scripts/rules/map_check.gd")


## 거미 굴 알방과 감시탑 대지를 잇는 뚜껑 — 위에서는 막혀 있고 굴 쪽에서 연다. 통행소 밑 다리와 갈비뼈 집 앞은 그대로 지난다.
func test_den_opens_a_way_to_the_tower() -> void:
	var m: Dictionary = RulesDB.get_entry("map", "ashbrook_vale")
	var l: Array = m["links"].filter(func(x: Dictionary) -> bool: return x.has("bar"))
	assert_eq(l.size(), 1)
	assert_eq(l[0]["bar"]["end"], "a", "탑 쪽이 막혔다")
	var b := WorldBuilder.build("ashbrook_vale", {"story": {}})
	for n: Node in b.get("nodes", []):
		own(n)
	var g: Node = own(b["world"]["grid"])
	var r: Dictionary = MapCheck.run(g, m)["reached"]
	for c: Vector2i in [Vector2i(91, 23), Vector2i(210, 34), Vector2i(30, 41), Vector2i(71, 80)]:
		assert_true(r.has(c) or r.has(c + Vector2i(1, 0)), "닿는다 %s" % c)

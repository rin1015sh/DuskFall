extends "res://tests/test_case.gd"
## 언덕길(ember_road, 2026-12-18 — 황혼낙하 1막 4절): 잿개울과 서로 이어지고, 매복·물러남·이세른 조건 스폰이 맵에 붙어 있다.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")


func _built(story: Dictionary = {}) -> Dictionary:
	var b := WorldBuilder.build("ember_road", {"story": story})
	for n: Node in b.get("nodes", []):
		own(n)
	own(b["world"]["grid"])
	return b["world"]


func test_maps_link_both_ways() -> void:
	var er: Dictionary = RulesDB.get_entry("map", "ember_road")
	var ab: Dictionary = RulesDB.get_entry("map", "ashbrook_vale")
	var spawn_ids := func(m: Dictionary) -> Array: return m["spawns"].map(func(s: Dictionary) -> String: return str(s["id"]))
	for tr: Dictionary in er["transitions"].filter(func(t: Dictionary) -> bool: return t["to"] == "ashbrook_vale"):
		assert_true(str(tr["spawn"]) in spawn_ids.call(ab), "잿개울에 들어오는 자리")
	for tr: Dictionary in ab["transitions"].filter(func(t: Dictionary) -> bool: return t["to"] == "ember_road"):  # 남쪽은 무너진 감시탑으로(2026-12-20)
		assert_true(str(tr["spawn"]) in spawn_ids.call(er), "언덕길에 들어오는 자리")


func test_ambush_zone_and_sayra_retreat() -> void:
	var w := _built()
	var grid: Node = w["grid"]
	var sayra: Node = null
	for c: Node in grid.creatures():
		if str(c.name) == "sayra":
			sayra = c
	assert_true(sayra != null, "사이라가 놓인다")
	assert_true(sayra.has_meta("retreat"), "HP 절반에서 물러난다(H11)")


func test_isern_only_when_not_recruited() -> void:
	var names := func(w: Dictionary) -> Array: return w["grid"].creatures().map(func(c: Node) -> String: return str(c.name))
	assert_true("isern" in names.call(_built()), "감시탑에서 영입하지 않았으면 마차 터에 있다")
	var story := {"flags": {"isern_recruited": true}, "dialogue_tags": {}, "party": [], "gone": {}}
	assert_false("isern" in names.call(_built(story)), "영입했으면 없다")


## 스테이지 개별화(2026-12-24): 협곡 바닥은 마차 터보다 여덟 단 낮고(2026-12-27), 밧줄·바위 틈·늑대 굴 뒷굴로 이어진다.
func test_gorge_and_burrow_ways() -> void:
	var b := WorldBuilder.build("ember_road", {"story": {}})
	for n: Node in b.get("nodes", []):
		own(n)
	var g: Node = own(b["world"]["grid"])
	assert_eq(g.height(Vector2i(68, 45)), 0, "협곡 바닥")
	assert_eq(g.height(Vector2i(68, 28)), 8, "마차 터")
	var m: Dictionary = RulesDB.get_entry("map", "ember_road")
	var r: Dictionary = preload("res://scripts/rules/map_check.gd").run(g, m)["reached"]
	assert_eq(m["links"].size(), 5)
	for l: Dictionary in m["links"]:
		for k: String in ["a", "b"]:
			var c := Vector2i(int(l[k][0]), int(l[k][1]))
			assert_true([c, c + Vector2i(0, 1), c + Vector2i(1, 0), c + Vector2i(-1, 0)].any(func(q: Vector2i) -> bool: return r.has(q)), "이어진 자리에 닿는다 %s" % c)


## 자연 지형 길(2026-12-27): 벼랑길·높은 돌다리·칼날 능선·바위 비탈이 이어지고, 허공으로는 떨어질 수 없고, 디딜 수 있는 낙차는 8단까지.
func test_cliff_ways() -> void:
	var g: Node = _built()["grid"]
	var m: Dictionary = RulesDB.get_entry("map", "ember_road")
	var spots := {"들머리": Vector2i(6, 75), "벼랑길": Vector2i(46, 73), "협곡 바닥": Vector2i(68, 45), "능선 위": Vector2i(50, 60),
		"바위 섬": Vector2i(80, 58), "칼날 능선": Vector2i(91, 42), "다리 건너": Vector2i(106, 16), "고갯마루": Vector2i(76, 9)}
	for a: String in spots:
		assert_true(_walks(g, spots["들머리"], spots[a], {}), "걸어서 닿는다: " + a)
	# 두 길: 큰 돌다리를 끊어도 섬과 능선으로 돌아 바르탄 쪽에 닿는다
	var cut := {}
	for y in range(14, 19):
		cut[Vector2i(97, y)] = true
	assert_true(_walks(g, spots["들머리"], spots["다리 건너"], cut), "뒷길로도 건넌다")
	for y in range(59, 63):
		cut[Vector2i(66, y)] = true
	assert_true(_walks(g, spots["협곡 바닥"], spots["다리 건너"], cut), "바위 비탈로도 오른다")
	var wr: Array = m["world_rect"]
	var deepest := 0
	var at := Vector2i.ZERO
	for c: Vector2i in g.all_cells():
		if c.x >= int(wr[2]) or g.blocks_movement(c):
			continue
		for d: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
			var n := c + d
			if g.in_bounds(n) and not g.blocks_movement(n) and g.zones(c).size() > 0:
				if g.height(c) - g.height(n) > deepest:
					deepest = g.height(c) - g.height(n)
					at = c
	assert_true(deepest <= 8, "싸움터 낙차 %d단 %s" % [deepest, at])


func _walks(g: Node, from: Vector2i, to: Vector2i, cut: Dictionary) -> bool:
	var seen := {from: true}
	var q: Array[Vector2i] = [from]
	while not q.is_empty():
		var c: Vector2i = q.pop_back()
		if c == to:
			return true
		for dy in range(-1, 2):
			for dx in range(-1, 2):
				var n := c + Vector2i(dx, dy)
				if not seen.has(n) and not cut.has(n) and g.in_bounds(n) and not g.blocks_movement(n) and g.can_step(c, n):
					seen[n] = true
					q.append(n)
	return false

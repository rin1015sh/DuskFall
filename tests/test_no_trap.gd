extends "res://tests/region_case.gd"
## 떨어지거나 뛰어내려 닿은 땅에서 언제나 돌아 나올 수 있다(2026-12-27 — 칼레단 왕궁 앞채에 뛰어내리면 갇히던 것).
## 땅 = 걸어서 이어진 칸 덩어리. 덩어리 사이는 계단·문(links)과 뛰기(두 칸 안, 높이 +1까지, 아래로는 얼마든지)로 잇는다.



func _pockets(m: String) -> Array:
	var w := built(m)
	var g: Node = w["grid"]
	var id := {}  # 칸 → 덩어리
	var groups: Array = []
	var size: Vector2i = Vector2i(int(RulesDB.get_entry("map", m)["size"][0]), int(RulesDB.get_entry("map", m)["size"][1]))
	for y in size.y:
		for x in size.x:
			var c0 := Vector2i(x, y)
			if id.has(c0) or g.blocks_movement(c0):
				continue
			var cells: Array[Vector2i] = [c0]
			id[c0] = groups.size()
			var head := 0
			while head < cells.size():
				var c := cells[head]
				head += 1
				for dy in range(-1, 2):
					for dx in range(-1, 2):
						var n := c + Vector2i(dx, dy)
						if not id.has(n) and g.in_bounds(n) and not g.blocks_movement(n) and g.can_step(c, n):
							id[n] = groups.size()
							cells.append(n)
			groups.append(cells)
	var out: Array = groups.map(func(_c: Array) -> Dictionary: return {})  # 덩어리 → 갈 수 있는 덩어리
	for c: Vector2i in id:
		for dy in range(-2, 3):
			for dx in range(-2, 3):
				var n := c + Vector2i(dx, dy)
				if not id.has(n) or id[n] == id[c] or out[id[c]].has(id[n]):
					continue
				if g.can_step(c, n) or (g.height(n) - g.height(c) <= 1 and g.has_line_of_sight(c, n, true)):  # 걷기·오르기 지점(올라가기만 되는 걸음) 또는 뛰기
					out[id[c]][id[n]] = true
	for l: Dictionary in RulesDB.get_entry("map", m).get("links", []):
		var a := Vector2i(int(l["a"][0]), int(l["a"][1]))
		var b := Vector2i(int(l["b"][0]), int(l["b"][1]))
		for ac: Vector2i in _near(id, a):
			for bc: Vector2i in _near(id, b):
				out[id[ac]][id[bc]] = true
				out[id[bc]][id[ac]] = true
	var home: int = id[g.cell_of(who(w, "fighter"))]
	var seen := {home: true}
	var todo := [home]
	while not todo.is_empty():
		for n: int in out[todo.pop_back()]:
			if not seen.has(n):
				seen[n] = true
				todo.append(n)
	var back := {home: true}
	var grew := true
	while grew:
		grew = false
		for i: int in seen:
			if not back.has(i) and out[i].keys().any(func(n: int) -> bool: return back.has(n)):
				back[i] = true
				grew = true
	return seen.keys().filter(func(i: int) -> bool: return not back.has(i)).map(func(i: int) -> String: return "%s 등 %d칸(높이 %d)" % [groups[i][0], groups[i].size(), g.height(groups[i][0])])


func _near(id: Dictionary, c: Vector2i) -> Array:
	return [c, c + Vector2i(1, 0), c + Vector2i(-1, 0), c + Vector2i(0, 1), c + Vector2i(0, -1)].filter(func(n: Vector2i) -> bool: return id.has(n))


func _check(maps: Array) -> void:
	for m: String in maps:
		var bad := _pockets(m)
		assert_true(bad.is_empty(), "%s: 갇히는 땅 %s" % [m, bad])


func test_way_back_1() -> void:
	_check(["amber_fields", "noonhold", "greyear_warren", "lightless_gaol", "olune_sanctum", "gnomon", "tithe_cells"])


func test_way_back_2() -> void:
	_check(["vartan_swallowed", "calledan", "frozen_ford", "starwreck", "high_pass", "amber_garden", "name_library"])


func test_way_back_3() -> void:
	_check(["vartan_march", "lent_market", "drowned_bells", "charcoal_wood", "old_observatory", "forest_ford", "memory_arena"])


func test_way_back_4() -> void:
	_check(["ashbrook_vale", "house_of_evening", "ember_road", "seventh_gate", "giant_stair", "sunless_trial"])

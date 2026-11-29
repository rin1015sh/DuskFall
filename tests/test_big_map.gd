extends "res://tests/test_case.gd"
## 큰 맵 성능 기반(맵 제작 방식 교체 1단계): 바뀐 칸 기록, 화면 갱신은 바뀐 덩어리만, 길찾기 힙이 옛 방식과 같은 길.

const MapView := preload("res://scenes/battle/map_view.gd")


## 칸 데이터 setter는 바뀐 칸을 남기고, 값이 그대로면 남기지 않는다. take_changes는 비운다.
func test_grid_change_log() -> void:
	var g := make_grid(["....", "...."])
	g.take_changes()
	g.set_height(Vector2i(1, 0), 2)
	g.set_height(Vector2i(2, 0), 0)  # 그대로
	g.set_flag(Vector2i(0, 1), "difficult")
	g.set_flag(Vector2i(0, 1), "difficult")  # 이미 있음
	g.set_base_light(Vector2i(3, 1), 0)
	g.place_object(Vector2i(2, 1), {"id": "barrel"})
	var ch: Dictionary = g.take_changes()
	var C: Dictionary = GridWorldScript.Change
	assert_eq(int(ch.get(Vector2i(1, 0), 0)), int(C["HEIGHT"]))
	assert_false(ch.has(Vector2i(2, 0)), "값이 그대로면 기록 없음")
	assert_eq(int(ch.get(Vector2i(0, 1), 0)), int(C["FLAG"]))
	assert_eq(int(ch.get(Vector2i(3, 1), 0)), int(C["LIGHT"]))
	assert_eq(int(ch.get(Vector2i(2, 1), 0)), int(C["OBJECT"]))
	assert_true(g.take_changes().is_empty(), "take_changes는 비운다")


func _view(g: Node, map: Dictionary = {}) -> Node3D:
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, map)
	return view


## 지형은 CHUNK칸 덩어리로 나뉘고, 칸 하나가 바뀌면 그 덩어리(둘레 1칸이 걸친 덩어리)만 다시 쌓는다.
func test_map_view_rebuilds_only_dirty_chunks() -> void:
	var rows: Array = []
	for y in 20:
		rows.append(".".repeat(40))
	var g := make_grid(rows)
	var view := _view(g)
	var K: int = MapView.CHUNK
	assert_eq(view._chunks.size(), ceili(40.0 / K) * ceili(20.0 / K), "덩어리 수")
	var far: ArrayMesh = view.chunk_mesh("floor", Vector2i(2, 0))
	var near: ArrayMesh = view.chunk_mesh("floor", Vector2i(0, 0))
	g.set_base_light(Vector2i(3, 3), 0)  # 덩어리 (0, 0) 한가운데
	view.refresh()
	assert_true(view.chunk_mesh("floor", Vector2i(0, 0)) != near, "바뀐 덩어리는 다시 쌓는다")
	assert_true(view.chunk_mesh("floor", Vector2i(2, 0)) == far, "먼 덩어리는 그대로")
	# 어둠은 둘레 칸 평균 모서리 색 — 어두워진 칸 모서리가 어둡다
	var arr: Array = view.chunk_mesh("floor", Vector2i(0, 0)).surface_get_arrays(0)
	var dark_seen := false
	for i in arr[Mesh.ARRAY_VERTEX].size():
		var v: Vector3 = arr[Mesh.ARRAY_VERTEX][i]
		if v.is_equal_approx(Vector3(3.5, 0, 3.5)) or (absf(v.x - 4.0) < 0.01 and absf(v.z - 4.0) < 0.01):
			dark_seen = dark_seen or (arr[Mesh.ARRAY_COLOR][i] as Color).r < 0.99
	assert_true(dark_seen, "어두워진 칸 모서리 색")


## 바뀐 것이 없으면 refresh는 아무것도 다시 쌓지 않는다. 표면이 바뀌면 그 칸 판 그물·칸 그림만.
func test_map_view_refresh_incremental_surfaces() -> void:
	var g := make_grid([".....", ".....", "....."])
	var surfaces: Node = make_surfaces(g)
	var view := _view(g)
	var floor0: ArrayMesh = view.chunk_mesh("floor")
	view.refresh()
	assert_true(view.chunk_mesh("floor") == floor0, "바뀐 것 없음 — 그대로")
	surfaces.place_surface([Vector2i(2, 1)], "water", {"turns": -1})
	view.refresh()
	assert_true(view.chunk_mesh("floor") == floor0, "표면은 바닥 그물을 다시 쌓지 않는다")
	assert_eq(view.chunk_mesh("water").surface_get_arrays(0)[Mesh.ARRAY_VERTEX].size(), 9 * 4, "물 칸 + 둘레 8칸")
	assert_eq(view._surf_img.get_pixel(2, 1).b8, 1, "물 칸 팔레트 1")
	g.set_surface(Vector2i(2, 1), null)
	view.refresh()
	assert_eq(view.chunk_mesh("water").get_surface_count(), 0, "물이 사라지면 판 그물도 빈다")
	assert_eq(view._surf_img.get_pixel(2, 1).b8, 0)


## 물체 사전을 그 자리에서 고쳐도(상자 열림 art) 그림이 바뀐다.
func test_map_view_object_art_in_place() -> void:
	var g := make_grid(["...."])
	g.place_object(Vector2i(1, 0), {"id": "chest", "art": "barrel.intact"})
	var view := _view(g)
	var first: Node = view._surf_nodes[Vector2i(1, 0)][0]
	g.object_at(Vector2i(1, 0))["art"] = "barrel.broken"
	view.refresh()
	assert_true(view._surf_nodes[Vector2i(1, 0)][0] != first, "다시 만든 그림")
	g.remove_object(Vector2i(1, 0))
	view.refresh()
	assert_false(view._surf_nodes.has(Vector2i(1, 0)), "물체가 없어지면 그림도")


## 들고 다니는 광원이 움직이면 그 둘레 빛만 다시 잰다.
func test_map_view_moving_light() -> void:
	var rows: Array = []
	for y in 12:
		rows.append(".".repeat(12))
	var g := make_grid(rows)
	for c: Vector2i in g.all_cells():
		g.set_base_light(c, 0)
	var cr := make_creature({"name": "a"})
	g.place(cr, Vector2i(2, 2))
	g.light_sources.append({"id": "carried_a", "cell": Vector2i(2, 2), "creature": cr, "bright": 2, "dim": 1})
	var view := _view(g)
	assert_eq(int(view._light_lv[view._ci(Vector2i(2, 2))]), 2, "광원 칸 밝음")
	g.move_creature(cr, Vector2i(9, 9))
	view.refresh()
	assert_eq(int(view._light_lv[view._ci(Vector2i(2, 2))]), 0, "떠난 자리는 어둠")
	assert_eq(int(view._light_lv[view._ci(Vector2i(9, 9))]), 2, "새 자리는 밝음")
	for c: Vector2i in g.all_cells():
		assert_eq(int(view._light_lv[view._ci(c)]), g.light_at(c), "캐시 = 규칙 빛 %s" % str(c))


## 길찾기 힙: 옛 방식(열린 사전을 매번 훑어 가장 싼 칸, 같으면 먼저 넣은 칸)과 같은 길·비용.
func test_find_path_heap_matches_scan() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 7
	for trial in 40:
		var rows: Array = []
		for y in 14:
			var line := ""
			for x in 18:
				var r := rng.randf()
				line += "#" if r < 0.18 else ("1" if r < 0.26 else ".")
			rows.append(line)
		var g := make_grid(rows)
		if rng.randf() < 0.5:
			for k in 10:
				g.set_flag(Vector2i(rng.randi_range(0, 17), rng.randi_range(0, 13)), "difficult")
		var cr := make_creature({"name": "m"})
		var start := Vector2i(rng.randi_range(0, 16), rng.randi_range(0, 12))
		var sz := 2 if trial % 4 == 1 else 1
		for c: Vector2i in GridWorldScript.footprint(start, sz):
			g.set_flag(c, "wall", false)
		g.place(cr, start, sz)
		# 길을 막는 다른 생물(몇은 무시 목록)
		var ignore: Array = []
		for k in 4:
			var o := make_creature({"name": "o%d" % k})
			var oc := Vector2i(rng.randi_range(0, 17), rng.randi_range(0, 13))
			if g.creature_at(oc) == null:
				g.place(o, oc)
				if k == 0:
					ignore.append(o)
		var to := Vector2i(rng.randi_range(0, 17), rng.randi_range(0, 13))
		var pen := {}
		for k in 6:
			pen[Vector2i(rng.randi_range(0, 17), rng.randi_range(0, 13))] = rng.randi_range(1, 20)
		var max_cost := -1 if trial % 3 == 0 else rng.randi_range(10, 80)
		assert_eq(g.find_path(cr, to, max_cost, ignore, pen), _scan_path(g, cr, to, max_cost, pen, ignore), "시도 %d" % trial)


## 옛 길찾기(비교 기준)
func _scan_path(g: Node, mover: Node, to: Vector2i, max_cost: int, penalty: Dictionary, ignore: Array = []) -> Dictionary:
	var start: Vector2i = g.cell_of(mover)
	var sz: int = g.size_of(mover)
	if start == to:
		return {"path": [], "cost": 0}
	var open := {start: 0}
	var came := {}
	var gg := {start: 0}
	var wg := {start: 0}
	while not open.is_empty():
		var cur: Vector2i = Vector2i.ZERO
		var best := 1 << 30
		for c: Vector2i in open.keys():
			if open[c] < best:
				best = open[c]
				cur = c
		if cur == to:
			var path: Array[Vector2i] = []
			var c := cur
			while c != start:
				path.push_front(c)
				c = came[c]
			return {"path": path, "cost": gg[to]}
		open.erase(cur)
		for d: Vector2i in g.DIRS_8:
			var nxt := cur + d
			if not g.can_step_sized(cur, nxt, sz, mover, ignore):
				continue
			var cost: int = gg[cur]
			for c: Vector2i in g.footprint(nxt, sz):
				cost = maxi(cost, int(gg[cur]) + int(g.step_cost(c - d, c, mover)))
			if max_cost >= 0 and cost > max_cost:
				continue
			var wcost: int = int(wg[cur]) + (cost - int(gg[cur])) + int(penalty.get(nxt, 0))
			if not wg.has(nxt) or wcost < int(wg[nxt]):
				gg[nxt] = cost
				wg[nxt] = wcost
				came[nxt] = cur
				open[nxt] = wcost + g.distance(nxt, to)
	return {}


## 자연 지형 빠른 길(고요한 칸·해 쪽 상자 그림자 0)은 계산한 것과 똑같은 그물을 만든다.
func test_natural_fast_path_is_exact() -> void:
	const TN := preload("res://scenes/battle/terrain_natural.gd")
	var rows: Array = []
	for y in 30:
		var line := ""
		for x in 36:
			var h := 0
			if x > 26 and y < 8:
				h = 3
			elif x > 6 and x < 10 and y > 21:
				h = 1
			line += "#" if (x == 0 or y == 0 or x == 35 or y == 29 or (x == 4 and y > 24)) else str(h)
		rows.append(line)
	var g := make_grid(rows)
	TN.fast = false
	var slow: RefCounted = TN.new(g)
	TN.fast = true
	var fast: RefCounted = TN.new(g)
	assert_true(fast._calm.count(1) > 20, "고요한 칸이 있다")
	for k in ["_h", "_pos", "_nrm", "_steep", "_ao", "_shadow", "_valid"]:
		assert_eq(fast.get(k), slow.get(k), "같은 %s" % k)


## 걸어서 닿는 칸 = find_path(-1)이 길을 찾는 칸(AI 다가가기가 닿지 않는 목표를 미리 거른다).
func test_reachable_matches_find_path() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 11
	for trial in 12:
		var rows: Array = []
		for y in 12:
			var line := ""
			for x in 14:
				var r := rng.randf()
				line += "#" if r < 0.25 else ("2" if r < 0.33 else ".")
			rows.append(line)
		var g := make_grid(rows)
		var cr := make_creature({"name": "m"})
		var start := Vector2i(rng.randi_range(0, 12), rng.randi_range(0, 10))
		var sz := 2 if trial % 3 == 2 else 1
		for c: Vector2i in GridWorldScript.footprint(start, sz):
			g.set_flag(c, "wall", false)
		g.place(cr, start, sz)
		var o := make_creature({"name": "o"})
		var oc := Vector2i(rng.randi_range(0, 13), rng.randi_range(0, 11))
		if g.creature_at(oc) == null and not g.blocks_movement(oc):
			g.place(o, oc)
		var reach: Dictionary = g.reachable_from(cr, [])
		for c: Vector2i in g.all_cells():
			if c == start:
				continue
			assert_eq(reach.has(c), not g.find_path(cr, c, -1, []).is_empty(), "시도 %d 칸 %s" % [trial, str(c)])

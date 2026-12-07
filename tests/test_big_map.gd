extends "res://tests/test_case.gd"
## 큰 맵 성능 기반(맵 제작 방식 교체 1단계): 바뀐 칸 기록, 화면 갱신은 바뀐 덩어리만, 길찾기 힙이 옛 방식과 같은 길.

const Kit3D := preload("res://scenes/kit/kit3d.gd")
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
	g.set_height(Vector2i(3, 3), 1)  # 덩어리 (0, 0) 한가운데 — 모양이 바뀜
	view.refresh()
	assert_true(view.chunk_mesh("floor", Vector2i(0, 0)) != near, "바뀐 덩어리는 다시 쌓는다")
	assert_true(view.chunk_mesh("floor", Vector2i(2, 0)) == far, "먼 덩어리는 그대로")


## 빛만 바뀌면(횃불이 움직임) 지형 그물은 그대로, 칸 어둠 그림(셰이더가 곱함)만 고친다 — 렉 줄이기 2026-12-07.
func test_map_view_light_change_keeps_mesh() -> void:
	var rows: Array = []
	for y in 20:
		rows.append(".".repeat(40))
	var g := make_grid(rows)
	var view := _view(g)
	var near: ArrayMesh = view.chunk_mesh("floor", Vector2i(0, 0))
	var lit0: float = view._dark_img.get_pixel(3, 3).r
	g.set_base_light(Vector2i(3, 3), 0)
	view.refresh()
	assert_true(view.chunk_mesh("floor", Vector2i(0, 0)) == near, "빛만 바뀌면 그물은 그대로")
	assert_true(view._dark_img.get_pixel(3, 3).r < lit0 - 0.1, "어두워진 칸 어둠 그림")
	assert_near(view._dark_img.get_pixel(10, 10).r, lit0, 0.01, "다른 칸은 그대로")
	# 그물 정점 색에는 어둠이 없다(셰이더가 곱하니 두 번 어두워지지 않게)
	var arr: Array = near.surface_get_arrays(0)
	for i in arr[Mesh.ARRAY_VERTEX].size():
		var v: Vector3 = arr[Mesh.ARRAY_VERTEX][i]
		if absf(v.x - 4.0) < 0.01 and absf(v.z - 4.0) < 0.01:
			assert_near((arr[Mesh.ARRAY_COLOR][i] as Color).r, 1.0, 0.01, "정점 색에 어둠 없음")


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


## 빛 지도는 바뀐 곳만 고친다(광원 기여를 기억 — 렉 줄이기 2026-12-07): 광원이 움직이고 문이 열린 뒤에도 처음부터 다시 그린 것과 같다.
func test_lighting_incremental_matches_full() -> void:
	var rows: Array = []
	for y in 14:
		rows.append(".".repeat(16))
	var g := make_grid(rows)
	for c: Vector2i in g.all_cells():
		g.set_base_light(c, 0)
	for y in range(0, 10):
		g.set_flag(Vector2i(8, y), "wall")
	var cr := make_creature({"name": "a"})
	g.place(cr, Vector2i(2, 2))
	g.light_sources.append({"id": "carried_a", "cell": Vector2i(2, 2), "creature": cr, "bright": 2, "dim": 1})
	g.light_sources.append({"id": "camp_fire", "cell": Vector2i(12, 4), "bright": 3, "dim": 2})
	var old_dots: float = MapView.art_dots
	var old_cast: float = Kit3D.cast_strength
	MapView.art_dots = 1.0
	var view := _view(g)
	g.set_flag(Vector2i(8, 9), "wall", false)  # 벽이 열림 — 시야선이 바뀐다(처음부터)
	view.refresh()
	for to: Vector2i in [Vector2i(3, 3), Vector2i(6, 8), Vector2i(7, 12), Vector2i(9, 9), Vector2i(11, 5)]:
		g.move_creature(cr, to)  # 광원만 움직임(바뀐 네모만)
		view.refresh()
	var glow: PackedByteArray = view._l_glow.get_data()
	var info: PackedByteArray = view._l_info.get_data()
	view._build_lighting({}, true)
	MapView.art_dots = old_dots
	Kit3D.cast_strength = old_cast  # build가 바꾼 정적 값(다른 테스트에 새지 않게)
	assert_true(glow == view._l_glow.get_data(), "광원 빛 = 처음부터 그린 것")
	assert_true(info == view._l_info.get_data(), "빛 단계 = 처음부터 그린 것")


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


## 한 번의 다익스트라(path_costs — AI 다가가기·높은 곳·물러서기)가 칸마다 find_path를 돌린 것과 같은 비용·닿음(렉 줄이기 2026-12-07).
func test_path_costs_match_find_path() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 11
	for trial in 12:
		var rows: Array = []
		for y in 12:
			var line := ""
			for x in 14:
				var r := rng.randf()
				line += "#" if r < 0.18 else ("1" if r < 0.24 else ("3" if r < 0.27 else "."))
			rows.append(line)
		var g := make_grid(rows)
		for k in 8:
			g.set_flag(Vector2i(rng.randi_range(0, 13), rng.randi_range(0, 11)), "difficult")
		var cr := make_creature({"name": "m"})
		var start := Vector2i(rng.randi_range(0, 13), rng.randi_range(0, 11))
		g.set_flag(start, "wall", false)
		g.place(cr, start)
		var budget := -1 if trial % 2 == 0 else 6
		var pc: Dictionary = g.path_costs(cr, [], {}, budget)
		for c: Vector2i in g.all_cells():
			if c == start:
				continue
			var p: Dictionary = g.find_path(cr, c, budget)
			assert_eq(pc["g"].has(c), not p.is_empty(), "닿음 같음 %s (시험 %d)" % [str(c), trial])
			if not p.is_empty() and pc["g"].has(c):
				assert_eq(int(pc["g"][c]), int(p["cost"]), "비용 같음 %s" % str(c))
				var q: Dictionary = g.path_to(pc, c)
				assert_eq(q["path"].size() > 0 and q["path"][-1] == c, true, "길 끝 = 목표")
		# 목표만 찾고 멈춰도 그 목표 비용은 같다
		var goal := {}
		for c: Vector2i in pc["g"].keys().slice(0, 3):
			goal[c] = true
		var part: Dictionary = g.path_costs(cr, [], {}, budget, goal)
		for c: Vector2i in goal:
			assert_eq(int(part["g"][c]), int(pc["g"][c]), "목표에서 멈춰도 비용 같음")


## 1칸 생물 빠른 길찾기(_find_path_1)는 일반 판과 길·비용이 똑같다(렉 줄이기 3차 — 같은 비용 길이 여럿이어도 같은 길).
func test_fast_find_path_matches_slow() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 23
	for trial in 10:
		var rows: Array = []
		for y in 12:
			var line := ""
			for x in 15:
				var r := rng.randf()
				line += "#" if r < 0.16 else ("1" if r < 0.24 else ("3" if r < 0.27 else "."))
			rows.append(line)
		var g := make_grid(rows)
		for k in 8:
			g.set_flag(Vector2i(rng.randi_range(0, 14), rng.randi_range(0, 11)), "difficult")
		var cr := make_creature({"name": "m"})
		var start := Vector2i(rng.randi_range(0, 14), rng.randi_range(0, 11))
		g.set_flag(start, "wall", false)
		g.place(cr, start)
		var others: Array = []
		for k in 3:
			var o := make_creature({"name": "o%d" % k})
			var oc := Vector2i(rng.randi_range(0, 14), rng.randi_range(0, 11))
			if oc != start and g.creature_at(oc) == null:
				g.place(o, oc)
				others.append(o)
		var ignore: Array = others.slice(0, 1) if trial % 3 == 0 else []
		var pen := {}
		if trial % 2 == 1:
			for k in 10:
				pen[Vector2i(rng.randi_range(0, 14), rng.randi_range(0, 11))] = rng.randi_range(1, 4)
		var budget := -1 if trial % 4 < 2 else 7
		for c: Vector2i in g.all_cells():
			g.slow_paths = true
			var a: Dictionary = g.find_path(cr, c, budget, ignore, pen)
			g.slow_paths = false
			var b: Dictionary = g.find_path(cr, c, budget, ignore, pen)
			assert_eq(str(b), str(a), "빠른 길 = 일반 길 %s (시험 %d)" % [str(c), trial])


## 걸음 기억(can_step·_step_cost 칸별 기억)은 칸이 바뀌어도 기억 없이 잰 것과 같다(렉 줄이기 2026-12-07).
func test_step_cache_matches_raw() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 5
	var g := make_grid(["..........", "...1......", "....3.....", "..........", ".........."])
	var surfaces: Node = make_surfaces(g)
	for round in 30:
		var c := Vector2i(rng.randi_range(0, 9), rng.randi_range(0, 4))
		match round % 5:
			0: g.set_flag(c, "wall", rng.randf() < 0.5)
			1: g.set_height(c, rng.randi_range(0, 3))
			2: g.set_flag(c, "difficult", rng.randf() < 0.5)
			3: surfaces.place_surface([c], "water" if rng.randf() < 0.5 else "grease", {"turns": -1})
			4: g.place_object(c, {"id": "crate", "blocks_movement": true}) if rng.randf() < 0.5 else g.remove_object(c)
		for a: Vector2i in g.all_cells():
			for d: Vector2i in g.DIRS_8:
				var b := a + d
				assert_eq(g.can_step(a, b), g._can_step_raw(a, b), "걸음 %s→%s (회 %d)" % [str(a), str(b), round])
				if g.in_bounds(b):
					var raw: int = 2 if g.is_difficult(b) else 1
					if g.surface_id(b) != "":
						raw = maxi(raw, int(RulesDB.get_entry("surface", g.surface_id(b)).get("move_cost", 0)))
					var dh: int = g.height(b) - g.height(a)
					raw += dh if dh >= 2 else 0
					assert_eq(g._step_cost(a, b, false), raw, "비용 %s→%s" % [str(a), str(b)])
		# 맵 전체를 한꺼번에 다시 채워도(warm_steps — 맵 로딩 때) 칸마다 잰 것과 같다
		if round % 6 == 5:
			g._step_v.fill(0)
			g.set_flag(Vector2i(rng.randi_range(0, 9), rng.randi_range(0, 4)), "climb", rng.randf() < 0.5)
			g.warm_steps()
			for a: Vector2i in g.all_cells():
				for d: Vector2i in g.DIRS_8:
					assert_eq(g.can_step(a, a + d), g._can_step_raw(a, a + d), "한꺼번에 채운 걸음 %s→%s (회 %d)" % [str(a), str(a + d), round])

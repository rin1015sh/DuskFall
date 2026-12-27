extends "res://tests/test_case.gd"
## 맵 굽기(scripts/rules/map_shapes.gd — 맵 제작 방식 2단계): 글자 지도 맵은 옛 읽기와 같은 칸, 도형 층(region·path·river·wall·scatter)의 약속.

const MapShapes := preload("res://scripts/rules/map_shapes.gd")
const MapStamps := preload("res://scripts/rules/map_stamps.gd")
const MapLoader := preload("res://scripts/rules/map_loader.gd")
const MapCheck := preload("res://scripts/rules/map_check.gd")


func _db() -> Node:
	return tree.root.get_node("RulesDB")


## 지금 맵들: 굽기 경로의 칸(높이·재질·플래그·빛·표면·바닥 그림)이 옛 읽기(글자 지도 + 범례 + 도장)와 같다.
func test_rows_maps_bake_like_old_loader() -> void:
	for mid: String in _db().ids("map"):
		var map: Dictionary = _db().get_entry("map", mid)
		if not map.has("rows"):
			continue
		var t: Dictionary = MapShapes.bake(map)
		var rows: Array = map["rows"]
		var old := make_grid(rows.map(func(_r: String) -> String: return ".".repeat(String(rows[0]).length())))
		old.setup(String(rows[0]).length(), rows.size(), "stone", 2)
		var legend: Dictionary = map["legend"]
		var surf := {}
		for y in rows.size():
			for x in String(rows[y]).length():
				var l: Dictionary = legend.get(String(rows[y])[x], {})
				var c := Vector2i(x, y)
				if l.has("material"):
					old.set_material(c, l["material"])
				if l.has("height"):
					old.set_height(c, l["height"])
				for f: String in l.get("flags", []):
					old.set_flag(c, f)
				if l.has("surface"):
					surf[y * int(t["w"]) + x] = l["surface"]
		MapStamps.apply(old, map)
		var stamp_cells := MapStamps.cells(map)
		var floors: Dictionary = map.get("art", {}).get("floors", {})
		var bad := 0
		for c: Vector2i in old.all_cells():
			var i: int = c.y * int(t["w"]) + c.x  # 집 도면이 있으면 표가 글자 지도보다 넓다
			var fl: Array = []
			for f: String in t["flags"].get(i, {}):
				fl.append(f)
			var ofl: Array = old._flags[old._i(c)].keys()
			fl.sort()
			ofl.sort()
			var ofloor: String = String(floors.get(String(rows[c.y])[c.x], ""))
			if stamp_cells.has(c) and (stamp_cells[c] as Dictionary).has("floor"):
				ofloor = stamp_cells[c]["floor"]
			if t["height"][i] != old.height(c) or t["material"][i] != old.material(c) or fl != ofl or t["floor"][i] != ofloor \
					or int(t["light"].get(i, 2)) != old.base_light(c) or String(t["surface"].get(i, "")) != String(surf.get(i, "")):
				bad += 1
		assert_eq(bad, 0, "%s 칸이 옛 읽기와 같다" % mid)


## 같은 맵·같은 seed면 같은 표, seed가 다르면 흔들린 외곽선이 달라진다.
func test_bake_deterministic() -> void:
	var map := _shape_map([{"type": "region", "points": [[5, 5], [25, 5], [25, 20], [5, 20]], "height": 2, "wobble": 2.0}])
	var a: Dictionary = MapShapes._bake(map, {})
	var b: Dictionary = MapShapes._bake(map.duplicate(true), {})
	assert_eq(a["height"], b["height"], "같은 seed → 같은 높이")
	map["seed"] = 99
	var c: Dictionary = MapShapes._bake(map, {})
	assert_true(c["height"] != a["height"], "다른 seed → 다른 외곽선")


## region edge slope: 안은 그 높이, 바깥 비탈 띠는 이웃끼리 높이 차 1 이하(걸어서 오른다). cliff는 끊긴다.
func test_region_slope_and_cliff() -> void:
	var t: Dictionary = MapShapes._bake(_shape_map([{"type": "region", "points": [[12, 10], [28, 10], [28, 20], [12, 20]], "height": 4, "wobble": 1.0}]), {})
	assert_eq(t["height"][MapShapes.idx(t, Vector2i(20, 15))], 4, "안 = 4")
	assert_eq(_max_step(t), 1, "비탈: 이웃 칸 높이 차 ≤ 1")
	var t2: Dictionary = MapShapes._bake(_shape_map([{"type": "region", "points": [[12, 10], [28, 10], [28, 20], [12, 20]], "height": 4, "edge": "cliff",
		"climb": [[12, 15]]}]), {})
	assert_eq(_max_step(t2), 4, "절벽: 끊긴다")
	assert_true(MapShapes.has_flag(t2, MapShapes.idx(t2, Vector2i(12, 15)), "climb"), "오르기 지점")
	var t3: Dictionary = MapShapes._bake(_shape_map([{"type": "region", "points": [[12, 10], [28, 10], [28, 20], [12, 20]], "height": 4, "run": 2}]), {})
	var band := 0
	var band3 := 0
	for i in t3["height"].size():
		band += 1 if t3["height"][i] > 0 and t3["height"][i] < 4 else 0
	for i in t["height"].size():
		band3 += 1 if t["height"][i] > 0 and t["height"][i] < 4 else 0
	assert_true(band > band3, "run 2 = 더 넓고 완만한 비탈")


## path grade: 언덕을 지나는 길 가운데 줄은 칸마다 높이 차 1 이하, 벽을 지운다.
func test_path_grades_over_hill() -> void:
	var layers := [
		{"type": "region", "points": [[15, 0], [25, 0], [25, 30], [15, 30]], "height": 5, "edge": "cliff"},
		{"type": "wall", "points": [[10, 0], [10, 30]]},
		{"type": "path", "points": [[2, 15], [20, 14], [38, 15]], "width": 3, "material": "earth"}]
	var t: Dictionary = MapShapes._bake(_shape_map(layers), {})
	# 길 칸(earth)끼리 맞닿으면 높이 차 ≤ 1, 가운데 줄(y 14)은 끝에서 끝까지 이어진 길
	var w: int = t["w"]
	for i in t["height"].size():
		if t["material"][i] != "earth":
			continue
		assert_false(MapShapes.has_flag(t, i, "wall"), "길은 벽을 지운다(%d)" % i)
		for j: int in [i + 1, i + w]:
			if j < t["height"].size() and t["material"][j] == "earth" and (j != i + 1 or (i + 1) % w != 0):
				assert_true(absi(t["height"][i] - t["height"][j]) <= 1, "길 높이 차 ≤ 1 (%d, %d)" % [i % w, i / w])
	for x in range(2, 38):
		assert_eq(t["material"][MapShapes.idx(t, Vector2i(x, 14))], "earth", "가운데 줄 길(%d)" % x)
	assert_true(t["height"][MapShapes.idx(t, Vector2i(20, 14))] >= 4, "언덕을 넘는다(채우기·깎기 평균)")
	assert_eq(t["height"][MapShapes.idx(t, Vector2i(20, 25))], 5, "길 밖 언덕은 그대로")


## river: 물 표면·둑 재질·너비가 시작 → 끝으로 넓어진다. 길(surface "")이 건너면 여울(물 없음).
func test_river_and_ford() -> void:
	var layers := [
		{"type": "river", "points": [[0, 10], [40, 10]], "width": [2, 6], "bank": "earth"},
		{"type": "path", "points": [[20, 0], [20, 29]], "width": 2, "surface": ""}]
	var t: Dictionary = MapShapes._bake(_shape_map(layers), {})
	var wet_l := 0
	var wet_r := 0
	for y in 30:
		wet_l += 1 if t["surface"].has(MapShapes.idx(t, Vector2i(3, y))) else 0
		wet_r += 1 if t["surface"].has(MapShapes.idx(t, Vector2i(37, y))) else 0
	assert_true(wet_r > wet_l and wet_l >= 1, "아래로 갈수록 넓다(%d → %d)" % [wet_l, wet_r])
	assert_eq(String(t["surface"].get(MapShapes.idx(t, Vector2i(3, 10)), "")), "water")
	assert_false(t["surface"].has(MapShapes.idx(t, Vector2i(20, 10))), "여울")
	var bank := false
	for y in 30:
		bank = bank or (t["material"][MapShapes.idx(t, Vector2i(37, y))] == "earth" and not t["surface"].has(MapShapes.idx(t, Vector2i(37, y))))
	assert_true(bank, "둑 재질")


## wall breaks: 틈이 생기고(0이면 없음) 같은 seed면 같은 자리.
func test_wall_breaks() -> void:
	var full: Dictionary = MapShapes._bake(_shape_map([{"type": "wall", "points": [[2, 5], [37, 5]]}]), {})
	var broken: Dictionary = MapShapes._bake(_shape_map([{"type": "wall", "points": [[2, 5], [37, 5]], "breaks": 0.4}]), {})
	var nf := 0
	var nb := 0
	for x in range(2, 38):
		nf += 1 if MapShapes.has_flag(full, MapShapes.idx(full, Vector2i(x, 5)), "wall") else 0
		nb += 1 if MapShapes.has_flag(broken, MapShapes.idx(broken, Vector2i(x, 5)), "wall") else 0
	assert_eq(nf, 36, "틈 없는 담")
	assert_true(nb < 36 and nb > 10, "무너진 틈(%d칸 남음)" % nb)


## wall out: 닫힌 고리는 바깥으로 한 줄 더(안쪽은 그대로), 바깥 모서리도 채움, 틈은 두 줄에 같이.
func test_wall_out_thick() -> void:
	for pts: Array in [[[5, 5], [20, 5], [20, 15], [5, 15], [5, 5]], [[5, 5], [5, 15], [20, 15], [20, 5], [5, 5]]]:
		var t: Dictionary = MapShapes._bake(_shape_map([{"type": "wall", "points": pts, "out": 1}]), {})
		var wl := func(x: int, y: int) -> bool: return MapShapes.has_flag(t, MapShapes.idx(t, Vector2i(x, y)), "wall")
		assert_true(wl.call(10, 5) and wl.call(10, 4), "위 담 두 줄(바깥 = 위)")
		assert_false(wl.call(10, 6), "안쪽은 그대로")
		assert_true(wl.call(21, 10) and wl.call(10, 16) and wl.call(4, 10), "오른쪽·아래·왼쪽도 바깥")
		assert_true(wl.call(4, 4) and wl.call(21, 16), "바깥 모서리")
	var b: Dictionary = MapShapes._bake(_shape_map([{"type": "wall", "points": [[2, 5], [37, 5]], "breaks": 0.4, "out": 1}]), {})
	for x in range(2, 38):
		assert_eq(MapShapes.has_flag(b, MapShapes.idx(b, Vector2i(x, 5)), "wall"), MapShapes.has_flag(b, MapShapes.idx(b, Vector2i(x, 6)), "wall"), "틈이 두 줄에 같이(x %d)" % x)


## scatter: 벽·물·길에는 놓지 않고, min_gap 간격, block이면 막힘. 뒤의 길이 앞 소품을 치운다.
func test_scatter_rules() -> void:
	var layers := [
		{"type": "river", "points": [[0, 20], [40, 20]], "width": 3},
		{"type": "scatter", "props": [["tree_pine", 1, "a"]], "density": 0.9, "min_gap": 2, "block": true},
		{"type": "path", "points": [[20, 0], [20, 15]], "width": 3, "material": "earth"}]
	var map := _shape_map(layers)
	map["spawns"] = [{"id": "fighter", "cell": [5, 5]}]
	var t: Dictionary = MapShapes._bake(map, {})
	var cells: Array[Vector2i] = []
	for p: Dictionary in t["props"]:
		var c := Vector2i(int(p["at"][0]), int(p["at"][1]))
		var i := MapShapes.idx(t, c)
		assert_false(t["surface"].has(i), "물 위에 없음 %s" % str(c))
		assert_true(MapShapes.has_flag(t, i, "impassable"), "block = 막힘")
		assert_false(t["material"][i] == "earth", "길 위 소품은 치움 %s" % str(c))
		assert_false(c == Vector2i(5, 5), "생물 자리 비움")
		for q in cells:
			assert_true(maxi(absi(q.x - c.x), absi(q.y - c.y)) >= 2, "간격 %s %s" % [str(q), str(c)])
		cells.append(c)
	assert_true(cells.size() > 20, "숲이 생긴다(%d)" % cells.size())


## 막지 않는 scatter 소품은 그림 표시 scatter = true(유적 맵 디테일 위계가 넓은 바닥에서 솎는다 — 2026-12-20), 막는 소품엔 없다.
func test_scatter_marks_ground_detail() -> void:
	var layers := [
		{"type": "scatter", "props": [["grass_tall", 1, "a"]], "density": 0.9, "min_gap": 1, "block": false},
		{"type": "scatter", "props": [["tree_pine", 1, "a"]], "density": 0.5, "min_gap": 3, "block": true}]
	var t: Dictionary = MapShapes._bake(_shape_map(layers), {})
	var soft := 0
	var hard := 0
	for p: Dictionary in t["props"]:
		if String(p["id"]) == "grass_tall":
			assert_true(bool(p.get("scatter", false)), "잔풀 = 표시")
			soft += 1
		else:
			assert_false(p.has("scatter"), "막는 나무 = 표시 없음")
			hard += 1
	assert_true(soft > 0 and hard > 0, "둘 다 놓임 %d %d" % [soft, hard])


## 시범 맵 forest_ford: 격자로 읽히고, 시작 자리에서 모든 생물·구역에 걸어서 닿는다(고원은 오르기 지점으로).
func test_forest_ford_reachable() -> void:
	var map: Dictionary = _db().get_entry("map", "forest_ford")
	assert_false(map.is_empty(), "시범 맵")
	var g: Node = own(GridWorldScript.new())
	var s := make_surfaces(g)
	MapLoader.load_into(g, s, map)
	assert_eq(g.size, Vector2i(64, 52))
	var r: Dictionary = MapCheck.run(g, map)
	assert_eq(r["unreached"], [], "닿지 않는 곳 없음")
	assert_true(g.zones(Vector2i(50, 10)).has("hill"), "다각형 전투 구역")
	assert_eq(g.height(Vector2i(49, 10)), 4, "고원 높이")
	assert_true(g.surface_id(Vector2i(55, 34)) == "water" or g.surface_id(Vector2i(55, 35)) == "water", "강")


func _shape_map(layers: Array) -> Dictionary:
	return {"id": "t", "size": [40, 30], "seed": 3, "layers": [{"type": "fill", "material": "grass", "height": 0}] + layers}


func _max_step(t: Dictionary) -> int:
	var m := 0
	for y in int(t["h"]):
		for x in int(t["w"]) - 1:
			m = maxi(m, absi(t["height"][y * int(t["w"]) + x] - t["height"][y * int(t["w"]) + x + 1]))
	for y in int(t["h"]) - 1:
		for x in int(t["w"]):
			m = maxi(m, absi(t["height"][y * int(t["w"]) + x] - t["height"][(y + 1) * int(t["w"]) + x]))
	return m


## 3단계 시범 지역 ashbrook_vale: 모두 걸어서 닿고, 강 깊은 물길은 다리·통나무·여울 말고는 막히고, 전투 구역마다 적이 있고 대화가 있다.
func test_ashbrook_vale_region() -> void:
	var map: Dictionary = _db().get_entry("map", "ashbrook_vale")
	assert_false(map.is_empty(), "시범 지역")
	var g: Node = own(GridWorldScript.new())
	var s := make_surfaces(g)
	MapLoader.load_into(g, s, map)
	assert_eq(g.size, Vector2i(254, 140), "본 지역 160×140 + 떼어 둔 층 구역 + 빨간 문 집")
	assert_eq(Array(map["world_rect"]).map(func(v: Variant) -> int: return int(v)), [0, 0, 160, 140])
	var r: Dictionary = MapCheck.run(g, map)
	assert_eq(r["unreached"], [], "닿지 않는 곳 없음")
	assert_eq(r["big_blocked"], [], "2×2 생물도 구역마다 간다")
	# 깊은 물길: 강 가운데는 막히고, 다리(71, 79)·통나무(29, 72)·여울 칸은 지나간다
	assert_true(g.blocks_movement(Vector2i(50, 77)) or g.surface_id(Vector2i(50, 77)) != "deep_water", "깊은 물길")
	var deep := 0
	for x in range(40, 60):
		for y in range(70, 84):
			if g.surface_id(Vector2i(x, y)) == "deep_water":
				deep += 1
				assert_true(g.blocks_movement(Vector2i(x, y)), "깊은 물은 막힘 %d,%d" % [x, y])
	assert_true(deep > 20, "깊은 물길이 있다(%d)" % deep)
	assert_false(g.blocks_movement(Vector2i(71, 79)), "다리")
	assert_false(g.blocks_movement(Vector2i(29, 72)), "통나무 다리")
	# 구역마다 적대 생물, 통행소 대화
	var zones := {}
	for sp: Dictionary in map["spawns"]:
		if sp.has("monster"):
			for z: String in g.zones(Vector2i(int(sp["cell"][0]), int(sp["cell"][1]))):
				zones[z] = true
	for z: Dictionary in map["zones"]:
		if z["id"] != "hawk_rock":  # 싸움 없는 볼거리(매바위 고원 2026-12-27)
			assert_true(zones.has(z["id"]), "구역 %s에 적" % z["id"])
	assert_false(_db().get_entry("dialogue", "bandit_toll").is_empty(), "통행소 대화")
	# 맵 전면 개편(2026-12-19): 높이 0~16 — 감시탑 대지 10, 고블린 분지 2, 거미 숲 고원 7, 북쪽 산줄기 12↑
	assert_eq(g.height(Vector2i(83, 20)), 10, "감시탑 대지 높이 10")
	assert_eq(g.height(Vector2i(30, 44)), 2, "고블린 분지 바닥 2")
	assert_eq(g.height(Vector2i(140, 54)), 7, "거미 숲 고원 7")
	var top := 0
	for x in range(0, 160):
		top = maxi(top, g.height(Vector2i(x, 3)))
	assert_true(top >= 12, "북쪽 산줄기(%d)" % top)
	# 층: 거미 굴·농가 지하실 — 연결로만 닿는다
	var reached: Dictionary = r["reached"]
	for f: Dictionary in map["floors"]:
		var fr: Array = f["rect"]
		assert_true(fr[0] >= 160 + 44, "층 %s는 본 지역에서 44칸 넘게 떨어짐" % f["id"])
		var any := false
		for c: Vector2i in reached:
			if c.x >= fr[0] and c.x < fr[0] + fr[2] and c.y >= fr[1] and c.y < fr[1] + fr[3]:
				any = true
				break
		assert_true(any, "층 %s에 닿는다" % f["id"])
	assert_eq(map["links"].size(), 3, "거미 굴 입구·지하실 뚜껑문·탑 밑 뚜껑(2026-12-24)")
	assert_true(g.has_flag(Vector2i(82, 9), "climb") or g.has_flag(Vector2i(82, 8), "climb"), "고원 뒤 오르기 지점")


## 다리(path bridge): 물을 건너는 구간을 곡선 다리로 기록 — 칸은 규칙상 마른 칸, 그림용으로 원래 물을 남긴다.
func test_path_bridge_recorded() -> void:
	var layers := [
		{"type": "river", "points": [[0, 15], [40, 15]], "width": 5, "deep_width": 2},
		{"type": "path", "points": [[20, 2], [21, 15], [20, 28]], "width": 3, "surface": "", "bridge": "wood"}]
	var t: Dictionary = MapShapes._bake(_shape_map(layers), {})
	assert_eq(t["bridges"].size(), 1, "다리 하나")
	var br: Dictionary = t["bridges"][0]
	assert_true(br["points"].size() > 8, "곡선 표본")
	var ys: Array = []
	for p: Vector2 in br["points"]:
		ys.append(p.y)
	assert_true(ys.min() < 13.0 and ys.max() > 17.0, "둑까지 걸침(%.1f~%.1f)" % [ys.min(), ys.max()])
	var i := MapShapes.idx(t, Vector2i(20, 15))
	assert_false(t["surface"].has(i), "다리 칸은 마른 칸")
	assert_false(MapShapes.has_flag(t, i, "impassable"), "깊은 물길도 다리로 지나간다")
	assert_true(String(t["bridge_cells"].get(i, "")) in ["water", "deep_water"], "그림용 원래 물")
	var ab: Dictionary = MapShapes.bake(_db().get_entry("map", "ashbrook_vale"))
	assert_eq(ab["bridges"].size(), 2, "잿개울: 큰 다리·상류 나무다리")

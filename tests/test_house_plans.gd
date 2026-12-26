extends "res://tests/test_case.gd"
## 건물 도면(scripts/rules/house_plans.gd, 2026-12-22 — 복층·다층·여러 방): 층마다 글자 평면도 → 위층 구역·계단 연결·칸, 본 지역은 그대로.
## AI가 계단으로 쫓아온다(floor_links.gd chase — 결정 기록 3_combat.md 2026-12-22).

const HousePlans := preload("res://scripts/rules/house_plans.gd")
const FloorLinks := preload("res://scripts/rules/floor_links.gd")
const MapShapes := preload("res://scripts/rules/map_shapes.gd")
const MapCheck := preload("res://scripts/rules/map_check.gd")
const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const MapView := preload("res://scenes/battle/map_view.gd")
const AI := preload("res://scripts/ai/simple_ai.gd")

const ROWS := ["....###....", "....###....", "....###....", "....###...."]  # 왼쪽 1층 | 벽 | 오른쪽 위층
const A := Vector2i(1, 1)
const B := Vector2i(9, 2)


func _map() -> Dictionary:
	return {"id": "plan_test", "size": [16, 16], "base": {"material": "grass", "height": 1}, "layers": [],
		"objects": [{"cell": [5, 5], "id": "box", "art": "crate.intact"}],
		"art": {"terrain": "ruin", "surround": false, "props": [{"id": "barrel", "v": "intact", "at": [4, 4]}, {"id": "barrel", "v": "intact", "at": [14, 14]}]},
		"houses": [{"id": "h", "at": [3, 3], "base": 1, "style": "cottage", "roof": {"type": "ew", "key": "slate"}, "storeys": [
			{"level": 3, "heights": {"U": 2}, "rows": ["######", "#22U.#", "#1...#", "#....#", "##.###"], "props": [["bed", "made", 4, 3]]},
			{"level": 2, "name": {"ko": "위", "en": "Up"}, "rows": ["######", "#..N.#", "##d###", "#....#", "######"], "objects": [{"cell": [1, 3], "id": "coffer", "art": "chest.closed"}]}]}]}


func test_expand() -> void:
	var src := _map()
	var before := hash(src)
	var m := HousePlans.expand(src)
	assert_eq(hash(src), before, "원본 데이터는 그대로")
	assert_eq((m["floors"] as Array).size(), 1, "위층 구역 하나")
	var r: Array = m["floors"][0]["rect"]
	assert_true(int(r[0]) - 16 >= HousePlans.GAP, "본 지역에서 멀리(사거리 상한 12칸보다)")
	assert_eq(m["world_rect"], [0, 0, 16, 16], "본 지역")
	assert_eq(m["links"][0]["a"], [6, 4], "아래 계단")
	assert_eq(m["links"][0]["b"], [int(r[0]) + 3, int(r[1]) + 1], "위 계단")
	var coffer: Dictionary = (m["objects"] as Array).filter(func(o: Dictionary) -> bool: return o["id"] == "coffer")[0]
	assert_eq(coffer["cell"], [int(r[0]) + 1, int(r[1]) + 3], "위층 물체는 위층 구역에")
	var at: Array = (m["art"]["props"] as Array).map(func(p: Dictionary) -> Array: return p["at"])
	assert_false(at.has([4, 4]), "터에 있던 소품은 도면이 대신")
	assert_true(at.has([14, 14]), "집 밖 소품은 그대로")
	assert_true(HousePlans.expand(m) == m, "두 번 펴지 않는다")


func test_cells() -> void:
	var m := HousePlans.expand(_map())
	var t := MapShapes.bake(m)
	var w: int = t["w"]
	var h_at := func(x: int, y: int) -> int: return t["height"][y * w + x]
	assert_eq(h_at.call(4, 4), 3, "복층 = 바닥 + 2")
	assert_eq(h_at.call(4, 5), 2, "오르는 디딤 = 바닥 + 1")
	assert_eq(h_at.call(6, 4), 3, "계단 칸은 복층 높이(heights)")
	assert_eq(h_at.call(7, 6), 1, "1층 바닥")
	var r: Array = m["floors"][0]["rect"]
	assert_eq(h_at.call(int(r[0]) + 1, int(r[1]) + 1), 4, "2층 바닥 = 바닥 + 층 높이")
	assert_true((t["flags"][3 * w + 3] as Dictionary).has("wall"), "벽")
	assert_true((t["flags"][6 * w + 7] as Dictionary).has("impassable"), "가구는 막는다")
	assert_true((t["flags"][8 * w + 30] as Dictionary).has("blocks_sight"), "사이 빈 곳은 시야도 막는다")


## 도면을 붙여도 집 밖의 본 지역 칸은 하나도 달라지지 않는다(흩뿌리기 난수까지)
func test_mainland_untouched() -> void:
	var raw: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/maps/amber_fields.json"))
	var plain := raw.duplicate()
	plain.erase("houses")
	var a := MapShapes.bake(plain)
	var b := MapShapes.bake(HousePlans.expand(raw))
	var rects: Array = (raw["houses"] as Array).map(func(h: Dictionary) -> Rect2i: return HousePlans.rect_of(h))
	var bad := 0
	for y in int(a["h"]):
		for x in int(a["w"]):
			if rects.any(func(r: Rect2i) -> bool: return r.has_point(Vector2i(x, y))):
				continue
			var i: int = y * int(a["w"]) + x
			var j: int = y * int(b["w"]) + x
			if a["height"][i] != b["height"][j] or a["material"][i] != b["material"][j] or a["flags"].get(i, {}) != b["flags"].get(j, {}) \
					or a["surface"].get(i) != b["surface"].get(j) or a["light"].get(i) != b["light"].get(j):
				bad += 1
	assert_eq(bad, 0, "본 지역이 달라진 칸")


## 실제 맵: 모든 층의 방 칸에 걸어서(계단 포함) 닿는다. 도면 줄 길이도 같다.
func test_all_rooms_reachable() -> void:
	for id: String in RulesDB.ids("map"):
		var m: Dictionary = RulesDB.get_entry("map", id)
		if not m.has("houses"):
			continue
		var g: Node = _grid(id)
		for s: Dictionary in m.get("secrets", []):
			g.set_flag(Vector2i(int(s["cell"][0]), int(s["cell"][1])), "wall", false)  # 숨은 문은 찾았다고 치고
		for o: Dictionary in m["objects"]:
			if o.has("door"):
				g.remove_object(Vector2i(int(o["cell"][0]), int(o["cell"][1])))  # 문은 열었다고 치고
		for f: Dictionary in m.get("floods", []):
			if str(f.get("surface", "")) == "none":  # 장치로 잇는 다리 틈은 이었다고 치고
				for c: Array in f["cells"]:
					g.set_flag(Vector2i(int(c[0]), int(c[1])), "impassable", false)
		preload("res://scripts/rules/floods.gd").open_all(g, true)  # 물이 빠져야 들어가는 집(종골)
		var link := {}
		for l: Dictionary in m["links"]:
			link[Vector2i(l["a"][0], l["a"][1])] = Vector2i(l["b"][0], l["b"][1])
			link[Vector2i(l["b"][0], l["b"][1])] = Vector2i(l["a"][0], l["a"][1])
		for h: Dictionary in m["houses"]:
			var size := HousePlans.size_of(h)
			var start := Vector2i(-1, -1)
			var cells := {}
			for lv: Dictionary in HousePlans.levels(h):
				var rows: Array = lv["storey"]["rows"]
				assert_eq(rows.size(), size.y, "%s %s층 줄 수" % [h["id"], lv["k"]])
				for y in rows.size():
					assert_eq(String(rows[y]).length(), size.x, "%s %s층 %d줄 길이" % [h["id"], lv["k"], y])
					for x in size.x:
						var c: Vector2i = lv["at"] + Vector2i(x, y)
						if String(rows[y])[x] == " ":
							continue  # 네모가 아닌 집의 바깥
						if not g.has_flag(c, "wall") and not g.has_flag(c, "impassable") and (link.has(c) or g.object_at(c).is_empty()):  # 물통 등 물체가 선 칸은 빼고(계단은 넣는다)
							cells[c] = true
							if start.x < 0 and int(lv["k"]) == 0:
								start = c
			for c: Vector2i in link:  # 땅에 닿는 층이 없는 집(비계): 밖에서 이어지는 연결 끝부터
				if start.x < 0 and cells.has(c) and not cells.has(link[c]):
					start = c
			var seen := {start: true}
			var queue: Array[Vector2i] = [start]
			while not queue.is_empty():
				var c: Vector2i = queue.pop_back()
				var next: Array = g.DIRS_8.map(func(d: Vector2i) -> Vector2i: return c + d).filter(func(n: Vector2i) -> bool: return cells.has(n) and (g.can_step(c, n) or g.has_flag(n, "climb") and g.can_step(n, c)))  # 도로 기어오를 수 있는 구덩이(감방 긴 복도)는 뛰어내린다
				if link.has(c):
					next.append(link[c])
				for n: Vector2i in next:
					if not seen.has(n):
						seen[n] = true
						queue.append(n)
			for c: Vector2i in cells:
				assert_true(seen.has(c), "%s %s 칸에 못 간다" % [h["id"], c])


func _grid(id: String) -> Node:
	var b := WorldBuilder.build(id, {})
	for n: Node in b.get("nodes", []):
		own(n)
	return own(b["world"]["grid"])


func _chase_world() -> Dictionary:
	var w := make_world(ROWS)
	for pair: Array in FloorLinks.link_objects({"a": [A.x, A.y], "b": [B.x, B.y], "kind": "stairs", "name": HousePlans.UP, "name_b": HousePlans.DOWN}):
		w["grid"].place_object(pair[0], pair[1])
	w["floors"] = [{"id": "up", "rect": [7, 0, 4, 4], "kind": "upper", "name": {"ko": "위", "en": "Up"}}]
	w["world_rect"] = [0, 0, 4, 4]
	w["turns"].in_combat = true
	return w


## 적은 계단으로 쫓아온다: 계단까지 걷고, 이동력이 남으면 건넌다(플레이어와 같은 비용)
func test_ai_chases_over_stairs() -> void:
	var w := _chase_world()
	var g: Node = w["grid"]
	assert_eq(g.object_at(A)["stair"]["name"], HousePlans.UP, "아래 끝 이름")
	assert_eq(g.object_at(B)["stair"]["name"], HousePlans.DOWN, "위 끝 이름")
	var e := make_creature({"team": "enemy"})
	var p := make_creature({"team": "party"})
	g.place(e, Vector2i(3, 3))
	g.place(p, Vector2i(7, 0))
	e.reset_turn()
	e.turn["movement"] = 1
	assert_true(AI._approach(w, e, p), "계단 쪽으로 걷는다")
	assert_eq(g.cell_of(e), Vector2i(2, 2), "계단 옆까지")
	assert_false(AI._approach(w, e, p), "이동력이 없으면 못 건넌다")
	e.turn["movement"] = 3
	assert_true(AI._approach(w, e, p), "건넌다")
	assert_true(g.cell_of(e).x >= 7, "위층에 왔다")
	assert_eq(int(e.turn["movement"]), 2, "계단 비용 1칸")
	assert_true(AI._approach(w, e, p), "같은 층에서는 걸어서")
	assert_true(g.distance_between(e, p) <= 1, "곁에 붙었다")


func test_big_creature_stays() -> void:
	var w := _chase_world()
	var g: Node = w["grid"]
	var e := make_creature({"team": "enemy"})
	var p := make_creature({"team": "party"})
	g.place(e, Vector2i(2, 2), 2)
	g.place(p, Vector2i(7, 0))
	e.reset_turn()
	assert_false(AI._approach(w, e, p), "큰 생물은 계단을 못 쓴다")
	assert_eq(g.cell_of(e), Vector2i(2, 2), "제자리")


## 2층에 오르면 지붕과 2층 앞벽만 걷히고 1층 앞벽은 선 채로 있다
func test_roof_by_storey() -> void:
	var m := HousePlans.expand(_map())
	var t := MapShapes.bake(m)
	var rows: Array = []
	for y in int(t["h"]):
		var s := ""
		for x in int(t["w"]):
			var i: int = y * int(t["w"]) + x
			s += "#" if (t["flags"].get(i, {}) as Dictionary).has("wall") else str(t["height"][i])
		rows.append(s)
	var g := make_grid(rows, "wood")
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, m)
	var b: RefCounted = view.bld_b
	var home: Dictionary = b.list[b.houses["h"]]
	assert_near(home["eave_y"], 1.0 + 3.0 + 2.2, 0.01, "지붕은 두 층 위")
	assert_true(b.steps.has(Vector2i(4, 5)), "복층으로 오르는 디딤")
	assert_near(b.step_y(Vector2(4.5, 5.0), Vector2i(4, 5)), 3.0, 0.01, "디딤 위쪽 끝 = 복층 높이")
	var none := Vector2i(-1, -1)
	b.update(1.0, [Vector2i(14, 14)], none)
	assert_true(home["nodes"]["roof"].visible and home["nodes"]["up1"].visible and home["nodes"]["front"].visible, "밖: 다 닫힘")
	b.view = {"house": "h", "storey": 1}
	b.update(1.0, [Vector2i(14, 14)], none)
	assert_true(home["nodes"]["front"].visible, "2층: 1층 앞벽은 선다")
	assert_false(home["nodes"]["up1"].visible or home["nodes"]["roof"].visible, "2층: 지붕·2층 앞벽은 걷힌다")
	b.view = {}
	b.update(1.0, [Vector2i(5, 6)], none)
	assert_false(home["nodes"]["front"].visible or home["nodes"]["up1"].visible or home["nodes"]["roof"].visible, "1층: 다 걷힌다")


## 전투 뒤 파티가 층으로 갈리면 따라가기를 쉰다(프레임마다 갈 수 없는 길을 찾아 화면이 멈췄다). 계단을 쓰면 같이 건넌다.
func test_followers_wait_on_other_floor() -> void:
	var w := _chase_world()
	w["turns"].in_combat = false
	var g: Node = w["grid"]
	var p := make_creature({"team": "party"})
	var q := make_creature({"team": "party"})
	g.place(p, Vector2i(7, 0))
	g.place(q, Vector2i(3, 3))
	var ex: Node = own(preload("res://scripts/rules/exploration.gd").new().setup(w, [p, q]))
	assert_true(ex._apart(p, q), "다른 층")
	g.move_creature(p, Vector2i(0, 0))
	assert_false(ex._apart(p, q), "같은 층")


## 둘레 나무·바위는 본 지역 둘레에만 — 떼어 둔 위층 구역 옆에 심으면 방을 덮는다
func test_no_surround_near_upper_floor() -> void:
	var m := HousePlans.expand(_map())
	m["art"]["surround"] = true
	var t := MapShapes.bake(m)
	var rows: Array = []
	for y in int(t["h"]):
		rows.append("1".repeat(int(t["w"])))
	var g := make_grid(rows, "grass")
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, m)
	view.surround_b._build_surround()  # 헤드리스는 도트 화면이 꺼져 있어 직접 짓는다
	var r := FloorLinks.rect_of(m["floors"][0])
	var near := 0
	var home := 0
	for n: Node in sorted.get_children():
		if n is Node3D and String(n.get_meta("kit_id", "")) != "":
			var c := Vector2i(floori((n as Node3D).position.x), floori((n as Node3D).position.z))
			near += 1 if r.grow(8).has_point(c) and not r.has_point(c) else 0
			home += 1 if not Rect2i(0, 0, 16, 16).has_point(c) and Rect2i(0, 0, 16, 16).grow(16).has_point(c) else 0
	assert_true(home > 0, "본 지역 둘레에는 심는다")
	assert_eq(near, 0, "위층 구역 옆 둘레 소품")


## 숨은 방(secrets + hidden): 문을 찾기 전엔 벽이고 방이 덮여 소품도 안 보이고, 찾으면 그 집만 다시 쌓여 드러난다
func test_hidden_room_opens() -> void:
	var src := _map()
	var up: Dictionary = src["houses"][0]["storeys"][1]
	up["rows"] = ["######", "#..N.#", "######", "#....#", "######"]
	up["props"] = [["barrel", "intact", 1, 3]]
	up["secrets"] = [{"id": "nook", "cell": [2, 2], "dc_find": 15}]
	up["hidden"] = [{"by": [2, 2], "rect": [1, 3, 4, 1]}]
	var m := HousePlans.expand(src)
	var r: Array = m["floors"][0]["rect"]
	var door := Vector2i(int(r[0]) + 2, int(r[1]) + 2)
	assert_eq(m["secrets"][0]["cell"], [door.x, door.y], "숨은 문은 위층 구역에")
	var g: Node = own(load("res://scripts/rules/grid_world.gd").new())
	load("res://scripts/rules/map_loader.gd").load_into(g, null, m)
	load("res://scripts/rules/secrets.gd").hide_all(g, m["secrets"])
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, m)
	var barrel: Node3D = view._props_at[Vector2i(int(r[0]) + 1, int(r[1]) + 3)][0]
	assert_true(view.bld_b.owns(door) and not barrel.visible, "찾기 전: 벽, 소품 감춤")
	load("res://scripts/rules/secrets.gd").reveal({"grid": g, "secrets": m["secrets"]}, m["secrets"][0])
	view.refresh()
	assert_false(view.bld_b.owns(door), "찾은 뒤: 벽 그림이 걷힌다")
	assert_true(barrel.visible, "소품이 보인다")


## 저녁의 집(2026-12-23): 위층·지하도 1층과 같은 무단 침입 구역, 이야기 인물·상자·무너지는 마루 자리는 그대로 디딜 수 있다
func test_evening_houses() -> void:
	var b := WorldBuilder.build("house_of_evening")
	for n: Node in b["nodes"]:
		own(n)
	var g: Node = b["world"]["grid"]
	var m := HousePlans.expand(RulesDB.get_entry("map", "house_of_evening"))
	var want := {"evening_chapel_cellar": "chapel", "evening_hall_f2": "abbess_hall", "evening_dormitory_f2": "dormitory"}
	var seen := 0
	for f: Dictionary in m["floors"]:
		if want.has(f["id"]):
			seen += 1
			var r: Array = f["rect"]
			for c: Vector2i in [Vector2i(int(r[0]) + 4, int(r[1]) + 4), Vector2i(int(r[0]) + int(r[2]) - 3, int(r[1]) + int(r[3]) - 3)]:
				assert_true(g.zones(c).has(want[f["id"]]), "%s %s 구역" % [f["id"], c])
	assert_eq(seen, 3, "지하 묘실·회관 2층·숙소 2층")
	for c: Vector2i in [Vector2i(113, 66), Vector2i(112, 98), Vector2i(71, 70), Vector2i(91, 70), Vector2i(114, 64), Vector2i(115, 113)]:
		assert_false(g.has_flag(c, "wall") or g.has_flag(c, "impassable"), "%s 막힘" % c)
	for c: Array in m["collapses"][0]["cells"]:
		var v := Vector2i(int(c[0]), int(c[1]))
		assert_false(g.has_flag(v, "wall"), "썩은 마루 %s" % v)
	assert_eq(g.height(Vector2i(81, 64)), 4, "제단 단(높이 4)")

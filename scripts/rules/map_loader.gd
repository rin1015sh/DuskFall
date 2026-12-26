extends RefCounted
## 맵 데이터(data/maps/<id>.json)를 GridWorld·SurfaceSystem에 채운다(룰북 8단계 '무기와 맵 칸').
## 글자 지도·도형 층·도장(map_shapes.gd가 칸 표로 굽는다). 생물 배치(spawns)는 돌려주기만 하고, 생물을 만드는 쪽이 놓는다.

const LIGHT := {"bright": 2, "dim": 1, "dark": 0}
const MapShapes := preload("res://scripts/rules/map_shapes.gd")
const FloorLinks := preload("res://scripts/rules/floor_links.gd")


## 결과: {"spawns": {spawn id: Vector2i}, "spawn_info": {spawn id: {"facing", "dialogue", "team"}},
##        "traps": [...], "plates": [...], "secrets": [...], "examines": [...]} — 함정·살펴보기는 world["traps"]·world["examines"]에 넣는다(Interact),
##        압력판·숨은 통로는 world["plates"]·world["secrets"](plates.gd·secrets.gd).
static func load_into(grid: Node, surfaces: Node, map: Dictionary) -> Dictionary:
	# 글자 지도·도형 층·도장을 칸 표로 굽고(map_shapes.gd) 격자에 옮긴다
	var tb: Dictionary = MapShapes.bake(map)
	var w: int = tb["w"]
	grid.setup(w, int(tb["h"]), MapShapes.DEFAULT_MATERIAL, LIGHT.get(map.get("light", "bright"), 2))
	for y in int(tb["h"]):
		for x in w:
			var i := y * w + x
			var cell := Vector2i(x, y)
			if tb["material"][i] != MapShapes.DEFAULT_MATERIAL:
				grid.set_material(cell, tb["material"][i])
			if tb["height"][i] != 0:
				grid.set_height(cell, tb["height"][i])
	for i: int in tb["flags"]:
		for f: String in tb["flags"][i]:
			grid.set_flag(Vector2i(i % w, i / w), f)
	for i: int in tb["light"]:
		grid.set_base_light(Vector2i(i % w, i / w), int(tb["light"][i]))
	var water: Array = []
	for i: int in tb["surface"]:
		water.append([Vector2i(i % w, i / w), tb["surface"][i]])
	for item: Array in water:
		# 맵에 배치한 표면은 영구(4단계 물: 맵 배치는 영구)
		surfaces.place_surface([item[0]], item[1], {"turns": -1})
	for f: Dictionary in map.get("flags", []):
		for flag: String in f["flags"]:
			grid.set_flag(_cell(f["cell"]), flag)
	for lr: Dictionary in map.get("light_rects", []):
		for c in _rect(lr["rect"]):
			grid.set_base_light(c, LIGHT[lr["light"]])
	for fr: Dictionary in map.get("flag_rects", []):
		for c in _rect(fr["rect"]):
			for flag: String in fr["flags"]:
				grid.set_flag(c, flag)
	for z: Dictionary in map.get("zones", []):
		if z.has("points"):
			for i: int in MapShapes._region_cells(tb, MapShapes._points(z["points"]), 0.0, 0):
				grid.add_zone(Vector2i(i % w, i / w), z["id"])
			continue
		var r: Array = z["rect"]
		for y in range(r[1], r[1] + r[3]):
			for x in range(r[0], r[0] + r[2]):
				grid.add_zone(Vector2i(x, y), z["id"])
	for ls: Dictionary in map.get("light_sources", []):
		grid.light_sources.append({"id": ls["id"], "cell": _cell(ls["cell"]), "bright": ls["bright"], "dim": ls.get("dim", 0), "off": bool(ls.get("off", false))})
	for o: Dictionary in map.get("objects", []):
		var obj := o.duplicate(true)
		obj.erase("cell")
		grid.place_object(_cell(o["cell"]), obj)
	for l: Dictionary in map.get("links", []):
		for pair: Array in FloorLinks.link_objects(l):  # 층 사이 계단·사다리·동굴 입구(floor_links.gd)
			grid.place_object(pair[0], pair[1])
	preload("res://scripts/rules/doors.gd").sync_all(grid)  # 문: 그림·이동·시야 막힘을 상태에 맞춤
	preload("res://scripts/rules/levers.gd").sync_all(grid)  # 레버: 그림을 상태에 맞춤
	var spawns := {}
	var info := {}
	for s: Dictionary in map.get("spawns", []):
		spawns[s["id"]] = _cell(s["cell"])
		var i := {}
		if s.has("facing"):
			i["facing"] = _cell(s["facing"])
		for k: String in ["dialogue", "team", "monster", "faction", "light", "companion", "ambush", "story_id", "death_flags", "when", "posts", "retreat", "downs", "name", "look"]:
			if s.has(k):
				i[k] = s[k]
		if s.has("patrol"):
			# 순찰 지점(자유 탐험 — Exploration._update_patrols가 차례로 돈다)
			var pts: Array = []
			for q: Array in s["patrol"]:
				pts.append(_cell(q))
			i["patrol"] = pts
		info[s["id"]] = i
	grid.warm_steps()  # 걸음 기억을 로딩 때 채움(첫 길찾기 멈칫 없게 — 렉 줄이기 3차)
	var traps: Array = []
	for t: Dictionary in map.get("traps", []):
		var tt := t.duplicate(true)
		tt["state"] = "armed"
		traps.append(tt)
	var plates: Array = map.get("plates", []).duplicate(true)
	var secrets: Array = map.get("secrets", []).duplicate(true)
	preload("res://scripts/rules/secrets.gd").hide_all(grid, secrets)  # 숨은 통로: 찾기 전엔 벽
	var rewards := {}
	var marks := {}  # 구역 → {when: 정리를 볼 조건, set: 정리하면 켤 깃발}
	for r: Dictionary in map.get("zone_rewards", []):
		if r.has("when") or r.has("set"):
			marks[r["zone"]] = {"when": r.get("when", []), "set": r.get("set", [])}
		rewards[r["zone"]] = str(r["step"])  # BG3 퀘스트 단계 종류(경험치는 구역 레벨로 — Levels.quest_step_xp)
	return {"spawns": spawns, "spawn_info": info, "zone_rewards": rewards, "zone_marks": marks, "traps": traps, "plates": plates, "secrets": secrets, "examines": map.get("examines", []).duplicate(true),
		"area_level": int(map.get("area_level", 1)), "discoveries": map.get("discoveries", []).duplicate(true)}


static func _rect(r: Array) -> Array[Vector2i]:
	var out: Array[Vector2i] = []
	for y in range(int(r[1]), int(r[1]) + int(r[3])):
		for x in range(int(r[0]), int(r[0]) + int(r[2])):
			out.append(Vector2i(x, y))
	return out


static func load_map(id: String) -> Dictionary:
	return RulesDB.get_entry("map", id)


static func _cell(a: Array) -> Vector2i:
	return Vector2i(int(a[0]), int(a[1]))

extends RefCounted
## 일지에서 따라갈 일(2026-12-25, 기획서 6-7 — C14). 다음 할 일이 어느 맵 어디인지 데이터에서 거꾸로 찾는다 —
## 퀘스트에 좌표를 따로 적지 않는다: 단계가 기다리는 깃발을 켜는 대화·살펴보기·장치가 놓인 자리가 곧 목적지다.
##   world.tracked = 퀘스트 id. 찾은 자리는 world.markers["tracked"]에 두고 지도·미니맵이 그린다.

const Quests := preload("res://scripts/rules/quests.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const MARK := "tracked"

static var _index := {}  # 깃발·태그 → [{map, kind: spawn|examine|object|zone, id, when}]
static var _zones := {}  # 구역 → 맵
static var _beasts := {}  # "맵/무리" → 그 무리와 하는 대화
const CAMP := "camp"  # 긴 휴식·캠프에서 열리는 이야기
const DEPTH := 3  # 깃발이 깃발을 기다리는 대화(on_flags)를 거슬러 찾는 깊이


static func follow(world: Dictionary, quest: String) -> void:
	if quest == "" or str(world.get("tracked", "")) == quest:
		world.erase("tracked")
	else:
		world["tracked"] = quest
	refresh(world)


## 표시를 지금 상태에 맞춘다(깃발이 바뀔 때·맵을 옮길 때·일지를 열 때)
static func refresh(world: Dictionary) -> void:
	var marks: Dictionary = world.get_or_add("markers", {})
	marks.erase(MARK)
	var id := str(world.get("tracked", ""))
	if id == "":
		return
	var at := target(world, id)
	if at.is_empty() or at["map"] != str(world.get("map_id", "")):
		return
	var m := _mark(world, at)
	if not m.is_empty():
		marks[MARK] = m


## 다음 자리 {map, kind, id}. 끝난 일이거나 찾지 못하면 {}
static func target(world: Dictionary, quest: String) -> Dictionary:
	var q := RulesDB.get_entry("quest", quest)
	if q.is_empty():
		return {}
	var open: Array = []
	var last := -1
	var steps: Array = q.get("steps", [])
	for i in steps.size():
		if Quests.cond_met(world, steps[i]["when"]):
			if steps[i].get("completes", false):
				return {}
			last = i
	for i in steps.size():
		if not Quests.cond_met(world, steps[i]["when"]) and not steps[i].get("fails", false):
			open.append([0 if i > last else 1, i])
	open.sort()
	var here := str(world.get("map_id", ""))
	var found := {}
	for o: Array in open:
		for p: Dictionary in _places(world, steps[o[1]]["when"]):
			if p["map"] == here:
				return p
			if found.is_empty():
				found = p
	return found


static func _places(world: Dictionary, cond: Dictionary) -> Array:
	if Quests.cond_met(world, cond) or cond.has("not"):
		return []
	var out: Array = []
	for k: String in ["all", "any"]:
		for c: Dictionary in cond.get(k, []):
			out.append_array(_places(world, c))
	if cond.has("map"):
		out.append({"map": str(cond["map"]), "kind": "map", "id": ""})
	_build()
	if cond.has("zone_cleared") and _zones.has(str(cond["zone_cleared"])):
		out.append({"map": _zones[str(cond["zone_cleared"])], "kind": "zone", "id": str(cond["zone_cleared"])})
	for k: String in ["flag", "tag"]:
		if cond.has(k):
			_givers(world, str(cond[k]), out, DEPTH)
	return out


## 그 깃발을 켜는 자리들. 깃발이 모이면 저절로 열리는 대화(on_flags)는 아직 안 켜진 깃발 쪽으로 거슬러 간다
static func _givers(world: Dictionary, flag: String, out: Array, depth: int) -> void:
	for p: Dictionary in _index.get(flag, []):
		if not StorySpawns.wanted(world, p.get("when", [])):
			continue
		if p["kind"] != "flags":
			out.append(p)
		elif depth > 0:
			var before := out.size()
			for need: String in p["needs"]:
				if not need.begins_with("!") and not StorySpawns.wanted(world, [need]):
					for one: String in need.split("|"):
						_givers(world, one, out, depth - 1)
			if out.size() == before:
				out.append({"map": p["map"], "kind": "map", "id": ""})  # 그 맵에 가면 열린다


static func _mark(world: Dictionary, at: Dictionary) -> Dictionary:
	var grid: Node = world["grid"]
	match str(at["kind"]):
		"spawn":
			return {"spawn": at["id"]}
		"examine":
			for e: Dictionary in world.get("examines", []):
				if str(e["id"]) == at["id"]:
					return {"cell": [int(e["cell"][0]), int(e["cell"][1])]}
		"object":
			var c: Variant = Quests.object_cell(world, at["id"])
			if c != null:
				return {"cell": [c.x, c.y]}
		"zone":
			var sum := Vector2.ZERO
			var cells: Array = []
			for i in grid.size.x * grid.size.y:
				var z := Vector2i(i % grid.size.x, i / grid.size.x)
				if grid.zones(z).has(at["id"]):
					cells.append(z)
					sum += Vector2(z)
			if not cells.is_empty():
				var mid := sum / cells.size()
				cells.sort_custom(func(a: Vector2i, b: Vector2i) -> bool: return Vector2(a).distance_squared_to(mid) < Vector2(b).distance_squared_to(mid))
				return {"cell": [cells[0].x, cells[0].y]}
	return {}


# ---------- 깃발이 켜지는 자리 ----------

static func _build() -> void:
	if not _index.is_empty():
		return
	var gives := {}  # 대화 → 켜는 깃발들
	_beasts.clear()
	for d: Dictionary in RulesDB.entries_ro("dialogue"):
		var set_here := {}
		_flags_in(d.get("nodes", []), set_here)
		gives[str(d["id"])] = set_here.keys()
		if d.has("on_spot") and d["on_spot"].has("faction"):
			_beasts["%s/%s" % [d["on_spot"]["map"], d["on_spot"]["faction"]]] = str(d["id"])  # 짐승의 말: 그 무리가 선 자리
		var enters: Variant = d.get("on_enter", [])
		for oe: Dictionary in (enters if enters is Array else [enters]):  # 여러 자리에서 열리는 대화는 목록으로 적는다
			if oe.has("zone"):
				_add(set_here.keys(), {"map": str(oe["map"]), "kind": "zone", "id": str(oe["zone"]), "when": oe.get("requires", [])})
		if d.has("on_flags"):
			_add(set_here.keys(), {"map": str(d["on_flags"]["map"]), "kind": "flags", "id": str(d["id"]), "when": [], "needs": d["on_flags"].get("requires", [])})
		for k: String in ["on_long_rest", "companion_talk"]:
			if d.has(k):
				_add(set_here.keys(), {"map": CAMP, "kind": "camp", "id": str(d["id"]), "when": d[k].get("requires", [])})
		if d.has("on_spot") and d["on_spot"].has("examine"):
			_add(set_here.keys(), {"map": str(d["on_spot"]["map"]), "kind": "examine", "id": str(d["on_spot"]["examine"]), "when": d["on_spot"].get("requires", [])})
	for c: Dictionary in RulesDB.entries_ro("cutscene"):
		if c.has("set"):
			var on: Dictionary = c["on"]
			_add(c["set"], {"map": str(c["map"]), "kind": "zone" if on.has("zone") else "map", "id": str(on.get("zone", "")), "when": c.get("requires", [])})
	for m: Dictionary in RulesDB.entries_ro("map"):
		for r: Dictionary in m.get("zone_rewards", []):
			_add(r.get("set", []), {"map": str(m["id"]), "kind": "zone", "id": str(r["zone"]), "when": r.get("when", [])})
		_walk(str(m["id"]), m, gives)


static func _add(keys: Array, place: Dictionary) -> void:
	for k: String in keys:
		if not _index.has(k):
			_index[k] = []
		_index[k].append(place)


static func _flags_in(o: Variant, out: Dictionary) -> void:
	if o is Array:
		for v: Variant in o:
			_flags_in(v, out)
	elif o is Dictionary:
		if str(o.get("type", "")) == "set_flag":
			out[str(o["flag"])] = true
		elif str(o.get("type", "")) == "result_flags":
			for f: String in o.get("flags", []):
				out[f] = true
		for k: String in o:
			if k == "tag" and o[k] is String:
				out[o[k]] = true
			elif o[k] is Array or o[k] is Dictionary:
				_flags_in(o[k], out)


## 맵(도면 안의 목록까지)에서 사람·살펴보기·장치를 줍는다
static func _walk(map: String, o: Variant, gives: Dictionary) -> void:
	if o is Array:
		for v: Variant in o:
			if v is Array or v is Dictionary:
				_walk(map, v, gives)
		return
	for s: Variant in o.get("spawns", []) if o.get("spawns") is Array else []:
		if s is Dictionary and s.has("id"):
			var place := {"map": map, "kind": "spawn", "id": str(s["id"]), "when": s.get("when", [])}
			_add(gives.get(str(s.get("dialogue", "")), []) + gives.get(str(_beasts.get("%s/%s" % [map, s.get("faction", "")], "")), []), place)
			for post: Variant in s.get("posts", []):
				if post is Dictionary and post.has("dialogue"):  # 이야기 따라 옮겨 선 자리에서 하는 말
					_add(gives.get(str(post["dialogue"]), []), {"map": map, "kind": "spawn", "id": str(s["id"]), "when": post.get("when", [])})
			_add((s["retreat"] as Dictionary).get("set", []) if s.get("retreat") is Dictionary else [], place)  # 물러나게 하면 켜진다
			_add(s.get("death_flags", []) + (["dead_" + str(s["story_id"])] if s.has("story_id") else []), place)
	for e: Variant in o.get("examines", []) if o.get("examines") is Array else []:
		if e is Dictionary and e.has("id"):
			_add(e.get("success", {}).get("unlock", []) + e.get("fail", {}).get("unlock", []), {"map": map, "kind": "examine", "id": str(e["id"])})
	for b: Variant in o.get("objects", []) if o.get("objects") is Array else []:
		if b is Dictionary and b.has("id"):
			var fs := {}
			_object_flags(b, fs)
			_add(fs.keys(), {"map": map, "kind": "object", "id": str(b["id"])})
	for fe: Variant in o.get("flag_effects", []) if o.get("flag_effects") is Array else []:
		for e: Variant in fe.get("effects", []):
			if e is Dictionary and e.get("link") is Dictionary and e["link"].has("flag"):  # 몇이 모이면 켜지는 깃발(책장 여덟)
				_add([str(e["link"]["flag"])], {"map": map, "kind": "flags", "id": "", "when": [], "needs": [str(fe["flag"])]})
	if o.has("zone") and o.get("set") is Array and not o.has("step"):  # 버티기처럼 구역에서 해내면 켜지는 것
		_add(o["set"], {"map": map, "kind": "zone", "id": str(o["zone"]), "when": []})
	for z: Variant in o.get("zones", []) if o.get("zones") is Array else []:
		if z is Dictionary and z.has("id") and not _zones.has(str(z["id"])):
			_zones[str(z["id"])] = map
	for k: String in o:
		if k not in ["spawns", "examines", "objects", "zones"] and (o[k] is Array or o[k] is Dictionary):
			_walk(map, o[k], gives)


static func _object_flags(o: Variant, out: Dictionary) -> void:
	if o is Array:
		for v: Variant in o:
			_object_flags(v, out)
	elif o is Dictionary:
		for k: String in o:
			if k in ["flag", "unlock"] and o[k] is String:
				out[o[k]] = true
			elif k == "unlock" and o[k] is Array:
				for f: String in o[k]:
					out[f] = true
			elif k not in ["requires", "when"]:
				_object_flags(o[k], out)

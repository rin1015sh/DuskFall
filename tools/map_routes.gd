extends SceneTree
## 맵 동선 점검: 시작 자리에서 구역마다 "서로 떨어진 길"이 몇 개인지 센다(외길 맵 찾기 — 2026-12-24 맵 개별화 기획).
##   가장 짧은 길을 찾고, 그 길 둘레 2칸을 막은 뒤 다시 찾기를 4번까지. 두 끝 가까이는 막지 않는다.
##   문은 지나갈 수 있다고 친다. 층 연결(links)·오르기 지점을 지난다. 조건부 길(숨은 문·레버)은 세지 않는다.
## 실행: godot --headless --path . -s res://tools/map_routes.gd -- --map=<id>
var g: Node
var link := {}


func _init() -> void:
	process_frame.connect(_run, CONNECT_ONE_SHOT)


func _run() -> void:
	var id := ""
	for a: String in OS.get_cmdline_user_args():
		if a.begins_with("--map="):
			id = a.trim_prefix("--map=")
	var m: Dictionary = root.get_node("RulesDB").get_entry("map", id)
	# 도구(-s)는 오토로드보다 먼저 읽히므로 규칙 스크립트를 여기서 부른다
	g = load("res://scripts/rules/world_builder.gd").build(id, {"story": load("res://scripts/rules/story_spawns.gd").story_of({}, {}, [])})["world"]["grid"]
	for l: Dictionary in m.get("links", []):
		var a := Vector2i(int(l["a"][0]), int(l["a"][1]))
		var b := Vector2i(int(l["b"][0]), int(l["b"][1]))
		link[a] = b
		link[b] = a
	var start := Vector2i(-1, -1)
	for c: Node in g.creatures():
		if str(c.name) == "fighter":
			start = g.cell_of(c)
	print("## %s 시작 %s · 층 연결 %d" % [id, start, m.get("links", []).size()])
	for z: Dictionary in m.get("zones", []):
		var t := _middle(z)
		if t.x >= 0:
			var lens := _routes(start, t)
			print("   %-22s 길 %d %s" % [z["id"], lens.size(), lens])
	quit()


func _middle(z: Dictionary) -> Vector2i:
	var cells: Array[Vector2i] = []
	var sum := Vector2.ZERO
	for c: Vector2i in g.all_cells():
		if _in(z, c) and _ok(c):
			cells.append(c)
			sum += Vector2(c)
	var best := Vector2i(-1, -1)
	for c in cells:
		if best.x < 0 or Vector2(c).distance_to(sum / cells.size()) < Vector2(best).distance_to(sum / cells.size()):
			best = c
	return best


func _in(z: Dictionary, c: Vector2i) -> bool:
	if z.has("rect"):
		var r: Array = z["rect"]
		return Rect2i(int(r[0]), int(r[1]), int(r[2]), int(r[3])).has_point(c)
	var pg := PackedVector2Array()
	for p: Array in z.get("points", []):
		pg.append(Vector2(p[0], p[1]))
	return pg.size() > 2 and Geometry2D.is_point_in_polygon(Vector2(c), pg)


func _ok(c: Vector2i) -> bool:
	return g.in_bounds(c) and not g.has_flag(c, "wall") and not g.has_flag(c, "impassable") and (not g.blocks_movement(c) or g.object_at(c).has("door"))


func _near(a: Vector2i, b: Vector2i, n: int) -> bool:
	return maxi(absi(a.x - b.x), absi(a.y - b.y)) <= n


func _routes(s: Vector2i, t: Vector2i) -> Array:
	var ban := {}
	var lens: Array = []
	for k in 4:
		var p := _path(s, t, ban)
		if p.is_empty():
			break
		lens.append(p.size())
		var before := ban.size()
		for c: Vector2i in p:
			if _near(c, s, 9) or _near(c, t, 7):
				continue
			for y in range(-2, 3):
				for x in range(-2, 3):
					ban[c + Vector2i(x, y)] = true
		if ban.size() == before:
			break
	return lens


func _path(s: Vector2i, t: Vector2i, ban: Dictionary) -> Array:
	var prev := {s: s}
	var q: Array[Vector2i] = [s]
	var i := 0
	while i < q.size():
		var c := q[i]
		i += 1
		if c == t:
			var r: Array = []
			while c != s:
				r.append(c)
				c = prev[c]
			return r
		var ns: Array[Vector2i] = []
		for y in range(-1, 2):
			for x in range(-1, 2):
				var n := c + Vector2i(x, y)
				if n != c and _ok(n) and (g.can_step(c, n, true) or g.object_at(n).has("door") and x * y == 0):
					ns.append(n)
		if link.has(c):
			ns.append(link[c])
		for n in ns:
			if not prev.has(n) and not ban.has(n):
				prev[n] = c
				q.append(n)
	return []

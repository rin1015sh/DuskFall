extends SceneTree
## 큰 맵 성능 측정(맵 제작 방식 교체 1단계). 메모리에서 시험 맵을 만들어(기존 맵을 바둑판처럼 이어 붙임)
## 화면 만들기·갱신·길찾기 시간을 잰다. 파일은 만들지 않는다.
## 실행: godot --headless --path . -s res://tools/perf_map.gd -- --base=hill_path --tiles=7x11 [--pixel=0] [--terrain_cache=1]
##       도형 층 맵(--base=ashbrook_vale)은 그대로 잰다.
## 결과: 단계별 ms(map_view.profile), 갱신(바뀐 것 없음·칸 하나 표면), 길찾기(먼 곳·못 가는 곳), 노드 수.

var MapView: GDScript
var MapLoader: GDScript
var Roster: GDScript
var DungeonKit: GDScript


func _initialize() -> void:
	call_deferred("_run")


func _args() -> Dictionary:
	var out := {}
	for a: String in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		out[kv[0]] = kv[1] if kv.size() > 1 else "1"
	return out


## 맵 base의 안쪽(테두리 벽 한 칸 뺀 것)을 nx × ny로 이어 붙인다. 소품·도장도 옮겨 붙이고, 생물은 파티만.
static func tile_map(base: Dictionary, nx: int, ny: int, id: String) -> Dictionary:
	var rows: Array = base["rows"]
	var w: int = String(rows[0]).length()
	var h: int = rows.size()
	var iw := w - 2
	var ih := h - 2
	var out: Array = []
	var edge := "#".repeat(iw * nx + 2)
	out.append(edge)
	for ty in ny:
		for y in range(1, h - 1):
			var line := "#"
			for tx in nx:
				line += String(rows[y]).substr(1, iw)
			out.append(line + "#")
	out.append(edge)
	var m: Dictionary = base.duplicate(true)
	m["id"] = id
	m["rows"] = out
	var shift := func(at: Array, tx: int, ty: int) -> Array: return [int(at[0]) + tx * iw, int(at[1]) + ty * ih]
	var props: Array = []
	var stamps: Array = []
	for tx in nx:
		for ty in ny:
			for p: Dictionary in base.get("art", {}).get("props", []):
				var q := p.duplicate(true)
				q["at"] = shift.call(p["at"], tx, ty)
				props.append(q)
			for st: Dictionary in base.get("stamps", []):
				var q2 := st.duplicate(true)
				q2["at"] = shift.call(st["at"], tx, ty)
				stamps.append(q2)
	m["art"]["props"] = props
	if base.has("stamps"):
		m["stamps"] = stamps
	for k in ["objects", "zones", "discoveries", "zone_rewards", "traps", "examines", "light_rects", "flag_rects", "flags", "transitions"]:
		m.erase(k)
	var ls: Array = []
	for tx in nx:
		for ty in ny:
			for l: Dictionary in base.get("light_sources", []):
				var q3 := l.duplicate(true)
				q3["id"] = "%s_%d_%d" % [l["id"], tx, ty]
				q3["cell"] = shift.call(l["cell"], tx, ty)
				ls.append(q3)
	m["light_sources"] = ls
	m["spawns"] = base.get("spawns", []).filter(func(s: Dictionary) -> bool: return not s.has("monster")).slice(0, 4)
	return m


func _count_nodes(n: Node) -> int:
	var c := 1
	for ch in n.get_children():
		c += _count_nodes(ch)
	return c


func _run() -> void:
	MapView = load("res://scenes/battle/map_view.gd")
	MapLoader = load("res://scripts/rules/map_loader.gd")
	Roster = load("res://scenes/battle/test_roster.gd")
	DungeonKit = load("res://scenes/kit/dungeon_kit.gd")
	var a := _args()
	var base_id: String = a.get("base", "hill_path")
	var t: PackedStringArray = String(a.get("tiles", "7x11")).split("x")
	var pixel: bool = a.get("pixel", "1") != "0"
	DungeonKit.art_dir = "res://assets/pixel_kit" if pixel else ""
	MapView.art_dots = 32.0 if pixel else 0.0
	MapView.reflect_doubles = pixel
	# 자연 지형 계산 기억(user:// 파일)은 기본 끔 — 계산 시간을 잰다. --terrain_cache=1이면 켬(두 번째 실행부터 기억에서)
	load("res://scenes/battle/terrain_natural.gd").cache_on = a.get("terrain_cache", "0") != "0"
	var db: Node = root.get_node("RulesDB")
	var id := "perf_%s" % base_id
	var base_map: Dictionary = db.get_entry("map", base_id)
	# 도형 층 맵이거나 1×1이면 그대로(이어 붙이기는 글자 지도만)
	var big: Dictionary = base_map.duplicate(true) if (not base_map.has("rows") or (int(t[0]) == 1 and int(t[1]) == 1)) else tile_map(base_map, int(t[0]), int(t[1]), id)
	big["id"] = id
	db._entries["map"][id] = big
	var t0 := Time.get_ticks_msec()
	var b: Dictionary = Roster.build(id, 1)
	var t_rules := Time.get_ticks_msec() - t0
	var g: Node = b["world"]["grid"]
	for n: Node in [g, b["world"]["surfaces"]]:
		root.add_child(n)
	var sorted := Node3D.new()
	root.add_child(sorted)
	var mv: Node3D = MapView.new()
	root.add_child(mv)
	MapView.profile_on = true
	MapView.profile = {}
	t0 = Time.get_ticks_msec()
	mv.build(g, sorted, big)
	var t_build := Time.get_ticks_msec() - t0
	print("== %s %dx%d (pixel %s) ==" % [id, g.size.x, g.size.y, str(pixel)])
	print("rules load %d ms, view build %d ms, nodes %d (sorted %d)" % [t_rules, t_build, _count_nodes(mv) + _count_nodes(sorted), _count_nodes(sorted)])
	var keys: Array = MapView.profile.keys()
	keys.sort_custom(func(x: String, y: String) -> bool: return float(MapView.profile[x]) > float(MapView.profile[y]))
	for k: String in keys:
		print("  %-18s %8.1f ms" % [k, float(MapView.profile[k])])
	if mv.natural != null:
		var nat: RefCounted = mv.natural
		print("natural hash h %d pos %d nrm %d steep %d ao %d shadow %d vh %d" % [hash(nat._h), hash(nat._pos),
			hash(nat._nrm), hash(nat._steep), hash(nat._ao), hash(nat._shadow), hash(nat.vh)])
	if not mv.lighting.is_empty():
		print("lighting hash glow %d info %d shadow %d" % [hash(mv.lighting["glow"].get_image().get_data()), hash(mv.lighting["info"].get_image().get_data()), hash(mv.lighting["shadow"].get_image().get_data())])
	if a.has("only_build"):
		quit()
		return
	MapView.profile = {}
	t0 = Time.get_ticks_usec()
	mv.refresh()
	print("refresh (no change) %.1f ms  %s" % [float(Time.get_ticks_usec() - t0) / 1000.0, str(MapView.profile)])
	var p: Node = b["party"][0]
	var pc: Vector2i = g.cell_of(p)
	var target := pc + Vector2i(3, 0)
	MapView.profile = {}
	b["world"]["surfaces"].place_surface([target], "grease", {"turns": 3})
	t0 = Time.get_ticks_usec()
	mv.refresh()
	print("refresh (one surface) %.1f ms  %s" % [float(Time.get_ticks_usec() - t0) / 1000.0, str(MapView.profile)])
	MapView.profile = {}
	g.set_base_light(target, 0)
	t0 = Time.get_ticks_usec()
	mv.refresh()
	print("refresh (one light) %.1f ms  %s" % [float(Time.get_ticks_usec() - t0) / 1000.0, str(MapView.profile)])
	var far := Vector2i(g.size.x - 4, g.size.y - 4)
	while g.blocks_movement(far) and far.x > 1:
		far.x -= 1
	t0 = Time.get_ticks_usec()
	var r: Dictionary = g.find_path(p, far)
	print("path far %s len %d: %.1f ms" % [str(far), r.get("path", []).size(), float(Time.get_ticks_usec() - t0) / 1000.0])
	t0 = Time.get_ticks_usec()
	r = g.find_path(p, far)
	print("path far again (걸음 기억 찬 뒤): %.1f ms" % [float(Time.get_ticks_usec() - t0) / 1000.0])
	t0 = Time.get_ticks_usec()
	r = g.find_path(p, Vector2i(0, 0))
	print("path unreachable: %.1f ms" % [float(Time.get_ticks_usec() - t0) / 1000.0])
	t0 = Time.get_ticks_usec()
	r = g.find_path(p, pc + Vector2i(6, 2), 60)
	print("path short (max 60): %.1f ms" % [float(Time.get_ticks_usec() - t0) / 1000.0])
	# 열린 들판(같은 크기, 벽 몇 군데) 끝에서 끝까지
	var rows: Array = []
	for y in g.size.y:
		var line := ""
		for x in g.size.x:
			line += "#" if (x % 13 == 6 and y % 9 != 0) else "."
		rows.append(line)
	var open_g: Node = load("res://scripts/rules/grid_world.gd").new().setup_from_rows(rows)
	root.add_child(open_g)
	open_g.place(p, Vector2i(0, 0))
	t0 = Time.get_ticks_usec()
	r = open_g.find_path(p, Vector2i(g.size.x - 1, g.size.y - 1))
	print("path open field corner-to-corner len %d: %.1f ms" % [r.get("path", []).size(), float(Time.get_ticks_usec() - t0) / 1000.0])
	t0 = Time.get_ticks_usec()
	r = open_g.find_path(p, Vector2i(g.size.x - 1, g.size.y - 1))
	print("path open field again: %.1f ms" % [float(Time.get_ticks_usec() - t0) / 1000.0])
	quit()

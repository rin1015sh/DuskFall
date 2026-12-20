extends SceneTree
## 맵 칸 글자 찍기(소품 자리 고를 때): 사각 안 칸마다 한 글자 — 높이(0~9, a=10 …), 벽 #, 막힘 x, 물체 o, 물 ~, 그림 소품 p, 오르기 ^, 생물 자리 @, 길 바닥(흙·자갈·박석) =.
## 실행: godot --headless --path . -s res://tools/map_cells.gd -- --map=<id> --rect=x0,y0,x1,y1
##       --out=<txt>: 맵 전체를 머리줄 없이 파일로(tools/style_lab/ruin/dress_maps.py가 소품 자리 점검에 읽는다)


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var a := {}
	for s: String in OS.get_cmdline_user_args():
		var kv := s.trim_prefix("--").split("=", true, 1)
		a[kv[0]] = kv[1] if kv.size() > 1 else "1"
	var map: Dictionary = root.get_node("RulesDB").get_entry("map", String(a.get("map", "")))
	var grid: Node = load("res://scripts/rules/grid_world.gd").new()
	var surf: Node = load("res://scripts/rules/surface_system.gd").new()
	surf.setup(grid)
	root.add_child(grid)
	root.add_child(surf)
	load("res://scripts/rules/map_loader.gd").load_into(grid, surf, map)
	for c: Array in map.get("art", {}).get("ruin_block", []):  # 유적 소품이 단 막힘은 빼고 찍는다(다시 놓을 때 바닥으로 보이게)
		grid.set_flag(Vector2i(int(c[0]), int(c[1])), "impassable", false)
	var r: PackedStringArray = String(a.get("rect", "0,0,20,20")).split(",")
	if a.has("out"):
		r = PackedStringArray(["0", "0", str(grid.size.x - 1), str(grid.size.y - 1)])
	var rows := PackedStringArray()
	var table: Dictionary = load("res://scripts/rules/map_shapes.gd").bake(map) if map.has("layers") else {}
	var roads := ["floor_dirt", "street_gravel", "floor_cobble", "ground_mud"]
	var props := {}
	for p: Dictionary in map.get("art", {}).get("props", []):
		props[Vector2i(int(p["at"][0]), int(p["at"][1]))] = true
	var spots := {}
	for sp: Dictionary in map.get("spawns", []):
		if sp.has("cell"):
			spots[Vector2i(int(sp["cell"][0]), int(sp["cell"][1]))] = true
	var head := "     "
	for x in range(int(r[0]), int(r[2]) + 1):
		head += str(x % 10)
	if not a.has("out"):
		print(head)
	for y in range(int(r[1]), int(r[3]) + 1):
		var line := "%4d " % y
		for x in range(int(r[0]), int(r[2]) + 1):
			var c := Vector2i(x, y)
			var ch := "0123456789abcdefg"[clampi(grid.height(c), 0, 16)]
			if grid.has_flag(c, "wall"):
				ch = "#"
			elif spots.has(c):
				ch = "@"
			elif not grid.object_at(c).is_empty():
				ch = "o"
			elif props.has(c):
				ch = "p"
			elif grid.has_flag(c, "impassable"):
				ch = "x"
			elif grid.surface_id(c).contains("water"):
				ch = "~"
			elif grid.has_flag(c, "climb"):
				ch = "^"
			elif not table.is_empty() and x < int(table["w"]) and y < int(table["h"]) and String(table["floor"][y * int(table["w"]) + x]) in roads:
				ch = "="
			line += ch
		rows.append(line.substr(5))
		if not a.has("out"):
			print(line)
	if a.has("out"):
		var f := FileAccess.open(String(a["out"]), FileAccess.WRITE)
		f.store_string("\n".join(rows) + "\n")
	quit(0)

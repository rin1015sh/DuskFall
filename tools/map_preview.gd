extends SceneTree
## 맵 미리보기(위에서 본 그림, 몇 초): 칸 표를 굽고 격자에 옮겨 PNG로. 레이아웃을 빨리 돌려 보고 실제 화면 캡처는 마지막에.
## 실행: godot --headless --path . -s res://tools/map_preview.gd -- --map=<id> --out=<png> [--px=6]
##       --file=<맵 json 경로>(data에 넣기 전 초안)
## 그림: 재질 색 × 높이(높을수록 밝게, 북서쪽 빛 음영), 벽 검정, 통행 막힘(나무 등) 짙은 초록 점, 물·표면 색,
##       어려운 지형 점무늬, 절벽(높이 차 2↑) 검은 선, 오르기 지점 노란 점, 전투 구역 빨간 테두리,
##       생물 자리(파티 하늘색·몬스터 빨강·NPC 흰색), 맵 이동 자주색, 걸어서 닿지 않는 바닥 빗금.
## 출력: 크기·닿지 않는 곳 목록(맵 점검 map_check.gd).

const MAT_COLORS := {"stone": Color("#8a8a84"), "earth": Color("#8c6c45"), "grass": Color("#5f8a3c"), "brush": Color("#4c7032"),
	"wood": Color("#9a7448"), "metal": Color("#7a8088"), "cloth": Color("#9a6a7a"), "glass": Color("#9ac0c8"), "burnt_ground": Color("#3c3430")}
const SURF_COLORS := {"water": Color("#3a6ea8"), "deep_water": Color("#24508a"), "electrified_water": Color("#5aa0e0"), "ice": Color("#b8dcf0"),
	"mud": Color("#5a4630"), "oil": Color("#1e1a16"), "blood": Color("#6a1a1e"), "acid": Color("#7aa040"), "poison": Color("#5a7a40"),
	"grease": Color("#4a4030"), "fire": Color("#e07020"), "web": Color("#d0d0d0"), "thorns": Color("#3a5a20"), "slow_time": Color("#d8b070")}


func _initialize() -> void:
	call_deferred("_run")


func _args() -> Dictionary:
	var out := {}
	for a: String in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		out[kv[0]] = kv[1] if kv.size() > 1 else "1"
	return out


func _run() -> void:
	var a := _args()
	var db: Node = root.get_node("RulesDB")
	var map: Dictionary
	if a.has("file"):
		var j: Variant = JSON.parse_string(FileAccess.get_file_as_string(a["file"]))
		map = j if j is Dictionary else {}
	else:
		map = db.get_entry("map", String(a.get("map", "")))
	if map.is_empty():
		printerr("맵이 없다: ", a.get("map", a.get("file", "")))
		quit(1)
		return
	var out: String = a.get("out", "user://map_preview.png")
	var px := int(a.get("px", "6"))
	var t0 := Time.get_ticks_msec()
	var grid: Node = load("res://scripts/rules/grid_world.gd").new()
	var surf: Node = load("res://scripts/rules/surface_system.gd").new()
	surf.setup(grid)
	root.add_child(grid)
	root.add_child(surf)
	load("res://scripts/rules/map_loader.gd").load_into(grid, surf, map)
	var table: Dictionary = load("res://scripts/rules/map_shapes.gd").bake(map)
	var check: Dictionary = load("res://scripts/rules/map_check.gd").run(grid, map)
	var img := draw(grid, map, table, check, px)
	img.save_png(out)
	print("%s %d×%d칸 → %s (%d ms)" % [map.get("id", "?"), grid.size.x, grid.size.y, out, Time.get_ticks_msec() - t0])
	for u: Array in check["unreached"]:
		print("  걸어서 닿지 않음: %s %s" % [u[0], str(u[1])])
	for u: Array in check["big_blocked"]:
		print("  2×2 생물 길 없음: %s" % u[0])
	print("  닿지 않는 바닥 칸 %d" % check["isolated"])
	quit()


## 바닥 그림 id의 낱말로 색(없으면 재질 색)
const FLOOR_WORDS := [["grass", "#5f8a3c"], ["meadow", "#6a9440"], ["moss", "#4f7a3a"], ["thicket", "#4c7032"], ["leaves", "#7a6a30"],
	["dirt", "#8c6c45"], ["mud", "#5a4630"], ["sand", "#c0a870"], ["gravel", "#8a8270"], ["ash", "#3c3430"], ["snow", "#e0e8ec"],
	["wood", "#9a7448"], ["plank", "#9a7448"], ["cobble", "#7c7a72"], ["brick", "#8a5a48"], ["flag", "#8a8a84"], ["stone", "#8a8a84"],
	["cave", "#5a5650"], ["water", "#3a6ea8"]]


static func _floor_color(fid: String, mat: String) -> Color:
	for row: Array in FLOOR_WORDS:
		if fid.contains(String(row[0])):
			return Color(String(row[1]))
	return MAT_COLORS.get(mat, Color("#a0a0a0"))


static func draw(grid: Node, map: Dictionary, table: Dictionary, check: Dictionary, px: int) -> Image:
	var w: int = grid.size.x
	var h: int = grid.size.y
	var img := Image.create(w * px, h * px, false, Image.FORMAT_RGB8)
	var maxh := 1
	for c: Vector2i in grid.all_cells():
		maxh = maxi(maxh, grid.height(c))
	var reached: Dictionary = check.get("reached", {})
	for c: Vector2i in grid.all_cells():
		var col: Color
		if grid.has_flag(c, "wall"):
			col = Color("#26221e")
		else:
			col = _floor_color(String(table["floor"][c.y * w + c.x]) if c.x < int(table["w"]) and c.y < int(table["h"]) else "", grid.material(c))
			var sid: String = grid.surface_id(c)
			if SURF_COLORS.has(sid):
				col = SURF_COLORS[sid]
			var hk := 0.72 + 0.4 * float(grid.height(c)) / maxh
			var nw := c + Vector2i(-1, -1)
			if grid.in_bounds(nw) and not grid.has_flag(nw, "wall"):
				hk += 0.06 * clampi(grid.height(c) - grid.height(nw), -2, 2)
			col = Color(col.r * hk, col.g * hk, col.b * hk)
			if grid.light_at(c) == 0:
				col = col.darkened(0.45)
			elif grid.light_at(c) == 1:
				col = col.darkened(0.2)
		img.fill_rect(Rect2i(c * px, Vector2i(px, px)), col)
		var o := c * px
		if grid.has_flag(c, "impassable") and not grid.has_flag(c, "wall"):
			img.fill_rect(Rect2i(o + Vector2i(px / 4, px / 4), Vector2i(maxi(px / 2, 1), maxi(px / 2, 1))), Color("#1c3a1a"))
		if grid.is_difficult(c):
			for k in range(0, px, 3):
				img.set_pixel(o.x + k, o.y + (k * 2) % px, Color(0, 0, 0))
		if not grid.blocks_movement(c) and not reached.is_empty() and not reached.has(c):
			for k in px:
				img.set_pixel(o.x + k, o.y + k, Color("#ff40a0"))
		if grid.has_flag(c, "climb"):
			img.fill_rect(Rect2i(o + Vector2i(px / 2 - 1, px / 2 - 1), Vector2i(2, 2)), Color("#ffe040"))
		# 절벽: 오른쪽·아래 이웃과 높이 차 2↑
		for d: Vector2i in [Vector2i.RIGHT, Vector2i.DOWN]:
			var n := c + d
			if grid.in_bounds(n) and not grid.has_flag(n, "wall") and not grid.has_flag(c, "wall") and absi(grid.height(n) - grid.height(c)) >= 2:
				if d == Vector2i.RIGHT:
					img.fill_rect(Rect2i(o + Vector2i(px - 1, 0), Vector2i(1, px)), Color(0, 0, 0))
				else:
					img.fill_rect(Rect2i(o + Vector2i(0, px - 1), Vector2i(px, 1)), Color(0, 0, 0))
		# 전투 구역 테두리
		for z: String in grid.zones(c):
			for d2: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
				var n2 := c + d2
				if grid.in_bounds(n2) and grid.zones(n2).has(z):
					continue
				var r := Rect2i(o, Vector2i(px, 1))
				match d2:
					Vector2i.DOWN:
						r = Rect2i(o + Vector2i(0, px - 1), Vector2i(px, 1))
					Vector2i.LEFT:
						r = Rect2i(o, Vector2i(1, px))
					Vector2i.RIGHT:
						r = Rect2i(o + Vector2i(px - 1, 0), Vector2i(1, px))
				img.fill_rect(r, Color("#e03030"))
	# 소품(나무 등): 짙은 점
	for p: Dictionary in map.get("art", {}).get("props", []) + (table.get("props", []) as Array):
		var pc := Vector2i(int(p["at"][0]), int(p["at"][1]))
		if grid.in_bounds(pc):
			var col2 := Color("#163018") if String(p["id"]).begins_with("tree") else Color("#3a3a30")
			img.fill_rect(Rect2i(pc * px + Vector2i(1, 1), Vector2i(maxi(px - 2, 1), maxi(px - 2, 1))), col2)
	for tr: Dictionary in map.get("transitions", []):
		if tr.has("cell"):
			var tc := Vector2i(int(tr["cell"][0]), int(tr["cell"][1]))
			img.fill_rect(Rect2i(tc * px, Vector2i(px, px)), Color("#c040e0"))
	for s: Dictionary in map.get("spawns", []):
		var sc := Vector2i(int(s["cell"][0]), int(s["cell"][1]))
		var scol := Color("#ff3030") if s.has("monster") else (Color("#ffffff") if s.has("companion") or s.has("dialogue") else Color("#40e0ff"))
		img.fill_rect(Rect2i(sc * px + Vector2i(1, 1), Vector2i(maxi(px - 2, 1), maxi(px - 2, 1))), scol)
	return img

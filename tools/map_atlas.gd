extends SceneTree
## 맵 전체를 실제 게임 그림으로 한 장에 찍는다(아카이브 웹 뷰어용 — DuskFall_Content_Archive/_tools/build_web.py가 이 결과를 조각낸다).
## 실행: xvfb-run -a godot --path . --rendering-driver opengl3 --fixed-fps 60 -s res://tools/map_atlas.gd -- --map=<id> --cam=0,0 --zoom=0.5 --shot=- --frames=999999999 --atlas=<폴더> [--roofs=open|closed] [--only=main|<층 id>]
## 그림 1도트 = 1화소(1칸 = 가로 32·세로 25화소, 높이 1단계 = 위로 20화소). 결과: <폴더>/<맵>__<구역>.png + .json(왼쪽 위 도트, 칸 구역).
const DOT := 32.0
var s: Node
var args := {}
# 실행 중에 불러온다 — 이 파일을 읽을 때는 오토로드(RulesDB 등)가 아직 없다
var V: GDScript
var Floors: GDScript


func _initialize() -> void:
	for a: String in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		args[kv[0]] = kv[1] if kv.size() > 1 else "1"
	_run.call_deferred()


func _wait(n: int) -> void:
	for i in n:
		await process_frame


func _run() -> void:
	await process_frame
	V = load("res://scenes/battle/view3d.gd")
	Floors = load("res://scripts/rules/floor_links.gd")
	var sky: Shader = load("res://scenes/battle/void_sky.gdshader")  # 밑하늘은 카메라를 따라 밀린다 — 조각끼리 이어지게 한 자리에 붙인다
	sky.code = sky.code.replace("INV_VIEW_MATRIX[3].xyz", "vec3(40.0, 60.0, 40.0)")
	RenderingServer.render_loop_enabled = false  # 맵을 부르고 자리 잡는 동안은 그리지 않는다(빠르게). --fixed-fps 60과 함께 쓴다. GPU 입자를 쓰게 되면 뺄 것
	change_scene_to_file("res://scenes/battle/battle_scene.tscn")
	await _wait(3)
	for i in 2000:
		s = current_scene
		if s != null and s.get("pixel") != null and s.get("map_view") != null and s.world.has("grid") and s.selected != null:
			break
		await process_frame
	await _wait(25)
	if args.has("camp"):  # 캠프는 시작 자리가 없어 캠프로 갈 수 있는 맵에서 들어간다: --map=ember_road --camp
		await _wait(60)
		args["map"] = str(s.world["map_id"])
	RenderingServer.render_loop_enabled = true
	await _wait(3)
	DirAccess.make_dir_recursive_absolute(args["atlas"])
	for m: ShaderMaterial in s.pixel._light_mats:
		m.set_shader_parameter("vignette", 0.0)  # 화면 가장자리 어둠이 조각마다 찍히지 않게
	Engine.time_scale = 0.00001  # 물결·구름 그늘이 조각마다 어긋나지 않게 멈춘다
	var areas := [{"id": "main", "rect": Floors.view_rect(s.world, Vector2i(-1, -1))}]
	for f: Dictionary in s.world.get("floors", []):
		areas.append({"id": str(f["id"]), "rect": Floors.rect_of(f), "name": f.get("name", {}), "over": f.get("over", {})})
	if args.has("rect"):  # 한 자리만 빨리: --rect=x,y,너비,깊이 [--as=이름]
		var q := str(args["rect"]).split(",")
		areas = [{"id": str(args.get("as", "cut")), "rect": Rect2i(int(q[0]), int(q[1]), int(q[2]), int(q[3]))}]
		args.erase("only")
	var roofs0: String = s.map_view.bld_b.forced if s.map_view.bld_b != null else ""
	for a: Dictionary in areas:
		if not args.has("only") or str(args["only"]) == a["id"] or str(args["only"]) == "floors" and a["id"] != "main":
			if s.map_view.bld_b != null:  # 지붕 위 길(roof_of)은 밑의 집 지붕이 닫혀 있어야 게임과 같다
				var on_roof: bool = (s.map_view.map.get("art", {}).get("decks", []) as Array).any(func(d: Dictionary) -> bool: return d.has("roof_of") and (a["rect"] as Rect2i).intersects(Rect2i(int(d["rect"][0]), int(d["rect"][1]), int(d["rect"][2]), int(d["rect"][3]))))
				var want := "closed" if on_roof else roofs0
				if s.map_view.bld_b.forced != want:
					s.map_view.bld_b.forced = want
					Engine.time_scale = 1.0
					await _wait(40)
					Engine.time_scale = 0.00001
			await _area(a)
	quit()


func _area(a: Dictionary) -> void:
	var g: Node = s.world["grid"]
	var r: Rect2i = a["rect"]
	var top: float = r.position.y * V.SIN_P
	var low := INF
	var bottom: float = r.end.y * V.SIN_P
	for y in range(r.position.y, r.end.y):
		for x in range(r.position.x, r.end.x):
			var c := Vector2i(x, y)
			top = minf(top, y * V.SIN_P - V.cell_top(g, c) * V.COS_P)
			low = minf(low, float(g.height(c)))
	bottom -= low * V.COS_P
	for d: Dictionary in s.world.get("map", {}).get("movers", s.map_view.map.get("movers", [])):  # 구역 위로 솟은 큰 구조물의 머리가 잘리지 않게
		var c := Vector2i(floori(float(d["cell"][0]) + 0.5), floori(float(d["cell"][1]) + 0.5))
		if a["id"] == "main" and r.has_point(c) and d.has("h"):
			var h: float = float((d["h"] as Array).max()) if d["h"] is Array else float(d["h"])
			top = minf(top, (c.y + 0.5) * V.SIN_P - (g.height(c) + float(d.get("y", 0.0)) + h + 1.6) * V.COS_P)
	var o := Vector2i(r.position.x * 32, floori((top - 0.3) * DOT))
	var full := Image.create(r.size.x * 32, ceili(bottom * DOT) - o.y, false, Image.FORMAT_RGB8)
	var focus := r.get_center()
	if a["id"] == "main" and s.selected != null and r.has_point(g.cell_of(s.selected)):
		focus = g.cell_of(s.selected)
	for n: Node in s.map_view.get_children():
		if n.get("instant") != null and n.get("focus") is Callable:
			n.set("focus", func() -> Vector2i: return focus)  # 빛 대본은 한 자리 것으로 고정(조각마다 밝기가 다르지 않게)
	var step := Vector2i(int(args.get("sx", "832")), int(args.get("sy", "480")))
	var count := 0
	for ty in ceili(float(full.get_height()) / step.y):
		for tx in ceili(float(full.get_width()) / step.x):
			var mid := o + Vector2i(tx, ty) * step + step / 2
			s.follow = false
			# 높이까지 써서 가운데를 맞춘다(z가 구역 밖으로 나가면 화면이 붙잡는다)
			var z: float = clampf(mid.y / DOT / V.SIN_P, r.position.y + 0.01, r.end.y - 0.01)
			s.cam_target = Vector3(clampf(mid.x / DOT, r.position.x + 0.01, r.end.x - 0.01), (z * V.SIN_P - mid.y / DOT) / V.COS_P, z)
			s._apply_camera()
			s.pixel._pick_lamps()
			await _wait(2)
			await RenderingServer.frame_post_draw
			var im: Image = s.pixel.pvp.get_texture().get_image()
			im.convert(Image.FORMAT_RGB8)
			var at: Vector2i = s.pixel._post.get_shader_parameter("origin_px")
			var cell := Rect2i(o + Vector2i(tx, ty) * step, step)
			full.blit_rect(im, Rect2i(cell.position - at, step), cell.position - o)
			count += 1
	var base := "%s/%s__%s" % [args["atlas"], args["map"], a["id"]]
	full.save_png(base + ".png")
	var f := FileAccess.open(base + ".json", FileAccess.WRITE)
	f.store_string(JSON.stringify({"map": args["map"], "area": a["id"], "name": a.get("name", {}), "over": a.get("over", {}), "origin": [o.x, o.y], "size": [full.get_width(), full.get_height()], "rect": [r.position.x, r.position.y, r.size.x, r.size.y]}))
	f.close()
	print("찍음 ", base, " ", full.get_size(), " 조각 ", count, " ", Time.get_ticks_msec() / 1000, "초")

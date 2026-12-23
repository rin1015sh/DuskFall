extends SceneTree
## 시안을 실제 맵 화면에 세워 본다(게임 외곽선·빛·화면 마감 그대로 — 시안 확인용, 저장하지 않는다). 첫 줄 = 지금 게임 인형 + 시안.
##   xvfb-run -a godot --path . --rendering-driver opengl3 --resolution 1280x800 -s res://tools/char_lab/char_scene.gd -- --map=<맵> --create=0 --level=7 --at=x,y --out=<png>
## 자료를 읽은 뒤에 불러야 해서 preload를 쓰지 않는다(-s 실행은 오토로드보다 먼저 컴파일된다).
const FOOT := 0.18


func _initialize() -> void:
	_run()


func _arg(k: String, d: String) -> String:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--" + k + "="):
			return a.substr(k.length() + 3)
	return d


func _run() -> void:
	await process_frame
	var Concepts := load("res://tools/char_lab/concepts.gd")
	var Kit3D := load("res://scenes/kit/kit3d.gd")
	var V := load("res://scenes/battle/view3d.gd")
	change_scene_to_file(ProjectSettings.get_setting("application/run/main_scene"))
	var s: Node = null
	for i in 400:
		await process_frame
		s = current_scene
		if s != null and s.get("party") != null and not s.party.is_empty() and s.views.size() > 0:
			break
	var at := Vector2(float(_arg("at", "40,50").get_slice(",", 0)), float(_arg("at", "40,50").get_slice(",", 1)))
	for c: Node in s.views:
		s.views[c].visible = false
	var ids: Array = Concepts.LIST.map(func(c: Dictionary) -> String: return c["id"])
	for i in ids.size():
		var c: Dictionary = Concepts.by_id(ids[i])
		var p := at + Vector2((i % 6 - 2.5) * 1.9 + (0.0 if i < 6 else 0.5), 0.0 if i < 6 else 2.4)
		var vp := SubViewport.new()
		vp.transparent_bg = true
		vp.own_world_3d = true
		vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
		root.add_child(vp)
		var rig: Node3D = Concepts.make_rig(ids[i])
		vp.add_child(rig)
		rig.apply_look(Concepts.look_of(ids[i]))
		vp.size = rig.canvas_px()
		rig.set_facing([0, 5, 4, 0, 5, 4][i % 6])
		rig.pose("idle", 0.0)
		rig.set_process(false)
		var px: float = 2.0 / V.T / float(c.get("k", 1))
		var body := Node3D.new()
		body.position = Vector3(p.x, s.map_view.ground_at(p), p.y + FOOT)
		body.scale = Vector3(1, V.UPRIGHT, 1)
		s.map_view.sorted.add_child(body)
		var sp := Sprite3D.new()
		sp.texture = vp.get_texture()
		Kit3D.setup_sprite(sp, px)
		var sz := Vector2(vp.size)
		sp.position = (Vector3(0, sz.y * 0.5 - rig.foot_px(), 0) + Kit3D.footprint_shift(4.0)) * px
		sp.modulate = s.map_view._tint(Vector2i(p))
		body.add_child(sp)
		body.add_child(Kit3D.make_cast_shadow(sp, Vector2(sz.x * 0.5, sz.y - rig.foot_px()), sz, px, false))
	s.follow = false
	s.cam_target = Vector3(at.x, s.map_view.ground_at(at), at.y + 1.0) if s.cam_target is Vector3 else at
	for ch in s.get_children():
		if ch is CanvasLayer:
			ch.visible = false
	for i in 25:
		await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png(_arg("out", "user://char_scene.png"))
	print("시안 화면 저장")
	quit()

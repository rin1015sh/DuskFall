extends Node
## 시안 굽기: 시안마다 방향·동작 장면을 투명 PNG(1화소 = 1도트)로. 게임 데이터·그림은 건드리지 않는다.
##   xvfb-run -a godot --path . --rendering-driver opengl3 res://tools/char_lab/char_lab.tscn -- --out=<폴더>
const Concepts := preload("res://tools/char_lab/concepts.gd")
const DIRS := {"front": 0, "q": 5, "side": 2, "back": 3}


func _ready() -> void:
	var out := "user://char_lab"
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="):
			out = a.substr(6)
	var jobs: Array = []
	for c: Dictionary in Concepts.LIST:
		var id: String = c["id"]
		for dn: String in DIRS:
			jobs.append([id, false, DIRS[dn], "idle", 0.0, "%s_%s" % [id, dn]])
		for i in 8:
			jobs.append([id, false, 5, "walk", i / 8.0, "%s_walk%d" % [id, i]])
		var atk := "attack_ranged" if str(c.get("gear", {}).get("weapon", "")) == "longbow" else ("cast" if str(c.get("gear", {}).get("weapon", "")) in ["quarterstaff", ""] else "attack_slash")
		for i in 6:
			jobs.append([id, false, 5, atk, i / 6.0, "%s_atk%d" % [id, i]])
		for dn: String in ["front", "q"]:
			jobs.append([id, true, DIRS[dn], "idle", 0.0, "%s_ctl_%s" % [id, dn]])
	for start in range(0, jobs.size(), 24):
		var vps: Array = []
		for jb: Array in jobs.slice(start, start + 24):
			var vp := SubViewport.new()
			vp.transparent_bg = true
			vp.own_world_3d = true
			vp.msaa_3d = Viewport.MSAA_DISABLED
			vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
			add_child(vp)
			var d := Concepts.make_rig(jb[0], jb[1])
			vp.add_child(d)
			d.apply_look(Concepts.look_of(jb[0], jb[1]))
			vp.size = d.canvas_px()
			d.set_facing(jb[2])
			d.set_process(false)
			d.anim = jb[3]
			d.pose(jb[3], float(d.anims().get(jb[3], {}).get("length", 0.8)) * jb[4])
			vps.append([vp, jb[5]])
		for k in 3:
			await get_tree().process_frame
		await RenderingServer.frame_post_draw
		for v: Array in vps:
			(v[0] as SubViewport).get_texture().get_image().save_png(out + "/" + str(v[1]) + ".png")
			v[0].queue_free()
	print("시안 장면 ", jobs.size())
	get_tree().quit()

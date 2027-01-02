extends Node
## 걸음 재기(2027-01-02, 도트 글 02·03·04): 한 고리를 균등히 나눠 관절 자리를 읽는다.
##   xvfb-run -a godot --path . --rendering-driver opengl3 res://tools/check_gait.tscn -- [--species=human] [--anims=walk,run,sneak]
## 낸 값: 디딘 발이 몸 기준으로 뒤로 간 거리 ÷ 나아간 거리(1.0이면 안 미끄러짐), 골반 오르내림(도트), 고리 처음·끝 차이, 팔·다리 엇갈림 비율.
const Doll := preload("res://scenes/battle/doll_rig.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const Motion := preload("res://scenes/battle/actor_motion.gd")


func _arg(k: String, d: String) -> String:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--" + k + "="):
			return a.substr(k.length() + 3)
	return d


func _ready() -> void:
	for sp_id: String in _arg("species", "human,dwarf,halfling").split(","):
		var sp := Cutout.species_look(sp_id)
		var d: Node3D = Doll.new()
		d.dot = Doll.BASE_DOT
		add_child(d)
		d.apply_look({"template": str(sp.get("template", "medium")), "skin": str(sp.get("skin")), "hair": str(sp.get("hair")), "extras": [], "key": sp_id})
		d.set_process(false)
		d.set_facing(2)
		for nm: String in _arg("anims", "walk,run,sneak").split(","):
			_measure(d, sp_id, nm)
		d.queue_free()
	get_tree().quit()


func _measure(d: Node3D, sp_id: String, nm: String) -> void:
	var a: Dictionary = d.anims().get(nm, {})
	var length := float(a.get("length", 0.8))
	var fps := float(a.get("fps", 0.0))
	var n: int = roundi(length * fps) if fps > 0.0 else 12
	var at: Array = []
	for i in n + 1:
		d._pose_sig = ""
		d.pose(nm, length * (float(i) + 0.01) / n)
		at.append([_p(d, "foot_r"), _p(d, "foot_l"), _p(d, "hips"), _p(d, "elbow_r"), _p(d, "elbow_l")])
	var ahead: Vector3 = d.root.global_basis.z.normalized()
	var slid := 0.0
	var steps := 0
	var cross := 0
	var phases := 0
	var hy: Array = []
	var row: PackedStringArray = []
	for i in n:
		var p: Array = at[i]
		var q: Array = at[i + 1]
		var s := 0 if p[0].y + q[0].y < p[1].y + q[1].y else 1
		slid += -(q[s] - p[s]).dot(ahead)
		steps += 1
		hy.append(p[2].y)
		var leg: float = (p[0] - p[1]).dot(ahead)
		var arm: float = (p[3] - p[4]).dot(ahead)
		if absf(leg) > 3.0:
			phases += 1
			cross += 1 if leg * arm < 0.0 else 0
		row.append("%d/%d" % [roundi(p[0].y), roundi(p[1].y)])
	var go: float = float(Motion.STRIDE.get(nm, 1.27)) * Motion.leg_scale(d) * float(_arg("tile", "32"))
	print("GAIT %s.%s 장면 %d · 디딘 발 %.1f / 나아감 %.1f = %.2f · 골반 %.1f · 끝맞음 %.2f · 팔다리 엇갈림 %d/%d · 발 높이(오/왼) %s" % [sp_id, nm, n, slid, go, slid / go,
		hy.max() - hy.min(), (at[0][0] - at[n][0]).length(), cross, phases, " ".join(row)])


func _p(d: Node3D, id: String) -> Vector3:
	return (d.j[id] as Node3D).global_position

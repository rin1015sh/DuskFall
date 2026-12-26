extends "exec_dialogues.gd"
## 같은 대화를 세 번 열어 같은 길을 고르고 경험치·소지품 변화를 적는다(선택지 보상 반복 확인)
func _process(_d: float) -> bool:
	if _done:
		return true
	_done = true
	db = root.get_node("RulesDB")
	D = load("res://scripts/rules/dialogue.gd")
	WB = load("res://scripts/rules/world_builder.gd")
	for job: Array in [["lent_market", "lm_pim", "lm_pim", [0, 0]]]:
		var sid := ""
		for s: Dictionary in db.get_entry("map", job[0])["spawns"]:
			if s.get("dialogue", "") == job[1]:
				sid = s["id"]
		_build(job[0], sid, false)
		for t in 3:
			var b := _snap()
			var d: RefCounted = D.start(w, job[1], who, npc)
			var path := [d.node_id]
			for k: int in job[3]:
				d.choose(k)
				path.append(d.node_id)
			var a := _snap()
			print("REPEAT %s %d번째 길 %s 경험치 %d → %d" % [job[1], t + 1, path, b["xp"], a["xp"]])
	quit()
	return true

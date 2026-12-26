extends "res://tools/sim_story_walk.gd"
## 아카이브용: 맵에 닿을 때마다 저장 파일 하나를 남긴다(user://saves에 넣으면 그 자리에서 시작 — 11_Playtest_Scenarios)
func _row(when: String, map: String) -> void:
	super(when, map)
	if when != "arrive" or not args.has("saves"):
		return
	var n := rows.filter(func(r: Dictionary) -> bool: return r["when"] == "arrive").size()
	var snap: Dictionary = R["save_game"].snapshot(w)
	snap["meta"] = R["save_game"].header(w)
	snap["meta"]["time"] = 0
	var f := FileAccess.open("%s/%s_%02d_%s.json" % [args["saves"], args["route"], n, map], FileAccess.WRITE)
	f.store_string(JSON.stringify(snap))
	f.close()

extends "exec_dialogues.gd"
## 11_Playtest_Scenarios의 시험 항목을 엔진에서 미리 돌려 본다. --cases=<json> --out=<json> [--part=i/n]
## 항목마다: 맵을 짓고 시작 깃발을 켠 뒤 그 인물이 있는지, 말을 걸면 그 노드에서 시작하는지, 고를 말이 보이는지, 끝에 깃발이 켜지는지 본다.
var _last := ""
func _process(_d: float) -> bool:
	if _done:
		return true
	_done = true
	db = root.get_node("RulesDB")
	D = load("res://scripts/rules/dialogue.gd")
	WB = load("res://scripts/rules/world_builder.gd")
	var o := {}
	for a: String in OS.get_cmdline_user_args():
		o[a.trim_prefix("--").get_slice("=", 0)] = a.get_slice("=", 1)
	var L: Array = JSON.parse_string(FileAccess.get_file_as_string(o["cases"]))
	var i0 := L.size() * int(o["part"].get_slice("/", 0)) / int(o["part"].get_slice("/", 1))
	var i1 := L.size() * (int(o["part"].get_slice("/", 0)) + 1) / int(o["part"].get_slice("/", 1))
	var out := []
	for i in range(i0, i1):
		out.append(_case(L[i]))
	var f := FileAccess.open(o["out"], FileAccess.WRITE)
	f.store_string(JSON.stringify(out, " "))
	f.close()
	quit()
	return true

func _case(c: Dictionary) -> Dictionary:
	var r := {"id": c["id"], "ok": false, "why": "", "path": []}
	print("@@ ", c["id"])
	_build(c["map"], "", not c["recruit"].is_empty())
	var keep := []
	for p: Node in w["party"]:
		if COMP.has(str(p.name)) and not str(p.name) in c["recruit"]:
			w["grid"].remove(p) if w["grid"].has_method("remove") else null
		else:
			keep.append(p)
	w["party"] = keep
	ex.party = keep
	who = keep[0]
	for f: String in c["flags"]:
		w["flags"][f] = true
	load("res://scripts/rules/quests.gd").apply_flags(w)
	npc = null
	if c["npc"] != "":
		for n: Node in w["grid"].creatures():
			if str(n.name) == c["npc"]:
				npc = n
		if npc == null:
			r["why"] = "인물이 맵에 없음"
			return r
	var d: RefCounted = D.start(w, c["dialogue"], who, npc)
	if d == null:
		r["why"] = "대화가 열리지 않음"
		return r
	for s: Dictionary in c["steps"]:
		r["path"].append(d.node_id)
		if d.node_id != s["node"]:
			r["why"] = "노드 %s 대신 %s" % [s["node"], d.node_id]
			return r
		if not d.options().any(func(x: Dictionary) -> bool: return x["index"] == int(s["i"])):
			r["why"] = "%s의 %d번 말이 안 보임" % [s["node"], int(s["i"]) + 1]
			return r
		if s["roll"] > 0:
			root.get_node("Dice").force([int(s["roll"])])
		d.choose(int(s["i"]))
		root.get_node("Dice").clear_forced()
	r["path"].append(d.node_id)
	var miss: Array = c["expect"].filter(func(f: String) -> bool: return not w["flags"].has(f))
	r["fight"] = w.get("turns") != null and w["turns"].in_combat or npc != null and is_instance_valid(npc) and npc.team == "enemy"
	r["ok"] = miss.is_empty()
	if not miss.is_empty():
		r["why"] = "켜지지 않은 깃발: " + ", ".join(miss)
	return r

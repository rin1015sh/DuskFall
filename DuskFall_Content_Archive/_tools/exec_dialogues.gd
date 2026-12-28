extends SceneTree
## 모든 대화의 모든 선택지를 엔진(dialogue.gd)으로 실제 실행해 결과를 적는다. 게임 파일은 읽기만 한다.
##   godot --headless --path <게임 폴더> -s <이 파일> -- --out=<파일> --part=i/n
## 갈래마다: ①조건을 채우지 않았을 때 보이는가 ②깃발 조건을 채웠을 때 보이는가 ③골랐을 때 도착 노드·바뀐 것.
## 판정은 주사위를 20/1로 정해 성공·실패를 둘 다 돌린다.
const COMP := {"isern": ["ashbrook_vale", "isern"], "torvan": ["ashbrook_vale", "torvan"], "bruna": ["ashbrook_vale", "bruna"], "tis": ["ashbrook_vale", "tis"],
	"leonic": ["vartan_march", "leonic"], "orso": ["vartan_march", "orso"], "sayra": ["camp", "sayra"], "iren": ["house_of_evening", "iren"]}
const HARD := ["recruit", "leave_party", "travel", "hostile", "names_rite", "camp_revive", "law", "pocket", "pacify", "brand", "result_flags", "weaken"]
var _done := false
var db: Node
var w := {}
var ex: Node
var nodes: Array = []
var npc: Node
var who: Node
var D: Variant
var WB: Variant

func _process(_d: float) -> bool:
	if _done:
		return true
	_done = true
	db = root.get_node("RulesDB")
	D = load("res://scripts/rules/dialogue.gd")
	WB = load("res://scripts/rules/world_builder.gd")
	var out := ""
	var part := 0
	var parts := 1
	for a: String in OS.get_cmdline_user_args():
		if a.begins_with("--out="):
			out = a.substr(6)
		if a.begins_with("--part="):
			part = int(a.substr(7).get_slice("/", 0))
			parts = int(a.substr(7).get_slice("/", 1))
	var where := {}
	for m: String in db.ids("map"):
		for s: Dictionary in db.get_entry("map", m).get("spawns", []):
			if s.has("dialogue") and not where.has(s["dialogue"]):
				where[s["dialogue"]] = [m, s["id"]]
			for po: Dictionary in s.get("posts", []):
				if po.has("dialogue") and not where.has(po["dialogue"]):
					where[po["dialogue"]] = [m, s["id"]]
	var res := []
	var ids: Array = db.ids("dialogue")
	# 같은 맵끼리 모아 세계를 다시 짓는 수를 줄인다
	var jobs: Array = []
	for id: String in ids:
		var d: Dictionary = db.get_entry("dialogue", id)
		var m := "camp"
		var sid := ""
		if where.has(id):
			m = where[id][0]
			sid = where[id][1]
		else:
			var oe: Variant = d.get("on_enter", d.get("on_flags", d.get("on_spot", {})))
			if oe is Array:
				oe = oe[0]
			m = str(oe.get("map", "camp"))
			sid = str(oe.get("npc", ""))
			if d.has("companion_talk"):
				sid = str(d["companion_talk"]["who"])
		jobs.append([m, id, sid])
	jobs.sort_custom(func(a: Array, b: Array) -> bool: return str(a[0]) + str(a[1]) < str(b[0]) + str(b[1]))
	var n0 := jobs.size() * part / parts
	var n1 := jobs.size() * (part + 1) / parts
	for ji in range(n0, n1):
		var j: Array = jobs[ji]
		res.append(_run(j[0], j[1], j[2]))
	var f := FileAccess.open(out, FileAccess.WRITE)
	f.store_string(JSON.stringify(res))
	f.close()
	quit()
	return true

func _build(m: String, sid: String, with_comps: bool) -> void:
	for n: Variant in nodes:
		if is_instance_valid(n):
			n.free()
	nodes = []
	root.get_node("Dice").set_seed(7)
	var opts := {"level": 6}
	if m == "test_arena":
		opts["monster_for"] = func(s: String, mid: String) -> String: return mid if mid != "" or s in ["fighter", "cleric", "rogue", "wizard"] else "goblin_warrior"
	var b: Dictionary = WB.build(m, opts)
	w = b["world"]
	nodes = b["nodes"].duplicate()
	var g: Node = w["grid"]
	if w["party"].is_empty():  # 파티 자리가 없는 맵은 기본 파티를 만들어 세운다
		var BB: Variant = load("res://scripts/rules/character_builder.gd")
		for cid: String in ["fighter", "cleric", "rogue", "wizard"]:
			var c: Node = BB.build(BB.default_spec(cid, 6))["creature"]
			c.name = cid
			c.team = "party"
			w["party"].append(c)
			nodes.append(c)
			var at: Vector2i = w["spawn_cells"].values()[0]
			g.place(c, load("res://scripts/rules/story_spawns.gd")._free_near(g, at), 1)
	ex = load("res://scripts/rules/exploration.gd").new().setup(w, w["party"])
	nodes.append(ex)
	w["at_camp"] = db.get_entry("map", m).get("camp", false)
	w["flags"] = {}
	w["dialogue_tags"] = {}
	who = w["party"][0]
	npc = null
	if with_comps:
		for cn: String in COMP:
			var sp := {}
			for s: Dictionary in db.get_entry("map", COMP[cn][0])["spawns"]:
				if s["id"] == COMP[cn][1]:
					sp = s["companion"]
			if sp.is_empty():
				continue
			var c: Node = null
			for o: Node in g.creatures():
				if str(o.name) == cn:
					c = o
			if c == null:
				var BB: Variant = load("res://scripts/rules/character_builder.gd")
				c = BB.build(WB.companion_spec(sp, 6))["creature"]
				c.name = cn
				nodes.append(c)
				g.place(c, load("res://scripts/rules/story_spawns.gd")._free_near(g, g.cell_of(who)), 1)
			c.team = "party"
			if not c in w["party"]:
				w["party"].append(c)
			if not c in ex.party:
				ex.party.append(c)
	if sid != "":
		for o: Node in g.creatures():
			if str(o.name) == sid:
				npc = o
		if npc == null and w.get("held_spawns", {}).has(sid):
			var e: Dictionary = w["held_spawns"][sid]
			npc = e["c"]
			g.place(npc, load("res://scripts/rules/story_spawns.gd")._free_near(g, e["cell"]), 1)
	_reset()

func _reset() -> void:
	w["flags"] = {}
	w["dialogue_tags"] = {}
	w.erase("pending_ui")
	w.erase("pending_travel")
	w.erase("pending_dialogue")
	w.erase("wanted")
	who.inventory["gold"] = 3000
	w["stash"] = {}

func _ids(e: Array) -> Dictionary:
	var o := {}
	for x: Dictionary in e:
		o[x["type"]] = true
	return o

func _run(m: String, id: String, sid: String) -> Dictionary:
	var data: Dictionary = db.get_entry("dialogue", id)
	var has_recruit := false
	for n: Dictionary in data["nodes"]:
		for e: Dictionary in n.get("effects", []):
			has_recruit = has_recruit or e["type"] == "recruit"
	var with_comps := not has_recruit
	print("@@ ", id)
	_build(m, sid, with_comps)
	var out := {"id": id, "map": m, "npc": sid, "npc_found": npc != null, "nodes": {}, "options": []}
	var nn := {}
	for n: Dictionary in data["nodes"]:
		nn[n["id"]] = n
	for n: Dictionary in data["nodes"]:
		var opts: Array = n.get("options", [])
		for i in opts.size():
			var o: Dictionary = opts[i]
			var rolls: Array = [20, 1] if (o.has("check") or o.has("save")) else [0]
			for roll: int in rolls:
				_reset()
				print("@@ %s/%s/%d/%d" % [id, n["id"], i, roll])
				var d: RefCounted = D.start(w, id, who, npc)
				if d == null:
					out["error"] = "start가 null"
					_build(m, sid, with_comps)
					continue
				var rec := {"node": n["id"], "i": i, "roll": roll}
				var dirty := _heavy(nn[d.first_node])
				if dirty:
					_build(m, sid, with_comps)
					d = D.new()
					d.world = w
					d.data = data.duplicate(true)
					d.speaker = who
					d.npc = npc
				_reset()
				d.finished = false
				d.answer = {}
				d.node_id = n["id"]
				d.first_node = "-"
				var req: Array = o.get("requires", [])
				rec["visible_empty"] = d.options().any(func(x: Dictionary) -> bool: return x["index"] == i)
				var solvable := true
				for t: String in req:
					if t.begins_with("!"):
						continue
					var k := t.get_slice("|", 0)
					for alt: String in t.split("|"):
						if not ":" in alt and not alt.ends_with("_in_party"):
							k = alt
							break
					if ":" in k:
						solvable = false
					elif not k.ends_with("_in_party"):
						w["flags"][k] = true
				rec["flag_only"] = solvable
				rec["visible_met"] = d._open(o)
				if not rec["visible_met"]:  # 깃발만으로 못 채우는 조건(직업·소지품 등): 조건을 떼고 결과만 본다
					var d2: Dictionary = data.duplicate(true)
					for n2: Dictionary in d2["nodes"]:
						if n2["id"] == n["id"]:
							n2["options"][i].erase("requires")
							n2["options"][i].erase("cost_gold")
					d.data = d2
					rec["stripped"] = true
				for e: Dictionary in o.get("effects", []) + (nn[str(o.get("goto", o.get("success", "")))].get("effects", []) if nn.has(str(o.get("goto", o.get("success", "")))) else []):
					if e["type"] == "take_item":
						who.inventory[e["item"]] = int(e.get("count", 1)) + 1
				var before := _snap()
				if roll > 0:
					root.get_node("Dice").force([roll, roll])
				var r: Dictionary = d.choose(i)
				root.get_node("Dice").clear_forced()
				rec["ok"] = r.get("ok", false)
				rec["to"] = d.node_id if r.get("entered", false) else ""
				rec["finished"] = d.finished
				rec["outcome"] = d.outcome
				rec["reply"] = not d.answer.is_empty()
				if r.has("check"):
					rec["passed"] = r["check"]["success"]
				rec["delta"] = _diff(before, _snap())
				if w.has("pending_ui"):
					rec["ui"] = str(w["pending_ui"].keys()[0]) + ":" + (str(w["pending_ui"]["shop"]) if w["pending_ui"].has("shop") else "")
				if w.has("pending_travel"):
					rec["travel"] = w["pending_travel"]
				out["options"].append(rec)
				var arrive: Dictionary = nn.get(rec["to"], {})
				if _heavy(arrive) or HARD.any(func(t: String) -> bool: return _ids(o.get("effects", [])).has(t)):
					_build(m, sid, with_comps)
	return out

func _heavy(n: Dictionary) -> bool:
	var t := _ids(n.get("effects", []))
	return HARD.any(func(x: String) -> bool: return t.has(x))

func _snap() -> Dictionary:
	var inv := {}
	for c: Node in w["party"]:
		for k: String in c.inventory:
			inv[k] = int(inv.get(k, 0)) + int(c.inventory[k])
	for k: String in w.get("stash", {}):
		inv[k] = int(inv.get(k, 0)) + int(w["stash"][k])
	var teams := {}
	for c: Node in w["grid"].creatures():
		teams[str(c.name)] = c.team
	return {"flags": w["flags"].keys(), "tags": w["dialogue_tags"].keys(), "inv": inv, "xp": int(w.get("xp", 0)), "teams": teams,
		"party": w["party"].map(func(c: Node) -> String: return str(c.name)), "roster": w.get("roster", []).map(func(c: Node) -> String: return str(c.name)),
		"combat": w.get("turns") != null and w["turns"].in_combat}

func _diff(a: Dictionary, b: Dictionary) -> Dictionary:
	var o := {}
	for k: String in ["flags", "tags", "party", "roster"]:
		var add: Array = b[k].filter(func(x: String) -> bool: return not x in a[k])
		var rem: Array = a[k].filter(func(x: String) -> bool: return not x in b[k])
		if not add.is_empty():
			o[k + "+"] = add
		if not rem.is_empty():
			o[k + "-"] = rem
	var iv := {}
	for k: String in a["inv"].merged(b["inv"]):
		var df := int(b["inv"].get(k, 0)) - int(a["inv"].get(k, 0))
		if df != 0:
			iv[k] = df
	if not iv.is_empty():
		o["inv"] = iv
	if a["xp"] != b["xp"]:
		o["xp"] = b["xp"] - a["xp"]
	var tm := {}
	for k: String in b["teams"]:
		if a["teams"].has(k) and a["teams"][k] != b["teams"][k]:
			tm[k] = b["teams"][k]
	if not tm.is_empty():
		o["teams"] = tm
	if b["combat"] != a["combat"]:
		o["combat"] = b["combat"]
	return o

extends RefCounted
## 이야기 통주행의 말하기(tools/sim_story_walk.gd가 쓴다). 선택지를 골라 가는 길(policy)의 끝 노드로 간다:
##   먼저 묻지 않은 것을 다 묻고(min이면 건너뜀), 끝 노드마다 효과로 점수를 매겨 가장 높은 곳으로. want {대화: 노드}가 있으면 그 노드로.
##   판정은 성공·실패를 정해 두고 굴린다(주사위 강제) — 갈래를 보려는 것이지 운을 보려는 것이 아니다.

var sim: RefCounted
var _who: Node = null  # 지금 말하는 사람(말머리 토큰 조건)
var cross := false  # 막을 넘어도 되는가(맵을 다 본 뒤에만)


func talk(id: String, npc: Variant, speaker: Node, why: String) -> void:
	var w: Dictionary = sim.w
	if npc != null and not is_instance_valid(npc):
		npc = null
	if speaker == npc:
		for p: Node in w["party"]:
			if p != npc and not p.dead:
				speaker = p
				break
	_who = speaker
	var D: Variant = sim.R["dialogue"]
	var data: Dictionary = sim._db().get_entry("dialogue", id)
	_force_autos(data, D.start_node(w, data), [])
	var d: RefCounted = D.start(w, id, speaker, npc)
	sim._dice().clear_forced()
	if d == null:
		sim.bug("[이상] 대화 %s가 안 열린다" % id)
		return
	if npc != null and npc.team == "enemy":
		npc.set_meta("dialogue_done", true)
	if npc != null and npc.dead:
		sim.bug("[이상] 죽은 %s와 대화 %s" % [npc.name, id])
	var path: Array = [d.node_id]
	var seen := {d.node_id: 1}
	var guard := 0
	while not d.finished and guard < 80:
		guard += 1
		_check_text(id, d)
		var opts: Array = d.options()
		if opts.is_empty():
			sim.bug("[막힘] 대화 %s 노드 %s: 고를 것이 없다" % [id, d.node_id])
			break
		var pick := _pick(id, d, opts, seen)
		var o: Dictionary = d.node().get("options", [])[pick["index"]] if pick["index"] < d.node().get("options", []).size() else {}
		var checked: bool = o.has("check") or o.has("save")
		_force_autos(d.data, str(o.get("success" if pick["ok"] else "fail", "")) if checked else str(o.get("goto", "")), [20 if pick["ok"] else 1] if checked else [])
		var res: Dictionary = d.choose(pick["index"])
		sim._dice().clear_forced()
		if not res["ok"]:
			sim.bug("[이상] 대화 %s: %s" % [id, res.get("reason", "")])
			break
		path.append(d.node_id)
		seen[d.node_id] = int(seen.get(d.node_id, 0)) + 1
	if guard >= 80:
		sim.bug("[막힘] 대화 %s가 끝나지 않는다: %s" % [id, "→".join(path.slice(-8))])
	sim.talks.append("%s (%s, %s): %s" % [id, w["map_id"], why, "→".join(path)])
	sim.log_line("대화 " + sim.talks[-1])


## 다음 노드의 자동 판정(통찰·지식)이 모두 붙게 d20을 정해 둔다. first = 이번 선택지 판정의 눈
func _force_autos(data: Dictionary, node: String, first: Array) -> void:
	sim._dice().clear_forced()
	var v: Array = first.duplicate()
	for n: Dictionary in data["nodes"]:
		if n["id"] == node:
			for a: Dictionary in n.get("auto", []):
				if not sim.w.get("dialogue_tags", {}).has(a["tag"]):
					v.append(20)
	sim._dice().force(v)


func _check_text(id: String, d: RefCounted) -> void:
	var t: Dictionary = d.text()
	if str(t.get("ko", "")).strip_edges() == "" or str(t.get("en", "")).strip_edges() == "":
		sim.bug("[이상] 대화 %s 노드 %s 글이 비었다" % [id, d.node_id])


func _nodes(d: RefCounted) -> Dictionary:
	var out := {}
	for n: Dictionary in d.data["nodes"]:
		out[n["id"]] = n
	return out


func _open(o: Dictionary) -> bool:
	var w: Dictionary = sim.w
	return sim.R["dialogue"].requires_met(w, o.get("requires", []), _who) and sim.R["interact"].count(w, "gold") >= int(o.get("cost_gold", 0))


func _outs(o: Dictionary) -> Array:
	if o.has("check") or o.has("save"):
		return [[str(o["success"]), true], [str(o["fail"]), false]]
	return [[str(o.get("goto", "")), true]]


func _is_end(n: Dictionary) -> bool:
	return n.get("end", false) or n.get("options", []).is_empty()


## {"index", "ok"}: 이번에 고를 것과 판정 결과
func _pick(id: String, d: RefCounted, opts: Array, seen: Dictionary) -> Dictionary:
	var ns := _nodes(d)
	var here: Array = ns[d.node_id].get("options", [])
	var idx: Array = opts.map(func(o: Dictionary) -> int: return int(o["index"])).filter(func(i: int) -> bool: return i < here.size())
	if (not sim.policy.get("min", false) or str(sim.w["map_id"]) in sim.policy.get("explore", [])) and not sim.policy.get("want", {}).has(id):
		for i: int in idx:
			for g: Array in _outs(here[i]):
				if g[1] and g[0] != "" and not seen.has(g[0]) and not _is_end(ns[g[0]]) and not here[i].has("check") and not _shop(here[i]) and score(ns[g[0]]) >= 0:
					return {"index": i, "ok": true}
	# 끝 노드들: 여기서부터 넓게 찾기(같은 노드는 한 번) — 첫 걸음을 기억한다
	var want := str(sim.policy.get("want", {}).get(id, ""))
	var best := {}
	var best_s := -1.0e9
	var queue: Array = []
	var visited := {}
	for i: int in idx:
		for g: Array in _outs(here[i]):
			queue.append([g[0], {"index": i, "ok": g[1]}, 1, score_opt(here[i]) - (0.0 if g[1] else 0.5)])
	while not queue.is_empty():
		var q: Array = queue.pop_front()
		if q[0] == "":
			if q[3] - q[2] * 0.01 > best_s:
				best_s = q[3] - q[2] * 0.01
				best = q[1]
			continue
		if visited.has(q[0]):
			continue
		visited[q[0]] = true
		var n: Dictionary = ns[q[0]]
		var s: float = q[3] + score(n) - q[2] * 0.01 + (1000.0 if q[0] == want else 0.0)
		if _is_end(n) or q[0] == want:
			if s > best_s:
				best_s = s
				best = q[1]
			if _is_end(n):
				continue
		for o: Dictionary in n.get("options", []):
			if _open(o):
				for g: Array in _outs(o):
					queue.append([g[0], q[1], q[2] + 1, q[3] + score(n) + score_opt(o) - (0.0 if g[1] else 0.5)])
	return best if not best.is_empty() else {"index": idx[0], "ok": true}


func _shop(o: Dictionary) -> bool:
	return o.get("effects", []).any(func(e: Dictionary) -> bool: return str(e["type"]) in ["open_shop", "play_table", "camp_revive", "open_respec"])


func score_opt(o: Dictionary) -> float:
	return -30.0 if _shop(o) or int(o.get("cost_gold", 0)) > 0 else score(o)


func score(n: Dictionary) -> float:
	var p: Dictionary = sim.policy
	var s := 0.0
	for e: Dictionary in n.get("effects", []):
		match str(e["type"]):
			"recruit":
				s += 100.0 if p.get("recruit", false) else -200.0
			"pacify":
				s += 60.0 if p["style"] == "talk" else -20.0
			"hostile":
				s += -80.0 if p["style"] == "talk" else 80.0
			"xp":
				s += minf(float(e["add"]) / 10.0, 30.0)
			"leave_party":
				s += 60.0 if p.get("leave", false) else -60.0
			"travel":
				s += 200.0 if cross else -200.0
			"give_item":
				s += 10.0
			"gold":
				s += clampf(float(e["add"]) / 40.0, -8.0, 8.0)
			"set_flag":
				var f := str(e["flag"])
				if f == "act3_walked_away":
					s -= 400.0
				elif f == "world_endless":
					s -= 30.0
				elif f == "act2_started" or f == "act3_started":
					s += 0.0
				elif not sim.w.get("flags", {}).has(f):  # 이미 켜진 것은 다시 좋지 않다(같은 물음을 맴돌지 않게)
					s += 2.0
	return s

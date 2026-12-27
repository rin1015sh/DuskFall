extends RefCounted
## 문을 닫은 날(2026-12-27 — 일곱째 관문): 15년 전 토르방의 여섯 턴. 데이터 data/content/gate_days.json, 화면 scenes/ui/gate_day_view.gd.
##   한 턴에 한 사람씩 문 밖으로 내보낸다. cost 2인 사람은 두 턴이 든다. 마지막 한 턴은 늘 같은 사람의 것이라 고를 수 없다 — 문은 반드시 닫힌다.
##   child: 남은 턴이 seen 이하가 되면 멀리서 보인다. 가려고 하면 붙잡혀 한 턴을 잃는다(한 번).
##   끝나면 깃발 gate_day_done · gd_out_<id>, 아이에게 가려 했으면 gate_day_tried. 나간 사람은 지금 세상 어딘가에 있고(스폰 when), 남은 사람은 광장에 굳어 있다(figures when).

const LAST := 1  # 고를 수 없는 마지막 턴


static func entry(id: String) -> Dictionary:
	return RulesDB.get_entry("gate_day", id)


static func start(id: String) -> Dictionary:
	return {"id": id, "left": int(entry(id)["turns"]), "out": [], "tried": false}


## 지금 고를 수 있는 사람들 [{id, cost, ok, person}]
static func choices(g: Dictionary) -> Array:
	var out: Array = []
	for p: Dictionary in entry(g["id"])["people"]:
		if not str(p["id"]) in g["out"]:
			out.append({"id": str(p["id"]), "cost": int(p["cost"]), "ok": int(p["cost"]) <= int(g["left"]) - LAST, "person": p})
	return out


static func child_seen(g: Dictionary) -> bool:
	return int(g["left"]) <= int(entry(g["id"])["child"]["seen"])


static func can_try(g: Dictionary) -> bool:
	return child_seen(g) and not g["tried"] and int(g["left"]) > LAST


static func pick(g: Dictionary, id: String) -> bool:
	if id == "child":
		if not can_try(g):
			return false
		g["tried"] = true
		g["left"] -= 1
		return true
	for c: Dictionary in choices(g):
		if c["id"] == id and c["ok"]:
			g["left"] -= int(c["cost"])
			g["out"].append(id)
			return true
	return false


static func closing(g: Dictionary) -> bool:
	return int(g["left"]) <= LAST


static func finish(world: Dictionary, g: Dictionary) -> void:
	var f: Dictionary = world.get_or_add("flags", {})
	f["gate_day_done"] = true
	for id: String in g["out"]:
		f["gd_out_" + id] = true
	if g["tried"]:
		f["gate_day_tried"] = true
	for c: Node in world.get("party", []):
		if str(c.name) == str(entry(g["id"])["teller"]):
			world["pending_dialogue"] = {"id": str(entry(g["id"])["after"]), "npc": c, "reason": "zone", "speaker": _speaker(world, c)}


static func _speaker(world: Dictionary, npc: Node) -> Node:
	for c: Node in world["party"]:
		if c != npc and not c.dead and not c.is_down():
			return c
	return npc

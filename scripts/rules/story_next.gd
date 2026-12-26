extends RefCounted
## 이어지는 장면(2026-12-24 — 해시계탑 꼭대기): 대화 데이터 `on_flags {map, requires, priority, npc}`.
##   전투도 대화도 없는 순간에 조건이 맞으면 저절로 연다 — 왕과의 일이 끝나면(말이든 싸움이든) 이렌 → 브루나 → 사이라 → 마지막 종.
##   대화 하나에 한 번(flags["seen_<id>"]). 맞는 것 중 priority가 가장 큰 하나. requires는 대화 선택지와 같은 문법.
##   npc = 상대 생물의 이름(동료면 "iren"처럼 파티원 이름) — 없으면 상대 없이 연다.
## 화면이 쉬는 틈마다 check를 부른다(대부분의 맵은 목록이 비어 바로 끝난다). 불러온 뒤에도 같은 자리에서 이어진다.

const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Favor := preload("res://scripts/rules/favor.gd")

static var _cache := {}  # map_id → [{"id", "on_flags"}] (priority 큰 차례)


static func candidates(map_id: String) -> Array:
	if not _cache.has(map_id):
		var out: Array = []
		for d: Dictionary in RulesDB.entries("dialogue"):
			if d.has("on_flags") and str(d["on_flags"].get("map", "")) == map_id:
				out.append({"id": d["id"], "on_flags": d["on_flags"]})
		out.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
			return int(a["on_flags"].get("priority", 0)) > int(b["on_flags"].get("priority", 0)))
		_cache[map_id] = out
	return _cache[map_id]


## 열 장면이 있으면 world.pending_dialogue를 채우고 true.
static func check(world: Dictionary) -> bool:
	if world.has("pending_dialogue") or world.has("pending_travel"):
		return false
	if world.get("turns") != null and world["turns"].in_combat:
		return false
	var cands := candidates(str(world.get("map_id", "")))
	if cands.is_empty():
		return Favor.scene(world)  # 마음이 상한 동료가 따지러 온다(favor.gd) — 이야기 장면이 있는 자리에서는 아래에서 마지막에
	var who: Node = null
	for p: Node in world.get("party", []):
		if is_instance_valid(p) and not p.dead and not p.is_down():
			who = p
			break
	if who == null:
		return false
	for d: Dictionary in cands:
		var of: Dictionary = d["on_flags"]
		if world.get("flags", {}).has("seen_" + str(d["id"])) or not Dialogue.requires_met(world, of.get("requires", [])):
			continue
		world["flags"]["seen_" + str(d["id"])] = true
		var npc: Node = null
		for c: Node in world["grid"].creatures():
			if of.has("npc") and str(c.name) == str(of["npc"]) and not c.dead:
				npc = c
		if who == npc:
			for p: Node in world["party"]:
				if p != npc and not p.dead:
					who = p
					break
		world["pending_dialogue"] = {"id": str(d["id"]), "npc": npc, "reason": "flags", "speaker": who}
		return true
	return Favor.scene(world)

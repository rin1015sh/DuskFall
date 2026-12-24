extends "res://tests/test_case.gd"
## 월드 확장 지역 시험의 공통 틀(2026-12-24): 맵 짓기·대화를 실제 선택지로 걷기·레버·구역 싸움 이기기.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Levers := preload("res://scripts/rules/levers.gd")
const MapCheck := preload("res://scripts/rules/map_check.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")
const ExplorationScript := preload("res://scripts/rules/exploration.gd")
const WON := {"result": {"success": true}}
const LOST := {"result": {"success": false}}


func built(map: String, flags: Dictionary = {}, tags: Dictionary = {}) -> Dictionary:
	var b := WorldBuilder.build(map, {"story": StorySpawns.story_of(flags, tags, [])})
	for n: Node in b["nodes"]:
		own(n)
	var w: Dictionary = b["world"]
	w["flags"] = flags.duplicate()
	w["dialogue_tags"] = tags.duplicate()
	w["party"] = ["fighter", "rogue", "cleric", "wizard"].map(func(id: String) -> Node: return who(w, id))
	own(ExplorationScript.new().setup(w, w["party"].duplicate()))
	Quests.apply_flags(w)
	return w


func who(w: Dictionary, id: String) -> Node:
	for c: Node in w["grid"].creatures():
		if str(c.name) == id:
			return c
	return null


func cell(w: Dictionary, id: String) -> Vector2i:
	for o: Dictionary in RulesDB.get_entry("map", str(w["map_id"]))["objects"]:
		if str(o.get("id", "")) == id:
			return Vector2i(int(o["cell"][0]), int(o["cell"][1]))
	return Vector2i(-1, -1)


## 대화를 노드 이름 차례로 걷는다(그 노드로 가는 '지금 고를 수 있는' 선택지를 찾아 고른다). "." = 끝나는 선택지. 못 가면 실패로 적는다.
func talk(w: Dictionary, id: String, npc_id: String, path: Array) -> RefCounted:
	var npc := who(w, npc_id) if npc_id != "" else null
	if npc_id != "":
		assert_true(npc != null, "%s: 상대 %s가 있다" % [id, npc_id])
	var d: RefCounted = Dialogue.start(w, id, w["party"][0], npc)
	for want: String in path:
		var hit := false
		for row: Dictionary in d.options():
			var o: Dictionary = d.node()["options"][row["index"]]
			var last: bool = not (o.has("goto") or o.has("check"))
			if (want == "." and last) or (want != "." and want in [str(o.get("goto", "")), str(o.get("success", "")), str(o.get("fail", ""))]):
				d.choose(row["index"], LOST if str(o.get("fail", "")) == want and str(o.get("success", "")) != want else WON)
				hit = true
				break
		assert_true(hit, "%s: '%s'에서 '%s'로 갈 수 있다" % [id, d.node_id, want])
		if not hit:
			break
	return d


func pull(w: Dictionary, id: String) -> Dictionary:
	var c := cell(w, id)
	if not load("res://scripts/rules/dialogue.gd").requires_met(w, w["grid"].object_at(c)["lever"].get("requires", [])):
		return {"ok": false, "reason": "조건이 안 맞는다"}
	return Levers.pull(w, c)


func flag(w: Dictionary, f: String) -> bool:
	return w["flags"].has(f)


func has(w: Dictionary, item: String) -> bool:
	return w["party"].any(func(c: Node) -> bool: return c.inventory.has(item))


func quest(w: Dictionary, id: String) -> Dictionary:
	for q: Dictionary in Quests.journal(w):
		if str(q["id"]) == id:
			return q
	return {}


## 저장 → 글 → 다시 지은 세계
func reload(w: Dictionary) -> Dictionary:
	var r := SaveGame.rebuild(SaveGame.parse(JSON.stringify(SaveGame.snapshot(w))))
	for n: Node in r["nodes"]:
		own(n)
	return r["world"]


## 플래그를 다 켠 세계에서 사람이 닿지 못하는 자리(생물·출구·물체·구역)
func unreached(map: String, flags: Array) -> Array:
	var f := {}
	for x: String in flags:
		f[x] = true
	var w := built(map, f)
	return MapCheck.run(w["grid"], RulesDB.get_entry("map", map))["unreached"]

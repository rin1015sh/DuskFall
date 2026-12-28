extends RefCounted
## 없어진 맵에서 저장한 파일을 이어 준다(2026-12-26 — 무너진 초소를 게임에서 뺐다).
##   GONE {없어진 맵: {to: 새 맵, cell: 설 자리, done: 이미 겪은 일이라 새 맵에 다시 세우지 않을 스폰}}
##   그 맵에 서 있던 저장은 새 맵에서 열리고, 다녀온 저장은 흔적만 지운다. 동료·소지품·깃발은 그대로.

const GONE := {"fallen_watch": {"to": "ashbrook_vale", "cell": [79, 132], "done": ["grushak", "road_gob_a", "road_gob_b", "road_gob_c", "hamon"]}}

const GONE_ITEMS := ["raider_key"]  # 같이 없어진 물건(초소 상자의 열쇠)


static func apply(snap: Dictionary) -> Dictionary:
	for e: Variant in snap.get("creatures", {}).values():
		if e is Dictionary and e.get("inventory") is Dictionary:
			for item: String in GONE_ITEMS:
				e["inventory"].erase(item)
	snap = load("res://scripts/rules/save_names.gd").apply(snap)  # "@Node@…"로 깨진 이름
	_old_camp(snap)
	for old: String in GONE:
		var g: Dictionary = GONE[old]
		var w: Dictionary = snap["world"]
		var here := str(w.get("map_id", "")) == old
		if not here and not w.get("map_states", {}).has(old) and str(w.get("return_to", {}).get("map", "")) != old:
			continue
		var gone: Dictionary = w.get_or_add("gone", {})
		for sid: String in g["done"]:
			gone["%s:%s" % [g["to"], sid]] = true
		var states: Dictionary = w.get("map_states", {})
		states.erase(old)
		if str(w.get("return_to", {}).get("map", "")) == old:
			w["return_to"] = {"map": g["to"], "cell": g["cell"]}
		if here:
			_move(snap, states.get(g["to"], {}), g)
			states.erase(g["to"])
		if snap.get("meta", {}).get("map_id", "") == old:
			snap["meta"]["map_id"] = g["to"]
	return snap


## 넓어진 캠프(2026-12-29 — 12×9 → 50×38): 옛 캠프의 자리·불빛은 버린다. 캠프 안에서 저장했으면 불가로 옮긴다.
static func _old_camp(snap: Dictionary) -> void:
	var w: Dictionary = snap["world"]
	var states: Dictionary = w.get("map_states", {})
	if states.has("camp") and _small_camp(states["camp"]):
		states.erase("camp")
		w.get("explored", {}).erase("camp")
	if str(w.get("map_id", "")) != "camp" or not _small_camp(snap):
		return
	for e: Variant in snap["creatures"].values():
		if e is Dictionary and e.get("cell") is Array:
			e["cell"] = [18 + int(e["cell"][0]), 19 + int(e["cell"][1])]
	snap.erase("light_sources")
	snap.erase("surfaces")
	w.get("explored", {}).erase("camp")
	snap["objects"] = []


static func _small_camp(snap: Dictionary) -> bool:
	var on: Array = snap.get("creatures", {}).values().filter(func(e: Variant) -> bool: return e is Dictionary and e.get("cell") is Array)
	return not on.is_empty() and on.all(func(e: Dictionary) -> bool: return int(e["cell"][0]) < 12 and int(e["cell"][1]) < 9)


## 새 맵의 상태(전에 가 봤으면 그때 것, 아니면 갓 지은 것)에 파티와 들고 다니는 값을 얹는다.
static func _move(snap: Dictionary, state: Dictionary, g: Dictionary) -> void:
	var SG: Variant = load("res://scripts/rules/save_game.gd")
	var w: Dictionary = snap["world"]
	var members: Array = snap.get("party", []) + snap.get("roster", [])
	if state.is_empty():
		var Sp: Variant = load("res://scripts/rules/story_spawns.gd")
		var b: Dictionary = load("res://scripts/rules/world_builder.gd").build(g["to"], {"skip": members, "solo": true,
			"story": Sp.story_of(w.get("flags", {}), w.get("dialogue_tags", {}), [], w.get("gone", {}))})
		for c: Node in b["party"]:
			b["world"]["grid"].remove(c)  # 새 맵의 견본 파티
		state = SG.snapshot(b["world"], false)
		for n: Variant in b["nodes"] + Sp.nodes(b["world"]):
			if is_instance_valid(n):
				n.free()
	var carry := {}
	for k: String in load("res://scripts/rules/travel.gd").CARRY:
		if w.has(k):
			carry[k] = w[k]
	var world: Dictionary = state["world"].duplicate(true)
	world.merge(carry, true)
	world["map_id"] = g["to"]
	var creatures: Dictionary = state["creatures"].duplicate(true)
	var i := 0
	for n: String in members:
		if not snap["creatures"].has(n):
			continue
		var e: Dictionary = snap["creatures"][n]
		if n in snap.get("party", []):
			e["cell"] = [int(g["cell"][0]) + i % 2, int(g["cell"][1]) + i / 2]
			i += 1
		creatures[n] = e
	snap["world"] = world
	snap["creatures"] = creatures
	for k: String in ["objects", "surfaces", "light_sources"]:
		snap[k] = state.get(k, [])
	snap["spells"] = []

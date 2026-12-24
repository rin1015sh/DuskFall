extends RefCounted
## 컷신(2026-12-24 스테이지 개별화 — 사용자 요청): 이야기의 순간을 카메라·자막·빛·소리로 보여 주는 짧은 장면. 규칙 쪽은 '언제 트나'와 '끝나면 무엇이 남나'만 안다.
##   데이터 data/cutscenes/<id>.json {"id", "map", "on": {"arrive": true | "zone": 구역 | "flags": true | "combat": true}, "requires": [대화 조건 문법], "priority", "steps": [...], "set": [깃발], "place": {생물 이름: [x, y]}}
##     arrive = 그 맵에 처음 들어왔을 때, zone = 파티원이 그 구역에 있을 때, flags = requires만 맞으면, combat = 전투 중에만(턴 사이 — 보스 싸움터가 바뀌는 순간)
##   한 번만(flags["cut_<id>"]). steps는 그림만(scenes/battle/scene_cutscene.gd) — 건너뛰어도 set·place는 똑같이 적용되므로 규칙 결과가 같다.
##   화면이 없는 곳(시험·시뮬)은 finish만 부르면 된다.

const Dialogue := preload("res://scripts/rules/dialogue.gd")

static var _cache := {}  # map_id → [장면] (priority 큰 차례)


static func candidates(map_id: String) -> Array:
	if not _cache.has(map_id):
		var out: Array = RulesDB.entries("cutscene").filter(func(d: Dictionary) -> bool: return str(d.get("map", "")) == map_id)
		out.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return int(a.get("priority", 0)) > int(b.get("priority", 0)))
		_cache[map_id] = out
	return _cache[map_id]


## 지금 틀 장면(없으면 빈 사전). 대화가 기다리면 대화가 먼저다(combat 장면은 전투 중에만).
static func due(world: Dictionary) -> Dictionary:
	var cands := candidates(str(world.get("map_id", "")))
	if cands.is_empty() or world.has("pending_travel"):
		return {}
	var fight: bool = world.get("turns") != null and world["turns"].in_combat
	var here := {}
	for d: Dictionary in cands:
		var on: Dictionary = d.get("on", {})
		if bool(on.get("combat", false)) != fight or world.get("flags", {}).has("cut_" + str(d["id"])):
			continue
		if on.has("zone"):
			if here.is_empty():
				here = _zones(world)
			if not here.has(str(on["zone"])):
				continue
		if Dialogue.requires_met(world, d.get("requires", [])):
			return d
	return {}


static func _zones(world: Dictionary) -> Dictionary:
	var out := {"": true}
	var grid: Node = world["grid"]
	for p: Node in world.get("party", []):
		if is_instance_valid(p) and not p.dead and grid.has_creature(p):
			for z: String in grid.zones(grid.cell_of(p)):
				out[z] = true
	return out


## 장면이 끝났다(다 봤든 건너뛰었든): 깃발·자리를 남긴다
static func finish(world: Dictionary, d: Dictionary) -> void:
	if not world.has("flags"):
		world["flags"] = {}
	world["flags"]["cut_" + str(d["id"])] = true
	for f: String in d.get("set", []):
		world["flags"][f] = true
	var grid: Node = world["grid"]
	for id: String in d.get("place", {}):
		var c := Vector2i(int(d["place"][id][0]), int(d["place"][id][1]))
		for n: Node in grid.creatures():
			if str(n.name) == id and grid.cell_of(n) != c and grid.creature_at(c) == null:
				grid.move_creature(n, c)
	if not (d.get("set", []) as Array).is_empty():
		load("res://scripts/rules/quests.gd").apply_flags(world)

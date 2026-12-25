extends RefCounted
## 동료끼리의 말(2026-12-25, 기획서 6-12). 데이터 data/content/banters.json {who: [둘], maps, when, lines}.
##   걷는 동안 둘 다 파티에 살아 있고 가까우면 주고받는다(머리 위 말 — EventBus.on_gossip, town_life.gd가 그린다). 한 판에 한 번씩(world.heard).
##   말과 말 사이는 GAP초(걷거나 서 있는 탐험 시간), 맵에 막 들어섰을 때는 FIRST초. 데이터의 앞쪽(사연에 딸린 말)이 먼저다.

const Dialogue := preload("res://scripts/rules/dialogue.gd")
const GAP := 75.0
const FIRST := 12.0
const NEAR := 7


## 탐험 틱(Exploration.advance)마다. 이끄는 이가 걷는 동안에만 시작한다
static func advance(ex: Node, delta: float) -> void:
	var world: Dictionary = ex.world
	var map := str(world.get("map_id", ""))
	if str(ex.get_meta("banter_map", "")) != map:
		ex.set_meta("banter_map", map)
		ex.set_meta("banter_t", FIRST)
	var t: float = float(ex.get_meta("banter_t", FIRST)) - delta
	ex.set_meta("banter_t", t)
	if t > 0.0 or world.get("at_camp", false) or not ex.walks.has(ex.leader):
		return
	ex.set_meta("banter_t", GAP if start(world) else 5.0)


## 지금 할 수 있는 말 하나를 시작한다. 결과: 시작했나
static func start(world: Dictionary) -> bool:
	var g := pick(world)
	if g.is_empty():
		return false
	world.get_or_add("heard", {})[g["id"]] = true
	EventBus.on_gossip.emit(cast_of(world, g), g["lines"])
	return true


static func pick(world: Dictionary) -> Dictionary:
	var heard: Dictionary = world.get("heard", {})
	for g: Dictionary in RulesDB.entries_ro("banter"):
		if heard.has(g["id"]) or g.has("maps") and not str(world.get("map_id", "")) in g["maps"]:
			continue
		if cast_of(world, g).size() == 2 and Dialogue.requires_met(world, g.get("when", [])):
			return g
	return {}


static func cast_of(world: Dictionary, g: Dictionary) -> Array:
	var grid: Node = world["grid"]
	var out: Array = []
	for n: String in g["who"]:
		for p: Variant in world.get("party", []):
			if is_instance_valid(p) and str(p.name) == n and not p.dead and not p.is_incapacitated() and grid.has_creature(p):
				out.append(p)
	return out if out.size() == 2 and grid.distance_between(out[0], out[1]) <= NEAR else []

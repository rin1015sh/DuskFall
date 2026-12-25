extends RefCounted
## 자리에 붙은 말(2026-12-25, 룰북 5단계): 죽은 자·짐승처럼 주문이나 솜씨가 있어야 말이 통하는 상대.
##   대화 데이터 on_spot {map, examine | faction, requires}:
##     examine = 그 맵의 살펴보기 자리(시체)를 누르면 연다. 조건이 맞는 동안 살펴보기보다 먼저다.
##     faction = 그 세력 생물에게 대화를 붙인다(짐승). 조건이 풀리면 도로 뗀다 — 그때부터는 그냥 짐승이다.
##   맵 데이터는 건드리지 않는다(대화가 자기 자리를 안다).

const Dialogue := preload("res://scripts/rules/dialogue.gd")

static var _cache := {}  # map_id → [대화 데이터]


static func of_map(map_id: String) -> Array:
	if not _cache.has(map_id):
		_cache[map_id] = RulesDB.entries("dialogue").filter(func(d: Dictionary) -> bool:
			return d.has("on_spot") and str(d["on_spot"]["map"]) == map_id)
	return _cache[map_id]


## 짐승 대화를 붙이거나 뗀다(발견 판정·칸 누르기 직전에 부른다 — 그 맵에 없으면 아무것도 안 함)
static func refresh(world: Dictionary) -> void:
	for d: Dictionary in of_map(str(world.get("map_id", ""))):
		var sp: Dictionary = d["on_spot"]
		if not sp.has("faction"):
			continue
		var ok: bool = Dialogue.requires_met(world, sp["requires"])
		for c: Node in world["grid"].creatures():
			if c.faction != str(sp["faction"]):
				continue
			if ok and not c.has_meta("dialogue"):
				c.set_meta("dialogue", d["id"])
				c.set_meta("dialogue_spot", true)
			elif not ok and c.has_meta("dialogue_spot"):
				c.remove_meta("dialogue")
				c.remove_meta("dialogue_spot")


## 그 칸의 시체에게 할 말(대화 id). 없으면 ""
static func at_cell(world: Dictionary, cell: Vector2i, who: Node) -> String:
	for d: Dictionary in of_map(str(world.get("map_id", ""))):
		var sp: Dictionary = d["on_spot"]
		if not sp.has("examine") or not Dialogue.requires_met(world, sp["requires"], who):
			continue
		for ex: Dictionary in world.get("examines", []):
			if ex["id"] == sp["examine"] and Vector2i(int(ex["cell"][0]), int(ex["cell"][1])) == cell:
				return d["id"]
	return ""

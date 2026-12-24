extends RefCounted
## 함께 싸우는 이웃(2026-12-24 — 칼레단 정문 광장): 맵 `allies` [{zone, faction, when}].
##   그 구역에서 전투가 시작될 때 구역 안에 서 있는 중립 faction이 파티 편으로 낀다. 조종은 AI(소환체와 같음 — 화면은 메타 ally를 본다).
##   전투가 끝나면 살아남은 이는 다시 중립이 된다. 경험치·파티 자리는 그대로(파티원이 아니다 — 0 HP면 죽는다).
## 누구인지는 데이터가 정한다. TurnManager가 전투 시작·끝에 부른다.

const Dialogue := preload("res://scripts/rules/dialogue.gd")


static func join(world: Dictionary, zone: String) -> Array[Node]:
	var out: Array[Node] = []
	if not world.has("map_id"):
		return out
	var grid: Node = world["grid"]
	for a: Dictionary in RulesDB.get_entry("map", str(world["map_id"])).get("allies", []):
		if str(a["zone"]) != zone or not Dialogue.requires_met(world, a.get("when", [])):
			continue
		for c: Node in grid.creatures():
			if c.dead or c.team != "neutral" or c.faction != str(a["faction"]):
				continue
			if not grid.occupied_cells(c).any(func(cell: Vector2i) -> bool: return zone in grid.zones(cell)):
				continue
			c.team = "party"
			c.set_meta("ally", true)
			out.append(c)
	return out


static func leave(world: Dictionary) -> void:
	if world.get("grid") == null:
		return
	for c: Node in world["grid"].creatures():
		if c.has_meta("ally"):
			c.remove_meta("ally")
			c.team = "neutral"

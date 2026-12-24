extends RefCounted
## 전투에서 빠져나가기(2026-12-24 — 호박 정원): 맵 `escapes` [{zone, faction, set, clear}].
##   그 구역의 전투에서 faction은 구역을 떠나지 않는다(leash — AI가 구역 안에서만 멈추고, 구역 밖 상대는 맨 나중).
##   살아 있는 파티원이 모두(쓰러진 이 포함) 구역 밖에 서면 전투가 끝난다(결과 "fled" — 승리 경험치 없음).
##   set·clear = 그때 켜고 끄는 세계 플래그: 조건부 스폰·굳은 모습(when)이 이것으로 제자리에 돌아간다.
## 구역 이름·플래그는 데이터가 정한다. TurnManager가 파티의 걸음마다·턴 끝마다 check를 부른다.

const FAR := 1000.0  # 구역 밖 상대에게 얹는 목표 점수(안에 상대가 있으면 늘 안쪽부터)


## 지금 싸우는 구역의 항목(없으면 {})
static func entry(world: Dictionary) -> Dictionary:
	var tm: Variant = world.get("turns")
	if tm == null or tm.mode != "combat" or not world.has("map_id"):
		return {}
	for e: Dictionary in RulesDB.get_entry("map", str(world["map_id"])).get("escapes", []):
		if str(e["zone"]) == tm.zone:
			return e
	return {}


## c가 떠나지 않는 구역("" = 매이지 않음)
static func leash(world: Dictionary, c: Node) -> String:
	if c.team == "party":
		return ""
	var e := entry(world)
	return str(e["zone"]) if not e.is_empty() and c.faction == str(e.get("faction", "")) else ""


## 매인 생물에게 닿지 않는 구역 밖 상대면 FAR, 아니면 0
static func out_of_leash(world: Dictionary, c: Node, foe: Node) -> float:
	var z := leash(world, c)
	if z == "" or world["grid"].distance_between(c, foe) <= 1 or _inside(world["grid"], foe, z):
		return 0.0
	return FAR


static func _inside(grid: Node, c: Node, z: String) -> bool:
	for cell: Vector2i in grid.occupied_cells(c):
		if z in grid.zones(cell):
			return true
	return false


## 모두 빠져나갔으면 전투를 끝낸다.
static func check(world: Dictionary) -> bool:
	var e := entry(world)
	if e.is_empty():
		return false
	var grid: Node = world["grid"]
	var standing := false
	for p: Node in world.get("party", []):
		if p.dead or not grid.has_creature(p):
			continue
		if _inside(grid, p, str(e["zone"])):
			return false
		standing = standing or not p.is_down()
	if not standing:
		return false
	for o: Node in grid.creatures():
		if o.faction == str(e.get("faction", "")) and not o.dead:
			o.awareness.clear()
	world["turns"].end_combat("fled")
	Dice.log_text("전투에서 빠져나왔다")
	if not world.has("flags"):
		world["flags"] = {}
	for f: String in e.get("set", []):
		world["flags"][f] = true
	for f: String in e.get("clear", []):
		world["flags"].erase(f)
	load("res://scripts/rules/quests.gd").apply_flags(world)
	return true

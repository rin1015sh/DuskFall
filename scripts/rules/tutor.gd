extends RefCounted
## 배움 카드(2026-12-26, data/content/tutorials.json): 그 상황이 처음 왔을 때 규칙 하나를 짧게 알려 준다.
##   world["tutor"] = {"on": bool, "seen": {카드 id: true}} — 저장·맵 이동에 따라간다. 없으면(옛 저장·시험) 아무것도 보이지 않는다.
##   무엇을 보여 줄지만 정한다. 그리기는 scenes/ui/tutor_card.gd, 다시 보기는 일지 'TIP'.

const Dialogue := preload("res://scripts/rules/dialogue.gd")


static func begin(world: Dictionary, on: bool) -> void:
	world["tutor"] = {"on": on, "seen": {}}


static func is_on(world: Dictionary) -> bool:
	return bool(world.get("tutor", {}).get("on", false))


static func set_on(world: Dictionary, on: bool) -> void:
	world.get_or_add("tutor", {"on": on, "seen": {}})["on"] = on


## 카드 전부(차례대로)
static func all() -> Array:
	var a: Array = RulesDB.entries("tutorial")
	a.sort_custom(func(x: Dictionary, y: Dictionary) -> bool: return int(x["order"]) < int(y["order"]))
	return a


## 지금 보여 줄 카드 하나. 없으면 {}
static func due(world: Dictionary) -> Dictionary:
	if not is_on(world) or world.get("party", []).is_empty():
		return {}
	var seen: Dictionary = world["tutor"]["seen"]
	for t: Dictionary in all():
		if not seen.has(t["id"]) and met(world, t["when"]):
			return t
	return {}


static func mark(world: Dictionary, id: String) -> void:
	world["tutor"]["seen"][id] = true


## 겪은 일을 적는다(카드의 when.did): roll 판정 · save 내성 · steal 소매치기 · short_rest · long_rest · favor · ally_down
static func did(world: Dictionary, what: String) -> void:
	if world.has("tutor"):
		world["tutor"].get_or_add("did", {})[what] = true


## 읽은 카드(일지)
static func learned(world: Dictionary) -> Array:
	var seen: Dictionary = world.get("tutor", {}).get("seen", {})
	return all().filter(func(t: Dictionary) -> bool: return seen.has(t["id"]))


static func met(world: Dictionary, w: Dictionary) -> bool:
	var tm: Node = world.get("turns")
	var fighting: bool = tm != null and tm.in_combat
	var party: Array = world["party"].filter(func(c: Node) -> bool: return is_instance_valid(c) and not c.dead)
	if w.has("map") and str(world.get("map_id", "")) != w["map"] or fighting != bool(w.get("combat", false)):
		return false
	if w.has("seen") and not world["tutor"]["seen"].has(w["seen"]):
		return false
	if w.has("did") and not world["tutor"].get("did", {}).has(w["did"]):
		return false
	if w.has("zone") and not party.any(func(c: Node) -> bool: return world["grid"].has_creature(c) and world["grid"].zones(world["grid"].cell_of(c)).has(w["zone"])):
		return false
	if not Dialogue.requires_met(world, w.get("requires", [])):
		return false
	if w.get("my_turn", false) and not tm.current_group().any(func(c: Node) -> bool: return c.team == "party"):
		return false
	if fighting and int(tm.round_number) < int(w.get("round", 1)):
		return false
	if w.has("carries") and not party.any(func(c: Node) -> bool: return c.inventory.keys().any(func(id: String) -> bool:
			return int(c.inventory[id]) > 0 and RulesDB.get_entry("item", id).get("use", {}).has(w["carries"]))):
		return false
	if w.get("hurt", false) and not party.any(func(c: Node) -> bool: return c.hp * 2 <= c.hp_max):
		return false
	if w.get("down", false) and not party.any(func(c: Node) -> bool: return c.is_down()) \
			and not world["grid"].creatures().any(func(c: Node) -> bool: return c.has_meta("ally") and c.is_down()):
		return false
	if w.get("level_ready", false):
		var P: Variant = load("res://scripts/rules/progression.gd")
		if not party.any(func(c: Node) -> bool: return P.can_level_up(world, c)):
			return false
	return true

extends RefCounted
## 적이 제 가방을 쓴다(2026-12-28 — 사용자 "가까이 와서 평타만 치는 게 아닌지"): 가속 물약 · 무기에 독 · 투척병 · 특수 화살.
##   물건은 진짜다 — 몬스터 데이터 pack [{item | pick, min, max, chance}]과 전리품 표로 가방에 들어가고(loot.gd), 쓰면 줄고, 안 쓰고 죽으면 시체에 남는다.
##   규칙·수치는 파티가 쓸 때와 똑같다(Combat.throw_gear · Consumables.coat · Ammo). 치유 물약은 tactics.gd _drink.
##   지능 4 이하는 가방을 모른다. 투척병은 한 편이 한 라운드에 하나까지(고블린 여섯이 첫 라운드에 불병 여섯을 던지지 않게).

const Combat := preload("res://scripts/rules/combat.gd")
const Consumables := preload("res://scripts/rules/consumables.gd")
const Ammo := preload("res://scripts/rules/ammo.gd")
const Area := preload("res://scripts/rules/area.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const MF := preload("res://scripts/rules/monster_factory.gd")

const NEAR := 8  # 이 안에 적이 있을 때만 몸을 푼다(물약·독)


static func handy(m: Node) -> bool:
	return m.has_meta("monster") and int(m.abilities.get("int", 10)) > 4 and not m.inventory.is_empty()


## 턴 시작: 보너스 행동(가속 물약 → 독 바르기) + 투척병 하나
static func open(world: Dictionary, m: Node, foe: Node) -> void:
	if foe == null or not handy(m):
		return
	if int(m.turn.get("bonus", 0)) > 0 and world["grid"].distance_between(m, foe) <= NEAR:
		if not _quicken(world, m):
			_coat(world, m, foe)
	throw_best(world, m, foe)


static func _quicken(world: Dictionary, m: Node) -> bool:
	if int(m.inventory.get("potion_of_speed", 0)) <= 0:
		return false
	var item := RulesDB.get_entry("item", "potion_of_speed")
	if not Combat.drink_potion(m, item["effects"], null, world, item).get("ok", false):
		return false
	Interact.take(world, "potion_of_speed", 1, m)
	return true


## 이번 싸움에 쓸 무기에 독을 바른다: 붙어 싸우는 이는 근접, 쏘는 이는 원거리
static func _coat(world: Dictionary, m: Node, foe: Node) -> bool:
	if m.conditions.any(func(c: Dictionary) -> bool: return str(c.get("params", {}).get("group", "")) == "coating"):
		return false
	for id: String in m.inventory:
		if int(m.inventory[id]) <= 0 or not RulesDB.get_entry("item", id).get("use", {}).has("coat"):
			continue
		var was: String = m.active_set
		m.active_set = "ranged" if not ranged_action(m).is_empty() and world["grid"].distance_between(m, foe) > maxi(1, MF.melee_reach(m)) else "melee"
		var ok: bool = Consumables.coat(world, m, id).get("ok", false)
		m.active_set = was
		return ok
	return false


static func ranged_action(m: Node) -> Dictionary:
	for a: Dictionary in MF.actions(m):
		if a["type"] == "attack" and str(a.get("kind", "melee")) == "ranged":
			return a
	return {}


## 가방의 투척병 가운데 가장 많이 맞힐 것을 던진다. 제 편이 휘말리면 안 던진다. 적 하나뿐이면 손이 닿지 않을 때만.
static func throw_best(world: Dictionary, m: Node, foe: Node) -> bool:
	if int(m.turn.get("action", 0)) <= 0 or int(m.turn.get("attacks_left", 0)) > 0 or Combat.is_threatened(world, m):
		return false
	var turns: Variant = world.get("turns")
	var round_no: int = int(turns.round_number) if turns != null else 0
	var last: Dictionary = world.get("throws", {})
	if int(last.get(m.team, -1)) == round_no and turns != null:
		return false
	var grid: Node = world["grid"]
	var best_id := ""
	var best_cell := Vector2i.ZERO
	var best_n := 0
	for id: String in m.inventory:
		var item := RulesDB.get_entry("item", id)
		var th: Dictionary = item.get("use", {}).get("throw", {})
		if th.is_empty() or int(m.inventory[id]) <= 0:
			continue
		var harms: bool = th.has("fail")
		for o: Node in grid.creatures():
			if o.dead or o.is_down() or not m.is_hostile_to(o):
				continue
			var at: Vector2i = grid.cell_of(o)
			if grid.distance(grid.cell_of(m), at) > Combat.gear_throw_range(m, item) or not grid.has_line_of_sight(grid.cell_of(m), at) or not grid.can_see(m, o):
				continue
			var n := count_foes(grid, m, at, int(th.get("radius", 0)), th.get("creature_types", []))
			if n > best_n and (n >= 2 or (harms and grid.distance_between(m, o) > MF.melee_reach(m))):
				best_id = id
				best_cell = at
				best_n = n
	if best_id == "" or not Combat.throw_gear(world, m, best_id, best_cell).get("ok", false):
		return false
	m.turn["ai_ranged_used"] = true  # 던지고 나서 달려들지 않는다
	last[m.team] = round_no
	world["throws"] = last
	return true


## 그 자리에 터지면 맞을 적 수(제 편이나 구경꾼이 하나라도 걸리면 0)
static func count_foes(grid: Node, m: Node, at: Vector2i, radius: int, types: Array = []) -> int:
	var cells: Array[Vector2i] = [at]
	if radius > 0:
		cells = Area.circle(grid, at, radius)
	var n := 0
	for o: Node in Area.creatures_in(grid, cells):
		if o.dead:
			continue
		if not m.is_hostile_to(o):
			return 0
		if types.is_empty() or str(o.creature_type) in types:
			n += 1
	return n


## 원거리 공격 하나를 특수 화살로 쏜다(턴에 한 발). 쏠 만한 화살이 없으면 {} — 부르는 쪽이 보통 화살을 쏜다.
static func shoot(world: Dictionary, m: Node, a: Dictionary, foe: Node) -> Dictionary:
	if not handy(m) or m.turn.get("ai_arrow", false):
		return {}
	var grid: Node = world["grid"]
	for id: String in m.inventory:
		var ar: Dictionary = RulesDB.get_entry("item", id).get("use", {}).get("arrow", {})
		if ar.is_empty() or int(m.inventory[id]) <= 0:
			continue
		if ar.has("slaying") and not str(foe.creature_type) in ar["slaying"]:
			continue
		if ar.get("hit", []).any(func(e: Dictionary) -> bool: return e["type"] == "break_concentration") and foe.concentration.is_empty():
			continue
		if ar.has("area") and count_foes(grid, m, grid.cell_of(foe), int(ar["area"].get("radius", 1))) == 0:
			continue
		m.turn["ai_arrow"] = true
		return Ammo.shoot_as_monster(world, m, id, foe, a)
	return {}

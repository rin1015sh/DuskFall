extends RefCounted
## 옆에 있는 것 던지기(룰북 3단계 던지기 — 2026-12-25): 무엇을 던질지 고르고(물체·쓰러뜨리지 않은 작은 생물), 빈 칸에도 던진다.
## 행동 키 "throw:<x>_<y>" = 그 칸의 것. "throw"만 쓰면 처음 것(목록에 던질 것이 없을 때도 이 키가 흐리게 남는다).
##   물체 → 생물 칸: 공격 굴림(Combat.throw_object). 담긴 것(기름·물·화약)은 거기서 깨지고, 아니면 곁에 떨어진다.
##   물체 → 빈 칸: 그 자리에 놓인다. 1.5m 넘게 날았으면 떨어진 피해만큼 상한다. 알아채지 못한 적은 소리 난 쪽을 돌아본다.
##   생물: 무게 한도·크기가 나 이하. 적이면 밀치기와 같은 판정(실패하면 공격 하나만 쓴다), 아군이면 판정 없음.
##     떨어진 자리에서 던지기 피해 + 낙하. 다른 생물 위로 던지면 둘 다 다친다. 붙잡기 상태는 없다(던지기 한 번에 끝난다).

const Physics := preload("res://scripts/rules/physics.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const SIZES := ["tiny", "small", "medium", "large", "huge", "gargantuan"]
const NAMES := {"barrel": {"ko": "통", "en": "Barrel"}, "powder_keg": {"ko": "화약통", "en": "Powder Keg"}, "rain_barrel": {"ko": "빗물통", "en": "Rain Barrel"},
	"storage_jar": {"ko": "항아리", "en": "Jar"}, "crate": {"ko": "상자", "en": "Crate"}, "boulder_mossy": {"ko": "바위", "en": "Boulder"},
	"grease": {"ko": "기름통", "en": "Oil Barrel"}, "water": {"ko": "물통", "en": "Water Barrel"}, "chest": {"ko": "궤짝", "en": "Chest"}}
const HEAR := 8  # 떨어지는 소리가 들리는 거리(칸)

static var _names: Dictionary = {}  # 행동 키 → 이름(단축 막대 — def_of는 세계를 모른다)


## 지금 던질 수 있는 것들: [{"key", "cell", "kg", "obj"? , "creature"?, "name"}]
static func things(world: Dictionary, c: Node) -> Array:
	var out: Array = []
	var grid: Variant = world.get("grid")  # 캐릭터 창 등 맵 없이 물을 때
	if grid == null or not grid.has_creature(c):
		return out
	var limit := Physics.max_throw_kg(c)
	for dy in [-1, 0, 1]:
		for dx in [-1, 0, 1]:
			var cell: Vector2i = grid.cell_of(c) + Vector2i(dx, dy)
			var key := "throw:%d_%d" % [cell.x, cell.y]
			var obj: Dictionary = grid.object_at(cell)
			if obj.has("weight_kg") and float(obj["weight_kg"]) <= limit:
				out.append({"key": key, "cell": cell, "kg": float(obj["weight_kg"]), "obj": obj, "name": object_name(obj)})
				continue
			var o: Node = grid.creature_at(cell) if grid.in_bounds(cell) else null
			if o != null and o != c and liftable(c, o):
				out.append({"key": key, "cell": grid.cell_of(o), "kg": float(o.weight_kg), "creature": o, "name": {"ko": o.label(), "en": str(o.display_name.get("en", o.label()))}})
	for t: Dictionary in out:
		_names[t["key"]] = t["name"]
	return out


static func liftable(c: Node, o: Node) -> bool:
	return not o.dead and not o.has_cap("push_immune") and float(o.weight_kg) > 0.0 and float(o.weight_kg) <= Physics.max_throw_kg(c) \
		and SIZES.find(str(o.size)) <= SIZES.find(str(c.size))


static func object_name(obj: Dictionary) -> Dictionary:
	var art := str(obj.get("art", obj.get("id", ""))).get_slice(".", 0)
	var what := str(obj.get("contents", {}).get("surface", ""))
	return NAMES.get(what if art == "barrel" and NAMES.has(what) else art, {"ko": "물건", "en": "Object"})


static func name_of(key: String) -> Dictionary:
	return _names.get(key, {"ko": "물건", "en": "Object"})


## 키가 가리키는 것. "throw"만이면 처음 것(물체 먼저). 없으면 {}
static func pick(world: Dictionary, c: Node, key: String) -> Dictionary:
	var all := things(world, c)
	if key.get_slice_count(":") > 1:
		for t: Dictionary in all:
			if t["key"] == key:
				return t
		return {}
	for t: Dictionary in all:
		if t.has("obj"):
			return t
	return {}


static func range_of(world: Dictionary, c: Node, key: String) -> int:
	var th := pick(world, c, key)
	return Physics.throw_range_tiles(c, th["kg"]) if not th.is_empty() else 0


## 던질 수 없는 이유("" = 가능)
static func problem(world: Dictionary, c: Node, th: Dictionary, cell: Vector2i) -> String:
	var grid: Node = world["grid"]
	if th.is_empty():
		return "옆에 던질 것이 없다"
	if not grid.in_bounds(cell) or cell == th["cell"] or cell == grid.cell_of(c):
		return "던질 자리를 골라야 한다"
	var r := Physics.throw_range_tiles(c, th["kg"])
	if grid.distance(grid.cell_of(c), cell) > grid.effective_range(c, cell, r):
		return "사거리 밖(%d칸)" % r
	if not grid.has_line_of_sight(grid.cell_of(c), cell):
		return "보이지 않는다"
	if landing(grid, cell, th.get("creature")) == Vector2i(-1, -1):
		return "떨어질 자리가 없다"
	return ""


## 떨어질 칸: 겨눈 칸이 비었으면 거기, 아니면 곁의 빈 칸(없으면 (−1,−1))
static func landing(grid: Node, cell: Vector2i, who: Node = null) -> Vector2i:
	for d: Vector2i in [Vector2i.ZERO, Vector2i(0, 1), Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, -1), Vector2i(1, 1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(-1, -1)]:
		var n := cell + d
		if not grid.in_bounds(n) or grid.blocks_movement(n) or not grid.object_at(n).is_empty() or (d != Vector2i.ZERO and grid.height(n) > grid.height(cell) + 1):
			continue
		var o: Node = grid.creature_at(n)
		if o == null or o == who:
			return n
	return Vector2i(-1, -1)


## 적을 들어 올릴 확률(밀치기 판정과 같다). 아군은 1
static func lift_chance(c: Node, o: Node) -> float:
	if not c.is_hostile_to(o):
		return 1.0
	var bonus: float = c.ability_mod("str") + c.check_flat("str") + Resolver._skill_bonus(c, "athletics") + Resolver.avg_bonus_dice(c, "ability_check")
	return Resolver.apply_mode(clampf((21.0 - (_dc(o) - bonus)) / 20.0, 0.05, 1.0), Resolver.check_mode(c, "str"))


static func _dc(o: Node) -> int:
	return maxi(Resolver.passive_skill(o, "str", "athletics"), Resolver.passive_skill(o, "dex", "acrobatics"))


static func preview(world: Dictionary, c: Node, key: String, cell: Vector2i) -> Dictionary:
	var th := pick(world, c, key)
	var why := problem(world, c, th, cell)
	if why != "":
		return {"valid": false, "lines": [why]}
	var lines: Array = ["%s 던지기 · 피해 %s" % [th["name"]["ko"], Physics.throw_damage_dice(th["kg"])]]
	if th.has("creature"):
		if c.is_hostile_to(th["creature"]):
			lines.append("들어 올릴 확률 %d%%" % roundi(lift_chance(c, th["creature"]) * 100))
		var drop: int = maxi(world["grid"].height(world["grid"].cell_of(c)) - world["grid"].height(landing(world["grid"], cell, th["creature"])), 0)
		if drop > 0:
			lines.append("낙하 %d단계" % drop)
	return {"valid": true, "lines": lines}


static func execute(world: Dictionary, c: Node, key: String, cell: Vector2i) -> Dictionary:
	var th := pick(world, c, key)
	var why := problem(world, c, th, cell)
	if why != "":
		return {"ok": false, "reason": why}
	return _throw_creature(world, c, th, cell) if th.has("creature") else _throw_object(world, c, th, cell)


static func _spend(c: Node) -> bool:
	var Combat := load("res://scripts/rules/combat.gd")
	if int(c.turn.get("attacks_left", 0)) <= 0:  # 공격 행동의 공격 하나(추가 공격과 이어진다 — BG3)
		if not Combat.spend(c, "action"):
			return false
		c.turn["attacks_left"] = c.attacks_per_action
	c.turn["attacks_left"] -= 1
	return true


static func _throw_object(world: Dictionary, c: Node, th: Dictionary, cell: Vector2i) -> Dictionary:
	var grid: Node = world["grid"]
	var Combat := load("res://scripts/rules/combat.gd")
	var obj: Dictionary = (th["obj"] as Dictionary).duplicate(true)
	var t: Node = grid.creature_at(cell)
	var r := {"ok": true}
	if t != null:
		r = Combat.throw_object(world, c, t, th["kg"], -1, str(obj.get("art", obj.get("id", ""))))
		if not r.get("ok", false):
			return r
	elif not _spend(c):
		return {"ok": false, "reason": "행동이 없다"}
	else:
		EventBus.on_item_use.emit({"creature": c, "verb": "throw", "item": "object", "cell": cell, "target": null, "object_art": str(obj.get("art", ""))})
	grid.remove_object(th["cell"])
	drop_object(world, obj, cell, th["kg"])
	hear(world, c, cell)
	return r


## 물체가 cell에 떨어진다: 담긴 것·터지는 것은 거기서 깨지고, 나머지는 상한 채 놓이거나 부서진다(속의 물건은 더미로).
static func drop_object(world: Dictionary, obj: Dictionary, cell: Vector2i, kg: float) -> void:
	var grid: Node = world["grid"]
	var fragile: bool = not obj.get("contents", {}).is_empty() or obj.has("burst")
	var hp := int(obj.get("hp", 1)) - int(Dice.roll(Physics.throw_damage_dice(kg), "떨어진 물건")["total"])
	var at := landing(grid, cell)
	if (fragile or hp <= 0) and world.get("surfaces") != null:
		var here: Dictionary = grid.object_at(cell)
		if here.is_empty():  # 생물이 선 칸이라도 그 자리에서 깨진다
			grid.place_object(cell, obj)
			world["surfaces"].break_object(cell)
			return
	obj["hp"] = maxi(hp, 1)
	if at != Vector2i(-1, -1):
		grid.place_object(at, obj)
	else:
		for item: String in obj.get("loot", {}):
			for _i in int(obj["loot"][item]):
				load("res://scripts/rules/combat.gd").drop_item(grid, cell, item)


static func _throw_creature(world: Dictionary, c: Node, th: Dictionary, cell: Vector2i) -> Dictionary:
	var grid: Node = world["grid"]
	var o: Node = th["creature"]
	if not _spend(c):
		return {"ok": false, "reason": "행동이 없다"}
	if c.is_hostile_to(o):
		var dc := _dc(o)
		var chk := Resolver.ability_check(c, "str", dc, {"skill": "athletics", "other": o})
		if int(chk["total"]) < dc:
			Dice.log_text("%s: %s을(를) 들어 올리지 못했다" % [c.label(), o.label()])
			return {"ok": true, "success": false, "check": chk}
	return fling(world, c, o, cell, th["kg"], grid.elevation(c))


## 생물이 cell로 날아가 떨어진다(던지기·염력). from_h = 날아오른 높이
static func fling(world: Dictionary, by: Node, o: Node, cell: Vector2i, kg: float, from_h: int) -> Dictionary:
	var grid: Node = world["grid"]
	var hit: Node = grid.creature_at(cell)
	var at := landing(grid, cell, o)
	if at == Vector2i(-1, -1):
		return {"ok": false, "reason": "떨어질 자리가 없다"}
	Dice.log_text("%s → %s 던져짐" % [by.label(), o.label()])
	grid.move_creature(o, at)
	var dmg := int(Dice.roll(Physics.throw_damage_dice(kg), "던지기 피해")["total"])
	var out := {"ok": true, "success": true, "landing": at}
	if by.is_hostile_to(o) or hit != null:
		Resolver.apply_damage(o, [{"amount": dmg, "damage_type": "bludgeoning"}], {"attacker": by})
	if hit != null and hit != o and not hit.dead:
		Resolver.apply_damage(hit, [{"amount": dmg, "damage_type": "bludgeoning"}], {"attacker": by})
	var drop := maxi(from_h - grid.height(at), 0)
	if drop > 0 and not o.dead:
		out["fall"] = Physics.fall(o, drop, grid.surface_id(at))
	if by.is_hostile_to(o) and not o.dead:
		o.apply_condition("prone", -1)
	hear(world, by, cell)
	return out


## 떨어지는 소리: 아직 알아채지 못한 적이 그쪽을 돌아본다(시야 원뿔이 돌아간다 — 유인)
static func hear(world: Dictionary, by: Node, cell: Vector2i) -> void:
	var grid: Node = world["grid"]
	for o: Node in grid.creatures():
		if o == by or o.dead or o.is_down() or not by.is_hostile_to(o) or str(o.awareness.get(by, {}).get("state", "")) == "alerted":
			continue
		var d: Vector2i = cell - grid.cell_of(o)
		if d != Vector2i.ZERO and maxi(absi(d.x), absi(d.y)) <= HEAR and not o.has_condition("unconscious"):
			o.facing = Vector2i(signi(d.x), signi(d.y))

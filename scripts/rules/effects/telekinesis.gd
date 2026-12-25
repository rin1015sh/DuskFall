extends "res://scripts/rules/effect_script.gd"
## 염력(BG3 수치): 12칸 안의 물체나 생물을 집어 12칸 안 다른 칸으로 던진다. 첫 칸 = 집을 것, 둘째 칸 = 던질 자리(opts.second_cell).
## 적은 근력 내성에 성공하면 버틴다. 집중하는 동안 행동으로 다시 쓴다(슬롯 없음). 물체는 900kg까지(바위도 든다).
const U := preload("res://scripts/rules/spell_util.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Throwing := preload("res://scripts/rules/throwing.gd")
const REACH := 12
const MAX_KG := 900.0


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	return _hurl(ctx)


func recast(ctx: Dictionary) -> Dictionary:
	return _hurl(ctx)


func _hurl(ctx: Dictionary) -> Dictionary:
	var world: Dictionary = ctx["world"]
	var grid: Node = world["grid"]
	var c: Node = ctx["self"]
	var from: Vector2i = ctx["aim"]
	var to: Vector2i = ctx["opts"].get("second_cell", Vector2i(-1, -1))
	if not grid.in_bounds(to) or to == from:
		return {"ok": false, "reason": "던질 자리를 골라야 한다"}
	if grid.distance(grid.cell_of(c), to) > REACH or grid.distance(grid.cell_of(c), from) > REACH:
		return {"ok": false, "reason": "사거리 밖"}
	if not grid.has_line_of_sight(grid.cell_of(c), to):
		return {"ok": false, "reason": "보이지 않는다"}
	var o: Node = grid.creature_at(from)
	if o != null and o != c:
		if Throwing.landing(grid, to, o) == Vector2i(-1, -1):
			return {"ok": false, "reason": "떨어질 자리가 없다"}
		if c.is_hostile_to(o) and Resolver.saving_throw(o, "str", U.dc(ctx), {"source": c})["success"]:
			return {"ok": true, "saved": true}
		return Throwing.fling(world, c, o, to, float(o.weight_kg), maxi(grid.elevation(c), grid.height(from)))
	var obj: Dictionary = grid.object_at(from).duplicate(true)
	if not obj.has("weight_kg") or float(obj["weight_kg"]) > MAX_KG:
		return {"ok": false, "reason": "들 수 있는 것이 없다"}
	grid.remove_object(from)
	var kg := float(obj["weight_kg"])
	var t: Node = grid.creature_at(to)
	if t != null and not Resolver.saving_throw(t, "dex", U.dc(ctx), {"source": c})["success"]:
		var dmg := int(Dice.roll(load("res://scripts/rules/physics.gd").throw_damage_dice(kg), "염력으로 던진 물건")["total"])
		Resolver.apply_damage(t, [{"amount": dmg, "damage_type": "bludgeoning"}], {"attacker": c})
	Throwing.drop_object(world, obj, to, kg)
	Throwing.hear(world, c, to)
	return {"ok": true}

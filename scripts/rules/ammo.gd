extends RefCounted
## 특수 화살(BG3 — bg3.wiki Arrows): 활·석궁(탄약 속성)으로 쏘는 원거리 공격 하나 + 화살 효과. 쏘면 한 발 사라진다.
## 아이템 use.arrow:
##   hit: [효과] — 명중하면. damage{dice, damage_type}(공격 피해에 더함 — item_riders.gd가 메타 arrow_hit을 읽음)
##        · apply_condition{id, turns} · break_concentration{}
##   slaying: [생물 종류] — 그 종류에 명중하면 무기 피해 주사위를 한 번 더(BG3 '무기 피해 2배')
##   area: {radius, save, dc(없으면 8 + 민첩 + 숙련), fail, success, surface, cloud, turns, push} — 맞든 빗나가든 대상 칸 중심
##   splash: {count, range, behind} — 명중하면 다른 적 count명(대상 range칸 안)에게, behind면 대상 바로 뒤 생물에게 무기 피해 절반
const Combat := preload("res://scripts/rules/combat.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Area := preload("res://scripts/rules/area.gd")
const Interact := preload("res://scripts/rules/interact.gd")


## 지금 쏠 수 있는 활·석궁인가(원거리 세트 주무기가 탄약 속성).
static func launcher(c: Node) -> Dictionary:
	var w := Combat.weapon_data(str(c.weapon_sets.get("ranged", {}).get("main", "")))
	return w if "ammunition" in w.get("properties", []) else {}


static func shoot(world: Dictionary, c: Node, item_id: String, t: Node) -> Dictionary:
	var item := RulesDB.get_entry("item", item_id)
	var ar: Dictionary = item.get("use", {}).get("arrow", {})
	if ar.is_empty() or Interact.count(world, item_id, c) <= 0:
		return {"ok": false, "reason": "화살이 없다"}
	var w := launcher(c)
	if w.is_empty():
		return {"ok": false, "reason": "활·석궁이 있어야 한다"}
	if t == null or t.dead:
		return {"ok": false, "reason": "생물을 골라야 한다"}
	if c.active_set != "ranged":
		Combat.switch_weapon_set(c)
	return _loose(world, c, item, ar, t, w, func() -> Dictionary: return Combat.attack(world, c, t))


## 몬스터가 제 원거리 행동 a로 특수 화살을 쏜다(ai/satchel.gd) — 화살 효과는 파티와 같다
static func shoot_as_monster(world: Dictionary, m: Node, item_id: String, t: Node, a: Dictionary) -> Dictionary:
	var item := RulesDB.get_entry("item", item_id)
	var d: Dictionary = a["damage"][0]
	return _loose(world, m, item, item["use"]["arrow"], t, {"damage": str(d["dice"]), "damage_type": str(d["damage_type"])},
		func() -> Dictionary: return Combat.monster_action(world, m, str(a["id"]), t, "ranged"))


static func _loose(world: Dictionary, c: Node, item: Dictionary, ar: Dictionary, t: Node, w: Dictionary, attack: Callable) -> Dictionary:
	var extra: Array = []
	for e: Dictionary in ar.get("hit", []):
		if str(e["type"]) == "damage":
			extra.append({"dice": str(e["dice"]), "damage_type": str(e["damage_type"])})
	if str(t.creature_type) in ar.get("slaying", []):
		extra.append({"dice": str(w["damage"]), "damage_type": str(w["damage_type"])})
	var grid: Node = world["grid"]
	var center: Vector2i = grid.cell_of(t)
	c.set_meta("arrow_hit", extra)
	var res: Dictionary = attack.call()
	c.remove_meta("arrow_hit")
	if not res.get("ok", true):
		return res
	res["ok"] = true
	Interact.take(world, str(item["id"]), 1, c)
	Dice.log_text("%s: %s" % [c.label(), item["name"]["ko"]])
	if res.get("hit", false):
		for e: Dictionary in ar.get("hit", []):
			match str(e["type"]):
				"apply_condition":
					t.apply_condition(str(e["id"]), int(e.get("turns", 0)), c)
				"break_concentration":
					if not t.concentration.is_empty():
						t.break_concentration(str(item["name"]["ko"]))
		_splash(world, c, t, w, ar.get("splash", {}))
	_area(world, c, center, ar.get("area", {}))
	return res


static func _area(world: Dictionary, c: Node, center: Vector2i, a: Dictionary) -> void:
	if a.is_empty():
		return
	var grid: Node = world["grid"]
	var cells: Array[Vector2i] = Area.circle(grid, center, int(a.get("radius", 1)))
	var hit: Array = Area.creatures_in(grid, cells).filter(func(o: Node) -> bool: return not o.dead)
	var dc: int = int(a.get("dc", 8 + c.ability_mod("dex") + c.proficiency_bonus))
	var check: Dictionary = {"ability": str(a["save"]), "dc": dc} if a.has("save") else {}
	if not hit.is_empty() and a.has("fail"):
		Resolver.save_effect(hit, check, a["fail"], a.get("success", []), {"source": c, "attacker": c})
	if a.has("push"):
		for o: Node in hit:
			if o != c and not o.dead and not Resolver.saving_throw(o, "str", dc).get("success", false):
				Combat._push_up_to(world, c, o, int(a["push"]))
	if world.has("surfaces") and world["surfaces"] != null:
		if a.has("surface"):
			world["surfaces"].place_surface(cells, str(a["surface"]), {"source": c, "turns": int(a.get("turns", -1))} if a.has("turns") else {"source": c})
		if a.has("cloud"):
			world["surfaces"].place_cloud(cells, str(a["cloud"]), {"source": c, "turns": int(a.get("turns", 3))})


static func _splash(world: Dictionary, c: Node, t: Node, w: Dictionary, sp: Dictionary) -> void:
	if sp.is_empty():
		return
	var grid: Node = world["grid"]
	var others: Array = []
	if sp.get("behind", false):
		var d: Vector2i = grid.cell_of(t) - grid.cell_of(c)
		var o: Node = grid.creature_at(grid.cell_of(t) + Vector2i(signi(d.x), signi(d.y)))
		if o != null and o != c:
			others.append(o)
	else:
		for o: Node in grid.creatures():
			if o != t and not o.dead and c.is_hostile_to(o) and grid.distance_between(t, o) <= int(sp.get("range", 4)) and others.size() < int(sp.get("count", 3)):
				others.append(o)
	for o: Node in others:
		var amount: int = Dice.roll(str(w["damage"]), "화살 퍼짐")["total"] / 2
		Resolver.apply_damage(o, [{"amount": maxi(amount, 1), "damage_type": str(w["damage_type"])}], {"attacker": c})

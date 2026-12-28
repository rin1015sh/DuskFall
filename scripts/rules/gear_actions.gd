extends RefCounted
## 장비가 주는 행동(2026-12-25 — weapon_actions.json group "gear"·kind "gear", 장비 equip.actions로 얻는다).
## 데이터: target self|ally|enemy, range_tiles, do(효과 목록 — item_traits.gd _do), to(기본 대상), when(쓸 수 있는 조건 — 상태시험),
##         cost action|bonus|free, recharge short|long(기본 짧은 휴식 1회), unlimited(횟수 없음), hostile(적대 행동).
## 무기로 때리는 고유 동작은 kind 없이 actions_weapon._special_attack의 보통 길을 탄다(extra_damage·condition·save·on_hit_do).

const Combat := preload("res://scripts/rules/combat.gd")
const ItemTraits := preload("res://scripts/rules/item_traits.gd")


static func problem(world: Dictionary, c: Node, wa: Dictionary, t: Node) -> String:
	if not ItemTraits.holds(c, wa.get("when", [])):
		return "지금은 쓸 수 없다"
	if wa.get("per_turn", false) and str(wa["id"]) in c.turn.get("item_rider_used", []):
		return "이번 턴에 이미 썼다"
	if str(wa.get("target", "enemy")) == "self":
		return ""
	if t == null or t.dead:
		return "대상이 없다"
	if str(wa.get("target", "enemy")) == "ally" and c.is_hostile_to(t):
		return "아군을 골라야 한다"
	if wa.has("max_size") and ItemTraits.SIZES.find(str(t.size)) > ItemTraits.SIZES.find(str(wa["max_size"])):
		return "너무 큰 대상"
	if wa.has("target_types") and not str(t.creature_type) in wa["target_types"]:
		return "이 대상에게는 쓸 수 없다"
	var g: Node = world["grid"]
	if g.distance_between(c, t) > int(wa.get("range_tiles", 1)):
		return "너무 멀다(%d칸까지)" % int(wa.get("range_tiles", 1))
	return "" if g.can_see(c, t) else "보이지 않는다"


## 턴당 한 번 쓰는 동작의 기록.
static func mark(c: Node, wa: Dictionary) -> void:
	if wa.get("per_turn", false):
		c.turn["item_rider_used"] = c.turn.get("item_rider_used", []) + [str(wa["id"])]


static func preview(world: Dictionary, c: Node, key: String, wa: Dictionary, cell: Vector2i, t: Node, out: Dictionary) -> void:
	var why := problem(world, c, wa, t)
	if why != "":
		out["valid"] = false
		out["lines"] = [why]
		return
	var g: Node = world["grid"]
	var to := str(wa.get("to", "foe"))
	var n := int(to.get_slice(":", 1)) if ":" in to else 0
	if to.begins_with("line:"):
		load("res://scripts/rules/strike_area.gd").add_preview(world, c, key, wa, cell, "-", out)
	elif n > 0:
		var mid: Vector2i = cell if to.contains("near_foe") else g.cell_of(c)
		out["area"] = load("res://scripts/rules/area.gd").circle(g, mid, n)  # 어디까지 닿는지 칸으로
	for e: Dictionary in wa.get("do", []):
		if str(e["type"]) == "save" and t != null:
			var dc: int = ItemTraits.Fx.dc_of(c, e.get("dc", 13))
			out["lines"].append("%s 내성 DC %d" % [str(e["ability"]).to_upper(), dc])
			out["chance"] = load("res://scripts/rules/resolver.gd").preview_save_fail(t, str(e["ability"]), dc)
	if key != "" and out["lines"].is_empty():
		out["lines"].append(str(wa["name"]["ko"]))


static func use(world: Dictionary, c: Node, key: String, wa: Dictionary, t: Node) -> Dictionary:
	var why := problem(world, c, wa, t)
	if why != "":
		return {"ok": false, "reason": why}
	if not Combat.spend(c, str(wa["cost"])):
		return {"ok": false, "reason": "비용이 없다"}
	mark(c, wa)
	if not wa.get("unlimited", false):
		c.spend_resource(str(wa.get("resource", key)))
	Dice.log_text("%s: %s" % [c.label(), wa["name"]["ko"]])
	var foe: Node = t if str(wa.get("target", "enemy")) != "self" else null
	ItemTraits.Fx.run(c, wa["do"], {"foe": foe}, str(wa.get("to", "foe" if foe != null else "self")), str(c.get_meta("gear_actions", {}).get(key, "")))
	if wa.get("hostile", str(wa.get("target", "enemy")) == "enemy") and world.get("turns") != null:
		world["turns"].notify_hostile_action(c)
	return {"ok": true}

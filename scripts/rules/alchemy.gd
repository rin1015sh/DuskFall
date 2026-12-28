extends RefCounted
## 연금술(2026-12-25, 룰북 1단계 '제작': 재료만 있으면 판정 없이). 데이터 data/content/recipes.json(id = 만들어지는 아이템, needs = 재료 → 개수).
## BG3의 두 단계(재료 → 추출물 → 물약)를 한 단계로 줄였다. 어디서나, 전투 밖에서만. 시간은 들지 않는다.
## 제조법은 그 재료 하나라도 손에 넣어 본 적이 있으면 안다(world.brewed = 본 재료들). 재료는 파티 모두의 소지품에서, 캠프에서는 보관함에서도 쓴다.

const DOUBLE_DC := 15  # 능력 태그 double_brew: 의학 판정
const Interact := preload("res://scripts/rules/interact.gd")


static func have(world: Dictionary, item: String) -> int:
	return Interact.count(world, item) + (Interact.stash_count(world, item) if world.get("at_camp", false) else 0)


## 아는 제조법: [{id, needs, can(지금 만들 수 있는 개수)}] — 만들 수 있는 것이 먼저
static func known(world: Dictionary) -> Array:
	var seen: Dictionary = world.get_or_add("brewed", {})
	var out: Array = []
	for r: Dictionary in RulesDB.entries_ro("recipe"):
		var can := 999
		for m: String in r["needs"]:
			var n := have(world, m)
			if n > 0:
				seen[m] = true
			can = mini(can, n / int(r["needs"][m]))
		if r["needs"].keys().any(func(m: String) -> bool: return seen.has(m)):
			out.append({"id": str(r["id"]), "needs": r["needs"], "can": can})
	var ready := out.filter(func(r: Dictionary) -> bool: return int(r["can"]) > 0)
	return ready + out.filter(func(r: Dictionary) -> bool: return int(r["can"]) <= 0)


static func problem(world: Dictionary, id: String) -> String:
	if world.get("turns") != null and world["turns"].in_combat:
		return "전투 중에는 만들 수 없다"
	var r := RulesDB.get_entry("recipe", id)
	if r.is_empty():
		return "모르는 제조법"
	for m: String in r["needs"]:
		if have(world, m) < int(r["needs"][m]):
			return "재료가 모자란다"
	return ""


## 하나 만든다. c = 받는 이. 결과 {"ok", "item", "reason"}
static func make(world: Dictionary, id: String, c: Node) -> Dictionary:
	var why := problem(world, id)
	if why != "":
		return {"ok": false, "reason": why}
	var needs: Dictionary = RulesDB.get_entry("recipe", id)["needs"]
	for m: String in needs:
		for i in int(needs[m]):
			if not Interact.take(world, m, 1):
				var left := int(world["stash"][m]) - 1
				if left > 0:
					world["stash"][m] = left
				else:
					world["stash"].erase(m)
	var n := 1
	if c != null and c.has_cap("double_brew") and load("res://scripts/rules/resolver.gd").ability_check(c, "wis", DOUBLE_DC, {"skill": "medicine"})["success"]:
		n = 2  # 실험적 연금술(BG3): 의학 판정에 성공하면 두 개
	Interact.give(world, id, n, c)
	Interact.Goals.notice(world, "craft", ["brew"])
	return {"ok": true, "item": id, "count": n}

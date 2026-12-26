extends RefCounted
## 깨지기 쉬운 짐(2026-12-26 — 작은 퀘스트 '할머니의 간장독'): 아이템 데이터 "fragile": {"into": "<남는 아이템>"}(빈 글이면 아무것도 안 남는다).
## 지고 뛰거나(전투·탐험 도약 착지) 떨어지면 깨진다. 걷기·맞기로는 깨지지 않는다. 다른 사람에게 건네고 뛰는 것은 괜찮다.


static func jolt(c: Node) -> Array[String]:
	var broken: Array[String] = []
	for id: String in c.inventory.keys():
		var e: Dictionary = RulesDB.get_entry("item", id)
		if not e.has("fragile"):
			continue
		var n := int(c.inventory[id])
		c.inventory.erase(id)
		var into := str(e["fragile"].get("into", ""))
		if into != "":
			c.inventory[into] = int(c.inventory.get(into, 0)) + n
		broken.append(id)
		Dice.log_text("쨍! %s — 깨졌다" % str(e["name"]["ko"]))
		EventBus.on_narrate.emit({"ko": "쨍. 짐 속에서 무언가 깨지는 소리가 났습니다.", "en": "Crack. Something in the pack has just broken."}, e["name"])
	if not broken.is_empty():
		load("res://scripts/rules/interact.gd").update_load(c)
	return broken

extends RefCounted
## 시전 전에 고르는 주문 갈래(BG3 하위 주문 — 원소·능력·저주 종류·확대/축소, 2026-12-24).
## 주문 데이터 variants {"key": opts 키, "options": [{"id", "name"}]} — 고른 값은 시전자 options["variant:<주문>"]에 남아 다음에도 쓴다.
## 고르지 않았으면 첫 항목. 첫 항목 id가 "auto"면 opts를 넣지 않는다(주문 스크립트가 상황에 맞게).


static func of(spell_id: String) -> Array:
	return RulesDB.get_entry("spell", spell_id).get("variants", {}).get("options", [])


static func picked(c: Node, spell_id: String) -> String:
	var list := of(spell_id)
	if list.is_empty():
		return ""
	var id := str(c.options.get("variant:" + spell_id, ""))
	return id if list.any(func(o: Dictionary) -> bool: return str(o["id"]) == id) else str(list[0]["id"])


static func pick(c: Node, spell_id: String, id: String) -> void:
	c.options["variant:" + spell_id] = id


## 시전 opts에 고른 갈래를 넣는다. 부르는 쪽이 이미 정했으면(AI·저장·테스트) 그대로.
static func with(c: Node, spell_id: String, opts: Dictionary) -> Dictionary:
	var v: Dictionary = RulesDB.get_entry("spell", spell_id).get("variants", {})
	if v.is_empty() or opts.has(v["key"]):
		return opts
	var id := picked(c, spell_id)
	return opts if id in ["", "auto"] else opts.merged({v["key"]: id})

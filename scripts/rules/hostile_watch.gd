extends RefCounted
## 적대 행동을 '결과'로 판정한다(2026-12-25, 기획서 A1). 전에는 행동 이름 목록으로만 봐서 화염병·산 플라스크 던지기,
## 적을 고르는 기능, 부른 물체(영적 무기)의 공격이 탐험 중 전투를 열지 못했다 — 적이 맞기만 했다.
##   before() → 행동을 하기 전 적들의 HP·상태를 적어 두고, harmed() → 하고 나서 해를 입은 적 하나를 돌려준다.
##   빗나가거나 내성에 성공해도 적대 행동인 것(적 칸에 던지기·적을 고르는 기능)은 aimed()가 본다.

const AIMED := ["throw_item", "throw_weapon", "shoot_arrow", "entity"]


static func before(world: Dictionary, c: Node) -> Dictionary:
	var out := {}
	for o: Node in world["grid"].creatures():
		if o != c and not o.dead and o.team != "neutral" and c.is_hostile_to(o):
			out[o] = {"hp": o.hp + o.temp_hp, "conds": _conds(o)}
	return out


static func harmed(snap: Dictionary) -> Node:
	for o: Variant in snap:
		if not is_instance_valid(o):
			continue
		if o.dead or o.hp + o.temp_hp < int(snap[o]["hp"]):
			return o
		var had: Dictionary = snap[o]["conds"]
		for id: String in _conds(o):
			if not had.has(id):
				return o
	return null


## 고른 칸의 적을 노린 행동인가(맞았는지는 상관없다)
static func aimed(c: Node, key: String, def: Dictionary, t: Node) -> bool:
	if t == null or not c.is_hostile_to(t):
		return false
	var head := key.get_slice(":", 0)
	return head in AIMED or (head == "feature" and str(def.get("target", "")) == "enemy")


static func _conds(o: Node) -> Dictionary:
	var out := {}
	for cond: Dictionary in o.conditions:
		out[str(cond["id"])] = true
	return out

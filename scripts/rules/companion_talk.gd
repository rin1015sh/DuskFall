extends RefCounted
## 동료에게 말 걸기(2026-12-15 — 스토리보드 엔진 요구 H2).
##   캠프에서 영입 동료(파티·캠프 대기)를 누르면 그 동료의 대화가 열린다. 어떤 대화인지는 데이터가 정한다:
##   대화 데이터 `companion_talk {who, requires, priority}` — who = 동료 스폰 id(생물 이름), requires는 대화 선택지와 같은 문법
##   (`!x`·`a|b`), 맞는 것 중 priority가 가장 큰 하나(막별 캠프 대화 < 마지막 밤 3단계 대화).
##   캠프 대기 동료와의 대화 첫 노드에는 엔진이 '파티 교대' 선택지를 덧붙인다(dialogue.gd SWAP_INDEX).

const Dialogue := preload("res://scripts/rules/dialogue.gd")


## 이 동료에게 지금 열 대화 id(없으면 "").
static func dialogue_for(world: Dictionary, c: Node) -> String:
	var who := str(c.name)
	var best := ""
	var best_p := -2147483648
	for d: Dictionary in RulesDB.entries("dialogue"):
		var ct: Dictionary = d.get("companion_talk", {})
		if ct.is_empty() or str(ct.get("who", "")) != who:
			continue
		var p := int(ct.get("priority", 0))
		if p > best_p and Dialogue.requires_met(world, ct.get("requires", [])):
			best = str(d["id"])
			best_p = p
	return best


## 영입한 동료인가(파티 또는 캠프 대기).
static func is_companion(world: Dictionary, c: Node) -> bool:
	return c in world.get("party", []) or c in world.get("roster", [])


## speaker가 c에게 말을 걸 수 있으면 대화 id, 아니면 "". 캠프에서만(동료 대화는 모닥불 가 장면으로 쓰였다).
static func talk_id(world: Dictionary, speaker: Node, c: Node) -> String:
	if not world.get("at_camp", false) or c == speaker or c.dead or speaker == null or speaker.dead:
		return ""
	if not is_companion(world, c):
		return ""
	if world.get("turns") != null and world["turns"].in_combat:
		return ""
	return dialogue_for(world, c)

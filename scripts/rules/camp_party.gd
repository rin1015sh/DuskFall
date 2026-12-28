extends RefCounted
## 캠프에서 동료를 들이고 쉬게 하기(2026-12-29 — 사용자: BG3처럼 파티에 들이고 내보내는 대화가 있나).
##   캠프에서 동료에게 말을 걸면 첫 노드에 엔진이 덧붙인다(dialogue.gd):
##   쉬는 동료 + 빈자리 = '같이 가자' · 쉬는 동료 + 네 명 꽉 참 = 남을 동료를 골라 바꾸기 · 파티 동료 = '캠프에서 쉬어 줘'.
##   고르면 dialogues/camp_party.json의 join_<이름>·rest_<이름> 대답으로 넘어간다(없으면 바로 닫는다).
##   내가 만든 캐릭터는 남길 수 없다. 동료가 하나도 없는 파티(시험용)만 말하는 사람과 바꾼다.

const Progression := preload("res://scripts/rules/progression.gd")
const JOIN := 1002
const REST := 1003
const TRADE := 1010  # + 파티 자리 번호
const TALK := "camp_party"


static func is_companion(c: Node) -> bool:
	return RulesDB.has_entry("regard", str(c.name))


## 지금 이 동료와 할 수 있는 것 [{index, kind, text}]
static func rows(world: Dictionary, npc: Node, speaker: Node) -> Array:
	var party: Array = world.get("party", [])
	if npc == null or not world.get("at_camp", false) or npc.dead:
		return []
	if npc in party:
		return [{"index": REST, "kind": "swap", "text": {"ko": "이번엔 캠프에서 쉬고 있어 줘.", "en": "Stay at camp this time."}}] if party.size() > 1 and npc != speaker and is_companion(npc) else []
	if not npc in world.get("roster", []):
		return []
	if party.size() < Progression.PARTY_MAX:
		return [{"index": JOIN, "kind": "swap", "text": {"ko": "같이 가자.", "en": "Come with us."}}]
	var out: Array = []
	for i in party.size():
		var c: Node = party[i]
		if is_companion(c) and not c.dead:
			out.append({"index": TRADE + i, "kind": "swap", "text": {"ko": "같이 가자. (캠프에 남는 사람: %s)" % c.label(), "en": "Come with us. (%s stays at camp)" % c.label()}})
	return out


static func owns(index: int) -> bool:
	return index in [JOIN, REST] or index >= TRADE and index < TRADE + Progression.PARTY_MAX


## 고른 것을 한다. 결과: 이어서 보여 줄 노드 id("" = 못 함)
static func act(world: Dictionary, npc: Node, speaker: Node, index: int) -> String:
	if not rows(world, npc, speaker).any(func(r: Dictionary) -> bool: return r["index"] == index):
		return ""
	var ok := false
	if index == REST:
		ok = Progression.send_to_camp(world, npc)
	elif index == JOIN:
		ok = Progression.join_from_camp(world, npc)
	else:
		ok = Progression.swap(world, world["party"][index - TRADE], npc)
	return ("" if not ok else "rest_" if index == REST else "join_") + (str(npc.name) if ok else "")

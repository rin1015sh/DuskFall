extends RefCounted
## 동료와의 밤(2026-12-26 — 계획 docs/plan/CONTENT_IMMERSION.md 4절). 장면은 대화 데이터, 여기는 누가 곁에 있고 누구와 어떤 사이인지만.
##   고비 셋: bond_<동료>_1 눈치채기 → _2 고백 → _3 그 사람의 이야기가 끝난 자리. 긴 휴식에 하룻밤 하나(호감도가 높은 사람부터), 캠프에서 말을 걸어도 열린다.
##   깃발: spark_<동료>(마음을 비쳤다) · love_<동료>(연인) · true_<동료>(고비를 함께 넘었다) · ended_<동료>(헤어졌다 — 다시 이어지지 않는다)
##   대화 조건: here:<동료>(파티나 캠프에 살아 있다) · love:<동료> · love:any(누구든) · love:two(둘 이상과 깊다)
##   효과: {"type": "love_only", "who": 동료}(그 사람만 남기고 나머지와 헤어진다 — who가 없으면 모두와)

const Favor := preload("res://scripts/rules/favor.gd")
const HURT := 15  # 헤어진 사람의 마음


## 파티나 캠프에 살아 있는 그 동료(없으면 null)
static func present(world: Dictionary, who: String) -> Node:
	for c: Variant in world.get("party", []) + world.get("roster", []):
		if is_instance_valid(c) and str(c.name) == who and not c.dead:
			return c
	return null


static func in_love(world: Dictionary, who: String) -> bool:
	var f: Dictionary = world.get("flags", {})
	return f.has("love_" + who) and not f.has("ended_" + who)


## 지금 연인인 사람들
static func loves(world: Dictionary) -> Array:
	return RulesDB.ids("regard").filter(func(id: String) -> bool: return in_love(world, id))


## 대화 조건(talk_tokens.gd)
static func met(world: Dictionary, head: String, v: String) -> bool:
	if head == "here":
		return present(world, v) != null
	match v:
		"any":
			return not loves(world).is_empty()
		"two":  # 곁에 있는 사람만 — 떠난 사람은 묻지 않는다
			return loves(world).filter(func(id: String) -> bool: return present(world, id) != null).size() >= 2
	return in_love(world, v)


static func keep_only(world: Dictionary, who: String) -> void:
	for id: String in loves(world):
		if id == who:
			continue
		world["flags"]["ended_" + id] = true
		Favor.add(world, id, -HURT, present(world, id))


## 긴 휴식 뒤 장면을 열 때의 상대와 말하는 사람: {npc, speaker}
static func seats(world: Dictionary, dialogue: Dictionary) -> Dictionary:
	var npc := present(world, str(dialogue.get("on_long_rest", {}).get("who", "")))
	var speaker: Node = null
	for p: Node in world.get("party", []):
		if p != npc and not p.dead and not p.is_down() and (speaker == null or p.has_meta("leader")):
			speaker = p
	return {"npc": npc, "speaker": speaker}

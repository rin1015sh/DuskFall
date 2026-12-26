extends RefCounted
## 동료가 떠난다(2026-12-16 — 스토리보드 엔진 요구 H4). Progression.recruit의 반대.
##   대화 효과 {"type": "leave_party", "who": 스폰 id(없으면 대화 상대), "stay": true면 맵에 중립으로 남는다(관문·계산의 방)}.
##   파티·캠프 명단에서 빼고 팀을 중립으로. 들고 있던 소지품은 캠프 보관함으로(BG3에서 떠난 동료 짐을 잃지 않게),
##   장비는 맵을 떠나는 경우만 보관함으로(남는 경우는 입은 채로 보인다). 마지막 파티원은 떠날 수 없다.
##   맵을 떠난 노드는 world["departed"]에 두었다가 화면이 세계를 치울 때 같이 치운다.

const Interact := preload("res://scripts/rules/interact.gd")


## 결과: 떠났으면 true.
## again = 잠깐 함께한 사람(감옥의 티스): 다른 맵에서 다시 만난다. 제 장비는 그대로 갖고, 맡아 둔 것만 돌려준다.
static func leave(world: Dictionary, c: Node, stay: bool = false, again: bool = false) -> bool:
	if c == null or not is_instance_valid(c):
		return false
	var party: Array = world.get("party", [])
	var roster: Array = world.get("roster", [])
	if not c in party and not c in roster:
		return false
	if c in party and party.size() <= 1:
		return false
	party.erase(c)
	roster.erase(c)
	load("res://scripts/rules/story_spawns.gd").mark_gone(world, c, not again)  # 영입한 맵에 다시 가도 없다
	_hand_over(world, c, stay, again)  # 먼저: 장비를 벗기면 명세로 다시 만들어진다(팀도 명세 값으로)
	if c.has_meta("spec"):
		var spec: Dictionary = c.get_meta("spec")
		spec["team"] = "neutral"
	c.team = "neutral"
	c.sneaking = false
	c.awareness.clear()
	if c.has_meta("leader"):
		c.remove_meta("leader")
	if world.get("explore") != null:
		var ex: Node = world["explore"]
		ex.party.erase(c)
		ex.linked.erase(c)
		if ex.leader == c:
			ex.leader = party[0] if not party.is_empty() else null
	if not stay:
		if world["grid"].has_creature(c):
			world["grid"].remove(c)
		if not world.has("departed"):
			world["departed"] = []
		world["departed"].append(c)
	else:
		c.set_meta("stayed", true)  # 불러오거나 다시 와도 그 자리에(StorySpawns.restore_missing)
	Dice.log_text("%s가 파티를 떠났다" % c.label())
	return true


## 생물 이름(스폰 id)으로 영입 동료를 찾는다.
static func find(world: Dictionary, who: String) -> Node:
	for c: Node in world.get("party", []) + world.get("roster", []):
		if is_instance_valid(c) and str(c.name) == who:
			return c
	return null


static func _hand_over(world: Dictionary, c: Node, stay: bool, again: bool = false) -> void:
	if not stay and c.has_meta("spec"):
		var E: Variant = load("res://scripts/rules/equipment.gd")
		var own: Array = []
		if again:
			own = load("res://scripts/rules/character_builder.gd").build(load("res://scripts/rules/character_builder.gd").default_spec(c.class_id, 1))["creature"].equipment.values()
		for slot: String in c.equipment.keys():
			if str(c.equipment[slot]) != "" and not str(c.equipment[slot]) in own:
				E.unequip(world, c, slot)
	for item: String in c.inventory.keys():
		var n := int(c.inventory[item])
		if n <= 0:
			continue
		if item == "gold":
			Interact.gain(world, "gold", n)  # 금화는 남은 파티에게
		else:
			Interact.stash_add(world, item, n)
	c.inventory.clear()

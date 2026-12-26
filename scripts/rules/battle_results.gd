extends RefCounted
## 전투 결과로 켜는 플래그(2026-12-16 — 스토리보드 엔진 요구 H9). 이야기 인물 사망 플래그(H13)도 여기서.
##   대화 효과 {"type": "result_flags", "flags": [...], "on": "death"|"defeat", "who": 스폰 id(없으면 대화 상대)}:
##     전투를 여는 노드가 결과를 미리 켜지 않고 '그 인물이 죽으면(death)·쓰러지거나 물러나면(defeat)' 켜도록 건다.
##     도망치거나 전투를 그만두면 켜지지 않는다. 걸어 둔 것은 생물 메타 result_flags(저장된다).
##   스폰 story_id → 죽으면 flags dead_<id>. 스폰 death_flags → 죽으면 그 깃발(story_id가 없어도)(파티는 빼고 — 동료는 캠프에서 되살아난다).
##   불리는 곳: 탐험 틱(Exploration.record_story_deaths), 전투 끝(TurnManager.end_combat), 물러남(Retreat).

const Loot := preload("res://scripts/rules/loot.gd")


static func mark(world: Dictionary, c: Node, on: String, flags: Array) -> void:
	if c == null or not is_instance_valid(c):
		return
	var rf: Array = c.get_meta("result_flags", []).duplicate()
	rf.append({"on": on, "flags": flags.duplicate()})
	c.set_meta("result_flags", rf)
	if c.dead:
		record_deaths(world)  # 이미 죽어 있으면 바로


## 죽은 생물의 사망·결과 플래그를 켠다. 몇 번 불러도 같다.
static func record_deaths(world: Dictionary) -> void:
	var keys: Array = []
	for o: Node in world["grid"].creatures():
		if not o.dead or o.team == "party":
			continue
		Loot.drop_wares(world, o)  # 상점 주인
		if o.has_meta("story_id"):
			keys.append("dead_" + str(o.get_meta("story_id")))
			if o.has_meta("spared"):
				keys.append("spared_" + str(o.get_meta("story_id")))
				if not world.get("flags", {}).has(keys[-1]):
					load("res://scripts/rules/deeds.gd").mark(world, ["mercy"])
			else:
				world.get("flags", {}).erase("spared_" + str(o.get_meta("story_id")))  # 살려 준 이를 다음 자리에서 죽였다
		keys.append_array(o.get_meta("death_flags", []))  # 이야기 이름이 없는 적도(2026-12-24 — 와이번·살로메를 쓰러뜨려도 기록되지 않았다)
		keys.append_array(_take(o, ["death", "defeat"]))
	_set_flags(world, keys)


## 물러난 생물(Retreat): defeat로 건 결과 플래그.
static func on_retreat(world: Dictionary, c: Node) -> void:
	_set_flags(world, _take(c, ["defeat"]))


static func _take(c: Node, ons: Array) -> Array:
	var rf: Array = c.get_meta("result_flags", [])
	if rf.is_empty():
		return []
	var out: Array = []
	var keep: Array = []
	for e: Dictionary in rf:
		if str(e.get("on", "death")) in ons:
			out.append_array(e.get("flags", []))
		else:
			keep.append(e)
	c.set_meta("result_flags", keep)
	return out


static func _set_flags(world: Dictionary, keys: Array) -> void:
	if keys.is_empty():
		return
	if not world.has("flags"):
		world["flags"] = {}
	var changed := false
	for k: Variant in keys:
		if not world["flags"].has(str(k)):
			world["flags"][str(k)] = true
			changed = true
	if changed:
		load("res://scripts/rules/quests.gd").apply_flags(world)

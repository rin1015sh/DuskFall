extends RefCounted
## 죽지 않고 물러나는 적(2026-12-16 — 스토리보드 엔진 요구 M3·H11).
##   맵 스폰 `retreat {at_hp, set, clear, line, with_faction}`:
##     at_hp(0~1, 기본 0) — HP가 최대의 이 비율 이하로 떨어지면 물러난다. 0이면 0 HP가 되는 순간(죽음을 막고 HP 1).
##     set·clear — 물러날 때 켜고 끌 세계 플래그(전투를 여는 대화가 미리 켠 'slain'을 'fled'로 바꾸는 데 — H11).
##     line — 물러나며 하는 말({ko, en}, 화면 알림 줄 — EventBus.on_bark).
##     with_faction — 같은 세력의 살아 있는 동료도 함께 물러난다.
##     mercy — (2026-12-24) 바로 사라지지 않고 '물러나겠다'고 말한 뒤 자기 차례에 떠난다. 그동안 그쪽은 공격하지 않는다.
##             그 사이에 쓰러뜨리면 정말 죽는다(플레이어가 고르는 목숨 — result_flags death가 켜진다).
##   물러나면: 중립, 전투에서 빠짐(TurnManager.leave — 남은 적이 없으면 승리), 맵에서 사라짐(world.departed),
##   물러난 본인은 처치 경험치를 준다(이긴 싸움이다 — 함께 달아난 동료는 주지 않는다). story_id가 있어도 dead_<id>는 켜지지 않는다.
##   TurnManager가 on_hp_zero·on_damage_taken을 받아 부른다(맵의 생물만).


static func on_hp_zero(world: Dictionary, info: Dictionary) -> void:
	var c: Node = info["creature"]
	if info.get("prevented", false) or not c.has_meta("retreat") or not _ours(world, c):
		return
	if c.get_meta("yielding", false):
		return _stand_again(world, c)  # 물러나겠다는 사람을 벴다: 죽음을 막지 않는다
	info["prevented"] = true
	c.hp = 1
	retreat(world, c)


static func on_damage(world: Dictionary, info: Dictionary) -> void:
	var c: Variant = info.get("target")
	if not (c is Node) or not c.has_meta("retreat") or c.dead or c.hp <= 0 or not _ours(world, c):
		return
	var at := float(c.get_meta("retreat").get("at_hp", 0.0))
	if at > 0.0 and float(c.hp) <= at * float(c.hp_max) and not c.get_meta("yielding", false):
		if c.get_meta("retreat").get("mercy", false) and world.get("turns") != null and world["turns"].in_combat:
			_yield(world, c)
		else:
			retreat(world, c)


## 같이 물러날 이들
static func _with(world: Dictionary, c: Node) -> Array:
	var who: Array = [c]
	if c.get_meta("retreat", {}).get("with_faction", false) and c.faction != "":
		for o: Node in world["grid"].creatures():
			if o != c and not o.dead and o.faction == c.faction and o.team == c.team and not o.get_meta("retreated", false):
				who.append(o)
	return who


## 무기를 내린다: 자기 차례가 오면 떠난다. 그 전까지 그쪽은 아무도 공격하지 않는다(simple_ai.gd).
static func _yield(world: Dictionary, c: Node) -> void:
	for o: Node in _with(world, c):
		o.set_meta("yielding", true)
		o.turn["reaction"] = 0
	if c.get_meta("retreat").has("line"):
		EventBus.on_bark.emit(c, c.get_meta("retreat")["line"])
	EventBus.on_wave.emit({"kind": "sign", "round": world["turns"].round_number, "text": {
		"ko": "무기를 내렸다 — 놔두면 다음 차례에 물러난다. 지금 쓰러뜨리면 돌이킬 수 없다",
		"en": "They lower their weapons — left alone, they withdraw next turn. Strike them down now and it cannot be undone"}})
	Dice.log_text("%s: 물러나려 한다" % c.label())


## 물러나던 이가 베였다: 남은 동료는 다시 무기를 든다.
static func _stand_again(world: Dictionary, c: Node) -> void:
	for o: Node in world["grid"].creatures():
		if o != c and o.faction == c.faction and o.get_meta("yielding", false):
			o.remove_meta("yielding")


## 턴 시작: 물러나겠다던 이가 떠난다(TurnManager.begin_turn). 떠났으면 true.
static func on_turn(world: Dictionary, c: Node) -> bool:
	if not c.get_meta("yielding", false) or not c.has_meta("retreat") or c.dead or c.hp <= 0 or not _ours(world, c):
		return false
	retreat(world, c)
	return true


static func _ours(world: Dictionary, c: Node) -> bool:
	return world.get("grid") != null and world["grid"].has_creature(c) and not c.get_meta("retreated", false)


## 물러나게 한다(대화·시험에서도 부를 수 있다).
static func retreat(world: Dictionary, c: Node) -> void:
	var r: Dictionary = c.get_meta("retreat", {})
	var who := _with(world, c)
	if not c.get_meta("xp_given", false) and world.has("xp"):
		c.set_meta("xp_given", true)
		var P: Variant = load("res://scripts/rules/progression.gd")
		P.award(world, P.defeat_xp(world, c), "물리침")
	for o: Node in who:
		o.set_meta("retreated", true)
		o.remove_meta("yielding")
		o.set_meta("xp_given", true)  # 함께 달아난 동료는 경험치 없음(나중에 다시 만나 죽여도)
		o.team = "neutral"
		o.sneaking = false
		o.awareness.clear()
	var flags: Dictionary = world.get("flags", {})
	world["flags"] = flags
	for f: String in r.get("set", []):
		flags[f] = true
	for f: String in r.get("clear", []):
		flags.erase(f)
	load("res://scripts/rules/battle_results.gd").on_retreat(world, c)  # 대화가 건 '물리치면' 결과 플래그
	if r.has("line") and not c.get_meta("yielding", false):
		EventBus.on_bark.emit(c, r["line"])
	Dice.log_text("%s 물러난다" % c.label())
	for o: Node in who:
		if world.get("turns") != null:
			world["turns"].leave(o)
		world["grid"].remove(o)
		load("res://scripts/rules/story_spawns.gd").mark_gone(world, o, false)  # 이 맵에 다시 와도 없다
		if not world.has("departed"):
			world["departed"] = []
		world["departed"].append(o)
	load("res://scripts/rules/quests.gd").apply_flags(world)

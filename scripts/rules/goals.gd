extends RefCounted
## 배경 영감 목표(룰북 5단계 '영감 획득'): 활성 파티원의 배경 목표를 처음 달성하면 공용 영감 +1(최대 4).
## 이미 4점이면 경험치만 받는다. 목표마다 한 번(world["goals_done"]).
## 이루는 길은 데이터(backgrounds.json goal_info의 when)가 정한다 — notice가 일어난 일을 알리면 맞는 목표가 이뤄진다(2026-12-28):
##   check:[기술] 보이는 판정 성공 · marks:[표식] 그 표식이 붙은 말을 고름 · needs:[조건] 그 조건이 붙은 선택지를 고름 · pays:gold 금화를 내놓음
##   dodge:fight 실패하면 싸움이 날 판정에 성공 · slay:[생물 종류] 쓰러뜨림 · raise:ally 전투 중 쓰러진 동료를 일으킴 · battle:outnumbered 더 많은 적을 아무도 안 쓰러지고 이김
##   save:[능력] 주문·효과의 내성에 성공 · table:won 놀이판 승리 · trade:big_sale 50골드 이상에 팖 · craft:brew 연금술 · quest:side 작은 부탁을 끝냄

const INSPIRATION_MAX := 4
## 영감이 가득할 때 대신 받는 경험치 [확인 필요: changes.md]
const OVERFLOW_XP := 50
const BIG_SALE := 50  # 골드


static func party_of(world: Dictionary) -> Array:
	if world.has("party"):
		return world["party"]
	if world.get("explore") != null:
		return world["explore"].party
	return []


## 목표 달성 알림. 결과: "inspiration" | "xp" | ""(해당 배경 없음·이미 달성)
static func complete(world: Dictionary, goal: String) -> String:
	if not world.has("goals_done"):
		world["goals_done"] = {}
	if world["goals_done"].has(goal):
		return ""
	var owner: Node = null
	for c: Node in party_of(world):
		if c.dead or c.background_id == "":
			continue
		var bg := RulesDB.get_entry("background", c.background_id)
		if goal in bg.get("inspiration_goals", []):
			owner = c
			break
	if owner == null:
		return ""
	world["goals_done"][goal] = owner.name
	var cur := int(world.get("inspiration", 0))
	if cur >= INSPIRATION_MAX:
		world["xp"] = int(world.get("xp", 0)) + OVERFLOW_XP
		Dice.log_text("%s의 목표 달성(%s): 영감이 가득해 경험치 %d" % [owner.label(), name_of(owner.background_id, goal)["ko"], OVERFLOW_XP])
		EventBus.on_goal.emit(owner, name_of(owner.background_id, goal), 0)
		return "xp"
	world["inspiration"] = cur + 1
	Dice.log_text("%s의 목표 달성(%s): 영감 +1" % [owner.label(), name_of(owner.background_id, goal)["ko"]])
	EventBus.on_goal.emit(owner, name_of(owner.background_id, goal), 1)
	return "inspiration"


static func name_of(background: String, goal: String) -> Dictionary:
	return RulesDB.get_entry("background", background).get("goal_info", {}).get(goal, {}).get("name", {"ko": goal, "en": goal})


## 일어난 일(kind)과 그 값들: 파티의 아직 못 이룬 목표 가운데 맞는 것을 이룬다.
static func notice(world: Dictionary, kind: String, values: Array) -> void:
	for g: String in _open_goals(world, kind, values):
		complete(world, g)


static func _open_goals(world: Dictionary, kind: String, values: Array) -> Array:
	var out: Array = []
	var done: Dictionary = world.get("goals_done", {})
	for c: Variant in party_of(world):
		if not is_instance_valid(c) or c.dead or c.background_id == "":
			continue
		var info: Dictionary = RulesDB.get_entry("background", c.background_id).get("goal_info", {})
		for g: String in info:
			if not done.has(g) and not g in out and (info[g]["when"].get(kind, []) as Array).any(func(v: String) -> bool: return v in values):
				out.append(g)
	return out


## 대화에서 고른 말(dialogue.gd) — passed = 판정이 없거나 성공
static func on_choice(world: Dictionary, o: Dictionary, passed: bool, fail_node: Dictionary) -> void:
	if not passed:
		return
	notice(world, "marks", o.get("marks", []))
	var needs: Array = []
	for t: String in o.get("requires", []):
		if not t.begins_with("!"):
			needs.append_array(t.split("|"))
	notice(world, "needs", needs)
	if o.get("effects", []).any(func(e: Dictionary) -> bool: return e["type"] == "gold" and int(e["add"]) < 0):
		notice(world, "pays", ["gold"])
	if fail_node.get("effects", []).any(func(e: Dictionary) -> bool: return e["type"] == "hostile"):
		notice(world, "dodge", ["fight"])


## 쓰러뜨림(TurnManager on_hp_zero)
static func on_hp_zero(world: Dictionary, info: Dictionary) -> void:
	var c: Node = info["creature"]
	if not info.get("prevented", false) and c.team == "enemy" and world.has("grid") and world["grid"].has_creature(c):
		notice(world, "slay", [c.creature_type])


static func on_heal(world: Dictionary, info: Dictionary) -> void:
	var t: Node = info["target"]
	if info.get("from_zero", false) and info["source"] is Node and info["source"] != t and t in party_of(world):
		notice(world, "raise", ["ally"])


static func on_save(world: Dictionary, res: Dictionary) -> void:
	if res.get("phase", "") == "after" and res["success"] and res["creature"] in party_of(world):
		notice(world, "save", [str(res["ability"])])


## 이긴 전투(order = 싸운 이들): 적이 더 많았고 우리 편이 한 사람도 쓰러져 있지 않다
static func on_victory(world: Dictionary, order: Array) -> void:
	var party := party_of(world)
	var foes := order.filter(func(c: Node) -> bool: return c.team == "enemy").size()
	if foes > party.size() and not party.any(func(c: Node) -> bool: return c.dead or c.is_down()):
		notice(world, "battle", ["outnumbered"])


## 끝낸 작은 부탁(quests.apply_flags). 이룰 목표가 남았을 때만 일지를 훑는다.
static func on_flags(world: Dictionary) -> void:
	if _open_goals(world, "quest", ["side"]).is_empty():
		return
	var Quests: Variant = load("res://scripts/rules/quests.gd")
	for q: Dictionary in RulesDB.entries_ro("quest"):
		if str(q["id"]).begins_with("sq_") and q.get("steps", []).any(func(st: Dictionary) -> bool: return st.get("completes", false) and Quests.cond_met(world, st["when"])):
			return notice(world, "quest", ["side"])

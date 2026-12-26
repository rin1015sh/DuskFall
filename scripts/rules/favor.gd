extends RefCounted
## 호감도(룰북 5단계, 2026-12-26 사용자 결정 — BG3 Approval): 동료마다 −100~100. world["favor"] = {동료 id: 점수}
##   얼마나: 말 한마디 ±1(대화 선택지 marks) · 뚜렷한 일 ±5 · 큰일 ±10(deeds.json size). 방향은 동료의 취향(regard.json)과 표식의 합.
##   누가: 곁에서 본 사람만(Deeds.watchers) — 캠프에서 쉬는 동료는 모른다.
##   말은 점수만 바꾸고 표식 장부(world["regard"])에는 적지 않는다. 장부는 '한 일'로 사람을 재는 자리(영입 조건 warm:·regard:)라서.
##   −20·−40에서 한 번씩 따지러 오고(대화 favor_<id>), −50이면 떠난다. 장면은 StoryNext.check가 쉬는 틈에 연다.
## 화면은 EventBus.on_regard(동료, 바뀐 점수)를 듣는다(왼쪽 위 화살표 — favor_feed.gd).

const Deeds := preload("res://scripts/rules/deeds.gd")
const WORD := 1
const DEED := 5
const GREAT := 10
const LIMIT := 100
const LEAVES := -50
const COLD := [-20, -40]  # 따지러 오는 문턱
## [이 점수부터, 이름] — 높은 것부터. BG3의 일곱 단계에서 위의 둘을 하나로
const TIERS := [[61, {"ko": "각별", "en": "Devoted"}], [41, {"ko": "믿음", "en": "Trusting"}], [21, {"ko": "가까움", "en": "Warm"}],
	[-19, {"ko": "중립", "en": "Neutral"}], [-39, {"ko": "낮음", "en": "Low"}], [-100, {"ko": "매우 낮음", "en": "Very Low"}]]


static func value(world: Dictionary, who: String) -> int:
	return int(world.get("favor", {}).get(who, 0))


static func tier(v: int) -> Dictionary:
	for t: Array in TIERS:
		if v >= int(t[0]):
			return t[1]
	return TIERS[-1][1]


## 점수를 바꾼다. c = 화면에 알릴 생물(없거나 quiet면 조용히). 돌려주는 값 = 실제로 바뀐 만큼
static func add(world: Dictionary, who: String, by: int, c: Variant = null, quiet: bool = false) -> int:
	if by == 0 or not RulesDB.has_entry("regard", who):
		return 0
	var was := value(world, who)
	var now := clampi(was + by, -LIMIT, LIMIT)
	world.get_or_add("favor", {})[who] = now
	if by < 0:
		world.get_or_add("favor_said", {})["sore_" + who] = true  # 새로 언짢은 일이 있었다(따지러 올 까닭 — due)
	if now != was and not quiet and c is Node and is_instance_valid(c):
		EventBus.on_regard.emit(c, now - was)
		load("res://scripts/rules/tutor.gd").did(world, "favor")
	return now - was


## 이 표식들을 그 동료가 어떻게 보나: 1 · 0 · −1
static func taste(who: String, marks: Array) -> int:
	var likes: Dictionary = RulesDB.get_entry("regard", who).get("likes", {})
	var n := 0
	for m: String in marks:
		n += int(likes.get(m, 0))
	return signi(n)


## 고른 말 한마디(대화 선택지): marks는 곁의 동료마다 취향대로 ±1, favor {동료: 점수}는 그 사람에게만 더.
## key마다 한 번만(같은 말을 되풀이해 쌓지 못하게). talker = 말 상대 — 캠프에서 쉬던 동료라도 제 앞에서 한 말은 듣는다
static func hear(world: Dictionary, o: Dictionary, key: String, talker: Variant = null) -> void:
	if not o.has("marks") and not o.has("favor"):
		return
	var said: Dictionary = world.get_or_add("favor_said", {})
	if said.has(key):
		return
	said[key] = true
	var who := Deeds.watchers(world)
	if talker is Node and is_instance_valid(talker) and RulesDB.has_entry("regard", str(talker.name)):
		who[str(talker.name)] = talker
	for id: String in who:
		add(world, id, taste(id, o.get("marks", [])) * WORD + int(o.get("favor", {}).get(id, 0)), who[id])


## 옛 저장(점수가 없던 때): 장부에 적힌 일에서 옮긴다
static func from_ledger(world: Dictionary) -> void:
	if world.has("favor"):
		return
	world["favor"] = {}
	for who: String in world.get("regard", {}):
		world["favor"][who] = clampi(Deeds.leaning(world, who) * 3, COLD[0] + 1, LIMIT)  # 불러오자마자 따지러 오지는 않게


## 지금 따지러 오거나 떠날 동료의 장면. 열었으면 true(StoryNext.check)
static func scene(world: Dictionary) -> bool:
	var fv: Dictionary = world.get("favor", {})
	if fv.is_empty() or fv.values().min() > COLD[0]:
		return false
	var party: Array = world.get("party", [])
	for c: Node in party:
		var id := str(c.name)
		if not fv.has(id) or c.dead or c.is_down() or not RulesDB.has_entry("dialogue", "favor_" + id):
			continue
		var stage := due(world, id)
		if stage == 0:
			continue
		var who: Node = null
		for p: Node in party:
			if p != c and not p.dead and not p.is_down():
				who = p
				break
		if who == null:
			continue
		world.get_or_add("flags", {})["favor_%s_%d" % [id, stage]] = true
		world["pending_dialogue"] = {"id": "favor_" + id, "npc": c, "reason": "favor", "speaker": who}
		return true
	return false


## 지금 열 단계: 0 없음 · 1 첫 번째 따짐 · 2 두 번째 · 3 떠남. 한 단계씩 — 앞 단계 뒤에 새로 언짢은 일이 있어야 다음이 온다
static func due(world: Dictionary, who: String) -> int:
	var v := value(world, who)
	var f: Dictionary = world.get("flags", {})
	if v > COLD[0] or not world.get("favor_said", {}).has("sore_" + who):
		return 0
	for stage in [1, 2, 3]:
		if not f.has("favor_%s_%d" % [who, stage]):
			return stage if v <= [COLD[0], COLD[1], LEAVES][stage - 1] else 0
	return 0


## 따지는 자리가 끝났다: 그 자리에서 오간 말은 다음 단계를 부르지 않는다(대화가 끝날 때 — dialogue 효과가 아니라 다음 틈에)
static func settle(world: Dictionary, who: String) -> void:
	world.get("favor_said", {}).erase("sore_" + who)

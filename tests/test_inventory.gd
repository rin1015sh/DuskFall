extends "res://tests/test_case.gd"
## 캐릭터별 소지품(BG3식, 사용자 결정 2026-11-23): 넘기기, 파티 전체에서 빼기(고른 캐릭터 먼저), 받는 사람(world.active),
## 캠프 보관함(보내기는 어디서나·꺼내기는 캠프에서만), 전리품은 가져간 캐릭터에게, 무게, 옛 저장(공용 가방) 옮기기.

const Interact := preload("res://scripts/rules/interact.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")


func _party(n: int) -> Dictionary:
	var w := make_world(["......"])
	var ps: Array = []
	for i in n:
		var p := make_creature({"team": "party", "hp_max": 10, "abilities": {"str": 10}})
		p.name = "p%d" % i
		w["grid"].place(p, Vector2i(i, 0))
		ps.append(p)
	w["party"] = ps
	return w


func test_per_character_count_take_transfer() -> void:
	var w := _party(2)
	var a: Node = w["party"][0]
	var b: Node = w["party"][1]
	a.inventory = {"gold": 30}
	b.inventory = {"gold": 20, "honeyed_ham": 1}
	assert_eq(Interact.count(w, "gold", a), 30)
	assert_eq(Interact.count(w, "gold"), 50, "파티 전체")
	w["active"] = b
	assert_true(Interact.take(w, "gold", 25), "파티 전체에서 — 고른 캐릭터 먼저")
	assert_eq(int(b.inventory.get("gold", 0)), 0)
	assert_eq(int(a.inventory["gold"]), 25)
	assert_false(Interact.take(w, "gold", 26, a), "그 캐릭터 것만으로 모자라면 실패")
	assert_eq(int(a.inventory["gold"]), 25, "실패하면 아무것도 빼지 않는다")
	assert_true(Interact.transfer(w, b, a, "honeyed_ham"))
	assert_eq(int(a.inventory["honeyed_ham"]), 1)
	assert_false(b.inventory.has("honeyed_ham"), "0개는 지운다")
	Interact.give(w, "potion_of_healing")
	assert_eq(int(b.inventory["potion_of_healing"]), 1, "받는 사람을 안 정하면 고른 캐릭터")


func test_camp_stash_and_loot_goes_to_looter() -> void:
	var w := _party(2)
	var a: Node = w["party"][0]
	var b: Node = w["party"][1]
	a.inventory = {"honeyed_ham": 3}
	assert_true(Interact.send_to_stash(w, a, "honeyed_ham", 2), "캠프로 보내기는 어디서나")
	assert_eq(Interact.stash_count(w, "honeyed_ham"), 2)
	assert_false(Interact.take_from_stash(w, b, "honeyed_ham"), "꺼내기는 캠프에서만")
	w["at_camp"] = true
	assert_true(Interact.take_from_stash(w, b, "honeyed_ham"))
	assert_eq(int(b.inventory["honeyed_ham"]), 1)
	w["grid"].place_object(Vector2i(5, 0), {"id": "chest", "loot": {"gold": 7}})
	assert_true(Interact.take_loot(w, b, Vector2i(5, 0))["ok"])
	assert_eq(int(b.inventory["gold"]), 7, "가져간 캐릭터에게")
	assert_false(a.inventory.has("gold"))


func test_weight_and_old_save_migration() -> void:
	var w := _party(1)
	var a: Node = w["party"][0]
	a.inventory = {"honeyed_ham": 2}
	assert_true(absf(Interact.carried_kg(a) - 2.0) < 0.01, "꿀 햄 2개 = 2kg")
	assert_true(absf(Interact.carry_capacity_kg(a) - 140.0) < 0.01, "운반량(BG3): 40 + 10 × 근력 10 = 140kg")
	assert_true(absf(Interact.capacity_kg(a) - 140.0 * 0.9333) < 0.01, "매우 무거움 기준 93.33%")
	var snap: Dictionary = JSON.parse_string(JSON.stringify(SaveGame.snapshot(w)))
	snap["world"]["inventory"] = {"gold": 9}  # 옛 저장 형식
	a.inventory = {}
	assert_true(SaveGame.restore(w, snap))
	assert_eq(int(a.inventory.get("gold", 0)), 9, "옛 공용 가방은 캐릭터에게 옮긴다")
	assert_false(w.has("inventory"))


## 무게 초과(BG3 — bg3.wiki Carrying capacity): 운반량 40 + 10 × 근력 kg의 80% 넘으면 짐 무거움(이동 2/3·도약 절반), 93.33% 넘으면 짐 매우 무거움(이동 1/3·도약·오르기 불가·불리).
func test_encumbrance_bg3() -> void:
	var w := _party(1)
	var a: Node = w["party"][0]
	a.speed_tiles = 6
	a.inventory = {}
	Interact.give(w, "honeyed_ham", 111, a)  # 111kg — 근력 10 운반량 140kg의 80% = 112kg
	assert_false(a.has_condition("encumbered"), "111kg는 아직")
	Interact.give(w, "honeyed_ham", 2, a)  # 113kg
	assert_true(a.has_condition("encumbered"))
	assert_eq(a.speed(), 4, "이동 6 → 4")
	assert_eq(load("res://scripts/rules/combat.gd").jump_distance(a), 1, "도약 3 → 1(절반 내림)")
	Interact.give(w, "honeyed_ham", 18, a)  # 131kg > 130.7(93.33%)
	assert_true(a.has_condition("heavily_encumbered") and not a.has_condition("encumbered"), "가장 무거운 것 하나만")
	assert_eq(a.speed(), 2, "이동 6 → 2")
	assert_true(a.has_flag("no_jump") and a.has_flag("no_climb"))
	w["grid"].set_height(Vector2i(4, 0), 2)
	w["grid"].set_flag(Vector2i(4, 0), "climb")
	assert_false(w["grid"].can_step_sized(Vector2i(3, 0), Vector2i(4, 0), 1, a), "오르기 지점도 못 오른다")
	Dice.force([15, 5])
	var r: Dictionary = load("res://scripts/rules/resolver.gd").saving_throw(a, "con", 10)
	assert_eq(int(r["mode"]), -1, "건강 내성 불리")
	Interact.send_to_stash(w, a, "honeyed_ham", 131)
	assert_false(a.has_condition("heavily_encumbered") or a.has_condition("encumbered"), "내려놓으면 풀린다")


## 감사 P2: 운반량이 원래 근력만 읽었다 — 근력 영약·커짐/작아짐이 운반량을 바꾸고 짐 상태를 바로 고친다(BG3).
func test_carry_capacity_follows_strength_and_size() -> void:
	var w := _party(1)
	var a: Node = w["party"][0]
	a.abilities["str"] = 10
	a.inventory = {}
	Interact.give(w, "honeyed_ham", 117, a)  # 117kg > 112(140의 80%)
	assert_true(a.has_condition("encumbered"))
	load("res://scripts/rules/consumables.gd").apply(a, RulesDB.get_entry("item", "elixir_of_hill_giant_strength"))
	assert_eq(Interact.carry_capacity_kg(a), 40.0 + 10.0 * 21, "근력 21로")
	assert_false(a.has_condition("encumbered"), "마시자마자 가벼워진다")
	load("res://scripts/rules/consumables.gd").clear_group(a, str(RulesDB.get_entry("item", "elixir_of_hill_giant_strength").get("exclusive", "")))
	assert_true(a.has_condition("encumbered"), "영약이 사라지면 다시")
	a.extra_modifiers.append({"effect": {"type": "modify", "stat": "carry_mult", "value": 1.25}, "instance": -7})
	assert_eq(Interact.carry_capacity_kg(a), 175.0, "커짐 ×1.25")
	a.extra_modifiers.append({"effect": {"type": "modify", "stat": "carry_mult", "value": 0.75}, "instance": -7})
	assert_eq(Interact.carry_capacity_kg(a), 175.0, "가장 큰 배율 하나")


## 감사 P2: 버리기 메뉴가 없었다 — 발밑에 '떨어진 물건' 무더기(전리품 창으로 다시 줍는다).
func test_drop_on_ground_makes_pile() -> void:
	var w := _party(1)
	var a: Node = w["party"][0]
	a.inventory = {}
	Interact.give(w, "honeyed_ham", 5, a)
	assert_true(Interact.drop_on_ground(w, a, "honeyed_ham", 3))
	assert_eq(int(a.inventory.get("honeyed_ham", 0)), 2)
	var pile: Dictionary = w["grid"].object_at(w["grid"].cell_of(a))
	assert_true(pile.get("dropped", false), "떨어진 물건 무더기")
	assert_eq(int(pile.get("loot", {}).get("honeyed_ham", 0)), 3)
	assert_false(Interact.drop_on_ground(w, a, "honeyed_ham", 9), "가진 것보다 많이는 못 버린다")

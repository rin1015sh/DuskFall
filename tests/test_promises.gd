extends "res://tests/test_case.gd"
## 끝나는 부탁·배경의 시작 장비와 목표·주문이 여는 말(2026-12-28).

const Builder := preload("res://scripts/rules/character_builder.gd")
const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Goals := preload("res://scripts/rules/goals.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const TalkTokens := preload("res://scripts/rules/talk_tokens.gd")

## 부탁 → 죽으면 끝나는 사람, 이미 끝냈다는 깃발
const ASKERS := {"sq_swallowed_vartan": ["odric", "odric_page_returned"], "sq_left_boot": ["felik", "bt_done"], "sq_wages": ["duncan", "dn_done"],
	"sq_last_cup": ["selma", "lc_done"], "sq_soy_crock": ["denna", "cr_done"], "sq_cat_council": ["mila", "ct_done"],
	"sq_star_picker": ["osk", "st_done"], "sq_quiet_bells": ["gren", "qb_done"], "sq_bell_below": ["pim", "db_bell_right"],
	"sq_kings_victories": ["ma_eben", "ma_wrote"], "sq_two_blanks": ["nl_cornel", "nl_cornel_named"]}


func _pc(bg: String, id: String = "hero") -> Node:
	var c: Node = own(Builder.build(legacy_spec("fighter", 5))["creature"])
	c.name = id
	c.background_id = bg
	return c


func _world(party: Array) -> Dictionary:
	var w := make_world(["............", "............", "............"])
	for i in party.size():
		w["grid"].place(party[i], Vector2i(i, 1))
	w["party"] = party
	w["flags"] = {}
	return w


func _start_flags(cond: Dictionary, out: Dictionary) -> void:
	if cond.has("flag"):
		out[cond["flag"]] = true
	for c: Dictionary in cond.get("all", []):
		_start_flags(c, out)


func _state(w: Dictionary, id: String) -> Dictionary:
	for q: Dictionary in Quests.journal(w):
		if q["id"] == id:
			return q
	return {}


func test_quest_closes_when_the_asker_dies() -> void:
	var stories := {}
	for m: String in RulesDB.ids("map"):
		_collect(RulesDB.get_entry("map", m), stories)
	for id: String in ASKERS:
		var who: String = ASKERS[id][0]
		assert_true(stories.has(who), "%s: 맵에 story_id %s" % [id, who])
		var w := {"flags": {}, "party": []}
		var q := RulesDB.get_entry("quest", id)
		_start_flags(q["start"][0], w["flags"])
		if q["start"][0].has("map"):
			w["map_id"] = q["start"][0]["map"]
		assert_false(_state(w, id).get("failed", true), "%s: 진행 중" % id)
		w["flags"]["dead_" + who] = true
		assert_true(_state(w, id).get("failed", false), "%s: 부탁한 사람이 죽으면 닫힌다" % id)
		w["flags"][ASKERS[id][1]] = true
		var done := _state(w, id)
		assert_true(done["done"] and not done["failed"], "%s: 이미 끝낸 일은 그대로" % id)


func _collect(o: Variant, out: Dictionary) -> void:
	if o is Dictionary:
		if o.has("story_id"):
			out[str(o["story_id"])] = true
		for k: Variant in o:
			_collect(o[k], out)
	elif o is Array:
		for v: Variant in o:
			_collect(v, out)


func test_anchor_cut_after_keeping_tells_one_story() -> void:
	var w := {"flags": {"act2_opened": true, "seventh_anchor_kept": true, "seventh_anchor_cut": true}, "party": []}
	for q: Dictionary in RulesDB.entries("quest"):
		for st: Dictionary in q["steps"]:
			if "카스를 끊지 않았다" in str(st["text"]["ko"]):
				assert_false(Quests.cond_met(w, st["when"]), "두었다가 끊었으면 '두었다'는 적지 않는다")
	for b: Dictionary in RulesDB.entries("bell"):
		for n: Dictionary in b.get("news", []):
			var need: Array = n.get("when", [])
			if "seventh_anchor_kept" in need:
				assert_false(Dialogue.requires_met(w, need), str(n["text"]["ko"]))


func test_every_background_goal_can_be_reached() -> void:
	for b: Dictionary in RulesDB.entries("background"):
		for g: String in b["inspiration_goals"]:
			assert_true(b["goal_info"].has(g), "%s: %s 이름" % [b["id"], g])
			var by_name := g in ["pick_lock", "steal_unseen"]  # 엔진이 이름으로 부른다(interact.gd·pickpocket.gd)
			assert_eq(b["goal_info"][g]["when"].is_empty(), by_name, "%s: %s 이루는 길" % [b["id"], g])
		for it: String in b["equipment"]:
			assert_true(RulesDB.has_entry("item", it) or RulesDB.has_entry("weapon", it), "%s: %s" % [b["id"], it])


func test_goals_follow_what_happens() -> void:
	var c := _pc("guild_crafter")
	var w := _world([c])
	Goals.notice(w, "check", ["arcana"])
	assert_eq(int(w.get("inspiration", 0)), 0)
	Dice.force([20])
	Interact.visible_check(w, c, "cha", "persuasion", 10)
	Dice.clear_forced()
	assert_true(w["goals_done"].has("strike_bargain"))
	w["flags"]["bt_done"] = true
	Goals.on_flags(w)
	assert_true(w["goals_done"].has("honor_contract"), "작은 부탁을 끝냄")
	assert_eq(int(w["inspiration"]), 2)


func test_goals_in_battle() -> void:
	var c := _pc("soldier")
	var d := _pc("haunted", "other")
	var w := _world([c, d])
	var foes: Array = []
	for i in 3:
		var f: Node = make_creature({"team": "enemy", "hp": 5})
		f.creature_type = "undead"
		w["grid"].place(f, Vector2i(5 + i, 1))
		foes.append(f)
	Goals.on_hp_zero(w, {"creature": foes[0]})
	assert_true(w["goals_done"].has("face_the_dark"))
	d.hp = 0
	Goals.on_victory(w, [c, d] + foes)
	assert_false(w["goals_done"].has("hold_the_line"), "쓰러진 이가 있다")
	Goals.on_heal(w, {"target": d, "source": c, "from_zero": true})
	assert_true(w["goals_done"].has("protect_ally"))
	d.hp = 5
	Goals.on_victory(w, [c, d] + foes)
	assert_true(w["goals_done"].has("hold_the_line"))


func test_new_game_gets_background_kit() -> void:
	var spec: Dictionary = Builder.default_spec("fighter", 1)
	spec["background"] = "noble"
	var b: Dictionary = WorldBuilder.build("ashbrook_vale", {"level": 1, "solo": true, "leader_spec": spec})
	for n: Node in b["nodes"]:
		own(n)
	var hero: Node = b["party"][0]
	assert_eq(str(hero.background_id), "noble")
	assert_eq(int(hero.inventory.get("rapier", 0)), 1)
	assert_eq(int(hero.inventory["gold"]), 40 + 25)


func test_charm_opens_words_only_with_the_charmed() -> void:
	var c := _pc("noble")
	var w := _world([c])
	var npc: Node = make_creature({"team": "neutral"})
	npc.name = "gav"
	w["grid"].place(npc, Vector2i(5, 1))
	w["talking_to"] = "gav"
	w["dialogue_tags"] = {"charmed": true, "disguised": true}
	assert_false(Dialogue.requires_met(w, ["charmed"], c), "이 사람에게 건 것이 아니다")
	npc.apply_condition("charmed", 10, c)
	assert_true(Dialogue.requires_met(w, ["charmed"], c))
	assert_true(Dialogue.requires_met(w, ["disguised"], c))
	assert_eq(TalkTokens.label(w, c, ["charmed"])["ko"], "매혹")
	TalkTokens.clear_spells(w)
	assert_false(Dialogue.requires_met(w, ["disguised"], c), "긴 휴식이면 풀린다")


func test_spell_words_are_used() -> void:
	var used := {}
	for d: Dictionary in RulesDB.entries("dialogue"):
		for n: Dictionary in d["nodes"]:
			for o: Dictionary in n.get("options", []):
				for r: String in o.get("requires", []):
					for k: String in r.split("|"):
						used[k] = true
	for t: String in TalkTokens.TAG_NAMES:
		if t != "corpse":  # 죽은 이와의 대화는 시작 노드·spell: 조건으로 연다
			assert_true(used.has(t), t)


## 얻을 데가 없던 물건(음식·두루마리·병기·정수): 상점 선반의 묶음에 들어 있다
func test_shelves_carry_every_kind() -> void:
	const Shop := preload("res://scripts/rules/shop.gd")
	var on_shelf := {}
	for s: Dictionary in RulesDB.entries("shop"):
		for r: Dictionary in s.get("shelf", []):
			for it: String in RulesDB.get_entry("loot_table", str(r["bag"]))["bag"]:
				assert_true(Shop.sellable(it), "%s: %s" % [r["bag"], it])
				on_shelf[it] = true
	for e: Dictionary in RulesDB.entries("item"):
		if str(e["category"]) == "scroll" and str(e.get("source", "")) != "":
			assert_true(on_shelf.has(e["id"]) or e.get("unique", false), "두루마리 %s" % e["id"])
	for it: String in ["ember_core", "water_core", "earth_core", "plate_armor", "rapier"]:
		assert_true(on_shelf.has(it), it)
	var c := _pc("noble")
	var w := _world([c])
	w["xp"] = 0
	var a: Array = Shop.stock(w, "shop_mill", c).map(func(r: Dictionary) -> String: return r["item"])
	assert_eq(Shop.stock(w, "shop_mill", c).size(), a.size(), "다시 열어도 같다")
	assert_true(a.size() >= 18, "물방앗간 선반 %d" % a.size())
	w["bell"] = 3
	var b: Array = Shop.stock(w, "shop_mill", c).map(func(r: Dictionary) -> String: return r["item"])
	assert_true(a != b, "종이 울리면 바뀐다")


func test_monster_cloak_takes_its_own_color() -> void:
	const Cutout := preload("res://scripts/rules/cutout.gd")
	for m: String in ["odric_vartan", "lamplighter", "serei_dahm"]:
		var c: Node = own(load("res://scripts/rules/monster_factory.gd").spawn(m))
		var look: Dictionary = Cutout.monster_look(c)
		assert_eq(str(look["cloak_look"]["design"]["c"]["main"]), str(RulesDB.get_entry("monster", m)["art"]["doll"]["cloak_color"]), m)

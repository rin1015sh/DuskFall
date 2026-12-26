extends "res://tests/region_case.gd"
## 콘텐츠 감사(2026-12-26, DuskFall_Content_Archive 12절 A-01~07)에서 찾은 끊긴 이음새의 회귀 테스트.

const Interact := preload("res://scripts/rules/interact.gd")
const Results := preload("res://scripts/rules/battle_results.gd")


func _step(qid: String, step: String, flags: Array) -> bool:
	var fl := {}
	for f: String in flags:
		fl[f] = true
	for st: Dictionary in RulesDB.get_entry("quest", qid)["steps"]:
		if st["id"] == step:
			return Quests.cond_met({"flags": fl}, st["when"])
	assert_true(false, "%s에 단계 %s가 있다" % [qid, step])
	return false


func _kill(w: Dictionary, c: Node, spared: bool) -> void:
	c.dead = true
	c.hp = 0
	if spared:
		c.set_meta("spared", true)
	Results.record_deaths(w)


func test_or_can_negate_one_name() -> void:
	var met := func(flags: Dictionary, t: String) -> bool: return Dialogue.requires_met({"flags": flags}, [t])
	assert_true(met.call({}, "a|!b"), "b가 없으면 된다")
	assert_false(met.call({"b": true}, "a|!b"))
	assert_true(met.call({"a": true, "b": true}, "a|!b"), "a가 있으면 b는 상관없다")
	assert_false(met.call({"b": true}, "!a|b"), "맨 앞 !는 항목 전체 — 둘 다 없음")


func test_shrine_graves_end_after_holding_them_off() -> void:
	assert_false(_step("shrine_graves", "laid", ["bruna_fight_together"]), "막기로 한 것만으로는 끝나지 않는다")
	assert_true(_step("shrine_graves", "laid", ["bruna_fight_together", "bruna_recruited"]))
	assert_false(_step("shrine_graves", "laid", ["bruna_fight_together", "bruna_recruited", "bruna_song_sung"]), "노래로 재웠으면 노래 단계로 끝난다")


func test_beating_high_priest_bruna_is_recorded() -> void:
	var w := built("gnomon", {"bruna_voice_embraced": true, "bruna_recruited": true})
	assert_false(quest(w, "cq_bruna")["done"])
	_kill(w, who(w, "high_priest_bruna"), false)
	assert_true(quest(w, "cq_bruna")["done"], "싸워 이긴 결말도 일지에 닫힌다")


func test_market_folk_come_back_after_the_rising() -> void:
	var w := built("lent_market")
	for i in 4:
		assert_true(who(w, "folk_%d" % i) != null)
	w["flags"]["lm_uprising"] = true
	Quests.apply_flags(w)
	for i in 4:
		assert_eq(who(w, "folk_%d" % i), null, "봉기 중에는 비켜 있다")
	w["flags"]["lm_market_freed"] = true
	Quests.apply_flags(w)
	for i in 4:
		var id := "folk_%d" % i
		assert_true(who(w, id) != null, "해방 뒤 %s가 돌아온다" % id)
		assert_eq(Dialogue.start(w, "lm_" + id, w["party"][0], who(w, id)).node_id, "freed")


func test_fenel_remembers_being_spared() -> void:
	var w := built("amber_fields", {"act1_odric_blackmailed": true})
	_kill(w, who(w, "fenel"), true)
	assert_true(flag(w, "spared_fenel") and flag(w, "dead_fenel"))
	var c := built("calledan", w["flags"])
	assert_true(who(c, "fenel_last") != null, "살려 준 페넬은 칼레단에서 만난다")
	talk(c, "fenel_last", "fenel_last", ["spared"])
	assert_true(who(built("lightless_gaol", w["flags"]), "fenel_vault") != null)
	# 다음 자리에서 죽이면 더는 나오지 않는다
	_kill(c, who(c, "fenel_last"), false)
	assert_false(flag(c, "spared_fenel"))
	assert_eq(who(built("lightless_gaol", c["flags"]), "fenel_vault"), null)


func test_fenel_killed_in_the_fields_stays_dead() -> void:
	var w := built("amber_fields", {"act1_odric_blackmailed": true})
	_kill(w, who(w, "fenel"), false)
	w["flags"]["fenel_trail_1"] = true
	assert_eq(who(built("calledan", w["flags"]), "fenel_last"), null)


func test_cliff_ogre_carries_the_chest_key() -> void:
	var w := built("fallen_watch")
	assert_eq(int(who(w, "cliff_ogre_a").inventory.get("raider_key", 0)), 1)
	var hero: Node = w["party"][0]
	hero.inventory["raider_key"] = 1
	assert_true(Interact.open_lock(w, hero, cell(w, "raider_chest")).get("key", false), "그 열쇠로 상자가 열린다")


## 자물쇠의 열쇠와 대화가 주고받는 물건은 모두 정의된 아이템이다
func test_every_key_and_gift_is_a_real_item() -> void:
	var real := func(id: String) -> bool:
		return ["item", "weapon", "armor"].any(func(k: String) -> bool: return not RulesDB.get_entry(k, id).is_empty())
	for m: Dictionary in RulesDB.entries("map"):
		for id: String in _found(m, "key", func(d: Dictionary) -> bool: return d.has("locked")):
			assert_true(id == "" or real.call(id), "%s: 열쇠 %s" % [m["id"], id])
	for d: Dictionary in RulesDB.entries("dialogue"):
		for id: String in _found(d, "item", func(e: Dictionary) -> bool: return str(e.get("type", "")) in ["give_item", "take_item"]):
			assert_true(real.call(id), "%s: 아이템 %s" % [d["id"], id])


func _found(v: Variant, key: String, ok: Callable) -> Array:
	var out: Array = []
	if v is Array:
		for x: Variant in v:
			out.append_array(_found(x, key, ok))
	elif v is Dictionary:
		if v.has(key) and v[key] is String and ok.call(v):
			out.append(v[key])
		for k: Variant in v:
			out.append_array(_found(v[k], key, ok))
	return out


func test_pim_pays_once() -> void:
	var w := built("lent_market", {"db_pim_leaves": true})
	var pim := who(w, "pim_runner")
	var ask := func() -> int:
		var d: RefCounted = Dialogue.start(w, "lm_pim", w["party"][0], pim)
		d.choose(0)
		var had := int(w.get("xp", 0))
		d.choose(0)
		return int(w.get("xp", 0)) - had
	assert_true(ask.call() > 0, "처음은 경험치를 받는다")
	assert_eq(ask.call(), 0, "두 번째부터는 받지 않는다")


## 물건을 내주고 받는 값은 보상이 아니라 거래다 — 두 번 팔면 두 번 받는다
func test_trades_are_not_one_time() -> void:
	var w := built("starwreck", {"sw_heart_broken": true})
	var hero: Node = w["party"][0]
	hero.inventory["starheart_shard"] = 2
	var gold := Interact.count(w, "gold")
	for i in 2:
		var d: RefCounted = Dialogue.start(w, "sw_madi", hero, null)
		d.finished = false
		d.node_id = "greet"
		assert_true(d.choose(3)["ok"])
		w["flags"].erase("sw_shard_sold")
	assert_eq(Interact.count(w, "gold") - gold, 800)
	assert_eq(Interact.count(w, "starheart_shard"), 0)

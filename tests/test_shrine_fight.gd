extends "res://tests/region_case.gd"
## 길가 사당의 싸움(조우 ab_shrine, 2026-12-26): 브루나와 함께 막기로 하면 죽은 이들이 일어나고, 다 눕혀야 영입·퀘스트가 이어진다.

const Allies := preload("res://scripts/rules/allies.gd")
const DEAD := ["shrine_dead_a", "shrine_dead_b", "shrine_dead_c", "shrine_dead_d", "shrine_dead_e", "shrine_dead_f"]


func _standing(w: Dictionary) -> int:
	return DEAD.filter(func(id: String) -> bool: return who(w, id) != null and not who(w, id).dead).size()


func _lay_down(w: Dictionary) -> void:
	for id: String in DEAD:
		who(w, id).dead = true
		who(w, id).hp = 0
	w["explore"].check_zone_rewards()


func test_the_dead_rise_and_must_be_laid_down() -> void:
	var w := built("ashbrook_vale")
	w["explore"].check_zone_rewards()
	assert_eq(_standing(w), 0, "약속하기 전에는 무덤이 조용하다")
	assert_false(w.get("zones_cleared", {}).has("shrine"), "싸움 전에는 구역이 정리되지 않는다")
	talk(w, "recruit_bruna", "bruna", ["help", "fight_prep"])
	assert_eq(_standing(w), 6)
	w["turns"].end_combat()  # 달아난 셈
	w["explore"].check_zone_rewards()
	assert_false(flag(w, "bruna_graves_laid"))
	assert_eq(Dialogue.start(w, "recruit_bruna", w["party"][0], who(w, "bruna")).node_id, "still_up", "아직 서 있으면 영입되지 않는다")
	_lay_down(w)
	assert_true(flag(w, "bruna_graves_laid"))
	assert_true(quest(w, "shrine_graves")["done"])
	talk(w, "recruit_bruna", "bruna", ["ask", "terms"])
	assert_false(flag(w, "bruna_recruited"), "눕힌 것만으로는 무덤을 두고 못 간다")
	assert_true(who(w, DEAD[0]) != null, "눕힌 이들의 자리는 남는다")


func test_failed_song_also_starts_the_fight() -> void:
	var w := built("ashbrook_vale")
	talk(w, "recruit_bruna", "bruna", ["help", "song_fail"])
	assert_eq(_standing(w), 6)


func test_song_keeps_them_asleep() -> void:
	var w := built("ashbrook_vale")
	talk(w, "recruit_bruna", "bruna", ["help", "song_offer", "song_success"])
	assert_eq(_standing(w), 0)
	assert_true(quest(w, "shrine_graves")["done"])


## 전에 싸움 없이 영입한 저장에서는 죽은 이들이 새로 일어나지 않는다
func test_old_saves_stay_quiet() -> void:
	var w := built("ashbrook_vale", {"bruna_fight_together": true, "bruna_recruited": true})
	assert_eq(_standing(w), 0)


func test_bruna_fights_beside_you_and_survives() -> void:
	var w := built("ashbrook_vale")
	talk(w, "recruit_bruna", "bruna", ["help", "fight_prep"])
	var b := who(w, "bruna")
	assert_eq(b.team, "party")
	b.dead = true
	b.hp = 0
	Allies.leave(w)
	assert_eq(b.team, "neutral")
	assert_false(b.dead)
	assert_eq(b.hp, 1, "쓰러져도 싸움이 끝나면 정신을 차린다")


func test_bruna_at_the_camp() -> void:
	var w := built("vartan_march")
	talk(w, "recruit_bruna_camp", "bruna", ["mark", "carry", "sung", "join"])
	assert_true(flag(w, "bruna_recruited") and flag(w, "knows_dusk_handprint"))
	assert_true(quest(w, "shrine_graves")["done"])


## 약속하면 바로 싸움이 열리고, 브루나는 적이 아니라 곁에서 싸운다
func test_the_fight_opens_at_once() -> void:
	for way: Array in [["help", "fight_prep"], ["help", "song_fail"]]:
		var w := built("ashbrook_vale")
		var at := [Vector2i(65, 112), Vector2i(66, 113), Vector2i(66, 111), Vector2i(65, 114)]
		for i in 4:
			w["grid"].move_creature(w["party"][i], at[i])
		talk(w, "recruit_bruna", "bruna", way)
		assert_true(w["turns"].in_combat, "싸움이 열린다")
		assert_eq(str(w["turns"].zone), "shrine")
		assert_true(who(w, "bruna").has_meta("ally") and who(w, "bruna") in w["turns"].order, "브루나도 차례를 받는다")
		assert_eq(w["turns"].order.filter(func(c: Node) -> bool: return c.team == "enemy").size(), 6)

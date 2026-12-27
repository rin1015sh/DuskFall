extends "res://tests/region_case.gd"
## 되풀이하는 싸움(scripts/rules/time_loop.gd — 2026-12-27 「세 라운드의 배」): 별배 갑판에서 되감기·기억·풀림·전멸·닳음, 되돌린 뒤 세계가 진짜인지.

const TimeLoop := preload("res://scripts/rules/time_loop.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Rehearsal := preload("res://scripts/rules/rehearsal.gd")
const DECK := [Vector2i(148, 34), Vector2i(148, 35), Vector2i(148, 36), Vector2i(149, 36)]


func _deck(diff := "normal") -> Dictionary:
	var w := built("starwreck")
	w["options"] = {"difficulty": diff}
	for i in 4:
		w["grid"].move_creature(w["party"][i], DECK[i])
		w["party"][i].hp_max = 300
		w["party"][i].hp = 300
	for i in 5:
		who(w, "echo_%d" % i).team = "enemy"
	w["turns"].start_combat("ship_deck")
	return w


## 아무도 아무것도 하지 않고 라운드를 넘긴다
func _pass_round(w: Dictionary) -> void:
	var tm: Node = w["turns"]
	var was := [tm.round_number, int(w.get("loop", {}).get("pass", 0))]
	for i in 60:
		if not tm.in_combat or [tm.round_number, int(w.get("loop", {}).get("pass", 0))] != was:
			return
		var g: Array = tm.current_group()
		tm.end_turn(g[0] if not g.is_empty() else tm.groups[tm.group_index][0])  # 제 차례에 쓰러졌으면 그 턴을 넘긴다


func _hurt(c: Node, n: int) -> void:
	Resolver.apply_damage(c, [{"amount": n, "damage_type": "force"}], {})


func test_the_third_round_ends_where_it_began() -> void:
	var w := _deck()
	var a: Node = w["party"][0]
	var cap := who(w, "echo_0")
	var sailor := who(w, "echo_1")
	var full: int = cap.hp
	a.inventory["rope_marker"] = 1
	w["grid"].move_creature(a, Vector2i(152, 34))
	_hurt(cap, 30)
	_hurt(sailor, 500)
	assert_true(sailor.dead)
	assert_eq(TimeLoop.memory_cells(w), {}, "첫 판에는 모른다")
	assert_eq(TimeLoop.label(w), {})
	for i in 3:
		_pass_round(w)
	assert_eq([w["loop"]["pass"], w["turns"].round_number, w["turns"].in_combat], [2, 1, true])
	assert_eq(w["grid"].cell_of(a), DECK[0])
	assert_eq([a.hp, cap.hp, sailor.dead], [300, full, false], "상처도 죽음도 없던 일")
	assert_false(a.inventory.has("rope_marker"))
	assert_true(is_same(w["turns"].world, w), "턴 관리자가 진짜 세계를 본다")
	assert_false(TimeLoop.memory_cells(w).is_empty(), "맞아 본 포격은 기억난다")
	assert_true(TimeLoop.memory_cells(w).has(Vector2i(150, 30)) and not TimeLoop.memory_cells(w).has(Vector2i(150, 35)), "첫 라운드는 좌현")
	assert_eq(TimeLoop.label(w)["ko"], "2번째 같은 시간 · 라운드 1/3")


func test_the_guns_do_not_take_sides() -> void:
	var w := _deck()
	var hero: Node = w["party"][0]
	var gunner := who(w, "echo_3")
	assert_true(w["grid"].cell_of(gunner).y <= 32)
	_pass_round(w)
	assert_true(gunner.hp < gunner.hp_max, "좌현에 선 포수가 제 포격에 맞는다")
	assert_eq(w["loop"]["seen"], [0])
	hero.hp = 300
	assert_eq(w["turns"].round_number, 2)


func test_the_captain_falls_and_time_moves_on() -> void:
	var w := _deck()
	_hurt(who(w, "echo_0"), 900)
	for i in 4:
		_pass_round(w)
	assert_true(w["turns"].round_number >= 5, "넷째 라운드가 온다")
	assert_false(TimeLoop.is_open(w))
	for i in range(1, 5):
		_hurt(who(w, "echo_%d" % i), 900)
	w["turns"].check_end()
	assert_eq(w["turns"].result, "victory")
	assert_false(w.has("loop"))


func test_falling_together_is_undone() -> void:
	var w := _deck()
	for c: Node in w["party"]:
		c.hp = 1
		_hurt(c, 5)
	assert_true(w["party"].all(func(c: Node) -> bool: return c.is_down()))
	assert_true(w["turns"].check_end())
	assert_true(w["turns"].in_combat)
	assert_eq(w["loop"]["pass"], 2)
	assert_true(w["party"].all(func(c: Node) -> bool: return c.hp == 300))
	_hurt(who(w, "echo_0"), 900)  # 되풀이가 풀린 뒤에는 보통 싸움이다
	for c: Node in w["party"]:
		c.hp = 1
		_hurt(c, 5)
	w["turns"].check_end()
	assert_eq(w["turns"].result, "defeat")


## 증원은 판마다 다시 오고, 없던 일이 된 이는 맵에 남지 않는다. 적은 셋째 판부터 닳아 끝없이 돌지 않는다
func test_the_crew_wears_down() -> void:
	var w := _deck("hard")
	var n: int = w["grid"].creatures().size()
	var full: int = who(w, "echo_0").hp
	_pass_round(w)
	assert_eq(w["grid"].creatures().size(), n + 2)
	_pass_round(w)
	_pass_round(w)
	assert_eq(w["grid"].creatures().size(), n)
	assert_eq(who(w, "echo_0").hp, full)
	for i in 3:
		_pass_round(w)
	assert_eq(w["loop"]["pass"], 3)
	assert_eq(who(w, "echo_0").hp, roundi(full * 0.8))
	assert_true(TimeLoop.worn(TimeLoop.def(w), 40) >= 0.25)


## 똑같이만 하는 파티도 여섯째 판에서 끝난다(주사위까지 같아 영원히 돌던 것 — 2026-12-27)
func test_the_sixth_time_is_the_last() -> void:
	var w := _deck()
	for i in 15:
		_pass_round(w)
	assert_eq([w["loop"]["pass"], w["turns"].round_number], [6, 1])
	assert_false(TimeLoop.is_open(w))
	assert_eq(TimeLoop.label(w), {})
	for c: Node in w["party"]:
		c.hp = 1
		_hurt(c, 5)
	w["turns"].check_end()
	assert_eq(w["turns"].result, "defeat")


## 반응 묻기 리허설 뒤에도 규칙 노드가 진짜 세계를 본다(전에는 복사본을 봐서 그 싸움의 깃발이 사라졌다)
func test_a_probe_keeps_the_real_world() -> void:
	var w := _deck()
	var snap := Rehearsal.take(w)
	Rehearsal.restore(w, snap)
	for k: String in ["turns", "surfaces", "reactions", "explore"]:
		if w.get(k) != null:
			var n: Node = w[k]
			assert_true(is_same(n.get("world" if n.get("world") != null else "world_ref"), w), k)


## 미리 돌리기 안에서 되감겨도, 진짜 싸움에 있는 증원을 싸움 끝에 지우지 않는다
func test_a_rewind_inside_a_probe_leaves_the_crew() -> void:
	var w := _deck("hard")
	_pass_round(w)
	var crew: Array = w["grid"].creatures()
	var snap := Rehearsal.take(w)
	TimeLoop.rewind(w)
	assert_true(w["grid"].creatures().size() < crew.size())
	Rehearsal.restore(w, snap)
	assert_eq([w["grid"].creatures().size(), w["loop"]["pass"]], [crew.size(), 1])
	w["turns"].end_combat("victory")
	assert_true(crew.all(func(c: Node) -> bool: return not c.is_queued_for_deletion()))


## 되풀이 데이터가 가리키는 것: 그 구역의 칸, 스폰, 라운드
func test_loop_data() -> void:
	for id: String in RulesDB.ids("encounter"):
		var e := RulesDB.get_entry("encounter", id)
		if not e.has("loop"):
			continue
		var w := built(str(e["map"]))
		assert_true(who(w, str(e["loop"]["keeper"])) != null, id)
		for s: Dictionary in e["loop"]["strikes"]:
			assert_true(int(s["round"]) < int(e["loop"]["rounds"]), id)
			assert_true(TimeLoop.cells_of(w, s).filter(func(c: Vector2i) -> bool: return str(e["zone"]) in w["grid"].zones(c)).size() > 20, id)

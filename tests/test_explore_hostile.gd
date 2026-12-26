extends "res://tests/test_case.gd"
## 탐험 중 적대 주문이 전투를 시작하는가(2026-12-05): 범위 주문을 적 옆 빈칸에 쏘거나, 판정 없는 피해 주문(마력탄)도 적대 행동이다.

const Builder := preload("res://scripts/rules/character_builder.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const ExplorationScript := preload("res://scripts/rules/exploration.gd")


func _setup(spell: String) -> Array:
	var w := make_world(["............", "............", "............"])
	var g: Node = w["grid"]
	for c in g.all_cells():
		g.add_zone(c, "room")
	var wz: Node = own(Builder.build(legacy_spec("wizard", 5))["creature"])
	if not spell in wz.spells:
		wz.spells.append(spell)
	if not spell in wz.prepared:
		wz.prepared.append(spell)
	var e := make_creature({"team": "enemy", "hp_max": 200})
	g.place(wz, Vector2i(0, 1))
	g.place(e, Vector2i(8, 1))
	e.facing = Vector2i(-1, 0)  # 이쪽을 본다 — 등을 돌렸으면 은신 대 지각으로 갈린다(test_witness.gd)
	own(ExplorationScript.new().setup(w, [wz]))
	wz.reset_turn()
	return [w, wz, e]


func test_fireball_next_to_enemy_starts_combat() -> void:
	var s := _setup("fireball")
	var res: Dictionary = Actions.execute(s[0], s[1], "spell:fireball", Vector2i(8, 0), true)
	assert_true(res.get("ok", false), str(res))
	assert_true(s[2].hp < 200, "화염구에 맞았다")
	assert_true(s[0]["turns"].in_combat, "적이 범위에 들면 적대 행동 — 전투 시작")


func test_magic_missile_starts_combat() -> void:
	var s := _setup("magic_missile")
	var res: Dictionary = Actions.execute(s[0], s[1], "spell:magic_missile", Vector2i(8, 1), true)
	assert_true(res.get("ok", false), str(res))
	assert_true(s[0]["turns"].in_combat, "판정 없는 피해 주문도 적대 행동")


func test_buff_on_ally_does_not_start_combat() -> void:
	var s := _setup("mage_armor")
	var res: Dictionary = Actions.execute(s[0], s[1], "spell:mage_armor", Vector2i(0, 1), true)
	assert_true(res.get("ok", false), str(res))
	assert_false(s[0]["turns"].in_combat, "자기 강화는 적대 행동이 아니다")


## 수동 턴제(2026-12-05, B16): 적대 행동이면 진짜 전투로, 끝내기는 경험치 없이 실시간으로.
func test_manual_turn_mode_hostile_starts_combat() -> void:
	var s := _setup("magic_missile")
	var tm: Node = s[0]["turns"]
	tm.start_manual([s[1]])
	assert_eq(tm.mode, "manual")
	assert_false(s[0]["explore"].in_combat(), "수동 턴제는 전투가 아니다(탐험 규칙이 돈다)")
	s[1].reset_turn()
	var res: Dictionary = Actions.execute(s[0], s[1], "spell:magic_missile", Vector2i(8, 1))
	assert_true(res.get("ok", false), str(res))
	assert_eq(tm.mode, "combat", "수동 턴제에서 적을 치면 전투 시작")
	assert_true(s[2] in tm.order)


func test_end_manual_returns_to_realtime() -> void:
	var s := _setup("magic_missile")
	var tm: Node = s[0]["turns"]
	s[0]["xp"] = 0
	tm.start_manual([s[1]])
	assert_false(EventBus.realtime)
	assert_true(tm.end_manual())
	assert_false(tm.in_combat)
	assert_eq(tm.mode, "realtime")
	assert_true(EventBus.realtime, "탐험이 있으면 실시간 표시로")
	assert_eq(int(s[0]["xp"]), 0, "경험치 없음")
	assert_false(tm.end_manual(), "수동 턴제가 아니면 아무것도 안 함")
	tm.start_combat("room")
	assert_false(tm.end_manual(), "진짜 전투는 끝낼 수 없다")
	assert_true(tm.in_combat)

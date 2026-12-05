extends "res://tests/test_case.gd"
## 탐험 중 적대 주문이 전투를 시작하는가(2026-12-05): 범위 주문을 적 옆 빈칸에 쏘거나, 판정 없는 피해 주문(마법 화살)도 적대 행동이다.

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

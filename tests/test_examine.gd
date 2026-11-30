extends "res://tests/test_case.gd"
## 조사(2026-11-30, BG3 Examine — 판정 없이 전부): Actions.examine_info가 능력치·내성·AC·저항·면역·취약·상태 면역·지금 상태·공격을 모은다.

const Actions := preload("res://scripts/rules/actions.gd")
const MonsterFactory := preload("res://scripts/rules/monster_factory.gd")


func test_examine_info_monster() -> void:
	var w := make_world(["..."])
	var m: Node = own(MonsterFactory.spawn("goblin_warrior"))
	w["grid"].place(m, Vector2i(0, 0))
	m.damage_resistances = ["fire"]
	m.condition_immunities = ["charmed"]
	m.apply_condition("poisoned", 3, "test")
	var info := Actions.examine_info(m)
	for k: String in ["name", "level", "hp", "hp_max", "ac", "speed", "initiative", "abilities", "resistances", "immunities", "vulnerabilities", "condition_immunities", "conditions", "attacks"]:
		assert_true(info.has(k), k)
	assert_eq(int(info["abilities"]["dex"]["score"]), int(m.abilities["dex"]))
	assert_true("fire" in info["resistances"], "저항")
	assert_true("charmed" in info["condition_immunities"], "상태 면역")
	assert_true((info["conditions"] as Array).any(func(c: Dictionary) -> bool: return c["id"] == "poisoned"), "지금 상태")
	assert_true(not (info["attacks"] as Array).is_empty(), "공격(몬스터 행동)")

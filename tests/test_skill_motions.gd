extends "res://tests/test_case.gd"
## 무기 스킬 동작(2026-12-12): 무기 액션마다 인형 동작이 있고, 규칙이 화면에 어떤 스킬을 썼는지 알린다
## (EventBus.on_weapon_action · 공격 attack["weapon_action"] · 정밀 공격 res["precision"]). 동작 데이터는 tools/skill_motions.py가 만든다.

const Actions := preload("res://scripts/rules/actions.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")

const SWING_HIT := 0.26  # vfx.gd 근접 맞음
const SHOT_RELEASE := 0.5  # vfx.gd 원거리 놓음

var _seen: Array = []


func _on_wa(ctx: Dictionary) -> void:
	_seen.append(ctx)


func _anims() -> Dictionary:
	return Cutout.template("medium").get("doll_anims", {})


func _fighter(main: String, ranged: String = "") -> Node:
	return make_creature({"team": "party", "hp_max": 40, "abilities": {"str": 16, "dex": 14}, "proficiency_bonus": 2,
		"weapon_proficiencies": ["simple", "martial"], "weapon_sets": {"melee": {"main": main, "off": ""}, "ranged": {"main": ranged}}})


func _foe(extra: Dictionary = {}) -> Node:
	var v := {"team": "enemy", "hp_max": 60, "ac_base": 5, "abilities": {"dex": 1, "con": 1, "str": 1, "wis": 1}}
	v.merge(extra, true)
	return make_creature(v)


func test_every_weapon_action_has_motion() -> void:
	var a := _anims()
	var f := FileAccess.open("res://data/rules/weapon_actions.json", FileAccess.READ)
	var acts: Array = JSON.parse_string(f.get_as_text())["actions"]
	assert_true(acts.size() > 40)
	for e: Dictionary in acts:
		var id := str(e["id"])
		assert_true(a.has(id), "동작 없음: %s" % id)
		var m: Dictionary = a.get(id, {})
		assert_false(bool(m.get("loop", true)), id + ": 한 번만")
		if bool(m.get("ranged", false)):
			assert_true(float(m["length"]) > SHOT_RELEASE + 0.1, id + ": 놓은 뒤 여운")
		else:
			assert_true(float(m["length"]) > SWING_HIT + 0.15, id + ": 맞은 뒤 여운")
			assert_true(a.has(id + "_2h"), id + ": 두손 변형")
	assert_true(a.has("wa_shot") and bool(a["wa_shot"].get("ranged", false)), "원거리 무기로 쓰는 기법 사격")


## 근접 동작은 0.26초(맞는 장면)에 키가 있어야 박자가 맞는다 — 원거리는 0.5초(놓는 장면)
func test_impact_keys_on_beat() -> void:
	var a := _anims()
	var free := ["wa_set_stance", "wa_gather_strength", "wa_steady_aim", "wa_m_commanders_strike", "wa_m_evasive_footwork",
		"wa_m_rally", "wa_d_mockery", "wa_follow_through"]
	for e: Dictionary in JSON.parse_string(FileAccess.get_file_as_string("res://data/rules/weapon_actions.json"))["actions"]:
		if str(e.get("kind", "")) == "gear":
			free.append(str(e["id"]))  # 마법 물품의 행동(공격 굴림 없음): 자세·지휘 동작을 같이 쓴다
	for id: String in a:
		if not id.begins_with("wa_") or id.ends_with("_2h") or id in free:
			continue
		var beat := SHOT_RELEASE if bool(a[id].get("ranged", false)) else SWING_HIT
		var on := false
		for jn: String in a[id]["keys"]:
			for k: Array in a[id]["keys"][jn]:
				if absf(float(k[0]) - beat) < 0.001:
					on = true
		assert_true(on, "%s: %.2f초 키" % [id, beat])


func test_signal_and_attack_tag() -> void:
	_seen.clear()
	EventBus.on_weapon_action.connect(_on_wa)
	var tags: Array = []
	var grab := func(res: Dictionary) -> void: tags.append(str(res.get("attack", {}).get("weapon_action", "")))
	EventBus.on_after_attack_roll.connect(grab)
	var f := _fighter("longsword")
	var e := _foe()
	var w := make_world([".....", "....."])
	w["grid"].place(f, Vector2i(0, 0))
	w["grid"].place(e, Vector2i(1, 0))
	f.reset_turn()
	Dice.force([15, 2, 1])
	assert_true(Actions.execute(w, f, "wa_pommel", Vector2i(1, 0))["ok"])
	var g := _fighter("glaive")
	w["grid"].place(g, Vector2i(0, 1))
	g.reset_turn()
	assert_true(Actions.execute(w, g, "wa_set_stance", Vector2i(0, 1))["ok"])
	EventBus.on_weapon_action.disconnect(_on_wa)
	EventBus.on_after_attack_roll.disconnect(grab)
	assert_true("wa_pommel" in tags, "공격에 스킬 이름: %s" % str(tags))
	var keys := _seen.map(func(c: Dictionary) -> String: return str(c["key"]))
	assert_eq(keys, ["wa_pommel", "wa_set_stance"], "자세(공격 없음)도 알림")
	assert_eq(_seen[1]["creature"], g)


func test_follow_through_signal() -> void:
	_seen.clear()
	EventBus.on_weapon_action.connect(_on_wa)
	var f := _fighter("maul")
	var e := _foe({"ac_base": 30})
	var w := make_world([".....", "....."])
	w["grid"].place(f, Vector2i(0, 0))
	w["grid"].place(e, Vector2i(1, 0))
	f.reset_turn()
	Dice.force([2])
	Combat.attack(w, f, e)
	EventBus.on_weapon_action.disconnect(_on_wa)
	assert_eq(_seen.size(), 1)
	assert_eq(str(_seen[0].get("key", "")), "wa_follow_through")


func test_precision_flag() -> void:
	var spec := Builder.default_spec("fighter", 3)
	spec.merge({"subclass": "battle_master", "manoeuvres": ["wa_m_rally", "wa_m_riposte", "wa_m_precision_attack"]}, true)
	var c: Node = own(Builder.build(spec)["creature"])
	var e := _foe({"ac_base": 18})
	var w := make_world([".....", "....."])
	w["grid"].place(c, Vector2i(0, 0))
	w["grid"].place(e, Vector2i(1, 0))
	c.reset_turn()
	var need: int = 18 - int(Combat.build_weapon_attack(c, c.weapon("main"))["bonus"]) - 3
	Dice.force([need, 8, 4])
	var r := Combat.attack(w, c, e)
	assert_true(r["hit"])
	assert_true(r.get("precision", false), "정밀 공격 표시(화면 동작)")


## 화면: 공격 신호에 스킬 이름이 붙으면 그 동작, 원거리 무기로 쓴 기법은 wa_shot, 공격 없는 스킬은 on_weapon_action으로
func test_actor_view_picks_skill_motion() -> void:
	var av: Node3D = own(load("res://scenes/battle/actor_view.gd").new())
	var rig: Node3D = own(load("res://scenes/battle/doll_rig.gd").new())
	var c := _fighter("longsword")
	av.creature = c
	av._rig = rig
	av._on_attack_anim({"attacker": c, "attack": {"kind": "melee", "weapon_action": "wa_rending_cut"}})
	assert_eq(rig.anim, "wa_rending_cut")
	av._on_weapon_action({"creature": c, "key": "wa_rending_cut"})
	assert_eq(rig.anim, "wa_rending_cut", "같은 프레임 알림은 다시 틀지 않음")
	rig.anim_t = 0.0
	av._on_attack_anim({"attacker": c, "attack": {"kind": "ranged", "weapon_action": "wa_m_trip_attack"}})
	assert_eq(rig.anim, "wa_shot", "원거리 무기로 쓴 근접 기법")
	av._on_attack_anim({"attacker": c, "attack": {"kind": "ranged", "weapon_action": "wa_a_seeking"}})
	assert_eq(rig.anim, "wa_a_seeking")
	av._on_attack_anim({"attacker": c, "attack": {"kind": "melee"}, "precision": true})
	assert_eq(rig.anim, "wa_m_precision_attack")
	rig.anim = "idle"
	av._on_weapon_action({"creature": c, "key": "wa_set_stance"})
	assert_eq(rig.anim, "wa_set_stance", "자세 동작")
	av._on_weapon_action({"creature": _foe(), "key": "wa_m_rally"})
	assert_eq(rig.anim, "wa_set_stance", "다른 생물 알림은 무시")

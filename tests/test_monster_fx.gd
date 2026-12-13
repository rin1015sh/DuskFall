extends "res://tests/test_case.gd"
## 몬스터 내성 행동 효과(2026-12-13): 규칙이 판정 전에 화면 신호(on_monster_action)를 보내고,
## 효과 모듈(scenes/battle/vfx_monster.gd)이 모든 몬스터의 내성 행동에 모양·효과 그림을 고를 수 있다.

const MF := preload("res://scripts/rules/monster_factory.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const VM := preload("res://scenes/battle/vfx_monster.gd")
const VFX := preload("res://scenes/battle/vfx.gd")
const PFX := preload("res://scenes/battle/pixel_fx.gd")

var _got: Array = []


func _grab(ctx: Dictionary) -> void:
	var t: Node = ctx.get("target")
	_got.append({"ctx": ctx, "hp": t.hp if t != null else -1})


## 숨결: 판정 전에(대상 HP 그대로) 범위 시작 칸·범위 칸을 실어 보낸다
func test_breath_signal_before_damage() -> void:
	_got = []
	EventBus.on_monster_action.connect(_grab)
	var w := make_world(["..............", "..............", "..............", ".............."])
	var d: Node = own(MF.spawn("young_red_dragon"))
	var a := make_creature({"team": "party", "hp_max": 200})
	w["grid"].place(d, Vector2i(0, 1), 2)
	w["grid"].place(a, Vector2i(4, 1))
	d.reset_turn()
	var r := Combat.monster_action(w, d, "fire_breath", a)
	EventBus.on_monster_action.disconnect(_grab)
	assert_true(r.get("ok", false), str(r))
	assert_eq(_got.size(), 1, "신호 한 번")
	var ctx: Dictionary = _got[0]["ctx"]
	assert_eq(int(_got[0]["hp"]), 200, "판정 전에 보냄(피해 숫자를 효과 박자에 맞추게)")
	assert_eq(ctx["origin"], Vector2i(0, 1), "큼(2×2) = 차지한 칸 가운데(규칙 origin)")
	assert_true(Vector2i(4, 1) in ctx["cells"], "대상 칸이 범위 칸에")
	assert_eq(str(ctx["action"]["id"]), "fire_breath")


## 한 대상 내성 행동(생명 흡수)도 신호를 보낸다(범위 칸 없이)
func test_single_target_signal() -> void:
	_got = []
	EventBus.on_monster_action.connect(_grab)
	var w := make_world(["......", "......"])
	var m: Node = own(MF.spawn("wight"))
	var a := make_creature({"team": "party", "hp_max": 200})
	w["grid"].place(m, Vector2i(1, 0))
	w["grid"].place(a, Vector2i(2, 0))
	m.reset_turn()
	Combat.monster_action(w, m, "life_drain", a)
	EventBus.on_monster_action.disconnect(_grab)
	assert_eq(_got.size(), 1, "신호 한 번")
	assert_false(_got[0]["ctx"].has("cells"), "범위 없음")


## 모든 몬스터의 내성 행동: 모양이 정해지고, 그 모양에 쓸 효과 그림이 있다(새 몬스터도 자동 포함)
func test_every_monster_save_action_has_look() -> void:
	var n := 0
	for id: String in RulesDB.ids("monster"):
		for a: Dictionary in RulesDB.get_entry("monster", id).get("actions", []):
			if str(a.get("type", "")) != "save":
				continue
			n += 1
			var d := VM.look(a)
			var fam := str(d["family"])
			match str(d["kind"]):
				"cone", "line", "sphere":
					assert_true(VFX.FLOOR_STYLE.has(fam), "%s %s: 바닥 효과 꼬리 %s" % [id, a["id"], fam])
				"swing", "drain", "bolt":
					assert_true(PFX.has("hit_" + fam), "%s %s: hit_%s" % [id, a["id"], fam])
				_:
					assert_true(false, "%s %s: 모양 %s" % [id, a["id"], d["kind"]])
	assert_true(n >= 15, "내성 행동 %d개" % n)
	assert_eq(str(VM.look({"area": {"shape": "line"}, "fail": [{"type": "damage", "damage_type": "acid"}]})["kind"]), "line")
	assert_eq(str(VM.look({"range_tiles": 2, "fail": [{"type": "damage", "damage_type": "necrotic"}]})["kind"]), "swing", "사거리 2칸 = 휘두르기")
	assert_eq(str(VM.look({"range_tiles": 1, "fail": [{"type": "damage", "damage_type": "necrotic", "reduce_hp_max": true}]})["kind"]), "drain")
	assert_eq(str(VM.look({"range_tiles": 12, "fail": [{"type": "apply_condition", "id": "restrained"}]})["kind"]), "bolt")

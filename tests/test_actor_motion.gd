extends "res://tests/test_case.gd"
## 동작 고르기·시전 준비·무기 궤적(2026-12-23 캐릭터 개편 — scenes/battle/actor_motion.gd·vfx_cast.gd·doll_trail.gd)

const TalkPose := preload("res://scenes/battle/talk_pose.gd")
const ActionIcons := preload("res://scenes/ui/action_icons.gd")
const Motion := preload("res://scenes/battle/actor_motion.gd")
const Cast := preload("res://scenes/battle/vfx_cast.gd")
const Trail := preload("res://scenes/battle/doll_trail.gd")
const Vfx := preload("res://scenes/battle/vfx.gd")
const Rig := preload("res://scenes/battle/doll_rig.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const PFX := preload("res://scenes/battle/pixel_fx.gd")


## actor_view 흉내(고르기 함수가 읽는 것만)
class FakeView extends Node3D:
	var _rig: Node
	var creature: Node
	var grid: Node = null
	var facing := 0
	var _move_speed := 0.0
	var _last_attack := ""
	var _last_attack_ms := -100000

	func _has_anim(n: String) -> bool:
		return _rig.has_anim(n)


func _rig(weapon := {}) -> Node3D:
	var r: Node3D = Rig.new()
	r.apply_look({"key": "t" + str(weapon), "template": "medium", "weapon": weapon})
	return r


func _view(weapon := {}) -> FakeView:
	var v := FakeView.new()
	v._rig = _rig(weapon)
	v.creature = make_creature({"hp_max": 20, "hp": 20})
	return v


func _done(v: FakeView) -> void:
	v._rig.free()
	v.free()


func test_attack_follows_the_weapon() -> void:
	for e: Array in [["axe", "attack_chop"], ["dagger", "attack_stab"]]:
		var v := _view({"shape": e[0], "motion": "slash", "length": 30})
		assert_eq(Motion.attack_name(v, {}), e[1], str(e[0]))
		_done(v)
	var s := _view({"shape": "sword", "motion": "slash", "length": 40})
	assert_eq(Motion.attack_name(s, {}), "attack_slash", "칼 첫 베기")
	assert_eq(Motion.attack_name(s, {}), "attack_slash_b", "이어 베기는 되베기")
	assert_eq(Motion.attack_name(s, {}), "attack_slash", "셋째는 다시 첫 베기")
	_done(s)
	var x := _view({"shape": "crossbow", "length": 30})
	assert_eq(Motion.attack_name(x, {"kind": "ranged"}), "attack_crossbow", "석궁은 재장전까지")
	_done(x)
	var f := _view()
	assert_eq(Motion.attack_name(f, {}), "attack_unarmed", "맨손")
	_done(f)


func test_hits_differ_by_force_and_kind() -> void:
	var v := _view()
	var hit := func(n: int, type: String, crit := false) -> String:
		return Motion.hit_name(v, {"amount": n, "opts": {"crit": crit}, "result": {"by_type": {type: n}}})
	assert_eq(hit.call(2, "slashing"), "hit", "가벼움")
	assert_eq(hit.call(8, "slashing"), "hit_heavy", "HP 1/4 넘게")
	assert_eq(hit.call(2, "slashing", true), "hit_crit", "치명타")
	for e: Array in [["lightning", "hit_shock"], ["fire", "hit_burn"], ["cold", "hit_chill"], ["poison", "hit_retch"], ["psychic", "hit_mind"]]:
		assert_eq(hit.call(3, e[0]), e[1], str(e[0]))
	assert_eq(Motion.down_name(v, {}), "down", "모르면 그대로")
	assert_eq(Motion.down_name(v, {"amount": 15, "opts": {"attacker": v.creature}, "result": {"by_type": {"slashing": 15}}}), "down_fly", "큰 한 방")
	assert_eq(Motion.down_name(v, {"amount": 2, "opts": {}, "result": {"by_type": {"poison": 2}}}), "down_kneel", "지속 피해")
	_done(v)


## 고르는 이름은 모두 있는 동작이고, 쓰러짐은 끝 자세로 멈추고, 모든 새 동작의 관절이 인형에 있다
func test_every_motion_exists() -> void:
	var r := _rig()
	var names: Array = Motion.HIT_BY_TYPE.values() + Motion.BY_SHAPE.values() + Motion.GAITS
	names += ["hit_heavy", "hit_crit", "hit_back", "down_fwd", "down_kneel", "down_fly", "stop", "equip", "interact", "pickup", "attack_kick", "attack_claw",
		"attack_unarmed", "attack_sling", "attack_crossbow", "cast_raise", "cast_sweep", "cast_slam", "cast_hex", "cast_ward"]
	names += TalkPose.POSES + ["pull", "pick_lock", "open_lid", "search", "read"]
	for e: Array in Motion.STATE_POSE:
		names.append(e[0])
		for id: String in e[1]:
			assert_true(not RulesDB.get_entry("condition", id).is_empty(), "상태 %s가 있다" % id)
	for n: String in names:
		assert_true(r.has_anim(n), n)
		if n.begins_with("down"):
			assert_true(bool(r.anims()[n].get("hold", false)), n + " 끝 자세로 멈춤")
	r.free()


## 재생 속도는 간 거리에 맞는다: 빠르면 달리기, 발이 한 고리에 나아가는 거리 = 이동 거리
func test_gait_matches_ground_speed() -> void:
	var v := _view()
	v._move_speed = 1.6
	assert_eq(Motion.gait_name(v), "walk", "느리면 걷기")
	v._move_speed = 6.25
	assert_eq(Motion.gait_name(v), "run", "전투 이동은 달리기")
	var length := float(v._rig.anims()["run"]["length"])
	var rate := Motion.rate_for(v._rig, "run", 6.25)
	assert_near(length / rate * 6.25, float(Motion.STRIDE["run"]), 0.01, "한 고리 거리 = 보폭")
	_done(v)


func test_cast_by_kind_and_windup() -> void:
	var v := _view()
	for e: Array in [["burning_hands", "cast_sweep"], ["fireball", "cast_slam"], ["cure_wounds", "cast_raise"], ["fire_bolt", "cast_point"], ["hold_person", "cast_hex"]]:
		assert_eq(Motion.cast_name(v, RulesDB.get_entry("spell", e[0])), e[1], str(e[0]))
	_done(v)
	assert_eq(int(Cast.circle_of(0)[1]), 0, "소마법은 마법진 없음")
	assert_true(float(Cast.circle_of(9)[0]) < 1.0, "마법진은 한 칸 안팎 — 범위 표시로 오해하지 않게")
	for sp: Dictionary in RulesDB.entries("spell"):
		assert_true(Vfx.FLOOR_STYLE.has(Cast.family(sp, Vfx.spell_look(sp))), "%s 준비 색" % sp["id"])
	for fam: String in Cast.TRAIL:
		assert_true(PFX.has("bolt_" + fam), "탄 그림 bolt_" + fam)


## 날 궤적은 휘두르는 동안만, 근접 무기에만
func test_weapon_trail_only_while_swinging() -> void:
	var r := _rig({"shape": "sword", "motion": "slash", "length": 40})
	r.smooth = true
	r.anim = "attack_slash"
	for i in 9:
		r.pose("attack_slash", i / 24.0)
	assert_true(r.trail_quads.size() > 0, "베는 동안 궤적")
	r.pose("idle", 0.0)
	assert_eq(r.trail_quads.size(), 0, "서 있으면 없음")
	r.free()
	for shape: String in ["bow", "club", "mace"]:
		var b := _rig({"shape": shape, "length": 40})
		assert_true(not Trail.wants(b, "attack_chop"), shape + "은 날 궤적 없음")
		b.free()


## 규칙 판정을 바꾸지 않는다: 타격 순간(SWING_HIT)에는 휘두른 자세 박자가 이미 넘어가 있다
func test_pose_step_lands_with_the_hit() -> void:
	var r := _rig({"shape": "sword", "motion": "slash", "length": 40})
	var before: String = r._pose_key("attack_slash", Vfx.SWING_HIT - 0.02)
	assert_true(r._pose_key("attack_slash", Vfx.SWING_HIT) != before, "맞는 프레임에 자세가 넘어간다")
	r.free()


## 대화 몸짓: pose가 있으면 그것, 지문만 있는 노드는 가만히, 말하는 노드는 둘을 번갈아. 데이터의 pose는 모두 있는 동작
func test_talk_pose() -> void:
	assert_eq(TalkPose.of_node({"text": {"ko": "그래."}, "pose": "bow"}, 0), "bow", "적은 몸짓")
	assert_eq(TalkPose.of_node({"text": {"ko": "그래."}, "pose": "none"}, 0), "", "가만히")
	assert_eq(TalkPose.of_node({"text": {"ko": "(바람이 분다.)"}}, 0), "", "지문")
	assert_eq(TalkPose.of_node({"text": {"ko": "(웃는다) 왔구나."}}, 0), "say_a", "말")
	assert_eq(TalkPose.of_node({"text": {"ko": "왔구나."}}, 1), "say_b", "다음 말")
	var n := 0
	for d: Dictionary in RulesDB.entries_ro("dialogue"):
		for node: Dictionary in d["nodes"]:
			if node.has("pose"):
				n += 1
				assert_true(str(node["pose"]) == "none" or str(node["pose"]) in TalkPose.POSES, "%s/%s" % [d["id"], node["id"]])
	assert_true(n > 20, "몸짓을 적은 노드 %d" % n)


## 주문 아이콘 범위 모양: 범위가 있는 주문은 모두 모양이 있고, 하나를 겨누는 주문에는 없다
func test_spell_icon_shape() -> void:
	assert_eq(ActionIcons.shape_of("spell:fireball"), "ring", "화염구")
	assert_eq(ActionIcons.shape_of("spell:burning_hands"), "cone", "불타는 손길")
	assert_eq(ActionIcons.shape_of("spell:lightning_bolt"), "line", "번개 줄기")
	assert_eq(ActionIcons.shape_of("spell:fire_bolt"), "", "화염 화살")
	for sp: Dictionary in RulesDB.entries_ro("spell"):
		if sp.get("area") != null:
			assert_true(ActionIcons.shape_of("spell:" + str(sp["id"])) != "", str(sp["id"]))

extends "res://tests/test_case.gd"
## 캐릭터 판의 앞뒤(2026-12-24 — scenes/battle/actor_plane.gd): 발 금 아래를 땅에 눕히고, 비치는 몸·같은 줄·걷는 캐릭터의 순서

const Plane3 := preload("res://scenes/battle/actor_plane.gd")
const V := preload("res://scenes/battle/view3d.gd")
const ActorView := preload("res://scenes/battle/actor_view.gd")
const Mask := preload("res://scenes/battle/actor_mask.gd")
const Rig := preload("res://scenes/battle/doll_rig.gd")


class FakeRig extends Node:
	var anim := "idle"
	var anim_t := 0.0


class FakeScene extends Node3D:
	var views := {}


func _view(cell: Vector2i, grid: Node) -> Node3D:
	var c := make_creature({"hp_max": 10, "hp": 10})
	grid.place(c, cell)
	var v: Node3D = own(ActorView.new())
	v.setup(c, grid)
	return v


## 눕힌 판의 점은 화면에서 세운 판과 같은 자리(시선 방향으로만 옮김)
func test_laid_plane_keeps_the_picture() -> void:
	for n: Vector3 in [Vector3.UP, Plane3.tame(Vector3(0.4, 0.8, 0.45), false), Plane3.tame(Vector3(0, 0.7, -0.7), false)]:
		var b := Plane3.laid(n)
		for p: Vector2 in [Vector2(1, 0), Vector2(0, -1), Vector2(0.7, -0.4)]:
			var up := Vector3(p.x, p.y * V.UPRIGHT, 0)
			var low := b * Vector3(p.x, p.y, 0)
			low.y *= V.UPRIGHT  # 부모 _body 배율
			assert_true((low - up).cross(Plane3.RAY).length() < 0.001, "시선 따라 %s" % n)
			assert_true(absf(low.dot(n)) < 0.001, "땅과 나란히 %s" % n)


## 턱을 넘는 순간의 가파른 법선에도 판이 늘어나지 않는다
func test_steep_ground_does_not_stretch_the_plane() -> void:
	for n: Vector3 in [Vector3(-0.85, 0.52, 0), Vector3(0, 0.52, -0.85), Vector3(0, 0.52, 0.85)]:
		var b := Plane3.laid(Plane3.tame(n, false))
		assert_true(b.x.length() < 2.5 and b.y.length() < 3.0, "%s → %s" % [n, b])
	assert_eq(Plane3.tame(Vector3(0.5, 0.8, 0), true), Vector3.UP, "떠 있으면 수평")


func test_stance() -> void:
	var r: FakeRig = own(FakeRig.new())
	assert_eq(Plane3.stance(null), 0)
	assert_eq(Plane3.stance(r), 0)
	r.anim = "attack_slash"
	assert_eq(Plane3.stance(r), 2)
	r.anim = "down_fwd"
	assert_eq(Plane3.stance(r), 0, "아직 쓰러지는 중")
	r.anim_t = 1.0
	assert_eq(Plane3.stance(r), 1)
	r.anim = "prone"
	r.anim_t = 0.0
	assert_eq(Plane3.stance(r), 1)


## 누운 몸은 어떤 순번이든 같은 칸에 선 사람보다 뒤
func test_tie_break_never_beats_lying() -> void:
	var ps := 0.7 / 32.0  # 작은 체형
	assert_true((Plane3.TIES - 1) * Plane3.TIE < (Plane3.LIFT - Plane3.LIE_LIFT) * ps * 2.05, "벌림이 누운 몸 차이보다 작다")


## 비치는 몸은 바닥 무늬·그림자·고리 뒤에 그리고, 불투명해지면 되돌린다
func test_see_through_body_draws_after_ground_marks() -> void:
	var grid := make_grid(["....", "....", "....", "...."])
	var v := _view(Vector2i(1, 1), grid)
	Plane3.tint(v, Color(1, 1, 1, 0.5))
	assert_true(v.sprite.render_priority > maxi(v._shadow.render_priority, v._ring_mat.render_priority), "그림자·고리보다 뒤")
	Plane3.tint(v, Color.WHITE)
	assert_eq(v.sprite.render_priority, 0)
	assert_eq(v.sprite.alpha_cut, SpriteBase3D.ALPHA_CUT_OPAQUE_PREPASS)


## 애플·말리·아드레노에서 깊이 먼저 그리기가 꺼지면 바닥 무늬·고리가 캐릭터 위로 올라온다(아이패드)
func test_depth_prepass_stays_on_everywhere() -> void:
	assert_eq(str(ProjectSettings.get_setting("rendering/driver/depth_prepass/disable_for_vendors")), "")
	assert_true(bool(ProjectSettings.get_setting("rendering/driver/depth_prepass/enable")))


## 걷는 캐릭터가 한 프레임 전 자리로 가려지지 않게 그리기 직전에 잰다
func test_mask_is_taken_right_before_drawing() -> void:
	var src := FileAccess.get_file_as_string("res://scenes/battle/pixel_view.gd")
	assert_true(src.contains("RenderingServer.frame_pre_draw.connect(_mask_actors)"))
	assert_true(FileAccess.get_file_as_string("res://scenes/battle/actor_mask.gdshaderinc").contains("actor_low[%d]" % Mask.MAX))
	assert_true(FileAccess.get_file_as_string("res://scenes/battle/xray.gdshader").contains("on_actor("), "앞사람 위에 실루엣을 비추지 않는다")


## 엎드리면 망토 아랫마디가 엉덩이를 따라 펴진다(윗옷이 망토를 뚫지 않게)
func test_prone_cloak_follows_the_hips() -> void:
	var r: Node3D = Rig.new()
	r.apply_look({"key": "cloak", "template": "medium", "cloak": true})
	r.pose("prone", 1.5)
	assert_true(absf(r.j["chest"].rotation.x) > 0.1, "상체를 젖힌다")
	assert_true(absf(r.j["cloak2"].rotation.x + r.j["chest"].rotation.x) < 0.001)
	r.pose("idle", 0.0)
	assert_true(absf(r.j["cloak2"].rotation.x) < 0.001, "서면 되돌아온다")
	r.free()


## 떠 있는 생물: 몸에 붙는 효과·글자·손 빛은 떠 있는 몸에, 땅 효과는 발밑 땅에
func test_effects_follow_a_flying_body() -> void:
	var v := _view(Vector2i(1, 1), make_grid(["....", "....", "....", "...."]))
	tree.root.add_child(v)
	var fx: Node = own(preload("res://scenes/battle/vfx.gd").new())
	var sc: FakeScene = own(FakeScene.new())
	sc.views = {v.creature: v}
	fx.scene = sc
	var Motion := preload("res://scenes/battle/actor_motion.gd")
	var low: Array = [fx._foot(v.creature), fx._body(v.creature), fx._pos(v.creature), Motion.hand_at(v)]
	v.creature.altitude = 2
	assert_eq(fx._foot(v.creature), low[0], "땅 효과는 그대로")
	assert_eq(fx._body(v.creature), low[1] + Vector3(0, 2, 0))
	assert_eq(fx._pos(v.creature), low[2] + Vector3(0, 2, 0))
	assert_true(absf((Motion.hand_at(v) - low[3]).y - 2.0) < 0.001, "손")

extends "res://tests/test_case.gd"
## 렉 줄이기(2026-11-29) 화면 쪽: 장식 묶음이 원래 판과 같은 자리·그림 조각·색을 갖는지,
## 거울 카메라가 화면에 보이는 물만 덮는지, 인형 창이 자세가 바뀔 때만 다시 그리는지.

const Kit3D := preload("res://scenes/kit/kit3d.gd")
const DungeonKit := preload("res://scenes/kit/dungeon_kit.gd")
const PixelView := preload("res://scenes/battle/pixel_view.gd")
const V := preload("res://scenes/battle/view3d.gd")
const DECOR_KIT := "res://assets/pixel_decor/kit.json"


func _holders(parent: Node3D) -> Array:
	var dk: RefCounted = DungeonKit.open(DECOR_KIT)
	var out: Array = []
	var i := 0
	for id: String in ["tuft", "flowers", "pebble", "tuft"]:
		var vs: PackedStringArray = dk.variants(id)
		var h: Node3D = Kit3D.make(dk, id, vs[i % vs.size()], {"flip": i % 2 == 1})
		h.position = Vector3(2.3 + i * 3.1, 0.5 * i, 4.7 + i)
		Kit3D.tint(h, Color(0.9, 0.8, 0.7))
		parent.add_child(h)
		out.append(h)
		i += 1
	return out


## 묶음 인스턴스 = 원래 판(holder × 판 자세)·그림 조각·뒤집기·색
func test_batch_keeps_sprite_data() -> void:
	var parent: Node3D = own(Node3D.new())
	var hs := _holders(parent)
	var want: Array = []
	for h: Node3D in hs:
		var s: Sprite3D = h.get_meta("sprite")
		want.append([h.transform * s.transform, (s.texture as AtlasTexture).region, s.flip_h, s.modulate])
	var plan := Kit3D.batch_plan(hs, 16)
	assert_eq((plan["done"] as Array).size(), hs.size(), "모두 묶임")
	var got: Array = []
	for g: Dictionary in plan["groups"]:
		var fr: PackedVector4Array = g["tb"]["frames"]
		var last := -INF
		for it: Array in g["items"]:
			assert_true(float(it[0]) >= last, "먼 것부터")
			last = it[0]
			var f: Vector4 = fr[int(it[2])]
			got.append([it[1], Rect2(f.x, f.y, f.z, f.w), float(it[3]) > 0.5, it[4]])
	assert_eq(got.size(), want.size(), "인스턴스 수")
	for w: Array in want:
		var found := false
		for g: Array in got:
			if (g[0] as Transform3D).is_equal_approx(w[0]) and g[1] == w[1] and g[2] == w[2] and (g[3] as Color).is_equal_approx(w[3]):
				found = true
		assert_true(found, "판 %s 그대로" % str(w[1]))
	Kit3D.batch(hs, parent, 16)
	for n: Node in parent.get_children():
		assert_true(n is MultiMeshInstance3D, "판은 지워지고 묶음만")


## 물 반사 짝: 서 있는 판은 본 화면 층 + 거울 층(발 들림을 뺀 자리) 두 벌
func test_batch_reflection_copies() -> void:
	var parent: Node3D = own(Node3D.new())
	var hs := _holders(parent)
	var plan := Kit3D.batch_plan(hs, 16, [PixelView.MAIN_ONLY_LAYER, PixelView.REFL_LAYER])
	var main := 0
	var refl := 0
	for g: Dictionary in plan["groups"]:
		if int(g["layers"]) == PixelView.MAIN_ONLY_LAYER:
			main += (g["items"] as Array).size()
		elif int(g["layers"]) == PixelView.REFL_LAYER:
			refl += (g["items"] as Array).size()
	assert_eq(main, hs.size())
	assert_eq(refl, hs.size())


## 거울 카메라: 화면 밖 물이면 끔({}), 보이는 물이면 그 물만 덮는 작은 창(도트 배율은 화면 전체 거울과 같음)
func test_refl_fit_covers_visible_water() -> void:
	var pv: Node = own(PixelView.new())
	var cam_xf := V.camera_transform(Vector3(20, 0, 20))
	var base := PixelView.mirror_xform(cam_xf, 0.0)
	var rs := Vector2i(400, 240)
	var cam_h := 15.0
	pv._refl_h = 0.0
	pv._refl_blocks = [[Rect2(500, 500, 8, 8), 0.0, 0.0]]
	assert_true(pv._refl_fit(base, rs, cam_h).is_empty(), "화면 밖 물 → 거울 끔")
	pv._refl_blocks = [[Rect2(19, 19, 3, 2), 0.0, 0.0]]
	var fit: Dictionary = pv._refl_fit(base, rs, cam_h)
	assert_false(fit.is_empty())
	var sz: Vector2i = fit["size"]
	assert_true(sz.x < rs.x and sz.y < rs.y, "작은 창 %s" % sz)
	assert_true(is_equal_approx(float(sz.y) / float(fit["cam_size"]), float(rs.y) / cam_h), "도트 배율 같음")
	# 물 칸 네 모서리가 창 안에 든다
	var xf: Transform3D = fit["xform"]
	var half := Vector2(float(sz.x) / sz.y * float(fit["cam_size"]), float(fit["cam_size"])) * 0.5
	for p: Vector3 in [Vector3(19, 0, 19), Vector3(22, 0, 19), Vector3(19, 0, 21), Vector3(22, 0, 21)]:
		var v := p - xf.origin
		assert_true(absf(v.dot(xf.basis.x)) <= half.x and absf(v.dot(xf.basis.y)) <= half.y, "물 모서리 %s가 창 안" % p)
	pv._refl_blocks = []
	var whole: Dictionary = pv._refl_fit(base, rs, cam_h)
	assert_true((whole["size"] as Vector2i).x >= rs.x, "묶음 정보가 없으면 화면 전체")


## 인형: 같은 박자 안에서는 자세 키가 그대로(창을 다시 그리지 않음), 박자가 넘어가면 바뀐다
func test_doll_pose_key_changes_on_beat_only() -> void:
	var Doll := preload("res://scenes/battle/doll_rig.gd")
	var d: Node = Doll.new()
	own(d)
	d.tpl = {}
	var walk: Dictionary = d.anims().get("walk", {})
	var fps := float(walk.get("fps", 10.0))
	var a: String = d._pose_key("walk", 0.01)
	assert_eq(d._pose_key("walk", 0.5 / fps), a, "같은 박자")
	assert_true(d._pose_key("walk", 1.2 / fps) != a, "다음 박자")
	var i0: String = d._pose_key("idle", 0.0)
	assert_eq(d._pose_key("idle", 0.01), i0, "서 있기(step)는 다음 키까지 그대로")


## 흔들림을 걷어 낸 뒤에도 나무·덤불(불투명 잘라 내기 판, 재질 없음)은 묶인다 — 깊이를 쓰는 prepass 묶음으로
func test_batch_plain_tree() -> void:
	var parent: Node3D = own(Node3D.new())
	var h: Node3D = Kit3D.make(DungeonKit.open(), "bush", "a")
	parent.add_child(h)
	var plan := Kit3D.batch_plan([h], 16)
	assert_eq((plan["done"] as Array).size(), 1, "덤불 묶임")
	var sh: Shader = (plan["groups"][0]["tb"]["mat"] as ShaderMaterial).shader
	assert_true(sh.code.contains("depth_prepass_alpha"), "불투명 부분 깊이(외곽선)")


## 노드 없는 묶음 장식(Kit3D.batch_proto → batch_plan virtual — 렉 줄이기 3차)은 노드로 만들어 묶은 것과 같은 묶음이다(조각·변환·뒤집기·색·층).
func test_batch_virtual_matches_nodes() -> void:
	var saved := Kit3D.cast_strength
	Kit3D.cast_strength = 0.45  # 드리운 그림자 판까지
	var dk: RefCounted = DungeonKit.open(DECOR_KIT)
	var kit: RefCounted = DungeonKit.open()
	var parent: Node3D = own(Node3D.new())
	var holders: Array = []
	var virt: Array = []
	var items := [[dk, "tuft", false], [dk, "flowers", true], [kit, "bush", false], [kit, "bush", true], [dk, "pebble", false]]
	for i in 12:
		var it: Array = items[i % items.size()]
		var vs: PackedStringArray = (it[0] as RefCounted).variants(it[1])
		if vs.is_empty():
			continue
		var v := vs[i % vs.size()]
		var pos := Vector3(i * 1.7, 0.3 * (i % 3), i * 2.3)
		var tint := Color(0.7 + 0.02 * i, 0.8, 0.9)
		var h: Node3D = Kit3D.make(it[0], it[1], v, {"flip": it[2]})
		h.position = pos
		Kit3D.tint(h, tint)
		parent.add_child(h)
		holders.append(h)
		var pr: Dictionary = Kit3D.batch_proto(it[0], it[1], v, it[2])
		assert_false(pr.is_empty(), "원형 있음 %s" % it[1])
		virt.append({"xform": Transform3D(pr["basis"], pos), "parts": pr["parts"], "tint": tint})
	var layers := [PixelView.MAIN_ONLY_LAYER, PixelView.REFL_LAYER]
	var a := Kit3D.batch_plan(holders, 16, layers)
	var b := Kit3D.batch_plan([], 16, layers, virt)
	Kit3D.cast_strength = saved
	assert_eq((a["groups"] as Array).size(), (b["groups"] as Array).size(), "묶음 수 같음")
	for gi in (a["groups"] as Array).size():
		var ga: Dictionary = a["groups"][gi]
		var gb: Dictionary = b["groups"][gi]
		assert_eq(ga["layers"], gb["layers"], "층 같음")
		assert_eq(str(ga["items"]), str(gb["items"]), "판 같음")
		assert_eq(str(ga["aabb"]), str(gb["aabb"]), "범위 같음")
		assert_eq(str(ga["tb"]["frames"]), str(gb["tb"]["frames"]), "조각 표 같음")


## 렉 줄이기 4차(2026-12-20): fps 없는 매끈한 동작도 박자(서 있기 8·나머지 15)로 끊어 인형 창을 매 프레임 다시 그리지 않는다
func test_doll_pose_key_smooth_anims_quantized() -> void:
	var Doll := preload("res://scenes/battle/doll_rig.gd")
	var d: Node = Doll.new()
	own(d)
	d.tpl = {}
	var smooth := ""
	for nm: String in d.anims():
		var a: Dictionary = d.anims()[nm]
		if float(a.get("fps", 0.0)) <= 0.0 and str(a.get("interp", "")) != "step" and float(a.get("length", 1.0)) > 0.3 and not nm.begins_with("idle"):
			smooth = nm
			break
	if smooth == "":
		return
	var k0: String = d._pose_key(smooth, 0.001)
	assert_eq(d._pose_key(smooth, 0.03), k0, "1/15초 안은 같은 키")
	assert_true(d._pose_key(smooth, 0.14) != k0, "박자 넘으면 바뀜")


## 렉 줄이기 4차: 겉모습 키(ActorView.look_key)는 장비가 바뀔 때만 달라진다 — 같으면 Cutout.look을 다시 부르지 않는다
func test_actor_look_key_follows_equipment() -> void:
	var ActorView := preload("res://scenes/battle/actor_view.gd")
	var c := make_creature()
	var k0: int = ActorView.look_key(c)
	assert_eq(ActorView.look_key(c), k0, "같은 겉모습 같은 키")
	c.hp = maxi(1, c.hp - 1)
	assert_eq(ActorView.look_key(c), k0, "체력은 겉모습 아님")
	var eq: Dictionary = c.equipment.duplicate()
	eq["main_hand"] = "longsword" if str(eq.get("main_hand", "")) != "longsword" else "dagger"
	c.equipment = eq
	assert_true(ActorView.look_key(c) != k0, "장비 바뀌면 키 바뀜")

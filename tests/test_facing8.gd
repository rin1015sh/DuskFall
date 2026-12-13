extends "res://tests/test_case.gd"
## 8방향 바라보기(2026-12-13, docs/tech/doll.md): 방향 고르기·옛 4방향 그림 맞춤·인형 돌림, 한손 근접 무기 늘어뜨리기.

const F8 := preload("res://scenes/battle/facing8.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const Doll := preload("res://scenes/battle/doll_rig.gd")
const Beast := preload("res://scenes/battle/beast_rig.gd")


func test_from_dir_picks_nearest_of_eight() -> void:
	assert_eq(F8.from_dir(Vector2i(0, 1)), 0, "아래")
	assert_eq(F8.from_dir(Vector2i(-3, 0)), 1, "왼")
	assert_eq(F8.from_dir(Vector2i(2, 0)), 2, "오른")
	assert_eq(F8.from_dir(Vector2i(0, -5)), 3, "위")
	assert_eq(F8.from_dir(Vector2i(-1, 1)), 4, "왼아래")
	assert_eq(F8.from_dir(Vector2i(1, 1)), 5, "오른아래")
	assert_eq(F8.from_dir(Vector2i(-2, -2)), 6, "왼위")
	assert_eq(F8.from_dir(Vector2i(1, -1)), 7, "오른위")
	assert_eq(F8.from_dir(Vector2i(3, 1)), 2, "18° — 오른 부채꼴")
	assert_eq(F8.from_dir(Vector2i(2, 1)), 5, "27° — 오른아래 부채꼴")
	assert_eq(F8.from_dir(Vector2i.ZERO), -1, "제자리")
	for f in 8:
		assert_eq(F8.from_dir(F8.dir(f)), f, "칸 방향 되돌리기 %d" % f)


func test_from_vec_holds_near_border() -> void:
	# 오른쪽을 보다가 30° 안쪽으로 비스듬히 걸으면 그대로(부채꼴 경계 22.5°에서 떨지 않게), 넘으면 대각선
	assert_eq(F8.from_vec(Vector2(1, 0.5), 2), 2, "27° — 지금 방향 유지")
	assert_eq(F8.from_vec(Vector2(1, 0.5), -1), 5, "처음이면 가까운 쪽")
	assert_eq(F8.from_vec(Vector2(1, 0.8), 2), 5, "39° — 대각선으로 바꿈")
	assert_eq(F8.from_vec(Vector2.ZERO, 6), 6, "멈추면 그대로")


func test_to4_and_order() -> void:
	for f in 4:
		assert_eq(F8.to4(f), f, "옛 방향 그대로 %d" % f)
	assert_eq(F8.to4(4), 0, "왼아래 → 앞모습")
	assert_eq(F8.to4(5), 0, "오른아래 → 앞모습")
	assert_eq(F8.to4(6), 3, "왼위 → 뒷모습")
	assert_eq(F8.to4(7), 3, "오른위 → 뒷모습")
	var seen := {}
	for f: int in F8.ORDER:
		seen[f] = true
	assert_eq(seen.size(), 8, "돌려 보기 차례에 8방향 모두")
	for i in 8:  # 차례는 이웃끼리 45°
		var a := Vector2(F8.dir(F8.ORDER[i])).angle_to(Vector2(F8.dir(F8.ORDER[(i + 1) % 8])))
		assert_near(absf(rad_to_deg(a)), 45.0, 0.5, "차례 %d → 다음은 45°" % i)


func _pc_doll(weapon: String, offhand: String) -> Node3D:
	var spec := legacy_spec("fighter", 1)
	var r := Builder.build(spec)
	assert_eq(r["errors"].size(), 0, str(r["errors"]))
	var lk: Dictionary = Cutout.look(own(r["creature"]))
	lk["weapon"] = Cutout.item_look(weapon)
	lk["offhand"] = Cutout.item_look(offhand) if offhand != "" else {}
	lk["key"] = JSON.stringify(lk)
	var d: Node3D = Doll.new()
	tree.root.add_child(d)
	own(d)
	d.apply_look(lk)
	return d


func test_doll_and_beast_turn_to_diagonals() -> void:
	var d := _pc_doll("shortsword", "shield")
	for f in 8:
		d.set_facing(f)
		d.pose("idle", 0.0)
		assert_near(wrapf(d.root.rotation_degrees.y - F8.yaw(f), -180.0, 180.0), 0.0, 0.01, "인형 방향 %d" % f)
	var m := RulesDB.get_entry("monster", "wolf")
	var fake := Node.new()
	fake.set_meta("monster", m)
	fake.set_meta("art", m.get("art", {}))
	var b: Node3D = Beast.new()
	tree.root.add_child(b)
	own(b)
	b.apply_look(Cutout.monster_look(fake))
	fake.free()
	b.set_facing(5)
	b.pose("idle", 0.0)
	assert_near(b.root.rotation_degrees.y, 45.0, 0.01, "짐승 인형도 대각선")


## 한손 근접 무기: 서 있기에서 날이 아래로 늘어지고(옆모습에서 수평으로 뻗지 않게), 카메라 쪽으로 기울지 않으며, 땅에 닿지 않는다
func test_one_hand_weapon_hangs_in_every_direction() -> void:
	var d := _pc_doll("longsword", "shield")
	assert_false(d.j["weapon_r"].has_meta("grip2"), "방패를 들면 한손 쥐기")
	for f in 8:
		d.set_facing(f)
		d.pose("idle", 0.0)
		var w: Node3D = d.j["weapon_r"]
		var t: Transform3D = Doll._rel(w)
		var tip := t.basis.orthonormalized().y  # 칼끝 방향(세계)
		assert_true(tip.y < -0.45, "방향 %d: 날이 아래로 (%s)" % [f, tip])
		assert_true(absf(tip.z) < 0.2, "방향 %d: 카메라 쪽·먼 쪽으로 기울지 않음 (%s)" % [f, tip])
		var rt: Transform3D = Doll._rel(d.root)
		var end: Vector3 = rt.affine_inverse() * (t.origin + tip * float(w.get_meta("len")))
		assert_true(end.y > 0.5, "방향 %d: 칼끝이 땅 위 (%.2f)" % [f, end.y])
	d.set_facing(0)
	d.pose("idle", 0.0)
	var idle_tip := Doll._rel(d.j["weapon_r"]).basis.orthonormalized().y
	d.pose("attack_slash", 0.1)
	var atk_tip := Doll._rel(d.j["weapon_r"]).basis.orthonormalized().y
	assert_true(idle_tip.distance_to(atk_tip) > 0.1, "공격 동작은 동작 키 그대로(늘어뜨리지 않음)")


## 활: 휜 면(무기 z = 배)이 화면 쪽으로 — 앞·뒷모습에서 모로 서 선 하나로 보이지 않게(2026-12-13)
func test_bow_faces_screen() -> void:
	var d := _pc_doll("longbow", "")
	assert_true(d.j.has("weapon_l"), "활은 왼손")
	for f in 8:
		d.set_facing(f)
		d.pose("idle", 0.0)
		var b := Doll._rel(d.j["weapon_l"]).basis.orthonormalized()
		assert_true(absf(b.z.x) > 0.8, "방향 %d: 서 있기 — 활 배가 화면 가로로 (%s)" % [f, b.z])
		assert_true(b.y.y > 0.8, "방향 %d: 서 있기 — 곧추 든다" % f)
	for f: int in [0, 3]:
		d.set_facing(f)
		d.pose("attack_ranged", 0.5)
		var b2 := Doll._rel(preload("res://scenes/battle/doll_bow.gd").bow_node(d)).basis.orthonormalized()  # 당길 때는 활 마디가 과녁 쪽으로 선다
		assert_true(absf(b2.z.x) > 0.35, "방향 %d: 쏘기 — 앞·뒷모습에서도 휜 면이 보임 (%s)" % [f, b2.z])


## 활 시위 당기기(doll_bow.draw): 당기면 시위가 오른손까지 꺾이고 화살이 보이며, 놓으면 시위가 곧게 펴지고 화살이 사라진다
func test_bow_draw_string_follows_hand() -> void:
	const Bow := preload("res://scenes/battle/doll_bow.gd")
	var d := _pc_doll("longbow", "")
	for f: int in [0, 2, 3, 5]:
		d.set_facing(f)
		d.pose("attack_ranged", 0.47)
		var g := Bow.bow_node(d)
		assert_true(g != null, "활 마디")
		var b: Dictionary = g.get_meta("bow")
		var sa: Node3D = b["parts"]["string_a"]
		var hand: Vector3 = Doll._rel(d.j["hand_r"]).origin
		var nock_w: Vector3 = Doll._rel(sa).origin  # 시위 토막 시작 = 깍지 자리
		assert_true(nock_w.distance_to(hand) < 1.5, "방향 %d: 시위가 오른손까지 (%.2f)" % [f, nock_w.distance_to(hand)])
		var grip: Vector3 = Doll._rel(g).origin
		assert_true(hand.distance_to(grip) > 8.0, "방향 %d: 당긴 손이 줌통에서 멀다 (%.2f)" % [f, hand.distance_to(grip)])
		assert_true(b["parts"]["arrow"].visible, "방향 %d: 당기는 동안 화살" % f)
		d.pose("attack_ranged", 0.59)  # 12fps로 끊으니 0.583초 장면(놓은 뒤)
		assert_false(b["parts"]["arrow"].visible, "방향 %d: 놓으면 화살 없음" % f)
		assert_true(Doll._rel(sa).origin.distance_to(Doll._rel(g) * Vector3(b["nock"])) < 0.01, "방향 %d: 놓으면 시위 제자리" % f)
	d.pose("idle", 0.0)
	assert_false(Bow.bow_node(d).get_meta("bow")["parts"]["arrow"].visible, "서 있기엔 화살 없음")


## 놓은 뒤(2026-12-13 사용자: 놓을 때 팔이 사라짐): 오른손은 따라 빠진 자리에서 동작 키 자세로 부드럽게 돌아오고(장면마다 크게 튀지 않음),
## 앞·뒷모습에서 몸통 옆으로 나와 보인다(화면 가로로 가슴에서 떨어짐)
func test_bow_release_arm_stays_visible() -> void:
	var d := _pc_doll("longbow", "")
	for f: int in [0, 2, 3, 5]:
		d.set_facing(f)
		var prev := Vector3.INF
		for i in range(6, 8):  # 0.5 → 0.58초(놓는 장면), 12fps — 그 뒤 두 장면은 서 있기로 돌아오는 동작
			var t := i / 12.0
			d.pose("attack_ranged", t)
			var hand: Vector3 = Doll._rel(d.j["hand_r"]).origin
			if prev != Vector3.INF:
				assert_true(hand.distance_to(prev) < 9.0, "방향 %d %.2f초: 손이 튀지 않음 (%.1f)" % [f, t, hand.distance_to(prev)])
			prev = hand
		if f in [0, 3]:
			d.pose("attack_ranged", 0.6)
			var hx: float = Doll._rel(d.j["hand_r"]).origin.x
			var cx: float = Doll._rel(d.j["chest"]).origin.x
			assert_true(absf(hx - cx) > 3.0, "방향 %d: 놓은 손이 몸 옆으로 보임 (%.1f)" % [f, absf(hx - cx)])
			d.pose("attack_ranged", 0.5)
			var full_hand: Vector3 = Doll._rel(d.j["hand_r"]).origin
			d.pose("attack_ranged", 0.6)
			var moved: float = Doll._rel(d.j["hand_r"]).origin.distance_to(full_hand)
			assert_true(moved < 1.5, "방향 %d: 놓은 순간 손은 끝까지 당긴 자리 그대로(몸 반동만큼만) (%.2f)" % [f, moved])



## 활 당길 때(2026-12-13 사용자: 옆에서 팔이 과하게 꺾임 → 손은 가슴, 뒷모습에서 팔·손이 몸을 뚫음): 손은 가슴 높이·오른 어깨 줄,
## 팔꿈치는 몸통 바깥 어깨 높이(활 쏘는 팔꿈치 — 몸을 튼 자세라 옆모습에서 몸 뒤로 보임), 아래팔은 몸통 상자 밖
func test_bow_draw_elbow_out_hand_at_chest() -> void:
	var d := _pc_doll("longbow", "")
	for f: int in [0, 1, 2, 3, 4, 5, 6, 7]:
		d.set_facing(f)
		d.pose("attack_ranged", 0.47)
		var inv: Transform3D = Doll._rel(d.j["chest"]).affine_inverse()
		var el: Vector3 = inv * Doll._rel(d.j["elbow_r"]).origin
		var sh: Vector3 = inv * Doll._rel(d.j["shoulder_r"]).origin
		var hd: Vector3 = inv * Doll._rel(d.j["hand_r"]).origin
		assert_true(absf(el.x) > absf(sh.x) + 3.0, "방향 %d: 팔꿈치가 몸통 바깥 (어깨 x %.1f, 팔꿈치 x %.1f)" % [f, sh.x, el.x])
		assert_true(absf(el.y - sh.y) < 5.0, "방향 %d: 팔꿈치가 어깨 높이 (%.1f)" % [f, el.y - sh.y])
		assert_true(hd.y < sh.y and hd.y > sh.y - 8.0, "방향 %d: 손이 가슴 높이 (어깨 y %.1f, 손 y %.1f)" % [f, sh.y, hd.y])
		assert_true(absf(hd.x - sh.x) < 1.5, "방향 %d: 손은 오른 어깨 줄 (%.1f)" % [f, hd.x - sh.x])
		assert_true(hd.z > el.z + 1.0, "방향 %d: 손은 팔꿈치보다 앞(가슴 앞)" % f)
		var half_x: float = absf(sh.x) - 1.5
		var depth: float = d._d("depth", 4.2)
		for i in 5:
			var p: Vector3 = el.lerp(hd, i / 4.0)
			var inside := absf(p.x) < half_x and absf(p.z) < depth and p.y < sh.y and p.y > sh.y - 16.0
			assert_false(inside, "방향 %d: 아래팔(%.2f)이 몸통 안 (%s)" % [f, i / 4.0, p])

extends "res://tests/test_case.gd"
## 외형 꾸미기(캐릭터 생성 외형 단계 — appearance.json): 데이터, 모습 덮어쓰기, 인형·초상 부품, 생성 모델, 리더 자리.

const Appearance := preload("res://scripts/rules/appearance.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const Model := preload("res://scenes/ui/creation_model.gd")
const Doll := preload("res://scenes/battle/doll_rig.gd")
const Portrait := preload("res://scenes/ui/pixel_portrait.gd")
const WorldBuilder := preload("res://scripts/rules/world_builder.gd")

const HAIR_PARTS := ["crown", "back", "long", "side_locks", "drape", "bangs", "tuft", "tail", "braid", "bun", "spikes", "ridge", "curls", "puff"]
const BEARD_PARTS := ["jaw", "chin", "chin_braid", "fork", "mustache", "soul_patch", "chin_strap", "sideburns", "chops"]


func test_data_complete() -> void:
	assert_eq(Appearance.list("body_").size(), 2, "체형은 종족마다 성별 하나씩(둘)")
	assert_true(Appearance.list("hair_").size() >= 16, "머리 모양 16종 이상")
	assert_eq(Appearance.list("eye_").size(), 8, "눈 모양 8종(eyes.png 칸)")
	for h: Dictionary in Appearance.list("hair_"):
		for p: Dictionary in h["parts"]:
			assert_true(str(p["part"]) in HAIR_PARTS, "%s: 모르는 부품 %s" % [h["id"], p["part"]])
	for b: Dictionary in Appearance.list("beard_"):
		for p: Dictionary in b["parts"]:
			assert_true(str(p["part"]) in BEARD_PARTS, "%s: 모르는 수염 부품" % b["id"])
	assert_eq(Appearance.list("hair_")[0]["id"], "hair_none", "파일 순서대로(민머리가 처음)")
	for sid: String in RulesDB.ids("species"):
		if RulesDB.get_entry("species", sid).has("parent"):
			continue
		var d := Appearance.defaults(sid)
		assert_true(str(d["skin"]).begins_with("#"), sid + " 피부색")
		assert_false(Appearance.skins(sid).is_empty(), sid + " 피부 팔레트")


func test_dragonborn_has_no_hair_and_ancestry_scales() -> void:
	var n := Appearance.normalized({"hair_style": "hair_long", "beard": "beard_full"}, "dragonborn", "dragonborn_gold")
	assert_eq(n["hair_style"], "hair_none")
	assert_eq(n["beard"], "beard_none")
	assert_eq(Appearance.defaults("dragonborn", "dragonborn_gold")["skin"], "#c8a040", "조상 색 비늘")


func test_spec_appearance_reaches_look() -> void:
	var spec := Builder.default_spec("fighter", 1)
	spec["species"] = "human"
	spec["lineage"] = ""
	spec["appearance"] = {"body": "body_f", "skin": "#8a5a3e", "hair_style": "hair_braid", "hair_color": "#c45a30",
		"eye_style": "eye_sharp", "eye_color": "#3a72c0", "beard": "beard_none"}
	var c: Node = own(Builder.build(spec)["creature"])
	var lk := Cutout.look(c)
	assert_eq(lk["skin"], "#8a5a3e")
	assert_eq(lk["hair"], "#c45a30")
	assert_eq(lk["eye_color"], "#3a72c0")
	assert_eq(lk["eye_cell"], 4, "날카로운 눈 = 시트 4번 칸")
	assert_eq(lk["hair_portrait"], "braid")
	assert_true(float(lk["body_mul"].get("shoulder", 1.0)) < 1.0, "여성 체형은 어깨가 좁다")
	var plain: Node = own(Builder.build(Builder.default_spec("fighter", 1))["creature"])
	assert_false(Cutout.look(plain).has("hair_parts") and not plain.get_meta("spec", {}).has("appearance"), "외형 없는 생물은 종족 기본 모습")


func test_doll_builds_every_style() -> void:
	var base := Cutout.look_for("human", Appearance.defaults("human"), "fighter")
	var d: Node3D = own(Doll.new())
	d.apply_look(base)
	var meshes := {}
	for h: Dictionary in Appearance.list("hair_") + Appearance.list("beard_"):
		var app := Appearance.defaults("human")
		if str(h["id"]).begins_with("hair_"):
			app["hair_style"] = str(h["id"])
		else:
			app["beard"] = str(h["id"])
		var lk := Cutout.look_for("human", app, "fighter")
		d.apply_look(lk)
		var head: Node3D = d.j.get("head")
		assert_true(head != null, "%s: 머리 관절" % h["id"])
		meshes[h["id"]] = head.get_child_count()
	assert_true(int(meshes["hair_long"]) > int(meshes["hair_none"]), "긴 머리는 부품이 더 많다")
	assert_true(int(meshes["hair_ponytail"]) > int(meshes["hair_short"]), "꼬리 머리는 공 사슬")
	assert_true(int(meshes["beard_long"]) > int(meshes["beard_none"]), "수염 부품")
	assert_true(int(meshes["hair_long"]) > int(meshes["hair_bob"]), "긴 머리는 앞으로 늘어진 다발(drape)이 더 있다")
	# 체형: 여성은 어깨 치수가 줄어든다
	d.apply_look(Cutout.look_for("human", Appearance.defaults("human", "", "body_f"), "fighter"))
	assert_true(float(d.dims["shoulder"]) < 7.5, "체형 배율이 인형 치수에")


func test_portrait_styles_differ() -> void:
	var seen := {}
	for h: Dictionary in Appearance.list("hair_"):
		var app := Appearance.defaults("elf", "", "body_f")
		app["hair_style"] = str(h["id"])
		var img := Portrait.paint(Cutout.look_for("elf", app), 0)  # 모자 없는 모습(모자는 정수리 머리를 덮는다)
		seen[img.get_data().hex_encode().md5_text()] = true
	assert_eq(seen.size(), Appearance.list("hair_").size(), "머리 모양마다 초상이 다르다")
	var seen_b := {}
	for bd: Dictionary in Appearance.list("beard_"):
		var app2 := Appearance.defaults("dwarf")
		app2["beard"] = str(bd["id"])
		seen_b[Portrait.paint(Cutout.look_for("dwarf", app2, "fighter"), 0).get_data().hex_encode().md5_text()] = true
	assert_true(Appearance.list("beard_").size() >= 16, "수염 모양 16종 이상")
	assert_eq(seen_b.size(), Appearance.list("beard_").size(), "수염 모양마다 초상이 다르다")
	var a := Appearance.defaults("human")
	var b := a.duplicate()
	b["eye_color"] = "#b02a2a"
	assert_false(Portrait.paint(Cutout.look_for("human", a), 0).get_data() == Portrait.paint(Cutout.look_for("human", b), 0).get_data(), "눈 색이 초상에")


func test_model_appearance_flow() -> void:
	var m := Model.new("fighter")
	m.set_species("tiefling")
	assert_eq(m.appearance()["hair_color"], "#2a1c2a", "종족 대표 외모")
	m.set_appearance("body", "body_f")
	assert_eq(m.appearance()["body"], "body_f")
	m.set_appearance("hair_color", "#d8c27a")
	m.set_class("wizard")
	assert_eq(m.appearance()["hair_color"], "#d8c27a", "직업을 바꿔도 외형은 남는다")
	m.set_species("dragonborn")
	assert_eq(m.appearance()["hair_style"], "hair_none")
	assert_eq(m.appearance()["body"], "body_f", "종족을 바꿔도 체형은 남는다")
	var rng := RandomNumberGenerator.new()
	for seed: int in [1, 2, 3, 4, 5, 6, 7, 8]:
		rng.seed = seed
		m.randomize_all(rng)
		m.spec["name"] = {"ko": "시험", "en": "Test"}
		assert_eq(m.errors(), PackedStringArray(), "무작위 설정 %d은 규칙에 맞는다(%s %s)" % [seed, m.spec["species"], m.spec["class"]])


func test_leader_spec_takes_party_slot() -> void:
	var m := Model.new("wizard")
	m.set_species("gnome")
	m.apply_recommended_scores()
	m.set_appearance("hair_style", "hair_twin_buns")
	for sk: String in ["arcana", "history"]:
		m.toggle_skill(sk)
	m.spec["name"] = {"ko": "피나", "en": "Pina"}
	assert_eq(m.errors(), PackedStringArray(), "명세가 규칙에 맞다")
	var b := WorldBuilder.build("forest_ford", {"level": 1, "leader_spec": m.spec})
	for n: Node in b["nodes"]:
		own(n)
	var lead: Node = b["party"][0]
	assert_true(lead.get_meta("leader", false), "만든 캐릭터가 파티 맨 앞")
	assert_eq(lead.class_id, "wizard")
	assert_eq(lead.species_id, "gnome")
	assert_eq(Cutout.look(lead)["hair_portrait"], "twin_buns", "외형이 게임 모습에")
	assert_eq(b["party"].size(), 4, "파티 인원은 그대로")
	var wizards: Array = b["party"].filter(func(c: Node) -> bool: return c.class_id == "wizard")
	assert_eq(wizards.size(), 1, "같은 클래스 자리를 차지(위저드가 둘이 되지 않음)")


## 눈 모양은 인형에도(eye_doll) — 모양마다 머리 부품이 다르고, 눈은 머리 가운데보다 위
func test_doll_eye_styles() -> void:
	var d: Node3D = own(Doll.new())
	var sigs := {}
	for e: Dictionary in Appearance.list("eye_"):
		assert_true(e.has("doll") and e["doll"].has("iris"), "%s: 인형 눈 값" % e["id"])
		var app := Appearance.defaults("human")
		app["eye_style"] = str(e["id"])
		var lk := Cutout.look_for("human", app, "fighter")
		assert_eq(lk["eye_doll"], e["doll"], "모습에 인형 눈")
		d.apply_look(lk)
		var hr := float(d.dims.get("head_r", 6))
		var eyes: Array = d.face.filter(func(f: Dictionary) -> bool: return f["kind"] == "eye")
		assert_eq(eyes.size(), 2, "%s: 눈 두 개" % e["id"])
		assert_true((eyes[0]["at"] as Vector3).y > hr, "눈이 머리 가운데(hr)보다 위")
		var sig := (eyes[0]["sets"]["open"][0] as Array).map(func(q: Array) -> Array: return [q[1], q[2], (q[0].material_override as ShaderMaterial).get_shader_parameter("col")])
		sigs[str(sig)] = true
	assert_eq(sigs.size(), Appearance.list("eye_").size(), "눈 모양마다 인형 눈이 다르다")


## 생성 화면에서 만든 캐릭터는 어떤 직업·종족·체형이든 사람 인형으로 선다(2026-12-23 버그: 체형 body_m을 짐승 몸 종류로 읽어 네발 인형이 됨)
func test_created_character_is_never_a_beast() -> void:
	const ActorView := preload("res://scenes/battle/actor_view.gd")
	const Rig := preload("res://scenes/battle/cutout_rig.gd")
	var was: bool = Rig.pixel
	Rig.pixel = true
	for cid: String in RulesDB.ids("class"):
		for body: String in ["body_m", "body_f"]:
			var spec := Builder.default_spec(cid)
			spec["appearance"] = Appearance.defaults(str(spec["species"]), "", body)
			var c: Node = own(Builder.build(spec)["creature"])
			assert_false(Cutout.is_beast(Cutout.look(c)), "%s %s: 사람형" % [cid, body])
	for sp: String in RulesDB.ids("species"):
		assert_false(Cutout.is_beast(Cutout.look_for(sp, Appearance.defaults(sp), "fighter")), "%s: 사람형" % sp)
	var spec2 := Builder.default_spec("fighter")
	spec2["appearance"] = Appearance.defaults("human")
	var pc: Node = own(Builder.build(spec2)["creature"])
	var g := make_grid(["...", "...", "..."], "earth")
	g.place(pc, Vector2i(1, 1), 1)
	var v: Node3D = own(ActorView.new())
	tree.root.add_child(v)
	v.setup(pc, g)
	assert_eq(str(v._rig.get_script().resource_path), "res://scenes/battle/doll_rig.gd", "게임 화면도 사람 인형")
	Rig.pixel = was
	for id: String in RulesDB.ids("monster"):
		var b := str((RulesDB.get_entry("monster", id).get("art", {}).get("doll", {}) as Dictionary).get("body", ""))
		assert_true(b in ["", "humanoid"] or b in Cutout.BEAST_BODIES, "%s: 아는 몸 종류(%s)" % [id, b])


## 이름 있는 동료는 저마다 정해진 얼굴·차림이고(스폰 id), 같은 사람 몬스터 여럿은 서로 다르게 생겼다(이름이 같으면 늘 같다)
func test_named_people_and_varied_crowds() -> void:
	var seen := {}
	for sid: String in ["torvan", "tis", "isern", "bruna", "leonic", "iren", "sayra", "orso"]:
		var p := Appearance.person(sid)
		assert_true(p.has("hair_style") and p.has("species"), "%s: 정해진 외형" % sid)
		var lk := Cutout.look_for(str(p["species"]), p, "fighter")
		for k: String in p.get("outfit_parts", []):
			if not k.begins_with("-"):
				assert_true(k in lk["outfit"]["parts"], "%s: 전용 부품 %s" % [sid, k])
		var d: Node3D = own(Doll.new())
		d.apply_look(lk)
		seen[lk["key"]] = true
	assert_eq(seen.size(), 8, "여덟 명이 다 다르다")
	assert_eq(Appearance.person("torvan_waiting").get("id"), "person_torvan", "장면용 id는 앞 이름")
	assert_true(Appearance.person("fighter").is_empty(), "이름 없는 생물은 종족 기본")
	var faces := {}
	for k in 12:
		var v := Appearance.varied("commoner_%d" % k)
		assert_eq(v, Appearance.varied("commoner_%d" % k), "같은 이름 = 같은 얼굴")
		faces[str(v)] = true
	assert_true(faces.size() >= 9, "마을 사람 열둘이 거의 다 다르다: %d" % faces.size())


## 치마·로브는 다리를 따라 벌어지고(발이 뚫고 나오지 않게), 서 있을 때는 제 모양이다
func test_cloth_follows_the_legs() -> void:
	var d: Node3D = own(Doll.new())
	d.apply_look(Cutout.look_for("elf", Appearance.defaults("elf"), "wizard"))
	assert_true(d.cloth.size() >= 2, "로브 자락과 끝단이 다리를 따른다")
	var front := func(an: String, u: float) -> float:
		d.pose(an, float(d.anims()[an]["length"]) * u)
		return float((d.cloth[0][0] as ShaderMaterial).get_shader_parameter("cloth_front"))
	var still: float = front.call("idle", 0.0)
	var most := 0.0
	for i in 8:
		most = maxf(most, front.call("walk", i / 8.0))
	assert_true(most > still + 1.5, "걸으면 자락이 앞으로 벌어진다: %.2f → %.2f" % [still, most])


## 없앤 양갈래 땋기: 고를 수 없고, 옛 저장 파일의 인물은 쪽머리가 된다(2026-12-26)
func test_removed_hair_falls_back() -> void:
	var App: GDScript = load("res://scripts/rules/appearance.gd")
	assert_false("hair_twin_braids" in App.hair_style_ids("human"))
	var lk: Dictionary = load("res://scripts/rules/cutout.gd").look_for("human", {"body": "body_f", "hair_style": "hair_twin_braids"}, "")
	assert_eq(lk["hair_style"], "hair_bun")
	assert_false((lk["hair_parts"] as Array).is_empty())

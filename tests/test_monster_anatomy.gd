extends "res://tests/test_case.gd"
## 몬스터 신체 구조(art.doll.anatomy, 2026-12-24): 두개골·발·손·몸 부위·무게가 데이터대로 만들어지는지, 동작·초상이 따라오는지.

const Cutout := preload("res://scripts/rules/cutout.gd")
const Doll := preload("res://scenes/battle/doll_rig.gd")
const Beast := preload("res://scenes/battle/beast_rig.gd")
const Moves := preload("res://scenes/battle/beast_moves.gd")
const Portrait := preload("res://scenes/ui/pixel_portrait.gd")

const FEET := ["bare", "claw", "hoof", "bone", "block", "none", "paw"]
const HANDS := ["claw", "fist", "bone"]
const BODY := ["muscle", "belly", "spines", "mane", "fur", "feathers", "bones", "plates", "blocks", "rocks", "wraith", "wounds", "scales", "loin",
	"ruff", "shag", "bristle", "scutes", "crest", "stripes"]
const WEIGHT := ["light", "heavy", "rigid", "float"]


func _look(e: Dictionary) -> Dictionary:
	var c := Node.new()
	own(c)
	c.set_meta("monster", e)
	c.set_meta("art", e.get("art", {}))
	return Cutout.monster_look(c)


func _rig(lk: Dictionary) -> Node3D:
	var r: Node3D = (Beast if Cutout.is_beast(lk) else Doll).new()
	tree.root.add_child(r)
	own(r)
	r.apply_look(lk)
	return r


func _with_anatomy() -> Array:
	return RulesDB.entries("monster").filter(func(e: Dictionary) -> bool: return e.get("art", {}).get("doll", {}).has("anatomy"))


func test_every_anatomy_value_is_known_and_builds_a_head() -> void:
	var list := _with_anatomy()
	assert_true(list.size() >= 50, "몬스터 대부분이 제 신체 구조를 가진다(%d)" % list.size())
	for e: Dictionary in list:
		var an: Dictionary = e["art"]["doll"]["anatomy"]
		assert_true(str(an.get("feet", "none")) in FEET, "%s 발" % e["id"])
		assert_true(str(an.get("hands", "fist")) in HANDS, "%s 손" % e["id"])
		assert_true(str(an.get("weight", "light")) in WEIGHT, "%s 무게" % e["id"])
		for p: String in an.get("body", []):
			assert_true(p in BODY, "%s 몸 부위 %s" % [e["id"], p])
		var r := _rig(_look(e))
		if str(e["art"]["doll"].get("body", "")) == "ooze":
			assert_true(r.j["body"].find_children("*", "MeshInstance3D", true, false).size() >= 5, "%s 무른 몸" % e["id"])
			continue  # 머리가 따로 없다
		var parts: int = r.j["head"].find_children("*", "MeshInstance3D", true, false).size()
		assert_true(parts >= 5, "%s 머리 부품 %d개(두개골 이름이 틀리면 0)" % [e["id"], parts])
		if not str(e["art"]["doll"].get("body", "")) in ["vortex", "dragon"]:  # 용의 눈은 도트가 아니라 빛나는 부품
			assert_false(r.face.is_empty(), "%s 얼굴 도트(눈)" % e["id"])


## 같은 두개골·같은 몸을 색만 바꿔 쓰는 것은 같은 무리(용 색깔·늑대 무리·정령) 안에서만
func test_kinds_do_not_share_one_body() -> void:
	var by_kind := {}
	for e: Dictionary in _with_anatomy():
		var an: Dictionary = e["art"]["doll"]["anatomy"]
		var key := "%s|%s|%s|%s" % [an.get("skull"), an.get("horns", ""), an.get("body", []), e["art"]["doll"].get("template", "")]
		by_kind[key] = by_kind.get(key, 0) + 1
	assert_true(by_kind.size() >= 38, "서로 다른 몸 %d가지" % by_kind.size())


func test_beast_moves_cover_every_action_and_hit_on_time() -> void:
	assert_eq(Moves.HIT_AT, preload("res://scenes/battle/vfx.gd").SWING_HIT, "맞는 순간은 타격 효과와 같은 때")
	var seen := {}
	for e: Dictionary in RulesDB.entries("monster"):
		var lk := _look(e)
		if not Cutout.is_beast(lk):
			continue
		var r := _rig(lk)
		seen[Moves.style(r)] = true
		for an: String in Moves.META:
			for t: float in [0.0, 0.17, 0.27, 0.5]:
				r.pose(an, t)
			assert_true(r.j["body"].position.is_finite(), "%s %s" % [e["id"], an])
		assert_true(r.has_anim("hit_heavy") and r.has_anim("down_fly"), "%s 비틀·날아감" % e["id"])
	assert_true(seen.size() >= 8, "공격 몸짓 %d가지" % seen.size())


## 접촉 순간 몸이 앞으로 가장 많이 나와 있다(준비 때는 뒤로)
func test_beast_attack_winds_up_then_lunges() -> void:
	var r := _rig(_look(RulesDB.get_entry("monster", "dire_wolf")))
	var z := func(t: float) -> float:
		r.pose("attack", t)
		return r.j["body"].position.z
	var rest: float = z.call(0.0)
	assert_true(z.call(0.17) < rest, "뒤로 웅크림")
	assert_true(z.call(0.27) > rest + 1.0, "맞는 순간 앞으로")


func test_portrait_follows_the_same_skull() -> void:
	var pics := {}
	for id: String in ["gnoll_warrior", "bugbear_warrior", "troll", "ogre", "ghoul", "zombie", "iron_golem", "stone_golem", "earth_elemental", "amber_wraith", "horned_devil", "ice_devil", "stone_giant"]:
		var lk := _look(RulesDB.get_entry("monster", id))
		pics[Portrait.paint(lk, 1).get_data().hex_encode().md5_text()] = id
	assert_eq(pics.size(), 13, "초상이 서로 다르다")


## 눈이 옆에 달린 짐승을 비스듬히 보면 먼 쪽 눈은 숨는다(허공에 떠 보이던 것)
func test_far_eye_hides_on_diagonal() -> void:
	for id: String in ["brown_bear", "wolf", "dire_wolf"]:
		var r := _rig(_look(RulesDB.get_entry("monster", id)))
		for f: int in [0, 4, 5]:
			r.set_facing(f)
			r.pose("idle", 0.0)
			var seen := 0
			for e: Dictionary in r.face:
				if e["kind"] == "eye" and (e["sets"]["open"][0] as Array).any(func(d: Array) -> bool: return (d[0] as Node3D).visible):
					seen += 1
			assert_eq(seen, 2 if f == 0 else 1, "%s 방향 %d 눈" % [id, f])

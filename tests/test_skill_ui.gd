extends "res://tests/test_case.gd"
## 스킬 아이콘·설명·클래스 연출(2026-12-28): 모든 스킬에 저마다의 그림과 설명이 있는가, 연출 데이터가 실제 동작·효과를 가리키는가.

const Icons := preload("res://scenes/ui/action_icons.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const Info := preload("res://scenes/ui/info_card.gd")
const PixelFx := preload("res://scenes/battle/pixel_fx.gd")
const Tools := preload("res://scenes/battle/doll_tools.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")


func _keys() -> Array:
	var out: Array = []
	for sp: Dictionary in RulesDB.entries("spell"):
		if str(sp.get("game_status", "")) == "included":
			out.append("spell:" + str(sp["id"]))
	for a: Dictionary in RulesDB.entries("action") + RulesDB.entries("weapon_action"):
		out.append(str(a["id"]))
	for f: Dictionary in Actions.all_features():
		if not "feature:" + str(f["id"]) in out:
			out.append("feature:" + str(f["id"]))
	return out


func test_every_skill_has_a_picture() -> void:
	for k: String in _keys():
		assert_true(Icons.cell_of(k) >= 0, "그림 없음: " + k + " — tools/art/skill_icons/recipes.txt에 한 줄")
	for f: Dictionary in RulesDB.entries("feat"):
		assert_true(Icons.cell_of("feat:" + str(f["id"])) >= 0, "재주 그림 없음: " + str(f["id"]))
	for o: Dictionary in RulesDB.entries("choice_option"):
		assert_true(Icons.cell_of("option:%s:%s" % [o["group"], o["option"]]) >= 0, "선택지 그림 없음: " + str(o["id"]))


## 같은 조리법 = 같은 그림. 한 묶음(주문·무기 행동) 안에서는 겹치지 않는다.
func test_pictures_are_distinct() -> void:
	var sect := ""
	var seen := {}
	for line: String in FileAccess.get_file_as_string("res://tools/art/skill_icons/recipes.txt").split("\n", false):
		if line.begins_with("["):
			sect = line
			seen = {}
		elif not line.begins_with("#") and sect in ["[spell]", "[wa]", "[feat]", "[option]"]:
			var how := line.substr(line.find(" ") + 1)
			assert_false(seen.has(how), "%s %s = %s" % [sect, line.get_slice(" ", 0), seen.get(how, "")])
			seen[how] = line.get_slice(" ", 0)


func test_every_skill_has_a_card() -> void:
	for k: String in _keys():
		var d := Info.from_action({}, null, k)
		assert_true(str(d.get("title", "")) != "", "이름 없음: " + k)
		assert_true(str(d.get("desc", "")) != "", "설명 없음: " + k)


func test_class_shows() -> void:
	var anims: Dictionary = Cutout.template("medium").get("doll_anims", {})
	assert_false(anims.is_empty())
	for cls: Dictionary in RulesDB.entries("class"):
		var show: Array = cls.get("show", [])
		assert_false(show.is_empty(), "연출 없음: " + str(cls["id"]))
		for b: Dictionary in show:
			assert_true(anims.has(str(b["anim"])), "%s 동작 %s" % [cls["id"], b["anim"]])
			if b.has("tool"):
				assert_true(Tools.BY_ACT.has(str(b["tool"])), str(b["tool"]))
			if str(b.get("weapon", "unarmed")) != "unarmed":  # unarmed = 빈손
				assert_true(RulesDB.has_entry("weapon", str(b["weapon"])), str(b["weapon"]))
			for e: Dictionary in b.get("fx", []):
				assert_false(PixelFx.info(str(e["id"])).is_empty(), "%s 효과 %s" % [cls["id"], e["id"]])
	for a: String in ["sneak", "sneak_idle"]:
		assert_true(anims.has(a), a)

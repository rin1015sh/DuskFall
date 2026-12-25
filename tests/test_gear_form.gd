extends "res://tests/test_case.gd"
## 장비 디자인(2026-12-25 — scripts/rules/gear_design.gd, data/rules/gear_designs.json, 원칙 docs/art/GEAR_DESIGN.md):
## 모든 장비에 제 디자인이 있고, 서로 겹치지 않고(색만 다른 복제 없음), 새로 더한 아이템은 자동 디자인을 받고, 인형이 오류 없이 만든다.

const GearForm := preload("res://scripts/rules/gear_form.gd")
const GearDesign := preload("res://scripts/rules/gear_design.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")
const Doll := preload("res://scenes/battle/doll_rig.gd")

const WORN := ["armor", "shield", "head", "hands", "feet", "cloak"]
const KEY := {"weapon": "weapon", "shield": "offhand", "armor": "armor", "head": "head_look", "hands": "hands_look", "feet": "feet_look", "cloak": "cloak_look"}


func _gear_items() -> Array:
	return RulesDB.entries("item").filter(func(e: Dictionary) -> bool:
		return str(e.get("slot", "")) in ["weapon", "ring", "amulet"] + WORN)


func _shape_key(d: Dictionary) -> String:
	var ks := d.keys().filter(func(k: String) -> bool: return not k in ["c", "finish", "story"])
	ks.sort()
	return ";".join(ks.map(func(k: String) -> String: return "%s=%s" % [k, d[k]]))


func _design(e: Dictionary) -> Dictionary:
	var id := str(e["id"])
	return GearDesign.of(id, Equipment.base_of(id), e, Cutout.item_look(id))


func test_every_gear_has_its_own_design() -> void:
	var seen := {}
	var n := 0
	for e: Dictionary in _gear_items():
		var id := str(e["id"])
		if str(e["slot"]) in KEY:
			assert_false(Cutout.item_look(id).is_empty(), "%s: 모양이 없다(보이는 칸 장비)" % id)
		assert_false(GearDesign.row(id).is_empty(), "%s: 손으로 정한 디자인 줄이 없다(gear_designs.json)" % id)
		var key := "%s|%s|%s" % [e["slot"], Equipment.base_of(id), _shape_key(_design(e))]
		assert_false(seen.has(key), "%s: %s와 모양이 같다(색만 다름)" % [id, seen.get(key, "")])
		seen[key] = id
		n += 1
	assert_true(n > 400, "장비 400개 이상 검사(%d)" % n)


func test_colors_are_in_palette() -> void:
	for e: Dictionary in RulesDB.entries("gear_design"):
		for k: String in e.get("colors", {}):
			var v := str(e["colors"][k])
			assert_true(v.begins_with("#") or RulesDB.has_entry("gear_design", "pal_" + v), "%s: 모르는 색 %s=%s" % [e["id"], k, v])


## 전설은 내력(사람·사건)이 있고, 금색으로 칠하거나 크게 부풀리지 않는다
func test_legendary_has_story_not_gold() -> void:
	var gold := 0
	var n := 0
	for e: Dictionary in _gear_items():
		if str(e.get("rarity", "")) != "legendary":
			continue
		n += 1
		var d := _design(e)
		var st: Dictionary = GearDesign.row(str(e["id"])).get("story", {})
		assert_true(str(st.get("ko", "")) != "" and str(st.get("en", "")) != "", "%s: 전설은 내력 한 줄(story ko·en)" % e["id"])
		var c: Dictionary = d.get("c", {})
		if str(c.get("blade", c.get("main", ""))) in ["gold", "brass"]:
			gold += 1
	assert_true(n > 0 and gold * 4 <= n, "전설 %d개 가운데 바탕이 금색 %d개" % [n, gold])


## 줄이 없는 새 아이템: 등급이 있으면 주제에 맞는 자동 디자인, 이름이 다르면 모양도 갈린다
func test_auto_design_for_new_items() -> void:
	var look := Cutout.item_look("longsword")
	var forms := {}
	for id: String in ["ember_oath_blade", "winter_gate_blade", "hollow_moon_blade", "reed_song_blade"]:
		var e := {"id": id, "name": {"ko": id, "en": id.replace("_", " ")}, "rarity": "rare", "slot": "weapon", "base": "longsword"}
		var d := GearDesign.of(id, "longsword", e, look)
		assert_true(d.size() > 3 and not (d.get("c", {}) as Dictionary).is_empty(), "%s: 자동 디자인" % id)
		forms[_shape_key(d)] = true
	assert_true(forms.size() >= 3, "자동 디자인끼리도 갈린다(%d가지)" % forms.size())
	for slot: String in ["head", "hands", "feet", "cloak", "ring", "amulet"]:
		var e2 := {"id": "test_frost_" + slot, "name": {"ko": "서리", "en": "Frost Thing"}, "rarity": "rare", "slot": slot}
		assert_false(GearDesign.of(str(e2["id"]), "", e2, {"shape": slot}).is_empty(), "%s: 새 장신구·방어구도 자동 디자인" % slot)


func test_theme_and_name_hints() -> void:
	assert_eq(GearForm.theme_of("furnace_greataxe"), "fire")
	assert_eq(GearForm.theme_of("grieving_frost_staff"), "frost")
	assert_eq(GearForm.theme_of("longsword_plus_1"), "steel")
	assert_eq(Cutout.item_look("horned_helm_of_dread")["shape"], "helmet", "투구")
	assert_eq(Cutout.item_look("hood_of_spellweaving")["shape"], "hood")


## 갑옷 계열 이름(초상·소리가 묻는다)
func test_armor_family() -> void:
	var fam := {"padded_armor": "robe", "studded_leather_armor": "leather", "hide_armor": "hide", "breastplate": "medium", "plate_armor": "heavy", "chain_mail": "heavy"}
	for b: String in fam:
		assert_eq(str(Cutout.item_look(b)["form"].get("family", "")), fam[b], "%s 계열" % b)


func test_doll_builds_every_item() -> void:
	var d: Node3D = own(Doll.new())
	for e: Dictionary in _gear_items():
		var slot := str(e["slot"])
		if not KEY.has(slot):
			continue
		var n := 0
		if slot in ["weapon", "shield"]:
			_height(d, str(e["id"]), KEY[slot])
			n = d.j.get("weapon_r", d.j.get("weapon_l")).find_children("*", "MeshInstance3D", true, false).size()
		else:  # photo = 몸과 장비 그물을 무리로 나눈다(아이콘 사진과 같은 길)
			d.apply_look({"template": "medium", "skin": "#c99a7a", "hair": "#4a3222", "extras": [], "bare": true, "photo": true,
				KEY[slot]: Cutout.item_look(str(e["id"])), "key": str(e["id"])})
			n = d.root.find_children("*", "MeshInstance3D", true, false).filter(func(m: Node) -> bool: return m.is_in_group("doll_gear") and not m.is_queued_for_deletion()).size()
		assert_true(n > 0, "%s: 입으면 인형에 보인다" % e["id"])


## 장갑(2026-12-25 — 상자 손바닥이 크고 각졌던 것): 손목이 손가락 뿌리보다 좁고, 인형의 장갑 낀 손은 팔 굵기의 두 배 남짓을 넘지 않는다
func test_gloves_are_hand_shaped() -> void:
	const Glove := preload("res://scenes/battle/gear_glove.gd")
	assert_true(float(Glove.PALM[0][2]) < float(Glove.PALM[3][2]) * 0.8, "손목이 좁다")
	var d: Node3D = own(Doll.new())
	for id: String in ["frostknuckle_wraps", "gauntlets_of_titan_grip", "gloves_of_searing_fists"]:
		d.apply_look({"template": "medium", "skin": "#c99a7a", "hair": "#4a3222", "extras": [], "hands_look": Cutout.item_look(id), "key": "g_" + id})
		var w := 0.0
		for mi: MeshInstance3D in d.j["hand_r"].find_children("*", "MeshInstance3D", true, false):
			if not mi.is_queued_for_deletion() and mi.mesh != null:
				w = maxf(w, mi.mesh.get_aabb().size.x * mi.scale.x)
		assert_true(w > 2.0 and w < float(d._d("arm_r", 2.1)) * 2.8, "%s: 손 너비 %.1f" % [id, w])


## 초상도 갑옷 디자인을 따른다: 갑옷마다 다른 그림, 부품 이름은 모두 초상 그림에 있다, 목걸이가 보인다
func test_portraits_follow_armor_and_amulet() -> void:
	const Ink := preload("res://scenes/ui/portrait/ink.gd")
	const App := preload("res://scripts/rules/appearance.gd")
	Ink.paint(Cutout.look_for("human", App.defaults("human", "", "body_m"), ""), 0, {})
	var seen := {}
	var n := 0
	for e: Dictionary in _gear_items():
		var id := str(e["id"])
		if str(e["slot"]) != "armor":
			continue
		var f: Dictionary = Cutout.item_look(id).get("form", {})
		for q: Array in [["body", "b_"], ["pauldron", "paul_"], ["chest", "chest_"], ["collar", "neck_"]]:
			var v := str(f.get(q[0], ""))
			assert_true(v in ["", "none", "placket"] or Ink.has_part(str(q[1]) + v + "_m") or Ink.has_part("collar_" + v + "_m"), "%s: 초상에 없는 부품 %s %s" % [id, q[0], v])
		var im := Ink.paint(Cutout.look_for("human", App.defaults("human", "", "body_m"), "", {"armor": id}), 0, {})
		seen[Marshalls.raw_to_base64(im.get_data()).md5_text()] = id
		n += 1
	assert_true(seen.size() >= int(n * 0.93), "갑옷 %d벌이 초상 %d가지" % [n, seen.size()])
	var lk := Cutout.look_for("human", App.defaults("human", "", "body_m"), "")
	var bare := Ink.paint(lk, 0, {}).get_data()
	lk["amulet_look"] = GearDesign.amulet_look("rimeshard_amulet")
	assert_false(Ink.paint(lk, 0, {}).get_data() == bare, "목걸이가 초상에 보인다")


## 등급을 크기로 나타내지 않는다: 같은 바탕 무기의 키(위로 뻗은 높이)는 보통 것의 1.35배를 넘지 않는다
func test_weapons_keep_human_scale() -> void:
	var d: Node3D = own(Doll.new())
	var plain := {}
	for e: Dictionary in _gear_items():
		if str(e["slot"]) != "weapon":
			continue
		var b := Equipment.base_of(str(e["id"]))
		if not plain.has(b):
			plain[b] = _height(d, b)
		var h := _height(d, str(e["id"]))
		assert_true(h <= float(plain[b]) * 1.35 + 0.5, "%s: 바탕 %.1f → %.1f" % [e["id"], plain[b], h])


func _height(d: Node3D, item: String, hand := "weapon") -> float:
	d.apply_look({"template": "medium", "skin": "#c99a7a", "hair": "#4a3222", "extras": [], hand: Cutout.item_look(item), "key": "h_" + item})
	var w: Node3D = d.j.get("weapon_r", d.j.get("weapon_l"))
	var lo := INF
	var hi := -INF
	for mi: MeshInstance3D in w.find_children("*", "MeshInstance3D", true, false):
		if mi.mesh == null or mi.is_queued_for_deletion():
			continue
		var t := Doll._rel(w).affine_inverse() * Doll._rel(mi)
		var bb := t * mi.mesh.get_aabb()
		lo = minf(lo, bb.position.y)
		hi = maxf(hi, bb.end.y)
	return hi - lo

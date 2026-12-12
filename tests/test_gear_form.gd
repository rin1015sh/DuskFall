extends "res://tests/test_case.gd"
## 장비 형태(2026-12-12 — scripts/rules/gear_form.gd): 등급이 오를수록 모양 부품이 늘고(색만 바뀌지 않게),
## 보이는 칸 장비는 모두 모양이 있고, 인형이 모든 장비를 오류 없이 만든다.

const GearForm := preload("res://scripts/rules/gear_form.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")
const Doll := preload("res://scenes/battle/doll_rig.gd")

const META := ["trim", "base", "family", "tint", "blade_tint", "rank", "theme", "scale", "accent"]
const VISIBLE := ["weapon", "armor", "shield", "head", "hands", "feet", "cloak"]
## 바탕 머리(cutout_looks head)·옛 값 — PARTS에 없어도 되는 값
const LEGACY := ["single", "double", "pick", "hammer", "maul", "spiked", "flail", "flanged", "leaf", "glaive", "halberd", "cone", "spike", "trident",
	"cross", "wide", "bar", "cup", "none", "ball", "straight", "round"]


func _gear_items() -> Array:
	var out: Array = []
	for e: Dictionary in RulesDB.entries("item"):
		if str(e.get("slot", "")) in VISIBLE:
			out.append(e)
	return out


func _parts(form: Dictionary) -> Array:
	return form.keys().filter(func(k: String) -> bool: return k not in META)


func test_every_visible_item_has_look_and_valid_form() -> void:
	var known := {}
	for part: String in GearForm.PARTS:
		for th: String in GearForm.PARTS[part]:
			for v: String in GearForm.PARTS[part][th]:
				known[v] = true
	var n := 0
	for e: Dictionary in _gear_items():
		var lk := Cutout.item_look(str(e["id"]))
		assert_false(lk.is_empty(), "%s: 모양이 없다(보이는 칸 장비)" % e["id"])
		var form: Dictionary = lk.get("form", {})
		assert_true(form.has("rank") and form.has("theme"), "%s: 형태 사전" % e["id"])
		for k: String in _parts(form):
			assert_true(known.has(str(form[k])) or str(form[k]) in LEGACY, "%s: 모르는 부품 값 %s=%s" % [e["id"], k, form[k]])
		if GearForm.rank_of(str(e.get("rarity", "common"))) >= 1:
			assert_true(_parts(form).size() >= 1, "%s: 고급 이상은 모양 부품이 하나 이상(색만 바꾸지 않는다)" % e["id"])
		n += 1
	assert_true(n > 300, "보이는 장비 300개 이상 검사(%d)" % n)


func test_higher_rarity_more_parts_and_bigger() -> void:
	var by_rank := {}
	for e: Dictionary in _gear_items():
		var rk := GearForm.rank_of(str(e.get("rarity", "common")))
		var form: Dictionary = Cutout.item_look(str(e["id"])).get("form", {})
		if not by_rank.has(rk):
			by_rank[rk] = []
		by_rank[rk].append(_parts(form).size())
	var prev := -1.0
	for rk in range(0, 5):
		if not by_rank.has(rk):
			continue
		var a: Array = by_rank[rk]
		var avg := float(a.reduce(func(s: int, x: int) -> int: return s + x, 0)) / a.size()
		assert_true(avg > prev, "등급 %d 평균 부품 %.2f > 아래 등급 %.2f" % [rk, avg, prev])
		prev = avg
	assert_true(GearForm.SCALE[4] > GearForm.SCALE[2] and GearForm.SCALE[2] > GearForm.SCALE[0], "등급이 오를수록 크다")


func test_same_base_items_differ() -> void:
	# 같은 바탕(장검)의 마법 무기끼리도 모양이 다르다(주제·id 해시)
	var forms := {}
	for e: Dictionary in _gear_items():
		if str(e.get("base", "")) == "longsword" and str(e.get("rarity", "")) in ["rare", "very_rare"]:
			var f: Dictionary = Cutout.item_look(str(e["id"]))["form"]
			var key := JSON.stringify(_parts(f).map(func(k: String) -> String: return k + "=" + str(f[k])))
			forms[key] = true
	assert_true(forms.size() >= 3, "희귀·매우 희귀 장검의 모양 가짓수 %d" % forms.size())


func test_theme_and_name_hints() -> void:
	assert_eq(GearForm.theme_of("furnace_greataxe"), "fire")
	assert_eq(GearForm.theme_of("grieving_frost_staff"), "frost")
	assert_eq(GearForm.theme_of("longsword_plus_1"), "steel")
	var helm: Dictionary = Cutout.item_look("horned_helm_of_dread")
	assert_eq(helm["shape"], "helmet", "이름 낱말로 바탕(투구)")
	assert_eq(helm["form"].get("crest", ""), "horns", "뿔 투구 = 뿔 장식")
	assert_eq(Cutout.item_look("hood_of_spellweaving")["shape"], "hood")
	assert_eq(Cutout.item_look("wildgrowth_hat")["form"].get("crest", ""), "plume", "모자에는 깃털")
	# 손으로 정한 전설 형태(item_looks form)가 덮어쓴다
	assert_eq(Cutout.item_look("titanfeller_greatsword")["form"]["blade"], "cleaver")
	assert_eq(Cutout.item_look("walking_bastion")["form"]["form"], "tower")
	var hero: Dictionary = Cutout.item_look("helm_of_the_old_hero")  # 바탕 없는 머리 장비 + 형태만 적은 항목
	assert_eq(hero["shape"], "helmet", "형태만 적은 항목이 바탕을 가리지 않는다")
	assert_eq(hero["form"].get("visor", ""), "visor")


func test_doll_builds_every_item_and_legendary_is_bigger() -> void:
	var d: Node3D = own(Doll.new())
	var base := {"template": "medium", "skin": "#c99a7a", "hair": "#4a3222", "extras": []}
	var counts := {}
	for e: Dictionary in _gear_items():
		var lk := base.duplicate()
		var key: String = {"weapon": "weapon", "shield": "offhand", "armor": "armor", "head": "head_look", "hands": "hands_look",
			"feet": "feet_look", "cloak": "cloak_look"}[str(e["slot"])]
		lk[key] = Cutout.item_look(str(e["id"]))
		lk["key"] = str(e["id"])
		d.apply_look(lk)
		var nodes := _count(d)
		counts[str(e["id"])] = nodes
		assert_true(nodes > 20, "%s: 인형이 만들어진다" % e["id"])
	# 같은 바탕: 전설 > 보통(부품이 많다)
	assert_true(int(counts["titanfeller_greatsword"]) > int(_plain_count(d, base, "greatsword")) + 6, "전설 대검은 부품이 훨씬 많다")
	assert_true(int(counts["hellforged_plate"]) > int(_plain_count(d, base, "plate_armor", "armor")) + 6, "전설 판금은 부품이 훨씬 많다")


func _plain_count(d: Node3D, base: Dictionary, item: String, key := "weapon") -> int:
	var lk := base.duplicate()
	lk[key] = Cutout.item_look(item)
	lk["key"] = "plain_" + item
	d.apply_look(lk)
	return _count(d)


func _count(n: Node) -> int:
	var c := 0
	for ch in n.get_children():
		if not ch.is_queued_for_deletion():
			c += 1 + _count(ch)
	return c


## 갑옷 계열(2026-12-12): 바탕 갑옷마다 계열, 천·가죽 등급 옷 색, 희귀↑ 무기 날 쇠·테, 판금 몸통은 가죽보다 부위가 많다
func test_armor_family_tint_and_blade_metal() -> void:
	var fam := {"padded_armor": "robe", "studded_leather_armor": "leather", "hide_armor": "hide", "breastplate": "medium", "plate_armor": "heavy", "chain_mail": "heavy"}
	for b: String in fam:
		assert_eq(str(Cutout.item_look(b)["form"].get("family", "")), fam[b], "%s 계열" % b)
	var robe := Cutout.item_look("moonvow_robe")
	assert_true(robe["form"].has("tint") and str(robe["color"]) == str(robe["form"]["tint"]), "등급 로브는 주제 옷 색")
	assert_false(Cutout.item_look("padded_armor")["form"].has("tint"), "보통 갑옷은 재질 색 그대로")
	var rare := Cutout.item_look("deepforged_longsword")
	assert_true(rare["form"].has("blade_tint") and rare["form"].has("trim"), "희귀 무기는 날 쇠·테가 바뀐다")
	assert_false(Cutout.item_look("longsword_plus_1")["form"].has("blade_tint"), "고급 무기는 강철 그대로")
	var d: Node3D = own(Doll.new())
	var base := {"template": "medium", "skin": "#c99a7a", "hair": "#4a3222", "extras": []}
	assert_true(_plain_count(d, base, "plate_armor", "armor") > _plain_count(d, base, "leather_armor", "armor") + 10, "판금 몸통은 흉갑·배 판·어깨·무릎 판으로 나뉜다")
	assert_true(_plain_count(d, base, "sunwarmed_robe", "armor") > _plain_count(d, base, "padded_armor", "armor") + 4, "등급 천 갑옷은 로브 자락·소매가 붙는다")

extends "res://tests/test_case.gd"
## 피해 없는 주문 효과(vfx_spells.gd — 효과·동작 빈 곳 채우기 5단계)

const VS := preload("res://scenes/battle/vfx_spells.gd")
const VFX := preload("res://scenes/battle/vfx.gd")
const PFX := preload("res://scenes/battle/pixel_fx.gd")


## 피해·회복 없는 주문 모두: 모양이 정해지고, 쓰는 그림·바닥 고리 꼬리가 실제로 있다
func test_every_plain_spell_has_look() -> void:
	var n := 0
	var kinds := {}
	for id: String in RulesDB.ids("spell"):
		var sp := RulesDB.get_entry("spell", id)
		var d := VFX.spell_look(sp)
		if not str(d["kind"]) in ["shield", "buff", "hex", "charm"]:
			continue
		n += 1
		var lk := VS.look(sp)
		kinds[lk["kind"]] = true
		assert_true(PFX.has(str(lk["fx"])), "%s: 번쩍 그림 %s" % [id, lk["fx"]])
		assert_true(PFX.has(str(lk["glow"])), "%s: 발밑 빛 %s" % [id, lk["glow"]])
		assert_true(VFX.FLOOR_STYLE.has(str(lk["floor"])), "%s: 바닥 꼬리 %s" % [id, lk["floor"]])
	assert_true(n > 150, "피해 없는 주문 %d개" % n)
	for k: String in ["warp", "cloud", "area", "foe", "ally"]:
		assert_true(kinds.has(k), "모양 " + k)


## 대표 주문: 순간 이동·표면·범위·해로운·학파 색
func test_specific_looks() -> void:
	var get := func(id: String) -> Dictionary: return VS.look(RulesDB.get_entry("spell", id))
	assert_eq(str(get.call("misty_step")["kind"]), "warp")
	assert_eq(str(get.call("web")["kind"]), "cloud")
	assert_eq(str(get.call("web")["floor"]), "thunder")
	assert_eq(str(get.call("entangle")["floor"]), "poison")
	assert_eq(str(get.call("faerie_fire")["kind"]), "area")
	assert_eq(str(get.call("hold_person")["kind"]), "foe")
	assert_eq(str(get.call("hold_person")["fx"]), "charm")
	assert_eq(str(get.call("shield")["fx"]), "shield")
	assert_eq(str(get.call("bless")["fx"]), "charm")
	assert_true(get.call("bless")["tint"] != get.call("shield")["tint"], "학파마다 색이 다르다")
	assert_eq(str(VS.look({"school": "evocation", "fx": {"school": "necromancy"}})["fx"]), "hex", "데이터 fx.school이 학파보다 먼저")

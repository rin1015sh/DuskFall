extends "res://tests/test_case.gd"
## 아이템 동작 효과(2026-12-13): 규칙이 비용을 낸 뒤·효과 전에 화면 신호(on_item_use)를 보내고,
## 효과 모듈(scenes/battle/vfx_items.gd)이 모든 던지는·마시는·바르는 아이템에 색·꼬리·날아가는 그림을 고를 수 있다.

const Combat := preload("res://scripts/rules/combat.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const Consumables := preload("res://scripts/rules/consumables.gd")
const VI := preload("res://scenes/battle/vfx_items.gd")
const VFX := preload("res://scenes/battle/vfx.gd")
const PFX := preload("res://scenes/battle/pixel_fx.gd")

var _got: Array = []


func _grab(ctx: Dictionary) -> void:
	var t: Variant = ctx.get("target")
	_got.append({"ctx": ctx, "hp": t.hp if t is Node else -1})


func _first_heal_potion() -> String:
	for id: String in RulesDB.ids("item"):
		var e := RulesDB.get_entry("item", id)
		if Consumables.drinkable(e) and VI.is_heal(e):
			return id
	return ""


## 마시기: 회복 전에(HP 그대로) 보낸다 — 회복 숫자를 마시는 박자에 맞추게
func test_drink_signal_before_heal() -> void:
	_got = []
	var pid := _first_heal_potion()
	assert_true(pid != "", "회복 물약이 있다")
	var w := make_world(["....", "...."])
	var a := make_creature({"team": "party", "hp_max": 40})
	a.hp = 5
	w["grid"].place(a, Vector2i(1, 0))
	a.reset_turn()
	a.inventory[pid] = 1
	EventBus.on_item_use.connect(_grab)
	var r := Consumables.execute(w, a, "drink", pid, a)
	EventBus.on_item_use.disconnect(_grab)
	assert_true(r.get("ok", false), str(r))
	assert_eq(_got.size(), 1, "신호 한 번")
	assert_eq(str(_got[0]["ctx"]["verb"]), "drink")
	assert_eq(int(_got[0]["hp"]), 5, "회복 전에 보냄")
	assert_true(a.hp > 5, "회복은 됐다")


## 던지기(투척 소모품): 판정 전에 떨어질 칸을 실어 보낸다
func test_throw_gear_signal_before_effect() -> void:
	_got = []
	var w := make_world(["........", "........", "........"])
	var a := make_creature({"team": "party"})
	var b := make_creature({"team": "enemy", "hp_max": 60})
	w["grid"].place(a, Vector2i(0, 1))
	w["grid"].place(b, Vector2i(3, 1))
	a.reset_turn()
	a.inventory["acid_vial"] = 1
	EventBus.on_item_use.connect(_grab)
	var r := Combat.throw_gear(w, a, "acid_vial", Vector2i(3, 1))
	EventBus.on_item_use.disconnect(_grab)
	assert_true(r.get("ok", false), str(r))
	assert_eq(_got.size(), 1, "신호 한 번")
	assert_eq(_got[0]["ctx"]["cell"], Vector2i(3, 1))
	assert_eq(str(_got[0]["ctx"]["verb"]), "throw")
	assert_eq(VI.family(RulesDB.get_entry("item", "acid_vial")), "acid", "산 → 산 꼬리")


## 바르기도 신호를 보낸다
func test_coat_signal() -> void:
	_got = []
	var w := make_world(["...."])
	var a := make_creature({"team": "party"})
	w["grid"].place(a, Vector2i(0, 0))
	a.reset_turn()
	a.inventory["basic_poison"] = 1
	EventBus.on_item_use.connect(_grab)
	var r := Consumables.execute(w, a, "coat", "basic_poison", null)
	EventBus.on_item_use.disconnect(_grab)
	assert_true(r.get("ok", false), str(r))
	assert_eq(_got.size(), 1)
	assert_eq(str(_got[0]["ctx"]["verb"]), "coat")


## 던진 물체 공격은 화면용 그림 키(object_art)를 싣는다 — 화살 그림 대신 통·돌
func test_throw_object_carries_art() -> void:
	var w := make_world(["......", "......"])
	var a := make_creature({"team": "party"})
	var b := make_creature({"team": "enemy", "hp_max": 60})
	w["grid"].place(a, Vector2i(0, 0))
	w["grid"].place(b, Vector2i(2, 0))
	a.reset_turn()
	var r := Combat.throw_object(w, a, b, 2.0, -1, "barrel.intact")
	assert_true(r.get("ok", false), str(r))
	assert_eq(str(r.get("attack", {}).get("object_art", "")), "barrel.intact")
	assert_eq(VI.object_glyph("barrel.intact"), "barrel")


## 모든 쓰는 아이템: 색이 정해지고, 꼬리가 있으면 그 맞음 효과 그림이 있다. 날아가는 그림 4장이 만들어진다.
func test_every_item_has_look() -> void:
	var n := 0
	for id: String in RulesDB.ids("item"):
		var e := RulesDB.get_entry("item", id)
		var u: Dictionary = e.get("use", {})
		if not (Consumables.drinkable(e) or u.has("throw") or u.has("coat") or u.has("spread")):
			continue
		n += 1
		var fam := VI.family(e)
		VI.liquid_color(e)
		if fam != "" and fam != "heal":
			assert_true(PFX.has("hit_" + fam), "%s: 맞음 효과 hit_%s" % [id, fam])
	assert_true(n > 30, "쓰는 아이템 %d개" % n)
	for g: String in VI.GLYPHS:
		var texs := VI.glyph_textures(g, Color.RED)
		assert_eq(texs.size(), 4, g)
	var anims: Dictionary = preload("res://scripts/rules/cutout.gd").template("medium").get("doll_anims", {})
	for anim: String in VI.ANIM_LEN:
		assert_true(anims.has(anim), "인형 동작 " + anim)
		assert_true(absf(float(anims.get(anim, {}).get("length", 0)) - float(VI.ANIM_LEN[anim])) < 0.001, anim + " 길이가 박자표와 같다")

extends "res://tests/test_case.gd"
## 클래스 기능 사용 효과(2026-12-13): Features.use가 스크립트 전(start)·뒤(done)에 화면 신호(on_feature_use)를 보내고,
## 효과 모듈(scenes/battle/vfx_features.gd)이 모든 쓰는 기능에 갈래·효과 그림을 고를 수 있다(새 기능도 glyph만 있으면 자동).

const Builder := preload("res://scripts/rules/character_builder.gd")
const Features := preload("res://scripts/rules/features.gd")
const VF := preload("res://scenes/battle/vfx_features.gd")
const PFX := preload("res://scenes/battle/pixel_fx.gd")

var _got: Array = []
var _hp_at: Array = []


func _grab(ctx: Dictionary) -> void:
	_got.append(ctx)
	_hp_at.append(ctx["creature"].hp)


## 숨 고르기: start는 회복 전(HP 그대로), done은 뒤(ok) — 회복 숫자를 몸짓 박자에 맞추게
func test_start_before_effect_done_after() -> void:
	_got = []
	_hp_at = []
	var w := make_world(["....."])
	var f: Node = own(Builder.build(legacy_spec("fighter", 2))["creature"])
	w["grid"].place(f, Vector2i(0, 0))
	f.reset_turn()
	f.hp = 3
	EventBus.on_feature_use.connect(_grab)
	var r := Features.use(w, f, "second_wind")
	EventBus.on_feature_use.disconnect(_grab)
	assert_true(r.get("ok", false), str(r))
	assert_eq(_got.size(), 2, "start·done 두 번")
	assert_eq(str(_got[0]["phase"]), "start")
	assert_eq(int(_hp_at[0]), 3, "start는 회복 전")
	assert_eq(str(_got[1]["phase"]), "done")
	assert_true(_got[1]["ok"], "done에 성공 여부")
	assert_eq(VF.look(_got[0]["feature"])["theme"], "heal", "숨 고르기 = 회복(데이터 fx)")


## 실패한 기능은 done ok = false(효과를 그리지 않음)
func test_failed_use_reports_not_ok() -> void:
	_got = []
	_hp_at = []
	var w := make_world(["....."])
	var f: Node = own(Builder.build(legacy_spec("fighter", 2))["creature"])
	w["grid"].place(f, Vector2i(0, 0))
	f.reset_turn()
	f.turn["bonus"] = 0
	EventBus.on_feature_use.connect(_grab)
	Features.use(w, f, "second_wind")
	EventBus.on_feature_use.disconnect(_grab)
	assert_true(_got.is_empty() or not _got[-1].get("ok", true), "비용이 없으면 효과 없음")


## 모든 클래스의 쓰는 기능: 갈래가 THEMES에 있고, 그 효과 그림이 있다
func test_every_feature_has_look() -> void:
	var n := 0
	for cid: String in RulesDB.ids("class"):
		for f: Dictionary in _features(RulesDB.get_entry("class", cid)):
			n += 1
			var lk := VF.look(f)
			assert_true(VF.THEMES.has(lk["theme"]), "%s 갈래" % f["id"])
			var fx := str(f.get("fx", {}).get("theme", ""))
			assert_true(fx == "" or VF.THEMES.has(fx), "%s: 데이터 fx.theme %s가 THEMES에" % [f["id"], fx])
			if not f.has("fx") or not f["fx"].has("theme"):
				assert_true(VF.GLYPH_THEME.has(str(f.get("glyph", ""))) or str(f.get("glyph", "")) == "", "%s: 문양 %s의 갈래" % [f["id"], f.get("glyph", "")])
			var name := VF.effect_name(lk["theme"], lk["family"])
			assert_true(PFX.has(name) or name in ["cone"], "%s: 효과 그림 %s" % [f["id"], name])
	assert_true(n > 100, "쓰는 기능 %d개" % n)


static func _features(o: Variant) -> Array:
	var out: Array = []
	if o is Dictionary:
		if o.has("script") and o.has("id") and str(o.get("kind", "")) in ["action", "bonus_action", "free"]:
			out.append(o)
		for v: Variant in o.values():
			out.append_array(_features(v))
	elif o is Array:
		for v: Variant in o:
			out.append_array(_features(v))
	return out

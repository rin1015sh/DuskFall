extends "res://tests/test_case.gd"
## 상태 이상 고리 효과(2026-12-13 — 효과·동작 빈 곳 채우기 4단계): 모든 상태가 고리 효과·몸 색·일부러 없음(QUIET) 중 하나에 든다.
## 새 상태를 더하면 여기서 걸린다 — scenes/battle/vfx_status.gd 표에 넣거나 QUIET에 이유와 함께.

const VS := preload("res://scenes/battle/vfx_status.gd")
const PFX := preload("res://scenes/battle/pixel_fx.gd")


func test_every_condition_has_fx_or_is_quiet() -> void:
	var n := 0
	var shown := 0
	for id: String in RulesDB.ids("condition"):
		n += 1
		var pair := VS.fx_for(id)
		if not pair.is_empty():
			shown += 1
			assert_true(PFX.has(str(pair[0])), "%s → 그림 %s" % [id, pair[0]])
			if pair[1]:
				assert_eq(PFX.info(str(pair[0])).get("span", []).size(), 2, "%s: 머리 위 효과에 span" % id)
		else:
			assert_true(VS.is_quiet(id) or VS.TINT.has(id), "상태 %s: 고리 효과·몸 색·QUIET 중 하나" % id)
	assert_true(n >= 200, "상태 %d개" % n)
	assert_true(shown >= 150, "고리 효과 있는 상태 %d개" % shown)


## 속박은 거미줄, 덩굴 속박은 덩굴, 원소 강화는 그 원소 빛
func test_specific_looks() -> void:
	assert_eq(str(VS.fx_for("restrained")[0]), "st_bind")
	assert_eq(str(VS.fx_for("ensnared")[0]), "st_vines")
	assert_eq(str(VS.fx_for("elemental_edge_fire")[0]), "st_glow_fire")
	assert_eq(str(VS.fx_for("searing_smite_ready")[0]), "st_glow_fire")
	assert_true(VS.fx_for("coat_basic_poison").is_empty() and VS.is_quiet("coat_basic_poison"))


## 몸 색: 얼어붙음은 푸르게, 아무 상태 없으면 흰색
func test_body_tint() -> void:
	var c := make_creature({})
	assert_eq(VS.body_tint(c), Color.WHITE)
	c.apply_condition("frozen", 2)
	var t := VS.body_tint(c)
	assert_true(t.b > t.r, "얼음은 푸르게")

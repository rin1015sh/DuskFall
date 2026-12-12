extends "res://tests/test_case.gd"
## 떠오르는 흰 글자(2026-12-12): 빗나감·대실패·치명타·내성 성공/실패, 상태 걸림 = 흰 이름, 풀림 = 흰 이름 + 취소선.

const Words := preload("res://scenes/battle/vfx_words.gd")
const Vfx := preload("res://scenes/battle/vfx.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")


func test_attack_words() -> void:
	assert_eq(Words.attack_word({"hit": false, "natural": 7}), [Words.word("miss"), false])
	assert_eq(Words.attack_word({"hit": false, "natural": 1}), [Words.word("fumble"), false], "주사위 1 = 대실패")
	assert_eq(Words.attack_word({"hit": true, "crit": true, "natural": 20}), [Words.word("crit"), true], "치명타는 크게")
	assert_eq(Words.attack_word({"hit": true, "natural": 15}), [], "보통 맞음은 피해 숫자만")


func test_save_words() -> void:
	assert_eq(Words.save_word({"phase": "before", "ability": "dex"}), "", "굴리기 전 신호는 무시")
	var ok := Words.save_word({"phase": "after", "ability": "dex", "success": true})
	var bad := Words.save_word({"phase": "after", "ability": "wis", "success": false})
	assert_true(ok.contains(UiText.ability_name("dex")) and ok != bad, ok)
	assert_true(bad.contains(UiText.ability_name("wis")), bad)
	for k: String in Words.WORDS:
		assert_true(Words.WORDS[k].has("ko") and Words.WORDS[k].has("en"), k + ": 두 언어")


func test_strike_animates_left_to_right() -> void:
	assert_eq(Words.strike_progress(0.0), 0.0, "처음엔 글자만")
	assert_eq(Words.strike_progress(Words.STRIKE_AT), 0.0)
	var mid := Words.strike_progress(Words.STRIKE_AT + Words.STRIKE_DUR * 0.5)
	assert_true(mid > 0.0 and mid < 1.0, "그어지는 중 %s" % mid)
	assert_eq(Words.strike_progress(Words.STRIKE_AT + Words.STRIKE_DUR), 1.0, "다 그어짐")
	assert_true(Words.strike_color(1.0).v < Words.WHITE.v, "그은 뒤 살짝 바램")
	assert_true(Words.STRIKE_AT + Words.STRIKE_DUR < Words.STRIKE_LIFE * 0.5, "사라지기 전에 다 긋는다")


## vfx가 신호를 받아 흰 글자를 만든다(상태 걸림·풀림 취소선·내성·빗나감)
func test_vfx_white_words() -> void:
	var gs := GDScript.new()
	gs.source_code = "extends Node\nvar views := {}\nvar world := {}\n"
	gs.reload()
	var sc: Node = own(gs.new())
	var v: Node2D = own(Vfx.new())
	v.scene = sc
	v._born_ms = -100000
	var c := make_creature({"team": "party", "hp_max": 20})
	var view: Node3D = own(Node3D.new())
	tree.root.add_child(view)
	sc.views[c] = view
	var cid := "winded"  # 상태 고리 효과(카메라 필요)가 없는 것
	c.apply_condition(cid, 10, c)
	v._on_cond_on(c, cid)
	c.remove_condition(cid)
	v._on_cond_off(c, cid)
	v._on_save({"phase": "after", "creature": c, "ability": "con", "success": false})
	var name := UiText.name_of(RulesDB.get_entry("condition", cid)["name"])
	var texts: Array = v._fx.filter(func(f: Dictionary) -> bool: return f["type"] == "text")
	assert_eq(texts.size(), 3, str(texts))
	assert_eq(texts[0]["text"], name)
	assert_false(texts[0]["strike"], "걸림은 취소선 없음")
	assert_eq(texts[1]["text"], name)
	assert_true(texts[1]["strike"], "풀림은 취소선")
	assert_eq(texts[2]["text"], Words.save_word({"phase": "after", "ability": "con", "success": false}))
	for f: Dictionary in texts:
		assert_eq(f["col"], Words.WHITE, "흰 글자")
	tree.root.remove_child(view)

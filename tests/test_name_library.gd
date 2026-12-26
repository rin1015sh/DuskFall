extends "res://tests/region_case.gd"
## 이름의 서고(2026-12-26): 끝난 이름책 · 도서관 규칙 셋째 줄 · 몰래 연 이름병 · 이름을 받을지 말지.

const MAP := "name_library"
const VAULT := Vector2i(12, 9)


func test_the_ended_book_voids_every_loan() -> void:
	var w := built(MAP)
	assert_true(w["grid"].blocks_movement(VAULT), "이름장은 잠겨 있다")
	talk(w, "nl_sissera", "nl_sissera", ["audit", "error"])
	var s := talk(w, "nl_sissera", "nl_sissera", [])
	assert_false(_can(s, "void"), "증거가 있어야 한다")
	w["dialogue_tags"]["nl_clause"] = true
	w["dialogue_tags"]["read_book_of_names"] = true
	talk(w, "nl_belic", "nl_belic", ["due", "then", "void", "auditor"])
	talk(w, "nl_sissera", "nl_sissera", ["void", "void2"])
	assert_true(flag(w, "nl_void") and has(w, "hellforged_plate"))
	assert_true(who(w, "nl_belic") == null, "채권관은 소환됐다")
	assert_true(pull(w, "nl_vault_bar")["ok"] and not w["grid"].blocks_movement(VAULT), "빗장을 당기면 열린다")
	assert_false(reload(w)["grid"].blocks_movement(VAULT), "불러와도 열려 있다")


func test_the_librarian_has_one_rule_about_books() -> void:
	var w := built(MAP)
	var s := talk(w, "nl_golem", "nl_golem", ["what", "names"])
	assert_false(_can(s, "margin"))
	w["dialogue_tags"]["nl_margin"] = true
	talk(w, "nl_golem", "nl_golem", ["margin", "evict"])
	assert_true(flag(w, "nl_evicted") and who(w, "nl_belic") == null)
	talk(w, "nl_golem", "nl_golem", [])
	assert_true(has(w, "spell_scroll_heroes_feast"), "책갈피")


func test_the_names_go_home_and_one_waits_to_be_asked() -> void:
	var w := built(MAP)
	talk(w, "nl_marthe", "nl_marthe", ["name", "son", "promise"])
	assert_false(pull(w, "nl_vault_bar")["ok"], "벨리크가 보고 있다")
	assert_true(pull(w, "nl_jars")["ok"] and flag(w, "nl_names_free"))
	assert_true(who(w, "nl_marthe") == null and who(w, "nl_marthe_named") != null)
	talk(w, "nl_marthe", "nl_marthe_named", ["called", "go"])
	assert_true(quest(w, "sq_name_loans")["done"], "몰래 열어도 끝난다")
	talk(w, "nl_cornel", "nl_cornel", ["take"])
	assert_true(flag(w, "nl_cornel_named") and quest(w, "sq_two_blanks")["done"])
	talk(w, "nl_belic", "nl_belic", ["flee"])
	assert_true(flag(w, "nl_evicted"), "감사관이 무서워 달아난다")


func test_a_loan_can_be_paid_back_before_it_is_due() -> void:
	var w := built(MAP, {"nl_belic_met": true})
	talk(w, "nl_belic", "nl_belic", ["loan", "sign"])
	var had := int(w["party"][0].inventory["gold"])
	assert_true(had >= 500)
	talk(w, "nl_belic", "nl_belic", ["repay"])
	assert_eq(int(w["party"][0].inventory.get("gold", 0)), had - 500)
	assert_false(_can(talk(w, "nl_belic", "nl_belic", []), "repay"), "한 번만")


func _can(s: RefCounted, to: String) -> bool:
	return s.options().any(func(o: Dictionary) -> bool: return str(o.get("goto", "")) == to)

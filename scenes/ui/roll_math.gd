extends VBoxContainer
## 판정 창의 셈(2026-12-26): 주사위 눈 + 능력치 + 숙련 + 도움 = 합계, 그리고 넘어야 할 난이도를 조각으로 크게 보여 준다.
##   5판을 모르는 사람이 '왜 이 숫자인가'를 보고 알게 — 감방 첫 판정부터 늘 같은 모양.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")


## 굴리기 전에는 res = {}(주사위 자리에 d20)
static func make(c: Node, ability: String, skill: String, dc: int, bonus: int, res: Dictionary) -> Control:
	var v: VBoxContainer = load("res://scenes/ui/roll_math.gd").new()
	v.add_theme_constant_override("separation", 6)
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 6)
	v.add_child(row)
	row.add_child(_piece("d20" if res.is_empty() else str(int(res["natural"])), UiText.t("roll_die"), S.GOLD))
	for p: Array in parts(c, ability, skill, int(res["bonus"]) if not res.is_empty() else bonus):
		row.add_child(_piece("%+d" % int(p[1]), p[0], S.TEXT))
	if not res.is_empty():
		var rest := int(res["total"]) - int(res["natural"]) - int(res["bonus"])
		if rest != 0:
			row.add_child(_piece("%+d" % rest, UiText.t("roll_extra"), S.TEXT))
		row.add_child(_piece("= %d" % int(res["total"]), UiText.t("roll_total"), S.HP_ALLY.lightened(0.3) if res["success"] else S.HP.lightened(0.3)))
	row.add_child(_piece(str(dc), UiText.t("roll_need"), S.BRONZE))
	return v


## [[이름, 값]…]: 능력 수정치는 0이어도 보인다(여기서 배우는 것이니까). 나머지는 있을 때만
static func parts(c: Node, ability: String, skill: String, bonus: int) -> Array:
	var mod: int = c.ability_mod(ability)
	var out: Array = [[UiText.ability_name(ability), mod]]
	var prof := int(c.skill_bonuses.get(skill, 0))
	if prof != 0:
		out.append([UiText.t("roll_prof"), prof])
	if bonus - mod - prof != 0:
		out.append([UiText.t("roll_extra"), bonus - mod - prof])
	return out


static func _piece(num: String, word: String, col: Color) -> Control:
	var b := VBoxContainer.new()
	b.custom_minimum_size = Vector2(52, 0)
	b.add_theme_constant_override("separation", -2)
	var n := S.title(num, 24)
	n.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	n.add_theme_color_override("font_color", col)
	b.add_child(n)
	var l := Label.new()
	l.text = word
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_font_size_override("font_size", 12)
	l.add_theme_color_override("font_color", S.TEXT_DIM)
	b.add_child(l)
	return b

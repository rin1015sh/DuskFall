extends RefCounted
## 스킬 아이콘 줄 — 누르면 설명 카드(info_card.gd). 캐릭터 생성처럼 아직 생물이 없는 화면에서도 쓴다(world {}·c null).

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const ActionIcons := preload("res://scenes/ui/action_icons.gd")
const InfoCard := preload("res://scenes/ui/info_card.gd")


## keys = 행동 키("spell:bless", "feature:rage") 목록. 이름표를 달면(named) 아이콘 옆에 이름을 쓴다.
static func row(host: Control, keys: Array, named := false, px := 34.0) -> HFlowContainer:
	var flow := HFlowContainer.new()
	flow.add_theme_constant_override("h_separation", 8 if named else 3)
	flow.add_theme_constant_override("v_separation", 3)
	for key: String in keys:
		var ic: Control = ActionIcons.new()
		ic.kind = key
		ic.custom_minimum_size = Vector2(px, px)
		var nm := name_of(key)
		if not named:
			ic.tooltip_text = nm
			InfoCard.clickable(ic, host, {}, null, key)
			flow.add_child(ic)
			continue
		var chip := HBoxContainer.new()
		chip.add_theme_constant_override("separation", 5)
		ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
		chip.add_child(ic)
		var l := Label.new()
		l.text = nm
		l.add_theme_font_size_override("font_size", 13)
		l.add_theme_color_override("font_color", S.TEXT)
		chip.add_child(l)
		InfoCard.clickable(chip, host, {}, null, key)
		flow.add_child(chip)
	return flow


static func name_of(key: String) -> String:
	return str(InfoCard.from_action({}, null, key).get("title", key))


## 직업·종족 데이터에서 lv레벨까지 얻는 기능의 키
static func feature_keys(e: Dictionary, lv := 1) -> Array:
	var out: Array = []
	for f: Dictionary in e.get("features", []):
		if int(f.get("level", 1)) <= lv:
			out.append("feature:" + str(f["id"]))
	return out

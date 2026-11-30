extends PanelContainer
## 조사 창(BG3 Examine, 2026-11-30 — 판정 없이 전부): 이름·레벨·종류·크기, HP·AC·속도·이니셔티브, 능력치(수정치·내성, 숙련 표시),
## 저항·면역·취약·상태 면역, 지금 상태(남은 턴), 감각, 공격(명중·피해), 특성. 내용은 Actions.examine_info(규칙 쪽)가 모은다. 닫기 ×·Esc.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Actions := preload("res://scripts/rules/actions.gd")

var creature: Node


func _ready() -> void:
	add_theme_stylebox_override("panel", S.panel(16, S.BRONZE, S.BG_DEEP, 2))
	anchor_left = 0.5
	anchor_right = 0.5
	anchor_top = 0.5
	anchor_bottom = 0.5
	offset_left = -280
	offset_right = 280
	offset_top = -280
	offset_bottom = -270
	mouse_filter = Control.MOUSE_FILTER_STOP
	visible = false


func close() -> void:
	visible = false


func show_for(c: Node) -> void:
	creature = c
	for ch in get_children():
		ch.queue_free()
	visible = true
	var info := Actions.examine_info(c)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	add_child(v)
	var head := HBoxContainer.new()
	var t := S.title("%s  %s" % [info["name"], UiText.t("level_short") % int(info["level"])], 20)
	t.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(t)
	var x := Button.new()
	x.text = "×"
	x.flat = true
	x.pressed.connect(close)
	head.add_child(x)
	v.add_child(head)
	v.add_child(_dim("%s · %s" % [UiText.t("ctype_" + str(info["type"])) if UiText.TEXT.has("ctype_" + str(info["type"])) else str(info["type"]),
		UiText.t("size_" + str(info["size"])) if UiText.TEXT.has("size_" + str(info["size"])) else str(info["size"])]))
	# 핵심 수치
	var core := HBoxContainer.new()
	core.add_theme_constant_override("separation", 18)
	core.add_child(_stat(UiText.t("ex_hp"), "%d/%d%s" % [int(info["hp"]), int(info["hp_max"]), " +%d" % int(info["temp_hp"]) if int(info["temp_hp"]) > 0 else ""]))
	core.add_child(_stat(UiText.t("ex_ac"), str(info["ac"])))
	core.add_child(_stat(UiText.t("ex_speed"), "%d" % int(info["speed"])))
	core.add_child(_stat(UiText.t("ex_init"), "%+d" % int(info["initiative"])))
	core.add_child(_stat(UiText.t("ex_prof"), "+%d" % int(info["proficiency"])))
	v.add_child(core)
	# 능력치
	var ab := GridContainer.new()
	ab.columns = 6
	ab.add_theme_constant_override("h_separation", 14)
	for k: String in ["str", "dex", "con", "int", "wis", "cha"]:
		var a: Dictionary = info["abilities"][k]
		var box := VBoxContainer.new()
		var n := Label.new()
		n.text = UiText.name_of(UiText.ABILITY_NAMES[k])
		n.add_theme_color_override("font_color", S.GOLD_SOFT)
		n.add_theme_font_size_override("font_size", 12)
		box.add_child(n)
		var sc := Label.new()
		sc.text = "%d (%+d)" % [int(a["score"]), int(a["mod"])]
		box.add_child(sc)
		var sv := Label.new()
		sv.text = "%s %+d%s" % [UiText.t("ex_save"), int(a["save"]), " ●" if a["prof"] else ""]
		sv.add_theme_font_size_override("font_size", 11)
		sv.add_theme_color_override("font_color", S.TEXT if a["prof"] else S.TEXT_DIM)
		box.add_child(sv)
		ab.add_child(box)
	v.add_child(ab)
	v.add_child(HSeparator.new())
	# 저항·면역·취약·상태 면역
	_row(v, UiText.t("ex_resist"), _dmg_list(info["resistances"]))
	_row(v, UiText.t("ex_immune"), _dmg_list(info["immunities"]))
	_row(v, UiText.t("ex_vuln"), _dmg_list(info["vulnerabilities"]))
	_row(v, UiText.t("ex_cond_immune"), ", ".join((info["condition_immunities"] as Array).map(func(cid: String) -> String:
		return UiText.name_of(RulesDB.get_entry("condition", cid).get("name", {"ko": cid, "en": cid})))))
	var conds: Array = []
	for cd: Dictionary in info["conditions"]:
		conds.append("%s%s" % [UiText.name_of(cd["name"]), "" if int(cd["turns"]) < 0 else " (%d)" % int(cd["turns"])])
	_row(v, UiText.t("ex_conditions"), ", ".join(conds))
	var sense: Array = []
	if int(info["darkvision"]) > 0:
		sense.append(UiText.t("ex_darkvision") % int(info["darkvision"]))
	for sn: Variant in info["senses"]:
		if str(sn) != "darkvision":  # 암시야는 위에서 칸 수로
			sense.append(str(sn))
	_row(v, UiText.t("ex_senses"), ", ".join(sense))
	# 공격
	if not (info["attacks"] as Array).is_empty():
		v.add_child(HSeparator.new())
		for a: Dictionary in info["attacks"]:
			var parts: Array = []
			for d: Dictionary in a["damage"]:
				parts.append("%s %s" % [d["dice"], UiText.damage_name(str(d["type"]))])
			_row(v, UiText.name_of(a["name"]), "%s %+d · %s" % [UiText.t("ex_to_hit"), int(a["bonus"]), " + ".join(parts)])
	# 특성
	if not (info["features"] as Array).is_empty():
		v.add_child(HSeparator.new())
		var names: Array = (info["features"] as Array).map(func(f: Dictionary) -> String: return UiText.name_of(f["name"]))
		var fl := _dim(" · ".join(names))
		fl.autowrap_mode = TextServer.AUTOWRAP_WORD
		fl.custom_minimum_size = Vector2(520, 0)
		v.add_child(fl)


func _dmg_list(types: Array) -> String:
	return ", ".join(types.map(func(dt: String) -> String: return UiText.damage_name(dt)))


func _row(v: VBoxContainer, label: String, value: String) -> void:
	var h := HBoxContainer.new()
	var l := Label.new()
	l.text = label
	l.custom_minimum_size = Vector2(110, 0)
	l.add_theme_color_override("font_color", S.GOLD_SOFT)
	l.add_theme_font_size_override("font_size", 13)
	h.add_child(l)
	var r := Label.new()
	r.text = value if value != "" else UiText.t("none")
	r.add_theme_font_size_override("font_size", 13)
	r.add_theme_color_override("font_color", S.TEXT if value != "" else S.TEXT_DIM)
	r.autowrap_mode = TextServer.AUTOWRAP_WORD
	r.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(r)
	v.add_child(h)


func _stat(label: String, value: String) -> Control:
	var b := VBoxContainer.new()
	var l := Label.new()
	l.text = label
	l.add_theme_font_size_override("font_size", 12)
	l.add_theme_color_override("font_color", S.GOLD_SOFT)
	b.add_child(l)
	var n := S.title(value, 20)
	b.add_child(n)
	return b


func _dim(text: String) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", 12)
	l.add_theme_color_override("font_color", S.TEXT_DIM)
	return l

extends RefCounted
## 장비 조건부 효과 글(2026-12-25, item_effect_text.gd가 부른다): 데이터의 text 줄 그대로 + 값만 보면 되는 키(reduce·damage_bonus·weapon·light·actions·requires_training)는 저절로.

const UiText := preload("res://scenes/ui/ui_text.gd")


static func _t(ko: String, en: String) -> String:
	return ko if UiText.lang == "ko" else en


static func _types(l: Variant) -> String:
	if l is String:
		return _t("모든", "all")
	if l.size() == 3 and "slashing" in l and "piercing" in l:
		return _t("베기·관통·타격", "physical")
	return _t("·", "/").join((l as Array).map(func(d: String) -> String: return UiText.damage_name(d)))


static func lines(eq: Dictionary) -> Array:
	var out: Array = []
	for r: Dictionary in eq.get("reduce", []):
		if not r.has("when"):
			out.append(_t("받는 %s 피해 −%d", "%s damage taken −%d") % [_types(r["types"]), int(r["amount"])])
	for b: Dictionary in eq.get("damage_bonus", []):
		if not b.has("when"):
			var what: String = _t("소마법", "Cantrip") if b.get("cantrip", false) else _types(b["types"])
			out.append(_t("내가 주는 %s 피해 +%s", "%s damage you deal +%s") % [what, amount(str(b["amount"]))])
	for row: Array in [["finesse", "기교 무기", "Finesse"], ["returns", "던지면 손으로 돌아온다", "Returns to your hand when thrown"],
			["spell_ability", "근접 공격에 주문 능력 수정치를 쓴다(더 높으면)", "Uses your spellcasting modifier for attacks if higher"],
			["double_mod", "능력 수정치를 피해에 두 번 더한다", "Adds your ability modifier to damage twice"],
			["reroll_low", "피해 주사위 1·2는 다시 굴린다", "Reroll 1s and 2s on damage dice"], ["object_crit", "물체를 치면 늘 치명타", "Always critically hits objects"]]:
		if eq.get("weapon", {}).get(row[0], false):
			out.append(_t(str(row[1]), str(row[2])))
	var w: Dictionary = eq.get("weapon", {})
	if w.has("ignore_resistance"):
		out.append(_t("%s 저항을 무시한다", "Ignores %s resistance") % _types(w["ignore_resistance"]))
	if w.has("add_mod"):
		out.append(_t("피해에 %s 수정치를 더한다", "Adds your %s modifier to damage") % UiText.ability_name(str(w["add_mod"])))
	if w.has("damage_type"):
		out.append(_t("무기 피해가 %s 피해로 바뀐다", "Weapon damage becomes %s") % UiText.damage_name(str(w["damage_type"])))
	if w.has("object_damage"):
		out.append(_t("물체에 피해 +%s", "+%s damage to objects") % str(w["object_damage"]))
	if eq.has("light"):
		out.append(_t("둘레 %d칸을 밝힌다", "Sheds light for %d tiles") % int(eq["light"]["bright"]))
	for l: Dictionary in eq.get("text", []):
		out.append(_t(str(l["ko"]), str(l["en"])))
	for a: String in eq.get("actions", []):
		var wa := RulesDB.get_entry("weapon_action", a)
		var rest := _t(" (긴 휴식마다)", " (per long rest)") if str(wa.get("recharge", "short")) == "long" else _t(" (짧은 휴식마다)", " (per short rest)")
		out.append(_t("행동 — ", "Action — ") + "%s: %s%s" % [UiText.name_of(wa["name"]), UiText.name_of(wa["desc"]), "" if wa.get("unlimited", false) else rest])
	if eq.has("requires_training"):
		out.append(_t("%s 숙련이 없으면 벌칙", "Penalised without %s armour proficiency") % {"light": _t("경갑", "light"), "medium": _t("평갑", "medium"), "heavy": _t("중갑", "heavy")}[eq["requires_training"]])
	return out


static func amount(s: String) -> String:
	if s == "@prof":
		return _t("숙련 보너스", "proficiency bonus")
	return UiText.ability_name(s.trim_prefix("@")) + _t(" 수정치", " modifier") if s.begins_with("@") else s

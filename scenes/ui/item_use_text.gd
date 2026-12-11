extends RefCounted
## 쓰는 아이템 효과 글(2026-12-11 — 감사 P1: 소모품 카드에 효과가 없고 개발 메모가 보였다).
## 물약·영약(effects + duration)·던지기(use.throw)·특수 화살(use.arrow)·바르는 독(use.coat)·뿌리기(use.spread)·두루마리(spell)·보급품(camp_supplies).
## item_effect_text.lines()가 착용 효과 뒤에 붙인다 — 카드·툴팁 공용. 화면 글은 한·영 둘 다.

const UiText := preload("res://scenes/ui/ui_text.gd")


static func _t(ko: String, en: String) -> String:
	return ko if UiText.lang == "ko" else en


static func lines(e: Dictionary, Fx: Variant) -> Array:
	var out: Array = []
	if not e.get("effects", []).is_empty():
		var how := _t("마시기(보너스 행동)", "Drink (bonus action)") if str(e.get("drink_cost", "")) == "bonus_action" else _t("마시기", "Drink")
		out.append(how + ": " + ", ".join(_effects(e["effects"], Fx).filter(func(s: String) -> bool: return s != "")) + _duration(e.get("duration")))
	var use: Dictionary = e.get("use", {})
	if use.has("throw"):
		out.append(_t("던지기: ", "Throw: ") + _area(use["throw"], Fx))
	if use.has("arrow"):
		var a: Dictionary = use["arrow"]
		var parts: Array = []
		for h: Dictionary in a.get("hit", []):
			parts.append(_t("명중하면 집중이 끊긴다", "breaks concentration on hit") if str(h.get("type", "")) == "break_concentration" else Fx._hit(h))
		if a.has("slaying"):
			parts.append(_t("%s에게 치명타 피해", "deals critical damage to %s") % ", ".join((a["slaying"] as Array).map(func(t: String) -> String: return UiText.creature_type_name(t))))
		if a.has("area"):
			parts.append(_area(a["area"], Fx))
		if a.get("splash", {}).get("behind", false):
			parts.append(_t("대상 뒤 한 줄로 꿰뚫는다", "pierces through to the target behind"))
		elif a.has("splash"):
			parts.append(_t("맞으면 %d칸 안 적 %d명에게 튄다", "splits to %d enemies within %d tiles") % ([int(a["splash"]["range"]), int(a["splash"]["count"])]
				if UiText.lang == "ko" else [int(a["splash"]["count"]), int(a["splash"]["range"])]))
		out.append(_t("화살: ", "Arrow: ") + "; ".join(parts.filter(func(s: String) -> bool: return s != "")))
	if use.has("coat"):
		out.append(_t("무기에 바르기(보너스 행동): 명중하면 %s, %d턴", "Coat weapon (bonus action): applies %s on hit, %d turns") % [
			Fx._entry_name("condition", str(use["coat"]["condition"])), int(use["coat"].get("turns", 10))])
	if use.has("spread"):
		out.append(_t("뿌리기: %s(반경 %d칸)", "Scatter: %s (radius %d)") % [UiText.name_of(RulesDB.get_entry("surface", str(use["spread"]["surface"])).get("name", {})), int(use["spread"].get("size", 1))])
	if e.has("spell"):
		var sp := RulesDB.get_entry("spell", str(e["spell"]))
		out.append(_t("읽기: %s(%d레벨) — 누구나, 읽는 사람의 DC·명중으로", "Read: %s (level %d) — anyone, uses the reader's DC and attack") % [
			Fx._entry_name("spell", str(e["spell"])), int(sp.get("level", 0))])
	if int(e.get("camp_supplies", 0)) > 0:
		out.append(_t("야영 보급품 %d", "Camp supplies %d") % int(e["camp_supplies"]))
	return out


static func _effects(list: Array, Fx: Variant) -> Array:
	var out: Array = []
	for f: Dictionary in list:
		match str(f.get("type", "")):
			"heal":
				out.append(_t("체력 %s 회복", "regain %s HP") % str(f["dice"]))
			"temp_hp":
				out.append(_t("임시 체력 %s", "%s temporary HP") % str(f["dice"]))
			"apply_condition":
				out.append(Fx._entry_name("condition", str(f["id"])))
			"remove_condition":
				out.append(_t("%s 풀기", "removes %s") % ", ".join((f.get("ids", [f.get("id", "")]) as Array).map(func(i: String) -> String: return Fx._entry_name("condition", i))))
			"grant_action":
				out.append(_t("행동 +1(공격 하나·질주·이탈·숨기)", "+1 action (one attack, dash, disengage, hide)"))
			"modify":
				match str(f.get("stat", "")):
					"ac":
						out.append(UiText.t("tip_ac") % int(f.get("add", 0)))
					"ability_min":
						out.append(_t("%s %d로", "%s becomes %d") % [UiText.ability_name(str(f["ability"])), int(f["value"])])
					"fall_damage":
						out.append(_t("낙하 피해 없음", "no falling damage"))
					_:
						out.append(Fx._modifier(f))
			"advantage":
				out.append(Fx._modifier(f))
	return out


static func _duration(d: Variant) -> String:
	if d is Dictionary and d.has("turns"):
		return _t(" (%d턴)", " (%d turns)") % int(d["turns"])
	if str(d) == "until_long_rest":
		return _t(" (긴 휴식까지)", " (until long rest)")
	return ""


## 범위 효과(던지기·화살 범위): 반경, 내성, 실패 효과, 표면
static func _area(a: Dictionary, Fx: Variant) -> String:
	var s := _t("반경 %d칸", "radius %d") % int(a.get("radius", 0))
	if a.has("save"):
		s += _t(", %s 내성 DC %d 실패 시 ", ", DC %d %s save or ") % ([UiText.ability_name(str(a["save"])), int(a.get("dc", 13))]
			if UiText.lang == "ko" else [int(a.get("dc", 13)), UiText.ability_name(str(a["save"]))])
	elif not a.get("fail", []).is_empty():
		s += ": "
	s += ", ".join((a.get("fail", []) as Array).map(func(f: Dictionary) -> String: return _area_effect(f, Fx)))
	if a.has("surface"):
		s += _t(", %s 표면", ", leaves %s") % UiText.name_of(RulesDB.get_entry("surface", str(a["surface"])).get("name", {}))
	return s


static func _area_effect(f: Dictionary, Fx: Variant) -> String:
	match str(f.get("type", "")):
		"damage":
			return _t("%s %s 피해", "%s %s damage") % [str(f["dice"]), UiText.damage_name(str(f["damage_type"]))]
		"heal":
			return _t("체력 %s 회복", "regain %s HP") % str(f["dice"])
	return Fx._hit(f)

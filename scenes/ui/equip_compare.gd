extends RefCounted
## 장비 비교(감사 P2 — BG3 비교): 소지품의 장비를 누르면 그 칸에 지금 낀 것, 방어도·명중·피해가 어떻게 바뀌는지, 장착 못 하는 이유.
## 수치는 명세로 임시 캐릭터 둘(지금 장비·바꾼 장비)을 만들어 엔진 그대로 잰다 — 버프 등은 둘 다 빠지므로 차이만 본다.

const Equipment := preload("res://scripts/rules/equipment.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")

const TEXT := {
	"worn": {"ko": "착용 중: %s", "en": "Equipped: %s"},
	"empty": {"ko": "빈 칸", "en": "empty slot"},
	"blocked": {"ko": "장착 불가: %s", "en": "Can't equip: %s"},
	"ac": {"ko": "방어도 %d → %d", "en": "AC %d → %d"},
	"hit": {"ko": "명중 %+d → %+d", "en": "To hit %+d → %+d"},
	"dmg": {"ko": "피해 %s → %s", "en": "Damage %s → %s"},
	"new_weapon": {"ko": "명중 %+d · 피해 %s", "en": "To hit %+d · Damage %s"},
	"unprof": {"ko": "숙련 없음: 판정·공격 불리, 주문 시전 불가", "en": "Not proficient: disadvantage, no spellcasting"},
}


static func _t(k: String) -> String:
	return TEXT[k].get(UiText.lang, TEXT[k]["en"])


static func _name(id: String) -> String:
	return UiText.name_of(Equipment.entry(id).get("name", {"ko": id, "en": id}))


## 그 장비로 바꾼 칸 묶음(Equipment.equip과 같은 양손 규칙).
static func swapped(c: Node, item: String, slot: String) -> Dictionary:
	var slots: Dictionary = c.equipment.duplicate()
	slots[slot] = item
	var two: bool = "two_handed" in RulesDB.get_entry("weapon", Equipment.base_of(item)).get("properties", [])
	if slot in ["melee_main", "ranged_main"] and two:
		slots["melee_off" if slot == "melee_main" else "ranged_off"] = ""
	if slot in ["melee_off", "ranged_off"]:
		var main_s := "melee_main" if slot == "melee_off" else "ranged_main"
		if str(slots.get(main_s, "")) != "" and "two_handed" in RulesDB.get_entry("weapon", Equipment.base_of(str(slots[main_s]))).get("properties", []):
			slots[main_s] = ""
	return slots


static func _build(c: Node, slots: Dictionary) -> Node:
	var spec: Dictionary = c.get_meta("spec").duplicate(true)
	spec["equipment"] = slots.duplicate()
	for k: String in ["armor", "shield", "weapons"]:
		spec.erase(k)
	return Builder.build(spec).get("creature")


static func _dmg(atk: Dictionary) -> String:
	return " + ".join((atk.get("damage", []) as Array).map(func(d: Dictionary) -> String:
		return "%s %s" % [str(d.get("dice", "")), UiText.damage_name(str(d.get("damage_type", "")))]))


static func lines(world: Dictionary, c: Node, item: String) -> Array:
	if c == null or Equipment.kind_of(item) == "" or not c.has_meta("spec"):
		return []
	var slot := Equipment.pick_slot(c, item)
	if slot == "":
		return []
	var cur := str(c.equipment.get(slot, ""))
	var out: Array = [_t("worn") % (_name(cur) if cur != "" else _t("empty"))]
	var why := Equipment.equip_blocked(world, c, item, slot)
	if why != "" and int(c.inventory.get(item, 0)) > 0:  # 상점에서 보는 물건은 아직 내 것이 아니다
		out.append(_t("blocked") % UiText.reason(why))
	var now := _build(c, c.equipment)
	var then := _build(c, swapped(c, item, slot))
	if now == null or then == null:
		for n: Node in [now, then]:
			if n != null:
				n.free()
		return out
	if now.ac() != then.ac():
		out.append(_t("ac") % [now.ac(), then.ac()])
	if Equipment.kind_of(item) == "weapon":
		var a1: Dictionary = Combat.build_weapon_attack(then, item)
		if cur != "" and Equipment.kind_of(cur) == "weapon":
			var a0: Dictionary = Combat.build_weapon_attack(now, cur)
			if int(a0.get("bonus", 0)) != int(a1.get("bonus", 0)):
				out.append(_t("hit") % [int(a0.get("bonus", 0)), int(a1.get("bonus", 0))])
			out.append(_t("dmg") % [_dmg(a0), _dmg(a1)])
		else:
			out.append(_t("new_weapon") % [int(a1.get("bonus", 0)), _dmg(a1)])
	if Equipment.unproficient(then) and not Equipment.unproficient(now):
		out.append(_t("unprof"))
	now.free()
	then.free()
	return out

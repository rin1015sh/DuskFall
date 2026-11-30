extends "res://scripts/rules/effect_script.gd"
## Chromatic Orb(BG3): 피해 유형 선택(산·냉기·화염·번개·독·천둥, opts.choice), 원거리 주문 공격 — 천둥 3d8, 나머지 2d8(+1d8/슬롯).
## 맞으면 대상 자리에 표면(화염 = 불, 냉기 = 얼음, 번개 = 전기 물, 산 = 산, 독 = 독, 천둥 = 없음). 튕기기 없음(bg3.wiki Chromatic Orb).
## Dragon's Breath: 접촉한 생물이 지속 동안 행동으로 원뿔 3칸 민첩 내성 3d6(선택 유형)을 내뿜는다.
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Area := preload("res://scripts/rules/area.gd")


func is_implemented() -> bool:
	return true


const TYPES := ["acid", "cold", "fire", "lightning", "poison", "thunder"]
const SURFACE := {"fire": "fire", "cold": "ice", "lightning": "electrified_water", "acid": "acid", "poison": "poison"}


func apply(ctx: Dictionary) -> Dictionary:
	var spell: Dictionary = ctx["spell"]
	var choice: String = ctx["opts"].get("choice", "fire")
	if not choice in TYPES:
		choice = "fire"
	if spell["id"] == "dragon_s_breath":
		return _breath(ctx, choice)
	var c: Node = ctx["self"]
	var grid: Node = ctx["world"]["grid"]
	var t: Node = grid.creature_at(ctx["aim"])
	if t == null:
		return {"ok": false, "reason": "대상이 없다"}
	var dice := Spellcasting.scaled_dice(c, spell, "3d8" if choice == "thunder" else "2d8", int(ctx["slot"]))
	var atk := {"name": "Chromatic Orb", "bonus": Spellcasting.spell_attack_bonus(c), "kind": "ranged", "weapon": false, "damage": []}
	var r := Resolver.attack(c, t, atk, grid.attack_context(c, t))
	if not r["hit"]:
		return {"ok": true, "hit": false}
	var roll := Dice.roll(dice, "Chromatic Orb", r["crit"])
	Resolver.apply_damage(t, [{"amount": roll["total"], "damage_type": choice}], {"attacker": c, "crit": r["crit"]})
	var sid: String = SURFACE.get(choice, "")
	if sid != "" and ctx["world"].get("surfaces") != null:
		ctx["world"]["surfaces"].place_surface(Area.circle(grid, grid.cell_of(t), 1), sid, {"source": c})
	return {"ok": true, "hit": true}


func _breath(ctx: Dictionary, choice: String) -> Dictionary:
	var grid: Node = ctx["world"]["grid"]
	var t: Node = grid.creature_at(ctx["aim"])
	if t == null:
		t = ctx["self"]
	var dice := Spellcasting.scaled_dice(ctx["self"], ctx["spell"], "3d6", int(ctx["slot"]))
	t.extra_modifiers.append({"effect": {"type": "grant_action", "action": "breath", "damage_type": choice, "dice": dice,
		"dc": Spellcasting.spell_dc(ctx["self"])}, "source": "dragon_s_breath", "instance": ctx["instance"]["id"], "turns_left": -1})
	ctx["instance"]["targets"].append(t)
	return {"ok": true}

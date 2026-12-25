extends RefCounted
## 비살상(2026-12-25, 룰북 3단계 — BG3의 비살상 공격 켜기): 켜 두면 **근접 공격**으로 0 HP가 된 상대가 죽지 않고 기절한다.
## 캐릭터마다 상시 발동 탭에서 켠다(options.nonlethal). 주문·원거리·던지기·독으로는 그대로 죽는다. 언데드·구조체·점액은 기절하지 않는다.
## 기절한 이는 싸움·이야기에서는 물러난 것과 같다(처치 경험치·퀘스트·dead_<이름> 깃발). 다만 spared_<이름>이 함께 켜져
## 이름의 책과 동료의 눈은 죽인 것으로 세지 않는다. 긴 휴식 뒤에는 정신을 차리고 떠난다(가졌던 것은 두고 간다).

const NO_SLEEP := ["undead", "construct", "ooze"]


static func wants(attacker: Node, atk: Dictionary) -> bool:
	return attacker != null and str(attacker.options.get("nonlethal", "off")) == "on" and str(atk.get("kind", "")) == "melee" \
		and not atk.get("thrown", false) and not atk.get("spell", false)


static func can(target: Node) -> bool:
	return not str(target.creature_type) in NO_SLEEP


static func is_spared(c: Node) -> bool:
	return c.dead and c.has_meta("spared")


static func passive(c: Node) -> Dictionary:
	var on := str(c.options.get("nonlethal", "off")) == "on"
	return {"id": "nonlethal", "name": {"ko": "비살상 공격", "en": "Non-lethal Attacks"},
		"state": {"ko": "켜짐" if on else "꺼짐", "en": "On" if on else "Off"},
		"desc": {"ko": "근접 공격으로 쓰러뜨린 상대가 죽지 않고 기절한다. 언데드·구조체·점액은 기절하지 않는다.",
			"en": "Foes you drop with melee attacks are knocked out instead of killed. Undead, constructs and oozes can't be."}}


static func toggle(c: Node) -> void:
	c.options["nonlethal"] = "off" if str(c.options.get("nonlethal", "off")) == "on" else "on"


## 긴 휴식 뒤: 기절했던 이들이 깨어나 떠난다. 가졌던 것은 그 자리에 남는다(열쇠·편지가 사라지지 않게).
static func wake_all(world: Dictionary) -> void:
	var grid: Node = world["grid"]
	var Interact := load("res://scripts/rules/interact.gd")
	for o: Node in grid.creatures().duplicate():
		if not is_spared(o):
			continue
		var cell: Vector2i = grid.cell_of(o)
		var left: Dictionary = Interact.corpse_contents(o)
		grid.remove(o)
		load("res://scripts/rules/story_spawns.gd").mark_gone(world, o, false)
		if not left.is_empty():
			var at: Vector2i = load("res://scripts/rules/throwing.gd").landing(grid, cell)
			if at != Vector2i(-1, -1):
				grid.place_object(at, {"id": "loot_pile", "material": "cloth", "hp": 1, "art": "sack.pile", "loot": left})

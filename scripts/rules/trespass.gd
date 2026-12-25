extends RefCounted
## 무단 침입(2026-12-18 사용자 결정 — BG3식, 결정 기록 docs/rules/changes/5_exploration.md):
##   맵 "private_zones": [{"zone", "faction", "allow": [requires], "warn": {ko, en}, "grace": 틱}] — 구역 주인 세력이 있는 곳.
##   그 세력의 중립 생물이 시야 원뿔로 파티원을 보면(어스름에서 숨어 있으면 은신 대 수동 지각) 처음엔 경고(바크),
##   경고 뒤 grace 틱(기본 2 = 12초)이 지나서도 다시 보이면 그 세력이 적대로 돌아선다(Resolver.provoke) → 탐험이 전투를 연다.
##   allow 조건(Dialogue.requires_met — 예: leonic_in_party)이 맞으면 침입이 아니다. 전투 중·대화 대기 중에는 보지 않는다.
##   상태는 world["trespass"][구역] = {"warned": bool, "left": 남은 틱}(맵 상태로 저장).

const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Stealth := preload("res://scripts/rules/stealth.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const GRACE := 2


## 파티원 c가 침입 구역 안에서 보였는지 본다. tick이면 경고 뒤 남은 틱을 줄인다.
## 결과: {} | {"warned": 보초} | {"hostile": 보초}
static func check(world: Dictionary, c: Node, tick: bool = false) -> Dictionary:
	var zones: Array = world.get("private_zones", [])
	if zones.is_empty() or c.dead or c.team != "party":
		return {}
	var grid: Node = world["grid"]
	var here: PackedStringArray = grid.zones(grid.cell_of(c))
	for pz: Dictionary in zones:
		var zid := str(pz["zone"])
		if not here.has(zid) or Dialogue.requires_met(world, pz.get("allow", [])):
			continue
		var watcher := _watcher(grid, c, str(pz["faction"]))
		if watcher == null:
			continue
		if not world.has("trespass"):
			world["trespass"] = {}
		var st: Dictionary = world["trespass"].get(zid, {})
		world["trespass"][zid] = st
		if not st.get("warned", false):
			st["warned"] = true
			st["left"] = int(pz.get("grace", GRACE))
			var line: Dictionary = pz.get("warn", {"ko": "여긴 들어오면 안 되는 곳이다. 나가라.", "en": "You're not allowed here. Get out."})
			EventBus.on_bark.emit(watcher, line)
			Dice.log_text("%s: 무단 침입 경고 — %s" % [watcher.label(), str(line.get("ko", ""))])
			return {"warned": watcher}
		if tick:
			st["left"] = int(st.get("left", 0)) - 1
		if int(st.get("left", 0)) <= 0:
			Dice.log_text("%s: 무단 침입 — 경고를 듣지 않았다" % watcher.label())
			st["left"] = int(pz.get("grace", GRACE)) * 3  # 추궁을 넘긴 뒤 나갈 틈
			if load("res://scripts/rules/law.gd").caught(world, c, watcher, "trespass") != "hostile":
				return {"law": watcher}
			return {"hostile": watcher}
	return {}


## 그 세력의 중립 생물 중 c를 보는 하나(없으면 null)
static func _watcher(grid: Node, c: Node, faction: String) -> Node:
	for o: Node in grid.creatures():
		if o.dead or o.team != "neutral" or o.faction != faction or o.is_incapacitated():
			continue
		if _spots(grid, o, c):
			return o
	return null


## 보초가 침입자를 알아보나: 원뿔 밖·어둠이면 못 봄, 숨지 않았거나 밝으면 봄, 어스름에서 숨었으면 은신 대 수동 지각
static func _spots(grid: Node, o: Node, c: Node) -> bool:
	var seen := Stealth.sight_of(grid, o, c)
	if seen == "none" or seen == "dark":
		return false
	if not c.sneaking or seen == "bright":
		return true
	var r := Resolver.ability_check(c, "dex", Stealth.passive_perception(o), {"skill": "stealth",
		"bonus": Stealth.stealth_bonus(c) - c.ability_mod("dex") - int(c.skill_bonuses.get("stealth", 0))})
	var nat := int(r["natural"])
	return not (nat == 20 or (nat != 1 and int(r["total"]) > Stealth.passive_perception(o)))

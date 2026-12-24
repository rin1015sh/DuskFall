extends RefCounted
## 성장 곡선(2026-12-24 — data/rules/pacing.json, 결정 기록 docs/rules/changes/7_rest.md): 맵마다 경험치 배율과 최소 레벨.
##   왜: BG3 보상 표 그대로면 우리 이야기(열두 맵)는 다 돌아도 마지막 탑에 7레벨로 들어갔다 — 적·주문·보상은 10~12레벨에 맞춰 만들었다.
##   배율은 받을 때 한 번(Progression.award). 최소 레벨은 맵에 처음 들어설 때 모자란 만큼 채운다(Travel.enter) — 곁길을 건너뛴 파티도 이야기를 끝낼 수 있게.

const Levels := preload("res://scripts/rules/levels.gd")


static func rate(world: Dictionary) -> float:
	return float(RulesDB.get_entry("pacing", str(world.get("map_id", ""))).get("xp_rate", 1.0))


## 맵에 처음 들어섰다: 최소 레벨에 모자란 경험치를 채운다. 채운 양(없으면 0) — 화면이 있으면 world.pending_xp_note로 알린다.
static func arrive(world: Dictionary) -> int:
	var map_id := str(world.get("map_id", ""))
	var p := RulesDB.get_entry("pacing", map_id)
	if p.is_empty() or world.get("visited_maps", {}).has(map_id):
		return 0
	var lack := Levels.xp_for(int(p["floor"])) - int(world.get("xp", 0))
	if lack <= 0:
		return 0
	world["xp"] = int(world.get("xp", 0)) + lack
	world["pending_xp_note"] = lack
	Dice.log_text("경험치 +%d — 먼 길에서 배운 것 (합계 %d)" % [lack, world["xp"]])
	return lack


## 세계가 화면에 붙은 뒤 알린다(battle_scene._travel).
static func announce(world: Dictionary) -> void:
	if world.has("pending_xp_note"):
		EventBus.on_xp_gained.emit(int(world["pending_xp_note"]), "먼 길에서 배운 것")
		world.erase("pending_xp_note")

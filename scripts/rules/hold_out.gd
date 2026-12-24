extends RefCounted
## 버티기(2026-12-24 월드 확장 — docs/content_expansion/DESIGN.md 6절): 맵 `holds` [{zone, rounds, faction?, when?, set, sign, text}].
##   그 구역 전투에서 rounds 라운드를 다 지내면 남은 적(faction이 있으면 그 무리)이 물러나고 전투가 끝난다(승리). 전멸이 목표가 아닌 싸움.
##   먼저 다 쓰러뜨려도 이긴다. 어느 쪽이든 set 깃발이 선다. 물러난 이의 경험치는 물러나는 적(retreat.gd)과 같다.
##   싸움이 시작될 때 sign, 라운드마다 남은 수, 끝날 때 text를 알린다(EventBus.on_wave — 증원 알림과 같은 자리).
## 구역·깃발 이름은 데이터가 정한다. TurnManager가 전투 시작·라운드 시작·끝에 부른다.

const Dialogue := preload("res://scripts/rules/dialogue.gd")


## 지금 싸우는 구역의 항목(없으면 {})
static func entry(world: Dictionary) -> Dictionary:
	var tm: Variant = world.get("turns")
	if tm == null or tm.mode != "combat" or not world.has("map_id"):
		return {}
	for e: Dictionary in RulesDB.get_entry("map", str(world["map_id"])).get("holds", []):
		if str(e["zone"]) == tm.zone and not _done(world, e) and Dialogue.requires_met(world, e.get("when", [])):
			return e
	return {}


static func _done(world: Dictionary, e: Dictionary) -> bool:
	var f: Array = e.get("set", [])
	return not f.is_empty() and world.get("flags", {}).has(str(f[0]))


static func combat_start(world: Dictionary) -> void:
	var e := entry(world)
	if not e.is_empty():
		_say(world, "sign", e["sign"])


## 라운드가 시작될 때. 다 버텼으면 남은 적을 물리고 true(끝내는 것은 TurnManager.check_end).
static func round_start(world: Dictionary) -> bool:
	var e := entry(world)
	if e.is_empty():
		return false
	var left := int(e["rounds"]) - int(world["turns"].round_number) + 1
	if left > 0:
		_say(world, "sign", {"ko": "버틸 라운드: %d" % left, "en": "Rounds left to hold: %d" % left})
		return false
	_say(world, "text", e["text"])
	for c: Node in world["grid"].creatures().duplicate():
		if c.team == "enemy" and not c.dead and c in world["turns"].order and (not e.has("faction") or c.faction == str(e["faction"])):
			load("res://scripts/rules/retreat.gd").retreat(world, c)
	return true


## 전투가 이겨서 끝날 때(버텼든 다 쓰러뜨렸든) 깃발을 세운다.
static func finish(world: Dictionary, outcome: String) -> void:
	if outcome != "victory" or not world.has("map_id"):
		return
	for e: Dictionary in RulesDB.get_entry("map", str(world["map_id"])).get("holds", []):
		if str(e["zone"]) == str(world["turns"].zone) and Dialogue.requires_met(world, e.get("when", [])):
			if not world.has("flags"):
				world["flags"] = {}
			for f: String in e.get("set", []):
				world["flags"][f] = true


static func _say(world: Dictionary, kind: String, text: Dictionary) -> void:
	Dice.log_text(str(text["ko"]))
	EventBus.on_wave.emit({"kind": kind, "text": text, "round": int(world["turns"].round_number)})

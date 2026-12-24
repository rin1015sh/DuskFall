extends RefCounted
## 난이도(2026-12-24 — data/rules/difficulty.json, 결정 기록 docs/rules/changes/9_validation.md). world.options.difficulty = "story"|"normal"|"hard".
## 수치는 적에게만 건다: 최대 HP 배율, 공격 굴림·내성 DC(BG3 Tactician +2). 몬스터 데이터 사본을 고쳐 두므로 살펴보기·명중 확률에도 그대로 보인다.
## 맵을 올릴 때와 전투가 시작될 때 부른다(여러 번 불러도 한 번만 걸린다 — 사본의 "difficulty" 표시, HP는 기본값일 때만).


static func of(world: Dictionary) -> Dictionary:
	var id := str(world.get("options", {}).get("difficulty", "normal"))
	var d := RulesDB.get_entry("difficulty", id)
	return d if not d.is_empty() else RulesDB.get_entry("difficulty", "normal")


static func supplies(world: Dictionary) -> int:
	return int(of(world)["supplies"])


## 이 생물이 속한 조우의 정예 배율(encounters.json elite — 이야기 난이도에는 걸지 않는다). 구역은 배치된 자리(home_zone).
static func elite_of(world: Dictionary, c: Node) -> Dictionary:
	var z := str(c.get_meta("home_zone", ""))
	for id: String in RulesDB.ids("encounter"):
		var e := RulesDB.get_entry("encounter", id)
		if str(e["zone"]) == z and str(e["map"]) == str(world.get("map_id", "")):
			return e.get("elite", {})
	return {}


## 피해 주사위의 평균을 mult배로(모자란 만큼 고정 값을 더한다: 2d6+2, 1.4배 → 2d6+6)
static func _harden(list: Array, mult: float) -> void:
	for e: Variant in list:
		if not (e is Dictionary) or not e.has("dice"):
			continue
		var avg := float(preload("res://scripts/rules/dice_expr.gd").stats(str(e["dice"])).get("avg", 0.0))
		var add := roundi(avg * (mult - 1.0))
		if add > 0:
			e["dice"] = "%s+%d" % [str(e["dice"]), add]


static func apply(world: Dictionary) -> void:
	if world.get("grid") == null:
		return
	for c: Node in world["grid"].creatures():
		apply_to(world, c)


static func apply_to(world: Dictionary, c: Node) -> void:
	if c.team != "enemy" or c.dead or not c.has_meta("monster") or c.has_meta("summoner"):
		return
	var data: Dictionary = c.get_meta("monster")
	var d := of(world)
	if data.has("difficulty"):
		return
	var elite := elite_of(world, c) if int(d["rank"]) >= 1 else {}
	if is_equal_approx(float(d["foe_hp"]), 1.0) and int(d["foe_hit"]) == 0 and elite.is_empty():
		return
	var base := int(data["hp"])
	if c.hp_max == base:  # 저장을 불러온 적은 이미 늘어난 HP를 갖고 있다
		var full := maxi(1, roundi(base * float(d["foe_hp"]) * float(elite.get("hp", 1.0))))
		c.hp = clampi(roundi(float(c.hp) * full / base), 1, full)
		c.hp_max = full
	data = data.duplicate(true)
	data["difficulty"] = str(d["id"])
	var hit := maxi(int(d["foe_hit"]), int(elite.get("hit", 0)))  # 난이도와 정예의 명중은 겹쳐 더하지 않는다(큰 쪽 하나)
	if elite.has("dmg"):
		for a: Dictionary in data.get("actions", []):
			for k: String in ["damage", "fail", "success", "extra_if_advantage"]:
				if a.get(k) is Array:
					_harden(a[k], float(elite["dmg"]))
	if hit != 0:
		for a: Dictionary in data.get("actions", []) + data.get("bonus_actions", []):
			for k: String in ["bonus", "dc"]:
				if a.has(k):
					a[k] = int(a[k]) + hit
		if not data.get("spellcasting", {}).is_empty():
			var Spellcasting := load("res://scripts/rules/spellcasting.gd")
			var dc: int = Spellcasting.spell_dc(c) + hit
			var atk: int = Spellcasting.spell_attack_bonus(c) + hit
			c.set_meta("monster_spell_dc", dc)
			c.set_meta("monster_spell_attack", atk)
	c.set_meta("monster", data)

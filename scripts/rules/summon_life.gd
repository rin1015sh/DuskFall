extends RefCounted
## 소환수의 수명과 시체에서 일어나는 것들(2026-12-28 — 클래스 기능 8개).
##   수명: 생물 메타 summon_turns(제 턴이 끝날 때마다 −1, 0이면 사라짐). 없으면 긴 휴식까지(summon.gd bind).
##   죽은 뒤: Resolver가 0 HP로 죽은 생물마다 after_death를 부른다 —
##     곰팡이 물림(상태 crawling_gnaw)으로 죽으면 새끼 좀비, 저주(hexblades_curse)로 죽으면 망령(반응 기능 trigger cursed_slain),
##     곁에서 죽은 짐승·인간형은 곰팡이 좀비(반응 기능 trigger enemy_dies_nearby).
## 기능 이름을 모른다: 반응 기능 데이터의 trigger·range_tiles·resource로 고른다.

const Resolver := preload("res://scripts/rules/resolver.gd")
const SOULLESS := ["construct", "elemental", "ooze", "plant", "undead"]  # 일으킬 넋이 없는 것(BG3)
## 쓰러진 생물 크기 → 망령(BG3: 작으면 여린, 보통, 크면 묵은)
const SHADES := {"tiny": "frail_shade", "small": "frail_shade", "medium": "bound_shade", "large": "elder_shade", "huge": "elder_shade", "gargantuan": "elder_shade"}
const SHADE_TURNS := 10
const NEWBORN_HP := 10


static func on_turn_end(world: Dictionary, c: Node) -> void:
	if not c.has_meta("summon_turns") or c.dead:
		return
	var left := int(c.get_meta("summon_turns")) - 1
	c.set_meta("summon_turns", left)
	if left <= 0:
		vanish(world, c)


static func vanish(world: Dictionary, c: Node) -> void:
	if not world["grid"].has_creature(c):
		return
	Dice.log_text("%s: 사라졌다" % c.label())
	world["grid"].remove(c)
	c.dead = true
	if world.get("turns") != null and world["turns"].in_combat:
		world["turns"].leave(c)


## 이 생물이 부른 것 중 조건에 맞는 것을 거둔다.
static func dismiss(world: Dictionary, by: Node, fits: Callable) -> void:
	for o: Variant in world.get("summons", []).duplicate():
		if is_instance_valid(o) and not o.dead and o.has_meta("summoner") and is_same(o.get_meta("summoner"), by) and fits.call(o):
			vanish(world, o)


## 몬스터 하나를 c의 편으로 세운다(at 둘레 빈 칸). turns = 0이면 긴 휴식까지. 없으면 null.
static func raise(world: Dictionary, c: Node, monster: String, at: Vector2i, turns: int = 0) -> Node:
	var Summon: Variant = load("res://scripts/rules/effects/summon.gd")
	var r: Dictionary = Summon._creature({"self": c, "world": world, "aim": at, "instance": {"id": world.get("summons", []).size() + 1}}, monster, false)
	if not r.get("ok", false):
		return null
	var m: Node = r["summon"]
	if turns > 0:
		m.set_meta("summon_until", "turns")
		m.set_meta("summon_turns", turns)
	return m


## 시체가 몸째 일어난다: 이야기 기록을 남기고, 지닌 것은 바닥에 두고, 맵에서 뺀다(다시 와도 산 채로 돌아오지 않게).
static func use_up(world: Dictionary, corpse: Node) -> void:
	var Interact: Variant = load("res://scripts/rules/interact.gd")
	load("res://scripts/rules/battle_results.gd").record_deaths(world)
	var things: Dictionary = Interact.corpse_contents(corpse)
	var at: Vector2i = world["grid"].cell_of(corpse)
	for item: String in things:
		Interact.drop_pile(world, at, item, int(things[item]))
	corpse.inventory = {}
	for s: String in corpse.equipment:
		corpse.equipment[s] = ""
	world["grid"].remove(corpse)
	load("res://scripts/rules/story_spawns.gd").mark_gone(world, corpse, false)


static func after_death(t: Node, opts: Dictionary) -> void:
	load("res://scripts/rules/monster_traits.gd").after_death(t)  # 죽음의 폭발·붙든 것 놓기
	var rq: Node = EventBus.reaction_queue
	if rq == null or not is_instance_valid(rq) or not rq.world.has("grid") or not rq.world["grid"].has_creature(t):
		return
	if t.is_player_character or t.has_meta("summoner") or t.has_meta("spared"):
		return
	var w: Dictionary = rq.world
	var killer: Variant = opts.get("attacker")
	if not str(t.creature_type) in SOULLESS:
		_shade(rq, w, t, killer)
	if _newborn(w, t):
		return
	_fungal(rq, w, t)


## 저주받은 망령: 저주를 건 이나 그의 12칸 안 아군이 죽였을 때.
static func _shade(rq: Node, w: Dictionary, t: Node, killer: Variant) -> void:
	var src: Variant = t.condition_instance("hexblades_curse").get("source")
	if not src is Node or not is_instance_valid(src) or src.dead or not killer is Node:
		return
	var o: Node = src
	var g: Node = w["grid"]
	var fid: String = rq._trigger_feature(o, "cursed_slain")
	if fid == "" or not g.has_creature(o) or (killer != o and (killer.is_hostile_to(o) or not g.has_creature(killer) \
			or g.distance_between(o, killer) > int(o.feature_data[fid].get("range_tiles", 12)))):
		return
	rq.offer(o, fid, {"target": t}, func() -> void:
		var m := raise(w, o, str(SHADES.get(str(t.size), "bound_shade")), g.cell_of(t), SHADE_TURNS)
		if m == null:
			return
		o.turn["reaction"] = int(o.turn.get("reaction", 1)) - 1
		m.temp_hp = o.feature_level(fid) / 2
		_harden(m, o.ability_mod("cha")))


## 모든 피해에 더하기(망령 — 부른 이의 매력). 몬스터 데이터 사본을 고친다(저장에도 사본째 남는다).
static func _harden(m: Node, add: int) -> void:
	var data: Dictionary = m.get_meta("monster").duplicate(true)
	for a: Dictionary in data["actions"]:
		for e: Dictionary in a.get("fail", []):
			if e["type"] == "damage":
				e["dice"] = "%s%+d" % [e["dice"], add]
	m.set_meta("monster", data)


static func _fungal(rq: Node, w: Dictionary, t: Node) -> void:
	if not str(t.creature_type) in ["beast", "humanoid"]:
		return
	var g: Node = w["grid"]
	for o: Node in rq._by_initiative(g):
		if o.dead or not o.is_hostile_to(t):
			continue
		var fid: String = rq._trigger_feature(o, "enemy_dies_nearby")
		if fid == "" or g.distance_between(o, t) > int(o.feature_data[fid].get("range_tiles", 2)):
			continue
		var res := str(o.feature_data[fid].get("resource", ""))
		if res != "" and o.resource(res) <= 0:
			continue
		if rq.offer(o, fid, {"target": t}, func() -> void:
			var at: Vector2i = g.cell_of(t)
			o.turn["reaction"] = int(o.turn.get("reaction", 1)) - 1
			if res != "":
				o.spend_resource(res)
			use_up(w, t)
			raise(w, o, "fungal_zombie", at)):
			return


## 곰팡이 물림이 남은 채 죽으면 새끼 좀비(HP 10, 턴마다 1씩 삭는다 — 열 턴 뒤 사라짐). 문 좀비를 부른 이의 편.
static func _newborn(w: Dictionary, t: Node) -> bool:
	var by: Variant = t.condition_instance("crawling_gnaw").get("source")
	if not by is Node or not is_instance_valid(by) or not by.has_meta("summoner") or str(t.creature_type) in SOULLESS:
		return false
	var o: Variant = by.get_meta("summoner")
	if not o is Node or not is_instance_valid(o) or not t.is_hostile_to(o):
		return false
	var at: Vector2i = w["grid"].cell_of(t)
	use_up(w, t)
	var m := raise(w, o, "zombie", at, NEWBORN_HP)
	if m != null:
		m.hp_max = NEWBORN_HP
		m.hp = NEWBORN_HP
	return true

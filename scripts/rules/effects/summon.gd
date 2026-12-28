extends "res://scripts/rules/effect_script.gd"
## 소환 주문: Find Familiar(올빼미 사역마, 긴 휴식까지), Find Steed(이계의 탈것, 긴 휴식까지 — 올라타기 없음), Animate Dead(쓰러진 휴머노이드 시체 → 좀비, 없으면 해골, 슬롯 5부터 구울, 긴 휴식까지), Spiritual Weapon(떠 있는 무기 — 시전 때 1d8+주문 수정치 역장 근접 주문 공격, 이후 보너스 행동으로 4칸 움직여 다시), Flaming Sphere(불구체 — 1칸 안에서 턴을 마치면 민첩 내성 2d6, 보너스 행동으로 6칸 굴림, 지나간 가연성 칸 점화), Mage Hand(유령 손 — 6칸 안 상자 열기·함정 미리 발동). 소환 생물은 시전자 편, AI가 움직인다.

const U := preload("res://scripts/rules/spell_util.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Life := preload("res://scripts/rules/summon_life.gd")


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var sid: String = ctx["spell"]["id"]
	match sid:
		"find_familiar":
			return _creature(ctx, "owl", true)
		"find_steed":
			return _steed(ctx)
		"animate_dead":
			return _animate(ctx)
		"spiritual_weapon":
			return _spiritual_weapon(ctx)
		"flaming_sphere":
			return _flaming_sphere(ctx)
		"mage_hand":
			return _mage_hand(ctx)
		"conjure_minor_elementals", "conjure_elemental":
			return _chosen(ctx, 2 if sid == "conjure_minor_elementals" else 1)
		"create_undead":
			return _raise_corpse(ctx, "mummy")
	return {"ok": false, "reason": "모르는 소환"}


## 고른 갈래(variants 항목 id = 몬스터 id)를 부른다. 메핏은 둘, 나머지는 하나. 다시 부르면 앞서 부른 것은 돌아간다.
static func _chosen(ctx: Dictionary, most: int) -> Dictionary:
	var c: Node = ctx["self"]
	var sid: String = ctx["spell"]["id"]
	var opts: Dictionary = load("res://scripts/rules/spell_variants.gd").with(c, sid, ctx.get("opts", {}))
	var monster := str(opts.get("choice", ctx["spell"]["variants"]["options"][0]["id"]))
	Life.dismiss(ctx["world"], c, func(o: Node) -> bool: return str(o.get_meta("conjured_by", "")) == sid)
	var r := {}
	for i in (most if monster.ends_with("mephit") else 1):
		var one := _creature(ctx, monster, false)
		if one.get("ok", false):
			one["summon"].set_meta("conjured_by", sid)
		if r.is_empty():
			r = one
	return r


## 겨눈 자리 두 칸 안의 인간형 시체를 일으킨다(시체가 있어야 한다).
static func _raise_corpse(ctx: Dictionary, monster: String) -> Dictionary:
	var g := U.grid(ctx)
	var aim := U.aim_cell(ctx)
	for o: Node in g.creatures().duplicate():
		if o.dead and o.creature_type == "humanoid" and o.team != "party" and g.distance(g.cell_of(o), aim) <= 2:
			var at: Vector2i = g.cell_of(o)
			Life.use_up(ctx["world"], o)
			return _creature(ctx, monster, false, at if g.creature_at(at) == null else Vector2i(-1, -1))
	return {"ok": false, "reason": "인간형 시체가 없다"}


static func _free_cell_near(g: Node, cell: Vector2i) -> Vector2i:
	for r in range(0, 4):
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				var c := cell + Vector2i(dx, dy)
				if g.in_bounds(c) and not g.blocks_movement(c) and g.creature_at(c) == null:
					return c
	return Vector2i(-1, -1)


static func _creature(ctx: Dictionary, monster: String, flying: bool, at: Vector2i = Vector2i(-1, -1)) -> Dictionary:
	var g := U.grid(ctx)
	var caster: Node = ctx["self"]
	var cell := at if at.x >= 0 else _free_cell_near(g, U.aim_cell(ctx))
	if cell.x < 0:
		return {"ok": false, "reason": "놓을 자리가 없다"}
	var m: Node = load("res://scripts/rules/monster_factory.gd").spawn(monster, caster.team)
	m.name = "%s_%s_%d" % [monster, caster.name, ctx["instance"]["id"]]
	while g.creatures().any(func(o: Node) -> bool: return o.name == m.name):
		m.name = str(m.name) + "b"  # 불러온 소환수와 이름이 겹치지 않게(주문 번호는 켤 때마다 1부터)
	m.set_meta("summon_until", "long_rest")
	m.faction = caster.faction
	g.place(m, cell, int(m.get_meta("cells", 1)))
	if flying:
		m.apply_condition("flying", -1, caster)
		m.altitude = 1
	if caster.get_parent() != null:
		caster.get_parent().add_child(m)  # 화면에서는 새 그림을 만든다(battle_scene이 world.summons를 본다)
	var w: Dictionary = ctx["world"]
	if w.get("turns") != null:
		w["turns"].add_participant(m)
	bind(w, m, caster)
	Dice.log_text("%s가 %s를 불러냈다" % [caster.label(), m.label()])
	return {"ok": true, "summon": m}


## 소환수를 세계에 올린다: 부른 이·치울 목록·긴 휴식에 사라짐(시전과 불러오기 save_extras.gd가 같이 쓴다)
static func bind(w: Dictionary, m: Node, caster: Node) -> void:
	var g: Node = w["grid"]
	m.set_meta("summoner", caster)
	if caster.has_cap("chain_deepened") and m.get_meta("monster", {}).get("familiar", false):
		# 깊어진 계약(사슬, 5레벨): 사역마가 공격 행동에 두 번 친다. 원본 데이터는 여럿이 나눠 쓰므로 베껴서 고친다
		var own: Dictionary = m.get_meta("monster").duplicate()
		own["multiattack"] = {"count": 2, "actions": own["actions"].filter(func(a: Dictionary) -> bool: return a["type"] == "attack").map(func(a: Dictionary) -> String: return a["id"])}
		m.set_meta("monster", own)
		m.attacks_per_action = 2
	w.get_or_add("summons", []).append(m)
	w.get_or_add("on_long_rest", []).append(func() -> void:
		if is_instance_valid(m) and g.has_creature(m):
			g.remove(m)
			m.dead = true)


## 탈것 찾기: 이계의 탈것(슬롯 레벨로 AC·HP·강타 피해, 명중 = 시전자 주문 공격). 이미 있으면 바꾼다.
static func _steed(ctx: Dictionary) -> Dictionary:
	var caster: Node = ctx["self"]
	var w: Dictionary = ctx["world"]
	for old: Variant in w.get("summons", []):
		if old is Node and is_instance_valid(old) and (old.get_meta("summoner") if old.has_meta("summoner") else null) == caster and str(old.get_meta("monster", {}).get("id", "")) == "otherworldly_steed" and not old.dead:
			U.grid(ctx).remove(old)
			old.dead = true
	var r := _creature(ctx, "otherworldly_steed", false)
	if not r.get("ok", false):
		return r
	var m: Node = r["summon"]
	var lv := int(ctx.get("slot", 2))
	m.ac_base = 10 + lv
	m.hp_max = 5 + 10 * lv
	m.hp = m.hp_max
	var data: Dictionary = m.get_meta("monster").duplicate(true)
	data["actions"][0]["bonus"] = load("res://scripts/rules/spellcasting.gd").spell_attack_bonus(caster)
	data["actions"][0]["damage"] = [{"dice": "1d8+%d" % lv, "damage_type": "radiant"}]
	m.set_meta("monster", data)
	m.proficiency_bonus = caster.proficiency_bonus
	return r


## 망자 조종(BG3): 슬롯 3 하나, 4 셋, 5 구울 하나, 6 구울 셋. 능력 태그 undead_thralls면 하나 더.
## 겨눈 인간형 시체는 좀비로, 모자라면 두 칸 안의 다른 시체, 그래도 모자라면 해골. 다시 쓰면 앞서 일으킨 것들은 무너진다.
static func _animate(ctx: Dictionary) -> Dictionary:
	var g := U.grid(ctx)
	var c: Node = ctx["self"]
	var w: Dictionary = ctx["world"]
	var slot := int(ctx.get("slot", 3))
	var n := 3 if slot == 4 or slot >= 6 else 1
	if c.has_cap("undead_thralls"):
		n += 1
	Life.dismiss(w, c, func(o: Node) -> bool: return o.has_meta("animated"))
	var aim := U.aim_cell(ctx)
	var bodies: Array = g.creatures().filter(func(o: Node) -> bool:
		return o.dead and o.creature_type == "humanoid" and o.team != "party" and g.distance(g.cell_of(o), aim) <= 2)
	bodies.sort_custom(func(a: Node, b: Node) -> bool: return g.distance(g.cell_of(a), aim) < g.distance(g.cell_of(b), aim))
	var r := {}
	for i in n:
		var at := aim
		var corpse: Node = bodies[i] if i < bodies.size() else null
		if corpse != null:
			at = g.cell_of(corpse)
			Life.use_up(w, corpse)
		var one := _creature(ctx, "ghoul" if slot >= 5 else ("zombie" if corpse != null else "skeleton"), false, at if corpse != null and g.creature_at(at) == null else Vector2i(-1, -1))
		if r.is_empty():
			r = one
		if not one.get("ok", false):
			break
		var m: Node = one["summon"]
		m.set_meta("animated", true)
		if c.has_cap("undead_thralls"):  # 언데드 노예: HP + 위저드 레벨, 피해 + 숙련
			m.hp_max += c.feature_level("undead_thralls")
			m.hp = m.hp_max
			m.set_meta("bonus_damage", c.proficiency_bonus)
	return r


## 마법사의 손: 열 턴(시전자 턴 끝에 센다). 능력 태그 lasting_hand면 긴 휴식까지, 무언가 건드리기 전에는 보이지 않는다. 하나만.
static func _mage_hand(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var inst: Dictionary = ctx["instance"]
	var Sp: Variant = load("res://scripts/rules/spellcasting.gd")
	for id: Variant in Sp.instances.keys():
		var old: Dictionary = Sp.instances.get(id, {})
		if not old.is_empty() and id != inst["id"] and is_same(old["caster"], c) and str(old.get("entity", {}).get("kind", "")) == "mage_hand":
			Sp.end_instance(id)
	U.entity(ctx, "mage_hand", U.aim_cell(ctx))["unseen"] = c.has_cap("lasting_hand") and not c.has_meta("hand_seen")
	if c.has_cap("lasting_hand"):
		ctx["world"].get_or_add("on_long_rest", []).append(func() -> void: Sp.end_instance(inst["id"]))
		return {"ok": true}
	var left := {"n": 10}
	inst["auras"].append({"on_turn_end": func(_w: Dictionary, who: Node) -> void:
		if who != c:
			return
		left["n"] -= 1
		if left["n"] <= 0:
			Sp.end_instance(inst["id"])})
	return {"ok": true}


static func _spiritual_weapon(ctx: Dictionary) -> Dictionary:
	var cell := U.aim_cell(ctx)
	U.entity(ctx, "spiritual_weapon", cell)
	var r := strike(ctx["world"], ctx["self"], ctx["instance"], cell)
	return {"ok": true, "attack": r}


## Spiritual Weapon 공격: 무기 칸 인접 적 하나에 근접 주문 공격, 1d8(+1d8/슬롯 2 초과) + 주문 수정치 역장.
static func strike(world: Dictionary, caster: Node, inst: Dictionary, cell: Vector2i, target: Node = null) -> Dictionary:
	var g: Node = world["grid"]
	var Sp := load("res://scripts/rules/spellcasting.gd")
	if target == null:
		for o: Node in g.creatures():
			if not o.dead and caster.is_hostile_to(o) and g.distance(cell, g.cell_of(o)) <= 1:
				target = o
				break
	if target == null:
		return {}
	var pushed: Variant = Sp.push_ability(caster, str(inst.get("spell", "spiritual_weapon")))  # 멀티클래스: 그 주문 클래스의 능력
	var dice := "%dd8%+d" % [1 + maxi(int(inst.get("slot", 2)) - 2, 0), Sp.spell_mod(caster)]
	var atk := {"name": "Spiritual Weapon", "bonus": Sp.spell_attack_bonus(caster), "kind": "melee", "weapon": false,
		"damage": [{"dice": dice, "damage_type": "force"}], "properties": []}
	Sp.pop_ability(caster, pushed)
	return Resolver.attack(caster, target, atk, g.attack_context(caster, target))


static func _flaming_sphere(ctx: Dictionary) -> Dictionary:
	var g := U.grid(ctx)
	var cell := _free_cell_near(g, U.aim_cell(ctx))
	var e := U.entity(ctx, "flaming_sphere", cell)
	var caster: Node = ctx["self"]
	var inst: Dictionary = ctx["instance"]
	var dc := U.dc(ctx)
	inst["auras"].append({"on_turn_end": func(w: Dictionary, who: Node) -> void:
		if who.dead or g.distance(g.cell_of(who), e["cell"]) > 1 or not g.has_creature(who):
			return
		sphere_burn(w, who, inst, dc)})
	return {"ok": true}


static func sphere_burn(_w: Dictionary, t: Node, inst: Dictionary, dc: int) -> void:
	var dice := "%dd6" % (2 + maxi(int(inst.get("slot", 2)) - 2, 0))
	Resolver.save_effect([t], {"ability": "dex", "dc": dc}, [{"type": "damage", "dice": dice, "damage_type": "fire"}],
		[{"type": "damage", "dice": dice, "damage_type": "fire", "scale": 0.5}], {"source": inst["caster"]})

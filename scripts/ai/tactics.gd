extends RefCounted
## 전술 AI(구현 어려운 것 묶음 2): 단순 AI 앞에서 한 번 '좋은 수'를 찾아 쓴다. 규칙은 Combat·Physics·Spellcasting이 처리한다.
##   1. 목표 고르기: 가깝고, HP 비율이 낮고, 집중 중인 시전자를 먼저(쓰러진 적은 어려움에서만 — finish_target).
##   2. 위험 지형 밀치기(파티 AI만 — 적은 밀치기를 쓰지 않음): 인접 적을 2단계 이상 낙하나 피해 표면으로 밀 수 있으면(성공 확률 35% 이상) 보너스 행동으로 민다.
##   3. 환경 해법(hazards.gd): 기름통·화약통·매단 짐(적 2명↑) · 쐐기(바위 길)·받침(무너짐 — 적 1명↑)을, 효과 칸에 적이 아닌 생물이 없으면 쏜다(몬스터도 원거리 행동으로).
##   4. 고지: 원거리 공격자는 이동력 안에서 2단계 이상 높고, 목표가 사거리·시야 안이며, 적과 붙지 않는 칸으로 먼저 간다.
##   5. 물약: 파티원은 HP 30% 이하이고 물약이 있으면 보너스 행동으로 마신다.

const Combat := preload("res://scripts/rules/combat.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Physics := preload("res://scripts/rules/physics.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const MF := preload("res://scripts/rules/monster_factory.gd")
const ZoneEscape := preload("res://scripts/rules/zone_escape.gd")
const Difficulty := preload("res://scripts/rules/difficulty.gd")
const Hazards := preload("res://scripts/ai/hazards.gd")


## 목표 점수(낮을수록 먼저): 거리 + HP 비율×4 − 집중 중이면 2(+ 몬스터 역할 가중치 — role_score).
static func pick_target(world: Dictionary, c: Node) -> Node:
	var grid: Node = world["grid"]
	var best: Node = null
	var best_s := INF
	var role := role_of(c, world)
	var smart := intelligence_ok(c)
	var pins := pinned_by(world, c)
	var fin := finish_target(world, c)
	if fin != null:
		return fin
	for o: Node in grid.creatures():
		if o.dead or o.is_down() or not c.is_hostile_to(o) or o.has_flag("ethereal"):
			continue
		if load("res://scripts/rules/resolver.gd").can_attack(c, o) != "":
			continue  # 매혹한 상대 등 공격할 수 없는 대상은 고르지 않는다
		var s: float = role_score(world, c, o, role, smart) - focus_bonus(world, c, o, smart) + ZoneEscape.out_of_leash(world, c, o)
		if not grid.can_see(c, o):
			s += 3.0
		if o.has_condition("boss_ward"):
			s += 6.0  # 수호막이 걷힐 때까지 부하부터(boss.gd)
		if not pins.is_empty() and grid.distance_between(c, o) > Combat.reach_of(c):
			s += (OA_WEIGHT if smart else OA_WEIGHT * 0.5) * pins.size()  # 떠나면 기회 공격(감사 P1 — BG3 AI는 위험을 본다)
		if s < best_s:
			best_s = s
			best = o
	return best


## 기회 공격 위험 한 번의 목표 점수 무게(거리 1칸 ≈ 1). 붙어 있는 적을 두고 먼 약한 적에게 가려면 그만큼 더 매력적이어야 한다.
const OA_WEIGHT := 4.0


## 지금 자리를 떠나면 기회 공격을 할 적들(Combat._provokers와 같은 조건 — 이탈했으면 없음).
static func pinned_by(world: Dictionary, c: Node) -> Array:
	var grid: Node = world["grid"]
	if c.turn.get("disengaged", false):
		return []
	var out: Array = []
	for e: Node in grid.creatures():
		if e == c or e.dead or not e.is_hostile_to(c) or not e.can_react() or e.has_meta("no_opportunity_until"):
			continue
		if e.has_meta("monster"):
			if preload("res://scripts/rules/monster_factory.gd").melee_reach(e) <= 0:
				continue
		elif e.active_set != "melee" or Combat.is_ranged_weapon(Combat.weapon_data(e.weapon("main"))):
			continue
		if grid.distance_between(c, e) <= Combat.reach_of(e) and grid.can_see(e, c):
			out.append(e)
	return out


# ---------- 몬스터 역할(2026-12-05 — BG3식 행동 차이, 데이터 ai.role, 없으면 melee) ----------
# 역할마다 목표 점수의 가중치만 바꾼다(규칙·수치는 그대로).
#   melee(기본): 거리 + HP 비율×4 − 집중 2
#   brute 돌격: 가장 가까운 적(거리×1.5, HP 비율×2)
#   skirmisher 견제: 거리를 덜 보고(×0.5) 갑옷이 가벼운·시전하는 적을 노림
#   assassin 암살: 약한 후열 — HP 비율×6, 낮은 AC, 시전자 −2, 거리 ×0.5
#   caster 시전: 집중 중인 적 −4, 적이 뭉친 곳(대상 2칸 안 다른 적마다 −1)
#   support 지원: 아군을 위협하는 적(아군 옆에 붙은 적 −2), 집중 −3
#   defender 방어: 아군 옆에 붙은 적(붙은 아군마다 −3), 거리×1.2
# 지능 4 이하(짐승 등)는 집중을 알아보지 못하고(집중 가중치 없음) 몰아치기를 덜 한다(HP 비율 가중치 절반).
const ROLES := ["melee", "brute", "skirmisher", "assassin", "caster", "support", "defender", "archer"]


## 역할: 데이터 ai.role. 옛 style(고블린 skirmisher)은 난이도의 roles가 켜졌을 때만 역할로 읽는다(2026-12-24 난이도 올리기 — 전에는 어려움만).
static func role_of(c: Node, world: Dictionary = {}) -> String:
	var m: Variant = c.get_meta("monster") if c.has_meta("monster") else null
	if not (m is Dictionary):
		return "melee"
	var ai: Dictionary = (m as Dictionary).get("ai", {})
	var r := str(ai.get("role", ""))
	if r == "" and bool(Difficulty.of(world)["roles"]):
		r = str(ai.get("style", ""))
	return r if r in ROLES else "melee"


## 몰아치기(난이도 focus): 이번 라운드에 동료가 이미 때린 상대일수록 먼저(두 번까지). 지능이 낮은 짐승은 절반.
static func focus_bonus(world: Dictionary, c: Node, o: Node, smart: bool) -> float:
	if not c.has_meta("monster") or world.get("turns") == null:
		return 0.0
	var m: Dictionary = o.get_meta("focused", {})
	if int(m.get("round", -1)) != int(world["turns"].round_number) or m.get("team", "") != c.team:
		return 0.0
	return float(Difficulty.of(world)["focus"]) * minf(float(m["n"]), 2.0) * (1.0 if smart else 0.5)


## 몬스터가 이 상대를 때렸다(focus_bonus가 읽는다)
static func mark_focus(world: Dictionary, c: Node, o: Node) -> void:
	var r := int(world["turns"].round_number) if world.get("turns") != null else 0
	var m: Dictionary = o.get_meta("focused", {})
	var same: bool = int(m.get("round", -1)) == r and m.get("team", "") == c.team
	o.set_meta("focused", {"round": r, "team": c.team, "n": (int(m["n"]) if same else 0) + 1})


## 쓰러진 상대를 끝내려 드나(난이도 finish — BG3 Tactician): 닿는 곳에 쓰러진 이가 있고 닿는 곳에 선 적이 없을 때만.
static func finish_target(world: Dictionary, c: Node) -> Node:
	if not c.has_meta("monster") or c.team == "party" or not bool(Difficulty.of(world)["finish"]) or not intelligence_ok(c):
		return null
	var grid: Node = world["grid"]
	var reach: int = MF.melee_reach(c)
	var found: Node = null
	for o: Node in grid.creatures():
		if o.dead or not c.is_hostile_to(o) or grid.distance_between(c, o) > reach:
			continue
		if not o.is_down():
			return null
		found = o
	return found


static func intelligence_ok(c: Node) -> bool:
	return int(c.abilities.get("int", 10)) > 4


static func role_score(world: Dictionary, c: Node, o: Node, role: String, smart: bool = true) -> float:
	var grid: Node = world["grid"]
	var dist := float(grid.distance_between(c, o))
	var hpf := float(o.hp) / maxf(o.hp_max, 1)
	var conc := 0.0 if o.concentration.is_empty() or not smart else 1.0
	var hw := 1.0 if smart else 0.5
	var caster: bool = not o.spells.is_empty()
	match role:
		"brute":
			return dist * 1.5 + 2.0 * hw * hpf - 1.0 * conc
		"skirmisher":
			return dist * 0.8 + 4.0 * hw * hpf - 2.0 * conc + 0.2 * (o.ac() - 12) - (1.0 if caster else 0.0)
		"assassin":
			return dist * 0.5 + 6.0 * hw * hpf - 2.0 * conc + 0.3 * (o.ac() - 12) - (2.0 if caster else 0.0)
		"caster":
			return dist * 0.7 + 3.0 * hw * hpf - 4.0 * conc - _foes_near(grid, c, o, 2)
		"archer":  # 가까운 쪽보다 무른 쪽·주문 쓰는 쪽, 제 편이 붙들고 있는 쪽
			return dist * 0.4 + 4.0 * hw * hpf - 2.0 * conc + 0.3 * (o.ac() - 12) - (2.0 if caster else 0.0) - 0.5 * _allies_engaged(grid, c, o)
		"support":
			return dist * 0.8 + 3.0 * hw * hpf - 3.0 * conc - 2.0 * _allies_engaged(grid, c, o)
		"defender":
			return dist * 1.2 + 3.0 * hw * hpf - 2.0 * conc - 3.0 * _allies_engaged(grid, c, o)
	return dist + 4.0 * hw * hpf - 2.0 * conc


## 대상 둘레 r칸 안 다른 적(c 편이 보기에)의 수
static func _foes_near(grid: Node, c: Node, o: Node, r: int) -> int:
	var n := 0
	for x: Node in grid.creatures():
		if x != o and not x.dead and not x.is_down() and c.is_hostile_to(x) and grid.distance_between(x, o) <= r:
			n += 1
	return n


## 대상이 붙어 있는(1칸) c의 아군 수(c 자신 빼고)
static func _allies_engaged(grid: Node, c: Node, o: Node) -> int:
	var n := 0
	for x: Node in grid.creatures():
		if x != c and not x.dead and not x.is_down() and not c.is_hostile_to(x) and x.team == c.team and grid.distance_between(x, o) <= 1:
			n += 1
	return n


## 턴 앞부분에 한 번: 쓸 만한 수가 있으면 쓰고 true
static func pre_turn(world: Dictionary, c: Node) -> bool:
	var used := false
	if _drink(world, c):
		used = true
	if _shove_hazard(world, c):
		used = true
	if Hazards.try(world, c):
		used = true
	if _high_ground(world, c):
		used = true
	return used


## 속박을 풀려고 행동을 쓸 만한가(2026-12-25, 기획서 A13). 전에는 가망이 없어도(힘 −2에 DC 17) 매 턴 몸부림만 쳤다 —
## 속박 주문 하나가 우두머리를 전투 내내 세워 두었다. 풀 확률이 35%가 안 되고 닿는 적이 있으면 그 적을 친다.
const ESCAPE_MIN := 0.35


static func should_escape(world: Dictionary, c: Node) -> bool:
	var params: Dictionary = Combat.escapable_from(c).get("params", {})
	if params.is_empty():
		return false
	var bonus := maxi(c.ability_mod("str") + int(c.skill_bonuses.get("athletics", 0)), c.ability_mod("dex") + int(c.skill_bonuses.get("acrobatics", 0)))
	if clampf((21.0 + bonus - float(params["escape_dc"])) / 20.0, 0.0, 1.0) >= ESCAPE_MIN:
		return true
	return _foe_in_reach(world, c) == null


static func _foe_in_reach(world: Dictionary, c: Node) -> Node:
	var grid: Node = world["grid"]
	for o: Node in grid.creatures():
		if not o.dead and not o.is_down() and c.is_hostile_to(o) and grid.distance_between(c, o) <= Combat.reach_of(c) and Resolver.can_attack(c, o) == "":
			return o
	return null


## 물약은 편을 가리지 않는다(2026-12-25, 기획서 B9): 적도 제 가방에 물약이 있으면 마신다. 머리가 나쁜 짐승은 가방이 없다.
static func _drink(world: Dictionary, c: Node) -> bool:
	if float(c.hp) / maxf(c.hp_max, 1) > (0.5 if c.has_meta("monster") else 0.3) or int(c.turn.get("bonus", 0)) <= 0:
		return false
	for item: String in ["potion_of_healing", "potion_of_greater_healing", "potion_of_superior_healing"]:
		if Interact.count(world, item, c) > 0:
			var r := Combat.drink_potion(c, RulesDB.get_entry("item", item).get("effects", []), null, world)
			if r.get("ok", false):
				Interact.take(world, item, 1, c)
				return true
	return false


static func _hazard(grid: Node, cell: Vector2i) -> bool:
	return cell_danger(grid, cell) > 0


## 표면 위험도(AI): 피해 효과 수, 피해를 주는 상태(연소 등 — 턴 시작 피해 훅)를 거는 효과도 센다. 0 = 안전.
## 내성 표면(얼음·기름·마름쇠·악취 구름 — save.on_fail)도 같은 방식으로 세고, 해로운 상태(SRD 상태 이상·음수 수정치 — 넘어짐·중독·실명·산)도 1로 센다.
static func surface_danger(sid: String) -> int:
	if sid == "":
		return 0
	var def := RulesDB.get_entry("surface", sid)
	var n := 0
	var effs: Array = def.get("on_enter_or_turn_start", []) + def.get("on_move", []) + def.get("on_turn_start", []) \
		+ def.get("save", {}).get("on_fail", [])
	for e: Dictionary in effs:
		if e.get("type", "") == "damage":
			n += 1
		elif e.get("type", "") == "apply_condition":
			n += condition_danger(str(e.get("id", "")))
	return n


## 상태 위험도(AI): 턴 시작·끝 피해 훅마다 1, 피해 훅이 없어도 해로운 상태(SRD 상태 이상·음수 수정치)면 1.
static func condition_danger(cid: String) -> int:
	var cd := RulesDB.get_entry("condition", cid)
	if cd.is_empty():
		return 0
	var n := 0
	for h: Dictionary in cd.get("hooks", {}).get("on_turn_start", []) + cd.get("hooks", {}).get("on_turn_end", []):
		if h.get("type", "") == "damage":
			n += 1
	if n > 0:
		return n
	if str(cd.get("category", "")) == "srd":
		return 1
	for m: Variant in cd.get("modifiers", []):
		if m is Dictionary and int(m.get("add", 0)) < 0:
			return 1
	return 0


## 칸 위험도(AI): 지면 표면 + 구름(악취 구름·안개·어둠 등). 걸린 상태에 면역이면 세지 않는 것은 아직 없음.
static func cell_danger(grid: Node, cell: Vector2i) -> int:
	return surface_danger(grid.surface_id(cell)) + surface_danger(grid.cloud_id(cell))


static func _shove_hazard(world: Dictionary, c: Node) -> bool:
	# 적은 밀치기를 쓰지 않는다(사용자 결정 2026-11-22). 파티 AI(자동 전투)만 쓴다.
	if c.team != "party" or c.has_meta("monster") or int(c.turn.get("bonus", 0)) <= 0:
		return false
	var grid: Node = world["grid"]
	for o: Node in grid.creatures():
		if o.dead or not c.is_hostile_to(o) or grid.distance_between(c, o) > 1:
			continue
		var p := Physics.preview_shove(grid, c, o)
		if not p.get("valid", false) or float(p.get("chance", 0.0)) < 0.35:
			continue
		if int(p["fall_levels"]) >= 2 or _hazard(grid, p["landing"]):
			return Combat.shove(world, c, o).get("ok", false)
	return false


static func _high_ground(world: Dictionary, c: Node) -> bool:
	var grid: Node = world["grid"]
	var ranged := false
	if c.has_meta("monster"):
		for a: Dictionary in MF.actions(c):
			ranged = ranged or a.get("kind", "") in ["ranged", "both"]
	else:
		var role := str(RulesDB.get_entry("class", c.class_id).get("ai_role", "melee"))  # 클래스 데이터 ai_role
		ranged = c.weapon_sets.get("ranged", {}).get("main", "") != "" and role in ["ranged", "caster"]
	if not ranged or int(c.turn.get("movement", 0)) <= 0 or Combat.is_threatened(world, c):
		return false
	var target := pick_target(world, c)
	if target == null:
		return false
	var here: int = grid.height(grid.cell_of(c))
	var budget: int = int(c.turn["movement"])
	var allies: Array = grid.creatures().filter(func(o: Node) -> bool: return o != c and not o.is_hostile_to(c))
	var best := Vector2i(-1, -1)
	var best_h := here + 1
	var o: Vector2i = grid.cell_of(c)
	var costs = null  # 이동력 안에 닿는 칸(처음 필요할 때 한 번에 — path_costs)
	for dy in range(-budget, budget + 1):
		for dx in range(-budget, budget + 1):
			var n := o + Vector2i(dx, dy)
			if not grid.in_bounds(n) or grid.blocks_movement(n) or grid.creature_at(n) != null:
				continue
			var h: int = grid.height(n)
			if h <= best_h or grid.distance(n, grid.cell_of(target)) > 12 or not grid.has_line_of_sight(n, grid.cell_of(target)):
				continue
			var near_foe := false
			for f: Node in grid.creatures():
				if not f.dead and c.is_hostile_to(f) and grid.distance(grid.cell_of(f), n) <= 1:
					near_foe = true
			if near_foe:
				continue
			if costs == null:
				costs = grid.path_costs(c, allies, {}, budget)["g"]
			if not costs.has(n):
				continue
			best = n
			best_h = h
	if best.x < 0:
		return false
	return Combat.move(world, c, best).get("ok", false)

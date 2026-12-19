extends RefCounted
## AI 환경 해법(2026-12-19 — 사용자 '남은 것': 적이 장치를 쓰지 않던 것). tactics.gd 3번(폭발물)을 넓혔다.
##   쏠 물체: 내용물(기름통 — 반지름 + 1), burst(화약통·매단 짐·해 조각 — 반지름), on_break 연결(쐐기 → 바위 굴러갈 길, 받침 → 무너질 칸).
##   효과 칸 안에 적이 아닌 생물(자신·아군·중립)이 하나라도 있으면 고르지 않는다(묶인 피난민을 바위로 치지 않게).
##   적 수가 굴러가는 바위·무너짐은 1명↑, 나머지는 2명↑일 때. 적이 많은 것, 같으면 가까운 것.
##   파티 AI는 원거리 무기 묶음으로(Combat.attack_object), 몬스터는 원거리 행동으로(CombatMonster.monster_attack_object).

const Area := preload("res://scripts/rules/area.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const CombatMonster := preload("res://scripts/rules/combat_monster.gd")
const Contraptions := preload("res://scripts/rules/contraptions.gd")
const MF := preload("res://scripts/rules/monster_factory.gd")


static func effect_cells(world: Dictionary, cell: Vector2i, obj: Dictionary) -> Dictionary:
	var grid: Node = world["grid"]
	var cells := {}
	var big := false  # 굴러가는 바위·무너짐(적 하나만 있어도 쏠 만하다)
	if obj.has("contents"):
		for p in Area.circle(grid, cell, int(obj["contents"].get("radius", 0)) + 1):
			cells[p] = true
	if obj.has("burst"):
		for p in Area.circle(grid, cell, int(obj["burst"].get("radius", 1))):
			cells[p] = true
	for link: Dictionary in obj.get("on_break", []):
		if link.has("roll"):
			for p in Contraptions.roll_path(grid, str(link["roll"])):
				cells[p] = true
			big = true
		if link.has("collapse"):
			for e: Dictionary in world.get("collapses", []):
				if str(e.get("id", "")) == str(link["collapse"]) and not e.get("done", false):
					for q: Array in e.get("cells", []):
						cells[Vector2i(int(q[0]), int(q[1]))] = true
					big = true
	return {"cells": cells, "big": big}


## 쏠 만한 물체 칸(없으면 (-1, -1)). reach > 0이면 사거리(높이 보정 effective_range)·시야 안의 것만.
static func pick(world: Dictionary, c: Node, reach: int = 0) -> Vector2i:
	var grid: Node = world["grid"]
	var best := Vector2i(-1, -1)
	var best_n := 0
	var best_d := 999
	var here: Vector2i = grid.cell_of(c)
	for cell: Vector2i in grid.objects.keys():
		var obj: Dictionary = grid.objects[cell]
		if not (obj.has("contents") or obj.has("burst") or obj.has("on_break")):
			continue
		if reach > 0 and (grid.distance(here, cell) > grid.effective_range(c, cell, reach) or not grid.has_line_of_sight(here, cell)):
			continue
		var eff := effect_cells(world, cell, obj)
		var cells: Dictionary = eff["cells"]
		if cells.is_empty():
			continue
		var foes := 0
		var bad := false
		for o: Node in grid.creatures():
			if o.dead:
				continue
			var inside := false
			for oc: Vector2i in grid.occupied_cells(o):
				if cells.has(oc):
					inside = true
			if not inside:
				continue
			if c.is_hostile_to(o) and not o.is_down():
				foes += 1
			elif not c.is_hostile_to(o):
				bad = true
				break
		if bad or foes < (1 if eff["big"] else 2):
			continue
		var dist: int = grid.distance(here, cell)
		if foes > best_n or (foes == best_n and dist < best_d):
			best = cell
			best_n = foes
			best_d = dist
	return best


## 쏠 물체가 있으면 쏜다(행동 하나). 쐈으면 true.
static func try(world: Dictionary, c: Node) -> bool:
	if int(c.turn.get("action", 0)) <= 0:
		return false
	if c.has_meta("monster"):
		var best_id := ""
		var best_r := -1
		for a: Dictionary in MF.actions(c):
			if a.get("type", "") == "attack" and str(a.get("kind", "")) in ["ranged", "both"] and int(a.get("range_tiles", [0])[0]) > best_r:
				best_r = int(a.get("range_tiles", [0])[0])
				best_id = str(a["id"])
		if best_id == "":
			return false
		var mcell := pick(world, c, best_r)
		return mcell.x >= 0 and CombatMonster.monster_attack_object(world, c, best_id, mcell).get("ok", false)
	var ranged: String = c.weapon_sets.get("ranged", {}).get("main", "")
	if ranged == "":
		return false
	var cell := pick(world, c, int(RulesDB.get_entry("weapon", ranged).get("range_tiles", [12])[0]) if RulesDB.has_entry("weapon", ranged) else 12)
	if cell.x < 0:
		return false
	if c.active_set != "ranged":
		Combat.switch_weapon_set(c)
	return Combat.attack_object(world, c, cell).get("ok", false)

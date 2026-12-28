extends RefCounted
## 저장에서 맵 데이터·명세만으로는 다시 지을 수 없는 것(2026-12-27 저장 점검). save_game.gd가 부른다.
##   1) 놀던 중 생긴 생물: 소환수(사역마·이계의 탈것·일으킨 시체·레인저의 동료)와 싸움에 불려 온 적(encounters.gd).
##      몬스터 데이터 사본째 적는다(슬롯·레벨·난이도로 고친 수치가 그 안에 있다). 상태·HP·소지품은 save_game이 여느 생물처럼 덮는다.
##   2) 긴 휴식까지 가는 감각·기능(셋째 눈·시대에 대한 지식): 메타만 적혀 있고 값은 명세로 다시 지을 때 사라진다.
##   3) 끝난 주문에 매인 상태·수정치: 다시 걸지 않는 주문(내성·소환)이 남긴 것은 '긴 휴식까지'로 바꾼다(changes/9_validation.md).
## 소환수는 맵을 옮기면 따라오지 않는다 — 떠난 맵의 상태(full = false)에는 적지 않는다.

const NUMBERS := ["ac_base", "proficiency_bonus", "attacks_per_action", "altitude"]
const METAS := ["summon_until", "summon_turns", "animated", "ranger_companion", "bonus_damage", "home_zone", "monster_spell_dc", "monster_spell_attack"]


## 다시 지을 수 없는 생물이면 적을 것, 아니면 {}
static func pack(world: Dictionary, c: Node, full: bool) -> Dictionary:
	if not c in world.get("summons", []) or not c.has_meta("monster"):
		return {}
	var by: Variant = c.get_meta("summoner") if c.has_meta("summoner") else null
	if c.has_meta("summoner") and (not full or c.dead or not is_instance_valid(by)):
		return {}
	var out := {"monster": c.get_meta("monster").duplicate(true), "by": str(by.name) if by is Node else "", "type": str(c.creature_type), "metas": {}}
	for k: String in NUMBERS:
		out[k] = int(c.get(k))
	for k: String in METAS:
		if c.has_meta(k):
			out["metas"][k] = c.get_meta(k)
	return out


## 저장에 적힌 '놀던 중 생긴 생물'을 다시 세운다(수치·상태는 restore가 이어서 덮는다).
static func unpack(world: Dictionary, saved: Dictionary, by_name: Dictionary) -> void:
	var grid: Node = world["grid"]
	for n: String in saved:
		var x: Dictionary = saved[n].get("made", {})
		if x.is_empty() or by_name.has(n) or not saved[n].get("cell") is Array:
			continue
		var by: Node = by_name.get(str(x["by"]))
		if str(x["by"]) != "" and by == null:
			continue  # 부른 이가 이제 없다
		var id := str(x["monster"].get("id", ""))
		if not RulesDB.has_entry("monster", id):
			continue
		var c: Node = load("res://scripts/rules/monster_factory.gd").spawn(id, str(saved[n].get("team", "enemy")))
		c.name = n
		c.creature_type = str(x["type"])
		c.set_meta("monster", x["monster"])
		for k: String in NUMBERS:
			c.set(k, int(x[k]))
		for k: String in x["metas"]:
			var v: Variant = x["metas"][k]
			c.set_meta(k, int(v) if v is float else v)
		grid.place(c, Vector2i(int(saved[n]["cell"][0]), int(saved[n]["cell"][1])), int(c.get_meta("cells", 1)))
		if by != null:
			load("res://scripts/rules/effects/summon.gd").bind(world, c, by)
		else:
			world.get_or_add("summons", []).append(c)
		by_name[n] = c


## 긴 휴식까지 가는 감각·기능을 메타에서 되살린다(명세로 다시 지은 뒤 — 불러오기·장비 갈아입기)
static func temp_gifts(c: Node) -> void:
	for sk: String in c.get_meta("temp_skills", []):
		if not c.skill_bonuses.has(sk):
			c.skill_bonuses[sk] = c.proficiency_bonus
	for sn: String in c.get_meta("temp_senses", []):
		if not c.senses.has(sn):
			c.senses.append(sn)
	if c.has_meta("base_darkvision"):
		c.set_meta("base_darkvision", c.darkvision_tiles)
		c.darkvision_tiles = maxi(c.darkvision_tiles, 24)
		if not c.senses.has("darkvision"):
			c.senses.append("darkvision")


## 상태·수정치에서 저장할 때의 주문 번호를 뗀다. 번호는 켤 때마다 새로 매기므로 두면 엉뚱한 주문이 끝날 때 같이 걷힌다.
static func unlink(x: Dictionary) -> void:
	var params: Dictionary = x.get("params", {})
	if not params.has("instance") and not x.has("instance"):
		return
	params.erase("instance")
	x.erase("instance")
	x.erase("holders")
	if int(x.get("turns_left", -1)) < 0:
		x["until_long_rest"] = true


## 저장된 칸이 지금 맵에서 못 서는 땅이면(맵이 고쳐져 벽·허공이 됨) 가장 가까운 설 수 있는 칸 — 불러온 일행이 갇히지 않게(2026-12-27).
## 못 찾으면(열두 칸 안) 그 칸 그대로.
static func standable(grid: Node, c: Vector2i) -> Vector2i:
	if not grid.in_bounds(c) or not _shut(grid, c):
		return c
	var best := c
	var bd := 1e9
	for dy in range(-12, 13):
		for dx in range(-12, 13):
			var n := c + Vector2i(dx, dy)
			var d := Vector2(dx, dy).length()
			if d < bd and grid.in_bounds(n) and not _shut(grid, n) and grid.creature_at(n) == null:
				bd = d
				best = n
	return best


static func _shut(grid: Node, c: Vector2i) -> bool:
	return grid.has_flag(c, "wall") or grid.has_flag(c, "impassable")

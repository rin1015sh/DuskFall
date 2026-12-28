extends RefCounted
## 함정·자물쇠·살펴보기(룰북 5단계 '함정·자물쇠·살펴보기', 2단계 보이는 굴림). 상태 없음 — 상태는 world에.
##   world["traps"]: [{"id","cell","dc_find","dc_disarm","save":{"ability","dc"},"effects":[...],"radius","state":"armed|disarmed|spent",
##                     "found": bool, "checked": {생물: true}, "retry_blocked": bool}]
##   world["examines"]: [{"id","cell","ability","skill","dc","success":{...},"fail":{...},"done": bool}]
##   소지품은 캐릭터마다 c.inventory(아래 '소지품'), 캠프 보관함은 world["stash"]
## 자물쇠는 물체의 "lock": {"dc", "key", "locked"}.
## 도구 숙련은 없다 — 자물쇠·함정은 손재주(민첩)로 통일(5단계 결정 1).

const CheckParts := preload("res://scripts/rules/check_parts.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Area := preload("res://scripts/rules/area.gd")
const Stealth := preload("res://scripts/rules/stealth.gd")
const Goals := preload("res://scripts/rules/goals.gd")
const Doors := preload("res://scripts/rules/doors.gd")

## 함정 자동 지각 반경(5단계: 3칸, 함정마다 캐릭터별 1회)
const PERCEIVE_TILES := 3
const THIEVES_TOOLS := "thieves_tools"
const DISARM_KIT := "trap_disarm_kit"


# ---------- 소지품(BG3식: 캐릭터마다 — 사용자 결정 2026-11-23) ----------
## 생물의 c.inventory {아이템 ID: 개수}. 금화도 아이템 gold(캐릭터마다). c를 주면 그 캐릭터만, 안 주면 파티 전체.
## 받는 사람을 안 정하면 world["active"](화면에서 고른 캐릭터) → 첫 파티원. 파티가 없으면 캠프 보관함(world["stash"]).
## 캠프 보관함: 어디서나 보낼 수 있고(BG3 '캠프로 보내기'), 꺼내기는 캠프에서만.

static func party_members(world: Dictionary) -> Array:
	return world.get("party", []).filter(func(p: Variant) -> bool: return p is Node and is_instance_valid(p))


static func receiver(world: Dictionary) -> Node:
	var a: Variant = world.get("active")
	var party := party_members(world)
	if a is Node and is_instance_valid(a) and a in party:
		return a
	for p: Node in party:
		if not p.dead:
			return p
	return party[0] if not party.is_empty() else null


static func count(world: Dictionary, item: String, c: Node = null) -> int:
	if c != null:
		return int(c.inventory.get(item, 0))
	var n := 0
	for p: Node in party_members(world):
		n += int(p.inventory.get(item, 0))
	return n


static func give(world: Dictionary, item: String, n: int = 1, c: Node = null) -> void:
	var who := c if c != null else receiver(world)
	if who == null:
		stash_add(world, item, n)
		return
	who.inventory[item] = int(who.inventory.get(item, 0)) + n
	if int(who.inventory[item]) <= 0:
		who.inventory.erase(item)
	update_load(who)


## 새로 얻음(줍기·전리품·대화 보상·상점·주문으로 생김): give + 획득 알림 신호. 파티 안에서 옮기기는 give만 쓴다.
static func gain(world: Dictionary, item: String, n: int = 1, c: Node = null) -> void:
	give(world, item, n, c)
	if n > 0:
		EventBus.on_item_gained.emit(c if c != null else receiver(world), item, n)


## c를 주면 그 캐릭터에게서만, 안 주면 파티 전체에서(고른 캐릭터 먼저). 모자라면 아무것도 빼지 않고 false.
static func take(world: Dictionary, item: String, n: int = 1, c: Node = null) -> bool:
	if count(world, item, c) < n:
		return false
	var order: Array = [c] if c != null else [receiver(world)] + party_members(world)
	var need := n
	for p: Variant in order:
		if need <= 0:
			break
		if p == null:
			continue
		var have := int(p.inventory.get(item, 0))
		var k := mini(have, need)
		if k > 0:
			give(world, item, -k, p)
			need -= k
	return true


## 캐릭터끼리 넘기기(BG3 끌어다 놓기). 무게 한계는 보여 주기만 한다(룰북에 초과 벌칙 없음).
static func transfer(world: Dictionary, from: Node, to: Node, item: String, n: int = 1) -> bool:
	if from == to or not take(world, item, n, from):
		return false
	give(world, item, n, to)
	return true


static func stash_count(world: Dictionary, item: String) -> int:
	return int(world.get("stash", {}).get(item, 0))


static func stash_add(world: Dictionary, item: String, n: int = 1) -> void:
	if not world.has("stash"):
		world["stash"] = {}
	world["stash"][item] = stash_count(world, item) + n
	if int(world["stash"][item]) <= 0:
		world["stash"].erase(item)


## 캠프로 보내기(어디서나).
static func send_to_stash(world: Dictionary, c: Node, item: String, n: int = 1) -> bool:
	if not take(world, item, n, c):
		return false
	stash_add(world, item, n)
	return true


## 바닥에 버리기(BG3): 발밑에 '떨어진 물건' 무더기로(전리품 창으로 다시 줍는다 — Combat.drop_item).
static func drop_on_ground(world: Dictionary, c: Node, item: String, n: int = 1) -> bool:
	if not world.has("grid") or n <= 0 or not take(world, item, n, c):
		return false
	drop_pile(world, world["grid"].cell_of(c), item, n)
	update_load(c)
	load("res://scripts/rules/plates.gd").update(world)  # 무거운 물건을 압력판에 내려놓으면 눌린다(BG3)
	return true


static func drop_pile(world: Dictionary, cell: Vector2i, item: String, n: int) -> void:
	var grid: Node = world["grid"]
	var at: Vector2i = load("res://scripts/rules/combat.gd").drop_item(grid, cell, item)
	if n > 1:
		var pile: Dictionary = grid.object_at(at).duplicate(true)
		pile["loot"][item] = int(pile["loot"].get(item, 0)) + n - 1
		grid.place_object(at, pile)


## 보관함에서 꺼내기(캠프에서만).
static func take_from_stash(world: Dictionary, c: Node, item: String, n: int = 1) -> bool:
	if not world.get("at_camp", false) or stash_count(world, item) < n:
		return false
	stash_add(world, item, -n)
	give(world, item, n, c)
	return true


## 소지품 무게(kg, 장비 포함)와 운반 한계(SRD: 근력 × 15파운드 = 근력 × 6.8kg).
static func carried_kg(c: Node) -> float:
	var total := 0.0
	for item: String in c.inventory:
		total += _item_kg(item) * int(c.inventory[item])
	for slot: String in c.equipment:
		if str(c.equipment[slot]) != "":
			total += _item_kg(str(c.equipment[slot]))
	return total


## 운반 한계(BG3식): 이 무게를 넘으면 '짐 매우 무거움'. 무게 상태는 상태 데이터 load_fraction(운반량에 대한 비율)이 정한다.
static func capacity_kg(c: Node) -> float:
	return load_limit_kg(c, "heavily_encumbered")


## BG3 운반량 = (40 + 10 × 근력) kg × 배율(가장 큰 것 하나 — bg3.wiki Carrying capacity). 상태마다 그 비율을 넘으면 건다(무거움 80%·매우 무거움 93.33%).
static func carry_capacity_kg(c: Node) -> float:
	var mult := 1.0
	if c.has_cap("aspect_bear"):
		mult = maxf(mult, 2.0)  # 짐승의 면모: 곰 — 운반 두 배
	if c.has_cap("carry_quarter_more"):
		mult = maxf(mult, 1.25)  # 탐욕의 품(거인): 운반 +25%
	# BG3: 근력이 바뀌면 운반량도(영약 하한 — 감사 P2), 커짐 ×1.25·작아짐 ×0.75 등 modify carry_mult — 가장 큰 배율 하나
	var mults: Array = [mult] if mult > 1.0 else []
	for m: Dictionary in c.extra_modifiers:
		if str(m["effect"].get("stat", "")) == "carry_mult":
			mults.append(float(m["effect"].get("value", 1.0)))
	var strength := maxi(int(c.abilities.get("str", 10)), load("res://scripts/rules/consumables.gd").ability_floor(c, "str"))
	return (40.0 + 10.0 * float(strength)) * (mults.max() if not mults.is_empty() else 1.0)


static func load_limit_kg(c: Node, cond: String) -> float:
	return carry_capacity_kg(c) * float(RulesDB.get_entry("condition", cond).get("load_fraction", 1.0))


## 무게 상태를 맞춘다(소지품·장비·근력이 바뀔 때): 가장 무거운 것 하나만 건다.
static func update_load(c: Node) -> void:
	var kg := carried_kg(c)
	var want := ""
	if kg > load_limit_kg(c, "heavily_encumbered"):
		want = "heavily_encumbered"
	elif kg > load_limit_kg(c, "encumbered"):
		want = "encumbered"
	for id: String in ["encumbered", "heavily_encumbered"]:
		if id != want and c.has_condition(id):
			c.remove_condition(id)
	if want != "" and not c.has_condition(want):
		c.apply_condition(want, -1, "load")


static func _item_kg(id: String) -> float:
	for kind: String in ["item", "weapon", "armor"]:
		var e := RulesDB.get_entry(kind, id)
		if not e.is_empty():
			return float(e.get("weight_kg", 0.0))
	return 0.0


# ---------- 함정 ----------

## 파티원이 칸에 들어가면: 3칸 안 함정 자동 지각(캐릭터마다 1회), 무장된 함정 칸이면 발동.
static func on_party_enter(world: Dictionary, c: Node) -> void:
	var grid: Node = world["grid"]
	for t: Dictionary in world.get("traps", []):
		if t["state"] != "armed":
			continue
		var cell := Vector2i(int(t["cell"][0]), int(t["cell"][1]))
		if not t.get("found", false) and grid.distance(grid.cell_of(c), cell) <= PERCEIVE_TILES:
			if not t.has("checked"):
				t["checked"] = {}
			if not t["checked"].has(c.name):
				t["checked"][c.name] = true
				var r := Resolver.ability_check(c, "wis", int(t["dc_find"]), {"skill": "perception",
					"advantage": ["함정 감각"] if c.has_cap("trap_sense") else []})
				if r["success"]:
					t["found"] = true
					Dice.log_text("%s가 함정을 찾았다" % c.label())
		if cell in grid.occupied_cells(c):
			trigger(world, t, c)


## 함정 발동: 내성 효과를 범위(반경) 안 생물에게. 물건을 던지거나 공격으로 일부러 발동시킬 수도 있다.
## include_by: 일으킨 생물을 범위 밖이어도 대상에 넣는다(해제 실패 — 해제자가 맞는다).
static func trigger(world: Dictionary, t: Dictionary, by: Node = null, include_by: bool = false) -> void:
	if t["state"] != "armed":
		return
	t["state"] = "spent"
	var grid: Node = world["grid"]
	var cell := Vector2i(int(t["cell"][0]), int(t["cell"][1]))
	var cells := Area.circle(grid, cell, int(t.get("radius", 0)))
	var targets := Area.creatures_in(grid, cells)
	if include_by and by != null and not by in targets:
		targets.append(by)
	Dice.log_text("함정이 발동했다")
	var save: Dictionary = t.get("save", {})
	var fail: Array = t.get("effects", [])
	var success: Array = []
	for e: Dictionary in fail:
		if e["type"] == "damage" and t.get("half_on_save", true):
			var h := e.duplicate()
			h["scale"] = 0.5
			success.append(h)
	if save.is_empty():
		Resolver.save_effect(targets, {}, fail, [], {"in_combat": not EventBus.realtime, "trap": true})
	else:
		Resolver.save_effect(targets, {"ability": save["ability"], "dc": int(save["dc"])}, fail, success, {"in_combat": not EventBus.realtime, "trap": true})
	for e: Dictionary in fail:
		if e["type"] == "create_surface" and world.get("surfaces") != null:
			world["surfaces"].place_surface(cells, e["id"])


## 던진 물건이 떨어진 칸(cells)의 장전된 함정을 터뜨린다(BG3 — 물건을 던져 함정을 미리 터뜨리기, B7). 던진 이는 범위 밖이면 무사.
static func thrown_onto(world: Dictionary, cells: Array, by: Node = null) -> void:
	for t: Dictionary in world.get("traps", []):
		if t.get("state", "") == "armed" and Vector2i(int(t["cell"][0]), int(t["cell"][1])) in cells:
			trigger(world, t, by)


## 함정 해제(보이는 굴림, 손재주): 함정 해체 도구가 필요. 성공하면 도구가 남고, 실패하면 도구 소모 + 함정 발동.
## 같은 함정은 새 도구로 다시 시도할 수 없다 — 재시도는 영감으로만(실패 직후, opts.inspiration).
## opts: {"assist": [주사위 식], "inspiration": bool}
static func disarm(world: Dictionary, c: Node, t: Dictionary, opts: Dictionary = {}) -> Dictionary:
	if t["state"] != "armed" or not t.get("found", false):
		return {"ok": false, "reason": "해제할 함정이 없다"}
	if t.get("retry_blocked", false):
		return {"ok": false, "reason": "이 함정은 다시 시도할 수 없다"}
	if count(world, DISARM_KIT, c) <= 0:
		return {"ok": false, "reason": "함정 해체 도구가 없다"}
	var r := visible_check(world, c, "dex", "sleight_of_hand", int(t["dc_disarm"]), opts)
	if r["success"]:
		t["state"] = "disarmed"
		for item: String in t.get("yields", {}):  # 부품이 쓸 만한 함정(연금술 재료)
			gain(world, item, int(t["yields"][item]), c)
	else:
		take(world, DISARM_KIT, 1, c)
		t["retry_blocked"] = true
		trigger(world, t, c, true)
	return {"ok": true, "success": r["success"], "check": r}


# ---------- 자물쇠 ----------

## 자물쇠 따기(보이는 굴림, 손재주): 도둑 도구 필요. 실패하면 도구가 부서진다. 다른 도구로 다시 시도 가능.
## 열쇠가 있으면 굴림 없이 연다. DC는 자물쇠 등급별 10·15·20·25.
static func open_lock(world: Dictionary, c: Node, cell: Vector2i, opts: Dictionary = {}) -> Dictionary:
	var obj: Dictionary = world["grid"].object_at(cell)
	var lock: Dictionary = obj.get("lock", {})
	if lock.is_empty() or not lock.get("locked", false):
		return {"ok": false, "reason": "잠겨 있지 않다"}
	if lock.get("key", "") != "" and (count(world, lock["key"], c) > 0 or count(world, lock["key"]) > 0):  # 열쇠는 파티 누구에게 있어도
		lock["locked"] = false
		Doors.sync(world["grid"], cell)
		return {"ok": true, "success": true, "key": true}
	if count(world, THIEVES_TOOLS, c) <= 0:
		return {"ok": false, "reason": "도둑 도구가 없다"}
	var r := visible_check(world, c, "dex", "sleight_of_hand", int(lock["dc"]), opts)
	if r["success"]:
		lock["locked"] = false
		Doors.sync(world["grid"], cell)  # 문이면 이동 막힘·그림을 맞춘다(잠금이 풀려도 닫힌 채)
		Goals.complete(world, "pick_lock")
	else:
		take(world, THIEVES_TOOLS, 1, c)
	return {"ok": true, "success": r["success"], "check": r}


# ---------- 절도·목격 ----------

## 물체의 물건을 가져간다. 물체에 "owner"(세력 ID)가 있으면 소유물 — 그 세력 NPC의 시야 원뿔 안에서
## (어둠이 아닌 곳에서) 가져가면 들킨다. 들키면 world["pending_dialogue"]에 소유자 대화를 남긴다(5단계 결정 3).
## 물체: {"loot": {아이템: 개수}, "owner": 세력, "owner_dialogue": 대화 ID}
## only = 아이템 하나만(전리품 창에서 한 칸 누름), 빈 값이면 전부.
static func take_loot(world: Dictionary, c: Node, cell: Vector2i, only: String = "", unseen: bool = false) -> Dictionary:  # unseen: 보이지 않는 손이 집는다
	var grid: Node = world["grid"]
	var obj: Dictionary = grid.object_at(cell)
	if obj.get("loot", {}).is_empty():
		return {"ok": false, "reason": "가져갈 것이 없다"}
	if obj.get("lock", {}).get("locked", false):
		return {"ok": false, "reason": "잠겨 있다"}
	var witness: Node = null
	var owner: String = obj.get("owner", "")
	if owner != "" and not unseen:
		for o: Node in grid.creatures():
			if o == c or o.dead or o.is_incapacitated() or o.faction != owner:
				continue
			if Stealth.sight_of(grid, o, c) in ["bright", "dim"]:
				witness = o
				break
	var picked: Array = [only] if only != "" else obj["loot"].keys()
	var stolen := {}
	for item: String in picked:
		if obj["loot"].has(item):
			stolen[item] = int(obj["loot"][item])
			gain(world, item, int(obj["loot"][item]), c)  # 가져간 캐릭터에게
			obj["loot"].erase(item)
	if obj.has("seized"):
		load("res://scripts/rules/confiscate.gd").give_back(world, c, obj)
	update_load(c)
	if obj.get("dropped", false) and obj["loot"].is_empty():
		grid.remove_object(cell)  # 다 주운 떨어진 무더기는 없어진다
	load("res://scripts/rules/plates.gd").update(world)  # 압력판 위 물건을 주우면 올라온다
	if witness != null:
		Dice.log_text("%s가 절도를 목격했다" % witness.label())
		var worth := 0
		for item: String in stolen:
			worth += int(stolen[item]) if item == "gold" else roundi(float(load("res://scripts/rules/shop.gd").entry(item).get("price_gp", 1)) * int(stolen[item]))
		if str(obj.get("owner_dialogue", "")) != "" and not load("res://scripts/rules/item_traits.gd").disguised(c):
			world["pending_dialogue"] = {"id": obj["owner_dialogue"], "npc": witness, "reason": "theft"}
		else:
			var got: String = load("res://scripts/rules/law.gd").caught(world, c, witness, "theft", worth, stolen)  # 추궁·적대·누군지 모름(law.gd)
			if got != "hostile":
				_mark_stolen(world, owner, stolen)
			if got == "unknown":
				return {"ok": true, "stolen": true, "witness": witness, "unknown": true}
		return {"ok": true, "stolen": true, "witness": witness}
	if owner != "":
		_mark_stolen(world, owner, stolen)
		load("res://scripts/rules/item_traits.gd").fire("steal", c)
		Goals.complete(world, "steal_unseen")
	return {"ok": true, "stolen": owner != ""}


static func _mark_stolen(world: Dictionary, faction: String, items: Dictionary) -> void:
	var com := str(load("res://scripts/rules/deeds.gd").community_of(faction).get("id", ""))
	for item: String in items:
		load("res://scripts/rules/law.gd").mark_stolen(world, com, item, int(items[item]))


# ---------- 시체 ----------

## 시체 아이템: 몬스터면 corpse_<몬스터 id>, 아니면(종족이 있는 사람) 크기별 corpse_<크기>. 없으면 "".
static func corpse_item(corpse: Node) -> String:
	if corpse == null:
		return ""
	var id := ""
	if corpse.has_meta("monster"):
		id = "corpse_" + str((corpse.get_meta("monster") as Dictionary).get("id", ""))
	if not RulesDB.has_entry("item", id):
		id = "corpse_" + str(corpse.size)
	return id if RulesDB.has_entry("item", id) else ""


## 시체에서 가져갈 것: 소지품 + 착용 장비(사람 적의 무기·갑옷 — BG3처럼 시체에서 벗겨 간다). {아이템: 개수}
static func corpse_contents(corpse: Node) -> Dictionary:
	var out: Dictionary = corpse.inventory.duplicate()
	for s: String in corpse.equipment:
		var id := str(corpse.equipment[s])
		if id != "":
			out[id] = int(out.get(id, 0)) + 1
	return out


## 시체의 소지품·장비를 가져간다(only = 하나만, 빈 값이면 전부).
static func take_from_corpse(world: Dictionary, c: Node, corpse: Node, only: String = "") -> Dictionary:
	if corpse == null or not corpse.dead:
		return {"ok": false, "reason": "시체가 아니다"}
	if corpse.has_meta("spared"):
		return {"ok": false, "reason": "아직 숨을 쉰다"}
	var picked: Array = [only] if only != "" else corpse_contents(corpse).keys()
	for item: String in picked:
		if corpse.inventory.has(item):
			gain(world, item, int(corpse.inventory[item]), c)
			corpse.inventory.erase(item)
		for s: String in corpse.equipment:
			if str(corpse.equipment[s]) == item:
				gain(world, item, 1, c)
				corpse.equipment[s] = ""  # 시체라 다시 짜 맞추지 않는다(그림만 그대로)
	update_load(c)
	return {"ok": true}


## 시체를 통째로 소지품에 넣는다(사용자 요청 2026-11-30 — 무게 = 시체 아이템 무게, 무거우면 짐 상태가 붙는다).
## 시체는 맵에서 빠지고(소지품도 같이 들고 간다) 아이템 corpse_<몬스터>가 된다. 파티원 시체는 안 된다(되살리기 대상).
static func pick_up_corpse(world: Dictionary, c: Node, corpse: Node) -> Dictionary:
	var grid: Node = world["grid"]
	if corpse == null or not corpse.dead:
		return {"ok": false, "reason": "시체가 아니다"}
	if corpse in party_members(world) or corpse.team == "party":
		return {"ok": false, "reason": "동료의 시체는 넣을 수 없다"}
	var item := corpse_item(corpse)
	if item == "":
		return {"ok": false, "reason": "넣을 수 없는 시체"}
	if _item_kg(item) > capacity_kg(c) * 2.0:
		return {"ok": false, "reason": "너무 무겁다"}
	take_from_corpse(world, c, corpse)
	gain(world, item, 1, c)
	load("res://scripts/rules/witness.gd").body_taken(world, c, corpse)
	grid.remove(corpse)
	load("res://scripts/rules/story_spawns.gd").mark_gone(world, corpse, false)  # 다시 오거나 불러와도 산 채로 되살아나지 않게(2026-12-24)
	update_load(c)
	Dice.log_text("%s: %s을(를) 챙겼다" % [c.label(), _ko_name(item)])
	return {"ok": true, "item": item}


static func _ko_name(item: String) -> String:
	var nm: Dictionary = RulesDB.get_entry("item", item).get("name", {})
	return str(nm.get("ko", item))


# ---------- 살펴보기 ----------

## 살펴보기(보이는 굴림 — 연구 행동). 실패해도 진행이 막히지 않게 실패 결과를 데이터가 정한다.
static func examine(world: Dictionary, c: Node, ex: Dictionary, opts: Dictionary = {}) -> Dictionary:
	if ex.get("done", false):
		return {"ok": false, "reason": "이미 살펴봤다"}
	if not examine_open(world, ex):
		return {"ok": false, "reason": "지금은 살펴볼 수 없다"}
	var r := {"success": true, "auto": true} if int(ex["dc"]) <= 0 else visible_check(world, c, ex.get("ability", "int"), ex.get("skill", "investigation"), int(ex["dc"]), opts)  # DC 0 = 그냥 읽힌다(자연 1로 놓치지 않게)
	ex["done"] = true
	var out: Dictionary = ex.get("success" if r["success"] else "fail", {})
	for tag: String in out.get("unlock", []):
		if not world.has("dialogue_tags"):
			world["dialogue_tags"] = {}
		world["dialogue_tags"][tag] = true
	for item: String in out.get("items", []):
		gain(world, item, 1, c)
	if out.has("goal"):
		Goals.complete(world, out["goal"])
	return {"ok": true, "success": r["success"], "check": r, "result": out}


## 살펴볼 수 있나: 아직 안 했고 requires(대화 조건 문법 — 2026-12-18)가 맞는다
static func examine_open(world: Dictionary, ex: Dictionary) -> bool:
	return not ex.get("done", false) and load("res://scripts/rules/dialogue.gd").requires_met(world, ex.get("requires", []))


# ---------- 보이는 굴림 ----------

## 보이는 굴림(2단계): DC와 보너스를 먼저 보여 주고, 굴리기 전 보조 주사위(Guidance 등), 실패하면 영감으로 재굴림.
## 능력 판정이라 자연 20 자동 성공·자연 1 자동 실패.
static func visible_check(world: Dictionary, c: Node, ability: String, skill: String, dc: int, opts: Dictionary = {}) -> Dictionary:
	var out := _roll_visible(world, c, ability, skill, dc, opts)
	if out.get("success", false):
		Goals.notice(world, "check", [skill])
	return out


static func _roll_visible(world: Dictionary, c: Node, ability: String, skill: String, dc: int, opts: Dictionary) -> Dictionary:
	if opts.has("result"):
		return opts["result"]  # 화면의 판정 창에서 이미 굴리고 고친 결과(판정 실패 창)
	var assist := 0
	for dice: String in opts.get("assist", []):
		assist += Dice.roll(dice, "보조 주사위")["total"]
	var r := Resolver.ability_check(c, ability, dc, {"skill": skill, "bonus": assist, "visible": true,
		"advantage": opts.get("advantage", []), "disadvantage": opts.get("disadvantage", [])})
	load("res://scripts/rules/tutor.gd").did(world, "roll")
	r["assist"] = assist
	r["skill"] = skill
	if not r["success"] and opts.get("inspiration", false):
		return reroll(world, c, r, "inspiration")
	return r


## 판정 실패 창(2단계 보이는 굴림, 6단계 전술적 판단): 실패한 보이는 굴림에 쓸 수 있는 것.
## "inspiration": 공용 영감 1점으로 다시 굴림, "tactical_mind": check_boost_d10 태그를 준 기능의 자원 1회로 +1d10(그래도 실패면 소모 안 함).
static func reroll_options(world: Dictionary, c: Node, r: Dictionary) -> Array:
	var out: Array = []
	if r.get("success", false) or r.get("auto", false):
		return out
	if int(world.get("inspiration", 0)) > 0:
		out.append("inspiration")
	var boost_res: String = c.cap_resource("check_boost_d10")
	if c.has_cap("check_boost_d10") and boost_res != "" and c.resource(boost_res) > 0 and int(r.get("natural", 0)) != 1 \
			and int(r["total"]) + 10 >= int(r["dc"]) and not r.get("tactical_used", false):
		out.append("tactical_mind")
	return out


static func reroll(world: Dictionary, c: Node, r: Dictionary, kind: String) -> Dictionary:
	match kind:
		"inspiration":
			if int(world.get("inspiration", 0)) <= 0:
				return r
			world["inspiration"] = int(world["inspiration"]) - 1
			Dice.log_text("영감으로 다시 굴림")
			var again := Resolver.ability_check(c, r["ability"], int(r["dc"]), {"skill": r.get("skill", ""),
				"bonus": int(r.get("assist", 0)), "visible": true, "advantage": r.get("advantage", []), "disadvantage": r.get("disadvantage", [])})
			again["assist"] = r.get("assist", 0)
			again["skill"] = r.get("skill", "")
			again["rerolled"] = true
			return again
		"tactical_mind":
			var roll: int = Dice.roll("1d10", "전술적 판단")["total"]
			var out := r.duplicate()
			out["total"] = int(r["total"]) + roll
			out["tactical_used"] = true
			out["tactical_roll"] = roll
			if out["total"] >= int(r["dc"]):
				out["success"] = true
				c.spend_resource(c.cap_resource("check_boost_d10"))
				Dice.log_text("%s 전술적 판단 +%d → 성공" % [c.label(), roll])
			else:
				Dice.log_text("%s 전술적 판단 +%d → 실패(소모 안 함)" % [c.label(), roll])
			return out
	return r


## 보이는 굴림 미리보기: 성공 확률(자연 20·1 반영)과 보너스. mode = 대화·장치가 주는 유리(+)·불리(−) — 상태·장비의 것은 스스로 더한다.
static func preview_check(c: Node, ability: String, skill: String, dc: int, assist_avg: float = 0.0, mode: int = 0) -> Dictionary:
	var why: Array = [] if mode == 0 else [{"good": mode > 0, "text": {}}]
	var p: Dictionary = CheckParts.of(c, ability, skill, dc - roundi(assist_avg), {"why": why})
	return {"dc": dc, "bonus": (int(p["min"]) + int(p["max"])) / 2.0 + assist_avg, "chance": p["chance"], "mode": p["mode"]}

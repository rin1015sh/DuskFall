extends RefCounted
## 전리품(룰북 5단계, 2026-12-25 — 기획서 6-4). 네 겹: 가진 것(무기 — monster_factory) → 정체 표 → 고장 표 → 이름 있는 물건(placed).
##   data/content/loot_tables.json: tables는 monsters·types·regions가 맞는 표를 모두 굴린다. placed는 정해진 이·상자에 한 번.
##   굴림은 맵·스폰 이름으로 정한 시드(판정 주사위 기록과 따로) — 다시 불러도, 다시 찾아와도 같다. 이미 굴린 생물은 메타 loot_rolled.
##   표에서는 마법 장비가 나오지 않는다(tools/data_validator.gd가 막는다). 파티·동료·소환물은 굴리지 않는다.

const Pickpocket := preload("res://scripts/rules/pickpocket.gd")


## 맵을 지을 때 한 번(WorldBuilder): by_id = {스폰 id: 생물}
static func stock(map_id: String, by_id: Dictionary, grid: Node) -> void:
	for id: String in by_id:
		roll(map_id, by_id[id])
	for p: Dictionary in RulesDB.entries_ro("loot_table"):
		if str(p.get("map", "")) != map_id:
			continue
		if p.has("on") and by_id.get(p["on"]) != null:
			_add(by_id[p["on"]].inventory, str(p["item"]), 1)
		elif p.has("at"):
			for cell: Vector2i in grid.objects:
				if str(grid.objects[cell].get("id", "")) == str(p["at"]):
					var loot: Dictionary = grid.objects[cell].get_or_add("loot", {})
					_add(loot, str(p["item"]), 1)
					break


## 생물 하나의 표를 굴려 소지품에 넣는다(증원도 — encounters._spawn).
static func roll(map_id: String, c: Node) -> void:
	if c == null or c.team == "party" or c.has_meta("loot_rolled") or not c.has_meta("monster") or c.has_meta("companion"):
		return
	c.set_meta("loot_rolled", true)
	var mon: Variant = c.get_meta("monster")
	var mid := str(mon.get("id", "")) if mon is Dictionary else str(mon)
	if c.team == "neutral" and c.creature_type == "humanoid" and not Pickpocket.entry_for(c).is_empty():
		Pickpocket.pockets(c)  # 산 사람의 품과 죽은 뒤의 품이 같다
		return
	var rng := RandomNumberGenerator.new()
	if mon is Dictionary and mon.has("pack"):  # 싸울 때 쓰는 것(ai/satchel.gd) — 표와 따로 굴려 옛 전리품이 바뀌지 않는다
		rng.seed = hash("pack|%s|%s" % [map_id, c.name])
		for r: Dictionary in mon["pack"]:
			if rng.randf() < float(r.get("chance", 1.0)):
				_add(c.inventory, item_of(r, rng), rng.randi_range(int(r.get("min", 1)), int(r.get("max", r.get("min", 1)))))
	rng.seed = hash("loot|%s|%s" % [map_id, c.name])
	for t: Dictionary in RulesDB.entries_ro("loot_table"):
		if not t.has("rolls") or not fits(t, mid, c.creature_type, map_id):
			continue
		for r: Dictionary in t["rolls"]:
			if rng.randf() < float(r["chance"]):
				_add(c.inventory, item_of(r, rng), rng.randi_range(int(r.get("min", 1)), int(r.get("max", r.get("min", 1)))))


## 줄이 가리키는 물건: item 그대로, pick이면 그 묶음(bag)에서 하나(품 — pickpocket.gd도 같이 쓴다)
static func item_of(row: Dictionary, rng: RandomNumberGenerator) -> String:
	if not row.has("pick"):
		return str(row["item"])
	var bag: Array = RulesDB.get_entry("loot_table", str(row["pick"]))["bag"]
	return str(bag[rng.randi_range(0, bag.size() - 1)])


static func fits(t: Dictionary, monster: String, type: String, map_id: String) -> bool:
	return monster in t.get("monsters", []) or type in t.get("types", []) or (map_id in t.get("regions", []) and type != "beast")


static func _add(bag: Dictionary, item: String, n: int) -> void:
	bag[item] = int(bag.get(item, 0)) + n


## 상점 주인이 죽으면 재고에서 가장 값진 셋을 지니고 있다(BG3). battle_results.record_deaths가 부른다.
static func drop_wares(world: Dictionary, c: Node) -> void:
	if c.has_meta("wares_dropped"):
		return
	for shop: Dictionary in RulesDB.entries_ro("shop"):
		if not str(c.name) in shop.get("keepers", []):
			continue
		c.set_meta("wares_dropped", true)
		var Shop: Variant = load("res://scripts/rules/shop.gd")
		var rows: Array = Shop.stock(world, shop["id"]).filter(func(r: Dictionary) -> bool: return int(r["count"]) > 0)
		rows.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return float(Shop.entry(a["item"]).get("price_gp", 0)) > float(Shop.entry(b["item"]).get("price_gp", 0)))
		for r: Dictionary in rows.slice(0, 3):
			_add(c.inventory, str(r["item"]), 1)
			world["shop_stock"][shop["id"]][r["item"]] = int(r["count"]) - 1
		_add(c.inventory, "gold", mini(200, maxi(0, Shop.merchant_gold(world, shop["id"])) / 4))

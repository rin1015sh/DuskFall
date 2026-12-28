extends RefCounted
## 상점(data/content/shops.json). BG3 거래 공식(2026-12-13 — docs/rules/changes/7_rest.md):
##   가격 배율 P = max(1, 2.5 − 설득 값 × 0.1 − 난이도 보정 − 태도 × 0.005)
##   사는 값 = price_gp × P × price_mult(올림, 최소 1), 파는 값 = price_gp ÷ P(내림, 최소 1).
##   설득 값 = 거래하는 캐릭터의 설득 기능 보너스(매력 + 숙련 등), 난이도 보통 0·어려움 −0.5(BG3 전술가),
##   태도(신뢰) = world["shop_attitude"][상점][캐릭터 이름] 0~100: 금화 선물(gift — trust_price)·대화 효과 trust·이야기로 오른다.
## 재고는 world["shop_stock"][상점][아이템]에 남는다(보급품 사재기 제한 — 9단계 악용 2).
## 상인 금화(BG3 — 2026-12-11): 데이터 gold가 있으면 world["shop_gold"][상점]. 사면 늘고, 팔면 줄고, 모자라면 못 판다. 긴 휴식에 처음 값으로(restock).

const Interact := preload("res://scripts/rules/interact.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")

const Progression := preload("res://scripts/rules/progression.gd")

const Deeds := preload("res://scripts/rules/deeds.gd")
const Law := preload("res://scripts/rules/law.gd")
const BASE_MOD := 2.5
const FENCE_CUT := 0.5  # 장물아비는 반값


## 아이템·무기·갑옷 데이터 어느 것이든(2026-12-11: 전에는 item 표만 봐서 무기·갑옷이 1gp였다)
static func entry(item: String) -> Dictionary:
	return Equipment.entry(item)


## 팔 수 있는 물건: 금화가 아니고 값이 있다(시체·값 0 물건은 못 판다)
static func sellable(item: String) -> bool:
	var e := entry(item)
	return not e.is_empty() and str(e.get("category", "")) != "currency" and float(e.get("price_gp", 0)) > 0.0


## 상인이 가진 금화. 데이터에 gold가 없으면 −1(무한 — 옛 상점).
static func merchant_gold(world: Dictionary, shop_id: String) -> int:
	var shop := RulesDB.get_entry("shop", shop_id)
	if not shop.has("gold"):
		return -1
	if not world.has("shop_gold"):
		world["shop_gold"] = {}
	if not world["shop_gold"].has(shop_id):
		world["shop_gold"][shop_id] = int(shop["gold"])
	return int(world["shop_gold"][shop_id])


## 긴 휴식: 상인 금화를 처음 값으로(BG3 상인은 쉬고 나면 금화가 다시 찬다). 재고는 그대로(보급품 사재기 제한).
## 마법 물품 진열은 휴식이 아니라 종이 울릴 때 바뀐다(bells.gd — 휴식을 되풀이해 물건을 뽑는 일이 없게, 2026-12-25).
static func restock(world: Dictionary) -> void:
	world.erase("shop_gold")


## 진행에 따라 여는 마법 물품(2026-12-13 사용자 결정): 상점 데이터 magic = {"count": n, "rarity_by_level": {"1": [...], "5": [...]}}.
## 파티 레벨(공용 경험치)이 단계를 넘거나 종이 울리면(world.bell) 진열을 다시 고른다 — 팔리지 않은 지난 진열은 빠진다.
## slots가 있으면 그 부위만 다룬다(상점의 성격). 고르기는 상점·단계·종으로 정한 시드(판정 주사위 기록과 따로). 가장 높은 열린 등급에서 절반을 고른다.
static func magic_rarities(world: Dictionary, shop_id: String) -> Array:
	var tiers: Dictionary = RulesDB.get_entry("shop", shop_id).get("magic", {}).get("rarity_by_level", {})
	var lv := Progression.level_for(int(world.get("xp", 0)))
	var best := -1
	var out: Array = []
	for k: String in tiers:
		if int(k) <= lv and int(k) > best:
			best = int(k)
			out = tiers[k]
	return out


## 종마다 바뀌는 선반(2026-12-28): shelf = [{"bag": 묶음(loot_tables.json), "count": n, "level": 이 레벨부터}] — 음식·두루마리·병기처럼 종류가 많은 것
static func open_shelves(world: Dictionary, shop_id: String) -> Array:
	var lv := Progression.level_for(int(world.get("xp", 0)))
	return RulesDB.get_entry("shop", shop_id).get("shelf", []).filter(func(r: Dictionary) -> bool: return lv >= int(r.get("level", 1)))


static func _refresh_magic(world: Dictionary, shop_id: String) -> void:
	var cfg: Dictionary = RulesDB.get_entry("shop", shop_id).get("magic", {})
	var shelves := open_shelves(world, shop_id)
	if cfg.is_empty() and shelves.is_empty():
		return
	var rar := magic_rarities(world, shop_id)
	var key := "%s|%d" % [",".join(rar), int(world.get("bell", 1))]
	if not shelves.is_empty():
		key += "|%d" % shelves.size()
	if not world.has("shop_magic"):
		world["shop_magic"] = {}
	var cur: Dictionary = world["shop_magic"].get(shop_id, {})
	if str(cur.get("key", "")) == key:
		return
	var st: Dictionary = world["shop_stock"][shop_id]
	for item: String in cur.get("items", []):
		if int(st.get(item, 0)) > 0:
			st[item] = int(st[item]) - 1  # 팔리지 않은 지난 진열은 뺀다(플레이어가 판 물건은 되살 수 있게 남는다 — sold 표시)
	var pool_top: Array = []
	var pool_rest: Array = []
	var top: String = str(rar[rar.size() - 1]) if not rar.is_empty() else ""
	for e: Dictionary in RulesDB.entries("item") if not cfg.is_empty() else []:
		if str(e.get("category", "")) != "magic" or float(e.get("price_gp", 0)) <= 0.0 or not str(e.get("rarity", "")) in rar:
			continue
		if e.get("unique", false):
			continue  # 정해진 곳에서만 얻는 보상(2026-12-25, 기획서 A5) — 캠프에서 사면 모험의 값이 없어진다
		if cfg.has("slots") and not str(e.get("slot", "")) in cfg["slots"]:
			continue
		(pool_top if str(e["rarity"]) == top else pool_rest).append(str(e["id"]))
	pool_top.sort()
	pool_rest.sort()
	var rng := RandomNumberGenerator.new()
	rng.seed = hash("%s|%s" % [shop_id, key])
	var n := int(cfg.get("count", 6))
	var picks: Array = []
	for pool: Array in [pool_top, pool_rest]:
		var want := (n + 1) / 2 if pool == pool_top else n - picks.size()
		var bag := pool.duplicate()
		while want > 0 and not bag.is_empty():
			picks.append(bag.pop_at(rng.randi_range(0, bag.size() - 1)))
			want -= 1
	for row: Dictionary in shelves:
		var bag: Array = RulesDB.get_entry("loot_table", str(row["bag"]))["bag"].filter(func(i: String) -> bool: return sellable(i) and not st.has(i))
		for i in mini(int(row["count"]), bag.size()):
			picks.append(bag.pop_at(rng.randi_range(0, bag.size() - 1)))
	for item: String in picks:
		st[item] = int(st.get(item, 0)) + 1
	world["shop_magic"][shop_id] = {"key": key, "items": picks}


## c = 거래하는 캐릭터(값에 설득·태도가 든다)
static func stock(world: Dictionary, shop_id: String, c: Node = null) -> Array:
	var shop := RulesDB.get_entry("shop", shop_id)
	if not world.has("shop_stock"):
		world["shop_stock"] = {}
	if not world["shop_stock"].has(shop_id):
		var s := {}
		for row: Dictionary in shop.get("stock", []):
			s[row["item"]] = int(row["count"])
		world["shop_stock"][shop_id] = s
	_refresh_magic(world, shop_id)
	var magic: Array = world.get("shop_magic", {}).get(shop_id, {}).get("items", [])
	var out: Array = []
	var listed := {}
	for row: Dictionary in shop.get("stock", []):
		var item: String = row["item"]
		listed[item] = true
		out.append({"item": item, "count": int(world["shop_stock"][shop_id].get(item, 0)), "price": buy_price(shop_id, item, world, c)})
	for sp: Dictionary in open_specials(world, shop_id, c):
		var it: String = sp["item"]
		if not world["shop_stock"][shop_id].has(it):
			world["shop_stock"][shop_id][it] = 1  # 한 번뿐이다
		listed[it] = true
		if int(world["shop_stock"][shop_id][it]) > 0:
			out.append({"item": it, "count": int(world["shop_stock"][shop_id][it]), "price": buy_price(shop_id, it, world, c), "special": true})
	# 플레이어가 판 물건(원래 재고에 없던 것)도 되살 수 있다(BG3 — 감사 E4)
	for item: String in world["shop_stock"][shop_id]:
		if not listed.has(item) and int(world["shop_stock"][shop_id][item]) > 0:
			out.append({"item": item, "count": int(world["shop_stock"][shop_id][item]), "price": buy_price(shop_id, item, world, c), "sold_back": not item in magic})
	return out


## 지금 열린 고유 물건: 늘 있는 것 + 신뢰가 쌓인 뒷방(trust) + 이야기 뒤(when)
static func open_specials(world: Dictionary, shop_id: String, c: Node = null) -> Array:
	return RulesDB.get_entry("shop", shop_id).get("special", []).filter(func(sp: Dictionary) -> bool:
		if sp.has("trust") and (c == null or attitude(world, shop_id, c) < int(sp["trust"])):
			return false
		return not sp.has("when") or load("res://scripts/rules/dialogue.gd").requires_met(world, sp["when"], c))


## 신뢰 1을 얻는 금화(BG3 — 레벨이 오를수록 비싸다): 1레벨 4 · 5레벨 10 · 8레벨 24 · 11레벨 45, 사이는 고르게
static func trust_price(world: Dictionary) -> int:
	var lv := Progression.level_for(int(world.get("xp", 0)))
	var pts := [[1, 4], [5, 10], [8, 24], [11, 45], [20, 45]]
	for i in pts.size() - 1:
		if lv <= pts[i + 1][0]:
			return roundi(lerpf(pts[i][1], pts[i + 1][1], float(lv - pts[i][0]) / float(pts[i + 1][0] - pts[i][0])))
	return 45


static func add_trust(world: Dictionary, shop_id: String, c: Node, n: int) -> void:
	var a: Dictionary = world.get_or_add("shop_attitude", {}).get_or_add(shop_id, {})
	a[str(c.name)] = clampi(int(a.get(str(c.name), 0)) + n, 0, 100)


## 선물: 금화를 건네 신뢰 5를 얻는다
static func gift(world: Dictionary, shop_id: String, c: Node) -> Dictionary:
	if closed_to(world, shop_id, c) != "":
		return {"ok": false, "reason": closed_to(world, shop_id, c)}
	if attitude(world, shop_id, c) >= 100:
		return {"ok": false, "reason": "더 바랄 것이 없는 사이다"}
	if not Interact.take(world, "gold", trust_price(world) * 5, c):
		return {"ok": false, "reason": "골드가 모자란다"}
	add_trust(world, shop_id, c, 5)
	return {"ok": true, "trust": attitude(world, shop_id, c)}


## 가격 배율 P(BG3). c가 없으면 설득 0.
static func price_mod(world: Dictionary, shop_id: String, c: Node = null) -> float:
	var p := BASE_MOD
	if c != null:
		p -= 0.1 * float(c.ability_mod("cha") + Resolver._skill_bonus(c, "persuasion"))
		p -= 0.005 * attitude(world, shop_id, c)
	p -= float(preload("res://scripts/rules/difficulty.gd").of(world)["shop"])
	p *= 1.0 - 0.05 * signi(Deeds.step(world, community(shop_id)))  # 이웃이면 5% 싸게, 꺼리면 5% 비싸게
	return maxf(1.0, p)


static func community(shop_id: String) -> String:
	return str(RulesDB.get_entry("shop", shop_id).get("community", ""))


## 이 상인이 이 물건을 안 사는 까닭("" = 산다). 훔친 곳의 상인은 알아본다. 장물아비(fence)는 묻지 않는다.
static func refuses(world: Dictionary, shop_id: String, item: String) -> String:
	if Law.is_stolen_from(world, community(shop_id), item) and not RulesDB.get_entry("shop", shop_id).get("fence", false):
		return "이 물건은 이 동네에서 없어진 물건이다"
	return ""


## 이 상인이 거래를 받지 않는 까닭("" = 받는다)
static func closed_to(world: Dictionary, shop_id: String, c: Node) -> String:
	if c != null and Law.wanted(world, community(shop_id), str(c.name)):
		return "수배된 사람과는 거래하지 않는다"
	if Deeds.step(world, community(shop_id)) <= -2:
		return "이 동네는 당신에게 물건을 팔지 않는다"
	return ""


## 이 상인이 그 캐릭터를 얼마나 믿나(0~100)
static func attitude(world: Dictionary, shop_id: String, c: Node) -> int:
	return clampi(int(world.get("shop_attitude", {}).get(shop_id, {}).get(String(c.name), 0)), 0, 100)


static func buy_price(shop_id: String, item: String, world: Dictionary = {}, c: Node = null) -> int:
	var mult := 1.0
	for row: Dictionary in RulesDB.get_entry("shop", shop_id).get("stock", []):
		if row["item"] == item:
			mult = float(row.get("price_mult", 1.0))
	var bb: Dictionary = world.get("shop_buyback", {}).get(shop_id, {}).get(item, {})
	if int(bb.get("count", 0)) > 0 and int(bb.get("bell", 1)) == int(world.get("bell", 1)):
		return int(bb["price"])  # 종 하나 동안은 판 값 그대로 되산다
	var v := float(entry(item).get("price_gp", 1)) * mult * price_mod(world, shop_id, c)
	return maxi(1, ceili(v - 0.0001))


static func sell_price(shop_id: String, item: String, world: Dictionary = {}, c: Node = null) -> int:
	var hot: bool = world.get("stolen", {}).values().any(func(d: Dictionary) -> bool: return int(d.get(item, 0)) > 0)
	var cut := FENCE_CUT if hot and RulesDB.get_entry("shop", shop_id).get("fence", false) else 1.0
	return maxi(1, floori(float(entry(item).get("price_gp", 1)) / price_mod(world, shop_id, c) * cut + 0.0001))


## 사고팔기는 거래하는 캐릭터(c, 없으면 고른 캐릭터)의 금화·소지품으로(BG3식 캐릭터별 금화).
static func buy(world: Dictionary, shop_id: String, item: String, c: Node = null) -> Dictionary:
	c = c if c != null else Interact.receiver(world)
	if closed_to(world, shop_id, c) != "":
		return {"ok": false, "reason": closed_to(world, shop_id, c)}
	stock(world, shop_id)
	var left := int(world["shop_stock"][shop_id].get(item, 0))
	if left <= 0:
		return {"ok": false, "reason": "재고가 없다"}
	var price := buy_price(shop_id, item, world, c)
	if not Interact.take(world, "gold", price, c):
		return {"ok": false, "reason": "골드가 모자란다"}
	world["shop_stock"][shop_id][item] = left - 1
	var bb: Dictionary = world.get("shop_buyback", {}).get(shop_id, {}).get(item, {})
	if not bb.is_empty():
		bb["count"] = int(bb["count"]) - 1
	if merchant_gold(world, shop_id) >= 0:
		world["shop_gold"][shop_id] += price
	Interact.gain(world, item, 1, c)
	return {"ok": true, "price": price}


static func sell(world: Dictionary, shop_id: String, item: String, c: Node = null) -> Dictionary:
	c = c if c != null else Interact.receiver(world)
	if not sellable(item) or Interact.count(world, item, c) <= 0:
		return {"ok": false, "reason": "팔 물건이 없다"}
	for why: String in [closed_to(world, shop_id, c), refuses(world, shop_id, item)]:
		if why != "":
			return {"ok": false, "reason": why}
	var price := sell_price(shop_id, item, world, c)
	var has := merchant_gold(world, shop_id)
	if has >= 0 and has < price:
		return {"ok": false, "reason": "상인의 금화가 모자란다"}
	Interact.take(world, item, 1, c)
	if has >= 0:
		world["shop_gold"][shop_id] = has - price
	var bb: Dictionary = world.get_or_add("shop_buyback", {}).get_or_add(shop_id, {}).get_or_add(item, {"count": 0})
	bb.merge({"count": (int(bb["count"]) if int(bb.get("bell", 1)) == int(world.get("bell", 1)) else 0) + 1, "price": price, "bell": int(world.get("bell", 1))}, true)
	if price >= Interact.Goals.BIG_SALE:
		Interact.Goals.notice(world, "trade", ["big_sale"])
	Interact.gain(world, "gold", price, c)  # 받은 금화 알림(감사 P3 — 화면 획득 알림)
	stock(world, shop_id)
	world["shop_stock"][shop_id][item] = int(world["shop_stock"][shop_id].get(item, 0)) + 1
	return {"ok": true, "price": price}

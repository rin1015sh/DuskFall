extends RefCounted
## 상점(data/content/shops.json). 사는 값 = price_gp × price_mult, 파는 값 = price_gp × sell_rate(내림, 최소 1).
## 재고는 world["shop_stock"][상점][아이템]에 남는다(보급품 사재기 제한 — 9단계 악용 2).
## 상인 금화(BG3 — 2026-12-11): 데이터 gold가 있으면 world["shop_gold"][상점]. 사면 늘고, 팔면 줄고, 모자라면 못 판다. 긴 휴식에 처음 값으로(restock).

const Interact := preload("res://scripts/rules/interact.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")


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
static func restock(world: Dictionary) -> void:
	world.erase("shop_gold")


static func stock(world: Dictionary, shop_id: String) -> Array:
	var shop := RulesDB.get_entry("shop", shop_id)
	if not world.has("shop_stock"):
		world["shop_stock"] = {}
	if not world["shop_stock"].has(shop_id):
		var s := {}
		for row: Dictionary in shop.get("stock", []):
			s[row["item"]] = int(row["count"])
		world["shop_stock"][shop_id] = s
	var out: Array = []
	var listed := {}
	for row: Dictionary in shop.get("stock", []):
		var item: String = row["item"]
		listed[item] = true
		out.append({"item": item, "count": int(world["shop_stock"][shop_id].get(item, 0)), "price": buy_price(shop_id, item)})
	# 플레이어가 판 물건(원래 재고에 없던 것)도 되살 수 있다(BG3 — 감사 E4)
	for item: String in world["shop_stock"][shop_id]:
		if not listed.has(item) and int(world["shop_stock"][shop_id][item]) > 0:
			out.append({"item": item, "count": int(world["shop_stock"][shop_id][item]), "price": buy_price(shop_id, item), "sold_back": true})
	return out


static func buy_price(shop_id: String, item: String) -> int:
	var mult := 1.0
	for row: Dictionary in RulesDB.get_entry("shop", shop_id).get("stock", []):
		if row["item"] == item:
			mult = float(row.get("price_mult", 1.0))
	return maxi(1, ceili(float(entry(item).get("price_gp", 1)) * mult))


static func sell_price(shop_id: String, item: String) -> int:
	var rate := float(RulesDB.get_entry("shop", shop_id).get("sell_rate", 0.5))
	return maxi(1, floori(float(entry(item).get("price_gp", 1)) * rate))


## 사고팔기는 거래하는 캐릭터(c, 없으면 고른 캐릭터)의 금화·소지품으로(BG3식 캐릭터별 금화).
static func buy(world: Dictionary, shop_id: String, item: String, c: Node = null) -> Dictionary:
	c = c if c != null else Interact.receiver(world)
	stock(world, shop_id)
	var left := int(world["shop_stock"][shop_id].get(item, 0))
	if left <= 0:
		return {"ok": false, "reason": "재고가 없다"}
	var price := buy_price(shop_id, item)
	if not Interact.take(world, "gold", price, c):
		return {"ok": false, "reason": "골드가 모자란다"}
	world["shop_stock"][shop_id][item] = left - 1
	if merchant_gold(world, shop_id) >= 0:
		world["shop_gold"][shop_id] += price
	Interact.gain(world, item, 1, c)
	return {"ok": true, "price": price}


static func sell(world: Dictionary, shop_id: String, item: String, c: Node = null) -> Dictionary:
	c = c if c != null else Interact.receiver(world)
	if not sellable(item) or Interact.count(world, item, c) <= 0:
		return {"ok": false, "reason": "팔 물건이 없다"}
	var price := sell_price(shop_id, item)
	var has := merchant_gold(world, shop_id)
	if has >= 0 and has < price:
		return {"ok": false, "reason": "상인의 금화가 모자란다"}
	Interact.take(world, item, 1, c)
	if has >= 0:
		world["shop_gold"][shop_id] = has - price
	Interact.gain(world, "gold", price, c)  # 받은 금화 알림(감사 P3 — 화면 획득 알림)
	stock(world, shop_id)
	world["shop_stock"][shop_id][item] = int(world["shop_stock"][shop_id].get(item, 0)) + 1
	return {"ok": true, "price": price}

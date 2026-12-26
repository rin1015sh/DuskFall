extends RefCounted
## 빼앗긴 짐(2026-12-26 — 감옥에서 시작): 맵 데이터 `confiscate: "<물체 id>"`면 새로 만든 파티의 장비·소지품이 그 상자에 들어 있다.
##   상자에서 꺼내면 입고 있던 것은 주인에게 돌아가 저절로 다시 입혀진다(물체의 seized = {이름: {장비 칸: 아이템}}).

const Equipment := preload("res://scripts/rules/equipment.gd")
const Interact := preload("res://scripts/rules/interact.gd")


static func seize(world: Dictionary, object_id: String) -> void:
	var grid: Node = world["grid"]
	for cell: Vector2i in grid.objects:
		var obj: Dictionary = grid.objects[cell]
		if str(obj.get("id", "")) != object_id:
			continue
		var loot: Dictionary = obj.get_or_add("loot", {})
		var seized: Dictionary = obj.get_or_add("seized", {})
		for c: Node in world["party"]:
			var worn := {}
			for slot: String in c.equipment.keys():
				var id := str(c.equipment.get(slot, ""))
				if id != "" and Equipment.unequip(world, c, slot)["ok"]:
					worn[slot] = id
			seized[str(c.name)] = worn
			for item: String in c.inventory:
				loot[item] = int(loot.get(item, 0)) + int(c.inventory[item])
			c.inventory.clear()
		return


## taker가 상자에서 물건을 꺼낸 뒤
static func give_back(world: Dictionary, taker: Node, obj: Dictionary) -> void:
	var seized: Dictionary = obj.get("seized", {})
	for who: String in seized:
		for c: Node in world.get("party", []):
			if str(c.name) != who:
				continue
			for slot: String in seized[who].keys():
				var item := str(seized[who][slot])
				if int(taker.inventory.get(item, 0)) <= 0:
					continue
				if taker != c and not Interact.transfer(world, taker, c, item):
					continue
				if str(c.equipment.get(slot, "")) == "":
					Equipment.equip(world, c, item, slot)
				seized[who].erase(slot)

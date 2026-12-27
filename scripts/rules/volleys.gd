extends RefCounted
## 멈춘 전장(2026-12-27 — 호박 평원 남동 들): 맵 `volleys` [{id, rect: [x, y, 너비, 높이], dir: 1|-1, kind: "arrow"|"fire", dice, damage_type, save, dc, surface?, text}].
##   15년 전에 멈춘 화살과 불길이 줄 위에 떠 있다. 장치 연결 {"volley": id}가 켜지면 그 줄만 시간이 흘러 마저 날아가고, 줄 위의 모두(아군도)가 내성 굴림을 한다(성공하면 절반).
##   한 줄은 한 번뿐이다. 날아갔는지는 world["counters"]["volley_<id>"]에 남는다.

const Resolver := preload("res://scripts/rules/resolver.gd")


static func list(world: Dictionary) -> Array:
	return RulesDB.get_entry("map", str(world["map_id"])).get("volleys", []) if world.has("map_id") else []


static func spent(world: Dictionary, id: String) -> bool:
	return int(world.get("counters", {}).get("volley_" + id, 0)) > 0


static func cells(e: Dictionary) -> Array[Vector2i]:
	var out: Array[Vector2i] = []
	var r: Array = e["rect"]
	for y in int(r[3]):
		for x in int(r[2]):
			out.append(Vector2i(int(r[0]) + x, int(r[1]) + y))
	return out


## 아직 멈춰 있는 줄의 칸(등 옆에 섰을 때 화면이 보여 준다)
static func warned_cells(world: Dictionary, near: Vector2i) -> Dictionary:
	var out := {}
	for e: Dictionary in list(world):
		if spent(world, str(e["id"])):
			continue
		for c: Vector2i in world["grid"].objects:
			if world["grid"].distance(c, near) <= 1 and world["grid"].objects[c].get("lever", {}).get("links", []).any(func(l: Dictionary) -> bool: return str(l.get("volley", "")) == str(e["id"])):
				for q: Vector2i in cells(e):
					out[q] = true
	return out


static func loose(world: Dictionary, id: String) -> String:
	for e: Dictionary in list(world):
		if str(e["id"]) != id or spent(world, id):
			continue
		if not world.has("counters"):
			world["counters"] = {}
		world["counters"]["volley_" + id] = 1
		var hit: Array = []
		for q: Vector2i in cells(e):
			var c: Node = world["grid"].creature_at(q)
			if c != null and not c.dead and not c in hit:
				hit.append(c)
		EventBus.on_contraption.emit({"kind": "volley", "id": id, "cells": cells(e), "dir": int(e["dir"]), "type": str(e["kind"]), "hit": hit})
		Dice.log_text(str(e["text"]["ko"]))
		var in_combat: bool = world.get("turns") != null and world["turns"].in_combat
		var dmg := int(Dice.roll(str(e["dice"]), "멈춰 있던 화살" if e["kind"] == "arrow" else "멈춰 있던 불길")["total"])
		for c: Node in hit:
			var s := Resolver.saving_throw(c, str(e["save"]), int(e["dc"]))
			Resolver.apply_damage(c, [{"amount": dmg / 2 if s["success"] else dmg, "damage_type": str(e["damage_type"])}], {"in_combat": in_combat})
		if e.has("surface") and world.get("surfaces") != null:
			world["surfaces"].place_surface(cells(e), str(e["surface"]))
		if world.get("turns") != null and in_combat:
			world["turns"].check_end()
		return str(e["text"]["ko"])
	return ""

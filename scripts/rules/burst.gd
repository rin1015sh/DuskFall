extends RefCounted
## 깨지면 터지는 물체(2026-12-18 사용자 결정 — 떨어진 해 조각, 결정 기록 docs/rules/changes/4_environment.md):
##   물체 "burst": {"damage": 주사위 식, "damage_type", "radius": 칸, "save": 능력, "dc"} — 부서지면(SurfaceSystem.break_object)
##   반지름 안(원형 마스크) 생물마다 내성, 성공이면 절반. 터뜨린 이는 모른다(중립을 해쳐도 적대로 돌리지 않음 — 기름통 쏟아짐과 같음).

const Area := preload("res://scripts/rules/area.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")


static func explode(grid: Node, at: Vector2i, burst: Dictionary) -> Array:
	var out: Array = []
	var cells := Area.circle(grid, at, int(burst.get("radius", 1)))
	var roll: Dictionary = Dice.roll(str(burst.get("damage", "2d6")), "조각 폭발")
	Dice.log_text("%s — %s %d" % [str(burst.get("note", "터졌다")), str(burst.get("damage_type", "radiant")), int(roll["total"])])
	for c: Node in grid.creatures().duplicate():
		if c.dead or not cells.has(grid.cell_of(c)):
			continue
		var mult := 1.0
		if burst.has("save"):
			var s := Resolver.saving_throw(c, str(burst["save"]), int(burst.get("dc", 13)))
			if s["success"]:
				mult = 0.5
		var r := Resolver.apply_damage(c, [{"amount": int(roll["total"]), "damage_type": str(burst.get("damage_type", "radiant")), "multiplier": mult}])
		out.append({"creature": c, "damage": r})
	return out

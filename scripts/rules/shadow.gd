extends RefCounted
## 그림자 칸·빛에 묶임(2026-12-18 사용자 결정 — 황혼낙하 2막 호박 망령, 결정 기록 docs/rules/changes/4_environment.md):
##   맵 칸 플래그 "shadow" = 몸보다 2~3배 긴 저녁 그림자가 드리운 칸. 규칙 빛 단계는 그대로(밝음)지만
##   빛에 묶인 생물(light_bound)은 그림자 칸에서는 움직인다. 광원(등잔·가로등·횃불·빛 주문)의 밝음 반경은 그림자를 지운다.
##   화면은 그림자 칸을 조금 어둡게 칠한다(light_field.dark_of — 어둠 셰이더로 검게 칠하지 않는다).

const FLAG := "shadow"


## 빛에 묶인 생물이 칸 c에서 굳는가: 밝은 칸이고, 그림자 칸이 아니거나 광원 밝음이 그림자를 지웠으면 굳는다.
static func frozen_at(grid: Node, c: Vector2i) -> bool:
	if grid.light_at(c) != grid.Light.BRIGHT:
		return false
	return not grid.has_flag(c, FLAG) or source_lit(grid, c)


## 칸 c가 광원(꺼진 것 빼고)의 밝음 반경 안이고 시야선이 닿는가 — 그림자를 지우는 빛
static func source_lit(grid: Node, c: Vector2i) -> bool:
	for src: Dictionary in grid.light_sources + grid.lit_surfaces.values():
		if src.get("off", false):
			continue
		var sc: Vector2i = grid.cell_of(src["creature"]) if src.get("creature") != null and is_instance_valid(src["creature"]) and grid.creatures().has(src["creature"]) else src["cell"]
		var d: Vector2i = c - sc
		var b := int(src.get("bright", 0))
		if b > 0 and d.x * d.x + d.y * d.y <= b * b + b and grid.has_line_of_sight(sc, c, true):
			return true
	return false

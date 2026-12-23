extends RefCounted
## 굳은 사람(2026-12-23 — 황혼낙하 일곱째 관문): 맵 `figures` [{id, cell, look, facing, size, pose, amber, beam, solid, when}].
##   생물이 아니다 — 때릴 수도, 대상으로 삼을 수도 없다(아이에게 해가 되는 일은 없다 — companions.md [C-토르방-2]).
##   규칙에는 칸 하나를 막는 것뿐이고(solid), 그림은 멈춘 인형(scenes/battle/map_figures.gd). 조사 글은 맵 examines로 옆에 둔다.
##   when(대화 requires와 같은 문법)이 맞을 때만 있다: 깨어나면 사라지고 같은 자리에 조건부 스폰(story_spawns.gd)이 선다.

const Dialogue := preload("res://scripts/rules/dialogue.gd")


static func list(world: Dictionary) -> Array:
	return RulesDB.get_entry("map", str(world.get("map_id", ""))).get("figures", []) if world.has("map_id") else []


static func present(world: Dictionary, f: Dictionary) -> bool:
	return Dialogue.requires_met(world, f.get("when", []))


## 깃발에 맞춰 칸을 막거나 튼다(맵을 지을 때·깃발이 바뀔 때 — quests.apply_flags)
static func sync(world: Dictionary) -> void:
	var grid: Node = world.get("grid")
	if grid == null:
		return
	var want := {}  # 같은 칸을 갈래마다 다른 모습이 나눠 쓸 수 있다 — 하나라도 있으면 막는다
	for f: Dictionary in list(world):
		if bool(f.get("solid", true)):
			var c := Vector2i(int(f["cell"][0]), int(f["cell"][1]))
			want[c] = bool(want.get(c, false)) or present(world, f)
	for c: Vector2i in want:
		grid.set_flag(c, "impassable", want[c])

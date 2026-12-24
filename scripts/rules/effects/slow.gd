extends "res://scripts/rules/effect_script.gd"
## Slow(BG3): 범위 없이 12칸 안 최대 6체(여러 대상 고르기 opts.targets) 지혜 내성. 실패하면 속도 절반, AC −2, 민첩 내성 −2, 반응 불가.
## 행동·보너스 행동 중 하나만(1차는 반응 불가·수치만 — 행동 제한은 확인 필요), 턴 끝 반복 내성.
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Area := preload("res://scripts/rules/area.gd")


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var grid: Node = ctx["world"]["grid"]
	var foes: Array = ctx["opts"].get("targets", []).duplicate()
	if foes.is_empty():
		# 고르지 않고 부르면(AI·테스트) 조준 칸 둘레 적 중 가까운 순
		var aim: Vector2i = ctx["aim"]
		var cands: Array = Area.creatures_in(grid, Area.circle(grid, aim, 4)).filter(func(o: Node) -> bool:
			return not o.dead and o.is_hostile_to(c) and grid.distance_between(c, o) <= 12)
		cands.sort_custom(func(a: Node, b: Node) -> bool: return _d(grid.cell_of(a), aim) < _d(grid.cell_of(b), aim))
		foes = cands
	foes = foes.filter(func(o: Node) -> bool: return not o.dead).slice(0, Spellcasting.max_targets(ctx["spell"], ctx["slot"]))
	var id: int = ctx["instance"]["id"]
	var dc := Spellcasting.spell_dc(c)
	var n := 0
	for t: Node in foes:
		var s := Resolver.saving_throw(t, "wis", dc, {"source": c})
		if s["success"]:
			continue
		n += 1
		for e: Dictionary in [{"type": "modify", "stat": "speed_tiles", "add": -(t.speed_tiles / 2)}, {"type": "modify", "stat": "ac", "add": -2},
				{"type": "modify", "stat": "saving_throw_flat", "ability": "dex", "add": -2}, {"type": "modify", "stat": "no_reactions"}]:
			t.extra_modifiers.append({"effect": e, "source": "slow", "instance": id, "turns_left": -1})
		# 반복 내성은 표지 상태로 건다(턴 끝 처리가 같은 인스턴스 효과를 함께 걷는다)
		t.apply_condition("slowed", -1, c, {"instance": id, "repeat_save": {"ability": "wis", "dc": dc}})
		ctx["instance"]["targets"].append(t)
	return {"ok": true, "affected": n}


static func _d(a: Vector2i, b: Vector2i) -> int:
	return maxi(absi(a.x - b.x), absi(a.y - b.y))

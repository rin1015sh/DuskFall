extends RefCounted
## 마지막 밤의 약속(2026-12-25, 룰북 5단계 — 기획서 6-12). 데이터 data/content/vows.json.
##   마지막 야영에서 동료에게 건 말(깃발 vow_<이름>)이 그 상대(against)와 싸우기 시작할 때 한 번 돌아온다:
##   동료나 플레이어에게 상태 하나(give: me = 동료 · you = 플레이어 · both), 동료의 한마디(EventBus.on_bark).
## 파티에 살아 있는 동료만. 한 번 쓰면 깃발 vow_kept_<이름>.

const Brand := preload("res://scripts/rules/brand.gd")


static func combat_start(world: Dictionary, order: Array) -> void:
	var flags: Dictionary = world.get("flags", {})
	for v: Dictionary in RulesDB.entries_ro("vow"):
		var who := str(v["id"])
		if not flags.has("vow_" + who) or flags.has("vow_kept_" + who):
			continue
		if not order.any(func(c: Node) -> bool: return c.team != "party" and str(c.name) in v["against"]):
			continue
		var pal: Node = null
		for c: Node in order:
			if str(c.name) == who and c.team == "party" and not c.is_incapacitated():
				pal = c
		if pal == null:
			continue
		flags["vow_kept_" + who] = true
		var you := Brand.holder(world)
		for c: Variant in {"me": [pal], "you": [you], "both": [pal, you]}[str(v["give"])]:
			if c != null and not c.dead:
				c.apply_condition(str(v["condition"]), int(v["turns"]), pal)
		EventBus.on_bark.emit(pal, v["text"])

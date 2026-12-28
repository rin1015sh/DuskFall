extends "res://scripts/rules/effect_script.gd"
## Disguise Self(1레벨): 변장 — 대화 태그 disguised, 절도를 목격당해도 알아보지 못한다(5단계). 긴 휴식까지.

const U := preload("res://scripts/rules/spell_util.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var who: Array = [c]
	if ctx["spell"]["id"] == "seeming":  # 외견(5레벨): 일행 모두
		who = U.grid(ctx).creatures().filter(func(o: Node) -> bool: return o.team == c.team and not o.dead and not o.has_meta("monster"))
	for o: Node in who:
		U.set_until_end(ctx, o, "faction", o.faction)
		o.set_meta("disguised", true)
		U.on_end(ctx, func() -> void:
			if is_instance_valid(o):
				o.remove_meta("disguised"))
	if not ctx["world"].has("dialogue_tags"):
		ctx["world"]["dialogue_tags"] = {}
	ctx["world"]["dialogue_tags"]["disguised"] = true
	return {"ok": true}

extends RefCounted
## 클래스·종족·재주 기능 실행(상태 없음). 기능 데이터의 "script"를 scripts/rules/effects/<id>.gd로 돌린다.
## - hook(): 판정 엔진이 훅 시점에 부른다(on_hit, on_hp_zero, on_check_failed ...).
## - use(): 행동·보너스 행동으로 쓰는 기능(재기의 바람 등). 비용과 자원을 확인·소모한다.
## - offer_reaction(): 반응형 기능이 반응 설정(매번 묻기·자동·끄기)을 따르게 한다.

static var _cache := {}


static func script_for(id: String) -> Object:
	if not _cache.has(id):
		var path := "res://scripts/rules/effects/%s.gd" % id
		_cache[id] = load(path) if ResourceLoader.exists(path) else null
	var s: Variant = _cache[id]
	return s.new() if s != null else null


static func run(script_id: String, ctx: Dictionary) -> Dictionary:
	var inst: Object = script_for(script_id)
	if inst == null or not inst.is_implemented():
		return {"ok": false, "reason": "미구현 기능 %s" % script_id}
	return inst.apply(ctx)


## 훅: 생물이 가진 기능 중 이 훅에 걸린 스크립트를 모두 돌린다. ctx에는 "self"가 들어간다.
static func hook(hook_name: String, creature: Node, ctx: Dictionary) -> void:
	if creature == null:
		return
	for sid: String in creature.feature_hooks.get(hook_name, []):
		var c := ctx.duplicate()
		c["self"] = creature
		c["res"] = ctx.get("res", ctx)
		run(sid, c)


## 기능 requires_condition(상태 id 하나 또는 목록 — 하나라도 있으면): 분노 변형·야생 마법 효과에 딸린 행동.
## 기능 requires_cap(능력 태그): 그 태그가 있어야 뜬다(행동 막대에서도 숨김).
static func condition_ok(creature: Node, f: Dictionary) -> bool:
	var rc: Variant = f.get("requires_condition", [])
	var need: Array = [rc] if rc is String else rc
	if str(f.get("requires_cap", "")) != "" and not creature.has_cap(str(f["requires_cap"])):
		return false  # requires_cap: 고른 선택지가 준 능력 태그(4원소 수련)
	return need.is_empty() or need.any(func(id: String) -> bool: return creature.has_condition(id))


## 행동형 기능 사용. 결과: {"ok", "reason", ...}
static func use(world: Dictionary, creature: Node, feature_id: String, target: Variant = null, opts: Dictionary = {}) -> Dictionary:
	var f: Dictionary = creature.feature_data.get(feature_id, {})
	if f.is_empty():
		return {"ok": false, "reason": "기능이 없다"}
	if not f.has("script"):
		return {"ok": false, "reason": "쓰는 기능이 아니다"}
	if not condition_ok(creature, f):
		return {"ok": false, "reason": "지금은 쓸 수 없다"}
	var cost: String = {"action": "action", "bonus_action": "bonus", "reaction": "reaction"}.get(f.get("kind", "free"), "free")
	var Combat := preload("res://scripts/rules/combat.gd")
	if not Combat.can_spend(creature, cost):
		return {"ok": false, "reason": "비용이 없다"}
	var res_id: String = f.get("resource", "")
	var pay_n := int(f.get("resource_amount", 1))  # 기 2·3·4 쓰는 기능(4원소 수련·그림자 기술)
	if res_id != "" and creature.resource(res_id) < pay_n:
		# 대체 비용 alt_cost {resource, amount, cap}: 횟수가 없으면 다른 자원으로(마법의 화신 — 마법 점수 2로 타고난 마법)
		var alt: Dictionary = f.get("alt_cost", {})
		if alt.is_empty() or not creature.has_cap(str(alt.get("cap", ""))) or creature.resource(str(alt["resource"])) < int(alt.get("amount", 1)):
			return {"ok": false, "reason": "남은 횟수가 없다"}
		res_id = str(alt["resource"])
		pay_n = int(alt.get("amount", 1))
	EventBus.on_feature_use.emit({"phase": "start", "creature": creature, "feature": f, "target": target})  # 화면: 효과 숫자를 몸짓 박자에
	var r := run(f["script"], {"world": world, "self": creature, "target": target, "opts": opts, "feature": f})
	EventBus.on_feature_use.emit({"phase": "done", "creature": creature, "feature": f, "target": target, "ok": r.get("ok", false)})
	if r.get("ok", false):
		Combat.spend(creature, cost)
		if res_id != "" and not r.get("keep_resource", false):
			for i in pay_n:
				creature.spend_resource(res_id)
		load("res://scripts/rules/item_traits.gd").fire("feature", creature, {"feature": feature_id, "resource": res_id, "foe": target if target is Node else null})
	return r


## 반응형 기능: 지금 반응 대기열이 있으면 그 설정(묻기·자동·끄기)을 따르고, 없으면 자동.
static func offer_reaction(creature: Node, reaction_id: String, info: Dictionary, action: Callable, auto_yes: bool = true) -> bool:
	if not creature.can_react():
		return false
	var rq: Node = EventBus.reaction_queue
	if rq != null and is_instance_valid(rq):
		return rq.offer(creature, reaction_id, info, action, auto_yes)
	if creature.reaction_setting(reaction_id) == "off" or not auto_yes:
		return false
	action.call()
	return true

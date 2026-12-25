extends RefCounted
## 낙인의 힘과 점등인의 거래(2026-12-25, 룰북 5·6단계 — 기획서 6-6). 데이터 data/content/brand_powers.json.
## 정원에서 손을 잡으면(깃발 mark_spread_<n>) 플레이어의 명세 brand에 힘이 붙고, 생성기가 기능처럼 단다. 뿌리치면 맑은 눈.
## 물듦: 멈춘 숨·저녁 걸음·호박 시선을 쓸 때마다 하나씩(world.brand_uses). 숫자는 보이지 않고 깃발 brand_used(한 번이라도)·brand_tinted(TINT번)로 말이 달라진다.
## 거래(대화 효과 {"type": "brand", "op"}): lend_player·lend_ally(눈을 맡김) · return(모두 돌려받음) · cleanse(물듦을 지움) · owe_rest(다음 긴 휴식은 반만)

const TINT := 3


## 플레이어가 만든 캐릭터: 동료(regard.json)가 아닌 파티의 첫 사람
static func holder(world: Dictionary) -> Node:
	for c: Variant in world.get("party", []) + world.get("roster", []):
		if c is Node and is_instance_valid(c) and c.is_player_character and not RulesDB.has_entry("regard", str(c.name)) and c.has_meta("spec"):
			return c
	return null


## 깃발이 바뀐 뒤(quests.apply_flags): 가져야 할 힘과 명세를 맞춘다
static func sync(world: Dictionary) -> void:
	var flags: Dictionary = world.get("flags", {})
	var who := holder(world)
	if who != null:
		var want: Array = []
		for p: Dictionary in RulesDB.entries_ro("brand_power"):
			if p.has("flag") and flags.has(str(p["flag"])) and not p.get("unless", []).any(func(f: String) -> bool: return flags.has(f)):
				want.append(str(p["id"]))
		if "lent_eye" in who.get_meta("spec").get("brand", []):
			want.append("lent_eye")
		_give(who, want)
		if who.has_meta("brand_pending"):
			world["brand_uses"] = int(world.get("brand_uses", 0)) + int(who.get_meta("brand_pending"))
			who.remove_meta("brand_pending")
	if ["lamplighter_yielded", "lamplighter_remembers", "dead_lamplighter"].any(func(f: String) -> bool: return flags.has(f)):
		give_back(world)
	if int(world.get("brand_uses", 0)) > 0:
		flags["brand_used"] = true
	if int(world.get("brand_uses", 0)) >= TINT:
		flags["brand_tinted"] = true


static func _give(c: Node, want: Array) -> void:
	var spec: Dictionary = c.get_meta("spec")
	if spec.get("brand", []) == want:
		return
	spec = spec.duplicate(true)
	if want.is_empty():
		spec.erase("brand")
	else:
		spec["brand"] = want
	load("res://scripts/rules/character_builder.gd").reapply(c, spec)


## 생성기가 부른다: 명세의 힘을 기능으로. 결과 = 힘이 가진 자원들
static func add_to(c: Node, spec: Dictionary, add_feature: Callable) -> Array:
	var res: Array = []
	for id: String in spec.get("brand", []):
		var p := RulesDB.get_entry("brand_power", id)
		if not p.is_empty():
			add_feature.call(c, p)
			res.append_array(p.get("resources", []))
	return res


## 생성기 끝: 맡긴 눈
static func finish(c: Node) -> void:
	if c.has_feature("lent_eye"):
		c.darkvision_tiles = 0
		c.senses.erase("darkvision")
		c.skill_bonuses["perception"] = float(c.skill_bonuses.get("perception", 0)) - 2.0


## 힘을 썼다(효과 스크립트가 부른다)
static func used(world: Dictionary) -> void:
	world["brand_uses"] = int(world.get("brand_uses", 0)) + 1
	var flags: Dictionary = world.get_or_add("flags", {})
	flags["brand_used"] = true
	if int(world["brand_uses"]) >= TINT:
		flags["brand_tinted"] = true


# ---------- 점등인의 거래 ----------

static func deal(world: Dictionary, op: String) -> void:
	match op:
		"lend_player":
			_lend(world, holder(world))
		"lend_ally":  # 어둠을 보는 동료부터. 레오닉처럼 이 거래를 하는 사람 자신은 고르지 않는다(deal_by)
			var all: Array = world.get("party", []).filter(func(c: Node) -> bool:
				return c != holder(world) and not c.dead and c.has_meta("spec") and str(c.name) != str(world.get("deal_by", "")))
			all.sort_custom(func(a: Node, b: Node) -> bool: return a.darkvision_tiles > b.darkvision_tiles)
			_lend(world, all[0] if not all.is_empty() else holder(world))
		"return":
			give_back(world)
		"cleanse":
			world["brand_uses"] = 0
			world["flags"].erase("brand_used")
			world["flags"].erase("brand_tinted")
		"owe_rest":
			world["rest_owed"] = true  # 짧은 쉼은 지금, 다음 긴 밤은 반만
			world["short_rests_left"] = 0


static func _lend(world: Dictionary, c: Node) -> void:
	if c == null:
		return
	var had: Array = c.get_meta("spec").get("brand", [])
	if "lent_eye" in had:
		return
	_give(c, had + ["lent_eye"])
	world["flags"]["eye_lent"] = true
	Dice.log_text("%s: 점등인에게 눈 하나를 맡겼다" % c.label())


static func give_back(world: Dictionary) -> void:
	for c: Variant in world.get("party", []) + world.get("roster", []):
		if is_instance_valid(c) and c.has_meta("spec") and "lent_eye" in c.get_meta("spec").get("brand", []):
			_give(c, c.get_meta("spec")["brand"].filter(func(k: String) -> bool: return k != "lent_eye"))
			world["flags"]["eye_returned"] = true
	world["flags"].erase("eye_lent")


## 눈을 맡긴 사람(대화의 {eye} 자리·시험). 없으면 null
static func lender(world: Dictionary) -> Node:
	for c: Variant in world.get("party", []) + world.get("roster", []):
		if is_instance_valid(c) and c.has_feature("lent_eye"):
			return c
	return null

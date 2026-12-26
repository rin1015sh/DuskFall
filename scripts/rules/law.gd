extends RefCounted
## 범죄의 단계(룰북 5단계, 2026-12-25 — 기획서 6-2): 저지름 → 목격 → 추궁 → 벌금·돌려주기·말·구금·달아남 → 수배.
##   바로 칼을 뽑는 세력은 공동체 데이터 law "none"(또는 공동체가 아닌 세력) — 예전처럼 적대로 돌아선다.
##   쫓기는 것은 저지른 캐릭터뿐이다. 말은 동료가 대신할 수 있다(대화의 '말 맡기기').
##   world["wanted"] = {공동체: {캐릭터: {"level", "fine", "worth", "goods": {아이템: 개수}, "quiet": 못 본 척하는 남은 틱}}}
##   world["stolen"] = {공동체: {아이템: 개수}} 그 공동체의 상인은 알아본다. 종이 두 번 지나면 잊는다(bells.gd).
##   추궁 대화는 하나(law_confront) — 글의 {fine}·{bribe}·{name}은 dialogue.gd가 여기서 채운다.

const Interact := preload("res://scripts/rules/interact.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Deeds := preload("res://scripts/rules/deeds.gd")
const Trespass := preload("res://scripts/rules/trespass.gd")
const DIALOGUE := "law_confront"
const QUIET := 10  # 달아난 뒤 못 알아보는 틱(1분)
const MAX_LEVEL := 4


static func crime(kind: String) -> Dictionary:
	return RulesDB.get_entry("crime", kind)


## 들켰다. worth = 물건값(금화). 결과: "confront"(추궁 대화가 열린다) | "hostile"(적대로 돌아섰다) | "unknown"(누군지 모른다)
static func caught(world: Dictionary, who: Node, witness: Node, kind: String, worth: int = 0, goods: Dictionary = {}) -> String:
	if load("res://scripts/rules/item_traits.gd").disguised(who):
		Deeds.record(world, kind, who, witness, worth, true)
		EventBus.on_bark.emit(witness, {"ko": "도둑이야! 저건 누구지? 처음 보는 얼굴인데.", "en": "Thief! Who was that? I've never seen that face."})
		return "unknown"
	Deeds.record(world, kind, who, witness, worth)
	var com := Deeds.community_of(witness.faction)
	if com.is_empty() or str(com.get("law", "fine")) == "none":
		Resolver.turn_hostile(who, witness)
		return "hostile"
	var c := crime(kind)
	var ch: Dictionary = world.get_or_add("wanted", {}).get_or_add(com["id"], {}).get_or_add(str(who.name), {"level": 0, "fine": 0, "worth": 0, "goods": {}, "quiet": 0})
	ch["fine"] = int(ch["fine"]) + maxi(int(c.get("fine", 10)), roundi(worth * float(c.get("fine_mult", 0))))
	ch["worth"] = int(ch["worth"]) + worth
	ch["level"] = mini(MAX_LEVEL, int(ch["level"]) + int(c.get("weight", 1)))
	for item: String in goods:
		ch["goods"][item] = int(ch["goods"].get(item, 0)) + int(goods[item])
	ch["dialogue"] = str(c.get("dialogue", ch.get("dialogue", DIALOGUE)))  # 사람이 다친 일은 묻는 말이 다르다(law_body)
	ch["lasting"] = bool(c.get("lasting", ch.get("lasting", false)))
	for f: String in world.get("flags", {}).keys():
		if f.begins_with("failed_%s_" % ch["dialogue"]):
			world["flags"].erase(f)  # 새 죄에는 새로 변명할 수 있다
	_confront(world, who, witness, str(com["id"]))
	return "confront"


static func _confront(world: Dictionary, who: Node, witness: Node, com: String) -> void:
	world["law_case"] = {"community": com, "who": str(who.name)}
	world["pending_dialogue"] = {"id": str(world["wanted"][com][str(who.name)].get("dialogue", DIALOGUE)), "npc": witness, "reason": "law", "speaker": who}


## 지금 추궁받는 사건(없으면 {})
static func case_of(world: Dictionary) -> Dictionary:
	var lc: Dictionary = world.get("law_case", {})
	return world.get("wanted", {}).get(lc.get("community", ""), {}).get(lc.get("who", ""), {})


static func bribe(world: Dictionary) -> int:
	return maxi(15, roundi(int(case_of(world).get("worth", 0)) * 1.5))


## 아직 지니고 있는 훔친 물건 {아이템: 개수}
static func goods_held(world: Dictionary) -> Dictionary:
	var out := {}
	for item: String in case_of(world).get("goods", {}):
		var n := mini(int(case_of(world)["goods"][item]), Interact.count(world, item))
		if n > 0:
			out[item] = n
	return out


## 대화 조건 law:<…>
static func met(world: Dictionary, k: String) -> bool:
	var ch := case_of(world)
	match k:
		"can_pay":
			return Interact.count(world, "gold") >= int(ch.get("fine", 0))
		"can_bribe":
			return int(ch.get("worth", 0)) > 0 and Interact.count(world, "gold") >= bribe(world) \
				and bool(RulesDB.get_entry("community", str(world.get("law_case", {}).get("community", ""))).get("bribe", false))
		"has_goods":
			return not goods_held(world).is_empty()
		"again":
			return int(ch.get("runs", 0)) > 0
		"fined":
			return int(ch.get("fine", 0)) > 0
	return false


## 말로 넘기기의 난이도: 12 + 죄의 무게 × 2, 꺼리면 +2, 이웃이면 −2
static func dc(world: Dictionary) -> int:
	return 12 + int(case_of(world).get("level", 1)) * 2 - Deeds.step(world, str(world.get("law_case", {}).get("community", ""))) * 2


## 대화 효과 {"type": "law", "do": …}
static func act(world: Dictionary, what: String, npc: Node) -> void:
	var lc: Dictionary = world.get("law_case", {})
	var ch := case_of(world)
	if ch.is_empty():
		return
	var com := str(lc["community"])
	match what:
		"return":
			var held := goods_held(world)
			for item: String in held:
				Interact.take(world, item, int(held[item]))
				_forget_goods(world, com, item, int(held[item]))
			ch["goods"] = {}
			ch["worth"] = 0
			ch["fine"] = int(ch["fine"]) / 2
		"pay":
			Interact.take(world, "gold", int(ch["fine"]))
			_clear(world, com, str(lc["who"]), "paid")
		"bribe":
			Interact.take(world, "gold", bribe(world))
			if npc != null:
				Deeds.remember(world, str(npc.name), "bribed")
			_clear(world, com, str(lc["who"]), "bribed")
		"let_go":
			_clear(world, com, str(lc["who"]), "talked")
		"harsher":
			ch["fine"] = ceili(int(ch["fine"]) * 1.5)
		"jail":
			# 하룻밤: 훔친 물건은 두고 나온다. 쉬지 못한 밤이라 짧은 휴식이 남지 않고, 소문이 난다. 종은 울리지 않는다(종은 이야기로만)
			act(world, "return", npc)
			world["short_rests_left"] = 0
			Deeds.shift(world, com, -1, {"ko": "하룻밤 갇혔다.", "en": "Spent a night locked up."})
			_clear(world, com, str(lc["who"]), "jailed")
		"flee":
			ch["quiet"] = QUIET
			ch["runs"] = int(ch.get("runs", 0)) + 1
			ch["level"] = mini(MAX_LEVEL, int(ch["level"]) + 1)
			Deeds.shift(world, com, -1, {"ko": "추궁받다가 달아났다.", "en": "Ran when questioned."})


static func _clear(world: Dictionary, com: String, who: String, how: String) -> void:
	world["wanted"][com].erase(who)
	for d: Dictionary in world.get("deeds", []):
		if d["community"] == com and d["who"] == who and d["settled"] == "":
			d["settled"] = how


# ---------- 장물 ----------

static func mark_stolen(world: Dictionary, com: String, item: String, n: int) -> void:
	if com == "" or item == "gold":
		return
	var st: Dictionary = world.get_or_add("stolen", {}).get_or_add(com, {})
	st[item] = int(st.get(item, 0)) + n


static func _forget_goods(world: Dictionary, com: String, item: String, n: int) -> void:
	var st: Dictionary = world.get("stolen", {}).get(com, {})
	if st.has(item):
		st[item] = int(st[item]) - n
		if int(st[item]) <= 0:
			st.erase(item)


static func is_stolen_from(world: Dictionary, com: String, item: String) -> bool:
	return com != "" and int(world.get("stolen", {}).get(com, {}).get(item, 0)) > 0


## 그 공동체가 이 캐릭터를 찾고 있나
static func wanted(world: Dictionary, com: String, who: String) -> bool:
	return world.get("wanted", {}).get(com, {}).has(who)


# ---------- 알아봄 ----------

## 수배된 캐릭터가 그 공동체 사람 눈에 띄면 다시 추궁(탐험 걸음·틱마다). 변장 중이면 모른다.
static func watch(world: Dictionary, c: Node, tick: bool) -> bool:
	if world.get("wanted", {}).is_empty() or c.dead or world.has("pending_dialogue"):
		return false
	for com: String in world["wanted"]:
		var ch: Dictionary = world["wanted"][com].get(str(c.name), {})
		if ch.is_empty():
			continue
		if tick and int(ch.get("quiet", 0)) > 0:
			ch["quiet"] = int(ch["quiet"]) - 1
		if int(ch.get("quiet", 0)) > 0 or load("res://scripts/rules/item_traits.gd").disguised(c):
			continue
		for f: String in RulesDB.get_entry("community", com).get("factions", []):
			var w := Trespass._watcher(world["grid"], c, f)
			if w != null and world["grid"].distance_between(c, w) <= 8:
				_confront(world, c, w, com)
				return true
	return false


## 종이 한 번 울리면 한 단계 낮아진다(살인은 아님). 0이면 잊는다.
static func cool(world: Dictionary) -> void:
	for com: String in world.get("wanted", {}):
		for who: String in world["wanted"][com].keys():
			var ch: Dictionary = world["wanted"][com][who]
			if ch.get("lasting", false):
				continue
			ch["level"] = int(ch["level"]) - 1
			if int(ch["level"]) <= 0:
				world["wanted"][com].erase(who)


## 글의 {fine}·{bribe}·{name} 채우기(추궁 대화)
static func fill(world: Dictionary, text: Dictionary) -> Dictionary:
	if not world.has("law_case") or not "{" in str(text.get("ko", "")):
		return text
	var nm := {"ko": "", "en": ""}
	for c: Node in world.get("party", []):
		if str(c.name) == str(world["law_case"]["who"]):
			nm = {"ko": c.label(), "en": c.label()}
	var out := {}
	for l: String in text:
		out[l] = str(text[l]).replace("{fine}", str(int(case_of(world).get("fine", 0)))).replace("{bribe}", str(bribe(world))).replace("{name}", str(nm.get(l, "")))
	return out

extends RefCounted
## 대화 조건의 말머리 토큰(룰북 5단계, 2026-12-25): "말하는 사람이 누구인가"를 묻는 조건.
##   class:cleric · subclass:… · species:dwarf(혈통 id도) · background:sage · cap:<능력 태그> · prof:religion(숙련 기술)
##   마음과 소문(deeds.gd·law.gd): regard:tis_deceit(그 동료가 그 표식을 세 번 이상 봤다) · fond:tis · sour:tis(기운 마음 ±3) · warm:tis(+2 이상 — 합류할 만하다) · cool:tis(−1 이하 — 마음이 상했다)
##   favor:tis_40(호감도가 40 이상 — favor.gd. 아래는 !favor:tis_40)
##   here:tis(파티나 캠프에 살아 있다) · love:tis(연인) · love:any · love:two — bonds.gd
##   kin:<공동체>(이웃 이상) · shunned:<공동체>(꺼림 이하) · knows:theft(지금 말하는 상대가 기억) · law:<추궁 상태> · wanted:any(어디서든 쫓기는 중) · names:read(이름의 책을 다 읽어 줬다)
##   spell:speak_with_dead(쓸 수 있는 주문) · item:tithe_ledger(파티 소지품 — item:star_rivet*5는 다섯 개) · level:5(그 레벨 이상)
##   most:tis_deceit(세 번 이상 본 표식 중 그 동료가 가장 많이 본 것)
##   across:bars(창살을 사이에 두고) · room:cell_tis(말하는 사람이 그 방 안에 — 맵 talk_rooms) — talk_reach.gd · map:tithe_cells(지금 있는 맵)
## 말하는 사람(who)을 모르는 자리(시작 노드·구역 대화·맵 조건)에서는 살아 있는 파티원 중 한 명이라도 맞으면 된다.
## 선택지 앞 꼬리표는 label이 만든다(글에 적지 않는다).

const Deeds := preload("res://scripts/rules/deeds.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const HEADS := {"class": "class", "species": "species", "background": "background", "item": "item", "spell": "spell"}
const SKILLS := {"sleight_of_hand": "손재주", "persuasion": "설득", "intimidation": "위협", "deception": "기만", "insight": "통찰",
	"investigation": "조사", "arcana": "비전", "history": "역사", "perception": "지각", "survival": "생존", "athletics": "운동",
	"acrobatics": "곡예", "stealth": "은신", "religion": "종교", "medicine": "의학", "nature": "자연", "performance": "공연",
	"animal_handling": "동물 조련"}
## 주문이 켜는 표시(dialogue_tags)의 꼬리표
const TAG_NAMES := {"thoughts": {"ko": "생각 읽기", "en": "Read Thoughts"}, "animals": {"ko": "짐승의 말", "en": "Beast Speech"},
	"corpse": {"ko": "죽은 자의 말", "en": "Speak with Dead"}, "charmed": {"ko": "매혹", "en": "Charm"},
	"suggested": {"ko": "암시", "en": "Suggestion"}, "disguised": {"ko": "변장", "en": "Disguise"},
	"ancient_text": {"ko": "언어 이해", "en": "Comprehend"}, "any_creature": {"ko": "방언", "en": "Tongues"},
	"truth": {"ko": "진실의 지대", "en": "Zone of Truth"}}
## 상대에게 건 주문: 표시만으로는 모자라고 지금 말하는 상대가 그 상태여야 한다(2026-12-28 — 한 번 걸면 누구에게나 통하던 것)
const ON_TARGET := ["charmed", "suggested"]


## 주문 표시 k가 지금 이 대화에서 먹히는가
static func tag_on(w: Dictionary, k: String) -> bool:
	if not w.get("dialogue_tags", {}).has(k):
		return false
	if not k in ON_TARGET:
		return true
	var g: Variant = w.get("grid")
	if not g is Node or str(w.get("talking_to", "")) == "":
		return false
	return g.creatures().any(func(c: Node) -> bool: return str(c.name) == str(w["talking_to"]) and not c.dead and c.has_condition("charmed"))


## 긴 휴식: 주문이 켠 대화 표시가 꺼진다(rest.gd)
static func clear_spells(w: Dictionary) -> void:
	for k: String in TAG_NAMES:
		w.get("dialogue_tags", {}).erase(k)


static func is_token(k: String) -> bool:
	return ":" in k


static func met(w: Dictionary, who: Variant, k: String) -> bool:
	var head := k.get_slice(":", 0)
	var v := k.substr(head.length() + 1)
	match head:
		"item":
			return Interact.count(w, v.get_slice("*", 0)) >= maxi(1, int(v.get_slice("*", 1)) if "*" in v else 1)  # item:star_rivet*5 = 다섯 개
		"regard":
			return Deeds.seen_count(w, v.get_slice("_", 0), v.get_slice("_", 1)) >= Deeds.STEADY
		"most":  # most:tis_deceit — 그 동료가 가장 많이 본 표식(세 번 이상)
			return Deeds.strongest(w, v.get_slice("_", 0)) == v.get_slice("_", 1) and Deeds.seen_count(w, v.get_slice("_", 0), v.get_slice("_", 1)) >= Deeds.STEADY
		"fond":
			return Deeds.leaning(w, v) >= Deeds.STEADY
		"sour":
			return Deeds.leaning(w, v) <= -Deeds.STEADY
		"warm":
			return Deeds.leaning(w, v) >= Deeds.WARM
		"cool":
			return Deeds.leaning(w, v) < 0
		"favor":  # favor:tis_40 — 호감도가 그 점수 이상
			return load("res://scripts/rules/favor.gd").value(w, v.get_slice("_", 0)) >= int(v.get_slice("_", 1))
		"here", "love":
			return load("res://scripts/rules/bonds.gd").met(w, head, v)
		"kin":
			return Deeds.step(w, v) > 0
		"shunned":
			return Deeds.step(w, v) < 0
		"knows":
			return Deeds.remembers(w, str(w.get("talking_to", "")), v)
		"wanted":  # wanted:any = 어디서든 쫓기는 중, wanted:<공동체>
			return w.get("wanted", {}).keys().any(func(c: String) -> bool: return (v == "any" or c == v) and not w["wanted"][c].is_empty())
		"names":  # 이름의 책(names_book.gd): names:none · unread · read
			return load("res://scripts/rules/names_book.gd").met(w, v)
		"law":
			return load("res://scripts/rules/law.gd").met(w, v)
		"map":
			return str(w.get("map_id", "")) == v
		"across", "room":
			return load("res://scripts/rules/talk_reach.gd").met(w, head, v)
	if who is Node and is_instance_valid(who):
		return _of(who, head, v)
	return w.get("party", []).any(func(c: Variant) -> bool: return is_instance_valid(c) and not c.dead and _of(c, head, v))


static func _of(c: Node, head: String, v: String) -> bool:
	match head:
		"class":
			return c.class_id == v or c.class_levels.has(v)
		"subclass":
			return c.subclass_id == v or v in c.subclass_ids.values()
		"species":
			return c.species_id == v or c.lineage_id == v
		"background":
			return c.background_id == v
		"cap":
			return c.has_cap(v)
		"prof":
			return float(c.skill_bonuses.get(v, 0)) > 0.0
		"spell":
			return v in c.spells or v in c.prepared
		"level":
			return c.level >= int(v)
	return false


## 선택지 꼬리표 {"ko", "en"}. 조건 중 지금 맞는 첫 말머리·주문 표시. 없으면 {}
static func label(w: Dictionary, who: Node, requires: Array) -> Dictionary:
	for t: String in requires:
		if t.begins_with("!"):
			continue
		for k: String in t.split("|"):
			if TAG_NAMES.has(k) and tag_on(w, k):
				return TAG_NAMES[k]
			if is_token(k) and met(w, who, k):
				return _name(k, who)
	return {}


static func _name(k: String, who: Node) -> Dictionary:
	var head := k.get_slice(":", 0)
	var v := k.substr(head.length() + 1).get_slice("*", 0)
	if head == "prof":
		return {"ko": SKILLS.get(v, v), "en": v.capitalize()}
	if HEADS.has(head):
		return RulesDB.get_entry(HEADS[head], v).get("name", {"ko": v, "en": v.capitalize()})
	return {"ko": who.label(), "en": who.label()} if head in ["cap", "subclass"] else {}


## 데이터 검증용: 모르는 토큰이면 까닭, 맞으면 ""
static func problem(k: String, exists: Callable) -> String:
	var head := k.get_slice(":", 0)
	var v := k.substr(head.length() + 1)
	if HEADS.has(head):
		return "" if exists.call(HEADS[head], v.get_slice("*", 0)) else "%s '%s'이(가) 없다" % [head, v]
	if head == "prof":
		return "" if SKILLS.has(v) else "기술 '%s'이(가) 없다" % v
	if head == "map":
		return "" if not RulesDB.get_entry("map", v).is_empty() else "맵 '%s'이(가) 없다" % v
	if head == "across":
		return "" if v == "bars" else "across:bars만 있다"
	if head == "room":
		return "" if RulesDB.entries_ro("map").any(func(m: Dictionary) -> bool: return m.get("talk_rooms", []).any(func(r: Dictionary) -> bool: return str(r["id"]) == v)) else "방 '%s'이(가) 어느 맵 talk_rooms에도 없다" % v
	if head == "level":
		return "" if v.is_valid_int() else "level은 숫자"
	if head == "love" and v in ["any", "two"]:
		return ""
	if head in ["fond", "sour", "warm", "cool", "here", "love"]:
		return "" if exists.call("regard", v) else "동료 '%s'이(가) regard.json에 없다" % v
	if head == "favor":
		return "" if exists.call("regard", v.get_slice("_", 0)) and v.get_slice("_", 1).is_valid_int() else "favor:<동료>_<점수> '%s'" % v
	if head in ["regard", "most"]:
		return "" if exists.call("regard", v.get_slice("_", 0)) and Deeds.MARKS.has(v.get_slice("_", 1)) else "동료·표식 '%s'" % v
	if head in ["kin", "shunned"]:
		return "" if exists.call("community", v) else "공동체 '%s'이(가) 없다" % v
	if head == "names":
		return "" if v in ["none", "unread", "read"] else "이름의 책 상태 '%s'이(가) 없다" % v
	if head == "wanted":
		return "" if v == "any" or exists.call("community", v) else "공동체 '%s'이(가) 없다" % v
	return "" if head in ["cap", "subclass", "knows", "law"] else "모르는 말머리 '%s'" % head

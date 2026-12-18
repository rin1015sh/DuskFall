extends RefCounted
## 고르는 재주의 기본 선택(감사 D-16 — 2026-12-11). 레벨 업에서 재주를 골랐는데 명세에 하위 선택이 없으면 채운다.
## 숙련(기술 3)·무기의 달인(무기 4)·의식 시전자·주문 저격수(주문)·전투 기법 연마(기법 2)·마법 입문(소마법 2 + 1레벨 1).
## 창에서 직접 고르기는 다음 — 지금은 빈 손으로 끝나지 않게 기본값을 넣는다.

const Builder := preload("res://scripts/rules/character_builder.gd")


static func fill(c: Node, spec: Dictionary) -> void:
	for fid: String in _feats(spec):
		if spec.has(fid):
			continue
		var v: Variant = default_for(c, fid, spec)
		if v != null:
			spec[fid] = v


## 재주 하나의 기본 하위 선택(레벨 업 창이 처음 채우는 값도 이것). 고를 것이 없으면 null.
static func default_for(c: Node, fid: String, spec: Dictionary = {}) -> Variant:
	var ft := RulesDB.get_entry("feat", fid)
	if ft.has("spell_list"):
		return _spell_feat(c, ft)
	var ch: Dictionary = ft.get("choose", {})
	var n := int(ch.get("count", 0))
	match str(ch.get("kind", "")):
		"skills":
			return _skills(c, spec, n)
		"weapons", "spells", "special_attacks":
			return (options(c, fid) as Array).filter(func(o: Dictionary) -> bool: return not o["known"]).map(func(o: Dictionary) -> String: return o["id"]).slice(0, n)
	return null


## 고를 수 있는 것 목록(레벨 업 창): [{id, name {ko,en}, known(이미 가짐 — 고를 수 없음)}]. 마법 입문은 spell_options.
static func options(c: Node, fid: String) -> Array:
	var ch: Dictionary = RulesDB.get_entry("feat", fid).get("choose", {})
	var out: Array = []
	match str(ch.get("kind", "")):
		"skills":
			for s: String in Builder.SKILL_ABILITY.keys():
				out.append({"id": s, "name": {}, "known": c.skill_bonuses.has(s)})
		"weapons":
			for w: Dictionary in RulesDB.entries("weapon"):
				var cat := str(w.get("category", ""))
				if not (cat.begins_with("martial") or cat.begins_with("simple")) or w.has("base"):
					continue
				var grp := "martial" if cat.begins_with("martial") else "simple"
				out.append({"id": str(w["id"]), "name": w.get("name", {}), "known": str(w["id"]) in c.weapon_proficiencies or grp in c.weapon_proficiencies})
		"spells":
			for sid: String in ch.get("from", []):
				out.append({"id": sid, "name": RulesDB.get_entry("spell", sid).get("name", {}), "known": sid in c.spells})
		"special_attacks":
			var have: Array = c.get_meta("special_attacks", [])
			for w: Dictionary in RulesDB.entries("weapon_action"):
				if str(w.get("group", "")) == str(ch.get("group", "")):
					out.append({"id": str(w["id"]), "name": w.get("name", {}), "known": str(w["id"]) in have})
	return out


## 마법 입문 고를 것: 레벨(0 소마법·1 주문)마다 그 목록 클래스의 포함 주문.
static func spell_options(c: Node, fid: String, level: int) -> Array:
	var lst := str(RulesDB.get_entry("feat", fid).get("spell_list", ""))
	var out: Array = []
	for sp: Dictionary in RulesDB.entries("spell"):
		if int(sp.get("level", -1)) == level and lst in sp.get("classes", []) and str(sp.get("game_status", "")) == "included":
			out.append({"id": str(sp["id"]), "name": sp.get("name", {}), "known": str(sp["id"]) in c.spells})
	return out


## 명세의 능력치 향상 칸에서 고른 재주(주 클래스·멀티클래스 항목)
static func _feats(spec: Dictionary) -> Array:
	var out: Array = []
	var srcs: Array = [spec.get("asi", {})]
	for e: Dictionary in spec.get("classes", []):
		srcs.append(e.get("asi", {}))
	for asi: Dictionary in srcs:
		for lv: String in asi:
			if (asi[lv] as Dictionary).has("feat"):
				out.append(str(asi[lv]["feat"]))
	return out


## 아직 숙련이 아닌 기술 중 능력 수정치가 높은 것(이미 다른 재주가 고른 것 빼고)
static func _skills(c: Node, spec: Dictionary, n: int) -> Array:
	var taken: Array = []
	for k: String in spec:
		if RulesDB.get_entry("feat", k).get("choose", {}).get("kind", "") == "skills" and spec[k] is Array:
			taken.append_array(spec[k])
	var opts: Array = Builder.SKILL_ABILITY.keys().filter(func(s: String) -> bool: return not c.skill_bonuses.has(s) and not s in taken)
	opts.sort_custom(func(a: String, b: String) -> bool:
		var ma: int = c.ability_mod(Builder.SKILL_ABILITY[a])
		var mb: int = c.ability_mod(Builder.SKILL_ABILITY[b])
		return ma > mb if ma != mb else a < b)
	return opts.slice(0, n)


## 마법 입문: 그 목록 클래스의 추천 빌드 소마법·주문을 먼저, 없으면 목록의 포함 주문
static func _spell_feat(c: Node, ft: Dictionary) -> Dictionary:
	var lst := str(ft["spell_list"])
	var db: Dictionary = RulesDB.get_entry("class", lst).get("default_build", {})
	var ok := func(sid: String, lv: int) -> bool:
		var sp := RulesDB.get_entry("spell", sid)
		return not sp.is_empty() and int(sp.get("level", -1)) == lv and lst in sp.get("classes", []) \
			and str(sp.get("game_status", "")) == "included" and not sid in c.spells
	var pick := func(lv: int, n: int, first: Array) -> Array:
		var out: Array = first.filter(func(s: String) -> bool: return ok.call(s, lv)).slice(0, n)
		for sp: Dictionary in RulesDB.entries("spell"):
			if out.size() >= n:
				break
			if ok.call(str(sp["id"]), lv) and not str(sp["id"]) in out:
				out.append(str(sp["id"]))
		return out
	return {"cantrips": pick.call(0, int(ft.get("cantrips", 2)), db.get("cantrips", [])),
		"spells": pick.call(1, int(ft.get("level1_spells", 1)), db.get("spells", []))}

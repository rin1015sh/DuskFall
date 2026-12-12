extends RefCounted
## 캐릭터 생성의 주문 배정·검증(클래스·하위 클래스·재주 주문 — 룰북 6단계).
## character_builder.gd에서 떼어 냄(2026-12-12) — 정적 함수 묶음, 나머지는 CharacterBuilder.

const Levels := preload("res://scripts/rules/levels.gd")
const SpellPrep := preload("res://scripts/rules/spell_prep.gd")
const CharacterBuilder := preload("res://scripts/rules/character_builder.gd")


## 하위 클래스 주문(subclass_spells): 하위 클래스 주문 목록, 슬롯 레벨 이하, 학파 제한(schools 밖은 free_school_by_level개까지)
static func validate_sub_spells(spec: Dictionary, entries: Array) -> PackedStringArray:
	var e := PackedStringArray()
	for ce: Dictionary in entries:
		var sub: Dictionary = {}
		var picked := str(spec.get("subclass", "")) if ce["primary"] and spec.get("classes", []).is_empty() else str(ce["entry"].get("subclass", ""))
		for sc: Dictionary in ce["cls"].get("subclasses", []):
			if str(sc["id"]) == picked:
				sub = sc
		var scs: Dictionary = sub.get("spellcasting", {})
		if scs.is_empty():
			continue
		var src: Dictionary = (spec if ce["primary"] else ce["entry"]).get("subclass_spells", {})
		var free := CharacterBuilder._by_level(scs.get("free_school_by_level", {}), int(ce["level"]), 99)
		var outside := 0
		var nk := CharacterBuilder._by_level(scs.get("known", {}), int(ce["level"]), 0)
		var top := CharacterBuilder._by_level_arr(scs.get("slots", {}), int(ce["level"])).size()
		var learned: Array = (src.get("spells", []) as Array).filter(func(s: Variant) -> bool:
			return int(RulesDB.get_entry("spell", str(s)).get("level", 99)) <= top).slice(0, nk)  # 지금 레벨에서 실제로 아는 주문만
		for k: String in ["cantrips", "spells"]:
			for sid: Variant in (src.get(k, []) if k == "cantrips" else learned):
				var sp := RulesDB.get_entry("spell", str(sid))
				if sp.is_empty() or not str(scs["list"]) in sp.get("classes", []):
					e.append("%s: %s는 %s 주문 목록에 없다" % [sub["id"], sid, scs["list"]])
					continue
				if (int(sp["level"]) == 0) != (k == "cantrips"):
					e.append("%s: %s는 %s가 아니다" % [sub["id"], sid, "소마법" if k == "cantrips" else "레벨 주문"])
				if k == "spells" and not scs.get("schools", []).is_empty() and not str(sp.get("school", "")) in scs["schools"]:
					outside += 1
		if outside > free:
			e.append("%s: %s 학파 밖 주문은 %d개까지" % [sub["id"], "·".join(scs["schools"]), free])
	return e


## 주문 재주 선택: 재주 spell_list 주문 목록에 있고 소마법/1레벨이 맞는지
static func validate_feat_spells(spec: Dictionary) -> PackedStringArray:
	var e := PackedStringArray()
	for fid: String in RulesDB.ids("feat"):
		var ft := RulesDB.get_entry("feat", fid)
		if not ft.has("spell_list") or not spec.has(fid):
			continue
		var pick: Dictionary = spec[fid]
		for k: String in ["cantrips", "spells"]:
			for sid: Variant in pick.get(k, []):
				var sp := RulesDB.get_entry("spell", str(sid))
				if sp.is_empty() or not str(ft["spell_list"]) in sp.get("classes", []):
					e.append("%s: %s는 %s 주문 목록에 없다" % [fid, sid, ft["spell_list"]])
				elif int(sp["level"]) != (0 if k == "cantrips" else 1):
					e.append("%s: %s는 %s가 아니다" % [fid, sid, "소마법" if k == "cantrips" else "1레벨 주문"])
	return e


## 주문 선택: 소마법·준비 주문은 클래스 주문 목록(주문 데이터 classes ∋ spellcasting.list)에 있고,
## (가진 슬롯보다 높은 준비 주문은 오류가 아니라 생성기가 건너뛴다 — 레벨이 오르면 열린다.)
static func validate_spells(cls: Dictionary, spec: Dictionary, lv: int) -> PackedStringArray:
	var e := PackedStringArray()
	var sc: Dictionary = cls.get("spellcasting", {})
	if sc.is_empty():
		if not spec.get("spells", []).is_empty() or not spec.get("cantrips", []).is_empty():
			e.append("%s는 주문을 쓰지 않는다" % cls["id"])
		return e
	var list := str(sc.get("list", cls["id"]))
	var lists := CharacterBuilder.extra_lists(cls, lv)
	lists.append(list)
	for k: String in ["cantrips", "spells"]:
		for sid: Variant in spec.get(k, []):
			var sp := RulesDB.get_entry("spell", str(sid))
			if sp.is_empty():
				e.append("모르는 주문 '%s'" % sid)
				continue
			if not lists.any(func(l: String) -> bool: return l in sp.get("classes", [])):
				e.append("%s는 %s 주문 목록에 없다" % [sid, list])
			if k == "cantrips" and int(sp["level"]) != 0:
				e.append("%s는 소마법이 아니다" % sid)
			if k == "spells" and int(sp["level"]) == 0:
				e.append("%s는 소마법이다(cantrips에)" % sid)
	return e


## 주문: 슬롯(한 시전 클래스면 그 표, 둘 이상이면 SRD 멀티클래스 표 — 계약 마법은 따로 pact_slot_N), 클래스마다 소마법·준비·주문서.
## 주 클래스는 명세 cantrips·spells·spellbook, 다른 클래스는 명세 classes 항목의 같은 키. c.spell_class = 주문 → 클래스(시전 능력).
static func _apply_spells(c: Node, entries: Array, sp: Dictionary, lin: Dictionary, spec: Dictionary, lv: int, extra_cantrips: int = 0) -> void:
	var spells: Array = []
	c.spellcasting_ability = ""
	c.spellbook = []
	c.prepared = []
	c.prepared_by_class = {}
	c.spell_class = {}
	c.set_meta("spell_ability", {})
	var casters: Array = entries.filter(func(e: Dictionary) -> bool: return not e["cls"].get("spellcasting", {}).is_empty())
	var normal: Array = casters.filter(func(e: Dictionary) -> bool: return str(e["cls"]["spellcasting"].get("progression", "full")) != "pact")
	var pact: Array = casters.filter(func(e: Dictionary) -> bool: return str(e["cls"]["spellcasting"].get("progression", "full")) == "pact")
	# 하위 클래스 주문 시전(엘드리치 나이트·아케인 트릭스터 — 1/3 시전자): 클래스에 주문 시전이 없고 하위 클래스에 있으면
	var subcasters: Array = entries.filter(func(e: Dictionary) -> bool:
		return e["cls"].get("spellcasting", {}).is_empty() and not (e["sub"] as Dictionary).get("spellcasting", {}).is_empty() \
			and int(e["level"]) >= int(e["sub"].get("level", 3)))
	if normal.size() + subcasters.size() >= 2:
		# BG3 유효 시전 레벨: 클래스마다 분수(완전 1, 절반 1/2, 1/3)를 더한 뒤 내림(bg3.wiki Spells — 2026-11-24)
		var esl := 0.0
		for e: Dictionary in normal:
			esl += float(e["level"]) if str(e["cls"]["spellcasting"].get("progression", "full")) == "full" else float(e["level"]) / 2.0
		for e: Dictionary in subcasters:
			esl += float(e["level"]) / 3.0
		var clv := int(floor(esl + 0.0001))
		var table: Array = Levels.multiclass_slots(clv)
		for i in table.size():
			c.resources["spell_slot_%d" % (i + 1)] = {"current": table[i], "max": table[i], "recharge": "long"}
	elif normal.is_empty() and subcasters.size() == 1:
		var scs: Dictionary = subcasters[0]["sub"]["spellcasting"]
		var ts: Array = CharacterBuilder._by_level_arr(scs.get("slots", {}), int(subcasters[0]["level"]))
		for i in ts.size():
			c.resources["spell_slot_%d" % (i + 1)] = {"current": ts[i], "max": ts[i], "recharge": "long"}
	elif normal.size() == 1:
		var sc0: Dictionary = normal[0]["cls"]["spellcasting"]
		var t0: Array = sc0["slots"].get(str(normal[0]["level"]), [])
		for i in t0.size():
			c.resources["spell_slot_%d" % (i + 1)] = {"current": t0[i], "max": t0[i], "recharge": str(sc0.get("slot_recharge", "long"))}
	for e: Dictionary in pact:
		var scp: Dictionary = e["cls"]["spellcasting"]
		var tp: Array = scp["slots"].get(str(e["level"]), [])
		# 계약 마법은 다른 시전 슬롯과 따로(짧은 휴식). 하위 클래스 시전자(엘드리치 나이트·비전 사기꾼)도 다른 시전자다(2026-12-05)
		var alone: bool = normal.is_empty() and subcasters.is_empty()
		var key := "spell_slot_%d" if alone else "pact_slot_%d"
		for i in tp.size():
			if int(tp[i]) > 0 or alone:
				c.resources[key % (i + 1)] = {"current": tp[i], "max": tp[i], "recharge": str(scp.get("slot_recharge", "short"))}
	for e: Dictionary in casters:
		var cs: Array = _class_spells(c, e, spec if e["primary"] else e["entry"], extra_cantrips if e["primary"] else 0)
		spells.append_array(cs)
		if c.spellcasting_ability == "" or e["primary"]:
			c.spellcasting_ability = str(e["cls"]["spellcasting"]["ability"])
	# 하위 클래스 주문: 명세 subclass_spells {cantrips, spells} — 레벨표 수만큼, 항상 준비(아는 주문), 시전 능력은 하위 클래스 것
	var sab: Dictionary = c.get_meta("spell_ability", {})
	for e: Dictionary in subcasters:
		var scs2: Dictionary = e["sub"]["spellcasting"]
		var src2: Dictionary = (spec if e["primary"] else e["entry"]).get("subclass_spells", {})
		var nc := CharacterBuilder._by_level(scs2.get("cantrips", {}), int(e["level"]), 0)
		var nk := CharacterBuilder._by_level(scs2.get("known", {}), int(e["level"]), 0)
		var top := CharacterBuilder._by_level_arr(scs2.get("slots", {}), int(e["level"])).size()
		var picks: Array = (src2.get("cantrips", []) as Array).slice(0, nc)
		for sid: Variant in (src2.get("spells", []) as Array):
			if picks.size() >= nc + nk:
				break
			if int(RulesDB.get_entry("spell", str(sid)).get("level", 99)) <= top:
				picks.append(sid)
		for sid: Variant in picks:
			spells.append(str(sid))
			sab[str(sid)] = str(scs2["ability"])
		if c.spellcasting_ability == "":
			c.spellcasting_ability = str(scs2["ability"])
	c.set_meta("spell_ability", sab)
	for e: Dictionary in entries:
		for src: Dictionary in [e["cls"], e["sub"]]:
			for k: String in src.get("always_prepared", {}).keys():
				if int(e["level"]) >= int(k):
					for sid: String in src["always_prepared"][k]:
						spells.append(sid)  # 클래스·하위 클래스의 항상 준비 주문(준비 수에 세지 않음)
						if not c.spell_class.has(sid):
							c.spell_class[sid] = e["id"]
	# 고른 주문(choice_kind spell — 바드 마법의 발견): spell_lists의 주문 중 소마법이거나 가진 슬롯 레벨 이하, 항상 준비
	var top_slot := 0
	for i in range(1, 10):
		if c.resources.has("spell_slot_%d" % i) or c.resources.has("pact_slot_%d" % i):
			top_slot = i
	for fid: String in c.feature_data:
		var f: Dictionary = c.feature_data[fid]
		if str(f.get("choice_kind", "")) != "spell" or not spec.get(fid) is Array:
			continue
		for sid: Variant in (spec[fid] as Array).slice(0, int(f.get("count", 1))):
			var spd := RulesDB.get_entry("spell", str(sid))
			if spd.is_empty():
				continue
			if f.has("spell_level"):
				if int(spd["level"]) != int(f["spell_level"]):
					continue  # 신비한 비전(워락): 정해진 레벨의 주문 하나, 긴 휴식마다 슬롯 없이 1회
				if f.get("from_spellbook", false) and not str(sid) in c.spellbook and not str(sid) in spec.get("spells", []):
					continue  # 주문 숙달·대표 주문(위저드): 주문서의 주문
				if f.get("at_will", false):
					var aw: Array = c.get_meta("chosen_at_will", [])
					aw.append(str(sid))
					c.set_meta("chosen_at_will", aw)  # 주문 숙달(위저드 18레벨): 가장 낮은 레벨로 마음대로
				else:
					c.resources["innate_" + str(sid)] = {"current": 1, "max": 1, "recharge": str(f.get("recharge", "long"))}
			elif int(spd["level"]) > top_slot:
				continue
			if not (f.get("spell_lists", []) as Array).any(func(l: String) -> bool: return l in spd.get("classes", [])):
				continue
			spells.append(str(sid))
			if not c.spell_class.has(str(sid)):
				c.spell_class[str(sid)] = str(c.feature_class.get(fid, c.class_id))
	for cid: String in c.prepared_by_class:
		for sid: String in c.prepared_by_class[cid]:
			if not sid in c.prepared:
				c.prepared.append(sid)
	for s: Dictionary in sp.get("spells", []) + lin.get("spells", []):
		if lv >= int(s["level"]):
			spells.append(s["spell"])
			# 종족·혈통 주문(SRD 유산): 슬롯 없이 긴 휴식마다 1회(innate_<주문> — 무료 횟수 먼저), 슬롯으로도 시전
			if int(RulesDB.get_entry("spell", str(s["spell"])).get("level", 0)) > 0:
				c.resources["innate_" + str(s["spell"])] = {"current": 1, "max": 1, "recharge": "long"}
	var uniq: Array = []
	for s: String in spells:
		if not s in uniq and not RulesDB.get_entry("spell", s).is_empty():
			uniq.append(s)
	c.spells = uniq
	if c.spellcasting_ability == "" and not uniq.is_empty():
		c.spellcasting_ability = spec.get("origin_ability", "cha")


## 한 시전 클래스의 소마법·준비 주문(주문서형이면 주문서). src = 그 클래스의 명세(주 클래스는 명세 전체, 다른 클래스는 classes 항목).
## 준비할 수 있는 레벨은 그 클래스만 있는 것처럼(SRD 멀티클래스 — 자기 표의 슬롯 레벨까지).
static func _class_spells(c: Node, e: Dictionary, src: Dictionary, extra_cantrips: int) -> Array:
	var sc: Dictionary = e["cls"]["spellcasting"]
	var clv := int(e["level"])
	var out: Array = []
	var cantrips: Array = src.get("cantrips", []).slice(0, CharacterBuilder._by_level(sc["cantrips"], clv, 0) + extra_cantrips)
	for sid: Variant in cantrips:
		out.append(str(sid))
		c.spell_class[str(sid)] = e["id"]
	var max_slot: int = sc["slots"].get(str(clv), []).size()
	var castable: Array = src.get("spells", []).filter(func(sid: Variant) -> bool:
		var l := int(RulesDB.get_entry("spell", str(sid)).get("level", 99))
		return l >= 1 and l <= max_slot)
	# 주문서형: 주문서 = 명세 spellbook(두루마리로 배운 것 포함), 없으면 명세 주문에서 기본 크기만큼. 준비는 주문서 안에서만
	if str(sc.get("type", "")) == "spellbook":
		var book: Array = []
		for sid: Variant in src.get("spellbook", []):
			if not str(sid) in book and not RulesDB.get_entry("spell", str(sid)).is_empty():
				book.append(str(sid))
		# 크기 = 기본(6 + 레벨당 2) + 학파 무료 주문(grants.spellbook_school — 방출 학자) + 두루마리로 배운 수
		var base_size := int(sc.get("spellbook", {}).get("1", 6)) + int(sc.get("spellbook", {}).get("per_level", 2)) * (clv - 1)
		var target := base_size + int(src.get("spellbook_learned", 0))
		for f: Dictionary in c.feature_data.values():
			var bonus: Dictionary = f.get("grants", {}).get("spellbook_school", {})
			if bonus.is_empty():
				continue
			var slots_then: int = sc["slots"].get(str(int(f.get("level", 1))), []).size()
			var n := int(bonus.get("count", 0)) + int(bonus.get("per_new_slot_level", 0)) * maxi(0, max_slot - slots_then)
			var have := book.filter(func(x: String) -> bool: return str(RulesDB.get_entry("spell", x).get("school", "")) == str(bonus["school"])).size()
			target += n
			for sid: Variant in castable:
				if have >= n:
					break
				var se := RulesDB.get_entry("spell", str(sid))
				if str(se.get("school", "")) == str(bonus["school"]) and not str(sid) in book:
					book.append(str(sid))
					have += 1
		for sid: Variant in castable:
			if book.size() >= target:
				break
			if not str(sid) in book:
				book.append(str(sid))
		c.spellbook = book
		castable = castable.filter(func(sid: Variant) -> bool: return str(sid) in book)
	var prep: Array = []
	for sid: Variant in castable:
		if not str(sid) in prep:
			prep.append(str(sid))
	prep = prep.slice(0, SpellPrep.prepared_limit(sc, clv, c.ability_mod(str(sc.get("ability", "int")))))
	for sid: String in prep:
		c.spell_class[sid] = e["id"]
	c.prepared_by_class[e["id"]] = prep
	out.append_array(prep)
	return out


## 주문 재주(마법 입문 등 — 재주 데이터 spell_list·cantrips·level1_spells): 명세 키 = 재주 id, 값 {"cantrips": [...], "spells": [...]}.
## 소마법은 그냥 쓰고, 1레벨 주문은 슬롯이 있으면 슬롯으로, 없으면 긴 휴식마다 1회(innate_<주문>).
static func _apply_feat_spells(c: Node, feats: Array, spec: Dictionary) -> void:
	for fid: String in feats:
		var ft := RulesDB.get_entry("feat", fid)
		if not ft.has("spell_list"):
			continue
		var pick: Dictionary = spec.get(fid, {})
		for sid: Variant in pick.get("cantrips", []).slice(0, int(ft.get("cantrips", 0))) + pick.get("spells", []).slice(0, int(ft.get("level1_spells", 0))):
			var s := str(sid)
			if RulesDB.get_entry("spell", s).is_empty() or c.spells.has(s):
				continue
			c.spells.append(s)
			if ft.has("casting_ability"):
				var sab: Dictionary = c.get_meta("spell_ability", {})
				sab[s] = str(ft["casting_ability"])  # 마법 입문(BG3): 목록마다 시전 능력이 정해져 있다
				c.set_meta("spell_ability", sab)
			if int(RulesDB.get_entry("spell", s)["level"]) > 0:
				c.resources["innate_" + s] = {"current": 1, "max": 1, "recharge": "long"}
		if c.spellcasting_ability == "":
			c.spellcasting_ability = str(ft.get("casting_ability", pick.get("ability", "")))

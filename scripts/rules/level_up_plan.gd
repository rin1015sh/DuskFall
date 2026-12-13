extends RefCounted
## 레벨 업에서 고를 것(2026-12-06, BG3식 레벨 업 창 — scenes/ui/level_up_window.gd). 상태 없음.
## plan(c, cid) → 이번 레벨 업(그 클래스 +1)에서 물을 단계:
##   subclass   — 그 클래스가 하위 클래스를 얻는 레벨이면 선택지(지금 값이 기본)
##   choices    — 이번 클래스 레벨에 새로 얻는 고르는 기능(전투 방식·전문화·기법·선택 기능 …)
##   asi        — 능력치 향상 레벨이면 Progression.feat_choices
##   cantrips_n·spells_n — 새로 배우는 소마법·주문 수(아는 주문형·주문서형만 — 준비형은 주문서 K 창에서 준비)
## extra(picks)를 Progression.level_up(world, c, cid, extra)에 그대로 넘긴다(next_spec이 subclass·choices·learn_*·asi_pick을 읽는다).
## 클래스 이름은 코드에 적지 않는다 — 모두 클래스 데이터(subclasses·features choice_kind·spellcasting)에서.

const Builder := preload("res://scripts/rules/character_builder.gd")
const SpellPrep := preload("res://scripts/rules/spell_prep.gd")
const Progression := preload("res://scripts/rules/progression.gd")

## 레벨 업 창에서 묻는 고르는 기능 종류(그 밖 — spell 등 — 은 추천 빌드로 자동)
const ASK_KINDS := ["option", "feat", "expertise", "skill", "spell_pick", "special_attack"]


static func cur_level(c: Node, cid: String) -> int:
	return c.class_level(cid) if c.class_levels.has(cid) or cid == str(c.class_id) else 0


static func plan(c: Node, cid: String) -> Dictionary:
	var cls := RulesDB.get_entry("class", cid)
	var cur := cur_level(c, cid)
	var nl := cur + 1
	var out := {"class": cid, "from": cur, "to": nl, "new_class": cur == 0}
	# 하위 클래스: 가장 이른 하위 클래스 레벨에 닿는 레벨 업에서 고른다
	var min_lv := 99
	for sc: Dictionary in cls.get("subclasses", []):
		min_lv = mini(min_lv, int(sc.get("level", 3)))
	out["subclass_options"] = (cls.get("subclasses", []) as Array).filter(func(sc: Dictionary) -> bool: return int(sc.get("level", 3)) <= nl) if nl == min_lv else []
	out["subclass_default"] = default_subclass(c, cid)
	out["asi"] = Progression.asi_level_for(c, cid) > 0
	var g := spell_gain(c, cid)
	out.merge(g)
	out.merge(prepare_gain(c, cid))
	return out


## 지금 정해진 하위 클래스(새 클래스면 추천 빌드)
static func default_subclass(c: Node, cid: String) -> String:
	if cur_level(c, cid) == 0:
		return str(Progression.new_class_extra(c, cid).get("subclass", ""))
	var spec: Dictionary = c.get_meta("spec", {})
	return str(Progression._entry_src(spec, cid).get("subclass", ""))


## 이번 클래스 레벨에 새로 얻는 고르는 기능: [{id, name, kind, n, many, options}] — 하위 클래스 기능은 고른 하위 클래스로.
static func choices(c: Node, cid: String, subclass: String) -> Array:
	var cls := RulesDB.get_entry("class", cid)
	var nl := cur_level(c, cid) + 1
	var feats: Array = cls.get("features", []).duplicate()
	for sc: Dictionary in cls.get("subclasses", []):
		if str(sc["id"]) == subclass and int(sc.get("level", 3)) <= nl:
			feats.append_array(sc.get("features", []))
	var spec: Dictionary = c.get_meta("spec", {})
	var db: Dictionary = cls.get("default_build", {})
	var out: Array = []
	for f: Dictionary in feats:
		var kind := str(f.get("choice_kind", ""))
		if not kind in ASK_KINDS or f.has("choice_from"):
			continue
		var cbl: Dictionary = f.get("count_by_level", {})
		var keep: Array = []  # 이미 가진 기능의 뒷레벨 추가분(기법 3 → 5개 등): 앞서 고른 것은 두고 늘어난 수만 묻는다
		if int(f.get("level", 1)) != nl:
			var add := _added_count(f, nl)
			if int(f.get("level", 1)) > nl or add <= 0:
				continue
			keep = _kept(spec, str(f["id"]), Builder._by_level(cbl, nl - 1, int(f.get("count", 1))))
		var opts: Array = (f.get("choices", []) as Array).duplicate()
		opts = opts.filter(func(o: Variant) -> bool: return not o in keep)
		if kind == "expertise" and opts.is_empty():
			var expert: Array = spec.get("expertise", [])
			for sk: String in c.skill_bonuses:
				if int(c.skill_bonuses[sk]) == c.proficiency_bonus and not sk in expert:
					opts.append(sk)
		if kind == "feat":
			opts = opts.filter(func(o: String) -> bool: return not spec.values().has(o))
		if opts.is_empty():
			continue
		var n := int(cbl.get(str(nl), f.get("count", 1))) if keep.is_empty() and int(f.get("level", 1)) == nl else _added_count(f, nl)
		var many: bool = n > 1 or not cbl.is_empty() or f.has("count") or db.get(str(f["id"])) is Array
		# 기본: 명세에 미리 채워 둔 다음 것(추천 빌드 순서 — 고르지 않으면 전과 같은 결과) → 추천 빌드
		var dbv: Variant = db.get(str(f["id"]))
		if not keep.is_empty() and spec.get(str(f["id"])) is Array:
			dbv = (spec[str(f["id"])] as Array).slice(keep.size()) + (dbv if dbv is Array else [])
		out.append({"id": str(f["id"]), "name": f.get("name", {"ko": f["id"], "en": f["id"]}), "kind": kind, "n": mini(n, opts.size()),
			"many": many, "options": opts, "keep": keep, "default": _default_pick(dbv, opts, mini(n, opts.size()), many)})
	return out


## 레벨표(count_by_level)로 이번 레벨 nl에 늘어나는 수(이미 가진 기능 — 기능을 얻는 레벨이면 0)
static func _added_count(f: Dictionary, nl: int) -> int:
	var cbl: Dictionary = f.get("count_by_level", {})
	if cbl.is_empty() or int(f.get("level", 1)) >= nl:
		return 0
	var base := int(f.get("count", 1))
	return Builder._by_level(cbl, nl, base) - Builder._by_level(cbl, nl - 1, base)


## 명세에서 지금 쓰는 앞 n개(빌더가 앞에서 n개를 쓴다)
static func _kept(spec: Dictionary, fid: String, n: int) -> Array:
	var v: Variant = spec.get(fid)
	return (v as Array).slice(0, n) if v is Array else []


static func _default_pick(dbv: Variant, opts: Array, n: int, many: bool) -> Variant:
	var pick: Array = []
	if dbv is Array:
		for x: Variant in dbv:
			if str(x) in opts and pick.size() < n:
				pick.append(str(x))
	elif dbv != null and str(dbv) in opts:
		pick.append(str(dbv))
	for o: Variant in opts:
		if pick.size() >= n:
			break
		if not str(o) in pick:
			pick.append(str(o))
	return pick if many else (pick[0] if not pick.is_empty() else "")


## 새로 배우는 소마법·주문 수와 고를 수 있는 것(그 클래스 목록, 이번 클래스 레벨의 가장 높은 슬롯 이하, 이미 아는 것 빼고).
## 준비형(prepared 'level_plus_ability')은 0 — 전투 밖 언제든 주문서 K 창에서 준비(BG3).
static func spell_gain(c: Node, cid: String) -> Dictionary:
	var out := {"cantrips_n": 0, "spells_n": 0, "cantrip_pool": [], "spell_pool": [], "spell_type": "", "swap_n": 0, "swap_out_pool": []}
	var sc: Dictionary = RulesDB.get_entry("class", cid).get("spellcasting", {})
	if sc.is_empty():
		return out
	var cur := cur_level(c, cid)
	var nl := cur + 1
	var ab: int = c.ability_mod(str(sc.get("ability", "int")))
	out["cantrips_n"] = Builder._by_level(sc.get("cantrips", {}), nl, 0) - (Builder._by_level(sc.get("cantrips", {}), cur, 0) if cur > 0 else 0)
	var t := str(sc.get("type", ""))
	if t == "spellbook":
		out["spell_type"] = "spellbook"
		out["spells_n"] = int(sc.get("spellbook", {}).get("1", 6)) if cur == 0 else int(sc.get("spellbook", {}).get("per_level", 2))
	elif sc.get("prepared") is Dictionary:  # 표 = 아는 주문 수
		out["spell_type"] = "known"
		out["spells_n"] = maxi(0, SpellPrep.prepared_limit(sc, nl, ab) - (SpellPrep.prepared_limit(sc, cur, ab) if cur > 0 else 0))
		# BG3: 아는 주문형은 레벨 업 때 아는 주문 하나를 바꿀 수 있다(swap.level_up — 고르지 않아도 됨, 2026-12-13)
		if cur > 0:
			out["swap_n"] = int(sc.get("swap", {}).get("level_up", 0))
			out["swap_out_pool"] = (c.prepared_by_class.get(cid, []) as Array).filter(
				func(s: String) -> bool: return int(RulesDB.get_entry("spell", s).get("level", 0)) > 0)
	var top: int = (sc.get("slots", {}).get(str(nl), []) as Array).size()
	var lists: Array = [str(sc.get("list", cid))]
	lists.append_array(Builder.extra_lists(RulesDB.get_entry("class", cid), nl))
	var known: Array = c.spells.duplicate()
	known.append_array(c.spellbook)
	var db: Dictionary = RulesDB.get_entry("class", cid).get("default_build", {})
	var order: Array = (db.get("cantrips", []) as Array) + (db.get("spells", []) as Array)
	var cp: Array = []
	var sp: Array = []
	for e: Dictionary in RulesDB.entries("spell"):
		if str(e.get("game_status", "")) != "included" or str(e["id"]) in known:
			continue
		if not lists.any(func(l: String) -> bool: return l in e.get("classes", [])):
			continue
		var lv := int(e.get("level", 0))
		if lv == 0:
			cp.append(str(e["id"]))
		elif lv <= top:
			sp.append(str(e["id"]))
	var key := func(a: String) -> Array:
		var i := order.find(a)
		return [i if i >= 0 else 999, int(RulesDB.get_entry("spell", a).get("level", 0)), a]
	var cmp := func(a: String, b: String) -> bool:
		var ka: Array = key.call(a)
		var kb: Array = key.call(b)
		for i in 3:
			if ka[i] != kb[i]:
				return ka[i] < kb[i]
		return false
	cp.sort_custom(cmp)
	sp.sort_custom(cmp)
	out["cantrip_pool"] = cp
	out["spell_pool"] = sp
	out["cantrips_n"] = mini(int(out["cantrips_n"]), cp.size())
	out["spells_n"] = mini(int(out["spells_n"]), sp.size())
	if (out["swap_out_pool"] as Array).is_empty() or sp.is_empty():
		out["swap_n"] = 0
	return out


## 주문 준비(BG3 레벨 업 '주문 준비' 탭 — 2026-12-13): 준비형(클래스 목록에서 준비 — level_plus_ability)·주문서형.
## n = 새 레벨의 준비 수, pool = 준비할 수 있는 주문(주문서형은 주문서 + 이번에 배우는 것 — 창이 더한다), current = 지금 준비한 것.
## 아는 주문형(표)은 없음 — 아는 것이 곧 준비한 것.
static func prepare_gain(c: Node, cid: String) -> Dictionary:
	var out := {"prepare_n": 0, "prepare_pool": [], "prepare_current": []}
	var sc: Dictionary = RulesDB.get_entry("class", cid).get("spellcasting", {})
	var t := str(sc.get("type", ""))
	if sc.is_empty() or sc.get("prepared") is Dictionary or (t != "spellbook" and str(sc.get("prepared", "")) != "level_plus_ability"):
		return out
	var nl := cur_level(c, cid) + 1
	var top: int = (sc.get("slots", {}).get(str(nl), []) as Array).size()
	if top <= 0:
		return out
	out["prepare_n"] = SpellPrep.prepared_limit(sc, nl, c.ability_mod(str(sc.get("ability", "int"))))
	var lvl_ok := func(s: String) -> bool:
		var l := int(RulesDB.get_entry("spell", s).get("level", 0))
		return l >= 1 and l <= top and str(RulesDB.get_entry("spell", s).get("game_status", "")) == "included"
	var pool: Array = []
	if t == "spellbook":
		pool = c.spellbook.filter(lvl_ok) if cur_level(c, cid) > 0 else []
	else:
		var lists: Array = [str(sc.get("list", cid))]
		lists.append_array(Builder.extra_lists(RulesDB.get_entry("class", cid), nl))
		for e: Dictionary in RulesDB.entries("spell"):
			if lvl_ok.call(str(e["id"])) and lists.any(func(l: String) -> bool: return l in e.get("classes", [])):
				pool.append(str(e["id"]))
		pool.sort_custom(func(a: String, b: String) -> bool:
			var la := int(RulesDB.get_entry("spell", a)["level"])
			var lb := int(RulesDB.get_entry("spell", b)["level"])
			return la < lb if la != lb else a < b)
	out["prepare_pool"] = pool
	out["prepare_current"] = (c.prepared_by_class.get(cid, []) as Array).filter(func(s: String) -> bool: return s in pool)
	return out


## 준비 단계 기본값: 지금 준비한 것 + (주문서형이면 이번에 배우는 것) + 목록 앞에서 n까지
static func default_prepare(p: Dictionary, learn: Array) -> Array:
	var out: Array = (p["prepare_current"] as Array).duplicate()
	for s: Variant in learn + (p["prepare_pool"] as Array):
		if out.size() >= int(p["prepare_n"]):
			break
		if not s in out:
			out.append(s)
	return out.slice(0, int(p["prepare_n"]))


## 기본 고른 값(추천 빌드 순서): 창을 처음 열 때·클래스를 바꿀 때.
static func default_picks(c: Node, cid: String) -> Dictionary:
	var p := plan(c, cid)
	var picks := {"class": cid, "subclass": str(p["subclass_default"]), "choices": {}, "asi_pick": {},
		"learn_cantrips": (p["cantrip_pool"] as Array).slice(0, int(p["cantrips_n"])),
		"learn_spells": (p["spell_pool"] as Array).slice(0, int(p["spells_n"])), "swap_out": "", "swap_in": ""}
	picks["prepare"] = default_prepare(prepare_gain(c, cid), picks["learn_spells"]) if str(p.get("spell_type", "")) == "spellbook" \
		else default_prepare(prepare_gain(c, cid), [])
	var opts: Array = p["subclass_options"]
	if not opts.is_empty() and not opts.any(func(sc: Dictionary) -> bool: return str(sc["id"]) == picks["subclass"]):
		picks["subclass"] = str(opts[0]["id"])
	for ch: Dictionary in choices(c, cid, str(picks["subclass"])):
		picks["choices"][ch["id"]] = ch["default"]
	if p["asi"]:
		var fc := Progression.feat_choices(c, cid)
		if not fc.is_empty():
			picks["asi_pick"] = fc[0]["pick"]
	return picks


## 고른 값 → Progression.level_up extra
static func extra_of(c: Node, picks: Dictionary) -> Dictionary:
	var cid := str(picks["class"])
	var ex: Dictionary = {}
	if cur_level(c, cid) == 0:
		ex = Progression.new_class_extra(c, cid)
	if str(picks.get("subclass", "")) != "":
		ex["subclass"] = str(picks["subclass"])
	if not (picks.get("choices", {}) as Dictionary).is_empty():
		ex["choices"] = (picks["choices"] as Dictionary).duplicate(true)
		# 뒷레벨 추가분: 앞서 고른 것 뒤에 붙인다(next_spec은 명세 값을 통째로 바꾼다)
		for ch: Dictionary in choices(c, cid, str(picks.get("subclass", default_subclass(c, cid)))):
			var fid := str(ch["id"])
			if not (ch["keep"] as Array).is_empty() and ex["choices"].get(fid) is Array:
				var full: Array = (ch["keep"] as Array).duplicate()
				for x: Variant in ex["choices"][fid]:
					if not x in full:
						full.append(x)
				ex["choices"][fid] = full
	if not (picks.get("asi_pick", {}) as Dictionary).is_empty():
		ex["asi_pick"] = (picks["asi_pick"] as Dictionary).duplicate()
	for k: String in ["learn_cantrips", "learn_spells"]:
		if not (picks.get(k, []) as Array).is_empty():
			ex[k] = (picks[k] as Array).duplicate()
	# 주문 준비(창에서 정함 — 준비형·주문서형)
	if int(prepare_gain(c, cid).get("prepare_n", 0)) > 0 and picks.has("prepare"):
		ex["prepare"] = (picks["prepare"] as Array).duplicate()
	# 아는 주문 바꾸기(창에서 정함 — 빈 배열 = 안 바꿈, 레벨 업 뒤 교체 창을 열지 않는다)
	if int(spell_gain(c, cid).get("swap_n", 0)) > 0:
		var so := str(picks.get("swap_out", ""))
		var si := str(picks.get("swap_in", ""))
		ex["swap_spell"] = [so, si] if so != "" and si != "" else []
	return ex


## 미리보기 명세(검사를 통과 못 하면 {}).
static func preview_spec(c: Node, picks: Dictionary) -> Dictionary:
	var cid := str(picks["class"])
	return Progression.next_spec(c, "" if cid == str(c.class_id) and c.get_meta("spec", {}).get("classes", []).is_empty() else cid, extra_of(c, picks))


## 확정
static func apply(world: Dictionary, c: Node, picks: Dictionary) -> bool:
	var cid := str(picks["class"])
	return Progression.level_up(world, c, "" if cid == str(c.class_id) and c.get_meta("spec", {}).get("classes", []).is_empty() else cid, extra_of(c, picks))


extends RefCounted
## 대화(룰북 5단계 '대화 판정과 영감', 2단계 보이는 굴림·자동 판정). 대화 하나 = 이 객체 하나.
##   데이터: data/dialogues/<id>.json (dialogue_v1) — 노드마다 대사·선택지·자동 판정·효과.
##   선택지 판정(check): 말하는 캐릭터가 굴린다. DC를 미리 보여 주고, 보조 주사위·영감 재굴림(Interact.visible_check).
##     DC를 적지 않으면 기본 15, 상대가 적대면 +5, 우호면 −5.
##   대화 중 내성(save): 자연 20 자동 성공·자연 1 자동 실패(2단계 결정 1).
##   자동 판정(auto): 노드에 들어갈 때 숨은 굴림(통찰 = 지혜, 지식 = 지능). 성공하면 태그 + 추가 대사.
##   requires: world["dialogue_tags"]·world["flags"]에 있어야 보이는 선택지(주문 해금 태그 포함). "!x"는 x가 없어야 보인다.
##   전투 중에는 대화하지 않는다(3단계).

const Interact := preload("res://scripts/rules/interact.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Goals := preload("res://scripts/rules/goals.gd")
const Progression := preload("res://scripts/rules/progression.gd")
const TalkTokens := preload("res://scripts/rules/talk_tokens.gd")
const Bells := preload("res://scripts/rules/bells.gd")
const Law := preload("res://scripts/rules/law.gd")
const Deeds := preload("res://scripts/rules/deeds.gd")
const Favor := preload("res://scripts/rules/favor.gd")
const CampParty := preload("res://scripts/rules/camp_party.gd")
const CheckHelp := preload("res://scripts/rules/check_help.gd")

const ATTITUDE_DC := {"friendly": -5, "indifferent": 0, "hostile": 5}
## 캠프 대기 동료와의 대화 첫 노드에 엔진이 덧붙이는 '파티 교대' 선택지 번호(companion_talk.gd)
const SWAP_INDEX := 1000
const TABLE_INDEX := 1001  # 캠프에서 동료와 내기 놀이(table_games.gd)
const BASE_DC := 15
const SPEAKER_REACH := 12

var world: Dictionary
var data: Dictionary
var speaker: Node
var npc: Node
var node_id := ""
var first_node := ""  # 이번 대화가 시작한 노드(starts로 갈릴 수 있다) — 파티 교대 선택지가 붙는 곳
var finished := false
## 이번 노드에서 자동 판정으로 덧붙은 대사
var extra_lines: Array = []
## 대화 결과: "" | "hostile"(적대로 넘어감)
var outcome := ""
var history: Array = []
## 고른 말에만 하는 대답(선택지 reply·fail_reply) — 도착한 노드의 글 대신 보인다. 효과·선택지는 그 노드 그대로라 갈래가 늘지 않는다
var answer: Dictionary = {}


static func start(w: Dictionary, id: String, who: Node, with_npc: Node = null) -> RefCounted:
	if w.get("turns") != null and w["turns"].in_combat:
		return null
	var d := RulesDB.get_entry("dialogue", id)
	if d.is_empty():
		return null
	var s: RefCounted = load("res://scripts/rules/dialogue.gd").new()
	s.world = w
	s.data = d
	s.speaker = who
	s.npc = with_npc
	w["talking_to"] = str(with_npc.name) if with_npc != null else ""  # 그 사람이 기억하는 일(knows:)
	load("res://scripts/rules/talk_reach.gd").note(w, who, with_npc)  # 어디 서서 말하는가(across:·room:)
	s.first_node = start_node(w, d)
	s._enter(s.first_node)
	return s


## 시작 노드(2026-12-19): `starts [{requires, node}]` 중 조건이 맞는 첫 것, 없으면 `start`.
## 같은 인물이 장소·이야기 단계에 따라 다른 데서 말을 시작할 때(원장실의 세레이 → 쉼터의 세레이).
static func start_node(w: Dictionary, d: Dictionary) -> String:
	for st: Dictionary in d.get("starts", []):
		if requires_met(w, st.get("requires", [])):
			return str(st["node"])
	return str(d["start"])


func node() -> Dictionary:
	return _node_by_id(node_id)


func _node_by_id(id: String) -> Dictionary:
	for n: Dictionary in data["nodes"]:
		if n["id"] == id:
			return n
	return {}


func text() -> Dictionary:
	var n := node()
	if not answer.is_empty():
		return Law.fill(world, answer)
	for s: Dictionary in n.get("says", []):  # 조건이 맞는 첫 말(같은 노드, 다른 첫마디)
		if requires_met(world, s["requires"]):
			return Law.fill(world, s["text"])
	return Law.fill(world, n.get("text", {"ko": "", "en": ""}))


## 지금 고를 수 있는 선택지: [{"index", "text", "kind": "goto|check|save", "dc", "chance"}]
func options() -> Array:
	var out: Array = []
	var opts: Array = node().get("options", [])
	var open: Array = range(opts.size()).filter(func(i: int) -> bool: return _open(opts[i]))
	var fresh: Array = open.filter(func(i: int) -> bool: return not _failed(i))
	for i: int in (fresh if not fresh.is_empty() else open):  # 남는 말이 없으면 막지 않는다
		var o: Dictionary = opts[i]
		var row := {"index": i, "text": Law.fill(world, o["text"]), "kind": "goto"}
		if o.has("check"):
			var ck: Dictionary = o["check"]
			row["kind"] = "check"
			row["dc"] = dc_of(ck)
			row["skill"] = ck.get("skill", "")
			var help := CheckHelp.of(world, ck, speaker)
			var pv: Dictionary = Interact.CheckParts.of(speaker, ck["ability"], ck.get("skill", ""), row["dc"], help)
			row["mode"] = pv["mode"]
			row["chance"] = pv["chance"]
		elif o.has("save"):
			row["kind"] = "save"
			row["dc"] = int(o["save"]["dc"])
			row["ability"] = o["save"]["ability"]
		var tag := TalkTokens.label(world, speaker, o.get("requires", []))
		if not tag.is_empty():
			row["tag"] = tag
		else:
			var seen := _noticed(o.get("requires", []))
			if not seen.is_empty():
				row["noticed"] = seen
		row["weighs"] = Bells.weighs(world, data["nodes"], o)  # 고르면 종이 운다 — 화면이 미리 알린다
		out.append(row)
	# 내가 누구라서 할 수 있는 말을 앞에(번호는 데이터 순서 그대로 — 저장된 실패 기록이 밀리지 않게)
	out = out.filter(func(r: Dictionary) -> bool: return r.has("tag")) + out.filter(func(r: Dictionary) -> bool: return not r.has("tag"))
	if _table() != "":
		out.append({"index": TABLE_INDEX, "kind": "goto", "text": {"ko": "한 판 둘래?", "en": "Fancy a game?"}})
	if _camp_talk():
		out.append_array(CampParty.rows(world, npc, speaker))
	if _can_swap():
		out.append({"index": SWAP_INDEX, "kind": "swap", "text": {
			"ko": "(파티 교대) 같이 가자. %s은(는) 캠프에서 쉰다." % speaker.label(),
			"en": "(Swap) Come with us. %s rests at camp." % speaker.label()}})
	return out


## 숨은 판정으로 알아챈 덕에 열린 말이면 그 기술 이름(꼬리표). 글에는 적지 않는다
func _noticed(requires: Array) -> Dictionary:
	for n: Dictionary in data["nodes"]:
		for a: Dictionary in n.get("auto", []):
			if a["tag"] in requires and str(a.get("skill", "")) != "":
				return {"ko": TalkTokens.SKILLS.get(a["skill"], a["skill"]), "en": str(a["skill"]).capitalize()}
	return {}


func _open(o: Dictionary) -> bool:
	return _has_all(o.get("requires", [])) and Interact.count(world, "gold", speaker) >= int(o.get("cost_gold", 0))


## 말하는 사람 바꾸기(대화 창의 초상을 누름): 곁에 있는 산 파티원. 캠프 동료와의 대화(교대가 걸린 자리)에서는 안 된다.
func speakers() -> Array:
	if npc != null and npc in world.get("roster", []) + world.get("party", []):
		return [speaker]
	var g: Node = world["grid"]
	return world.get("party", []).filter(func(c: Node) -> bool:
		return c == speaker or (is_instance_valid(c) and not c.dead and c.hp > 0 and g.has_creature(c) \
			and g.distance_between(c, speaker) <= SPEAKER_REACH))


func switch_speaker(c: Node) -> bool:
	if finished or not c in speakers():
		return false
	speaker = c
	return true


## 실패한 판정은 그 상대에게 다시 할 수 없다(2026-12-24 사용자 결정 — BG3처럼 한 번뿐. 룰북 5단계)
func _fail_key(i: int) -> String:
	return "failed_%s_%s_%d%s" % [data["id"], node_id, i, "_" + str(npc.name) if npc != null else ""]


func _failed(i: int) -> bool:
	return world.get("flags", {}).has(_fail_key(i))


## 캠프에서 말을 건 동료와 첫 노드에서: 그 동료의 놀이판 id("" = 없음)
func _table() -> String:
	if npc == null or node_id != first_node or not world.get("at_camp", false) or not data.has("companion_talk"):
		return ""
	return load("res://scripts/rules/table_games.gd").of_companion(str(npc.name))


func _camp_talk() -> bool:
	return npc != null and node_id == first_node and world.get("at_camp", false) and data.has("companion_talk")


## 캠프 대기 동료와 첫 노드에서만(파티에 남길 동료가 없을 때): 말하는 사람과 자리를 바꾼다(Progression.swap).
func _can_swap() -> bool:
	if _camp_talk() and not CampParty.rows(world, npc, speaker).is_empty():
		return false  # 빈자리로 들어오거나 남을 동료를 고른다
	return npc != null and node_id == first_node and world.get("at_camp", false) \
		and npc in world.get("roster", []) and speaker in world.get("party", [])


## 선택지의 능력 판정({ability, skill, dc}, 없으면 빈 사전) — 화면이 판정 창을 먼저 띄울 때 쓴다.
func option_check(index: int) -> Dictionary:
	if index in [SWAP_INDEX, TABLE_INDEX] or CampParty.owns(index):
		return {}
	var o: Dictionary = node()["options"][index]
	if not o.has("check"):
		return {}
	var ck: Dictionary = o["check"]
	return {"ability": ck["ability"], "skill": ck.get("skill", ""), "dc": dc_of(ck), "help": CheckHelp.of(world, ck, speaker)}


func dc_of(ck: Dictionary) -> int:
	if ck.get("dc_law", false):
		return Law.dc(world)  # 추궁을 말로 넘기기
	if ck.has("dc"):
		return int(ck["dc"])
	return BASE_DC + int(ATTITUDE_DC.get(data.get("attitude", "indifferent"), 0))


## 선택. opts: {"assist": [주사위], "inspiration": bool(실패하면 영감으로 다시 굴림)}
func choose(index: int, opts: Dictionary = {}) -> Dictionary:
	if finished:
		return {"ok": false}
	if index == TABLE_INDEX and _table() != "":
		world["pending_ui"] = {"table": _table()}
		finished = true
		return {"ok": true}
	if CampParty.owns(index):
		var line := CampParty.act(world, npc, speaker, index) if _camp_talk() else ""
		if line == "":
			return {"ok": false, "reason": "고를 수 없다"}
		data = RulesDB.get_entry("dialogue", CampParty.TALK).merged({"speaker": data["speaker"]}, true)
		var said := not _node_by_id(line).is_empty()
		finished = true
		if said:
			_enter(line)
		return {"ok": true, "party_changed": true, "entered": said}
	if index == SWAP_INDEX:
		if not _can_swap() or not Progression.swap(world, speaker, npc):
			return {"ok": false, "reason": "고를 수 없다"}
		finished = true
		return {"ok": true, "swapped": true}
	var o: Dictionary = node()["options"][index]
	if not _open(o):
		return {"ok": false, "reason": "고를 수 없다"}
	history.append({"node": node_id, "option": index})
	Favor.hear(world, o, "%s/%d" % [data["id"], hash(str(o["text"]["ko"]))], npc)  # 고른 말을 곁의 동료가 듣는다 — 같은 대화의 같은 말은 한 번만
	if str(data["id"]).begins_with("favor_"):
		Favor.settle(world, str(data["id"]).trim_prefix("favor_"))
	var res := {"ok": true}
	var next: String = o.get("goto", "")
	if o.has("check"):
		var ck: Dictionary = o["check"]
		var r: Dictionary = Interact.visible_check(world, speaker, ck["ability"], ck.get("skill", ""), dc_of(ck), CheckHelp.of(world, ck, speaker).merged(opts, true))
		res["check"] = r
		next = o["success"] if r["success"] else o["fail"]
	elif o.has("save"):
		var sv: Dictionary = o["save"]
		var r := Resolver.saving_throw(speaker, sv["ability"], int(sv["dc"]), {"natural_rules": true})
		res["save"] = r
		next = o["success"] if r["success"] else o["fail"]
	# 판정·내성 선택지의 효과는 성공했을 때만(영감 목표 '달성' — 5단계)
	var passed: bool = res.get("check", res.get("save", {"success": true}))["success"]
	if passed:
		# 선택지 보상도 한 번만(하루장터 핌 — 말을 걸 때마다 경험치). 물건을 내주고 받는 값은 거래라 그대로
		var fx: Array = o.get("effects", [])
		var trade := fx.any(func(e: Dictionary) -> bool: return e["type"] == "take_item")
		_apply(fx if trade else _first_time(fx, "_o%d" % index))
	elif o.has("check"):
		if not world.has("flags"):
			world["flags"] = {}
		world["flags"][_fail_key(index)] = true
	Goals.on_choice(world, o, passed, _node_by_id(str(o.get("fail", ""))))
	if next == "" or finished:
		finished = true
	else:
		_enter(next)
		answer = o.get("reply" if passed else "fail_reply", {})
		res["entered"] = true  # 새 노드의 글이 있다 — 싸움·상점으로 넘어가도 화면이 먼저 보여 준다
	return res


func _enter(id: String) -> void:
	node_id = id
	answer = {}
	extra_lines.clear()
	var n := node()
	for a: Dictionary in n.get("auto", []):
		var tag: String = a["tag"]
		if world.get("dialogue_tags", {}).has(tag):
			continue
		var best := false
		for c: Node in Goals.party_of(world) if not Goals.party_of(world).is_empty() else [speaker]:
			if c.dead:
				continue
			# 자동 판정: 숨은 굴림, 파티원 각자(대화 중 통찰·지식)
			if Resolver.ability_check(c, a["ability"], int(a["dc"]), {"skill": a.get("skill", "")})["success"]:
				best = true
				break
		if best:
			_tag(tag)
			extra_lines.append(a["line"].merged({"skill": a.get("skill", "")}))
	_apply(_first_time(n.get("effects", [])))
	if n.get("end", false) or n.get("options", []).is_empty():
		finished = true


## 노드 보상(경험치·받는 금화·물건)은 상대마다 노드 하나에 한 번(2026-12-24 — 중립 인물에게 다시 말을 걸어 같은 보상을
## 끝없이 받을 수 있었다). 이미 받은 노드로 다시 오면 보상만 빼고 나머지 효과는 그대로.
func _first_time(effects: Array, tail: String = "") -> Array:
	if not effects.any(_is_reward):
		return effects
	if not world.has("flags"):
		world["flags"] = {}
	var key := "got_%s_%s%s%s" % [data["id"], node_id, tail, "_" + str(npc.name) if npc != null else ""]
	if world["flags"].has(key):
		return effects.filter(func(e: Dictionary) -> bool: return not _is_reward(e))
	world["flags"][key] = true
	return effects


static func _is_reward(e: Dictionary) -> bool:
	return e["type"] in ["xp", "give_item"] or (e["type"] == "gold" and int(e["add"]) > 0)


func _apply(effects: Array) -> void:
	for e: Dictionary in effects:
		match e["type"]:
			"set_flag":
				if not world.has("flags"):
					world["flags"] = {}
				world["flags"][e["flag"]] = true
				load("res://scripts/rules/quests.gd").apply_flags(world)  # 맵 flag_effects(표시·자물쇠 — B17)
			"give_item":
				Interact.gain(world, e["item"], int(e.get("count", 1)), speaker)
			"take_item":
				# 쓰면 없어지는 물건(새벽 조각, 2026-12-23): 말하는 이부터 파티·보관함 순서로 찾아 뺀다
				for _i in int(e.get("count", 1)):
					if not Interact.take(world, e["item"], 1) and Interact.stash_count(world, e["item"]) > 0:
						Interact.stash_add(world, e["item"], -1)
			"gold":
				Interact.gain(world, "gold", maxi(int(e["add"]), -Interact.count(world, "gold", speaker)), speaker)
			"inspiration_goal":
				Goals.complete(world, e["goal"])
			"hostile":
				outcome = "hostile"
				finished = true
				if e.has("faction") and (npc == null or npc.faction != str(e["faction"])):
					# 말 상대가 아닌 세력이 덤빈다(사당의 죽은 이들). 상대 없는 장면(그림으로만 선 인물)에서 여는 전투: 그 세력이 적이 된다(정원 수호자, 2026-12-24)
					var first: Node = null
					for o: Node in world["grid"].creatures():
						if o.faction == str(e["faction"]) and not o.dead:
							o.team = "enemy"
							first = o if first == null else first
					if first != null and world.get("explore") != null:
						world["explore"].hostile_action(speaker, first)
				elif npc != null:
					# 소유자와 같은 세력이 모두 적대로 넘어간다
					for o: Node in world["grid"].creatures():
						if o == npc or (npc.faction != "" and o.faction == npc.faction):
							o.team = "enemy"
					if world.get("explore") != null:
						world["explore"].hostile_action(speaker, npc)
			"open_shop":
				world["pending_ui"] = {"shop": e["shop"]}
			"play_table":
				world["pending_ui"] = {"table": str(e["table"])}  # 내기 놀이(table_window.gd)
			"gate_day":
				world["pending_ui"] = {"gate_day": str(e["gate_day"])}  # 문을 닫은 날(gate_day_view.gd)
			"lost_day":
				world["pending_ui"] = {"lost_day": true}  # 팔아 버린 하루(lost_day_view.gd)
			"open_respec":
				world["pending_ui"] = {"respec": speaker}  # 말하는 사람이 다시 고른다(화면 — respec_flow.gd)
			"camp_revive":
				var Rest: Variant = load("res://scripts/rules/rest.gd")
				for c: Node in world.get("party", []) + world.get("roster", []):
					if c.dead:
						Rest.camp_revive(world, c)
			"pacify":
				# 평화 해결: 상대 세력 전원이 중립이 된다(구역 보상은 적이 남지 않으면 받는다).
				# BG3: 말로 피한 전투도 그 적들의 처치 경험치를 준다(나중에 죽여도 다시 주지 않는다 — xp_given)
				# "faction": 상대가 아닌 무리(브루나와 부르는 노래에 눕는 사제들)
				var fac := str(e.get("faction", npc.faction if npc != null else ""))
				if npc != null or fac != "":
					pacify(world, fac, null if e.has("faction") else npc)
			"hurt":
				# 말하는 사람이 다친다(무너진 들보를 등으로 받친다). 이것으로 쓰러지지는 않는다
				speaker.hp = maxi(1, speaker.hp - int(Dice.roll(str(e["dice"]))["total"]))
			"weaken":
				# 말로 힘을 깎는다(레오닉이 등불을 끈다 — 점등인 HP 절반, 2026-12-24)
				if npc != null and not npc.dead:
					npc.hp = maxi(1, mini(npc.hp, int(npc.hp_max * float(e.get("hp", 0.5)))))
			"recruit":
				if npc != null:
					Progression.recruit(world, npc)
			"result_flags":
				# 전투 결과 플래그: 그 인물이 죽거나(death)·물러나면(defeat) 켠다 — 미리 켜지 않는다(battle_results.gd)
				var tgt: Node = npc
				if e.has("who"):
					for o: Node in world["grid"].creatures():
						if str(o.name) == str(e["who"]):
							tgt = o
				load("res://scripts/rules/battle_results.gd").mark(world, tgt, str(e.get("on", "death")), e.get("flags", []))
			"leave_party":
				var PartyLeave: Variant = load("res://scripts/rules/party_leave.gd")
				var who: Node = PartyLeave.find(world, str(e["who"])) if e.has("who") else npc
				PartyLeave.leave(world, who, bool(e.get("stay", false)), bool(e.get("again", false)))
			"travel":
				world["pending_travel"] = {"to": str(e["to"]), "spawn": str(e.get("spawn", "return"))}  # 막 넘기(2026-12-18) — 맵 이동 칸과 같은 길
			"law":
				Law.act(world, str(e["do"]), npc)
			"brand":
				world["deal_by"] = str(npc.name) if npc != null and not npc.is_hostile_to(speaker) and RulesDB.has_entry("regard", str(npc.name)) else str(e.get("by", ""))
				load("res://scripts/rules/brand.gd").deal(world, str(e["op"]))
			"names_rite":
				load("res://scripts/rules/names_book.gd").rite(world)
			"trust":
				load("res://scripts/rules/shop.gd").add_trust(world, str(e["shop"]), speaker, int(e["add"]))
			"pocket":
				load("res://scripts/rules/pickpocket.gd").act(world, str(e["do"]), npc)
			"regard":
				Deeds.mark(world, e["marks"], false, false, str(e.get("who", "")), Favor.WORD)
			"favor":  # 한 사람의 호감도를 바로(따지는 자리의 대답, 동료 이야기의 고비)
				Favor.add(world, str(e["who"]), int(e["add"]), load("res://scripts/rules/party_leave.gd").find(world, str(e["who"])))
			"love_only":  # 이 사람만 남긴다(bonds.gd)
				load("res://scripts/rules/bonds.gd").keep_only(world, str(e.get("who", "")))
			"standing":
				Deeds.shift(world, str(e["community"]), int(e["add"]), e.get("why", {}))
			"xp":
				Progression.award(world, int(e["add"]), "대화")
			"end":
				finished = true


## 세력 하나(와 상대)가 중립이 된다. 처치 경험치는 한 번(xp_given). 대화·장치(devices.gd)가 같이 쓴다.
static func pacify(w: Dictionary, fac: String, who: Node = null) -> void:
	var xp := 0
	for o: Node in w["grid"].creatures():
		if o == who or (fac != "" and o.faction == fac):
			if o.team == "enemy" and not o.get_meta("xp_given", false):
				o.set_meta("xp_given", true)
				xp += Progression.defeat_xp(w, o)
			o.team = "neutral"
			o.awareness.clear()
	if xp > 0:
		Progression.award(w, xp, "평화 해결")


func _has_all(tags: Array) -> bool:
	return requires_met(world, tags, speaker)


## requires 판정(선택지·긴 휴식 대화 공용). '!x' = x가 없어야. 'a|b' = 둘 중 하나라도.
## 맨 앞 '!'는 항목 전체에 걸린다('!a|b' = 둘 다 없음). 둘째부터의 '!'는 그 이름에만('a|!b' = a가 있거나 b가 없거나).
## 'class:cleric' 같은 말머리 토큰은 말하는 사람(who)을 본다(talk_tokens.gd).
## '<이름>_in_party' = 그 이름의 생물이 파티에 살아 있음(동료 동행 선택지).
static func requires_met(w: Dictionary, tags: Array, who: Node = null) -> bool:
	for t: String in tags:
		var neg := t.begins_with("!")
		var body := t.substr(1) if neg else t
		var any := false
		for k: String in body.split("|"):
			var f := k.trim_prefix("!")
			any = any or (TalkTokens.met(w, who, f) if TalkTokens.is_token(f) else _has_one(w, f)) != k.begins_with("!")
		if neg == any:
			return false
	return true


static func _has_one(w: Dictionary, k: String) -> bool:
	if TalkTokens.ON_TARGET.has(k):
		return TalkTokens.tag_on(w, k)
	if w.get("dialogue_tags", {}).has(k) or w.get("flags", {}).has(k):
		return true
	if k.ends_with("_in_party"):
		var who := k.trim_suffix("_in_party")
		for c: Node in w.get("party", []):
			if is_instance_valid(c) and not c.dead and str(c.name) == who:
				return true
	return false


func _tag(t: String) -> void:
	if not world.has("dialogue_tags"):
		world["dialogue_tags"] = {}
	world["dialogue_tags"][t] = true

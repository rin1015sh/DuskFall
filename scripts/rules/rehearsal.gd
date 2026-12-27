extends RefCounted
## 리허설(2026-12-05, B15): 전투 상태를 통째로 찍어 두고 되돌린다.
## 규칙 엔진은 동기식이라 판정 도중 화면 답을 기다릴 수 없다 — 그래서 반응 '묻기'는
##   찍기 → 연출 끈 채 AI 턴 미리 돌리기 → 첫 질문을 기록 → 되돌리기 → 팝업으로 답 받기 → 답을 넣고 다시 돌리기
## 로 처리한다(battle_scene._ai_turn). 난수(Dice)도 되돌리므로 다시 돌리면 질문 전까지 똑같이 흘러간다.
## 찍는 것: 세계 사전, 세계의 노드(격자·표면·턴·반응·탐험)와 생물의 스크립트 변수·메타, Dice 상태·굴림 기록,
##   EventBus 실시간 값·시그널 연결, Spellcasting 정적 지속 주문 표. 리허설 중 새로 생긴 생물(소환수)은 되돌릴 때 지운다.

const Spellcasting := preload("res://scripts/rules/spellcasting.gd")


## 상태 찍기.
static func take(world: Dictionary) -> Dictionary:
	var objs: Array = _objects(world)
	var vars := {}
	for o: Object in objs:
		vars[o] = _vars(o, world)
	var conns := {}
	for s: Dictionary in EventBus.get_signal_list():
		conns[s["name"]] = EventBus.get_signal_connection_list(s["name"])
	return {"world": world.duplicate(true), "objects": objs, "vars": vars,
		"dice_state": Dice.get_state(), "dice_log_n": Dice.roll_log.size(), "dice_forced": Dice._forced.duplicate(),
		"realtime": EventBus.realtime, "rq": EventBus.reaction_queue, "conns": conns,
		"sp_next": Spellcasting._next_id, "sp_instances": Spellcasting.instances.duplicate(true)}


## 찍어 둔 상태로 되돌린다. 같은 찍기로 여러 번 되돌릴 수 있다(값은 매번 새로 복사).
## live = 실제 게임에서 시간을 되감을 때(time_loop.gd): 굴림 기록은 남기고, 화면 노드의 신호 연결은 건드리지 않고, 그 뒤에 생긴 생물은 지우지 않고 돌려준다.
static func restore(world: Dictionary, snap: Dictionary, live: bool = false) -> Array:
	var before: Array = snap["objects"]
	var now: Array = _objects(world)
	var w: Dictionary = snap["world"].duplicate(true)
	world.clear()
	world.merge(w)
	for o: Object in before:
		if is_instance_valid(o):
			_set_vars(o, snap["vars"][o])
	# 리허설 중 새로 생긴 생물(소환수 등)은 지운다 — 격자는 이미 찍은 때로 돌아가 그 생물을 모른다
	var born: Array = []
	for o: Object in now:
		if not before.has(o) and is_instance_valid(o) and o is Node:
			var n: Node = o
			born.append(n)
			if live:
				continue
			if n.get_parent() != null:
				n.get_parent().remove_child(n)
			n.free()
	Dice.set_state(int(snap["dice_state"]))
	if not live:
		Dice.roll_log.resize(mini(int(snap["dice_log_n"]), Dice.roll_log.size()))  # 리허설이 더한 굴림 기록만 걷어 낸다(기록은 더하기만 — 통째 복사는 게임이 길수록 느려짐)
	Dice._forced.assign(snap["dice_forced"])
	EventBus.realtime = snap["realtime"]
	EventBus.reaction_queue = snap["rq"]
	_restore_conns(snap["conns"], _objects(world) if live else [])
	Spellcasting._next_id = int(snap["sp_next"])
	Spellcasting.instances = snap["sp_instances"].duplicate(true)
	for inst: Dictionary in Spellcasting.instances.values():
		if Spellcasting.in_world(inst, world):
			inst["world"] = world  # 복사본이 아니라 진짜 세계를 가리키게(안 그러면 휴식·저장이 그 주문을 못 알아본다)
	return [] if not live else born


## 미리 돌리기: 상태를 찍고, 연출을 끈 채 run을 돌린 뒤 되돌린다. answers = 지금까지 받은 답(순서대로).
## 아직 답 없는 첫 질문을 돌려준다({creature, reaction, index, text, auto_yes, order}) — reaction이 없으면 더 물을 것이 없다
## (order = 이번에 나온 질문 순서, 실제 실행이 같은 순서인지 보는 데 쓴다).
static func probe(world: Dictionary, run: Callable, answers: Array) -> Dictionary:
	var rq: Node = world.get("reactions")
	if rq == null:
		return {}
	var snap := take(world)
	mute(world)
	rq.begin_script(answers)
	run.call()
	var q: Dictionary = rq.first_question.duplicate()
	var order: Array = rq.asked.duplicate(true)
	rq.end_script()
	if not q.is_empty():
		q["text"] = describe(q["creature"], q["reaction"], q["info"])
		q.erase("info")  # 판정 사전은 되돌리면 낡는다
		q["creature_name"] = str(q["creature"].name)
	q["order"] = order
	restore(world, snap)
	return q


## 질문 글(팝업): 누가 어떤 상황에서 무엇을 쓸지. {"ko", "en"}
static func describe(c: Node, reaction_id: String, info: Dictionary) -> Dictionary:
	var rname: Dictionary = load("res://scripts/rules/actions.gd").reaction_name(c, reaction_id)
	var who: String = c.label()
	var ko := ""
	var en := ""
	if info.has("attack"):
		var res: Dictionary = info["attack"]
		var atk: Node = res.get("attacker")
		var tgt: Node = res.get("target")
		var an: String = atk.label() if atk != null else "?"
		var tn: String = tgt.label() if tgt != null else "?"
		ko = "%s이(가) %s을(를) 공격 — 굴림 %d" % [an, tn, int(res.get("total", 0))]
		en = "%s attacks %s — roll %d" % [an, tn, int(res.get("total", 0))]
		if info.get("would_miss", false):
			ko += " (쓰면 빗나감)"
			en += " (would miss)"
	elif info.has("cast"):
		var ctx: Dictionary = info["cast"]
		var sp := RulesDB.get_entry("spell", str(ctx.get("spell", "")))
		var spn: Dictionary = sp.get("name", {"en": str(ctx.get("spell", ""))})
		var cn: String = ctx["caster"].label() if ctx.get("caster") != null else "?"
		ko = "%s이(가) %s 시전" % [cn, str(spn.get("ko", spn.get("en", "")))]
		en = "%s casts %s" % [cn, str(spn.get("en", ""))]
	elif info.has("damage") or info.has("attacker") or info.has("target"):
		var src: Variant = info.get("attacker", info.get("target"))
		var sn: String = src.label() if src is Node else "?"
		ko = "%s의 행동" % sn
		en = "%s acted" % sn
	elif info.has("fall"):
		ko = "누군가 떨어진다"
		en = "Someone is falling"
	elif info.has("ally"):
		ko = "%s이(가) 피해를 받는다" % info["ally"].label()
		en = "%s takes damage" % info["ally"].label()
	var rk := str(rname.get("ko", rname.get("en", reaction_id)))
	var re := str(rname.get("en", reaction_id))
	return {"ko": "%s\n%s: %s을(를) 쓸까요?" % [ko, who, rk], "en": "%s\n%s: use %s?" % [en, who, re]}


## 연출 끄기: 규칙 객체가 아닌 곳(화면 노드)에 이어진 EventBus 연결을 잠깐 끊는다. 되돌릴 목록을 돌려준다.
static func mute(world: Dictionary) -> Array:
	var rules := {}
	for o: Object in _objects(world):
		rules[o] = true
	var cut: Array = []
	for s: Dictionary in EventBus.get_signal_list():
		for con: Dictionary in EventBus.get_signal_connection_list(s["name"]):
			var cb: Callable = con["callable"]
			var obj: Object = cb.get_object()
			if obj == null or rules.has(obj) or not (obj is Node):
				continue  # 정적 람다·규칙 객체·RefCounted 규칙 도우미는 그대로
			if not (obj as Node).is_inside_tree():
				continue
			EventBus.disconnect(s["name"], cb)
			cut.append({"signal": s["name"], "callable": cb, "flags": con["flags"]})
	return cut


static func unmute(cut: Array) -> void:
	for c: Dictionary in cut:
		var cb: Callable = c["callable"]
		if cb.is_valid() and not EventBus.is_connected(c["signal"], cb):
			EventBus.connect(c["signal"], cb, int(c["flags"]))


static func _objects(world: Dictionary) -> Array:
	var out: Array = []
	for v: Variant in world.values():
		if v is Node and is_instance_valid(v) and not out.has(v):
			out.append(v)
	var grid: Variant = world.get("grid")
	var extra: Array = []
	if grid != null:
		extra.append_array(grid.creatures())
	for k: String in ["party", "summons", "roster"]:
		var arr: Variant = world.get(k)
		if arr is Array:
			extra.append_array(arr)
	for c: Variant in extra:
		if c is Node and is_instance_valid(c) and not out.has(c):
			out.append(c)
	return out


static func _vars(o: Object, world: Dictionary) -> Dictionary:
	var d := {}
	# 같이 쓰는 큰 배열(격자 칸 재질·플래그 — 고칠 때 복사, GridWorld._own)과 기억(찍지 않음)
	var shared: PackedStringArray = o.rehearsal_shared() if o.has_method("rehearsal_shared") else PackedStringArray()
	var volatile: PackedStringArray = o.rehearsal_volatile() if o.has_method("rehearsal_volatile") else PackedStringArray()
	for p: Dictionary in o.get_property_list():
		if int(p["usage"]) & PROPERTY_USAGE_SCRIPT_VARIABLE:
			var nm: String = p["name"]
			if volatile.has(nm) or is_same(o.get(nm), world):
				continue  # 세계를 가리키는 변수(턴·표면·반응·탐험)는 그대로 둔다 — 복사하면 되돌린 뒤 딴 세계를 본다(2026-12-27)
			d[nm] = o.get(nm) if shared.has(nm) else _copy(o.get(nm))
	if not shared.is_empty():
		o.rehearsal_hold()
	var metas := {}
	for m: StringName in o.get_meta_list():
		metas[m] = _copy(o.get_meta(m))
	return {"vars": d, "metas": metas}


static func _set_vars(o: Object, snap: Dictionary) -> void:
	var vars: Dictionary = snap["vars"]
	var shared: PackedStringArray = o.rehearsal_shared() if o.has_method("rehearsal_shared") else PackedStringArray()
	if o.has_method("rehearsal_volatile"):
		for nm: String in o.rehearsal_volatile():
			var cv: Variant = o.get(nm)
			if cv is Dictionary:
				o.set(nm, {})
	for k: String in vars:
		if shared.has(k):
			o.set(k, vars[k])  # 찍어 둔 원본 배열을 다시 쓰고, 다음에 고칠 때 복사(rehearsal_hold)
			continue
		var cur: Variant = o.get(k)
		var v: Variant = _copy(vars[k])
		if cur is Array and v is Array and (cur as Array).is_typed():
			(cur as Array).assign(v)  # 형 있는 배열은 제자리에(형을 지킨다)
		else:
			o.set(k, v)
	if not shared.is_empty():
		o.rehearsal_hold()
	var metas: Dictionary = snap["metas"]
	for m: StringName in o.get_meta_list():
		if not metas.has(m):
			o.remove_meta(m)
	for m: StringName in metas:
		o.set_meta(m, _copy(metas[m]))


static func _copy(v: Variant) -> Variant:
	if v is Array or v is Dictionary:
		return v.duplicate(true)
	if v is PackedInt32Array or v is PackedStringArray or v is PackedFloat32Array or v is PackedVector2Array:
		return v.duplicate()
	return v


## rules가 비어 있지 않으면 화면 노드(규칙 노드가 아닌 것)의 연결은 그대로 둔다
static func _restore_conns(snap: Dictionary, rules: Array = []) -> void:
	var screen := func(cb: Callable) -> bool:
		var obj: Object = cb.get_object()
		return not rules.is_empty() and obj is Node and not rules.has(obj)
	for sig: String in snap:
		var want: Array = snap[sig]
		var keep := {}
		for con: Dictionary in want:
			keep[con["callable"]] = con
		for con: Dictionary in EventBus.get_signal_connection_list(sig):
			if not keep.has(con["callable"]) and not screen.call(con["callable"]):
				EventBus.disconnect(sig, con["callable"])  # 리허설 중 생긴 연결
		for con: Dictionary in want:
			var cb: Callable = con["callable"]
			if cb.is_valid() and not EventBus.is_connected(sig, cb) and not screen.call(cb):
				EventBus.connect(sig, cb, int(con["flags"]))  # 리허설 중 끊긴 연결

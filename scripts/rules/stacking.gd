extends RefCounted
## 중첩 규칙(룰북 4단계 '중첩' — 2026-12-24): 같은 이름의 주문·물약 효과는 겹쳐 더하지 않고 가장 강한 것 하나만 센다.
## 두 시전자의 축복은 1d4 하나, 원조 두 번은 최대 HP +5 하나. 이름이 다른 효과(축복 + 인도의 자세)는 함께 더한다.
## 읽을 때 걸러 내므로 하나가 끝나도 남은 하나가 이어서 듣는다. 상태 없는 정적 함수 묶음.

const DiceExpr := preload("res://scripts/rules/dice_expr.gd")


static func _sp() -> Variant:
	return load("res://scripts/rules/spellcasting.gd")


## 수정치의 묶음 이름: 물약 데이터 stack → 주문 ID → 출처 글자. 장비·기능(builder)과 이름을 모르는 것은 ""(거르지 않음).
static func key_of(m: Dictionary) -> String:
	if m.has("stack"):
		return str(m["stack"])
	if m.get("builder", false):
		return ""
	if m.has("instance") and _sp().instances.has(m["instance"]):
		m["stack"] = str(_sp().instances[m["instance"]]["spell"])
		return str(m["stack"])
	var src: Variant = m.get("source")
	return str(src) if src is String and src != "spell" else ""


## 더해지는 수정치 가운데 같은 이름·같은 효과가 여럿이면 가장 강한 것만 남긴 extra_modifiers.
static func strongest(mods: Array) -> Array:
	if mods.size() < 2:
		return mods
	var best := {}  # 묶음 키 → 남길 수정치
	var dropped: Array = []
	for m: Dictionary in mods:
		var e: Dictionary = m["effect"]
		var haste: bool = e["type"] == "grant_action" and str(e.get("action", "")) == "haste_action"
		if not haste and (e["type"] != "modify" or not (e.has("add") or e.has("multiply"))):
			continue
		var src := key_of(m)
		if src == "":
			continue
		var rest := e.duplicate()
		for k: String in ["add", "multiply"]:
			rest.erase(k)
		var key := "%s|%s|%s" % [src, "+" if e.has("add") else "x", rest]
		if not best.has(key):
			best[key] = m
			continue
		var old: Dictionary = best[key]
		if old.has("instance") and is_same(old["instance"], m.get("instance")):
			continue  # 한 번의 시전이 단 여러 줄은 그대로
		if _power(m["effect"]) > _power(old["effect"]):
			best[key] = m
			dropped.append(old)
		else:
			dropped.append(m)
	if dropped.is_empty():
		return mods
	return mods.filter(func(m: Dictionary) -> bool: return not dropped.any(func(d: Dictionary) -> bool: return is_same(d, m)))


static func _power(e: Dictionary) -> float:
	if e.has("multiply"):
		return absf(float(e["multiply"]) - 1.0)
	var add: Variant = e.get("add", 0)
	return absf(float(DiceExpr.stats(add).get("avg", 0.0))) if add is String else absf(float(add))


## 이 생물에게 같은 주문(다른 시전)이 아직 걸려 있는가 — 가속이 하나 끝나도 다른 가속이 남았으면 무기력이 오지 않는다 등.
static func still_under(c: Node, stack: String) -> bool:
	return c.extra_modifiers.any(func(m: Dictionary) -> bool: return key_of(m) == stack)


# ---------- 생물 값을 바로 바꾸는 주문(원조·암시야·비행·확대…) ----------
# 인스턴스 reverts 기록: {"creature", "field", ...}
#   hp_max: "add" 최대 HP 증가량 — 같은 주문끼리는 큰 것 하나
#   sense: "sense" 감각 이름, "added" 이 주문이 새로 넣었는가
#   그 밖: "value" 걸기 전 값, "set" 건 값 — 먼저 건 것이 먼저 끝나면 되돌릴 값을 뒤엣것에 넘긴다

## 살아 있는 주문이 이 생물에게 주는 최대 HP(같은 주문끼리는 큰 것 하나). plus = 막 끝난(목록에서 빠진) 인스턴스도 센다.
static func hp_max_bonus(c: Node, plus: Dictionary = {}) -> int:
	var by_spell := {}
	for inst: Dictionary in _sp().instances.values() + ([plus] if not plus.is_empty() else []):
		for r: Dictionary in inst["reverts"]:
			if r["field"] == "hp_max" and is_same(r["creature"], c):
				by_spell[inst["spell"]] = maxi(int(by_spell.get(inst["spell"], 0)), int(r["add"]))
	var total := 0
	for v: int in by_spell.values():
		total += v
	return total


static func add_hp_max(inst: Dictionary, c: Node, add: int) -> void:
	var before := hp_max_bonus(c)
	inst["reverts"].append({"creature": c, "field": "hp_max", "add": add})
	c.hp_max += hp_max_bonus(c) - before


static func add_sense(inst: Dictionary, c: Node, sense: String) -> void:
	inst["reverts"].append({"creature": c, "field": "sense", "sense": sense, "added": not c.senses.has(sense)})
	if not c.senses.has(sense):
		c.senses.append(sense)


static func set_field(inst: Dictionary, c: Node, field: String, value: Variant) -> void:
	inst["reverts"].append({"creature": c, "field": field, "value": c.get(field), "set": value})
	c.set(field, value)


## 끝난 인스턴스의 바꾼 값을 되돌린다(instances에서 이미 빠진 뒤에 부른다).
static func revert(inst: Dictionary) -> void:
	var hp_done: Array = []
	for r: Dictionary in inst["reverts"]:
		var t: Variant = r["creature"]
		if not is_instance_valid(t):
			continue
		match r["field"]:
			"hp_max":
				if t in hp_done:
					continue
				hp_done.append(t)
				t.hp_max = maxi(t.hp_max + hp_max_bonus(t) - hp_max_bonus(t, inst), 1)
				t.hp = mini(t.hp, t.hp_max)
			"sense":
				if not r["added"]:
					continue
				var heir := _later(t, "sense", r["sense"])
				if heir.is_empty():
					t.senses.erase(r["sense"])
				else:
					heir["added"] = true
			_:
				var next := _later(t, r["field"], "", int(inst["id"]))
				if next.is_empty():
					t.set(r["field"], r["value"])  # 고도·편(team)·무게·암시야 등 그대로 되돌림
				else:
					next["value"] = r["value"]  # 뒤에 건 주문이 아직 살아 있다 — 되돌릴 값만 넘긴다


## 같은 생물의 같은 값을 바꾼 살아 있는 기록. after: 이 인스턴스보다 뒤에 건 것 가운데 가장 이른 것.
static func _later(c: Node, field: String, sense: String = "", after: int = -1) -> Dictionary:
	var insts: Dictionary = _sp().instances
	var ids: Array = insts.keys()
	ids.sort()
	for id: int in ids:
		if id <= after:
			continue
		for r: Dictionary in insts[id]["reverts"]:
			if r["field"] == field and is_same(r["creature"], c) and (sense == "" or r["sense"] == sense):
				return r
	return {}


## 캐릭터를 명세로 다시 만든 뒤(장비 교체·레벨 업) 살아 있는 주문이 바꿔 둔 값을 다시 얹는다.
static func reapply(c: Node) -> void:
	c.hp_max += hp_max_bonus(c)
	var insts: Dictionary = _sp().instances
	var ids: Array = insts.keys()
	ids.sort()
	for id: int in ids:
		for r: Dictionary in insts[id]["reverts"]:
			if not is_same(r["creature"], c):
				continue
			match r["field"]:
				"sense":
					r["added"] = not c.senses.has(r["sense"])
					if r["added"]:
						c.senses.append(r["sense"])
				"darkvision_tiles":
					r["value"] = c.darkvision_tiles
					c.darkvision_tiles = maxi(c.darkvision_tiles, int(r["set"]))
				"weight_kg":
					r["value"] = c.weight_kg
					c.weight_kg = float(r["set"])

extends RefCounted
## 데이터 검증 본체. tools/validate_data.gd(명령줄)와 tests/가 같이 쓴다.
##
## 검사 항목
## 1·2. data/ 아래 모든 JSON이 읽히고 스키마를 통과하며 ID가 겹치지 않는가
##      (scripts/rules/data_loader.gd — 게임 시작 때 RulesDB도 같은 검사를 한다)
## 3. 다른 데이터를 가리키는 ID(클래스·종족·상태·표면)가 실제로 있는가
##    대상 종류의 데이터가 아직 하나도 없으면 경고만 내고 건너뛴다.
## 3-1. 맵 stamps가 가리키는 지형 프리셋이 있고 지도 안에 들어가는가, 프리셋 글자가 범례에 있는가
## 4. "script": "<id>"마다 res://scripts/rules/effects/<id>.gd가 있고 컴파일되는가
## 5. data/·scenes/·scripts/에 tools/banned_names.txt의 금지어가 없는가

const DataLoader := preload("res://scripts/rules/data_loader.gd")
const EventBusScript := preload("res://scripts/rules/event_bus.gd")
const MapStamps := preload("res://scripts/rules/map_stamps.gd")

const DATA_DIR := "res://data"
const EFFECTS_DIR := "res://scripts/rules/effects"
const BANNED_FILE := "res://tools/banned_names.txt"
const BANNED_SCAN_DIRS := ["res://data", "res://scenes", "res://scripts"]
const TEXT_EXTS := ["json", "gd", "tscn", "tres", "gdshader", "cfg", "txt", "md"]

## 참조 필드 → 가리키는 종류. 경로는 항목 안 위치, "[]"는 배열 원소.
const REFS := {
	"spell": [
		["classes[]", "class"],
		["granted_by[]", "species"],
	],
	"condition": [
		["includes[]", "condition"],
		["also_applies[]", "condition"],
		["condition_immunities[]", "condition"],
		["removes_on_apply[]", "condition"],
		["suppresses[]", "condition"],
	],
	"surface": [
		["expires_to", "surface"],
	],
	"item": [
		["spell", "spell"],
	],
	"species": [
		["condition_immunities[]", "condition"],
	],
	"feat": [
		["spell_list", "class"],
	],
	"material": [
		["burns_to", "material"],
	],
	"reaction": [
		["result.replace_surface", "surface"],
		["result.create_surface", "surface"],
		["result.create_cloud", "surface"],
		["target@surface:", "surface"],
		["cause@surface:", "surface"],
	],
}
## 효과 종류별로 "id"가 가리키는 종류.
const EFFECT_ID_REFS := {
	"apply_condition": "condition",
	"remove_condition": "condition",
	"create_surface": "surface",
	"create_cloud": "surface",
}

var errors := PackedStringArray()
var warnings := PackedStringArray()
var info := PackedStringArray()

## kind → { id → { "entry": Dictionary, "file": String } }
var entries: Dictionary = {}
var _hooks: PackedStringArray = []


func run() -> bool:
	errors.clear()
	warnings.clear()
	info.clear()
	entries.clear()
	var bus: Node = EventBusScript.new()
	_hooks = bus.hook_names()
	bus.free()

	var loader := DataLoader.new()
	loader.load_dir(DATA_DIR)
	errors.append_array(loader.errors)
	entries = loader.entries
	info.append("JSON %d개 검사" % loader.files_loaded)
	_check_refs()
	_check_stamps()
	_check_map_reach()
	_check_class_builds()
	_check_caps()
	_check_magic_items()
	_check_names()
	_check_talk_tokens()
	_check_deeds()
	_check_scripts()
	_check_banned_names()
	return errors.is_empty()


# ---------- 3-3. 대화 조건의 말머리 토큰(class:cleric 등 — talk_tokens.gd) ----------

func _check_talk_tokens() -> void:
	var TalkTokens: Variant = load("res://scripts/rules/talk_tokens.gd")
	var exists := func(kind: String, id: String) -> bool:
		return entries.get(kind, {}).has(id) or (kind == "item" and (entries.get("weapon", {}).has(id) or entries.get("armor", {}).has(id)))
	for bid: String in entries.get("banter", {}):
		for t: String in entries["banter"][bid]["entry"].get("when", []):
			for k: String in Array(t.split("|")).map(func(x: String) -> String: return x.trim_prefix("!")):
				if TalkTokens.is_token(k) and TalkTokens.problem(k, exists) != "":
					errors.append("잡담 '%s': 조건 '%s' — %s" % [bid, k, TalkTokens.problem(k, exists)])
	for vid: String in entries.get("vow", {}):
		if not entries.get("condition", {}).has(str(entries["vow"][vid]["entry"]["condition"])):
			errors.append("약속 '%s': 없는 상태 '%s'" % [vid, entries["vow"][vid]["entry"]["condition"]])
	for rid: String in entries.get("recipe", {}):
		for item: String in [rid] + entries["recipe"][rid]["entry"]["needs"].keys():
			if not exists.call("item", item):
				errors.append("제조법 '%s': 없는 아이템 '%s'" % [rid, item])
	for did: String in entries.get("dialogue", {}):
		var reqs: Array = []
		_requires_in(entries["dialogue"][did]["entry"], reqs)
		for t: String in reqs:
			for k: String in Array(t.split("|")).map(func(x: String) -> String: return x.trim_prefix("!")):
				if TalkTokens.is_token(k) and TalkTokens.problem(k, exists) != "":
					errors.append("대화 '%s': 조건 '%s' — %s" % [did, k, TalkTokens.problem(k, exists)])


## 공동체·사건·품(deeds.gd·law.gd·pickpocket.gd)이 가리키는 것이 있는지
func _check_deeds() -> void:
	var coms: Dictionary = entries.get("community", {})
	var item_ok := func(id: String) -> bool: return id == "gold" or ["item", "weapon", "armor"].any(func(k: String) -> bool: return entries.get(k, {}).has(id))
	for id: String in coms:
		for n: String in coms[id]["entry"].get("neighbors", []):
			if not coms.has(n):
				errors.append("공동체 '%s': 이웃 '%s'이(가) 없다" % [id, n])
	for id: String in entries.get("deed", {}):
		for c: String in entries["deed"][id]["entry"].get("standing", {}):
			if not coms.has(c):
				errors.append("사건 '%s': 공동체 '%s'이(가) 없다" % [id, c])
	var bags: Dictionary = entries.get("loot_table", {})
	for id: String in entries.get("pocket", {}):
		for r: Dictionary in entries["pocket"][id]["entry"]["items"]:
			if r.has("pick") != r.has("item") and (not r.has("pick") or bags.get(r["pick"], {}).get("entry", {}).has("bag")):
				if r.has("pick"):
					continue
			else:
				errors.append("품 '%s': item과 pick(있는 묶음) 가운데 하나만" % id)
				continue
			if not item_ok.call(str(r["item"])):
				errors.append("품 '%s': 아이템 '%s'이(가) 없다" % [id, r["item"]])
	for id: String in entries.get("loot_table", {}):
		var t: Dictionary = entries["loot_table"][id]["entry"]
		for r: Dictionary in t.get("rolls", []) + ([t] if t.has("item") else []) + t.get("bag", []).map(func(i: String) -> Dictionary: return {"item": i}):
			if r.has("pick") and not r.has("item"):
				if not bags.get(r["pick"], {}).get("entry", {}).has("bag"):
					errors.append("전리품 '%s': 묶음 '%s'이(가) 없다" % [id, r["pick"]])
				continue
			if not item_ok.call(str(r["item"])):
				errors.append("전리품 '%s': 아이템 '%s'이(가) 없다" % [id, r["item"]])
			elif t.has("rolls") and str(entries.get("item", {}).get(r["item"], {}).get("entry", {}).get("category", "")) == "magic":
				errors.append("전리품 '%s': 표에는 마법 장비를 넣지 않는다('%s')" % [id, r["item"]])
	for id: String in entries.get("shop", {}):
		for sp: Dictionary in entries["shop"][id]["entry"].get("special", []):
			if not item_ok.call(str(sp["item"])):
				errors.append("상점 '%s': 고유 물건 '%s'이(가) 없다" % [id, sp["item"]])
		var c := str(entries["shop"][id]["entry"].get("community", ""))
		if c != "" and not coms.has(c):
			errors.append("상점 '%s': 공동체 '%s'이(가) 없다" % [id, c])


func _requires_in(v: Variant, out: Array) -> void:
	if v is Array:
		for x: Variant in v:
			_requires_in(x, out)
	elif v is Dictionary:
		for k: String in v:
			if k == "requires" and v[k] is Array:
				out.append_array(v[k])
			else:
				_requires_in(v[k], out)


# ---------- 3-4. 화면 텍스트: 이름은 ko·en 둘 다(CLAUDE.md 작업 규칙) ----------

func _check_names() -> void:
	for kind: String in entries.keys():
		for id: String in entries[kind].keys():
			var rec: Dictionary = entries[kind][id]
			_names_in("%s: %s '%s'" % [rec["file"], kind, id], rec["entry"])


func _names_in(where: String, node: Variant) -> void:
	if typeof(node) == TYPE_DICTIONARY:
		var d: Dictionary = node
		var nm: Variant = d.get("name")
		if typeof(nm) == TYPE_DICTIONARY and (nm as Dictionary).has("en"):
			for lang: String in ["ko", "en"]:
				var v: Variant = (nm as Dictionary).get(lang)
				if v == null or str(v).strip_edges() == "":
					errors.append("%s%s: name.%s가 비어 있다(화면 텍스트는 ko·en 둘 다)" % [where, "" if not d.has("id") else " / " + str(d["id"]), lang])
		for k: Variant in d.keys():
			if k != "name":
				_names_in(where, d[k])
	elif typeof(node) == TYPE_ARRAY:
		for v: Variant in node:
			_names_in(where, v)


# ---------- 3-3. 능력 태그(caps)·고르는 기능 ----------

func _check_caps() -> void:
	var known: Dictionary = entries.get("capability", {})
	var check := func(where: String, cap: Variant) -> void:
		if not known.has(str(cap)):
			errors.append("%s: 능력 태그 '%s'가 data/rules/capabilities.json에 없다" % [where, cap])
	var feature_lists := []  # [where, features]
	for cid: String in entries.get("class", {}).keys():
		var rec: Dictionary = entries["class"][cid]
		feature_lists.append(["%s: class '%s'" % [rec["file"], cid], rec["entry"].get("features", [])])
		for sc: Dictionary in rec["entry"].get("subclasses", []):
			feature_lists.append(["%s: class '%s'/%s" % [rec["file"], cid, sc.get("id", "")], sc.get("features", [])])
	for sid: String in entries.get("species", {}).keys():
		var rec: Dictionary = entries["species"][sid]
		feature_lists.append(["%s: species '%s'" % [rec["file"], sid], rec["entry"].get("features", [])])
	for fl: Array in feature_lists:
		for f: Dictionary in fl[1]:
			var where := "%s 기능 %s" % [fl[0], f.get("id", "")]
			for cap: Variant in f.get("caps", []):
				check.call(where, cap)
			for cap: Variant in f.get("grants", {}).get("caps", []):
				check.call(where + " grants", cap)
			for opt: String in f.get("choice_grants", {}).keys():
				for cap: Variant in f["choice_grants"][opt].get("caps", []):
					check.call(where + " choice_grants." + opt, cap)
				if not opt in f.get("choices", []):
					errors.append("%s: choice_grants '%s'가 choices에 없다" % [where, opt])
			if str(f.get("choice_kind", "")) == "feat":
				for ch: Variant in f.get("choices", []):
					if not entries.get("feat", {}).has(str(ch)):
						errors.append("%s: 고르는 재주 '%s'가 없다" % [where, ch])
			if f.has("toggle") and f["toggle"].get("values", []).size() < 2:
				errors.append("%s: toggle 값이 둘 이상이어야 한다" % where)
	for fid: String in entries.get("feat", {}).keys():
		for cap: Variant in entries["feat"][fid]["entry"].get("tags", []):
			check.call("%s: feat '%s' tags" % [entries["feat"][fid]["file"], fid], cap)
	for aid: String in entries.get("action", {}).keys():
		var req := str(entries["action"][aid]["entry"].get("requires", ""))
		if req != "":
			check.call("%s: action '%s' requires" % [entries["action"][aid]["file"], aid], req)


# ---------- 마법 물품(equipment.gd): 바탕 아이템·칸·착용 효과 ----------

func _check_magic_items() -> void:
	const ACC := ["head", "cloak", "hands", "feet", "amulet", "ring"]
	for iid: String in entries.get("item", {}).keys():
		var rec: Dictionary = entries["item"][iid]
		var e: Dictionary = rec["entry"]
		if e.get("category", "") != "magic":
			continue
		var where := "%s: item '%s'" % [rec["file"], iid]
		var slot := str(e.get("slot", ""))
		if slot == "":
			errors.append("%s: 마법 물품은 slot이 있어야 한다(장비 칸)" % where)
			continue
		if slot in ACC:
			if e.has("base"):
				errors.append("%s: 장신구(%s)는 base를 쓰지 않는다" % [where, slot])
			continue
		var base := str(e.get("base", ""))
		var target := "weapon" if slot == "weapon" else "armor"
		if not entries.get(target, {}).has(base):
			errors.append("%s: base '%s'가 %s 데이터에 없다" % [where, base, target])
			continue
		var cat := str(entries[target][base]["entry"].get("category", ""))
		if slot == "shield" and cat != "shield" or slot == "armor" and cat == "shield":
			errors.append("%s: slot %s와 base '%s'(%s)가 맞지 않는다" % [where, slot, base, cat])
		for cap: Variant in e.get("equip", {}).get("caps", []):
			if not entries.get("capability", {}).has(str(cap)):
				errors.append("%s: 능력 태그 '%s'가 없다" % [where, cap])


# ---------- 3-2. 클래스 추천 빌드(default_build) 교차 참조 ----------

func _check_class_builds() -> void:
	for cid: String in entries.get("class", {}).keys():
		var rec: Dictionary = entries["class"][cid]
		var cls: Dictionary = rec["entry"]
		var where := "%s: class '%s' default_build" % [rec["file"], cid]
		var b: Dictionary = cls.get("default_build", {})
		if b.is_empty():
			errors.append("%s: class '%s'에 default_build(추천 빌드)가 없다 — 동료·시험·생성 화면이 쓴다" % [rec["file"], cid])
			continue
		var refs := [["species", "species"], ["lineage", "species"], ["background", "background"], ["armor", "armor"]]
		for r: Array in refs:
			var v := str(b.get(r[0], ""))
			if v != "" and not entries.get(r[1], {}).has(v):
				errors.append("%s.%s: %s '%s'가 없다" % [where, r[0], r[1], v])
		var list := str(cls.get("spellcasting", {}).get("list", cid))
		for k: String in ["spells", "cantrips"]:
			for v: Variant in b.get(k, []):
				if not entries.get("spell", {}).has(str(v)):
					errors.append("%s.%s: 주문 '%s'가 없다" % [where, k, v])
				elif not list in entries["spell"][str(v)]["entry"].get("classes", []):
					errors.append("%s.%s: 주문 '%s'가 %s 주문 목록(주문 classes)에 없다" % [where, k, v, list])
		for sc: Dictionary in cls.get("subclasses", []):
			for lvk: String in sc.get("always_prepared", {}).keys():
				for v: Variant in sc["always_prepared"][lvk]:
					if not entries.get("spell", {}).has(str(v)):
						errors.append("%s: class '%s'/%s always_prepared 주문 '%s'가 없다" % [rec["file"], cid, sc.get("id", ""), v])
		for slot: String in ["melee", "ranged"]:
			for hand: String in ["main", "off"]:
				var w := str(b.get("weapons", {}).get(slot, {}).get(hand, ""))
				if w != "" and not entries.get("weapon", {}).has(w):
					errors.append("%s.weapons.%s.%s: 무기 '%s'가 없다" % [where, slot, hand, w])
		var subs: Array = cls.get("subclasses", []).map(func(x: Dictionary) -> String: return str(x.get("id", "")))
		if str(b.get("subclass", "")) != "" and not str(b["subclass"]) in subs:
			errors.append("%s.subclass: 하위 클래스 '%s'가 없다" % [where, b["subclass"]])
		for sk: Variant in b.get("skills", []):
			if not str(sk) in cls.get("skills", {}).get("from", []):
				errors.append("%s.skills: '%s'는 클래스 기능 목록에 없다" % [where, sk])


# ---------- 3-1. 지형 도장(맵 stamps → terrain_preset) ----------

func _check_stamps() -> void:
	var presets := {}
	for id: String in entries.get("terrain_preset", {}).keys():
		presets[id] = entries["terrain_preset"][id]["entry"]
	for id: String in entries.get("map", {}).keys():
		var rec: Dictionary = entries["map"][id]
		for e in MapStamps.check(rec["entry"], presets):
			errors.append("%s: map '%s' %s" % [rec["file"], id, e])
	for id: String in presets.keys():
		var pre: Dictionary = presets[id]
		for row: Variant in pre.get("grid", []):
			for ch: String in String(row):
				if ch != "." and ch != " " and not pre.get("legend", {}).has(ch):
					errors.append("%s: terrain_preset '%s' 글자 '%s'가 범례에 없다" % [entries["terrain_preset"][id]["file"], id, ch])


# ---------- 3-1b. 맵 도달 가능성(경고): 시작 자리에서 걸어서·뛰어내려 닿지 않는 생물 자리·이동 칸·전투 구역 ----------

func _check_map_reach() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	if tree == null or not tree.root.has_node("RulesDB"):
		return
	var db: Node = tree.root.get_node("RulesDB")
	if db.ids("surface").is_empty():
		db.reload()  # 검증 도구는 오토로드 _ready 전에 돈다(표면·지형 프리셋이 필요하다)
	# 규칙 스크립트는 RulesDB(오토로드)를 쓰므로 실행 중에 불러온다
	var GW: GDScript = load("res://scripts/rules/grid_world.gd")
	var SS: GDScript = load("res://scripts/rules/surface_system.gd")
	var ML: GDScript = load("res://scripts/rules/map_loader.gd")
	var MC: GDScript = load("res://scripts/rules/map_check.gd")
	for id: String in entries.get("map", {}).keys():
		var rec: Dictionary = entries["map"][id]
		var grid: Node = GW.new()
		var surf: Node = SS.new()
		surf.setup(grid)
		var m: Dictionary = load("res://scripts/rules/house_plans.gd").expand(rec["entry"])  # 집 도면의 층·계단까지
		ML.load_into(grid, surf, m)
		var r: Dictionary = MC.run(grid, m)
		for u: Array in r["unreached"]:
			warnings.append("%s: map '%s' %s %s에 걸어서 닿지 않는다(점프만으로는 대체 경로가 아니다)" % [rec["file"], id, u[0], str(u[1])])
		for u: Array in r["big_blocked"]:
			warnings.append("%s: map '%s' %s에 2×2 생물이 지나갈 길이 없다" % [rec["file"], id, u[0]])
		if int(r["isolated"]) > 0:
			info.append("map '%s': 걸어서 닿지 않는 바닥 칸 %d" % [id, r["isolated"]])
		grid.free()
		surf.free()


# ---------- 3. ID 참조 ----------

func _check_refs() -> void:
	var skipped := {}
	for kind: String in entries.keys():
		for id: String in entries[kind].keys():
			var rec: Dictionary = entries[kind][id]
			var where := "%s: %s '%s'" % [rec["file"], kind, id]
			for ref: Array in REFS.get(kind, []):
				for value: Variant in _values_at(rec["entry"], ref[0]):
					_check_ref(where, ref[0], str(value), ref[1], skipped)
			for effect: Dictionary in _effects_in(rec["entry"]):
				var target_kind: String = EFFECT_ID_REFS.get(effect.get("type", ""), "")
				if target_kind != "" and effect.has("id"):
					_check_ref(where, "effect %s" % effect["type"], str(effect["id"]), target_kind, skipped)
			_check_hook(where, rec["entry"])
	for target_kind: String in skipped.keys():
		warnings.append("%s 데이터가 아직 없어 %s 참조 %d건을 건너뛰었다" % [target_kind, target_kind, skipped[target_kind]])


func _check_ref(where: String, field: String, value: String, target_kind: String, skipped: Dictionary) -> void:
	if entries.get(target_kind, {}).is_empty():
		skipped[target_kind] = skipped.get(target_kind, 0) + 1
		return
	if not entries[target_kind].has(value):
		errors.append("%s: %s가 가리키는 %s '%s'가 없다" % [where, field, target_kind, value])


## 데이터의 훅 이름(cast.trigger, hook, hooks의 키)이 EventBus 훅 목록에 있는지 본다.
## 룰북 8단계 훅 표에 없는 이름은 룰북 결정이 필요해 경고로 남긴다.
func _check_hook(where: String, entry: Dictionary) -> void:
	var names: Array = []
	if entry.has("hook"):
		names.append(entry["hook"])
	if typeof(entry.get("hooks")) == TYPE_DICTIONARY:
		names.append_array(entry["hooks"].keys())
	if typeof(entry.get("cast")) == TYPE_DICTIONARY and entry["cast"].has("trigger"):
		names.append(entry["cast"]["trigger"])
	for n: Variant in names:
		if not _hooks.has(str(n)):
			warnings.append("%s: 훅 '%s'가 룰북 8단계 훅 표(EventBus)에 없다" % [where, n])


## 필드 경로의 값들. "a.b"는 중첩, "a[]"는 배열 원소, "a@접두어"는 접두어로 시작하는 문자열에서 접두어를 뗀 값.
func _values_at(entry: Dictionary, field: String) -> Array:
	var prefix := ""
	if field.contains("@"):
		prefix = field.get_slice("@", 1)
		field = field.get_slice("@", 0)
	var is_array := field.ends_with("[]")
	var node: Variant = entry
	for part in field.trim_suffix("[]").split("."):
		if typeof(node) != TYPE_DICTIONARY or not node.has(part):
			return []
		node = node[part]
	var values: Array = (node if typeof(node) == TYPE_ARRAY else []) if is_array else [node]
	if prefix == "":
		return values
	var out: Array = []
	for v: Variant in values:
		if typeof(v) == TYPE_STRING and v.begins_with(prefix):
			out.append(v.trim_prefix(prefix))
	return out


## 항목 안의 모든 효과({"type": ...}를 가진 Dictionary)를 찾는다.
func _effects_in(node: Variant, out: Array = []) -> Array:
	if typeof(node) == TYPE_DICTIONARY:
		if node.has("type") and typeof(node["type"]) == TYPE_STRING and EFFECT_ID_REFS.has(node["type"]):
			out.append(node)
		for v: Variant in node.values():
			_effects_in(v, out)
	elif typeof(node) == TYPE_ARRAY:
		for v: Variant in node:
			_effects_in(v, out)
	return out


# ---------- 4. 스크립트 효과 ----------

func _check_scripts() -> void:
	var used := {}  # script id → [항목 설명]
	for kind: String in entries.keys():
		for id: String in entries[kind].keys():
			var rec: Dictionary = entries[kind][id]
			var entry: Dictionary = rec["entry"]
			for sid: String in _script_ids(entry):
				if not used.has(sid):
					used[sid] = []
				used[sid].append("%s '%s'" % [kind, id])
			var upcast: Variant = entry.get("upcast")
			if typeof(upcast) == TYPE_DICTIONARY and typeof(upcast.get("per_slot_level")) == TYPE_DICTIONARY \
					and upcast["per_slot_level"].get("script", false) and not entry.has("script"):
				# 업캐스트를 스크립트로 처리하라는 표시인데 연결할 스크립트 ID가 없다. 어디에 구현할지 정해야 해 경고로 둔다.
				warnings.append("%s: %s '%s': upcast.per_slot_level.script가 true인데 연결할 script 필드가 없다" % [rec["file"], kind, id])
	var stubs := 0
	for sid: String in used.keys():
		var path := "%s/%s.gd" % [EFFECTS_DIR, sid]
		if not FileAccess.file_exists(path):
			errors.append("스크립트 효과 %s가 없다(쓰는 곳: %s)" % [path, ", ".join(used[sid])])
			continue
		var script: Variant = load(path)
		if script == null or not (script is GDScript) or not script.can_instantiate():
			errors.append("스크립트 효과 %s를 불러올 수 없다(문법 오류?)" % path)
			continue
		var inst: Object = script.new()
		if not inst.has_method("is_implemented"):
			errors.append("스크립트 효과 %s가 effect_script.gd를 상속하지 않는다" % path)
		elif not inst.is_implemented():
			stubs += 1
	info.append("스크립트 효과 %d개 참조, 그중 미구현 빈 파일 %d개" % [used.size(), stubs])


func _script_ids(node: Variant, out: Array = []) -> Array:
	if typeof(node) == TYPE_DICTIONARY:
		for k: Variant in node.keys():
			if k == "script" and typeof(node[k]) == TYPE_STRING:
				out.append(node[k])
			else:
				_script_ids(node[k], out)
	elif typeof(node) == TYPE_ARRAY:
		for v: Variant in node:
			_script_ids(v, out)
	return out


# ---------- 5. 금지어 ----------

func _check_banned_names() -> void:
	var patterns: Array[RegEx] = []
	var words: PackedStringArray = []
	for line in FileAccess.get_file_as_string(BANNED_FILE).split("\n"):
		var w := line.strip_edges()
		if w == "" or w.begins_with("#"):
			continue
		# 대소문자 무시, 단어 단위(앞뒤가 글자·숫자·_가 아님).
		var re := RegEx.create_from_string("(?i)(?<![\\p{L}\\p{N}_])" + _regex_escape(w) + "(?![\\p{L}\\p{N}_])")
		patterns.append(re)
		words.append(w)
	var hits := 0
	for dir: String in BANNED_SCAN_DIRS:
		for path in _list_files(dir, TEXT_EXTS):
			var lines := FileAccess.get_file_as_string(path).split("\n")
			for i in lines.size():
				for j in patterns.size():
					if patterns[j].search(lines[i]) != null:
						errors.append("%s:%d: 금지어 '%s'" % [path, i + 1, words[j]])
						hits += 1
	info.append("금지어 %d개로 검사, %d건 발견" % [words.size(), hits])


func _regex_escape(s: String) -> String:
	var out := ""
	for c in s:
		if "\\^$.|?*+()[]{}".contains(c):
			out += "\\"
		out += c
	return out


# ---------- 공통 ----------

func _list_files(dir: String, exts: Array) -> PackedStringArray:
	return DataLoader.list_files(dir, exts)

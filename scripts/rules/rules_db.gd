extends Node
## 규칙 데이터 저장소(오토로드). 룰북 8단계 'Godot 구조', 결정 기록 2(JSON 직접 로드).
## 게임 시작 때 data/의 JSON을 읽어 스키마를 검사하고 종류·ID로 조회한다.

const DataLoader := preload("res://scripts/rules/data_loader.gd")
const DATA_DIR := "res://data"

## 마지막 로드의 오류. 비어 있으면 정상.
var load_errors := PackedStringArray()
## kind → { id → 항목 Dictionary }
var _entries: Dictionary = {}


func _ready() -> void:
	reload()


## data/ 전체를 다시 읽는다. 오류가 있으면 push_error로 알리고, 읽힌 항목은 그대로 쓴다.
func reload(data_dir: String = DATA_DIR) -> bool:
	var loader := DataLoader.new()
	var ok := loader.load_dir(data_dir)
	load_errors = loader.errors
	_entries.clear()
	_list_cache.clear()
	for kind: String in loader.entries.keys():
		_entries[kind] = {}
		for id: String in loader.entries[kind].keys():
			_entries[kind][id] = loader.entries[kind][id]["entry"]
	for id: String in _entries.get("map", {}):
		_entries["map"][id] = preload("res://scripts/rules/house_plans.gd").expand(_entries["map"][id])  # 건물 도면 → 층·계단·겉모습
	_add_corpse_items()
	for e in load_errors:
		push_error("RulesDB: " + e)
	return ok


## 시체 아이템(changes.md 2026-11-30): 몬스터마다 item "corpse_<몬스터 id>" — 이름 "<몬스터> 시체", 무게 = 몬스터 weight_kg(BG3 수치),
## 없으면 크기별(아주 작음 2·작음 20·보통 70·큼 300·거대 2000·초거대 10000kg). 그림 = 몬스터 그림(icon_path). 데이터 파일이 아니라 읽을 때 만든다.
const CORPSE_SIZE_KG := {"tiny": 2.0, "small": 20.0, "medium": 70.0, "large": 300.0, "huge": 2000.0, "gargantuan": 10000.0}
func _add_corpse_items() -> void:
	if not _entries.has("item"):
		_entries["item"] = {}
	for mid: String in _entries.get("monster", {}):
		var m: Dictionary = _entries["monster"][mid]
		var nm: Dictionary = m.get("name", {"ko": mid, "en": mid})
		_entries["item"]["corpse_" + mid] = {"id": "corpse_" + mid, "category": "corpse", "monster": mid,
			"name": {"ko": "%s 시체" % str(nm.get("ko", mid)), "en": "%s Corpse" % str(nm.get("en", mid))},
			"weight_kg": float(m.get("weight_kg", CORPSE_SIZE_KG.get(str(m.get("size", "medium")), 70.0))),
			"value": 0, "icon_path": str(m.get("art", {}).get("image", "")), "source": "original"}
	# 몬스터가 아닌 생물(종족이 있는 사람 — 산적·NPC)의 시체: 크기별 일반 시체
	for sz: String in CORPSE_SIZE_KG:
		_entries["item"]["corpse_" + sz] = {"id": "corpse_" + sz, "category": "corpse", "monster": "",
			"name": {"ko": "시체(%s)" % {"tiny": "아주 작음", "small": "작은 체구", "medium": "보통 체구", "large": "큰 체구", "huge": "거대", "gargantuan": "초거대"}[sz],
				"en": "Corpse (%s)" % sz.capitalize()},
			"weight_kg": CORPSE_SIZE_KG[sz], "value": 0, "icon_path": "", "source": "original"}


## 항목 하나를 돌려준다. 없으면 빈 Dictionary.
func get_entry(kind: String, id: String) -> Dictionary:
	return _entries.get(kind, {}).get(id, {})


func has_entry(kind: String, id: String) -> bool:
	return _entries.get(kind, {}).has(id)


## 한 종류의 항목 전부(ID 정렬 순).
## 렉 줄이기 5차(2026-12-20): 정렬한 목록을 종류마다 기억한다(전에는 부를 때마다 정렬·복사 — 단축 막대·턴 시작이 수백 번 불렀다).
## 다시 읽기(reload)·종류 표 바꿔 끼우기·항목 수 변화(테스트가 _entries에 직접 넣고 빼기)면 새로 만든다. 돌려주는 배열은 복사본.
func entries(kind: String) -> Array:
	return _cached(kind)[1].duplicate()


## 한 종류의 ID 목록(정렬).
func ids(kind: String) -> Array:
	return _cached(kind)[0].duplicate()


## entries와 같지만 기억한 배열 그대로(복사 없음 — 읽기만 하는 뜨거운 길용, 고치면 안 된다). 같은 배열이면 내용도 그대로라 파생 기억의 열쇠로 쓴다.
func entries_ro(kind: String) -> Array:
	return _cached(kind)[1]


var _list_cache: Dictionary = {}  # kind → [ids, entries, 표, 항목 수]


func _cached(kind: String) -> Array:
	var src: Dictionary = _entries.get(kind, {})
	var hit: Array = _list_cache.get(kind, [])
	if not hit.is_empty() and is_same(hit[2], src) and int(hit[3]) == src.size():
		return hit
	var keys: Array = src.keys()
	keys.sort()
	var es: Array = []
	for id: String in keys:
		es.append(src[id])
	hit = [keys, es, src, src.size()]
	_list_cache[kind] = hit
	return hit

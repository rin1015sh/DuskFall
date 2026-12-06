extends "res://tests/test_case.gd"
## 화면 알림·기록 줄이기(2026-12-06, BG3식 UI): 새로 얻은 것만 획득 신호(파티 안 넘기기는 아님), 경험치 신호,
## 기록 한 줄 줄이기(주사위 계산 빼기), 알림 줄 합치기.

const Interact := preload("res://scripts/rules/interact.gd")
const Progression := preload("res://scripts/rules/progression.gd")
const LogFormat := preload("res://scenes/ui/log_format.gd")
const NotifyFeed := preload("res://scenes/ui/notify_feed.gd")

var _got: Array = []


func _on_gain(_c: Object, item: String, n: int) -> void:
	_got.append([item, n])


func _listen() -> void:
	_got.clear()
	if not EventBus.on_item_gained.is_connected(_on_gain):
		EventBus.on_item_gained.connect(_on_gain)


func _stop() -> void:
	if EventBus.on_item_gained.is_connected(_on_gain):
		EventBus.on_item_gained.disconnect(_on_gain)


func test_gain_signal_only_for_new_items() -> void:
	var w := make_world(["...", "..."])
	var g: Node = w["grid"]
	var a: Node = make_creature({"team": "party"})
	var b: Node = make_creature({"team": "party"})
	g.place(a, Vector2i(0, 0))
	g.place(b, Vector2i(2, 0))
	w["party"] = [a, b]
	g.place_object(Vector2i(1, 0), {"id": "box", "loot": {"rations": 2, "gold": 5}, "blocks_movement": true})
	_listen()
	Interact.take_loot(w, a, Vector2i(1, 0))
	assert_eq(_got.size(), 2, "상자에서 둘")
	assert_true(["gold", 5] in _got and ["rations", 2] in _got, str(_got))
	_got.clear()
	Interact.transfer(w, a, b, "rations", 1)
	Interact.give(w, "rations", 1, a)
	assert_eq(_got, [], "파티 안 넘기기·give는 알림 없음")
	Interact.gain(w, "gold", -3, a)
	assert_eq(_got, [], "잃는 것은 알림 없음")
	_stop()


func test_xp_signal() -> void:
	var w := make_world(["..."])
	var seen: Array = []
	var f := func(amount: int, why: String) -> void: seen.append([amount, why])
	EventBus.on_xp_gained.connect(f)
	Progression.award(w, 40, "전투")
	EventBus.on_xp_gained.disconnect(f)
	assert_eq(seen, [[40, "전투"]])


func test_log_compact() -> void:
	assert_eq(LogFormat.compact("전사 → 고블린 전사 장검: 14 + 3 = 17 vs AC 15 → 명중"), "전사 → 고블린 전사 장검: 명중")
	assert_eq(LogFormat.compact("고블린 전사 피해 8 (화염 8) → HP 0/10"), "고블린 전사 피해 8")
	assert_eq(LogFormat.compact("고블린 전사 피해 5 (화염 3, 관통 2) → HP 0/10"), "고블린 전사 피해 5")
	assert_eq(LogFormat.compact("고블린 전사 dex 내성: 1 + 2 = 3 vs DC 13 → 실패"), "고블린 전사 민첩 내성: 실패")
	assert_eq(LogFormat.compact("고블린 전사 사망: 몬스터는 0 HP에서 즉사"), "고블린 전사 사망")
	assert_eq(LogFormat.compact("경험치 +20 — 전투 (합계 20)"), "경험치 +20 — 전투")
	assert_eq(LogFormat.compact("위저드: Fire Bolt"), "위저드: " + UiText_name("fire_bolt"), "주문 이름은 지금 언어로")
	assert_eq(LogFormat.compact("저장했다"), "저장했다", "다른 글은 그대로")


func UiText_name(spell_id: String) -> String:
	return str(RulesDB.get_entry("spell", spell_id)["name"]["ko"])


func test_feed_merges_same_item() -> void:
	var feed: Control = own(NotifyFeed.new())
	tree.root.add_child(feed)
	feed.item("gold", 5)
	feed.item("gold", 3)
	var some := ""
	for id: String in RulesDB.ids("item"):
		if id != "gold":
			some = id
			break
	feed.item(some, 1)
	feed.item(some, 1)
	var t: Array = feed.texts()
	assert_eq(t.size(), 2, "같은 것은 한 줄로 합침: " + str(t))
	assert_true(str(t[0]).begins_with("+8 "), "금화는 더해서 +8: " + str(t[0]))
	assert_true(str(t[1]).ends_with("×2"), "아이템 ×2: " + str(t[1]))
	for i in 8:
		feed.push("k%d" % i, "글 %d" % i)
	assert_eq(feed.texts().size(), NotifyFeed.MAX_ROWS, "최대 줄 수")
	feed.error("너무 무겁다")
	assert_eq(feed.error_label.text, "너무 무겁다")
	tree.root.remove_child(feed)

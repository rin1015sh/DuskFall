extends "res://tests/test_case.gd"
## 전투 표시가 서로 덮지 않는다(2027-01-02, 시각 리워크 M7): 체력 막대 비켜 쌓기 · 큰 알림 미루기.

const ActorView := preload("res://scenes/battle/actor_view.gd")
const NotifyFeed := preload("res://scenes/ui/notify_feed.gd")


func test_bars_of_four_do_not_overlap() -> void:
	var sz := Vector2(46, 6)
	var tops := [Vector2(100, 200), Vector2(120, 201), Vector2(104, 196), Vector2(132, 197)]
	var ups: Array = ActorView.Hud.stack(tops, sz, 2.0)
	assert_eq(ups[0], 0.0, "맨 앞 사람의 막대는 제자리")
	for i in 4:
		for j in i:
			var a := Rect2(tops[i] - Vector2(0, ups[i]), sz)
			var b := Rect2(tops[j] - Vector2(0, ups[j]), sz)
			assert_false(a.intersects(b), "막대 %d·%d 겹치지 않음" % [i, j])
	assert_eq(ActorView.Hud.stack([Vector2(0, 0), Vector2(200, 0)], sz, 2.0), [0.0, 0.0], "멀면 그대로")


func test_big_notice_waits_for_combat_intro() -> void:
	var n := NotifyFeed.new()
	Engine.get_main_loop().root.add_child(n)
	n.wait_big(0.2)
	n.big("wave", "증원", 0)
	assert_eq(n.big_texts(), [], "전투 시작 연출 동안은 미룬다")
	for i in 3:
		n._process(0.1)
	assert_eq(n.big_texts(), ["증원"], "연출이 지나면 뜬다")
	n.wait_big(0.2)
	assert_eq(n.big_texts(), [], "이미 뜬 글도 거두어 우선권 카드와 겹치지 않게")
	for i in 3:
		n._process(0.1)
	assert_eq(n.big_texts(), ["증원"], "거둔 글은 뒤에 다시 뜬다")
	n.blocked = func() -> bool: return true
	n._process(0.1)
	assert_false(n.feed.visible or n.big_box.visible, "큰 창이 열린 동안은 감춘다")
	n.free()

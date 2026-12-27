extends RefCounted
## 팔아 버린 하루(2026-12-27, 룰북 5단계): 하루를 통째로 팔면 시간만 간다 — 잠이 아니다.
##   진행 중이던 주문·상태는 긴 휴식 때처럼 끝나고 상인 진열·내기 놀이도 하루가 지나지만, HP·슬롯·보급품은 그대로다.
##   깃발은 대화가 세우고, 화면은 pending_ui {"lost_day"}(scenes/ui/lost_day_view.gd)가 맡는다. 눈을 뜨는 자리는 데이터 wake.

const Rest := preload("res://scripts/rules/rest.gd")
const WAKE := {"lent_market": Vector2i(34, 44)}


static func pass_day(world: Dictionary) -> void:
	Rest.pass_time(world, -1)
	for f: String in world.get("flags", {}).keys():
		if f.begins_with("wait_"):
			world["flags"].erase(f)
	load("res://scripts/rules/shop.gd").restock(world)
	load("res://scripts/rules/table_games.gd").new_day(world)
	Dice.log_text("하루가 지났다(판 하루 — 쉬지 못했다)")


static func wake(world: Dictionary) -> void:
	var at: Variant = WAKE.get(str(world.get("map_id", "")))
	if at != null and world.get("explore") != null:
		load("res://scripts/rules/map_reveal.gd").teleport(world, at)

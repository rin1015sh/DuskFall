extends "res://tests/test_case.gd"
## 배움 카드 창: 창이 아직 안 만들어졌어도(일지는 처음 열 때) 뜨고, 다른 창·대화가 있으면 기다린다. 화면을 덮고 게임을 멈춘다.

const Card := preload("res://scenes/ui/tutor_card.gd")
const Tutor := preload("res://scripts/rules/tutor.gd")


class Fake extends Node:
	var world := {}
	var dlg: RefCounted = null
	var cut := {"playing": false}
	var dialog_ui := {"pages": {"letter": null}}
	var examine_win: Control
	var loot_win: Control
	var save_win: Control
	var shop_panel: Control
	var map_win: Control
	var journal: Control
	var spellbook: Control
	var sheet: Control


func _card() -> Array:
	var b: Dictionary = preload("res://scripts/rules/world_builder.gd").build("tithe_cells", {"solo": true})
	for n: Node in b["nodes"]:
		own(n)
	var f := Fake.new()
	own(f)
	f.world = b["world"]
	f.world["flags"] = {}
	Tutor.begin(f.world, true)
	var c: Control = Card.new()
	c.scene = f
	Engine.get_main_loop().root.add_child(c)
	return [c, f]


func test_card_opens_before_the_journal_window_exists() -> void:
	var r := _card()
	r[0]._process(1.0)
	assert_eq(str(r[0].now.get("id", "")), "move")
	r[0].close()
	r[0]._process(1.0)
	assert_eq(str(r[0].now.get("id", "")), "check", "한 장씩")
	r[0].free()


func test_card_steps_aside_for_windows() -> void:
	var r := _card()
	r[1].journal = Control.new()
	own(r[1].journal)
	r[0]._process(1.0)
	assert_true(r[0].box == null, "일지를 보는 동안은 뜨지 않는다")
	r[1].journal.visible = false
	r[0]._process(1.0)
	assert_true(r[0].box != null)
	r[0].free()


func test_card_covers_the_screen_and_holds_the_game() -> void:
	var r := _card()
	r[0].size = Vector2(1280, 720)
	r[0]._process(1.0)
	var tree: SceneTree = Engine.get_main_loop()
	assert_true(tree.paused, "읽는 동안 뒤가 멈춘다")
	assert_eq(r[0].art.size.x, 1280.0)
	assert_eq(r[0].art.size.y + r[0].foot.size.y, 720.0, "위 그림 + 아래 글이 화면을 채운다")
	assert_true(r[0].art.size.y > 420.0, "그림이 절반보다 크다")
	assert_eq(r[0].box.find_children("*", "Button", true, false).size(), 1, "단추는 확인 하나")
	r[0].size = Vector2(1280, 960)
	r[0]._layout()
	assert_true(r[0].art.size.x / r[0].art.size.y > 2.1, "세로로 긴 화면에서도 그림 좌우가 많이 잘리지 않는다")
	r[0].close()
	assert_false(tree.paused)
	r[0]._process(1.0)
	r[0].free()
	assert_false(tree.paused, "맵을 떠나며 없어져도 멈춘 채 남지 않는다")


func _key(k: Key, pressed: bool, echo := false) -> InputEventKey:
	var e := InputEventKey.new()
	e.physical_keycode = k
	e.pressed = pressed
	e.echo = echo
	return e


func test_space_confirms_once() -> void:
	var r := _card()
	r[0]._process(1.0)
	r[0]._input(_key(KEY_W, true))
	assert_true(r[0].box != null, "다른 키로는 닫히지 않는다")
	r[0]._input(_key(KEY_SPACE, true))
	assert_true(r[0].box == null)
	assert_eq(r[0]._held, KEY_SPACE, "누른 채 되풀이되는 Space가 턴 종료로 새지 않는다")
	r[0]._input(_key(KEY_SPACE, false))
	assert_eq(r[0]._held, KEY_NONE)
	r[0].free()


func test_every_card_has_a_picture() -> void:
	for t: Dictionary in Tutor.all():
		assert_true(ResourceLoader.exists(Card.ART % str(t["id"])), "%s 그림(tools/art/tutor_art.py)" % t["id"])

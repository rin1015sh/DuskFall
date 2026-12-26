extends "res://tests/test_case.gd"
## 배움 카드 창: 창이 아직 안 만들어졌어도(일지는 처음 열 때) 뜨고, 다른 창·대화가 있으면 비킨다.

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
	assert_true(r[0].box.visible)
	r[1].journal.visible = true
	r[0]._process(1.0)
	assert_false(r[0].box.visible, "떠 있던 것은 숨는다")
	r[0].free()

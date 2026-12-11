extends "res://tests/test_case.gd"
## 화면 흐름(검토 2026-12-06 P1): 패배 화면·전환 페이드·눌림/못 씀 버튼 모양·못 쓰는 칸 흔들기.

const S := preload("res://scenes/ui/ui_style.gd")


func test_defeat_screen_load_button() -> void:
	var w: Control = own(load("res://scenes/ui/defeat_screen.gd").new())
	tree.root.add_child(w)
	w.open(false)
	assert_true(w.visible, "패배 화면 열림")
	assert_true(w.load_btn.disabled, "저장이 없으면 불러오기 꺼짐")
	w.open(true)
	assert_true(not w.load_btn.disabled, "저장이 있으면 켜짐")
	var got: Array = []
	w.restart_pressed.connect(func() -> void: got.append("restart"))
	w.restart_btn.pressed.emit()
	assert_eq(got, ["restart"])
	tree.root.remove_child(w)


func test_screen_fade_blocks_while_covered() -> void:
	var f: CanvasLayer = own(load("res://scenes/ui/screen_fade.gd").new())
	tree.root.add_child(f)
	assert_true(not f.is_busy(), "처음엔 안 덮음")
	f.cover_now()
	assert_true(f.is_busy(), "덮는 동안 입력 막음")
	tree.root.remove_child(f)


func test_button_styles_differ() -> void:
	var p := S.pill_pressed()
	assert_true(p.content_margin_top > p.content_margin_bottom, "눌림 = 글자 1px 내려감")
	assert_true(p.bg_color.v < S.pill(true).bg_color.v, "눌림 = 더 어둡게")
	var th := S.theme()
	assert_true(th.get_stylebox("pressed", "Button") != th.get_stylebox("hover", "Button"), "눌림과 hover가 다른 상자")
	assert_true(S.slot_off().border_color.a < 0.5, "못 쓰는 칸 = 테두리 없음")


func test_hotbar_shake_unknown_key_is_safe() -> void:
	var hb: Control = own(load("res://scenes/ui/hotbar.gd").new())
	hb.shake("nope")  # 없는 칸이면 아무 일 없음
	assert_true(true)


## 검토 P2-9: 구르는 주사위는 누르면 바로 결과(뒤 쉼도 건너뜀)
func test_dice_roll_skip() -> void:
	var d: Control = own(load("res://scenes/ui/dice_roll.gd").new())
	tree.root.add_child(d)
	var got: Array = []
	d.finished.connect(func() -> void: got.append(1))
	d.roll(17, true)
	assert_true(not d.is_done(), "구르는 중")
	d.skip()
	assert_true(d.is_done() and d.skipped, "건너뛰면 바로 멈춤")
	assert_eq(got, [1], "finished 한 번")
	tree.root.remove_child(d)


## 검토 P2-8: 고른 행동이 쓸 자원 표시·주문 슬롯 깜박임
func test_resource_blink_flags() -> void:
	var HB := load("res://scenes/ui/hotbar.gd")
	var rm: Control = own(HB.ResourceMarks.new())
	tree.root.add_child(rm)
	rm.set_blink(1)
	assert_eq(rm.blink, 1, "보너스 행동 깜박임")
	assert_true(rm.is_processing(), "깜박이는 동안만 다시 그림")
	rm.set_blink(-1)
	assert_true(not rm.is_processing(), "고름을 풀면 멈춤")
	var sp: Control = own(HB.SpellSlotPips.new())
	tree.root.add_child(sp)
	sp.set_blink(2)
	assert_eq(sp.blink_level, 2)
	tree.root.remove_child(rm)
	tree.root.remove_child(sp)


## 검토 P2-10: 보스 = 데이터 xp_category boss·miniboss, 보스 막대는 죽으면 숨음
func test_boss_detection_and_bar() -> void:
	var Vfx := load("res://scenes/battle/vfx.gd")
	var b: Node = own(Node.new())
	assert_true(not Vfx.is_boss(b), "몬스터 데이터 없으면 보스 아님")
	b.set_meta("monster", {"xp_category": "miniboss"})
	assert_true(Vfx.is_boss(b), "miniboss도 보스")
	b.set_meta("monster", {"xp_category": "combatant"})
	assert_true(not Vfx.is_boss(b))
	var bar: Control = own(load("res://scenes/ui/boss_bar.gd").new())
	tree.root.add_child(bar)
	assert_true(not bar.visible, "처음엔 숨김")
	bar.show_boss(null)
	assert_true(not bar.visible)
	tree.root.remove_child(bar)


## 검토 P2-11: 죽은 적은 0.6초 뒤 그늘색(반투명 푸른 보라)으로 가라앉는다
func test_dead_color_sinks() -> void:
	var av: Node3D = own(load("res://scenes/battle/actor_view.gd").new())
	av._dead_t = 0.0
	var c0: Color = av._dead_col()
	av._dead_t = 5.0
	var c1: Color = av._dead_col()
	assert_true(c0.a > 0.99, "막 죽었을 땐 불투명")
	assert_true(c1.a < 0.6 and c1.b > c1.r, "가라앉으면 반투명 푸른 보라")


## 검토 P2-12: 등급·피해 종류·학파 색은 ui_style 한 표
func test_color_tables_single_source() -> void:
	assert_eq(load("res://scenes/ui/item_card.gd").RARITY_COLOR, S.RARITY_COL)
	assert_eq(load("res://scenes/battle/vfx.gd").DMG_COL, S.DAMAGE_COL)
	var AI := load("res://scenes/ui/action_icons.gd")
	assert_eq(AI.FAM["fire"], S.DAMAGE_COL["fire"])
	assert_eq(AI.FAM["illusion"], S.SCHOOL_COL["illusion"])
	assert_eq(S.rarity_deep("common"), S.BRONZE_DARK)
	assert_true(S.rarity_deep("rare").v < S.RARITY_COL["rare"].v, "짙은 등급 색은 더 어둡게")


## 감사 P1 올려 쓰기: 슬롯 레벨을 누르면(SpellSlotPips.level_pressed) 고른 주문에 그 레벨이 걸리고 그 슬롯이 깜박인다.
func test_hotbar_slot_pick() -> void:
	var Builder := preload("res://scripts/rules/character_builder.gd")
	var wiz: Node = own(Builder.build(Builder.default_spec("wizard", 5))["creature"])
	wiz.reset_turn()
	var w := make_world(["....."])
	w["grid"].place(wiz, Vector2i(0, 0))
	var hb: Control = own(load("res://scenes/ui/hotbar.gd").new())
	tree.root.add_child(hb)
	hb.selected_key = "spell:magic_missile"
	hb.show_for(w, wiz, false)
	var sp: Control = hb.slots_label
	var got: Array = []
	sp.level_pressed.connect(func(lv: int) -> void: got.append(lv))
	var x := 0.0
	for gr: Array in sp.groups:
		if int(gr[0]) == 3:
			break
		x += sp.NUM_W + int(gr[2]) * (sp.BOX + sp.GAP) + sp.GROUP_GAP
	var ev := InputEventMouseButton.new()
	ev.button_index = MOUSE_BUTTON_LEFT
	ev.pressed = true
	ev.position = Vector2(x + 5, 10)
	sp._gui_input(ev)
	assert_eq(got[0] if got.size() > 0 else -1, 3, "누른 칸의 레벨")
	assert_eq(wiz.get_meta("slot_pick", {}), {"spell": "magic_missile", "level": 3})
	assert_eq(sp.blink_level, 3, "쓸 슬롯이 3레벨로 깜박인다")
	hb._pick_slot(1)
	assert_false(wiz.has_meta("slot_pick"), "주문 레벨을 누르면 되돌림")
	tree.root.remove_child(hb)

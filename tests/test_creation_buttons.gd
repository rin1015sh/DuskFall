extends "res://tests/test_case.gd"
## 캐릭터 생성 외형 단계의 단추(2026-12-24): 카드·색 단추를 누르면 그 항목이 바뀐다(색 단추는 인자 차례가 뒤집혀 안 먹던 적이 있다).

const Appearance := preload("res://scripts/rules/appearance.gd")


func test_every_appearance_button_changes_its_key() -> void:
	var cc: Control = load("res://scenes/ui/character_creation.tscn").instantiate()
	(Engine.get_main_loop() as SceneTree).root.add_child(cc)
	cc.model.set_species("tiefling")
	cc._goto("appearance")
	for tab: String in ["body", "skin", "hair_style", "hair_color", "eye_style", "eye_color", "beard", "horn_color"]:
		cc.app_tab = tab
		cc._refresh()
		var grids: Array = cc._panel_body.get_children().filter(func(n: Node) -> bool: return n is GridContainer and not n.is_queued_for_deletion())
		assert_eq(grids.size(), 1, tab)
		var seen := {}
		var n: int = grids[0].get_child_count()
		for k in n:
			var now: Array = cc._panel_body.get_children().filter(func(q: Node) -> bool: return q is GridContainer and not q.is_queued_for_deletion())
			var b: Button = now[0].get_child(k)
			assert_true(b.has_meta("pick_only"), "%s %d 살펴보기 중에도 눌린다" % [tab, k])
			b.pressed.emit()
			seen[str(cc.model.appearance()[tab])] = true
		assert_eq(seen.size(), n, "%s 단추 %d개가 저마다 다른 값" % [tab, n])
	cc.free()


## 게임 화면 초상은 얼굴 한가운데가 칸 가운데에 온다(사람 — 뾰족 모자는 조금 넓게)
func test_framed_portrait_centers_the_face() -> void:
	var P: GDScript = load("res://scenes/ui/pixel_portrait.gd")
	var Cut: GDScript = load("res://scripts/rules/cutout.gd")
	for sp: String in ["human", "dwarf", "half_orc", "tiefling"]:
		for cls: String in ["fighter", "bard", "rogue"]:
			var lk: Dictionary = Cut.look_for(sp, Appearance.defaults(sp, "", "body_m"), cls)
			var r: Rect2 = P.frame_rect(lk, 0, Vector2(66, 80))
			var c: Vector2 = P.Ink.face_center(lk, 0)
			assert_true((r.get_center() - c).abs().x <= 4.0 and (r.get_center() - c).abs().y <= 6.0, "%s %s %s %s" % [sp, cls, r, c])
			assert_true(Rect2(0, 0, P.W, P.H).encloses(r), "그림 밖으로 나가지 않는다")

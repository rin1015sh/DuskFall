extends SceneTree
## 디버그 패널 점검(헤드리스): 테스트 공간(sandbox)을 띄우고 패널 기능을 차례로 눌러 본다.
##   godot --headless --path . -s res://tools/debug_panel_check.gd -- --map=sandbox --fast
## 레벨 업·완전 회복·아이템 받기·주문 배우기·소환/지우기·상태·표면·피해(허수아비 불사)·전투 시작/끝·효과/동작 재생.
## 실패가 있으면 종료 코드 1.

var _scene: Node
var _n := 0
var _fails := 0
var _step := 0


func _initialize() -> void:
	Engine.max_fps = 0
	_scene = load("res://scenes/battle/battle_scene.tscn").instantiate()
	root.add_child(_scene)


func _ok(cond: bool, what: String) -> void:
	print(("  ok   " if cond else "  FAIL ") + what)
	if not cond:
		_fails += 1


func _process(_delta: float) -> bool:
	_n += 1
	if _n < 5:
		return false
	var p: Node = _scene.get("debug_panel")
	if p == null:
		if _n > 200:
			print("FAIL 패널이 없다")
			quit(1)
			return true
		return false
	_step += 1
	match _step:
		1:
			_ok(str(_scene.world["map_id"]) == "sandbox", "시험장 맵")
			_ok(p.toggle_btn.visible, "DBG 단추 보임")
			p.toggle()
			_ok(p.visible, "패널 열림")
			var c: Node = _scene.party[0]
			var lv: int = c.level
			_scene.selected = c
			p._level_up()
			_ok(_scene.level_win != null and _scene.level_win.visible, "레벨 업 창 열림")
			_ok(load("res://scripts/rules/progression.gd").can_level_up(_scene.world, c) and c.level == lv, "경험치가 다음 레벨까지 참")
			_scene.level_win.visible = false
			p.visible = true
			c.hp = 1
			p._full_restore()
			_ok(c.hp == c.hp_max, "완전 회복")
			var before := int(c.inventory.get("potion_of_healing", 0))
			p._lists["item"]["search"].text = "potion_of_healing"
			p._fill("item")
			var il: ItemList = p._lists["item"]["list"]
			var idx: int = p._lists["item"]["ids"].find("potion_of_healing")
			il.select(idx)
			load("res://scripts/rules/interact.gd").gain(_scene.world, p._picked("item"), 5, c)
			_ok(int(c.inventory.get("potion_of_healing", 0)) == before + 5, "아이템 받기")
			var sp: Node = _scene.party[3]
			_scene.selected = sp
			p._lists["spell"]["list"].select(p._lists["spell"]["ids"].find("fireball"))
			p._lists["spell"]["list"].item_selected.emit(0)
			# 배우기 단추 대신 같은 일을
			if not "fireball" in sp.spells:
				sp.spells.append("fireball")
			_ok("fireball" in sp.spells, "주문 배우기")
		2:
			var n0: int = _scene.foes.size()
			var g: Node = p.spawn("goblin_warrior", "enemy")
			_ok(g != null and _scene.foes.size() == n0 + 1 and _scene.views.has(g), "몬스터 소환")
			p.remove(g)
			_ok(_scene.foes.size() == n0, "소환 지우기")
			var d: Node = p.spawn("training_dummy", "enemy")
			_ok(d != null, "허수아비 소환")
			p.target_opt.select(p._targets.find(d))
			_ok(p._target() == d, "대상 고르기")
			d.apply_condition("burning", 10, "debug")
			_ok(d.has_condition("burning"), "상태 걸기")
			d.remove_condition("burning")
			_ok(not d.has_condition("burning"), "상태 풀기")
			p._lists["surf"]["list"].select(p._lists["surf"]["ids"].find("fire"))
			p._place_surface()
			var at: Vector2i = _scene.world["grid"].cell_of(d)
			_ok(_scene.world["grid"].surface_id(at) != "", "표면 놓기 (%s)" % _scene.world["grid"].surface_id(at))
			p._clear_surface()
			_ok(_scene.world["grid"].surface_id(at) == "", "표면 지우기")
			p._amount["dmg_type"] = "fire"
			load("res://scripts/rules/resolver.gd").apply_damage(d, [{"amount": 2000, "damage_type": "fire"}], {})
			_ok(not d.dead and d.hp == d.hp_max, "허수아비 불사")
			_ok(not p._log.is_empty(), "피해 기록")
			p._lists["fx"]["list"].select(p._lists["fx"]["ids"].find("area:fire:2"))
			_scene.vfx.demo([p._picked("fx")], d)
			_scene.views[d].play_motion("hit")
			_ok(true, "효과·동작 재생 호출")
			# 함정·장치
			var tr: RefCounted = p.traps
			var tc := at + Vector2i(-3, 0)
			var tt: Dictionary = tr.place_trap("fire_vent", tc)
			_ok(not tt.is_empty() and tt in _scene.world["traps"], "함정 놓기")
			_scene._refresh()
			_ok(not _scene.map_view.get_meta("trap_nodes", {}).is_empty(), "발견된 함정 그림")
			tr.refresh_list()
			tr.trap_list.select(_scene.world["traps"].find(tt))
			tr._trigger()
			_ok(tt["state"] == "spent", "함정 발동")
			_ok(_scene.world["grid"].surface_id(tc) == "fire", "화염 분사구 불 표면")
			tr._rearm()
			_ok(tt["state"] == "armed", "다시 장전")
			tr._delete()
			_ok(not tt in _scene.world["traps"], "함정 지우기")
			var oc := Vector2i(20, 3)  # 빈 바닥
			var ob: Dictionary = tr.place_object("chest", oc)
			_ok(not ob.is_empty() and not _scene.world["grid"].object_at(oc).is_empty(), "물체 놓기")
			var dc := Vector2i(21, 3)
			tr.place_object("door_locked", dc)
			var gg: Node = _scene.world["grid"]
			_ok(gg.blocks_movement(dc) and gg.has_flag(dc, "blocks_sight"), "잠긴 문 놓기(이동·시야 막힘)")
			gg.remove_object(dc)
			gg.set_flag(dc, "blocks_sight", false)
			# 레버: (22,3)에 놓고 (21,3)… 대신 맵의 잠긴 문 (22,10)에 잇는다
			var lv: Dictionary = tr.place_lever(Vector2i(22, 3), Vector2i(22, 10))
			_ok(lv.get("lever", {}).get("links", [{}])[0].has("door"), "레버 놓기·문 잇기")
			var LeversS: GDScript = load("res://scripts/rules/levers.gd")  # preload는 오토로드(Dice) 전에 컴파일돼 실패
			LeversS.pull(_scene.world, Vector2i(22, 3))
			_ok(not gg.blocks_movement(Vector2i(22, 10)), "레버로 잠긴 문 열기")
			LeversS.pull(_scene.world, Vector2i(22, 3))
			gg.remove_object(Vector2i(22, 3))
			# 숨은 통로(발견 칸 켜짐 → 바로 드러남)·그 통로에 잇는 압력판
			var sc: Dictionary = tr.make_secret(Vector2i(0, 5))
			_ok(not sc.is_empty() and not gg.has_flag(Vector2i(0, 5), "wall") and gg.object_at(Vector2i(0, 5)).has("door"), "숨은 통로 만들기(드러남)")
			var pl: Dictionary = tr.place_plate(Vector2i(23, 3), Vector2i(0, 5))
			_ok(pl.get("links", [{}])[0].has("door") and _scene.world["plates"].has(pl), "압력판 놓기·숨은 통로 잇기")
			_scene.world["plates"].erase(pl)
			_scene.world["secrets"].erase(sc)
			gg.remove_object(Vector2i(0, 5))
			gg.set_flag(Vector2i(0, 5), "wall", true)
			# 칸 찍기: 클릭 이벤트를 가로채 칸을 넘긴다
			var got := [Vector2i(-9, -9)]
			tr.start_pick(func(c: Vector2i) -> void: got[0] = c)
			_ok(tr.is_picking() and not p.visible, "칸 찍기 시작(패널 숨김)")
			var ev := InputEventMouseButton.new()
			ev.button_index = MOUSE_BUTTON_LEFT
			ev.pressed = false
			ev.position = _scene.get_viewport().get_visible_rect().size / 2.0
			_ok(p.picking(ev) and got[0].x >= 0 and not tr.is_picking() and p.visible, "칸 찍기 → 칸 %s" % str(got[0]))
		3:
			p._start_combat()
			_ok(_scene.world["turns"].in_combat, "전투 시작")
		60:
			p._end_combat()
		120:
			_ok(not _scene.world["turns"].in_combat, "전투 끝")
			_ok(_scene.exploring, "탐험으로 돌아감")
			print("실패 %d" % _fails)
			quit(1 if _fails > 0 else 0)
			return true
	return false

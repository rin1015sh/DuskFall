extends RefCounted
## 디버그 패널 '함정·장치' 탭(2026-12-14 사용자 요청): 시험용 함정·물체를 맵에 놓고 발동·장전·지우기.
##   놓기 = 단추를 누르고 맵에서 칸을 누름(패널이 잠깐 숨는다, Esc 취소 — battle_scene._unhandled_input이 debug_panel.picking으로 넘김).
##   함정은 world["traps"](Interact가 그대로 다룸 — 지각·발동·해제·던져서 터뜨리기), 물체는 GridWorld.place_object(부수기·자물쇠·전리품).
##   아래 수치는 시험용 견본이다(맵 데이터의 함정과 같은 형식 — 실제 맵 함정은 맵 JSON traps에 따로 적는다).

const Doors := preload("res://scripts/rules/doors.gd")
const Levers := preload("res://scripts/rules/levers.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Interact := preload("res://scripts/rules/interact.gd")

## 함정 견본: 맵 JSON traps 항목과 같은 키(+ 이름). art·art_spent = 키트 그림(assets/dungeon_kit — 도트판 pixel_kit)
const TRAPS := [
	{"id": "dart_plate", "name": {"ko": "화살 발판", "en": "Dart Plate"}, "dc_find": 13, "dc_disarm": 13, "save": {"ability": "dex", "dc": 13},
		"half_on_save": true, "radius": 0, "art": "pressure_plate.up", "art_spent": "pressure_plate.pressed",
		"effects": [{"type": "damage", "dice": "2d4", "damage_type": "piercing"}]},
	{"id": "spike_plate", "name": {"ko": "가시 발판", "en": "Spike Plate"}, "dc_find": 13, "dc_disarm": 13, "save": {"ability": "dex", "dc": 13},
		"half_on_save": true, "radius": 0, "art": "spike_plate.idle", "art_spent": "spike_trap.extended",
		"effects": [{"type": "damage", "dice": "2d6", "damage_type": "piercing"}]},
	{"id": "rockfall", "name": {"ko": "낙석 (반지름 1)", "en": "Rockfall (r1)"}, "dc_find": 15, "dc_disarm": 15, "save": {"ability": "dex", "dc": 13},
		"half_on_save": true, "radius": 1, "art": "pressure_plate.rune", "art_spent": "pressure_plate.rune_pressed",
		"effects": [{"type": "damage", "dice": "2d10", "damage_type": "bludgeoning"}]},
	{"id": "fire_vent", "name": {"ko": "화염 분사구 (반지름 1, 불 표면)", "en": "Fire Vent (r1, fire)"}, "dc_find": 14, "dc_disarm": 14,
		"save": {"ability": "dex", "dc": 14}, "half_on_save": true, "radius": 1, "art": "flame_nozzle.idle", "art_spent": "flame_nozzle.scorched",
		"effects": [{"type": "damage", "dice": "3d6", "damage_type": "fire"}, {"type": "create_surface", "id": "fire"}]},
	{"id": "gas_grate", "name": {"ko": "독가스 창살 (반지름 1, 중독)", "en": "Gas Grate (r1, poison)"}, "dc_find": 13, "dc_disarm": 13,
		"save": {"ability": "con", "dc": 13}, "half_on_save": true, "radius": 1, "art": "gas_grate.idle", "art_spent": "gas_grate.stained",
		"effects": [{"type": "damage", "dice": "2d6", "damage_type": "poison"}, {"type": "apply_condition", "id": "poisoned", "turns": 3}]},
	{"id": "sleep_rune", "name": {"ko": "잠의 룬 (반지름 1, 잠듦)", "en": "Sleep Rune (r1, asleep)"}, "dc_find": 15, "dc_disarm": 15,
		"save": {"ability": "wis", "dc": 13}, "half_on_save": false, "radius": 1, "art": "rune_trap.armed", "art_spent": "rune_trap.spent",
		"effects": [{"type": "apply_condition", "id": "asleep", "turns": 2}]},
	{"id": "tripwire", "name": {"ko": "덫줄 (넘어짐)", "en": "Tripwire (prone)"}, "dc_find": 12, "dc_disarm": 10, "save": {"ability": "dex", "dc": 12},
		"half_on_save": false, "radius": 0, "art": "tripwire.set", "art_spent": "tripwire.tripped",
		"effects": [{"type": "apply_condition", "id": "prone", "turns": 1}]},
	{"id": "grease_button", "name": {"ko": "기름 단추 (반지름 1, 기름 표면)", "en": "Grease Button (r1, grease)"}, "dc_find": 12, "dc_disarm": 12,
		"half_on_save": false, "radius": 1, "art": "floor_button.idle", "art_spent": "floor_button.pressed",
		"effects": [{"type": "create_surface", "id": "grease"}]},
]

## 물체 견본: 맵 JSON objects 항목과 같은 키
const OBJECTS := [
	{"id": "oil_barrel", "name": {"ko": "기름통 (부수면 기름 반지름 1)", "en": "Oil Barrel"}, "material": "wood", "hp": 4, "ac": 15, "weight_kg": 60,
		"contents": {"surface": "oil", "radius": 1}, "art": "barrel.intact"},
	{"id": "chest", "name": {"ko": "잠긴 상자 (DC 15, 물약·금화)", "en": "Locked Chest (DC 15)"}, "material": "wood", "hp": 12, "ac": 15,
		"blocks_movement": true, "art": "chest.locked", "art_open": "chest.open", "lock": {"dc": 15, "key": "", "locked": true},
		"loot": {"potion_of_healing": 2, "gold": 30}},
	{"id": "chest_hard", "name": {"ko": "단단한 잠긴 상자 (DC 25)", "en": "Locked Chest (DC 25)"}, "material": "metal", "hp": 30, "ac": 19,
		"blocks_movement": true, "art": "chest.locked", "art_open": "chest.open", "lock": {"dc": 25, "key": "", "locked": true},
		"loot": {"gold": 100}},
	{"id": "door_wood", "name": {"ko": "나무 문 (닫힘)", "en": "Wooden Door"}, "material": "wood", "hp": 18, "ac": 15,
		"door": {"open": false, "art_closed": "doorway.wood", "art_open": "doorway.open"}},
	{"id": "door_locked", "name": {"ko": "잠긴 문 (DC 15)", "en": "Locked Door (DC 15)"}, "material": "wood", "hp": 18, "ac": 15,
		"lock": {"dc": 15, "key": "", "locked": true},
		"door": {"open": false, "art_closed": "locked_door.wood_unlocked", "art_open": "locked_door.open", "art_locked": "locked_door.wood_chained"}},
	{"id": "door_iron", "name": {"ko": "쇠 문 (잠김 DC 20)", "en": "Iron Door (DC 20)"}, "material": "metal", "hp": 40, "ac": 19,
		"lock": {"dc": 20, "key": "", "locked": true},
		"door": {"open": false, "art_closed": "locked_door.iron_unbarred", "art_open": "locked_door.open", "art_locked": "locked_door.iron_barred"}},
	{"id": "crate", "name": {"ko": "나무 상자 (전리품)", "en": "Crate"}, "material": "wood", "hp": 6, "ac": 15, "blocks_movement": true,
		"art": "crate.intact", "loot": {"potion_of_healing": 1}},
]

const TXT := {
	"t_trap": {"ko": "함정·장치", "en": "Traps"},
	"hint": {"ko": "단추를 누른 뒤 맵에서 칸을 누르면 놓인다(Esc 취소). 함정 수치는 시험용 견본.", "en": "Press a button, then tap a cell (Esc cancels). Trap numbers are test samples."},
	"found": {"ko": "발견된 상태로 놓기 (끄면 지각 판정으로 찾아야 함)", "en": "Place as found (off = must be perceived)"},
	"put_trap": {"ko": "함정 놓기 → 칸 누르기", "en": "Place trap → tap cell"},
	"put_obj": {"ko": "물체 놓기 → 칸 누르기", "en": "Place object → tap cell"},
	"pick": {"ko": "놓을 칸을 누르세요 (Esc 취소)", "en": "Tap a cell to place (Esc cancels)"},
	"placed": {"ko": "칸 %d,%d에 놓음: %s", "en": "Placed at %d,%d: %s"},
	"bad_cell": {"ko": "놓을 수 없는 칸", "en": "Can't place there"},
	"list": {"ko": "맵의 함정", "en": "Traps on map"},
	"trigger": {"ko": "발동 (대상이 일으킴)", "en": "Trigger (by target)"},
	"rearm": {"ko": "다시 장전", "en": "Re-arm"},
	"del": {"ko": "지우기", "en": "Delete"},
	"del_all": {"ko": "함정 모두 지우기", "en": "Delete all traps"},
	"reveal": {"ko": "모두 발견 처리", "en": "Reveal all"},
	"st_armed": {"ko": "장전", "en": "armed"},
	"st_spent": {"ko": "발동함", "en": "spent"},
	"st_disarmed": {"ko": "해제됨", "en": "disarmed"},
	"hidden": {"ko": "숨김", "en": "hidden"},
	"put_lever": {"ko": "레버 놓기 → 레버 칸 → 연결할 문·함정 칸", "en": "Place lever → lever cell → door/trap cell"},
	"pick_link": {"ko": "레버가 움직일 문·함정 칸을 누르세요 (빈 칸 = 세계 플래그)", "en": "Tap the door/trap cell to link (empty = world flag)"},
	"linked": {"ko": "레버 %d,%d → %s", "en": "Lever %d,%d → %s"},
	"put_plate": {"ko": "압력판 놓기 → 판 칸 → 연결할 문·함정 칸 (발견 끄면 숨김 DC 13)", "en": "Place pressure plate → plate cell → door/trap cell (hidden DC 13 if not found)"},
	"pick_plate_link": {"ko": "압력판이 움직일 문·함정·숨은 통로 칸을 누르세요 (빈 칸 = 세계 플래그)", "en": "Tap the door/trap/secret cell to link (empty = world flag)"},
	"plate_linked": {"ko": "압력판 %d,%d → %s (올라가 있는 동안)", "en": "Plate %d,%d → %s (while held)"},
	"put_secret": {"ko": "숨은 통로 만들기 → 벽 칸 (발견 끄면 숨김 DC 12)", "en": "Make secret passage → wall cell (hidden DC 12 if not found)"},
	"secret_made": {"ko": "숨은 통로 %d,%d%s", "en": "Secret passage %d,%d%s"},
	"need_wall": {"ko": "벽 칸을 고르세요", "en": "Pick a wall cell"},
}

var p: Node  # debug_panel
var found_box: CheckBox
var trap_list: ItemList
var _pick_cb := Callable()
var _n := 0


static func tx(key: String) -> String:
	var e: Dictionary = TXT.get(key, {})
	return str(e.get(UiText.lang, e.get("ko", key)))


func build(tabs: TabContainer) -> void:
	var v: VBoxContainer = p._page(tabs, "t_trap")
	v.get_parent().name = tx("t_trap")
	var h := Label.new()
	h.text = tx("hint")
	h.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	h.add_theme_font_size_override("font_size", 11)
	v.add_child(h)
	found_box = CheckBox.new()
	found_box.text = tx("found")
	found_box.button_pressed = true
	found_box.focus_mode = Control.FOCUS_NONE
	v.add_child(found_box)
	var ta: Array = []
	for t: Dictionary in TRAPS:
		ta.append([t["id"], UiText.name_of(t["name"])])
	p._search_list(v, "trap", ta, 150)
	v.add_child(p._btn(tx("put_trap"), func() -> void:
		var id: String = p._picked("trap")
		if id != "":
			start_pick(func(c: Vector2i) -> void: place_trap(id, c))))
	var oa: Array = []
	for o: Dictionary in OBJECTS:
		oa.append([o["id"], UiText.name_of(o["name"])])
	p._search_list(v, "obj", oa, 100)
	v.add_child(p._btn(tx("put_obj"), func() -> void:
		var id: String = p._picked("obj")
		if id != "":
			start_pick(func(c: Vector2i) -> void: place_object(id, c))))
	v.add_child(p._btn(tx("put_lever"), func() -> void:
		start_pick(func(lc: Vector2i) -> void:
			if not _free_floor(lc) or p.s.world["grid"].creature_at(lc) != null or not p.s.world["grid"].object_at(lc).is_empty():
				p._say(tx("bad_cell"), false)
				return
			start_pick(func(tc: Vector2i) -> void: place_lever(lc, tc), tx("pick_link")))))
	v.add_child(p._btn(tx("put_plate"), func() -> void:
		start_pick(func(pc: Vector2i) -> void:
			if not _free_floor(pc):
				p._say(tx("bad_cell"), false)
				return
			start_pick(func(tc: Vector2i) -> void: place_plate(pc, tc), tx("pick_plate_link")))))
	v.add_child(p._btn(tx("put_secret"), func() -> void:
		start_pick(func(c: Vector2i) -> void: make_secret(c))))
	var lab := Label.new()
	lab.text = tx("list")
	v.add_child(lab)
	trap_list = ItemList.new()
	trap_list.custom_minimum_size = Vector2(0, 120)
	v.add_child(trap_list)
	var row := HBoxContainer.new()
	v.add_child(row)
	row.add_child(p._btn(tx("trigger"), _trigger, true))
	row.add_child(p._btn(tx("rearm"), _rearm, true))
	row.add_child(p._btn(tx("del"), _delete, true))
	var row2 := HBoxContainer.new()
	v.add_child(row2)
	row2.add_child(p._btn(tx("reveal"), func() -> void:
		for t: Dictionary in _traps():
			t["found"] = true
		for pl: Dictionary in p.s.world.get("plates", []):
			pl["found"] = true
		for sc: Dictionary in p.s.world.get("secrets", []):
			load("res://scripts/rules/secrets.gd").reveal(p.s.world, sc)
		p.s.map_view.refresh()
		_changed(), true))
	row2.add_child(p._btn(tx("del_all"), func() -> void:
		_traps().clear()
		_changed(), true))
	refresh_list()


func _traps() -> Array:
	if not p.s.world.has("traps"):
		p.s.world["traps"] = []
	return p.s.world["traps"]


func refresh_list() -> void:
	if trap_list == null:
		return
	var keep := trap_list.get_selected_items()
	trap_list.clear()
	for t: Dictionary in _traps():
		var st := tx("st_" + str(t.get("state", "armed")))
		var hid := "" if t.get("found", false) else " · " + tx("hidden")
		trap_list.add_item("%s  (%d,%d)  %s%s" % [str(t.get("id", "")), int(t["cell"][0]), int(t["cell"][1]), st, hid])
	if not keep.is_empty() and keep[0] < trap_list.item_count:
		trap_list.select(keep[0])


func _sel_trap() -> Dictionary:
	var sel := trap_list.get_selected_items()
	if sel.is_empty() or sel[0] >= _traps().size():
		return {}
	return _traps()[sel[0]]


func _changed() -> void:
	p.s._refresh()
	p.s.highlights.queue_redraw()
	refresh_list()


# ---------- 칸 찍기 ----------

func start_pick(cb: Callable, banner: String = "") -> void:
	_pick_cb = cb
	p.visible = false
	p.s._flash_banner(banner if banner != "" else tx("pick"), 2.0)


func is_picking() -> bool:
	return _pick_cb.is_valid()


## battle_scene._unhandled_input에서 먼저 부른다. 찍기 중이면 왼쪽 클릭·탭을 받아 칸을 넘기고 true(맵 입력으로 안 감).
func handle(event: InputEvent) -> bool:
	if not is_picking():
		return false
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		_end_pick()
		return true
	var pos := Vector2(-1, -1)
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			return true
		pos = event.position
	elif event is InputEventScreenTouch:
		if event.pressed:
			return true
		pos = event.position
	if pos.x < 0:
		return false
	var cb := _pick_cb
	_end_pick()
	cb.call(p.s._pick(pos))
	return true


func _end_pick() -> void:
	_pick_cb = Callable()
	p.visible = true
	p.refresh()


# ---------- 놓기 ----------

func _free_floor(c: Vector2i) -> bool:
	var g: Node = p.s.world["grid"]
	return g.in_bounds(c) and not g.has_flag(c, "wall") and not g.blocks_movement(c)


func place_trap(id: String, c: Vector2i) -> Dictionary:
	if not _free_floor(c):
		p._say(tx("bad_cell"), false)
		return {}
	for t0: Dictionary in TRAPS:
		if t0["id"] == id:
			_n += 1
			var t: Dictionary = t0.duplicate(true)
			t.erase("name")
			t["id"] = "%s_dbg%d" % [id, _n]
			t["cell"] = [c.x, c.y]
			t["state"] = "armed"
			t["found"] = found_box.button_pressed
			_traps().append(t)
			p._say(tx("placed") % [c.x, c.y, UiText.name_of(t0["name"])])
			_changed()
			return t
	return {}


func place_object(id: String, c: Vector2i) -> Dictionary:
	var g: Node = p.s.world["grid"]
	if not _free_floor(c) or g.creature_at(c) != null or not g.object_at(c).is_empty():
		p._say(tx("bad_cell"), false)
		return {}
	for o0: Dictionary in OBJECTS:
		if o0["id"] == id:
			var o: Dictionary = o0.duplicate(true)
			o.erase("name")
			g.place_object(c, o)
			Doors.sync(g, c)  # 문이면 그림·시야·이동 막힘을 맞춘다
			p._say(tx("placed") % [c.x, c.y, UiText.name_of(o0["name"])])
			p.s.map_view.refresh()
			_changed()
			return o
	return {}


## 레버를 lc에 놓고 tc의 문·함정에 잇는다(둘 다 없으면 세계 플래그 debug_lever_N).
func place_lever(lc: Vector2i, tc: Vector2i) -> Dictionary:
	var g: Node = p.s.world["grid"]
	var link := {}
	var what := ""
	if Doors.is_door(g.object_at(tc)):
		link = {"door": [tc.x, tc.y]}
		what = "door"
	else:
		for t: Dictionary in _traps():
			if Vector2i(int(t["cell"][0]), int(t["cell"][1])) == tc:
				link = {"trap": str(t["id"])}
				what = str(t["id"])
		if link.is_empty():
			_n += 1
			link = {"flag": "debug_lever_%d" % _n}
			what = link["flag"]
	var o := {"id": "lever", "material": "metal", "hp": 20, "ac": 19, "art": "lever.left", "lever": {"on": false, "art_off": "lever.left", "art_on": "lever.right", "links": [link]}}
	g.place_object(lc, o)
	Levers.sync(g, lc)
	p._say(tx("linked") % [lc.x, lc.y, what])
	p.s.map_view.refresh()
	_changed()
	return o


## 압력판을 pc에 놓고 tc의 문·함정·숨은 통로에 잇는다(올라가 있는 동안 — hold). 발견 칸을 끄면 숨김 DC 13.
func place_plate(pc: Vector2i, tc: Vector2i) -> Dictionary:
	var g: Node = p.s.world["grid"]
	var link := {}
	var is_secret := false
	for sc: Dictionary in p.s.world.get("secrets", []):
		is_secret = is_secret or Vector2i(int(sc["cell"][0]), int(sc["cell"][1])) == tc
	if Doors.is_door(g.object_at(tc)) or is_secret:
		link = {"door": [tc.x, tc.y]}
	else:
		for t: Dictionary in _traps():
			if Vector2i(int(t["cell"][0]), int(t["cell"][1])) == tc:
				link = {"trap": str(t["id"])}
		if link.is_empty():
			_n += 1
			link = {"flag": "debug_plate_%d" % _n}
	_n += 1
	var pl := {"id": "plate_%d" % _n, "cell": [pc.x, pc.y], "hold": true, "links": [link]}
	if not found_box.button_pressed:
		pl["dc_find"] = 13
	if not p.s.world.has("plates"):
		p.s.world["plates"] = []
	p.s.world["plates"].append(pl)
	p._say(tx("plate_linked") % [pc.x, pc.y, str(link.values()[0])])
	_changed()
	return pl


## 벽 칸 c를 숨은 통로로(발견 칸이 켜져 있으면 바로 드러남, 끄면 숨김 DC 12 — 다가가면 지각 굴림).
func make_secret(c: Vector2i) -> Dictionary:
	var g: Node = p.s.world["grid"]
	if not g.in_bounds(c) or not g.has_flag(c, "wall"):
		p._say(tx("need_wall"), false)
		return {}
	_n += 1
	var sc := {"id": "secret_%d" % _n, "cell": [c.x, c.y], "dc_find": 12}
	if not p.s.world.has("secrets"):
		p.s.world["secrets"] = []
	p.s.world["secrets"].append(sc)
	if found_box.button_pressed:
		load("res://scripts/rules/secrets.gd").reveal(p.s.world, sc)
	p._say(tx("secret_made") % [c.x, c.y, "" if found_box.button_pressed else " (DC 12)"])
	p.s.map_view.refresh()
	_changed()
	return sc


# ---------- 함정 다루기 ----------

func _trigger() -> void:
	var t := _sel_trap()
	if t.is_empty():
		return
	if t["state"] != "armed":
		_rearm()
	Interact.trigger(p.s.world, t, p._target(), false)
	p.s.map_view.refresh()
	if p.s.vfx != null:
		p.s.vfx.sync_surfaces()
	_changed()


func _rearm() -> void:
	var t := _sel_trap()
	if t.is_empty():
		return
	t["state"] = "armed"
	t["found"] = found_box.button_pressed
	t.erase("checked")
	t.erase("retry_blocked")
	_changed()


func _delete() -> void:
	var t := _sel_trap()
	if not t.is_empty():
		_traps().erase(t)
		_changed()

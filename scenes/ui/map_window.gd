extends Control
## 큰 지도 창(BG3 지도 — M 키·오른쪽 아래 지도 버튼): 지금 맵에서 가 본 칸, 파티·일지 표시·찾은 길잡이 지점·발견한 장소 이름.
## 길잡이 지점을 누르면(지도 위 또는 오른쪽 목록) 빠른 이동 — 같은 맵이면 순간 이동, 다른 맵이면 맵 이동(spawn "wp:<id>").
## 기록·찾기·이동 가능 여부는 규칙 쪽 scripts/rules/map_reveal.gd. 확대: 휠·+/− 버튼, 옮기기: 끌기(터치도 끌기).

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const MapReveal := preload("res://scripts/rules/map_reveal.gd")
const Minimap := preload("res://scenes/ui/minimap.gd")

const TEXT := {
	"title": {"ko": "지도", "en": "Map"},
	"waypoints": {"ko": "길잡이 지점", "en": "Waypoints"},
	"none": {"ko": "아직 찾은 길잡이 지점이 없다. 가까이 가면 찾는다.", "en": "No waypoints found yet. Get close to one to discover it."},
	"explored": {"ko": "탐험 %d%%", "en": "Explored %d%%"},
	"fit": {"ko": "맞추기", "en": "Fit"},
	"here": {"ko": "여기", "en": "Here"},
	"in_combat": {"ko": "전투 중에는 빠른 이동을 할 수 없다", "en": "Cannot fast travel during combat"},
	"enemy_near": {"ko": "적이 지켜보고 있어 빠른 이동을 할 수 없다", "en": "Cannot fast travel while enemies are watching"},
	"downed": {"ko": "쓰러진 동료를 두고 갈 수 없다", "en": "Cannot leave a downed companion behind"},
	"found": {"ko": "길잡이 지점 발견: %s", "en": "Waypoint discovered: %s"},
}

signal travel_requested(map_id: String, waypoint_id: String)

var scene: Node  # battle_scene(세계·이동·알림)
var canvas: MapCanvas
var side: VBoxContainer
var head: Label


static func t(key: String) -> String:
	return TEXT[key].get(UiText.lang, TEXT[key]["en"])


## 전투 화면에 붙인다(처음 한 번): 창을 만들어 숨겨 두고, 빠른 이동·길잡이 지점 알림을 잇는다.
static func attach(sc: Node) -> Control:
	var w: Control = load("res://scenes/ui/map_window.gd").new()
	w.scene = sc
	sc.ui.get_child(0).add_child(w)
	w.travel_requested.connect(w.go)
	EventBus.on_waypoint_found.connect(w._on_found)  # 창(노드)의 메서드라 창이 사라지면 연결도 끊긴다
	return w


func _on_found(mid: String, wid: String) -> void:
	for wp: Dictionary in MapReveal.waypoints(mid):
		if str(wp["id"]) == wid and scene.notify != null:
			scene.notify.push("wp:" + wid, t("found") % UiText.name_of(wp["name"]), 0, S.GOLD_SOFT)


func _ready() -> void:
	anchor_right = 1.0
	anchor_bottom = 1.0
	offset_left = 60
	offset_right = -60
	offset_top = 40
	offset_bottom = -90
	var frame := S.OrnateFrame.new()
	frame.set_anchors_preset(Control.PRESET_FULL_RECT)
	frame.radius = 18
	frame.fill = S.BG_DEEP
	add_child(frame)
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	for s: String in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + s, 20)
	add_child(margin)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 8)
	margin.add_child(col)
	var top := HBoxContainer.new()
	col.add_child(top)
	head = S.title("", 22)
	head.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(head)
	for spec: Array in [["−", func() -> void: canvas.zoom_by(1 / 1.4, canvas.size / 2)], ["+", func() -> void: canvas.zoom_by(1.4, canvas.size / 2)],
			[t("fit"), func() -> void: canvas.fit()], ["×", func() -> void: visible = false]]:
		var b := Button.new()
		b.text = spec[0]
		b.custom_minimum_size = Vector2(36, 32)
		b.focus_mode = Control.FOCUS_NONE
		b.pressed.connect(spec[1])
		top.add_child(b)
	var row := HBoxContainer.new()
	row.size_flags_vertical = Control.SIZE_EXPAND_FILL
	row.add_theme_constant_override("separation", 12)
	col.add_child(row)
	canvas = MapCanvas.new()
	canvas.win = self
	canvas.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	canvas.size_flags_vertical = Control.SIZE_EXPAND_FILL
	row.add_child(canvas)
	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(250, 0)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	row.add_child(scroll)
	side = VBoxContainer.new()
	side.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	side.add_theme_constant_override("separation", 6)
	scroll.add_child(side)
	visible = false


func toggle() -> void:
	if visible:
		visible = false
	else:
		show_for(scene.world)


func show_for(world: Dictionary) -> void:
	MapReveal.update(world)
	var mid := str(world.get("map_id", ""))
	var grid: Node = world["grid"]
	var pct := int(100.0 * MapReveal.count(world) / maxf(1.0, grid.size.x * grid.size.y))
	head.text = "%s · %s" % [UiText.name_of(RulesDB.get_entry("map", mid).get("name", {"ko": mid, "en": mid})), t("explored") % pct]
	canvas.build(world)
	_fill_side(world)
	get_parent().move_child(self, -1)  # HUD(미니맵·단축 막대) 위로
	visible = true
	canvas.fit.call_deferred()


func _fill_side(world: Dictionary) -> void:
	for ch in side.get_children():
		ch.queue_free()
	side.add_child(preload("res://scenes/ui/sundial_bar.gd").make(world))
	side.add_child(S.title(t("waypoints"), 17))
	var why := MapReveal.blocked_reason(world)
	if why != "":
		side.add_child(_label(t(why), S.WARN))
	var list := MapReveal.travel_targets(world)
	if list.is_empty():
		side.add_child(_label(t("none"), S.TEXT_DIM))
	var last_map := ""
	for e: Dictionary in list:
		if e["map"] != last_map:
			last_map = e["map"]
			side.add_child(_label(UiText.name_of(RulesDB.get_entry("map", last_map).get("name", {"ko": last_map, "en": last_map})), S.GOLD_SOFT))
		var b := Button.new()
		b.text = "◆ " + UiText.name_of(e["name"])
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.focus_mode = Control.FOCUS_NONE
		b.disabled = why != ""
		b.tooltip_text = t(why) if why != "" else ""
		b.pressed.connect(func() -> void: travel_requested.emit(e["map"], e["id"]))
		side.add_child(b)


func _label(text: String, col: Color) -> Label:
	var l := Label.new()
	l.text = text
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.add_theme_font_size_override("font_size", 13)
	l.add_theme_color_override("font_color", col)
	return l


## 빠른 이동: 같은 맵이면 파티를 옮기고, 다른 맵이면 맵 이동. 못 가는 때면 아무것도 하지 않는다.
func go(map_id: String, wp_id: String) -> void:
	var world: Dictionary = scene.world
	if MapReveal.blocked_reason(world) != "" or not MapReveal.found(world, map_id, wp_id):
		return
	visible = false
	if map_id == str(world.get("map_id", "")):
		for wp: Dictionary in MapReveal.waypoints(map_id):
			if str(wp["id"]) == wp_id:
				MapReveal.teleport(world, Vector2i(int(wp["cell"][0]), int(wp["cell"][1])))
		scene.follow = true
		scene._refresh()
	else:
		scene._travel(map_id, "wp:" + wp_id)


## 지도 판: 가 본 칸 그림(칸 1개 = 1화소 이미지를 확대) + 위에 표시들.
class MapCanvas:
	extends Control
	var win: Control
	var world: Dictionary
	var tex: ImageTexture
	var cells := Vector2i.ONE
	var zoom := 4.0  # 화면 화소 / 칸
	var origin := Vector2.ZERO  # 칸 (0,0)의 화면 자리
	var labels: Array = []  # [칸 중심 Vector2, 이름] 발견한 장소
	var _drag := false
	var _moved := 0.0

	func _ready() -> void:
		clip_contents = true
		texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		mouse_filter = Control.MOUSE_FILTER_STOP

	func build(w: Dictionary) -> void:
		world = w
		var grid: Node = w["grid"]
		cells = grid.size
		var img := Image.create(cells.x, cells.y, false, Image.FORMAT_RGBA8)
		var b := MapReveal.bits(w)
		var sums := {}
		for y in cells.y:
			for x in cells.x:
				if b[y * cells.x + x] == 0:
					continue
				var c := Vector2i(x, y)
				img.set_pixel(x, y, Minimap.cell_color(grid, c))
				for z: String in grid.zones(c):
					var e: Array = sums.get(z, [Vector2.ZERO, 0])
					sums[z] = [e[0] + Vector2(c), e[1] + 1]
		tex = ImageTexture.create_from_image(img)
		labels.clear()
		for d: Dictionary in w.get("discoveries", []):
			if w.get("discovered", {}).has("%s:%s" % [w.get("map_id", ""), d["zone"]]) and sums.has(d["zone"]):
				labels.append([sums[d["zone"]][0] / float(sums[d["zone"]][1]), UiText.name_of(d.get("name", {"ko": d["zone"], "en": d["zone"]}))])
		queue_redraw()

	func fit() -> void:
		if size.x <= 0 or cells.x <= 0:
			return
		zoom = minf(size.x / cells.x, size.y / cells.y)
		origin = (size - Vector2(cells) * zoom) / 2.0
		queue_redraw()

	func zoom_by(f: float, at: Vector2) -> void:
		var nz := clampf(zoom * f, 1.0, 48.0)
		origin = at - (at - origin) * (nz / zoom)
		zoom = nz
		queue_redraw()

	func to_screen(cell: Vector2) -> Vector2:
		return origin + (cell + Vector2(0.5, 0.5)) * zoom

	func _gui_input(ev: InputEvent) -> void:
		if ev is InputEventMouseButton:
			var mb := ev as InputEventMouseButton
			if mb.pressed and mb.button_index == MOUSE_BUTTON_WHEEL_UP:
				zoom_by(1.2, mb.position)
			elif mb.pressed and mb.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				zoom_by(1 / 1.2, mb.position)
			elif mb.button_index == MOUSE_BUTTON_LEFT:
				if mb.pressed:
					_drag = true
					_moved = 0.0
				else:
					_drag = false
					if _moved < 6.0:
						_click(mb.position)
			accept_event()
		elif ev is InputEventMouseMotion and _drag:
			origin += (ev as InputEventMouseMotion).relative
			_moved += (ev as InputEventMouseMotion).relative.length()
			queue_redraw()
			accept_event()

	## 찾은 길잡이 지점 가까이를 누르면 빠른 이동.
	func _click(p: Vector2) -> void:
		var mid := str(world.get("map_id", ""))
		for wp: Dictionary in MapReveal.waypoints(mid):
			var at := to_screen(Vector2(int(wp["cell"][0]), int(wp["cell"][1])))
			if MapReveal.found(world, mid, str(wp["id"])) and at.distance_to(p) <= maxf(12.0, zoom):
				win.travel_requested.emit(mid, str(wp["id"]))
				return

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), Color(0.05, 0.04, 0.035))
		if tex == null or world.is_empty():
			return
		var area := Rect2(origin, Vector2(cells) * zoom)
		draw_rect(area, Color(0.10, 0.085, 0.07))  # 안 가 본 곳: 옅은 안개(맵 크기는 보인다)
		draw_rect(area, Color(S.BRONZE_DARK, 0.8), false, 1.5)
		draw_texture_rect(tex, area, false)
		var grid: Node = world["grid"]
		var font := S.title_font()
		for l: Array in labels:
			var p := to_screen(l[0])
			draw_string_outline(font, p + Vector2(-60, 0), l[1], HORIZONTAL_ALIGNMENT_CENTER, 120, 15, 4, Color(0, 0, 0, 0.8))
			draw_string(font, p + Vector2(-60, 0), l[1], HORIZONTAL_ALIGNMENT_CENTER, 120, 15, S.TEXT)
		for m: Dictionary in world.get("markers", {}).values():
			var mc: Variant = Quests.marker_cell(world, m)
			if mc != null:
				_diamond(to_screen(Vector2(mc)), 6.0, S.GOLD)
		var mid := str(world.get("map_id", ""))
		for wp: Dictionary in MapReveal.waypoints(mid):
			if not MapReveal.found(world, mid, str(wp["id"])):
				continue
			var p := to_screen(Vector2(int(wp["cell"][0]), int(wp["cell"][1])))
			draw_circle(p, 9.0, Color(0, 0, 0, 0.7))
			draw_arc(p, 8.0, 0, TAU, 24, S.GOLD, 2.0, true)
			_diamond(p, 4.5, S.GOLD_SOFT)
			var nm := UiText.name_of(wp["name"])
			draw_string_outline(font, p + Vector2(-70, -14), nm, HORIZONTAL_ALIGNMENT_CENTER, 140, 13, 4, Color(0, 0, 0, 0.8))
			draw_string(font, p + Vector2(-70, -14), nm, HORIZONTAL_ALIGNMENT_CENTER, 140, 13, S.GOLD)
		for c: Node in world.get("party", []):
			if c.dead or not grid.has_creature(c):
				continue
			var p := to_screen(Vector2(grid.cell_of(c)))
			draw_circle(p, maxf(zoom * 0.6, 4.0), Color(0, 0, 0, 0.75))
			draw_circle(p, maxf(zoom * 0.45, 3.0), Color(0.35, 0.80, 0.82))

	func _diamond(p: Vector2, k: float, col: Color) -> void:
		draw_colored_polygon(PackedVector2Array([p + Vector2(0, -k), p + Vector2(k, 0), p + Vector2(0, k), p + Vector2(-k, 0)]), col)

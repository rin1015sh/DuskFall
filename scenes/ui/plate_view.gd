extends Control
## 장면 일러스트(2026-12-27 새로 — 탐험 화면을 덮고 대화창은 그 위에 남는다). 데이터 data/content/plates.json, 그림 assets/illust/<id>.png(720×480도트).
## 대화: 노드가 열릴 때(at "<대화>:<노드>") 그림이 깔리고 REVEAL초 동안 그림만 보인 뒤 대화창이 떠오른다. 대화가 끝나거나 off 노드에 닿거나 다음 그림이 열리면 걷힌다. 한 판에 한 번.
## 컷신: steps의 "plate": "<id>"(걷기 ""). 그 위에 자막이 그대로 나온다(scene_cutscene.gd).
## 그림 도트 하나 = 화면 두 점(게임 화면과 같은 크기). 16:9에서는 640×360만 보이므로 남는 자리로 천천히 흐른다(pan).
## 장비가 바뀌는 파티원은 그림에 그리지 않는다: cast가 지금 입은 그대로의 인형을 그림 위에 세운다(doll_rig — 그림과 같은 도트 크기, tint로 그림 빛에 맞춤).
## 앞 그림 <id>_front.png(투명)가 있으면 cast 앞에 겹치고 조금 더 빨리 흐른다. air = 떠다니는 것(plate_air.gd).
## 그림 파일이 없으면 stand_in {image, cast, front}(간단한 배경 + 인형)을 대신 쓰고, 그것도 없으면 아무 일도 없다. cast who "speaker" = 말하는 이(대화 speaker_look).
## 캡처·자리 확인: --plate=<id>, 놀면서 자리 확인: --plate_guide(파일이 없는 자리에 구도 안내 틀을 깐다).

const S := preload("res://scenes/ui/ui_style.gd")
const Air := preload("res://scenes/ui/plate_air.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const Doll := preload("res://scenes/battle/doll_rig.gd")
const DIR := "res://assets/illust/"
const SIZE := Vector2(720, 480)
const SEEN := Vector2(640, 360)   # 16:9 화면에 보이는 크기
const TALK := Rect2(168, 264, 384, 156)   # 선택지까지 열린 대화창이 덮는 자리(그림 도트) — 얼굴·손과 cast 발 자리는 이 밖에
const FACE := Rect2(174, 218, 62, 46)     # 말하는 이 초상
const REVEAL := 1.1               # 그림만 보이는 시간
const PAN_SEC := 14.0
const FRONT_PAN := 1.25           # 앞 그림은 이만큼 더 빨리

static var guide := OS.get_cmdline_user_args().has("--plate_guide")

var showing := ""
var world := {}
var cover: Array = []             # 그림만 보이는 동안 감출 것(대화창·서술 띠)
var _data := {}
var _since := 0.0
var _sheets: Array = []           # 깔린 그림(앞이 옛것 — 넘어가는 동안 둘)


static func file_of(id: String, layer: String = "") -> String:
	return DIR + id + layer + ".png"


static func ready_to_show(p: Dictionary) -> bool:
	return not p.is_empty() and (guide or p.has("stand_in") or ResourceLoader.exists(file_of(str(p["id"]))))


## 이 노드에 걸린 그림(파일이 있고 아직 안 본 것). 없으면 {}
static func due(w: Dictionary, at: String) -> Dictionary:
	for p: Dictionary in RulesDB.entries_ro("plate"):
		if at in p["at"] and not w.get("heard", {}).has("plate_" + str(p["id"])) and ready_to_show(p):
			return p
	return {}


## cast 한 줄이 가리키는 파티원: "leader" · "party1"~"party3"(주인공을 뺀 차례) · 이름(story_id). 없으면 null
static func actor(w: Dictionary, who: String) -> Node:
	var party: Array = w.get("party", []).filter(func(c: Node) -> bool: return is_instance_valid(c) and not c.dead)
	if party.is_empty():
		return null
	if who == "leader":
		return party[0]
	if who.begins_with("party"):
		var i := int(who.trim_prefix("party"))
		return party[i] if i < party.size() else null
	for c: Node in party:
		if str(c.name) == who or str(c.get_meta("story_id", "")) == who:
			return c
	return null


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	visible = false


## 대화 노드가 바뀔 때 부른다(scene_dialog.gd). 새 그림이 열렸으면 true
func check(w: Dictionary, at: String) -> bool:
	world = w
	var p := due(w, at)
	if p.is_empty():
		if at in _data.get("off", []):
			close()
		return false
	w.get_or_add("heard", {})["plate_" + str(p["id"])] = true
	open(p)
	return true


func open(p: Dictionary) -> void:
	showing = str(p["id"])
	_data = p
	_since = 0.0
	visible = true
	modulate.a = 1.0
	var sheet := _build(p)
	sheet.modulate.a = 0.0
	add_child(sheet)
	_sheets.append(sheet)
	var tw := create_tween()
	tw.tween_property(sheet, "modulate:a", 1.0, 0.7)
	tw.tween_callback(_drop_old.bind(sheet))
	_place()
	_veil()


func _drop_old(keep: Control) -> void:
	for o: Control in _sheets.duplicate():
		if o == keep:
			return
		_sheets.erase(o)
		o.queue_free()


func close() -> void:
	if showing == "":
		return
	showing = ""
	_data = {}
	_since = 99.0
	_veil()
	var gone := _sheets.duplicate()
	_sheets.clear()
	var tw := create_tween().set_parallel(true)
	for o: Control in gone:
		tw.tween_property(o, "modulate:a", 0.0, 0.5)
	tw.chain().tween_callback(func() -> void:
		for o: Control in gone:
			o.queue_free()
		visible = showing != "")


## 그림만 보이는 동안인가 — 이때 누르면 대화창이 바로 뜬다(dialog_pages.gd)
func settling() -> bool:
	return showing != "" and not cover.is_empty() and _since < REVEAL


func hurry() -> void:
	_since = maxf(_since, REVEAL)
	_veil()


func _process(delta: float) -> void:
	if showing == "":
		return
	_since += delta
	_place()
	_veil()


func _veil() -> void:
	var a := clampf((_since - REVEAL) / 0.35 + 0.02, 0.0, 1.0) if showing != "" else 1.0
	for c: Control in cover:
		c.modulate.a = a


## 화면 점 하나가 아니라 그림 도트 단위로 흐른다(도트가 흔들려 보이지 않게)
func _place() -> void:
	var view := get_viewport_rect().size
	var k := maxi(1, floori(view.x / SEEN.x))  # 정수 배로만
	var room := (SIZE - (view / k).min(SIZE)) / 2.0
	var pan: Dictionary = _data.get("pan", {})
	var u := smoothstep(0.0, 1.0, clampf(_since / float(pan.get("sec", PAN_SEC)), 0.0, 1.0))
	var a: Array = pan.get("from", [0, 0])
	var b: Array = pan.get("to", a)
	var off := (Vector2(float(a[0]), float(a[1])).lerp(Vector2(float(b[0]), float(b[1])), u) * room)  # -1~1 × 남는 자리
	if _sheets.is_empty():
		return
	var sheet: Control = _sheets.back()
	var mid := ((view - SIZE * k) / 2.0).round()
	for c: Control in sheet.get_children():
		if c.has_meta("deep"):
			c.scale = Vector2.ONE * k
			c.position = mid - (off * float(c.get_meta("deep"))).round() * k


func _build(p: Dictionary) -> Control:
	var sheet := Control.new()
	sheet.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	sheet.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var dim := ColorRect.new()
	dim.color = Color(0.02, 0.01, 0.03)
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sheet.add_child(dim)
	var id := str(p["id"])
	var back: Control
	var own := ResourceLoader.exists(file_of(id))
	var alt: Dictionary = {} if own else p.get("stand_in", {})
	if own:
		back = _picture(file_of(id))
	elif not alt.is_empty():
		back = _picture(str(alt["image"]))
	else:
		back = _guide(p)
	_layer(sheet, back, 1.0)
	for c: Dictionary in alt.get("cast", p.get("cast", [])):
		if str(c["who"]) == "speaker":
			var n: Node = preload("res://scenes/battle/dialog_pages.gd").look_node(RulesDB.get_entry("dialogue", str(p["at"][0]).get_slice(":", 0)).get("speaker_look", {}))
			_layer(sheet, _stand(n, c), 1.0)
			n.free()
			continue
		var who := actor(world, str(c["who"]))
		if who != null:
			_layer(sheet, _stand(who, c), 1.0)
	if alt.has("front"):
		_layer(sheet, _picture(str(alt["front"])), 1.0)
	if ResourceLoader.exists(file_of(id, "_front")):
		_layer(sheet, _picture(file_of(id, "_front")), FRONT_PAN)
	if p.has("air"):
		var air := Air.new()
		air.kind = str(p["air"])
		_layer(sheet, air, 1.1)
	return sheet


func _layer(sheet: Control, c: Control, deep: float) -> void:
	c.size = SIZE
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	c.set_meta("deep", deep)
	sheet.add_child(c)


func _picture(path: String) -> TextureRect:
	var t := TextureRect.new()
	t.texture = load(path)
	t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	return t


## 지금 장비를 입은 인형 하나. at = 발 자리(그림 도트), scale = 게임 화면의 몇 배로 크게(도트 크기는 그림과 같다)
func _stand(c: Node, d: Dictionary) -> Control:
	var hold := Control.new()
	var lk := Cutout.look(c)
	var vp := SubViewport.new()
	vp.transparent_bg = true
	vp.own_world_3d = true
	vp.msaa_3d = Viewport.MSAA_DISABLED
	vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	hold.add_child(vp)
	var doll := Doll.new()
	doll.dot = Doll.BASE_DOT * float(d.get("scale", 1.0))
	vp.add_child(doll)
	doll.apply_look(lk)
	vp.size = doll.canvas_px()
	doll.set_facing(int(d.get("face", 3)))
	doll.rest_anim = str(d.get("anim", "idle"))
	doll.play(doll.rest_anim)
	var t := TextureRect.new()
	t.texture = vp.get_texture()
	t.size = Vector2(vp.size)
	t.position = (Vector2(float(d["at"][0]), float(d["at"][1])) - Vector2(vp.size.x / 2.0, vp.size.y - doll.foot_px())).round()
	t.modulate = Color(str(d.get("tint", "#ffffff")))
	t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hold.add_child(t)
	return hold


## 원화가 없을 때: 16:9 틀·대화창이 덮는 자리·구도 글
func _guide(p: Dictionary) -> Control:
	var c := Control.new()
	c.draw.connect(func() -> void:
		var seen := Rect2((SIZE - SEEN) / 2.0, SEEN)
		c.draw_rect(Rect2(Vector2.ZERO, SIZE), Color(0.10, 0.09, 0.11))
		c.draw_rect(seen, Color(0.17, 0.15, 0.17))
		c.draw_rect(TALK, Color(0.10, 0.08, 0.09))
		c.draw_rect(FACE, Color(0.10, 0.08, 0.09))
		c.draw_rect(seen, S.BRONZE, false, 1.0)
		c.draw_multiline_string(ThemeDB.fallback_font, Vector2(70, 150), "%s\n%s" % [p["id"], p["brief_ko"]], HORIZONTAL_ALIGNMENT_LEFT, 580, 13, 6, S.TEXT))
	return c

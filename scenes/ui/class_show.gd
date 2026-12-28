extends RefCounted
## 캐릭터 생성: 클래스를 고르면 가운데 인형이 그 클래스다운 동작을 하고 효과가 터진다(2026-12-28 사용자).
## 무엇을 할지는 클래스 데이터의 show 목록(차례대로): {"anim": 인형 동작, "tool": 손에 드는 소품(doll_tools), "weapon": 잠깐 쥘 무기,
##   "secs": 이 동작을 보일 시간(고리 동작), "fx": [{"id": 도트 효과(assets/pixel_fx), "at": foot·chest·hand·front·head, "t": 초, "scale", "secs": 고리 효과 길이, "back": true면 인형 뒤}]}
## 끝나면 서 있기로 돌아가고, 클래스 단계에 머무르는 동안 AGAIN초마다 한 번 더 한다.

const PixelFx := preload("res://scenes/battle/pixel_fx.gd")
const Tools := preload("res://scenes/battle/doll_tools.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const AGAIN := 6.0
const FACE := 5  # 오른아래 3/4 — 휘두르기·겨누기가 읽히는 쪽
## 자리(발에서, 도트)
const AT := {"foot": Vector2(0, 0), "chest": Vector2(0, -26), "hand": Vector2(14, -26), "front": Vector2(20, -22), "head": Vector2(0, -46)}

var cc: Control  # character_creation
var class_id := ""
var _beats: Array = []
var _i := -1
var _t := 0.0
var _left := 0.0
var _rest := 0.0
var _pending: Array = []
var _live: Array = []  # {node, id, t, end}
var _look: Dictionary = {}


func _init(owner_ui: Control) -> void:
	cc = owner_ui


func start(cid: String) -> void:
	stop()
	class_id = cid
	_beats = RulesDB.get_entry("class", cid).get("show", [])
	_look = cc._look
	var kit: Dictionary = RulesDB.get_entry("class", cid).get("starting_equipment", {})
	_arm = [str(kit.get("melee", {}).get("main", "")), str(kit.get("melee", {}).get("off", ""))]  # 시작 무기를 쥔다(생성 화면 인형은 빈손)
	if _arm[1] == "" and bool(kit.get("shield", false)):
		_arm[1] = "shield"
	_rest = 0.0
	if not _beats.is_empty():
		cc._doll.set_facing(FACE)
		_next()


## 다른 단계로 가면 바로 멈추고 원래 모습으로
func stop() -> void:
	for e: Dictionary in _live:
		if is_instance_valid(e["node"]):
			e["node"].queue_free()
	_live.clear()
	_pending.clear()
	if class_id != "":
		cc._doll.apply_look(_look)
		cc._doll.play("idle")
		cc._doll.set_facing(cc.FACING_ORDER[cc._facing_i])
	class_id = ""
	_i = -1


func playing() -> bool:
	return class_id != ""


func _next() -> void:
	_i += 1
	_t = 0.0
	if _i >= _beats.size():
		cc._doll.play("idle")
		_i = -1
		_rest = AGAIN
		return
	var b: Dictionary = _beats[_i]
	_dress(str(b.get("weapon", "")), str(b.get("tool", "")))
	var name := str(b["anim"])
	cc._doll.play("idle")
	cc._doll.play(name)
	_left = float(b.get("secs", float(cc._doll.anims().get(name, {}).get("length", 0.8)) + 0.12))
	_pending = (b.get("fx", []) as Array).duplicate()


var _arm: Array = ["", ""]


func _dress(weapon: String, tool: String) -> void:
	var k := weapon + "|" + tool
	var lk := _look.duplicate()
	var main: String = weapon if weapon != "" else ("" if tool != "" else str(_arm[0]))
	lk["weapon"] = Cutout.item_look(main) if RulesDB.has_entry("weapon", main) else {}
	lk["offhand"] = Cutout.item_look(str(_arm[1])) if weapon == "" and tool == "" and str(_arm[1]) != "" else {}
	lk["key"] = str(_look.get("key", "")) + "|show:" + k + str(_arm)
	if str(cc._doll.look.get("key", "")) == lk["key"] and tool == "":
		return
	cc._doll.apply_look(lk)
	if tool != "":
		Tools.show(cc._doll, tool)


func tick(dt: float) -> void:
	_run_fx(dt)
	if class_id == "" or _beats.is_empty():
		return
	if _i < 0:
		_rest -= dt
		if _rest <= 0.0:
			_next()
		return
	_t += dt
	for e: Dictionary in _pending.duplicate():
		if _t >= float(e.get("t", 0.0)):
			_pending.erase(e)
			_spawn(e)
	if _t >= _left:
		_next()


## 도트 효과를 인형과 같은 배율로 화면에 얹는다(1도트 = 인형 1도트)
func _spawn(e: Dictionary) -> void:
	var id := str(e["id"])
	var m := PixelFx.info(id)
	if m.is_empty() or DisplayServer.get_name() == "headless":
		return
	var rect: TextureRect = cc._doll_rect
	var k: float = rect.size.x / maxf(float(cc._doll_vp.size.x), 1.0) * float(e.get("scale", 1.0))
	var sz := Vector2(float(m["size"][0]), float(m["size"][1]))
	var tr := TextureRect.new()
	var at := AtlasTexture.new()
	at.atlas = load(PixelFx.DIR.path_join(id + ".png"))
	at.region = Rect2(Vector2.ZERO, sz)
	tr.texture = at
	tr.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tr.size = sz * k
	var dots: float = rect.size.x / maxf(float(cc._doll_vp.size.x), 1.0)
	var foot := rect.position + Vector2(rect.size.x * 0.5, rect.size.y - cc._doll.foot_px() * dots)
	var spot: Vector2 = AT.get(str(e.get("at", "chest")), AT["chest"])
	tr.position = foot + spot * dots - Vector2(float(m["pivot"][0]), float(m["pivot"][1])) * k
	var stage: Control = rect.get_parent()
	stage.add_child(tr)
	if bool(e.get("back", false)):
		stage.move_child(tr, rect.get_index())
	_live.append({"node": tr, "id": id, "t": 0.0, "end": float(e.get("secs", PixelFx.duration(id)))})


func _run_fx(dt: float) -> void:
	for e: Dictionary in _live.duplicate():
		e["t"] = float(e["t"]) + dt
		if not is_instance_valid(e["node"]) or float(e["t"]) >= float(e["end"]):
			_live.erase(e)
			if is_instance_valid(e["node"]):
				e["node"].queue_free()
			continue
		var m := PixelFx.info(str(e["id"]))
		var n := int(m["columns"])
		var f := PixelFx.frame_at(str(e["id"]), float(e["t"]))
		var sz := Vector2(float(m["size"][0]), float(m["size"][1]))
		((e["node"] as TextureRect).texture as AtlasTexture).region = Rect2(Vector2(maxi(f, 0) % n, maxi(f, 0) / n) * sz, sz)
		(e["node"] as TextureRect).modulate.a = clampf((float(e["end"]) - float(e["t"])) / 0.15, 0.0, 1.0)

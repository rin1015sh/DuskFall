extends Control
## 탐험 화면 인형 무대(2026-12-08 — 소지품 창 전신 그림을 탐험 화면의 도트 인형으로): 작은 창(SubViewport)에 doll_rig를
## 그려 정수 배율로 키운다(1화소 = 1도트, 생성 화면과 같은 제 색 외곽선). 발밑에 단상. 장비가 바뀌면 show_creature로 다시 입힌다.
## 돌려 보기 단추(rotate_button.gd)는 부르는 쪽이 turn(±1)로.

const CC := preload("res://scenes/ui/character_creation.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const Doll := preload("res://scenes/battle/doll_rig.gd")

var platform := true
var max_scale := 6.0
var min_scale := 2.0
var _vp: SubViewport
var _doll: Node3D
var _rect: TextureRect
var _facing_i := 0
var _pending: Node
var _pending_look := {}


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	clip_contents = true
	if platform:
		var plat: Control = CC.Platform.new()
		plat.set_anchors_preset(Control.PRESET_FULL_RECT)
		plat.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(plat)
		move_child(plat, 0)  # 부르는 쪽이 먼저 붙인 단추가 위에 오게
	_vp = SubViewport.new()
	_vp.transparent_bg = true
	_vp.own_world_3d = true
	_vp.msaa_3d = Viewport.MSAA_DISABLED
	_vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	add_child(_vp)
	_doll = Doll.new()
	_doll.dot = Doll.BASE_DOT
	_vp.add_child(_doll)
	_rect = TextureRect.new()
	_rect.texture = _vp.get_texture()
	_rect.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_rect)
	move_child(_rect, 1 if platform else 0)
	resized.connect(_place)
	if _pending != null and is_instance_valid(_pending):
		show_creature(_pending)
	_pending = null
	if not _pending_look.is_empty():
		show_look(_pending_look)


## 이 캐릭터의 지금 겉모습(장비 포함)으로 다시 입힌다.
func show_creature(c: Node) -> void:
	if _doll == null:
		_pending = c  # 아직 나무에 안 붙었다 — _ready에서 입힌다
		return
	show_look(Cutout.look(c))


## 모습 사전 그대로 입힌다(장착 전후 견주기 — wear_preview.gd)
func show_look(lk: Dictionary) -> void:
	if _doll == null:
		_pending_look = lk
		return
	_doll.apply_look(lk)
	_vp.size = _doll.canvas_px()
	_doll.set_facing(CC.FACING_ORDER[_facing_i])
	_place()


func turn(d: int) -> void:
	_facing_i = posmod(_facing_i + d, CC.FACING_ORDER.size())
	if _doll != null:
		_doll.set_facing(CC.FACING_ORDER[_facing_i])


func _place() -> void:
	if _vp == null or _vp.size.y <= 0:
		return
	var px := _vp.size
	# 창(104도트)에는 무기 휘두를 여백이 있어 사람은 위 73도트뿐 — 사람 키로 배율을 정하고 옆은 잘라 낸다(clip)
	var k := clampf(floorf(size.y * 0.93 / (75.0 * float(px.y) / 104.0)), min_scale, max_scale)
	var sz := Vector2(px) * k
	_rect.size = sz
	_rect.position = Vector2((size.x - sz.x) * 0.5, size.y * 0.9 - sz.y + _doll.foot_px() * k)

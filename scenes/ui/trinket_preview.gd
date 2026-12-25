extends TextureRect
## 반지·목걸이 장착 전후 그림(2026-12-25 — 아이템 카드 아래 wear_preview.gd). 맵 인형에서는 한두 도트라 뜻 없는 점이 되므로
## 반지는 손을 크게 보여 손가락에 끼우고(손 모형 gear_glove + 반지 모형 gear_trinkets), 목걸이는 초상의 목·가슴 자리를 크게 보여 준다.

const Doll := preload("res://scenes/battle/doll_rig.gd")
const Glove := preload("res://scenes/battle/gear_glove.gd")
const Trinkets := preload("res://scenes/battle/gear_trinkets.gd")
const Portrait := preload("res://scenes/ui/pixel_portrait.gd")
const DOT := 3  # 화면에서 1도트 크기
const HAND_A := 2.4  # 팔 굵기(gear_glove a)

var _vp: SubViewport


func _init() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	expand_mode = TextureRect.EXPAND_IGNORE_SIZE


## 목걸이: 초상 아래쪽(턱~가슴)
static func bust(lk: Dictionary, box: Vector2) -> TextureRect:
	var t: TextureRect = new()
	t.custom_minimum_size = box
	var im: Image = Portrait.paint(lk, 0)
	var w := mini(int(box.x / DOT), Portrait.W)
	var h := int(box.y / DOT)
	t.texture = ImageTexture.create_from_image(im.get_region(Rect2i(clampi(51 - w / 2, 0, Portrait.W - w), Portrait.H - h, w, h)))
	return t


## 반지: 손등 쪽에서 본 손. ring = 낀 반지(없으면 맨손)
static func hand(skin: String, ring: String, box: Vector2) -> TextureRect:
	var t: TextureRect = new()
	t.custom_minimum_size = box
	t.set_meta("ring", ring)
	var vp := SubViewport.new()
	vp.transparent_bg = true
	vp.own_world_3d = true
	vp.msaa_3d = Viewport.MSAA_DISABLED
	vp.size = Vector2i(box / DOT)
	vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	t._vp = vp
	t.add_child(vp)
	t.ready.connect(func() -> void: t._fill(skin, ring))
	return t


func _fill(skin: String, ring: String) -> void:
	var d: Node3D = Doll.new()
	_vp.add_child(d)
	d.set_process(false)
	d.apply_look({"template": "medium", "skin": skin, "hair": skin, "bare": true, "photo": true, "key": "hand"})
	d.root.visible = false
	d.cam.current = false
	var g := Node3D.new()
	g.rotation_degrees = Vector3(-14, 0, 184)
	_vp.add_child(g)
	var col := Color(skin)
	var m := {"main": d._mat(col), "plain": d._mat(col), "shade": d._mat(col.darkened(0.14)), "lite": d._mat(col.lightened(0.1)), "c2": d._mat(col), "trim": d._mat(col)}
	Glove.hand(d, g, 1.0, HAND_A, "glove", m)
	Glove.loft(d, g, [[3.2, 0.0, 0.86, 0.74], [1.6, 0.0, 0.76, 0.66], [0.2, 0.0, 0.7, 0.62]], HAND_A * 1.12, m["plain"])  # 손목
	if ring != "":
		on_finger(d, g, ring)
	var cam := Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.far = 200
	cam.size = 7.4
	cam.position = Vector3(0.1, 4.3, 60)
	_vp.add_child(cam)
	cam.current = true
	texture = _vp.get_texture()


## 반지를 약지 첫 마디에: 구멍은 손가락 방향, 상징은 손등 쪽으로 눕힌다
static func on_finger(d: Node3D, g: Node3D, ring: String) -> void:
	var f: Array = Glove.FINGER[2]
	var a := HAND_A * 1.12
	var n := Node3D.new()
	n.position = Vector3(-(1.5 - 2.0) * a * 0.47, a * (float(f[0]) - 0.46), a * 0.08)
	n.rotation_degrees = Vector3(90, 0, 0)
	n.scale = Vector3.ONE * a * float(f[2]) / 4.6
	g.add_child(n)
	Trinkets.build(d, n, ring, "ring")
	var body: Node3D = n.get_child(0)
	body.rotation = Vector3.ZERO
	var top: Node3D = body.get_child(body.get_child_count() - 1)  # 물림 테·상징
	top.rotation_degrees = Vector3(-90, 0, 0)
	top.scale *= 1.35

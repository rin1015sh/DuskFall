extends Node3D
## 굳은 사람·깃발로 바뀌는 하늘(그림만 — 규칙은 scripts/rules/figures.gd, 2026-12-23).
## 1) 맵 `figures`: 간이 3D 인형(doll_rig)을 한 자세에서 멈춰 한 번만 찍는다(생물 그림과 같은 도트). amber = 호박빛, beam = 하늘의 해까지 이어진 빛줄기.
## 2) 맵 `art.moods` [{"when", "exposure", "sfx"}]: 깃발이 맞으면 화면 밝기를 천천히 바꾼다(하늘이 내려앉는다 [2-13]). 소리는 바뀌는 순간만.

const V := preload("res://scenes/battle/view3d.gd")
const Kit3D := preload("res://scenes/kit/kit3d.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const Doll := preload("res://scenes/battle/doll_rig.gd")
const Facing8 := preload("res://scenes/battle/facing8.gd")
const Actor := preload("res://scenes/battle/actor_view.gd")
const Figures := preload("res://scripts/rules/figures.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const ScreenLook := preload("res://scenes/battle/screen_look.gd")
const AMBER := Color(1.5, 1.2, 0.8)
const RESIN := Color(0.93, 0.62, 0.2)  # 옷·살·머리 색을 이쪽으로 당긴다
const FOOT := 0.18   # 칸 가운데에서 발까지(actor_view와 같다)
const MOOD_SEC := 2.5

var view: Node3D
var world: Dictionary
var pixel: Variant
var _made := {}
var _sig := -1
var _t := 0.0
var _mood := -1


func setup(v: Node3D, w: Dictionary, px: Variant) -> void:
	view = v
	world = w
	pixel = px
	name = "map_figures"
	refresh(true)


func _process(delta: float) -> void:
	_t += delta
	if _t > 0.25:
		_t = 0.0
		refresh(false)


func refresh(first: bool) -> void:
	var sig := hash([world.get("flags", {}), (world.get("party", []) as Array).size()])
	if sig == _sig or view == null:
		return
	_sig = sig
	for f: Dictionary in Figures.list(world):
		var id := str(f["id"])
		var want := Figures.present(world, f)
		if want and not _made.has(id):
			_made[id] = _build(f)
		elif not want and _made.has(id):
			_made[id].queue_free()
			_made.erase(id)
	_refresh_mood(first)


func _build(f: Dictionary) -> Node3D:
	var cell := Vector2i(int(f["cell"][0]), int(f["cell"][1]))
	var p := Vector2(cell.x + 0.5, cell.y + 0.5 + FOOT)
	var out := Node3D.new()
	out.position = Vector3(p.x, view.ground_at(p), p.y)
	view.sorted.add_child(out)
	if bool(f.get("beam", false)):
		out.add_child(_beam())
	if not f.has("look"):
		return out  # 빛줄기만(닻 카스는 생물로 선다)
	var src := Node.new()  # 겉모습 계산용(생물 아님)
	src.set_meta("monster", "figure")
	src.set_meta("art", {"doll": f["look"]})
	var lk := Cutout.look(src)
	if bool(f.get("amber", true)):
		lk = _amber_look(lk)
		lk["key"] = str(lk["key"]) + ":amber"
	src.free()
	var vp := SubViewport.new()
	vp.transparent_bg = true
	vp.own_world_3d = true
	vp.render_target_update_mode = SubViewport.UPDATE_ONCE
	vp.canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST
	out.add_child(vp)
	var rig: Node3D = Doll.new()
	var size := float(f.get("size", 1.0))
	rig.dot = Actor.CUT_K * size / Actor.PIXEL_DOT_PX
	vp.add_child(rig)
	rig.apply_look(lk)
	vp.size = rig.canvas_px()
	var fc: Array = f.get("facing", [0, 1])
	rig.set_facing(Facing8.from_dir(Vector2i(int(fc[0]), int(fc[1]))))
	var ps: Array = f.get("pose", ["idle", 0.0])
	rig.play(str(ps[0]))
	rig.anim_t = float(ps[1])
	rig.pose(str(ps[0]), float(ps[1]))
	rig.set_process(false)  # 멈춘 사람
	var body := Node3D.new()
	body.scale = Vector3(1, V.UPRIGHT, 1)
	out.add_child(body)
	var sp := Sprite3D.new()
	sp.texture = vp.get_texture()
	Kit3D.setup_sprite(sp, Actor.PIXEL_DOT_PX / V.T)
	var sz := Vector2(vp.size)
	var foot: float = rig.foot_px()
	sp.position = (Vector3(0, sz.y * 0.5 - foot, 0) + Kit3D.footprint_shift(4.0)) * Actor.PIXEL_DOT_PX / V.T
	var amber := bool(f.get("amber", true))
	var k: Color = view._tint(cell)
	sp.modulate = Color(AMBER.r * k.r, AMBER.g * k.g, AMBER.b * k.b) if amber else k
	body.add_child(sp)
	if Kit3D.cast_strength > 0.0:
		var at := Vector2(sz.x * 0.5, sz.y - foot)
		out.add_child(Kit3D.make_cast_shadow(sp, at, sz, Actor.PIXEL_DOT_PX / V.T, false))
	return out


## 모습의 색 전부(살·머리·옷·갑옷·무기 — "#rrggbb" 글)를 호박빛으로 당긴다
static func _amber_look(v: Variant) -> Variant:
	if v is Dictionary:
		var out := {}
		for k: Variant in v:
			out[k] = _amber_look(v[k])
		return out
	if v is Array:
		return (v as Array).map(_amber_look)
	if v is String and (v as String).length() == 7 and (v as String).begins_with("#"):
		var c := Color(v as String)
		var lum := 0.45 + 0.75 * c.get_luminance()
		return "#" + c.lerp(Color(RESIN.r * lum, RESIN.g * lum, RESIN.b * lum), 0.72).to_html(false)
	return v


## 하늘의 해(서쪽)까지 이어진 빛줄기: 카메라 평면 안에서 왼쪽 위로 뻗는 두 겹 띠
func _beam() -> Node3D:
	var r := Vector3.RIGHT
	var u := Vector3(0, 0.625, -0.78)
	var dir := (r * -0.72 + u * 0.69).normalized()
	var side := (r * 0.69 + u * 0.72).normalized()
	var im := ImmediateMesh.new()
	for q: Array in [[0.16, 0.7, Color(1.0, 0.72, 0.3, 0.34)], [0.05, 0.22, Color(1.0, 0.93, 0.7, 0.6)]]:
		im.surface_begin(Mesh.PRIMITIVE_TRIANGLE_STRIP)
		for i in 13:
			var t := i / 12.0
			var c: Color = q[2]
			c.a *= (1.0 - t * t) * minf(1.0, t * 8.0 + 0.4)
			var w := lerpf(q[0], q[1], t)
			for s: float in [-1.0, 1.0]:
				im.surface_set_color(c)
				im.surface_add_vertex(u * 0.9 + dir * 15.0 * t + side * w * s)
		im.surface_end()
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	m.vertex_color_use_as_albedo = true
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.no_depth_test = true
	m.render_priority = 20
	var mi := MeshInstance3D.new()
	mi.name = "Beam"
	mi.mesh = im
	mi.material_override = m
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return mi


func _refresh_mood(first: bool) -> void:
	var list: Array = view.art().get("moods", [])
	var now := -1
	for i in list.size():
		if Dialogue.requires_met(world, list[i].get("when", [])):
			now = i
	if now == _mood:
		return
	_mood = now
	if pixel == null:
		return
	var post: ShaderMaterial = pixel._post
	var base := float(ScreenLook.get_look(str(pixel.look)).get("post", {}).get("exposure", 1.0))
	var to := base * (float(list[now].get("exposure", 1.0)) if now >= 0 else 1.0)
	if first:
		post.set_shader_parameter("exposure", to)
		return
	if now >= 0 and list[now].has("sfx"):
		Sfx.play(str(list[now]["sfx"]))
	var from: Variant = post.get_shader_parameter("exposure")
	create_tween().tween_method(func(v: float) -> void: post.set_shader_parameter("exposure", v), float(from) if from != null else base, to, MOOD_SEC)

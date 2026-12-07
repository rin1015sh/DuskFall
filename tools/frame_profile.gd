extends SceneTree
## 프레임 시간 측정: 실제 게임 화면(battle_scene)을 띄워 N프레임 동안 프레임마다 걸린 시간을 잰다.
## 화면이 필요하다(GPU 없는 컨테이너는 xvfb + 소프트웨어 렌더러 — GPU 시간은 참고만, CPU 시간이 기준).
##   xvfb-run -a godot --path . --rendering-driver opengl3 -s res://tools/frame_profile.gd -- --map=fallen_watch --pf_frames=240
## 게임 인자(--map·--pixel_light=0 …)는 그대로 넘긴다. --pf_warm=<워밍업 프레임>, --pf_frames=<잴 프레임>,
## --pf_walk=1이면 재는 동안 고른 캐릭터를 왕복으로 걷게 한다(걷기·따라가는 카메라·탐험 틱 포함).
## 결과: 프레임 시간(평균·95%·최대), 스크립트 처리 시간, 그리기 호출·물체·삼각형 수, 노드 수, 뷰포트별 렌더 CPU/GPU 시간.

var _scene: Node
var _n := 0
var _warm := 60
var _frames := 240
var _walk := false
var _t_last := 0
var _ft: PackedFloat64Array = []
var _proc: PackedFloat64Array = []
var _draw: PackedFloat64Array = []
var _obj: PackedFloat64Array = []
var _prim: PackedFloat64Array = []
var _vp_cpu := {}
var _vp_gpu := {}
var _vps: Array = []
var _walk_dir := 1
var _live := false


func _initialize() -> void:
	for a: String in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		var v: String = kv[1] if kv.size() > 1 else "1"
		match kv[0]:
			"pf_warm": _warm = int(v)
			"pf_frames": _frames = int(v)
			"pf_walk": _walk = v != "0"
			"pf_live": _live = v != "0"
	Engine.max_fps = 0
	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	var t0 := Time.get_ticks_msec()
	_scene = load("res://scenes/battle/battle_scene.tscn").instantiate()
	root.add_child(_scene)
	print("로딩 %d ms" % (Time.get_ticks_msec() - t0))
	# 노드 처리 시간(스크립트 _process 전체): 맨 먼저 도는 노드와 맨 나중 도는 노드 사이
	_first = Marker.new()
	_first.process_priority = -100000
	_last = Marker.new()
	_last.process_priority = 100000
	root.add_child(_first)
	root.add_child(_last)


class Marker extends Node:
	var t := 0
	func _process(_d: float) -> void:
		t = Time.get_ticks_usec()


var _first: Marker
var _last: Marker
var _span: PackedFloat64Array = []


func _process(_delta: float) -> bool:
	_n += 1
	var now := Time.get_ticks_usec()
	if _n == _warm:
		_collect_viewports(root)
		for vp: Viewport in _vps:
			RenderingServer.viewport_set_measure_render_time(vp.get_viewport_rid(), true)
	if _n > _warm and _n <= _warm + _frames:
		_ft.append((now - _t_last) / 1000.0)
		_proc.append(Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0)
		_span.append((_last.t - _first.t) / 1000.0)
		_draw.append(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME))
		_obj.append(Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME))
		_prim.append(Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME))
		for vp: Viewport in _vps:
			if not is_instance_valid(vp):
				continue
			var rid := vp.get_viewport_rid()
			var key := _vp_name(vp)
			_vp_cpu[key] = float(_vp_cpu.get(key, 0.0)) + RenderingServer.viewport_get_measured_render_time_cpu(rid)
			_vp_gpu[key] = float(_vp_gpu.get(key, 0.0)) + RenderingServer.viewport_get_measured_render_time_gpu(rid)
			if _n == _warm + 1:
				var dc3 := RenderingServer.viewport_get_render_info(rid, RenderingServer.VIEWPORT_RENDER_INFO_TYPE_VISIBLE, RenderingServer.VIEWPORT_RENDER_INFO_DRAW_CALLS_IN_FRAME)
				var ob3 := RenderingServer.viewport_get_render_info(rid, RenderingServer.VIEWPORT_RENDER_INFO_TYPE_VISIBLE, RenderingServer.VIEWPORT_RENDER_INFO_OBJECTS_IN_FRAME)
				var dc2 := RenderingServer.viewport_get_render_info(rid, RenderingServer.VIEWPORT_RENDER_INFO_TYPE_CANVAS, RenderingServer.VIEWPORT_RENDER_INFO_DRAW_CALLS_IN_FRAME)
				print("  뷰포트 %-36s 3D 그리기 %d(물체 %d)  2D 그리기 %d" % [key, dc3, ob3, dc2])
		if _walk and _n % 40 == 0:
			_step_walk()
		if _live and _n % 90 == 1:
			_live_walk()
	_t_last = now
	if _n == _warm + _frames and "--pf_parts=1" in OS.get_cmdline_user_args():
		_time_parts()
	if _n > _warm + _frames:
		if "--pf_hb=1" in OS.get_cmdline_user_args():
			if hb_probe():
				return false
		if "--pf_ui=1" in OS.get_cmdline_user_args():
			if _ui_step():
				return false
		_report()
		return true
	return false


func _step_walk() -> void:
	var sel: Variant = _scene.get("selected")
	var ex: Variant = _scene.get("explore")
	if sel == null or ex == null:
		return
	for i in 3:
		ex.step_dir(sel, Vector2i(_walk_dir, 0))
	_walk_dir = -_walk_dir
	_scene.set("follow", true)
	_scene.call("_refresh")


## --pf_live=1: 실제 게임처럼 시간에 따라 걷는다(Exploration.walk_to — 파티가 따라오고 적이 순찰). 90프레임마다 6칸 앞뒤로.
func _live_walk() -> void:
	var sel: Variant = _scene.get("selected")
	var ex: Variant = _scene.get("explore")
	if sel == null or ex == null:
		return
	var g: Node = _scene.get("world")["grid"]
	var here: Vector2i = g.cell_of(sel)
	for k in [6, 5, 4, 3, -6, -5, -4, -3]:
		var to := here + Vector2i(k * _walk_dir, 0)
		if g.in_bounds(to) and ex.walk_to(sel, to):
			break
	_walk_dir = -_walk_dir
	_scene.set("follow", true)


func _collect_viewports(n: Node) -> void:
	if n is Viewport:
		_vps.append(n)
	for c: Node in n.get_children():
		_collect_viewports(c)


func _vp_name(vp: Viewport) -> String:
	if vp == root:
		return "root"
	var p := vp.get_parent()
	return "%s/%s" % [p.name if p != null else "?", vp.name]


static func _stats(a: PackedFloat64Array) -> String:
	if a.is_empty():
		return "-"
	var s := a.duplicate()
	s.sort()
	var sum := 0.0
	for v: float in s:
		sum += v
	return "평균 %.2f  95%% %.2f  최대 %.2f" % [sum / s.size(), s[int(s.size() * 0.95)], s[s.size() - 1]]


func _report() -> void:
	print("프레임 시간 ms   ", _stats(_ft))
	print("노드 _process ms  ", _stats(_span))
	print("그리기 호출      ", _stats(_draw))
	print("물체             ", _stats(_obj))
	print("삼각형           ", _stats(_prim))
	print("노드 %d  뷰포트 %d" % [Performance.get_monitor(Performance.OBJECT_NODE_COUNT), _vps.size()])
	if "--pf_nodes=1" in OS.get_cmdline_user_args():
		count_nodes()
	var groups := {}
	for k: String in _vp_cpu.keys():
		var g := k
		if k.contains("SubViewport") or k.contains("@SubViewport"):
			g = k.get_slice("/", 1).rstrip("0123456789@") if false else k
		groups[g] = [float(_vp_cpu[k]) / _frames, float(_vp_gpu[k]) / _frames]
	var keys := groups.keys()
	keys.sort_custom(func(a: String, b: String) -> bool: return groups[a][0] + groups[a][1] > groups[b][0] + groups[b][1])
	var shown := 0
	var rest_c := 0.0
	var rest_g := 0.0
	for k: String in keys:
		if shown < 8:
			print("  뷰포트 %-40s CPU %.2f  GPU %.2f ms" % [k, groups[k][0], groups[k][1]])
		else:
			rest_c += groups[k][0]
			rest_g += groups[k][1]
		shown += 1
	if shown > 8:
		print("  나머지 %d개 뷰포트 합 CPU %.2f  GPU %.2f ms" % [shown - 8, rest_c, rest_g])


## --pf_nodes=1: 노드 종류별 개수(무엇이 많은지)
func count_nodes() -> void:
	var cnt := {}
	var st: Array = [root]
	while not st.is_empty():
		var n: Node = st.pop_back()
		var k := n.get_class()
		if n is MeshInstance3D and (n as MeshInstance3D).mesh != null:
			k += ":" + (n as MeshInstance3D).mesh.get_class()
		if n is Node3D and n.has_meta("kit_id"):
			var kid: String = str(n.get_meta("kit_id"))
			k = "kit " + kid.get_slice("_", 0) + "_" + kid.get_slice("_", 1)
		elif n is Sprite3D:
			var sp := n as Sprite3D
			var tp: String = sp.texture.resource_path.get_file().get_slice(".", 0) if sp.texture != null else "?"
			var mat := "shader" if sp.material_override != null else "std"
			k = "Sprite3D %s vis=%s layer=%d %s" % [mat, sp.visible, sp.layers, tp.rstrip("0123456789_").left(14)]
		elif n.get_parent() != null:
			k += " <" + n.get_parent().get_class() + ">"
		cnt[k] = int(cnt.get(k, 0)) + 1
		st.append_array(n.get_children())
	var ks := cnt.keys()
	ks.sort_custom(func(a: String, b: String) -> bool: return cnt[a] > cnt[b])
	for i in mini(45, ks.size()):
		print("  %6d  %s" % [cnt[ks[i]], ks[i]])


## --pf_parts=1: 걸음 한 번(_refresh)의 부분별 시간(각 5회 평균)
func _time_parts() -> void:
	var sc := _scene
	var w: Dictionary = sc.get("world")
	var sel: Node = sc.get("selected")
	var parts := {
		"step_dir": func() -> void: sc.get("explore").step_dir(sel, Vector2i(_walk_dir, 0)); _walk_dir = -_walk_dir,
		"info_card": func() -> void: sc.call("_update_info_card"),
		"views.sync": func() -> void:
			for v: Node in sc.get("views").values():
				v.sync(),
		"order+party": func() -> void:
			for ch: Node in sc.get("order_box").get_children():
				ch.queue_free()
			for c: Node in w["turns"].order:
				sc.get("order_box").add_child(sc.call("_order_portrait", c, false))
			for ch: Node in sc.get("party_box").get_children():
				ch.queue_free()
			for c: Node in sc.get("party"):
				sc.get("party_box").add_child(sc.call("_party_card", c)),
		"hotbar": func() -> void: sc.get("hotbar").show_for(w, sel, true, sc.call("_explore_buttons")),
		" hb.list_for": func() -> void: load("res://scripts/rules/actions.gd").list_for(w, sel, true),
		" hb.unavail+tip": func() -> void:
			var A: Variant = load("res://scripts/rules/actions.gd")
			var AI: Variant = load("res://scenes/ui/action_info.gd")
			var l: Dictionary = A.list_for(w, sel, true)
			for sec: String in l.keys():
				for k: String in l[sec]:
					A.unavailable(w, sel, k, true)
					AI.tooltip(w, sel, k, true),
		"map_view.refresh": func() -> void:
			var mv: Node = sc.get("map_view")
			mv.profile_on = true
			mv.refresh()
			mv.profile_on = false
			pass,
		"explore.tick": func() -> void: sc.get("explore").tick(),
		" turns.tick": func() -> void: w["turns"].tick(),
		"  begin_turn*": func() -> void:
			for c: Node in w["grid"].creatures():
				if not c.dead:
					w["turns"].begin_turn(c),
		"  turn_end sig": func() -> void:
			for c: Node in w["grid"].creatures():
				root.get_node("EventBus").on_turn_end.emit(c),
		"  tick_cond": func() -> void:
			for c: Node in w["grid"].creatures():
				c.tick_conditions(),
		"  surfaces.end_round": func() -> void: w["surfaces"].end_round(),
		"  round_start sig": func() -> void: root.get_node("EventBus").on_round_start.emit(),
		"  round_end sig": func() -> void: root.get_node("EventBus").on_round_end.emit(),
		" zone_rewards": func() -> void: sc.get("explore").check_zone_rewards(),
		" decay": func() -> void: sc.get("explore")._decay_awareness(),
		"_refresh 전체": func() -> void: sc.call("_refresh"),
		"걸음+_refresh": func() -> void:
			var mv: Node = sc.get("map_view")
			mv.profile.clear()
			mv.profile_on = true
			var t0 := Time.get_ticks_usec()
			sc.get("explore").step_dir(sel, Vector2i(_walk_dir, 0))
			var t1 := Time.get_ticks_usec()
			_walk_dir = -_walk_dir
			sc.call("_refresh")
			mv.profile_on = false
			print("    걸음 %.1f ms, _refresh %.1f ms " % [(t1 - t0) / 1000.0, (Time.get_ticks_usec() - t1) / 1000.0], mv.profile),
	}
	for k: String in parts.keys():
		var t0 := Time.get_ticks_usec()
		for i in 5:
			(parts[k] as Callable).call()
		print("  %-18s %.2f ms" % [k, (Time.get_ticks_usec() - t0) / 5000.0])
	# 걸음 바로 뒤 부분별(걸음마다 무엇이 비싼가)
	var acc := {}
	for i in 5:
		sc.get("explore").step_dir(sel, Vector2i(_walk_dir, 0))
		_walk_dir = -_walk_dir
		for k: String in ["views.sync", "order+party", "hotbar", "map_view.refresh"]:
			var t0 := Time.get_ticks_usec()
			(parts[k] as Callable).call()
			acc[k] = float(acc.get(k, 0.0)) + (Time.get_ticks_usec() - t0) / 5000.0
	print("  걸음 뒤: ", acc)


## --pf_ui=1: 화면 UI 조각을 하나씩 숨겨 2D 그리기 호출이 얼마나 주는지(맨 위 Control·CanvasLayer 자식마다)
var _ui_list: Array = []
var _ui_i := -1
var _ui_base := -1


func _ui_dc() -> int:
	return RenderingServer.viewport_get_render_info(root.get_viewport_rid(), RenderingServer.VIEWPORT_RENDER_INFO_TYPE_CANVAS, RenderingServer.VIEWPORT_RENDER_INFO_DRAW_CALLS_IN_FRAME)


func _ui_step() -> bool:
	if _ui_i == -1:
		# 깊이 4까지의 Control(화면 UI 조각)
		var st: Array = [[_scene, 0]]
		while not st.is_empty():
			var e: Array = st.pop_back()
			var n: Node = e[0]
			for c: Node in n.get_children():
				var dep: int = e[1]
				if c is Control and (c as Control).visible and not (c is SubViewportContainer):
					dep += 1
					_ui_list.append(c)
				if dep < 4 and (c is Control or c is CanvasLayer or c == _scene or c is Node and not (c is Node3D) and not (c is Viewport)):
					st.append([c, dep])
		_ui_base = _ui_dc()
		print("UI 2D 그리기 전체 %d — 숨겼을 때 줄어드는 수:" % _ui_base)
		_ui_i = 0
		_frames_wait = 2
		if not _ui_list.is_empty():
			(_ui_list[0] as CanvasItem).visible = false
		return true
	_frames_wait -= 1
	if _frames_wait > 0:
		return true
	var c: CanvasItem = _ui_list[_ui_i]
	var d := _ui_base - _ui_dc()
	if d > 10:
		print("  %4d  %s (%s) <%s>" % [d, c.name, c.get_class(), c.get_parent().name])
	c.visible = true
	_ui_i += 1
	if _ui_i >= _ui_list.size():
		return false
	(_ui_list[_ui_i] as CanvasItem).visible = false
	_frames_wait = 2
	return true


var _frames_wait := 0


## --pf_hb=1: 단축 막대 칸 안 요소 종류별로 숨겨 2D 그리기 호출 비교
var _hb_step := -1
var _hb_kinds := ["Label", "ActionIcons", "TextureRect", "Glyph", "CostDot", "Button"]
func hb_probe() -> bool:
	var hb: Node = _scene.get("hotbar")
	if _hb_step == -1:
		_ui_base = _ui_dc()
		print("단축 막대 포함 2D 그리기 %d" % _ui_base)
		_hb_step = 0
		_frames_wait = 0
	if _frames_wait > 0:
		_frames_wait -= 1
		return true
	if _hb_step > 0:
		print("  %-12s 숨기면 −%d" % [_hb_kinds[_hb_step - 1], _ui_base - _ui_dc()])
		_hb_set(hb, _hb_kinds[_hb_step - 1], true)
	if _hb_step >= _hb_kinds.size():
		return false
	_hb_set(hb, _hb_kinds[_hb_step], false)
	_hb_step += 1
	_frames_wait = 2
	return true


func _hb_set(n: Node, kind: String, vis: bool) -> void:
	for c: Node in n.get_children():
		var cls: String = c.get_class()
		var sc: Script = c.get_script()
		var sname := ""
		if sc != null:
			sname = sc.resource_path.get_file().get_basename()
			if sc.get_global_name() != "":
				sname = sc.get_global_name()
		var match_kind := cls == kind
		if kind == "ActionIcons":
			match_kind = sc != null and sc.resource_path.contains("action_icons")
		elif kind == "Glyph" or kind == "CostDot":
			match_kind = sc != null and cls == "Control" and not sc.resource_path.contains("action_icons") and ((c as Control).size.x < 12) == (kind == "CostDot")
		if kind == "Button" and c is Button:
			(c as Button).flat = not vis
		elif match_kind and c is CanvasItem:
			(c as CanvasItem).self_modulate.a = 1.0 if vis else 0.0
			(c as CanvasItem).visible = vis
		_hb_set(c, kind, vis)

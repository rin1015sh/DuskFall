extends RefCounted
## 우두머리 연출(scripts/rules/boss.gd — EventBus.on_contraption을 vfx_contraptions가 넘겨준다). 새 그림 없이 있는 바닥 고리·맞음 효과로:
##   omen 예고: 표시된 칸에 피해 종류 빛이 드문드문 솟고 낮은 떨림(칸 색은 highlights.gd가 붉게 숨쉬게) · omen_land 떨어짐: 칸마다 그 종류의 맞음 효과와 큰 흔들림
##   phase 단계 전환: 몸 둘레로 큰 바닥 고리 + 흔들림 + 한순간 멈춤 · unward 수호막 풀림: 작은 비전 고리

const Contraptions := preload("res://scenes/battle/vfx_contraptions.gd")
## 바닥 고리가 없는 피해 종류 → 있는 고리
const FAM := {"force": "arcane", "psychic": "arcane", "bludgeoning": "thunder", "slashing": "thunder", "piercing": "thunder"}


static func on_event(fx: Node, scene: Node, ctx: Dictionary) -> void:
	var m: Variant = ctx.get("creature")
	var types: Array = ctx.get("types", [])
	var type := str(types[0]) if not types.is_empty() else "arcane"
	var fam := str(FAM.get(type, type))
	match str(ctx["kind"]):
		"phase":
			if m is Node and scene.views.has(m):
				fx.area_burst("thunder", fx._foot(m), 3.0)
				fx.hitstop(0.12)
			fx.shake(0.35)
			Sfx.play("door_open")
		"rewind":
			_rewind(fx, scene)
		"unward":
			if m is Node and scene.views.has(m):
				fx.area_burst(fam, fx._foot(m), 1.6)
			fx.shake(0.12)
		"aura":  # 몬스터 오라에 닿은 칸마다(monster_traits.gd)
			for c: Vector2i in ctx["cells"]:
				fx._play("hit_fire" if type == "fire" else "hit_thunder", Contraptions._ground(scene.map_view, c), {"scale": 0.6, "depth": true})
		"tunnel":  # 땅속으로 파고들어 솟는다
			fx.shake(0.22)
			for c: Vector2i in ctx["cells"]:
				fx.area_burst("thunder", Contraptions._ground(scene.map_view, c), 1.2)
		"omen":
			fx.shake(0.1)
			for c: Vector2i in thin(ctx["cells"], 12):
				fx._play("hit_thunder", Contraptions._ground(scene.map_view, c), {"scale": 0.4, "delay": 0.05 * ((c.x * 3 + c.y) % 7)})
		"omen_land":
			fx.shake(0.4)
			var i := 0
			for g: Array in groups(ctx["cells"]):
				if i < 4:
					var at: Vector3 = g[0]
					at.y = scene.map_view.ground_at(Vector2(at.x, at.z))
					fx.area_burst(fam, at, g[1])
				i += 1
			for c: Vector2i in thin(ctx["cells"], 16):
				fx._play("hit_fire" if type == "fire" else "hit_thunder", Contraptions._ground(scene.map_view, c), {"scale": 0.75, "delay": 0.03 * ((c.x + c.y * 3) % 6), "depth": true})


## 되풀이하는 싸움이 처음으로 되감긴다(time_loop.gd): 하얗게 번쩍하는 사이에 모두 처음 자리에 선다. 이 신호는 되감기 바로 앞에 온다
static func _rewind(fx: Node, scene: Node) -> void:
	Sfx.play("far_bell")
	fx.shake(0.45)
	var layer := CanvasLayer.new()
	layer.layer = 50
	var veil := ColorRect.new()
	veil.color = Color(0.82, 0.9, 1.0, 0.92)
	veil.set_anchors_preset(Control.PRESET_FULL_RECT)
	veil.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(veil)
	scene.add_child(layer)
	var tw := layer.create_tween()
	tw.tween_interval(0.15)
	tw.tween_property(veil, "color:a", 0.0, 1.1).set_trans(Tween.TRANS_SINE)
	tw.tween_callback(layer.queue_free)
	(func() -> void:
		scene._refresh()
		for v: Node in scene.views.values():
			v.stand_now()).call_deferred()


## 칸이 많으면 n칸 안팎으로 솎는다
static func thin(cells: Array, n: int) -> Array:
	var step := maxi(1, int(ceil(cells.size() / float(n))))
	var out: Array = []
	for i in range(0, cells.size(), step):
		out.append(cells[i])
	return out


## 이어진 칸 덩이마다 [가운데, 반지름] — 바닥 고리 하나씩
static func groups(cells: Array) -> Array:
	var left := {}
	for c: Vector2i in cells:
		left[c] = true
	var out: Array = []
	while not left.is_empty():
		var open: Array = [left.keys()[0]]
		left.erase(open[0])
		var sum := Vector2.ZERO
		var n := 0
		while not open.is_empty():
			var c: Vector2i = open.pop_back()
			sum += Vector2(c)
			n += 1
			for d: Vector2i in [Vector2i.RIGHT, Vector2i.LEFT, Vector2i.UP, Vector2i.DOWN]:
				if left.has(c + d):
					left.erase(c + d)
					open.append(c + d)
		out.append([sum / n, clampf(sqrt(n / PI), 0.8, 5.0)])
	return out.map(func(g: Array) -> Array: return [Vector3(g[0].x + 0.5, 0, g[0].y + 0.5), g[1]])

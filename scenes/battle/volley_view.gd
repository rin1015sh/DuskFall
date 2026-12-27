extends Node3D
## 멈춘 전장의 화살과 불길(그림만 — 규칙은 scripts/rules/volleys.gd, 2026-12-27): 줄 위에 떠 있다가, 등이 켜지면 마저 날아간다.

const Volleys := preload("res://scripts/rules/volleys.gd")
const V := preload("res://scenes/battle/view3d.gd")
const Vfx := preload("res://scenes/battle/vfx.gd")
const PFX := preload("res://scenes/battle/pixel_fx.gd")
const SPEED := 16.0  # 초당 칸
const AMBER := Color(1.5, 1.2, 0.8)

var s: Node
var _made := {}  # 줄 id → [그림…]


func _init(scene: Node) -> void:
	s = scene
	name = "volley_view"


func _ready() -> void:
	EventBus.on_contraption.connect(_on_event)
	_build.call_deferred()


func _build() -> void:
	if s.get("map_view") == null or s.map_view == null:
		return
	for e: Dictionary in Volleys.list(s.world):
		var id := str(e["id"])
		if _made.has(id) or Volleys.spent(s.world, id):
			continue
		_made[id] = []
		for c: Vector2i in Volleys.cells(e):
			var h := absi(hash(c))
			if str(e["kind"]) == "arrow":
				for k in 2 + h % 2:
					_made[id].append(_arrow(c, int(e["dir"]), h / (7 + k * 31)))
			else:
				_made[id].append(_flame(c, h))


func _arrow(c: Vector2i, dir: int, h: int) -> Sprite3D:
	var sp := Sprite3D.new()
	sp.pixel_size = PFX.DOT
	sp.shaded = false
	sp.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	sp.texture = Vfx.arrow_texture((0 if dir > 0 else Vfx.ARROW_DIRS / 2) - (h % 3 - 1) * dir)
	sp.modulate = AMBER
	sp.basis = s.vfx._cam_basis()
	_put(sp, c, 0.15 + float(h % 70) / 100.0, 0.7 + float(h / 70 % 90) / 100.0, h)
	return sp


func _flame(c: Vector2i, h: int) -> Sprite3D:
	var sp: Sprite3D = PFX.make("ground_fire", {"cam_basis": s.vfx._cam_basis(), "flip": h % 2 == 0})
	sp.frame = h % maxi(1, sp.hframes * sp.vframes)
	sp.modulate = AMBER
	_put(sp, c, 0.2 + float(h % 60) / 100.0, 0.25 + float(h / 60 % 70) / 100.0, h)
	return sp


func _put(sp: Sprite3D, c: Vector2i, fx: float, up: float, h: int) -> void:
	add_child(sp)
	var p := Vector2(c.x + fx, c.y + 0.2 + float(h / 900 % 60) / 100.0)
	sp.position = Vector3(p.x, s.map_view.ground_at(p) + up, p.y)


func _on_event(ctx: Dictionary) -> void:
	if str(ctx.get("kind", "")) != "volley" or not _made.has(str(ctx["id"])):
		return
	var cells: Array = ctx["cells"]
	var dir := float(ctx["dir"])
	var end: float = cells.map(func(c: Vector2i) -> float: return c.x + (1.5 if dir > 0.0 else -0.5)).reduce(func(a: float, b: float) -> float: return maxf(a, b) if dir > 0.0 else minf(a, b))
	var fire := str(ctx["type"]) == "fire"
	Sfx.play("fire" if fire else "arrow_shot")
	for i in 2 if not fire else 0:
		get_tree().create_timer(0.08 * (i + 1)).timeout.connect(func() -> void: Sfx.play("arrow_shot"))
	s.vfx.shake(0.1)
	for sp: Sprite3D in _made[str(ctx["id"])]:
		var far := absf(end - sp.position.x)
		var tw := sp.create_tween()
		tw.tween_property(sp, "modulate", Color.WHITE, 0.08)
		var sec := far / (SPEED * (0.55 if fire else 1.0))
		tw.tween_property(sp, "position", Vector3(end, s.map_view.ground_at(Vector2(end, sp.position.z)) + 0.12, sp.position.z), sec).set_trans(Tween.TRANS_LINEAR)
		tw.tween_property(sp, "modulate:a", 0.0, 0.25 if fire else 2.5)
		tw.tween_callback(sp.queue_free)
	_made.erase(str(ctx["id"]))

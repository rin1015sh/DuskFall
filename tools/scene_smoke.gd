extends SceneTree
## 게임 화면(battle_scene) 연기 시험: 화면 없이 실제 씬을 띄워 N프레임 돌리고 판정 기록 지문을 낸다.
## battle_scene을 나누거나 고친 뒤 같은 인자로 전후 지문이 같은지 본다(캡처보다 훨씬 빠름 — 헤드리스).
##   godot --headless --path . -s res://tools/scene_smoke.gd -- --autoplay --seed=7 --fast --smoke_frames=3000
## 게임 인자는 그대로 넘긴다. --smoke_frames=<프레임>(기본 3000) — 전투가 끝나면 일찍 멈춘다.
## 결과: 굴림 수·판정 기록 해시·라운드·결과·생물별 HP.

var _scene: Node
var _n := 0
var _frames := 3000


func _initialize() -> void:
	for a: String in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		if kv[0] == "smoke_frames" and kv.size() > 1:
			_frames = int(kv[1])
	Engine.max_fps = 0
	_scene = load("res://scenes/battle/battle_scene.tscn").instantiate()
	root.add_child(_scene)


func _process(_delta: float) -> bool:
	_n += 1
	var world: Variant = _scene.get("world")
	var tm: Variant = world.get("turns") if world is Dictionary else null
	var done: bool = tm != null and str(tm.get("result")) != "" and not bool(tm.get("in_combat"))
	if _n < _frames and not done:
		return false
	var dice: Node = root.get_node("Dice")
	var lines: PackedStringArray = []
	for e: Dictionary in dice.roll_log:
		lines.append(str(e))
	print("프레임 %d · 굴림 %d · 해시 %s" % [_n, lines.size(), "\n".join(lines).md5_text()])
	if tm != null:
		print("라운드 %s · 결과 '%s' · 전투 %s" % [str(tm.get("round_number")), str(tm.get("result")), str(tm.get("in_combat"))])
	for c: Node in _creatures():
		print("  %s hp %s" % [c.name, str(c.get("hp"))])
	return true


func _creatures() -> Array:
	var out: Array = []
	for n: Node in _scene.find_children("*", "", true, false):
		if n.get("hp") != null and n.get("team") != null:
			out.append(n)
	return out

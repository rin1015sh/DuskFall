extends Node
## 늘 손에 무언가를 들고 있는 사람(인형 데이터 art.doll.tool = doll_tools.gd의 동작 이름 — 등을 든 행렬, 2026-12-27).

const Tools := preload("res://scenes/battle/doll_tools.gd")

var s: Node
var _t := 0.0


func _init(scene: Node) -> void:
	s = scene
	name = "held_tools"


func _process(dt: float) -> void:
	_t -= dt
	if _t > 0.0:
		return
	_t = 0.4
	for c: Node in s.views:
		var v: Node = s.views[c]
		if is_instance_valid(c) and is_instance_valid(v) and c.has_meta("art") and v._rig != null and not v._rig.has_meta("life_tools"):
			var tool := str((c.get_meta("art") as Dictionary).get("doll", {}).get("tool", ""))
			if tool != "":
				Tools.show(v._rig, tool)

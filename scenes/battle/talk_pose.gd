extends RefCounted
## 대화 몸짓(2026-12-25, 기획서 8-4 1순위): 노드가 바뀔 때 말하는 사람이 필드에서 몸짓을 한다. 규칙·시간은 건드리지 않는다.
##   노드 pose(대화 데이터) = say_a·say_b(말하기) nod(끄덕) shake(젓기) fold(팔짱) point(가리킴) bow(절) startle(놀람) none(가만히)
##   pose가 없으면 말하는 노드는 say_a·say_b를 번갈아, 지문만 있는 노드(괄호로 끝나는 글)는 가만히.

const POSES := ["say_a", "say_b", "nod", "shake", "fold", "point", "bow", "startle"]
const STILL := ["idle", "say_a", "say_b", "nod", "shake", "fold", "point", "bow", "startle"]


static func of_node(n: Dictionary, turn: int) -> String:
	if n.has("pose"):
		return "" if str(n["pose"]) == "none" else str(n["pose"])
	var ko := str((n.get("text", {}) as Dictionary).get("ko", "")).strip_edges()
	if ko == "" or (ko.begins_with("(") and ko.ends_with(")") and ko.count("(") == 1):
		return ""
	return "say_a" if turn % 2 == 0 else "say_b"


## 이 사람이 몸짓을 할 수 있으면 한다(앉거나 누운 사람·일하는 사람·짐승은 그대로)
static func play(view: Node, pose: String) -> bool:
	if pose == "" or view == null or not is_instance_valid(view) or view._rig == null or view.is_moving():
		return false
	if not str(view._rig.anim) in STILL or str(view._rig.rest_anim) != "idle":
		return false
	view.play_motion(pose)
	return true

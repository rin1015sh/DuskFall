extends RefCounted
## 창이 열릴 때와 장비를 낄 때의 짧은 움직임(2027-01-02). 입력은 기다리지 않는다 — 그림만 옅은 데서 또렷해지고, 누르기는 처음부터 된다.
## 닫기는 곧바로(되돌아가는 동작이 늦으면 답답하다). 판정 창처럼 제 연출이 있는 창은 건드리지 않는다.

const OPEN_SEC := 0.1
const FLASH_SEC := 0.28
const OWN := ["roll_window.gd"]  # 제 연출이 있는 창


## 뿌리에 붙는 창마다 열림 연출을 건다(scene_hud가 한 번 부른다)
static func watch(root: Node) -> void:
	for ch: Node in root.get_children():
		_hook(ch)
	root.child_entered_tree.connect(_hook)


static func is_window(n: Node) -> bool:
	var sc: Variant = n.get_script()
	if not n is Control or not sc is Script:
		return false
	var f := (sc as Script).resource_path.get_file()
	return (f.ends_with("_window.gd") or f == "character_sheet.gd") and not f in OWN


static func _hook(n: Node) -> void:
	if not is_window(n) or n.has_meta("ui_motion"):
		return
	n.set_meta("ui_motion", true)
	(n as Control).visibility_changed.connect(arrive.bind(n))


static func arrive(w: Control) -> void:
	if not w.is_visible_in_tree():
		return
	w.modulate.a = 0.3
	w.create_tween().tween_property(w, "modulate:a", 1.0, OPEN_SEC)


## 방금 바뀐 장비 칸이 한 번 밝아진다
static func flash(slot: Control) -> void:
	slot.tree_entered.connect(func() -> void:
		slot.modulate = Color(1.9, 1.7, 1.3)
		slot.create_tween().tween_property(slot, "modulate", Color.WHITE, FLASH_SEC), CONNECT_ONE_SHOT)


## 장비가 바뀐 칸인가: 전에 본 것(memo {칸: id})과 견주고 새로 적는다. 처음 보는 사람이면 모두 아니다
static func changed(memo: Dictionary, who: Node, slot: String, id: String) -> bool:
	var key := "%d:%s" % [who.get_instance_id(), slot]
	var was: Variant = memo.get(key)
	memo[key] = id
	return was != null and was != id and id != ""

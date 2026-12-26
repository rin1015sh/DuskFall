extends SceneTree
## 게임 화면이 보여 주는 설명 글(아이템 카드·주문 설명)을 화면 코드 그대로 불러 ko/en으로 뽑는다. 게임 파일은 읽기만 한다.
var _done := false

func _process(_d: float) -> bool:
	if _done:
		return true
	_done = true
	var out := ""
	for a: String in OS.get_cmdline_user_args():
		if a.begins_with("--out="):
			out = a.substr(6)
	var db := root.get_node("RulesDB")
	var UT: Variant = load("res://scenes/ui/ui_text.gd")
	var Fx: Variant = load("res://scenes/ui/item_effect_text.gd")
	var AI: Variant = load("res://scenes/ui/action_info.gd")
	var res := {"item": {}, "spell": {}, "action": {}}
	for l: String in ["ko", "en"]:
		UT.lang = l
		for kind: String in ["item", "weapon", "armor"]:
			for id: String in db.ids(kind):
				res["item"].get_or_add(id, {})[l] = Fx.lines(id).map(func(x: Variant) -> String: return str(x))
		for id: String in db.ids("spell"):
			res["spell"].get_or_add(id, {})[l] = AI.describe({}, null, "spell:" + id, false)
		for id: String in db.ids("action"):
			res["action"].get_or_add(id, {})[l] = AI.describe({}, null, id, false)
	var f := FileAccess.open(out + "/texts.json", FileAccess.WRITE)
	f.store_string(JSON.stringify(res))
	f.close()
	quit()
	return true

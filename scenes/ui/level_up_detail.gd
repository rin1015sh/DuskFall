extends RefCounted
## 레벨 업 창 옆 설명 창(2026-12-18 — 사용자 '선택하면 다른 요소처럼 설명과 용어 풀이'): 기능 선택·주문·주문 준비 단계에서
## 마지막으로 누른 칸(w._focus)을 전투 화면 설명 카드 꼴(info_card.gd)로 보인다. 재주 단계는 level_up_feat_page.gd가 따로 채운다.
## w._focus = {"kind", "fid", "oid"}(고르는 기능 선택지 — choice_info.gd) 또는 {"action": 행동 키}(주문).

const ChoiceInfo := preload("res://scenes/ui/choice_info.gd")
const InfoCard := preload("res://scenes/ui/info_card.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")

const STEPS := ["features", "spells", "prepare"]


static func T(ko: String, en: String) -> String:
	return ko if UiText.lang == "ko" else en


static func wanted(w: Object) -> bool:
	return str(w.step) in STEPS


## 고르는 기능 선택지 하나 → 카드 내용
static func choice_card(w: Object, kind: String, fid: String, oid: String) -> Dictionary:
	var i := ChoiceInfo.info(kind, fid, oid)
	if str(i["action"]) != "":
		var d := InfoCard.from_action(w.world, w.c, str(i["action"]))
		d["title"] = i["name"]
		if str(i["desc"]) != "":
			d["desc"] = i["desc"]
		d["meta"] = (str(i["kind"]) + " · " if str(i["kind"]) != "" else "") + str(d.get("meta", ""))
		d["icon"] = i["icon"] if kind == "option" else str(i["action"])
		return d
	return {"title": i["name"], "kind": i["kind"], "desc": i["desc"], "icon": i["icon"]}


## 이 단계의 처음 보일 칸: 기능 선택은 첫 선택지(고른 것 먼저), 주문은 처음 고른 주문 또는 목록 첫 주문
static func default_focus(w: Object) -> Dictionary:
	match str(w.step):
		"features":
			for ch: Dictionary in w._choices:
				var cur: Variant = w.picks["choices"].get(ch["id"], [] if ch["many"] else "")
				var oid := ""
				if cur is Array and not (cur as Array).is_empty():
					oid = str(cur[0])
				elif cur is String and cur != "":
					oid = cur
				elif not (ch["options"] as Array).is_empty():
					oid = str(ch["options"][0])
				if oid != "":
					return {"kind": str(ch["kind"]), "fid": str(ch["id"]), "oid": oid}
		"spells":
			for k: String in ["learn_spells", "learn_cantrips"]:
				if not (w.picks.get(k, []) as Array).is_empty():
					return {"action": "spell:" + str(w.picks[k][0])}
			for k: String in ["spell_pool", "cantrip_pool"]:
				if not (w._plan.get(k, []) as Array).is_empty():
					return {"action": "spell:" + str(w._plan[k][0])}
		"prepare":
			var pool: Array = w._prepare_pool()
			if not pool.is_empty():
				return {"action": "spell:" + str(pool[0])}
	return {}


static func fill(w: Object, body: VBoxContainer) -> void:
	var f: Dictionary = w._focus
	if f.is_empty():
		f = default_focus(w)
	if f.is_empty():
		var l := Label.new()
		l.text = T("칸을 누르면 여기에 설명이 나온다.", "Tap an entry to see its description here.")
		l.add_theme_color_override("font_color", S.TEXT_DIM)
		body.add_child(l)
		return
	var d: Dictionary
	if f.has("action"):
		d = InfoCard.from_action(w.world, w.c, str(f["action"]))
	else:
		d = choice_card(w, str(f["kind"]), str(f["fid"]), str(f["oid"]))
	InfoCard.fill(body, d, 300.0)

extends RefCounted
## 판정을 거드는 것·막는 것(2026-12-26 — 룰북 2단계 유리·불리): 대화 선택지와 판정 장치의 check에 적는
##   "adv": [{"requires": [...], "why": {ko, en}}] · "dis": 같은 꼴. 조건이 맞는 줄마다 까닭 하나가 붙는다. 둘 다 있으면 서로 지운다.
## 화면(판정 창)이 까닭과 주사위 두 개를 함께 보여 준다.

const NONE := {"advantage": [], "disadvantage": []}


static func of(world: Dictionary, ck: Dictionary, who: Node) -> Dictionary:
	var out := {"advantage": [], "disadvantage": [], "why": []}
	if not ck.has("adv") and not ck.has("dis"):
		return out
	var D: Variant = load("res://scripts/rules/dialogue.gd")
	for k: Array in [["adv", "advantage"], ["dis", "disadvantage"]]:
		for row: Dictionary in ck.get(k[0], []):
			if D.requires_met(world, row.get("requires", []), who):
				out[k[1]].append(str(row["why"]["ko"]))
				out["why"].append({"good": k[0] == "adv", "text": row["why"]})
	return out


## 1 유리 · 0 · −1 불리
static func mode(help: Dictionary) -> int:
	return int(not help.get("advantage", []).is_empty()) - int(not help.get("disadvantage", []).is_empty())

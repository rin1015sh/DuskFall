extends SceneTree
## 이야기 통주행(2026-12-24): 무너진 감시탑부터 에필로그까지 실제 규칙 창구(이동·대화·장치·휴식·저장)로 이어서 돈다.
##   플래그를 손으로 켜지 않는다 — 대화·장치·전투 결과로만. 전투는 적을 바로 쓰러뜨린다(죽음·물러남·구역 정리·결과 플래그는 규칙 길 그대로).
##   맵마다 저장 → 새로 짓기를 한 번 끼워 상태가 같은지 견준다. 맵마다 도착 레벨·경험치·금화·물약·보급품을 적는다.
## 실행: godot --headless --path . -s res://tools/sim_story.gd -- --route=talk|fight|min|min_fight|solo|leave|king|seat|alt|black|dead [--log] [--stop=<맵>] [--seed=<n>]
##   talk 말로 푼다 · fight 다 싸운다 · min 꼭 지나야 하는 곳만 · side·side_fight 최소 길 + 월드 확장 여섯 지역(말로/싸워서) · solo 동료를 하나도 안 받는다 · leave 동료가 떠나거나 죽는다
##   · king 왕의 편 · seat 해를 잡는다 · alt 브루나·티스·레오닉과 · black 오드릭 협박(오르소·이렌) · dead 동료 둘이 죽은 채로. 결과 줄: [막힘]·[이상]은 버그 후보.

const Walker := "res://tools/sim_story_walk.gd"
const ROUTES := {
	"talk": {"style": "talk", "recruit": true, "want": {"recruit_tis": "covered"}},
	"fight": {"style": "fight", "recruit": true, "want": {"vesperon_last": "fight", "last_bell": "free_fell"}},
	"min": {"style": "talk", "recruit": true, "min": true},
	"min_fight": {"style": "fight", "recruit": true, "min": true, "want": {"vesperon_last": "fight", "last_bell": "free_fell"}},
	"side": {"style": "talk", "recruit": true, "min": true, "side": true},
	"side_fight": {"style": "fight", "recruit": true, "min": true, "side": true, "want": {"vesperon_last": "fight", "last_bell": "free_fell"}},
	"solo": {"style": "talk", "recruit": false, "want": {"recruit_tis_camp": "leave", "recruit_sayra": "leave", "recruit_leonic": "leave"}},
	"alt": {"style": "talk", "recruit": true, "with": ["bruna", "tis", "leonic"], "want": {"olune_last": "mantle"}},
	"black": {"style": "talk", "recruit": true, "with": ["orso", "tis", "sayra"], "first": ["exam:tithe_ledger"], "want": {"tithe_night": "blackmail", "recruit_orso": "free", "recruit_orso_camp": "join",
		"vesperon_last": "claim", "last_bell": "player"}},
	"dead": {"style": "fight", "recruit": true, "stay_dead": ["torvan", "isern"], "dies_at": "ember_road", "with": ["iren", "bruna"], "want": {"tithe_night": "given", "iren_convoy": "let_go", "recruit_iren_camp": "join", "vesperon_last": "yield"}},
	"leave": {"style": "talk", "recruit": true, "leave": true, "want": {"tithe_night": "given", "olune_last": "embraced", "isern_maren": "fled",
		"vesperon_last": "fight", "last_bell": "shatter", "bruna_mio": "answered"}},
	"king": {"style": "talk", "recruit": true, "want": {"vesperon_last": "sided", "last_bell": "vesperon", "calledan_square": "house"}},
	"seat": {"style": "talk", "recruit": true, "want": {"vesperon_last": "claim", "last_bell": "player", "sayra_last": "lower"}},
}
## 이야기 차례. 허브(호박 평원)는 곁 맵을 하나씩 다녀온다
const ORDER := ["tithe_cells", "ashbrook_vale", "ember_road", "vartan_march", "amber_fields", "house_of_evening", "amber_fields", "old_observatory",
	"amber_fields", "high_pass", "seventh_gate", "high_pass", "amber_fields", "olune_sanctum", "amber_fields", "amber_garden", "amber_fields", "calledan", "gnomon"]
## 월드 확장 여섯 지역을 모두 들르는 길(본편은 꼭 지나야 하는 곳만)
const REGIONS := ["drowned_bells", "noonhold", "lent_market", "greyear_warren", "starwreck", "lightless_gaol", "charcoal_wood", "frozen_ford", "giant_stair", "name_library", "memory_arena"]
const ORDER_SIDE := ["tithe_cells", "ashbrook_vale", "drowned_bells", "ashbrook_vale", "ember_road", "charcoal_wood", "ember_road", "noonhold", "ember_road", "vartan_march", "amber_fields",
	"lent_market", "amber_fields", "greyear_warren", "amber_fields", "starwreck", "amber_fields", "frozen_ford", "amber_fields", "giant_stair", "amber_fields", "calledan", "lightless_gaol", "calledan", "name_library", "memory_arena", "name_library", "calledan", "gnomon"]
const ORDER_MIN := ["tithe_cells", "ashbrook_vale", "ember_road", "vartan_march", "amber_fields", "calledan", "gnomon"]

var _done := false
var args := {}


func _process(_d: float) -> bool:
	if _done:
		return true
	_done = true
	for a: String in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		args[kv[0]] = kv[1] if kv.size() > 1 else "true"
	var names: Array = str(args.get("route", "talk")).split(",")
	for name: String in names:
		root.get_node("Dice").set_seed(int(args.get("seed", "7")))
		var policy: Dictionary = ROUTES[name].duplicate(true)
		var s: RefCounted = load(Walker).new()
		s.setup(root, policy, args)
		var order: Array = ORDER_MIN if policy.get("min", false) else ORDER
		if policy.get("side", false):
			policy["explore"] = REGIONS
			order = ORDER_SIDE
		var end: String = s.run(order)
		print("== 길 %s: %s" % [name, end])
		for r: Dictionary in s.rows:
			print("   ", JSON.stringify(r))
		print("   호감도 ", JSON.stringify(s.w.get("favor", {})), " 따짐·떠남 ", s.w["flags"].keys().filter(func(f: String) -> bool: return f.begins_with("favor_") or f.ends_with("_walked_out")))
		for f: String in s.fights:
			print("   전투 ", f)
		for b: String in s.bugs:
			print("   ", b)
		if policy.get("side", false):
			for q: Dictionary in load("res://scripts/rules/quests.gd").journal(s.w):
				if str(q["id"]).begins_with("sq_"):
					print("   퀘스트 %s %s %s" % ["끝" if q["done"] else "남음", q["id"], q["steps"].map(func(st: Dictionary) -> String: return str(st["id"]))])
		if args.has("out"):
			var fa := FileAccess.open("%s/%s.json" % [args["out"], name], FileAccess.WRITE)
			fa.store_string(JSON.stringify({"route": name, "end": end, "rows": s.rows, "fights": s.fights, "bugs": s.bugs, "flags": s.w["flags"].keys(), "talks": s.talks}, " "))
			fa.close()
		s.cleanup()
	quit()
	return true

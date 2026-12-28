extends RefCounted
## 내기 놀이 둘(2026-12-26 — 계획 docs/plan/CONTENT_IMMERSION.md 3절). 상대·판돈·말은 data/content/tables.json.
##   세 돌 잇기(stones): 3×3 판에 돌 셋씩 번갈아 놓고(첫 돌은 가운데에 못 놓는다), 다 놓으면 이웃 칸으로 하나씩 민다. 한 줄이면 이긴다. 40수면 판을 엎는다(비김).
##   높은 눈(high_eye): 둘 다 d20 셋을 굴려 하나를 버리고 둘을 더한다. 21을 넘으면 진다. 한 개를 한 번 다시 굴릴 수 있고, 판돈을 한 번 올릴 수 있다. 같으면 비김.
##   손장난(cheat): 손재주 대 상대 insight, 판마다 한 번. 들키면 그 판은 지고 긴 휴식까지 끼워 주지 않는다(깃발 <id>_caught, 표식 deceit).
##   훈수(hint): 곁의 동료가 판마다 한 번 가장 좋은 수를 말해 준다.
##   돈벌이가 되지 않게: 상대마다 하루에 딸 수 있는 금화 cap. world["tables"] = {id: {won, shut, prizes}} — 긴 휴식에 won·shut이 비워진다.
## 화면은 scenes/ui/table_window.gd. 이 파일은 상태를 사전 하나(g)로만 다룬다 — 시험이 화면 없이 둔다.

const Interact := preload("res://scripts/rules/interact.gd")
const LINES := [[0, 1, 2], [3, 4, 5], [6, 7, 8], [0, 3, 6], [1, 4, 7], [2, 5, 8], [0, 4, 8], [2, 4, 6]]
const NEAR := [[1, 3, 4], [0, 2, 4], [1, 4, 5], [0, 4, 6], [0, 1, 2, 3, 5, 6, 7, 8], [2, 4, 8], [3, 4, 7], [4, 6, 8], [4, 5, 7]]
const MOVE_CAP := 40
const BUST := 21
const DEPTH := [0, 1, 1, 2, 4, 6]  # skill 1~5의 내다보는 수
const SLIP := [0, 45, 30, 18, 8, 0]  # 그만큼(%) 아무 데나 둔다


# ---------- 자리 ----------

static func state(world: Dictionary, id: String) -> Dictionary:
	return world.get_or_add("tables", {}).get_or_add(id, {"won": 0, "shut": false, "prizes": []})


## 지금 걸 수 있는 판돈 [{index, gold, prize, flag, name}]
static func stakes(world: Dictionary, id: String, who: Node) -> Array:
	var t: Dictionary = RulesDB.get_entry("table", id)
	var st := state(world, id)
	var out: Array = []
	if st["shut"]:
		return out
	for i in t["stakes"].size():
		var s: Dictionary = t["stakes"][i]
		var once: bool = s.has("prize") or s.has("flag")
		if once and str(i) in st["prizes"]:
			continue
		if not load("res://scripts/rules/dialogue.gd").requires_met(world, s.get("requires", []), who):
			continue
		var gold := int(s.get("gold", 0))
		if Interact.count(world, "gold", who) < gold:
			continue
		if not once and gold > 0 and int(st["won"]) + gold > int(t.get("cap", 0)):
			continue
		out.append(s.merged({"index": i}))
	return out


## 한 판을 연다. 건 금화는 바로 나간다.
static func begin(world: Dictionary, id: String, stake: int, who: Node) -> Dictionary:
	var t: Dictionary = RulesDB.get_entry("table", id)
	var s: Dictionary = t["stakes"][stake]
	var g := {"id": id, "game": t["game"], "stake": stake, "gold": int(s.get("gold", 0)), "over": "", "cheated": false, "hinted": false, "raised": false}
	_pay(world, who, -int(g["gold"]))
	if t["game"] == "stones":
		g.merge({"board": [0, 0, 0, 0, 0, 0, 0, 0, 0], "hand": [0, 3, 3], "turn": 1 + Dice.die(2) % 2, "moves": 0})
	else:
		g.merge({"mine": _three(), "theirs": _three(), "rerolled": false, "kept": []})
	return g


static func _pay(world: Dictionary, who: Node, n: int) -> void:
	if n != 0:
		Interact.gain(world, "gold", n, who)


## 끝난 판의 셈: 이기면 건 만큼 더, 비기면 돌려받는다. 돌려주는 값 {gold, prize, flag}
static func settle(world: Dictionary, g: Dictionary, who: Node) -> Dictionary:
	var t: Dictionary = RulesDB.get_entry("table", g["id"])
	var s: Dictionary = t["stakes"][g["stake"]]
	var st := state(world, g["id"])
	var out := {"gold": 0}
	var flags: Dictionary = world.get_or_add("flags", {})
	match str(g["over"]):
		"won":
			_pay(world, who, int(g["gold"]) * 2)
			out["gold"] = int(g["gold"])
			st["won"] = int(st["won"]) + int(g["gold"])
			flags[g["id"] + "_won"] = true
			if s.has("prize") or s.has("flag"):
				st["prizes"].append(str(g["stake"]))
			load("res://scripts/rules/goals.gd").notice(world, "table", ["won"])
			if s.has("prize"):
				out["prize"] = s["prize"]
				Interact.gain(world, s["prize"], 1, who)
			if s.has("flag"):
				out["flag"] = s["flag"]
				flags[s["flag"]] = true
				load("res://scripts/rules/quests.gd").apply_flags(world)
		"draw":
			_pay(world, who, int(g["gold"]))
		_:
			out["gold"] = -int(g["gold"])
			flags[g["id"] + "_lost"] = true
			if g["over"] == "caught":
				st["shut"] = true
				flags[g["id"] + "_caught"] = true
				load("res://scripts/rules/deeds.gd").mark(world, ["deceit"], false, false, "", load("res://scripts/rules/favor.gd").WORD)
	return out


## 긴 휴식: 딴 돈의 셈과 '끼워 주지 않음'이 풀린다(rest.gd)
static func new_day(world: Dictionary) -> void:
	for id: String in world.get("tables", {}):
		world["tables"][id]["won"] = 0
		world["tables"][id]["shut"] = false


## 캠프에서 이 동료와 둘 수 있는 판("" = 없음)
static func of_companion(who: String) -> String:
	for t: Dictionary in RulesDB.entries_ro("table"):
		if str(t.get("who", "")) == who:
			return str(t["id"])
	return ""


# ---------- 손장난 ----------

## 들키면 g.over = "caught". 돌려주는 값 = 판정 결과. 세 돌: 다음 한 수를 두 번 둔다. 높은 눈: 눈 하나를 가장 좋은 눈으로 돌려놓는다.
static func cheat(world: Dictionary, g: Dictionary, who: Node) -> Dictionary:
	if g["cheated"] or g["over"] != "":
		return {}
	g["cheated"] = true
	var r: Dictionary = Interact.visible_check(world, who, "dex", "sleight_of_hand", int(RulesDB.get_entry("table", g["id"])["insight"]))
	if not r["success"]:
		g["over"] = "caught"
	elif g["game"] == "stones":
		g["extra"] = true
	else:
		var best := [-1, 0]  # [돌릴 주사위, 눈]
		var top := best_keep(g["mine"])[1] as int
		for i in 3:
			for f in range(1, 21):
				var d: Array = g["mine"].duplicate()
				d[i] = f
				if int(best_keep(d)[1]) > top:
					top = best_keep(d)[1]
					best = [i, f]
		if best[0] >= 0:
			g["mine"][best[0]] = best[1]
	return r


# ---------- 세 돌 잇기 ----------

static func winner(b: Array) -> int:
	for l: Array in LINES:
		if b[l[0]] != 0 and b[l[0]] == b[l[1]] and b[l[1]] == b[l[2]]:
			return b[l[0]]
	return 0


## 둘 수 있는 수 [[어디서(−1 = 손), 어디로]]
static func moves(g: Dictionary, side: int) -> Array:
	var out: Array = []
	var b: Array = g["board"]
	if int(g["hand"][side]) > 0:
		for i in 9:
			if b[i] == 0 and not (i == 4 and int(g["hand"][side]) == 3):
				out.append([-1, i])
		return out
	for i in 9:
		if b[i] == side:
			for j: int in NEAR[i]:
				if b[j] == 0:
					out.append([i, j])
	return out


static func play(g: Dictionary, m: Array) -> bool:
	var side := int(g["turn"])
	if g["over"] != "" or not m in moves(g, side):
		return false
	_do(g, m, side)
	g["moves"] = int(g["moves"]) + 1
	if winner(g["board"]) == side:
		g["over"] = "won" if side == 1 else "lost"
	elif int(g["moves"]) >= MOVE_CAP:
		g["over"] = "draw"
	if side == 1 and g.get("extra", false):
		g["extra"] = false  # 손장난: 한 수 더
	else:
		g["turn"] = 3 - side
	if g["over"] == "" and moves(g, int(g["turn"])).is_empty():
		g["turn"] = 3 - int(g["turn"])  # 갇히면 쉰다
	return true


static func _do(g: Dictionary, m: Array, side: int) -> void:
	if int(m[0]) < 0:
		g["hand"][side] = int(g["hand"][side]) - 1
	else:
		g["board"][m[0]] = 0
	g["board"][m[1]] = side


static func _undo(g: Dictionary, m: Array, side: int) -> void:
	g["board"][m[1]] = 0
	if int(m[0]) < 0:
		g["hand"][side] = int(g["hand"][side]) + 1
	else:
		g["board"][m[0]] = side


static func _score(g: Dictionary, side: int, depth: int, a: int, b: int) -> int:
	if winner(g["board"]) == 3 - side:
		return -100 - depth
	if depth == 0:
		return (2 if g["board"][4] == side else 0) - (2 if g["board"][4] == 3 - side else 0)
	var ms := moves(g, side)
	if ms.is_empty():
		return -_score(g, 3 - side, depth - 1, -b, -a)
	for m: Array in ms:
		_do(g, m, side)
		var v := -_score(g, 3 - side, depth - 1, -b, -a)
		_undo(g, m, side)
		a = maxi(a, v)
		if a >= b:
			break
	return a


static func best_move(g: Dictionary, side: int, depth: int, habit := "") -> Array:
	var top := -9999
	var out: Array = []
	for m: Array in moves(g, side):
		_do(g, m, side)
		var v := -_score(g, 3 - side, depth - 1, -9999, 9999) * 10
		_undo(g, m, side)
		if habit == "corner" and m[1] in [0, 2, 6, 8]:
			v += 5
		if habit == "hasty":  # 막기보다 제 줄: 제 돌 옆이면 더 좋아 보인다
			v += 4 * LINES.filter(func(l: Array) -> bool: return m[1] in l and l.any(func(i: int) -> bool: return g["board"][i] == side)).size()
		if v > top:
			top = v
			out = [m]
		elif v == top:
			out.append(m)
	return out[Dice.die(out.size()) - 1] if not out.is_empty() else []


## 상대가 한 수 둔다. 돌려주는 값 = 둔 수
static func foe_move(g: Dictionary) -> Array:
	var t: Dictionary = RulesDB.get_entry("table", g["id"])
	var sk := int(t["skill"])
	var ms := moves(g, 2)
	var m: Array = ms[Dice.die(ms.size()) - 1] if Dice.die(100) <= SLIP[sk] else best_move(g, 2, DEPTH[sk], str(t.get("habit", "")))
	play(g, m)
	return m


# ---------- 높은 눈 ----------

static func _three() -> Array:
	return [Dice.die(20), Dice.die(20), Dice.die(20)]


## 둘을 골라 만들 수 있는 가장 좋은 합 [버릴 주사위, 합(넘치면 0)]
static func best_keep(d: Array) -> Array:
	var out := [0, 0]
	for drop in 3:
		var sum := score(d, drop)
		if sum > int(out[1]):
			out = [drop, sum]
	return out


static func score(d: Array, drop: int) -> int:
	var sum := 0
	for i in 3:
		sum += 0 if i == drop else int(d[i])
	return sum if sum <= BUST else 0


static func reroll(g: Dictionary, i: int) -> bool:
	if g["rerolled"] or g["over"] != "":
		return false
	g["rerolled"] = true
	g["mine"][i] = Dice.die(20)
	return true


## 판돈 올리기(두 배). 상대는 제 손을 보고 받거나 접는다. 접으면 이긴 것으로 친다(올리기 전 판돈).
static func raise(world: Dictionary, g: Dictionary, who: Node) -> String:
	if g["raised"] or g["over"] != "" or int(g["gold"]) <= 0 or Interact.count(world, "gold", who) < int(g["gold"]):
		return ""
	g["raised"] = true
	var habit := str(RulesDB.get_entry("table", g["id"]).get("habit", ""))
	var need: int = {"timid": 18, "bold": 0}.get(habit, 14)
	if int(best_keep(g["theirs"])[1]) < need:
		g["over"] = "won"
		return "fold"
	_pay(world, who, -int(g["gold"]))
	g["gold"] = int(g["gold"]) * 2
	return "call"


## 패를 연다: drop = 내가 버리는 주사위. 상대는 실력만큼 다시 굴리고(낮으면) 가장 좋은 둘을 남긴다.
static func reveal(g: Dictionary, drop: int) -> Dictionary:
	var sk := int(RulesDB.get_entry("table", g["id"])["skill"])
	var th: Array = g["theirs"]
	if int(best_keep(th)[1]) < 10 + sk:
		var i := _worst(th)
		th[i] = Dice.die(20)
		g["foe_rerolled"] = i
	var fd: int = best_keep(th)[0]
	var a := score(g["mine"], drop)
	var b := score(th, fd)
	g["over"] = "won" if a > b else "lost" if a < b else "draw"
	g["kept"] = [drop, fd]
	return {"mine": a, "theirs": b}


## 다시 굴리면 가장 나아질 주사위(나머지 둘 중 하나와 살릴 수 없는 것): 버려도 되는 눈
static func _worst(d: Array) -> int:
	return int(best_keep(d)[0]) if int(best_keep(d)[1]) > 0 else d.find(d.max())


# ---------- 훈수 ----------

## 곁의 동료가 보는 가장 좋은 수. {"move": [..]} 또는 {"drop": i, "reroll": i 또는 -1}
static func hint(g: Dictionary) -> Dictionary:
	if g["hinted"] or g["over"] != "":
		return {}
	g["hinted"] = true
	if g["game"] == "stones":
		return {"move": best_move(g, 1, 5)}
	var k := best_keep(g["mine"])
	return {"drop": k[0], "reroll": _worst(g["mine"]) if not g["rerolled"] and int(k[1]) < 14 else -1}

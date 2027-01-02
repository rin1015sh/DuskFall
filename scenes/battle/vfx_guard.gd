extends RefCounted
## 막음 연출(2027-01-02): 빗나간 공격 가운데 갑옷·방패가 없었으면 맞았을 것은 피하는 대신 막는다 — 막는 동작(guard)·쇳소리·불티 한 점.
## 판정은 그대로다: 이미 나온 굴림 합과 AC를 읽어 그림만 고른다. 글자도 '빗나감' 그대로(규칙 용어).


## 갑옷·방패 덕에 빗나갔는가
static func blocked(res: Dictionary) -> bool:
	if res.get("hit", false) or int(res.get("natural", 0)) == 1 or not res.has("total"):
		return false
	var t: Variant = res.get("target")
	if not t is Node:
		return false
	return int(res["total"]) >= int(res.get("ac", 10)) + int(res.get("ac_bonus", 0)) - hard_ac(t)


## AC에서 몸에 걸친 것의 몫: 방패 2 + 갑옷 기본값 − 10(천·가죽 1~2는 쇳소리가 나지 않으니 3부터)
static func hard_ac(t: Node) -> int:
	var v := 2 if t.get_meta("shield", false) else 0
	var id := str(t.get_meta("armor", ""))
	if id != "":
		var k := int(RulesDB.get_entry("armor", id).get("ac_base", 10)) - 10
		v += k if k >= 3 else 0
	return v


static func clang(vfx: Node, a: Node, t: Node, at: float) -> void:
	vfx._later(at, func() -> void: Sfx.play("block"))
	var side: Vector3 = vfx._foot(a) - vfx._foot(t)
	side.y = 0.0
	vfx._play("hit", vfx._body(t) + Vector3(0, 0.75, 0) + side.normalized() * 0.3, {"delay": at, "light": "holy", "power": 0.25, "scale": 0.6})
	vfx.scene.views[t].nudge(vfx._foot(t) - vfx._foot(a), 0.05, 0.04, 0.16, at)  # 반 걸음 밀린다

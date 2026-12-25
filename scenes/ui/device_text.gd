extends RefCounted
## 장치·자물쇠·함정에 손댄 결과를 전하는 짧은 글(2026-12-25). 전에는 "실패" 한 마디뿐이었다.
##   무엇에 걸렸는지만 말한다 — 다시 해 볼 만한지 플레이어가 짐작하게. 어느 줄을 쓸지는 자리와 몇 번째인지로 고른다(규칙 난수를 쓰지 않는다).

const UiText := preload("res://scenes/ui/ui_text.gd")

## 장치 이름에 든 말 → 실패했을 때
const BY_VERB := {
	"등": [["심지가 한 번 붉어졌다 꺼진다.", "The wick reddens once and dies."], ["불꽃이 손끝에서 미끄러진다. 기름 냄새만 오른다.", "The flame slips off your fingertips. Only the oil smell rises."]],
	"횃불": [["불티만 튄다. 축제 때 쓰던 송진이 굳었다.", "Sparks, nothing more. The festival pitch has hardened."], ["붙는가 싶더니 바람이 채 간다.", "It almost takes. Then the wind has it."]],
	"덧문": [["빗장이 반쯤 밀리다 녹에 물린다.", "The latch slides halfway and bites on rust."], ["나무가 부풀었다. 틈으로 빛 한 줄이 샜다가 닫힌다.", "The wood has swollen. A line of light leaks in and is gone."]],
	"거울": [["거울이 도는가 싶더니 제자리로 돌아온다.", "The mirror turns, then swings back where it was."], ["빛이 엉뚱한 벽을 훑고 지나간다.", "The light sweeps the wrong wall."]],
	"종": [["소리가 나오다 갈라진다. 물결은 그대로다.", "The note splits before it leaves the bronze."], ["손이 늦었다. 종이 몸만 흔든다.", "Your hand is late. The bell only sways."]],
	"뿌리": [["칼날이 진액에 미끄러진다. 끊은 자리가 벌써 아문다.", "The blade skids on sap. The cut is already closing."], ["질기다. 껍질만 벗겨졌다.", "Tough. Only the bark came away."]],
	"주문": [["분필 끝이 부러진다. 고친 획이 틀린 획 위에서 떤다.", "The chalk snaps. Your stroke trembles over the wrong one."], ["맞는 것 같았는데 셋째 줄에서 다시 어긋난다.", "It looked right until the third line."]],
}
## 이름에서 못 찾으면 기술로
const BY_SKILL := {
	"sleight_of_hand": [["손끝에 걸리는 것까지는 찾았다. 거기서 헛돈다.", "You find the catch. Then it slips."], ["작은 소리가 났지만 풀리는 소리는 아니다.", "A small click, and not the right one."]],
	"athletics": [["조금 움직였다. 힘을 빼자 도로 내려앉는다.", "It shifts a little, then settles back."], ["발이 먼저 밀린다. 꿈쩍도 않는다.", "Your feet give before it does."]],
	"arcana": [["글자 하나가 자리를 바꾼다. 처음부터 다시다.", "One glyph changes place. From the top, then."], ["순서는 맞았는데 박자가 틀렸다.", "Right order, wrong rhythm."]],
	"history": [["들어 본 이름인데 연도가 맞지 않는다.", "You know the name. The year doesn't fit."]],
	"perception": [["하나가 다르다. 어느 것인지는 아직 모르겠다.", "One of them is different. You can't yet say which."]],
}
const ANY := [["손에 익지 않는다. 처음부터 다시 봐야겠다.", "It won't come to hand. You'll have to start over."]]

const LOCK_OK := [["마지막 핀이 올라간다. 자물쇠가 입을 벌린다.", "The last pin lifts. The lock lets go."], ["딸깍. 생각보다 순하다.", "Click. Gentler than it looked."], ["안에서 용수철이 풀린다.", "Something springs loose inside."]]
const LOCK_FAIL := [["도구 끝이 안에서 부러진다. 자물쇠는 그대로다.", "The pick snaps off inside. The lock holds."], ["핀 하나를 남기고 도구가 휜다. 이건 못 쓴다.", "One pin short, the tool bends. That one's finished."], ["버티던 도구가 먼저 진다.", "The tool gives out before the lock does."]]
const TRAP_OK := [["마지막 줄이 느슨해진다. 이제 밟아도 바닥이다.", "The last wire goes slack. It's only a floor now."], ["용수철을 눌러 핀을 꽂는다. 조용하다.", "You press the spring down and pin it. Quiet."]]
const TRAP_FAIL := [["손보다 줄이 먼저 끊어진다.", "The wire goes before your hand does."], ["풀리는 소리가 아니다. 감기는 소리다.", "That isn't the sound of something loosening."]]

static var _count := 0


static func _pick(rows: Array) -> String:
	_count += 1
	var r: Array = rows[_count % rows.size()]
	return r[0] if UiText.lang == "ko" else r[1]


static func lever_fail(lever: Dictionary) -> String:
	var verb := str(lever.get("verb", {}).get("ko", ""))
	for k: String in BY_VERB:
		if k in verb:
			return _pick(BY_VERB[k])
	return _pick(BY_SKILL.get(str(lever.get("check", {}).get("skill", "")), ANY))


static func lock(ok: bool) -> String:
	return _pick(LOCK_OK if ok else LOCK_FAIL)


static func trap(ok: bool) -> String:
	return _pick(TRAP_OK if ok else TRAP_FAIL)

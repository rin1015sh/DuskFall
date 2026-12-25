extends RefCounted
## 장치·자물쇠·함정에 손댄 결과를 전하는 짧은 글(2026-12-25). 전에는 "실패" 한 마디뿐이었다.
##   무엇에 걸렸는지만 말한다 — 다시 해 볼 만한지 플레이어가 짐작하게. 어느 줄을 쓸지는 자리와 몇 번째인지로 고른다(규칙 난수를 쓰지 않는다).

const UiText := preload("res://scenes/ui/ui_text.gd")

## 장치 이름에 든 말 → 실패했을 때
const BY_VERB := {
	"등": [["심지가 한 번 붉어지더니 그대로 꺼집니다.", "The wick glows red once, and then it dies."], ["불꽃이 손끝에서 미끄러집니다. 기름 냄새만 올라옵니다.", "The flame slips off your fingertips. All you get is the smell of oil."]],
	"횃불": [["불티만 튀고 맙니다. 축제 때 쓰던 송진이 굳어 버린 모양입니다.", "You get sparks and nothing more. The festival pitch must have hardened."], ["붙는가 싶었는데 바람이 채 갑니다.", "It almost catches. Then the wind takes it."]],
	"덧문": [["빗장이 반쯤 밀리다가 녹에 걸려 멈춥니다.", "The latch slides halfway and catches on the rust."], ["나무가 부풀어 있습니다. 틈으로 빛이 한 줄 새다가 도로 닫힙니다.", "The wood has swollen. A line of light leaks through the gap, and then it closes again."]],
	"거울": [["거울이 도는가 싶더니 제자리로 돌아옵니다.", "The mirror starts to turn, then swings back to where it was."], ["빛이 엉뚱한 벽을 훑고 지나갑니다.", "The light sweeps across the wrong wall."]],
	"종": [["소리가 나오다 말고 갈라집니다. 물결은 그대로입니다.", "The note cracks before it is fully out. The water doesn't change."], ["손이 한발 늦었습니다. 종은 몸만 흔들 뿐입니다.", "Your hand is a moment too late. The bell only sways."]],
	"뿌리": [["칼날이 진액에 미끄러집니다. 끊은 자리가 벌써 아물고 있습니다.", "The blade skids on the sap. The place you cut is already closing."], ["뿌리가 질깁니다. 껍질만 벗겨지고 말았습니다.", "The root is tough. All you've done is strip the bark."]],
	"주문": [["분필 끝이 부러집니다. 고친 획이 틀린 획 위에서 떨립니다.", "The tip of the chalk snaps. The stroke you corrected trembles on top of the wrong one."], ["맞는 것 같았는데, 셋째 줄에서 다시 어긋납니다.", "It looked right, but it goes wrong again at the third line."]],
}
## 이름에서 못 찾으면 기술로
const BY_SKILL := {
	"sleight_of_hand": [["손끝에 걸리는 곳까지는 찾았습니다. 그런데 거기서 헛돕니다.", "You find the spot where it catches. Then it just slips."], ["작은 소리가 나긴 했는데, 풀리는 소리는 아닙니다.", "You do hear a small click, but it isn't the sound of it coming loose."]],
	"athletics": [["조금 움직이긴 했습니다. 그런데 힘을 빼자 도로 내려앉습니다.", "It does shift a little. But as soon as you ease off, it settles back."], ["발이 먼저 밀립니다. 이쪽은 꿈쩍도 하지 않습니다.", "Your feet slide first. The thing itself doesn't budge."]],
	"arcana": [["글자 하나가 자리를 바꿉니다. 처음부터 다시 해야겠습니다.", "One of the glyphs changes places. You'll have to start again from the top."], ["순서는 맞았는데 박자가 틀린 모양입니다.", "You had the order right. It must have been the rhythm that was wrong."]],
	"history": [["들어 본 이름이긴 한데, 연도가 맞지 않습니다.", "You've heard the name before, but the year doesn't fit."]],
	"perception": [["분명 하나가 다릅니다. 그게 어느 것인지는 아직 모르겠습니다.", "One of them is different, that much is clear. You can't tell which one yet."]],
}
const ANY := [["손에 영 익지 않습니다. 처음부터 다시 살펴봐야겠습니다.", "You can't get the feel of it. You'll have to look it over again from the start."]]

const LOCK_OK := [["마지막 핀이 올라갑니다. 자물쇠가 입을 벌립니다.", "The last pin lifts, and the lock opens up."], ["딸깍 소리가 납니다. 보기보다 순한 자물쇠였습니다.", "You hear a click. The lock was gentler than it looked."], ["안에서 용수철 풀리는 소리가 들립니다.", "You hear a spring come loose inside."]]
const LOCK_FAIL := [["도구 끝이 안에서 부러집니다. 자물쇠는 그대로입니다.", "The tip of your pick snaps off inside. The lock still holds."], ["핀 하나를 남기고 도구가 휩니다. 이건 이제 못 쓰겠습니다.", "The tool bends with one pin left to go. You won't be using that one again."], ["자물쇠보다 도구가 먼저 지고 맙니다.", "The tool gives out before the lock does."]]
const TRAP_OK := [["마지막 줄이 느슨해집니다. 이제는 밟아도 그냥 바닥입니다.", "The last wire goes slack. You can step on it now, and it's only a floor."], ["용수철을 눌러 핀을 꽂습니다. 함정이 조용해집니다.", "You press the spring down and pin it. The trap goes quiet."]]
const TRAP_FAIL := [["당신의 손보다 줄이 먼저 끊어집니다.", "The wire snaps before your hand gets there."], ["방금 그건 풀리는 소리가 아닙니다. 감기는 소리입니다.", "That wasn't the sound of something coming loose. It was something winding up."]]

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

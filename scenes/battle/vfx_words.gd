extends RefCounted
## 떠오르는 흰 글자(2026-12-12 사용자 요청): 판정 결과(빗나감·대실패·치명타·내성 성공/실패)와
## 상태·효과(분노 등 — 모두 conditions.json 상태)가 걸리면 이름, 풀리거나 취소되면 이름 + 그어지는 취소선.
## 규칙은 모른다 — vfx.gd가 판정 신호를 받아 여기서 글자를 고르고, 그리기는 vfx._draw(text 항목의 strike).

const UiText := preload("res://scenes/ui/ui_text.gd")

const WHITE := Color(1, 1, 1)
const CRIT_COL := Color(1.0, 0.86, 0.22)  # 치명타 = 노랑
const FUMBLE_COL := Color(1.0, 0.3, 0.26)  # 대실패 = 빨강
const STRUCK := Color(0.78, 0.78, 0.8)  # 취소선이 다 그어지면 살짝 바랜 흰색
const LIFE := 1.3
const STRIKE_LIFE := 1.6
const STRIKE_AT := 0.22  # 글자가 튀어 오른 뒤 취소선을 긋기 시작(초)
const STRIKE_DUR := 0.2  # 왼쪽 → 오른쪽으로 긋는 시간

const WORDS := {
	"miss": {"ko": "빗나감", "en": "Miss"},
	"fumble": {"ko": "대실패", "en": "Critical Miss"},
	"crit": {"ko": "치명타!", "en": "Critical Hit!"},
	"save_ok": {"ko": "내성 굴림 성공", "en": "Save Succeeded"},
	"save_fail": {"ko": "내성 굴림 실패", "en": "Save Failed"},
}


static func word(key: String) -> String:
	return UiText.name_of(WORDS[key])


## 공격 굴림 결과 글자 [글자, 크게?, 색] — 맞음은 피해 숫자가 맡으니 치명타만. 주사위 1 빗나감 = 대실패.
## 이 셋은 몸 가운데에 뜬다(머리 위 상태·내성 글자와 따로 — 2026-12-12 사용자 결정): 빗나감 흰색·대실패 빨강·치명타 노랑.
static func attack_word(res: Dictionary) -> Array:
	if res.get("crit", false):
		return [word("crit"), true, CRIT_COL]
	if not res.get("hit", false):
		return [word("fumble"), false, FUMBLE_COL] if int(res.get("natural", 0)) == 1 else [word("miss"), false, WHITE]
	return []


## 내성 굴림 결과 글자("" = 띄우지 않음): 굴림이 끝난 신호(phase after)만.
static func save_word(res: Dictionary) -> String:
	if str(res.get("phase", "")) != "after":
		return ""
	return word("save_ok" if res.get("success", false) else "save_fail")


## 취소선 진행(0 ~ 1): 글자가 뜬 뒤 STRIKE_AT부터 STRIKE_DUR 동안 왼쪽에서 오른쪽으로(ease-out)
static func strike_progress(t: float) -> float:
	var k := clampf((t - STRIKE_AT) / STRIKE_DUR, 0.0, 1.0)
	return 1.0 - pow(1.0 - k, 2.0)


## 취소선 글자 색: 줄이 다 그어지면 흰색에서 살짝 바랜다
static func strike_color(t: float) -> Color:
	return WHITE.lerp(STRUCK, strike_progress(t))


## 글자 위에 취소선을 긋는다(검은 테두리 줄 + 흰 줄). at = 글자 왼쪽 아래(기준선), w = 글자 너비, size = 글자 크기
static func draw_strike(ci: CanvasItem, at: Vector2, w: float, size: int, t: float, alpha: float) -> void:
	var p := strike_progress(t)
	if p <= 0.0:
		return
	var y := at.y - float(size) * 0.34
	var a := Vector2(at.x - 3.0, y)
	var b := Vector2(at.x - 3.0 + (w + 6.0) * p, y)
	ci.draw_line(a, b, Color(0, 0, 0, alpha), 5.0)
	ci.draw_line(a, b, Color(1, 1, 1, alpha), 2.0)

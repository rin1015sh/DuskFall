# 밀을 파는 사람 (lent_market.folk_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 밀을 파는 사람 |
| 영어 이름 | Grain-Seller |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_folk` — 공동체 하루장터 |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 2막(Lv 5~9) — "고칠 방법은 경계 안에 있다." 멈춘 저녁 속 폐허를 걸으며 몰락의 진실, 꿈속 노인의 정체, 일곱 닻의 비밀을 맞춘다. 끝에 남은 시한이 드러난다: **일곱 번의 종**. `docs/story/00_overview.md:21`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 34,40 | `folk_0` | 중립 | 모두 꺼짐(`lm_uprising` 또는 `lm_market_freed`) | [lm_folk_0](../04_Dialogue_Database/lm_folk_0.md) | `data/maps/lent_market.json:108` |

겉모습: 인형 설정 `{"hair": "#4a3020", "skin": "#c09070", "tunic": "#8a5a3a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 lm_folk_0

전체 분기: [lm_folk_0](../04_Dialogue_Database/lm_folk_0.md)

- 언제: 하루장터의 밀을 파는 사람에게 말 걸기(칸 34,40) — 모두 꺼짐(`lm_uprising` 또는 `lm_market_freed`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `a`
- 말머리: `lm_sand_burned`이면 → `dark`
- 말머리: `lm_market_freed`이면 → `freed`
- 말머리: `lm_share`이면 → `share`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [a](../04_Dialogue_Database/lm_folk_0.md#node-a) | 시작 | 「이 밀은 열다섯 해째 익어 있어요. 베어도 베어도 익어 있죠. 배는 부른데 추수한 기분은 안 나요.」 | 끝 |
| [freed](../04_Dialogue_Database/lm_folk_0.md#node-freed) | 시작 | 「[wary]오늘은 값을 안 매겨요. 다들 손이 떨려서 저울을 못 보거든요.[/wary]」 | 끝 |
| [dark](../04_Dialogue_Database/lm_folk_0.md#node-dark) | 시작 | 「[tired][slow]밀을… 베는데… 한나절.[/slow] 그래도… 내 한나절이에요.[/tired]」 | 끝 |
| [share](../04_Dialogue_Database/lm_folk_0.md#node-share) | 시작 | 밀 파는 사람은 당신의 인장을 보고 나서부터 눈을 마주치지 않습니다. 「[wary]지분 가진 분이죠? 밀값은 안 받을게요.[/wary]」 | 끝 |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_lent_market_12` | 꺼짐(`lm_market_freed`) · 하루장터 | 밀을 파는 사람: 외상 되나?<br>여인숙 주인 오르벤: 여긴 외상밖에 안 돼. |
| `gossip_lent_market_13` | `lm_market_freed` · 하루장터 | 여인숙 주인 오르벤: 방값은 뭐로 받지?<br>밀을 파는 사람: 돈으로 받게.<br>여인숙 주인 오르벤: 그게 얼만데? |

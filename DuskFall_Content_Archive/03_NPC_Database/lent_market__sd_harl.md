# 하를 (lent_market.sd_harl)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 하를 |
| 영어 이름 | Harl |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_folk` — 공동체 하루장터 |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md)(퀘스트 단계 harl, 퀘스트 단계 harl_end (완료)) |
| 실행 확인 | 엔진 단위 실행 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 선행 조건: 악 루트 `iren_recruited` — 동료로 함께 / 선 루트 `iren_withdrew` — 이렌이 먼저 와 있다(NPC). 선 루트에서 1막 전투로 물러났으면(`iren_withdrew` 없음) 그는 지하를 지키는 적으로 있다가, 같은 대화를 [설득 18]로 연다. `docs/story/companions.md:476`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 40,30 | `sd_harl` | 중립 | `sd_sold` | [sd_harl](../04_Dialogue_Database/sd_harl.md) | `data/maps/lent_market.json:615` |

겉모습: 인형 설정 `{"beard": "beard_short", "hair": "#5a3a24", "hair_style": "hair_short", "skin": "#b88860", "tunic": "#7a6a4a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 sd_harl

전체 분기: [sd_harl](../04_Dialogue_Database/sd_harl.md) · 기획 메모: 팔아 버린 하루 — 문을 뜯기고 두 병을 빼앗긴 목수

- 언제: 하루장터의 하를에게 말 걸기(칸 40,30) — `sd_sold`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: (`sd_harl_paid` 또는 `sd_given_harl`)이면 → `done`
- 말머리: `sd_c_harl`이면 → `after`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sd_harl.md#node-greet) | 시작 | 문짝 없는 문틀을 어깨에 멘 남자가 당신을 보고 한 발 물러섭니다. 「[angry]또 왔냐. 남은 거 없다.[/angry] 어제 [b]두 병[/b] 다 가져갔잖아.」 | `tell` |
| [tell](../04_Dialogue_Database/sd_harl.md#node-tell) | `greet` 1번 | 「문을 잠갔더니 어깨로 받더라. 떡갈나문데. 그러고는 영수증을 써 줬어. 글씨를 얼마나 꾹꾹 누르던지.」 하를이 종이를 내밉니다. 두 병. 당신 글씨입니다. 「나가면서 뭐라는 줄 알아? '사과는 내일 하겠다'고. 그래, 내일이다.」 | `notme`, `sorry` |
| [sorry](../04_Dialogue_Database/sd_harl.md#node-sorry) | `tell` 1번 | 하를이 문틀을 내려놓습니다. 「…어제는 울더라. 문 받을 때는 안 울더니, 영수증 쓰면서.」 | 끝 |
| [notme](../04_Dialogue_Database/sd_harl.md#node-notme) | `tell` 2번 | 하를이 당신의 까진 손마디를 턱으로 가리킵니다. 「문은 그 손을 기억할 거다.」 | 끝 |
| [after](../04_Dialogue_Database/sd_harl.md#node-after) | 시작 | 하를이 문틀에 못을 박고 있습니다. 「모래 두 병이면 금화 마흔이다. 문값은 안 받아. 내 손으로 달 거니까.」 | `kaya`, `paid` |
| [paid](../04_Dialogue_Database/sd_harl.md#node-paid) | `after` 1번 | 하를이 금화를 세지 않고 앞치마에 넣습니다. 「문 다 달면 두드려 봐라. 이번엔 손등으로.」 | 끝 |
| [kaya](../04_Dialogue_Database/sd_harl.md#node-kaya) | `after` 2번 | 하를이 종이에 적힌 이름을 읽습니다. 못 두 개를 입에 문 채로 한참 그대로 있습니다. 「…이건 내 게 아닌데.」 그래도 병은 받습니다. 하를에게도 식구가 있습니다. | 끝 |
| [done](../04_Dialogue_Database/sd_harl.md#node-done) | 시작 | 새 문짝에 대패질이 한창입니다. 하를이 고개만 까딱합니다. 「덜 말랐다. 만지지 마.」 | 끝 |

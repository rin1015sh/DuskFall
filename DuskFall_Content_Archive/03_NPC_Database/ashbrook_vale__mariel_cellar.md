# 숨어 있는 여자 (ashbrook_vale.mariel_cellar)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 숨어 있는 여자 |
| 영어 이름 | A Woman in Hiding |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `red_door` |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md)(퀘스트 단계 done_all (완료), 퀘스트 단계 mother) |
| 실행 확인 | 엔진 단위 실행 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 잿개울 산적 = 순수 지역 이야기(황혼과 무관 — 북쪽 탑 두목은 그냥 무서운 사람). 티스가 숨어 있다. 짐승들(ashbrook_beasts) = 경계에서 밀려난 짐승 — 숲(grove)에 황혼에 물든 늑대 한 마리가 섞여 있다(작은 떡밥). `docs/story/00_overview.md:210`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 농가 지하실 | 222,59 | `mariel_cellar` | 중립 | `wn_met` 그리고 꺼짐(`wn_mother`) 그리고 꺼짐(`wn_done`) 그리고 꺼짐(`wn_alone`) | [sq_mariel](../04_Dialogue_Database/sq_mariel.md) | `data/maps/ashbrook_vale.json:616` |

겉모습: 인형 설정 `{"hair": "#8a4a26", "skin": "#d8a888", "tunic": "#5a6a4a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 sq_mariel

전체 분기: [sq_mariel](../04_Dialogue_Database/sq_mariel.md) · 기획 메모: 농가 지하실에 숨은 위니의 어머니.

- 언제: 잿개울 골짜기의 마리엘에게 말 걸기(칸 43,84) — `wn_mother` 그리고 `wn_done`
- 언제: 잿개울 골짜기의 숨어 있는 여자에게 말 걸기(칸 222,59) — `wn_met` 그리고 꺼짐(`wn_mother`) 그리고 꺼짐(`wn_done`) 그리고 꺼짐(`wn_alone`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `hide`
- 말머리: `wn_done`이면 → `thanks`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [hide](../04_Dialogue_Database/sq_mariel.md#node-hide) | 시작 | 선반 뒤에서 식칼이 먼저 나옵니다. 칼을 쥔 여자의 두 손이 떨리고 있습니다. 「[tremble]가까이 오지 마. 위에 늑대가… 당신들, 사람이야?[/tremble]」 | `calm`, `told` |
| [calm](../04_Dialogue_Database/sq_mariel.md#node-calm) | `hide` 3번 | 여자가 칼을 내리지만 놓지는 않습니다. 「딸을 찾아야 돼요. 여섯 살이에요. 신발을 늘 바꿔 신어요. [shake]내가 뛰라고 했어요.[/shake]」 | `told` |
| [told](../04_Dialogue_Database/sq_mariel.md#node-told) | `hide` 1번; `hide` 2번; `calm` 1번 | 칼이 바닥에 떨어집니다. 여자는 두 손으로 입을 막고 한 번 크게 숨을 들이쉽니다. 「[slow]…신발은요. 또 바꿔 신었던가요.[/slow]」 대답을 듣기도 전에 여자는 이미 사다리를 오르고 있습니다. | 끝 |
| [thanks](../04_Dialogue_Database/sq_mariel.md#node-thanks) | 시작 | 마리엘이 문의 빨간 칠을 손톱으로 긁어 보고 있습니다. 「한 겹 더 발라야겠어요. [smile]멀리서도 보이게.[/smile] 우리도 곧 하루장터로 갈 거예요. 거기서 보면 꼭 아는 척해요.」 | 끝 |

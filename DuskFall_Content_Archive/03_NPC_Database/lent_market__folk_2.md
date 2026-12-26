# 짐꾼 (lent_market.folk_2)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 짐꾼 |
| 영어 이름 | Porter |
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

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 47,46 | `folk_2` | 중립 | 모두 꺼짐(`lm_uprising` 또는 `lm_market_freed`) | [lm_folk_2](../04_Dialogue_Database/lm_folk_2.md) | `data/maps/lent_market.json:132` |

겉모습: 인형 설정 `{"hair": "#2e241c", "skin": "#a87850", "tunic": "#5a7a4a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 lm_folk_2

전체 분기: [lm_folk_2](../04_Dialogue_Database/lm_folk_2.md)

- 언제: 하루장터의 짐꾼에게 말 걸기(칸 47,46) — 모두 꺼짐(`lm_uprising` 또는 `lm_market_freed`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `a`
- 말머리: `lm_sand_burned`이면 → `dark`
- 말머리: `lm_market_freed`이면 → `freed`
- 말머리: `lm_share`이면 → `share`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [a](../04_Dialogue_Database/lm_folk_2.md#node-a) | 시작 | 「야적장 짐은 내가 안 져요. 져 본 적이 있는데, [whisper]따뜻하더라고.[/whisper]」 짐꾼은 그 말만 하고 입을 다물어 버립니다. | 끝 |
| [freed](../04_Dialogue_Database/lm_folk_2.md#node-freed) | 시작 | 「다 옮겼어요. 하나씩, 업어서. 수레는 안 썼어요. 수레 소리 들으면 놀랄까 봐.」 | 끝 |
| [dark](../04_Dialogue_Database/lm_folk_2.md#node-dark) | 시작 | 「[tired]업고… 갔어요. [slow]느려서… 하나에 반나절.[/slow] 떨어뜨린 사람은… 없어요.[/tired]」 | 끝 |
| [share](../04_Dialogue_Database/lm_folk_2.md#node-share) | 시작 | 짐꾼이 당신의 인장을 보더니 짐을 반대쪽 어깨로 옮겨 멥니다. 이제 당신과 짐꾼 사이를 그 짐이 가로막고 있습니다. 아무래도 말을 섞고 싶지 않은 모양입니다. | 끝 |

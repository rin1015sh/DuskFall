# 일어선 빚꾼 (lent_market.riser_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 일어선 빚꾼 |
| 영어 이름 | Risen Debtor |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_debtors` — 공동체 하루장터 |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [일어선 빚꾼](../08_Combat_and_Character_Database/monsters.md#debtor_blade) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 32,43 | `riser_0` | 중립 | `lm_crowd_won` | [lm_riser](../04_Dialogue_Database/lm_riser.md) | `data/maps/lent_market.json:326` |
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 37,44 | `riser_1` | 중립 | `lm_crowd_won` | [lm_riser](../04_Dialogue_Database/lm_riser.md) | `data/maps/lent_market.json:337` |
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 40,45 | `riser_2` | 중립 | `lm_crowd_won` | [lm_riser](../04_Dialogue_Database/lm_riser.md) | `data/maps/lent_market.json:348` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## 상황별 대사 전문

### 대화 lm_riser

전체 분기: [lm_riser](../04_Dialogue_Database/lm_riser.md)

- 언제: 하루장터의 일어선 빚꾼에게 말 걸기(칸 32,43) — `lm_crowd_won`
- 언제: 하루장터의 일어선 빚꾼에게 말 걸기(칸 37,44) — `lm_crowd_won`
- 언제: 하루장터의 일어선 빚꾼에게 말 걸기(칸 40,45) — `lm_crowd_won`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `a`
- 말머리: `lm_market_freed`이면 → `b`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [a](../04_Dialogue_Database/lm_riser.md#node-a) | 시작 | 「도리깨는 쳐 봤어도 창은 처음이에요. 끝이 뾰족한 도리깨라고 생각하려고요.」 | 끝 |
| [b](../04_Dialogue_Database/lm_riser.md#node-b) | 시작 | 「[tired]이겼는데 배가 고파요. 이기면 안 고플 줄 알았어요.[/tired]」 | 끝 |

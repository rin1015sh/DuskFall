# 트릭의 칼잡이 (lent_market.trick_knife_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 트릭의 칼잡이 |
| 영어 이름 | Trick's Knife |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_trick` |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [산적 두목](../08_Combat_and_Character_Database/monsters.md#bandit_captain) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 등 꺼진 골목 | 51,60 | `trick_knife_0` | 중립 | 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`) | [lm_knife](../04_Dialogue_Database/lm_knife.md) | `data/maps/lent_market.json:303` |
| [하루장터](../02_World_and_Maps/lent_market.md) | 등 꺼진 골목 | 48,62 | `trick_knife_1` | 중립 | 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`) | [lm_knife](../04_Dialogue_Database/lm_knife.md) | `data/maps/lent_market.json:314` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## 상황별 대사 전문

### 대화 lm_knife

전체 분기: [lm_knife](../04_Dialogue_Database/lm_knife.md)

- 언제: 하루장터의 트릭의 칼잡이에게 말 걸기(칸 51,60) — 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`)
- 언제: 하루장터의 트릭의 칼잡이에게 말 걸기(칸 48,62) — 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `a`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [a](../04_Dialogue_Database/lm_knife.md#node-a) | 시작 | 「[angry]말 걸지 마. 나 벽이야. 벽이 대답하는 거 봤냐, 시발.[/angry]」 | 끝 |

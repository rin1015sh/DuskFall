# 재망토 기사 (amber_fields.ashcloak_camp_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 재망토 기사 |
| 영어 이름 | Ashcloak Knight |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `ashcloak` — 공동체 잿빛 망토 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [재망토 고참 기사](../08_Combat_and_Character_Database/monsters.md#ashcloak_veteran) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 재망토 야영지 | 74,12 | `ashcloak_camp_0` | 중립 | 항상 | [st_camp_knight_0](../04_Dialogue_Database/st_camp_knight_0.md) | `data/maps/amber_fields.json:950` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## 상황별 대사 전문

### 대화 st_camp_knight_0

전체 분기: [st_camp_knight_0](../04_Dialogue_Database/st_camp_knight_0.md)

- 언제: 호박 평원의 재망토 기사에게 말 걸기(칸 74,12) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_camp_knight_0.md#node-greet) | 시작 | 「장갑 벗어 보라는 소리는 안 한다. 단장님이 오늘은 안 묻는다고 하셨으니까. 내일은 모르고.」 | `q0` |
| [q0](../04_Dialogue_Database/st_camp_knight_0.md#node-q0) | `greet` 1번 | 「…둘. 둘째 사람은 물을 달라고 했다. 줬다. 순서가 그랬다. 물 먼저, 활 나중에.」 | — |

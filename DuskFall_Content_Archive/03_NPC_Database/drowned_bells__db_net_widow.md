# 그물 집 사브 (drowned_bells.db_net_widow)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 그물 집 사브 |
| 영어 이름 | Sabe of the Net House |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `folk` — 공동체 별난파 해변 |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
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
| [종골](../02_World_and_Maps/drowned_bells.md) | 그물 집 > 말뚝마을 | 20,19 | `db_net_widow` | 중립 | 항상 | [st_net_widow](../04_Dialogue_Database/st_net_widow.md) | `data/maps/drowned_bells.json:1236` |

겉모습: 인형 설정 `{"hair": "#8a8078", "skin": "#c8a080", "tunic": "#4a5a6a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_net_widow

전체 분기: [st_net_widow](../04_Dialogue_Database/st_net_widow.md)

- 언제: 종골의 그물 집 사브에게 말 걸기(칸 20,19) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_net_widow.md#node-greet) | 시작 | 「들어와요, 문 활짝 열고. 닫아 두면 물소리가 나거든요. 물은 벌써 다 빠졌는데.」 | `q0` |
| [q0](../04_Dialogue_Database/st_net_widow.md#node-q0) | `greet` 1번 | 「반은 남편, 반은 나. 왼손잡이라 매듭이 거꾸로예요. 그게 싫어서 평생 잔소리했는데, 지금은 그 반쪽만 못 자르겠어요.」 | — |

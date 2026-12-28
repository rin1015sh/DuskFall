# 저녁의 집 경비 (amber_fields.debt_2)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁의 집 경비 |
| 영어 이름 | House Warden |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house_debt` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [영지 경비](../08_Combat_and_Character_Database/monsters.md#vartan_guard) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 black |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `debt_ambush`) | 46,87 | `debt_2` | 중립 | `act1_odric_blackmailed` | [st_debt_guard](../04_Dialogue_Database/st_debt_guard.md) | `data/maps/amber_fields.json:1227` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `debt_ambush`) | 46,95 | `debt_3` | 중립 | `act1_odric_blackmailed` | [st_debt_guard](../04_Dialogue_Database/st_debt_guard.md) | `data/maps/amber_fields.json:1238` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/steel_hill_guard.webp`

## 상황별 대사 전문

### 대화 st_debt_guard

전체 분기: [st_debt_guard](../04_Dialogue_Database/st_debt_guard.md)

- 언제: 호박 평원의 저녁의 집 경비에게 말 걸기(칸 46,87) — `act1_odric_blackmailed`
- 언제: 호박 평원의 저녁의 집 경비에게 말 걸기(칸 46,95) — `act1_odric_blackmailed`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_debt_guard.md#node-greet) | 시작 | 「난 삯 받고 서 있는 거요. 길을 막으라면 막고, 비키라면 비키고. 지금은 '막지는 말고 서 있으라'고 하는군.」 | `q0` |
| [q0](../04_Dialogue_Database/st_debt_guard.md#node-q0) | `greet` 1번 | 「무섭게 생겼으니까 무섭게 있으라는 거지.」 경비가 한숨을 쉽니다. 「우리 딸은 안 무서워하던데.」 | — |

# 레모라즈 (ff_worm)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 레모라즈 |
| 영어 이름 | Remorhaz |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `ff_worm` |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 처음 태도 | 적 |
| 전투 능력 | [레모라즈](../08_Combat_and_Character_Database/monsters.md#remorhaz) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_ff_worm`](../10_World_State_and_Flags/flags_def.md#dead_ff_worm), [`ff_worm_dead`](../10_World_State_and_Flags/flags_def.md#ff_worm_dead)이(가) 켜진다. |
| 관련 퀘스트 | [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md)(퀘스트 단계 worm_dead) |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | (이름 없는 구역 `worm_den`) > 얼음 밑 굴 | 140,13 | `ff_worm` | 적 | 꺼짐(`ff_thaw`) | — | `data/maps/frozen_ford.json:204` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/deathworm.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`ff_worm_dead`](../10_World_State_and_Flags/flags_def.md#ff_worm_dead) | 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md) — 시작 노드 갈림(yes)<br>대화 [ff_hruna/family](../04_Dialogue_Database/ff_hruna.md#node-family) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_hruna/family](../04_Dialogue_Database/ff_hruna.md#node-family) 선택지 4 — 선택지 조건<br>퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 worm_dead |

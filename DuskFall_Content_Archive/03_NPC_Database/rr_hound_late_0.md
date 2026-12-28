# 황혼 사냥개 (rr_hound_late_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 황혼 사냥개 |
| 영어 이름 | Dusk Hound |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `dusk_pack` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 적 |
| 전투 능력 | [황혼 사냥개](../08_Combat_and_Character_Database/monsters.md#dusk_hound) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_rr_hound_late_0`](../10_World_State_and_Flags/flags_def.md#dead_rr_hound_late_0), [`rr_hounds_done`](../10_World_State_and_Flags/flags_opqr.md#rr_hounds_done)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 새 몬스터(2막): **황혼 물든 마법사**(CR 3~5, 바탕 priest·cultist_fanatic — 같은 주문 반복 AI), **부원장 오스렐**(CR 6), **재망토 단장 마로크**(CR 7, 바탕 bandit_captain + 팔라딘 주문), **재망토 기사 2막판**(CR 3), **정원 수호자**(CR 4, 바탕 돌 골렘 약화판), **종 지기**(CR 5, 바탕 와이트), **세레이 담**(CR 5, 바탕 priest). 기존: 와이번, 흉조 사냥개. `docs/story/02_act2.md:458`
- 등장: 루트별 — `house_kept_freed`면 저녁의 집 수사와 황혼 물든 마법사(복수) / `ashcloak_slain`이고 [2-S03]을 안 했으면 재망토 복수조 / 그 밖엔 흉조 사냥개 무리(기존 몬스터, 해시계탑 종소리에 몰려옴) `docs/story/02_act2.md:365`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 멈춘 축제 행렬 | 133,76 | `rr_hound_late_0` | 적 | 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 `ashcloak_slain` 그리고 (`seen_ashcloak_hunt` 또는 `marok_forgave`) | — | `data/maps/amber_fields.json:1380` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/blood_blade_wolf.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`rr_hounds_done`](../10_World_State_and_Flags/flags_opqr.md#rr_hounds_done) | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 물든 마법사](../03_NPC_Database/rr_house_0.md)(`rr_house_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 물든 마법사(`rr_house_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 사제 시종(`rr_house_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3)(`rr_house_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3)(`rr_house_4`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_4`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_5`) — 인물·적 등장 조건(꺼져 있어야 함) |

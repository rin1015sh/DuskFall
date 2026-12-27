# 황혼 물든 마법사 (rr_house_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 황혼 물든 마법사 |
| 영어 이름 | Dusk-Stained Mage |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `house_revenge` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 적 |
| 전투 능력 | [황혼 물든 마법사](../08_Combat_and_Character_Database/monsters.md#dusk_mage) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_rr_house_0`](../10_World_State_and_Flags/flags_def.md#dead_rr_house_0), [`rr_house_done`](../10_World_State_and_Flags/flags_opqr.md#rr_house_done)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **15년 전 — 황혼낙하 1단계 「멈춘 저녁」** · 해가 지평선에 반쯤 걸린 채 멈춤. 나라의 모든 저녁 종이 한꺼번에 울리고 멈춤. 경계 안 사람 대부분이 **그 순간 그대로 굳음**(호박). 닻과 낙인자, 강한 마법사만 움직임 — 마법사 다수는 황혼에 물든 채 미쳐 감. 첫 한 시간 동안 관문으로 빠져나온 사람들이 있었다 · `docs/story/00_overview.md:55`
- · **미친 시간** · 15년 전 강한 마법사 — 마법이 다시 차지 않은 채 굳지도 못한 이들 · 같은 주문·같은 말을 영원히 되풀이 · 황혼 물든 마법사, 오스렐 · `docs/story/00_overview.md:100`
- · **황혼 물든 천문원** (미친 마법사들) · 각자 다른 광기 — 일부는 왕을 지키고, 일부는 해를 자기가 잡으려 함 · 부원장 오스렐(엘프, 이세른의 옛 동료 — 위저드), 망령들 · 2막 천문관에서 이세른이 기억을 되찾으면 일부 대화 가능 · 기본 적대 · `docs/story/00_overview.md:206`
- 새 몬스터(개념만):** 호박 망령(굳은 사람이 그림자가 길어질 때 움직임 — 바탕 좀비/와이트, CR 1~4), 늘어진 그림자(바탕 구울+은신, CR 1/2~2), 황혼 물든 마법사(바탕 priest/cultist_fanatic, CR 3~7), 재망토 기사(바탕 bandit_captain+팔라딘 주문, CR 3~5), 점등인 카일렌(바탕 와이트+마법, CR 9), 해시계 수호자(바탕 쇠 골렘, CR 10), 베스페론(새, CR 12 — 전투는 피할 수 있음). `docs/story/00_overview.md:343`
- 5. 세력 5개 중 **황혼 물든 천문원**은 손잡기 어려운 적대 세력으로 뒀습니다. 동맹 가능 세력으로 바꿀지. `docs/story/00_overview.md:392`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 멈춘 축제 행렬 | 133,76 | `rr_house_0` | 적 | `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) | — | `data/maps/amber_fields.json:1247` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/grave_keeper.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`rr_house_done`](../10_World_State_and_Flags/flags_opqr.md#rr_house_done) | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_4`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_5`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_0.md)(`rr_hound_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md)(`rr_hound_late_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_2`) — 인물·적 등장 조건(꺼져 있어야 함) |

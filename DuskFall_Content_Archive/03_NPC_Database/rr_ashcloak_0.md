# 재망토 복수조 (rr_ashcloak_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 재망토 복수조 |
| 영어 이름 | Ashcloak Avenger |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `ashcloak_hunt` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 적 |
| 전투 능력 | [재망토 고참 기사](../08_Combat_and_Character_Database/monsters.md#ashcloak_veteran) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_rr_ashcloak_0`](../10_World_State_and_Flags/flags_def.md#dead_rr_ashcloak_0), [`rr_ashcloak_done`](../10_World_State_and_Flags/flags_opqr.md#rr_ashcloak_done)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 전투(적대 시): 조우 `af_ashcloak_camp` — 마로크(CR 7), 재망토 기사×6, Lv6~7. **해법:** ① 정면(어려움) ② [설득 20] 용서 ③ 야영지 뒤 바위 언덕에서 천막 기름통 굴리기(불 — 엄폐 파괴) ④ 피하기: 야영지를 돌아가면 [2-S03] 복수조가 대신 온다. `docs/story/02_act2.md:182`
- · `ashcloak_slain` · [2-S03] 복수조 매복. [2-06]은 적대(설득 20 — 마로크의 용서). · `docs/story/02_act2.md:56`
- 등장: 루트별 — `house_kept_freed`면 저녁의 집 수사와 황혼 물든 마법사(복수) / `ashcloak_slain`이고 [2-S03]을 안 했으면 재망토 복수조 / 그 밖엔 흉조 사냥개 무리(기존 몬스터, 해시계탑 종소리에 몰려옴) `docs/story/02_act2.md:365`
- fled: 정찰대 3 — 대사 "아직 안 번졌군. 다행이다. …오늘은 지나가라." (낙인 2단계 `mark_spread_2`면 대신 전투). / slain: 복수조(재망토 기사×5, Lv6~7) — 전투 전 "사이라는 활을 먼저 겨눴다. 그건 안다. 그래도 사이라였다." `docs/story/02_act2.md:407`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 멈춘 축제 행렬 | 133,76 | `rr_ashcloak_0` | 적 | 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) | — | `data/maps/amber_fields.json:1289` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`rr_ashcloak_done`](../10_World_State_and_Flags/flags_opqr.md#rr_ashcloak_done) | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 물든 마법사](../03_NPC_Database/rr_house_0.md)(`rr_house_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 물든 마법사(`rr_house_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 사제 시종(`rr_house_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3)(`rr_house_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3)(`rr_house_4`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_0.md)(`rr_hound_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md)(`rr_hound_late_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_2`) — 인물·적 등장 조건(꺼져 있어야 함) |

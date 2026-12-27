# 아우 카드렉 (ma_fire_b)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 아우 카드렉 |
| 영어 이름 | Kadrek the Younger |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `ma_memory` |
| 맵 | [기억의 투기장](../02_World_and_Maps/memory_arena.md) |
| 처음 태도 | 적 |
| 전투 능력 | [불의 거인](../08_Combat_and_Character_Database/monsters.md#fire_giant) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_ma_fire_b`](../10_World_State_and_Flags/flags_def.md#dead_ma_fire_b)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 왕이 이긴 싸움들 | 29,16 | `ma_fire_b` | 적 | `ma_call_fire` 그리고 꺼짐(`dead_ma_fire_b`) | — | `data/maps/memory_arena.json:75` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/orc_lord.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_ma_fire_b`](../10_World_State_and_Flags/flags_def.md#dead_ma_fire_b) | [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [아우 카드렉](../03_NPC_Database/ma_fire_b.md)(`ma_fire_b`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_fire_b` — 맵 변화: link |

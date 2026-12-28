# 긴 겨울 (ma_white)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 긴 겨울 |
| 영어 이름 | Longwinter |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `ma_memory` |
| 맵 | [기억의 투기장](../02_World_and_Maps/memory_arena.md) |
| 처음 태도 | 적 |
| 전투 능력 | [성룡 백룡](../08_Combat_and_Character_Database/monsters.md#adult_white_dragon) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_ma_white`](../10_World_State_and_Flags/flags_def.md#dead_ma_white)이(가) 켜진다. |
| 관련 퀘스트 | [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md)(퀘스트 단계 white) |
| 실행 확인 | 맵 짓기 확인 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **떠난 경비병** · `torvan_left` · 바르탄 피난민들과 남는다. 경계가 영지를 삼키는 해, 피난민을 이끌고 남쪽으로 간다. 리네 소식은 끝까지 듣지 못한다(E1·E5면 마지막 줄: "그해 겨울, 수염 없는 남자를 찾는 소녀가 남쪽 마을에 왔다"). · `docs/story/companions.md:119`
- · `house_kept_freed` + (E1·E1b·E5) · 저녁의 집 쉼터에서 깨어난 이들은 대부분 그해 겨울을 넘기지 못했다. 그들은 그 겨울을 자기 손으로 살았다. 세레이 담은 그들의 장례를 모두 직접 치렀다. 종을 쳐서. · Most of those who woke in the House's sanctuary did not survive that winter. They lived that winter with their own hands. Serei Dahm held every one of their funerals herself. Ringing the bell. · `docs/story/03_act3.md:332`
- · `torvan_left` + `world_sun_set` · 토르방은 바르탄 피난민들과 남쪽으로 갔다. 그해 겨울, 수염 없는 남자를 찾는 소녀가 남쪽 마을에 왔다. · Torvan went south with the Vartan refugees. That winter, a girl looking for a man without a beard came to a southern village. · `docs/story/03_act3.md:346`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 왕이 이긴 싸움들 | 25,15 | `ma_white` | 적 | `ma_call_white` 그리고 꺼짐(`dead_ma_white`) | — | `data/maps/memory_arena.json:23` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/frost_wolf.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_ma_white`](../10_World_State_and_Flags/flags_def.md#dead_ma_white) | 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 3 — 선택지 조건<br>대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 3 — 선택지 조건<br>대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 3 — 선택지 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [긴 겨울](../03_NPC_Database/ma_white.md)(`ma_white`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_white` — 맵 변화: link<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_0` — 물이 빠지는 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_1` — 물이 빠지는 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_2` — 물이 빠지는 조건<br>퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 white |

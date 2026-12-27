# 성을 먹은 불 (ma_red)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 성을 먹은 불 |
| 영어 이름 | The Fire That Ate the Castle |
| 상태 | **확인 필요** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `ma_memory` |
| 맵 | [기억의 투기장](../02_World_and_Maps/memory_arena.md) |
| 처음 태도 | 적 |
| 전투 능력 | [성룡 적룡](../08_Combat_and_Character_Database/monsters.md#adult_red_dragon) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_ma_red`](../10_World_State_and_Flags/flags_def.md#dead_ma_red)이(가) 켜진다. |
| 관련 퀘스트 | [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md)(퀘스트 단계 red) |
| 실행 확인 | 맵 짓기 확인 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 3 센 욕 · 이성을 잃은 순간, 입이 험한 사람 · 시발 · fuck · `docs/story/VOICE_GUIDE.md:94`
- · 4 패드립 · 상대의 부모를 건드려 이성을 끊으려 할 때 · 느그 어미, 애비 없는 새끼, 니 애미 · your whore of a mother 대신 your mother / whose bastard are you · `docs/story/VOICE_GUIDE.md:95`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 왕이 이긴 싸움들 | 25,15 | `ma_red` | 적 | `ma_call_red` 그리고 꺼짐(`dead_ma_red`) | — | `data/maps/memory_arena.json:125` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/katumba.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_ma_red`](../10_World_State_and_Flags/flags_def.md#dead_ma_red) | 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 7 — 선택지 조건<br>대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 7 — 선택지 조건<br>대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 7 — 선택지 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [성을 먹은 불](../03_NPC_Database/ma_red.md)(`ma_red`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_red` — 맵 변화: link<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_0` — 물이 빠지는 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_1` — 물이 빠지는 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_2` — 물이 빠지는 조건<br>퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 red |

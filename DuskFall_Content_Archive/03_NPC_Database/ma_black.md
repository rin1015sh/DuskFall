# 늪의 어머니 (ma_black)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 늪의 어머니 |
| 영어 이름 | The Mother of the Mire |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `ma_memory` |
| 맵 | [기억의 투기장](../02_World_and_Maps/memory_arena.md) |
| 처음 태도 | 적 |
| 전투 능력 | [성룡 흑룡](../08_Combat_and_Character_Database/monsters.md#adult_black_dragon) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_ma_black`](../10_World_State_and_Flags/flags_def.md#dead_ma_black)이(가) 켜진다. |
| 관련 퀘스트 | [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md)(퀘스트 단계 black) |
| 실행 확인 | 맵 짓기 확인 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 올루네(Olune), 모든 하루를 닫는 어머니** — 해넘이·쉼·끝맺음. 죽은 이를 눕히고, 하루를 끝내 다음 날을 가능하게 한다. `docs/story/00_overview.md:43`
- · 오르소 케인 · 바드 · 하프오크 33 · 범죄자 · **기회주의 루트** [1-S06] 장원 지하실 · 어머니와 싸운 아침, 굳은 이들의 물건 · 축제 거리의 어머니 — 반지냐 노래냐 · `docs/story/00_overview.md:227`
- · 기회주의 루트 전용 동료 **오르소 케인** · 장원 지하실 [1-S06] 영입 → 유물 창고 → [2-S02] 빚쟁이에게 넘기기 가능 · [2-S07] 페란 → [3-01] 어머니. 대화 7개(+ `debt_collector`), `cq_orso`·`sq_deferred_tithe`, 에필로그 7줄 · `docs/story/00_overview.md:455`
- 한 줄:** 경계 안 굳은 사람들의 물건을 파는 가수 — 매년 조금씩 수도로, 어머니가 서 있는 거리로 가까워지며. `docs/story/companions.md:574`
- 원하는 것:** 돈, 그리고 어머니를 보러 가는 '여비'. **필요한 것:** 멈춘 사람도 사람이라는 걸 인정하고, 15년 늦은 노래를 부르기. `docs/story/companions.md:575`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 왕이 이긴 싸움들 | 25,15 | `ma_black` | 적 | `ma_call_black` 그리고 꺼짐(`dead_ma_black`) | — | `data/maps/memory_arena.json:95` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/mire_shade.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_ma_black`](../10_World_State_and_Flags/flags_def.md#dead_ma_black) | 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 4 — 선택지 조건<br>대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 4 — 선택지 조건<br>대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 4 — 선택지 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [늪의 어머니](../03_NPC_Database/ma_black.md)(`ma_black`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_black` — 맵 변화: link<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_0` — 물이 빠지는 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_1` — 물이 빠지는 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_2` — 물이 빠지는 조건<br>퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 black |

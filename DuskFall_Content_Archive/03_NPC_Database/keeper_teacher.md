# 스승의 석상 (keeper_teacher)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 스승의 석상 |
| 영어 이름 | The Teacher's Statue |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `garden_keepers` |
| 맵 | [호박 정원](../02_World_and_Maps/amber_garden.md) |
| 처음 태도 | 적 |
| 전투 능력 | [정원 수호자](../08_Combat_and_Character_Database/monsters.md#garden_keeper) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_keeper_teacher`](../10_World_State_and_Flags/flags_def.md#dead_keeper_teacher)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 160년 → · 해마다 **큰 해넘이제** — 올루네 사제들이 그해 죽은 이를 노래로 보내고, 왕이 그 이름을 전부 읽는다. 베스페론은 140번 읽었다. 왕비 리세아, 세 자녀, 손자, 친구, 스승의 이름을 차례로 · `docs/story/00_overview.md:52`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 정원](../02_World_and_Maps/amber_garden.md) | 호박 정원 | 28,27 | `keeper_teacher` | 적 | (`garden_awake` 또는 `dead_keeper_teacher`) | — | `data/maps/amber_garden.json:333` |

겉모습: 인형 설정 `{"accent": "#9c9682", "accent2": "#6f6a5a", "beard": "beard_sage", "body_type": "body_m", "carved": true, "eye_color": "#ffb84a", "eye_doll": {"white": false}, "hair": "#807a69", "hair_style": "hair_long", "mood": "calm", "outfit_parts": ["stole"], "skin": "#87816f", "skin_kind": "stone", "tunic": "#89836f"}` · 그림 `res://assets/actors/monsters/nameless_statue.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_keeper_teacher`](../10_World_State_and_Flags/flags_def.md#dead_keeper_teacher) | [호박 정원](../02_World_and_Maps/amber_garden.md)의 [스승의 석상](../03_NPC_Database/keeper_teacher.md)(`keeper_teacher`) — 인물·적 등장 조건<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_teacher` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함) |

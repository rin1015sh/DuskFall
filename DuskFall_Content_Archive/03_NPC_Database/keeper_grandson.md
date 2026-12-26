# 손자의 석상 (keeper_grandson)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 손자의 석상 |
| 영어 이름 | The Grandson's Statue |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `garden_keepers` |
| 맵 | [호박 정원](../02_World_and_Maps/amber_garden.md) |
| 처음 태도 | 적 |
| 전투 능력 | [정원 수호자](../08_Combat_and_Character_Database/monsters.md#garden_keeper) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_keeper_grandson`](../10_World_State_and_Flags/flags_def.md#dead_keeper_grandson)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- > 새 맵: `amber_garden` — 작은 40×40. 꿈의 정원 그대로. 공중에 멈춘 꽃잎(이동을 막지 않는 장식), 가운데 돌 의자, 둘레에 정원지기 석상 여섯(돌 골렘 — 평소 장식). 전투 구역 `garden`(거부 시). `docs/story/02_act2.md:314`
- 등장: 베스페론(인간 위저드 왕 — 이 장면에선 전투 불가 환영에 가까운 실체: 거부 시 사라짐), 정원지기 석상×6(돌 골렘 바탕 '정원 수호자' CR 4) `docs/story/02_act2.md:321`
- 구현(2026-12-24): 계기는 의자 앞에 다가서면(구역 `chair`). 거래(b_*)를 받아들인 뒤에도 이어서 물을 수 있다(끝까지 듣기와 거래는 함께 된다). 리네가 깨어 있으면(`torvan_daughter_woken`) 토르방 소원은 안 나온다. 정원 수호자는 석상이 서 있던 자리에서 깨어나고, 정원을 빠져나가면 제자리로 돌아간다. `docs/story/02_act2.md:335`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 정원](../02_World_and_Maps/amber_garden.md) | 호박 정원 | 28,22 | `keeper_grandson` | 적 | (`garden_awake` 또는 `dead_keeper_grandson`) | — | `data/maps/amber_garden.json:307` |

겉모습: 인형 설정 `{"accent": "#9c9682", "accent2": "#6f6a5a", "beard": "beard_none", "body_type": "body_m", "carved": true, "eye_color": "#ffb84a", "eye_doll": {"white": false}, "hair": "#807a69", "hair_style": "hair_messy", "mood": "calm", "outfit_parts": ["scarf"], "skin": "#948c79", "skin_kind": "stone", "tunic": "#89836f"}` · 그림 `res://assets/actors/monsters/nameless_statue.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_keeper_grandson`](../10_World_State_and_Flags/flags_def.md#dead_keeper_grandson) | [호박 정원](../02_World_and_Maps/amber_garden.md)의 [손자의 석상](../03_NPC_Database/keeper_grandson.md)(`keeper_grandson`) — 인물·적 등장 조건<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_grandson` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함) |

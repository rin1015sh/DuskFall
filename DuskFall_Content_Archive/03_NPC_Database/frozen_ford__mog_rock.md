# 고블린 아이 모그 (frozen_ford.mog_rock)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 고블린 아이 모그 |
| 영어 이름 | Mog, a Goblin Child |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `ff_kids` |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [고블린 졸개](../08_Combat_and_Character_Database/monsters.md#goblin_minion) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md)(퀘스트 단계 home (완료), 퀘스트 단계 home_quiet (완료), 퀘스트 단계 met, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 15년간 · 황혼 경계가 해마다 몇 리씩 밖으로 밀려남. 경계 안 땅을 잃은 **회색귀 고블린**·짐승들이 변경으로 밀려남 · `docs/story/00_overview.md:59`
- · **회색귀 고블린** (밀려난 자들) · 먹고 살 땅. 언젠가 옛 굴로 돌아가기 · 두목 그루샥(기존 goblin_boss 재해석), 늙은 이야기꾼 니브 · 1막 감시탑에서 통행세·식량으로 화해 → 잿개울 움푹 땅 무리 설득(`goblins_resettled`) · 감시탑·움푹 땅에서 몰살(`goblins_slain`), 바르탄에 노역으로 팔면(`goblins_sold`) · `docs/story/00_overview.md:205`
- · 11 · 기존 콘텐츠(감시탑·잿개울·캠프)가 자리 잡음 · **통과** · 감시탑 [1-01]~1-05, 잿개울 [1-08]~1-S03, 캠프지기=우르사. 브리엔·오렌 정리는 engine_needs 7절 · `docs/story/00_overview.md:416`
- 처음 1시간 점검:** 감시탑~잿개울 앞부분([1-01]~[1-10])에는 베스페론·황혼낙하라는 말이 없다. 브루나의 "저녁", 고블린의 "해가 안 지는 저녁"만 있다. `docs/story/01_act1.md:32`
- 장소: `fallen_watch` / cave 구역(기존) — 잠긴 상자 `cave_chest` 옆에 **새 조사 지점 `caravan_packs`**(고블린이 끌고 온 행렬 짐 더미) `docs/story/01_act1.md:107`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 흰 이빨 바위 | 13,9 | `mog_rock` | 중립 | 꺼짐(`ff_mog_home`) | [ff_mog](../04_Dialogue_Database/ff_mog.md) | `data/maps/frozen_ford.json:120` |

겉모습: 인형 설정 `{"anatomy": {"feet": "bare", "hands": "claw", "skull": "goblin", "stance": {"arms": 8.0, "crouch": 16.0, "neck": 12.0, "splay": 8.0}, "weight": "light"}, "body_mul": {"head_r": 1.34}, "extras": ["ears_big"], "eye_color": "#d8b030", "hair": "#00000000", "hunch": 6.0, "skin": "#7a8a4a", "template": "small", "tunic": "#c88a3a", "weapon": ""}` · 그림 `res://assets/actors/monsters/goblin.webp`

## 상황별 대사 전문

### 대화 ff_mog

전체 분기: [ff_mog](../04_Dialogue_Database/ff_mog.md) · 기획 메모: 얼어붙은 여울 — 마흔한 번째 아이. 용이 혼자라서 가 있다.

- 언제: 얼어붙은 여울의 고블린 아이 모그에게 말 걸기(칸 13,9) — 꺼짐(`ff_mog_home`)
- 언제: 얼어붙은 여울의 모그에게 말 걸기(칸 16,44) — `ff_mog_home`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `ff_mog_home` 그리고 `dead_iskil`이면 → `tent2`
- 말머리: `ff_mog_home` 그리고 `ff_iskil_yes`이면 → `tent`
- 말머리: `ff_mog_home`이면 → `tent0`
- 말머리: `dead_iskil`이면 → `dead`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/ff_mog.md#node-greet) | 시작 | 「[whisper]조용히 해. 얘 지금 버섯이 걱정돼서 그래.[/whisper]」 아이가 용의 앞발을 토닥입니다. 장갑을 끼지 않은 손입니다. | `granny`, `no`, `scared` |
| [granny](../04_Dialogue_Database/ff_mog.md#node-granny) | `greet` 1번 | 「장갑이 마흔 켤레잖아. 나만 없으면 [slow]딱 맞아.[/slow]」 아이가 손가락을 접었다 폅니다. 「할매한테 나 잘 있다고 해. 여기 안 추워. 얘가 바람 막아 줘.」 | `no` |
| [scared](../04_Dialogue_Database/ff_mog.md#node-scared) | `greet` 2번 | 「뭐가? 얘가? [grin]얘 천둥 무서워해.[/grin]」 뒤에서 용이 헛기침을 합니다. | `no` |
| [no](../04_Dialogue_Database/ff_mog.md#node-no) | `greet` 3번; `granny` 1번; `scared` 1번 | 「얘 혼자 두고? [stern]아저씨들은 얘 우는 거 못 봤지.[/stern] 얘가 가라고 하면 갈게. 진짜로 가라고 하면.」 | 끝 |
| [dead](../04_Dialogue_Database/ff_mog.md#node-dead) | 시작 | 「…눈이 안 감겨.」 아이가 용의 눈꺼풀을 쓸어내려 보지만 너무 무겁습니다. 「[sad]아직 안 끝났는데. 얘기.[/sad]」 | `home` |
| [home](../04_Dialogue_Database/ff_mog.md#node-home) | `dead` 1번; `dead` 2번 | 아이가 고개를 끄덕입니다. 내려가는 동안 한마디도 하지 않습니다. | 끝 |
| [tent](../04_Dialogue_Database/ff_mog.md#node-tent) | 시작 | 「걔 엄마 찾으러 간대. 크면.」 아이가 팔을 한껏 벌려 봅니다. 「[proud]내가 이만해지면 타도 된댔어.[/proud]」 | 끝 |
| [tent0](../04_Dialogue_Database/ff_mog.md#node-tent0) | 시작 | 「내일 또 갈 거야. 할매 몰래.」 아이가 [whisper]할멈이 듣고 있는 줄 모르고[/whisper] 말합니다. | 끝 |
| [tent2](../04_Dialogue_Database/ff_mog.md#node-tent2) | 시작 | 「얘기 안 해. 끝까지 들을 사람이 없어.」 아이는 새 장갑을 끼고 있습니다. 손을 꼭 쥐고 있습니다. | 끝 |

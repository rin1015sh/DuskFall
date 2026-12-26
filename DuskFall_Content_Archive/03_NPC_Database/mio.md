# 미오 (mio)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 미오 |
| 영어 이름 | Mio |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `refugees` — 공동체 물방앗간 사람들 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [고블린 졸개](../08_Combat_and_Character_Database/monsters.md#goblin_minion) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_mio`](../10_World_State_and_Flags/flags_def.md#dead_mio)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, fight, king, seat, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 등장: 피난민들(중립 NPC 무리 — 바크만), 과부 이다(인간, friendly), 늙은 보르스 데일(인간 퇴역 경비대장, indifferent, 술에 취함), 앓는 아이 미오와 그 어머니(friendly), 레오닉(→[1-15]) `docs/story/01_act1.md:354`
- [C-브루나-1] 상냥한 목소리 — 앓는 아이 미오. 브루나가 고칠 수 없는 열병. `bruna_in_party` 필요. `docs/story/01_act1.md:361`
- 장소: `vartan_march` 캠프 / 미오의 천막 `docs/story/companions.md:307`
- 계기: 미오의 어머니 클릭 `docs/story/companions.md:308`
- 등장: 미오(인간 아이, 열병), 미오의 어머니(friendly) `docs/story/companions.md:310`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 버려진 물방앗간 | 23,114 | `mio` | 중립 | `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`) | [af_mio](../04_Dialogue_Database/af_mio.md) | `data/maps/amber_fields.json:653` |

겉모습: 인형 설정 `{"anatomy": {"feet": "bare", "hands": "human", "skull": "human"}, "extras": [], "hair": "#4a3020", "hair_style": "hair_short", "skin": "#d8a880", "tunic": "#8a6a4a"}` · 그림 `res://assets/actors/monsters/goblin.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_mio`](../10_World_State_and_Flags/flags_def.md#dead_mio) | 이름의 책 `mio` — 이름의 책에 적힘 |
| [`spared_mio`](../10_World_State_and_Flags/flags_stuv.md#spared_mio) | 이름의 책 `mio` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 af_mio

전체 분기: [af_mio](../04_Dialogue_Database/af_mio.md) · 기획 메모: 종 3 뒤 방앗간의 미오와 어머니 — 열이 내린 아이가 브루나를 찾아 경계를 넘었다. mio_keeps_bell → 브루나 결말 한 장

- 언제: 호박 평원의 미오의 어머니에게 말 걸기(칸 22,114) — `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`)
- 언제: 호박 평원의 미오에게 말 걸기(칸 23,114) — `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/af_mio.md#node-greet) | `why` 1번; `bruna` 1번 | 아이는 열이 다 내렸는데도 이마에 젖은 천을 두르고 있습니다. 턱을 치켜든 걸 보니 이제는 훈장인 모양입니다. 「[proud]나 이제 안 뜨거워요. 만져 봐도 돼요. 엄마가 아무나 만지게 하지 말랬는데, 당신은 아무나 아니래요.[/proud]」 | `bell`, `bruna`, `bye`, `why` |
| [why](../04_Dialogue_Database/af_mio.md#node-why) | `greet` 2번 | 「열이 안 내릴 때 옆에 있던 사람이 여기로 갔대서요. 엄마는 고맙다고 하러 왔고, 나는 그 종 보러 왔어요. 허리에 달린 거. 소리 안 내던데. 고장 났어요?」 | `greet` |
| [bruna](../04_Dialogue_Database/af_mio.md#node-bruna) | `greet` 1번 | 브루나가 이마에서 손등을 떼는 동안, 아이는 벌써 브루나의 허리에 달린 종을 만지작거립니다. 브루나: 「[smile]식었네요. 진짜로. …이거 고장 난 거 아니에요. 차례를 기다리는 거예요. 누가 다 끝냈을 때, 잘 끝냈을 때 치는 거라서.[/smile]」 「못 끝내면요?」 그 말에 종을 쥔 브루나의 손이 멈춥니다. 브루나: 「그때도 쳐요. [slow]그때는 더 크게요.[/slow]」 | `greet` |
| [bell](../04_Dialogue_Database/af_mio.md#node-bell) | `greet` 3번 | 「[proud]브루나 아저씨가 가르쳐 줬어요. 세게 치는 게 아니래요. 치고 나서 손을 안 떼는 거래요. 끝날 때까지.[/proud]」 옆에 있던 어머니가 아이의 머리를 쓸어 넘겨 줍니다. 미오의 어머니: 「[smile]방앗간에 작은 사당을 하나 놓기로 했어요. 누가 돌볼지는 아직인데… 애가 자꾸 자기래요.[/smile]」 | `grown`, `keeper` |
| [keeper](../04_Dialogue_Database/af_mio.md#node-keeper) | `bell` 1번 | 어머니가 어쩔까 하고 아이를 봅니다. 아이는 벌써 종을 달라고 손을 내밀고 있습니다. 미오의 어머니: 「[smile]그럼 어른 될 때까지는 내가 옆에 있을게요. …종은 하나 더 만들어야겠네요. 작은 걸로.[/smile]」 | 끝 |
| [grown](../04_Dialogue_Database/af_mio.md#node-grown) | `bell` 2번 | 아이가 입을 삐죽 내밀자 어머니가 웃음을 터뜨립니다. 미오의 어머니: 「[smile]그래요. 애는 애 일을 해야죠. 뛰고, 넘어지고. 내가 할게요. 나도 사흘 밤 손을 안 뗐으니까.[/smile]」 | 끝 |
| [bye](../04_Dialogue_Database/af_mio.md#node-bye) | `greet` 4번 | 아이는 이마의 천을 풀었다가 더 단단히 고쳐 묶습니다. 「[proud]이건 안 벗을 거예요. 이겨서 받은 거니까.[/proud]」 | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 이마가 식어 있었다. 이번에는 다행이 아니다.

`data/content/name_lines.json:39`

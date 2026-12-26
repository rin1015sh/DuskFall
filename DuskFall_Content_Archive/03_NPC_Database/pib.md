# 잠든 채 걷는 핍 (pib)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 잠든 채 걷는 핍, 핍 |
| 영어 이름 | Pib, Who Walks Asleep |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `greyears` — 공동체 회색귀 |
| 맵 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [고블린 졸개](../08_Combat_and_Character_Database/monsters.md#goblin_minion) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_pib`](../10_World_State_and_Flags/flags_def.md#dead_pib)이(가) 켜진다. |
| 관련 퀘스트 | [어미버섯](../05_Quest_Database/sq_mother_cap.md)(퀘스트 단계 burned_safe (완료), 퀘스트 단계 kids, 퀘스트 단계 moved, 퀘스트 단계 three, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 그 밤**(`torvan_daughter_woken`): 토르방이 잠든 리네 곁에서 나무 말을 깎는다. "애가 나를 '아저씨'라고 부른다. …괜찮다. 아저씨면 됐다. 살아만 있으면." 선택지 "[통찰] 괜찮지 않잖소." → "…안 괜찮다. 안 괜찮은데, 그래도 된다. 그게 아버지라는 거다." `docs/story/companions.md:88`
- 커튼 뒤 엄마 목소리 → `tis_last_lie`: "'나 여기 있어, 페르. 자.'" — 페르: "…응. 거기 있구나. 다행이다." 그는 웃으며 잠든다. 티스는 커튼 뒤에서 아침까지 같은 말을 반복한다. `docs/story/companions.md:187`
- 커튼을 걷음([설득 16 / `tis_own_voice`면 13] 플레이어가 "네 목소리로 해") → `tis_curtain_opened`: 티스: "아빠. 나야. 티스." 페르: (한참) "…티스? 많이 컸네. 엄마는?" 티스: "엄마는… 잘 있어. 아빠, 나 이제 거짓말 안 해. 그래서 이 말만 할게. 사랑해." — 페르가 그 말을 기억할지는 모른다. 그는 웃으며 잠든다. `docs/story/companions.md:188`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) | 새끼방 > 새끼방 | 262,14 | `pib` | 중립 | 꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`) | [gw_pib](../04_Dialogue_Database/gw_pib.md) | `data/maps/greyear_warren.json:53` |
| [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) | 우물방 > 우물방 | 163,11 | `pib_well` | 중립 | `gw_kids_moved` 그리고 꺼짐(`dead_pib`) | [gw_pib_after](../04_Dialogue_Database/gw_pib_after.md) | `data/maps/greyear_warren.json:66` |

겉모습: 인형 설정 `{"anatomy": {"feet": "bare", "hands": "claw", "skull": "goblin"}, "extras": ["ears_big"], "hair": "#8a7a5a", "skin": "#7a8a5a", "tunic": "#7a6a8a"}` · 그림 `res://assets/actors/monsters/goblin.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_pib`](../10_World_State_and_Flags/flags_def.md#dead_pib) | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib_well`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `pib` — 이름의 책에 적힘 |
| [`spared_pib`](../10_World_State_and_Flags/flags_stuv.md#spared_pib) | 이름의 책 `pib` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 gw_pib

전체 분기: [gw_pib](../04_Dialogue_Database/gw_pib.md) · 기획 메모: 굳은 새끼 여덟 가운데 반만 잠든 아이. 정착 갈래가 아니어도 새끼들을 옮길 수 있다.

- 언제: 회색귀 옛 굴의 잠든 채 걷는 핍에게 말 걸기(칸 262,14) — 꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gw_pib.md#node-greet) | 시작 | 여덟 아이 가운데 하나가 눈을 감은 채로 당신 쪽으로 돌아섭니다. 발목에 감긴 뿌리가 길게 따라 늘어납니다. 「[wave]…술래야?[/wave] 나 안 숨었어. 엄마가 노래해서 못 숨었어.」 | `carry`, `mama`, `talk` |
| [mama](../04_Dialogue_Database/gw_pib.md#node-mama) | `greet` 1번; `talk` 1번 | 「갓 쓴 엄마. 저 아래. 우리 꿈을 먹어. 맛있대. 대신 안 아프게 해 준대. 안 늙게 해 준대.」 아이가 눈을 감은 채 손가락을 하나씩 꼽습니다. 「[sad]꿈이 이제 [b]세 개[/b]밖에 안 남았어. 술래잡기 꿈이랑, 버섯죽 꿈이랑, 할매 꿈.[/sad]」 | `gone` |
| [gone](../04_Dialogue_Database/gw_pib.md#node-gone) | `mama` 1번 | 핍의 감은 눈꺼풀 밑에서 눈동자가 이리저리 움직입니다. 「몰라. 저기 버섯 걸어 다니는 거 봤지? 걔들도 옛날에 꿈이 있었대.」 | — |
| [talk](../04_Dialogue_Database/gw_pib.md#node-talk) | `greet` 2번 | 「제일 작아서. 뿌리가 나한테는 반만 감겼어. 그래서 반만 자.」 | `mama` |
| [carry](../04_Dialogue_Database/gw_pib.md#node-carry) | `greet` 3번 | 아이는 생각보다 훨씬 가볍습니다. 당신은 한 명씩 안아서 우물방으로 나릅니다. 여덟 번째인 핍은 제 발로 걷겠다고 우깁니다. 눈은 여전히 감은 채입니다. 「엄마가 울어. [fade]근데 이제 작게 들려.[/fade]」 | — |

### 대화 gw_pib_after

전체 분기: [gw_pib_after](../04_Dialogue_Database/gw_pib_after.md)

- 언제: 회색귀 옛 굴의 핍에게 말 걸기(칸 163,11) — `gw_kids_moved` 그리고 꺼짐(`dead_pib`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gw_pib_after.md#node-greet) | 시작 | 핍이 우물가에 걸터앉아 발을 흔들고 있습니다. 이제 눈은 반쯤 떴습니다. 「다른 애들은 아직 자. 해가 지면 깰 거래. 두레박 할배가 꿈에서 그랬어.」 | `names`, `song` |
| [song](../04_Dialogue_Database/gw_pib_after.md#node-song) | `greet` 3번 | 「[grin]아니. 대신 배고파. 꿈에서는 배 안 고팠는데.[/grin]」 핍이 제 배를 통통 두드려 봅니다. 북 같은 소리가 나자 그게 우스운지 깔깔 웃습니다. | — |
| [names](../04_Dialogue_Database/gw_pib_after.md#node-names) | `greet` 2번 | 핍이 진지한 얼굴로 손가락을 꼽습니다. 「여덟 중에 셋은 이름이 없대. 이름 붙이기 전에 잠들어서. 그루샥 아저씨가 나보고 정하래. 하나는 버섯. 하나는 버섯 둘. 하나는… 키 큰 거로 하고 싶은데. 너희처럼.」 | `mine`, `three` |
| [mine](../04_Dialogue_Database/gw_pib_after.md#node-mine) | `names` 1번 | 핍이 당신의 이름을 입속에서 몇 번 굴려 봅니다. 「너무 길다. 앞에만 쓸게.」 그러고는 잠든 새끼 하나의 귀에 대고 그 이름을 속삭입니다. 아이의 발가락이 꼼지락거립니다. 들은 모양입니다. | 끝 |
| [three](../04_Dialogue_Database/gw_pib_after.md#node-three) | `names` 2번 | 반쯤 감겨 있던 핍의 눈이 번쩍 뜨입니다. 「[grin][b]그치![/b] 나도 그 생각 했어. 근데 어른이 말해야 진짜가 되는 거래.[/grin]」 | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 깨지 못했다.

`data/content/name_lines.json:52`

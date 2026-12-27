# 보모 할멈 뭅 (ff_mup)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 보모 할멈 뭅 |
| 영어 이름 | Granny Mup |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `ff_kids` |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [고블린 졸개](../08_Combat_and_Character_Database/monsters.md#goblin_minion) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_ff_mup`](../10_World_State_and_Flags/flags_def.md#dead_ff_mup)이(가) 켜진다. |
| 관련 퀘스트 | [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md)(퀘스트 단계 asked, 퀘스트 시작); [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md)(퀘스트 단계 fuel) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 마흔한 켤레의 천막 | 17,46 | `mup` | 중립 | 꺼짐(`dead_ff_mup`) | [ff_mup](../04_Dialogue_Database/ff_mup.md) | `data/maps/frozen_ford.json:155` |

겉모습: 인형 설정 `{"anatomy": {"feet": "bare", "hands": "claw", "skull": "goblin", "stance": {"arms": 8.0, "crouch": 16.0, "neck": 12.0, "splay": 8.0}, "weight": "light"}, "body_mul": {"head_r": 1.34}, "extras": ["ears_big"], "eye_color": "#d8b030", "hair": "#00000000", "hunch": 22.0, "skin": "#8a9450", "template": "small", "tunic": "#6a4a5a", "weapon": ""}` · 그림 `res://assets/actors/monsters/goblin.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_ff_mup`](../10_World_State_and_Flags/flags_def.md#dead_ff_mup) | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [보모 할멈 뭅](../03_NPC_Database/ff_mup.md)(`mup`) — 인물·적 등장 조건(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 ff_mup

전체 분기: [ff_mup](../04_Dialogue_Database/ff_mup.md) · 기획 메모: 얼어붙은 여울 — 고블린 아이 마흔하나를 돌보는 할멈. 숯굽는 숲의 결과에 따라 숯이 있거나 없다.

- 언제: 얼어붙은 여울의 보모 할멈 뭅에게 말 걸기(칸 17,46) — 꺼짐(`dead_ff_mup`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `ff_thaw`이면 → `spring`
- 말머리: `ff_mog_home` 그리고 꺼짐(`ff_mup_paid`)이면 → `found`
- 말머리: `ff_mup_paid`이면 → `found2`
- 말머리: `ff_mup_asked`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/ff_mup.md#node-greet) | 시작 | 등이 굽은 고블린 할멈이 아이들의 머리를 하나씩 짚으며 셉니다. 「서른아홉. 마흔. 마흔. …마흔.」 손이 허공을 짚습니다. 「[stern]어른이면 거기 서. 애들 겨우 재웠어.[/stern]」 | `coal_no`, `coal_yes`, `missing`, `why` |
| [missing](../04_Dialogue_Database/ff_mup.md#node-missing) | `greet` 1번; `why` 1번; `coal_yes` 1번; `coal_no` 3번 | 「모그. 말 많은 놈. 장갑이 마흔 켤레라고 했더니 자기는 없어도 된다고…. 그러고는 안 보여.」 할멈의 손이 떨립니다. 「[tremble]나는 마흔하나까지 셀 줄 알아. 딱 마흔하나까지만.[/tremble]」 | `go`, `why` |
| [why](../04_Dialogue_Database/ff_mup.md#node-why) | `greet` 2번; `missing` 2번 | 「겨울이 여기 걸렸을 때 애들은 못 걸었거든. 어른들은 남쪽으로 숯을 구하러 갔고. [slow]애들이 안 커.[/slow] 열다섯 해째 젖니가 안 빠져. 자장가를 하도 불러서 [tired]내 꿈에도 나와.[/tired]」 | `go`, `missing` |
| [coal_yes](../04_Dialogue_Database/ff_mup.md#node-coal_yes) | `greet` 3번; `again` 1번; `found` 1번; `found2` 1번 | 「썰매가 왔거든. 세 삽쯤은 줄 수 있어.」 할멈이 자루를 끌러 줍니다. 「[stern]대신 강이 풀리면 애들 목욕은 네가 시켜.[/stern] 열다섯 해 밀렸어.」 | `go`, `missing` |
| [coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) | `greet` 4번; `again` 2번; `found` 2번; `found2` 2번 | 「[tired]보면 몰라.[/tired] 저 불이 마지막 자루야. 대장이 보내 준다고 했는데 썰매가 안 와.」 | `gave`, `go`, `missing`, `told` |
| [gave](../04_Dialogue_Database/ff_mup.md#node-gave) | `coal_no` 1번 | 불이 살아나자 자던 아이들이 잠결에 그쪽으로 굴러갑니다. 할멈이 하나씩 이불을 덮어 줍니다. 「…하룻밤이야. 하룻밤이면 됐어. 여긴 [grin]늘 하룻밤이거든.[/grin]」 | 끝 |
| [told](../04_Dialogue_Database/ff_mup.md#node-told) | `coal_no` 2번 | 할멈은 당신의 얼굴을 보고 다 압니다. 자는 아이의 이불을 여며 주는데, 오래 걸립니다. 「마지막 한 켤레는 자기가 뜬다고 했어. [slow]엄지가 두 개더라고.[/slow] 내가 막 웃었지.」 | `count`, `truth` |
| [truth](../04_Dialogue_Database/ff_mup.md#node-truth) | `told` 1번 | 「알아. 네 장화에 숯이 묻었어.」 할멈은 돌아보지 않습니다. 「[whisper]애들한테는 말하지 마. 세는 건 내가 할게.[/whisper]」 | 끝 |
| [count](../04_Dialogue_Database/ff_mup.md#node-count) | `told` 2번 | 「[whisper]애들한테는 말하지 마.[/whisper] 세는 건 내가 할게.」 할멈이 처음부터 다시 셉니다. 하나. 둘. | 끝 |
| [again](../04_Dialogue_Database/ff_mup.md#node-again) | 시작 | 「서른아홉. 마흔.」 할멈이 고개를 듭니다. 「찾았어? …아니구나.」 | `coal_no`, `coal_yes`, `go` |
| [found](../04_Dialogue_Database/ff_mup.md#node-found) | `spring` 1번 | 「[shout]마흔하나![/shout]」 자던 아이들이 다 깹니다. 「마흔하나, 마흔하나! [proud]오늘은 이것만 셀 거야.[/proud]」 할멈이 털실 뭉치 하나를 당신의 손에 쥐여 줍니다. 「가져가. 엄지가 둘인 건 모른 척하고.」 | `coal_no`, `coal_yes`, `go` |
| [found2](../04_Dialogue_Database/ff_mup.md#node-found2) | 시작 | 「하나 더 세도 되면 [smile]너도 셀 텐데.[/smile] 나는 마흔하나까지밖에 몰라서.」 | `coal_no`, `coal_yes`, `go` |
| [spring](../04_Dialogue_Database/ff_mup.md#node-spring) | 시작 | 「이가 빠졌어!」 할멈이 손바닥에 놓인 작은 젖니를 들이밉니다. 「열다섯 해 만에 [proud]첫 젖니야.[/proud] 봐, 봐. 이 못생긴 것 좀 봐.」 | `found`, `go` |
| [go](../04_Dialogue_Database/ff_mup.md#node-go) | `missing` 1번; `why` 2번; `coal_yes` 2번; `coal_no` 4번; `again` 3번; `found` 3번 | 「[whisper]문 닫고 가. 바람 들어와.[/whisper]」 천막에는 문이 없습니다. | 끝 |

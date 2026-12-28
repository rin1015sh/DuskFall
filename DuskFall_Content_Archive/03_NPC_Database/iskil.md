# 흰 이빨 이스킬 (iskil)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 흰 이빨 이스킬 |
| 영어 이름 | Iskil Whitefang |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `ff_dragon` |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [흰 이빨 이스킬](../08_Combat_and_Character_Database/monsters.md#iskil) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_iskil`](../10_World_State_and_Flags/flags_def.md#dead_iskil)이(가) 켜진다. |
| 관련 퀘스트 | [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md)(퀘스트 단계 home (완료), 퀘스트 단계 home_quiet (완료)) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 흰 이빨 바위 | 9,7 | `iskil` | 중립 | 꺼짐(`dead_iskil`) | [ff_iskil](../04_Dialogue_Database/ff_iskil.md) | `data/maps/frozen_ford.json:102` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/frost_wolf.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_iskil`](../10_World_State_and_Flags/flags_def.md#dead_iskil) | 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent2)<br>대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(dead)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [흰 이빨 이스킬](../03_NPC_Database/iskil.md)(`iskil`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 단계 home (완료)(꺼져 있어야 함)<br>퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 단계 home_quiet (완료)<br>에필로그 `byroads/ff_wings` — 에필로그 장면(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [ff_iskil/war](../04_Dialogue_Database/ff_iskil.md#node-war) | **전투 시작/적대**: 흰 이빨 이스킬와 그 세력 |

## 상황별 대사 전문

### 대화 ff_iskil

전체 분기: [ff_iskil](../04_Dialogue_Database/ff_iskil.md) · 기획 메모: 얼어붙은 여울 — 열다섯 해째 자라지 못한 어린 용. 고블린 아이 모그의 이야기를 듣고 있다. 키 잰 줄을 알아보면 얼음을 푸는 데 찬성한다.

- 언제: 얼어붙은 여울의 흰 이빨 이스킬에게 말 걸기(칸 9,7) — 꺼짐(`dead_iskil`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `ff_thaw` 그리고 `ff_iskil_yes`이면 → `grown`
- 말머리: `ff_thaw`이면 → `sulk`
- 말머리: `ff_iskil_yes`이면 → `friend`
- 말머리: `ff_mog_home`이면 → `alone`
- 말머리: `ff_iskil_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/ff_iskil.md#node-greet) | 시작 | 얼어붙은 보물 사이에 용이 엎드려 있습니다. 고블린 아이가 그 앞발에 기대앉아 한창 떠드는 중입니다. 「[stern]쉿. 지금 중요한 대목이다.[/stern]」 용이 당신을 흘겨봅니다. 「…그래서, 그 버섯이 뭐라고 했다고?」 | `demand`, `leave`, `wait` |
| [wait](../04_Dialogue_Database/ff_iskil.md#node-wait) | `greet` 1번 | 이야기는 길고 앞뒤가 안 맞습니다. 버섯이 세 번 죽고 네 번 살아납니다. 용이 아주 깊은 한숨을 쉽니다. 「좋은 이야기였다. 그런데 너희는 뭐냐. [stern]내 겨울에 발자국을 냈구나.[/stern]」 | `why` |
| [demand](../04_Dialogue_Database/ff_iskil.md#node-demand) | `greet` 2번 | 「내놓으라니. 제 발로 왔고, [b]제 발로 안 가는 거다.[/b]」 아이가 고개를 끄덕입니다. 용이 턱을 듭니다. 「너희야말로 누구 허락을 받고 내 겨울에 들어왔지?」 | `war`, `why` |
| [why](../04_Dialogue_Database/ff_iskil.md#node-why) | `wait` 1번; `demand` 1번; `alone` 1번; `again` 1번 | 「내 것이다. 여기서는 아무것도 변하지 않는다. 눈송이 하나까지 [slow]전부 내 것이다.[/slow] 누가 저 얼음을 녹이겠다면, 나는 그놈부터 얼릴 거다.」 | `angry`, `grow`, `leave`, `letgo`, `war` |
| [angry](../04_Dialogue_Database/ff_iskil.md#node-angry) | `why` 2번 실패; `why` 3번 실패 | 「[angry]보지 마![/angry]」 용이 날개를 펼치자 눈이 쏟아집니다. 「한 걸음만 더 오면 저 조각들 옆에 세워 주지.」 | `leave`, `war` |
| [grow](../04_Dialogue_Database/ff_iskil.md#node-grow) | `why` 1번; `why` 2번 성공 | 용이 날개로 바위를 가립니다. 늦었습니다. 「…어미가 그랬다. 내 키가 저 고드름에 닿으면 [drop]데리러 온다고.[/drop] 고드름도 안 자라고, 나도 안 자란다.」 | `mother`, `thaw` |
| [mother](../04_Dialogue_Database/ff_iskil.md#node-mother) | `grow` 2번 | 「모른다. 바깥은 열다섯 해가 갔겠지.」 용의 꼬리가 보물 하나를 끌어당깁니다. 「[whisper]왔다가, 내가 너무 작아서 못 알아본 걸지도.[/whisper]」 | `thaw` |
| [thaw](../04_Dialogue_Database/ff_iskil.md#node-thaw) | `grow` 1번; `mother` 1번 | 용은 오래 대답하지 않습니다. 아이가 용의 발톱을 톡톡 두드립니다. 「너 커도 얘기해 줄게.」 「[grin]…네가 커 봤자지.[/grin]」 용이 일어나 눈을 텁니다. 「강이 풀리는 날까지만 여기 있겠다. 저 애는 데려가라. [whisper]버섯 이야기는 이제 다 떨어졌더군.[/whisper]」 | `gift` |
| [gift](../04_Dialogue_Database/ff_iskil.md#node-gift) | `thaw` 1번 | 「이거. 우는 소리가 나서 잠을 못 잤다.」 용이 지팡이 하나를 발로 밀어 줍니다. 「상자는 열어 보든지. [slow]자라면 어차피 작아질 보물이다.[/slow]」 | 끝 |
| [letgo](../04_Dialogue_Database/ff_iskil.md#node-letgo) | `why` 3번 성공 | 「가고 싶으면 가라. 잡은 적 없다.」 아이가 아주 천천히 일어납니다. 용이 꼬리 끝을 내려다봅니다. 「…내일 또 와도 된다. 오라는 게 아니라, [whisper]와도 된다는 말이다.[/whisper]」 | 끝 |
| [alone](../04_Dialogue_Database/ff_iskil.md#node-alone) | 시작 | 용이 혼자 엎드려 있습니다. 「그 애가 앉던 자리는 [stern]밟지 마라.[/stern] 아직 따뜻하다.」 | `leave`, `why` |
| [again](../04_Dialogue_Database/ff_iskil.md#node-again) | 시작 | 「또 왔나. [stern]내 눈을 다 밟아 놓고.[/stern]」 | `leave`, `why` |
| [friend](../04_Dialogue_Database/ff_iskil.md#node-friend) | 시작 | 용이 바위 앞에 똑바로 서서 목을 있는 힘껏 뽑고 있습니다. 「…연습이다. 보지 마라.」 | 끝 |
| [grown](../04_Dialogue_Database/ff_iskil.md#node-grown) | 시작 | 바위에 열여섯 번째 줄이 있습니다. 열다섯 줄보다 손가락 하나만큼 높습니다. 「[proud]봐라. 봐라![/proud] 저 애는 아직 못 봤다. 말하지 마라. 내가 말할 거다.」 | 끝 |
| [sulk](../04_Dialogue_Database/ff_iskil.md#node-sulk) | 시작 | 용이 흐르는 강을 내려다보고 있습니다. 「내 것이었는데. [drop]전부 떠내려간다.[/drop]」 그러다가 발밑의 바위에서 무언가를 보고, 황급히 날개로 가립니다. 줄이 하나 늘었습니다. | 끝 |
| [war](../04_Dialogue_Database/ff_iskil.md#node-war) | `demand` 2번; `why` 4번; `angry` 2번 | 「[shout]내 거야![/shout]」 용이 아이를 날개로 밀어내고, 겨울을 통째로 들이마십니다. | 끝 |
| [leave](../04_Dialogue_Database/ff_iskil.md#node-leave) | `greet` 3번; `why` 5번; `angry` 1번; `alone` 2번; `again` 2번 | 용은 벌써 당신을 잊은 척하고 있습니다. | 끝 |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% — 「이스킬 — 겨울을 들이마신다」 | 이 겨울은 내 거야! 열다섯 해 동안 내가 지켰어! | `data/monsters/iskil.json:1` |

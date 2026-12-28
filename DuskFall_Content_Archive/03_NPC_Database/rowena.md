# 로웨나 마르로우 (rowena)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 로웨나 마르로우 |
| 영어 이름 | Rowena Marlowe |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `house` — 공동체 저녁의 집 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_rowena`](../10_World_State_and_Flags/flags_def.md#dead_rowena)이(가) 켜진다. |
| 관련 퀘스트 | [마지막 인사](../05_Quest_Database/cq_tis.md)(퀘스트 단계 exposed, 퀘스트 단계 let_go, 퀘스트 단계 tricked) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 8년 전 · 경계가 티스의 고향을 스침. 로웨나 마르로우가 스스로 걸어 들어감 · `docs/story/00_overview.md:61`
- · 티스 마르로우 · 로그 · 하플링 24 · 사기꾼 · 1막 잿개울 다리 · 거짓말, 떠난 엄마 · 해가 지면 아버지가 죽는다 — 마지막 거짓말 · `docs/story/00_overview.md:221`
- 등장: 티스 마르로우(하플링 로그 Lv2, indifferent), 통행소 산적(기존) `docs/story/01_act1.md:215`
- 등장: 로웨나 마르로우(friendly, 세력 `house`), 느린 마을 사람들 `docs/story/02_act2.md:194`
- 등장: 로웨나 마르로우(하플링 평민, friendly, 세력 `house`), 그녀의 '새 가족'(멈춘 평화 속 이웃들), 저녁의 집 수사 1 `docs/story/companions.md:160`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 고요골 | 83,112 | `rowena` | 중립 | 항상 | [tis_rowena](../04_Dialogue_Database/tis_rowena.md) | `data/maps/amber_fields.json:1122` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_rowena`](../10_World_State_and_Flags/flags_def.md#dead_rowena) | 이름의 책 `rowena` — 이름의 책에 적힘 |
| [`spared_rowena`](../10_World_State_and_Flags/flags_stuv.md#spared_rowena) | 이름의 책 `rowena` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 tis_rowena

전체 분기: [tis_rowena](../04_Dialogue_Database/tis_rowena.md) · 기획 메모: [C-티스-2] 고요골의 로웨나. 스스로 떠난 엄마. 속여 데려가기(tis_mother_tricked)·놓아주기(tis_mother_let_go)·폭로(tis_mother_exposed).

- 언제: 호박 평원의 로웨나 마르로우에게 말 걸기(칸 83,112) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `tis_mother_tricked`이면 → `after_tricked`
- 말머리: `tis_mother_let_go`이면 → `after_let_go`
- 말머리: `tis_mother_exposed`이면 → `after_exposed`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/tis_rowena.md#node-greet) | `place` 1번 | 우물가에서 하플링 여인이 물을 긷고 있습니다. 두레박이 한 번에 한 뼘씩, 보는 사람이 답답할 만큼 천천히 올라옵니다. 그런데도 여인은 웃는 얼굴입니다. 「[smile]어머, 손님이네. 고요골은 서두를 게 없어요. 물 한 잔 드릴까요?[/smile]」 | `leave`, `place`, `tis` |
| [place](../04_Dialogue_Database/tis_rowena.md#node-place) | `greet` 2번 | 로웨나가 물동이를 내려놓습니다. 그것만 하는데 숨을 세 번이나 쉽니다. 「아무도 부르지 않는 곳이요. 일하라고, 밥하라고, 울지 말라고. 저녁의 집 원장님이 축복해 주셨어요. 그래서 시간이 [slow]아주 천천히[/slow] 가요. 좋죠.」 | `greet` |
| [tis](../04_Dialogue_Database/tis_rowena.md#node-tis) | `greet` 1번 | 티스를 보자 로웨나의 웃는 얼굴이 천천히 풀립니다. 「[surprise]…티스? [slow]우리 티스?[/slow] 다 컸네.[/surprise]」 로웨나가 손을 뻗었다가 중간에 멈춥니다. 「[sad]아빠는? 아직— 아니, 묻지 않을게. 물으면 내가 나쁜 사람이 되니까.[/sad]」 티스가 농담을 하려고 입을 여는데, 아무 말도 나오지 않습니다. | `why` |
| [why](../04_Dialogue_Database/tis_rowena.md#node-why) | `tis` 1번 | 로웨나는 티스를 보지 않고, 물에 비친 제 얼굴을 보면서 말합니다. 「[tired]지쳤어. 아픈 남편, 우는 아이, 끝나지 않는 일. 경계가 마을을 스치던 밤에… 나 도망친 거 아니야. [b]걸어 들어왔어.[/b] 아무것도 안 해도 되는 데로.[/tired]」 거기까지 말하고 숨을 한 번 쉽니다. 「[tired]여기선 아무도 날 안 불러. 그게 얼마나 좋은지, 넌 모를 거야.[/tired]」 | `slip` |
| [slip](../04_Dialogue_Database/tis_rowena.md#node-slip) | `why` 1번 | 티스의 장갑 밑이 [gold]호박빛[/gold]으로 달아오릅니다. 말하려던 것도 아닌데 입이 먼저 열리고, 거기서 나온 것은 티스의 목소리가 아닙니다. 티스: 「'[wave]나 여기 있어, 페르. 자.[/wave]'」 로웨나가 그대로 얼어붙습니다. 「[surprise]…그거 내 목소리잖아. 네가 그걸 어떻게—[/surprise]」 티스가 제 목을 움켜쥡니다. 그제야 제 목소리가 돌아옵니다. 티스: 「[sad]8년 했어. 매일 밤. …엄마 대신.[/sad]」 | `caught`, `exposed`, `let_go`, `tricked` |
| [tricked](../04_Dialogue_Database/tis_rowena.md#node-tricked) | `slip` 1번 성공 | 티스가 숨을 고르고 어깨를 폅니다. 손님 앞에 앉을 때의 그 자세입니다. 티스: 「엄마. 아빠가 [b]죽어 가.[/b] 엄마 이름만 불러.」 로웨나의 손에서 두레박줄이 스르르 미끄러집니다. 「[surprise]…가자. 가야지.[/surprise]」 당신은 티스의 귀가 새빨개진 것을 봅니다. 로웨나는 그것을 보지 못했습니다. | 끝 |
| [caught](../04_Dialogue_Database/tis_rowena.md#node-caught) | `slip` 1번 실패 | 티스: 「엄마, 아빠가 죽어—」 티스가 말을 맺기도 전에, 로웨나가 티스의 귀를 봅니다. 「[sad]넌 아빠 닮았구나. 거짓말할 때 귀가 빨개져.[/sad]」 로웨나는 딸의 뺨을 만져 보려다가 손을 내립니다. 「[sad][slow]안 갈 거야,[/slow] 티스. 미안해.[/sad]」 | `let_go` |
| [let_go](../04_Dialogue_Database/tis_rowena.md#node-let_go) | `slip` 2번; `caught` 1번 | 티스: 「[smile]손님, 오늘 점괘는요, [fade]그게…[/fade][/smile]」 장사할 때 쓰는 목소리가 갈라집니다. 티스는 입을 다물었다가, 이번에는 제 목소리로 말합니다. 티스: 「[sad]…엄마는 여기가 좋대. 그럼 됐어.[/sad]」 티스가 장갑을 벗어 우물가에 두고 맨손으로 걸어 나갑니다. 로웨나는 그 등에 대고 뭐라고 하려다가, 하지 않습니다. | 끝 |
| [exposed](../04_Dialogue_Database/tis_rowena.md#node-exposed) | `slip` 3번 | 티스: 「걸어 들어왔다고? 여기가 뭐 하는 덴지는 알아? [shout]사람을 땔감으로 쓰는 데야![/shout] 다들 닳고 있다고! 엄마도!」 티스는 울고 있습니다. 눈물을 닦지도 않습니다. 티스: 「[shake]시발, 난 8년을 커튼 뒤에서—[/shake]」 말은 거기서 끊깁니다. 로웨나가 물동이를 떨어뜨립니다. 쏟아지는 물마저 여기서는 아주 천천히 쏟아집니다. | 끝 |
| [leave](../04_Dialogue_Database/tis_rowena.md#node-leave) | `greet` 3번 | 「천천히 가세요. 다들 천천히 가요, 여기선.」 | 끝 |
| [after_tricked](../04_Dialogue_Database/tis_rowena.md#node-after_tricked) | 시작 | 「[sad]짐이라곤 물동이 하나뿐이네. …금방 갈게. 정말이야.[/sad]」 | 끝 |
| [after_let_go](../04_Dialogue_Database/tis_rowena.md#node-after_let_go) | 시작 | 로웨나가 우물가에 놓인 장갑 한 짝을 만지작거리고 있습니다. 티스가 두고 간 장갑입니다. 당신이 다가가도 고개를 들지 않습니다. | 끝 |
| [after_exposed](../04_Dialogue_Database/tis_rowena.md#node-after_exposed) | 시작 | 로웨나가 쏟아진 물을 내려다보고 있습니다. 그 물은 아직도 다 쏟아지지 않았습니다. | 끝 |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [tis_last_night/mother](../04_Dialogue_Database/tis_last_night.md#node-mother) | — | 「[sad]페르. 나 왔어. 늦었지.[/sad]」 |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | chapel | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | abbess_hall | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | dormitory | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |

## 이름의 책에 적히는 줄(죽으면)

> 이름 두 글자를 다 또박또박 말했다.

`data/content/name_lines.json:55`

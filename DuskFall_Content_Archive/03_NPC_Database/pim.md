# 뱃사공 핌 (pim)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 뱃사공 핌, 심부름꾼 핌 |
| 영어 이름 | Pim the Ferrier |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `stilts`, `lm_folk` — 공동체 하루장터, 물말뚝 마을 |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md), [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | [레나의 베틀 가게](../07_Item_and_Equipment_Database/shops.md) |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim)이(가) 켜진다. |
| 관련 퀘스트 | [물 밑의 종](../05_Quest_Database/sq_bell_below.md)(퀘스트 단계 broken (완료), 퀘스트 단계 heard, 퀘스트 단계 lost (실패), 퀘스트 단계 right (완료), 퀘스트 단계 rope, 퀘스트 단계 sold (완료), 퀘스트 시작); [건져 올린 몫](../05_Quest_Database/sq_salvage.md)(퀘스트 시작); [모래의 출처](../05_Quest_Database/sq_sand_source.md)(퀘스트 단계 carts, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 돌아오는 사람(⑥)**: 뱃사공 아이 **핌** — 2막 하루장터의 심부름꾼, 3막 해시계탑에서 종골의 종을 울려 준다. `docs/content_expansion/DESIGN.md:31`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md) | 말뚝마을 | 24,25 | `pim` | 중립 | 꺼짐(`db_hagen_done`) 그리고 꺼짐(`dead_pim`) | [db_pim](../04_Dialogue_Database/db_pim.md) | `data/maps/drowned_bells.json:76` |
| [종골](../02_World_and_Maps/drowned_bells.md) | 종 구덩이 > 종 구덩이 | 133,16 | `pim_pit` | 중립 | `db_hagen_done` 그리고 꺼짐(`db_bell_right`) 그리고 꺼짐(`db_bell_broken`) 그리고 꺼짐(`db_bell_sold`) 그리고 꺼짐(`dead_pim`) | [db_pim_bell](../04_Dialogue_Database/db_pim_bell.md) | `data/maps/drowned_bells.json:89` |
| [종골](../02_World_and_Maps/drowned_bells.md) | 말뚝마을 | 27,23 | `pim_after` | 중립 | (`db_bell_right` 또는 `db_bell_broken`) 그리고 꺼짐(`dead_pim`) | [db_pim_after](../04_Dialogue_Database/db_pim_after.md) | `data/maps/drowned_bells.json:102` |
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 40,32 | `pim_runner` | 중립 | `db_pim_leaves` 그리고 꺼짐(`dead_pim`) | [lm_pim](../04_Dialogue_Database/lm_pim.md) | `data/maps/lent_market.json:350` |

겉모습: 인형 설정 `{"accent": "#c8a03a", "hair": "#6a3a1e", "hair_style": "hair_messy", "outfit_parts": ["scarf"], "skin": "#d0a888", "tunic": "#4a7a72"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim) | [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_runner`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 lost (실패)<br>이름의 책 `pim` — 이름의 책에 적힘 |
| [`spared_pim`](../10_World_State_and_Flags/flags_stuv.md#spared_pim) | 이름의 책 `pim` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 db_pim

전체 분기: [db_pim](../04_Dialogue_Database/db_pim.md) · 기획 메모: 뱃사공 아이(열두 살). 2막 하루장터·3막에 다시 나온다. 숨은 길 둘을 알려 준다.

- 언제: 종골의 뱃사공 핌에게 말 걸기(칸 24,25) — 꺼짐(`db_hagen_done`) 그리고 꺼짐(`dead_pim`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/db_pim.md#node-greet) | 시작 | 열두어 살쯤 된 아이가 부두에 매달려 물속을 들여다봅니다. 손가락으로 난간을 톡톡 두드립니다. 「들려요? 한 번 치고 다음에 칠 때까지, 셀 때마다 똑같아요. 저절로 울리는 거면 안 그래요. [b]사람이 치는 거예요.[/b]」 | `bye`, `heir`, `lasko`, `way`, `who` |
| [who](../04_Dialogue_Database/db_pim.md#node-who) | `greet` 1번; `greet2` 1번 | 「하겐 할아버지요. 나는 못 봤는데 다들 그래요. 추를 떼러 내려갔다고. 떼러 간 사람이 왜 치겠어요? 못 떼서 그러는 거예요. [slow]아직도 하고 있는 거예요.[/slow]」 | `greet2` |
| [way](../04_Dialogue_Database/db_pim.md#node-way) | `greet` 3번; `greet2` 2번 | 「[grin][whisper]비밀인데요.[/whisper] 북서쪽 벼랑 위에 옛날 채석장이 있어요. 거기 돌 고리에 내가 밧줄을 매 놨어요. 종루까지 가요. 꼭대기에서 치면 아래서 대답해요. …대답만 하는 건 아니지만.[/grin]」 | `greet2` |
| [lasko](../04_Dialogue_Database/db_pim.md#node-lasko) | `greet` 4번; `greet2` 3번 | 「라스코는 나쁜 사람 아니에요. 화난 사람이에요. 아버지가 도둑이라고 여기서 쫓겨났거든요. 수문 손잡이 가져간 것도 그래서예요. 물 빠지면 다 볼 거 아니냐고. 근데 막상 겁나서 못 돌려요. 궤짝에 넣어 놨어요. 그물 밑에.」 | `greet2` |
| [greet2](../04_Dialogue_Database/db_pim.md#node-greet2) | `who` 1번; `way` 1번; `way` 2번; `lasko` 1번 | 핌이 발끝으로 물을 톡 찹니다. 동그란 물결이 종소리가 났던 쪽으로 퍼져 갑니다. | `bye`, `lasko`, `way`, `who` |
| [bye](../04_Dialogue_Database/db_pim.md#node-bye) | `greet` 5번; `greet2` 4번 | 「[smile]물 빠지면 나도 부르세요. 건너편까지 노를 몇 번 저어야 되는지 다 세 놨어요.[/smile]」 | 끝 |
| [heir](../04_Dialogue_Database/db_pim.md#node-heir) | `greet` 2번 | 「베틀은 손대지 말래요. 다들요. 그래서 나는 물건만 지켜요. 몇 개 있는지 세 놨으니까 슬쩍하면 알아요. …짜다 만 게 하나 걸려 있는데, 어느 쪽이 위인지 아는 사람이 없어요.」 | 끝 |

### 대화 db_pim_bell

전체 분기: [db_pim_bell](../04_Dialogue_Database/db_pim_bell.md) · 기획 메모: 종의 앞날 셋 — 마을의 두 상태가 갈린다.

- 언제: 종골의 뱃사공 핌에게 말 걸기(칸 133,16) — `db_hagen_done` 그리고 꺼짐(`db_bell_right`) 그리고 꺼짐(`db_bell_broken`) 그리고 꺼짐(`db_bell_sold`) 그리고 꺼짐(`dead_pim`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/db_pim_bell.md#node-greet) | 시작 | 핌이 노를 지팡이처럼 짚고 여기까지 내려와 있습니다. 종 앞에 쪼그리고 앉아 안쪽을 들여다봅니다. 「안에 이름이 있어요. 거꾸로 부어서 안쪽에 새긴 거예요. '[gold]하루 닫음.[/gold]' 이거, 어떻게 할 거예요?」 | `broken`, `right`, `sell` |
| [right](../04_Dialogue_Database/db_pim_bell.md#node-right) | `greet` 1번 | 밧줄을 걸고 다 같이 당기자 종이 천천히 일어섭니다. 핌이 노 끝으로 [gold]딱 한 번[/gold] 종을 칩니다. 소리는 둑을 넘어 골짜기 아래까지 퍼져 가는데, 이번에는 누구도 느려지지 않습니다. 위에서 사람들이 문패를 들고 내려오기 시작합니다. 이제는 수를 세지 않고 이름을 부르면서 옵니다. | — |
| [broken](../04_Dialogue_Database/db_pim_bell.md#node-broken) | `greet` 2번 | 세 번째 망치질에 금이 가고, 다섯 번째에 종이 갈라집니다. 이상하게도 소리는 전혀 나지 않습니다. 핌은 조각 하나를 주워 주머니에 넣고, 바닥에 떨어진 추를 당신 쪽으로 발로 밉니다. 「이건 가져가요. 하겐 할아버지가 십오 년 동안 떼려던 거잖아요. [slow]드디어 뗐네요.[/slow]」 | — |
| [sell](../04_Dialogue_Database/db_pim_bell.md#node-sell) | `greet` 3번 | 인양꾼들이 도르래를 메고 내려옵니다. 종을 천으로 싸는데, 글자가 새겨진 안쪽부터 가려서 묶습니다. 끝까지 지켜보던 핌은 노를 어깨에 메고 먼저 올라가 버립니다. 당신에게 인사는 하지 않습니다. 이틀 뒤 말뚝마을은 텅 비고, 그 자리에 인양꾼들의 장이 섭니다. | — |

### 대화 db_pim_after

전체 분기: [db_pim_after](../04_Dialogue_Database/db_pim_after.md) · 기획 메모: 핌은 2막 하루장터로 간다(db_pim_leaves).

- 언제: 종골의 뱃사공 핌에게 말 걸기(칸 27,23) — (`db_bell_right` 또는 `db_bell_broken`) 그리고 꺼짐(`dead_pim`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `a`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [a](../04_Dialogue_Database/db_pim_after.md#node-a) | 시작 | 「나 떠나요. 물이 없으니까 뱃사공도 없잖아요. 동쪽에 시간을 파는 장이 있대요. 거긴 심부름꾼이 필요하대요.」 핌이 들고 있던 노를 당신에게 내밀어 보입니다. 「[smile]이건 마을에 두고 갈 거예요. [b]돌아올 거니까.[/b][/smile]」 | `b` |
| [b](../04_Dialogue_Database/db_pim_after.md#node-b) | `a` 1번; `a` 2번 | 「[proud]쉰둘까지 셀 줄 알잖아요. 웬만한 건 다 셀 수 있어요.[/proud]」 | — |

### 대화 lm_pim

전체 분기: [lm_pim](../04_Dialogue_Database/lm_pim.md) · 기획 메모: 종골의 뱃사공 핌(db_pim_leaves). 수레 이야기(9번 실마리)와 지붕길.

- 언제: 하루장터의 심부름꾼 핌에게 말 걸기(칸 40,32) — `db_pim_leaves` 그리고 꺼짐(`dead_pim`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lm_sand_burned`이면 → `dark`
- 말머리: `lm_market_freed`이면 → `freed`
- 말머리: `lm_share`이면 → `seal`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lm_pim.md#node-greet) | 시작 | 「[grin]어, 손님들! 저 여기서 심부름해요. 하루에 스무 번쯤 뛰어요. 등에서 등까지가 몇 걸음인지 다 셌고요.[/grin]」 신나게 떠들던 핌이 주위를 살피고 목소리를 낮춥니다. 「[wary][whisper]근데 이상한 거 하나 있어요. 셀래요?[/whisper][/wary]」 | `cart`, `well` |
| [well](../04_Dialogue_Database/lm_pim.md#node-well) | `greet` 2번 | 핌이 노를 쥔 것처럼 허공을 두 번 저어 보입니다. 「네. 노는 두고 왔는데 손이 자꾸 젓고 있어요. 자다가도요.」 | `cart` |
| [cart](../04_Dialogue_Database/lm_pim.md#node-cart) | `greet` 1번; `well` 1번 | 「야적장에 수레가 들어와요. 북쪽에서요. 들어올 때는 바퀴가 이만큼 빠지는데 나갈 때는 안 빠져요. 그럼 [b]안에 뭐가 남은 거잖아요.[/b] 근데 창고는 텅 비었어요. 베른한테 물어보면 손만 봐요.」 핌은 베른 흉내를 내듯 제 손을 뒤집어 보다가, 이번에는 지붕을 가리킵니다. 「그리고 저기로 가면 문서고까지 서른한 걸음이에요. 이건 그냥 셌어요.」 | — |
| [freed](../04_Dialogue_Database/lm_pim.md#node-freed) | 시작 | 핌이 엎어 놓은 저울 위에 걸터앉아 다리를 흔들고 있습니다. 「이제 심부름값 안 받아요. 받을 데가 없거든요. 근데 다들 밥은 줘요.」 그러다 손가락을 펴서 당신에게 보여 줍니다. 「마흔 날 남았대요. 저 마흔까지는 엄청 빨리 세요. 그러니까 빨리 해 주세요.」 | — |
| [dark](../04_Dialogue_Database/lm_pim.md#node-dark) | 시작 | 핌이 밧줄을 잡고 당신 쪽으로 천천히 걸어옵니다. 말도 걸음만큼 느려서, 한마디 하고는 숨을 쉬어야 합니다. 「[tired]등이 없으니까… [slow]걸음 수가… 안 바뀌어요.[/slow] 느린 것뿐이에요. 줄은 제가… 묶었어요.[/tired]」 | — |
| [seal](../04_Dialogue_Database/lm_pim.md#node-seal) | 시작 | 핌은 당신의 인장만 보고 얼굴은 보지 않습니다. 「[wary]…저 오늘은 바빠요.[/wary]」 그러고는 뛰어가 버립니다. 종골에서는 가다가도 늘 돌아보던 아이인데, 오늘은 돌아보지 않습니다. | — |

## 이름의 책에 적히는 줄(죽으면)

> 강을 수천 번 건넜다.

`data/content/name_lines.json:53`

# tis_rowena — 로웨나 마르로우

| 항목 | 내용 |
|---|---|
| 화자 | 로웨나 마르로우 / Rowena Marrow |
| 인물 | [로웨나 마르로우](../03_NPC_Database/rowena.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | friendly |
| 규모 | 노드 13 · 선택지 10(조건 1, 판정 1) · 끝 7 |
| 실행 확인 | 엔진에서 선택지 10/10 실행, 줄거리 시뮬레이션이 노드 8/13 방문 |
| 원본 | `data/dialogues/tis_rowena.json` |
| 기획 메모(원본 note_ko) | [C-티스-2] 고요골의 로웨나. 스스로 떠난 엄마. 속여 데려가기(tis_mother_tricked)·놓아주기(tis_mother_let_go)·폭로(tis_mother_exposed). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [로웨나 마르로우](../03_NPC_Database/rowena.md)에게 말 걸기(칸 83,112) | 조건 없음(항상) | `data/maps/amber_fields.json:1098` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `tis_mother_tricked` | [after_tricked](#node-after_tricked) | `data/dialogues/tis_rowena.json:12` |
| 2 | `tis_mother_let_go` | [after_let_go](#node-after_let_go) | `data/dialogues/tis_rowena.json:18` |
| 3 | `tis_mother_exposed` | [after_exposed](#node-after_exposed) | `data/dialogues/tis_rowena.json:24` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/tis_rowena.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" tis_mother_tricked "| n10
  S -->|" tis_mother_let_go "| n11
  S -->|" tis_mother_exposed "| n12
  n0["greet<br/>우물가에서 하플링 여인이 물을 긷고 있습…"]
  n1["place<br/>로웨나가 물동이를 내려놓습니다. 그것만 …"]
  n2["tis<br/>티스를 보자 로웨나의 웃는 얼굴이 천천히…<br/>⚑met_rowena"]
  n3["why<br/>로웨나는 티스를 보지 않고, 물에 비친 …"]
  n4["slip<br/>티스의 장갑 밑이 호박빛으로 달아오릅니다…"]
  n5(["tricked<br/>티스가 숨을 고르고 어깨를 폅니다. 손님…<br/>⚑tis_mother_tricked"])
  class n5 fin
  n6["caught<br/>티스: 「엄마, 아빠가 죽어—」 티스가 …"]
  n7(["let_go<br/>티스: 「손님, 오늘 점괘는요, 그게…」…<br/>⚑tis_mother_let_go"])
  class n7 fin
  n8(["exposed<br/>티스: 「걸어 들어왔다고? 여기가 뭐 하…<br/>⚑tis_mother_exposed"])
  class n8 fin
  n9(["leave<br/>「천천히 가세요. 다들 천천히 가요, 여…"])
  class n9 fin
  n10(["after_tricked<br/>「짐이라곤 물동이 하나뿐이네. …금방 갈…"])
  class n10 fin
  n11(["after_let_go<br/>로웨나가 우물가에 놓인 장갑 한 짝을 만…"])
  class n11 fin
  n12(["after_exposed<br/>로웨나가 쏟아진 물을 내려다보고 있습니다…"])
  class n12 fin
  n0 -->|"🔒1.  티스  (티스가 앞으로 나선다)"| n2
  n0 -->|"2. 여기는 어떤 곳이에요?"| n1
  n0 -->|"3. 실례했어요. 물은 괜찮아요."| n9
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. 왜 떠나셨어요? 티스가 찾았어요."| n3
  n3 -->|"1. (티스를 본다)"| n4
  n4 -->|"1. 성공: 티스, 거짓말로라도 데리고 나가자…  기만 매력 DC 17 "| n5
  n4 -.->|"1. 실패: 티스, 거짓말로라도 데리고 나가자…"| n6
  n4 -->|"2. 티스, 네 엄마야. 네가 정해."| n7
  n4 -->|"3. 그럼 재망토에 이 마을을 알릴게요…"| n8
  n6 -->|"1. (티스를 본다)"| n7
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/tis_rowena.json:33` · 화자 로웨나 마르로우

> 우물가에서 하플링 여인이 물을 긷고 있습니다. 두레박이 한 번에 한 뼘씩, 보는 사람이 답답할 만큼 천천히 올라옵니다. 그런데도 여인은 웃는 얼굴입니다. 「[smile]어머, 손님이네. 고요골은 서두를 게 없어요. 물 한 잔 드릴까요?[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [티스] (티스가 앞으로 나선다) | [동행: tis] | → [tis](#node-tis) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `40` |
| 2 | 여기는 어떤 곳이에요? | — | → [place](#node-place) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, king, leave, seat, solo, x_rite, x_walk) · 엔진 실행 | `51` |
| 3 | 실례했어요. 물은 괜찮아요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, king, leave, seat, solo, x_rite, x_walk) · 엔진 실행 | `58` |

### node place

`data/dialogues/tis_rowena.json:67` · 화자 로웨나 마르로우

> 로웨나가 물동이를 내려놓습니다. 그것만 하는데 숨을 세 번이나 쉽니다. 「아무도 부르지 않는 곳이요. 일하라고, 밥하라고, 울지 말라고. 저녁의 집 원장님이 축복해 주셨어요. 그래서 시간이 [slow]아주 천천히[/slow] 가요. 좋죠.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, king, leave, seat, solo, x_rite, x_walk) · 엔진 실행 | `74` |

### node tis

`data/dialogues/tis_rowena.json:83` · 화자 로웨나 마르로우

> 티스를 보자 로웨나의 웃는 얼굴이 천천히 풀립니다. 「[surprise]…티스? [slow]우리 티스?[/slow] 다 컸네.[/surprise]」 로웨나가 손을 뻗었다가 중간에 멈춥니다. 「[sad]아빠는? 아직— 아니, 묻지 않을게. 물으면 내가 나쁜 사람이 되니까.[/sad]」 티스가 농담을 하려고 입을 여는데, 아무 말도 나오지 않습니다.

도착 효과: 깃발 켬: [`met_rowena`](../10_World_State_and_Flags/flags_klmn.md#met_rowena)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 떠나셨어요? 티스가 찾았어요. | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `96` |

### node why

`data/dialogues/tis_rowena.json:106` · 화자 로웨나 마르로우

> 로웨나는 티스를 보지 않고, 물에 비친 제 얼굴을 보면서 말합니다. 「[tired]지쳤어. 아픈 남편, 우는 아이, 끝나지 않는 일. 경계가 마을을 스치던 밤에… 나 도망친 거 아니야. [b]걸어 들어왔어.[/b] 아무것도 안 해도 되는 데로.[/tired]」 거기까지 말하고 숨을 한 번 쉽니다. 「[tired]여기선 아무도 날 안 불러. 그게 얼마나 좋은지, 넌 모를 거야.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (티스를 본다) | — | → [slip](#node-slip) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `113` |

### node slip

`data/dialogues/tis_rowena.json:122` · 화자 로웨나 마르로우

> 티스의 장갑 밑이 [gold]호박빛[/gold]으로 달아오릅니다. 말하려던 것도 아닌데 입이 먼저 열리고, 거기서 나온 것은 티스의 목소리가 아닙니다. 티스: 「'[wave]나 여기 있어, 페르. 자.[/wave]'」 로웨나가 그대로 얼어붙습니다. 「[surprise]…그거 내 목소리잖아. 네가 그걸 어떻게—[/surprise]」 티스가 제 목을 움켜쥡니다. 그제야 제 목소리가 돌아옵니다. 티스: 「[sad]8년 했어. 매일 밤. …엄마 대신.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 티스, 거짓말로라도 데리고 나가자. 아빠가 죽어 간다고 해. | 🎲 기만(매력) DC 17 | 성공 → [tricked](#node-tricked)<br>실패 → [caught](#node-caught) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `129` |
| 2 | 티스, 네 엄마야. 네가 정해. | — | → [let_go](#node-let_go) | 구현 완료 — 엔진 실행 | `144` |
| 3 | 그럼 재망토에 이 마을을 알릴게요. 그 사람들이 다 끝내 주겠죠. | — | → [exposed](#node-exposed) | 구현 완료 — 엔진 실행 | `153` |

### node tricked

`data/dialogues/tis_rowena.json:164` · 화자 로웨나 마르로우 · **대화 끝**

> 티스가 숨을 고르고 어깨를 폅니다. 손님 앞에 앉을 때의 그 자세입니다. 티스: 「엄마. 아빠가 [b]죽어 가.[/b] 엄마 이름만 불러.」 로웨나의 손에서 두레박줄이 스르르 미끄러집니다. 「[surprise]…가자. 가야지.[/surprise]」 당신은 티스의 귀가 새빨개진 것을 봅니다. 로웨나는 그것을 보지 못했습니다.

도착 효과: 깃발 켬: [`tis_mother_tricked`](../10_World_State_and_Flags/flags_stuv.md#tis_mother_tricked)

### node caught

`data/dialogues/tis_rowena.json:178` · 화자 로웨나 마르로우

> 티스: 「엄마, 아빠가 죽어—」 티스가 말을 맺기도 전에, 로웨나가 티스의 귀를 봅니다. 「[sad]넌 아빠 닮았구나. 거짓말할 때 귀가 빨개져.[/sad]」 로웨나는 딸의 뺨을 만져 보려다가 손을 내립니다. 「[sad][slow]안 갈 거야,[/slow] 티스. 미안해.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (티스를 본다) | — | → [let_go](#node-let_go) | 구현 완료 — 엔진 실행 | `185` |

### node let_go

`data/dialogues/tis_rowena.json:194` · 화자 로웨나 마르로우 · **대화 끝**

> 티스: 「[smile]손님, 오늘 점괘는요, [fade]그게…[/fade][/smile]」 장사할 때 쓰는 목소리가 갈라집니다. 티스는 입을 다물었다가, 이번에는 제 목소리로 말합니다. 티스: 「[sad]…엄마는 여기가 좋대. 그럼 됐어.[/sad]」 티스가 장갑을 벗어 우물가에 두고 맨손으로 걸어 나갑니다. 로웨나는 그 등에 대고 뭐라고 하려다가, 하지 않습니다.

도착 효과: 깃발 켬: [`tis_mother_let_go`](../10_World_State_and_Flags/flags_stuv.md#tis_mother_let_go)

### node exposed

`data/dialogues/tis_rowena.json:208` · 화자 로웨나 마르로우 · **대화 끝**

> 티스: 「걸어 들어왔다고? 여기가 뭐 하는 덴지는 알아? [shout]사람을 땔감으로 쓰는 데야![/shout] 다들 닳고 있다고! 엄마도!」 티스는 울고 있습니다. 눈물을 닦지도 않습니다. 티스: 「[shake]시발, 난 8년을 커튼 뒤에서—[/shake]」 말은 거기서 끊깁니다. 로웨나가 물동이를 떨어뜨립니다. 쏟아지는 물마저 여기서는 아주 천천히 쏟아집니다.

도착 효과: 깃발 켬: [`tis_mother_exposed`](../10_World_State_and_Flags/flags_stuv.md#tis_mother_exposed)

### node leave

`data/dialogues/tis_rowena.json:222` · 화자 로웨나 마르로우 · **대화 끝**

> 「천천히 가세요. 다들 천천히 가요, 여기선.」

### node after_tricked

`data/dialogues/tis_rowena.json:230` · 화자 로웨나 마르로우 · **대화 끝**

> 「[sad]짐이라곤 물동이 하나뿐이네. …금방 갈게. 정말이야.[/sad]」

### node after_let_go

`data/dialogues/tis_rowena.json:238` · 화자 로웨나 마르로우 · **대화 끝**

> 로웨나가 우물가에 놓인 장갑 한 짝을 만지작거리고 있습니다. 티스가 두고 간 장갑입니다. 당신이 다가가도 고개를 들지 않습니다.

### node after_exposed

`data/dialogues/tis_rowena.json:246` · 화자 로웨나 마르로우 · **대화 끝**

> 로웨나가 쏟아진 물을 내려다보고 있습니다. 그 물은 아직도 다 쏟아지지 않았습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [tricked](#node-tricked) | greet「 티스  (티스가 앞으로 나선다)」 → tis「왜 떠나셨어요? 티스가 찾았어요.」 → why「(티스를 본다)」 → slip「티스, 거짓말로라도 데리고 나가자. 아빠가 죽어…」(성공) | 깃발 켬: [`tis_mother_tricked`](../10_World_State_and_Flags/flags_stuv.md#tis_mother_tricked) |
| [let_go](#node-let_go) | greet「 티스  (티스가 앞으로 나선다)」 → tis「왜 떠나셨어요? 티스가 찾았어요.」 → why「(티스를 본다)」 → slip「티스, 네 엄마야. 네가 정해.」 | 깃발 켬: [`tis_mother_let_go`](../10_World_State_and_Flags/flags_stuv.md#tis_mother_let_go) |
| [exposed](#node-exposed) | greet「 티스  (티스가 앞으로 나선다)」 → tis「왜 떠나셨어요? 티스가 찾았어요.」 → why「(티스를 본다)」 → slip「그럼 재망토에 이 마을을 알릴게요. 그 사람들이…」 | 깃발 켬: [`tis_mother_exposed`](../10_World_State_and_Flags/flags_stuv.md#tis_mother_exposed) |
| [leave](#node-leave) | greet「실례했어요. 물은 괜찮아요.」 | 변화 없음 |
| [after_tricked](#node-after_tricked) | 바로 | 변화 없음 |
| [after_let_go](#node-after_let_go) | 바로 | 변화 없음 |
| [after_exposed](#node-after_exposed) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`met_rowena`](../10_World_State_and_Flags/flags_klmn.md#met_rowena) | 대화 [camp_tis_act2/greet](../04_Dialogue_Database/camp_tis_act2.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [이웃 마타](../03_NPC_Database/per_neighbor.md)(`per_neighbor`) — 인물·적 등장 조건 |
| [`tis_mother_tricked`](../10_World_State_and_Flags/flags_stuv.md#tis_mother_tricked) | 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 긴 휴식 장면 조건<br>대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 캠프 대화 조건<br>대화 [camp_tis_act2/greet](../04_Dialogue_Database/camp_tis_act2.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [tis_last_night/greet](../04_Dialogue_Database/tis_last_night.md#node-greet) 선택지 4 — 선택지 조건<br>퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 tricked<br>동료끼리의 말 `banter_same_illness` — 동료끼리의 말<br>동료끼리의 말 `banter_your_mother` — 동료끼리의 말 |
| [`tis_mother_let_go`](../10_World_State_and_Flags/flags_stuv.md#tis_mother_let_go) | 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 긴 휴식 장면 조건<br>대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 캠프 대화 조건<br>퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 let_go<br>에필로그 `tis/tis_3` — 에필로그 장면<br>동료끼리의 말 `banter_same_illness` — 동료끼리의 말<br>동료끼리의 말 `banter_your_mother` — 동료끼리의 말 |
| [`tis_mother_exposed`](../10_World_State_and_Flags/flags_stuv.md#tis_mother_exposed) | 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 긴 휴식 장면 조건<br>대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 캠프 대화 조건<br>대화 [calledan_inn_halda/greet](../04_Dialogue_Database/calledan_inn_halda.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [calledan_inn_merchant/greet](../04_Dialogue_Database/calledan_inn_merchant.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [calledan_inn_orel/greet](../04_Dialogue_Database/calledan_inn_orel.md#node-greet) 선택지 3 — 선택지 조건<br>퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 exposed<br>사건 장부 `d_tis_mother_exposed` — 사건 장부<br>동료끼리의 말 `banter_same_illness` — 동료끼리의 말<br>동료끼리의 말 `banter_your_mother` — 동료끼리의 말 |

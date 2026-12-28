# ff_mup — 보모 할멈 뭅

| 항목 | 내용 |
|---|---|
| 화자 | 보모 할멈 뭅 / Granny Mup |
| 인물 | [보모 할멈 뭅](../03_NPC_Database/ff_mup.md) |
| 상태 | **구현 완료** |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 태도 | indifferent |
| 규모 | 노드 14 · 선택지 27(조건 14, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 27/27 실행, 줄거리 시뮬레이션이 노드 6/14 방문 |
| 원본 | `data/dialogues/ff_mup.json` |
| 기획 메모(원본 note_ko) | 얼어붙은 여울 — 고블린 아이 마흔하나를 돌보는 할멈. 숯굽는 숲의 결과에 따라 숯이 있거나 없다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [보모 할멈 뭅](../03_NPC_Database/ff_mup.md)에게 말 걸기(칸 17,46) | 꺼짐(`dead_ff_mup`) | `data/maps/frozen_ford.json:166` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `ff_thaw` | [spring](#node-spring) | `data/dialogues/ff_mup.json:5` |
| 2 | `ff_mog_home` 그리고 꺼짐(`ff_mup_paid`) | [found](#node-found) | `data/dialogues/ff_mup.json:5` |
| 3 | `ff_mup_paid` | [found2](#node-found2) | `data/dialogues/ff_mup.json:5` |
| 4 | `ff_mup_asked` | [again](#node-again) | `data/dialogues/ff_mup.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/ff_mup.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" ff_thaw "| n12
  S -->|" ff_mog_home  그리고 꺼짐( ff_mup_paid )"| n10
  S -->|" ff_mup_paid "| n11
  S -->|" ff_mup_asked "| n9
  n0["greet<br/>등이 굽은 고블린 할멈이 아이들의 머리를…"]
  n1["missing<br/>「모그. 말 많은 놈. 장갑이 마흔 켤레…<br/>⚑ff_mup_asked"]
  n2["why<br/>「겨울이 여기 걸렸을 때 애들은 못 걸었…"]
  n3["coal_yes<br/>「썰매가 왔거든. 세 삽쯤은 줄 수 있어…<br/>⚑ff_fuel"]
  n4["coal_no<br/>「보면 몰라. 저 불이 마지막 자루야. …"]
  n5(["gave<br/>불이 살아나자 자던 아이들이 잠결에 그쪽…<br/>⚑ff_gave_coal"])
  class n5 fin
  n6["told<br/>할멈은 당신의 얼굴을 보고 다 압니다. …<br/>⚑ff_mup_told"]
  n7(["truth<br/>「알아. 네 장화에 숯이 묻었어.」 할멈…"])
  class n7 fin
  n8(["count<br/>「애들한테는 말하지 마. 세는 건 내가 …"])
  class n8 fin
  n9["again<br/>「서른아홉. 마흔.」 할멈이 고개를 듭니…"]
  n10["found<br/>「마흔하나!」 자던 아이들이 다 깹니다.…<br/>＋frostknuckle_wraps<br/>⚑ff_mup_paid"]
  n11["found2<br/>「하나 더 세도 되면 너도 셀 텐데. 나…"]
  n12["spring<br/>「이가 빠졌어!」 할멈이 손바닥에 놓인 …"]
  n13(["go<br/>「문 닫고 가. 바람 들어와.」 천막에는…"])
  class n13 fin
  n0 -->|"1. 한 명이 없어요?"| n1
  n0 -->|"2. 왜 아이들만 있어요?"| n2
  n0 -->|"🔒3. 숯이 있으면 조금만 나눠 줘요."| n3
  n0 -->|"🔒4. 숯이 있으면 조금만 나눠 줘요."| n4
  n1 -->|"1. 찾아올게요."| n13
  n1 -->|"2. 왜 아이들만 있어요?"| n2
  n2 -->|"🔒1. 한 명이 없는 것 같은데요."| n1
  n2 -->|"2. 강을 열면 여기도 풀릴 거예요."| n13
  n3 -->|"🔒1. 한 명이 없는 것 같은데요."| n1
  n3 -->|"2. 고마워요."| n13
  n4 -->|"🔒1. (가진 숯을 불에 넣어 준다)"| n5
  n4 -->|"🔒2. 대장이라면… 카락이요?"| n6
  n4 -->|"🔒3. 한 명이 없는 것 같은데요."| n1
  n4 -->|"4. 알아볼게요."| n13
  n6 -->|"1. 제가 죽였어요."| n7
  n6 -->|"2. (고개를 숙인다)"| n8
  n9 -->|"🔒1. 숯이 있으면 조금만 나눠 줘요."| n3
  n9 -->|"🔒2. 숯이 있으면 조금만 나눠 줘요."| n4
  n9 -->|"3. 아직 찾고 있어요."| n13
  n10 -->|"🔒1. 숯이 있으면 조금만 나눠 줘요."| n3
  n10 -->|"🔒2. 숯이 있으면 조금만 나눠 줘요."| n4
  n10 -->|"3. (장갑을 껴 본다)"| n13
  n11 -->|"🔒1. 숯이 있으면 조금만 나눠 줘요."| n3
  n11 -->|"🔒2. 숯이 있으면 조금만 나눠 줘요."| n4
  n11 -->|"3. 잘 지내요."| n13
  n12 -->|"🔒1. 모그가 돌아왔어요."| n10
  n12 -->|"2. 축하해요."| n13
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/ff_mup.json:10` · 화자 보모 할멈 뭅

> 등이 굽은 고블린 할멈이 아이들의 머리를 하나씩 짚으며 셉니다. 「서른아홉. 마흔. 마흔. …마흔.」 손이 허공을 짚습니다. 「[stern]어른이면 거기 서. 애들 겨우 재웠어.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 명이 없어요? | — | → [missing](#node-missing) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 왜 아이들만 있어요? | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 숯이 있으면 조금만 나눠 줘요. | (`cw_deal` 또는 `cw_drove` 또는 `cw_sent_half`) 그리고 꺼짐(`ff_fuel`) | → [coal_yes](#node-coal_yes) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 숯이 있으면 조금만 나눠 줘요. | 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_sent_half`) 그리고 꺼짐(`ff_fuel`) | → [coal_no](#node-coal_no) | 구현 완료 — 엔진 실행 | `10` |

### node missing

`data/dialogues/ff_mup.json:11` · 화자 보모 할멈 뭅

> 「모그. 말 많은 놈. 장갑이 마흔 켤레라고 했더니 자기는 없어도 된다고…. 그러고는 안 보여.」 할멈의 손이 떨립니다. 「[tremble]나는 마흔하나까지 셀 줄 알아. 딱 마흔하나까지만.[/tremble]」

도착 효과: 깃발 켬: [`ff_mup_asked`](../10_World_State_and_Flags/flags_def.md#ff_mup_asked)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 찾아올게요. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 왜 아이들만 있어요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |

### node why

`data/dialogues/ff_mup.json:12` · 화자 보모 할멈 뭅

> 「겨울이 여기 걸렸을 때 애들은 못 걸었거든. 어른들은 남쪽으로 숯을 구하러 갔고. [slow]애들이 안 커.[/slow] 열다섯 해째 젖니가 안 빠져. 자장가를 하도 불러서 [tired]내 꿈에도 나와.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 명이 없는 것 같은데요. | 꺼짐(`ff_mup_asked`) | → [missing](#node-missing) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 강을 열면 여기도 풀릴 거예요. | — | → [go](#node-go) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |

### node coal_yes

`data/dialogues/ff_mup.json:13` · 화자 보모 할멈 뭅

> 「썰매가 왔거든. 세 삽쯤은 줄 수 있어.」 할멈이 자루를 끌러 줍니다. 「[stern]대신 강이 풀리면 애들 목욕은 네가 시켜.[/stern] 열다섯 해 밀렸어.」

도착 효과: 깃발 켬: [`ff_fuel`](../10_World_State_and_Flags/flags_def.md#ff_fuel)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 명이 없는 것 같은데요. | 꺼짐(`ff_mup_asked`) | → [missing](#node-missing) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 고마워요. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `13` |

### node coal_no

`data/dialogues/ff_mup.json:14` · 화자 보모 할멈 뭅

> 「[tired]보면 몰라.[/tired] 저 불이 마지막 자루야. 대장이 보내 준다고 했는데 썰매가 안 와.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가진 숯을 불에 넣어 준다) | [소지품: lump_of_coal] 그리고 꺼짐(`ff_gave_coal`) | → [gave](#node-gave)<br>아이템 잃음: [숯 한 덩이](../07_Item_and_Equipment_Database/item_misc.md#lump_of_coal) ×1 | 구현 완료 — 엔진 실행 | `14` |
| 2 | 대장이라면… 카락이요? | `dead_cw_captain` 그리고 꺼짐(`ff_mup_told`) | → [told](#node-told) | 구현 완료 — 엔진 실행 | `14` |
| 3 | 한 명이 없는 것 같은데요. | 꺼짐(`ff_mup_asked`) | → [missing](#node-missing) | 구현 완료 — 엔진 실행 | `14` |
| 4 | 알아볼게요. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `14` |

### node gave

`data/dialogues/ff_mup.json:15` · 화자 보모 할멈 뭅 · **대화 끝**

> 불이 살아나자 자던 아이들이 잠결에 그쪽으로 굴러갑니다. 할멈이 하나씩 이불을 덮어 줍니다. 「…하룻밤이야. 하룻밤이면 됐어. 여긴 [grin]늘 하룻밤이거든.[/grin]」

도착 효과: 깃발 켬: [`ff_gave_coal`](../10_World_State_and_Flags/flags_def.md#ff_gave_coal) / 경험치 +50(맵별 배율 적용) / {"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"} / {"type": "favor", "who": "iren", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 2}"}

### node told

`data/dialogues/ff_mup.json:16` · 화자 보모 할멈 뭅

> 할멈은 당신의 얼굴을 보고 다 압니다. 자는 아이의 이불을 여며 주는데, 오래 걸립니다. 「마지막 한 켤레는 자기가 뜬다고 했어. [slow]엄지가 두 개더라고.[/slow] 내가 막 웃었지.」

도착 효과: 깃발 켬: [`ff_mup_told`](../10_World_State_and_Flags/flags_def.md#ff_mup_told)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 제가 죽였어요. | — | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `16` |
| 2 | (고개를 숙인다) | — | → [count](#node-count) | 구현 완료 — 엔진 실행 | `16` |

### node truth

`data/dialogues/ff_mup.json:17` · 화자 보모 할멈 뭅 · **대화 끝**

> 「알아. 네 장화에 숯이 묻었어.」 할멈은 돌아보지 않습니다. 「[whisper]애들한테는 말하지 마. 세는 건 내가 할게.[/whisper]」

도착 효과: {"type": "favor", "who": "torvan", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 1}"} / {"type": "favor", "who": "iren", "add": -1, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -1}"}

### node count

`data/dialogues/ff_mup.json:18` · 화자 보모 할멈 뭅 · **대화 끝**

> 「[whisper]애들한테는 말하지 마.[/whisper] 세는 건 내가 할게.」 할멈이 처음부터 다시 셉니다. 하나. 둘.

### node again

`data/dialogues/ff_mup.json:19` · 화자 보모 할멈 뭅

> 「서른아홉. 마흔.」 할멈이 고개를 듭니다. 「찾았어? …아니구나.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 숯이 있으면 조금만 나눠 줘요. | (`cw_deal` 또는 `cw_drove` 또는 `cw_sent_half`) 그리고 꺼짐(`ff_fuel`) | → [coal_yes](#node-coal_yes) | 구현 완료 — 엔진 실행 | `19` |
| 2 | 숯이 있으면 조금만 나눠 줘요. | 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_sent_half`) 그리고 꺼짐(`ff_fuel`) | → [coal_no](#node-coal_no) | 구현 완료 — 엔진 실행 | `19` |
| 3 | 아직 찾고 있어요. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `19` |

### node found

`data/dialogues/ff_mup.json:20` · 화자 보모 할멈 뭅

> 「[shout]마흔하나![/shout]」 자던 아이들이 다 깹니다. 「마흔하나, 마흔하나! [proud]오늘은 이것만 셀 거야.[/proud]」 할멈이 털실 뭉치 하나를 당신의 손에 쥐여 줍니다. 「가져가. 엄지가 둘인 건 모른 척하고.」

도착 효과: 아이템 얻음: [서리 주먹 감개](../07_Item_and_Equipment_Database/magic_accessories.md#frostknuckle_wraps) ×1 / 깃발 켬: [`ff_mup_paid`](../10_World_State_and_Flags/flags_def.md#ff_mup_paid) / 경험치 +75(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 숯이 있으면 조금만 나눠 줘요. | (`cw_deal` 또는 `cw_drove` 또는 `cw_sent_half`) 그리고 꺼짐(`ff_fuel`) | → [coal_yes](#node-coal_yes) | 구현 완료 — 엔진 실행 | `20` |
| 2 | 숯이 있으면 조금만 나눠 줘요. | 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_sent_half`) 그리고 꺼짐(`ff_fuel`) | → [coal_no](#node-coal_no) | 구현 완료 — 엔진 실행 | `20` |
| 3 | (장갑을 껴 본다) | — | → [go](#node-go) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `20` |

### node found2

`data/dialogues/ff_mup.json:21` · 화자 보모 할멈 뭅

> 「하나 더 세도 되면 [smile]너도 셀 텐데.[/smile] 나는 마흔하나까지밖에 몰라서.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 숯이 있으면 조금만 나눠 줘요. | (`cw_deal` 또는 `cw_drove` 또는 `cw_sent_half`) 그리고 꺼짐(`ff_fuel`) | → [coal_yes](#node-coal_yes) | 구현 완료 — 엔진 실행 | `21` |
| 2 | 숯이 있으면 조금만 나눠 줘요. | 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_sent_half`) 그리고 꺼짐(`ff_fuel`) | → [coal_no](#node-coal_no) | 구현 완료 — 엔진 실행 | `21` |
| 3 | 잘 지내요. | — | → [go](#node-go) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `21` |

### node spring

`data/dialogues/ff_mup.json:22` · 화자 보모 할멈 뭅

> 「이가 빠졌어!」 할멈이 손바닥에 놓인 작은 젖니를 들이밉니다. 「열다섯 해 만에 [proud]첫 젖니야.[/proud] 봐, 봐. 이 못생긴 것 좀 봐.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 모그가 돌아왔어요. | `ff_mog_home` 그리고 꺼짐(`ff_mup_paid`) | → [found](#node-found) | 구현 완료 — 엔진 실행 | `22` |
| 2 | 축하해요. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `22` |

### node go

`data/dialogues/ff_mup.json:23` · 화자 보모 할멈 뭅 · **대화 끝**

> 「[whisper]문 닫고 가. 바람 들어와.[/whisper]」 천막에는 문이 없습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [gave](#node-gave) | found「숯이 있으면 조금만 나눠 줘요.」 → coal_no「(가진 숯을 불에 넣어 준다)」 | 깃발 켬: [`ff_gave_coal`](../10_World_State_and_Flags/flags_def.md#ff_gave_coal)<br>경험치 +50(맵별 배율 적용)<br>{"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"}<br>{"type": "favor", "who": "iren", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 2}"} |
| [truth](#node-truth) | found「숯이 있으면 조금만 나눠 줘요.」 → coal_no「대장이라면… 카락이요?」 → told「제가 죽였어요.」 | {"type": "favor", "who": "torvan", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 1}"}<br>{"type": "favor", "who": "iren", "add": -1, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -1}"} |
| [count](#node-count) | found「숯이 있으면 조금만 나눠 줘요.」 → coal_no「대장이라면… 카락이요?」 → told「(고개를 숙인다)」 | 변화 없음 |
| [go](#node-go) | spring「축하해요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ff_mup_asked`](../10_World_State_and_Flags/flags_def.md#ff_mup_asked) | 대화 [ff_mog/greet](../04_Dialogue_Database/ff_mog.md#node-greet) 선택지 1 — 선택지 조건<br>퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 시작<br>퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 단계 asked |
| [`ff_fuel`](../10_World_State_and_Flags/flags_def.md#ff_fuel) | 대화 [ff_elke/how](../04_Dialogue_Database/ff_elke.md#node-how) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_elke/giant](../04_Dialogue_Database/ff_elke.md#node-giant) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_elke/again](../04_Dialogue_Database/ff_elke.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_low` — 장치 사용 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_mid` — 장치 사용 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_up` — 장치 사용 조건<br>퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 fuel |
| [`ff_gave_coal`](../10_World_State_and_Flags/flags_def.md#ff_gave_coal) | 이 대화 안에서만 쓰임 |
| [`ff_mup_told`](../10_World_State_and_Flags/flags_def.md#ff_mup_told) | 이 대화 안에서만 쓰임 |
| [`ff_mup_paid`](../10_World_State_and_Flags/flags_def.md#ff_mup_paid) | 이 대화 안에서만 쓰임 |

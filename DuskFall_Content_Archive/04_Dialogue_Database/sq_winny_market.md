# sq_winny_market — 마리엘

| 항목 | 내용 |
|---|---|
| 화자 | 마리엘 / Mariel |
| 인물 | [위니](../03_NPC_Database/lent_market__winny_market.md), [마리엘](../03_NPC_Database/lent_market__mariel_market.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 11 · 선택지 12(조건 5, 판정 0) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 12/12 실행, 줄거리 시뮬레이션이 노드 3/11 방문 |
| 원본 | `data/dialogues/sq_winny_market.json` |
| 기획 메모(원본 note_ko) | 하루장터에서 다시 만난 위니 가족 — 할아버지 하슬로가 칼레단에 갔다(8 '마지막 손님'으로). 못 찾았거나 혼자 보냈으면 어머니 혼자. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [위니](../03_NPC_Database/lent_market__winny_market.md)에게 말 걸기(칸 44,34) | `wn_done` | `data/maps/lent_market.json:151` |
| [하루장터](../02_World_and_Maps/lent_market.md)의 [마리엘](../03_NPC_Database/lent_market__mariel_market.md)에게 말 걸기(칸 45,33) | 꺼짐(`wn_mother_left`) | `data/maps/lent_market.json:163` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `wn_done` 그리고 `wn_market` | [again](#node-again) | `data/dialogues/sq_winny_market.json:5` |
| 2 | `wn_done` | [both](#node-both) | `data/dialogues/sq_winny_market.json:5` |
| 3 | `wn_market` | [alone_again](#node-alone_again) | `data/dialogues/sq_winny_market.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [alone](#node-alone) | `data/dialogues/sq_winny_market.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n4
  S -->|" wn_done  그리고  wn_market "| n1
  S -->|" wn_done "| n0
  S -->|" wn_market "| n5
  n0["both<br/>「당신들이군요!」 마리엘이 빨래 바구니를…<br/>⚑wn_market"]
  n1["again<br/>「위니! 인사해야지.」 위니가 콩이의 앞…"]
  n2["shoes<br/>위니가 발을 내려다보더니 고개를 젓습니다…"]
  n3["grandpa<br/>「아버지가 칠했어요. 이름은 하슬로. 칼…<br/>⚑wn_grandpa"]
  n4["alone<br/>여자 하나가 지나가는 사람마다 붙들고 묻…<br/>⚑wn_market"]
  n5(["alone_again<br/>여자는 여전히 사람들 사이를 오가며 묻고…"])
  class n5 fin
  n6(["truth<br/>여자는 아무 말도 하지 않습니다. 당신의…<br/>⚑wn_mother_left"])
  class n6 fin
  n7(["stone<br/>여자가 당신의 팔을 움켜잡습니다. 「언제…<br/>⚑wn_mother_left"])
  class n7 fin
  n8(["no<br/>「…그렇군요. 고맙습니다.」 여자는 벌써…"])
  class n8 fin
  n9(["name<br/>「위니요. 문이 빨간 집이에요.」 여자가…"])
  class n9 fin
  n10(["bye<br/>「문 빨간 집이에요! 언제든지요!」 콩이…"])
  class n10 fin
  n0 -->|"1. 문은 왜 빨간색이에요?"| n3
  n0 -->|"2. (위니의 신발을 제대로 신겨 준다…"| n2
  n1 -->|"🔒1. 문은 왜 빨간색이에요?"| n3
  n1 -->|"2. 잘 지내요."| n10
  n2 -->|"1. 문은 왜 빨간색이에요?"| n3
  n2 -->|"2. 잘 지내요."| n10
  n3 -->|"1. 전할게요. 문은 아직 빨갛다고."| n10
  n3 -->|"2. 15년이에요. 기대하지는 마세요."| n10
  n4 -->|"🔒1. 봤어요. 혼자 가라고 했어요."| n6
  n4 -->|"🔒2. 다리 옆 돌 위에 앉아 있었어요."| n7
  n4 -->|"🔒3. 아니요, 못 봤어요."| n8
  n4 -->|"🔒4. 못 봤어요. 이름이 뭐예요?"| n9
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node both

`data/dialogues/sq_winny_market.json:10` · 화자 마리엘

> 「[surprise]당신들이군요![/surprise]」 마리엘이 빨래 바구니를 내려놓습니다. 그 뒤에서 위니가 콩이의 등에 올라타려다 미끄러집니다. 이번에도 신발은 바꿔 신었습니다. 「저 애가 매일 당신들 얘기를 해요. 키가 문보다 크다고.」

도착 효과: 깃발 켬: [`wn_market`](../10_World_State_and_Flags/flags_wxyz.md#wn_market)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 문은 왜 빨간색이에요? | — | → [grandpa](#node-grandpa) | 구현 완료 — 엔진 실행 | `10` |
| 2 | (위니의 신발을 제대로 신겨 준다) | — | → [shoes](#node-shoes) | 구현 완료 — 엔진 실행 | `10` |

### node again

`data/dialogues/sq_winny_market.json:11` · 화자 마리엘

> 「위니! 인사해야지.」 위니가 콩이의 앞발을 잡고 대신 흔듭니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 문은 왜 빨간색이에요? | 꺼짐(`wn_grandpa`) | → [grandpa](#node-grandpa) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 잘 지내요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `11` |

### node shoes

`data/dialogues/sq_winny_market.json:12` · 화자 마리엘

> 위니가 발을 내려다보더니 고개를 젓습니다. 「[grin]아니야. 이게 맞아. 이러면 [b]왼쪽으로[/b] 안 가.[/grin]」 듣고 보니 말이 되는 것도 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 문은 왜 빨간색이에요? | — | → [grandpa](#node-grandpa) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 잘 지내요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `12` |

### node grandpa

`data/dialogues/sq_winny_market.json:13` · 화자 마리엘

> 「아버지가 칠했어요. 이름은 하슬로. 칼레단에 간판을 그리러 갔어요. 내가 위니만 할 때요. '돌아올 때 못 찾으면 안 되니까' 하면서 문을 저렇게 칠해 놓고 갔죠.」 마리엘이 웃다가 맙니다. 「[slow]그날이 해가 멈춘 날이에요.[/slow] 혹시 거기 가게 되면… 문은 아직 빨갛다고 전해 줘요.」

도착 효과: 깃발 켬: [`wn_grandpa`](../10_World_State_and_Flags/flags_wxyz.md#wn_grandpa) / 경험치 +40(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 전할게요. 문은 아직 빨갛다고. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 15년이에요. 기대하지는 마세요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `13` |

### node alone

`data/dialogues/sq_winny_market.json:14` · 화자 마리엘

> 여자 하나가 지나가는 사람마다 붙들고 묻고 있습니다. 옆에는 누런 개 한 마리뿐입니다. 「여섯 살이에요. 신발을 바꿔 신었어요. 다리 근처에서… 혹시 못 보셨어요?」

도착 효과: 깃발 켬: [`wn_market`](../10_World_State_and_Flags/flags_wxyz.md#wn_market)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 봤어요. 혼자 가라고 했어요. | `wn_alone` | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 다리 옆 돌 위에 앉아 있었어요. | 꺼짐(`wn_alone`) 그리고 `wn_met` | → [stone](#node-stone) | 구현 완료 — 엔진 실행 | `14` |
| 3 | 아니요, 못 봤어요. | `wn_met` | → [no](#node-no) | 구현 완료 — 엔진 실행 | `14` |
| 4 | 못 봤어요. 이름이 뭐예요? | 꺼짐(`wn_met`) | → [name](#node-name) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `14` |

### node alone_again

`data/dialogues/sq_winny_market.json:15` · 화자 마리엘 · **대화 끝**

> 여자는 여전히 사람들 사이를 오가며 묻고 있습니다. 개가 당신을 알아보고 고개를 돌립니다.

### node truth

`data/dialogues/sq_winny_market.json:16` · 화자 마리엘 · **대화 끝**

> 여자는 아무 말도 하지 않습니다. 당신의 얼굴을 외우려는 듯 오래 봅니다. 「[slow]…어느 쪽으로 갔어요.[/slow]」 당신이 대답하자, 여자는 뛰기 시작합니다. 개가 그 뒤를 따릅니다.

도착 효과: 깃발 켬: [`wn_mother_left`](../10_World_State_and_Flags/flags_wxyz.md#wn_mother_left)

### node stone

`data/dialogues/sq_winny_market.json:17` · 화자 마리엘 · **대화 끝**

> 여자가 당신의 팔을 움켜잡습니다. 「언제요? 언제요?!」 그러고는 손을 놓고, 바구니도 놓고, 골짜기 쪽으로 뜁니다. 개가 먼저 앞질러 갑니다.

도착 효과: 깃발 켬: [`wn_mother_left`](../10_World_State_and_Flags/flags_wxyz.md#wn_mother_left)

### node no

`data/dialogues/sq_winny_market.json:18` · 화자 마리엘 · **대화 끝**

> 「…그렇군요. 고맙습니다.」 여자는 벌써 다음 사람을 보고 있습니다. 개만 당신의 손을 킁킁거립니다.

### node name

`data/dialogues/sq_winny_market.json:19` · 화자 마리엘 · **대화 끝**

> 「위니요. 문이 빨간 집이에요.」 여자가 손을 떨며 치맛자락을 문지릅니다. 「[sad]내가 뛰라고 했어요.[/sad]」

### node bye

`data/dialogues/sq_winny_market.json:20` · 화자 마리엘 · **대화 끝**

> 「[smile]문 빨간 집이에요! 언제든지요![/smile]」 콩이가 배웅하듯 몇 걸음 따라옵니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [alone_again](#node-alone_again) | 바로 | 변화 없음 |
| [truth](#node-truth) | alone「봤어요. 혼자 가라고 했어요.」 | 깃발 켬: [`wn_mother_left`](../10_World_State_and_Flags/flags_wxyz.md#wn_mother_left) |
| [stone](#node-stone) | alone「다리 옆 돌 위에 앉아 있었어요.」 | 깃발 켬: [`wn_mother_left`](../10_World_State_and_Flags/flags_wxyz.md#wn_mother_left) |
| [no](#node-no) | alone「아니요, 못 봤어요.」 | 변화 없음 |
| [name](#node-name) | alone「못 봤어요. 이름이 뭐예요?」 | 변화 없음 |
| [bye](#node-bye) | again「잘 지내요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`wn_market`](../10_World_State_and_Flags/flags_wxyz.md#wn_market) | 이 대화 안에서만 쓰임 |
| [`wn_grandpa`](../10_World_State_and_Flags/flags_wxyz.md#wn_grandpa) | 대화 [sq_haslow/greet](../04_Dialogue_Database/sq_haslow.md#node-greet) 선택지 1 — 선택지 조건 |
| [`wn_mother_left`](../10_World_State_and_Flags/flags_wxyz.md#wn_mother_left) | [하루장터](../02_World_and_Maps/lent_market.md)의 [콩이](../03_NPC_Database/lent_market__bean_market.md)(`bean_market`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [마리엘](../03_NPC_Database/lent_market__mariel_market.md)(`mariel_market`) — 인물·적 등장 조건(꺼져 있어야 함) |

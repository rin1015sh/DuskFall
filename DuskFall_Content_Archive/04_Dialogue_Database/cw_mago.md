# cw_mago — 숯막 주인 마고

| 항목 | 내용 |
|---|---|
| 화자 | 숯막 주인 마고 / Mago of the Kilns |
| 인물 | [숯막 주인 마고](../03_NPC_Database/cw_mago.md) |
| 상태 | **구현 완료** |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 태도 | indifferent |
| 규모 | 노드 21 · 선택지 28(조건 1, 판정 0) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 28/28 실행, 줄거리 시뮬레이션이 노드 13/21 방문 |
| 원본 | `data/dialogues/cw_mago.json` |
| 기획 메모(원본 note_ko) | 숯굽는 숲 — 일을 시키는 이는 그대로 마고인데, 채찍은 고블린이 든다. 남편과 아이들이 숯광에 갇혔다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯막 주인 마고](../03_NPC_Database/cw_mago.md)에게 말 걸기(칸 30,30) | 꺼짐(`dead_cw_mago`) | `data/maps/charcoal_wood.json:30` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `cw_done` | [after](#node-after) | `data/dialogues/cw_mago.json:5` |
| 2 | `cw_deal` | [deal](#node-deal) | `data/dialogues/cw_mago.json:5` |
| 3 | `cw_drove` | [drove](#node-drove) | `data/dialogues/cw_mago.json:5` |
| 4 | `dead_cw_captain` | [slain](#node-slain) | `data/dialogues/cw_mago.json:5` |
| 5 | `cw_free` | [freed](#node-freed) | `data/dialogues/cw_mago.json:5` |
| 6 | `cw_met` | [again](#node-again) | `data/dialogues/cw_mago.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/cw_mago.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" cw_done "| n19
  S -->|" cw_deal "| n15
  S -->|" cw_drove "| n18
  S -->|" dead_cw_captain "| n12
  S -->|" cw_free "| n10
  S -->|" cw_met "| n9
  n0["greet<br/>얼굴이 새까만 여자가 흙삽으로 가마의 갈…<br/>⚑cw_met"]
  n1["play<br/>「잘하네. 한 자루에 은화 넷. 전에는요…"]
  n2["turn<br/>투구 쓴 병사가 당신과 눈이 마주치자 창…"]
  n3["what<br/>「한 달 됐어요. 북쪽에서 고블린이 내려…"]
  n4["ditch<br/>「서쪽 도랑. 옛날에 재 버리던 구멍이 …<br/>⚑cw_ditch_known"]
  n5["why<br/>「겨울이라고만 해요. 전쟁이냐고 물었더니…"]
  n6["captain<br/>「카락 검은손. 말은 짧고 셈은 정확해요…"]
  n7["fight<br/>「남편이 저 밑에 있다니까요.」 마고가 …"]
  n8(["go<br/>「연기 조심해요. 흰 것하고 누런 것은 …"])
  class n8 fin
  n9["again<br/>「아직 저 밑에 있어요.」 마고가 가마를…"]
  n10["freed<br/>남편의 목을 안은 채 마고가 당신을 봅니…"]
  n11(["go2<br/>「조심해요. 도끼에 불이 붙어요. 우리 …"])
  class n11 fin
  n12["slain<br/>마고가 진영 쪽을 한참 봅니다. 「죽었구…"]
  n13["kids<br/>마고가 대답하지 않습니다. 숯을 하나 집…<br/>⚑cw_sent_half"]
  n14(["end_slain<br/>「이거 가져가요. 가마 밑에 묻어 뒀던 …<br/>금화+60<br/>＋potion_of_greater_healing<br/>⚑cw_done"])
  class n14 fin
  n15["deal<br/>「돈을 준대요. 저놈이.」 마고가 손바닥…"]
  n16["forgive<br/>「아뇨.」 대답이 빠릅니다. 「한 달을 …"]
  n17(["end_deal<br/>「자, 이건 첫 품삯에서 떼는 거예요. …<br/>금화+45<br/>＋potion_of_greater_healing<br/>⚑cw_done"])
  class n17 fin
  n18["drove<br/>「진짜 갔어요? 뒤도 안 돌아보고?」 마…"]
  n19(["after<br/>「가마 하나 또 익었어요. 이번엔 진짜 …"])
  class n19 fin
  n20(["leave<br/>마고가 삽질을 계속합니다. 삽 소리에 맞…"])
  class n20 fin
  n0 -->|"1. 숯 값이 얼마죠?"| n1
  n0 -->|"2. 무슨 일이 있었어요?"| n3
  n0 -->|"3. (투구 쓴 놈을 돌아본다)"| n2
  n0 -->|"4. (지나간다)"| n20
  n1 -->|"1. 누가 잡고 있는데요?"| n3
  n2 -->|"1. 저 밑이 어딘데요?"| n3
  n3 -->|"1. 숯광으로 가는 다른 길은 없어요?"| n4
  n3 -->|"2. 그 많은 숯을 어디에 쓴대요?"| n5
  n3 -->|"3. 대장을 만나 볼게요."| n6
  n3 -->|"4. 전부 쓸어버릴게요."| n7
  n4 -->|"1. 대장은 어떤 놈이에요?"| n6
  n4 -->|"2. 다녀올게요."| n8
  n5 -->|"1. 썰매를 한번 볼게요."| n8
  n5 -->|"2. 다른 길로 숯광에 갈 수 있어요?"| n4
  n6 -->|"1. 숯광으로 가는 다른 길은 없어요?"| n4
  n6 -->|"2. 알겠어요."| n8
  n7 -->|"1. 그럼 숯광으로 가는 길은요?"| n4
  n9 -->|"1. 도랑 얘기 다시 해 줘요."| n4
  n9 -->|"2. 가 볼게요."| n8
  n10 -->|"1. 카락과 이야기해 볼게요. 이제 그…"| n11
  n10 -->|"2. 끝낼게요."| n11
  n12 -->|"🔒1. 북쪽에 저들의 아이들이 있어요. …"| n13
  n12 -->|"2. 이제 숯은 다 여러분 거예요."| n14
  n13 -->|"1. 그걸로 됐어요."| n14
  n15 -->|"1. 용서할 수 있겠어요?"| n16
  n15 -->|"2. 값은 제대로 쳐 받으세요."| n17
  n16 -->|"1. 그걸로 충분해요."| n17
  n18 -->|"1. 다시는 못 오게 해 뒀어요."| n14
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/cw_mago.json:10` · 화자 숯막 주인 마고

> 얼굴이 새까만 여자가 흙삽으로 가마의 갈라진 데를 메우고 있습니다. 당신을 보고도 손을 멈추지 않습니다. 「[whisper]숯 사러 온 척해요.[/whisper] 저기 투구 쓴 놈이 보고 있으니까.」

도착 효과: 깃발 켬: [`cw_met`](../10_World_State_and_Flags/flags_abc.md#cw_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 숯 값이 얼마죠? | — | → [play](#node-play) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 무슨 일이 있었어요? | — | → [what](#node-what) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (투구 쓴 놈을 돌아본다) | — | → [turn](#node-turn) | 구현 완료 — 엔진 실행 | `10` |
| 4 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node play

`data/dialogues/cw_mago.json:11` · 화자 숯막 주인 마고

> 「[grin]잘하네.[/grin] 한 자루에 은화 넷. 전에는요.」 마고가 숯을 하나 집어 당신 손에 쥐여 주고, 흥정하는 사람처럼 고개를 젓습니다. 「지금은 전부 저놈들 거예요. 우리까지 포함해서.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 누가 잡고 있는데요? | — | → [what](#node-what) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |

### node turn

`data/dialogues/cw_mago.json:12` · 화자 숯막 주인 마고

> 투구 쓴 병사가 당신과 눈이 마주치자 창을 고쳐 잡습니다. 마고가 [stern]삽으로 당신의 정강이를 툭 칩니다.[/stern] 「하지 말라니까. 남편이 저 밑에 있다고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 저 밑이 어딘데요? | — | → [what](#node-what) | 구현 완료 — 엔진 실행 | `12` |

### node what

`data/dialogues/cw_mago.json:13` · 화자 숯막 주인 마고

> 「한 달 됐어요. 북쪽에서 고블린이 내려왔는데, 약탈을 안 하고 [slow]숯을 굽자는 거예요.[/slow] 싫다고 했더니 남편하고 애들을 숯광에 넣었어요. 진영 바로 밑. 하루에 가마 하나씩 비우면 밥은 줘요. [tired]웃기죠. 밥은 맛있어요.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 숯광으로 가는 다른 길은 없어요? | — | → [ditch](#node-ditch) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 2 | 그 많은 숯을 어디에 쓴대요? | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 대장을 만나 볼게요. | — | → [captain](#node-captain) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 전부 쓸어버릴게요. | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `13` |

### node ditch

`data/dialogues/cw_mago.json:14` · 화자 숯막 주인 마고

> 「서쪽 도랑. 옛날에 재 버리던 구멍이 있어요. 흙으로 막아 놨는데 [b]안에서 바람이 새요.[/b] 우리는 하루 종일 저놈 눈앞에 있어야 돼서 못 가요. 당신들은 아니고.」

도착 효과: 깃발 켬: [`cw_ditch_known`](../10_World_State_and_Flags/flags_abc.md#cw_ditch_known)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 대장은 어떤 놈이에요? | — | → [captain](#node-captain) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `14` |
| 2 | 다녀올게요. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `14` |

### node why

`data/dialogues/cw_mago.json:15` · 화자 숯막 주인 마고

> 「겨울이라고만 해요. 전쟁이냐고 물었더니 화를 내던데요. [slow]화를 냈다기보다…[/slow] 아니, 모르겠어요. 썰매에 자루 말고 뭘 싣기는 해요. 털실 뭉치 같은 거.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 썰매를 한번 볼게요. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `15` |
| 2 | 다른 길로 숯광에 갈 수 있어요? | — | → [ditch](#node-ditch) | 구현 완료 — 엔진 실행 | `15` |

### node captain

`data/dialogues/cw_mago.json:16` · 화자 숯막 주인 마고

> 「카락 검은손. 말은 짧고 셈은 정확해요. 우리 애들 이름을 다 외웠더라고요. 그게 더 무서워요. [stern]울타리 안에는 함부로 들어가지 마요. 문지기한테 먼저 말해요.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 숯광으로 가는 다른 길은 없어요? | — | → [ditch](#node-ditch) | 구현 완료 — 엔진 실행 | `16` |
| 2 | 알겠어요. | — | → [go](#node-go) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `16` |

### node fight

`data/dialogues/cw_mago.json:17` · 화자 숯막 주인 마고

> 「[angry]남편이 저 밑에 있다니까요.[/angry]」 마고가 처음으로 손을 멈춥니다. 「사람부터 꺼내고 싸워요. 순서가 있어야죠, 뭐든.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 숯광으로 가는 길은요? | — | → [ditch](#node-ditch) | 구현 완료 — 엔진 실행 | `17` |

### node go

`data/dialogues/cw_mago.json:18` · 화자 숯막 주인 마고 · **대화 끝**

> 「[whisper]연기 조심해요. 흰 것하고 누런 것은 건드리지 마요.[/whisper]」 마고가 다시 삽을 들고, 크게 말합니다. 「안 팔아요! 가요!」

### node again

`data/dialogues/cw_mago.json:19` · 화자 숯막 주인 마고

> 「[whisper]아직 저 밑에 있어요.[/whisper]」 마고가 가마를 두드려 보고 고개를 젓습니다. 「서쪽 도랑이든 앞문이든, 빨리요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 도랑 얘기 다시 해 줘요. | — | → [ditch](#node-ditch) | 구현 완료 — 엔진 실행 | `19` |
| 2 | 가 볼게요. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `19` |

### node freed

`data/dialogues/cw_mago.json:20` · 화자 숯막 주인 마고

> 남편의 목을 안은 채 마고가 당신을 봅니다. 얼굴의 숯이 두 줄로 지워졌습니다. 「[tremble]다 셌어요. 다 있어요.[/tremble] 근데 저놈이 알면 다시 잡으러 올 거예요. 끝을 내든 쫓아내든, 뭐든 해 줘요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 카락과 이야기해 볼게요. 이제 그쪽에 인질은 없으니까. | — | → [go2](#node-go2) | 구현 완료 — 엔진 실행 | `20` |
| 2 | 끝낼게요. | — | → [go2](#node-go2) | 구현 완료 — 엔진 실행 | `20` |

### node go2

`data/dialogues/cw_mago.json:21` · 화자 숯막 주인 마고 · **대화 끝**

> 「조심해요. 도끼에 불이 붙어요. [grin]우리 숯이라 잘 타요.[/grin]」

### node slain

`data/dialogues/cw_mago.json:22` · 화자 숯막 주인 마고

> 마고가 진영 쪽을 한참 봅니다. 「[drop]죽었구나.[/drop] 밥은 진짜 맛있었는데.」 그러고는 삽을 땅에 꽂습니다. 「미안해할 생각은 없어요. 고마워요. 진짜로.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 북쪽에 저들의 아이들이 있어요. 벙어리장갑을 봤어요. | `cw_mittens` | → [kids](#node-kids) | 구현 완료 — 줄거리 시뮬레이션(side_fight) · 엔진 실행 | `22` |
| 2 | 이제 숯은 다 여러분 거예요. | — | → [end_slain](#node-end_slain) | 구현 완료 — 엔진 실행 | `22` |

### node kids

`data/dialogues/cw_mago.json:23` · 화자 숯막 주인 마고

> 마고가 대답하지 않습니다. 숯을 하나 집어 들고 오래 굴립니다. 「…썰매는 그대로 있죠? [slow]반만 실어 보낼게요.[/slow] 값은 안 받아요. 받을 사람이 없으니까.」

도착 효과: 깃발 켬: [`cw_sent_half`](../10_World_State_and_Flags/flags_abc.md#cw_sent_half) / {"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"} / {"type": "favor", "who": "iren", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 3}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그걸로 됐어요. | — | → [end_slain](#node-end_slain) | 구현 완료 — 줄거리 시뮬레이션(side_fight) · 엔진 실행 | `23` |

### node end_slain

`data/dialogues/cw_mago.json:24` · 화자 숯막 주인 마고 · **대화 끝**

> 「이거 가져가요. 가마 밑에 묻어 뒀던 건데, 이제 묻어 둘 이유가 없네요.」 숯 묻은 주머니가 묵직합니다.

도착 효과: 금화 +60 / 아이템 얻음: [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1 / 깃발 켬: [`cw_done`](../10_World_State_and_Flags/flags_abc.md#cw_done) / 경험치 +75(맵별 배율 적용) / {"type": "favor", "who": "torvan", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 3}"}

### node deal

`data/dialogues/cw_mago.json:25` · 화자 숯막 주인 마고

> 「[surprise]돈을 준대요. 저놈이.[/surprise]」 마고가 손바닥 위의 은화를 세 번 셉니다. 「이틀 굽고 하루 쉬고. 아플 때는 안 굽고. 내가 불렀는데 다 그러자고 하잖아요. [angry]그럴 거면 처음부터 물어보지![/angry]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 용서할 수 있겠어요? | — | → [forgive](#node-forgive) | 구현 완료 — 줄거리 시뮬레이션(side) · 엔진 실행 | `25` |
| 2 | 값은 제대로 쳐 받으세요. | — | → [end_deal](#node-end_deal) | 구현 완료 — 엔진 실행 | `25` |

### node forgive

`data/dialogues/cw_mago.json:26` · 화자 숯막 주인 마고

> 「아뇨.」 대답이 빠릅니다. 「한 달을 가둬 놨는데. [slow]근데 애들 추운 건 다른 얘기잖아요.[/slow] 숯은 숯이고 나는 나예요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그걸로 충분해요. | — | → [end_deal](#node-end_deal) | 구현 완료 — 줄거리 시뮬레이션(side) · 엔진 실행 | `26` |

### node end_deal

`data/dialogues/cw_mago.json:27` · 화자 숯막 주인 마고 · **대화 끝**

> 「자, 이건 첫 품삯에서 떼는 거예요. 사양하지 마요. [grin]나 이제 돈 버는 사람이니까.[/grin]」

도착 효과: 금화 +45 / 아이템 얻음: [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×2 / 깃발 켬: [`cw_done`](../10_World_State_and_Flags/flags_abc.md#cw_done) / 경험치 +75(맵별 배율 적용) / {"type": "favor", "who": "iren", "add": 5, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 5}"} / {"type": "favor", "who": "bruna", "add": 5, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 5}"}

### node drove

`data/dialogues/cw_mago.json:28` · 화자 숯막 주인 마고

> 「진짜 갔어요? 뒤도 안 돌아보고?」 마고가 빈 울타리를 봅니다. 「숯을 반 가져갔네요. [tired]반은 남겼고.[/tired] 하여튼 셈은 정확하다니까.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 다시는 못 오게 해 뒀어요. | — | → [end_slain](#node-end_slain) | 구현 완료 — 엔진 실행 | `28` |

### node after

`data/dialogues/cw_mago.json:29` · 화자 숯막 주인 마고 · **대화 끝**

> 「가마 하나 또 익었어요. 이번엔 진짜 우리 거.」 푸른 연기가 가늘게 올라갑니다.

### node leave

`data/dialogues/cw_mago.json:30` · 화자 숯막 주인 마고 · **대화 끝**

> 마고가 삽질을 계속합니다. 삽 소리에 맞춰 입술만 움직입니다. [whisper]제발.[/whisper]

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [go](#node-go) | again「가 볼게요.」 | 변화 없음 |
| [go2](#node-go2) | freed「카락과 이야기해 볼게요. 이제 그쪽에 인질은 없…」 | 변화 없음 |
| [end_slain](#node-end_slain) | drove「다시는 못 오게 해 뒀어요.」 | 금화 +60<br>아이템 얻음: [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>깃발 켬: [`cw_done`](../10_World_State_and_Flags/flags_abc.md#cw_done)<br>경험치 +75(맵별 배율 적용)<br>{"type": "favor", "who": "torvan", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 3}"} |
| [end_deal](#node-end_deal) | deal「값은 제대로 쳐 받으세요.」 | 금화 +45<br>아이템 얻음: [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×2<br>깃발 켬: [`cw_done`](../10_World_State_and_Flags/flags_abc.md#cw_done)<br>경험치 +75(맵별 배율 적용)<br>{"type": "favor", "who": "iren", "add": 5, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 5}"}<br>{"type": "favor", "who": "bruna", "add": 5, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 5}"} |
| [after](#node-after) | 바로 | 변화 없음 |
| [leave](#node-leave) | greet「(지나간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`cw_met`](../10_World_State_and_Flags/flags_abc.md#cw_met) | 퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 시작<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 mago |
| [`cw_ditch_known`](../10_World_State_and_Flags/flags_abc.md#cw_ditch_known) | ⚠ 쓰는 곳 없음 |
| [`cw_sent_half`](../10_World_State_and_Flags/flags_abc.md#cw_sent_half) | 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 1 — 선택지 조건<br>대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 1 — 선택지 조건<br>대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 1 — 선택지 조건<br>대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 2 — 선택지 조건(꺼져 있어야 함) |
| [`cw_done`](../10_World_State_and_Flags/flags_abc.md#cw_done) | 퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 done_deal (완료)<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 done_drove (완료)<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 done_slain (완료) |

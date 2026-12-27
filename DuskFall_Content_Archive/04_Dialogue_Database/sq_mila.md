# sq_mila — 그릇 장수 밀라

| 항목 | 내용 |
|---|---|
| 화자 | 그릇 장수 밀라 / Mila the Potter |
| 인물 | [그릇 장수 밀라](../03_NPC_Database/lent_market__mila.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 16 · 선택지 17(조건 1, 판정 2) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 17/17 실행, 줄거리 시뮬레이션이 노드 7/16 방문 |
| 원본 | `data/dialogues/sq_mila.json` |
| 기획 메모(원본 note_ko) | 작은 퀘스트 '고양이 회의' — 빚을 갚으려고 고양이들의 낮잠을 체질꾼에게 팔았다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [그릇 장수 밀라](../03_NPC_Database/lent_market__mila.md)에게 말 걸기(칸 42,44) | 조건 없음(항상) | `data/maps/lent_market.json:24` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `ct_cruel` | [after_cruel](#node-after_cruel) | `data/dialogues/sq_mila.json:5` |
| 2 | `ct_roofhome` | [after_roof](#node-after_roof) | `data/dialogues/sq_mila.json:5` |
| 3 | `ct_done` | [after](#node-after) | `data/dialogues/sq_mila.json:5` |
| 4 | `ct_asked` | [wait](#node-wait) | `data/dialogues/sq_mila.json:5` |
| 5 | `ct_truth` | [wait](#node-wait) | `data/dialogues/sq_mila.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_mila.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" ct_cruel "| n14
  S -->|" ct_roofhome "| n13
  S -->|" ct_done "| n12
  S -->|" ct_asked "| n5
  S -->|" ct_truth "| n5
  n0["greet<br/>가판의 그릇마다 쥐가 한 마리씩 들어앉아…"]
  n1["why<br/>「그걸 알면 제가 이러고 있겠어요?」 대…"]
  n2["odd<br/>눈 밑이 까맣습니다. 그런데 잠을 못 잔…<br/>⚑ct_odd"]
  n3["sad<br/>지쳐 보입니다. 이 장터에서 안 지쳐 보…"]
  n4(["ask<br/>「까망이, 버터, 반장갑, 세모, 잠꾸러…<br/>⚑ct_asked"])
  class n4 fin
  n5["wait<br/>「찾았어요?」 밀라가 까치발을 하고 당신…"]
  n6["caught<br/>그릇 하나가 손에서 미끄러집니다. 깨지지…"]
  n7(["buy<br/>밀라가 돈을 쥐고 뒷골목으로 뛰어갑니다.…<br/>⚑ct_paid<br/>⚑ct_done<br/>＋boiled_eyestalks<br/>＋elixir_of_psychic_resistance"])
  class n7 fin
  n8(["void<br/>밀라가 계약서를 꺼냅니다. 파는 이의 자…<br/>⚑ct_paid<br/>⚑ct_done<br/>⚑ct_void<br/>＋boiled_eyestalks<br/>＋elixir_of_psychic_resistance"])
  class n8 fin
  n9["novoid<br/>계약서에는 발도장이 여섯 개 찍혀 있습니…"]
  n10(["sorry<br/>밀라가 가판을 덮고 지붕 밑으로 갑니다.…<br/>⚑ct_done<br/>⚑ct_roofhome<br/>＋boiled_eyestalks"])
  class n10 fin
  n11(["cruel<br/>밀라가 당신을 보다가 고개를 숙입니다. …<br/>⚑ct_done<br/>⚑ct_cruel<br/>금화+20"])
  class n11 fin
  n12(["after<br/>그릇이 전부 비어 있습니다. 쥐도 없습니…"])
  class n12 fin
  n13(["after_roof<br/>밀라는 이제 장사를 마치면 지붕 위에 그…"])
  class n13 fin
  n14(["after_cruel<br/>밀라의 가판은 다시 조용합니다. 쥐들이 …"])
  class n14 fin
  n15(["leave<br/>쥐 한 마리가 찻잔에서 고개를 내밀고 당…"])
  class n15 fin
  n0 -->|"1. 찾아볼게요."| n4
  n0 -->|"2. 갑자기 다 나갔다고요? 왜요?"| n1
  n0 -->|"3. 성공: (표정을 살핀다)  통찰 지혜 DC 12 "| n2
  n0 -.->|"3. 실패: (표정을 살핀다)"| n3
  n0 -->|"4. (그릇만 구경하고 간다)"| n15
  n1 -->|"1. 찾아볼게요."| n4
  n1 -->|"2. (그릇만 구경하고 간다)"| n15
  n2 -->|"1. 찾아볼게요. 찾으면 얘기 좀 해요…"| n4
  n3 -->|"1. 찾아볼게요."| n4
  n3 -->|"2. (그릇만 구경하고 간다)"| n15
  n5 -->|"🔒1. 고양이들 낮잠을 팔았죠?"| n6
  n5 -->|"2. 아직이에요."| n15
  n6 -->|"1. 되사 와요. 돈은 내가 보탤게요."| n7
  n6 -->|"2. 성공: 체질꾼이 고양이한테서 산 거면, …  역사 지능 DC 14 "| n8
  n6 -.->|"2. 실패: 체질꾼이 고양이한테서 산 거면, …"| n9
  n6 -->|"3. 고양이들한테 직접 사과해요."| n10
  n6 -->|"4. 앞으로도 필요하면 조금씩 팔아요.…"| n11
  n9 -->|"1. 되사 와요. 돈은 내가 보탤게요."| n7
  n9 -->|"2. 고양이들한테 직접 사과해요."| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_mila.json:10` · 화자 그릇 장수 밀라

> 가판의 그릇마다 쥐가 한 마리씩 들어앉아 있습니다. 여자가 하나를 들어 엎자 쥐가 툭 떨어집니다. 「일곱 마리였어요. 고양이가. [tired]어느 날 자고 일어나니까 하나도 없더라고요.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 찾아볼게요. | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 갑자기 다 나갔다고요? 왜요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 3 | (표정을 살핀다) | 🎲 통찰(지혜) DC 12 | 성공 → [odd](#node-odd)<br>실패 → [sad](#node-sad) | 구현 완료 — 엔진 실행 | `10` |
| 4 | (그릇만 구경하고 간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node why

`data/dialogues/sq_mila.json:11` · 화자 그릇 장수 밀라

> 「그걸 알면 제가 이러고 있겠어요?」 대답이 조금 빠릅니다. 밀라는 쥐를 소매로 쫓으며 당신의 눈을 피합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 찾아볼게요. | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | (그릇만 구경하고 간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `11` |

### node odd

`data/dialogues/sq_mila.json:12` · 화자 그릇 장수 밀라

> 눈 밑이 까맣습니다. 그런데 [b]잠을 못 잔 얼굴은 아닙니다.[/b] 부끄러워서 못 잔 척하는 얼굴에 가깝습니다.

도착 효과: 깃발 켬: [`ct_odd`](../10_World_State_and_Flags/flags_abc.md#ct_odd)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 찾아볼게요. 찾으면 얘기 좀 해요. | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `12` |

### node sad

`data/dialogues/sq_mila.json:13` · 화자 그릇 장수 밀라

> 지쳐 보입니다. 이 장터에서 안 지쳐 보이는 사람은 드뭅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 찾아볼게요. | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `13` |
| 2 | (그릇만 구경하고 간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `13` |

### node ask

`data/dialogues/sq_mila.json:14` · 화자 그릇 장수 밀라 · **대화 끝**

> 「까망이, 버터, 반장갑, 세모, 잠꾸러기, 할멈.」 손가락을 여섯 개 꼽고 나서 한숨을 쉽니다. 「대장이 후추예요. [b]높은 데[/b]를 좋아하죠. 물고기면 다 넘어와요. 후추만 빼고요.」

도착 효과: 깃발 켬: [`ct_asked`](../10_World_State_and_Flags/flags_abc.md#ct_asked)

### node wait

`data/dialogues/sq_mila.json:15` · 화자 그릇 장수 밀라

> 「찾았어요?」 밀라가 까치발을 하고 당신의 등 뒤를 봅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고양이들 낮잠을 팔았죠? | `ct_truth` | → [caught](#node-caught) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |
| 2 | 아직이에요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `15` |

### node caught

`data/dialogues/sq_mila.json:16` · 화자 그릇 장수 밀라

> 그릇 하나가 손에서 미끄러집니다. 깨지지는 않았습니다. 「[shake]…고양이는 하루에 열여섯 시간을 자요.[/shake] 저는 네 시간을 자고요. 조금 덜어도 모를 줄 알았어요.」 목소리가 작아집니다. 「[sad]빚이 사흘 밀렸거든요. 사흘이요. 여기서는 그게 돈이 아니라 진짜 사흘이에요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 되사 와요. 돈은 내가 보탤게요. | 금화 35 필요 | → [buy](#node-buy)<br>금화 -35 | 구현 완료 — 엔진 실행 | `16` |
| 2 | 체질꾼이 고양이한테서 산 거면, 계약서는 누가 썼죠? | 🎲 역사(지능) DC 14 | 성공 → [void](#node-void)<br>실패 → [novoid](#node-novoid) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `16` |
| 3 | 고양이들한테 직접 사과해요. | — | → [sorry](#node-sorry) | 구현 완료 — 엔진 실행 | `16` |
| 4 | 앞으로도 필요하면 조금씩 팔아요. 들키지만 말고. | — | → [cruel](#node-cruel) | 구현 완료 — 엔진 실행 | `16` |

### node buy

`data/dialogues/sq_mila.json:17` · 화자 그릇 장수 밀라 · **대화 끝**

> 밀라가 돈을 쥐고 뒷골목으로 뛰어갑니다. 돌아온 손에는 모래 여섯 줌이 든 병이 들려 있습니다. 하나씩 열 때마다 어디선가 [whisper]고르릉[/whisper] 소리가 납니다.

도착 효과: 깃발 켬: [`ct_paid`](../10_World_State_and_Flags/flags_abc.md#ct_paid) / 깃발 켬: [`ct_done`](../10_World_State_and_Flags/flags_abc.md#ct_done) / 경험치 +250(맵별 배율 적용) / 공동체 평판 -1: 하루장터 — 체질꾼에게서 고양이 낮잠을 되샀다 / 아이템 얻음: [삶은 눈자루](../07_Item_and_Equipment_Database/item_food.md#boiled_eyestalks) ×1 / 아이템 얻음: [정신 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_psychic_resistance) ×1

### node void

`data/dialogues/sq_mila.json:18` · 화자 그릇 장수 밀라 · **대화 끝**

> 밀라가 계약서를 꺼냅니다. 파는 이의 자리에 발도장이 여섯 개 찍혀 있습니다. 「발도장도 도장인 줄 알았죠.」 조합의 법에는 '제 손으로 쓴 이름'이라고 되어 있습니다. 밀라의 눈이 커집니다. 「[surprise]…손이 아니네요. 발이네요![/surprise]」

도착 효과: 깃발 켬: [`ct_paid`](../10_World_State_and_Flags/flags_abc.md#ct_paid) / 깃발 켬: [`ct_done`](../10_World_State_and_Flags/flags_abc.md#ct_done) / 깃발 켬: [`ct_void`](../10_World_State_and_Flags/flags_abc.md#ct_void) / 경험치 +300(맵별 배율 적용) / 아이템 얻음: [삶은 눈자루](../07_Item_and_Equipment_Database/item_food.md#boiled_eyestalks) ×1 / 아이템 얻음: [정신 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_psychic_resistance) ×1

### node novoid

`data/dialogues/sq_mila.json:19` · 화자 그릇 장수 밀라

> 계약서에는 발도장이 여섯 개 찍혀 있습니다. 어딘가 이상한데, 어디가 이상한지 말로 할 수가 없습니다. 조합의 글씨는 원래 그렇게 쓰여 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 되사 와요. 돈은 내가 보탤게요. | 금화 35 필요 | → [buy](#node-buy)<br>금화 -35 | 구현 완료 — 엔진 실행 | `19` |
| 2 | 고양이들한테 직접 사과해요. | — | → [sorry](#node-sorry) | 구현 완료 — 엔진 실행 | `19` |

### node sorry

`data/dialogues/sq_mila.json:20` · 화자 그릇 장수 밀라 · **대화 끝**

> 밀라가 가판을 덮고 지붕 밑으로 갑니다. 한참 위를 올려다보며 뭐라고 말합니다. 들리지는 않습니다. 저녁이 되어도 고양이는 내려오지 않습니다. 다만 밀라의 빈 그릇에 쥐가 한 마리 놓여 있습니다. 죽은 쥐입니다. 고양이 말로는 꽤 큰 선물입니다.

도착 효과: 깃발 켬: [`ct_done`](../10_World_State_and_Flags/flags_abc.md#ct_done) / 깃발 켬: [`ct_roofhome`](../10_World_State_and_Flags/flags_abc.md#ct_roofhome) / 경험치 +200(맵별 배율 적용) / 아이템 얻음: [삶은 눈자루](../07_Item_and_Equipment_Database/item_food.md#boiled_eyestalks) ×1 / {"type": "favor", "who": "iren", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 2}"}

### node cruel

`data/dialogues/sq_mila.json:21` · 화자 그릇 장수 밀라 · **대화 끝**

> 밀라가 당신을 보다가 고개를 숙입니다. 「…네. 그래야겠죠.」 그 뒤로 이 장터의 고양이들은 당신이 지나가면 일제히 고개를 돌립니다.

도착 효과: 깃발 켬: [`ct_done`](../10_World_State_and_Flags/flags_abc.md#ct_done) / 깃발 켬: [`ct_cruel`](../10_World_State_and_Flags/flags_abc.md#ct_cruel) / 금화 +20

### node after

`data/dialogues/sq_mila.json:22` · 화자 그릇 장수 밀라 · **대화 끝**

> 그릇이 전부 비어 있습니다. 쥐도 없습니다. 가판 밑에서 고양이 세 마리가 한 덩어리로 자고 있습니다. 밀라가 손가락을 입에 댑니다. 「[whisper]쉿.[/whisper]」

### node after_roof

`data/dialogues/sq_mila.json:23` · 화자 그릇 장수 밀라 · **대화 끝**

> 밀라는 이제 장사를 마치면 지붕 위에 그릇 일곱 개를 놓고 옵니다. 「[smile]안 내려와요. 그래도 그릇은 비어 있더라고요.[/smile]」

### node after_cruel

`data/dialogues/sq_mila.json:24` · 화자 그릇 장수 밀라 · **대화 끝**

> 밀라의 가판은 다시 조용합니다. 쥐들이 그릇 안에서 편히 자고 있습니다.

### node leave

`data/dialogues/sq_mila.json:25` · 화자 그릇 장수 밀라 · **대화 끝**

> 쥐 한 마리가 찻잔에서 고개를 내밀고 당신을 배웅합니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [ask](#node-ask) | greet「찾아볼게요.」 | 깃발 켬: [`ct_asked`](../10_World_State_and_Flags/flags_abc.md#ct_asked) |
| [buy](#node-buy) | wait「고양이들 낮잠을 팔았죠?」 → caught「되사 와요. 돈은 내가 보탤게요.」 | 깃발 켬: [`ct_paid`](../10_World_State_and_Flags/flags_abc.md#ct_paid)<br>깃발 켬: [`ct_done`](../10_World_State_and_Flags/flags_abc.md#ct_done)<br>경험치 +250(맵별 배율 적용)<br>공동체 평판 -1: 하루장터 — 체질꾼에게서 고양이 낮잠을 되샀다<br>아이템 얻음: [삶은 눈자루](../07_Item_and_Equipment_Database/item_food.md#boiled_eyestalks) ×1<br>아이템 얻음: [정신 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_psychic_resistance) ×1 |
| [void](#node-void) | wait「고양이들 낮잠을 팔았죠?」 → caught「체질꾼이 고양이한테서 산 거면, 계약서는 누가 …」(성공) | 깃발 켬: [`ct_paid`](../10_World_State_and_Flags/flags_abc.md#ct_paid)<br>깃발 켬: [`ct_done`](../10_World_State_and_Flags/flags_abc.md#ct_done)<br>깃발 켬: [`ct_void`](../10_World_State_and_Flags/flags_abc.md#ct_void)<br>경험치 +300(맵별 배율 적용)<br>아이템 얻음: [삶은 눈자루](../07_Item_and_Equipment_Database/item_food.md#boiled_eyestalks) ×1<br>아이템 얻음: [정신 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_psychic_resistance) ×1 |
| [sorry](#node-sorry) | wait「고양이들 낮잠을 팔았죠?」 → caught「고양이들한테 직접 사과해요.」 | 깃발 켬: [`ct_done`](../10_World_State_and_Flags/flags_abc.md#ct_done)<br>깃발 켬: [`ct_roofhome`](../10_World_State_and_Flags/flags_abc.md#ct_roofhome)<br>경험치 +200(맵별 배율 적용)<br>아이템 얻음: [삶은 눈자루](../07_Item_and_Equipment_Database/item_food.md#boiled_eyestalks) ×1<br>{"type": "favor", "who": "iren", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 2}"} |
| [cruel](#node-cruel) | wait「고양이들 낮잠을 팔았죠?」 → caught「앞으로도 필요하면 조금씩 팔아요. 들키지만 말고…」 | 깃발 켬: [`ct_done`](../10_World_State_and_Flags/flags_abc.md#ct_done)<br>깃발 켬: [`ct_cruel`](../10_World_State_and_Flags/flags_abc.md#ct_cruel)<br>금화 +20 |
| [after](#node-after) | 바로 | 변화 없음 |
| [after_roof](#node-after_roof) | 바로 | 변화 없음 |
| [after_cruel](#node-after_cruel) | 바로 | 변화 없음 |
| [leave](#node-leave) | wait「아직이에요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ct_odd`](../10_World_State_and_Flags/flags_abc.md#ct_odd) | ⚠ 쓰는 곳 없음 |
| [`ct_asked`](../10_World_State_and_Flags/flags_abc.md#ct_asked) | 퀘스트 [고양이 회의](../05_Quest_Database/sq_cat_council.md) — 퀘스트 시작<br>퀘스트 [고양이 회의](../05_Quest_Database/sq_cat_council.md) — 퀘스트 단계 ask |
| [`ct_paid`](../10_World_State_and_Flags/flags_abc.md#ct_paid) | 대화 [sq_cat_butter](../04_Dialogue_Database/sq_cat_butter.md) — 시작 노드 갈림(home)<br>대화 [sq_cat_dozy](../04_Dialogue_Database/sq_cat_dozy.md) — 시작 노드 갈림(home)<br>대화 [sq_cat_granny](../04_Dialogue_Database/sq_cat_granny.md) — 시작 노드 갈림(home)<br>대화 [sq_cat_mittens](../04_Dialogue_Database/sq_cat_mittens.md) — 시작 노드 갈림(home)<br>대화 [sq_cat_patch](../04_Dialogue_Database/sq_cat_patch.md) — 시작 노드 갈림(home)<br>대화 [sq_cat_soot](../04_Dialogue_Database/sq_cat_soot.md) — 시작 노드 갈림(home) |
| [`ct_done`](../10_World_State_and_Flags/flags_abc.md#ct_done) | 대화 [sq_pepper](../04_Dialogue_Database/sq_pepper.md) — 시작 노드 갈림(sleep)<br>퀘스트 [고양이 회의](../05_Quest_Database/sq_cat_council.md) — 퀘스트 단계 done (완료) |
| [`ct_void`](../10_World_State_and_Flags/flags_abc.md#ct_void) | ⚠ 쓰는 곳 없음 |
| [`ct_roofhome`](../10_World_State_and_Flags/flags_abc.md#ct_roofhome) | 이 대화 안에서만 쓰임 |
| [`ct_cruel`](../10_World_State_and_Flags/flags_abc.md#ct_cruel) | 대화 [sq_pepper](../04_Dialogue_Database/sq_pepper.md) — 시작 노드 갈림(scorn)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [할멈](../03_NPC_Database/lent_market__cat_granny.md)(`cat_granny`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [잠꾸러기](../03_NPC_Database/lent_market__cat_dozy.md)(`cat_dozy`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [세모](../03_NPC_Database/lent_market__cat_patch.md)(`cat_patch`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [반장갑](../03_NPC_Database/lent_market__cat_mittens.md)(`cat_mittens`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [버터](../03_NPC_Database/lent_market__cat_butter.md)(`cat_butter`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [까망이](../03_NPC_Database/lent_market__cat_soot.md)(`cat_soot`) — 인물·적 등장 조건(꺼져 있어야 함) |

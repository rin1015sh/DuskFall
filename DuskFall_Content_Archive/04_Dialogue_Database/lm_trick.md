# lm_trick — 거간꾼 트릭

| 항목 | 내용 |
|---|---|
| 화자 | 거간꾼 트릭 / Trick the Broker |
| 인물 | [거간꾼 트릭](../03_NPC_Database/trick.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 14 · 선택지 24(조건 1, 판정 2) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 24/24 실행, 줄거리 시뮬레이션이 노드 6/14 방문 |
| 원본 | `data/dialogues/lm_trick.json` |
| 기획 메모(원본 note_ko) | 8 시간 금고의 의뢰인. 반지: 건넴(returned — 값 400 또는 물약)·가짐(kept — 위협 또는 싸움)·조합에 돌려줌(sold, 살로메). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)에게 말 걸기(칸 49,61) | 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`) | `data/maps/lent_market.json:289` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_heist_kept` | [kept](#node-kept) | `data/dialogues/lm_trick.json:8` |
| 2 | `lm_first_hour` 그리고 꺼짐(`lm_heist_sold`) | [ring](#node-ring) | `data/dialogues/lm_trick.json:8` |
| 3 | `lm_heist_known` | [again](#node-again) | `data/dialogues/lm_trick.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lm_trick.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_heist_kept "| n12
  S -->|" lm_first_hour  그리고 꺼짐( lm_heist_sold )"| n4
  S -->|" lm_heist_known "| n3
  n0["greet<br/>이 골목은 등이 꺼져 있는데도 트릭의 손…"]
  n1["offer<br/>트릭이 손가락 셋을 펴 보입니다. 「지하…"]
  n2["filed<br/>손가락 위를 구르던 동전이 멈춥니다. 「…"]
  n3["again<br/>「빈손이네. 서두를 건 없어. 이 땅에서…"]
  n4["ring<br/>트릭이 동전을 떨어뜨리고는 줍지도 않습니…"]
  n5["true<br/>트릭은 반지를 보지 않으려고 애쓰고 있습…"]
  n6["unsure<br/>당신은 트릭의 표정을 읽지 못합니다. 손…"]
  n7["given<br/>돈주머니에는 정확히 사백이 들어 있습니다…"]
  n8["gift<br/>트릭은 무슨 말을 하려다가 그만둡니다. …"]
  n9["keep<br/>벽에 기대 있던 칼잡이 둘이 몸을 일으킵…"]
  n10["backed<br/>트릭이 한 손을 들자 칼잡이들이 칼을 내…"]
  n11(["fight<br/>트릭이 칼을 뽑아 듭니다. 「그건 못 들…<br/>⚑lm_heist_kept<br/>⚔ 전투"])
  class n11 fight
  n12["kept<br/>트릭은 당신 손에 끼워진 반지를 보더니 …"]
  n13(["bye<br/>트릭은 다시 손가락 위로 동전을 굴리기 …"])
  class n13 fin
  n0 -->|"1. 큰 거라면, 얼마나요?"| n1
  n0 -->|"2. 도둑하고는 일 안 해요."| n13
  n1 -->|"1. 할게요."| n13
  n1 -->|"2. 처음 깎았다니, 뭘 깎아요?"| n2
  n2 -->|"1. …금고 일, 할게요."| n13
  n2 -->|"2. 보고 나서 생각할게요."| n13
  n3 -->|"1. 길을 다시 알려 줘요."| n1
  n3 -->|"2. 다녀올게요."| n13
  n4 -->|"1. 성공: 도둑한테 할머니라. 지어낸 얘기죠…  통찰 지혜 DC 13 "| n5
  n4 -.->|"1. 실패: 도둑한테 할머니라. 지어낸 얘기죠…"| n6
  n4 -->|"2. (반지를 건넨다)"| n7
  n4 -->|"3. 안 줄래요. 내가 가질 거예요."| n9
  n5 -->|"1. (반지를 건넨다) 돈은 됐어요."| n8
  n5 -->|"2. (반지를 건네고 값을 받는다)"| n7
  n5 -->|"3. 안됐네요. 그래도 내가 가질게요."| n9
  n6 -->|"1. (반지를 건넨다)"| n7
  n6 -->|"2. 못 믿겠어요. 내가 갖고 있을게요…"| n9
  n9 -->|"1. 성공: 조합이 이 골목을 알면 곤란할 텐…  위협 매력 DC 15 "| n10
  n9 -.->|"1. 실패: 조합이 이 골목을 알면 곤란할 텐…"| n11
  n9 -->|"2. (반지를 건넨다)"| n7
  n9 -->|"3. (무기를 뽑는다)"| n11
  n9 -->|"🔒4. 반지 하나에 칼까지 뽑을 일은 아…"| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lm_trick.json:11` · 화자 거간꾼 트릭

> 이 골목은 등이 꺼져 있는데도 트릭의 손은 제 빠르기로 움직입니다. 손가락 위로 동전 하나를 굴리는 솜씨가 여간 아닙니다. 「[proud]조합 모래를 제일 많이 훔친 사람을 만나셨네. 자랑이 아니라 이력서야. 큰 걸 같이 할 사람을 찾거든.[/proud]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 큰 거라면, 얼마나요? | — | → [offer](#node-offer) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 도둑하고는 일 안 해요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `11` |

### node offer

`data/dialogues/lm_trick.json:12` · 화자 거간꾼 트릭

> 트릭이 손가락 셋을 펴 보입니다. 「지하 금고에 반지가 하나 있어. [gold]'첫 시간.'[/gold] 이 장터에서 처음 깎은 모래로 만든 거. 가져오면 사백. 길은 셋. 창구의 벨로를 말로 녹이든가, 창고 지붕을 타고 문서고 창으로 들어가든가, 야적장 밑에서 기어 올라가든가. 모래시계 차례를 틀리면 골렘이 일어나니까 읽고 뒤집어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 할게요. | — | → [bye](#node-bye)<br>깃발 켬: [`lm_heist_known`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_known) / 깃발 켬: [`lm_roof_known`](../10_World_State_and_Flags/flags_klmn.md#lm_roof_known) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 처음 깎았다니, 뭘 깎아요? | — | → [filed](#node-filed) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |

### node filed

`data/dialogues/lm_trick.json:13` · 화자 거간꾼 트릭

> 손가락 위를 구르던 동전이 멈춥니다. 「[stern]…모르고 온 거야? 골목 깨진 등 밑을 봐. 나는 그걸 보고 나서 이 일을 시작했어. 그 전에는 그냥 도둑이었고.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …금고 일, 할게요. | — | → [bye](#node-bye)<br>깃발 켬: [`lm_heist_known`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_known) / 깃발 켬: [`lm_roof_known`](../10_World_State_and_Flags/flags_klmn.md#lm_roof_known) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `13` |
| 2 | 보고 나서 생각할게요. | — | → [bye](#node-bye) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `13` |

### node again

`data/dialogues/lm_trick.json:14` · 화자 거간꾼 트릭

> 「[grin]빈손이네. 서두를 건 없어. 이 땅에서 제일 흔한 게 낮이니까.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 길을 다시 알려 줘요. | — | → [offer](#node-offer) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 다녀올게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `14` |

### node ring

`data/dialogues/lm_trick.json:15` · 화자 거간꾼 트릭

> 트릭이 동전을 떨어뜨리고는 줍지도 않습니다. 반지 쪽으로 손을 내밀다가 도로 거둡니다. 「[surprise]…염병, 진짜 가져왔네. [slow]그거 우리 할머니 거야.[/slow] 처음 들어온 사람. 묻어 주려고. 믿든 안 믿든 사백은 사백이고.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 도둑한테 할머니라. 지어낸 얘기죠? | 🎲 통찰(지혜) DC 13 | 성공 → [true](#node-true)<br>실패 → [unsure](#node-unsure) | 구현 완료 — 엔진 실행 | `15` |
| 2 | (반지를 건넨다) | — | → [given](#node-given) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |
| 3 | 안 줄래요. 내가 가질 거예요. | — | → [keep](#node-keep) | 구현 완료 — 엔진 실행 | `15` |

### node true

`data/dialogues/lm_trick.json:16` · 화자 거간꾼 트릭

> 트릭은 반지를 보지 않으려고 애쓰고 있습니다. 값을 매기는 장사꾼이라면 오히려 뚫어져라 보았을 겁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (반지를 건넨다) 돈은 됐어요. | — | → [gift](#node-gift) | 구현 완료 — 엔진 실행 | `16` |
| 2 | (반지를 건네고 값을 받는다) | — | → [given](#node-given) | 구현 완료 — 엔진 실행 | `16` |
| 3 | 안됐네요. 그래도 내가 가질게요. | — | → [keep](#node-keep) | 구현 완료 — 엔진 실행 | `16` |

### node unsure

`data/dialogues/lm_trick.json:17` · 화자 거간꾼 트릭

> 당신은 트릭의 표정을 읽지 못합니다. 손이 떨리는 것은 보이는데, 욕심 때문인지 다른 것 때문인지는 알 수 없습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (반지를 건넨다) | — | → [given](#node-given) | 구현 완료 — 엔진 실행 | `17` |
| 2 | 못 믿겠어요. 내가 갖고 있을게요. | — | → [keep](#node-keep) | 구현 완료 — 엔진 실행 | `17` |

### node given

`data/dialogues/lm_trick.json:18` · 화자 거간꾼 트릭

> 돈주머니에는 정확히 사백이 들어 있습니다. 트릭은 세어 보라는 말도 하지 않습니다. 골목 벽에서 벽돌 하나를 빼내 그 안에 반지를 넣고는, 벽돌을 도로 끼워 막습니다. 「[sad]가게 하나 차릴까 했는데. 오늘은 그냥 쉬련다.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (골목을 떠난다) | — | 아이템 잃음: [첫 시간](../07_Item_and_Equipment_Database/magic_accessories.md#first_hour) ×1 / 깃발 켬: [`lm_heist_returned`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_returned) / 금화 +400 / 경험치 +75(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `18` |

### node gift

`data/dialogues/lm_trick.json:19` · 화자 거간꾼 트릭

> 트릭은 무슨 말을 하려다가 그만둡니다. 돈주머니 대신 허리띠에서 작은 병 셋을 풀어 당신에게 내밉니다. 「도둑 물건이지만 깨끗한 거야.」 그러고는 벽에서 벽돌 하나를 빼내 반지를 넣고, 다시 제자리에 끼워 놓습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (받는다) | — | 아이템 잃음: [첫 시간](../07_Item_and_Equipment_Database/magic_accessories.md#first_hour) ×1 / 깃발 켬: [`lm_heist_returned`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_returned) / 깃발 켬: [`lm_heist_gift`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_gift) / 아이템 얻음: [가속 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_speed) ×3 / 아이템 얻음: [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×2 / 경험치 +100(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `19` |

### node keep

`data/dialogues/lm_trick.json:20` · 화자 거간꾼 트릭

> 벽에 기대 있던 칼잡이 둘이 몸을 일으킵니다. 트릭의 얼굴에서도 웃음기가 가셨습니다. 「[stern]그건 안 돼. 딴 건 다 돼도 [b]그건 안 돼.[/b][/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 조합이 이 골목을 알면 곤란할 텐데. 칼 내려. | 🎲 위협(매력) DC 15 | 성공 → [backed](#node-backed)<br>실패 → [fight](#node-fight)<br>실패 대답: 칼잡이들이 트릭의 눈치를 살피지만, 트릭은 오히려 칼을 뽑아 듭니다. 「[angry]일러. 골목이야 또 구하면 돼. 근데 그건 못 들고 나가. [whisper]할머니, 미안. 좀 시끄러울 거야.[/whisper][/angry]」 말이 끝나기도 전에 칼이 당신에게 날아듭니다. | 구현 완료 — 엔진 실행 | `20` |
| 2 | (반지를 건넨다) | — | → [given](#node-given) | 구현 완료 — 엔진 실행 | `20` |
| 3 | (무기를 뽑는다) | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `20` |
| 4 | 반지 하나에 칼까지 뽑을 일은 아니잖아. 넣어 둬. | `suggested` | → [backed](#node-backed) | 구현 완료 — 엔진 실행 | `20` |

### node backed

`data/dialogues/lm_trick.json:21` · 화자 거간꾼 트릭

> 트릭이 한 손을 들자 칼잡이들이 칼을 내립니다. 「[stern]끼고 다녀. 대신 낄 때마다 생각해. [slow]누구 한 시간인지.[/slow][/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (골목을 떠난다) | — | 깃발 켬: [`lm_heist_kept`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_kept) / 경험치 +60(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `21` |

### node fight

`data/dialogues/lm_trick.json:22` · 화자 거간꾼 트릭 · **대화 끝**

> 트릭이 칼을 뽑아 듭니다. 「[angry]그건 못 들고 나가. [whisper]할머니, 미안. 좀 시끄러울 거야.[/whisper][/angry]」 말이 끝나기도 전에 칼이 당신에게 날아듭니다.

도착 효과: 깃발 켬: [`lm_heist_kept`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_kept) / **전투 시작/적대**: 거간꾼 트릭와 그 세력

### node kept

`data/dialogues/lm_trick.json:23` · 화자 거간꾼 트릭

> 트릭은 당신 손에 끼워진 반지를 보더니 고개를 돌려 버립니다. 「[fade]…잘 맞네.[/fade]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `23` |

### node bye

`data/dialogues/lm_trick.json:24` · 화자 거간꾼 트릭 · **대화 끝**

> 트릭은 다시 손가락 위로 동전을 굴리기 시작합니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [fight](#node-fight) ⚔ | ring「안 줄래요. 내가 가질 거예요.」 → keep「조합이 이 골목을 알면 곤란할 텐데. 칼 내려.」(실패) | 깃발 켬: [`lm_heist_kept`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_kept)<br>**전투 시작/적대**: 거간꾼 트릭와 그 세력 |
| [bye](#node-bye) | again「다녀올게요.」 | 변화 없음 |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 티스 마르로우 | `lm_heist_returned` | 도둑이 거짓말 못 하는 순간이 딱 하나 있어. 방금 그거. | `data/dialogues/lm_trick.json:9` |
| 브루나 오스케 | `lm_heist_returned` | 벽돌 무덤이네요. …저는 저것보다 못한 것도 봤어요. | `data/dialogues/lm_trick.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lm_heist_known`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_known) | 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건<br>퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 시작<br>퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 ways |
| [`lm_roof_known`](../10_World_State_and_Flags/flags_klmn.md#lm_roof_known) | [하루장터](../02_World_and_Maps/lent_market.md) 맵 변화 `lm_roof_known` — 맵 변화: mark |
| [`lm_heist_returned`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_returned) | 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)(`trick`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 returned (완료)<br>사건 장부 `d_lm_heist_returned` — 사건 장부 |
| [`lm_heist_gift`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_gift) | 동료끼리의 말 `banter_trick_vials` — 동료끼리의 말 |
| [`lm_heist_kept`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_kept) | 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 kept (완료)<br>사건 장부 `d_lm_heist_kept` — 사건 장부 |

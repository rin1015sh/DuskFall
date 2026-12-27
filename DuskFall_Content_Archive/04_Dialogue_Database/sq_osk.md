# sq_osk — 별 줍는 노인

| 항목 | 내용 |
|---|---|
| 화자 | 별 줍는 노인 / The Old Star Picker |
| 인물 | [별 줍는 노인](../03_NPC_Database/starwreck__osk.md) |
| 상태 | **구현 완료** |
| 맵 | [별배 무덤](../02_World_and_Maps/starwreck.md) |
| 태도 | indifferent |
| 규모 | 노드 17 · 선택지 17(조건 3, 판정 2) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 17/17 실행, 줄거리 시뮬레이션이 노드 8/17 방문 |
| 원본 | `data/dialogues/sq_osk.json` |
| 기획 메모(원본 note_ko) | 작은 퀘스트 '별 줍는 사람' — 배를 지은 조선공 오스크. 별쇠 못(star_rivet) 다섯. 넷은 부러졌고 하나는 빠졌다. 그 하나가 자기가 박은 못이다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [별배 무덤](../02_World_and_Maps/starwreck.md)의 [별 줍는 노인](../03_NPC_Database/starwreck__osk.md)에게 말 걸기(칸 28,40) | 조건 없음(항상) | `data/maps/starwreck.json:18` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `st_done` 그리고 `st_kept` 그리고 [소지품: star_rivet*5] | [after_kept](#node-after_kept) | `data/dialogues/sq_osk.json:5` |
| 2 | `st_done` 그리고 `st_kept` | [after_kept](#node-after_kept) | `data/dialogues/sq_osk.json:5` |
| 3 | `st_done` | [after](#node-after) | `data/dialogues/sq_osk.json:5` |
| 4 | `st_asked` | [wait](#node-wait) | `data/dialogues/sq_osk.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_osk.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" st_done  그리고  st_kept  그리고  소지품: star_r…"| n15
  S -->|" st_done  그리고  st_kept "| n15
  S -->|" st_done "| n14
  S -->|" st_asked "| n5
  n0["greet<br/>노인이 무릎을 꿇고 모래를 체로 치고 있…"]
  n1["glass<br/>「유리는 마디 거야. 나는 쇠를 찾아.」…"]
  n2["what<br/>「못. 별쇠 못 다섯 개. 저 배 옆구리…"]
  n3["whyfor<br/>「못이 부러졌으면 하늘이 부순 거고, 빠…"]
  n4(["ask<br/>「밤에 보면 푸르스름해. 배가 끌려간 자…<br/>⚑st_asked"])
  class n4 fin
  n5["wait<br/>「찾았나?」 체를 내려놓는 손이 조심스럽…"]
  n6(["price<br/>「그렇지. 하나에 예순은 받아.」 노인은…"])
  class n6 fin
  n7(["notyet<br/>「급할 것 없어. 여기서는 시간이 떨어지…"])
  class n7 fin
  n8["count<br/>못 다섯 개를 손바닥에 늘어놓습니다. 넷…"]
  n9(["truth<br/>노인이 그 하나를 집어 들고 엄지로 오래…<br/>－star_rivet<br/>⚑st_done<br/>⚑st_truth<br/>＋smokepowder_arrow<br/>＋elixir_of_cloud_giant_strength"])
  class n9 fin
  n10(["proof<br/>당신은 못을 순서대로 늘어놓습니다. 부러…<br/>－star_rivet<br/>⚑st_done<br/>⚑st_proof<br/>＋smokepowder_arrow<br/>＋elixir_of_cloud_giant_strength"])
  class n10 fin
  n11(["lie<br/>노인이 길게 숨을 내쉽니다. 「하늘이 그…<br/>－star_rivet<br/>⚑st_done<br/>⚑st_lie<br/>＋smokepowder_arrow<br/>＋elixir_of_cloud_giant_strength"])
  class n11 fin
  n12["lie_no<br/>「젊은이.」 노인이 손을 내밉니다. 「눈…"]
  n13(["keep<br/>「그래. 쇠는 줍는 사람 거지.」 노인은…<br/>⚑st_done<br/>⚑st_kept"])
  class n13 fin
  n14(["after<br/>노인이 벼랑 끝에 앉아 다리를 흔들고 있…"])
  class n14 fin
  n15["after_kept<br/>노인은 여전히 모래를 치고 있습니다. 체…"]
  n16(["leave<br/>체에서 모래가 떨어지는 소리가 사르르 이…"])
  class n16 fin
  n0 -->|"1. 뭘 찾으세요?"| n2
  n0 -->|"2. 유리는 저쪽에 더 많던데요."| n1
  n0 -->|"3. (방해하지 않는다)"| n16
  n1 -->|"1. 무슨 쇠요?"| n2
  n2 -->|"1. 못을 찾아서 뭘 하시려고요?"| n3
  n2 -->|"2. 찾으면 가져올게요."| n4
  n3 -->|"1. 찾으면 가져올게요."| n4
  n5 -->|"🔒1. 다섯 개 다 찾았어요."| n8
  n5 -->|"2. 아직이에요."| n7
  n5 -->|"🔒3. 이거, 값이 꽤 나가던데요."| n6
  n8 -->|"1. 넷은 부러졌어요. 하나는… 빠졌고…"| n9
  n8 -->|"2. 성공: 다섯 다 부러졌어요. 하늘이 그런…  기만 매력 DC 12 "| n11
  n8 -.->|"2. 실패: 다섯 다 부러졌어요. 하늘이 그런…"| n12
  n8 -->|"3. 성공: 하나가 빠졌어요. 하지만 넷이 먼…  조사 지능 DC 13 "| n10
  n8 -.->|"3. 실패: 하나가 빠졌어요. 하지만 넷이 먼…"| n9
  n8 -->|"4. (못을 도로 쥔다) 이건 내가 가…"| n13
  n12 -->|"1. (못을 건넨다)"| n9
  n15 -->|"🔒1. …이거, 가져가세요."| n8
  n15 -->|"2. (지나간다)"| n16
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_osk.json:10` · 화자 별 줍는 노인

> 노인이 무릎을 꿇고 모래를 체로 치고 있습니다. 체에 남은 것을 하나씩 햇빛에 비춰 보고 버립니다. 「[tired]아니고. 이것도 아니고.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 뭘 찾으세요? | — | → [what](#node-what) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 유리는 저쪽에 더 많던데요. | — | → [glass](#node-glass) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (방해하지 않는다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node glass

`data/dialogues/sq_osk.json:11` · 화자 별 줍는 노인

> 「유리는 마디 거야. 나는 쇠를 찾아.」 체를 든 손의 마디가 굵습니다. 평생 망치를 쥔 손입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 무슨 쇠요? | — | → [what](#node-what) | 구현 완료 — 엔진 실행 | `11` |

### node what

`data/dialogues/sq_osk.json:12` · 화자 별 줍는 노인

> 「못. [b]별쇠 못 다섯 개.[/b] 저 배 옆구리를 잡고 있던 거야.」 그가 갈라진 선체를 턱으로 가리킵니다. 「내가 지은 배거든. 서른네 명이 탔고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 못을 찾아서 뭘 하시려고요? | — | → [whyfor](#node-whyfor) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 2 | 찾으면 가져올게요. | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `12` |

### node whyfor

`data/dialogues/sq_osk.json:13` · 화자 별 줍는 노인

> 「못이 [b]부러졌으면[/b] 하늘이 부순 거고, [b]빠졌으면[/b] 내가 잘못 박은 거야.」 체가 다시 흔들립니다. 「그거 하나만 알면 돼. [slow]어느 쪽이든 알면 자겠어.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 찾으면 가져올게요. | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |

### node ask

`data/dialogues/sq_osk.json:14` · 화자 별 줍는 노인 · **대화 끝**

> 「밤에 보면 푸르스름해. 배가 끌려간 자국을 따라가 봐.」

도착 효과: 깃발 켬: [`st_asked`](../10_World_State_and_Flags/flags_stuv.md#st_asked)

### node wait

`data/dialogues/sq_osk.json:15` · 화자 별 줍는 노인

> 「찾았나?」 체를 내려놓는 손이 조심스럽습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 다섯 개 다 찾았어요. | [소지품: star_rivet*5] | → [count](#node-count) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |
| 2 | 아직이에요. | — | → [notyet](#node-notyet) | 구현 완료 — 엔진 실행 | `15` |
| 3 | 이거, 값이 꽤 나가던데요. | [소지품: star_rivet] | → [price](#node-price) | 구현 완료 — 엔진 실행 | `15` |

### node price

`data/dialogues/sq_osk.json:16` · 화자 별 줍는 노인 · **대화 끝**

> 「그렇지. 하나에 예순은 받아.」 노인은 화를 내지 않습니다. 「팔 거면 팔아. 마디가 살 거야. 다만 팔기 전에 [slow]부러졌는지만 봐 줘.[/slow]」

### node notyet

`data/dialogues/sq_osk.json:17` · 화자 별 줍는 노인 · **대화 끝**

> 「급할 것 없어. 여기서는 시간이 떨어지지 않으니까. 배만 떨어지지.」

### node count

`data/dialogues/sq_osk.json:18` · 화자 별 줍는 노인

> 못 다섯 개를 손바닥에 늘어놓습니다. 넷은 허리가 부러졌습니다. 하나는 멀쩡합니다. 휘지도 않고, 뿌리까지 깨끗합니다. 그냥 빠졌습니다. 노인은 눈이 어두워서 아직 모릅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 넷은 부러졌어요. 하나는… 빠졌고요. | — | → [truth](#node-truth) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `18` |
| 2 | 다섯 다 부러졌어요. 하늘이 그런 거예요. | 🎲 기만(매력) DC 12 | 성공 → [lie](#node-lie)<br>실패 → [lie_no](#node-lie_no) | 구현 완료 — 엔진 실행 | `18` |
| 3 | 하나가 빠졌어요. 하지만 넷이 먼저 부러졌어요. 하나로는 못 버텨요. | 🎲 조사(지능) DC 13 | 성공 → [proof](#node-proof)<br>실패 → [truth](#node-truth) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `18` |
| 4 | (못을 도로 쥔다) 이건 내가 가질게요. | — | → [keep](#node-keep) | 구현 완료 — 엔진 실행 | `18` |

### node truth

`data/dialogues/sq_osk.json:19` · 화자 별 줍는 노인 · **대화 끝**

> 노인이 그 하나를 집어 들고 엄지로 오래 문지릅니다. 「…왼쪽 셋째 줄. 그날 술을 마셨어. 딸이 태어난 날이라서.」 그가 고개를 끄덕입니다. 「[slow]알았으니 됐어.[/slow]」 울지는 않습니다. 다만 체를 접어 넣습니다.

도착 효과: 아이템 잃음: [별쇠 못](../07_Item_and_Equipment_Database/item_material.md#star_rivet) ×5 / 깃발 켬: [`st_done`](../10_World_State_and_Flags/flags_stuv.md#st_done) / 깃발 켬: [`st_truth`](../10_World_State_and_Flags/flags_stuv.md#st_truth) / 경험치 +400(맵별 배율 적용) / 아이템 얻음: [연기 화약 화살](../07_Item_and_Equipment_Database/item_gear.md#smokepowder_arrow) ×3 / 아이템 얻음: [구름 거인 힘의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_cloud_giant_strength) ×1 / {"type": "favor", "who": "torvan", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 2}"}

### node proof

`data/dialogues/sq_osk.json:20` · 화자 별 줍는 노인 · **대화 끝**

> 당신은 못을 순서대로 늘어놓습니다. 부러진 넷의 단면은 녹이 슬었고, 빠진 하나의 구멍 자리는 깨끗합니다. 넷이 먼저였습니다. 노인이 그 순서를 세 번 다시 봅니다. 「[shake]…마지막까지 남아 있던 놈이구나. 이놈이.[/shake]」

도착 효과: 아이템 잃음: [별쇠 못](../07_Item_and_Equipment_Database/item_material.md#star_rivet) ×5 / 깃발 켬: [`st_done`](../10_World_State_and_Flags/flags_stuv.md#st_done) / 깃발 켬: [`st_proof`](../10_World_State_and_Flags/flags_stuv.md#st_proof) / 경험치 +500(맵별 배율 적용) / 아이템 얻음: [연기 화약 화살](../07_Item_and_Equipment_Database/item_gear.md#smokepowder_arrow) ×3 / 아이템 얻음: [구름 거인 힘의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_cloud_giant_strength) ×1 / {"type": "favor", "who": "torvan", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 3}"} / {"type": "favor", "who": "isern", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 3}"}

### node lie

`data/dialogues/sq_osk.json:21` · 화자 별 줍는 노인 · **대화 끝**

> 노인이 길게 숨을 내쉽니다. 「하늘이 그랬군.」 그가 못을 받아 하나씩 주머니에 넣습니다. 멀쩡한 하나에서 손이 멈춥니다. 아주 잠깐입니다. 「…고맙네. 그렇게 말해 줘서.」

도착 효과: 아이템 잃음: [별쇠 못](../07_Item_and_Equipment_Database/item_material.md#star_rivet) ×5 / 깃발 켬: [`st_done`](../10_World_State_and_Flags/flags_stuv.md#st_done) / 깃발 켬: [`st_lie`](../10_World_State_and_Flags/flags_stuv.md#st_lie) / 경험치 +400(맵별 배율 적용) / 아이템 얻음: [연기 화약 화살](../07_Item_and_Equipment_Database/item_gear.md#smokepowder_arrow) ×3 / 아이템 얻음: [구름 거인 힘의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_cloud_giant_strength) ×1 / {"type": "favor", "who": "bruna", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 2}"}

### node lie_no

`data/dialogues/sq_osk.json:22` · 화자 별 줍는 노인

> 「[stern]젊은이.[/stern]」 노인이 손을 내밉니다. 「눈은 어두워도 손은 안 어두워. 줘 봐.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (못을 건넨다) | — | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `22` |

### node keep

`data/dialogues/sq_osk.json:23` · 화자 별 줍는 노인 · **대화 끝**

> 「그래. 쇠는 줍는 사람 거지.」 노인은 다시 체를 집어 듭니다. 이제 무엇을 찾는지는 당신도 모르겠습니다.

도착 효과: 깃발 켬: [`st_done`](../10_World_State_and_Flags/flags_stuv.md#st_done) / 깃발 켬: [`st_kept`](../10_World_State_and_Flags/flags_stuv.md#st_kept)

### node after

`data/dialogues/sq_osk.json:24` · 화자 별 줍는 노인 · **대화 끝**

> 노인이 벼랑 끝에 앉아 다리를 흔들고 있습니다. 체는 보이지 않습니다. 「[smile]어제는 일곱 시간을 잤어.[/smile]」

### node after_kept

`data/dialogues/sq_osk.json:25` · 화자 별 줍는 노인

> 노인은 여전히 모래를 치고 있습니다. 체가 비어 있는데도 흔듭니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …이거, 가져가세요. | [소지품: star_rivet*5] | → [count](#node-count) | 구현 완료 — 엔진 실행 | `25` |
| 2 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `25` |

### node leave

`data/dialogues/sq_osk.json:26` · 화자 별 줍는 노인 · **대화 끝**

> 체에서 모래가 떨어지는 소리가 [whisper]사르르[/whisper] 이어집니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [ask](#node-ask) | greet「뭘 찾으세요?」 → what「찾으면 가져올게요.」 | 깃발 켬: [`st_asked`](../10_World_State_and_Flags/flags_stuv.md#st_asked) |
| [price](#node-price) | wait「이거, 값이 꽤 나가던데요.」 | 변화 없음 |
| [notyet](#node-notyet) | wait「아직이에요.」 | 변화 없음 |
| [truth](#node-truth) | after_kept「…이거, 가져가세요.」 → count「넷은 부러졌어요. 하나는… 빠졌고요.」 | 아이템 잃음: [별쇠 못](../07_Item_and_Equipment_Database/item_material.md#star_rivet) ×5<br>깃발 켬: [`st_done`](../10_World_State_and_Flags/flags_stuv.md#st_done)<br>깃발 켬: [`st_truth`](../10_World_State_and_Flags/flags_stuv.md#st_truth)<br>경험치 +400(맵별 배율 적용)<br>아이템 얻음: [연기 화약 화살](../07_Item_and_Equipment_Database/item_gear.md#smokepowder_arrow) ×3<br>아이템 얻음: [구름 거인 힘의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_cloud_giant_strength) ×1<br>{"type": "favor", "who": "torvan", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 2}"} |
| [proof](#node-proof) | after_kept「…이거, 가져가세요.」 → count「하나가 빠졌어요. 하지만 넷이 먼저 부러졌어요.…」(성공) | 아이템 잃음: [별쇠 못](../07_Item_and_Equipment_Database/item_material.md#star_rivet) ×5<br>깃발 켬: [`st_done`](../10_World_State_and_Flags/flags_stuv.md#st_done)<br>깃발 켬: [`st_proof`](../10_World_State_and_Flags/flags_stuv.md#st_proof)<br>경험치 +500(맵별 배율 적용)<br>아이템 얻음: [연기 화약 화살](../07_Item_and_Equipment_Database/item_gear.md#smokepowder_arrow) ×3<br>아이템 얻음: [구름 거인 힘의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_cloud_giant_strength) ×1<br>{"type": "favor", "who": "torvan", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 3}"}<br>{"type": "favor", "who": "isern", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 3}"} |
| [lie](#node-lie) | after_kept「…이거, 가져가세요.」 → count「다섯 다 부러졌어요. 하늘이 그런 거예요.」(성공) | 아이템 잃음: [별쇠 못](../07_Item_and_Equipment_Database/item_material.md#star_rivet) ×5<br>깃발 켬: [`st_done`](../10_World_State_and_Flags/flags_stuv.md#st_done)<br>깃발 켬: [`st_lie`](../10_World_State_and_Flags/flags_stuv.md#st_lie)<br>경험치 +400(맵별 배율 적용)<br>아이템 얻음: [연기 화약 화살](../07_Item_and_Equipment_Database/item_gear.md#smokepowder_arrow) ×3<br>아이템 얻음: [구름 거인 힘의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_cloud_giant_strength) ×1<br>{"type": "favor", "who": "bruna", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 2}"} |
| [keep](#node-keep) | after_kept「…이거, 가져가세요.」 → count「(못을 도로 쥔다) 이건 내가 가질게요.」 | 깃발 켬: [`st_done`](../10_World_State_and_Flags/flags_stuv.md#st_done)<br>깃발 켬: [`st_kept`](../10_World_State_and_Flags/flags_stuv.md#st_kept) |
| [after](#node-after) | 바로 | 변화 없음 |
| [leave](#node-leave) | after_kept「(지나간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`st_asked`](../10_World_State_and_Flags/flags_stuv.md#st_asked) | 퀘스트 [별 줍는 사람](../05_Quest_Database/sq_star_picker.md) — 퀘스트 시작<br>퀘스트 [별 줍는 사람](../05_Quest_Database/sq_star_picker.md) — 퀘스트 단계 ask |
| [`st_done`](../10_World_State_and_Flags/flags_stuv.md#st_done) | 퀘스트 [별 줍는 사람](../05_Quest_Database/sq_star_picker.md) — 퀘스트 단계 done (완료) |
| [`st_truth`](../10_World_State_and_Flags/flags_stuv.md#st_truth) | ⚠ 쓰는 곳 없음 |
| [`st_proof`](../10_World_State_and_Flags/flags_stuv.md#st_proof) | ⚠ 쓰는 곳 없음 |
| [`st_lie`](../10_World_State_and_Flags/flags_stuv.md#st_lie) | ⚠ 쓰는 곳 없음 |
| [`st_kept`](../10_World_State_and_Flags/flags_stuv.md#st_kept) | 이 대화 안에서만 쓰임 |

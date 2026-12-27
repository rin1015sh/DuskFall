# gd_teo — 테오

| 항목 | 내용 |
|---|---|
| 화자 | 테오 / Teo |
| 인물 | [테오](../03_NPC_Database/calledan__gd_teo.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 3(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/5 방문 |
| 원본 | `data/dialogues/gd_teo.json` |
| 기획 메모(원본 note_ko) | 문을 닫은 날에 먼저 나간 사람 — 토르방의 동료 병사. 다음에 나가겠다던 사람 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테오](../03_NPC_Database/calledan__gd_teo.md)에게 말 걸기(칸 36,126) | `gd_out_teo` | `data/maps/calledan.json:3863` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `gd_teo_gift` | [again](#node-again) | `data/dialogues/gd_teo.json:13` |
| 2 | [동행: torvan] | [torvan](#node-torvan) | `data/dialogues/gd_teo.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gd_teo.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" gd_teo_gift "| n4
  S -->|" 동행: torvan "| n2
  n0["greet<br/>수염이 센 남자가 빈 허리춤을 더듬다가 …"]
  n1(["grudge<br/>「그 자리에 애 하나쯤 더 넣을 수 있었…"])
  class n1 fin
  n2["torvan<br/>테오: 「하르크.」 토르방: 「테오.」 …"]
  n3(["torvan2<br/>테오가 숨이 넘어가게 웃습니다. 그러고는…<br/>＋potion_of_greater_healing<br/>⚑gd_teo_gift"])
  class n3 fin
  n4(["again<br/>테오와 토르방이 고개만 끄덕입니다. 테오…"])
  class n4 fin
  n0 -->|"1. 걷어찬 사람을 원망해요?"| n1
  n2 -->|"1. (둘이 얘기하게 둔다)"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gd_teo.json:27` · 화자 테오

> 수염이 센 남자가 빈 허리춤을 더듬다가 맙니다. 「일곱째 관문 근무였소. 난 다음에 나간다고 했지. 그 말을 네 번 했고, 다섯 번째에 걷어차였소.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 걷어찬 사람을 원망해요? | — | → [grudge](#node-grudge) | 구현 완료 — 엔진 실행 | `34` |
| 2 | (인사한다) | — | — | 구현 완료 — 엔진 실행 | `41` |

### node grudge

`data/dialogues/gd_teo.json:49` · 화자 테오 · **대화 끝**

> 「그 자리에 애 하나쯤 더 넣을 수 있었소.」 남자가 입가를 문지릅니다. 「그 생각을 안 하는 날도 있소. 어제가 그랬지.」

### node torvan

`data/dialogues/gd_teo.json:57` · 화자 테오

> 테오: 「하르크.」 토르방: 「테오.」 두 사람은 거기까지 말하고 한동안 서 있습니다. 테오: 「내 창은 어쨌냐.」 토르방: 「팔았다. 밥 사 먹었다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (둘이 얘기하게 둔다) | — | → [torvan2](#node-torvan2) | 구현 완료 — 엔진 실행 | `64` |

### node torvan2

`data/dialogues/gd_teo.json:73` · 화자 테오 · **대화 끝**

> 테오가 숨이 넘어가게 웃습니다. 그러고는 품에서 병 하나를 꺼내 당신에게 던집니다. 테오: 「저놈 옆에 있으면 필요할 거요. 저놈은 자기 차례를 안 챙겨.」

도착 효과: 아이템 얻음: [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1 / 깃발 켬: [`gd_teo_gift`](../10_World_State_and_Flags/flags_ghij.md#gd_teo_gift)

### node again

`data/dialogues/gd_teo.json:91` · 화자 테오 · **대화 끝**

> 테오와 토르방이 고개만 끄덕입니다. 테오: 「창값은 달아 둔다.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [grudge](#node-grudge) | greet「걷어찬 사람을 원망해요?」 | 변화 없음 |
| [torvan2](#node-torvan2) | torvan「(둘이 얘기하게 둔다)」 | 아이템 얻음: [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>깃발 켬: [`gd_teo_gift`](../10_World_State_and_Flags/flags_ghij.md#gd_teo_gift) |
| [again](#node-again) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`gd_teo_gift`](../10_World_State_and_Flags/flags_ghij.md#gd_teo_gift) | 이 대화 안에서만 쓰임 |

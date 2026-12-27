# sq_cat_mittens — 반장갑

| 항목 | 내용 |
|---|---|
| 화자 | 반장갑 / Mittens |
| 인물 | [반장갑](../03_NPC_Database/lent_market__cat_mittens.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 9 · 선택지 6(조건 2, 판정 1) · 끝 7 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 3/9 방문 |
| 원본 | `data/dialogues/sq_cat_mittens.json` |
| 기획 메모(원본 note_ko) | 고양이 회의 — 여섯 마리 가운데 하나. 짐승의 말·쓰다듬기·물고기. ct_mittens |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [반장갑](../03_NPC_Database/lent_market__cat_mittens.md)에게 말 걸기(칸 10,38) | 꺼짐(`ct_cruel`) | `data/maps/lent_market.json:82` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `ct_paid` | [home](#node-home) | `data/dialogues/sq_cat_mittens.json:5` |
| 2 | `ct_mittens` | [known](#node-known) | `data/dialogues/sq_cat_mittens.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_cat_mittens.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" ct_paid "| n7
  S -->|" ct_mittens "| n6
  n0["greet<br/>발끝만 흰 고양이가 여인숙 담 밑에서 하…"]
  n1["talk<br/>「나흘 못 잤다. 고양이가 나흘 못 자면…<br/>⚑ct_mittens"]
  n2(["boss<br/>「후추한테 물어라. 지붕 위. 후추가 대…<br/>⚑ct_roof"])
  class n2 fin
  n3(["fish<br/>물고기가 사라지는 데에는 눈 한 번 깜빡…<br/>－fish<br/>⚑ct_mittens<br/>⚑ct_roof"])
  class n3 fin
  n4(["pet<br/>한참을 기다리자 고양이가 먼저 이마를 손…<br/>⚑ct_mittens"])
  class n4 fin
  n5(["no<br/>고양이가 당신의 손을 봅니다. 그리고 당…"])
  class n5 fin
  n6(["known<br/>고양이가 당신을 알아보고 꼬리 끝을 한 …"])
  class n6 fin
  n7(["home<br/>고양이가 배를 드러내고 깊이 잠들어 있습…"])
  class n7 fin
  n8(["leave<br/>고양이는 당신이 가는 것도 지켜봅니다. …"])
  class n8 fin
  n0 -->|"🔒1. 왜 집에 안 가?"| n1
  n0 -->|"🔒2. (물고기를 하나 내민다)"| n3
  n0 -->|"3. 성공: (손등을 내밀고 기다린다)  동물 조련 지혜 DC 11 "| n4
  n0 -.->|"3. 실패: (손등을 내밀고 기다린다)"| n5
  n0 -->|"4. (지나간다)"| n8
  n1 -->|"1. 누가 그랬는데?"| n2
  n1 -->|"2. (턱 밑을 긁어 준다)"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_cat_mittens.json:10` · 화자 반장갑

> 발끝만 흰 고양이가 여인숙 담 밑에서 하품을 합니다. 하품이 끝나지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 집에 안 가? | ([주문 보유: speak_with_animals] 또는 `animals`) | → [talk](#node-talk) | 구현 완료 — 엔진 실행 | `10` |
| 2 | (물고기를 하나 내민다) | [소지품: fish] | → [fish](#node-fish) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (손등을 내밀고 기다린다) | 🎲 동물 조련(지혜) DC 11 | 성공 → [pet](#node-pet)<br>실패 → [no](#node-no) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 4 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node talk

`data/dialogues/sq_cat_mittens.json:11` · 화자 반장갑

> 「나흘 못 잤다. 고양이가 나흘 못 자면 세상이 끝난 것이다.」

도착 효과: 깃발 켬: [`ct_mittens`](../10_World_State_and_Flags/flags_abc.md#ct_mittens)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 누가 그랬는데? | — | → [boss](#node-boss) | 구현 완료 — 엔진 실행 | `11` |
| 2 | (턱 밑을 긁어 준다) | — | → [pet](#node-pet) | 구현 완료 — 엔진 실행 | `11` |

### node boss

`data/dialogues/sq_cat_mittens.json:12` · 화자 반장갑 · **대화 끝**

> 「후추한테 물어라. 지붕 위. 후추가 대장이다.」

도착 효과: 깃발 켬: [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof)

### node fish

`data/dialogues/sq_cat_mittens.json:13` · 화자 반장갑 · **대화 끝**

> 물고기가 사라지는 데에는 눈 한 번 깜빡할 시간이면 충분합니다. 고양이가 당신의 신발에 뺨을 한 번 문지르고, 지붕 쪽을 봅니다.

도착 효과: 아이템 잃음: [물고기](../07_Item_and_Equipment_Database/item_food.md#fish) ×1 / 깃발 켬: [`ct_mittens`](../10_World_State_and_Flags/flags_abc.md#ct_mittens) / 깃발 켬: [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof)

### node pet

`data/dialogues/sq_cat_mittens.json:14` · 화자 반장갑 · **대화 끝**

> 한참을 기다리자 고양이가 먼저 이마를 손등에 댑니다. 고르릉 소리는 나는데 눈은 감지 않습니다. 못 감는 것 같기도 합니다.

도착 효과: 깃발 켬: [`ct_mittens`](../10_World_State_and_Flags/flags_abc.md#ct_mittens)

### node no

`data/dialogues/sq_cat_mittens.json:15` · 화자 반장갑 · **대화 끝**

> 고양이가 당신의 손을 봅니다. 그리고 당신을 봅니다. 그리고 다른 데를 봅니다.

### node known

`data/dialogues/sq_cat_mittens.json:16` · 화자 반장갑 · **대화 끝**

> 고양이가 당신을 알아보고 꼬리 끝을 한 번 까딱합니다. 이 정도면 대단한 환영입니다.

### node home

`data/dialogues/sq_cat_mittens.json:17` · 화자 반장갑 · **대화 끝**

> 고양이가 배를 드러내고 깊이 잠들어 있습니다. 건드리면 안 될 것 같습니다.

### node leave

`data/dialogues/sq_cat_mittens.json:18` · 화자 반장갑 · **대화 끝**

> 고양이는 당신이 가는 것도 지켜봅니다. 아주 피곤한 눈으로요.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [boss](#node-boss) | greet「왜 집에 안 가?」 → talk「누가 그랬는데?」 | 깃발 켬: [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof) |
| [fish](#node-fish) | greet「(물고기를 하나 내민다)」 | 아이템 잃음: [물고기](../07_Item_and_Equipment_Database/item_food.md#fish) ×1<br>깃발 켬: [`ct_mittens`](../10_World_State_and_Flags/flags_abc.md#ct_mittens)<br>깃발 켬: [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof) |
| [pet](#node-pet) | greet「(손등을 내밀고 기다린다)」(성공) | 깃발 켬: [`ct_mittens`](../10_World_State_and_Flags/flags_abc.md#ct_mittens) |
| [no](#node-no) | greet「(손등을 내밀고 기다린다)」(실패) | 변화 없음 |
| [known](#node-known) | 바로 | 변화 없음 |
| [home](#node-home) | 바로 | 변화 없음 |
| [leave](#node-leave) | greet「(지나간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ct_mittens`](../10_World_State_and_Flags/flags_abc.md#ct_mittens) | 대화 [sq_pepper/greet](../04_Dialogue_Database/sq_pepper.md#node-greet) 선택지 2 — 선택지 조건 |
| [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof) | 퀘스트 [고양이 회의](../05_Quest_Database/sq_cat_council.md) — 퀘스트 단계 roof |

# cw_ogre — 통나무 끄는 오우거

| 항목 | 내용 |
|---|---|
| 화자 | 통나무 끄는 오우거 / The Log-Hauling Ogre |
| 인물 | [통나무 끄는 오우거](../03_NPC_Database/charcoal_wood__cw_ogre.md), [뭉치](../03_NPC_Database/charcoal_wood__cw_ogre_friend.md) |
| 상태 | **구현 완료** |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 태도 | indifferent |
| 규모 | 노드 11 · 선택지 15(조건 3, 판정 5) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 15/15 실행, 줄거리 시뮬레이션이 노드 4/11 방문 |
| 원본 | `data/dialogues/cw_ogre.json` |
| 기획 메모(원본 note_ko) | 숯굽는 숲 통나무 비탈 — 사슬에 묶인 오우거 뭉치. 먹이고 풀어 주면 떠나거나 편이 된다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [통나무 끄는 오우거](../03_NPC_Database/charcoal_wood__cw_ogre.md)에게 말 걸기(칸 44,12) | 꺼짐(`cw_ogre_gone`) 그리고 꺼짐(`cw_ogre_ally`) | `data/maps/charcoal_wood.json:190` |
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [뭉치](../03_NPC_Database/charcoal_wood__cw_ogre_friend.md)에게 말 걸기(칸 34,35) | `cw_ogre_ally` | `data/maps/charcoal_wood.json:201` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `cw_ogre_ally` | [friend](#node-friend) | `data/dialogues/cw_ogre.json:5` |
| 2 | `cw_ogre_fed` | [fed](#node-fed) | `data/dialogues/cw_ogre.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/cw_ogre.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" cw_ogre_ally "| n8
  S -->|" cw_ogre_fed "| n9
  n0["greet<br/>오우거가 통나무를 베고 누워 있습니다. …"]
  n1["eat<br/>꾸러미가 포장째로 사라집니다. 뭉치가 손…<br/>⚑cw_ogre_fed"]
  n2["why<br/>「카락, 밥 준다 했다. 통나무 끌면.」…"]
  n3(["stuck<br/>사슬이 꿈쩍도 하지 않습니다. 뭉치가 안…"])
  class n3 fin
  n4["free<br/>사슬이 떨어집니다. 뭉치가 발목을 돌려 …"]
  n5(["gone<br/>뭉치가 숲으로 걸어갑니다. 나무들이 비켜…<br/>⚑cw_ogre_gone"])
  class n5 fin
  n6(["ally<br/>「밥 있다. 지킨다.」 뭉치가 비탈을 내…<br/>⚑cw_ogre_ally"])
  class n6 fin
  n7(["rage<br/>뭉치의 눈이 천천히 진영 쪽으로 돌아갑니…<br/>⚑cw_ogre_gone<br/>⚑cw_ogre_rampage"])
  class n7 fin
  n8(["friend<br/>뭉치가 솥을 안고 앉아 있습니다. 아이 …"])
  class n8 fin
  n9["fed<br/>「너. 밥.」 뭉치가 사슬을 흔들어 보입…"]
  n10(["bye<br/>뭉치가 다시 통나무를 벱니다. 배에서 천…"])
  class n10 fin
  n0 -->|"🔒1. (보급품 한 꾸러미를 통째로 내민…"| n1
  n0 -->|"2. 성공: (사슬 고리를 비틀어 연다)  운동 근력 DC 15 "| n4
  n0 -.->|"2. 실패: (사슬 고리를 비틀어 연다)"| n3
  n0 -->|"3. 성공: (자물쇠를 딴다)  손재주 민첩 DC 13 "| n4
  n0 -.->|"3. 실패: (자물쇠를 딴다)"| n3
  n0 -->|"4. 성공: 너 여기 왜 묶여 있어?  통찰 지혜 DC 10 "| n2
  n0 -.->|"4. 실패: 너 여기 왜 묶여 있어?"| n10
  n0 -->|"5. (물러난다)"| n10
  n1 -->|"1. (사슬을 가리킨다) 이거 풀어 줄…"| n4
  n1 -->|"2. 잘 있어, 뭉치."| n10
  n2 -->|"🔒1. (보급품 한 꾸러미를 내민다)"| n1
  n2 -->|"2. (물러난다)"| n10
  n4 -->|"1. 가고 싶은 데로 가."| n5
  n4 -->|"🔒2. 저 아래 사람들 좀 지켜 줄래? …"| n6
  n4 -->|"3. 카락이 준 작은 밥, 안 갚아 줄…"| n7
  n9 -->|"1. 성공: (사슬 고리를 비틀어 연다)  운동 근력 DC 13 "| n4
  n9 -.->|"1. 실패: (사슬 고리를 비틀어 연다)"| n3
  n9 -->|"2. 성공: (자물쇠를 딴다)  손재주 민첩 DC 11 "| n4
  n9 -.->|"2. 실패: (자물쇠를 딴다)"| n3
  n9 -->|"3. (물러난다)"| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/cw_ogre.json:10` · 화자 통나무 끄는 오우거

> 오우거가 통나무를 베고 누워 있습니다. 발목의 사슬이 그루터기에 감겨 있습니다. 당신을 보더니 배를 두 번 두드립니다. 「뭉치. 배고프다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (보급품 한 꾸러미를 통째로 내민다) | [소지품: supply_pack] | → [eat](#node-eat)<br>아이템 잃음: [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1 | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | (사슬 고리를 비틀어 연다) | 🎲 운동(근력) DC 15 | 성공 → [free](#node-free)<br>실패 → [stuck](#node-stuck) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (자물쇠를 딴다) | 🎲 손재주(민첩) DC 13 | 성공 → [free](#node-free)<br>실패 → [stuck](#node-stuck) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 너 여기 왜 묶여 있어? | 🎲 통찰(지혜) DC 10 | 성공 → [why](#node-why)<br>실패 → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `10` |
| 5 | (물러난다) | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `10` |

### node eat

`data/dialogues/cw_ogre.json:11` · 화자 통나무 끄는 오우거

> 꾸러미가 포장째로 사라집니다. 뭉치가 손가락을 하나하나 핥고, 당신을 아주 오래 봅니다. 「[smile]너. 밥.[/smile]」 최고의 칭찬인 것 같습니다.

도착 효과: 깃발 켬: [`cw_ogre_fed`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_fed)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (사슬을 가리킨다) 이거 풀어 줄까? | — | → [free](#node-free) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 잘 있어, 뭉치. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `11` |

### node why

`data/dialogues/cw_ogre.json:12` · 화자 통나무 끄는 오우거

> 「카락, 밥 준다 했다. 통나무 끌면.」 손가락을 접습니다. 하나, 둘, 하나. 「밥 줬다. [sad]뭉치 밥 아니고 작은 밥.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (보급품 한 꾸러미를 내민다) | [소지품: supply_pack] | → [eat](#node-eat)<br>아이템 잃음: [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1 | 구현 완료 — 엔진 실행 | `12` |
| 2 | (물러난다) | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `12` |

### node stuck

`data/dialogues/cw_ogre.json:13` · 화자 통나무 끄는 오우거 · **대화 끝**

> 사슬이 꿈쩍도 하지 않습니다. 뭉치가 안됐다는 듯이 당신의 머리를 두드립니다. 무릎이 휘청합니다.

### node free

`data/dialogues/cw_ogre.json:14` · 화자 통나무 끄는 오우거

> 사슬이 떨어집니다. 뭉치가 발목을 돌려 봅니다. 그러고는 일어섭니다. 아주 많이 일어섭니다. 「뭉치 간다?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 가고 싶은 데로 가. | — | → [gone](#node-gone) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 저 아래 사람들 좀 지켜 줄래? 거기 밥 있어. | `cw_ogre_fed` | → [ally](#node-ally) | 구현 완료 — 엔진 실행 | `14` |
| 3 | 카락이 준 작은 밥, 안 갚아 줄 거야? | — | → [rage](#node-rage) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `14` |

### node gone

`data/dialogues/cw_ogre.json:15` · 화자 통나무 끄는 오우거 · **대화 끝**

> 뭉치가 숲으로 걸어갑니다. 나무들이 비켜서는 소리가 한참 들립니다. 묶여 있던 그루터기도 [grin]함께 갔습니다.[/grin]

도착 효과: 깃발 켬: [`cw_ogre_gone`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_gone) / 경험치 +40(맵별 배율 적용)

### node ally

`data/dialogues/cw_ogre.json:16` · 화자 통나무 끄는 오우거 · **대화 끝**

> 「밥 있다. 지킨다.」 뭉치가 비탈을 내려갑니다. 아래에서 벤노의 비명이 들리고, 이어서 [smile]냄비 뚜껑 소리[/smile]가 납니다.

도착 효과: 깃발 켬: [`cw_ogre_ally`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_ally) / 경험치 +40(맵별 배율 적용) / {"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"}

### node rage

`data/dialogues/cw_ogre.json:17` · 화자 통나무 끄는 오우거 · **대화 끝**

> 뭉치의 눈이 천천히 진영 쪽으로 돌아갑니다. 「[angry]작은 밥.[/angry]」 비탈이 울립니다. 울타리 너머에서 고함과 무언가 부러지는 소리가 나고, 뭉치가 통나무 대신 문짝을 끌며 숲으로 사라집니다.

도착 효과: 깃발 켬: [`cw_ogre_gone`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_gone) / 깃발 켬: [`cw_ogre_rampage`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_rampage) / 경험치 +40(맵별 배율 적용)

### node friend

`data/dialogues/cw_ogre.json:18` · 화자 통나무 끄는 오우거 · **대화 끝**

> 뭉치가 솥을 안고 앉아 있습니다. 아이 둘이 무릎에 올라가 있습니다. 「뭉치 지킨다.」 [smile]솥을 말하는 것 같습니다.[/smile]

### node fed

`data/dialogues/cw_ogre.json:19` · 화자 통나무 끄는 오우거

> 「너. 밥.」 뭉치가 사슬을 흔들어 보입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (사슬 고리를 비틀어 연다) | 🎲 운동(근력) DC 13 | 성공 → [free](#node-free)<br>실패 → [stuck](#node-stuck) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (자물쇠를 딴다) | 🎲 손재주(민첩) DC 11 | 성공 → [free](#node-free)<br>실패 → [stuck](#node-stuck) | 구현 완료 — 엔진 실행 | `19` |
| 3 | (물러난다) | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `19` |

### node bye

`data/dialogues/cw_ogre.json:20` · 화자 통나무 끄는 오우거 · **대화 끝**

> 뭉치가 다시 통나무를 벱니다. 배에서 천둥이 칩니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [stuck](#node-stuck) | fed「(사슬 고리를 비틀어 연다)」(실패) | 변화 없음 |
| [gone](#node-gone) | fed「(사슬 고리를 비틀어 연다)」(성공) → free「가고 싶은 데로 가.」 | 깃발 켬: [`cw_ogre_gone`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_gone)<br>경험치 +40(맵별 배율 적용) |
| [ally](#node-ally) | fed「(사슬 고리를 비틀어 연다)」(성공) → free「저 아래 사람들 좀 지켜 줄래? 거기 밥 있어.」 | 깃발 켬: [`cw_ogre_ally`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_ally)<br>경험치 +40(맵별 배율 적용)<br>{"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"} |
| [rage](#node-rage) | fed「(사슬 고리를 비틀어 연다)」(성공) → free「카락이 준 작은 밥, 안 갚아 줄 거야?」 | 깃발 켬: [`cw_ogre_gone`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_gone)<br>깃발 켬: [`cw_ogre_rampage`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_rampage)<br>경험치 +40(맵별 배율 적용) |
| [friend](#node-friend) | 바로 | 변화 없음 |
| [bye](#node-bye) | fed「(물러난다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`cw_ogre_fed`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_fed) | 이 대화 안에서만 쓰임 |
| [`cw_ogre_gone`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_gone) | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [통나무 끄는 오우거](../03_NPC_Database/charcoal_wood__cw_ogre.md)(`cw_ogre`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`cw_ogre_ally`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_ally) | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [통나무 끄는 오우거](../03_NPC_Database/charcoal_wood__cw_ogre.md)(`cw_ogre`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [뭉치](../03_NPC_Database/charcoal_wood__cw_ogre_friend.md)(`cw_ogre_friend`) — 인물·적 등장 조건 |
| [`cw_ogre_rampage`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_rampage) | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [진영을 지키는 병사](../03_NPC_Database/charcoal_wood__cw_guard_b.md)(`cw_guard_b`) — 인물·적 등장 조건(꺼져 있어야 함) |

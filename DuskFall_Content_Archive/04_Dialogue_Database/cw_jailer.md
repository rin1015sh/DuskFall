# cw_jailer — 조는 간수 보름

| 항목 | 내용 |
|---|---|
| 화자 | 조는 간수 보름 / Borm, the Dozing Jailer |
| 인물 | [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md) |
| 상태 | **구현 완료** |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 태도 | indifferent |
| 규모 | 노드 7 · 선택지 5(조건 1, 판정 2) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 2/7 방문 |
| 원본 | `data/dialogues/cw_jailer.json` |
| 기획 메모(원본 note_ko) | 숯굽는 숲 숯광 — 조는 버그베어. 재우거나, 매수하거나, 겁주거나. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md)에게 말 걸기(칸 121,11) | 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_free`) | `data/maps/charcoal_wood.json:179` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `cw_jailer_asleep` | [again](#node-again) | `data/dialogues/cw_jailer.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/cw_jailer.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" cw_jailer_asleep "| n6
  n0["greet<br/>버그베어가 벽에 기대 꾸벅꾸벅 졸고 있습…"]
  n1(["up<br/>「으응… 고마워. 추워, 여기.」 버그베…<br/>⚑cw_jailer_gone<br/>⚑cw_jailer_asleep"])
  class n1 fin
  n2(["sleep<br/>눈이 다시 감깁니다. 코 고는 소리가 동…<br/>⚑cw_jailer_asleep"])
  class n2 fin
  n3(["paid<br/>버그베어가 금화를 깨물어 보고, 아주 큰…<br/>⚑cw_jailer_asleep<br/>⚑cw_jailer_gone"])
  class n3 fin
  n4(["no<br/>두 눈이 다 열립니다. 「…너 털이 없네…<br/>⚔ 전투"])
  class n4 fight
  n5(["back<br/>「교대 아니면 말 걸지 마…」 눈이 다시…"])
  class n5 fin
  n6(["again<br/>버그베어가 목도리를 덮고 자고 있습니다.…"])
  class n6 fin
  n0 -->|"1. 성공: 그래, 교대. 올라가서 자.  기만 매력 DC 12 "| n1
  n0 -.->|"1. 실패: 그래, 교대. 올라가서 자."| n4
  n0 -->|"2. 성공: (자장가처럼 낮게 흥얼거린다)  공연 매력 DC 10 "| n2
  n0 -.->|"2. 실패: (자장가처럼 낮게 흥얼거린다)"| n4
  n0 -->|"3. (금화 열 닢을 쥐여 준다) 아무…"| n3
  n0 -->|"4. (물러난다)"| n5
  n0 -->|"🔒5. (병사의 얼굴로 하품을 한다) 교…"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/cw_jailer.json:10` · 화자 조는 간수 보름

> 버그베어가 벽에 기대 꾸벅꾸벅 졸고 있습니다. 무릎 위에 뜨다 만 목도리가 있습니다. 당신의 발소리에 한쪽 눈이 반쯤 열립니다. 「…교대야?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래, 교대. 올라가서 자. | 🎲 기만(매력) DC 12 | 성공 → [up](#node-up)<br>실패 → [no](#node-no) | 구현 완료 — 줄거리 시뮬레이션(side_fight)* · 엔진 실행 | `10` |
| 2 | (자장가처럼 낮게 흥얼거린다) | 🎲 공연(매력) DC 10 | 성공 → [sleep](#node-sleep)<br>실패 → [no](#node-no) | 구현 완료 — 줄거리 시뮬레이션(side_fight)* · 엔진 실행 | `10` |
| 3 | (금화 열 닢을 쥐여 준다) 아무도 못 본 거야. | 금화 10 필요 | → [paid](#node-paid)<br>금화 -10 | 구현 완료 — 엔진 실행 | `10` |
| 4 | (물러난다) | — | → [back](#node-back) | 구현 완료 — 엔진 실행 | `10` |
| 5 | (병사의 얼굴로 하품을 한다) 교대. 올라가. | `disguised` | → [up](#node-up) | 구현 완료 — 엔진 실행 | `10` |

### node up

`data/dialogues/cw_jailer.json:11` · 화자 조는 간수 보름 · **대화 끝**

> 「[tired]으응… 고마워.[/tired] 추워, 여기.」 버그베어가 목도리를 끌며 뚜껑 쪽으로 올라갑니다. 한 번도 돌아보지 않습니다.

도착 효과: 깃발 켬: [`cw_jailer_gone`](../10_World_State_and_Flags/flags_abc.md#cw_jailer_gone) / 깃발 켬: [`cw_jailer_asleep`](../10_World_State_and_Flags/flags_abc.md#cw_jailer_asleep)

### node sleep

`data/dialogues/cw_jailer.json:12` · 화자 조는 간수 보름 · **대화 끝**

> 눈이 다시 감깁니다. 코 고는 소리가 동굴만큼 깊어집니다.

도착 효과: 깃발 켬: [`cw_jailer_asleep`](../10_World_State_and_Flags/flags_abc.md#cw_jailer_asleep)

### node paid

`data/dialogues/cw_jailer.json:13` · 화자 조는 간수 보름 · **대화 끝**

> 버그베어가 금화를 깨물어 보고, 아주 큰 소리로 말합니다. 「[grin]나 잔다! 엄청 깊이![/grin]」

도착 효과: 깃발 켬: [`cw_jailer_asleep`](../10_World_State_and_Flags/flags_abc.md#cw_jailer_asleep) / 깃발 켬: [`cw_jailer_gone`](../10_World_State_and_Flags/flags_abc.md#cw_jailer_gone)

### node no

`data/dialogues/cw_jailer.json:14` · 화자 조는 간수 보름 · **대화 끝**

> 두 눈이 다 열립니다. 「…너 털이 없네.」 생각하는 데 시간이 조금 걸립니다. 「[shout]침입자다![/shout]」

도착 효과: **전투 시작/적대**: 조는 간수 보름와 그 세력

### node back

`data/dialogues/cw_jailer.json:15` · 화자 조는 간수 보름 · **대화 끝**

> 「교대 아니면 말 걸지 마…」 눈이 다시 스르르 감깁니다.

### node again

`data/dialogues/cw_jailer.json:16` · 화자 조는 간수 보름 · **대화 끝**

> 버그베어가 목도리를 덮고 자고 있습니다. 진짜로 자는지는 알 수 없습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [up](#node-up) | greet「그래, 교대. 올라가서 자.」(성공) | 깃발 켬: [`cw_jailer_gone`](../10_World_State_and_Flags/flags_abc.md#cw_jailer_gone)<br>깃발 켬: [`cw_jailer_asleep`](../10_World_State_and_Flags/flags_abc.md#cw_jailer_asleep) |
| [sleep](#node-sleep) | greet「(자장가처럼 낮게 흥얼거린다)」(성공) | 깃발 켬: [`cw_jailer_asleep`](../10_World_State_and_Flags/flags_abc.md#cw_jailer_asleep) |
| [paid](#node-paid) | greet「(금화 열 닢을 쥐여 준다) 아무도 못 본 거야…」 | 깃발 켬: [`cw_jailer_asleep`](../10_World_State_and_Flags/flags_abc.md#cw_jailer_asleep)<br>깃발 켬: [`cw_jailer_gone`](../10_World_State_and_Flags/flags_abc.md#cw_jailer_gone) |
| [no](#node-no) ⚔ | greet「그래, 교대. 올라가서 자.」(실패) | **전투 시작/적대**: 조는 간수 보름와 그 세력 |
| [back](#node-back) | greet「(물러난다)」 | 변화 없음 |
| [again](#node-again) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`cw_jailer_gone`](../10_World_State_and_Flags/flags_abc.md#cw_jailer_gone) | 대화 [cw_rud/how](../04_Dialogue_Database/cw_rud.md#node-how) 선택지 2 — 선택지 조건 |
| [`cw_jailer_asleep`](../10_World_State_and_Flags/flags_abc.md#cw_jailer_asleep) | 이 대화 안에서만 쓰임 |

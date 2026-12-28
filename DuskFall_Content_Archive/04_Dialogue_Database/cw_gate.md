# cw_gate — 문지기 우그

| 항목 | 내용 |
|---|---|
| 화자 | 문지기 우그 / Ugg the Gatekeeper |
| 인물 | [문지기 우그](../03_NPC_Database/charcoal_wood__cw_gate.md) |
| 상태 | **구현 완료** |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 태도 | indifferent |
| 규모 | 노드 9 · 선택지 7(조건 1, 판정 0) · 끝 7 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 4/9 방문 |
| 원본 | `data/dialogues/cw_gate.json` |
| 기획 메모(원본 note_ko) | 숯굽는 숲 진영 문 — 들여보내는 까닭을 말해야 한다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [문지기 우그](../03_NPC_Database/charcoal_wood__cw_gate.md)에게 말 걸기(칸 19,22) | 꺼짐(`cw_drove`) | `data/maps/charcoal_wood.json:135` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `cw_deal` | [deal](#node-deal) | `data/dialogues/cw_gate.json:5` |
| 2 | `cw_let_in` | [inside](#node-inside) | `data/dialogues/cw_gate.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/cw_gate.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" cw_deal "| n7
  S -->|" cw_let_in "| n6
  n0["greet<br/>말뚝 문 앞에서 버그베어가 앞발을 내밉니…"]
  n1(["buy<br/>「사는 거야? 뺏는 거 말고?」 우그가 …<br/>⚑cw_let_in"])
  class n1 fin
  n2(["winter<br/>우그의 귀가 천천히 내려갑니다. 「…아는…<br/>⚑cw_let_in"])
  class n2 fin
  n3(["pw<br/>우그가 아주 오래 생각합니다. 「맞는 것…<br/>⚑cw_let_in"])
  class n3 fin
  n4["move<br/>「싫어.」 우그가 망치를 듭니다. 「할 …"]
  n5(["war<br/>「적이다! 암호 틀린 적!」<br/>⚔ 전투"])
  class n5 fight
  n6(["inside<br/>「대장은 불 옆에 있어. 웃기지 마. 나…"])
  class n6 fin
  n7(["deal<br/>「이제 암호 있어. '이틀 굽고 하루 쉬…"])
  class n7 fin
  n8(["leave<br/>「응. 가. 나도 가고 싶다.」"])
  class n8 fin
  n0 -->|"1. 숯을 사러 왔어. 대장하고 이야기…"| n1
  n0 -->|"🔒2. 북쪽 겨울 이야기를 하러 왔어."| n2
  n0 -->|"3. 그럼 암호는 '암호'네."| n3
  n0 -->|"4. 비켜."| n4
  n0 -->|"5. (돌아간다)"| n8
  n4 -->|"1. (무기를 뽑는다)"| n5
  n4 -->|"2. …아니."| n8
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/cw_gate.json:10` · 화자 문지기 우그

> 말뚝 문 앞에서 버그베어가 앞발을 내밉니다. 「[stern]멈춰.[/stern] 암호.」 한참 있다가 덧붙입니다. 「…암호가 뭔지는 나도 몰라. 오늘은 아무도 안 알려 줬어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 숯을 사러 왔어. 대장하고 이야기하고 싶은데. | — | → [buy](#node-buy) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 북쪽 겨울 이야기를 하러 왔어. | `cw_mittens` | → [winter](#node-winter) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 그럼 암호는 '암호'네. | — | → [pw](#node-pw) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 비켜. | — | → [move](#node-move) | 구현 완료 — 줄거리 시뮬레이션(side_fight) · 엔진 실행 | `10` |
| 5 | (돌아간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node buy

`data/dialogues/cw_gate.json:11` · 화자 문지기 우그 · **대화 끝**

> 「사는 거야? 뺏는 거 말고?」 우그가 뒤를 보고 외칩니다. 「대장! [shout]손님이래![/shout]」 안에서 짧은 대답이 옵니다. 우그가 옆으로 비킵니다. 「무기는 칼집에. 안 그러면 내가 혼나.」

도착 효과: 깃발 켬: [`cw_let_in`](../10_World_State_and_Flags/flags_abc.md#cw_let_in)

### node winter

`data/dialogues/cw_gate.json:12` · 화자 문지기 우그 · **대화 끝**

> 우그의 귀가 천천히 내려갑니다. 「[slow]…아는구나.[/slow] 들어가. 대장은 불 옆에 있어.」

도착 효과: 깃발 켬: [`cw_let_in`](../10_World_State_and_Flags/flags_abc.md#cw_let_in)

### node pw

`data/dialogues/cw_gate.json:13` · 화자 문지기 우그 · **대화 끝**

> 우그가 아주 오래 생각합니다. 「[surprise]맞는 것 같은데.[/surprise]」 문이 열립니다.

도착 효과: 깃발 켬: [`cw_let_in`](../10_World_State_and_Flags/flags_abc.md#cw_let_in)

### node move

`data/dialogues/cw_gate.json:14` · 화자 문지기 우그

> 「싫어.」 우그가 망치를 듭니다. 「할 거야? 진짜로?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (무기를 뽑는다) | — | → [war](#node-war) | 구현 완료 — 줄거리 시뮬레이션(side_fight) · 엔진 실행 | `14` |
| 2 | …아니. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `14` |

### node war

`data/dialogues/cw_gate.json:15` · 화자 문지기 우그 · **대화 끝**

> 「[shout]적이다! 암호 틀린 적![/shout]」

도착 효과: **전투 시작/적대**: 문지기 우그와 그 세력

### node inside

`data/dialogues/cw_gate.json:16` · 화자 문지기 우그 · **대화 끝**

> 「대장은 불 옆에 있어. 웃기지 마. 나도 해 봤는데 안 웃어.」

### node deal

`data/dialogues/cw_gate.json:17` · 화자 문지기 우그 · **대화 끝**

> 「[grin]이제 암호 있어. '이틀 굽고 하루 쉬고.'[/grin] 외우기 쉽지.」

### node leave

`data/dialogues/cw_gate.json:18` · 화자 문지기 우그 · **대화 끝**

> 「응. 가. [tired]나도 가고 싶다.[/tired]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [buy](#node-buy) | greet「숯을 사러 왔어. 대장하고 이야기하고 싶은데.」 | 깃발 켬: [`cw_let_in`](../10_World_State_and_Flags/flags_abc.md#cw_let_in) |
| [winter](#node-winter) | greet「북쪽 겨울 이야기를 하러 왔어.」 | 깃발 켬: [`cw_let_in`](../10_World_State_and_Flags/flags_abc.md#cw_let_in) |
| [pw](#node-pw) | greet「그럼 암호는 '암호'네.」 | 깃발 켬: [`cw_let_in`](../10_World_State_and_Flags/flags_abc.md#cw_let_in) |
| [war](#node-war) ⚔ | greet「비켜.」 → move「(무기를 뽑는다)」 | **전투 시작/적대**: 문지기 우그와 그 세력 |
| [inside](#node-inside) | 바로 | 변화 없음 |
| [deal](#node-deal) | 바로 | 변화 없음 |
| [leave](#node-leave) | greet「(돌아간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`cw_let_in`](../10_World_State_and_Flags/flags_abc.md#cw_let_in) | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 출입 제한 구역 `war_camp` — 출입 허락 조건 |

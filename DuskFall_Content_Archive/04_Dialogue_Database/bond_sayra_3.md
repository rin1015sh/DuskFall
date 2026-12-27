# bond_sayra_3 — 사이라

| 항목 | 내용 |
|---|---|
| 화자 | 사이라 / Sayra |
| 인물 | [사이라 벨](../03_NPC_Database/sayra.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 4(조건 0, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 2/6 방문 |
| 원본 | `data/dialogues/bond_sayra_3.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `sayra` · 우선순위 8 | `bond_sayra_2` 그리고 (`sayra_let_go_revealed` 또는 `sayra_forgiven` 또는 `sayra_exiled` 또는 `sayra_marok_accepts` 또는 `sayra_confessed_player` 또는 `sayra_confessed_torvan`) 그리고 꺼짐(`bond_sayra_3`) | `data/dialogues/bond_sayra_3.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `sayra` · 우선순위 60 | `bond_sayra_2` 그리고 (`sayra_let_go_revealed` 또는 `sayra_forgiven` 또는 `sayra_exiled` 또는 `sayra_marok_accepts` 또는 `sayra_confessed_player` 또는 `sayra_confessed_torvan`) 그리고 꺼짐(`bond_sayra_3`) | `data/dialogues/bond_sayra_3.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | [love: sayra] | [love](#node-love) | `data/dialogues/bond_sayra_3.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_sayra_3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" love: sayra "| n3
  n0["greet<br/>사이라가 장갑을 벗어 불가에 널어 두었습…"]
  n1(["pal<br/>「…손을 어떻게 나눠 들어.」 사이라가 …<br/>⚑bond_sayra_3"])
  class n1 fin
  n2(["off<br/>장갑은 진작에 말랐습니다. 둘 다 그 이…<br/>⚑bond_sayra_3"])
  class n2 fin
  n3["love<br/>사이라가 짐을 꾸려 놓았습니다. 떠나지는…"]
  n4(["good<br/>사이라가 그 말을 입속으로 되풀이합니다.…<br/>⚑bond_sayra_3<br/>⚑true_sayra"])
  class n4 fin
  n5(["over<br/>「…응. 맞아. 맞는 말이야.」 사이라가…<br/>⚑bond_sayra_3<br/>⚑ended_sayra"])
  class n5 fin
  n0 -->|"1. 무거우면 한쪽은 내가 들게요."| n1
  n0 -->|"2. (장갑이 마를 때까지 같이 기다린…"| n2
  n3 -->|"1. 그럼 내가 안 놓을게요. 둘 중 …"| n4
  n3 -->|"2. 당신은 먼저 자기 손부터 잡아야 …"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_sayra_3.json:12` · 화자 사이라

> 사이라가 장갑을 벗어 불가에 널어 두었습니다. 「말하고 나면, 손이 가벼울 줄 알았는데. [sad]똑같이 무거워. 근데… 이제 왜 무거운지는 알아.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 무거우면 한쪽은 내가 들게요. | — | → [pal](#node-pal) | 구현 완료 — 줄거리 시뮬레이션(x_walk) · 엔진 실행 | `12` |
| 2 | (장갑이 마를 때까지 같이 기다린다) | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node pal

`data/dialogues/bond_sayra_3.json:13` · 화자 사이라 · **대화 끝**

> 「[smile]…손을 어떻게 나눠 들어.[/smile]」 사이라가 핀잔을 주면서 손을 내밉니다. 당신은 받칩니다. 정말로 조금 무겁습니다.

도착 효과: 깃발 켬: [`bond_sayra_3`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_3) / {"type": "favor", "who": "sayra", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 4}"}

### node off

`data/dialogues/bond_sayra_3.json:14` · 화자 사이라 · **대화 끝**

> 장갑은 진작에 말랐습니다. 둘 다 그 이야기를 하지 않습니다.

도착 효과: 깃발 켬: [`bond_sayra_3`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_3)

### node love

`data/dialogues/bond_sayra_3.json:15` · 화자 사이라

> 사이라가 짐을 꾸려 놓았습니다. 떠나지는 않고, 짐 옆에 앉아 있습니다. 「나 같은 거 옆에 있으면… 너도 놓칠지 몰라. 내가. 문이 닫히는데, 틈이 한 사람 치밖에 없으면.」 그가 당신을 못 봅니다. 「[tremble]그때 내가 또 놓으면, 어떡해?[/tremble]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 내가 안 놓을게요. 둘 중 하나만 안 놓으면 돼요. | — | → [good](#node-good) | 구현 완료 — 엔진 실행 | `15` |
| 2 | 당신은 먼저 자기 손부터 잡아야 할 것 같아요. | — | → [over](#node-over) | 구현 완료 — 엔진 실행 | `15` |

### node good

`data/dialogues/bond_sayra_3.json:16` · 화자 사이라 · **대화 끝**

> 사이라가 그 말을 입속으로 되풀이합니다. 둘 중 하나만. 그러더니 짐을 풉니다. 하나씩, 제자리에. 「…그 생각을, 왜 못 했지. [slow]열다섯 해 동안.[/slow]」 마지막으로 꺼낸 것은 장갑입니다. 그는 왼쪽 것을 [smile]당신에게 줍니다.[/smile]

도착 효과: 깃발 켬: [`bond_sayra_3`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_3) / 깃발 켬: [`true_sayra`](../10_World_State_and_Flags/flags_stuv.md#true_sayra) / {"type": "favor", "who": "sayra", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 8}"}

### node over

`data/dialogues/bond_sayra_3.json:17` · 화자 사이라 · **대화 끝**

> 「…응. 맞아. 맞는 말이야.」 사이라가 짐을 어깨에 멥니다. 멀리 가지는 않습니다. 보초 서는 바위까지입니다. 「[sad]그래도 밤엔 볼 거야. 지키기 좋으니까. …그 얘기야.[/sad]」

도착 효과: 깃발 켬: [`bond_sayra_3`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_3) / 깃발 켬: [`ended_sayra`](../10_World_State_and_Flags/flags_def.md#ended_sayra) / {"type": "favor", "who": "sayra", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [pal](#node-pal) | greet「무거우면 한쪽은 내가 들게요.」 | 깃발 켬: [`bond_sayra_3`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_3)<br>{"type": "favor", "who": "sayra", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 4}"} |
| [off](#node-off) | greet「(장갑이 마를 때까지 같이 기다린다)」 | 깃발 켬: [`bond_sayra_3`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_3) |
| [good](#node-good) | love「그럼 내가 안 놓을게요. 둘 중 하나만 안 놓으…」 | 깃발 켬: [`bond_sayra_3`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_3)<br>깃발 켬: [`true_sayra`](../10_World_State_and_Flags/flags_stuv.md#true_sayra)<br>{"type": "favor", "who": "sayra", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 8}"} |
| [over](#node-over) | love「당신은 먼저 자기 손부터 잡아야 할 것 같아요.」 | 깃발 켬: [`bond_sayra_3`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_3)<br>깃발 켬: [`ended_sayra`](../10_World_State_and_Flags/flags_def.md#ended_sayra)<br>{"type": "favor", "who": "sayra", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_sayra_3`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_3) | 이 대화 안에서만 쓰임 |
| [`true_sayra`](../10_World_State_and_Flags/flags_stuv.md#true_sayra) | 에필로그 `love_sayra` — 에필로그 묶음 love_sayra |
| [`ended_sayra`](../10_World_State_and_Flags/flags_def.md#ended_sayra) | 에필로그 `love_sayra` — 에필로그 묶음 love_sayra(꺼져 있어야 함) |

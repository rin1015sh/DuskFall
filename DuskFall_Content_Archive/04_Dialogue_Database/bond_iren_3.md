# bond_iren_3 — 이렌

| 항목 | 내용 |
|---|---|
| 화자 | 이렌 / Iren |
| 인물 | [이렌 콜](../03_NPC_Database/iren.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 4(조건 0, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 2/6 방문 |
| 원본 | `data/dialogues/bond_iren_3.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `iren` · 우선순위 8 | `bond_iren_2` 그리고 (`iren_turned` 또는 `iren_freed_kept` 또는 `iren_faith_kept`) 그리고 꺼짐(`bond_iren_3`) | `data/dialogues/bond_iren_3.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `iren` · 우선순위 60 | `bond_iren_2` 그리고 (`iren_turned` 또는 `iren_freed_kept` 또는 `iren_faith_kept`) 그리고 꺼짐(`bond_iren_3`) | `data/dialogues/bond_iren_3.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | [love: iren] | [love](#node-love) | `data/dialogues/bond_iren_3.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_iren_3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" love: iren "| n3
  n0["greet<br/>이렌이 이름을 외고 있습니다. 쉼터의 첫…"]
  n1(["pal<br/>이마에 점이 있던 사람. 늘 추워하던 사…<br/>⚑bond_iren_3"])
  class n1 fin
  n2(["off<br/>백이십 번째 이름 뒤에서 이렌이 멈춥니다…<br/>⚑bond_iren_3"])
  class n2 fin
  n3["love<br/>이렌이 당신의 손을 잡고 있습니다. 「물…"]
  n4(["good<br/>이렌이 웃습니다. 눈물이 턱까지 내려왔는…<br/>⚑bond_iren_3<br/>⚑true_iren"])
  class n4 fin
  n5(["over<br/>「…그럼요. 대부분은 그래요.」 이렌이 …<br/>⚑bond_iren_3<br/>⚑ended_iren"])
  class n5 fin
  n0 -->|"1. 얼굴을 말해 줘요. 내가 적을게요…"| n1
  n0 -->|"2. (곁에 앉아 이름을 듣는다)"| n2
  n3 -->|"1. 망설일 거예요. 많이. 그러고 나…"| n4
  n3 -->|"2. 나는 끝을 아는 사랑을 할 자신이…"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_iren_3.json:12` · 화자 이렌

> 이렌이 이름을 외고 있습니다. 쉼터의 첫 줄에 있던 사람들입니다. 「제가 데려간 분들이에요. 백이십 명까지 외웠어요. [sad]그 뒤는 얼굴만 나요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 얼굴을 말해 줘요. 내가 적을게요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |
| 2 | (곁에 앉아 이름을 듣는다) | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node pal

`data/dialogues/bond_iren_3.json:13` · 화자 이렌 · **대화 끝**

> 이마에 점이 있던 사람. 늘 추워하던 사람. 농담을 끝까지 못 마친 사람. 당신은 해가 멈춘 하늘 아래에서 종이 석 장을 채웁니다. 이렌이 종이를 두 손으로 받습니다. 「[slow]…무겁네요. 다행이에요.[/slow]」

도착 효과: 깃발 켬: [`bond_iren_3`](../10_World_State_and_Flags/flags_abc.md#bond_iren_3) / {"type": "favor", "who": "iren", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 4}"}

### node off

`data/dialogues/bond_iren_3.json:14` · 화자 이렌 · **대화 끝**

> 백이십 번째 이름 뒤에서 이렌이 멈춥니다. 다음 이름을 잊은 얼굴은 아닙니다.

도착 효과: 깃발 켬: [`bond_iren_3`](../10_World_State_and_Flags/flags_abc.md#bond_iren_3)

### node love

`data/dialogues/bond_iren_3.json:15` · 화자 이렌

> 이렌이 당신의 손을 잡고 있습니다. 「물어볼 게 있어요. 해가 지면 저는 아마 끝나요. 해가 안 지면 저는 살고, 다른 사람들이 멈춰 있고요.」 손에 힘이 들어갑니다. 「[tremble]당신이 저 때문에 망설이는 게 싫어요. 그런데 안 망설이는 것도 싫어요. 저 정말 나쁘죠.[/tremble]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 망설일 거예요. 많이. 그러고 나서 당신 손을 잡고 고를게요. | — | → [good](#node-good) | 구현 완료 — 줄거리 시뮬레이션(dead) · 엔진 실행 | `15` |
| 2 | 나는 끝을 아는 사랑을 할 자신이 없어요. | — | → [over](#node-over) | 구현 완료 — 엔진 실행 | `15` |

### node good

`data/dialogues/bond_iren_3.json:16` · 화자 이렌 · **대화 끝**

> 이렌이 웃습니다. 눈물이 턱까지 내려왔는데도 웃습니다. 「[smile]그거면 돼요. [slow]잡은 손이 있으면 길을 안 잃어요.[/slow][/smile]」 그가 흰 천을 반으로 찢어 한쪽을 당신의 손목에 묶어 줍니다.

도착 효과: 깃발 켬: [`bond_iren_3`](../10_World_State_and_Flags/flags_abc.md#bond_iren_3) / 깃발 켬: [`true_iren`](../10_World_State_and_Flags/flags_stuv.md#true_iren) / {"type": "favor", "who": "iren", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 8}"}

### node over

`data/dialogues/bond_iren_3.json:17` · 화자 이렌 · **대화 끝**

> 「…그럼요. 대부분은 그래요.」 이렌이 먼저 손을 놓습니다. 손을 놓는 법을 아는 사람처럼, 천천히. 「[sad]괜찮아요. 잡았던 건 없어지지 않으니까.[/sad]」

도착 효과: 깃발 켬: [`bond_iren_3`](../10_World_State_and_Flags/flags_abc.md#bond_iren_3) / 깃발 켬: [`ended_iren`](../10_World_State_and_Flags/flags_def.md#ended_iren) / {"type": "favor", "who": "iren", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [pal](#node-pal) | greet「얼굴을 말해 줘요. 내가 적을게요.」 | 깃발 켬: [`bond_iren_3`](../10_World_State_and_Flags/flags_abc.md#bond_iren_3)<br>{"type": "favor", "who": "iren", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 4}"} |
| [off](#node-off) | greet「(곁에 앉아 이름을 듣는다)」 | 깃발 켬: [`bond_iren_3`](../10_World_State_and_Flags/flags_abc.md#bond_iren_3) |
| [good](#node-good) | love「망설일 거예요. 많이. 그러고 나서 당신 손을 …」 | 깃발 켬: [`bond_iren_3`](../10_World_State_and_Flags/flags_abc.md#bond_iren_3)<br>깃발 켬: [`true_iren`](../10_World_State_and_Flags/flags_stuv.md#true_iren)<br>{"type": "favor", "who": "iren", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 8}"} |
| [over](#node-over) | love「나는 끝을 아는 사랑을 할 자신이 없어요.」 | 깃발 켬: [`bond_iren_3`](../10_World_State_and_Flags/flags_abc.md#bond_iren_3)<br>깃발 켬: [`ended_iren`](../10_World_State_and_Flags/flags_def.md#ended_iren)<br>{"type": "favor", "who": "iren", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_iren_3`](../10_World_State_and_Flags/flags_abc.md#bond_iren_3) | 이 대화 안에서만 쓰임 |
| [`true_iren`](../10_World_State_and_Flags/flags_stuv.md#true_iren) | 에필로그 `love_iren` — 에필로그 묶음 love_iren |
| [`ended_iren`](../10_World_State_and_Flags/flags_def.md#ended_iren) | 에필로그 `love_iren` — 에필로그 묶음 love_iren(꺼져 있어야 함) |

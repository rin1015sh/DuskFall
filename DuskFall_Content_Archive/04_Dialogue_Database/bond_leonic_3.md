# bond_leonic_3 — 레오닉

| 항목 | 내용 |
|---|---|
| 화자 | 레오닉 / Leonic |
| 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 4(조건 0, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 2/6 방문 |
| 원본 | `data/dialogues/bond_leonic_3.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `leonic` · 우선순위 8 | `bond_leonic_2` 그리고 (`leonic_pact_broken` 또는 `leonic_pact_renegotiated` 또는 `leonic_paid_with_ally`) 그리고 꺼짐(`bond_leonic_3`) | `data/dialogues/bond_leonic_3.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `leonic` · 우선순위 60 | `bond_leonic_2` 그리고 (`leonic_pact_broken` 또는 `leonic_pact_renegotiated` 또는 `leonic_paid_with_ally`) 그리고 꺼짐(`bond_leonic_3`) | `data/dialogues/bond_leonic_3.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | [love: leonic] | [love](#node-love) | `data/dialogues/bond_leonic_3.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_leonic_3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" love: leonic "| n3
  n0["greet<br/>레오닉이 등불 하나를 켰다 껐다 하고 있…"]
  n1(["pal<br/>등불이 켜진 채로 멈춥니다. 「…조건은 …<br/>⚑bond_leonic_3"])
  class n1 fin
  n2(["off<br/>두 개의 등불이 나란히 켜집니다. 레오닉…<br/>⚑bond_leonic_3"])
  class n2 fin
  n3["love<br/>레오닉이 종이 한 장을 들고 서 있습니다…"]
  n4(["good<br/>레오닉이 종이배를 두 손으로 받습니다. …<br/>⚑bond_leonic_3<br/>⚑true_leonic"])
  class n4 fin
  n5(["over<br/>「…명쾌하십니다.」 레오닉이 백지를 반듯…<br/>⚑bond_leonic_3<br/>⚑ended_leonic"])
  class n5 fin
  n0 -->|"1. 나는 서명 안 받아도 인정해요."| n1
  n0 -->|"2. (등불을 하나 더 켜 준다)"| n2
  n3 -->|"1. (백지를 접어 종이배로 만들어 돌…"| n4
  n3 -->|"2. 잃을 것을 세는 순간, 이미 답이…"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_leonic_3.json:12` · 화자 레오닉

> 레오닉이 등불 하나를 켰다 껐다 하고 있습니다. 「계약에 대해 생각하고 있었습니다. 열두 살에 서명했습니다. 읽지도 않고요. [sad]인정해 준다기에.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 나는 서명 안 받아도 인정해요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |
| 2 | (등불을 하나 더 켜 준다) | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node pal

`data/dialogues/bond_leonic_3.json:13` · 화자 레오닉 · **대화 끝**

> 등불이 켜진 채로 멈춥니다. 「…조건은 없습니까?」 없다고 하자 레오닉이 한참 등불을 봅니다. 「[smile]그런 계약은 처음 봅니다. 허술하군요. 마음에 듭니다.[/smile]」

도착 효과: 깃발 켬: [`bond_leonic_3`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_3) / {"type": "favor", "who": "leonic", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 4}"}

### node off

`data/dialogues/bond_leonic_3.json:14` · 화자 레오닉 · **대화 끝**

> 두 개의 등불이 나란히 켜집니다. 레오닉의 그림자가 둘로 갈라졌다가, 가운데에서 다시 만납니다.

도착 효과: 깃발 켬: [`bond_leonic_3`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_3)

### node love

`data/dialogues/bond_leonic_3.json:15` · 화자 레오닉

> 레오닉이 종이 한 장을 들고 서 있습니다. 손이 떨립니다. 「열두 살 이후로 저는 누구와 무엇을 맺을 때마다 값을 먼저 물었습니다. 당신께도 물어야겠습니다.」 종이는 백지입니다. 「[tremble]저와 함께하시면 잃는 것이 있을 겁니다. 이름이든, 땅이든, 잠이든. 무엇까지 괜찮으십니까?[/tremble]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (백지를 접어 종이배로 만들어 돌려준다) | — | → [good](#node-good) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `15` |
| 2 | 잃을 것을 세는 순간, 이미 답이 나온 것 같아요. | — | → [over](#node-over) | 구현 완료 — 엔진 실행 | `15` |

### node good

`data/dialogues/bond_leonic_3.json:16` · 화자 레오닉 · **대화 끝**

> 레오닉이 종이배를 두 손으로 받습니다. 아주 오래 봅니다. 「[smile]…서명할 자리가 없군요.[/smile]」 그가 배를 모자 속에 넣습니다. 「그럼 매일 여쭙겠습니다. [whisper]오늘도 함께 계시겠습니까, 하고요.[/whisper]」 오늘 대답은 이미 했습니다.

도착 효과: 깃발 켬: [`bond_leonic_3`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_3) / 깃발 켬: [`true_leonic`](../10_World_State_and_Flags/flags_stuv.md#true_leonic) / {"type": "favor", "who": "leonic", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 8}"}

### node over

`data/dialogues/bond_leonic_3.json:17` · 화자 레오닉 · **대화 끝**

> 「…명쾌하십니다.」 레오닉이 백지를 반듯하게 접습니다. 한 번, 두 번, 더 접을 수 없을 때까지. 「[sad]값은 제가 치르겠습니다. 예의상이 아니라, 제 몫이라서요.[/sad]」

도착 효과: 깃발 켬: [`bond_leonic_3`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_3) / 깃발 켬: [`ended_leonic`](../10_World_State_and_Flags/flags_def.md#ended_leonic) / {"type": "favor", "who": "leonic", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [pal](#node-pal) | greet「나는 서명 안 받아도 인정해요.」 | 깃발 켬: [`bond_leonic_3`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_3)<br>{"type": "favor", "who": "leonic", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 4}"} |
| [off](#node-off) | greet「(등불을 하나 더 켜 준다)」 | 깃발 켬: [`bond_leonic_3`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_3) |
| [good](#node-good) | love「(백지를 접어 종이배로 만들어 돌려준다)」 | 깃발 켬: [`bond_leonic_3`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_3)<br>깃발 켬: [`true_leonic`](../10_World_State_and_Flags/flags_stuv.md#true_leonic)<br>{"type": "favor", "who": "leonic", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 8}"} |
| [over](#node-over) | love「잃을 것을 세는 순간, 이미 답이 나온 것 같아…」 | 깃발 켬: [`bond_leonic_3`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_3)<br>깃발 켬: [`ended_leonic`](../10_World_State_and_Flags/flags_def.md#ended_leonic)<br>{"type": "favor", "who": "leonic", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_leonic_3`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_3) | 이 대화 안에서만 쓰임 |
| [`true_leonic`](../10_World_State_and_Flags/flags_stuv.md#true_leonic) | 에필로그 `love_leonic` — 에필로그 묶음 love_leonic |
| [`ended_leonic`](../10_World_State_and_Flags/flags_def.md#ended_leonic) | 에필로그 `love_leonic` — 에필로그 묶음 love_leonic(꺼져 있어야 함) |

# bond_torvan_3 — 토르방

| 항목 | 내용 |
|---|---|
| 화자 | 토르방 / Torvan |
| 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 4(조건 0, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 2/6 방문 |
| 원본 | `data/dialogues/bond_torvan_3.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `torvan` · 우선순위 8 | `bond_torvan_2` 그리고 (`torvan_daughter_woken` 또는 `torvan_daughter_left`) 그리고 꺼짐(`bond_torvan_3`) | `data/dialogues/bond_torvan_3.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `torvan` · 우선순위 60 | `bond_torvan_2` 그리고 (`torvan_daughter_woken` 또는 `torvan_daughter_left`) 그리고 꺼짐(`bond_torvan_3`) | `data/dialogues/bond_torvan_3.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | [love: torvan] | [love](#node-love) | `data/dialogues/bond_torvan_3.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_torvan_3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" love: torvan "| n3
  n0["greet<br/>토르방이 나무 말을 불빛에 비춰 보고 있…"]
  n1(["pal<br/>「…안다. 그래서 너한테 말하는 거다.」…<br/>⚑bond_torvan_3"])
  class n1 fin
  n2(["off<br/>토르방도 고개를 끄덕입니다. 말이 많지 …<br/>⚑bond_torvan_3"])
  class n2 fin
  n3["love<br/>토르방이 나무 말을 무릎에 놓고 있습니다…"]
  n4(["good<br/>토르방이 주머니에서 깎다 만 나무 하나를…<br/>⚑bond_torvan_3<br/>⚑true_torvan"])
  class n4 fin
  n5(["over<br/>「맞는 말이다. 미안할 거 없다.」 토르…<br/>⚑bond_torvan_3<br/>⚑ended_torvan"])
  class n5 fin
  n0 -->|"1. 혼자 시작하지는 않아도 돼요."| n1
  n0 -->|"2. (고개만 끄덕인다)"| n2
  n3 -->|"1. 그럼 내가 당신 있는 데로 갈게요…"| n4
  n3 -->|"2. 나는 누구의 두 번째로는 못 살아…"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_torvan_3.json:12` · 화자 토르방

> 토르방이 나무 말을 불빛에 비춰 보고 있습니다. 「애를 찾으면 끝날 줄 알았다. 다 끝나고 드러누울 줄 알았지.」 그가 말의 등을 엄지로 문지릅니다. 「거기서부터더군.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 혼자 시작하지는 않아도 돼요. | — | → [pal](#node-pal) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `12` |
| 2 | (고개만 끄덕인다) | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node pal

`data/dialogues/bond_torvan_3.json:13` · 화자 토르방 · **대화 끝**

> 「…안다. 그래서 너한테 말하는 거다.」 토르방이 옆에 놓인 그릇의 뚜껑을 엽니다. 당신 것과 그의 것, 두 개입니다. 「[smile]늦게 오는 놈이 하나 더 있으니 낫다.[/smile]」

도착 효과: 깃발 켬: [`bond_torvan_3`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_3) / {"type": "favor", "who": "torvan", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 4}"}

### node off

`data/dialogues/bond_torvan_3.json:14` · 화자 토르방 · **대화 끝**

> 토르방도 고개를 끄덕입니다. 말이 많지 않아서 좋다는 뜻인 것 같습니다.

도착 효과: 깃발 켬: [`bond_torvan_3`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_3)

### node love

`data/dialogues/bond_torvan_3.json:15` · 화자 토르방

> 토르방이 나무 말을 무릎에 놓고 있습니다. 「나한텐 애가 있다. 멈춰 있든 뛰어다니든, 그 애가 먼저다. 네가 어디로 가든 못 따라갈 수도 있다.」 그가 당신을 똑바로 봅니다. 「[drop]그래도 되나.[/drop] 대답은 천천히 해라. 난 기다리는 건 잘한다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 내가 당신 있는 데로 갈게요. 문은 열어 두세요. | — | → [good](#node-good) | 구현 완료 — 엔진 실행 | `15` |
| 2 | 나는 누구의 두 번째로는 못 살아요. 미안해요. | — | → [over](#node-over) | 구현 완료 — 엔진 실행 | `15` |

### node good

`data/dialogues/bond_torvan_3.json:16` · 화자 토르방 · **대화 끝**

> 토르방이 주머니에서 깎다 만 나무 하나를 더 꺼냅니다. 말이 아니라 사람입니다. 「말만 있으면 심심할 것 같아서. 애한테 줄 거다.」 그가 헛기침을 합니다. 「[smile][whisper]…닮게는 못 깎는다. 너인 건 알아라.[/whisper][/smile]」

도착 효과: 깃발 켬: [`bond_torvan_3`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_3) / 깃발 켬: [`true_torvan`](../10_World_State_and_Flags/flags_stuv.md#true_torvan) / {"type": "favor", "who": "torvan", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 8}"}

### node over

`data/dialogues/bond_torvan_3.json:17` · 화자 토르방 · **대화 끝**

> 「맞는 말이다. 미안할 거 없다.」 토르방이 자리에서 일어나다가 멈춥니다. 「[sad]돌아눕는 버릇은… 고치는 데 좀 걸릴 거다.[/sad]」 그는 문 쪽으로 가서 앉습니다.

도착 효과: 깃발 켬: [`bond_torvan_3`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_3) / 깃발 켬: [`ended_torvan`](../10_World_State_and_Flags/flags_def.md#ended_torvan) / {"type": "favor", "who": "torvan", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [pal](#node-pal) | greet「혼자 시작하지는 않아도 돼요.」 | 깃발 켬: [`bond_torvan_3`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_3)<br>{"type": "favor", "who": "torvan", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 4}"} |
| [off](#node-off) | greet「(고개만 끄덕인다)」 | 깃발 켬: [`bond_torvan_3`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_3) |
| [good](#node-good) | love「그럼 내가 당신 있는 데로 갈게요. 문은 열어 …」 | 깃발 켬: [`bond_torvan_3`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_3)<br>깃발 켬: [`true_torvan`](../10_World_State_and_Flags/flags_stuv.md#true_torvan)<br>{"type": "favor", "who": "torvan", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 8}"} |
| [over](#node-over) | love「나는 누구의 두 번째로는 못 살아요. 미안해요.」 | 깃발 켬: [`bond_torvan_3`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_3)<br>깃발 켬: [`ended_torvan`](../10_World_State_and_Flags/flags_def.md#ended_torvan)<br>{"type": "favor", "who": "torvan", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_torvan_3`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_3) | 이 대화 안에서만 쓰임 |
| [`true_torvan`](../10_World_State_and_Flags/flags_stuv.md#true_torvan) | 에필로그 `love_torvan` — 에필로그 묶음 love_torvan |
| [`ended_torvan`](../10_World_State_and_Flags/flags_def.md#ended_torvan) | 에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함) |

# bond_isern_3 — 이세른

| 항목 | 내용 |
|---|---|
| 화자 | 이세른 / Isern |
| 인물 | [이세른 몰라스](../03_NPC_Database/isern.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 4(조건 0, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 4/6 방문 |
| 원본 | `data/dialogues/bond_isern_3.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `isern` · 우선순위 8 | `bond_isern_2` 그리고 (`isern_memory_restored` 또는 `isern_letter_burned`) 그리고 꺼짐(`bond_isern_3`) | `data/dialogues/bond_isern_3.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `isern` · 우선순위 60 | `bond_isern_2` 그리고 (`isern_memory_restored` 또는 `isern_letter_burned`) 그리고 꺼짐(`bond_isern_3`) | `data/dialogues/bond_isern_3.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | [love: isern] | [love](#node-love) | `data/dialogues/bond_isern_3.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_isern_3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" love: isern "| n3
  n0["greet<br/>이세른이 편지 상자를 앞에 두고 앉아 있…"]
  n1(["pal<br/>이세른이 상자 뚜껑을 닫습니다. 「그럼 …<br/>⚑bond_isern_3"])
  class n1 fin
  n2(["off<br/>이세른이 상자의 각도를 조금 고칩니다. …<br/>⚑bond_isern_3"])
  class n2 fin
  n3["love<br/>이세른이 편지 상자를 당신 앞으로 밀어 …"]
  n4(["good<br/>이세른이 웃습니다. 소리를 내서 웃는 것…<br/>⚑bond_isern_3<br/>⚑true_isern"])
  class n4 fin
  n5(["over<br/>이세른이 고개를 끄덕입니다. 여러 번 끄…<br/>⚑bond_isern_3<br/>⚑ended_isern"])
  class n5 fin
  n0 -->|"1. 둘 다일 거예요. 옆에 있어 줄게…"| n1
  n0 -->|"2. (상자를 제자리에 놓아 준다)"| n2
  n3 -->|"1. 그때는 답을 내기 전에 나한테 보…"| n4
  n3 -->|"2. 그 사람 이야기를 먼저 끝내요. …"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_isern_3.json:12` · 화자 이세른

> 이세른이 편지 상자를 앞에 두고 앉아 있습니다. 부치지 못한 편지가 가득합니다. 「마렌에게 쓴 것들이에요. 열다섯 해 치예요. 직접 전하면 화를 낼까요, 웃을까요.」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 이세른이 편지 상자를 앞에 두고 앉아 있습니다. 부치지 못한 편지가 가득합니다. 「마렌한테 쓴 거야. 열다섯 해 치. 직접 주면 화낼까, 웃을까.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 둘 다일 거예요. 옆에 있어 줄게요. | — | → [pal](#node-pal) | 구현 완료 — 줄거리 시뮬레이션(fight, king, leave, seat, talk, x_rite, x_walk) · 엔진 실행 | `12` |
| 2 | (상자를 제자리에 놓아 준다) | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node pal

`data/dialogues/bond_isern_3.json:13` · 화자 이세른 · **대화 끝**

> 이세른이 상자 뚜껑을 닫습니다. 「그럼 한 번은 화를 내고 한 번은 웃는 것으로 예상하겠어요.」 그가 잠깐 뒤에 덧붙입니다. 「고마워요. 이건 예상에 없던 말이에요.」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 이세른이 상자 뚜껑을 닫습니다. 「그럼 한 번 화내고 한 번 웃는 걸로 예상할게.」 그가 잠깐 뒤에 덧붙입니다. 「고마워. 이건 예상에 없던 말이야.」

도착 효과: 깃발 켬: [`bond_isern_3`](../10_World_State_and_Flags/flags_abc.md#bond_isern_3) / {"type": "favor", "who": "isern", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 4}"}

### node off

`data/dialogues/bond_isern_3.json:14` · 화자 이세른 · **대화 끝**

> 이세른이 상자의 각도를 조금 고칩니다. 당신이 놓은 자리에서 손톱만큼 왼쪽입니다.

도착 효과: 깃발 켬: [`bond_isern_3`](../10_World_State_and_Flags/flags_abc.md#bond_isern_3)

### node love

`data/dialogues/bond_isern_3.json:15` · 화자 이세른

> 이세른이 편지 상자를 당신 앞으로 밀어 놓습니다. 「마렌에게 쓴 거예요. 저는 그 사람을 사랑했고, 그 사람을 버리는 계산을 끝까지 했어요. [slow]그걸 할 수 있는 사람이에요, 저는.[/slow] 다음 계산에 당신이 들어 있으면 어떻게 하겠어요?」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 이세른이 편지 상자를 당신 앞으로 밀어 놓습니다. 「마렌한테 쓴 거야. 난 그 사람을 사랑했고, 그 사람을 버리는 계산을 끝까지 했어. [slow]난 그럴 수 있는 사람이야.[/slow] 다음 계산에 당신이 들어 있으면 어떡할래?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그때는 답을 내기 전에 나한테 보여 줘요. 같이 틀리게. | — | → [good](#node-good) | 구현 완료 — 줄거리 시뮬레이션(x_erase) · 엔진 실행 | `15` |
| 2 | 그 사람 이야기를 먼저 끝내요. 나는 여기까지 할게요. | — | → [over](#node-over) | 구현 완료 — 엔진 실행 | `15` |

### node good

`data/dialogues/bond_isern_3.json:16` · 화자 이세른 · **대화 끝**

> 이세른이 웃습니다. 소리를 내서 웃는 것은 처음입니다. 「[smile]그건 수학이 아니에요.[/smile]」 그는 새 종이를 꺼내 첫 줄을 씁니다. 당신의 이름으로 시작하는 편지입니다. 「이건 부칠 거예요. [whisper]매일이요.[/whisper]」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 이세른이 웃습니다. 소리를 내서 웃는 것은 처음입니다. 「[smile]그건 수학이 아니야.[/smile]」 그는 새 종이를 꺼내 첫 줄을 씁니다. 당신의 이름으로 시작하는 편지입니다. 「이건 부칠 거야. [whisper]매일.[/whisper]」

도착 효과: 깃발 켬: [`bond_isern_3`](../10_World_State_and_Flags/flags_abc.md#bond_isern_3) / 깃발 켬: [`true_isern`](../10_World_State_and_Flags/flags_stuv.md#true_isern) / {"type": "favor", "who": "isern", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 8}"}

### node over

`data/dialogues/bond_isern_3.json:17` · 화자 이세른 · **대화 끝**

> 이세른이 고개를 끄덕입니다. 여러 번 끄덕입니다. 「[sad]맞는 답이에요. 맞는 답이라서 고칠 데가 없네요.[/sad]」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 이세른이 고개를 끄덕입니다. 여러 번 끄덕입니다. 「[sad]맞는 답이야. 맞는 답이라서 고칠 데가 없네.[/sad]」

도착 효과: 깃발 켬: [`bond_isern_3`](../10_World_State_and_Flags/flags_abc.md#bond_isern_3) / 깃발 켬: [`ended_isern`](../10_World_State_and_Flags/flags_def.md#ended_isern) / {"type": "favor", "who": "isern", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [pal](#node-pal) | greet「둘 다일 거예요. 옆에 있어 줄게요.」 | 깃발 켬: [`bond_isern_3`](../10_World_State_and_Flags/flags_abc.md#bond_isern_3)<br>{"type": "favor", "who": "isern", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 4}"} |
| [off](#node-off) | greet「(상자를 제자리에 놓아 준다)」 | 깃발 켬: [`bond_isern_3`](../10_World_State_and_Flags/flags_abc.md#bond_isern_3) |
| [good](#node-good) | love「그때는 답을 내기 전에 나한테 보여 줘요. 같이…」 | 깃발 켬: [`bond_isern_3`](../10_World_State_and_Flags/flags_abc.md#bond_isern_3)<br>깃발 켬: [`true_isern`](../10_World_State_and_Flags/flags_stuv.md#true_isern)<br>{"type": "favor", "who": "isern", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 8}"} |
| [over](#node-over) | love「그 사람 이야기를 먼저 끝내요. 나는 여기까지 …」 | 깃발 켬: [`bond_isern_3`](../10_World_State_and_Flags/flags_abc.md#bond_isern_3)<br>깃발 켬: [`ended_isern`](../10_World_State_and_Flags/flags_def.md#ended_isern)<br>{"type": "favor", "who": "isern", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_isern_3`](../10_World_State_and_Flags/flags_abc.md#bond_isern_3) | 이 대화 안에서만 쓰임 |
| [`true_isern`](../10_World_State_and_Flags/flags_stuv.md#true_isern) | 에필로그 `love_isern` — 에필로그 묶음 love_isern |
| [`ended_isern`](../10_World_State_and_Flags/flags_def.md#ended_isern) | 에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함) |

# bond_tis_3 — 티스

| 항목 | 내용 |
|---|---|
| 화자 | 티스 / Tis |
| 인물 | [티스 마르로우](../03_NPC_Database/tis.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 4(조건 0, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 4/6 방문 |
| 원본 | `data/dialogues/bond_tis_3.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `tis` · 우선순위 8 | `bond_tis_2` 그리고 (`tis_own_voice` 또는 `tis_mother_let_go` 또는 `tis_mother_tricked` 또는 `tis_mother_exposed`) 그리고 꺼짐(`bond_tis_3`) | `data/dialogues/bond_tis_3.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `tis` · 우선순위 60 | `bond_tis_2` 그리고 (`tis_own_voice` 또는 `tis_mother_let_go` 또는 `tis_mother_tricked` 또는 `tis_mother_exposed`) 그리고 꺼짐(`bond_tis_3`) | `data/dialogues/bond_tis_3.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | [love: tis] | [love](#node-love) | `data/dialogues/bond_tis_3.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_tis_3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" love: tis "| n3
  n0["greet<br/>티스가 동전을 세우고 있습니다. 세우면 …"]
  n1(["pal<br/>「…맞네. 토르방 숫돌 소리만 해도 셋이…<br/>⚑bond_tis_3"])
  class n1 fin
  n2(["off<br/>동전이 섭니다. 티스는 숨도 쉬지 않고 …<br/>⚑bond_tis_3"])
  class n2 fin
  n3["love<br/>티스가 등을 돌리고 앉아 있습니다. 「나…"]
  n4(["good<br/>한참 조용하다가, 티스가 코를 훌쩍입니다…<br/>⚑bond_tis_3<br/>⚑true_tis"])
  class n4 fin
  n5(["over<br/>「응. 그렇게 말할 것 같았어.」 티스는…<br/>⚑bond_tis_3<br/>⚑ended_tis"])
  class n5 fin
  n0 -->|"1. 시끄러운 친구들은 여기 많아요."| n1
  n0 -->|"2. (동전을 대신 세워 준다)"| n2
  n3 -->|"1. 당신은 화나면 코를 훌쩍여요. 그…"| n4
  n3 -->|"2. …나도 모르겠어요. 모르는 채로는…"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_tis_3.json:12` · 화자 티스

> 티스가 동전을 세우고 있습니다. 세우면 넘어지고, 또 세웁니다. 「엄마 일 말이야. 끝나면 후련할 줄 알았는데. [sad]조용해. 8년 동안 내 안에서 떠들던 사람이 나갔잖아.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 시끄러운 친구들은 여기 많아요. | — | → [pal](#node-pal) | 구현 완료 — 줄거리 시뮬레이션(talk) · 엔진 실행 | `12` |
| 2 | (동전을 대신 세워 준다) | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node pal

`data/dialogues/bond_tis_3.json:13` · 화자 티스 · **대화 끝**

> 「[smile]…맞네. 토르방 숫돌 소리만 해도 셋이야.[/smile]」 티스가 동전을 툭 쳐서 당신 쪽으로 굴립니다. 「그거 너 가져. 넘어지는 동전도 한 닢은 한 닢이잖아.」

도착 효과: 깃발 켬: [`bond_tis_3`](../10_World_State_and_Flags/flags_abc.md#bond_tis_3) / {"type": "favor", "who": "tis", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 4}"}

### node off

`data/dialogues/bond_tis_3.json:14` · 화자 티스 · **대화 끝**

> 동전이 섭니다. 티스는 숨도 쉬지 않고 그것을 봅니다. 「…어떻게 했어? 아니, 말하지 마.」

도착 효과: 깃발 켬: [`bond_tis_3`](../10_World_State_and_Flags/flags_abc.md#bond_tis_3)

### node love

`data/dialogues/bond_tis_3.json:15` · 화자 티스

> 티스가 등을 돌리고 앉아 있습니다. 「나 무서운 거 하나 말할게. 네가 좋아하는 게 나야, 아니면 [slow]네가 좋아할 만한 나야?[/slow] 나 그런 거 잘하잖아. 맞춰 주는 거. 언제부터 연기였는지 나도 모르면… 넌 어떻게 알아?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신은 화나면 코를 훌쩍여요. 그건 아무도 안 시켰잖아요. | — | → [good](#node-good) | 구현 완료 — 줄거리 시뮬레이션(alt, black) · 엔진 실행 | `15` |
| 2 | …나도 모르겠어요. 모르는 채로는 못 하겠어요. | — | → [over](#node-over) | 구현 완료 — 엔진 실행 | `15` |

### node good

`data/dialogues/bond_tis_3.json:16` · 화자 티스 · **대화 끝**

> 한참 조용하다가, 티스가 코를 훌쩍입니다. 두 사람이 동시에 웃습니다. 「[smile][b]화난 거 아니거든.[/b][/smile]」 티스가 돌아앉습니다. 「그거 하나는 진짜인 걸로 하자. 나머지는… [whisper]같이 골라 줘.[/whisper]」

도착 효과: 깃발 켬: [`bond_tis_3`](../10_World_State_and_Flags/flags_abc.md#bond_tis_3) / 깃발 켬: [`true_tis`](../10_World_State_and_Flags/flags_stuv.md#true_tis) / {"type": "favor", "who": "tis", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 8}"}

### node over

`data/dialogues/bond_tis_3.json:17` · 화자 티스 · **대화 끝**

> 「[sad]응. 그렇게 말할 것 같았어.[/sad]」 티스는 돌아보지 않습니다. 「지금 내 표정 안 보여 줄 거야. 그건 진짜거든.」

도착 효과: 깃발 켬: [`bond_tis_3`](../10_World_State_and_Flags/flags_abc.md#bond_tis_3) / 깃발 켬: [`ended_tis`](../10_World_State_and_Flags/flags_def.md#ended_tis) / {"type": "favor", "who": "tis", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [pal](#node-pal) | greet「시끄러운 친구들은 여기 많아요.」 | 깃발 켬: [`bond_tis_3`](../10_World_State_and_Flags/flags_abc.md#bond_tis_3)<br>{"type": "favor", "who": "tis", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 4}"} |
| [off](#node-off) | greet「(동전을 대신 세워 준다)」 | 깃발 켬: [`bond_tis_3`](../10_World_State_and_Flags/flags_abc.md#bond_tis_3) |
| [good](#node-good) | love「당신은 화나면 코를 훌쩍여요. 그건 아무도 안 …」 | 깃발 켬: [`bond_tis_3`](../10_World_State_and_Flags/flags_abc.md#bond_tis_3)<br>깃발 켬: [`true_tis`](../10_World_State_and_Flags/flags_stuv.md#true_tis)<br>{"type": "favor", "who": "tis", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 8}"} |
| [over](#node-over) | love「…나도 모르겠어요. 모르는 채로는 못 하겠어요.」 | 깃발 켬: [`bond_tis_3`](../10_World_State_and_Flags/flags_abc.md#bond_tis_3)<br>깃발 켬: [`ended_tis`](../10_World_State_and_Flags/flags_def.md#ended_tis)<br>{"type": "favor", "who": "tis", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_tis_3`](../10_World_State_and_Flags/flags_abc.md#bond_tis_3) | 이 대화 안에서만 쓰임 |
| [`true_tis`](../10_World_State_and_Flags/flags_stuv.md#true_tis) | 에필로그 `love_tis` — 에필로그 묶음 love_tis |
| [`ended_tis`](../10_World_State_and_Flags/flags_def.md#ended_tis) | 에필로그 `love_tis` — 에필로그 묶음 love_tis(꺼져 있어야 함) |

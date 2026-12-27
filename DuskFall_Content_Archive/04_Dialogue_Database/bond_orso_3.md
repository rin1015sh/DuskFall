# bond_orso_3 — 오르소

| 항목 | 내용 |
|---|---|
| 화자 | 오르소 / Orso |
| 인물 | [오르소 케인](../03_NPC_Database/orso.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 4(조건 0, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 2/6 방문 |
| 원본 | `data/dialogues/bond_orso_3.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `orso` · 우선순위 8 | `bond_orso_2` 그리고 (`orso_told_mother` 또는 `orso_confessed` 또는 `orso_lied` 또는 `orso_paid_off` 또는 `orso_took_loot` 또는 `orso_returned_relics`) 그리고 꺼짐(`bond_orso_3`) | `data/dialogues/bond_orso_3.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `orso` · 우선순위 60 | `bond_orso_2` 그리고 (`orso_told_mother` 또는 `orso_confessed` 또는 `orso_lied` 또는 `orso_paid_off` 또는 `orso_took_loot` 또는 `orso_returned_relics`) 그리고 꺼짐(`bond_orso_3`) | `data/dialogues/bond_orso_3.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | [love: orso] | [love](#node-love) | `data/dialogues/bond_orso_3.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_orso_3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" love: orso "| n3
  n0["greet<br/>오르소가 노래를 부르지 않고 가사만 읽고…"]
  n1(["pal<br/>「맨 앞줄은 박수 부대 자리가 아닌데. …<br/>⚑bond_orso_3"])
  class n1 fin
  n2(["off<br/>반음 낮은 줄만은 손대지 말라고, 오르소…<br/>⚑bond_orso_3"])
  class n2 fin
  n3["love<br/>오르소가 가방을 열어 보입니다. 굳은 사…"]
  n4(["good<br/>오르소가 물건을 하나씩 짚으며 이야기합니…<br/>⚑bond_orso_3<br/>⚑true_orso"])
  class n4 fin
  n5(["over<br/>「그렇지? 나라도 그래.」 농담이 이어질…<br/>⚑bond_orso_3<br/>⚑ended_orso"])
  class n5 fin
  n0 -->|"1. 운이 안 맞아도 불러요. 나는 맨…"| n1
  n0 -->|"2. (그의 류트를 대신 닦아 준다)"| n2
  n3 -->|"1. (가방에서 하나를 꺼내) 이건 누…"| n4
  n3 -->|"2. 아니요. 이건 나는 못 덮어요."| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_orso_3.json:12` · 화자 오르소

> 오르소가 노래를 부르지 않고 가사만 읽고 있습니다. 「엄마한테 부를 거야. 열다섯 해 늦었으니까, 첫 줄은 사과로 해야겠지? 근데 [sad]사과는 운이 안 맞아.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 운이 안 맞아도 불러요. 나는 맨 앞줄에 있을게요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |
| 2 | (그의 류트를 대신 닦아 준다) | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node pal

`data/dialogues/bond_orso_3.json:13` · 화자 오르소 · **대화 끝**

> 「[smile]맨 앞줄은 박수 부대 자리가 아닌데. …특별히 허락한다.[/smile]」 오르소가 종이 귀퉁이에 의자를 하나 그립니다. 거기에 당신의 이름을 적습니다.

도착 효과: 깃발 켬: [`bond_orso_3`](../10_World_State_and_Flags/flags_abc.md#bond_orso_3) / {"type": "favor", "who": "orso", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 4}"}

### node off

`data/dialogues/bond_orso_3.json:14` · 화자 오르소 · **대화 끝**

> 반음 낮은 줄만은 손대지 말라고, 오르소가 고개도 들지 않고 말합니다. 당신은 이미 알고 있었습니다.

도착 효과: 깃발 켬: [`bond_orso_3`](../10_World_State_and_Flags/flags_abc.md#bond_orso_3)

### node love

`data/dialogues/bond_orso_3.json:15` · 화자 오르소

> 오르소가 가방을 열어 보입니다. 굳은 사람들에게서 가져온 것들입니다. 이름표가 붙은 것도, 없는 것도 있습니다. 「내가 이런 놈이야. 농담으로 덮어도 여기 다 들어 있어.」 말이 느립니다. 겁먹으면 빨라지는 사람인데. 「[slow]…보고도 있을 거야?[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가방에서 하나를 꺼내) 이건 누구 거예요? 같이 돌려주러 가요. | — | → [good](#node-good) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `15` |
| 2 | 아니요. 이건 나는 못 덮어요. | — | → [over](#node-over) | 구현 완료 — 엔진 실행 | `15` |

### node good

`data/dialogues/bond_orso_3.json:16` · 화자 오르소 · **대화 끝**

> 오르소가 물건을 하나씩 짚으며 이야기합니다. 장터의 아주머니. 피리 부는 꼬마. 이름은 몰라도 자리는 다 기억하고 있습니다. 「[tremble]…평생 걸리겠는데.[/tremble]」 그렇게 하자고 하자, 그가 류트보다 먼저 당신을 [smile]안습니다.[/smile]

도착 효과: 깃발 켬: [`bond_orso_3`](../10_World_State_and_Flags/flags_abc.md#bond_orso_3) / 깃발 켬: [`true_orso`](../10_World_State_and_Flags/flags_stuv.md#true_orso) / {"type": "favor", "who": "orso", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 8}"}

### node over

`data/dialogues/bond_orso_3.json:17` · 화자 오르소 · **대화 끝**

> 「[grin]그렇지? 나라도 그래.[/grin]」 농담이 이어질 줄 알았는데 이어지지 않습니다. 오르소가 가방을 닫습니다. 「[sad]솔직해서 좋다. 넌 늘 그게 좋았어.[/sad]」

도착 효과: 깃발 켬: [`bond_orso_3`](../10_World_State_and_Flags/flags_abc.md#bond_orso_3) / 깃발 켬: [`ended_orso`](../10_World_State_and_Flags/flags_def.md#ended_orso) / {"type": "favor", "who": "orso", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [pal](#node-pal) | greet「운이 안 맞아도 불러요. 나는 맨 앞줄에 있을게…」 | 깃발 켬: [`bond_orso_3`](../10_World_State_and_Flags/flags_abc.md#bond_orso_3)<br>{"type": "favor", "who": "orso", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 4}"} |
| [off](#node-off) | greet「(그의 류트를 대신 닦아 준다)」 | 깃발 켬: [`bond_orso_3`](../10_World_State_and_Flags/flags_abc.md#bond_orso_3) |
| [good](#node-good) | love「(가방에서 하나를 꺼내) 이건 누구 거예요? 같…」 | 깃발 켬: [`bond_orso_3`](../10_World_State_and_Flags/flags_abc.md#bond_orso_3)<br>깃발 켬: [`true_orso`](../10_World_State_and_Flags/flags_stuv.md#true_orso)<br>{"type": "favor", "who": "orso", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 8}"} |
| [over](#node-over) | love「아니요. 이건 나는 못 덮어요.」 | 깃발 켬: [`bond_orso_3`](../10_World_State_and_Flags/flags_abc.md#bond_orso_3)<br>깃발 켬: [`ended_orso`](../10_World_State_and_Flags/flags_def.md#ended_orso)<br>{"type": "favor", "who": "orso", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_orso_3`](../10_World_State_and_Flags/flags_abc.md#bond_orso_3) | 이 대화 안에서만 쓰임 |
| [`true_orso`](../10_World_State_and_Flags/flags_stuv.md#true_orso) | 에필로그 `love_orso` — 에필로그 묶음 love_orso |
| [`ended_orso`](../10_World_State_and_Flags/flags_def.md#ended_orso) | 에필로그 `love_orso` — 에필로그 묶음 love_orso(꺼져 있어야 함) |

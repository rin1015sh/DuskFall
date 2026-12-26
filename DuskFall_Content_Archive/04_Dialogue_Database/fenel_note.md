# fenel_note — 쪽지

| 항목 | 내용 |
|---|---|
| 화자 | 쪽지 / A Note |
| 인물 | [수금 수사 페넬](../03_NPC_Database/fenel.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 3 · 선택지 3(조건 0, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/3 방문 |
| 원본 | `data/dialogues/fenel_note.json` |
| 기획 메모(원본 note_ko) | 하루장터 금고 앞, 수금 수사 페넬이 한발 먼저 다녀간 자리(기획서 6-6 첫 번째) |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 자리·물건에 말 걸기(살펴보기): [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 `fenel_note` | 꺼짐(`fenel_trail_1`) 그리고 모두 꺼짐(`dead_fenel` 또는 `spared_fenel`) | `data/dialogues/fenel_note.json:73` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/fenel_note.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>먼지 위에 장부 한 권만 한 네모 자국이…<br/>⚑fenel_trail_1"]
  n1["back<br/>뒤집어 보니 뒷면에도 작은 글씨가 있습니…<br/>⚑fenel_seeks_self"]
  n2(["leave<br/>쪽지를 내려놓자 먼지 위에 손자국이 하나…"])
  class n2 fin
  n0 -->|"1. (뒷면을 본다)"| n1
  n0 -->|"2. (내려놓는다)"| n2
  n1 -->|"1. (내려놓는다)"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/fenel_note.json:13` · 화자 쪽지

> 먼지 위에 장부 한 권만 한 네모 자국이 남아 있고, 그 자리에 쪽지가 놓여 있습니다. 글씨가 어찌나 곧은지 자를 대고 쓴 것 같습니다. 「[letter]살로메 님. / 예순한 분의 이름은 제가 옮겨 적었습니다. 원본은 저녁의 집 소유이니 가져갑니다. 셈이 맞지 않는 것은 악입니다. — 수금 페넬[/letter]」

도착 효과: 깃발 켬: [`fenel_trail_1`](../10_World_State_and_Flags/flags_def.md#fenel_trail_1)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (뒷면을 본다) | — | → [back](#node-back) | 구현 완료 — 엔진 실행 | `26` |
| 2 | (내려놓는다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `33` |

### node back

`data/dialogues/fenel_note.json:42` · 화자 쪽지

> 뒤집어 보니 뒷면에도 작은 글씨가 있습니다. 「예순하나 중에 [b]페넬은 없음.[/b]」 밑줄을 두 번이나 그어 놓았습니다. 그런데 앞면의 반듯한 글씨와 달리 두 번째 줄은 비뚤비뚤합니다.

도착 효과: 깃발 켬: [`fenel_seeks_self`](../10_World_State_and_Flags/flags_def.md#fenel_seeks_self)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (내려놓는다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `55` |

### node leave

`data/dialogues/fenel_note.json:64` · 화자 쪽지 · **대화 끝**

> 쪽지를 내려놓자 먼지 위에 손자국이 하나 더 생깁니다. 이번에는 당신 것입니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「(내려놓는다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`fenel_trail_1`](../10_World_State_and_Flags/flags_def.md#fenel_trail_1) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건 |
| [`fenel_seeks_self`](../10_World_State_and_Flags/flags_def.md#fenel_seeks_self) | 대화 [fenel_last/king](../04_Dialogue_Database/fenel_last.md#node-king) 선택지 2 — 선택지 조건<br>대화 [fenel_vault/greet](../04_Dialogue_Database/fenel_vault.md#node-greet) 선택지 2 — 선택지 조건 |

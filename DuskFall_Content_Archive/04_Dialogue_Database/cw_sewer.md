# cw_sewer — 바느질하는 고블린 니트

| 항목 | 내용 |
|---|---|
| 화자 | 바느질하는 고블린 니트 / Nit, a Goblin with a Needle |
| 인물 | [바느질하는 고블린 니트](../03_NPC_Database/charcoal_wood__cw_goblin_sew.md) |
| 상태 | **구현 완료** |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 태도 | indifferent |
| 규모 | 노드 4 · 선택지 4(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 3/4 방문 |
| 원본 | `data/dialogues/cw_sewer.json` |
| 기획 메모(원본 note_ko) | 숯굽는 숲 진영 — 벙어리장갑을 뜨는 고블린. 카락의 사정을 먼저 알려 준다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [바느질하는 고블린 니트](../03_NPC_Database/charcoal_wood__cw_goblin_sew.md)에게 말 걸기(칸 21,9) | 꺼짐(`cw_drove`) | `data/maps/charcoal_wood.json:210` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/cw_sewer.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>작은 고블린이 상자 뒤에 앉아 바늘을 부…"]
  n1["who<br/>「여울에 있는 애들.」 바늘이 멈추지 않…<br/>⚑cw_mittens"]
  n2(["count<br/>「지난주에는 마흔셋이었어.」 니트가 실을…"])
  class n2 fin
  n3(["leave<br/>바늘 끝이 불빛에 반짝, 반짝합니다."])
  class n3 fin
  n0 -->|"1. 누구 건데?"| n1
  n0 -->|"2. (조심히 지나간다)"| n3
  n1 -->|"1. 왜 마흔하나인데?"| n2
  n1 -->|"2. 다 뜨면 좋겠네."| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/cw_sewer.json:9` · 화자 바느질하는 고블린 니트

> 작은 고블린이 상자 뒤에 앉아 바늘을 부지런히 움직입니다. 무릎 위에 벙어리장갑이 쌓여 있습니다. 「서른여덟. 두 켤레만 더. [stern]밟지 마![/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 누구 건데? | — | → [who](#node-who) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `9` |
| 2 | (조심히 지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `9` |

### node who

`data/dialogues/cw_sewer.json:10` · 화자 바느질하는 고블린 니트

> 「여울에 있는 애들.」 바늘이 멈추지 않습니다. 「마흔하나야. 근데 마흔 켤레만 떠. [slow]대장이 하나는 자기가 뜬대.[/slow] 엄청 못 떠. 엄지가 두 개야.」

도착 효과: 깃발 켬: [`cw_mittens`](../10_World_State_and_Flags/flags_abc.md#cw_mittens)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 마흔하나인데? | — | → [count](#node-count) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 다 뜨면 좋겠네. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node count

`data/dialogues/cw_sewer.json:11` · 화자 바느질하는 고블린 니트 · **대화 끝**

> 「[drop]지난주에는 마흔셋이었어.[/drop]」 니트가 실을 이로 끊습니다. 「그러니까 말 시키지 마.」

### node leave

`data/dialogues/cw_sewer.json:12` · 화자 바느질하는 고블린 니트 · **대화 끝**

> 바늘 끝이 불빛에 반짝, 반짝합니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [count](#node-count) | greet「누구 건데?」 → who「왜 마흔하나인데?」 | 변화 없음 |
| [leave](#node-leave) | greet「(조심히 지나간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`cw_mittens`](../10_World_State_and_Flags/flags_abc.md#cw_mittens) | 대화 [cw_captain/greet](../04_Dialogue_Database/cw_captain.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [cw_gate/greet](../04_Dialogue_Database/cw_gate.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [cw_mago/slain](../04_Dialogue_Database/cw_mago.md#node-slain) 선택지 1 — 선택지 조건<br>대화 [ff_karak/deal](../04_Dialogue_Database/ff_karak.md#node-deal) 선택지 1 — 선택지 조건<br>대화 [ff_karak/drove](../04_Dialogue_Database/ff_karak.md#node-drove) 선택지 1 — 선택지 조건<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 mittens |

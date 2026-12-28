# ff_orm — 흐루나의 남편 오름

| 항목 | 내용 |
|---|---|
| 화자 | 흐루나의 남편 오름 / Orm, Hruna's Husband |
| 인물 | [흐루나의 남편 오름](../03_NPC_Database/frozen_ford__ff_orm.md) |
| 상태 | **구현 완료** |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 3(조건 0, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/6 방문 |
| 원본 | `data/dialogues/ff_orm.json` |
| 기획 메모(원본 note_ko) | 얼어붙은 여울 — 얼음에서 나온 거인. 흐루나를 죽였다면 그 앞에 서야 한다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [흐루나의 남편 오름](../03_NPC_Database/frozen_ford__ff_orm.md)에게 말 걸기(칸 42,16) | `ff_thaw` | `data/maps/frozen_ford.json:91` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `dead_ff_hruna` 그리고 `ff_orm_told` | [lone2](#node-lone2) | `data/dialogues/ff_orm.json:5` |
| 2 | `dead_ff_hruna` | [lone](#node-lone) | `data/dialogues/ff_orm.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/ff_orm.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" dead_ff_hruna  그리고  ff_orm_told "| n5
  S -->|" dead_ff_hruna "| n1
  n0(["greet<br/>「아이가 손을 안 놓는다.」 거인이 물기…"])
  class n0 fin
  n1["lone<br/>거인이 얼음이 있던 자리를 보고 있습니다…"]
  n2(["told<br/>오래 바람 소리만 납니다. 「그렇구나.」…<br/>⚑ff_orm_told"])
  class n2 fin
  n3(["lied<br/>「작은 것은 거짓말을 하면 더 작아진다.…<br/>⚑ff_orm_told"])
  class n3 fin
  n4(["quiet<br/>거인이 당신의 손을 봅니다. 그리고 당신…<br/>⚑ff_orm_told"])
  class n4 fin
  n5(["lone2<br/>거인은 아이를 안고 강을 봅니다. 당신을…"])
  class n5 fin
  n1 -->|"1. 내가 죽였습니다."| n2
  n1 -->|"2. 모릅니다."| n3
  n1 -->|"3. (아무 말도 하지 못한다)"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/ff_orm.json:10` · 화자 흐루나의 남편 오름 · **대화 끝**

> 「아이가 손을 안 놓는다.」 거인이 물기를 털자 비가 옵니다. 「[smile]나도 안 놓는다.[/smile] 셋이서 걸으려면 다리가 꼬인다.」

### node lone

`data/dialogues/ff_orm.json:11` · 화자 흐루나의 남편 오름

> 거인이 얼음이 있던 자리를 보고 있습니다. 「내 여자가 위에 있었다. 손이 닿아 있었다. [slow]그런데 마지막에는 손이 없었다.[/slow]」 거인이 당신에게 고개를 돌립니다. 「너는 아느냐.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내가 죽였습니다. | — | → [told](#node-told) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 모릅니다. | — | → [lied](#node-lied) | 구현 완료 — 엔진 실행 | `11` |
| 3 | (아무 말도 하지 못한다) | — | → [quiet](#node-quiet) | 구현 완료 — 엔진 실행 | `11` |

### node told

`data/dialogues/ff_orm.json:12` · 화자 흐루나의 남편 오름 · **대화 끝**

> 오래 바람 소리만 납니다. 「[drop]그렇구나.[/drop]」 거인이 아이의 눈을 손바닥으로 가립니다. 「아이가 보고 있다. 가라. [stern]이 아이가 크면, 그때 네 이름을 말해 주겠다.[/stern]」

도착 효과: 깃발 켬: [`ff_orm_told`](../10_World_State_and_Flags/flags_def.md#ff_orm_told) / {"type": "favor", "who": "torvan", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 2}"} / {"type": "favor", "who": "bruna", "add": -3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": -3}"} / {"type": "favor", "who": "iren", "add": -3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -3}"}

### node lied

`data/dialogues/ff_orm.json:13` · 화자 흐루나의 남편 오름 · **대화 끝**

> 「작은 것은 거짓말을 하면 [slow]더 작아진다.[/slow]」 거인은 더 묻지 않습니다. 당신의 무기에서 녹은 서리가 떨어집니다.

도착 효과: 깃발 켬: [`ff_orm_told`](../10_World_State_and_Flags/flags_def.md#ff_orm_told) / {"type": "favor", "who": "bruna", "add": -4, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": -4}"} / {"type": "favor", "who": "iren", "add": -4, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -4}"}

### node quiet

`data/dialogues/ff_orm.json:14` · 화자 흐루나의 남편 오름 · **대화 끝**

> 거인이 당신의 손을 봅니다. 그리고 당신의 얼굴을 봅니다. 「[drop]…말하지 않아도 된다.[/drop]」

도착 효과: 깃발 켬: [`ff_orm_told`](../10_World_State_and_Flags/flags_def.md#ff_orm_told) / {"type": "favor", "who": "iren", "add": -2, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -2}"}

### node lone2

`data/dialogues/ff_orm.json:15` · 화자 흐루나의 남편 오름 · **대화 끝**

> 거인은 아이를 안고 강을 봅니다. 당신을 돌아보지 않습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [greet](#node-greet) | 바로 | 변화 없음 |
| [told](#node-told) | lone「내가 죽였습니다.」 | 깃발 켬: [`ff_orm_told`](../10_World_State_and_Flags/flags_def.md#ff_orm_told)<br>{"type": "favor", "who": "torvan", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 2}"}<br>{"type": "favor", "who": "bruna", "add": -3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": -3}"}<br>{"type": "favor", "who": "iren", "add": -3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -3}"} |
| [lied](#node-lied) | lone「모릅니다.」 | 깃발 켬: [`ff_orm_told`](../10_World_State_and_Flags/flags_def.md#ff_orm_told)<br>{"type": "favor", "who": "bruna", "add": -4, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": -4}"}<br>{"type": "favor", "who": "iren", "add": -4, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -4}"} |
| [quiet](#node-quiet) | lone「(아무 말도 하지 못한다)」 | 깃발 켬: [`ff_orm_told`](../10_World_State_and_Flags/flags_def.md#ff_orm_told)<br>{"type": "favor", "who": "iren", "add": -2, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -2}"} |
| [lone2](#node-lone2) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ff_orm_told`](../10_World_State_and_Flags/flags_def.md#ff_orm_told) | 이 대화 안에서만 쓰임 |

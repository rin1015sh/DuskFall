# ff_jost — 뱃사공 요스트

| 항목 | 내용 |
|---|---|
| 화자 | 뱃사공 요스트 / Jost the Ferryman |
| 인물 | [뱃사공 요스트](../03_NPC_Database/ff_jost.md) |
| 상태 | **구현 완료** |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 5(조건 1, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 0/5 방문 |
| 원본 | `data/dialogues/ff_jost.json` |
| 기획 메모(원본 note_ko) | 얼어붙은 여울 — 얼음에서 나온 뱃사공. 스물둘. 어제 결혼했다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [뱃사공 요스트](../03_NPC_Database/ff_jost.md)에게 말 걸기(칸 34,42) | `ff_thaw` 그리고 꺼짐(`dead_ff_jost`) | `data/maps/frozen_ford.json:56` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/ff_jost.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「눈 깜짝할 새였어요. 손을 흔들고, 그…"]
  n1["ok<br/>「모르겠어요. 저는 지난주에 결혼했거든요…"]
  n2["rider<br/>「아, 그 손님. 내리자마자 뛰어갔어요.…"]
  n3(["gift<br/>「이거 받아요. 뱃삯으로 받은 반진데, …<br/>＋ring_of_protection<br/>⚑ff_ring"])
  class n3 fin
  n4(["bye<br/>「배 타러 와요. 노는 젓지 말고요. 그…"])
  class n4 fin
  n0 -->|"1. 괜찮아요?"| n1
  n0 -->|"2. 배에 탔던 손님은요?"| n2
  n1 -->|"🔒1. (웃는다)"| n3
  n1 -->|"2. 잘 지내요."| n4
  n2 -->|"1. 당신은 괜찮아요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/ff_jost.json:9` · 화자 뱃사공 요스트

> 「[surprise]눈 깜짝할 새였어요.[/surprise] 손을 흔들고, 그 손을 내렸는데… 저기 서 있는 사람이 [slow]엘케보다 더 엘케 같은 거예요.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 괜찮아요? | — | → [ok](#node-ok) | 구현 완료 — 엔진 실행 | `9` |
| 2 | 배에 탔던 손님은요? | — | → [rider](#node-rider) | 구현 완료 — 엔진 실행 | `9` |

### node ok

`data/dialogues/ff_jost.json:10` · 화자 뱃사공 요스트

> 「모르겠어요. 저는 지난주에 결혼했거든요. 엘케는 열다섯 해 전에 했고.」 요스트가 자기 손을 뒤집어 봅니다. 「들을 얘기가 열다섯 해어치 있대요. [slow]듣는 데 열다섯 해쯤 걸리겠죠.[/slow] 급할 거 없어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (웃는다) | 꺼짐(`ff_ring`) | → [gift](#node-gift) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 잘 지내요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `10` |

### node rider

`data/dialogues/ff_jost.json:11` · 화자 뱃사공 요스트

> 「아, 그 손님. 내리자마자 뛰어갔어요. [grin]약속에 늦었다고.[/grin] 얼마나 늦었는지는 차마 말을 못 했어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신은 괜찮아요? | — | → [ok](#node-ok) | 구현 완료 — 엔진 실행 | `11` |

### node gift

`data/dialogues/ff_jost.json:12` · 화자 뱃사공 요스트 · **대화 끝**

> 「이거 받아요. 뱃삯으로 받은 반진데, 저는 반지 낄 손가락이 하나뿐이고 [smile]거긴 찼어요.[/smile]」

도착 효과: 아이템 얻음: [보호의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#ring_of_protection) ×1 / 깃발 켬: [`ff_ring`](../10_World_State_and_Flags/flags_def.md#ff_ring)

### node bye

`data/dialogues/ff_jost.json:13` · 화자 뱃사공 요스트 · **대화 끝**

> 「배 타러 와요. 노는 젓지 말고요. 그건 제가 해요.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [gift](#node-gift) | greet「괜찮아요?」 → ok「(웃는다)」 | 아이템 얻음: [보호의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#ring_of_protection) ×1<br>깃발 켬: [`ff_ring`](../10_World_State_and_Flags/flags_def.md#ff_ring) |
| [bye](#node-bye) | greet「괜찮아요?」 → ok「잘 지내요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ff_ring`](../10_World_State_and_Flags/flags_def.md#ff_ring) | 이 대화 안에서만 쓰임 |

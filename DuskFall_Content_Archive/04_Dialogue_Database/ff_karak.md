# ff_karak — 카락 검은손

| 항목 | 내용 |
|---|---|
| 화자 | 카락 검은손 / Karak Blackhand |
| 인물 | [카락 검은손](../03_NPC_Database/cw_captain.md) |
| 상태 | **구현 완료** |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 4(조건 2, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 2/5 방문 |
| 원본 | `data/dialogues/ff_karak.json` |
| 기획 메모(원본 note_ko) | 얼어붙은 여울 — 숯을 싣고 돌아온 카락(숯굽는 숲에서 흥정했거나 쫓아냈을 때). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)에게 말 걸기(칸 20,44) | (`cw_deal` 또는 `cw_drove`) 그리고 꺼짐(`dead_cw_captain`) | `data/maps/frozen_ford.json:190` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `ff_thaw` | [spring](#node-spring) | `data/dialogues/ff_karak.json:5` |
| 2 | `cw_drove` | [drove](#node-drove) | `data/dialogues/ff_karak.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [deal](#node-deal) | `data/dialogues/ff_karak.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" ff_thaw "| n3
  S -->|" cw_drove "| n1
  n0["deal<br/>카락이 양어깨에 아이를 하나씩 태우고 서…"]
  n1["drove<br/>카락의 손이 도끼로 갔다가, 어깨 위의 …"]
  n2(["thumb<br/>「한 아이가 그것만 낀다. 엄지가 하나 …"])
  class n2 fin
  n3(["spring<br/>아이들이 물가에서 비명을 지르며 도망쳤다…"])
  class n3 fin
  n4(["bye<br/>「발밑을 봐라. 애들이 낮아서 안 보인다…"])
  class n4 fin
  n0 -->|"🔒1. 엄지가 두 개인 장갑은 누가 껴요…"| n2
  n0 -->|"2. 또 봐요."| n4
  n1 -->|"🔒1. 엄지가 두 개인 장갑은 누가 껴요…"| n2
  n1 -->|"2. (고개를 끄덕인다)"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node deal

`data/dialogues/ff_karak.json:10` · 화자 카락 검은손

> 카락이 양어깨에 아이를 하나씩 태우고 서 있습니다. 「왔나. 숯값은 치렀다. 영수증도 있다.」 그가 아주 진지하게 덧붙입니다. 「마고가 나를 '손님'이라고 불렀다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 엄지가 두 개인 장갑은 누가 껴요? | (`cw_mittens` 또는 `cw_truth`) | → [thumb](#node-thumb) | 구현 완료 — 줄거리 시뮬레이션(side) · 엔진 실행 | `10` |
| 2 | 또 봐요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `10` |

### node drove

`data/dialogues/ff_karak.json:11` · 화자 카락 검은손

> 카락의 손이 도끼로 갔다가, 어깨 위의 아이 때문에 멈춥니다. 「반으로도 겨울은 난다. [drop]반으로 나는 법을 배웠거든.[/drop] …여기서는 싸우지 않는다. 너도 그래라.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 엄지가 두 개인 장갑은 누가 껴요? | (`cw_mittens` 또는 `cw_truth`) | → [thumb](#node-thumb) | 구현 완료 — 엔진 실행 | `11` |
| 2 | (고개를 끄덕인다) | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `11` |

### node thumb

`data/dialogues/ff_karak.json:12` · 화자 카락 검은손 · **대화 끝**

> 「한 아이가 그것만 낀다. [proud]엄지가 하나 더 따뜻하다고.[/proud]」 카락이 헛기침을 합니다. 「기술이다. 실수가 아니라.」

### node spring

`data/dialogues/ff_karak.json:13` · 화자 카락 검은손 · **대화 끝**

> 아이들이 물가에서 비명을 지르며 도망쳤다가 다시 몰려갑니다. 「[smile]흐르는 물을 처음 보거든.[/smile]」 카락은 도끼 대신 수건 마흔한 장을 들고 있습니다.

### node bye

`data/dialogues/ff_karak.json:14` · 화자 카락 검은손 · **대화 끝**

> 「[stern]발밑을 봐라.[/stern] 애들이 낮아서 안 보인다.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [thumb](#node-thumb) | drove「엄지가 두 개인 장갑은 누가 껴요?」 | 변화 없음 |
| [spring](#node-spring) | 바로 | 변화 없음 |
| [bye](#node-bye) | drove「(고개를 끄덕인다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

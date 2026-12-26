# halda_mill — 할다

| 항목 | 내용 |
|---|---|
| 화자 | 할다 / Halda |
| 인물 | [할다](../03_NPC_Database/halda.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 4(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 3/4 방문 |
| 원본 | `data/dialogues/halda_mill.json` |
| 기획 메모(원본 note_ko) | [2-02] 선 루트 거점 물방앗간 — 피난민 대표 할다. 상점 shop_mill. 늘어짐 바크(배고프지 않음). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [할다](../03_NPC_Database/halda.md)에게 말 걸기(칸 32,108) | `act1_refugees_saved` 그리고 꺼짐(`bell_5`) | `data/maps/amber_fields.json:573` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/halda_mill.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「이상하네, 하루 종일 장작을 패도 배가…"]
  n1["well<br/>「괜찮아요. 너무 괜찮아요. 기침하던 애…"]
  n2(["shop<br/>「많진 않아요. 만져 보고 골라요. 값은…"])
  class n2 fin
  n3(["bye<br/>「바퀴가 돌면 알려 드릴게요. 안 돌겠지…"])
  class n3 fin
  n0 -->|"1. 물건 좀 볼게요."| n2
  n0 -->|"2. 다들 지낼 만해요?"| n1
  n0 -->|"3. 또 들를게요."| n3
  n1 -->|"1. …할다 씨는요? 어제 뭐 했는지 …"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/halda_mill.json:13` · 화자 할다

> 「이상하네, 하루 종일 장작을 패도 배가 안 고파요. …1년이라던 영주 말, 들었죠? 1년 안에 경계가 우리 마을을 다 먹고 우릴 따라 들어올 거래요. 그럼 여기서 살아야죠. 방앗간 바퀴는 안 돌지만 지붕은 있어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 물건 좀 볼게요. | — | → [shop](#node-shop)<br>상점 열기: 물방앗간 보급 | 구현 완료 — 엔진 실행 | `20` |
| 2 | 다들 지낼 만해요? | — | → [well](#node-well) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `33` |
| 3 | 또 들를게요. | — | → [bye](#node-bye) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `40` |

### node well

`data/dialogues/halda_mill.json:49` · 화자 할다

> 「[wary]괜찮아요. 너무 괜찮아요. 기침하던 애도 뚝 그치고, 손톱은 깎을 일이 없고. 그런데 이다 아주머니가 매일 같은 노래를 불러요. 부를 때마다 새로 배운 노래래요.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …할다 씨는요? 어제 뭐 했는지 기억나요? | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `56` |

### node shop

`data/dialogues/halda_mill.json:65` · 화자 할다 · **대화 끝**

> 「많진 않아요. 만져 보고 골라요. 값은, 뭐, 옛날 마을 값으로.」

### node bye

`data/dialogues/halda_mill.json:73` · 화자 할다 · **대화 끝**

> 「바퀴가 돌면 알려 드릴게요. 안 돌겠지만.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [shop](#node-shop) | greet「물건 좀 볼게요.」 | 변화 없음 |
| [bye](#node-bye) | greet「또 들를게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

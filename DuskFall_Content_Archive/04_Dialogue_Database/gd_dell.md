# gd_dell — 우편꾼 델

| 항목 | 내용 |
|---|---|
| 화자 | 우편꾼 델 / Dell the Postman |
| 인물 | [우편꾼 델](../03_NPC_Database/lent_market__gd_dell.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 4(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 0/4 방문 |
| 원본 | `data/dialogues/gd_dell.json` |
| 기획 메모(원본 note_ko) | 문을 닫은 날에 먼저 나간 사람 — 편지 서른네 통 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [우편꾼 델](../03_NPC_Database/lent_market__gd_dell.md)에게 말 걸기(칸 38,35) | `gd_out_dell` | `data/maps/lent_market.json:613` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | [동행: torvan] | [torvan](#node-torvan) | `data/dialogues/gd_dell.json:13` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gd_dell.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" 동행: torvan "| n2
  n0["greet<br/>남자의 편지 자루는 한쪽 귀퉁이가 뜯겨 …"]
  n1(["rest<br/>델이 끈으로 묶은 아홉 통을 보여 줍니다…"])
  class n1 fin
  n2["torvan<br/>델이 자루를 등 뒤로 숨기다가 멋쩍게 도…"]
  n3(["torvan2<br/>「서른네 통이요. 아홉 통은 아직 못 갔…"])
  class n3 fin
  n0 -->|"1. 나머지는요?"| n1
  n2 -->|"1. 몇 통이었는데요?"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gd_dell.json:21` · 화자 우편꾼 델

> 남자의 편지 자루는 한쪽 귀퉁이가 뜯겨 있습니다. 「관문에서요. 자루가 문틈에 끼었는데 안 놨거든요. 서른네 통이었어요. 스물다섯 통은 배달했고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 나머지는요? | — | → [rest](#node-rest) | 구현 완료 — 엔진 실행 | `28` |
| 2 | (인사한다) | — | — | 구현 완료 — 엔진 실행 | `35` |

### node rest

`data/dialogues/gd_dell.json:43` · 화자 우편꾼 델 · **대화 끝**

> 델이 끈으로 묶은 아홉 통을 보여 줍니다. 「받는 사람이 문 안쪽이에요.」 겉봉마다 날짜가 같습니다.

### node torvan

`data/dialogues/gd_dell.json:51` · 화자 우편꾼 델

> 델이 자루를 등 뒤로 숨기다가 멋쩍게 도로 내놓습니다. 델: 「버릇이에요. 하사님이 '그거 놔' 하고 소리 질러서.」 토르방: 「안 놨잖아.」 델: 「안 놨죠.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 몇 통이었는데요? | — | → [torvan2](#node-torvan2) | 구현 완료 — 엔진 실행 | `58` |
| 2 | (인사한다) | — | — | 구현 완료 — 엔진 실행 | `65` |

### node torvan2

`data/dialogues/gd_dell.json:73` · 화자 우편꾼 델 · **대화 끝**

> 「서른네 통이요. 아홉 통은 아직 못 갔어요. 받는 사람이 문 안쪽이라.」 토르방이 묶음 맨 위의 이름을 읽습니다. 토르방: 「…빵집 헨. 외상값 얘기겠군.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [rest](#node-rest) | greet「나머지는요?」 | 변화 없음 |
| [torvan2](#node-torvan2) | torvan「몇 통이었는데요?」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

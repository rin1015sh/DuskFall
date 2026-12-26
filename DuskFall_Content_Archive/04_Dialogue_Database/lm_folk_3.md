# lm_folk_3 — 줄 선 여행자

| 항목 | 내용 |
|---|---|
| 화자 | 줄 선 여행자 / Traveler in Line |
| 인물 | [줄 선 여행자](../03_NPC_Database/lent_market__folk_3.md) |
| 상태 | **부분 구현** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 0(조건 0, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 0/0 실행, 줄거리 시뮬레이션이 노드 0/4 방문 |
| 원본 | `data/dialogues/lm_folk_3.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [줄 선 여행자](../03_NPC_Database/lent_market__folk_3.md)에게 말 걸기(칸 30,22) | 모두 꺼짐(`lm_uprising` 또는 `lm_market_freed`) | `data/maps/lent_market.json:144` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_sand_burned` | [dark](#node-dark) | `data/dialogues/lm_folk_3.json:7` |
| 2 | `lm_market_freed` | [freed](#node-freed) | `data/dialogues/lm_folk_3.json:7` |
| 3 | `lm_share` | [share](#node-share) | `data/dialogues/lm_folk_3.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [a](#node-a) | `data/dialogues/lm_folk_3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_sand_burned "| n2
  S -->|" lm_market_freed "| n1
  S -->|" lm_share "| n3
  n0(["a<br/>「저 앞에 마흔 명이에요. 한 시간 사려…"])
  class n0 fin
  n1(["freed<br/>「줄이 없어졌어요. 저도 모르게 그 자리…"])
  class n1 fin
  class n1 dead
  n2(["dark<br/>여행자가 손에 쥔 밧줄을 흔들어 보입니다…"])
  class n2 fin
  n3(["share<br/>「먼저 가세요. 인장 있는 분은 줄 안 …"])
  class n3 fin
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node a

`data/dialogues/lm_folk_3.json:9` · 화자 줄 선 여행자 · **대화 끝**

> 「[tired]저 앞에 마흔 명이에요. 한 시간 사려고 두 시간 섰어요. 웃기죠? 웃을 시간도 아까운데.[/tired]」

### node freed

`data/dialogues/lm_folk_3.json:10` · 화자 줄 선 여행자 · **대화 끝** · ⚠ **어떤 길로도 도달할 수 없음(사용되지 않음)**

> 「[surprise]줄이 없어졌어요. 저도 모르게 그 자리에 계속 서 있었네.[/surprise]」

### node dark

`data/dialogues/lm_folk_3.json:11` · 화자 줄 선 여행자 · **대화 끝**

> 여행자가 손에 쥔 밧줄을 흔들어 보입니다. 「[slow]줄을… 서 있어요.[/slow] 이번엔… 밧줄이요.」

### node share

`data/dialogues/lm_folk_3.json:12` · 화자 줄 선 여행자 · **대화 끝**

> 「먼저 가세요. 인장 있는 분은 줄 안 서잖아요.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [a](#node-a) | 바로 | 변화 없음 |
| [freed](#node-freed) | 도달 불가 | 변화 없음 |
| [dark](#node-dark) | 바로 | 변화 없음 |
| [share](#node-share) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

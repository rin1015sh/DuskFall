# lm_folk_0 — 밀을 파는 사람

| 항목 | 내용 |
|---|---|
| 화자 | 밀을 파는 사람 / Grain-Seller |
| 인물 | [밀을 파는 사람](../03_NPC_Database/lent_market__folk_0.md) |
| 상태 | **부분 구현** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 0(조건 0, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 0/0 실행, 줄거리 시뮬레이션이 노드 1/4 방문 |
| 원본 | `data/dialogues/lm_folk_0.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [밀을 파는 사람](../03_NPC_Database/lent_market__folk_0.md)에게 말 걸기(칸 34,40) | 모두 꺼짐(`lm_uprising` 또는 `lm_market_freed`) | `data/maps/lent_market.json:108` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_sand_burned` | [dark](#node-dark) | `data/dialogues/lm_folk_0.json:7` |
| 2 | `lm_market_freed` | [freed](#node-freed) | `data/dialogues/lm_folk_0.json:7` |
| 3 | `lm_share` | [share](#node-share) | `data/dialogues/lm_folk_0.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [a](#node-a) | `data/dialogues/lm_folk_0.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_sand_burned "| n2
  S -->|" lm_market_freed "| n1
  S -->|" lm_share "| n3
  n0(["a<br/>「이 밀은 열다섯 해째 익어 있어요. 베…"])
  class n0 fin
  n1(["freed<br/>「오늘은 값을 안 매겨요. 다들 손이 떨…"])
  class n1 fin
  class n1 dead
  n2(["dark<br/>「밀을… 베는데… 한나절. 그래도… 내 …"])
  class n2 fin
  n3(["share<br/>밀 파는 사람은 당신의 인장을 보고 나서…"])
  class n3 fin
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node a

`data/dialogues/lm_folk_0.json:9` · 화자 밀을 파는 사람 · **대화 끝**

> 「이 밀은 열다섯 해째 익어 있어요. 베어도 베어도 익어 있죠. 배는 부른데 추수한 기분은 안 나요.」

### node freed

`data/dialogues/lm_folk_0.json:10` · 화자 밀을 파는 사람 · **대화 끝** · ⚠ **어떤 길로도 도달할 수 없음(사용되지 않음)**

> 「[wary]오늘은 값을 안 매겨요. 다들 손이 떨려서 저울을 못 보거든요.[/wary]」

### node dark

`data/dialogues/lm_folk_0.json:11` · 화자 밀을 파는 사람 · **대화 끝**

> 「[tired][slow]밀을… 베는데… 한나절.[/slow] 그래도… 내 한나절이에요.[/tired]」

### node share

`data/dialogues/lm_folk_0.json:12` · 화자 밀을 파는 사람 · **대화 끝**

> 밀 파는 사람은 당신의 인장을 보고 나서부터 눈을 마주치지 않습니다. 「[wary]지분 가진 분이죠? 밀값은 안 받을게요.[/wary]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [a](#node-a) | 바로 | 변화 없음 |
| [freed](#node-freed) | 도달 불가 | 변화 없음 |
| [dark](#node-dark) | 바로 | 변화 없음 |
| [share](#node-share) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

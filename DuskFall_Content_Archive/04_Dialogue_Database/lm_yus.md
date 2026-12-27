# lm_yus — 유스

| 항목 | 내용 |
|---|---|
| 화자 | 유스 / Yus |
| 인물 | [유스](../03_NPC_Database/yus.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/lm_yus.json` |
| 기획 메모(원본 note_ko) | 다리야의 동생 — 빚이 풀리면 제 빠르기로 돌아온다. 등을 태우면 멈춘다(그림). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)에게 말 걸기(칸 25,30) | `lm_dariya_free` 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_yus`) | `data/maps/lent_market.json:255` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [a](#node-a) | `data/dialogues/lm_yus.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["a<br/>유스가 말을 하는데, 이제는 말이 제때 …"]
  n1["b<br/>「다리야가요. 번개처럼 왔다 갔다 했어요…"]
  n0 -->|"1. 느린 동안에는 뭐가 보였어요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node a

`data/dialogues/lm_yus.json:9` · 화자 유스

> 유스가 말을 하는데, 이제는 말이 제때 끝납니다. 그게 스스로도 놀라운지 눈이 동그래집니다. 「[surprise][b]물.[/b] …맛있다. 이 말 한 달 전부터 하고 싶었어요.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 느린 동안에는 뭐가 보였어요? | — | → [b](#node-b) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `9` |
| 2 | 천천히 마셔요. 아니, 빨리 마셔도 돼요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

### node b

`data/dialogues/lm_yus.json:10` · 화자 유스

> 「[smile]다리야가요. 번개처럼 왔다 갔다 했어요. 울다가 웃다가 자다가. 저는 '물' 하나 말하는 동안 다 봤어요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이제는 둘이 같은 빠르기네요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

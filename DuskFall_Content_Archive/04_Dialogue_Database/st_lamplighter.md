# st_lamplighter — 등잔 가게 미라

| 항목 | 내용 |
|---|---|
| 화자 | 등잔 가게 미라 / Mira of the Lamp Shop |
| 인물 | [등잔 가게 미라](../03_NPC_Database/lent_market__lm_lamplighter.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/st_lamplighter.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [등잔 가게 미라](../03_NPC_Database/lent_market__lm_lamplighter.md)에게 말 걸기(칸 46,28) | 조건 없음(항상) | `data/maps/lent_market.json:1970` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_lamplighter.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「기름 등이에요. 모래 등보다 어둡고, …"]
  n1["q0<br/>「어제 하나요. 산 사람이 다시 와서 하…"]
  n0 -->|"1. 잘 팔려요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_lamplighter.json:12` · 화자 등잔 가게 미라

> 「기름 등이에요. 모래 등보다 어둡고, 냄새나고, 비싸죠. 그래도 이건 태워도 아무도 안 늙어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 잘 팔려요? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_lamplighter.json:39` · 화자 등잔 가게 미라

> 「어제 하나요. 산 사람이 다시 와서 하나 더 사 갔어요. [smile]그래서 둘이네.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

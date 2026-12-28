# st_manor_guard_5 — 바르탄 병사

| 항목 | 내용 |
|---|---|
| 화자 | 바르탄 병사 / Vartan Guard |
| 인물 | [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_5.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_manor_guard_5.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_5.md)에게 말 걸기(칸 64,34) | 조건 없음(항상) | `data/maps/vartan_march.json:693` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_manor_guard_5.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「안에 들어가실 거면 신발 터시오. 집사…"]
  n1["q0<br/>「하녀들을 다 내보냈거든. '이 집에 오…"]
  n0 -->|"1. 집사가 직접 닦아요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_manor_guard_5.json:12` · 화자 바르탄 병사

> 「안에 들어가실 거면 신발 터시오. 집사 어른이 바닥을 하루 두 번 닦습니다. 내가 아니라 그 어른 허리가 불쌍해서 하는 말이오.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 집사가 직접 닦아요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_manor_guard_5.json:39` · 화자 바르탄 병사

> 「하녀들을 다 내보냈거든. '이 집에 오래 두면 안 된다'면서. 무슨 뜻이냐고 물었더니 걸레를 하나 주시더군.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

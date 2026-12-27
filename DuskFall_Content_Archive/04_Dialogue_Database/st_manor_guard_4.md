# st_manor_guard_4 — 바르탄 병사

| 항목 | 내용 |
|---|---|
| 화자 | 바르탄 병사 / Vartan Guard |
| 인물 | [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_4.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_manor_guard_4.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_4.md)에게 말 걸기(칸 76,18) | 조건 없음(항상) | `data/maps/vartan_march.json:687` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_manor_guard_4.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「쉿. 박새가 투구 걸이에 집을 지었소.…"]
  n1["q0<br/>「잃어버렸다고 했소. 벌점 두 개요. 알…"]
  n0 -->|"1. 그럼 투구는요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_manor_guard_4.json:12` · 화자 바르탄 병사

> 「[whisper]쉿. 박새가 투구 걸이에 집을 지었소. 대장이 오면 치우라고 할 텐데, 알이 네 개요.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 투구는요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_manor_guard_4.json:39` · 화자 바르탄 병사

> 「잃어버렸다고 했소. 벌점 두 개요. 알 네 개에 벌점 두 개면 싸지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

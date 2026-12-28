# st_greyear_0 — 사슬에 묶인 회색귀

| 항목 | 내용 |
|---|---|
| 화자 | 사슬에 묶인 회색귀 / Chained Greyear |
| 인물 | [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_0.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_greyear_0.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_0.md)에게 말 걸기(칸 102,22) | `goblins_sold` | `data/maps/vartan_march.json:704` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_greyear_0.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>고블린이 당신의 신발 끝만 봅니다. 「……"]
  n1["q0<br/>「미안, 못 먹는다.」 고블린이 사슬을 …"]
  n0 -->|"1. 미안하다."| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_greyear_0.json:12` · 화자 사슬에 묶인 회색귀

> 고블린이 당신의 신발 끝만 봅니다. 「…너. 봤다. 움푹 땅에서. 너, 우리 불에 손 쬐었다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 미안하다. | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `19` |
| 2 | (아무 말도 하지 않는다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_greyear_0.json:39` · 화자 사슬에 묶인 회색귀

> 「미안, 못 먹는다.」 고블린이 사슬을 끌어 등을 돌립니다. 등에는 채찍 자국이 두 줄 나 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (아무 말도 하지 않는다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

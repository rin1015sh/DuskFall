# st_tithe_guard_a — 바르탄 병사

| 항목 | 내용 |
|---|---|
| 화자 | 바르탄 병사 / Vartan Guard |
| 인물 | [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_0.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/st_tithe_guard_a.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_0.md)에게 말 걸기(칸 105,90) | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | `data/maps/vartan_march.json:293` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_0.md)에게 말 걸기(칸 111,89) | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | `data/maps/vartan_march.json:313` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_tithe_guard_a.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「구경거리 아니오. 가던 길 가시오.」 …"]
  n1["q0<br/>「…저기 셋째 줄 여자가 우리 동네 빵집…"]
  n0 -->|"1. 왜 등지고 서 있어요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_tithe_guard_a.json:12` · 화자 바르탄 병사

> 「[stern]구경거리 아니오. 가던 길 가시오.[/stern]」 병사는 묶인 사람들을 등지고 서 있습니다. 한 번도 돌아보지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 등지고 서 있어요? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_tithe_guard_a.json:39` · 화자 바르탄 병사

> 「…저기 셋째 줄 여자가 우리 동네 빵집 딸이오. 됐소?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

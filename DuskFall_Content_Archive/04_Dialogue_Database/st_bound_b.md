# st_bound_b — 묶인 피난민

| 항목 | 내용 |
|---|---|
| 화자 | 묶인 피난민 / Bound Refugee |
| 인물 | [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_1.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_bound_b.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_1.md)에게 말 걸기(칸 120,88) | 꺼짐(`act1_refugees_given`) | `data/maps/vartan_march.json:318` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_1.md)에게 말 걸기(칸 120,98) | 꺼짐(`act1_refugees_given`) | `data/maps/vartan_march.json:395` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_bound_b.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「우리 집사람 못 보셨소? 줄 앞쪽에 있…"]
  n1["q0<br/>남자가 눈을 감고 숨을 내쉽니다. 「고맙…"]
  n0 -->|"1. (줄 앞쪽을 살핀다) 괜찮아 보여…"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_bound_b.json:12` · 화자 묶인 피난민

> 「우리 집사람 못 보셨소? 줄 앞쪽에 있을 텐데. 못 돌아보게 해서.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (줄 앞쪽을 살핀다) 괜찮아 보여요. | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지금은 지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_bound_b.json:39` · 화자 묶인 피난민

> 남자가 눈을 감고 숨을 내쉽니다. 「고맙소. 그럼 됐소. 앞을 보고 걸을 수 있겠소.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지금은 지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

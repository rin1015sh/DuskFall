# st_mill_refugee_1 — 피난민

| 항목 | 내용 |
|---|---|
| 화자 | 피난민 / Refugee |
| 인물 | [피난민](../03_NPC_Database/amber_fields__mill_refugee_1.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_mill_refugee_1.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [피난민](../03_NPC_Database/amber_fields__mill_refugee_1.md)에게 말 걸기(칸 12,110) | `act1_refugees_saved` | `data/maps/amber_fields.json:871` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_mill_refugee_1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「여기 담에 금 그어도 되죠? 애 키 재…"]
  n1["q0<br/>「모르죠, 전에 게 없으니까. 여기서부터…"]
  n0 -->|"1. 얼마나 컸어요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_mill_refugee_1.json:12` · 화자 피난민

> 「여기 담에 금 그어도 되죠? 애 키 재려고요. 저번 건 문짝째 두고 와서.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 얼마나 컸어요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_mill_refugee_1.json:39` · 화자 피난민

> 「모르죠, 전에 게 없으니까. 여기서부터 다시 크는 걸로 치려고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

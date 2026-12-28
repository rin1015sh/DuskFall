# st_debt_monk — 저녁의 집 수사

| 항목 | 내용 |
|---|---|
| 화자 | 저녁의 집 수사 / Brother of Evening |
| 인물 | [저녁의 집 수사](../03_NPC_Database/amber_fields__debt_0.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_debt_monk.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/amber_fields__debt_0.md)에게 말 걸기(칸 50,88) | `act1_odric_blackmailed` | `data/maps/amber_fields.json:1205` |
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/amber_fields__debt_0.md)에게 말 걸기(칸 50,93) | `act1_odric_blackmailed` | `data/maps/amber_fields.json:1216` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_debt_monk.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「바르탄 영주께서 약속을 물리셨다지요. …"]
  n1["q0<br/>「빈 그릇을 오래 두면 금이 갑니다.」 …"]
  n0 -->|"1. 다른 사람으로 채우려고?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_debt_monk.json:12` · 화자 저녁의 집 수사

> 「바르탄 영주께서 약속을 물리셨다지요. 저희는 원망하지 않습니다. 다만 열 자리를 비워 두고 왔으니, 빈자리를 보러 나온 것뿐입니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 다른 사람으로 채우려고? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_debt_monk.json:39` · 화자 저녁의 집 수사

> 「빈 그릇을 오래 두면 금이 갑니다.」 수사는 그 말을 외운 것처럼 합니다. 손은 소매 속에 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

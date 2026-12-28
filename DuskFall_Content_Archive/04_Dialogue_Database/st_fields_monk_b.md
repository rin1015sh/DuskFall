# st_fields_monk_b — 저녁의 집 수사

| 항목 | 내용 |
|---|---|
| 화자 | 저녁의 집 수사 / Brother of Evening |
| 인물 | [저녁의 집 수사](../03_NPC_Database/amber_fields__house_monk_1.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_fields_monk_b.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/amber_fields__house_monk_1.md)에게 말 걸기(칸 26,42) | `act1_refugees_given` | `data/maps/amber_fields.json:939` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_fields_monk_b.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「혹시 노래 아십니까? 자장가요. 쉼터에…"]
  n1["q0<br/>수사가 눈을 감고 따라 부릅니다. 한 음…"]
  n0 -->|"1. 하나 알려 줄게요. (흥얼거린다)"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_fields_monk_b.json:12` · 화자 저녁의 집 수사

> 「혹시 노래 아십니까? 자장가요. 쉼터에서 매일 부르는데 제가 아는 게 둘뿐이라, 이제 제가 먼저 잠이 옵니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하나 알려 줄게요. (흥얼거린다) | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_fields_monk_b.json:39` · 화자 저녁의 집 수사

> 수사가 눈을 감고 따라 부릅니다. 한 음을 틀렸는데 그쪽이 더 낫습니다. 「셋이네요. 이제 셋입니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

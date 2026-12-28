# st_bors_mill — 보르스 데일

| 항목 | 내용 |
|---|---|
| 화자 | 보르스 데일 / Bors Dale |
| 인물 | [보르스 데일](../03_NPC_Database/bors.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | indifferent |
| 규모 | 노드 3 · 선택지 7(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/3 방문 |
| 원본 | `data/dialogues/st_bors_mill.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [보르스 데일](../03_NPC_Database/bors.md)에게 말 걸기(칸 40,120) | `act1_refugees_saved` 그리고 `torvan_captain_spared` | `data/maps/amber_fields.json:850` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_bors_mill.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「뭘 봐. 물이야, 물. 냄새 맡아 봐.…"]
  n1["q0<br/>「하르크 그놈이 안 죽이고 갔잖아. 그럼…"]
  n2["q1<br/>「거기 가면 안 아프다며. …안 아프면 …"]
  n0 -->|"1. 끊은 거예요?"| n1
  n0 -->|"2. 저녁의 집엔 안 가요?"| n2
  n1 -->|"1. 저녁의 집엔 안 가요?"| n2
  n2 -->|"1. 끊은 거예요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_bors_mill.json:12` · 화자 보르스 데일

> 「[grin]뭘 봐. 물이야, 물. 냄새 맡아 봐. 염병, 나도 못 믿겠어.[/grin]」 보르스가 술병을 흔듭니다. 정말로 물입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 끊은 거예요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | 저녁의 집엔 안 가요? | — | → [q1](#node-q1) | 구현 완료 — 엔진 실행 | `26` |
| 3 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `33` |

### node q0

`data/dialogues/st_bors_mill.json:46` · 화자 보르스 데일

> 「하르크 그놈이 안 죽이고 갔잖아. 그럼 살아야지, 어떡해. 간이 썩어도 물은 들어가더라.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 저녁의 집엔 안 가요? | — | → [q1](#node-q1) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `53` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `60` |

### node q1

`data/dialogues/st_bors_mill.json:73` · 화자 보르스 데일

> 「거기 가면 안 아프다며. [tired]…안 아프면 그날을 까먹을 것 같아서.[/tired] 됐고, 저리 가. 물맛 떨어져.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 끊은 거예요? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `80` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `87` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

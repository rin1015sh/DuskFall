# st_stillvale_1 — 고요골 사람

| 항목 | 내용 |
|---|---|
| 화자 | 고요골 사람 / Stillvale Villager |
| 인물 | [고요골 사람](../03_NPC_Database/amber_fields__stillvale_1.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_stillvale_1.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [고요골 사람](../03_NPC_Database/amber_fields__stillvale_1.md)에게 말 걸기(칸 78,114) | 조건 없음(항상) | `data/maps/amber_fields.json:1118` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_stillvale_1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「빗자루질하는 중이에요. 낙엽이 안 떨어…"]
  n1["q0<br/>「어머.」 여자가 나무를 올려다봅니다. …"]
  n0 -->|"1. 하나 떨어지면 어쩌려고요."| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_stillvale_1.json:12` · 화자 고요골 사람

> 「빗자루질하는 중이에요. 낙엽이 안 떨어지는데 왜 쓰냐고요? 안 쓸면 뭘 해요, 하루 종일 저녁인데.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하나 떨어지면 어쩌려고요. | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_stillvale_1.json:39` · 화자 고요골 사람

> 「[surprise]어머.[/surprise]」 여자가 나무를 올려다봅니다. 겁난 건지 기다리는 건지 모를 눈입니다. 「…그건 안 쓸고 둘래요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

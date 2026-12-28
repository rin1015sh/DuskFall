# st_crater_ally — 재망토 정찰병

| 항목 | 내용 |
|---|---|
| 화자 | 재망토 정찰병 / Ashcloak Scout |
| 인물 | [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_crater_ally.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md)에게 말 걸기(칸 100,30) | (`ashcloak_truce` 또는 `ashcloak_allied`) | `data/maps/amber_fields.json:1067` |
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md)에게 말 걸기(칸 108,28) | (`ashcloak_truce` 또는 `ashcloak_allied`) | `data/maps/amber_fields.json:1087` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_crater_ally.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「반쪽 해랑 나란히 서 있다니, 스승이 …"]
  n1["q0<br/>「조용하다. 구덩이 가장자리에서 돌을 던…"]
  n0 -->|"1. 앞쪽은 어때?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_crater_ally.json:12` · 화자 재망토 정찰병

> 「반쪽 해랑 나란히 서 있다니, 스승이 보면 무덤에서 나올 거다. 아, 무덤이 저 안에 있으니까 못 나오겠군. 멈춰 있어서.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 앞쪽은 어때? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_crater_ally.json:39` · 화자 재망토 정찰병

> 「조용하다. 구덩이 가장자리에서 돌을 던져 봤는데 떨어지는 소리가 아직 안 났다. 점심때 던졌다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

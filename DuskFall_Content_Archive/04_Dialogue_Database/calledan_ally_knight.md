# calledan_ally_knight — 재망토 기사

| 항목 | 내용 |
|---|---|
| 화자 | 재망토 기사 / Ashcloak Knight |
| 인물 | [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 1 · 선택지 0(조건 0, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 0/0 실행, 줄거리 시뮬레이션이 노드 1/1 방문 |
| 원본 | `data/dialogues/calledan_ally_knight.json` |
| 기획 메모(원본 note_ko) | act3_with_ashcloak — 정문 광장에 선 재망토 기사. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md)에게 말 걸기(칸 122,64) | `act3_with_ashcloak` | `data/maps/calledan.json:1474` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md)에게 말 걸기(칸 122,68) | `act3_with_ashcloak` | `data/maps/calledan.json:1475` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md)에게 말 걸기(칸 121,66) | `act3_with_ashcloak` | `data/maps/calledan.json:1476` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md)에게 말 걸기(칸 120,69) | `act3_with_ashcloak` | `data/maps/calledan.json:1477` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/calledan_ally_knight.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0(["greet<br/>「등불은 우리가 붙잡는다. 너희는 문만 …"])
  class n0 fin
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/calledan_ally_knight.json:13` · 화자 재망토 기사 · **대화 끝**

> 「[stern]등불은 우리가 붙잡는다. 너희는 문만 봐라. …카스가 이 자리에 섰어도 그렇게 말했을 거다.[/stern]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [greet](#node-greet) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

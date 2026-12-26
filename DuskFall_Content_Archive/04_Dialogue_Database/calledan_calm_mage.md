# calledan_calm_mage — 황혼 물든 마법사

| 항목 | 내용 |
|---|---|
| 화자 | 황혼 물든 마법사 / Dusk-Stained Mage |
| 인물 | [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 1 · 선택지 0(조건 0, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 0/0 실행, 줄거리 시뮬레이션이 노드 0/1 방문 |
| 원본 | `data/dialogues/calledan_calm_mage.json` |
| 기획 메모(원본 note_ko) | observatory_calmed — 같은 주문을 멈춘 천문원 마법사. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md)에게 말 걸기(칸 107,30) | `observatory_calmed` | `data/maps/calledan.json:1463` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md)에게 말 걸기(칸 117,31) | `observatory_calmed` | `data/maps/calledan.json:1464` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md)에게 말 걸기(칸 110,38) | `observatory_calmed` | `data/maps/calledan.json:1465` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/calledan_calm_mage.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0(["greet<br/>마법사가 자기 빈손을 내려다보고 있습니다…"])
  class n0 fin
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/calledan_calm_mage.json:13` · 화자 황혼 물든 마법사 · **대화 끝**

> 마법사가 자기 빈손을 내려다보고 있습니다. 15년 동안 주문의 모양대로 굽어 있던 손가락이 하나씩 펴집니다. 「[slow]…조용하군.[/slow] 내 머릿속이, 15년 만에. 서고는 열려 있소. 이름의 책은 1층 독서대에 있고. 왕께서 마지막으로 놓고 가신 자리 그대로요.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [greet](#node-greet) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

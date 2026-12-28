# st_obin_march — 오빈

| 항목 | 내용 |
|---|---|
| 화자 | 오빈 / Obin |
| 인물 | [오빈](../03_NPC_Database/vartan_march__obin.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_obin_march.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오빈](../03_NPC_Database/vartan_march__obin.md)에게 말 걸기(칸 71,95) | `tc_rebels_free` | `data/maps/vartan_march.json:561` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_obin_march.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>오빈이 두 손목을 번갈아 주무르고 있습니…"]
  n1["q0<br/>「먹고, 자고, 자다 깨요. 깨면 젠트가…"]
  n0 -->|"1. 몸은 좀 어때요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_obin_march.json:12` · 화자 오빈

> 오빈이 두 손목을 번갈아 주무르고 있습니다. 쇠고랑 자국이 아직 파랗습니다. 「밖은 바람이 부네요. 당연한 건데. 안에서는 그게 그렇게 생각이 안 나더라고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 몸은 좀 어때요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_obin_march.json:39` · 화자 오빈

> 「먹고, 자고, 자다 깨요. 깨면 젠트가 옆에 있나 발로 차 봐요. 걔도 저를 차고요. 둘 다 멍투성이예요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

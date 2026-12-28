# st_jent_march — 젠트

| 항목 | 내용 |
|---|---|
| 화자 | 젠트 / Jent |
| 인물 | [젠트](../03_NPC_Database/vartan_march__jent.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_jent_march.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [젠트](../03_NPC_Database/vartan_march__jent.md)에게 말 걸기(칸 69,93) | `tc_rebels_free` | `data/maps/vartan_march.json:573` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_jent_march.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「오빈이 또 멍 얘기 했죠? 제가 더 세…"]
  n1["q0<br/>「목수 일이요. 여기 천막 기둥이 다 엉…"]
  n0 -->|"1. 앞으로 어쩔 거예요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_jent_march.json:12` · 화자 젠트

> 「오빈이 또 멍 얘기 했죠? 제가 더 세게 찬 거 맞아요. 걔는 한 번에 안 깨거든요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 앞으로 어쩔 거예요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_jent_march.json:39` · 화자 젠트

> 「목수 일이요. 여기 천막 기둥이 다 엉망이에요. 고랑 차고 돌 나를 때 계속 생각했어요. 나가면 뭐든 똑바로 세워야지, 하고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

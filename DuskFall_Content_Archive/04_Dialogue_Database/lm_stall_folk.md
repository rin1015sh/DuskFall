# lm_stall_folk — 빚꾼 장사꾼

| 항목 | 내용 |
|---|---|
| 화자 | 빚꾼 장사꾼 / Debtor Stallkeeper |
| 인물 | [빚꾼 장사꾼](../03_NPC_Database/lent_market__stall_folk.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 1 · 선택지 2(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 1/1 방문 |
| 원본 | `data/dialogues/lm_stall_folk.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [빚꾼 장사꾼](../03_NPC_Database/lent_market__stall_folk.md)에게 말 걸기(칸 40,41) | `lm_market_freed` | `data/maps/lent_market.json:168` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [a](#node-a) | `data/dialogues/lm_stall_folk.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["a<br/>「모래는 안 팔아요. 나머지는 다 팔고.…"]
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node a

`data/dialogues/lm_stall_folk.json:8` · 화자 빚꾼 장사꾼

> 「모래는 안 팔아요. 나머지는 다 팔고. 외상도 돼요. 이자는 없고, 이름만 적어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 외상 말고, 돈 내고 살게요. 보여 줘요. | — | 상점 열기: 빚꾼들의 장 / 대화 끝 | 구현 완료 — 엔진 실행 | `8` |
| 2 | 장사 잘되길 바랄게요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `8` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

# st_gob_kid_c — 고블린 아이

| 항목 | 내용 |
|---|---|
| 화자 | 고블린 아이 / Goblin Child |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/st_gob_kid_c.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 그 자리의 사람에게 말 걸기(칸 12,47) | 조건 없음(항상) | `data/maps/frozen_ford.json:310` |
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 그 자리의 사람에게 말 걸기(칸 10,46) | 조건 없음(항상) | `data/maps/frozen_ford.json:370` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_gob_kid_c.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「쉿. 나 자는 거야. 할매가 보면 눈 …"]
  n1["q0<br/>「그럼 안 잘래.」 아이가 벙어리장갑 낀…"]
  n0 -->|"1. 안 봐."| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_gob_kid_c.json:12` · 화자 고블린 아이

> 「쉿. 나 자는 거야. 할매가 보면 눈 감아야 돼. 지금 봐?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안 봐. | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_gob_kid_c.json:39` · 화자 고블린 아이

> 「그럼 안 잘래.」 아이가 벙어리장갑 낀 손을 내밀어 당신의 손가락을 쥐어 봅니다. 장갑에는 엄지가 두 개 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

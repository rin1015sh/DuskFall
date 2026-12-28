# st_held_a — 붙들린 숯쟁이

| 항목 | 내용 |
|---|---|
| 화자 | 붙들린 숯쟁이 / Held Charcoal Burner |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/st_held_a.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 그 자리의 사람에게 말 걸기(칸 109,12) | 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`) | `data/maps/charcoal_wood.json:228` |
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 그 자리의 사람에게 말 걸기(칸 113,12) | 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`) | `data/maps/charcoal_wood.json:238` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_held_a.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>아이가 숯검정 묻은 손으로 제 코를 문질…"]
  n1["q0<br/>「네.」 대답이 밥 얘기보다 훨씬 빠릅니…"]
  n0 -->|"1. 집에 가고 싶어?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_held_a.json:12` · 화자 붙들린 숯쟁이

> 아이가 숯검정 묻은 손으로 제 코를 문질러 콧수염을 하나 더 그립니다. 「여기 밥은 많이 줘요. 엄마 밥보다 많아요. 엄마한텐 말하지 마요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 집에 가고 싶어? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_held_a.json:39` · 화자 붙들린 숯쟁이

> 「네.」 대답이 밥 얘기보다 훨씬 빠릅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

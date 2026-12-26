# lg_face_dorna — 서기 도르나

| 항목 | 내용 |
|---|---|
| 화자 | 서기 도르나 / Dorna the Clerk |
| 인물 | [서기 도르나](../03_NPC_Database/lg_dorna.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 1 · 선택지 1(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 1/1 실행, 줄거리 시뮬레이션이 노드 0/1 방문 |
| 원본 | `data/dialogues/lg_face_dorna.json` |
| 기획 메모(원본 note_ko) | 광장의 얼굴 — 풀어 준 사람만 선다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)에게 말 걸기(칸 87,80) | `lg_home` 그리고 `lg_free_dorna` | `data/maps/calledan.json:1490` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_face_dorna.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>도르나가 분수 턱에 종이를 펴 놓고 무언…"]
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_face_dorna.json:9` · 화자 서기 도르나

> 도르나가 분수 턱에 종이를 펴 놓고 무언가를 쓰고 있습니다. 묶여 있던 손목에는 천을 감았습니다. 「아홉 번째 사본이에요. 이번엔 숨기지 않고 쓰려고요. 구경하셔도 됩니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 틀린 글자 나오면 말해 줄게요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

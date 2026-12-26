# lg_face_havel — 재망토 하벨

| 항목 | 내용 |
|---|---|
| 화자 | 재망토 하벨 / Havel of the Ashcloaks |
| 인물 | [재망토 하벨](../03_NPC_Database/lg_havel.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 1 · 선택지 1(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 1/1 실행, 줄거리 시뮬레이션이 노드 0/1 방문 |
| 원본 | `data/dialogues/lg_face_havel.json` |
| 기획 메모(원본 note_ko) | 광장의 얼굴 — 풀어 준 사람만 선다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)에게 말 걸기(칸 67,79) | `lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`) | `data/maps/calledan.json:1487` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_face_havel.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>하벨이 분수에 등을 기대고 광장의 문을 …"]
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_face_havel.json:9` · 화자 재망토 하벨

> 하벨이 분수에 등을 기대고 광장의 문을 하나씩 살펴보다가, 해시계탑에서 눈을 멈춥니다. 「[sad]저기, 열렸소. 저기도 열렸소. 닫힌 게 하나 남았소. …[slow]딸을 찾았소.[/slow] 빵을 굽더군. 손이 나보다 거칠었소. 나를 보고 웃었고.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 빵, 남겨 두라고 해 줘요. 저 문 열고 먹으러 갈게요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

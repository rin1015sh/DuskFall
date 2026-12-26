# lg_face_siena — 노래꾼 시에나

| 항목 | 내용 |
|---|---|
| 화자 | 노래꾼 시에나 / Siena the Singer |
| 인물 | [노래꾼 시에나](../03_NPC_Database/lg_siena.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 1 · 선택지 1(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 1/1 실행, 줄거리 시뮬레이션이 노드 0/1 방문 |
| 원본 | `data/dialogues/lg_face_siena.json` |
| 기획 메모(원본 note_ko) | 광장의 얼굴 — 풀어 준 사람만 선다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)에게 말 걸기(칸 72,81) | `lg_home` 그리고 `lg_free_siena` | `data/maps/calledan.json:1488` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_face_siena.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>시에나가 분수 가에 앉아 노래하고 있습니…"]
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_face_siena.json:9` · 화자 노래꾼 시에나

> 시에나가 분수 가에 앉아 노래하고 있습니다. 노랫소리가 굳은 사람들 사이를 지나 광장 끝까지 퍼집니다. 이윽고 금지됐던 끝 소절, '[wave]아침에 보자[/wave]'까지 다 부릅니다. 「[smile]다 불렀어요. 그런데 아무도 안 잡아가네요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 번 더 불러 줘요. 이번엔 저도 따라 부르게. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

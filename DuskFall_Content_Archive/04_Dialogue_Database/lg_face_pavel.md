# lg_face_pavel — 빵장수 파벨

| 항목 | 내용 |
|---|---|
| 화자 | 빵장수 파벨 / Pavel the Baker |
| 인물 | [빵장수 파벨](../03_NPC_Database/lg_pavel.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 1 · 선택지 1(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 1/1 실행, 줄거리 시뮬레이션이 노드 0/1 방문 |
| 원본 | `data/dialogues/lg_face_pavel.json` |
| 기획 메모(원본 note_ko) | 광장의 얼굴 — 풀어 준 사람만 선다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)에게 말 걸기(칸 90,78) | `lg_home` 그리고 `lg_free_pavel` 그리고 `lg_pavel_turned` | `data/maps/calledan.json:1492` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_face_pavel.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>파벨이 광장 끝에 혼자 떨어져 서 있습니…"]
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_face_pavel.json:9` · 화자 빵장수 파벨

> 파벨이 광장 끝에 혼자 떨어져 서 있습니다. 손에 밀가루가 묻은 걸 보니 다시 빵을 굽는 모양입니다. 「[sad]다섯 사람한테 말했어요. 미로는 물통을 걷어찼고, 시에나는 아무 말 안 했고, 하벨은 빵을 달라더군요. [slow]그게 제일 힘들었어요.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 다섯 번 다 했네요. 도망 안 가고. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

# lg_face_miro — 심부름꾼 미로

| 항목 | 내용 |
|---|---|
| 화자 | 심부름꾼 미로 / Miro the Runner |
| 인물 | [심부름꾼 미로](../03_NPC_Database/lg_miro.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 1 · 선택지 1(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 1/1 실행, 줄거리 시뮬레이션이 노드 0/1 방문 |
| 원본 | `data/dialogues/lg_face_miro.json` |
| 기획 메모(원본 note_ko) | 광장의 얼굴 — 풀어 준 사람만 선다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)에게 말 걸기(칸 62,78) | `lg_home` 그리고 `lg_free_miro` | `data/maps/calledan.json:1489` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_face_miro.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>똑똑똑. 미로가 기둥을 두드리는 소리입니…"]
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_face_miro.json:9` · 화자 심부름꾼 미로

> 똑똑똑. 미로가 기둥을 두드리는 소리입니다. 그러고는 굳어 버린 사람들을 한 명씩 찾아다니며 어깨를 살살 두드립니다. 「[smile]혹시 안에서 듣고 있을까 봐요. 들리는 건 중요하거든요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (옆 사람 어깨를 같이 두드린다. 똑똑똑) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

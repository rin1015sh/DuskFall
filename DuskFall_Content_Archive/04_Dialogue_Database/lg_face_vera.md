# lg_face_vera — 등지기 베라

| 항목 | 내용 |
|---|---|
| 화자 | 등지기 베라 / Vera the Lamp-Keeper |
| 인물 | [등지기 베라](../03_NPC_Database/lg_vera.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 1 · 선택지 1(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 1/1 실행, 줄거리 시뮬레이션이 노드 0/1 방문 |
| 원본 | `data/dialogues/lg_face_vera.json` |
| 기획 메모(원본 note_ko) | 광장의 얼굴 — 풀어 준 사람만 선다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)에게 말 걸기(칸 84,81) | `lg_home` 그리고 `lg_free_vera` 그리고 꺼짐(`lg_fled`) | `data/maps/calledan.json:1491` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_face_vera.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>베라가 광장의 꺼진 등들을 올려다보고 있…"]
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_face_vera.json:9` · 화자 등지기 베라

> 베라가 광장의 꺼진 등들을 올려다보고 있습니다. 손안에서는 부싯돌이 달그락거립니다. 「[smile]켤까 말까 하던 참이야. 마흔 해 만에 내가 정해도 되는 등이거든. 조금 더 어두운 채로 두지, 뭐. 예쁘잖아.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (같이 올려다본다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

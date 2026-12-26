# lg_well — 마른 우물

| 항목 | 내용 |
|---|---|
| 화자 | 마른 우물 / The Dry Well |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 3 · 선택지 4(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 2/3 방문 |
| 원본 | `data/dialogues/lg_well.json` |
| 기획 메모(원본 note_ko) | 서문 탑 마당에 처음 들어서면 한 번 — sq_gaolbreak의 발견. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [왕도 칼레단](../02_World_and_Maps/calledan.md) 구역 「west_gate_tower_yard」(`west_gate_tower_yard`) | 꺼짐(`lg_gate_up`) | `data/dialogues/lg_well.json:8` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [start](#node-start) | `data/dialogues/lg_well.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["start<br/>탑 마당 한쪽에 우물이 있습니다. 두레박…"]
  n1["answer<br/>당신이 돌을 두드리자 아래에서 나던 소리…"]
  n2["listen<br/>귀를 기울여 보니 소리는 지치지도 않고 …"]
  n0 -->|"1. (돌을 세 번 두드려 답한다)"| n1
  n0 -->|"2. (귀만 기울인다)"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node start

`data/dialogues/lg_well.json:11` · 화자 마른 우물

> 탑 마당 한쪽에 우물이 있습니다. 두레박은 없는데 밧줄만 새것입니다. 가까이 다가서자 발밑에서 무슨 소리가 올라옵니다. [b]똑똑똑.[/b] 잠깐 쉬었다가 또, 똑똑똑. 누가 아래에서 두드리는 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (돌을 세 번 두드려 답한다) | — | → [answer](#node-answer) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 2 | (귀만 기울인다) | — | → [listen](#node-listen) | 구현 완료 — 엔진 실행 | `11` |

### node answer

`data/dialogues/lg_well.json:12` · 화자 마른 우물

> 당신이 돌을 두드리자 아래에서 나던 소리가 뚝 멎습니다. 바람이 마당을 한 바퀴 돌 만큼 조용하더니, 이번에는 딱 한 번 들립니다. [whisper]똑.[/whisper] 아주 살살 두드린 소리입니다. 울음을 참느라 손에 힘이 안 들어가는 것 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (밧줄을 살핀다) | — | 깃발 켬: [`lg_knock`](../10_World_State_and_Flags/flags_klmn.md#lg_knock) / 깃발 켬: [`lg_answered`](../10_World_State_and_Flags/flags_klmn.md#lg_answered) / 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

### node listen

`data/dialogues/lg_well.json:13` · 화자 마른 우물

> 귀를 기울여 보니 소리는 지치지도 않고 이어집니다. 박자도 아주 고릅니다. 하루 이틀 두드린 솜씨가 아닌 것 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (밧줄을 살핀다) | — | 깃발 켬: [`lg_knock`](../10_World_State_and_Flags/flags_klmn.md#lg_knock) / 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 토르방 하르크 | 조건 없음(항상) | 저건 전장에서 치는 거다. 생존자 있음. 내려간다. | `data/dialogues/lg_well.json:9` |
| 사이라 벨 | 조건 없음(항상) | 이 우물, 마른 거 아니야. 왕이 밑에 뭘 넣고 덮은 거지. 단장님이 그랬는데… 아니다. 밧줄 줘. | `data/dialogues/lg_well.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lg_knock`](../10_World_State_and_Flags/flags_klmn.md#lg_knock) | 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 시작<br>퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 listen |
| [`lg_answered`](../10_World_State_and_Flags/flags_klmn.md#lg_answered) | ⚠ 쓰는 곳 없음 |

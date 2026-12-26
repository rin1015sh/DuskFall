# lm_arrive — 하루장터

| 항목 | 내용 |
|---|---|
| 화자 | 하루장터 / The Lent Market |
| 인물 | [다리야](../03_NPC_Database/dariya.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 2(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/lm_arrive.json` |
| 기획 메모(원본 note_ko) | 장마당에 들어서면 한 번 — 빚꾼 다리야를 먼저 보여 준다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [하루장터](../02_World_and_Maps/lent_market.md) 구역 「하루장터」(`plaza`) | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_met`) | `data/dialogues/lm_arrive.json:8` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [start](#node-start) | `data/dialogues/lm_arrive.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["start<br/>담장 안으로 들어서자 갑자기 시끄러워집니…"]
  n1["carry<br/>누군가 제 몸만 한 사람을 업고 등에서 …"]
  n0 -->|"1. (등 밑의 사람들을 본다)"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node start

`data/dialogues/lm_arrive.json:11` · 화자 하루장터

> 담장 안으로 들어서자 갑자기 시끄러워집니다. 물건값을 깎는 소리, 망치 소리, 아이 우는 소리가 한꺼번에 들려옵니다. 이 평원에서 며칠 만에 듣는, 제 빠르기로 나는 소리입니다. 다만 모래등 밑에서만 그런 모양입니다. 등과 등 사이를 지날 때마다 당신의 무릎이 조금씩 무거워집니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (등 밑의 사람들을 본다) | — | → [carry](#node-carry) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |

### node carry

`data/dialogues/lm_arrive.json:12` · 화자 하루장터

> 누군가 제 몸만 한 사람을 업고 등에서 등으로 걸어가고 있습니다. 업힌 이의 손이 어깨에서 미끄러지는데, 떨어지는 것이 이상할 만큼 느립니다. 업은 이는 멈춰 서서 그 손을 어깨에 다시 올려 주고는 여인숙 쪽으로 갑니다. 한두 번 해 본 솜씨가 아닌 것 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (여인숙을 눈여겨봐 둔다) | — | 깃발 켬: [`lm_seen_carry`](../10_World_State_and_Flags/flags_klmn.md#lm_seen_carry) / 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 티스 마르로우 | 조건 없음(항상) | 시간이 돈이라더니, 여긴 진짜로 가격표를 붙여 놨네. | `data/dialogues/lm_arrive.json:9` |
| 브루나 오스케 | 조건 없음(항상) | 저 등 좀 봐요, 심지가 없어요. 장례도 마지막엔 등을 끄는데, 여긴 끄는 법을 아예 빼고 만들었나 봐요. | `data/dialogues/lm_arrive.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lm_seen_carry`](../10_World_State_and_Flags/flags_klmn.md#lm_seen_carry) | 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 시작<br>퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 carry |

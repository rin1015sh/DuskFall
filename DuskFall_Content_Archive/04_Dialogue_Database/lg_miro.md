# lg_miro — 심부름꾼 미로

| 항목 | 내용 |
|---|---|
| 화자 | 심부름꾼 미로 / Miro the Runner |
| 인물 | [심부름꾼 미로](../03_NPC_Database/lg_miro.md) |
| 상태 | **구현 완료** |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 7(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/5 방문 |
| 원본 | `data/dialogues/lg_miro.json` |
| 기획 메모(원본 note_ko) | 우물을 두드린 사람. 길 셋(쪽문·토사 물길·감개)을 알려 준다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)에게 말 걸기(칸 41,7) | 꺼짐(`lg_free_miro`) 그리고 꺼짐(`dead_lg_miro`) | `data/maps/lightless_gaol.json:91` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lg_met_miro` | [again](#node-again) | `data/dialogues/lg_miro.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_miro.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lg_met_miro "| n4
  n0["greet<br/>열여섯쯤 되어 보이는 심부름꾼이 창살에 …"]
  n1["heard<br/>미로가 창살에서 이마를 떼자 쇠에 눌린 …"]
  n2["why<br/>「편지요. 도르나 누나, 아니 서기님이 …"]
  n3["way<br/>「마당 동쪽 쪽문이요. 열쇠는 초소 열쇠…"]
  n4["again<br/>「여섯이에요. 셋은 이 층, 도르나 님은…"]
  n0 -->|"1. 들었어. 그래서 온 거야."| n1
  n0 -->|"2. 너는 왜 잡혔어?"| n2
  n1 -->|"1. 배수로 가는 길 알아?"| n3
  n2 -->|"1. 빵장수면, 파벨?"| n3
  n2 -->|"2. 잘 돌렸어. 배수로 가는 길은 알…"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_miro.json:10` · 화자 심부름꾼 미로

> 열여섯쯤 되어 보이는 심부름꾼이 창살에 이마를 바짝 대고 있습니다. 당신이 오는 소리를 듣고 기다린 모양입니다. 「[grin]똑똑똑, 들었죠? 내가 쳤어요. 사슬이 우물까지는 닿거든요. 거기서 딱 멈춰요. 더럽게 딱.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 들었어. 그래서 온 거야. | — | → [heard](#node-heard) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 너는 왜 잡혔어? | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `10` |

### node heard

`data/dialogues/lg_miro.json:11` · 화자 심부름꾼 미로

> 미로가 창살에서 이마를 떼자 쇠에 눌린 자국이 두 줄 남아 있습니다. 「[surprise]…진짜요? [tremble]진짜 들렸어요?[/tremble] 나 이제 그냥 버릇으로 치던 건데. 자다가도 쳤는데.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 배수로 가는 길 알아? | — | → [way](#node-way) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |

### node why

`data/dialogues/lg_miro.json:12` · 화자 심부름꾼 미로

> 「편지요. 도르나 누나, 아니 서기님이 판결문을 베껴서 줬어요. 여덟 통. 일곱은 돌렸어요. 마지막 집에서 빵장수 아저씨를 만났고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 빵장수면, 파벨? | — | → [way](#node-way)<br>깃발 켬: [`lg_pavel_ink`](../10_World_State_and_Flags/flags_klmn.md#lg_pavel_ink)<br>대답(도착 글 대신): 「네, 파벨 아저씨요. 아저씨도 여기 있어요. 배수로는 마당 동쪽 쪽문이요. 열쇠는 초소 열쇠판에 있고요. 아니면 물 감옥 뒤 토사 물길. 수문은 물 건너 감개로 올리는데, 엄청 시끄러워요. 돌리는 사람은 뒤에 남고. 그래서 아무도 못 나갔어요.」 | 구현 완료 — 엔진 실행 | `12` |
| 2 | 잘 돌렸어. 배수로 가는 길은 알아? | — | → [way](#node-way) | 구현 완료 — 엔진 실행 | `12` |

### node way

`data/dialogues/lg_miro.json:13` · 화자 심부름꾼 미로

> 「마당 동쪽 쪽문이요. 열쇠는 초소 열쇠판에 있고요. 아니면 물 감옥 뒤 토사 물길. 수문은 물 건너 감개로 올리는데, 엄청 시끄러워요. 돌리는 사람은 뒤에 남고. 그래서 아무도 못 나갔어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이번엔 우리가 남아서 돌릴게. | — | 깃발 켬: [`lg_met_miro`](../10_World_State_and_Flags/flags_klmn.md#lg_met_miro) / 깃발 켬: [`lg_drain_known`](../10_World_State_and_Flags/flags_klmn.md#lg_drain_known) / 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

### node again

`data/dialogues/lg_miro.json:14` · 화자 심부름꾼 미로

> 「여섯이에요. 셋은 이 층, 도르나 님은 위, 베라 할머… 베라 님은 아래. 파벨 아저씨까지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 조금만 더 있어. 금방 올게. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lg_pavel_ink`](../10_World_State_and_Flags/flags_klmn.md#lg_pavel_ink) | 대화 [lg_pavel/greet](../04_Dialogue_Database/lg_pavel.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [lg_pavel/again](../04_Dialogue_Database/lg_pavel.md#node-again) 선택지 2 — 선택지 조건 |
| [`lg_met_miro`](../10_World_State_and_Flags/flags_klmn.md#lg_met_miro) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_miro` — 장치 사용 조건<br>퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 six |
| [`lg_drain_known`](../10_World_State_and_Flags/flags_klmn.md#lg_drain_known) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `storm_winch` — 장치 사용 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 변화 `lg_drain_known` — 맵 변화: mark<br>퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 gate |

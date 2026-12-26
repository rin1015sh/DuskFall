# dream_garden_1 — 정원의 노인

| 항목 | 내용 |
|---|---|
| 화자 | 정원의 노인 / Old Man in the Garden |
| 인물 | [베스페론](../03_NPC_Database/vesperon.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 8 · 선택지 12(조건 1, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 12/12 실행, 줄거리 시뮬레이션이 노드 7/8 방문 |
| 원본 | `data/dialogues/dream_garden_1.json` |
| 기획 메모(원본 note_ko) | [1-07] 첫 긴 휴식의 꿈. 정원의 노인(베스페론 — 이름 없음). 낙인 첫 수락/거부(B1-4). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 우선순위 10 | 꺼짐(`dream1_seen`) | `data/dialogues/dream_garden_1.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/dream_garden_1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>저녁 빛이 든 정원입니다. 떨어지던 꽃잎…"]
  n1["where<br/>「정원이란다. 아주 오래된 정원인데, 해…"]
  n2["who<br/>「늙은이지. 보다시피 정원 일을 하는. …"]
  n3["mark<br/>「그건 병이 아니란다. 너는 아픈 게 아…"]
  n4["cost<br/>노인이 웃습니다. 「대가라. 젊은 사람들…"]
  n5(["accept<br/>「그래, 착하구나.」 당신 손등의 반원이…<br/>⚑mark_spread_1<br/>⚑dream1_seen"])
  class n5 fin
  n6(["refuse<br/>노인은 섭섭한 기색 없이 손을 거둡니다.…<br/>⚑mark_refused_1<br/>⚑dream1_seen"])
  class n6 fin
  n7["flower<br/>노인이 꽃을 더 꼭 감쌉니다. 「놓으면 …"]
  n0 -->|"1. 여기가 어디예요?"| n1
  n0 -->|"2. 날 기다린 것처럼 말하네요. 누구…"| n2
  n0 -->|"3. 내 손에 이거, 당신이 한 거예요…"| n3
  n0 -->|"🔒4. 그 꽃, 놓아 주세요. 벌써 졌어…"| n7
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n3 -->|"1. (손을 잡는다) 어떻게 쓰는 건지…"| n5
  n3 -->|"2. (손을 뺀다) 내 것도 아닌 힘은…"| n6
  n3 -->|"3. 공짜로 주는 것치고는 너무 다정한…"| n4
  n4 -->|"1. (그래도 손을 잡는다)"| n5
  n4 -->|"2. (손을 뺀다) 내 몸엔 내가 있을…"| n6
  n7 -->|"1. …그럼 내 손의 이건요? 이것도 …"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/dream_garden_1.json:19` · 화자 정원의 노인

> 저녁 빛이 든 정원입니다. 떨어지던 꽃잎들이 공중에 그대로 멈춰 있습니다. 백발의 노인이 시든 꽃 하나를 두 손으로 받치고 앉아 있다가, 당신을 보고 고개를 듭니다. 「[smile]아, 왔구나. 이리 와서 앉거라. [wave]여기서는 아무것도 서두르지 않아도 된단다.[/wave][/smile]」

자동 판정(숨은 굴림) 통찰 DC 14 성공 → 태그 [`dream_old_man_sad`](../10_World_State_and_Flags/flags_def.md#dream_old_man_sad), 덧붙는 글:

> 노인은 꽃에 물을 주지도, 볕 쪽으로 돌려 주지도 않습니다. 꽃잎 밑에 두 손을 받치고, 그저 떨어지지 않게 막고만 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기가 어디예요? | — | → [where](#node-where) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `38` |
| 2 | 날 기다린 것처럼 말하네요. 누구세요? | — | → [who](#node-who) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `45` |
| 3 | 내 손에 이거, 당신이 한 거예요? | — | → [mark](#node-mark) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `52` |
| 4 | 그 꽃, 놓아 주세요. 벌써 졌어요. | `dream_old_man_sad` | → [flower](#node-flower) | 구현 완료 — 엔진 실행 | `59` |

### node where

`data/dialogues/dream_garden_1.json:71` · 화자 정원의 노인

> 「정원이란다. 아주 오래된 정원인데, 해가 제일 고울 때 멈추어서 그 뒤로는 한 번도 저물지 않았지. 너는 많이 피곤해 보이는구나. 하기야 여기 오는 아이들은 다들 그렇더라.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `78` |

### node who

`data/dialogues/dream_garden_1.json:87` · 화자 정원의 노인

> 「[smile]늙은이지. 보다시피 정원 일을 하는. 이름은, 글쎄, 이름 같은 것은 다 끝난 사람들 묘비에나 새기는 것이라서 아직 끝나지 않은 나는 쓸 일이 별로 없단다.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `94` |

### node mark

`data/dialogues/dream_garden_1.json:103` · 화자 정원의 노인

> 「그건 병이 아니란다. 너는 아픈 게 아니라 [gold]남겨진[/gold] 거야. 끝을 마다한 너를 무언가가 골라 준 게지.」 노인이 꽃을 받치던 한 손을 떼어 당신 손등에 얹습니다. 「힘이 들거든 이걸 꼭 쥐어 보거라. 쓰러지는 그 순간을 멈추어 둘 수 있으니, 한 번은 쓰러지지 않을 게다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (손을 잡는다) 어떻게 쓰는 건지 알려 주세요. | — | → [accept](#node-accept) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight) · 엔진 실행 | `110` |
| 2 | (손을 뺀다) 내 것도 아닌 힘은 됐어요. | — | → [refuse](#node-refuse) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `117` |
| 3 | 공짜로 주는 것치고는 너무 다정한데요. 대가는요? | — | → [cost](#node-cost) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `124` |

### node cost

`data/dialogues/dream_garden_1.json:133` · 화자 정원의 노인

> 노인이 웃습니다. 「[smile]대가라. 젊은 사람들은 늘 셈부터 하더구나. 쓰면 쓸수록 저녁이 네 몸에 조금씩 더 오래 머물 게다. 그뿐이야. 그리고 저녁은, 있어 보면 알겠지만, [wave]참 따뜻하단다.[/wave][/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그래도 손을 잡는다) | — | → [accept](#node-accept) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `140` |
| 2 | (손을 뺀다) 내 몸엔 내가 있을 거예요. | — | → [refuse](#node-refuse) | 구현 완료 — 엔진 실행 | `147` |

### node accept

`data/dialogues/dream_garden_1.json:156` · 화자 정원의 노인 · **대화 끝**

> 「[smile]그래, 착하구나.[/smile]」 당신 손등의 반원이 [gold]호박빛[/gold]으로 달아오릅니다. 막 떨어지려던 꽃잎 하나가 공중에 멈춰 섭니다. 「끝이라는 건 고를 수 있는 것이고, 너는 그걸 고르지 않아도 된단다. 그 말만 기억해 두렴.」

도착 효과: 깃발 켬: [`mark_spread_1`](../10_World_State_and_Flags/flags_klmn.md#mark_spread_1) / 깃발 켬: [`dream1_seen`](../10_World_State_and_Flags/flags_def.md#dream1_seen)

### node refuse

`data/dialogues/dream_garden_1.json:174` · 화자 정원의 노인 · **대화 끝**

> 노인은 섭섭한 기색 없이 손을 거둡니다. 「그래도 된단다. 문은 늘 열려 있으니까.」 그 사이에 받치고 있던 꽃에서 꽃잎이 한 장 떨어집니다. 노인의 눈이 꽃잎을 따라 내려가더니, 다시 올라오지 않습니다.

도착 효과: 깃발 켬: [`mark_refused_1`](../10_World_State_and_Flags/flags_klmn.md#mark_refused_1) / 깃발 켬: [`dream1_seen`](../10_World_State_and_Flags/flags_def.md#dream1_seen)

### node flower

`data/dialogues/dream_garden_1.json:192` · 화자 정원의 노인

> 노인이 꽃을 더 꼭 감쌉니다. 「[sad]놓으면 떨어지고, 떨어지면 그걸로 끝인데, 그래도 놓으라는 말이구나. …너는 아직 젊어서 그 말을 쉽게 하는 거란다.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …그럼 내 손의 이건요? 이것도 못 떨어지게 붙든 거예요? | — | → [mark](#node-mark) | 구현 완료 — 엔진 실행 | `199` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [accept](#node-accept) | greet「내 손에 이거, 당신이 한 거예요?」 → mark「(손을 잡는다) 어떻게 쓰는 건지 알려 주세요.」 | 깃발 켬: [`mark_spread_1`](../10_World_State_and_Flags/flags_klmn.md#mark_spread_1)<br>깃발 켬: [`dream1_seen`](../10_World_State_and_Flags/flags_def.md#dream1_seen) |
| [refuse](#node-refuse) | greet「내 손에 이거, 당신이 한 거예요?」 → mark「(손을 뺀다) 내 것도 아닌 힘은 됐어요.」 | 깃발 켬: [`mark_refused_1`](../10_World_State_and_Flags/flags_klmn.md#mark_refused_1)<br>깃발 켬: [`dream1_seen`](../10_World_State_and_Flags/flags_def.md#dream1_seen) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`dream_old_man_sad`](../10_World_State_and_Flags/flags_def.md#dream_old_man_sad) | 이 대화 안에서만 쓰임 |
| [`mark_spread_1`](../10_World_State_and_Flags/flags_klmn.md#mark_spread_1) | 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 accepted<br>낙인의 힘 `held_breath` — 낙인의 힘 획득 |
| [`dream1_seen`](../10_World_State_and_Flags/flags_def.md#dream1_seen) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 dream<br>퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 시작 |
| [`mark_refused_1`](../10_World_State_and_Flags/flags_klmn.md#mark_refused_1) | 대화 [ashcloak_ambush/decide](../04_Dialogue_Database/ashcloak_ambush.md#node-decide) 선택지 3 — 선택지 조건<br>대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 1 — 선택지 조건<br>퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 refused<br>낙인의 힘 `clear_eyes` — 낙인의 힘 획득 |

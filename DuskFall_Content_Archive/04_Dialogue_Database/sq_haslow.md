# sq_haslow — 하슬로

| 항목 | 내용 |
|---|---|
| 화자 | 하슬로 / Haslow |
| 인물 | [하슬로](../03_NPC_Database/calledan__lc_haslow.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 16(조건 3, 판정 2) · 끝 7 |
| 실행 확인 | 엔진에서 선택지 16/16 실행, 줄거리 시뮬레이션이 노드 6/12 방문 |
| 원본 | `data/dialogues/sq_haslow.json` |
| 기획 메모(원본 note_ko) | 마지막 손님 ① 간판장이 — 위니의 할아버지. 빨간 문. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [하슬로](../03_NPC_Database/calledan__lc_haslow.md)에게 말 걸기(칸 41,105) | 조건 없음(항상) | `data/maps/calledan.json:628` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lc_a` | [done](#node-done) | `data/dialogues/sq_haslow.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_haslow.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lc_a "| n10
  n0["greet<br/>늙수그레한 남자가 손톱 밑의 빨간 페인트…"]
  n1["red<br/>「우리 집 문 색이야. 떠나는 날 아침에…"]
  n2["long<br/>「반나절쯤.」 그가 대답합니다. 그러고는…"]
  n3(["half<br/>「그렇지. 반나절.」 그가 고개를 끄덕입…"])
  class n3 fin
  n4["truth<br/>남자는 화를 내지 않습니다. 손톱을 파던…"]
  n5(["saw<br/>「봤다고? 아직 빨갛던가?」 그가 벌떡 …<br/>⚑lc_a"])
  class n5 fin
  n6(["door<br/>남자의 입이 두어 번 벙긋거리다가 닫힙니…<br/>⚑lc_a<br/>⚑lc_a_true"])
  class n6 fin
  n7(["soft<br/>남자가 천천히 고개를 끄덕입니다. 「…그…<br/>⚑lc_a"])
  class n7 fin
  n8(["soft2<br/>「직접 보러.」 그가 그 말을 입안에서 …<br/>⚑lc_a"])
  class n8 fin
  n9["hard<br/>남자가 다시 손톱을 파기 시작합니다. 「…"]
  n10(["done<br/>하슬로가 뺨에 빨간 물감을 묻힌 채 잔을…"])
  class n10 fin
  n11(["leave<br/>그는 당신이 일어난 것도 모르고 손톱을 …"])
  class n11 fin
  n0 -->|"🔒1. 마리엘이 전해 달래요. 문은 아직…"| n6
  n0 -->|"2. 손톱의 그 빨간색은 뭐예요?"| n1
  n0 -->|"3. 얼마나 기다렸는지 알아요?"| n2
  n0 -->|"4. (자리를 뜬다)"| n11
  n1 -->|"🔒1. (잿개울의 빨간 문을 봤다고 말한…"| n5
  n1 -->|"2. 성공: 문이 빨가면 아이도 잘 찾을 거예…  설득 매력 DC 15 "| n7
  n1 -.->|"2. 실패: 문이 빨가면 아이도 잘 찾을 거예…"| n9
  n1 -->|"3. 얼마나 기다렸는지 알아요?"| n2
  n1 -->|"4. (자리를 뜬다)"| n11
  n2 -->|"1. 반나절이에요."| n3
  n2 -->|"2. 열다섯 해예요. 따님은 어른이 됐…"| n4
  n2 -->|"3. (자리를 뜬다)"| n11
  n4 -->|"🔒1. 딸이 하나 있어요. 위니. 신발을…"| n6
  n4 -->|"2. 성공: (간판을 가리킨다) 아버지를 닮았…  설득 매력 DC 13 "| n7
  n4 -.->|"2. 실패: (간판을 가리킨다) 아버지를 닮았…"| n9
  n4 -->|"3. 저도 몰라요. 직접 보러 가요."| n8
  n9 -->|"1. 열다섯 해예요. 따님은 어른이 됐…"| n4
  n9 -->|"2. (자리를 뜬다)"| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_haslow.json:10` · 화자 하슬로

> 늙수그레한 남자가 손톱 밑의 빨간 페인트를 파내고 있습니다. 앞에는 빈 잔이 놓여 있습니다. 「간판은 다 그렸는데 마르질 않아. 마르면 집에 가야지. 딸애가 [b]여섯 살[/b]이거든.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 마리엘이 전해 달래요. 문은 아직 빨갛다고. | `wn_grandpa` | → [door](#node-door) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 손톱의 그 빨간색은 뭐예요? | — | → [red](#node-red) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 3 | 얼마나 기다렸는지 알아요? | — | → [long](#node-long) | 구현 완료 — 엔진 실행 | `10` |
| 4 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node red

`data/dialogues/sq_haslow.json:11` · 화자 하슬로

> 「우리 집 문 색이야. 떠나는 날 아침에 칠했지. 딸애가 [slow]'아빠가 못 찾으면 어떡해'[/slow] 하고 울어서.」 그가 손톱을 들여다봅니다. 「이것만 안 지워지네.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (잿개울의 빨간 문을 봤다고 말한다) | (`wn_home` 또는 `wn_done`) | → [saw](#node-saw) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 문이 빨가면 아이도 잘 찾을 거예요. 아이한테도 길이니까. | 🎲 설득(매력) DC 15 | 성공 → [soft](#node-soft)<br>실패 → [hard](#node-hard) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 얼마나 기다렸는지 알아요? | — | → [long](#node-long) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 4 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `11` |

### node long

`data/dialogues/sq_haslow.json:12` · 화자 하슬로

> 「반나절쯤.」 그가 대답합니다. 그러고는 제 손을 뒤집어 봅니다. 「[slow]…반나절이라고 해 줘.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 반나절이에요. | — | → [half](#node-half) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 열다섯 해예요. 따님은 어른이 됐어요. | — | → [truth](#node-truth) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |
| 3 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `12` |

### node half

`data/dialogues/sq_haslow.json:13` · 화자 하슬로 · **대화 끝**

> 「[smile]그렇지. 반나절.[/smile]」 그가 고개를 끄덕입니다. 잔은 그대로 비어 있습니다.

### node truth

`data/dialogues/sq_haslow.json:14` · 화자 하슬로

> 남자는 화를 내지 않습니다. 손톱을 파던 손이 멈출 뿐입니다. 「[slow]…그 애가 여섯 살인 채로 있을 리가 없지.[/slow] 알고는 있었어. 그래, 어떤 어른이 됐대?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 딸이 하나 있어요. 위니. 신발을 늘 바꿔 신어요. | `wn_done` | → [door](#node-door) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |
| 2 | (간판을 가리킨다) 아버지를 닮았으면, 뭐든 끝까지 칠하는 사람이겠죠. | 🎲 설득(매력) DC 13 | 성공 → [soft](#node-soft)<br>실패 → [hard](#node-hard) | 구현 완료 — 엔진 실행 | `14` |
| 3 | 저도 몰라요. 직접 보러 가요. | — | → [soft2](#node-soft2) | 구현 완료 — 엔진 실행 | `14` |

### node saw

`data/dialogues/sq_haslow.json:15` · 화자 하슬로 · **대화 끝**

> 「[surprise]봤다고? 아직 [b]빨갛던가?[/b][/surprise]」 그가 벌떡 일어섰다가 앉습니다. 「벗겨졌으면 덧칠을 했다는 건데. 누가. …[slow]그 애가 했겠네.[/slow]」 잔에 [gold]호박빛 술[/gold]이 차오릅니다.

도착 효과: 깃발 켬: [`lc_a`](../10_World_State_and_Flags/flags_klmn.md#lc_a) / 경험치 +40(맵별 배율 적용)

### node door

`data/dialogues/sq_haslow.json:16` · 화자 하슬로 · **대화 끝**

> 남자의 입이 두어 번 벙긋거리다가 닫힙니다. 「열다섯 해면 세 번은 벗겨졌을 텐데. [slow]그 애가 칠했구나. 세 번을.[/slow]」 그가 소매로 얼굴을 문지르자 빨간 물감이 뺨에 묻습니다. 잔에 [gold]호박빛 술[/gold]이 차오릅니다. 「손녀가 신발을 바꿔 신는다고? [grin]지 엄마도 그랬어.[/grin]」

도착 효과: 깃발 켬: [`lc_a`](../10_World_State_and_Flags/flags_klmn.md#lc_a) / 깃발 켬: [`lc_a_true`](../10_World_State_and_Flags/flags_klmn.md#lc_a_true) / 경험치 +80(맵별 배율 적용)

### node soft

`data/dialogues/sq_haslow.json:17` · 화자 하슬로 · **대화 끝**

> 남자가 천천히 고개를 끄덕입니다. 「…그렇지. [slow]나 찾으라고 칠한 게 아니라, 그 애 찾으라고 칠한 거라고 하면 되겠네.[/slow]」 잔에 [gold]호박빛 술[/gold]이 차오릅니다.

도착 효과: 깃발 켬: [`lc_a`](../10_World_State_and_Flags/flags_klmn.md#lc_a) / 경험치 +40(맵별 배율 적용)

### node soft2

`data/dialogues/sq_haslow.json:18` · 화자 하슬로 · **대화 끝**

> 「직접 보러.」 그가 그 말을 입안에서 굴려 봅니다. 「[b]그래.[/b] 간판이 안 말라도 그냥 가야겠어. 바보같이.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다.

도착 효과: 깃발 켬: [`lc_a`](../10_World_State_and_Flags/flags_klmn.md#lc_a) / 경험치 +40(맵별 배율 적용)

### node hard

`data/dialogues/sq_haslow.json:19` · 화자 하슬로

> 남자가 다시 손톱을 파기 시작합니다. 「듣기 좋은 말이네.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 열다섯 해예요. 따님은 어른이 됐어요. | — | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `19` |

### node done

`data/dialogues/sq_haslow.json:20` · 화자 하슬로 · **대화 끝**

> 하슬로가 뺨에 빨간 물감을 묻힌 채 잔을 들어 보입니다. 「마르든 말든.」

### node leave

`data/dialogues/sq_haslow.json:21` · 화자 하슬로 · **대화 끝**

> 그는 당신이 일어난 것도 모르고 손톱을 들여다봅니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [half](#node-half) | greet「얼마나 기다렸는지 알아요?」 → long「반나절이에요.」 | 변화 없음 |
| [saw](#node-saw) | greet「손톱의 그 빨간색은 뭐예요?」 → red「(잿개울의 빨간 문을 봤다고 말한다)」 | 깃발 켬: [`lc_a`](../10_World_State_and_Flags/flags_klmn.md#lc_a)<br>경험치 +40(맵별 배율 적용) |
| [door](#node-door) | greet「마리엘이 전해 달래요. 문은 아직 빨갛다고.」 | 깃발 켬: [`lc_a`](../10_World_State_and_Flags/flags_klmn.md#lc_a)<br>깃발 켬: [`lc_a_true`](../10_World_State_and_Flags/flags_klmn.md#lc_a_true)<br>경험치 +80(맵별 배율 적용) |
| [soft](#node-soft) | greet「손톱의 그 빨간색은 뭐예요?」 → red「문이 빨가면 아이도 잘 찾을 거예요. 아이한테도…」(성공) | 깃발 켬: [`lc_a`](../10_World_State_and_Flags/flags_klmn.md#lc_a)<br>경험치 +40(맵별 배율 적용) |
| [soft2](#node-soft2) | greet「얼마나 기다렸는지 알아요?」 → long「열다섯 해예요. 따님은 어른이 됐어요.」 → truth「저도 몰라요. 직접 보러 가요.」 | 깃발 켬: [`lc_a`](../10_World_State_and_Flags/flags_klmn.md#lc_a)<br>경험치 +40(맵별 배율 적용) |
| [done](#node-done) | 바로 | 변화 없음 |
| [leave](#node-leave) | greet「(자리를 뜬다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lc_a`](../10_World_State_and_Flags/flags_klmn.md#lc_a) | 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(last)<br>퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 a |
| [`lc_a_true`](../10_World_State_and_Flags/flags_klmn.md#lc_a_true) | ⚠ 쓰는 곳 없음 |

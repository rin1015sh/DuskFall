# ff_elke — 나루터의 엘케

| 항목 | 내용 |
|---|---|
| 화자 | 나루터의 엘케 / Elke of the Landing |
| 인물 | [나루터의 엘케](../03_NPC_Database/ff_elke.md) |
| 상태 | **구현 완료** |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 태도 | indifferent |
| 규모 | 노드 19 · 선택지 27(조건 3, 판정 0) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 27/27 실행, 줄거리 시뮬레이션이 노드 8/19 방문 |
| 원본 | `data/dialogues/ff_elke.json` |
| 기획 메모(원본 note_ko) | 얼어붙은 여울 — 얼음 속 나룻배의 뱃사공은 남편이고, 아직 스물둘이다. 화로 셋을 켠 뒤 이 대화에서 강이 풀린다(ff_thaw). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [나루터의 엘케](../03_NPC_Database/ff_elke.md)에게 말 걸기(칸 33,41) | 꺼짐(`dead_ff_elke`) | `data/maps/frozen_ford.json:26` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `ff_thaw` | [after](#node-after) | `data/dialogues/ff_elke.json:5` |
| 2 | `ff_lit` 그리고 꺼짐(`ff_left`) | [lit](#node-lit) | `data/dialogues/ff_elke.json:5` |
| 3 | `ff_left` | [left](#node-left) | `data/dialogues/ff_elke.json:5` |
| 4 | `ff_elke_met` | [again](#node-again) | `data/dialogues/ff_elke.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/ff_elke.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" ff_thaw "| n15
  S -->|" ff_lit  그리고 꺼짐( ff_left )"| n10
  S -->|" ff_left "| n14
  S -->|" ff_elke_met "| n8
  n0["greet<br/>나루터 끝에 한 사람이 앉아 얼음 속의 …<br/>⚑ff_elke_met"]
  n1["bread<br/>돌처럼 언 빵입니다. 「매일 구워요. 저…"]
  n2["man<br/>「남편이요. 열다섯 해 전 새벽에 건너편…"]
  n3["say<br/>「매일 연습했죠. 처음 몇 해는 보고 싶…"]
  n4["how<br/>「강에 화로가 셋 있어요. 봄마다 저걸 …"]
  n5["giant<br/>「흐루나요. 건너편 둑에 앉아 있어요. …"]
  n6["fuel<br/>「마른 나무는 열다섯 해 전에 다 땠어요…"]
  n7(["bed<br/>「…그래요. 이불만 두고 가요.」 둘이서…<br/>⚑ff_fuel<br/>⚑ff_bed_burned"])
  class n7 fin
  n8["again<br/>「아직 안 떴어요.」 엘케가 배를 보며 …"]
  n9(["go<br/>「미끄러워요. 저는 매일 넘어져요.」"])
  class n9 fin
  n10["lit<br/>강 전체가 낮게 웁니다. 엘케는 일어섰는…"]
  n11["lie<br/>「거짓말 진짜 못하시네요.」 웃느라고 떨…"]
  n12(["go2<br/>「물러서요! 강 열려요!」 열다섯 해 만…<br/>⚑ff_thaw"])
  class n12 fin
  n13(["stay<br/>「…하루만 더 볼게요.」 엘케가 다시 앉…<br/>⚑ff_left"])
  class n13 fin
  n14["left<br/>화로가 아직 탑니다. 엘케는 그 앞에 앉…"]
  n15["after<br/>「빵이 맛이 없대요.」 엘케가 웃다가 눈…"]
  n16["age<br/>「한참 보더니 그러더라고요. '많이 기다…"]
  n17(["bye<br/>「뱃삯은 평생 공짜예요. 근데 이제 진짜…"])
  class n17 fin
  n18(["leave<br/>빵 두 개가 무릎 위에 그대로 있습니다."])
  class n18 fin
  n0 -->|"1. 저 배에 탄 사람은 누구예요?"| n2
  n0 -->|"2. (빵을 받는다)"| n1
  n0 -->|"3. (지나간다)"| n18
  n1 -->|"1. 저 사람이 누군데요?"| n2
  n2 -->|"1. 얼음을 열 방법이 있어요?"| n4
  n2 -->|"2. 얼음이 풀리면 뭐라고 할 거예요?"| n3
  n3 -->|"1. 얼음을 열 방법이 있어요?"| n4
  n4 -->|"1. 거인이요?"| n5
  n4 -->|"🔒2. 땔감은 어디서 구하죠?"| n6
  n4 -->|"3. 다녀올게요."| n9
  n5 -->|"🔒1. 땔감은 어디서 구하죠?"| n6
  n5 -->|"2. 이야기해 볼게요."| n9
  n6 -->|"1. 천막에 먼저 물어볼게요."| n9
  n6 -->|"2. 그 침대를 쓸게요."| n7
  n8 -->|"1. 얼음 여는 법을 다시 말해 줘요."| n4
  n8 -->|"🔒2. 땔감이 필요해요."| n6
  n8 -->|"3. 가 볼게요."| n9
  n10 -->|"1. (식은 빵을 손에 들려 준다)"| n12
  n10 -->|"2. 저 사람은 당신한테 손을 흔들고 …"| n12
  n10 -->|"3. 하나도 안 변했을 거예요. 장담해…"| n11
  n10 -->|"4. 무서우면 이대로 두어도 돼요."| n13
  n11 -->|"1. (강을 가리킨다)"| n12
  n14 -->|"1. 이제 열까요?"| n12
  n14 -->|"2. 더 있어도 돼요."| n9
  n15 -->|"1. 나이 얘기는 안 해요?"| n16
  n15 -->|"2. 다행이네요."| n17
  n16 -->|"1. (함께 강을 본다)"| n17
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/ff_elke.json:10` · 화자 나루터의 엘케

> 나루터 끝에 한 사람이 앉아 얼음 속의 배를 보고 있습니다. 무릎에 빵이 두 개 놓였는데, 김이 나지 않습니다. 「배는 안 떠요. 열다섯 해째 안 떠요. …그래도 하나 드실래요?」

도착 효과: 깃발 켬: [`ff_elke_met`](../10_World_State_and_Flags/flags_def.md#ff_elke_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 저 배에 탄 사람은 누구예요? | — | → [man](#node-man) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | (빵을 받는다) | — | → [bread](#node-bread) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node bread

`data/dialogues/ff_elke.json:11` · 화자 나루터의 엘케

> 돌처럼 언 빵입니다. 「[smile]매일 구워요. 저 사람 주려고요. 매일 안 먹네요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 저 사람이 누군데요? | — | → [man](#node-man) | 구현 완료 — 엔진 실행 | `11` |

### node man

`data/dialogues/ff_elke.json:12` · 화자 나루터의 엘케

> 「남편이요. 열다섯 해 전 새벽에 건너편 손님을 데리고 오던 길이었어요. 저는 여기서 손을 흔들었고요. [slow]봐요. 아직 마주 흔들고 있잖아요.[/slow] 그때 우리 둘 다 스물둘이었어요. [drop]저 사람은 아직도 스물둘이고요.[/drop]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 얼음을 열 방법이 있어요? | — | → [how](#node-how) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 2 | 얼음이 풀리면 뭐라고 할 거예요? | — | → [say](#node-say) | 구현 완료 — 엔진 실행 | `12` |

### node say

`data/dialogues/ff_elke.json:13` · 화자 나루터의 엘케

> 「매일 연습했죠. 처음 몇 해는 보고 싶었다는 말. 그다음 몇 해는 욕.」 엘케가 무릎의 빵을 뒤집어 놓습니다. 「[tired]요즘은 '빵 식는다'예요.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 얼음을 열 방법이 있어요? | — | → [how](#node-how) | 구현 완료 — 엔진 실행 | `13` |

### node how

`data/dialogues/ff_elke.json:14` · 화자 나루터의 엘케

> 「강에 화로가 셋 있어요. 봄마다 저걸 피워서 얼음을 열었어요. 차례가 있는데, [b]나루터 말뚝에 새겨 놨어요.[/b] 틀리면 얼음이 화로를 덮어요. 근데 땔감이 없고, 있어도 저 거인이 꺼 버려요. 벌써 두 번이나.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 거인이요? | — | → [giant](#node-giant) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `14` |
| 2 | 땔감은 어디서 구하죠? | 꺼짐(`ff_fuel`) | → [fuel](#node-fuel) | 구현 완료 — 엔진 실행 | `14` |
| 3 | 다녀올게요. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `14` |

### node giant

`data/dialogues/ff_elke.json:15` · 화자 나루터의 엘케

> 「흐루나요. 건너편 둑에 앉아 있어요. 나쁜 이는 아니에요. [slow]우리 둘 다 같은 얼음을 보고 앉아 있는걸요.[/slow] 저쪽은 녹을까 봐 무서워하고, 저는 안 녹을까 봐 무서워하고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 땔감은 어디서 구하죠? | 꺼짐(`ff_fuel`) | → [fuel](#node-fuel) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |
| 2 | 이야기해 볼게요. | — | → [go](#node-go) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |

### node fuel

`data/dialogues/ff_elke.json:16` · 화자 나루터의 엘케

> 「마른 나무는 열다섯 해 전에 다 땠어요. 서쪽 천막에 고블린 아이들이 사는데, 거기 할멈한테는 숯이 있을지도 몰라요. 거기도 없으면…」 엘케가 자기 집을 돌아봅니다. 「침대가 있어요. 둘이 쓰던 거.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 천막에 먼저 물어볼게요. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `16` |
| 2 | 그 침대를 쓸게요. | — | → [bed](#node-bed) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `16` |

### node bed

`data/dialogues/ff_elke.json:17` · 화자 나루터의 엘케 · **대화 끝**

> 「…그래요. 이불만 두고 가요.」 둘이서 침대를 끌어내 쪼갭니다. 엘케는 도끼질을 한 번도 빗맞히지 않습니다. 「[slow]왼쪽이 저 사람 자리였어요.[/slow] 왼쪽부터 때요.」

도착 효과: 깃발 켬: [`ff_fuel`](../10_World_State_and_Flags/flags_def.md#ff_fuel) / 깃발 켬: [`ff_bed_burned`](../10_World_State_and_Flags/flags_def.md#ff_bed_burned) / {"type": "favor", "who": "iren", "add": -1, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -1}"}

### node again

`data/dialogues/ff_elke.json:18` · 화자 나루터의 엘케

> 「아직 안 떴어요.」 엘케가 배를 보며 말합니다. 「농담이에요. 열다섯 해 동안 저 혼자 하던 거.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 얼음 여는 법을 다시 말해 줘요. | — | → [how](#node-how) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `18` |
| 2 | 땔감이 필요해요. | 꺼짐(`ff_fuel`) | → [fuel](#node-fuel) | 구현 완료 — 엔진 실행 | `18` |
| 3 | 가 볼게요. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `18` |

### node go

`data/dialogues/ff_elke.json:19` · 화자 나루터의 엘케 · **대화 끝**

> 「[whisper]미끄러워요.[/whisper] 저는 매일 넘어져요.」

### node lit

`data/dialogues/ff_elke.json:20` · 화자 나루터의 엘케

> 강 전체가 낮게 웁니다. 엘케는 일어섰는데, 물가로 가지 못합니다. 「[tremble]저 사람은 스물둘이에요. 저는 서른일곱이고요.[/tremble] 얼음이 풀리면 제일 먼저 보는 게… [drop]저잖아요.[/drop]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (식은 빵을 손에 들려 준다) | — | → [go2](#node-go2) | 구현 완료 — 엔진 실행 | `20` |
| 2 | 저 사람은 당신한테 손을 흔들고 있어요. | — | → [go2](#node-go2) | 구현 완료 — 엔진 실행 | `20` |
| 3 | 하나도 안 변했을 거예요. 장담해요. | — | → [lie](#node-lie) | 구현 완료 — 엔진 실행 | `20` |
| 4 | 무서우면 이대로 두어도 돼요. | — | → [stay](#node-stay) | 구현 완료 — 엔진 실행 | `20` |

### node lie

`data/dialogues/ff_elke.json:21` · 화자 나루터의 엘케

> 「[grin]거짓말 진짜 못하시네요.[/grin]」 웃느라고 떨던 손이 멎었습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (강을 가리킨다) | — | → [go2](#node-go2) | 구현 완료 — 엔진 실행 | `21` |

### node go2

`data/dialogues/ff_elke.json:22` · 화자 나루터의 엘케 · **대화 끝**

> 「[shout]물러서요! 강 열려요![/shout]」 열다섯 해 만에 지른 소리가 온 여울을 울립니다. 아래쪽에서부터 얼음이 [shake]쩍, 쩍[/shake] 갈라집니다. 배가 기우뚱하고, 배 위에서 반쯤 들었던 손이 마저 흔들립니다.

도착 효과: 깃발 켬: [`ff_thaw`](../10_World_State_and_Flags/flags_def.md#ff_thaw) / 경험치 +150(맵별 배율 적용) / {"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"} / {"type": "favor", "who": "torvan", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 2}"} / {"type": "favor", "who": "leonic", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 2}"}

### node stay

`data/dialogues/ff_elke.json:23` · 화자 나루터의 엘케 · **대화 끝**

> 「…하루만 더 볼게요.」 엘케가 다시 앉습니다. 「저 웃는 얼굴이 좋아요. [slow]저를 보고 웃는 건 아니지만요.[/slow] 스물두 살짜리를 보고 웃는 거지. 그래도요.」

도착 효과: 깃발 켬: [`ff_left`](../10_World_State_and_Flags/flags_def.md#ff_left)

### node left

`data/dialogues/ff_elke.json:24` · 화자 나루터의 엘케

> 화로가 아직 탑니다. 엘케는 그 앞에 앉아 있습니다. 「하루만 더라고 했는데, 여긴 하루가 안 가잖아요. [tired]제가 저를 속였네요.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이제 열까요? | — | → [go2](#node-go2) | 구현 완료 — 엔진 실행 | `24` |
| 2 | 더 있어도 돼요. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `24` |

### node after

`data/dialogues/ff_elke.json:25` · 화자 나루터의 엘케

> 「[whisper]빵이 맛이 없대요.[/whisper]」 엘케가 웃다가 눈가를 닦습니다. 「열다섯 해 만에 들은 첫마디가 그거예요. 딱딱하다고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 나이 얘기는 안 해요? | — | → [age](#node-age) | 구현 완료 — 엔진 실행 | `25` |
| 2 | 다행이네요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `25` |

### node age

`data/dialogues/ff_elke.json:26` · 화자 나루터의 엘케

> 「한참 보더니 그러더라고요. '[slow]많이 기다렸구나.[/slow]' 그게 다예요.」 엘케가 배를 봅니다. 배에는 지금 아무도 없습니다. 「그걸로 됐어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (함께 강을 본다) | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `26` |

### node bye

`data/dialogues/ff_elke.json:27` · 화자 나루터의 엘케 · **대화 끝**

> 「뱃삯은 평생 공짜예요. 근데 이제 [grin]진짜로[/grin] 떠요. 늦으면 두고 가요.」

### node leave

`data/dialogues/ff_elke.json:28` · 화자 나루터의 엘케 · **대화 끝**

> 빵 두 개가 무릎 위에 그대로 있습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [bed](#node-bed) | again「땔감이 필요해요.」 → fuel「그 침대를 쓸게요.」 | 깃발 켬: [`ff_fuel`](../10_World_State_and_Flags/flags_def.md#ff_fuel)<br>깃발 켬: [`ff_bed_burned`](../10_World_State_and_Flags/flags_def.md#ff_bed_burned)<br>{"type": "favor", "who": "iren", "add": -1, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -1}"} |
| [go](#node-go) | left「더 있어도 돼요.」 | 변화 없음 |
| [go2](#node-go2) | lit「(식은 빵을 손에 들려 준다)」 | 깃발 켬: [`ff_thaw`](../10_World_State_and_Flags/flags_def.md#ff_thaw)<br>경험치 +150(맵별 배율 적용)<br>{"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"}<br>{"type": "favor", "who": "torvan", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 2}"}<br>{"type": "favor", "who": "leonic", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 2}"} |
| [stay](#node-stay) | lit「무서우면 이대로 두어도 돼요.」 | 깃발 켬: [`ff_left`](../10_World_State_and_Flags/flags_def.md#ff_left) |
| [bye](#node-bye) | after「다행이네요.」 | 변화 없음 |
| [leave](#node-leave) | greet「(지나간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ff_elke_met`](../10_World_State_and_Flags/flags_def.md#ff_elke_met) | 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 시작<br>퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 elke |
| [`ff_fuel`](../10_World_State_and_Flags/flags_def.md#ff_fuel) | 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_low` — 장치 사용 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_mid` — 장치 사용 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_up` — 장치 사용 조건<br>퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 fuel |
| [`ff_bed_burned`](../10_World_State_and_Flags/flags_def.md#ff_bed_burned) | ⚠ 쓰는 곳 없음 |
| [`ff_thaw`](../10_World_State_and_Flags/flags_def.md#ff_thaw) | 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md) — 시작 노드 갈림(after)<br>대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(grown)<br>대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(sulk)<br>대화 [ff_karak](../04_Dialogue_Database/ff_karak.md) — 시작 노드 갈림(spring)<br>대화 [ff_mup](../04_Dialogue_Database/ff_mup.md) — 시작 노드 갈림(spring)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [뱃사공 요스트](../03_NPC_Database/ff_jost.md)(`jost`) — 인물·적 등장 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [흐루나의 남편 오름](../03_NPC_Database/frozen_ford__ff_orm.md)(`ff_orm`) — 인물·적 등장 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 서리 망령(`ff_shade_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 서리 망령(`ff_shade_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 서리 망령(`ff_shade_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [레모라즈](../03_NPC_Database/ff_worm.md)(`ff_worm`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `jost_ice` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `rider_a` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `orm_ice` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `giant_child_ice` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `giant_child` — 굳은 사람·장면 인물 등장 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물 `river` — 물이 빠지는 조건(꺼져 있어야 함)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 화면 `mood2` — 빛과 색이 바뀜(꺼져 있어야 함)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 화면 `mood3` — 빛과 색이 바뀜<br>퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 thaw (완료)<br>퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 left (완료)(꺼져 있어야 함)<br>퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 lost (실패)(꺼져 있어야 함)<br>에필로그 `byroads/ff_ferry` — 에필로그 장면<br>에필로그 `byroads/ff_name` — 에필로그 장면<br>에필로그 `byroads/ff_still` — 에필로그 장면(꺼져 있어야 함) |
| [`ff_left`](../10_World_State_and_Flags/flags_def.md#ff_left) | 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 left (완료)<br>에필로그 `byroads/ff_still` — 에필로그 장면 |

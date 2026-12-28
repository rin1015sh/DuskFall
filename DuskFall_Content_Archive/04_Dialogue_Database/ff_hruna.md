# ff_hruna — 서리 거인 흐루나

| 항목 | 내용 |
|---|---|
| 화자 | 서리 거인 흐루나 / Hruna of the Frost |
| 인물 | [서리 거인 흐루나](../03_NPC_Database/ff_hruna.md) |
| 상태 | **부분 구현** |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 태도 | indifferent |
| 규모 | 노드 17 · 선택지 21(조건 6, 판정 2) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 21/21 실행, 줄거리 시뮬레이션이 노드 7/17 방문 |
| 원본 | `data/dialogues/ff_hruna.json` |
| 기획 메모(원본 note_ko) | 얼어붙은 여울 — 얼음 너머로 아이의 손을 잡고 있는 거인. 불을 막는다. 벌레를 죽이거나, 얼음 여는 차례를 알고 설득하면 허락한다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [서리 거인 흐루나](../03_NPC_Database/ff_hruna.md)에게 말 걸기(칸 38,20) | 꺼짐(`dead_ff_hruna`) | `data/maps/frozen_ford.json:85` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `ff_thaw` | [after](#node-after) | `data/dialogues/ff_hruna.json:5` |
| 2 | `ff_hruna_yes` | [wait](#node-wait) | `data/dialogues/ff_hruna.json:5` |
| 3 | `ff_worm_dead` | [yes](#node-yes) | `data/dialogues/ff_hruna.json:5` |
| 4 | `ff_hruna_deal` | [deal](#node-deal) | `data/dialogues/ff_hruna.json:5` |
| 5 | `ff_hruna_met` | [family](#node-family) | `data/dialogues/ff_hruna.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/ff_hruna.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" ff_thaw "| n13
  S -->|" ff_hruna_yes "| n10
  S -->|" ff_worm_dead "| n8
  S -->|" ff_hruna_deal "| n7
  S -->|" ff_hruna_met "| n2
  n0["greet<br/>언덕인 줄 알았던 것이 눈을 뜹니다. 거…<br/>⚑ff_hruna_met"]
  n1["empty<br/>「되었다. 앉아라. 얼음은 밟지 말고.」…"]
  n2["family<br/>「내 남자와 내 아이다. 얼음이 꺼졌고,…"]
  n3["rest<br/>「한 번. 하루를 잤다. 깨어 보니 손이…"]
  n4["doubt<br/>「얼음이 녹으면 물이 된다. 나는 물에 …"]
  n5(["notyet<br/>「말은 얼지 않아서 믿을 수가 없다.」 …<br/>⚑ff_hruna_deal"])
  class n5 fin
  n6(["worm<br/>「…따뜻해졌다고 생각했다. 아이의 손이.…<br/>⚑ff_hruna_deal"])
  class n6 fin
  n7["deal<br/>「아직 따뜻하다.」 거인의 손끝이 얼음을…"]
  n8(["yes<br/>거인이 얼음에 귀를 댑니다. 아주 오래.…<br/>⚑ff_hruna_yes"])
  class n8 fin
  n9(["yes2<br/>「물이 갈 데를 먼저 만든다….」 거인이…<br/>⚑ff_hruna_yes"])
  class n9 fin
  n10(["wait<br/>「나는 여기 있다.」 거인의 손이 얼음을…"])
  class n10 fin
  n11["no<br/>「그러면 나를 치워라.」 거인이 남은 손…"]
  n12(["war<br/>거인이 한 손으로 일어섭니다. 「잠깐만 …<br/>⚔ 전투"])
  class n12 fight
  n13["after<br/>서 있는 거인은 생각보다 훨씬 큽니다. …"]
  n14(["sword<br/>「아직.」 거인이 깔고 앉았던 눈 속에서…<br/>＋titanfeller_greatsword<br/>⚑ff_sword"])
  class n14 fin
  n15(["leave2<br/>아이가 당신에게 손을 흔듭니다. 잡히지 …"])
  class n15 fin
  n16(["leave<br/>거인의 눈은 벌써 얼음으로 돌아가 있습니…"])
  class n16 fin
  n0 -->|"1. (빈손을 보인다)"| n1
  n0 -->|"2. 얼음 밑에 뭐가 있죠?"| n2
  n0 -->|"3. 비켜요. 이 강을 열 거예요."| n11
  n1 -->|"1. 무엇을 보고 있어요?"| n2
  n2 -->|"1. 한 번도 손을 놓지 않았어요?"| n3
  n2 -->|"2. 얼음이 풀리면 두 사람도 살아나요…"| n4
  n2 -->|"🔒3. 벽 안쪽에 뜨거운 것이 있어요. …"| n6
  n2 -.->|"🔒4. 얼음을 녹이던 것을 우리가 죽였어…"| n8
  n3 -->|"1. 얼음이 풀리면 두 사람도 살아나요…"| n4
  n4 -->|"1. 성공: 뱃사공들은 봄마다 이 강을 열었어…  설득 매력 DC 20 "| n9
  n4 -.->|"1. 실패: 뱃사공들은 봄마다 이 강을 열었어…"| n5
  n4 -->|"🔒2. 성공: 아래쪽부터 열면 물이 먼저 빠져요…  자연 지능 DC 15 "| n9
  n4 -.->|"🔒2. 실패: 아래쪽부터 열면 물이 먼저 빠져요…"| n5
  n4 -->|"3. 보여 줄 것을 찾아올게요."| n16
  n7 -->|"🔒1. 왜 따뜻한지 알아냈어요. 벽 안쪽…"| n6
  n7 -->|"2. 그 전에 할 말이 있어요."| n4
  n7 -->|"3. 가고 있어요."| n16
  n11 -->|"1. (무기를 든다)"| n12
  n11 -->|"2. (물러선다)"| n16
  n11 -->|"3. 얼음 밑에 뭐가 있길래요?"| n2
  n13 -->|"🔒1. 이제 주무세요."| n14
  n13 -->|"🔒2. 놓아도 괜찮아요."| n14
  n13 -->|"3. (고개를 끄덕인다)"| n15
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/ff_hruna.json:10` · 화자 서리 거인 흐루나

> 언덕인 줄 알았던 것이 눈을 뜹니다. 거인은 한 손을 얼음에 붙인 채 고개만 돌려 당신을 봅니다. 「[slow]불을 들었느냐, 작은 것.[/slow]」

도착 효과: 깃발 켬: [`ff_hruna_met`](../10_World_State_and_Flags/flags_def.md#ff_hruna_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (빈손을 보인다) | — | → [empty](#node-empty) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 얼음 밑에 뭐가 있죠? | — | → [family](#node-family) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 비켜요. 이 강을 열 거예요. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `10` |

### node empty

`data/dialogues/ff_hruna.json:11` · 화자 서리 거인 흐루나

> 「[tired]되었다.[/tired] 앉아라. 얼음은 밟지 말고.」 거인의 손 둘레만 눈이 없습니다. 얼음이 거울처럼 맑습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 무엇을 보고 있어요? | — | → [family](#node-family) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |

### node family

`data/dialogues/ff_hruna.json:12` · 화자 서리 거인 흐루나

> 「내 남자와 내 아이다. 얼음이 꺼졌고, 나는 아이의 손을 잡았다. [slow]그때 모든 것이 멈췄다.[/slow] 잡고는 있다. 얼음을 사이에 두고. 열다섯 해째.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 번도 손을 놓지 않았어요? | — | → [rest](#node-rest) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 2 | 얼음이 풀리면 두 사람도 살아나요. | — | → [doubt](#node-doubt) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 벽 안쪽에 뜨거운 것이 있어요. 밑에서부터 녹고 있어요. | `ff_worm_seen` 그리고 꺼짐(`ff_worm_dead`) | → [worm](#node-worm) | 구현 완료 — 엔진 실행 | `12` |
| 4 | 얼음을 녹이던 것을 우리가 죽였어요. | `ff_worm_dead` | → [yes](#node-yes) | 사용되지 않음 — 엔진 실행 | `12` |

### node rest

`data/dialogues/ff_hruna.json:13` · 화자 서리 거인 흐루나

> 「한 번. 하루를 잤다. 깨어 보니 손이 [b]한 뼘[/b] 미끄러져 있었다. [drop]그 뒤로는 자지 않는다.[/drop]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 얼음이 풀리면 두 사람도 살아나요. | — | → [doubt](#node-doubt) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |

### node doubt

`data/dialogues/ff_hruna.json:14` · 화자 서리 거인 흐루나

> 「얼음이 녹으면 물이 된다. 나는 물에 빠진 것들을 보았다.」 거인의 숨이 당신의 눈썹에 서리로 앉습니다. 「너는 무엇을 보았느냐.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 뱃사공들은 봄마다 이 강을 열었어요. 아무도 빠져 죽지 않게. | 🎲 설득(매력) DC 20 | 성공 → [yes2](#node-yes2)<br>실패 → [notyet](#node-notyet) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `14` |
| 2 | 아래쪽부터 열면 물이 먼저 빠져요. 아이가 제일 먼저 숨을 쉬게 돼요. | `ff_order`<br>🎲 자연(지능) DC 15 | 성공 → [yes2](#node-yes2)<br>실패 → [notyet](#node-notyet) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `14` |
| 3 | 보여 줄 것을 찾아올게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `14` |

### node notyet

`data/dialogues/ff_hruna.json:15` · 화자 서리 거인 흐루나 · **대화 끝**

> 「말은 얼지 않아서 믿을 수가 없다.」 거인이 얼음으로 눈을 돌립니다. 「요즘 아이의 손이 따뜻하다. [slow]왜 그런지 알아 오면 듣겠다.[/slow] 동쪽 벼랑에 틈이 있다. 나는 못 들어간다.」

도착 효과: 깃발 켬: [`ff_hruna_deal`](../10_World_State_and_Flags/flags_def.md#ff_hruna_deal)

### node worm

`data/dialogues/ff_hruna.json:16` · 화자 서리 거인 흐루나 · **대화 끝**

> 「[surprise]…따뜻해졌다고 생각했다.[/surprise] 아이의 손이.」 거인이 하마터면 얼음에서 손을 뗄 뻔합니다. 「나는 그 틈에 못 들어간다. 네가 가라. [b]그것을 죽이면 불을 허락하겠다.[/b]」

도착 효과: 깃발 켬: [`ff_hruna_deal`](../10_World_State_and_Flags/flags_def.md#ff_hruna_deal)

### node deal

`data/dialogues/ff_hruna.json:17` · 화자 서리 거인 흐루나

> 「아직 따뜻하다.」 거인의 손끝이 얼음을 더듬습니다. 「동쪽 벼랑의 틈이다. [stern]서둘러라, 작은 것.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 따뜻한지 알아냈어요. 벽 안쪽에 뜨거운 것이 자고 있어요. | `ff_worm_seen` | → [worm](#node-worm) | 구현 완료 — 엔진 실행 | `17` |
| 2 | 그 전에 할 말이 있어요. | — | → [doubt](#node-doubt) | 구현 완료 — 엔진 실행 | `17` |
| 3 | 가고 있어요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `17` |

### node yes

`data/dialogues/ff_hruna.json:18` · 화자 서리 거인 흐루나 · **대화 끝**

> 거인이 얼음에 귀를 댑니다. 아주 오래. 「[slow]…얼음이 땀을 그쳤다.[/slow] 불을 들어라, 작은 것. 나는 손을 잡고 있겠다.」

도착 효과: 깃발 켬: [`ff_hruna_yes`](../10_World_State_and_Flags/flags_def.md#ff_hruna_yes) / {"type": "favor", "who": "torvan", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 2}"} / {"type": "favor", "who": "bruna", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 2}"}

### node yes2

`data/dialogues/ff_hruna.json:19` · 화자 서리 거인 흐루나 · **대화 끝**

> 「물이 갈 데를 먼저 만든다….」 거인이 그 말을 입 안에서 굴립니다. 「불을 들어라. 네 말이 맞기를 빌어라. [stern]틀리면, 나는 이 손으로 너를 찾는다.[/stern]」

도착 효과: 깃발 켬: [`ff_hruna_yes`](../10_World_State_and_Flags/flags_def.md#ff_hruna_yes)

### node wait

`data/dialogues/ff_hruna.json:20` · 화자 서리 거인 흐루나 · **대화 끝**

> 「나는 여기 있다.」 거인의 손이 얼음을 덮고 있습니다. 「[whisper]불을 피우거든 말해 다오. 세게 잡아야 하니까.[/whisper]」

### node no

`data/dialogues/ff_hruna.json:21` · 화자 서리 거인 흐루나

> 「그러면 나를 치워라.」 거인이 남은 손으로 도끼를 끌어당깁니다. 얼음에 댄 손은 떼지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `21` |
| 2 | (물러선다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `21` |
| 3 | 얼음 밑에 뭐가 있길래요? | — | → [family](#node-family) | 구현 완료 — 엔진 실행 | `21` |

### node war

`data/dialogues/ff_hruna.json:22` · 화자 서리 거인 흐루나 · **대화 끝**

> 거인이 한 손으로 일어섭니다. 「[whisper]잠깐만 놓으마.[/whisper]」 당신에게 한 말이 아닙니다.

도착 효과: **전투 시작/적대**: 서리 거인 흐루나와 그 세력

### node after

`data/dialogues/ff_hruna.json:23` · 화자 서리 거인 흐루나

> 서 있는 거인은 생각보다 훨씬 큽니다. 한 손에 아이가 매달려 있습니다. 「[smile]손이 저리다.[/smile] 열다섯 해 만에 처음으로 저리다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이제 주무세요. | 꺼짐(`ff_sword`) | → [sword](#node-sword) | 구현 완료 — 엔진 실행 | `23` |
| 2 | 놓아도 괜찮아요. | 꺼짐(`ff_sword`) | → [sword](#node-sword) | 구현 완료 — 엔진 실행 | `23` |
| 3 | (고개를 끄덕인다) | — | → [leave2](#node-leave2) | 구현 완료 — 엔진 실행 | `23` |

### node sword

`data/dialogues/ff_hruna.json:24` · 화자 서리 거인 흐루나 · **대화 끝**

> 「아직.」 거인이 깔고 앉았던 눈 속에서 긴 쇠붙이를 끄집어냅니다. 「내 동족을 베려고 만든 칼이다. [slow]누가 쓸까 봐 깔고 앉아 있었다.[/slow] 가져가라. 너는 쓸 수 있었는데 쓰지 않았다.」

도착 효과: 아이템 얻음: [거인 베는 대검](../07_Item_and_Equipment_Database/magic_weapons.md#titanfeller_greatsword) ×1 / 깃발 켬: [`ff_sword`](../10_World_State_and_Flags/flags_def.md#ff_sword) / 경험치 +100(맵별 배율 적용)

### node leave2

`data/dialogues/ff_hruna.json:25` · 화자 서리 거인 흐루나 · **대화 끝**

> 아이가 당신에게 손을 흔듭니다. 잡히지 않은 쪽 손입니다.

### node leave

`data/dialogues/ff_hruna.json:26` · 화자 서리 거인 흐루나 · **대화 끝**

> 거인의 눈은 벌써 얼음으로 돌아가 있습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [notyet](#node-notyet) | deal「그 전에 할 말이 있어요.」 → doubt「뱃사공들은 봄마다 이 강을 열었어요. 아무도 빠…」(실패) | 깃발 켬: [`ff_hruna_deal`](../10_World_State_and_Flags/flags_def.md#ff_hruna_deal) |
| [worm](#node-worm) | deal「왜 따뜻한지 알아냈어요. 벽 안쪽에 뜨거운 것이…」 | 깃발 켬: [`ff_hruna_deal`](../10_World_State_and_Flags/flags_def.md#ff_hruna_deal) |
| [yes](#node-yes) | 바로 | 깃발 켬: [`ff_hruna_yes`](../10_World_State_and_Flags/flags_def.md#ff_hruna_yes)<br>{"type": "favor", "who": "torvan", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 2}"}<br>{"type": "favor", "who": "bruna", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 2}"} |
| [yes2](#node-yes2) | deal「그 전에 할 말이 있어요.」 → doubt「뱃사공들은 봄마다 이 강을 열었어요. 아무도 빠…」(성공) | 깃발 켬: [`ff_hruna_yes`](../10_World_State_and_Flags/flags_def.md#ff_hruna_yes) |
| [wait](#node-wait) | 바로 | 변화 없음 |
| [war](#node-war) ⚔ | greet「비켜요. 이 강을 열 거예요.」 → no「(무기를 든다)」 | **전투 시작/적대**: 서리 거인 흐루나와 그 세력 |
| [sword](#node-sword) | after「이제 주무세요.」 | 아이템 얻음: [거인 베는 대검](../07_Item_and_Equipment_Database/magic_weapons.md#titanfeller_greatsword) ×1<br>깃발 켬: [`ff_sword`](../10_World_State_and_Flags/flags_def.md#ff_sword)<br>경험치 +100(맵별 배율 적용) |
| [leave2](#node-leave2) | after「(고개를 끄덕인다)」 | 변화 없음 |
| [leave](#node-leave) | deal「가고 있어요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ff_hruna_met`](../10_World_State_and_Flags/flags_def.md#ff_hruna_met) | 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 시작<br>퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 hruna |
| [`ff_hruna_deal`](../10_World_State_and_Flags/flags_def.md#ff_hruna_deal) | 이 대화 안에서만 쓰임 |
| [`ff_hruna_yes`](../10_World_State_and_Flags/flags_def.md#ff_hruna_yes) | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_low` — 장치 사용 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_mid` — 장치 사용 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_up` — 장치 사용 조건 |
| [`ff_sword`](../10_World_State_and_Flags/flags_def.md#ff_sword) | 이 대화 안에서만 쓰임 |

# tis_road — 티스 마르로우

| 항목 | 내용 |
|---|---|
| 화자 | 티스 마르로우 / Tis Marrow |
| 인물 | [티스 마르로우](../03_NPC_Database/tis.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | indifferent |
| 규모 | 노드 10 · 선택지 14(조건 5, 판정 1) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 7/10 방문 |
| 원본 | `data/dialogues/tis_road.json` |
| 기획 메모(원본 note_ko) | [1-09b] 동쪽 고갯길에서 제 발로 기다리는 티스(tis_owes). 마음이 기울었으면(warm:tis) 부탁하고 합류, 아니면 빚만 갚는다 — 덮어 준 일을 떠올리게 하거나 설득하면 합류, 못 하면 먼저 떠나 바르탄 캠프에서 한 번 더(tis_at_march). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)에게 말 걸기(칸 147,74) | 꺼짐(`tis_fled_toll`) 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`tis_at_march`) 그리고 `tis_owes` | `data/maps/ashbrook_vale.json:101` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/tis_road.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>고갯길 긴 의자에 티스가 앉아 있습니다.…<br/>⚑tis_road_met"]
  n1["lip<br/>티스는 얼굴을 맡긴 채로 눈을 이리저리 …<br/>⚑tis_lip_done"]
  n2["gold<br/>「아.」 티스가 주머니를 뒤집습니다. 당…<br/>⚑tc_gold_back<br/>금화+15"]
  n3["debt<br/>「아니.」 티스가 장갑 한 짝을 벗습니다…"]
  n4["debt_cool<br/>「응. 갚으러 왔어.」 티스가 무릎을 털…"]
  n5["proof<br/>티스가 웃는데, 이번에는 늦지 않습니다.…"]
  n6(["join<br/>「같이 가자.」 티스가 그 말을 입에 넣…<br/>⚑tis_recruited<br/>＋동료"])
  class n6 fin
  n7(["join_price<br/>「그건 할 줄 알아.」 티스의 어깨가 눈…<br/>⚑tis_recruited<br/>＋동료"])
  class n7 fin
  n8(["ahead<br/>「응. 당신도.」 티스가 언덕길 쪽으로 …<br/>⚑tis_at_march"])
  class n8 fin
  n9(["leave<br/>「안녕, 우연.」"])
  class n9 fin
  n0 -->|"🔒1. 입술부터 봐요. 가만있어요."| n1
  n0 -->|"🔒2. 내 금화는 아직 안 돌려줬는데."| n2
  n0 -->|"🔒3. 빚 갚으러 온 거야?"| n3
  n0 -->|"🔒4. 빚 갚으러 온 거야?"| n4
  n0 -->|"5. (손만 흔들어 주고 지나간다)"| n9
  n1 -->|"1. (다른 이야기를 꺼낸다)"| n0
  n2 -->|"1. (다른 이야기를 꺼낸다)"| n0
  n3 -->|"1. 그냥 '같이 가자' 하면 돼."| n6
  n3 -->|"2. 값은 나중에 정하자. 가자."| n7
  n3 -->|"3. 미안. 지금은 안 돼."| n9
  n4 -->|"🔒1. 통행소에서 네 이름, 한 번도 안…"| n5
  n4 -->|"2. 성공: 안전하진 않아. 그래도 등 뒤는 …  설득 매력 DC 12 "| n5
  n4 -.->|"2. 실패: 안전하진 않아. 그래도 등 뒤는 …"| n8
  n4 -->|"3. 그래. 조심해서 가."| n8
  n5 -->|"1. 가자."| n6
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/tis_road.json:9` · 화자 티스 마르로우

> 고갯길 긴 의자에 티스가 앉아 있습니다. 점괘 판은 없고, 입술이 터졌습니다. 「[grin]어머, 우연이네.[/grin]」 우연이 아니라는 것은 둘 다 압니다. 「나 잘렸어. 산적한테도 잘리더라. 자루가 문제가 아니래. [b]웃는 게 반 박자 늦대.[/b]」

조건부 대사 — `tis_road_met`일 때 위 글 대신:

> 티스가 의자에 다리를 뻗고 동전을 굴립니다. 「응. 아직 우연이야.」

도착 효과: 깃발 켬: [`tis_road_met`](../10_World_State_and_Flags/flags_stuv.md#tis_road_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 입술부터 봐요. 가만있어요. | 꺼짐(`tis_lip_done`) | → [lip](#node-lip) | 구현 완료 — 줄거리 시뮬레이션(talk) · 엔진 실행 | `10` |
| 2 | 내 금화는 아직 안 돌려줬는데. | `tc_tis_gold` 그리고 꺼짐(`tc_gold_back`) | → [gold](#node-gold) | 구현 완료 — 줄거리 시뮬레이션(talk) · 엔진 실행 | `11` |
| 3 | 빚 갚으러 온 거야? | [마음이 기욺(호감 +2 이상): tis] | → [debt](#node-debt) | 구현 완료 — 줄거리 시뮬레이션(talk) · 엔진 실행 | `12` |
| 4 | 빚 갚으러 온 거야? | 꺼짐([마음이 기욺(호감 +2 이상): tis]) | → [debt_cool](#node-debt_cool) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight) · 엔진 실행 | `13` |
| 5 | (손만 흔들어 주고 지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `14` |

### node lip

`data/dialogues/tis_road.json:16` · 화자 티스 마르로우

> 티스는 얼굴을 맡긴 채로 눈을 이리저리 굴립니다. 어디를 봐야 할지 모르는 것 같습니다. 「…아야. 이것도 달아 둬. 아, 진짜. 늘기만 하네.」

도착 효과: 깃발 켬: [`tis_lip_done`](../10_World_State_and_Flags/flags_stuv.md#tis_lip_done) / 동료 관계(본 일의 표식): 자비(`mercy`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 이야기를 꺼낸다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(talk) · 엔진 실행 | `17` |

### node gold

`data/dialogues/tis_road.json:19` · 화자 티스 마르로우

> 「아.」 티스가 주머니를 뒤집습니다. 당신 금화가 고스란히 나옵니다. 한 닢도 안 썼습니다. 「[whisper]…쓰려고 했어. 진짜로. 근데 이게 안 써지더라.[/whisper]」

도착 효과: 깃발 켬: [`tc_gold_back`](../10_World_State_and_Flags/flags_stuv.md#tc_gold_back) / 금화 +15

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 이야기를 꺼낸다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(talk) · 엔진 실행 | `20` |

### node debt

`data/dialogues/tis_road.json:22` · 화자 티스 마르로우

> 「아니.」 티스가 장갑 한 짝을 벗습니다. 손등에 반원이 있습니다. 「빚 갚으러 온 거면 쉬운데. [slow]이건 부탁이야.[/slow] 나 그거 할 줄 몰라. 어떻게 하는 거야? '주세요' 하면 되나?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그냥 '같이 가자' 하면 돼. | — | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(talk) · 엔진 실행 | `23` |
| 2 | 값은 나중에 정하자. 가자. | — | → [join_price](#node-join_price) | 구현 완료 — 엔진 실행 | `24` |
| 3 | 미안. 지금은 안 돼. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `25` |

### node debt_cool

`data/dialogues/tis_road.json:27` · 화자 티스 마르로우

> 「응. 갚으러 왔어.」 티스가 무릎을 털고 일어나지만 가까이 오지는 않습니다. 「통행소 놈들이 그러더라. 언덕길에 [b]재 망토[/b]들이 깔렸다고. 낙인 있는 사람만 골라 잡는대. 자, 빚 끝.」 그러고는 당신을 재 보듯 봅니다. 「…같이 가잔 말은 안 할게. [whisper]당신 옆이 안전한지 아직 모르겠어.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 통행소에서 네 이름, 한 번도 안 불었어. | `tis_covered` | → [proof](#node-proof) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight)* · 엔진 실행 | `28` |
| 2 | 안전하진 않아. 그래도 등 뒤는 봐 줄게. | 🎲 설득(매력) DC 12 | 성공 → [proof](#node-proof)<br>실패 → [ahead](#node-ahead) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight)* · 엔진 실행 | `29` |
| 3 | 그래. 조심해서 가. | — | → [ahead](#node-ahead) | 구현 완료 — 엔진 실행 | `30` |

### node proof

`data/dialogues/tis_road.json:32` · 화자 티스 마르로우

> 티스가 웃는데, 이번에는 늦지 않습니다. 「[smile]그러네. 그건 그렇네.[/smile]」 그러고는 당신 옆에 섭니다. 딱 한 걸음 떨어져서.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 가자. | — | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight) · 엔진 실행 | `33` |

### node join

`data/dialogues/tis_road.json:35` · 화자 티스 마르로우 · **대화 끝**

> 「[grin]같이 가자.[/grin]」 티스가 그 말을 입에 넣고 굴려 봅니다. 「어머, 이거 공짜네? 왜 아무도 말 안 해 줬어. …지갑은 각자 보고.」

도착 효과: 깃발 켬: [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited) / 동료 영입: 티스 마르로우

### node join_price

`data/dialogues/tis_road.json:36` · 화자 티스 마르로우 · **대화 끝**

> 「[smile]그건 할 줄 알아.[/smile]」 티스의 어깨가 눈에 띄게 내려갑니다. 「외상으로 하자. 아주 길게.」

도착 효과: 깃발 켬: [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited) / 동료 영입: 티스 마르로우

### node ahead

`data/dialogues/tis_road.json:37` · 화자 티스 마르로우 · **대화 끝**

> 「응. 당신도.」 티스가 언덕길 쪽으로 먼저 걸어갑니다. 몇 걸음 가다가 돌아보지 않고 손만 흔듭니다.

도착 효과: 깃발 켬: [`tis_at_march`](../10_World_State_and_Flags/flags_stuv.md#tis_at_march)

### node leave

`data/dialogues/tis_road.json:38` · 화자 티스 마르로우 · **대화 끝**

> 「[grin]안녕, 우연.[/grin]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [join](#node-join) | greet「빚 갚으러 온 거야?」 → debt「그냥 '같이 가자' 하면 돼.」 | 깃발 켬: [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited)<br>동료 영입: 티스 마르로우 |
| [join_price](#node-join_price) | greet「빚 갚으러 온 거야?」 → debt「값은 나중에 정하자. 가자.」 | 깃발 켬: [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited)<br>동료 영입: 티스 마르로우 |
| [ahead](#node-ahead) | greet「빚 갚으러 온 거야?」 → debt_cool「안전하진 않아. 그래도 등 뒤는 봐 줄게.」(실패) | 깃발 켬: [`tis_at_march`](../10_World_State_and_Flags/flags_stuv.md#tis_at_march) |
| [leave](#node-leave) | greet「(손만 흔들어 주고 지나간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tis_road_met`](../10_World_State_and_Flags/flags_stuv.md#tis_road_met) | 이 대화 안에서만 쓰임 |
| [`tis_lip_done`](../10_World_State_and_Flags/flags_stuv.md#tis_lip_done) | 이 대화 안에서만 쓰임 |
| [`tc_gold_back`](../10_World_State_and_Flags/flags_stuv.md#tc_gold_back) | 대화 [recruit_tis/tc_again](../04_Dialogue_Database/recruit_tis.md#node-tc_again) 선택지 1 — 선택지 조건(꺼져 있어야 함) |
| [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 tis<br>퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 시작<br>에필로그 `tis` — 에필로그 묶음 tis |
| [`tis_at_march`](../10_World_State_and_Flags/flags_stuv.md#tis_at_march) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함) |

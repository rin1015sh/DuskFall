# recruit_torvan — 토르방 하르크

| 항목 | 내용 |
|---|---|
| 화자 | 토르방 하르크 / Torvan Hark |
| 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | indifferent |
| 규모 | 노드 20 · 선택지 29(조건 5, 판정 2) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 29/29 실행, 줄거리 시뮬레이션이 노드 12/20 방문 |
| 원본 | `data/dialogues/recruit_torvan.json` |
| 기획 메모(원본 note_ko) | [1-04] 남쪽 길, 습격당한 행렬 앞의 토르방. 고블린과 대치 중 → 같이 싸우거나 말로 푼 뒤 첫 대화. 여기서는 무엇을 해도 합류하지 않는다(만나면 torvan_met — 그 뒤로 당신이 한 일을 마음에 둔다). 다음 자리는 사당 옆 무덤(torvan_graves). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)에게 말 걸기(칸 79,125) | 꺼짐(`torvan_recruited`) 그리고 꺼짐(`torvan_at_march`) | `data/maps/ashbrook_vale.json:80` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `torvan_met` | [talk](#node-talk) | `data/dialogues/recruit_torvan.json:8` |
| 2 | 꺼짐(`goblin_toll_passed`) 그리고 꺼짐(`dead_grushak`) 그리고 꺼짐(`grushak_ran`) | [standoff](#node-standoff) | `data/dialogues/recruit_torvan.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_torvan.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n4
  S -->|" torvan_met "| n5
  S -->|"꺼짐( goblin_toll_passed ) 그리고 꺼짐( dead_gr…"| n0
  n0["standoff<br/>부서진 마차 앞에 남자 하나가 칼을 짚고…"]
  n1(["fight<br/>남자가 처음으로 당신을 곁눈질합니다. 「…<br/>⚔ 전투"])
  class n1 fight
  n2(["let_talk<br/>「말.」 남자는 그 낱말을 처음 들어 본…"])
  class n2 fin
  n3(["leave0<br/>「그래. 가.」 남자는 끝까지 돌아보지 …"])
  class n3 fin
  n4["greet<br/>고블린이 물러난 길을 남자가 한참 더 노…<br/>⚑torvan_met"]
  n5["talk<br/>토르방이 다친 다리에서 무게를 옮깁니다.…"]
  n6["caravan<br/>「열넷이었다. 지금은 나 하나. 하늘이 …"]
  n7["cargo<br/>토르방이 처음으로 당신 얼굴을 똑바로 봅…<br/>⚑torvan_knows_cargo"]
  n8["cargo_kind<br/>「그 말은 하지 마라.」 화난 목소리는 …"]
  n9["cargo_hard<br/>「그래.」 토르방이 고개를 끄덕입니다. …"]
  n10["freed<br/>「…둘.」 토르방이 손가락 두 개를 폈다…<br/>⚑torvan_told_freed"]
  n11["leg<br/>토르방은 이를 악물 뿐 막지는 않습니다.…<br/>⚑torvan_leg_tended"]
  n12["leg_no<br/>당신이 천에 손을 대자 토르방이 그 손을…"]
  n13["mark<br/>「…있다. 왼손. 해 반쪽.」 토르방이 …"]
  n14["mark2<br/>「글쎄. 생긴 날 꿈을 꿨다. 문이 하나…"]
  n15["horse<br/>「…그거.」 말보다 손이 먼저 나옵니다.…<br/>⚑torvan_horse_returned"]
  n16["refuse<br/>「안 간다.」 생각해 보지도 않은 대답입…<br/>⚑torvan_asked"]
  n17["refuse2<br/>「네가 죽인 사람들 아니다.」 토르방이 …"]
  n18(["scoff<br/>「이 칼?」 토르방은 칼을 뽑지도 않고 …"])
  class n18 fin
  n19(["later<br/>「그래. 가. …길 가운데로는 걷지 마라…"])
  class n19 fin
  n0 -->|"1. 혼자서 넷을요? 같이 칠게요."| n1
  n0 -->|"2. 싸우지 않고 끝낼 수도 있어요. …"| n2
  n0 -->|"3. 그럼 수고하세요."| n3
  n4 -->|"1. 행렬은 어떻게 됐어요?"| n6
  n4 -->|"2. (그의 이야기를 더 듣는다)"| n5
  n5 -->|"1. 행렬은 어떻게 됐어요?"| n6
  n5 -->|"🔒2. 창살 달린 마차요. 저, 거기 실…"| n7
  n5 -->|"🔒3. 지하에 있던 사람을 둘 꺼냈어요.…"| n10
  n5 -->|"🔒4. 성공: 그 다리로는 얼마 못 가요. 천부…  의학 지혜 DC 10 "| n11
  n5 -.->|"🔒4. 실패: 그 다리로는 얼마 못 가요. 천부…"| n12
  n5 -->|"🔒5. 왜 제 손을 봐요? 당신도 있는 …"| n13
  n5 -->|"🔒6. 이거, 행렬 짐에서 나왔어요. (…"| n15
  n5 -->|"7. 같이 가요. 혼자서는 무리예요."| n16
  n5 -->|"8. 성공: 그 칼, 두고 가. 어차피 못 쓸…  위협 매력 DC 14 "| n18
  n5 -.->|"8. 실패: 그 칼, 두고 가. 어차피 못 쓸…"| n18
  n5 -->|"9. 그럼 알아서 버텨요."| n19
  n6 -->|"1. (다른 걸 묻는다)"| n5
  n7 -->|"1. 당신이 알고 한 일은 아니잖아요."| n8
  n7 -->|"2. 한 번 더 물었어야죠."| n9
  n8 -->|"1. (다른 걸 묻는다)"| n5
  n9 -->|"1. (다른 걸 묻는다)"| n5
  n10 -->|"1. (다른 걸 묻는다)"| n5
  n11 -->|"1. (다른 걸 묻는다)"| n5
  n12 -->|"1. (다른 걸 묻는다)"| n5
  n13 -->|"1. 없애고 싶지 않아요?"| n14
  n13 -->|"2. (다른 걸 묻는다)"| n5
  n14 -->|"1. (다른 걸 묻는다)"| n5
  n15 -->|"1. (다른 걸 묻는다)"| n5
  n16 -->|"1. 그럼 도와줄게요."| n17
  n16 -->|"2. (다른 걸 묻는다)"| n5
  n17 -->|"1. (다른 걸 묻는다)"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node standoff

`data/dialogues/recruit_torvan.json:10` · 화자 토르방 하르크

> 부서진 마차 앞에 남자 하나가 칼을 짚고 서 있습니다. 고블린 쪽에서 눈을 떼지 않은 채 당신에게 말합니다. 「[wary][b]멈춰.[/b] …고블린 아니군. 됐다. 뒤로 돌아가. 이 앞은 내가 본다.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 혼자서 넷을요? 같이 칠게요. | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 싸우지 않고 끝낼 수도 있어요. 제가 말해 볼게요. | — | → [let_talk](#node-let_talk) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 그럼 수고하세요. | — | → [leave0](#node-leave0) | 구현 완료 — 엔진 실행 | `13` |

### node fight

`data/dialogues/recruit_torvan.json:15` · 화자 토르방 하르크 · **대화 끝**

> 남자가 처음으로 당신을 곁눈질합니다. 「왼쪽을 맡아라. [stern]내 앞으로는 나오지 말고.[/stern]」

도착 효과: **전투 시작/적대**: 세력 `road_goblins`

### node let_talk

`data/dialogues/recruit_torvan.json:16` · 화자 토르방 하르크 · **대화 끝**

> 「말.」 남자는 그 낱말을 처음 들어 본 사람처럼 되풀이합니다. 「해 봐라. 안 되면 옆으로 비켜. 칼 길이만큼.」

### node leave0

`data/dialogues/recruit_torvan.json:17` · 화자 토르방 하르크 · **대화 끝**

> 「그래. 가.」 남자는 끝까지 돌아보지 않습니다.

### node greet

`data/dialogues/recruit_torvan.json:18` · 화자 토르방 하르크

> 고블린이 물러난 길을 남자가 한참 더 노려봅니다. 그제야 칼을 내리는데, 칼이 아니라 지팡이처럼 짚습니다. 「…끝났군. 토르방이다. 이 행렬 호위였다. [slow]였다.[/slow]」

자동 판정(숨은 굴림) 의학 DC 10 성공 → 태그 [`torvan_leg_hurt`](../10_World_State_and_Flags/flags_stuv.md#torvan_leg_hurt), 덧붙는 글:

> 왼쪽 다리에 감은 천이 [red]검붉게[/red] 젖어 있습니다. 벽에서 등을 떼지 않는 걸 보니 혼자 서 있기도 힘든 모양입니다.

자동 판정(숨은 굴림) 통찰 DC 12 성공 → 태그 [`torvan_sees_mark`](../10_World_State_and_Flags/flags_stuv.md#torvan_sees_mark), 덧붙는 글:

> 남자의 눈이 당신 손등의 [gold]낙인[/gold]에 꽂혔다가, 들킬까 봐 그러는지 얼른 비켜 갑니다.

도착 효과: 깃발 켬: [`torvan_met`](../10_World_State_and_Flags/flags_stuv.md#torvan_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 행렬은 어떻게 됐어요? | — | → [caravan](#node-caravan) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (그의 이야기를 더 듣는다) | — | → [talk](#node-talk) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight) · 엔진 실행 | `20` |

### node talk

`data/dialogues/recruit_torvan.json:22` · 화자 토르방 하르크

> 토르방이 다친 다리에서 무게를 옮깁니다. 「뭐. 더 있나.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 행렬은 어떻게 됐어요? | — | → [caravan](#node-caravan) | 구현 완료 — 엔진 실행 | `23` |
| 2 | 창살 달린 마차요. 저, 거기 실려 왔어요. | `tc_prisoner` 그리고 꺼짐(`torvan_knows_cargo`) | → [cargo](#node-cargo) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `24` |
| 3 | 지하에 있던 사람을 둘 꺼냈어요. 살아 있어요. | `tc_freed_corin` 그리고 `torvan_knows_cargo` 그리고 꺼짐(`torvan_told_freed`) | → [freed](#node-freed) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `25` |
| 4 | 그 다리로는 얼마 못 가요. 천부터 다시 감죠. | `torvan_leg_hurt` 그리고 꺼짐(`torvan_leg_tended`)<br>🎲 의학(지혜) DC 10 | 성공 → [leg](#node-leg)<br>실패 → [leg_no](#node-leg_no) | 구현 완료 — 엔진 실행 | `26` |
| 5 | 왜 제 손을 봐요? 당신도 있는 거죠, 이 표식. | `torvan_sees_mark` | → [mark](#node-mark) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `27` |
| 6 | 이거, 행렬 짐에서 나왔어요. (나무 말 인형) | `found_wooden_horse` 그리고 꺼짐(`torvan_horse_returned`) | → [horse](#node-horse) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `28` |
| 7 | 같이 가요. 혼자서는 무리예요. | — | → [refuse](#node-refuse) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `29` |
| 8 | 그 칼, 두고 가. 어차피 못 쓸 텐데. | 🎲 위협(매력) DC 14 | 성공 → [scoff](#node-scoff)<br>실패 → [scoff](#node-scoff) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `30` |
| 9 | 그럼 알아서 버텨요. | — | → [later](#node-later) | 구현 완료 — 엔진 실행 | `31` |

### node caravan

`data/dialogues/recruit_torvan.json:33` · 화자 토르방 하르크

> 「열넷이었다. 지금은 나 하나. 하늘이 꿀렁했고, 다들 손을 쥐고 쓰러졌다. 그다음이 고블린. 서 있던 건 나뿐이었다. 호위는 나였고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `34` |

### node cargo

`data/dialogues/recruit_torvan.json:36` · 화자 토르방 하르크

> 토르방이 처음으로 당신 얼굴을 똑바로 봅니다. 「밀가루라고 했다.」 그 말을 하고 나서 한참 동안 아무 말도 하지 않습니다. 「…열일곱 자루. 가벼웠다. 한 번 물었다. [sad]한 번만 물었다.[/sad]」

도착 효과: 깃발 켬: [`torvan_knows_cargo`](../10_World_State_and_Flags/flags_stuv.md#torvan_knows_cargo)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신이 알고 한 일은 아니잖아요. | — | → [cargo_kind](#node-cargo_kind) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `37` |
| 2 | 한 번 더 물었어야죠. | — | → [cargo_hard](#node-cargo_hard) | 구현 완료 — 엔진 실행 | `38` |

### node cargo_kind

`data/dialogues/recruit_torvan.json:40` · 화자 토르방 하르크

> 「[stern]그 말은 하지 마라.[/stern]」 화난 목소리는 아닙니다. 「편해진다. 편해지면 또 안 묻는다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `41` |

### node cargo_hard

`data/dialogues/recruit_torvan.json:43` · 화자 토르방 하르크

> 「그래.」 토르방이 고개를 끄덕입니다. 변명을 기다렸다면 듣지 못할 겁니다. 「[b]그래야 했다.[/b]」

도착 효과: 동료 관계(본 일의 표식): 정직(`honesty`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 엔진 실행 | `44` |

### node freed

`data/dialogues/recruit_torvan.json:46` · 화자 토르방 하르크

> 「…둘.」 토르방이 손가락 두 개를 폈다가, 그 손을 어디에 둘지 몰라 칼자루에 도로 얹습니다. 「그 무너지는 데서. 내가 실어 나른 걸 네가 꺼냈군.」

도착 효과: 깃발 켬: [`torvan_told_freed`](../10_World_State_and_Flags/flags_stuv.md#torvan_told_freed) / 동료 관계(본 일의 표식): 자비(`mercy`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `47` |

### node leg

`data/dialogues/recruit_torvan.json:49` · 화자 토르방 하르크

> 토르방은 이를 악물 뿐 막지는 않습니다. 새로 감은 천을 내려다보고, 발을 한 번 디뎌 봅니다. 「…낫군. 고맙단 말은 살아서 내려간 다음에 하지.」

도착 효과: 깃발 켬: [`torvan_leg_tended`](../10_World_State_and_Flags/flags_stuv.md#torvan_leg_tended) / 동료 관계(본 일의 표식): 자비(`mercy`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 엔진 실행 | `50` |

### node leg_no

`data/dialogues/recruit_torvan.json:52` · 화자 토르방 하르크

> 당신이 천에 손을 대자 토르방이 그 손을 밀어냅니다. 「[stern]놔라. 그렇게 감으면 더 샌다.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 엔진 실행 | `53` |

### node mark

`data/dialogues/recruit_torvan.json:55` · 화자 토르방 하르크

> 「…있다. 왼손. [gold]해 반쪽.[/gold]」 토르방이 그 손을 쥐었다가 펴 보입니다. 「안 아파. 칼도 쥐어진다. 이상한 건 그거다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 없애고 싶지 않아요? | — | → [mark2](#node-mark2) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `56` |
| 2 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 엔진 실행 | `57` |

### node mark2

`data/dialogues/recruit_torvan.json:59` · 화자 토르방 하르크

> 「글쎄. 생긴 날 꿈을 꿨다. [slow]문이 하나 있는데…[/slow]」 토르방은 거기서 말을 끊고 다리에 감은 끈을 당겨 맵니다. 「됐다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `60` |

### node horse

`data/dialogues/recruit_torvan.json:62` · 화자 토르방 하르크

> 「[surprise]…그거.[/surprise]」 말보다 손이 먼저 나옵니다. 「다리 하나 덜 깎았다. 뭐 하러 주워 왔어.」 토르방은 나무 말을 받아 주머니에 넣습니다. 그런데 넣은 손이 주머니에서 나오지 않습니다. 「…고맙다.」

도착 효과: 깃발 켬: [`torvan_horse_returned`](../10_World_State_and_Flags/flags_stuv.md#torvan_horse_returned) / 동료 관계(본 일의 표식): 자비(`mercy`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `63` |

### node refuse

`data/dialogues/recruit_torvan.json:65` · 화자 토르방 하르크

> 「안 간다.」 생각해 보지도 않은 대답입니다. 「묻을 사람이 열셋이다. 그거 하고, 그다음은 그다음에.」

조건부 대사 — `torvan_knows_cargo`일 때 위 글 대신:

> 「안 간다.」 토르방은 창살 달린 마차를 턱으로 가리킵니다. 「저걸 지킨 놈이다, 나는. 그런 놈한테 등을 맡기겠다고? …정신 차려라. 묻을 사람도 열셋이다.」

도착 효과: 깃발 켬: [`torvan_asked`](../10_World_State_and_Flags/flags_stuv.md#torvan_asked)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 도와줄게요. | — | → [refuse2](#node-refuse2) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `66` |
| 2 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 엔진 실행 | `67` |

### node refuse2

`data/dialogues/recruit_torvan.json:69` · 화자 토르방 하르크

> 「네가 죽인 사람들 아니다.」 토르방이 돌아섭니다. 「사당에 땅이 있다더군. 거기 묻는다. 너는 네 길 가라.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `70` |

### node scoff

`data/dialogues/recruit_torvan.json:72` · 화자 토르방 하르크 · **대화 끝**

> 「이 칼?」 토르방은 칼을 뽑지도 않고 손만 얹어 둡니다. 「[angry]와서 가져가 봐. …못 하겠으면 꺼져.[/angry]」

도착 효과: 동료 관계(본 일의 표식): 잔혹(`cruelty`)

### node later

`data/dialogues/recruit_torvan.json:73` · 화자 토르방 하르크 · **대화 끝**

> 「그래. 가. …길 가운데로는 걷지 마라.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [fight](#node-fight) ⚔ | standoff「혼자서 넷을요? 같이 칠게요.」 | **전투 시작/적대**: 세력 `road_goblins` |
| [let_talk](#node-let_talk) | standoff「싸우지 않고 끝낼 수도 있어요. 제가 말해 볼게…」 | 변화 없음 |
| [leave0](#node-leave0) | standoff「그럼 수고하세요.」 | 변화 없음 |
| [scoff](#node-scoff) | talk「그 칼, 두고 가. 어차피 못 쓸 텐데.」(성공) | 동료 관계(본 일의 표식): 잔혹(`cruelty`) |
| [later](#node-later) | talk「그럼 알아서 버텨요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`torvan_met`](../10_World_State_and_Flags/flags_stuv.md#torvan_met) | 대화 [recruit_torvan_march](../04_Dialogue_Database/recruit_torvan_march.md) — 시작 노드 갈림(stranger)(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 이야기에 따라 옮겨 서는 조건(posts)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story2` — 바닥 이야기 장면이 나타남<br>퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 시작 |
| [`torvan_leg_hurt`](../10_World_State_and_Flags/flags_stuv.md#torvan_leg_hurt) | 이 대화 안에서만 쓰임 |
| [`torvan_sees_mark`](../10_World_State_and_Flags/flags_stuv.md#torvan_sees_mark) | 이 대화 안에서만 쓰임 |
| [`torvan_knows_cargo`](../10_World_State_and_Flags/flags_stuv.md#torvan_knows_cargo) | 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)<br>대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 6 — 선택지 조건<br>퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 단계 cargo |
| [`torvan_told_freed`](../10_World_State_and_Flags/flags_stuv.md#torvan_told_freed) | 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 6 — 선택지 조건(꺼져 있어야 함) |
| [`torvan_leg_tended`](../10_World_State_and_Flags/flags_stuv.md#torvan_leg_tended) | 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 8 — 선택지 조건(꺼져 있어야 함) |
| [`torvan_horse_returned`](../10_World_State_and_Flags/flags_stuv.md#torvan_horse_returned) | 대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함) |
| [`torvan_asked`](../10_World_State_and_Flags/flags_stuv.md#torvan_asked) | 퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 단계 asked |

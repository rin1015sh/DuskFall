# gs_borun — 보룬

| 항목 | 내용 |
|---|---|
| 화자 | 보룬 / Borun |
| 인물 | [보룬](../03_NPC_Database/gs_borun.md) |
| 상태 | **구현 완료** |
| 맵 | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |
| 태도 | indifferent |
| 규모 | 노드 32 · 선택지 51(조건 18, 판정 0) · 끝 10 |
| 실행 확인 | 엔진에서 선택지 51/51 실행, 줄거리 시뮬레이션이 노드 18/32 방문 |
| 원본 | `data/dialogues/gs_borun.json` |
| 기획 메모(원본 note_ko) | 거인의 돌계단 — 해를 밀어 다시 뜨게 하려는 바위 거인. 손 하나가 이미 탔다. 베스나를 위해서지만 그 말은 물어봐야 한다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)에게 말 걸기(칸 31,31) | 꺼짐(`gs_met`) 그리고 꺼짐(`dead_gs_borun`) | `data/maps/giant_stair.json:51` |
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)에게 말 걸기(칸 27,13) | `gs_met` 그리고 꺼짐(`dead_gs_borun`) | `data/maps/giant_stair.json:63` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `gs_met` 그리고 `dead_gs_vesna` | [top_alone](#node-top_alone) | `data/dialogues/gs_borun.json:5` |
| 2 | `gs_met` | [top](#node-top) | `data/dialogues/gs_borun.json:5` |
| 3 | `gs_laid` 그리고 `dead_gs_vesna` | [up_alone](#node-up_alone) | `data/dialogues/gs_borun.json:5` |
| 4 | `gs_laid` | [ready](#node-ready) | `data/dialogues/gs_borun.json:5` |
| 5 | `gs_stopped` | [stopped](#node-stopped) | `data/dialogues/gs_borun.json:5` |
| 6 | `gs_borun_met` | [again](#node-again) | `data/dialogues/gs_borun.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gs_borun.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" gs_met  그리고  dead_gs_vesna "| n27
  S -->|" gs_met "| n24
  S -->|" gs_laid  그리고  dead_gs_vesna "| n23
  S -->|" gs_laid "| n20
  S -->|" gs_stopped "| n30
  S -->|" gs_borun_met "| n12
  n0["greet<br/>거인이 단에 무릎을 꿇고 끌을 두드리고 …<br/>⚑gs_borun_met"]
  n1["why<br/>「해가 걸렸소. 걸린 것은 밀면 되오.」…"]
  n2["hand<br/>「달군 돌로 연습했소. 해는 뜨거울 테니…"]
  n3["die<br/>「그럴 수도 있겠소. 뜨는 것을 보고 나…"]
  n4["whom<br/>「베스나. 폭풍의 딸이오. 해가 서던 날…<br/>⚑gs_borun_why"]
  n5["wind<br/>「바람이오. 위에는 바람이 세오. 쌓으면…"]
  n6["golem<br/>「내 일꾼이오. 셋째 단에 있소. 착한데…"]
  n7["graves<br/>끌이 멎습니다. 「…글씨가 있는 돌이었소…<br/>⚑gs_graves_told"]
  n8["graves2<br/>거인은 이름마다 고개를 숙입니다. 다 듣…<br/>금화+140"]
  n9(["belt<br/>「내 허리띠를 쓰시오. 사람한테는 줄일 …<br/>⚑gs_rope"])
  class n9 fin
  n10["pushed<br/>거인이 당신을 봅니다. 그리고 위를 봅니…"]
  n11["knew<br/>「삼 년 전에 한 번, 비가 왔소. 해가…"]
  n12["again<br/>거인이 끌질을 멈추고 옆으로 비켜 앉습니…"]
  n13["years<br/>「알고 있소. 나도 세오. 돌장이가 수를…"]
  n14["anyway<br/>「앉아 있으면 기다리는 것이고, 쌓고 있…"]
  n15["needle<br/>거인이 손을 눈 위에 얹고 오래 봅니다.…"]
  n16["stop<br/>「그러면 나는 여기까지.」 거인이 끌을 …"]
  n17(["stop2<br/>거인은 자기 허리께에서 망치 하나를 꺼내…<br/>⚑gs_stopped<br/>⚑gs_hammer<br/>＋returning_stonehammer"])
  class n17 fin
  n18["truth<br/>끌이 돌 위에서 미끄러집니다. 열다섯 해…<br/>⚑gs_borun_knows"]
  n19(["truth2<br/>「해는 두겠소. 갈 데가 바뀌었으니.」 …"])
  class n19 fin
  n20["ready<br/>거인이 세 단 앞에 서 있습니다. 올라가…"]
  n21["up2<br/>거인의 어깨가 흔들립니다. 산사태 같은 …"]
  n22(["up<br/>거인이 첫 단에 발을 올립니다. 둘째 단…<br/>⚑gs_met"])
  class n22 fin
  n23(["up_alone<br/>거인이 세 단을 오릅니다. 꼭대기에서 그…<br/>⚑gs_met"])
  class n23 fin
  n24["top<br/>두 거인이 단 끝에 걸터앉아 발을 늘어뜨…"]
  n25(["hammer<br/>「이거.」 거인이 망치를 건넵니다. 「던…<br/>＋returning_stonehammer<br/>⚑gs_hammer"])
  class n25 fin
  n26(["leave2<br/>등 뒤에서 거인 하나가 말합니다. 「바람…"])
  class n26 fin
  n27["top_alone<br/>거인은 빈 꼭대기에 앉아 있습니다. 옆자…"]
  n28(["top_alone2<br/>거인은 화를 내지 않습니다. 그게 더 무…"])
  class n28 fin
  n29(["leave3<br/>거인도 더 말하지 않습니다."])
  class n29 fin
  n30["stopped<br/>끌은 단 위에 놓인 그대로입니다. 거인이…"]
  n31(["leave<br/>망치 소리가 다시 시작됩니다. 한 번, …"])
  class n31 fin
  n0 -->|"1. 왜 해까지 계단을 쌓아요?"| n1
  n0 -->|"2. 맨 위가 무너져 있던데요."| n5
  n0 -->|"3. (지나간다)"| n31
  n1 -->|"1. 그 손은 왜 그래요?"| n2
  n1 -->|"2. 누가요?"| n4
  n1 -->|"3. 맨 위가 무너져 있던데요."| n5
  n2 -->|"1. 누구를 위해서 그렇게까지 해요?"| n4
  n2 -->|"2. 그러다 죽어요."| n3
  n3 -->|"1. 누구를 위해서 그렇게까지 해요?"| n4
  n4 -->|"1. 맨 위가 무너져 있던데요."| n5
  n4 -->|"🔒2. 꼭대기에 폭풍 거인이 있어요. 당…"| n18
  n5 -->|"1. '하나 더'요?"| n6
  n5 -->|"🔒2. 바람이 아니에요. 누가 손으로 밀…"| n10
  n5 -->|"🔒3. 벼랑으로 먼저 올라가 볼게요. 줄…"| n9
  n5 -->|"🔒4. 왜 해까지 계단을 쌓아요?"| n1
  n6 -->|"🔒1. 벼랑으로 먼저 올라가 볼게요. 줄…"| n9
  n6 -->|"🔒2. 단에 묘비가 섞여 있어요."| n7
  n6 -->|"3. 가 볼게요."| n31
  n7 -->|"1. (스무 개의 이름을 모두 읽는다)"| n8
  n8 -->|"1. (자루를 받는다)"| n31
  n10 -->|"🔒1. 벼랑으로 먼저 올라가 볼게요. 줄…"| n9
  n10 -->|"2. 알고 있었어요?"| n11
  n11 -->|"🔒1. 벼랑으로 먼저 올라가 볼게요. 줄…"| n9
  n11 -->|"2. 이제 물어봐도 될 것 같아요."| n31
  n12 -->|"🔒1. 왜 해까지 계단을 쌓아요?"| n1
  n12 -->|"🔒2. 맨 위의 단 말인데요."| n5
  n12 -->|"🔒3. 꼭대기에 베스나가 있어요. 당신을…"| n18
  n12 -->|"🔒4. 단에 묘비가 섞여 있어요."| n7
  n12 -->|"🔒5. 사천백 년이 걸려요. 위다가 셈을…"| n13
  n12 -->|"🔒6. 그 해는 하늘에 걸린 게 아니에요…"| n15
  n12 -->|"7. 가 볼게요."| n31
  n13 -->|"1. 그런데도 계속 쌓아요?"| n14
  n13 -->|"2. 말 안 할게요."| n31
  n14 -->|"1. (고개를 끄덕인다)"| n31
  n15 -->|"1. 우리가 가서 놓아줄게요. 해를."| n16
  n15 -->|"2. 아직 하나 더 놓을 단이 있어요."| n31
  n16 -->|"🔒1. 맨 위 세 단만 마저 놓아요. 그…"| n18
  n16 -->|"2. (함께 해를 본다)"| n17
  n18 -->|"1. 하나 더에게 세 단을 놓으라고 할…"| n19
  n18 -->|"2. 해를 안 밀겠다고 약속해 줘요."| n19
  n20 -->|"1. 아무 말 말고, 옆에 앉아요."| n22
  n20 -->|"2. '바람이 세더군.'"| n21
  n20 -->|"3. 손부터 보여 줘요."| n22
  n21 -->|"1. (길을 비켜 준다)"| n22
  n24 -->|"🔒1. 보기 좋네요."| n25
  n24 -->|"2. (조용히 물러난다)"| n26
  n27 -->|"1. 내가 그랬어요."| n28
  n27 -->|"2. (아무 말도 하지 않는다)"| n29
  n30 -->|"🔒1. 꼭대기에 베스나가 있어요. 당신을…"| n18
  n30 -->|"🔒2. 벼랑으로 올라가 보고 싶어요. 줄…"| n9
  n30 -->|"3. (함께 해를 본다)"| n31
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gs_borun.json:10` · 화자 보룬

> 거인이 단에 무릎을 꿇고 끌을 두드리고 있습니다. 한 번 두드리고, 먼지를 불고, 손바닥으로 쓸어 봅니다. 「[slow]발밑을 보시오. 어제 놓은 단이오.[/slow] 아직 서로 낯설어하고 있소.」

도착 효과: 깃발 켬: [`gs_borun_met`](../10_World_State_and_Flags/flags_ghij.md#gs_borun_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 해까지 계단을 쌓아요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 맨 위가 무너져 있던데요. | — | → [wind](#node-wind) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node why

`data/dialogues/gs_borun.json:11` · 화자 보룬

> 「해가 걸렸소. 걸린 것은 밀면 되오.」 거인이 그쪽을 가리킵니다. 가리키는 손의 바닥이 [b]까맣게 갈라져 있습니다.[/b] 「내려가면 밤이 오고, 밤이 지나면 뜨겠지. 뜨는 것이 보고 싶은 이가 있소.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 손은 왜 그래요? | — | → [hand](#node-hand) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 누가요? | — | → [whom](#node-whom) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 맨 위가 무너져 있던데요. | — | → [wind](#node-wind) | 구현 완료 — 엔진 실행 | `11` |

### node hand

`data/dialogues/gs_borun.json:12` · 화자 보룬

> 「달군 돌로 [slow]연습했소.[/slow] 해는 뜨거울 테니까. 처음에는 셋을 셀 때까지 버텼는데, 요즘은 열도 세오.」 거인은 그것이 [proud]자랑스러운[/proud] 얼굴입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 누구를 위해서 그렇게까지 해요? | — | → [whom](#node-whom) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 2 | 그러다 죽어요. | — | → [die](#node-die) | 구현 완료 — 엔진 실행 | `12` |

### node die

`data/dialogues/gs_borun.json:13` · 화자 보룬

> 「그럴 수도 있겠소. [slow]뜨는 것을 보고 나서면 좋겠는데.[/slow]」 끌이 다시 돌에 닿습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 누구를 위해서 그렇게까지 해요? | — | → [whom](#node-whom) | 구현 완료 — 엔진 실행 | `13` |

### node whom

`data/dialogues/gs_borun.json:14` · 화자 보룬

> 「베스나. 폭풍의 딸이오. 해가 서던 날에 그러더군. '한 번만 더 뜨는 걸 봤으면.' 그러고 어디론가 가 버렸소.」 거인이 돌가루를 붑니다. 「[whisper]다 쌓으면 멀리서도 보이겠지. 그러면 오겠지.[/whisper]」

도착 효과: 깃발 켬: [`gs_borun_why`](../10_World_State_and_Flags/flags_ghij.md#gs_borun_why)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 맨 위가 무너져 있던데요. | — | → [wind](#node-wind) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `14` |
| 2 | 꼭대기에 폭풍 거인이 있어요. 당신이 말한 그 사람 같아요. | `gs_vesna_met` | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `14` |

### node wind

`data/dialogues/gs_borun.json:15` · 화자 보룬

> 「바람이오. 위에는 바람이 세오. 쌓으면 넘어뜨리고, 쌓으면 넘어뜨리고.」 거인은 화를 내지 않습니다. 「[slow]바람도 심심한 게지.[/slow] 하나 더가 다시 올려 줄 거요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | '하나 더'요? | — | → [golem](#node-golem) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |
| 2 | 바람이 아니에요. 누가 손으로 밀었어요. | `gs_pushed` 그리고 꺼짐(`gs_vesna_met`) | → [pushed](#node-pushed) | 구현 완료 — 엔진 실행 | `15` |
| 3 | 벼랑으로 먼저 올라가 볼게요. 줄이 있을까요? | 꺼짐(`gs_rope`) | → [belt](#node-belt) | 구현 완료 — 엔진 실행 | `15` |
| 4 | 왜 해까지 계단을 쌓아요? | 꺼짐(`gs_borun_why`) | → [why](#node-why) | 구현 완료 — 엔진 실행 | `15` |

### node golem

`data/dialogues/gs_borun.json:16` · 화자 보룬

> 「내 일꾼이오. 셋째 단에 있소. 착한데, [b]들은 말을 그대로만[/b] 하오.」 거인이 한숨을 쉽니다. 「전에 '손 좀 빌려 달라'고 했다가, [slow]다시 붙이는 데 한나절이 걸렸소.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 벼랑으로 먼저 올라가 볼게요. 줄이 있을까요? | 꺼짐(`gs_rope`) | → [belt](#node-belt) | 구현 완료 — 엔진 실행 | `16` |
| 2 | 단에 묘비가 섞여 있어요. | `gs_graves` 그리고 꺼짐(`gs_graves_told`) | → [graves](#node-graves) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `16` |
| 3 | 가 볼게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `16` |

### node graves

`data/dialogues/gs_borun.json:17` · 화자 보룬

> 끌이 멎습니다. 「…글씨가 있는 돌이었소? 나는 작은 글씨를 못 읽소.」 거인은 손바닥으로 그 단을 쓸어 봅니다. 아주 조심스럽게. 「누구였소. 이름을 읽어 주시오. [b]하나도 빼지 말고.[/b]」

도착 효과: 깃발 켬: [`gs_graves_told`](../10_World_State_and_Flags/flags_ghij.md#gs_graves_told)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (스무 개의 이름을 모두 읽는다) | — | → [graves2](#node-graves2) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `17` |

### node graves2

`data/dialogues/gs_borun.json:18` · 화자 보룬

> 거인은 이름마다 고개를 숙입니다. 다 듣고 나서, 단의 옆면에 큰 글씨로 다시 새기기 시작합니다. 「돌려보내겠소. 오늘 밤에. [slow]…밤이 없으니, 지금.[/slow]」 그가 허리에서 작은 자루를 풀어 줍니다. 「읽어 준 값이오.」

도착 효과: 금화 +140 / 경험치 +150(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (자루를 받는다) | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `18` |

### node belt

`data/dialogues/gs_borun.json:19` · 화자 보룬 · **대화 끝**

> 「내 허리띠를 쓰시오. 사람한테는 줄일 거요.」 거인이 허리띠를 풀어 벼랑 위로 휙 던집니다. 못에 [b]한 번에[/b] 걸립니다. 거인은 한 손으로 바지춤을 잡습니다. 「[whisper]너무 오래 걸리지는 마시오.[/whisper]」

도착 효과: 깃발 켬: [`gs_rope`](../10_World_State_and_Flags/flags_ghij.md#gs_rope)

### node pushed

`data/dialogues/gs_borun.json:20` · 화자 보룬

> 거인이 당신을 봅니다. 그리고 위를 봅니다. 「바람이 [slow]손이 있소?[/slow]」 그는 떨어진 돌에 자기 손을 대어 봅니다. 손자국이 조금 작습니다. 「…[drop]바람이라고 해 두겠소.[/drop]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 벼랑으로 먼저 올라가 볼게요. 줄이 있을까요? | 꺼짐(`gs_rope`) | → [belt](#node-belt) | 구현 완료 — 엔진 실행 | `20` |
| 2 | 알고 있었어요? | — | → [knew](#node-knew) | 구현 완료 — 엔진 실행 | `20` |

### node knew

`data/dialogues/gs_borun.json:21` · 화자 보룬

> 「삼 년 전에 한 번, 비가 왔소. 해가 선 뒤로 처음으로.」 거인이 손바닥을 위로 폅니다. 「[slow]맨 위에만 왔소.[/slow] 가서 물어보면 가 버릴까 봐, 묻지 않았소.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 벼랑으로 먼저 올라가 볼게요. 줄이 있을까요? | 꺼짐(`gs_rope`) | → [belt](#node-belt) | 구현 완료 — 엔진 실행 | `21` |
| 2 | 이제 물어봐도 될 것 같아요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `21` |

### node again

`data/dialogues/gs_borun.json:22` · 화자 보룬

> 거인이 끌질을 멈추고 옆으로 비켜 앉습니다. 산이 비켜 앉는 것 같습니다. 「[slow]쉬었다 가시오.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 해까지 계단을 쌓아요? | 꺼짐(`gs_borun_why`) | → [why](#node-why) | 구현 완료 — 엔진 실행 | `22` |
| 2 | 맨 위의 단 말인데요. | 꺼짐(`gs_vesna_met`) | → [wind](#node-wind) | 구현 완료 — 엔진 실행 | `22` |
| 3 | 꼭대기에 베스나가 있어요. 당신을 기다리는 게 아니라, 말리고 있어요. | `gs_vesna_met` | → [truth](#node-truth) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `22` |
| 4 | 단에 묘비가 섞여 있어요. | `gs_graves` 그리고 꺼짐(`gs_graves_told`) | → [graves](#node-graves) | 구현 완료 — 엔진 실행 | `22` |
| 5 | 사천백 년이 걸려요. 위다가 셈을 해 봤어요. | (`gs_sums` 또는 `gs_sums_told`) | → [years](#node-years) | 구현 완료 — 엔진 실행 | `22` |
| 6 | 그 해는 하늘에 걸린 게 아니에요. 칼레단에서 누가 붙들고 있어요. | `gs_needle` | → [needle](#node-needle) | 구현 완료 — 엔진 실행 | `22` |
| 7 | 가 볼게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `22` |

### node years

`data/dialogues/gs_borun.json:23` · 화자 보룬

> 「알고 있소. 나도 세오. 돌장이가 수를 못 셀 것 같소?」 거인이 [smile]웃습니다.[/smile] 돌 굴러가는 소리가 납니다. 「위다한테는 말하지 마시오. [slow]날마다 '가까워졌다'고 해 주는데, 그 말이 좋소.[/slow]」

도착 효과: {"type": "favor", "who": "isern", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 2}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그런데도 계속 쌓아요? | — | → [anyway](#node-anyway) | 구현 완료 — 엔진 실행 | `23` |
| 2 | 말 안 할게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `23` |

### node anyway

`data/dialogues/gs_borun.json:24` · 화자 보룬

> 「앉아 있으면 [slow]기다리는 것[/slow]이고, 쌓고 있으면 [slow]가는 것[/slow]이오.」 끌이 다시 울립니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 끄덕인다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `24` |

### node needle

`data/dialogues/gs_borun.json:25` · 화자 보룬

> 거인이 손을 눈 위에 얹고 오래 봅니다. 「…그렇구나.」 그가 자기가 쌓은 계단을 내려다봅니다. 삼백마흔두 자를. 「[drop]그럼 옆으로 놓았어야 했소.[/drop]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 우리가 가서 놓아줄게요. 해를. | — | → [stop](#node-stop) | 구현 완료 — 엔진 실행 | `25` |
| 2 | 아직 하나 더 놓을 단이 있어요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `25` |

### node stop

`data/dialogues/gs_borun.json:26` · 화자 보룬

> 「그러면 나는 [slow]여기까지.[/slow]」 거인이 끌을 단 위에 내려놓습니다. 아주 가만히, 잠든 것을 내려놓듯이. 「당신들이 놓아주면, 뜨는 건 여기서도 보이겠소. [whisper]누가 옆에 있으면 더 좋겠고.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 맨 위 세 단만 마저 놓아요. 그 위에 옆자리가 있어요. | `gs_vesna_met` | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `26` |
| 2 | (함께 해를 본다) | — | → [stop2](#node-stop2) | 구현 완료 — 엔진 실행 | `26` |

### node stop2

`data/dialogues/gs_borun.json:27` · 화자 보룬 · **대화 끝**

> 거인은 자기 허리께에서 망치 하나를 꺼내 당신 쪽으로 밀어 놓습니다. 「던지면 돌아오는 놈이오. [slow]나는 이제 던질 데가 없소.[/slow]」

도착 효과: 깃발 켬: [`gs_stopped`](../10_World_State_and_Flags/flags_ghij.md#gs_stopped) / 깃발 켬: [`gs_hammer`](../10_World_State_and_Flags/flags_ghij.md#gs_hammer) / 아이템 얻음: [돌아오는 돌망치](../07_Item_and_Equipment_Database/magic_weapons.md#returning_stonehammer) ×1 / 경험치 +200(맵별 배율 적용)

### node truth

`data/dialogues/gs_borun.json:28` · 화자 보룬

> 끌이 돌 위에서 미끄러집니다. 열다섯 해 만에 처음 빗나간 끌질입니다. 「[tremble]…내 손을 보았소?[/tremble]」 거인이 탄 손바닥을 허벅지에 문지릅니다. 「이걸 걱정한 거로군. 그래서 밀었군. [slow]혼자, 저 위에서.[/slow]」

도착 효과: 깃발 켬: [`gs_borun_knows`](../10_World_State_and_Flags/flags_ghij.md#gs_borun_knows)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하나 더에게 세 단을 놓으라고 할게요. 올라가서 보여 줘요. | — | → [truth2](#node-truth2) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `28` |
| 2 | 해를 안 밀겠다고 약속해 줘요. | — | → [truth2](#node-truth2) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `28` |

### node truth2

`data/dialogues/gs_borun.json:29` · 화자 보룬 · **대화 끝**

> 「해는 두겠소. [slow]갈 데가 바뀌었으니.[/slow]」 거인이 떨어진 돌을 하나씩 들여다봅니다. 「하나 더한테는 말을 잘 골라야 하오. [b]아래부터, 빈자리부터.[/b] 나는 늘 '하나 더'라고만 해서… 그게 제 이름인 줄 아오.」

### node ready

`data/dialogues/gs_borun.json:30` · 화자 보룬

> 거인이 세 단 앞에 서 있습니다. 올라가지는 않습니다. 「[whisper]먼지가 묻었소?[/whisper]」 그가 수염도 없는 턱을 쓸어내립니다. 「열다섯 해요. 뭐라고 하면 좋겠소?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아무 말 말고, 옆에 앉아요. | — | → [up](#node-up) | 구현 완료 — 엔진 실행 | `30` |
| 2 | '바람이 세더군.' | — | → [up2](#node-up2) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `30` |
| 3 | 손부터 보여 줘요. | — | → [up](#node-up) | 구현 완료 — 엔진 실행 | `30` |

### node up2

`data/dialogues/gs_borun.json:31` · 화자 보룬

> 거인의 어깨가 흔들립니다. 산사태 같은 [grin]웃음[/grin]입니다. 「그거 좋소. 그걸로 하겠소.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (길을 비켜 준다) | — | → [up](#node-up) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `31` |

### node up

`data/dialogues/gs_borun.json:32` · 화자 보룬 · **대화 끝**

> 거인이 첫 단에 발을 올립니다. 둘째 단. 셋째 단에서 한참 멈춥니다. 그리고 위에서, 비가 오기 시작합니다. 맨 위에만.

도착 효과: 깃발 켬: [`gs_met`](../10_World_State_and_Flags/flags_ghij.md#gs_met) / 경험치 +250(맵별 배율 적용) / {"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"} / {"type": "favor", "who": "iren", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 2}"}

### node up_alone

`data/dialogues/gs_borun.json:33` · 화자 보룬 · **대화 끝**

> 거인이 세 단을 오릅니다. 꼭대기에서 그는 오래 서 있습니다. 바닥에 그을린 자국이 있고, 말라 가는 물이 있습니다. 거인은 자기 손을 그 물에 가만히 대어 봅니다.

도착 효과: 깃발 켬: [`gs_met`](../10_World_State_and_Flags/flags_ghij.md#gs_met) / {"type": "favor", "who": "bruna", "add": -3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": -3}"} / {"type": "favor", "who": "iren", "add": -3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -3}"}

### node top

`data/dialogues/gs_borun.json:34` · 화자 보룬

> 두 거인이 단 끝에 걸터앉아 발을 늘어뜨리고 있습니다. 「[smile]해는 그대로요.[/smile]」 보룬이 말합니다. 탄 손은 베스나의 두 손 사이에 있습니다. 거기에만 이슬비가 내립니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 보기 좋네요. | 꺼짐(`gs_hammer`) | → [hammer](#node-hammer) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `34` |
| 2 | (조용히 물러난다) | — | → [leave2](#node-leave2) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `34` |

### node hammer

`data/dialogues/gs_borun.json:35` · 화자 보룬 · **대화 끝**

> 「이거.」 거인이 망치를 건넵니다. 「던지면 돌아오는 놈이오. [slow]가 버린 것이 돌아오면 좋겠다 싶을 때 만들었소.[/slow] 이제 나는 됐소.」

도착 효과: 아이템 얻음: [돌아오는 돌망치](../07_Item_and_Equipment_Database/magic_weapons.md#returning_stonehammer) ×1 / 깃발 켬: [`gs_hammer`](../10_World_State_and_Flags/flags_ghij.md#gs_hammer)

### node leave2

`data/dialogues/gs_borun.json:36` · 화자 보룬 · **대화 끝**

> 등 뒤에서 거인 하나가 말합니다. 「바람이 세군.」 다른 하나가 [grin]웃음을 터뜨립니다.[/grin]

### node top_alone

`data/dialogues/gs_borun.json:37` · 화자 보룬

> 거인은 빈 꼭대기에 앉아 있습니다. 옆자리를 하나 비워 두었습니다. 「[drop]비가 그쳤소.[/drop]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내가 그랬어요. | — | → [top_alone2](#node-top_alone2) | 구현 완료 — 엔진 실행 | `37` |
| 2 | (아무 말도 하지 않는다) | — | → [leave3](#node-leave3) | 구현 완료 — 엔진 실행 | `37` |

### node top_alone2

`data/dialogues/gs_borun.json:38` · 화자 보룬 · **대화 끝**

> 거인은 화를 내지 않습니다. 그게 더 무겁습니다. 「내려가시오. 발밑을 보고. [drop]그 단은 어제 놓았소.[/drop]」

### node leave3

`data/dialogues/gs_borun.json:39` · 화자 보룬 · **대화 끝**

> 거인도 더 말하지 않습니다.

### node stopped

`data/dialogues/gs_borun.json:40` · 화자 보룬

> 끌은 단 위에 놓인 그대로입니다. 거인이 해를 보고 있습니다. 「서두르지는 마시오. [smile]나는 이제 기다리는 것도 할 줄 아오.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 꼭대기에 베스나가 있어요. 당신을 말리려고요. | `gs_vesna_met` 그리고 꺼짐(`gs_borun_knows`) | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `40` |
| 2 | 벼랑으로 올라가 보고 싶어요. 줄이 있을까요? | 꺼짐(`gs_rope`) | → [belt](#node-belt) | 구현 완료 — 엔진 실행 | `40` |
| 3 | (함께 해를 본다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `40` |

### node leave

`data/dialogues/gs_borun.json:41` · 화자 보룬 · **대화 끝**

> 망치 소리가 다시 시작됩니다. 한 번, 그리고 먼지를 부는 숨 한 번.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [belt](#node-belt) | stopped「벼랑으로 올라가 보고 싶어요. 줄이 있을까요?」 | 깃발 켬: [`gs_rope`](../10_World_State_and_Flags/flags_ghij.md#gs_rope) |
| [stop2](#node-stop2) | again「그 해는 하늘에 걸린 게 아니에요. 칼레단에서 …」 → needle「우리가 가서 놓아줄게요. 해를.」 → stop「(함께 해를 본다)」 | 깃발 켬: [`gs_stopped`](../10_World_State_and_Flags/flags_ghij.md#gs_stopped)<br>깃발 켬: [`gs_hammer`](../10_World_State_and_Flags/flags_ghij.md#gs_hammer)<br>아이템 얻음: [돌아오는 돌망치](../07_Item_and_Equipment_Database/magic_weapons.md#returning_stonehammer) ×1<br>경험치 +200(맵별 배율 적용) |
| [truth2](#node-truth2) | stopped「꼭대기에 베스나가 있어요. 당신을 말리려고요.」 → truth「하나 더에게 세 단을 놓으라고 할게요. 올라가서…」 | 변화 없음 |
| [up](#node-up) | ready「아무 말 말고, 옆에 앉아요.」 | 깃발 켬: [`gs_met`](../10_World_State_and_Flags/flags_ghij.md#gs_met)<br>경험치 +250(맵별 배율 적용)<br>{"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"}<br>{"type": "favor", "who": "iren", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 2}"} |
| [up_alone](#node-up_alone) | 바로 | 깃발 켬: [`gs_met`](../10_World_State_and_Flags/flags_ghij.md#gs_met)<br>{"type": "favor", "who": "bruna", "add": -3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": -3}"}<br>{"type": "favor", "who": "iren", "add": -3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -3}"} |
| [hammer](#node-hammer) | top「보기 좋네요.」 | 아이템 얻음: [돌아오는 돌망치](../07_Item_and_Equipment_Database/magic_weapons.md#returning_stonehammer) ×1<br>깃발 켬: [`gs_hammer`](../10_World_State_and_Flags/flags_ghij.md#gs_hammer) |
| [leave2](#node-leave2) | top「(조용히 물러난다)」 | 변화 없음 |
| [top_alone2](#node-top_alone2) | top_alone「내가 그랬어요.」 | 변화 없음 |
| [leave3](#node-leave3) | top_alone「(아무 말도 하지 않는다)」 | 변화 없음 |
| [leave](#node-leave) | stopped「(함께 해를 본다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`gs_borun_met`](../10_World_State_and_Flags/flags_ghij.md#gs_borun_met) | 퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 시작<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 borun |
| [`gs_borun_why`](../10_World_State_and_Flags/flags_ghij.md#gs_borun_why) | 대화 [gs_vesna/push](../04_Dialogue_Database/gs_vesna.md#node-push) 선택지 2 — 선택지 조건<br>대화 [gs_vesna/down](../04_Dialogue_Database/gs_vesna.md#node-down) 선택지 1 — 선택지 조건<br>대화 [gs_vesna/again](../04_Dialogue_Database/gs_vesna.md#node-again) 선택지 1 — 선택지 조건 |
| [`gs_graves_told`](../10_World_State_and_Flags/flags_ghij.md#gs_graves_told) | 이 대화 안에서만 쓰임 |
| [`gs_rope`](../10_World_State_and_Flags/flags_ghij.md#gs_rope) | 대화 [gs_wida/who](../04_Dialogue_Database/gs_wida.md#node-who) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_wida/sums](../04_Dialogue_Database/gs_wida.md#node-sums) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_wida/tell](../04_Dialogue_Database/gs_wida.md#node-tell) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_wida/kind](../04_Dialogue_Database/gs_wida.md#node-kind) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 1 — 선택지 조건<br>대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md) 지름길 `42.0,22.0-40.0,18.0` — 지름길 열림<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 rope |
| [`gs_stopped`](../10_World_State_and_Flags/flags_ghij.md#gs_stopped) | 대화 [gs_wida](../04_Dialogue_Database/gs_wida.md) — 시작 노드 갈림(stopped)<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 stopped (완료)<br>에필로그 `byroads/gs_rested` — 에필로그 장면 |
| [`gs_hammer`](../10_World_State_and_Flags/flags_ghij.md#gs_hammer) | 이 대화 안에서만 쓰임 |
| [`gs_borun_knows`](../10_World_State_and_Flags/flags_ghij.md#gs_borun_knows) | 대화 [gs_golem/order](../04_Dialogue_Database/gs_golem.md#node-order) 선택지 4 — 선택지 조건<br>대화 [gs_golem/order](../04_Dialogue_Database/gs_golem.md#node-order) 선택지 5 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_vesna/down](../04_Dialogue_Database/gs_vesna.md#node-down) 선택지 2 — 선택지 조건<br>대화 [gs_vesna/again](../04_Dialogue_Database/gs_vesna.md#node-again) 선택지 2 — 선택지 조건 |
| [`gs_met`](../10_World_State_and_Flags/flags_ghij.md#gs_met) | 대화 [gs_vesna](../04_Dialogue_Database/gs_vesna.md) — 시작 노드 갈림(top)<br>대화 [gs_wida](../04_Dialogue_Database/gs_wida.md) — 시작 노드 갈림(alone)<br>대화 [gs_wida](../04_Dialogue_Database/gs_wida.md) — 시작 노드 갈림(met)<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun_top`) — 인물·적 등장 조건<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md) 화면 `story5` — 바닥 이야기 장면이 나타남<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 met (완료)<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 alone (완료)<br>에필로그 `byroads/gs_sunrise` — 에필로그 장면<br>에필로그 `byroads/gs_empty_seat` — 에필로그 장면<br>에필로그 `byroads/gs_rested` — 에필로그 장면(꺼져 있어야 함) |

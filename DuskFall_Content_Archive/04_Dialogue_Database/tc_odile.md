# tc_odile — 오딜

| 항목 | 내용 |
|---|---|
| 화자 | 오딜 / Odile |
| 인물 | [오딜](../03_NPC_Database/tithe_cells__odile.md) |
| 상태 | **부분 구현** |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |
| 태도 | friendly |
| 규모 | 노드 8 · 선택지 30(조건 24, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 30/30 실행, 줄거리 시뮬레이션이 노드 1/8 방문 |
| 원본 | `data/dialogues/tc_odile.json` |
| 기획 메모(원본 note_ko) | 의무실 — 갇힌 채로 갇힌 사람을 돌보는 약초꾼. 짧은 휴식·긴 휴식·야영 물자를 겪어 보는 방(bunks). 셋이 기름 창고에서 기다린다고 알려 준다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [오딜](../03_NPC_Database/tithe_cells__odile.md)에게 말 걸기(칸 54,4) | 조건 없음(항상) | `data/maps/tithe_cells.json:145` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `tc_oil_won` | [after](#node-after) | `data/dialogues/tc_odile.json:5` |
| 2 | `tc_od_met` | [again](#node-again) | `data/dialogues/tc_odile.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/tc_odile.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" tc_oil_won "| n7
  S -->|" tc_od_met "| n1
  n0["greet<br/>당신이 문을 닫자 복도의 돌 떨어지는 소…<br/>⚑tc_od_met"]
  n1["again<br/>「아직 안 갔어요? 천장이 잠잠해졌어요.…"]
  n2["who<br/>「오딜이에요. 약초를 팔았어요. 지금은 …<br/>⚑tc_od_who"]
  n3["rest<br/>「침대는 많아요. 주인이 없어서.」 오딜…<br/>⚑tc_od_rest"]
  n4["gone<br/>「걸을 수 있는 사람은 어젯밤에 셋 남았…<br/>⚑tc_od_gone"]
  n5["come<br/>오딜이 침대를 하나씩 봅니다. 다 비어 …<br/>⚑tc_od_come<br/>＋potion_of_healing"]
  n6(["bye<br/>「발밑 조심해요. 저 방은 기름이 새요.…"])
  class n6 fin
  n7(["after<br/>오딜이 문턱에 서서 기름 창고 쪽을 봅니…<br/>⚑tc_od_free"])
  class n7 fin
  n0 -->|"🔒1. 당신도 갇힌 사람이에요?"| n2
  n0 -->|"🔒2. 여기서 좀 누워도 될까요?"| n3
  n0 -->|"🔒3. 다친 사람들은 다 어디 갔어요?"| n4
  n0 -->|"🔒4. 같이 나가요. 지금이면 나갈 수 …"| n5
  n0 -->|"5. 고마워요. 우리는 가 볼게요."| n6
  n1 -->|"🔒1. 당신도 갇힌 사람이에요?"| n2
  n1 -->|"🔒2. 여기서 좀 누워도 될까요?"| n3
  n1 -->|"🔒3. 다친 사람들은 다 어디 갔어요?"| n4
  n1 -->|"🔒4. 같이 나가요. 지금이면 나갈 수 …"| n5
  n1 -->|"5. 고마워요. 우리는 가 볼게요."| n6
  n2 -.->|"🔒1. 당신도 갇힌 사람이에요?"| n2
  n2 -->|"🔒2. 여기서 좀 누워도 될까요?"| n3
  n2 -->|"🔒3. 다친 사람들은 다 어디 갔어요?"| n4
  n2 -->|"🔒4. 같이 나가요. 지금이면 나갈 수 …"| n5
  n2 -->|"5. 고마워요. 우리는 가 볼게요."| n6
  n3 -->|"🔒1. 당신도 갇힌 사람이에요?"| n2
  n3 -.->|"🔒2. 여기서 좀 누워도 될까요?"| n3
  n3 -->|"🔒3. 다친 사람들은 다 어디 갔어요?"| n4
  n3 -->|"🔒4. 같이 나가요. 지금이면 나갈 수 …"| n5
  n3 -->|"5. 고마워요. 우리는 가 볼게요."| n6
  n4 -->|"🔒1. 당신도 갇힌 사람이에요?"| n2
  n4 -->|"🔒2. 여기서 좀 누워도 될까요?"| n3
  n4 -.->|"🔒3. 다친 사람들은 다 어디 갔어요?"| n4
  n4 -->|"🔒4. 같이 나가요. 지금이면 나갈 수 …"| n5
  n4 -->|"5. 고마워요. 우리는 가 볼게요."| n6
  n5 -->|"🔒1. 당신도 갇힌 사람이에요?"| n2
  n5 -->|"🔒2. 여기서 좀 누워도 될까요?"| n3
  n5 -.->|"🔒3. 다친 사람들은 다 어디 갔어요?"| n4
  n5 -.->|"🔒4. 같이 나가요. 지금이면 나갈 수 …"| n5
  n5 -->|"5. 고마워요. 우리는 가 볼게요."| n6
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/tc_odile.json:10` · 화자 오딜

> 당신이 문을 닫자 복도의 돌 떨어지는 소리가 멀어집니다. 침대 사이에서 앞치마를 두른 여자가 가위를 들고 돌아봅니다. 당신의 얼굴을, 다음에 신발을, 마지막으로 손등을 봅니다. 「[tired]…수금꾼은 아니네요. 수금꾼은 문을 안 닫거든요.[/tired]」

도착 효과: 깃발 켬: [`tc_od_met`](../10_World_State_and_Flags/flags_stuv.md#tc_od_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신도 갇힌 사람이에요? | 꺼짐(`tc_od_who`) | → [who](#node-who) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 여기서 좀 누워도 될까요? | 꺼짐(`tc_od_rest`) | → [rest](#node-rest) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 다친 사람들은 다 어디 갔어요? | 꺼짐(`tc_od_gone`) | → [gone](#node-gone) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 같이 나가요. 지금이면 나갈 수 있어요. | 꺼짐(`tc_od_come`) 그리고 `tc_od_gone` | → [come](#node-come) | 구현 완료 — 엔진 실행 | `10` |
| 5 | 고마워요. 우리는 가 볼게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `10` |

### node again

`data/dialogues/tc_odile.json:11` · 화자 오딜

> 「아직 안 갔어요? 천장이 잠잠해졌어요. 그렇다고 믿지는 말고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신도 갇힌 사람이에요? | 꺼짐(`tc_od_who`) | → [who](#node-who) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 여기서 좀 누워도 될까요? | 꺼짐(`tc_od_rest`) | → [rest](#node-rest) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 다친 사람들은 다 어디 갔어요? | 꺼짐(`tc_od_gone`) | → [gone](#node-gone) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 같이 나가요. 지금이면 나갈 수 있어요. | 꺼짐(`tc_od_come`) 그리고 `tc_od_gone` | → [come](#node-come) | 구현 완료 — 엔진 실행 | `11` |
| 5 | 고마워요. 우리는 가 볼게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `11` |

### node who

`data/dialogues/tc_odile.json:12` · 화자 오딜

> 「오딜이에요. 약초를 팔았어요. 지금은 팔릴 사람을 고치고 있고요.」 가위를 앞치마에 넣습니다. 「걷지 못하면 값이 안 나가니까. 그래서 저만 여기 오래 있었어요. [slow]고치는 사람은 안 데려가더라고요.[/slow]」

도착 효과: 깃발 켬: [`tc_od_who`](../10_World_State_and_Flags/flags_stuv.md#tc_od_who)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신도 갇힌 사람이에요? | 꺼짐(`tc_od_who`) | → [who](#node-who) | 사용되지 않음 — 엔진 실행 | `12` |
| 2 | 여기서 좀 누워도 될까요? | 꺼짐(`tc_od_rest`) | → [rest](#node-rest) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 다친 사람들은 다 어디 갔어요? | 꺼짐(`tc_od_gone`) | → [gone](#node-gone) | 구현 완료 — 엔진 실행 | `12` |
| 4 | 같이 나가요. 지금이면 나갈 수 있어요. | 꺼짐(`tc_od_come`) 그리고 `tc_od_gone` | → [come](#node-come) | 구현 완료 — 엔진 실행 | `12` |
| 5 | 고마워요. 우리는 가 볼게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `12` |

### node rest

`data/dialogues/tc_odile.json:13` · 화자 오딜

> 「침대는 많아요. 주인이 없어서.」 오딜이 이불을 하나 털어 줍니다. 「한 시간쯤 숨만 돌려도 상처는 반쯤 아물어요. 하룻밤 푹 자면 다 나을 거고. 자려면 먹을 게 있어야 하는데… 저기 구석 상자에 그 사람들 [gold]식량[/gold]이 있어요. 제가 못 본 걸로 할게요. 문에 빗장 걸면 아침까지는 아무도 안 와요. [wary]복도가 저 모양이라 올 길도 없고.[/wary]」

도착 효과: 깃발 켬: [`tc_od_rest`](../10_World_State_and_Flags/flags_stuv.md#tc_od_rest)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신도 갇힌 사람이에요? | 꺼짐(`tc_od_who`) | → [who](#node-who) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 여기서 좀 누워도 될까요? | 꺼짐(`tc_od_rest`) | → [rest](#node-rest) | 사용되지 않음 — 엔진 실행 | `13` |
| 3 | 다친 사람들은 다 어디 갔어요? | 꺼짐(`tc_od_gone`) | → [gone](#node-gone) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 같이 나가요. 지금이면 나갈 수 있어요. | 꺼짐(`tc_od_come`) 그리고 `tc_od_gone` | → [come](#node-come) | 구현 완료 — 엔진 실행 | `13` |
| 5 | 고마워요. 우리는 가 볼게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `13` |

### node gone

`data/dialogues/tc_odile.json:14` · 화자 오딜

> 「걸을 수 있는 사람은 어젯밤에 셋 남았어요. 광부 하나, 노인 하나, 겁 많은 애 하나.」 오딜이 남쪽 문을 턱으로 가리킵니다. 「하늘이 꿀렁하니까 셋이 의자 다리를 분질러 들고 저리 갔어요. 기름 창고. 거길 지나야 계단이거든요. 안 돌아왔고, 조용해요. [whisper]아직 안 싸운 거예요. 숨어서 기다리는 거지.[/whisper]」

도착 효과: 깃발 켬: [`tc_od_gone`](../10_World_State_and_Flags/flags_stuv.md#tc_od_gone)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신도 갇힌 사람이에요? | 꺼짐(`tc_od_who`) | → [who](#node-who) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 여기서 좀 누워도 될까요? | 꺼짐(`tc_od_rest`) | → [rest](#node-rest) | 구현 완료 — 엔진 실행 | `14` |
| 3 | 다친 사람들은 다 어디 갔어요? | 꺼짐(`tc_od_gone`) | → [gone](#node-gone) | 사용되지 않음 — 엔진 실행 | `14` |
| 4 | 같이 나가요. 지금이면 나갈 수 있어요. | 꺼짐(`tc_od_come`) 그리고 `tc_od_gone` | → [come](#node-come) | 구현 완료 — 엔진 실행 | `14` |
| 5 | 고마워요. 우리는 가 볼게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `14` |

### node come

`data/dialogues/tc_odile.json:15` · 화자 오딜

> 오딜이 침대를 하나씩 봅니다. 다 비어 있습니다. 「…아직 하나 들어올 것 같아서요. 저기서 싸우면 누가 다칠 거잖아요.」 오딜은 붕대를 둘둘 감아 당신 손에 물약과 함께 쥐여 줍니다. 「끝나면 불러요. 그때는 저도 갈게요. [slow]이번에는 고쳐서 내보내는 게 아니라, 같이 나가는 거니까.[/slow]」

도착 효과: 깃발 켬: [`tc_od_come`](../10_World_State_and_Flags/flags_stuv.md#tc_od_come) / 아이템 얻음: [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신도 갇힌 사람이에요? | 꺼짐(`tc_od_who`) | → [who](#node-who) | 구현 완료 — 엔진 실행 | `15` |
| 2 | 여기서 좀 누워도 될까요? | 꺼짐(`tc_od_rest`) | → [rest](#node-rest) | 구현 완료 — 엔진 실행 | `15` |
| 3 | 다친 사람들은 다 어디 갔어요? | 꺼짐(`tc_od_gone`) | → [gone](#node-gone) | 사용되지 않음 — 엔진 실행 | `15` |
| 4 | 같이 나가요. 지금이면 나갈 수 있어요. | 꺼짐(`tc_od_come`) 그리고 `tc_od_gone` | → [come](#node-come) | 사용되지 않음 — 엔진 실행 | `15` |
| 5 | 고마워요. 우리는 가 볼게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `15` |

### node bye

`data/dialogues/tc_odile.json:16` · 화자 오딜 · **대화 끝**

> 「발밑 조심해요. 저 방은 기름이 새요.」 오딜은 벌써 다음 붕대를 자르고 있습니다.

### node after

`data/dialogues/tc_odile.json:17` · 화자 오딜 · **대화 끝**

> 오딜이 문턱에 서서 기름 창고 쪽을 봅니다. 가위는 앞치마에 들어 있습니다. 「끝났어요? 다 걸어서 나왔어요?」 당신이 고개를 끄덕이자 오딜은 빈 침대의 이불을 전부 개기 시작합니다. 「먼저 가요. 이거만 개고 갈게요. [smile]다음에 누울 사람이 없게.[/smile]」

도착 효과: 깃발 켬: [`tc_od_free`](../10_World_State_and_Flags/flags_stuv.md#tc_od_free)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [bye](#node-bye) | again「고마워요. 우리는 가 볼게요.」 | 변화 없음 |
| [after](#node-after) | 바로 | 깃발 켬: [`tc_od_free`](../10_World_State_and_Flags/flags_stuv.md#tc_od_free) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tc_od_met`](../10_World_State_and_Flags/flags_stuv.md#tc_od_met) | 이 대화 안에서만 쓰임 |
| [`tc_od_who`](../10_World_State_and_Flags/flags_stuv.md#tc_od_who) | 이 대화 안에서만 쓰임 |
| [`tc_od_rest`](../10_World_State_and_Flags/flags_stuv.md#tc_od_rest) | 이 대화 안에서만 쓰임 |
| [`tc_od_gone`](../10_World_State_and_Flags/flags_stuv.md#tc_od_gone) | 이 대화 안에서만 쓰임 |
| [`tc_od_come`](../10_World_State_and_Flags/flags_stuv.md#tc_od_come) | 이 대화 안에서만 쓰임 |
| [`tc_od_free`](../10_World_State_and_Flags/flags_stuv.md#tc_od_free) | ⚠ 쓰는 곳 없음 |

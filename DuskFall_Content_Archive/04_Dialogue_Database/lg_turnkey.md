# lg_turnkey — 등불 간수

| 항목 | 내용 |
|---|---|
| 화자 | 등불 간수 / A Turnkey |
| 인물 | [등불 간수](../03_NPC_Database/lightless_gaol__yard_a.md), [사슬잡이 간수](../03_NPC_Database/lightless_gaol__yard_c.md), [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md), [사슬잡이 간수](../03_NPC_Database/lightless_gaol__post_b.md), [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md) |
| 상태 | **구현 완료** |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 14(조건 4, 판정 4) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 6/8 방문 |
| 원본 | `data/dialogues/lg_turnkey.json` |
| 기획 메모(원본 note_ko) | 중립 간수 모두가 쓴다. 교대인 척하면 lg_pass(온 옥을 걸어 다닌다) — 간수장 대화가 그것을 알아본다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__yard_a.md)에게 말 걸기(칸 24,33) | 꺼짐(`lg_gate_up`) | `data/maps/lightless_gaol.json:242` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__yard_a.md)에게 말 걸기(칸 44,36) | 꺼짐(`lg_gate_up`) | `data/maps/lightless_gaol.json:254` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [사슬잡이 간수](../03_NPC_Database/lightless_gaol__yard_c.md)에게 말 걸기(칸 35,29) | 꺼짐(`lg_gate_up`) | `data/maps/lightless_gaol.json:266` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md)에게 말 걸기(칸 21,11) | 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) | `data/maps/lightless_gaol.json:277` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md)에게 말 걸기(칸 44,12) | 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) | `data/maps/lightless_gaol.json:289` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md)에게 말 걸기(칸 24,18) | 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) | `data/maps/lightless_gaol.json:301` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [사슬잡이 간수](../03_NPC_Database/lightless_gaol__post_b.md)에게 말 걸기(칸 27,16) | 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) | `data/maps/lightless_gaol.json:312` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md)에게 말 걸기(칸 157,12) | 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) | `data/maps/lightless_gaol.json:323` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md)에게 말 걸기(칸 165,4) | 꺼짐(`lg_gate_up`) | `data/maps/lightless_gaol.json:335` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_turnkey.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>간수는 당신 얼굴은 쳐다보지도 않습니다.…"]
  n1["orders<br/>「등을 맡긴 분이 있다. 꺼지기 전에는 …"]
  n2["greet2<br/>그 이름을 듣자 간수의 등불이 조금 흔들…"]
  n3(["notyet<br/>「그럼 계속 걸어야겠군.」 간수는 등을 …"])
  class n3 fin
  n4["hand<br/>등자루를 쥔 손가락은 그대로 굳어서 펴지…"]
  n5["blank<br/>등불에 눈이 부셔서 손이 잘 보이지 않습…"]
  n6["relief<br/>「…교대.」 간수는 그 말을 몇 번이고 …"]
  n7(["caught<br/>등불이 당신 눈높이까지 쑥 올라옵니다. …<br/>⚔ 전투"])
  class n7 fight
  n0 -->|"🔒1. 성공: 교대다. 네 등은 기름이 다 됐어…  기만 매력 DC 16 "| n6
  n0 -.->|"🔒1. 실패: 교대다. 네 등은 기름이 다 됐어…"| n7
  n0 -->|"2. 성공: (등불을 든 손을 본다)  통찰 지혜 DC 13 "| n4
  n0 -.->|"2. 실패: (등불을 든 손을 본다)"| n5
  n0 -->|"3. 누구 명으로 여기를 지키지?"| n1
  n0 -->|"4. (칼을 뽑는다)"| n7
  n0 -->|"🔒6. (간수의 얼굴로 등을 들어 보인다…"| n6
  n1 -->|"1. 점등인이군."| n2
  n2 -->|"1. 아직."| n3
  n2 -->|"🔒2. 성공: 됐어. 한밤중이야. 그러니까 이제…  기만 매력 DC 13 "| n6
  n2 -.->|"🔒2. 실패: 됐어. 한밤중이야. 그러니까 이제…"| n7
  n4 -->|"🔒1. 성공: 교대다. (손을 등자루 밑에 받쳐…  기만 매력 DC 12 "| n6
  n4 -.->|"🔒1. 실패: 교대다. (손을 등자루 밑에 받쳐…"| n7
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_turnkey.json:9` · 화자 등불 간수

> 간수는 당신 얼굴은 쳐다보지도 않습니다. 손에 등불이 있는지만 봅니다. 「[slow]…교대인가.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 교대다. 네 등은 기름이 다 됐어. | 꺼짐(`lg_pass`)<br>🎲 기만(매력) DC 16 | 성공 → [relief](#node-relief)<br>실패 → [caught](#node-caught)<br>실패 대답: 간수가 제 등을 귀에 대고 흔들어 봅니다. 기름이 찰랑거리는 소리가 당신한테까지 들립니다. 「[wary]기름은 줄지 않는다. 십오 년 동안. [b]교대라면 안다.[/b][/wary]」 등불이 당신 눈높이까지 올라오고, 다른 등불들이 한꺼번에 이쪽으로 돌아섭니다. | 구현 완료 — 엔진 실행 | `9` |
| 2 | (등불을 든 손을 본다) | 🎲 통찰(지혜) DC 13 | 성공 → [hand](#node-hand)<br>실패 → [blank](#node-blank) | 구현 완료 — 엔진 실행 | `9` |
| 3 | 누구 명으로 여기를 지키지? | — | → [orders](#node-orders) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `9` |
| 4 | (칼을 뽑는다) | — | → [caught](#node-caught)<br>대답(도착 글 대신): 칼집에서 쇠 긁히는 소리가 나자마자 등불이 당신 눈높이까지 올라옵니다. 「[stern]쇳소리. [slow]교대가 아니다.[/slow][/stern]」 옥 안에 흩어져 있던 다른 등불들이 한꺼번에 이쪽으로 돌아섭니다. | 구현 완료 — 엔진 실행 | `9` |
| 5 | (소리 없이 물러선다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |
| 6 | (간수의 얼굴로 등을 들어 보인다) 교대. | `disguised` | → [relief](#node-relief) | 구현 완료 — 엔진 실행 | `9` |

### node orders

`data/dialogues/lg_turnkey.json:10` · 화자 등불 간수

> 「등을 맡긴 분이 있다. 꺼지기 전에는 온다고 하셨다.」 간수는 거기서 말을 멈춥니다. 등불이 두 번 일렁이고 나서야 다음 말이 나옵니다. 「[sad][slow]…안 꺼지더군.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 점등인이군. | — | → [greet2](#node-greet2)<br>깃발 켬: [`lg_lamp_origin`](../10_World_State_and_Flags/flags_klmn.md#lg_lamp_origin) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | (물러선다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

### node greet2

`data/dialogues/lg_turnkey.json:11` · 화자 등불 간수

> 그 이름을 듣자 간수의 등불이 조금 흔들립니다. 「그 이름을 아는구나. 그럼 묻자. [slow]밖은 밤이 되었나?[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아직. | — | → [notyet](#node-notyet) | 구현 완료 — 줄거리 시뮬레이션(side) · 엔진 실행 | `11` |
| 2 | 됐어. 한밤중이야. 그러니까 이제 쉬어. | 꺼짐(`lg_pass`)<br>🎲 기만(매력) DC 13 | 성공 → [relief](#node-relief)<br>실패 → [caught](#node-caught)<br>실패 대답: 「밤이 되었으면.」 간수가 등을 들어 불꽃을 들여다봅니다. 불은 조금도 줄지 않았습니다. 「[stern]그분이 오셨을 거다. [b]거짓말이다.[/b][/stern]」 등불이 당신 눈높이까지 올라오고, 다른 등불들이 한꺼번에 이쪽으로 돌아섭니다. | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |

### node notyet

`data/dialogues/lg_turnkey.json:12` · 화자 등불 간수 · **대화 끝**

> 「[slow]그럼 계속 걸어야겠군.[/slow]」 간수는 등을 고쳐 들고 가던 길을 마저 갑니다. 발소리가 조금도 빨라지거나 느려지지 않습니다.

도착 효과: 대화 끝

### node hand

`data/dialogues/lg_turnkey.json:13` · 화자 등불 간수

> 등자루를 쥔 손가락은 그대로 굳어서 펴지지도 않을 것 같습니다. 등불이 깜박이면 걸음이 멎고, 불이 살아나면 다시 걷습니다. 가만히 보니 벽에 걸린 등에서 등으로만 다닙니다. [b]등이 꺼진 구석[/b]으로는 고개도 돌리지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 교대다. (손을 등자루 밑에 받쳐 준다) | 꺼짐(`lg_pass`)<br>🎲 기만(매력) DC 12 | 성공 → [relief](#node-relief)<br>실패 → [caught](#node-caught)<br>실패 대답: 손을 받쳐 주려는데 당신 손끝이 간수의 손에 닿습니다. 간수가 흠칫 멈춥니다. 「[wary][slow]…따뜻하다.[/slow] 교대는 따뜻하지 않다.[/wary]」 등불이 당신 눈높이까지 올라오고, 다른 등불들이 한꺼번에 이쪽으로 돌아섭니다. | 구현 완료 — 엔진 실행 | `13` |
| 2 | (물러선다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

### node blank

`data/dialogues/lg_turnkey.json:14` · 화자 등불 간수

> 등불에 눈이 부셔서 손이 잘 보이지 않습니다. 그런데 간수는 똑같은 불빛을 코앞에서 받으면서도 눈 한 번 깜박이지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (물러선다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

### node relief

`data/dialogues/lg_turnkey.json:15` · 화자 등불 간수

> 「[slow]…교대.[/slow]」 간수는 그 말을 몇 번이고 입안에서 굴려 봅니다. 「[tired]십오 년 만이군. 스무 밤이었나.[/tired]」 그러고는 허리에서 표찰을 떼어 당신에게 건네줍니다. 이걸 달고 있으면 [b]다른 간수들도[/b] 당신을 돌아보지 않을 겁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (표찰을 단다) | — | 깃발 켬: [`lg_pass`](../10_World_State_and_Flags/flags_klmn.md#lg_pass) / 경험치 +120(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `15` |

### node caught

`data/dialogues/lg_turnkey.json:16` · 화자 등불 간수 · **대화 끝**

> 등불이 당신 눈높이까지 쑥 올라옵니다. 「얼굴이 없다. [b]표찰도 없다.[/b]」 그 말이 떨어지자마자 다른 등불들이 한꺼번에 이쪽으로 돌아섭니다.

도착 효과: **전투 시작/적대**: 등불 간수와 그 세력 / 대화 끝

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [notyet](#node-notyet) | greet「누구 명으로 여기를 지키지?」 → orders「점등인이군.」 → greet2「아직.」 | 대화 끝 |
| [caught](#node-caught) ⚔ | greet「교대다. 네 등은 기름이 다 됐어.」(실패) | **전투 시작/적대**: 등불 간수와 그 세력<br>대화 끝 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lg_lamp_origin`](../10_World_State_and_Flags/flags_klmn.md#lg_lamp_origin) | ⚠ 쓰는 곳 없음 |
| [`lg_pass`](../10_World_State_and_Flags/flags_klmn.md#lg_pass) | 대화 [lg_bask/greet](../04_Dialogue_Database/lg_bask.md#node-greet) 선택지 3 — 선택지 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `gaol_yard` — 출입 허락 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `gate_hall` — 출입 허락 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `first_gaol` — 출입 허락 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `guard_post` — 출입 허락 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `gaol_upper` — 출입 허락 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `warden_office` — 출입 허락 조건 |

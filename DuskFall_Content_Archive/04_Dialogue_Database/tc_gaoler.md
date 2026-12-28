# tc_gaoler — 졸린 간수

| 항목 | 내용 |
|---|---|
| 화자 | 졸린 간수 / The Drowsy Gaoler |
| 인물 | [졸린 간수](../03_NPC_Database/tithe_cells__gaoler.md) |
| 상태 | **구현 완료** |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |
| 태도 | indifferent |
| 규모 | 노드 7 · 선택지 9(조건 3, 판정 2) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 3/7 방문 |
| 원본 | `data/dialogues/tc_gaoler.json` |
| 기획 메모(원본 note_ko) | 초소 지하 감방 복도 — 의자에서 조는 간수. 깨우면 둘러대거나(기만), 도로 재우거나, 싸운다. 열쇠는 허리춤에 있다(소매치기 pockets.json tc_gaoler). 술과 주사위 내기는 minigames(high_eye). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [졸린 간수](../03_NPC_Database/tithe_cells__gaoler.md)에게 말 걸기(칸 20,8) | 꺼짐(`tc_gaoler_fooled`) | `data/maps/tithe_cells.json:23` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `tc_gaoler_ring` | [asleep](#node-asleep) | `data/dialogues/tc_gaoler.json:5` |
| 2 | `tc_gaoler_ok` | [greet](#node-greet) | `data/dialogues/tc_gaoler.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/tc_gaoler.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" tc_gaoler_ring "| n5
  S -->|" tc_gaoler_ok "| n0
  n0["greet<br/>간수가 의자에 앉아 고개를 떨구고 있습니…<br/>⚑tc_gaoler_met"]
  n1["unsure<br/>간수가 눈을 비빕니다. 「…교대면 모자를…"]
  n2(["dice<br/>간수의 눈이 번쩍 뜨입니다. 「…주사위?…<br/>⚑tc_gaoler_ok"])
  class n2 fin
  n3(["sky<br/>「…하늘이 흔들렸어?」 간수가 몸을 조금…<br/>⚑tc_gaoler_ok"])
  class n3 fin
  n4(["fooled<br/>「드디어.」 간수가 하품을 하며 열쇠 꾸…<br/>⚑tc_gaoler_ok<br/>⚑tc_gaoler_fooled<br/>＋tc_ring"])
  class n4 fin
  n5(["asleep<br/>간수가 입맛을 다시고 도로 고개를 떨굽니…<br/>⚑tc_gaoler_ok"])
  class n5 fin
  n6(["fight<br/>간수가 의자째 뒤로 넘어지며 몽둥이를 더…<br/>⚔ 전투"])
  class n6 fight
  n0 -->|"1. 성공: 그래, 교대다. 열쇠 주고 올라가…  기만 매력 DC 12 "| n4
  n0 -.->|"1. 실패: 그래, 교대다. 열쇠 주고 올라가…"| n1
  n0 -->|"2. 성공: (목소리를 낮추고 자장가처럼 중얼…  공연 매력 DC 10 "| n5
  n0 -.->|"2. 실패: (목소리를 낮추고 자장가처럼 중얼…"| n1
  n0 -->|"🔒3. (의자 밑의 주사위를 집는다) 한…"| n2
  n0 -->|"4. 시끄럽게 굴면 다친다. 열쇠 내놔…"| n6
  n0 -->|"5. (조용히 뒤로 물러난다)"| n5
  n0 -->|"🔒6. (조끼 단추를 만지작거린다) 다음…"| n4
  n1 -->|"1. 모자는 위에서 누가 밟았어. 하늘…"| n3
  n1 -->|"🔒2. 모자는 됐고, 주사위나 한 판 어…"| n2
  n1 -->|"3. (달려든다)"| n6
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/tc_gaoler.json:10` · 화자 졸린 간수

> 간수가 의자에 앉아 고개를 떨구고 있습니다. 허리춤에서 [gold]열쇠 꾸러미[/gold]가 숨소리에 맞춰 흔들립니다. 당신의 그림자가 얼굴에 닿자 간수가 한쪽 눈을 뜹니다. 「…교대냐?」

도착 효과: 깃발 켬: [`tc_gaoler_met`](../10_World_State_and_Flags/flags_stuv.md#tc_gaoler_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래, 교대다. 열쇠 주고 올라가서 자. | 🎲 기만(매력) DC 12 | 성공 → [fooled](#node-fooled)<br>실패 → [unsure](#node-unsure) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk, x_rite, x_walk)* · 엔진 실행 | `10` |
| 2 | (목소리를 낮추고 자장가처럼 중얼거린다) 아직 한참 남았어. 더 자. | 🎲 공연(매력) DC 10 | 성공 → [asleep](#node-asleep)<br>실패 → [unsure](#node-unsure) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (의자 밑의 주사위를 집는다) 한 판 할까? 열쇠 걸고. | 꺼짐(`tc_gaoler_ring`) | → [dice](#node-dice) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 시끄럽게 굴면 다친다. 열쇠 내놔. | — | → [fight](#node-fight) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `10` |
| 5 | (조용히 뒤로 물러난다) | — | → [asleep](#node-asleep) | 구현 완료 — 엔진 실행 | `10` |
| 6 | (조끼 단추를 만지작거린다) 다음 차례야. 열쇠 줘. | `disguised` | → [fooled](#node-fooled) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk, x_rite, x_walk)* · 엔진 실행 | `10` |

### node unsure

`data/dialogues/tc_gaoler.json:11` · 화자 졸린 간수

> 간수가 눈을 비빕니다. 「…교대면 모자를 써야지. 너 모자 어쨌어.」 그러다 당신의 맨발을 봅니다. 아직 고함을 지르지는 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 모자는 위에서 누가 밟았어. 하늘 흔들릴 때. | — | → [sky](#node-sky) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 모자는 됐고, 주사위나 한 판 어때? | 꺼짐(`tc_gaoler_ring`) | → [dice](#node-dice) | 구현 완료 — 엔진 실행 | `11` |
| 3 | (달려든다) | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `11` |

### node dice

`data/dialogues/tc_gaoler.json:12` · 화자 졸린 간수 · **대화 끝**

> 간수의 눈이 번쩍 뜨입니다. 「[grin]…주사위?[/grin] 야간조는 셋인데 둘은 내기를 안 해. 사흘을 혼자 굴렸다고.」 간수는 열쇠 꾸러미를 무릎에 올려놓습니다. 「한 판만이야. 스물하나 넘으면 지는 거 알지?」

도착 효과: 깃발 켬: [`tc_gaoler_ok`](../10_World_State_and_Flags/flags_stuv.md#tc_gaoler_ok) / {"type": "play_table", "table": "tc_gaoler_eye", "ko": "{\"type\": \"play_table\", \"table\": \"tc_gaoler_eye\"}"}

### node sky

`data/dialogues/tc_gaoler.json:13` · 화자 졸린 간수 · **대화 끝**

> 「…하늘이 흔들렸어?」 간수가 몸을 조금 일으킵니다. 「난 또 내가 취한 줄 알았네. [tired]그럼 진짜로 흔들린 거였구나.[/tired]」 간수는 한참 천장을 보더니, 더 생각하기 싫다는 듯 도로 눈을 감습니다. 열쇠는 여전히 허리춤에 있습니다.

도착 효과: 깃발 켬: [`tc_gaoler_ok`](../10_World_State_and_Flags/flags_stuv.md#tc_gaoler_ok)

### node fooled

`data/dialogues/tc_gaoler.json:14` · 화자 졸린 간수 · **대화 끝**

> 「드디어.」 간수가 하품을 하며 [gold]열쇠 꾸러미[/gold]를 던져 줍니다. 「열일곱 번째는 아직 자. 하플링은 시끄러우니까 대꾸하지 마. 나는 짚단 창고에 가서 잘란다. [wary]깨우지 마.[/wary]」 간수는 정말로 자러 갑니다.

도착 효과: 깃발 켬: [`tc_gaoler_ok`](../10_World_State_and_Flags/flags_stuv.md#tc_gaoler_ok) / 깃발 켬: [`tc_gaoler_fooled`](../10_World_State_and_Flags/flags_stuv.md#tc_gaoler_fooled) / 아이템 얻음: [간수의 열쇠 꾸러미](../07_Item_and_Equipment_Database/item_misc.md#tc_ring) ×1 / 경험치 +10(맵별 배율 적용)

### node asleep

`data/dialogues/tc_gaoler.json:15` · 화자 졸린 간수 · **대화 끝**

> 간수가 입맛을 다시고 도로 고개를 떨굽니다. 코 고는 소리가 납니다. 열쇠 꾸러미는 여전히 허리춤에서 흔들리고 있습니다.

도착 효과: 깃발 켬: [`tc_gaoler_ok`](../10_World_State_and_Flags/flags_stuv.md#tc_gaoler_ok)

### node fight

`data/dialogues/tc_gaoler.json:16` · 화자 졸린 간수 · **대화 끝**

> 간수가 의자째 뒤로 넘어지며 몽둥이를 더듬습니다. 「[shout]자루가, 자루가 걸어 나왔다![/shout]」

도착 효과: **전투 시작/적대**: 졸린 간수와 그 세력

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [dice](#node-dice) | greet「(의자 밑의 주사위를 집는다) 한 판 할까? 열…」 | 깃발 켬: [`tc_gaoler_ok`](../10_World_State_and_Flags/flags_stuv.md#tc_gaoler_ok)<br>{"type": "play_table", "table": "tc_gaoler_eye", "ko": "{\"type\": \"play_table\", \"table\": \"tc_gaoler_eye\"}"} |
| [sky](#node-sky) | greet「그래, 교대다. 열쇠 주고 올라가서 자.」(실패) → unsure「모자는 위에서 누가 밟았어. 하늘 흔들릴 때.」 | 깃발 켬: [`tc_gaoler_ok`](../10_World_State_and_Flags/flags_stuv.md#tc_gaoler_ok) |
| [fooled](#node-fooled) | greet「그래, 교대다. 열쇠 주고 올라가서 자.」(성공) | 깃발 켬: [`tc_gaoler_ok`](../10_World_State_and_Flags/flags_stuv.md#tc_gaoler_ok)<br>깃발 켬: [`tc_gaoler_fooled`](../10_World_State_and_Flags/flags_stuv.md#tc_gaoler_fooled)<br>아이템 얻음: [간수의 열쇠 꾸러미](../07_Item_and_Equipment_Database/item_misc.md#tc_ring) ×1<br>경험치 +10(맵별 배율 적용) |
| [asleep](#node-asleep) | 바로 | 깃발 켬: [`tc_gaoler_ok`](../10_World_State_and_Flags/flags_stuv.md#tc_gaoler_ok) |
| [fight](#node-fight) ⚔ | greet「시끄럽게 굴면 다친다. 열쇠 내놔.」 | **전투 시작/적대**: 졸린 간수와 그 세력 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tc_gaoler_met`](../10_World_State_and_Flags/flags_stuv.md#tc_gaoler_met) | ⚠ 쓰는 곳 없음 |
| [`tc_gaoler_ok`](../10_World_State_and_Flags/flags_stuv.md#tc_gaoler_ok) | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 출입 제한 구역 `cell_row` — 출입 허락 조건 |
| [`tc_gaoler_fooled`](../10_World_State_and_Flags/flags_stuv.md#tc_gaoler_fooled) | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [졸린 간수](../03_NPC_Database/tithe_cells__gaoler.md)(`gaoler`) — 인물·적 등장 조건(꺼져 있어야 함) |

# calledan_factions — 축제 광장

| 항목 | 내용 |
|---|---|
| 화자 | 축제 광장 / The Festival Square |
| 인물 | — (장소·장면 대화) |
| 상태 | **부분 구현** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 12 · 선택지 11(조건 7, 판정 2) · 끝 10 |
| 실행 확인 | 엔진에서 선택지 11/11 실행, 줄거리 시뮬레이션이 노드 7/12 방문 |
| 원본 | `data/dialogues/calledan_factions.json` |
| 기획 메모(원본 note_ko) | [3-03] 칼레단 축제 광장 — 재망토·저녁의 집·황혼 물든 천문원이 해시계탑을 두고 맞섬. B3-1: 누구와 손잡나. 2026-12-24: 혼자면 은신 15·운동 14로 빠져나가거나(square_passed) 길이 막힘(square_blocked → ca_square, 구역 밖으로 나가면 끝). 카스 한마디는 일곱째 닻을 끊었을 때만. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [왕도 칼레단](../02_World_and_Maps/calledan.md) 구역 「축제 광장」(`square`) | 조건 없음(항상) | `data/dialogues/calledan_factions.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/calledan_factions.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>굳어 버린 축제 인파 한가운데서 세 무리…"]
  n1(["ashcloak<br/>마로크가 해시계탑과 당신을 번갈아 재어 …<br/>⚑act3_with_ashcloak"])
  class n1 fin
  n2(["ashcloak_cut<br/>마로크가 손짓을 하자 재 망토들이 당신 …<br/>⚑act3_with_ashcloak"])
  class n2 fin
  n3(["house<br/>세레이는 잠시 망설이다가 고개를 숙입니다…<br/>⚑act3_with_house"])
  class n3 fin
  n4(["house_seized<br/>수사들은 머뭇거리다가 당신 뒤로 줄을 섭…<br/>⚑act3_with_house"])
  class n4 fin
  n5(["osrel<br/>이세른이 마법사들 사이로 걸어 들어가 한…<br/>⚑act3_alone<br/>⚑observatory_calmed"])
  class n5 fin
  n6(["ashcloak_heir<br/>기사들이 서로 눈치를 보다가, 가장 나이…<br/>⚑act3_with_ashcloak"])
  class n6 fin
  n7(["house_heir<br/>오렐은 원장의 열쇠를 꺼내다가 두 번이나…<br/>⚑act3_with_house"])
  class n7 fin
  n8["alone<br/>세 무리가 다시 서로에게 무기를 겨눕니다…<br/>⚑act3_alone"]
  n9(["slipped<br/>이 싸움에서는 먼저 눈을 떼는 쪽이 집니…<br/>⚑square_passed"])
  class n9 fin
  n10(["climbed<br/>당신은 왕이 140년 동안 짚었던 난간을…<br/>⚑square_passed"])
  class n10 fin
  n11(["blocked<br/>길을 막은 이들의 칼끝이 모두 당신 쪽으…<br/>⚑square_blocked"])
  class n11 fin
  n0 -->|"🔒1. (마로크에게) 약속대로 왔어요. …"| n1
  n0 -->|"🔒2. (마로크에게) 약속대로 왔어요. …"| n2
  n0 -->|"🔒3. (재망토 부관들에게) 단장이 한 …"| n6
  n0 -->|"🔒4. (세레이에게) 원장님, 저 문 좀…"| n3
  n0 -->|"🔒5. (오렐 수사에게) 원장님 열쇠, …"| n7
  n0 -->|"🔒6. (수사들에게) 이 집이 누구 말을…"| n4
  n0 -->|"🔒7. 이세른, 저 마법사들 중에 오스렐…"| n5
  n0 -->|"8. 어느 쪽 편도 안 들어요. 다들 …"| n8
  n8 -->|"1. 성공: (세 무리가 서로 노려보는 틈으로…  은신 민첩 DC 15 "| n9
  n8 -.->|"1. 실패: (세 무리가 서로 노려보는 틈으로…"| n11
  n8 -->|"2. 성공: (이름의 발코니로 기어올라 지붕 …  운동 근력 DC 14 "| n10
  n8 -.->|"2. 실패: (이름의 발코니로 기어올라 지붕 …"| n11
  n8 -->|"3. (칼자루에 손을 얹고, 막아서는 …"| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/calledan_factions.json:17` · 화자 축제 광장

> 굳어 버린 축제 인파 한가운데서 세 무리가 서로에게 무기를 겨누고 있습니다. 재 망토를 두른 기사들과 흰 천을 입은 수사들, 그리고 같은 주문을 되풀이하며 떠도는 마법사들입니다. 해시계탑 정문은 광장 저쪽 끝에 닫혀 있습니다. 그때 [gold]종[/gold]이 울리고, 세 무리가 한꺼번에 당신들 쪽으로 고개를 돌립니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (마로크에게) 약속대로 왔어요. 우리가 설 자리는 어디예요? | `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`seventh_anchor_cut`) | → [ashcloak](#node-ashcloak) | 구현 완료 — 엔진 실행 | `24` |
| 2 | (마로크에게) 약속대로 왔어요. 카스가 지키던 데를 지나서요. | `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 `seventh_anchor_cut` | → [ashcloak_cut](#node-ashcloak_cut) | 구현 완료 — 줄거리 시뮬레이션(x_walk) · 엔진 실행 | `36` |
| 3 | (재망토 부관들에게) 단장이 한 약속은 아직 살아 있어요? | `ashcloak_allied` 그리고 `dead_marok` | → [ashcloak_heir](#node-ashcloak_heir) | 구현 완료 — 엔진 실행 | `48` |
| 4 | (세레이에게) 원장님, 저 문 좀 열어 주시겠어요? | `house_protected` 그리고 꺼짐(`dead_serei`) | → [house](#node-house) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `59` |
| 5 | (오렐 수사에게) 원장님 열쇠, 당신이 갖고 있죠. 문을 열어요. | `house_protected` 그리고 `dead_serei` 그리고 꺼짐(`dead_orel`) | → [house_heir](#node-house_heir) | 구현 완료 — 엔진 실행 | `70` |
| 6 | (수사들에게) 이 집이 누구 말을 듣는지 잊었어? 문으로 가. | `house_seized` | → [house_seized](#node-house_seized) | 구현 완료 — 줄거리 시뮬레이션(x_erase) · 엔진 실행 | `83` |
| 7 | 이세른, 저 마법사들 중에 오스렐이 있어요? 주문부터 멈추게 해요. | [동행: isern] 그리고 `isern_memory_restored` 그리고 꺼짐(`dead_osrel`) | → [osrel](#node-osrel) | 구현 완료 — 엔진 실행 | `94` |
| 8 | 어느 쪽 편도 안 들어요. 다들 비켜요. | — | → [alone](#node-alone) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk) · 엔진 실행 | `106` |

### node ashcloak

`data/dialogues/calledan_factions.json:116` · 화자 축제 광장 · **대화 끝**

> 마로크가 해시계탑과 당신을 번갈아 재어 보더니 손짓을 합니다. 그러자 재 망토들이 당신 곁으로 와서 섭니다. 마로크 엘스: 「문은 점등인이 지키네. 등불은 우리가 붙잡지. 자네들은 올라가게.」

도착 효과: 깃발 켬: [`act3_with_ashcloak`](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak)

### node ashcloak_cut

`data/dialogues/calledan_factions.json:117` · 화자 축제 광장 · **대화 끝**

> 마로크가 손짓을 하자 재 망토들이 당신 곁으로 와서 섭니다. 마로크 엘스: 「문은 점등인이 지키네. 등불은 우리가 붙잡지. 자네들은 올라가게.」 그는 돌아서려다가 멈춰 섭니다. 마로크 엘스: 「[sad][slow]…카스 일은, 고맙네.[/slow] 말을 못 했더군.[/sad]」

도착 효과: 깃발 켬: [`act3_with_ashcloak`](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak)

### node house

`data/dialogues/calledan_factions.json:118` · 화자 축제 광장 · **대화 끝**

> 세레이는 잠시 망설이다가 고개를 숙입니다. 세레이 담: 「왕의 손님이신데 문 앞에 세워 둘 수는 없겠지요? 수사님들, 문으로 가 주세요.」 그러고는 당신 곁을 지나며 목소리를 낮춥니다. 세레이 담: 「[sad][whisper]그분이 정말 돌려주실까요? …아니요, 대답하지 마세요.[/whisper][/sad]」

도착 효과: 깃발 켬: [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house)

### node house_seized

`data/dialogues/calledan_factions.json:119` · 화자 축제 광장 · **대화 끝**

> 수사들은 머뭇거리다가 당신 뒤로 줄을 섭니다. 맨 앞의 수사가 당신을 보지 않고 앞만 보며 말합니다. 저녁의 집 수사: 「저녁은 누구의 것도 아니라고 배웠어요. 오늘은 당신들 것이네요.」

도착 효과: 깃발 켬: [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house)

### node osrel

`data/dialogues/calledan_factions.json:133` · 화자 축제 광장 · **대화 끝**

> 이세른이 마법사들 사이로 걸어 들어가 한 사람의 소매를 붙듭니다. 오스렐의 입이 멎고, 나머지 마법사들도 하나둘 주문을 그칩니다. 오스렐: 「[tired]…계산이 틀렸어, 이세른. 답이 늘 같아.[/tired]」 이세른: 「알아. 같은 식을 같은 순서로 풀었으니까. 이번엔 같이 고치자.」 말을 마치고도 이세른은 붙든 소매를 놓지 않습니다.

도착 효과: 깃발 켬: [`act3_alone`](../10_World_State_and_Flags/flags_abc.md#act3_alone) / 깃발 켬: [`observatory_calmed`](../10_World_State_and_Flags/flags_opqr.md#observatory_calmed)

### node ashcloak_heir

`data/dialogues/calledan_factions.json:151` · 화자 축제 광장 · **대화 끝**

> 기사들이 서로 눈치를 보다가, 가장 나이 든 기사가 앞으로 나옵니다. 재망토 고참 기사: 「[stern]단장님은 당신들 손에 쓰러졌지. [shake]여기 그걸 잊은 놈은 없어.[/shake] 그래도 단장님이 맺은 약속이다. 등불은 우리가 붙잡겠다. 고맙다는 말은 하지 마라.[/stern]」 그는 말하는 내내 당신과 눈을 맞추지 않습니다.

도착 효과: 깃발 켬: [`act3_with_ashcloak`](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak)

### node house_heir

`data/dialogues/calledan_factions.json:165` · 화자 축제 광장 · **대화 끝**

> 오렐은 원장의 열쇠를 꺼내다가 두 번이나 떨어뜨립니다. 오렐 수사: 「[sad]저녁의 집은 누구도 서두르게 하지 않습니다. 저녁의 집은… [tremble]죄송해요.[/tremble] 원장님은 돌려주실 거라고 믿으셨는데, 저는 뭘 믿어야 할지 모르겠어요. 그래도 문은 열 수 있습니다. 수사님들, 문으로.[/sad]」

도착 효과: 깃발 켬: [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house)

### node alone

`data/dialogues/calledan_factions.json:179` · 화자 축제 광장

> 세 무리가 다시 서로에게 무기를 겨눕니다. 탑의 정문은 점등인이 지키고 있고, 다른 길이라면 남쪽 물 관리청 아래에 하수로가 있습니다. 어느 쪽으로 가든 먼저 이 광장을 벗어나야 합니다. 그런데 벌써 몇 사람이 길을 막으려고 당신들 쪽으로 걸어오고 있습니다.

도착 효과: 깃발 켬: [`act3_alone`](../10_World_State_and_Flags/flags_abc.md#act3_alone)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (세 무리가 서로 노려보는 틈으로 빠져나간다) | 🎲 은신(민첩) DC 15 | 성공 → [slipped](#node-slipped)<br>실패 → [blocked](#node-blocked)<br>실패 대답: 틈은 분명히 있었습니다. 그런데 당신이 반쯤 빠져나갔을 때, 서로를 노려보던 눈들이 한꺼번에 당신을 찾아냅니다. 누군가: 「[shout]저기![/shout] 몰래 탑으로 가려고? 돌아가든가, [red]여기서 뒈지든가.[/red]」 칼끝이 모두 당신 쪽으로 모입니다. | 확인 필요 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk)* · 엔진 실행 | `192` |
| 2 | (이름의 발코니로 기어올라 지붕 쪽으로 넘어간다) | 🎲 운동(근력) DC 14 | 성공 → [climbed](#node-climbed)<br>실패 → [blocked](#node-blocked)<br>실패 대답: 발코니 난간까지 손이 닿았는데, 디딘 돌이 빠지면서 당신은 광장으로 도로 미끄러져 떨어집니다. 일어서 보니 칼끝이 벌써 당신을 에워싸고 있습니다. 누군가: 「[stern]거긴 왕이 서던 자리다. 탑에는 손 못 댄다. 돌아가든가, [red]여기서 뒈지든가.[/red][/stern]」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, leave, solo, talk)* · 엔진 실행 | `205` |
| 3 | (칼자루에 손을 얹고, 막아서는 이들에게 똑바로 걸어간다) | — | → [blocked](#node-blocked) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, leave, solo, talk)* · 엔진 실행 | `218` |

### node slipped

`data/dialogues/calledan_factions.json:227` · 화자 축제 광장 · **대화 끝**

> 이 싸움에서는 먼저 눈을 떼는 쪽이 집니다. 그래서 다들 서로를 노려보느라 바쁘고, 당신들이 옆을 빠져나가는 동안에도 이쪽을 돌아보는 사람이 없습니다.

도착 효과: 깃발 켬: [`square_passed`](../10_World_State_and_Flags/flags_stuv.md#square_passed)

### node climbed

`data/dialogues/calledan_factions.json:241` · 화자 축제 광장 · **대화 끝**

> 당신은 왕이 140년 동안 짚었던 난간을 짚고 올라섭니다. 아래에서는 세 무리가 방금까지 당신들이 서 있던 자리를 두고 다투고 있습니다.

도착 효과: 깃발 켬: [`square_passed`](../10_World_State_and_Flags/flags_stuv.md#square_passed)

### node blocked

`data/dialogues/calledan_factions.json:255` · 화자 축제 광장 · **대화 끝**

> 길을 막은 이들의 칼끝이 모두 당신 쪽으로 모입니다. 누군가: 「[stern]탑에는 손 못 댄다. 돌아가든가, [red]여기서 뒈지든가.[/red][/stern]」

도착 효과: 깃발 켬: [`square_blocked`](../10_World_State_and_Flags/flags_stuv.md#square_blocked)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [ashcloak](#node-ashcloak) | greet「(마로크에게) 약속대로 왔어요. 우리가 설 자리…」 | 깃발 켬: [`act3_with_ashcloak`](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak) |
| [ashcloak_cut](#node-ashcloak_cut) | greet「(마로크에게) 약속대로 왔어요. 카스가 지키던 …」 | 깃발 켬: [`act3_with_ashcloak`](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak) |
| [house](#node-house) | greet「(세레이에게) 원장님, 저 문 좀 열어 주시겠어…」 | 깃발 켬: [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house) |
| [house_seized](#node-house_seized) | greet「(수사들에게) 이 집이 누구 말을 듣는지 잊었어…」 | 깃발 켬: [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house) |
| [osrel](#node-osrel) | greet「이세른, 저 마법사들 중에 오스렐이 있어요? 주…」 | 깃발 켬: [`act3_alone`](../10_World_State_and_Flags/flags_abc.md#act3_alone)<br>깃발 켬: [`observatory_calmed`](../10_World_State_and_Flags/flags_opqr.md#observatory_calmed) |
| [ashcloak_heir](#node-ashcloak_heir) | greet「(재망토 부관들에게) 단장이 한 약속은 아직 살…」 | 깃발 켬: [`act3_with_ashcloak`](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak) |
| [house_heir](#node-house_heir) | greet「(오렐 수사에게) 원장님 열쇠, 당신이 갖고 있…」 | 깃발 켬: [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house) |
| [slipped](#node-slipped) | greet「어느 쪽 편도 안 들어요. 다들 비켜요.」 → alone「(세 무리가 서로 노려보는 틈으로 빠져나간다)」(성공) | 깃발 켬: [`square_passed`](../10_World_State_and_Flags/flags_stuv.md#square_passed) |
| [climbed](#node-climbed) | greet「어느 쪽 편도 안 들어요. 다들 비켜요.」 → alone「(이름의 발코니로 기어올라 지붕 쪽으로 넘어간다…」(성공) | 깃발 켬: [`square_passed`](../10_World_State_and_Flags/flags_stuv.md#square_passed) |
| [blocked](#node-blocked) | greet「어느 쪽 편도 안 들어요. 다들 비켜요.」 → alone「(세 무리가 서로 노려보는 틈으로 빠져나간다)」(실패) | 깃발 켬: [`square_blocked`](../10_World_State_and_Flags/flags_stuv.md#square_blocked) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`act3_with_ashcloak`](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak) | 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__square_knight_0.md)(`square_knight_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__square_knight_1.md)(`square_knight_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__square_knight_2.md)(`square_knight_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md)(`gate_knight_0`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md)(`gate_knight_1`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md)(`gate_knight_2`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md)(`gate_knight_3`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood1` — 빛과 색이 바뀜<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square` — 아군 참전 조건<br>퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 together (완료)<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 ashcloak |
| [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house) | 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건<br>대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) 선택지 5 — 선택지 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_0.md)(`square_brother_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_1.md)(`square_brother_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/calledan__gate_brother_0.md)(`gate_brother_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/calledan__gate_brother_1.md)(`gate_brother_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood1` — 빛과 색이 바뀜<br>퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 end_house (완료)<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 door (완료)<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 house |
| [`act3_alone`](../10_World_State_and_Flags/flags_abc.md#act3_alone) | 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood1` — 빛과 색이 바뀜<br>퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 end_alone (완료)<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 square |
| [`observatory_calmed`](../10_World_State_and_Flags/flags_opqr.md#observatory_calmed) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 황혼 물든 마법사(`obs_mage_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 황혼 물든 마법사(`obs_mage_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 황혼 물든 마법사(`obs_mage_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 황혼 물든 마법사(`obs_mage_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 황혼 물든 마법사(`obs_mage_4`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md)(`calm_mage_0`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md)(`calm_mage_1`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md)(`calm_mage_2`) — 인물·적 등장 조건<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 calmed |
| [`square_passed`](../10_World_State_and_Flags/flags_stuv.md#square_passed) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`block_serei`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건 |
| [`square_blocked`](../10_World_State_and_Flags/flags_stuv.md#square_blocked) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__square_knight_0.md)(`square_knight_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__square_knight_1.md)(`square_knight_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__square_knight_2.md)(`square_knight_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_0.md)(`square_brother_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_1.md)(`square_brother_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [천문원장 오스렐](../03_NPC_Database/osrel.md)(`osrel_square`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/calledan__square_mage_0.md)(`square_mage_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/calledan__square_mage_1.md)(`square_mage_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_0`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_1`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_2`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_3`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`block_serei`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_0`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_1`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_0`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_1`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_2`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [젊은 수사](../03_NPC_Database/calledan__house_asks.md)(`house_asks`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빈집 도는 셉](../03_NPC_Database/calledan__ch_looter.md)(`ch_looter`) — 인물·적 등장 조건(꺼져 있어야 함) |

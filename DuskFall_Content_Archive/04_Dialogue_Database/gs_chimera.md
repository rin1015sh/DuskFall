# gs_chimera — 세 입

| 항목 | 내용 |
|---|---|
| 화자 | 세 입 / Threemouth |
| 인물 | [세 입](../03_NPC_Database/gs_three.md) |
| 상태 | **부분 구현** |
| 맵 | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |
| 태도 | indifferent |
| 규모 | 노드 16 · 선택지 78(조건 50, 판정 5) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 78/78 실행, 줄거리 시뮬레이션이 노드 11/16 방문 |
| 원본 | `data/dialogues/gs_chimera.json` |
| 기획 메모(원본 note_ko) | 거인의 돌계단 — 머리 셋이 다수결로 정하는 키메라. 둘을 설득하면 지나간다. 염소가 물고 있는 줄이 위다의 측량 줄이다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [세 입](../03_NPC_Database/gs_three.md)에게 말 걸기(칸 29,49) | 꺼짐(`dead_gs_three`) | `data/maps/giant_stair.json:120` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `gs_nest_ok` | [ok](#node-ok) | `data/dialogues/gs_chimera.json:5` |
| 2 | `gs_three_met` | [again](#node-again) | `data/dialogues/gs_chimera.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gs_chimera.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" gs_nest_ok "| n13
  S -->|" gs_three_met "| n2
  n0["greet<br/>「침입자다.」 사자 머리가 말합니다. 「…<br/>⚑gs_three_met"]
  n1["floor<br/>세 머리가 동시에 눈을 깜박입니다. 「……"]
  n2["again<br/>「회의를 다시 연다.」 사자가 말합니다.…"]
  n3["lion<br/>「말해라. 짧게. 그리고 우러러보면서.」…"]
  n4["lion_y<br/>「…'폐하'라고 했다. 다들 들었지.」 …<br/>⚑gs_vote_lion"]
  n5["lion_n<br/>「반대. 우러러보는 각도가 틀렸다.」<br/>⚑gs_no_lion"]
  n6["goat<br/>「응?」 염소는 계속 줄을 씹고 있습니다…"]
  n7["goat_y<br/>「아, 거기.」 염소의 눈이 가늘어집니다…<br/>⚑gs_vote_goat<br/>⚑gs_line_free"]
  n8["goat_n<br/>「거긴 쟤 귀야.」 염소가 옆의 사자를 …<br/>⚑gs_no_goat"]
  n9["dragon<br/>「통행료는 이백.」 용이 속삭입니다. 「…"]
  n10["dragon_y<br/>「찬성. 역시 표결은 좋은 거야.」 용이…<br/>⚑gs_vote_dragon"]
  n11["dragon_n<br/>「반대. 요즘 신용이 없어서.」<br/>⚑gs_no_dragon"]
  n12(["pass<br/>「두 표. 가결.」 사자가 앞발로 바닥을…<br/>⚑gs_nest_ok<br/>⚑gs_rope"])
  class n12 fin
  n13(["ok<br/>「통행 허가.」 「안녕.」 「다음 달 치…"])
  class n13 fin
  n14(["war<br/>「먹는다, 찬성?」 「…찬성.」 「찬성!…<br/>⚔ 전투"])
  class n14 fight
  n15(["leave<br/>등 뒤에서 회의가 계속됩니다."])
  class n15 fin
  n0 -->|"1. 잠깐, 발언권을 요청합니다."| n1
  n0 -->|"2. (무기를 든다)"| n14
  n0 -->|"3. (물러난다)"| n15
  n1 -->|"🔒1. (사자에게 말한다)"| n3
  n1 -->|"🔒2. (염소에게 말한다)"| n6
  n1 -->|"🔒3. (용에게 말한다)"| n9
  n1 -->|"🔒4. 그럼 표결합시다."| n12
  n1 -->|"🔒5. 그럼 표결합시다."| n12
  n1 -->|"🔒6. 그럼 표결합시다."| n12
  n1 -->|"7. (무기를 든다)"| n14
  n1 -->|"8. (물러난다)"| n15
  n2 -->|"🔒1. (사자에게 말한다)"| n3
  n2 -->|"🔒2. (염소에게 말한다)"| n6
  n2 -->|"🔒3. (용에게 말한다)"| n9
  n2 -->|"🔒4. 그럼 표결합시다."| n12
  n2 -->|"🔒5. 그럼 표결합시다."| n12
  n2 -->|"🔒6. 그럼 표결합시다."| n12
  n2 -->|"7. (무기를 든다)"| n14
  n2 -->|"8. (물러난다)"| n15
  n3 -->|"1. 성공: 폐하의 계단을 지나게 해 주신다면…  공연 매력 DC 15 "| n4
  n3 -.->|"1. 실패: 폐하의 계단을 지나게 해 주신다면…"| n5
  n3 -->|"2. 성공: (눈을 피하지 않고 한 걸음 다가…  위협 매력 DC 15 "| n4
  n3 -.->|"2. 실패: (눈을 피하지 않고 한 걸음 다가…"| n5
  n3 -->|"3. 다시 생각해 볼게요."| n2
  n4 -.->|"🔒1. (사자에게 말한다)"| n3
  n4 -->|"🔒2. (염소에게 말한다)"| n6
  n4 -->|"🔒3. (용에게 말한다)"| n9
  n4 -->|"🔒4. 그럼 표결합시다."| n12
  n4 -->|"🔒5. 그럼 표결합시다."| n12
  n4 -.->|"🔒6. 그럼 표결합시다."| n12
  n4 -->|"7. (무기를 든다)"| n14
  n4 -->|"8. (물러난다)"| n15
  n5 -.->|"🔒1. (사자에게 말한다)"| n3
  n5 -->|"🔒2. (염소에게 말한다)"| n6
  n5 -->|"🔒3. (용에게 말한다)"| n9
  n5 -.->|"🔒4. 그럼 표결합시다."| n12
  n5 -.->|"🔒5. 그럼 표결합시다."| n12
  n5 -->|"🔒6. 그럼 표결합시다."| n12
  n5 -->|"7. (무기를 든다)"| n14
  n5 -->|"8. (물러난다)"| n15
  n6 -->|"🔒1. (양배추를 내민다)"| n7
  n6 -->|"🔒2. (사과를 내민다)"| n7
  n6 -->|"3. 성공: (염소가 무엇에 지쳤는지 헤아려 …  통찰 지혜 DC 13 "| n7
  n6 -.->|"3. 실패: (염소가 무엇에 지쳤는지 헤아려 …"| n8
  n6 -->|"4. 성공: (귀 뒤를 긁어 준다)  동물 조련 지혜 DC 13 "| n7
  n6 -.->|"4. 실패: (귀 뒤를 긁어 준다)"| n8
  n6 -->|"5. 다시 생각해 볼게요."| n2
  n7 -->|"🔒1. (사자에게 말한다)"| n3
  n7 -.->|"🔒2. (염소에게 말한다)"| n6
  n7 -->|"🔒3. (용에게 말한다)"| n9
  n7 -->|"🔒4. 그럼 표결합시다."| n12
  n7 -.->|"🔒5. 그럼 표결합시다."| n12
  n7 -->|"🔒6. 그럼 표결합시다."| n12
  n7 -->|"7. (무기를 든다)"| n14
  n7 -->|"8. (물러난다)"| n15
  n8 -->|"🔒1. (사자에게 말한다)"| n3
  n8 -.->|"🔒2. (염소에게 말한다)"| n6
  n8 -->|"🔒3. (용에게 말한다)"| n9
  n8 -.->|"🔒4. 그럼 표결합시다."| n12
  n8 -->|"🔒5. 그럼 표결합시다."| n12
  n8 -.->|"🔒6. 그럼 표결합시다."| n12
  n8 -->|"7. (무기를 든다)"| n14
  n8 -->|"8. (물러난다)"| n15
  n9 -->|"1. (금화 200닢을 낸다)"| n10
  n9 -->|"2. 성공: 우리를 보내면 매달 받게 될 거야…  기만 매력 DC 16 "| n10
  n9 -.->|"2. 실패: 우리를 보내면 매달 받게 될 거야…"| n11
  n9 -->|"3. 다시 생각해 볼게요."| n2
  n10 -->|"🔒1. (사자에게 말한다)"| n3
  n10 -->|"🔒2. (염소에게 말한다)"| n6
  n10 -.->|"🔒3. (용에게 말한다)"| n9
  n10 -->|"🔒4. 그럼 표결합시다."| n12
  n10 -->|"🔒5. 그럼 표결합시다."| n12
  n10 -->|"🔒6. 그럼 표결합시다."| n12
  n10 -->|"7. (무기를 든다)"| n14
  n10 -->|"8. (물러난다)"| n15
  n11 -->|"🔒1. (사자에게 말한다)"| n3
  n11 -->|"🔒2. (염소에게 말한다)"| n6
  n11 -.->|"🔒3. (용에게 말한다)"| n9
  n11 -->|"🔒4. 그럼 표결합시다."| n12
  n11 -.->|"🔒5. 그럼 표결합시다."| n12
  n11 -.->|"🔒6. 그럼 표결합시다."| n12
  n11 -->|"7. (무기를 든다)"| n14
  n11 -->|"8. (물러난다)"| n15
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gs_chimera.json:10` · 화자 세 입

> 「[stern]침입자다.[/stern]」 사자 머리가 말합니다. 「손님이야.」 염소 머리가 줄을 씹으며 말합니다. 「[whisper]수입원이지.[/whisper]」 용 머리가 말합니다. 세 머리가 서로를 노려봅니다. 「[stern]표결하자. 먹는다, 찬성?[/stern]」

도착 효과: 깃발 켬: [`gs_three_met`](../10_World_State_and_Flags/flags_ghij.md#gs_three_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 잠깐, 발언권을 요청합니다. | — | → [floor](#node-floor) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node floor

`data/dialogues/gs_chimera.json:11` · 화자 세 입

> 세 머리가 동시에 눈을 깜박입니다. 「…그런 게 있어?」 염소가 묻습니다. 「[proud]있다.[/proud]」 사자가 우깁니다. 「발언을 허가한다. 둘이 찬성하면 보내 준다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (사자에게 말한다) | 꺼짐(`gs_vote_lion`) 그리고 꺼짐(`gs_no_lion`) | → [lion](#node-lion) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | (염소에게 말한다) | 꺼짐(`gs_vote_goat`) 그리고 꺼짐(`gs_no_goat`) | → [goat](#node-goat) | 구현 완료 — 엔진 실행 | `11` |
| 3 | (용에게 말한다) | 꺼짐(`gs_vote_dragon`) 그리고 꺼짐(`gs_no_dragon`) | → [dragon](#node-dragon) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_goat` | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `11` |
| 5 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`) | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `11` |
| 6 | 그럼 표결합시다. | `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`) | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `11` |
| 7 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `11` |
| 8 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `11` |

### node again

`data/dialogues/gs_chimera.json:12` · 화자 세 입

> 「회의를 [stern]다시 연다.[/stern]」 사자가 말합니다. 「닫은 적 없어.」 염소가 말합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (사자에게 말한다) | 꺼짐(`gs_vote_lion`) 그리고 꺼짐(`gs_no_lion`) | → [lion](#node-lion) | 구현 완료 — 엔진 실행 | `12` |
| 2 | (염소에게 말한다) | 꺼짐(`gs_vote_goat`) 그리고 꺼짐(`gs_no_goat`) | → [goat](#node-goat) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 3 | (용에게 말한다) | 꺼짐(`gs_vote_dragon`) 그리고 꺼짐(`gs_no_dragon`) | → [dragon](#node-dragon) | 구현 완료 — 엔진 실행 | `12` |
| 4 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_goat` | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `12` |
| 5 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`) | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `12` |
| 6 | 그럼 표결합시다. | `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`) | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `12` |
| 7 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `12` |
| 8 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `12` |

### node lion

`data/dialogues/gs_chimera.json:13` · 화자 세 입

> 「말해라. [stern]짧게. 그리고 우러러보면서.[/stern]」 사자가 갈기를 텁니다. 갈기에 새 둥지가 하나 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 폐하의 계단을 지나게 해 주신다면, 아래에 가서 그 위엄을 전하겠습니다. | 🎲 공연(매력) DC 15 | 성공 → [lion_y](#node-lion_y)<br>실패 → [lion_n](#node-lion_n) | 구현 완료 — 엔진 실행 | `13` |
| 2 | (눈을 피하지 않고 한 걸음 다가선다) | 🎲 위협(매력) DC 15 | 성공 → [lion_y](#node-lion_y)<br>실패 → [lion_n](#node-lion_n) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 다시 생각해 볼게요. | — | → [again](#node-again) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |

### node lion_y

`data/dialogues/gs_chimera.json:14` · 화자 세 입

> 「[proud]…'폐하'라고 했다.[/proud] 다들 들었지.」 「너 그 말 하려고 여기 사는 거잖아.」 염소가 말합니다. 사자가 앞발을 듭니다. 「찬성.」

도착 효과: 깃발 켬: [`gs_vote_lion`](../10_World_State_and_Flags/flags_ghij.md#gs_vote_lion)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (사자에게 말한다) | 꺼짐(`gs_vote_lion`) 그리고 꺼짐(`gs_no_lion`) | → [lion](#node-lion) | 사용되지 않음 — 엔진 실행 | `14` |
| 2 | (염소에게 말한다) | 꺼짐(`gs_vote_goat`) 그리고 꺼짐(`gs_no_goat`) | → [goat](#node-goat) | 구현 완료 — 엔진 실행 | `14` |
| 3 | (용에게 말한다) | 꺼짐(`gs_vote_dragon`) 그리고 꺼짐(`gs_no_dragon`) | → [dragon](#node-dragon) | 구현 완료 — 엔진 실행 | `14` |
| 4 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_goat` | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `14` |
| 5 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`) | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `14` |
| 6 | 그럼 표결합시다. | `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`) | → [pass](#node-pass) | 사용되지 않음 — 엔진 실행 | `14` |
| 7 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `14` |
| 8 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `14` |

### node lion_n

`data/dialogues/gs_chimera.json:15` · 화자 세 입

> 「[stern]반대.[/stern] 우러러보는 각도가 틀렸다.」

도착 효과: 깃발 켬: [`gs_no_lion`](../10_World_State_and_Flags/flags_ghij.md#gs_no_lion)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (사자에게 말한다) | 꺼짐(`gs_vote_lion`) 그리고 꺼짐(`gs_no_lion`) | → [lion](#node-lion) | 사용되지 않음 — 엔진 실행 | `15` |
| 2 | (염소에게 말한다) | 꺼짐(`gs_vote_goat`) 그리고 꺼짐(`gs_no_goat`) | → [goat](#node-goat) | 구현 완료 — 엔진 실행 | `15` |
| 3 | (용에게 말한다) | 꺼짐(`gs_vote_dragon`) 그리고 꺼짐(`gs_no_dragon`) | → [dragon](#node-dragon) | 구현 완료 — 엔진 실행 | `15` |
| 4 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_goat` | → [pass](#node-pass) | 사용되지 않음 — 엔진 실행 | `15` |
| 5 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`) | → [pass](#node-pass) | 사용되지 않음 — 엔진 실행 | `15` |
| 6 | 그럼 표결합시다. | `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`) | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `15` |
| 7 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `15` |
| 8 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `15` |

### node goat

`data/dialogues/gs_chimera.json:16` · 화자 세 입

> 「응?」 염소는 계속 줄을 씹고 있습니다. 눈금이 하나씩 사라집니다. 「난 원래 아무도 안 먹는데. 쟤네가 시끄러워서 반대하는 거야.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (양배추를 내민다) | [소지품: cabbage] | → [goat_y](#node-goat_y)<br>아이템 잃음: [양배추](../07_Item_and_Equipment_Database/item_food.md#cabbage) ×1 | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `16` |
| 2 | (사과를 내민다) | [소지품: red_apple] | → [goat_y](#node-goat_y)<br>아이템 잃음: [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) ×1 | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `16` |
| 3 | (염소가 무엇에 지쳤는지 헤아려 본다) | 🎲 통찰(지혜) DC 13 | 성공 → [goat_y](#node-goat_y)<br>실패 → [goat_n](#node-goat_n) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `16` |
| 4 | (귀 뒤를 긁어 준다) | 🎲 동물 조련(지혜) DC 13 | 성공 → [goat_y](#node-goat_y)<br>실패 → [goat_n](#node-goat_n) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `16` |
| 5 | 다시 생각해 볼게요. | — | → [again](#node-again) | 구현 완료 — 엔진 실행 | `16` |

### node goat_y

`data/dialogues/gs_chimera.json:17` · 화자 세 입

> 「[smile]아, 거기.[/smile]」 염소의 눈이 가늘어집니다. 「얘네는 열다섯 해 동안 내 의견을 [slow]한 번도[/slow] 안 물어봤어. 찬성. 그 줄도 가져가. 배추가 낫더라.」 「[stern]배추가 아니라 줄이었나![/stern]」

도착 효과: 깃발 켬: [`gs_vote_goat`](../10_World_State_and_Flags/flags_ghij.md#gs_vote_goat) / 깃발 켬: [`gs_line_free`](../10_World_State_and_Flags/flags_ghij.md#gs_line_free)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (사자에게 말한다) | 꺼짐(`gs_vote_lion`) 그리고 꺼짐(`gs_no_lion`) | → [lion](#node-lion) | 구현 완료 — 엔진 실행 | `17` |
| 2 | (염소에게 말한다) | 꺼짐(`gs_vote_goat`) 그리고 꺼짐(`gs_no_goat`) | → [goat](#node-goat) | 사용되지 않음 — 엔진 실행 | `17` |
| 3 | (용에게 말한다) | 꺼짐(`gs_vote_dragon`) 그리고 꺼짐(`gs_no_dragon`) | → [dragon](#node-dragon) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `17` |
| 4 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_goat` | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `17` |
| 5 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`) | → [pass](#node-pass) | 사용되지 않음 — 엔진 실행 | `17` |
| 6 | 그럼 표결합시다. | `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`) | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `17` |
| 7 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `17` |
| 8 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `17` |

### node goat_n

`data/dialogues/gs_chimera.json:18` · 화자 세 입

> 「거긴 [slow]쟤 귀야.[/slow]」 염소가 옆의 사자를 턱으로 가리킵니다. 「난 기권. 기권은 반대로 친대. 쟤네가 정했어.」

도착 효과: 깃발 켬: [`gs_no_goat`](../10_World_State_and_Flags/flags_ghij.md#gs_no_goat)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (사자에게 말한다) | 꺼짐(`gs_vote_lion`) 그리고 꺼짐(`gs_no_lion`) | → [lion](#node-lion) | 구현 완료 — 엔진 실행 | `18` |
| 2 | (염소에게 말한다) | 꺼짐(`gs_vote_goat`) 그리고 꺼짐(`gs_no_goat`) | → [goat](#node-goat) | 사용되지 않음 — 엔진 실행 | `18` |
| 3 | (용에게 말한다) | 꺼짐(`gs_vote_dragon`) 그리고 꺼짐(`gs_no_dragon`) | → [dragon](#node-dragon) | 구현 완료 — 엔진 실행 | `18` |
| 4 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_goat` | → [pass](#node-pass) | 사용되지 않음 — 엔진 실행 | `18` |
| 5 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`) | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `18` |
| 6 | 그럼 표결합시다. | `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`) | → [pass](#node-pass) | 사용되지 않음 — 엔진 실행 | `18` |
| 7 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `18` |
| 8 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `18` |

### node dragon

`data/dialogues/gs_chimera.json:19` · 화자 세 입

> 「[whisper]통행료는 이백.[/whisper]」 용이 속삭입니다. 「쟤네한테는 백이라고 해.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (금화 200닢을 낸다) | 금화 200 필요 | → [dragon_y](#node-dragon_y)<br>금화 -200 | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `19` |
| 2 | 우리를 보내면 매달 받게 될 거야. 먹으면 한 번이지. | 🎲 기만(매력) DC 16 | 성공 → [dragon_y](#node-dragon_y)<br>실패 → [dragon_n](#node-dragon_n) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `19` |
| 3 | 다시 생각해 볼게요. | — | → [again](#node-again) | 구현 완료 — 엔진 실행 | `19` |

### node dragon_y

`data/dialogues/gs_chimera.json:20` · 화자 세 입

> 「[grin]찬성.[/grin] 역시 표결은 좋은 거야.」 용이 꼬리로 무언가를 슬쩍 깔고 앉습니다. 「뭐 깔고 앉았어?」 「[whisper]아무것도.[/whisper]」

도착 효과: 깃발 켬: [`gs_vote_dragon`](../10_World_State_and_Flags/flags_ghij.md#gs_vote_dragon)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (사자에게 말한다) | 꺼짐(`gs_vote_lion`) 그리고 꺼짐(`gs_no_lion`) | → [lion](#node-lion) | 구현 완료 — 엔진 실행 | `20` |
| 2 | (염소에게 말한다) | 꺼짐(`gs_vote_goat`) 그리고 꺼짐(`gs_no_goat`) | → [goat](#node-goat) | 구현 완료 — 엔진 실행 | `20` |
| 3 | (용에게 말한다) | 꺼짐(`gs_vote_dragon`) 그리고 꺼짐(`gs_no_dragon`) | → [dragon](#node-dragon) | 사용되지 않음 — 엔진 실행 | `20` |
| 4 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_goat` | → [pass](#node-pass) | 구현 완료 — 줄거리 시뮬레이션(side)* · 엔진 실행 | `20` |
| 5 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`) | → [pass](#node-pass) | 구현 완료 — 줄거리 시뮬레이션(side)* · 엔진 실행 | `20` |
| 6 | 그럼 표결합시다. | `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`) | → [pass](#node-pass) | 구현 완료 — 줄거리 시뮬레이션(side)* · 엔진 실행 | `20` |
| 7 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 줄거리 시뮬레이션(side_fight) · 엔진 실행 | `20` |
| 8 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `20` |

### node dragon_n

`data/dialogues/gs_chimera.json:21` · 화자 세 입

> 「[stern]반대.[/stern] 요즘 신용이 없어서.」

도착 효과: 깃발 켬: [`gs_no_dragon`](../10_World_State_and_Flags/flags_ghij.md#gs_no_dragon)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (사자에게 말한다) | 꺼짐(`gs_vote_lion`) 그리고 꺼짐(`gs_no_lion`) | → [lion](#node-lion) | 구현 완료 — 엔진 실행 | `21` |
| 2 | (염소에게 말한다) | 꺼짐(`gs_vote_goat`) 그리고 꺼짐(`gs_no_goat`) | → [goat](#node-goat) | 구현 완료 — 엔진 실행 | `21` |
| 3 | (용에게 말한다) | 꺼짐(`gs_vote_dragon`) 그리고 꺼짐(`gs_no_dragon`) | → [dragon](#node-dragon) | 사용되지 않음 — 엔진 실행 | `21` |
| 4 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_goat` | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `21` |
| 5 | 그럼 표결합시다. | `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`) | → [pass](#node-pass) | 사용되지 않음 — 엔진 실행 | `21` |
| 6 | 그럼 표결합시다. | `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`) | → [pass](#node-pass) | 사용되지 않음 — 엔진 실행 | `21` |
| 7 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `21` |
| 8 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `21` |

### node pass

`data/dialogues/gs_chimera.json:22` · 화자 세 입 · **대화 끝**

> 「[stern]두 표. 가결.[/stern]」 사자가 앞발로 바닥을 칩니다. 셋이 저마다 다른 쪽으로 비키려다 다리가 꼬입니다. 두 번째에는 같은 쪽으로 비켜섭니다. 「지나가. 줄은 저기 걸려 있어. 벼랑 못에다가.」 염소가 말합니다. 「[whisper]내가 걸었어. 심심해서.[/whisper]」

도착 효과: 깃발 켬: [`gs_nest_ok`](../10_World_State_and_Flags/flags_ghij.md#gs_nest_ok) / 깃발 켬: [`gs_rope`](../10_World_State_and_Flags/flags_ghij.md#gs_rope) / 경험치 +200(맵별 배율 적용) / {"type": "favor", "who": "orso", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 2}"} / {"type": "favor", "who": "leonic", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 2}"}

### node ok

`data/dialogues/gs_chimera.json:23` · 화자 세 입 · **대화 끝**

> 「[stern]통행 허가.[/stern]」 「안녕.」 「[whisper]다음 달 치 잊지 마.[/whisper]」

### node war

`data/dialogues/gs_chimera.json:24` · 화자 세 입 · **대화 끝**

> 「[stern]먹는다, 찬성?[/stern]」 「…찬성.」 「[grin]찬성![/grin]」 만장일치입니다.

도착 효과: **전투 시작/적대**: 세 입와 그 세력

### node leave

`data/dialogues/gs_chimera.json:25` · 화자 세 입 · **대화 끝**

> 등 뒤에서 회의가 계속됩니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [pass](#node-pass) | again「그럼 표결합시다.」 | 깃발 켬: [`gs_nest_ok`](../10_World_State_and_Flags/flags_ghij.md#gs_nest_ok)<br>깃발 켬: [`gs_rope`](../10_World_State_and_Flags/flags_ghij.md#gs_rope)<br>경험치 +200(맵별 배율 적용)<br>{"type": "favor", "who": "orso", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 2}"}<br>{"type": "favor", "who": "leonic", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 2}"} |
| [ok](#node-ok) | 바로 | 변화 없음 |
| [war](#node-war) ⚔ | again「(무기를 든다)」 | **전투 시작/적대**: 세 입와 그 세력 |
| [leave](#node-leave) | again「(물러난다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`gs_three_met`](../10_World_State_and_Flags/flags_ghij.md#gs_three_met) | 퀘스트 [다수결](../05_Quest_Database/sq_three_mouths.md) — 퀘스트 시작<br>퀘스트 [다수결](../05_Quest_Database/sq_three_mouths.md) — 퀘스트 단계 met |
| [`gs_vote_lion`](../10_World_State_and_Flags/flags_ghij.md#gs_vote_lion) | 이 대화 안에서만 쓰임 |
| [`gs_no_lion`](../10_World_State_and_Flags/flags_ghij.md#gs_no_lion) | 이 대화 안에서만 쓰임 |
| [`gs_vote_goat`](../10_World_State_and_Flags/flags_ghij.md#gs_vote_goat) | 이 대화 안에서만 쓰임 |
| [`gs_line_free`](../10_World_State_and_Flags/flags_ghij.md#gs_line_free) | ⚠ 쓰는 곳 없음 |
| [`gs_no_goat`](../10_World_State_and_Flags/flags_ghij.md#gs_no_goat) | 이 대화 안에서만 쓰임 |
| [`gs_vote_dragon`](../10_World_State_and_Flags/flags_ghij.md#gs_vote_dragon) | 이 대화 안에서만 쓰임 |
| [`gs_no_dragon`](../10_World_State_and_Flags/flags_ghij.md#gs_no_dragon) | 이 대화 안에서만 쓰임 |
| [`gs_nest_ok`](../10_World_State_and_Flags/flags_ghij.md#gs_nest_ok) | 대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 1 — 선택지 조건<br>퀘스트 [다수결](../05_Quest_Database/sq_three_mouths.md) — 퀘스트 단계 voted (완료)<br>에필로그 `byroads/gs_vote` — 에필로그 장면 |
| [`gs_rope`](../10_World_State_and_Flags/flags_ghij.md#gs_rope) | 대화 [gs_borun/wind](../04_Dialogue_Database/gs_borun.md#node-wind) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_borun/golem](../04_Dialogue_Database/gs_borun.md#node-golem) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_borun/pushed](../04_Dialogue_Database/gs_borun.md#node-pushed) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_borun/knew](../04_Dialogue_Database/gs_borun.md#node-knew) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_borun/stopped](../04_Dialogue_Database/gs_borun.md#node-stopped) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_wida/who](../04_Dialogue_Database/gs_wida.md#node-who) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_wida/sums](../04_Dialogue_Database/gs_wida.md#node-sums) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_wida/tell](../04_Dialogue_Database/gs_wida.md#node-tell) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_wida/kind](../04_Dialogue_Database/gs_wida.md#node-kind) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 1 — 선택지 조건<br>대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md) 지름길 `42.0,22.0-40.0,18.0` — 지름길 열림<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 rope |

# torvan_rine — 토르방 하르크

| 항목 | 내용 |
|---|---|
| 화자 | 토르방 하르크 / Torvan Hark |
| 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 상태 | **구현 완료** |
| 맵 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 태도 | friendly |
| 규모 | 노드 9 · 선택지 8(조건 1, 판정 1) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 4/9 방문 |
| 원본 | `data/dialogues/torvan_rine.json` |
| 기획 메모(원본 note_ko) | [C-토르방-2] 일곱째 관문 광장. 굳은 리네. 새벽 조각으로 깨우기(조각은 사라진다 — torvan_daughter_woken) / 끝까지 기다리기(torvan_daughter_left). 닻을 끊었으면 마을 전체가 깨어나 greet_cut에서 시작([2-13] 4) — 기다리기로 했던 뒤에도 한 번 더 열린다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 구역 「일곱째 관문 광장」(`square`) · 필요한 인물 `torvan` · 조건이 맞는 동안 되풀이 · 우선순위 5 | [동행: torvan] 그리고 `act2_started` 그리고 꺼짐(`torvan_daughter_woken`) 그리고 꺼짐(`torvan_daughter_left`) | `data/dialogues/torvan_rine.json:6` |
| 구역 진입: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 구역 「일곱째 관문 광장」(`square`) · 필요한 인물 `torvan` · 조건이 맞는 동안 되풀이 · 우선순위 6 | [동행: torvan] 그리고 `seventh_anchor_cut` 그리고 꺼짐(`torvan_daughter_woken`) | `data/dialogues/torvan_rine.json:19` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `seventh_anchor_cut` | [greet_cut](#node-greet_cut) | `data/dialogues/torvan_rine.json:213` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/torvan_rine.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" seventh_anchor_cut "| n1
  n0["greet<br/>관문 안쪽에 다섯 살쯤 된 아이가 서 있…"]
  n1["greet_cut<br/>광장 전체가 다시 숨을 쉬기 시작합니다.…"]
  n2["shard<br/>새벽 조각이 당신 손안에서 부서집니다. …<br/>－dawn_shard"]
  n3["torvan_decides<br/>「…못 정하겠다. 깨우면 그 애는 서른일…"]
  n4["woken<br/>리네가 숨을 몰아쉬면서 뻗다 만 손을 마…<br/>⚑torvan_daughter_woken"]
  n5(["rine_knows<br/>리네가 남자의 수염을 보다가, 손을 보고…<br/>⚑rine_knows_father"])
  class n5 fin
  n6(["rine_hides<br/>리네: 「아니야. 우리 아빠 수염 없어.…"])
  class n6 fin
  n7(["friend<br/>토르방이 입을 열었다가 그냥 닫고, 손으…"])
  class n7 fin
  n8(["left<br/>토르방이 리네의 뻗은 손에 나무 말을 쥐…<br/>⚑torvan_daughter_left"])
  class n8 fin
  n0 -->|"🔒1. 새벽 조각이 있어요. 지금 깨울 …"| n2
  n0 -->|"2. 지금은 두고, 해가 질 때까지 기…"| n8
  n0 -->|"3. 토르방, 당신 딸이에요. 당신이 …"| n3
  n1 -->|"1. (뒤따라 뛴다)"| n4
  n2 -->|"1. (숨을 죽인다)"| n4
  n3 -->|"1. (다시 리네를 본다)"| n0
  n4 -->|"1. 성공: 리네, 이 아저씨가 네 아빠야.  설득 매력 DC 15 "| n5
  n4 -.->|"1. 실패: 리네, 이 아저씨가 네 아빠야."| n6
  n4 -->|"2. (끼어들지 않는다. 토르방이 대답…"| n7
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/torvan_rine.json:40` · 화자 토르방 하르크

> 관문 안쪽에 다섯 살쯤 된 아이가 서 있습니다. 문을 향해 손을 뻗은 채 [gold]호박빛[/gold]으로 굳었고, 바람에 날리던 머리끈도 그대로 멈춰 있습니다. 토르방이 그 앞에 무릎을 꿇습니다. 「[sad]…문이 닫히는 게 보였을 거다. 내가 보였을 거고. [slow]아빠가 문을 닫는 게.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 새벽 조각이 있어요. 지금 깨울 수 있어요. | `has_dawn_shard` | → [shard](#node-shard) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `47` |
| 2 | 지금은 두고, 해가 질 때까지 기다려요. | — | → [left](#node-left) | 구현 완료 — 엔진 실행 | `58` |
| 3 | 토르방, 당신 딸이에요. 당신이 정해요. | — | → [torvan_decides](#node-torvan_decides) | 구현 완료 — 엔진 실행 | `65` |

### node greet_cut

`data/dialogues/torvan_rine.json:76` · 화자 토르방 하르크

> 광장 전체가 다시 숨을 쉬기 시작합니다. 누군가는 울고, 누군가는 그 자리에 주저앉습니다. 관문 앞의 아이는 15년 전에 내딛던 걸음을 마저 내딛다가 휘청거립니다. 당신이 돌아보니 토르방은 벌써 뛰고 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (뒤따라 뛴다) | — | → [woken](#node-woken) | 구현 완료 — 엔진 실행 | `83` |

### node shard

`data/dialogues/torvan_rine.json:92` · 화자 토르방 하르크

> [gold]새벽 조각[/gold]이 당신 손안에서 부서집니다. 거기서 나온 빛이 물처럼 흘러, 아이의 뻗은 손끝에서 팔로, 팔에서 뺨으로 번져 갑니다. 당신 손바닥에 남은 것은 재뿐입니다.

도착 효과: 아이템 잃음: [새벽 조각](../07_Item_and_Equipment_Database/item_misc.md#dawn_shard) ×1

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (숨을 죽인다) | — | → [woken](#node-woken) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `105` |

### node torvan_decides

`data/dialogues/torvan_rine.json:114` · 화자 토르방 하르크

> 「[sad]…못 정하겠다. 깨우면 그 애는 서른일곱 살 먹은 낯선 놈이랑 산다. 기다리면 언젠가 해가 지고, 늙은 아빠를 만난다.[/sad]」 토르방이 손을 폈다가 쥡니다. 그래도 손은 계속 떨립니다. 「[sad]네가 정해라. [tremble]이번 한 번만.[/tremble][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다시 리네를 본다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `121` |

### node woken

`data/dialogues/torvan_rine.json:130` · 화자 토르방 하르크

> 리네가 숨을 몰아쉬면서 뻗다 만 손을 마저 뻗습니다. 문은 이미 열려 있습니다. 그리고 리네는 앞에 있는 낯선 남자를 올려다봅니다. 리네: 「…아저씨 누구야? [tremble]우리 아빠는?[/tremble] 우리 아빠 수염 없어.」

도착 효과: 깃발 켬: [`torvan_daughter_woken`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_woken)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 리네, 이 아저씨가 네 아빠야. | 🎲 설득(매력) DC 15 | 성공 → [rine_knows](#node-rine_knows)<br>실패 → [rine_hides](#node-rine_hides) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `143` |
| 2 | (끼어들지 않는다. 토르방이 대답하게 둔다) | — | → [friend](#node-friend) | 구현 완료 — 엔진 실행 | `157` |

### node rine_knows

`data/dialogues/torvan_rine.json:167` · 화자 토르방 하르크 · **대화 끝**

> 리네가 남자의 수염을 보다가, 손을 보고, 그 손에 들린 나무 말을 봅니다. 리네: 「[sad]…그거 내 거야. [tremble]다리 하나 없어.[/tremble][/sad]」 리네는 울음을 터뜨립니다. 그러면서도 토르방의 소매는 놓지 않습니다.

도착 효과: 깃발 켬: [`rine_knows_father`](../10_World_State_and_Flags/flags_opqr.md#rine_knows_father)

### node rine_hides

`data/dialogues/torvan_rine.json:181` · 화자 토르방 하르크 · **대화 끝**

> 리네: 「[fear]아니야. 우리 아빠 수염 없어.[/fear]」 리네가 겁을 먹고 뒤로 물러섭니다. 토르방은 내밀던 손을 거둡니다. 「[sad]…괜찮다. [slow]괜찮아.[/slow] 아저씨가 아빠한테 데려다주마.[/sad]」

### node friend

`data/dialogues/torvan_rine.json:189` · 화자 토르방 하르크 · **대화 끝**

> 토르방이 입을 열었다가 그냥 닫고, 손으로 수염을 문지릅니다. 「…아빠 [slow]친구다.[/slow] 아빠한테 데려다주마.」 그 말을 믿었는지, 리네가 그 손을 잡습니다.

### node left

`data/dialogues/torvan_rine.json:197` · 화자 토르방 하르크 · **대화 끝**

> 토르방이 리네의 뻗은 손에 나무 말을 쥐여 줍니다. 굳은 손가락이 꼭 말을 쥐고 있는 것처럼 보입니다. 「다리 하나는 아직이다. …끝나면 마저 깎아 주마.」 토르방이 일어섭니다. 걸어 나가는 동안 한 번도 돌아보지 않습니다.

도착 효과: 깃발 켬: [`torvan_daughter_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_left)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [rine_knows](#node-rine_knows) | greet_cut「(뒤따라 뛴다)」 → woken「리네, 이 아저씨가 네 아빠야.」(성공) | 깃발 켬: [`rine_knows_father`](../10_World_State_and_Flags/flags_opqr.md#rine_knows_father) |
| [rine_hides](#node-rine_hides) | greet_cut「(뒤따라 뛴다)」 → woken「리네, 이 아저씨가 네 아빠야.」(실패) | 변화 없음 |
| [friend](#node-friend) | greet_cut「(뒤따라 뛴다)」 → woken「(끼어들지 않는다. 토르방이 대답하게 둔다)」 | 변화 없음 |
| [left](#node-left) | greet「지금은 두고, 해가 질 때까지 기다려요.」 | 깃발 켬: [`torvan_daughter_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_left) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`torvan_daughter_woken`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_woken) | 대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 긴 휴식 장면 조건<br>대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 캠프 대화 조건<br>대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 7 — 선택지 조건<br>대화 [garden_vesperon/greet](../04_Dialogue_Database/garden_vesperon.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [garden_vesperon/ask](../04_Dialogue_Database/garden_vesperon.md#node-ask) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) — 시작 노드 갈림(greet_empty)<br>대화 [torvan_gate/greet](../04_Dialogue_Database/torvan_gate.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)<br>대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) — 조건부 대사(꺼져 있어야 함)<br>대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) — 조건부 대사<br>대화 [torvan_gate/stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) — 조건부 대사(꺼져 있어야 함)<br>대화 [torvan_gate/stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) — 조건부 대사<br>대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 1 — 선택지 조건<br>[숲속 캠프](../02_World_and_Maps/camp.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine_awake` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 손을 뻗은 아이 `rine_frozen` — 살펴보기 조건(꺼져 있어야 함)<br>컷신 `seventh_rine`([일곱째 관문](../02_World_and_Maps/seventh_gate.md)) — 컷신 조건(꺼져 있어야 함)<br>퀘스트 [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) — 퀘스트 단계 used (완료)<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 woken<br>사건 장부 `d_torvan_daughter_woken` — 사건 장부<br>동료끼리의 말 `banter_mister` — 동료끼리의 말 |
| [`rine_knows_father`](../10_World_State_and_Flags/flags_opqr.md#rine_knows_father) | 대화 [rine_camp](../04_Dialogue_Database/rine_camp.md) — 시작 노드 갈림(greet_knows)<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 knows |
| [`torvan_daughter_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_left) | 대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 긴 휴식 장면 조건<br>대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 캠프 대화 조건<br>대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [torvan_gate/greet](../04_Dialogue_Database/torvan_gate.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) — 조건부 대사<br>대화 [torvan_gate/stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) — 조건부 대사<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 waiting<br>에필로그 `torvan/torvan_6` — 에필로그 장면<br>동료끼리의 말 `banter_still_reaching` — 동료끼리의 말 |

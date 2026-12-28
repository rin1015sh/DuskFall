# torvan_rine_alone — 토르방 하르크

| 항목 | 내용 |
|---|---|
| 화자 | 토르방 하르크 / Torvan Hark |
| 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 상태 | **구현 완료** |
| 맵 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 5(조건 1, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 3/5 방문 |
| 원본 | `data/dialogues/torvan_rine_alone.json` |
| 기획 메모(원본 note_ko) | [C-토르방-2] 떠난 토르방(torvan_left): 관문 광장에 먼저 와 리네 앞에 앉아 있다. 다시 합류하지 않는다. 새벽 조각으로 깨우면 리네를 데리고 피난처로 간다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)에게 말 걸기(칸 41,58) | `torvan_left` 그리고 꺼짐(`torvan_daughter_woken`) 그리고 꺼짐(`seventh_anchor_cut`) | `data/maps/seventh_gate.json:847` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/torvan_rine_alone.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>토르방이 굳은 아이 앞에 앉아 있습니다.…"]
  n1["no<br/>「난 한 번 문을 닫았다. 두 번은 안 …"]
  n2["shard<br/>새벽 조각이 당신 손안에서 부서집니다. …<br/>－dawn_shard"]
  n3(["woken<br/>리네가 숨을 몰아쉬더니 앞에 있는 낯선 …<br/>⚑torvan_daughter_woken"])
  class n3 fin
  n4(["leave<br/>토르방은 끝내 돌아보지 않습니다. 당신이…"])
  class n4 fin
  n0 -->|"🔒1. 새벽 조각을 가져왔어요. 이거면 …"| n2
  n0 -->|"2. 같이 가요, 토르방."| n1
  n0 -->|"3. (두고 간다)"| n4
  n1 -->|"1. (말없이 물러선다)"| n0
  n2 -->|"1. (숨을 죽인다)"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/torvan_rine_alone.json:13` · 화자 토르방 하르크

> 토르방이 굳은 아이 앞에 앉아 있습니다. 당신이 온 것을 알 텐데도 돌아보지 않습니다. 「늦었군. 아니, 내가 일찍 온 거지. [slow]15년 늦게.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 새벽 조각을 가져왔어요. 이거면 깨울 수 있어요. | `has_dawn_shard` | → [shard](#node-shard) | 구현 완료 — 줄거리 시뮬레이션(leave) · 엔진 실행 | `20` |
| 2 | 같이 가요, 토르방. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `31` |
| 3 | (두고 간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `39` |

### node no

`data/dialogues/torvan_rine_alone.json:49` · 화자 토르방 하르크

> 「난 한 번 문을 닫았다. 두 번은 안 한다고 했지. [b]너희는 했고.[/b]」 토르방은 그 말만 하고 다시 아이를 봅니다. 「[stern]가라.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (말없이 물러선다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `56` |

### node shard

`data/dialogues/torvan_rine_alone.json:66` · 화자 토르방 하르크

> [gold]새벽 조각[/gold]이 당신 손안에서 부서집니다. 거기서 나온 빛이 물처럼 흘러, 아이의 뻗은 손끝에서 팔로, 팔에서 뺨으로 번져 갑니다. 당신 손바닥에 남은 것은 재뿐입니다.

도착 효과: 아이템 잃음: [새벽 조각](../07_Item_and_Equipment_Database/item_misc.md#dawn_shard) ×1

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (숨을 죽인다) | — | → [woken](#node-woken) | 구현 완료 — 줄거리 시뮬레이션(leave) · 엔진 실행 | `79` |

### node woken

`data/dialogues/torvan_rine_alone.json:88` · 화자 토르방 하르크 · **대화 끝**

> 리네가 숨을 몰아쉬더니 앞에 있는 낯선 남자를 올려다봅니다. 리네: 「[wary]…아저씨 누구야?[/wary]」 토르방은 대답하지 않고 다리가 셋인 나무 말을 내밉니다. 아이가 그것을 받아 들자, 그제야 당신 쪽을 봅니다. 「…고맙다는 말은 안 하겠다. [b]너희한텐.[/b]」

도착 효과: 깃발 켬: [`torvan_daughter_woken`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_woken)

### node leave

`data/dialogues/torvan_rine_alone.json:102` · 화자 토르방 하르크 · **대화 끝**

> 토르방은 끝내 돌아보지 않습니다. 당신이 떠날 때 보니, 아이의 뻗은 손 옆에 제 손을 나란히 내밀고 있습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [woken](#node-woken) | greet「새벽 조각을 가져왔어요. 이거면 깨울 수 있어요…」 → shard「(숨을 죽인다)」 | 깃발 켬: [`torvan_daughter_woken`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_woken) |
| [leave](#node-leave) | greet「(두고 간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`torvan_daughter_woken`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_woken) | 대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 긴 휴식 장면 조건<br>대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 캠프 대화 조건<br>대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 7 — 선택지 조건<br>대화 [garden_vesperon/greet](../04_Dialogue_Database/garden_vesperon.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [garden_vesperon/ask](../04_Dialogue_Database/garden_vesperon.md#node-ask) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) — 시작 노드 갈림(greet_empty)<br>대화 [torvan_gate/greet](../04_Dialogue_Database/torvan_gate.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)<br>대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) — 조건부 대사(꺼져 있어야 함)<br>대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) — 조건부 대사<br>대화 [torvan_gate/stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) — 조건부 대사(꺼져 있어야 함)<br>대화 [torvan_gate/stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) — 조건부 대사<br>대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 1 — 선택지 조건<br>[숲속 캠프](../02_World_and_Maps/camp.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine_awake` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 손을 뻗은 아이 `rine_frozen` — 살펴보기 조건(꺼져 있어야 함)<br>컷신 `seventh_rine`([일곱째 관문](../02_World_and_Maps/seventh_gate.md)) — 컷신 조건(꺼져 있어야 함)<br>퀘스트 [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) — 퀘스트 단계 used (완료)<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 woken<br>사건 장부 `d_torvan_daughter_woken` — 사건 장부<br>동료끼리의 말 `banter_mister` — 동료끼리의 말 |

# torvan_bors — 보르스 데일

| 항목 | 내용 |
|---|---|
| 화자 | 보르스 데일 / Bors Dale |
| 인물 | [보르스 데일](../03_NPC_Database/bors.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 12 · 선택지 12(조건 2, 판정 1) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 12/12 실행, 줄거리 시뮬레이션이 노드 7/12 방문 |
| 원본 | `data/dialogues/torvan_bors.json` |
| 기획 메모(원본 note_ko) | [C-토르방-1] 바르탄 캠프 장례 천막 뒤의 옛 대장 보르스 데일. 토르방 동행 필요. 명령의 출처(마로크 엘스)와 대장의 운명. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [보르스 데일](../03_NPC_Database/bors.md)에게 말 걸기(칸 49,101) | 꺼짐(`torvan_captain_killed`) | `data/maps/vartan_march.json:318` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | (`torvan_captain_spared` 또는 `torvan_captain_given`) | [settled](#node-settled) | `data/dialogues/torvan_bors.json:12` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/torvan_bors.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"( torvan_captain_spared  또는  torvan_capt…"| n11
  n0["greet<br/>늙은 남자 하나가 술병을 끌어안고 천막 …"]
  n1["torvan<br/>토르방: 「…대장.」 그 한마디에 보르스…"]
  n2["order<br/>「내가 내렸지. 이 주둥이로. 근데 거기…<br/>⚑knows_marok_order"]
  n3["ashcloak<br/>「아직도 그 지랄이야? 손등 까 보고 활…"]
  n4["house<br/>「어, 간다. 간이 썩었대. 저 수사 놈…"]
  n5["choice<br/>「뭘 꼬나봐. 뽑게? 애비란 새끼가 제 …"]
  n6(["killed<br/>칼이 다 뽑히기도 전에 보르스가 술병을 …<br/>⚑torvan_captain_killed"])
  class n6 fin
  n7(["spared<br/>토르방이 칼자루에서 손을 뗍니다. 얼마나…<br/>⚑torvan_captain_spared"])
  class n7 fin
  n8(["spared_cold<br/>토르방: 「도구는 입이 없다. 이 사람은…<br/>⚑torvan_captain_spared"])
  class n8 fin
  n9(["given<br/>토르방: 「…가서 아프지 마쇼, 대장. …<br/>⚑torvan_captain_given"])
  class n9 fin
  n10(["leave<br/>「그럼 꺼져. 술도 없이 와서 지랄이야.…"])
  class n10 fin
  n11(["settled<br/>보르스가 병마개를 도로 막습니다. 웬일로…"])
  class n11 fin
  n0 -->|"🔒1.  토르방  (토르방이 앞으로 나선…"| n1
  n0 -->|"2. 사람을 잘못 봤어요."| n10
  n1 -->|"1. 그날 명령, 누가 내렸어요?"| n2
  n1 -->|"2. 저녁의 집에 간다고 들었어요."| n4
  n1 -->|"3. 토르방, 할 말 있으면 지금 해요…"| n5
  n2 -->|"🔒1.  토르방  재망토라면 우리도 만났…"| n3
  n2 -->|"2. 들었죠, 토르방. 이제 당신 차례…"| n5
  n3 -->|"1. (토르방을 돌아본다)"| n5
  n4 -->|"1. (토르방을 돌아본다)"| n5
  n5 -->|"1. 저 입으로 문을 닫으라고 했어요.…"| n6
  n5 -->|"2. 성공: 명령은 위에서 왔어요. 이 사람도…  설득 매력 DC 12 "| n7
  n5 -.->|"2. 실패: 명령은 위에서 왔어요. 이 사람도…"| n8
  n5 -->|"3. 저녁의 집에 가겠다는 사람이에요.…"| n9
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/torvan_bors.json:21` · 화자 보르스 데일

> 늙은 남자 하나가 술병을 끌어안고 천막 기둥에 기대 있습니다. 「[shout]염병, 뭐야.[/shout] 술 없으면 꺼져.」 그러다 무엇을 알아봤는지 눈을 가늘게 뜹니다. 「[wary]잠깐. 그 턱. 하르크? 일곱째 관문의 꼬마 하르크?[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [토르방] (토르방이 앞으로 나선다) | [동행: torvan] | → [torvan](#node-torvan) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `28` |
| 2 | 사람을 잘못 봤어요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(dead, solo) · 엔진 실행 | `38` |

### node torvan

`data/dialogues/torvan_bors.json:47` · 화자 보르스 데일

> 토르방: 「[surprise]…대장.[/surprise]」 그 한마디에 보르스가 켁켁거리며 웃습니다. 「[grin]개새끼, 살아 있었네. 나도 안 뒈졌다. 둘 다 더럽게 재수도 없지.[/grin]」 보르스가 끌어안고 있던 술병을 내밉니다. 「[grin]마셔. 15년 만이다.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그날 명령, 누가 내렸어요? | — | → [order](#node-order) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `54` |
| 2 | 저녁의 집에 간다고 들었어요. | — | → [house](#node-house) | 구현 완료 — 엔진 실행 | `61` |
| 3 | 토르방, 할 말 있으면 지금 해요. | — | → [choice](#node-choice) | 구현 완료 — 엔진 실행 | `68` |

### node order

`data/dialogues/torvan_bors.json:77` · 화자 보르스 데일

> 「[angry]내가 내렸지. 이 주둥이로. 근데 거기 처넣어 준 건 위야. 재 망토 두른 왕실 기사 놈들이 천문원 봉인 찍힌 명령서를 들고 왔어. '지금 나오는 자는 왕의 씨앗을 품는다. 문을 닫아라.' 밑에 [b]마로크 엘스[/b]라고 써 있더라.[/angry]」 보르스가 그 이름을 말하고는 바닥에 침을 뱉습니다. 「[grin]그 새끼 지금 재망토 우두머리라며. 평생 남의 집 문만 닫고 다녀.[/grin]」

도착 효과: 깃발 켬: [`knows_marok_order`](../10_World_State_and_Flags/flags_klmn.md#knows_marok_order)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [토르방] 재망토라면 우리도 만났어요. 언덕길에서. | `torvan_knew_ashcloak` | → [ashcloak](#node-ashcloak) | 구현 완료 — 엔진 실행 | `90` |
| 2 | 들었죠, 토르방. 이제 당신 차례예요. | — | → [choice](#node-choice) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `100` |

### node ashcloak

`data/dialogues/torvan_bors.json:109` · 화자 보르스 데일

> 「[grin]아직도 그 지랄이야? 손등 까 보고 활 쏘고?[/grin]」 웃던 보르스의 눈이 토르방의 손등에서 멎습니다. 거기 있는 [gold]반원[/gold]을 본 겁니다. 얼굴에서 웃음이 싹 가십니다. 「[surprise]…너도냐, 하르크. 너도 그 씨앗이야? 염병. 그럼 그날 문은 뭐 하러 닫았어. [fade]뭐 하러.[/fade][/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (토르방을 돌아본다) | — | → [choice](#node-choice) | 구현 완료 — 엔진 실행 | `116` |

### node house

`data/dialogues/torvan_bors.json:125` · 화자 보르스 데일

> 「[tired]어, 간다. 간이 썩었대. 저 수사 놈 말이, 거기 가면 안 아프대. 시간이 안 가서.[/tired]」 보르스가 술을 한 모금 넘기고 얼굴을 찡그립니다. 그 한 모금도 아픈 모양입니다. 「[tired]멈춘 채로 사는 게 사는 거냐고? 밤새 피 토해 보고 말해.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (토르방을 돌아본다) | — | → [choice](#node-choice) | 구현 완료 — 엔진 실행 | `132` |

### node choice

`data/dialogues/torvan_bors.json:141` · 화자 보르스 데일

> 「[angry]뭘 꼬나봐. 뽑게? 애비란 새끼가 제 딸 면전에 문을 처닫아 놓고, 이제 와서 나한테?[/angry]」 토르방의 손은 벌써 칼자루에 가 있습니다. 그런데 목소리는 오히려 더 낮아집니다. 토르방: 「[shake]…시발.[/shake] 그 애 얘기는 하지 마라.」 보르스가 먼저 눈을 돌립니다. 토르방은 칼을 뽑지도 놓지도 않은 채 당신을 봅니다. 당신의 말을 기다리는 것 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 저 입으로 문을 닫으라고 했어요. 갚아 줘요, 토르방. | — | → [killed](#node-killed) | 구현 완료 — 엔진 실행 | `148` |
| 2 | 명령은 위에서 왔어요. 이 사람도 도구였을 뿐이에요. | 🎲 설득(매력) DC 12 | 성공 → [spared](#node-spared)<br>실패 → [spared_cold](#node-spared_cold) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `155` |
| 3 | 저녁의 집에 가겠다는 사람이에요. 그냥 보내 줘요. | — | → [given](#node-given) | 구현 완료 — 엔진 실행 | `168` |

### node killed

`data/dialogues/torvan_bors.json:177` · 화자 보르스 데일 · **대화 끝**

> 칼이 다 뽑히기도 전에 보르스가 술병을 내려놓습니다. 넘어지지 않게, 아주 조심스럽게 놓습니다. 「[sad]염병, 손은 왜 떠냐, 꼬마. 그날은 [b]한 번에[/b] 닫더니.[/sad]」 [red]그다음은 금방 끝났습니다.[/red] 토르방은 칼을 닦고, 다 닦은 칼을 또 닦습니다. 천막 밖에서는 누가 밥 먹으라고 소리치고 있습니다.

도착 효과: 깃발 켬: [`torvan_captain_killed`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_killed)

### node spared

`data/dialogues/torvan_bors.json:191` · 화자 보르스 데일 · **대화 끝**

> 토르방이 칼자루에서 손을 뗍니다. 얼마나 세게 쥐었는지 손바닥에 자국이 하얗게 남았습니다. 토르방: 「…술 끊어, 대장. 끊고 오래 살아. [b]봐주는 거 아니다.[/b]」

도착 효과: 깃발 켬: [`torvan_captain_spared`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_spared) / 경험치 +100(맵별 배율 적용)

### node spared_cold

`data/dialogues/torvan_bors.json:209` · 화자 보르스 데일 · **대화 끝**

> 토르방: 「[stern]도구는 입이 없다. 이 사람은 [b]입으로[/b] 시켰다.[/stern]」 토르방은 그렇게 말하고 돌아섭니다. 그래도 칼은 뽑지 않았습니다. 그 등에 대고 보르스가 말합니다. 「[sad][slow]미안하다, 하르크.[/slow][/sad]」 토르방은 걸음을 멈추지 않습니다.

도착 효과: 깃발 켬: [`torvan_captain_spared`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_spared)

### node given

`data/dialogues/torvan_bors.json:223` · 화자 보르스 데일 · **대화 끝**

> 토르방: 「…가서 아프지 마쇼, 대장. 거기 가면 누굴 보게 될지 모르니까.」 보르스가 그 말에 웃다가, 뭔가 떠올랐는지 웃음을 멈춥니다. 「[surprise]…관문 마을도 [fade]저 안에 있지.[/fade][/surprise]」 토르방은 대답하지 않습니다. 보르스의 병에 남아 있던 술이 바닥으로 쏟아집니다.

도착 효과: 깃발 켬: [`torvan_captain_given`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_given)

### node leave

`data/dialogues/torvan_bors.json:237` · 화자 보르스 데일 · **대화 끝**

> 「[angry]그럼 꺼져. 술도 없이 와서 지랄이야.[/angry]」

### node settled

`data/dialogues/torvan_bors.json:245` · 화자 보르스 데일 · **대화 끝**

> 보르스가 병마개를 도로 막습니다. 웬일로 더 마실 생각이 없는 모양입니다. 「할 말은 다 했다. 하르크 저 새끼 밥이나 챙겨 먹여. 안 챙기면 굶는 놈이야.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [killed](#node-killed) | greet「 토르방  (토르방이 앞으로 나선다)」 → torvan「토르방, 할 말 있으면 지금 해요.」 → choice「저 입으로 문을 닫으라고 했어요. 갚아 줘요, …」 | 깃발 켬: [`torvan_captain_killed`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_killed) |
| [spared](#node-spared) | greet「 토르방  (토르방이 앞으로 나선다)」 → torvan「토르방, 할 말 있으면 지금 해요.」 → choice「명령은 위에서 왔어요. 이 사람도 도구였을 뿐이…」(성공) | 깃발 켬: [`torvan_captain_spared`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_spared)<br>경험치 +100(맵별 배율 적용) |
| [spared_cold](#node-spared_cold) | greet「 토르방  (토르방이 앞으로 나선다)」 → torvan「토르방, 할 말 있으면 지금 해요.」 → choice「명령은 위에서 왔어요. 이 사람도 도구였을 뿐이…」(실패) | 깃발 켬: [`torvan_captain_spared`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_spared) |
| [given](#node-given) | greet「 토르방  (토르방이 앞으로 나선다)」 → torvan「토르방, 할 말 있으면 지금 해요.」 → choice「저녁의 집에 가겠다는 사람이에요. 그냥 보내 줘…」 | 깃발 켬: [`torvan_captain_given`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_given) |
| [leave](#node-leave) | greet「사람을 잘못 봤어요.」 | 변화 없음 |
| [settled](#node-settled) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`knows_marok_order`](../10_World_State_and_Flags/flags_klmn.md#knows_marok_order) | 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 order |
| [`torvan_captain_killed`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_killed) | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 killed<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 bors_dead(꺼져 있어야 함) |
| [`torvan_captain_spared`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_spared) | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) — 인물·적 등장 조건<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 spared |
| [`torvan_captain_given`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_given) | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `bors` — 굳은 사람·장면 인물 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 굳은 보르스 `bors_frozen` — 살펴보기 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 빈 술병 `empty_bottles` — 살펴보기 조건(꺼져 있어야 함)<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 given |

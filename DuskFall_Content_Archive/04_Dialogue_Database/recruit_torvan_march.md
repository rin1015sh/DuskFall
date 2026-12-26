# recruit_torvan_march — 토르방 하르크

| 항목 | 내용 |
|---|---|
| 화자 | 토르방 하르크 / Torvan Hark |
| 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 9 · 선택지 15(조건 4, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 15/15 실행, 줄거리 시뮬레이션이 노드 2/9 방문 |
| 원본 | `data/dialogues/recruit_torvan_march.json` |
| 기획 메모(원본 note_ko) | [1-14] 바르탄 캠프의 토르방 — 1막의 마지막 기회. 만난 적 있으면 greet(마음이 상했으면 변명하지 않아야 받아 준다), 처음이면 stranger. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)에게 말 걸기(칸 86,105) | 꺼짐(`torvan_recruited`) 그리고 꺼짐(`dead_torvan`) | `data/maps/vartan_march.json:321` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | 꺼짐(`torvan_met`) | [stranger](#node-stranger) | `data/dialogues/recruit_torvan_march.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_torvan_march.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"꺼짐( torvan_met )"| n1
  n0["greet<br/>토르방이 천막 말뚝에 기대서서 영지 경비…<br/>⚑torvan_at_march"]
  n1["stranger<br/>절뚝이는 용병 하나가 경비들이 짐을 내리…<br/>⚑torvan_met<br/>⚑torvan_at_march"]
  n2["one_of<br/>토르방이 입을 열었다가 닫습니다. 사과는…<br/>⚑torvan_knows_cargo"]
  n3["followed<br/>「한 번 안 물은 값이다.」 토르방이 다…"]
  n4["cold<br/>「들었다.」 토르방은 당신을 보지 않습니…"]
  n5["cold2<br/>「대답을 듣고 싶은 게 아니다. 이미 들…"]
  n6(["join<br/>「그래.」 토르방이 말뚝에서 등을 떼고 …<br/>⚑torvan_recruited<br/>＋동료"])
  class n6 fin
  n7(["join_cold<br/>토르방이 따라옵니다. 당신 왼쪽도, 오른…<br/>⚑torvan_recruited<br/>＋동료"])
  class n7 fin
  n8(["leave<br/>「…그래.」"])
  class n8 fin
  n0 -->|"🔒1. 밀가루가 아니라는 거, 우리 둘은…"| n6
  n0 -->|"🔒2. 내가 한 일은 들었겠죠. 변명은 …"| n4
  n0 -->|"🔒3. 같이 가요. 이번에는 대답을 들려…"| n5
  n0 -->|"4. (지나간다)"| n8
  n1 -->|"🔒1. 그중 하나가 나예요."| n2
  n1 -->|"2. 그래서 여기까지 쫓아온 거예요? …"| n3
  n1 -->|"3. (지나간다)"| n8
  n2 -->|"1. 저 자루가 어디로 가는지 알아내는…"| n6
  n2 -->|"2. 아무것도요. 비켜요."| n8
  n3 -->|"1. 그럼 혼자 가지 마요."| n6
  n3 -->|"2. (지나간다)"| n8
  n4 -->|"1. 그거면 돼요."| n7
  n4 -->|"2. 그럼 됐어요."| n8
  n5 -->|"1. …맞아요. 변명은 안 할게요."| n4
  n5 -->|"2. (지나간다)"| n8
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_torvan_march.json:10` · 화자 토르방 하르크

> 토르방이 천막 말뚝에 기대서서 영지 경비들이 짐을 내리는 것을 지켜보고 있습니다. 「저 자루. [b]무슨 짐이냐고[/b] 물었다. 세 번. 세 번 다 밀가루라더군.」

자동 판정(숨은 굴림) 통찰 DC 12 성공 → 태그 [`torvan_sees_mark`](../10_World_State_and_Flags/flags_stuv.md#torvan_sees_mark), 덧붙는 글:

> 남자의 눈이 당신 손등의 [gold]낙인[/gold]에 꽂혔다가, 들킬까 봐 그러는지 얼른 비켜 갑니다.

도착 효과: 깃발 켬: [`torvan_at_march`](../10_World_State_and_Flags/flags_stuv.md#torvan_at_march)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 밀가루가 아니라는 거, 우리 둘은 알죠. 같이 알아봐요. | 꺼짐([마음이 상함(호감 0 미만): torvan]) | → [join](#node-join) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 내가 한 일은 들었겠죠. 변명은 안 해요. | [마음이 상함(호감 0 미만): torvan] | → [cold](#node-cold) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 같이 가요. 이번에는 대답을 들려줄게요. | [마음이 상함(호감 0 미만): torvan] | → [cold2](#node-cold2) | 구현 완료 — 엔진 실행 | `13` |
| 4 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `14` |

### node stranger

`data/dialogues/recruit_torvan_march.json:16` · 화자 토르방 하르크

> 절뚝이는 용병 하나가 경비들이 짐을 내리는 것을 지켜보고 있습니다. 당신 손등을 보더니 시선이 멈춥니다. 「토르방. 행렬 호위였다. 밀가루를 지키는 줄 알았다. …사람이었다. 열일곱.」

도착 효과: 깃발 켬: [`torvan_met`](../10_World_State_and_Flags/flags_stuv.md#torvan_met) / 깃발 켬: [`torvan_at_march`](../10_World_State_and_Flags/flags_stuv.md#torvan_at_march)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그중 하나가 나예요. | `tc_prisoner` | → [one_of](#node-one_of) | 구현 완료 — 엔진 실행 | `17` |
| 2 | 그래서 여기까지 쫓아온 거예요? 저 짐을? | — | → [followed](#node-followed) | 구현 완료 — 엔진 실행 | `18` |
| 3 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `19` |

### node one_of

`data/dialogues/recruit_torvan_march.json:21` · 화자 토르방 하르크

> 토르방이 입을 열었다가 닫습니다. 사과는 하지 않습니다. 사과로 될 일이 아니라는 것을 아는 얼굴입니다. 「…뭘 하면 되나.」

도착 효과: 깃발 켬: [`torvan_knows_cargo`](../10_World_State_and_Flags/flags_stuv.md#torvan_knows_cargo)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 저 자루가 어디로 가는지 알아내는 거요. 같이. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `22` |
| 2 | 아무것도요. 비켜요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `23` |

### node followed

`data/dialogues/recruit_torvan_march.json:25` · 화자 토르방 하르크

> 「한 번 안 물은 값이다.」 토르방이 다친 다리를 고쳐 딛습니다. 「혼자 들어갔다간 못 나온다. 그 정도는 안다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 혼자 가지 마요. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `26` |
| 2 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `27` |

### node cold

`data/dialogues/recruit_torvan_march.json:29` · 화자 토르방 하르크

> 「들었다.」 토르방은 당신을 보지 않습니다. 「변명했으면 갔을 거다.」 말뚝에서 등을 떼는 데 한참이 걸립니다. 「한 번. [b]한 번만 본다.[/b] 두 번째는 말 안 하고 간다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그거면 돼요. | — | → [join_cold](#node-join_cold) | 구현 완료 — 엔진 실행 | `30` |
| 2 | 그럼 됐어요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `31` |

### node cold2

`data/dialogues/recruit_torvan_march.json:33` · 화자 토르방 하르크

> 「대답을 듣고 싶은 게 아니다. 이미 들었다. 네가 한 일을.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …맞아요. 변명은 안 할게요. | — | → [cold](#node-cold) | 구현 완료 — 엔진 실행 | `34` |
| 2 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `35` |

### node join

`data/dialogues/recruit_torvan_march.json:37` · 화자 토르방 하르크 · **대화 끝**

> 「그래.」 토르방이 말뚝에서 등을 떼고 당신 왼쪽에 섭니다. 「왼쪽은 비워 둬라. 내 자리다.」

도착 효과: 깃발 켬: [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) / 동료 영입: 토르방 하르크

### node join_cold

`data/dialogues/recruit_torvan_march.json:38` · 화자 토르방 하르크 · **대화 끝**

> 토르방이 따라옵니다. 당신 왼쪽도, 오른쪽도 아닌 세 걸음 뒤입니다.

도착 효과: 깃발 켬: [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) / 동료 영입: 토르방 하르크

### node leave

`data/dialogues/recruit_torvan_march.json:39` · 화자 토르방 하르크 · **대화 끝**

> 「…그래.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [join](#node-join) | greet「밀가루가 아니라는 거, 우리 둘은 알죠. 같이 …」 | 깃발 켬: [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited)<br>동료 영입: 토르방 하르크 |
| [join_cold](#node-join_cold) | greet「내가 한 일은 들었겠죠. 변명은 안 해요.」 → cold「그거면 돼요.」 | 깃발 켬: [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited)<br>동료 영입: 토르방 하르크 |
| [leave](#node-leave) | stranger「(지나간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`torvan_at_march`](../10_World_State_and_Flags/flags_stuv.md#torvan_at_march) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`torvan_sees_mark`](../10_World_State_and_Flags/flags_stuv.md#torvan_sees_mark) | 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 5 — 선택지 조건 |
| [`torvan_met`](../10_World_State_and_Flags/flags_stuv.md#torvan_met) | 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) — 시작 노드 갈림(talk)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 이야기에 따라 옮겨 서는 조건(posts)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story2` — 바닥 이야기 장면이 나타남<br>퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 시작 |
| [`torvan_knows_cargo`](../10_World_State_and_Flags/flags_stuv.md#torvan_knows_cargo) | 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 3 — 선택지 조건<br>대화 [recruit_torvan/refuse](../04_Dialogue_Database/recruit_torvan.md#node-refuse) — 조건부 대사<br>대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)<br>대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 6 — 선택지 조건<br>퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 단계 cargo |
| [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 단계 joined (완료)<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 시작<br>에필로그 `torvan` — 에필로그 묶음 torvan |

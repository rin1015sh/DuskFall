# recruit_isern_wagon — 이세른 몰라스

| 항목 | 내용 |
|---|---|
| 화자 | 이세른 몰라스 / Isern Mollas |
| 인물 | [이세른 몰라스](../03_NPC_Database/isern.md) |
| 상태 | **구현 완료** |
| 맵 | [언덕길](../02_World_and_Maps/ember_road.md) |
| 태도 | indifferent |
| 규모 | 노드 7 · 선택지 11(조건 5, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 11/11 실행, 줄거리 시뮬레이션이 노드 4/7 방문 |
| 원본 | `data/dialogues/recruit_isern_wagon.json` |
| 기획 메모(원본 note_ko) | [1-13] 불탄 마차의 이세른 — 1막의 마지막 기회. 궤짝의 계산서(wreck_calc_found)를 보여 주면 합류. 거짓말로 마음이 상했으면 사과나 약속이 필요하다. 표석에서 못 만났으면 stranger. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [언덕길](../02_World_and_Maps/ember_road.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)에게 말 걸기(칸 58,28) | 꺼짐(`isern_recruited`) 그리고 꺼짐(`dead_isern`) | `data/maps/ember_road.json:579` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | 꺼짐(`isern_met`) | [stranger](#node-stranger) | `data/dialogues/recruit_isern_wagon.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_isern_wagon.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"꺼짐( isern_met )"| n1
  n0["greet<br/>재 속에 쪼그려 앉은 이세른이 손가락에 …<br/>⚑isern_at_wagon"]
  n1["stranger<br/>불탄 마차의 재 속에 엘프 하나가 쪼그려…<br/>⚑isern_met<br/>⚑isern_at_wagon"]
  n2["ask<br/>「천문원 계산서요. 이 마차가 나르던 것…"]
  n3["calc<br/>이세른이 종이를 받아 들고 읽습니다. 아…"]
  n4(["join<br/>「정확히는, 우연은 아니에요.」 이세른이…<br/>⚑isern_recruited<br/>＋동료"])
  class n4 fin
  n5(["join_cold<br/>이세른이 새 장을 폅니다. 맨 위에 당신…<br/>⚑isern_recruited<br/>＋동료"])
  class n5 fin
  n6(["leave<br/>「네.」 이세른은 벌써 다음 장을 넘기고…"])
  class n6 fin
  n0 -->|"🔒1. 이 계산서도 거기서 나온 거예요?"| n3
  n0 -->|"2. 내가 하나 보태 줄까요? 뭘 찾는…"| n2
  n0 -->|"3. (자리를 뜬다)"| n6
  n1 -->|"🔒1. 이 계산서도 거기서 나온 거예요?"| n3
  n1 -->|"2. 뭘 찾는데요?"| n2
  n1 -->|"3. (자리를 뜬다)"| n6
  n2 -->|"1. 찾아볼게요."| n6
  n3 -->|"🔒1. 같은 방향이네요. 우연히."| n4
  n3 -->|"🔒2. 표석에서 지어낸 말, 미안했어요.…"| n5
  n3 -->|"🔒3. 같이 가요. 못 믿겠으면 내 말은…"| n5
  n3 -->|"4. 혼자 가세요."| n6
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_isern_wagon.json:10` · 화자 이세른 몰라스

> 재 속에 쪼그려 앉은 이세른이 손가락에 침을 묻혀 탄 종이를 넘깁니다. 「세 줄은 다 못 봤지만, 돌은 어디 안 가니까요. 종이는 타고요. 순서를 정하는 건 제가 잘해요.」

조건부 대사 — [마음이 상함(호감 0 미만): isern]일 때 위 글 대신:

> 재 속에 쪼그려 앉은 이세른이 당신을 알아보고도 인사를 고르지 못합니다. 「…안녕하세요. 정확히는, 그 말로 충분한지 모르겠네요.」

도착 효과: 깃발 켬: [`isern_at_wagon`](../10_World_State_and_Flags/flags_ghij.md#isern_at_wagon)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이 계산서도 거기서 나온 거예요? | `wreck_calc_found` | → [calc](#node-calc) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `11` |
| 2 | 내가 하나 보태 줄까요? 뭘 찾는데요? | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `12` |
| 3 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight) · 엔진 실행 | `13` |

### node stranger

`data/dialogues/recruit_isern_wagon.json:15` · 화자 이세른 몰라스

> 불탄 마차의 재 속에 엘프 하나가 쪼그려 앉아 있습니다. 당신 그림자가 종이 위에 떨어지자 손만 휘휘 젓습니다. 「그림자 좀 치워 줄래요? 글자가 안 보여서요.」 그 손등에 [gold]잿빛 반원[/gold]이 있습니다.

도착 효과: 깃발 켬: [`isern_met`](../10_World_State_and_Flags/flags_ghij.md#isern_met) / 깃발 켬: [`isern_at_wagon`](../10_World_State_and_Flags/flags_ghij.md#isern_at_wagon)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이 계산서도 거기서 나온 거예요? | `wreck_calc_found` | → [calc](#node-calc) | 구현 완료 — 엔진 실행 | `16` |
| 2 | 뭘 찾는데요? | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `17` |
| 3 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `18` |

### node ask

`data/dialogues/recruit_isern_wagon.json:20` · 화자 이세른 몰라스

> 「천문원 계산서요. 이 마차가 나르던 것 중에 한 장이 [b]궤짝[/b]에 있다는데, 궤짝은 잠겼고 저는 자물쇠를 글로만 배웠어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 찾아볼게요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `21` |

### node calc

`data/dialogues/recruit_isern_wagon.json:23` · 화자 이세른 몰라스

> 이세른이 종이를 받아 들고 읽습니다. 아니, 읽는 것보다 눈이 먼저 갑니다. 「…맞아요. 이거예요.」 서명 위에 엄지가 얹혀 있어서 글자가 보이지 않습니다. 「이 계산이 가리키는 데로 가야겠어요. 혼자 갈 거리는 아니네요. …물어보는 거예요, 지금.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같은 방향이네요. 우연히. | 꺼짐([마음이 상함(호감 0 미만): isern]) | → [join](#node-join) | 구현 완료 — 엔진 실행 | `24` |
| 2 | 표석에서 지어낸 말, 미안했어요. 같이 가요. | [마음이 상함(호감 0 미만): isern] 그리고 `isern_lied` | → [join_cold](#node-join_cold) | 구현 완료 — 엔진 실행 | `25` |
| 3 | 같이 가요. 못 믿겠으면 내 말은 다 받아 적어요. | [마음이 상함(호감 0 미만): isern] 그리고 꺼짐(`isern_lied`) | → [join_cold](#node-join_cold) | 구현 완료 — 엔진 실행 | `26` |
| 4 | 혼자 가세요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `27` |

### node join

`data/dialogues/recruit_isern_wagon.json:29` · 화자 이세른 몰라스 · **대화 끝**

> 「정확히는, 우연은 아니에요.」 이세른이 재를 털고 일어납니다. 소매가 까맣습니다. 「그래도 그렇게 말해 줘서 고마워요.」

도착 효과: 깃발 켬: [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) / 동료 영입: 이세른 몰라스

### node join_cold

`data/dialogues/recruit_isern_wagon.json:30` · 화자 이세른 몰라스 · **대화 끝**

> 이세른이 새 장을 폅니다. 맨 위에 당신 이름을 적고 그 아래를 비워 둡니다. 「빈칸으로 시작할게요. 오늘부터요.」

도착 효과: 깃발 켬: [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) / 동료 관계(본 일의 표식): 정직(`honesty`) / 동료 영입: 이세른 몰라스

### node leave

`data/dialogues/recruit_isern_wagon.json:31` · 화자 이세른 몰라스 · **대화 끝**

> 「네.」 이세른은 벌써 다음 장을 넘기고 있습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [join](#node-join) | stranger「이 계산서도 거기서 나온 거예요?」 → calc「같은 방향이네요. 우연히.」 | 깃발 켬: [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited)<br>동료 영입: 이세른 몰라스 |
| [join_cold](#node-join_cold) | stranger「이 계산서도 거기서 나온 거예요?」 → calc「표석에서 지어낸 말, 미안했어요. 같이 가요.」 | 깃발 켬: [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited)<br>동료 관계(본 일의 표식): 정직(`honesty`)<br>동료 영입: 이세른 몰라스 |
| [leave](#node-leave) | stranger「(자리를 뜬다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`isern_at_wagon`](../10_World_State_and_Flags/flags_ghij.md#isern_at_wagon) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`isern_met`](../10_World_State_and_Flags/flags_ghij.md#isern_met) | 대화 [recruit_isern](../04_Dialogue_Database/recruit_isern.md) — 시작 노드 갈림(talk)<br>퀘스트 [떼어 간 석 줄](../05_Quest_Database/watch_inscription.md) — 퀘스트 시작 |
| [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[언덕길](../02_World_and_Maps/ember_road.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [떼어 간 석 줄](../05_Quest_Database/watch_inscription.md) — 퀘스트 단계 wagon (완료)<br>퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 시작<br>에필로그 `isern` — 에필로그 묶음 isern |

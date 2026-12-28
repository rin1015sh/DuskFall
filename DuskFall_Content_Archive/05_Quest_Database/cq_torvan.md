# 일곱째 관문 (cq_torvan)

> 토르방 하르크. 습격당한 행렬에서 혼자 버틴 사람이다. 제 이야기를 물으면 짧게 끊는다. 야영지에서 다시 물어보자.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Seventh Gate |
| 영어 설명 | Torvan Hark, the one who held out when the caravan fell. Ask about himself and he cuts it short. We should try again at camp. |
| 갈래 | 동료 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 관련 인물 | [토르방 하르크](../03_NPC_Database/torvan.md), [보르스 데일](../03_NPC_Database/bors.md) |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [호박 평원](../02_World_and_Maps/amber_fields.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 끝나는 단계 | `held`, `stayed`, `end_torvan_left` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:373` |

일지는 저장된 진행 번호가 아니라 깃발에서 그때그때 만들어진다. 그래서 단계에는 순서가 없고, 조건이 맞는 단계가 모두 적힌다. 완료 표시가 있는 단계가 하나라도 맞으면 끝난 일이 된다.

## 흐름도

초록은 완료, 빨강은 실패, 노랑은 켜는 곳이 없는 조건이다. 점선은 앞 단계의 깃발이 있어야 열리는 길이다.

```mermaid
flowchart TD
  classDef done fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef fail fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef bad fill:#fff2b8,stroke:#b08a00,stroke-dasharray:4 3,color:#111;
  classDef next fill:#e8def5,stroke:#6a4a9a,color:#111;
  Q(["퀘스트 시작<br/>일곱째 관문"])
  p1["토르방 하르크<br/>대화 recruit_torvan_march/join<br/>밀가루가 아니라는 거, 우리 둘은 알죠. 같…"]:::src
  p2["토르방 하르크<br/>대화 recruit_torvan_march/join_cold<br/>그거면 돼요."]:::src
  p3["토르방 하르크<br/>대화 torvan_graves/join<br/>그럴게요. 몇 번을 물어도요."]:::src
  p4["토르방 하르크<br/>대화 torvan_graves/join_honest<br/>대답 못 할 때도 있을 거예요. 그때는 그렇…"]:::src
  ms_torvan_recruited["그 밖의 시작 1곳"]:::src
  s_rine["토르방에게 딸이 있었다. 리네, 다섯 살. 15년 전 일곱째 …"]
  p5["토르방 하르크<br/>대화 camp_torvan_act1/rine<br/>그 나무 말, 누구 거예요?"]:::src
  s_order["15년 전 토르방은 명령대로 관문을 닫았다. 딸이 그 안에 있…"]
  p6["보르스 데일<br/>대화 torvan_bors/order<br/>그날 명령, 누가 내렸어요?"]:::src
  s_killed["토르방이 보르스를 베었다. 오래 칼을 닦았다."]
  p7["보르스 데일<br/>대화 torvan_bors/killed<br/>저 입으로 문을 닫으라고 했어요. 갚아 줘요…"]:::src
  s_bors_dead["보르스가 죽었다. 토르방의 손이 아니라 우리 손에. 토르방은 …"]
  p8["호박 평원의 보르스 데일( bors )<br/> bors  죽음"]:::src
  p9["바르탄 영지의 보르스 데일( bors )<br/> bors  죽음"]:::src
  n_torvan_captain_killed{{"torvan_captain_killed 꺼져 있음"}}
  s_spared["토르방이 보르스를 살려 두었다."]
  p10["보르스 데일<br/>대화 torvan_bors/spared<br/>명령은 위에서 왔어요. 이 사람도 도구였을 …<br/>판정 설득(매력) DC 12 성공"]:::src
  p11["보르스 데일<br/>대화 torvan_bors/spared_cold<br/>명령은 위에서 왔어요. 이 사람도 도구였을 …<br/>판정 설득(매력) DC 12 실패"]:::src
  s_given["보르스는 저녁의 집으로 간다. 관문 마을이 있는 그 안으로."]
  p12["보르스 데일<br/>대화 torvan_bors/given<br/>저녁의 집에 가겠다는 사람이에요. 그냥 보내…"]:::src
  s_left["토르방이 떠났다. '두 번은 안 한다.' 그 말만 남겼다."]
  p13["토르방 하르크<br/>대화 camp_torvan_act1/gone<br/>경계 안에 당신 딸이 있어요. 혼자 가서 어…<br/>판정 설득(매력) DC 20 실패"]:::src
  p14["토르방 하르크<br/>대화 camp_torvan_act2/leave_seized<br/>짐을 쌌네요. 저녁의 집 때문이에요?"]:::src
  s_woken["리네가 깨어났다. 처음 보는 서른일곱 살 남자를 무서워한다."]
  p15["토르방 하르크<br/>대화 torvan_rine/woken<br/>(뒤따라 뛴다)"]:::src
  p16["토르방 하르크<br/>대화 torvan_rine_alone/woken<br/>(숨을 죽인다)"]:::src
  s_knows["리네가 나무 말을 알아봤다. 토르방의 소매를 놓지 않는다."]
  p17["토르방 하르크<br/>대화 torvan_rine/rine_knows<br/>리네, 이 아저씨가 네 아빠야.<br/>판정 설득(매력) DC 15 성공"]:::src
  s_accepts["리네는 토르방을 아저씨라고 부른다. 토르방은 그거면 됐다고 한…"]
  p18["토르방 하르크<br/>대화 camp_torvan_act2/woken2<br/>괜찮은 사람은 칼을 멈추지 않아요.<br/>판정 통찰(지혜) DC 12 성공"]:::src
  s_waiting["토르방은 리네를 깨우지 않았다. 끝까지 기다리겠다고 했다."]
  p19["토르방 하르크<br/>대화 torvan_rine/left<br/>지금은 두고, 해가 질 때까지 기다려요."]:::src
  s_horse["다리 네 개. 나무 말을 다 깎았다."]
  p20["토르방 하르크<br/>대화 torvan_gate/held<br/>문은 맡길게요. 가요, 토르방."]:::src
  p21["토르방 하르크<br/>대화 torvan_gate/held_sorry<br/>문 앞에는 다른 사람도 설 수 있어요. 아이…<br/>판정 설득(매력) DC 18 실패"]:::src
  s_held(["완료<br/>토르방은 열린 관문 앞에 섰다. 이번엔 문을 닫지 않았다."]):::done
  s_stayed(["완료<br/>토르방은 문이 아니라 아이 곁에 있기로 했다."]):::done
  p22["토르방 하르크<br/>대화 torvan_gate/stayed<br/>문 앞에는 다른 사람도 설 수 있어요. 아이…<br/>판정 설득(매력) DC 18 성공"]:::src
  p23["토르방 하르크<br/>대화 torvan_gate/stayed_party<br/>리네 곁에 있으려면 해를 잡는 손부터 막아야…<br/>판정 설득(매력) DC 16 성공"]:::src
  s_end_torvan_left(["완료<br/>토르방은 피난민을 넘긴 밤에 떠났다."]):::done
  z1["이어지는 퀘스트<br/>새벽 조각"]:::next
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p15
  Q -.-> p17
  Q -.-> p19
  Q -.-> p20
  Q -.-> p21
  Q -.-> p22
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p9
  ms_torvan_recruited --> Q
  n_torvan_captain_killed --> s_bors_dead
  p1 --> Q
  p10 --> s_spared
  p11 --> s_spared
  p12 --> s_given
  p13 --> s_end_torvan_left
  p13 --> s_left
  p14 --> s_end_torvan_left
  p14 --> s_left
  p15 --> s_woken
  p16 --> s_woken
  p17 --> s_knows
  p18 --> s_accepts
  p19 --> s_waiting
  p2 --> Q
  p20 --> s_held
  p20 --> s_horse
  p21 --> s_held
  p21 --> s_horse
  p22 --> s_stayed
  p23 --> s_stayed
  p3 --> Q
  p4 --> Q
  p5 --> s_rine
  p6 --> s_order
  p7 --> s_killed
  p8 --> s_bors_dead
  p9 --> s_bors_dead
  s_left -. "torvan_left" .-> p16
  s_spared -. "torvan_captain_spared" .-> p8
  s_waiting -. "torvan_daughter_left" .-> p23
  s_woken -. "torvan_daughter_woken" .-> p14
  s_woken -. "torvan_daughter_woken" .-> p18
  s_woken ==> z1
```

## 시작 조건

**`torvan_recruited`**

- 대화 [recruit_torvan_march/join](../04_Dialogue_Database/recruit_torvan_march.md#node-join) 「밀가루가 아니라는 거, 우리 둘은 알죠. 같이 알아봐요.」 (조건 꺼짐([마음이 상함(호감 0 미만): torvan])) · `data/dialogues/recruit_torvan_march.json:37`
- 대화 [recruit_torvan_march/join_cold](../04_Dialogue_Database/recruit_torvan_march.md#node-join_cold) 「그거면 돼요.」 (조건 [마음이 상함(호감 0 미만): torvan]) · `data/dialogues/recruit_torvan_march.json:38`
- 대화 [torvan_graves/join](../04_Dialogue_Database/torvan_graves.md#node-join) 「그럴게요. 몇 번을 물어도요.」 (조건 `torvan_graves_done` 그리고 [마음이 기욺(호감 +2 이상): torvan]) · `data/dialogues/torvan_graves.json:34`
- 대화 [torvan_graves/join_honest](../04_Dialogue_Database/torvan_graves.md#node-join_honest) 「대답 못 할 때도 있을 거예요. 그때는 그렇다고 말할게요.」 (조건 `torvan_graves_done` 그리고 [마음이 기욺(호감 +2 이상): torvan]) · `data/dialogues/torvan_graves.json:35`
- 대화 [torvan_graves/forced](../04_Dialogue_Database/torvan_graves.md#node-forced) 「일어나. 죽은 놈들은 어디 안 가. 네 칼이 필요해.」 (조건 꺼짐(`torvan_pushed`); 위협(매력) DC 14 성공) · `data/dialogues/torvan_graves.json:48`

## 단계와 풀이 길

### rine

일지 글: 토르방에게 딸이 있었다. 리네, 다섯 살. 15년 전 일곱째 관문 마을에서 저녁에 갇혔다. 깎다 만 나무 말은 그 애 생일 선물이었다.

영어: Torvan had a daughter. Rine, five years old. Fifteen years ago the evening caught her in the Seventh Gate village. The half-carved horse was to be her birthday present.

조건: 깃발 `torvan_told_rine`

- 대화 [camp_torvan_act1/rine](../04_Dialogue_Database/camp_torvan_act1.md#node-rine) 「그 나무 말, 누구 거예요?」 (조건 `torvan_horse_returned`) → [`torvan_told_rine`](../10_World_State_and_Flags/flags_stuv.md#torvan_told_rine) · `data/dialogues/camp_torvan_act1.json:11`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### order

일지 글: 15년 전 토르방은 명령대로 관문을 닫았다. 딸이 그 안에 있었다. 옛 대장 보르스 말로는 명령서의 서명이 마로크 엘스, 지금의 재망토 단장이다.

영어: Fifteen years ago Torvan shut the gate, as ordered, with his daughter inside. His old captain, Bors, says the order was signed by Marok Els, who now commands the Ashcloaks.

조건: 깃발 `knows_marok_order`

- 대화 [torvan_bors/order](../04_Dialogue_Database/torvan_bors.md#node-order) 「그날 명령, 누가 내렸어요?」 (조건 [동행: torvan]) → [`knows_marok_order`](../10_World_State_and_Flags/flags_klmn.md#knows_marok_order) · `data/dialogues/torvan_bors.json:86`
- 시뮬레이션에서 켜짐: alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### killed

일지 글: 토르방이 보르스를 베었다. 오래 칼을 닦았다.

영어: Torvan cut Bors down. He cleaned his blade for a long time.

조건: 깃발 `torvan_captain_killed`

- 대화 [torvan_bors/killed](../04_Dialogue_Database/torvan_bors.md#node-killed) 「저 입으로 문을 닫으라고 했어요. 갚아 줘요, 토르방.」 (조건 [동행: torvan]) → [`torvan_captain_killed`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_killed) · `data/dialogues/torvan_bors.json:193`

### bors_dead

일지 글: 보르스가 죽었다. 토르방의 손이 아니라 우리 손에. 토르방은 시체의 망토를 여며 주고 아무 말도 하지 않았다.

영어: Bors is dead, by our hand and not Torvan's. Torvan closed the cloak over the body and said nothing.

조건: (깃발 `dead_bors` 그리고 아님 깃발 `torvan_captain_killed`)

- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) (조건 `act1_refugees_saved` 그리고 `torvan_captain_spared`; `bors` 죽음) → [`dead_bors`](../10_World_State_and_Flags/flags_def.md#dead_bors) · `data/maps/amber_fields.json:874`
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) (조건 꺼짐(`torvan_captain_killed`); `bors` 죽음) → [`dead_bors`](../10_World_State_and_Flags/flags_def.md#dead_bors) · `data/maps/vartan_march.json:136`
- `torvan_captain_killed`이(가) 꺼져 있어야 한다

### spared

일지 글: 토르방이 보르스를 살려 두었다.

영어: Torvan let Bors live.

조건: 깃발 `torvan_captain_spared`

- 대화 [torvan_bors/spared](../04_Dialogue_Database/torvan_bors.md#node-spared) 「명령은 위에서 왔어요. 이 사람도 도구였을 뿐이에요.」 (조건 [동행: torvan]; 설득(매력) DC 12 성공) → [`torvan_captain_spared`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_spared) · `data/dialogues/torvan_bors.json:207`
- 대화 [torvan_bors/spared_cold](../04_Dialogue_Database/torvan_bors.md#node-spared_cold) 「명령은 위에서 왔어요. 이 사람도 도구였을 뿐이에요.」 (조건 [동행: torvan]; 설득(매력) DC 12 실패) → [`torvan_captain_spared`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_spared) · `data/dialogues/torvan_bors.json:225`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +100(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### given

일지 글: 보르스는 저녁의 집으로 간다. 관문 마을이 있는 그 안으로.

영어: Bors goes to the House of Evening. Into the place where the gate village lies.

조건: 깃발 `torvan_captain_given`

- 대화 [torvan_bors/given](../04_Dialogue_Database/torvan_bors.md#node-given) 「저녁의 집에 가겠다는 사람이에요. 그냥 보내 줘요.」 (조건 [동행: torvan]) → [`torvan_captain_given`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_given) · `data/dialogues/torvan_bors.json:239`

### left

일지 글: 토르방이 떠났다. '두 번은 안 한다.' 그 말만 남겼다.

영어: Torvan left. 'Not twice,' was all he said.

조건: 깃발 `torvan_left`

- 대화 [camp_torvan_act1/gone](../04_Dialogue_Database/camp_torvan_act1.md#node-gone) 「경계 안에 당신 딸이 있어요. 혼자 가서 어떻게 찾을 건데요?」 (조건 `act1_refugees_given`; 설득(매력) DC 20 실패) → [`torvan_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_left) · `data/dialogues/camp_torvan_act1.json:19`
- 대화 [camp_torvan_act2/leave_seized](../04_Dialogue_Database/camp_torvan_act2.md#node-leave_seized) 「짐을 쌌네요. 저녁의 집 때문이에요?」 (조건 `house_seized` 그리고 `torvan_daughter_woken`) → [`torvan_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_left) · `data/dialogues/camp_torvan_act2.json:16`
- 시뮬레이션에서 켜짐: leave

### woken

일지 글: 리네가 깨어났다. 처음 보는 서른일곱 살 남자를 무서워한다.

영어: Rine woke. She's afraid of the thirty-seven-year-old stranger.

조건: 깃발 `torvan_daughter_woken`

- 대화 [torvan_rine/woken](../04_Dialogue_Database/torvan_rine.md#node-woken) 「(뒤따라 뛴다)」 → [`torvan_daughter_woken`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_woken) · `data/dialogues/torvan_rine.json:137`
- 대화 [torvan_rine_alone/woken](../04_Dialogue_Database/torvan_rine_alone.md#node-woken) 「(숨을 죽인다)」 (조건 `has_dawn_shard`) → [`torvan_daughter_woken`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_woken) · `data/dialogues/torvan_rine_alone.json:95`
- 시뮬레이션에서 켜짐: fight, king, leave, seat, talk, x_erase, x_rite

### knows

일지 글: 리네가 나무 말을 알아봤다. 토르방의 소매를 놓지 않는다.

영어: Rine recognised the wooden horse. She won't let go of Torvan's sleeve.

조건: 깃발 `rine_knows_father`

- 대화 [torvan_rine/rine_knows](../04_Dialogue_Database/torvan_rine.md#node-rine_knows) 「리네, 이 아저씨가 네 아빠야.」 (설득(매력) DC 15 성공) → [`rine_knows_father`](../10_World_State_and_Flags/flags_opqr.md#rine_knows_father) · `data/dialogues/torvan_rine.json:174`
- 시뮬레이션에서 켜짐: fight, king, seat, talk, x_erase, x_rite

### accepts

일지 글: 리네는 토르방을 아저씨라고 부른다. 토르방은 그거면 됐다고 한다. 살아만 있으면.

영어: Rine calls Torvan 'mister'. He says that will do. As long as she's alive.

조건: 깃발 `torvan_accepts_rine`

- 대화 [camp_torvan_act2/woken2](../04_Dialogue_Database/camp_torvan_act2.md#node-woken2) 「괜찮은 사람은 칼을 멈추지 않아요.」 (조건 `torvan_daughter_woken`; 통찰(지혜) DC 12 성공) → [`torvan_accepts_rine`](../10_World_State_and_Flags/flags_stuv.md#torvan_accepts_rine) · `data/dialogues/camp_torvan_act2.json:12`
- 시뮬레이션에서 켜짐: fight, king, seat, talk, x_erase, x_rite

### waiting

일지 글: 토르방은 리네를 깨우지 않았다. 끝까지 기다리겠다고 했다.

영어: Torvan didn't wake Rine. He said he'll wait until the end.

조건: 깃발 `torvan_daughter_left`

- 대화 [torvan_rine/left](../04_Dialogue_Database/torvan_rine.md#node-left) 「지금은 두고, 해가 질 때까지 기다려요.」 → [`torvan_daughter_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_left) · `data/dialogues/torvan_rine.json:204`

### horse

일지 글: 다리 네 개. 나무 말을 다 깎았다.

영어: Four legs. The wooden horse is finished.

조건: 깃발 `torvan_held_gate`

- 대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) 「문은 맡길게요. 가요, 토르방.」 → [`torvan_held_gate`](../10_World_State_and_Flags/flags_stuv.md#torvan_held_gate) · `data/dialogues/torvan_gate.json:121`
- 대화 [torvan_gate/held_sorry](../04_Dialogue_Database/torvan_gate.md#node-held_sorry) 「문 앞에는 다른 사람도 설 수 있어요. 아이 곁에는 당신뿐이에요.」 (조건 꺼짐(`torvan_trusts_party`); 설득(매력) DC 18 실패) → [`torvan_held_gate`](../10_World_State_and_Flags/flags_stuv.md#torvan_held_gate) · `data/dialogues/torvan_gate.json:139`

### held — 완료

일지 글: 토르방은 열린 관문 앞에 섰다. 이번엔 문을 닫지 않았다.

영어: Torvan stood before the open gate. This time he didn't shut it.

조건: 깃발 `torvan_held_gate`

- 대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) 「문은 맡길게요. 가요, 토르방.」 → [`torvan_held_gate`](../10_World_State_and_Flags/flags_stuv.md#torvan_held_gate) · `data/dialogues/torvan_gate.json:121`
- 대화 [torvan_gate/held_sorry](../04_Dialogue_Database/torvan_gate.md#node-held_sorry) 「문 앞에는 다른 사람도 설 수 있어요. 아이 곁에는 당신뿐이에요.」 (조건 꺼짐(`torvan_trusts_party`); 설득(매력) DC 18 실패) → [`torvan_held_gate`](../10_World_State_and_Flags/flags_stuv.md#torvan_held_gate) · `data/dialogues/torvan_gate.json:139`

### stayed — 완료

일지 글: 토르방은 문이 아니라 아이 곁에 있기로 했다.

영어: Torvan chose to stand by his child, not the gate.

조건: 깃발 `torvan_stayed_with_rine`

- 대화 [torvan_gate/stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) 「문 앞에는 다른 사람도 설 수 있어요. 아이 곁에는 당신뿐이에요.」 (조건 꺼짐(`torvan_trusts_party`); 설득(매력) DC 18 성공) → [`torvan_stayed_with_rine`](../10_World_State_and_Flags/flags_stuv.md#torvan_stayed_with_rine) · `data/dialogues/torvan_gate.json:157`
- 대화 [torvan_gate/stayed_party](../04_Dialogue_Database/torvan_gate.md#node-stayed_party) 「리네 곁에 있으려면 해를 잡는 손부터 막아야죠. 같이 올라가요.」 (조건 `torvan_daughter_left` 그리고 꺼짐(`torvan_daughter_woken`); 설득(매력) DC 16 성공) → [`torvan_stayed_with_rine`](../10_World_State_and_Flags/flags_stuv.md#torvan_stayed_with_rine) · `data/dialogues/torvan_gate.json:171`
- 시뮬레이션에서 켜짐: alt, black, fight, king, seat, side, side_fight, talk, x_erase, x_rite, x_walk

### end_torvan_left — 완료

일지 글: 토르방은 피난민을 넘긴 밤에 떠났다.

영어: Torvan left the night the refugees were handed over.

조건: 깃발 `torvan_left`

- 대화 [camp_torvan_act1/gone](../04_Dialogue_Database/camp_torvan_act1.md#node-gone) 「경계 안에 당신 딸이 있어요. 혼자 가서 어떻게 찾을 건데요?」 (조건 `act1_refugees_given`; 설득(매력) DC 20 실패) → [`torvan_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_left) · `data/dialogues/camp_torvan_act1.json:19`
- 대화 [camp_torvan_act2/leave_seized](../04_Dialogue_Database/camp_torvan_act2.md#node-leave_seized) 「짐을 쌌네요. 저녁의 집 때문이에요?」 (조건 `house_seized` 그리고 `torvan_daughter_woken`) → [`torvan_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_left) · `data/dialogues/camp_torvan_act2.json:16`
- 시뮬레이션에서 켜짐: leave

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) | `torvan_told_rine` |
| [`torvan_captain_killed`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_killed) | `knows_marok_order`, `torvan_captain_given`, `torvan_captain_spared` |
| [`torvan_daughter_woken`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_woken) | `rine_knows_father`, `torvan_daughter_left` |
| [`torvan_held_gate`](../10_World_State_and_Flags/flags_stuv.md#torvan_held_gate) | `torvan_stayed_with_rine` |
| [`torvan_stayed_with_rine`](../10_World_State_and_Flags/flags_stuv.md#torvan_stayed_with_rine) | `torvan_held_gate` |

## 결과가 바꾸는 것

**`knows_marok_order`** (단계 order)

- 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)

**`torvan_captain_killed`** (단계 killed)

- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) — 인물·적 등장 조건(꺼져 있어야 함)

**`dead_bors`** (단계 bors_dead)

- 이름의 책 `bors` — 이름의 책에 적힘

**`torvan_captain_killed`** (단계 bors_dead)

- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) — 인물·적 등장 조건(꺼져 있어야 함)

**`torvan_captain_spared`** (단계 spared)

- 대화 [torvan_bors](../04_Dialogue_Database/torvan_bors.md) — 시작 노드 갈림(settled)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) — 인물·적 등장 조건

**`torvan_captain_given`** (단계 given)

- 대화 [torvan_bors](../04_Dialogue_Database/torvan_bors.md) — 시작 노드 갈림(settled)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `bors` — 굳은 사람·장면 인물 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 굳은 보르스 `bors_frozen` — 살펴보기 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 빈 술병 `empty_bottles` — 살펴보기 조건(꺼져 있어야 함)

**`torvan_left`** (단계 left)

- [숲속 캠프](../02_World_and_Maps/camp.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건
- 에필로그 `torvan/torvan_1` — 에필로그 장면
- 에필로그 `torvan/torvan_2` — 에필로그 장면
- 에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함)

**`torvan_daughter_woken`** (단계 woken)

- 대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 긴 휴식 장면 조건
- 대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 캠프 대화 조건
- 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 7 — 선택지 조건
- 대화 [garden_vesperon/greet](../04_Dialogue_Database/garden_vesperon.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [garden_vesperon/ask](../04_Dialogue_Database/garden_vesperon.md#node-ask) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) — 시작 노드 갈림(greet_empty)
- 대화 [torvan_gate/greet](../04_Dialogue_Database/torvan_gate.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) — 조건부 대사(꺼져 있어야 함)
- 대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) — 조건부 대사
- 대화 [torvan_gate/stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) — 조건부 대사(꺼져 있어야 함)
- 대화 [torvan_gate/stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) — 조건부 대사
- 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 1 — 선택지 조건
- [숲속 캠프](../02_World_and_Maps/camp.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine_awake` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 손을 뻗은 아이 `rine_frozen` — 살펴보기 조건(꺼져 있어야 함)
- 컷신 `seventh_rine`([일곱째 관문](../02_World_and_Maps/seventh_gate.md)) — 컷신 조건(꺼져 있어야 함)
- 퀘스트 [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) — 퀘스트 단계 used (완료)
- 사건 장부 `d_torvan_daughter_woken` — 사건 장부
- 동료끼리의 말 `banter_mister` — 동료끼리의 말

**`rine_knows_father`** (단계 knows)

- 대화 [rine_camp](../04_Dialogue_Database/rine_camp.md) — 시작 노드 갈림(greet_knows)

**`torvan_daughter_left`** (단계 waiting)

- 대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 긴 휴식 장면 조건
- 대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 캠프 대화 조건
- 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [torvan_gate/greet](../04_Dialogue_Database/torvan_gate.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) — 조건부 대사
- 대화 [torvan_gate/stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) — 조건부 대사
- 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 에필로그 `torvan/torvan_6` — 에필로그 장면
- 동료끼리의 말 `banter_still_reaching` — 동료끼리의 말

**`torvan_held_gate`** (단계 horse)

- 대화 [torvan_gate](../04_Dialogue_Database/torvan_gate.md) — 캠프 대화 조건(꺼져 있어야 함)
- 에필로그 `torvan/torvan_3` — 에필로그 장면
- 에필로그 `torvan/torvan_4` — 에필로그 장면
- 에필로그 `torvan/torvan_5` — 에필로그 장면
- 에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함)

**`torvan_held_gate`** (단계 held)

- 대화 [torvan_gate](../04_Dialogue_Database/torvan_gate.md) — 캠프 대화 조건(꺼져 있어야 함)
- 에필로그 `torvan/torvan_3` — 에필로그 장면
- 에필로그 `torvan/torvan_4` — 에필로그 장면
- 에필로그 `torvan/torvan_5` — 에필로그 장면
- 에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함)

**`torvan_stayed_with_rine`** (단계 stayed)

- 대화 [torvan_gate](../04_Dialogue_Database/torvan_gate.md) — 캠프 대화 조건(꺼져 있어야 함)
- 에필로그 `torvan/torvan_6` — 에필로그 장면
- 에필로그 `torvan/torvan_7` — 에필로그 장면

**`torvan_left`** (단계 end_torvan_left)

- [숲속 캠프](../02_World_and_Maps/camp.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건
- 에필로그 `torvan/torvan_1` — 에필로그 장면
- 에필로그 `torvan/torvan_2` — 에필로그 장면
- 에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함)

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) | `torvan_daughter_woken` — 퀘스트 단계 used (완료) |

# 부치지 못한 편지 (cq_isern)

> 이세른은 처음 본다는 왕국 글자를 막힘없이 읽는다. 밤이면 편지를 쓰고 부치지 않는다. 누구에게 쓰는지, 야영지에서 물어보자.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Unsent Letters |
| 영어 설명 | Isern says she's never seen the kingdom's script, and reads it without a pause. At night she writes letters and doesn't send them. We should ask at camp who they're for. |
| 갈래 | 동료 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [이세른 몰라스](../03_NPC_Database/isern.md) |
| 관련 인물 | [이세른 몰라스](../03_NPC_Database/isern.md), [마렌](../03_NPC_Database/maren.md), [베스페론](../03_NPC_Database/vesperon.md) |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [언덕길](../02_World_and_Maps/ember_road.md), [옛 천문관](../02_World_and_Maps/old_observatory.md), [해시계탑](../02_World_and_Maps/gnomon.md) |
| 끝나는 단계 | `reversed`, `heir`, `fled`, `end_isern_made_anchor`, `end_isern_left` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 fight, king, leave, seat, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:420` |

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
  Q(["퀘스트 시작<br/>부치지 못한 편지"])
  p1["이세른 몰라스<br/>대화 recruit_isern/whole<br/>세 줄이 다 모였어요. 이제 뭐라고 읽혀요?"]:::src
  p2["이세른 몰라스<br/>대화 recruit_isern_wagon/join<br/>같은 방향이네요. 우연히."]:::src
  p3["이세른 몰라스<br/>대화 recruit_isern_wagon/join_cold<br/>표석에서 지어낸 말, 미안했어요. 같이 가요…"]:::src
  s_maren["편지는 마렌에게 쓰는 것이다. 수도에 두고 온 류트 연주자. …"]
  p4["이세른 몰라스<br/>대화 camp_isern_act1/maren<br/>누구한테 쓰는 편지예요?"]:::src
  s_pressed["불탄 마차의 계산서는 이세른의 필체였다. 쓴 기억은 없다고 한…"]
  p5["이세른 몰라스<br/>대화 camp_isern_act1/pressed<br/>베스페론 이름이 나왔을 때 펜을 떨어뜨렸죠.…"]:::src
  s_spared["계산서 이야기는 넘어갔다. 이세른은 왜 고마운지도 모르겠다면서…"]
  p6["이세른 몰라스<br/>대화 camp_isern_act1/spared<br/>그럼 다른 I. M.이겠네요. 넘어가요."]:::src
  s_restored["이세른이 기억의 봉인을 풀었다. 베스페론의 수석 천문학자였다.…"]
  p7["이세른 몰라스<br/>대화 isern_letter/chose<br/>당신이 당신한테 쓴 편지예요. 당신이 정해요…<br/>판정 통찰(지혜) DC 15 성공"]:::src
  p8["이세른 몰라스<br/>대화 isern_letter/restored<br/>봉인을 깨요. 알아야 고칠 수 있어요."]:::src
  s_burned["이세른은 예전의 자신이 보낸 편지를 태웠다. 지금의 이세른으로…"]
  p9["이세른 몰라스<br/>대화 isern_letter/burned<br/>태워요. 지금의 당신으로 충분해요."]:::src
  s_chose["이세른이 봉인을 풀기로 했다. 마렌의 얼굴이 보고 싶어서라고 …"]
  s_isern_left["이세른이 떠났다. 어느 편에 설지는 그때 가서 정하겠다고 했다…"]
  p10["이세른 몰라스<br/>대화 camp_isern_act2/accuse<br/>당신도 공범이에요. 아침이 되면 모두에게 말…"]:::src
  s_maren_met["해시계탑 계산의 방에서 마렌을 만났다. 마렌이 이세른에게 말했…"]
  p11["마렌<br/>대화 isern_maren/greet"]:::src
  s_holds["이세른이 계산의 방에 남아 각도를 붙든다. 해가 어떻게 지느냐…"]
  p12["마렌<br/>대화 isern_maren/reversed<br/>계산을 뒤집어요, 이세른."]:::src
  s_maren_freed["마렌이 해시계탑을 내려갔다."]
  p13["마렌<br/>대화 isern_maren/fled<br/>계산은 두고, 마렌을 데리고 가요."]:::src
  s_reversed(["완료<br/>이세른이 계산을 뒤집었다."]):::done
  s_heir(["완료<br/>이세른이 왕의 후계자 자리를 받아들였다."]):::done
  p14["마렌<br/>대화 isern_maren/heir<br/>왕의 제안을 받아들여요."]:::src
  s_anchor["이세른이 닻의 빈자리에 섰다. 자기가 계산한 자리다."]
  p15["베스페론<br/>대화 spare_anchor/isern<br/> 이세른  이세른. 저 자리를 맡아 줘요."]:::src
  s_fled(["완료<br/>이세른은 마렌을 데리고 다시 도망쳤다."]):::done
  s_end_isern_made_anchor(["완료<br/>이세른은 자기가 계산한 일곱째 자리에 섰다."]):::done
  s_end_isern_left(["완료<br/>이세른은 우리 곁을 떠났다."]):::done
  z1["이어지는 퀘스트<br/>일곱 닻"]:::next
  Q -.-> p11
  Q -.-> p13
  Q -.-> p14
  Q -.-> p15
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  p1 --> Q
  p10 --> s_end_isern_left
  p10 --> s_isern_left
  p11 --> s_maren_met
  p12 --> s_holds
  p12 --> s_maren_freed
  p12 --> s_reversed
  p13 --> s_fled
  p13 --> s_maren_freed
  p14 --> s_heir
  p15 --> s_anchor
  p15 --> s_end_isern_made_anchor
  p2 --> Q
  p3 --> Q
  p4 --> s_maren
  p5 --> s_pressed
  p6 --> s_spared
  p7 --> s_chose
  p7 --> s_restored
  p8 --> s_restored
  p9 --> s_burned
  s_restored -. "isern_memory_restored" .-> p10
  s_restored -. "isern_memory_restored" .-> p12
  s_restored ==> z1
```

## 시작 조건

**`isern_recruited`**

- 대화 [recruit_isern/whole](../04_Dialogue_Database/recruit_isern.md#node-whole) 「세 줄이 다 모였어요. 이제 뭐라고 읽혀요?」 (조건 `isern_got_shrine` 그리고 `isern_got_farm` 그리고 `isern_got_bridge` 그리고 꺼짐([마음이 상함(호감 0 미만): isern])) · `data/dialogues/recruit_isern.json:82`
- 대화 [recruit_isern_wagon/join](../04_Dialogue_Database/recruit_isern_wagon.md#node-join) 「같은 방향이네요. 우연히.」 (조건 `wreck_calc_found` 그리고 꺼짐([마음이 상함(호감 0 미만): isern])) · `data/dialogues/recruit_isern_wagon.json:29`
- 대화 [recruit_isern_wagon/join_cold](../04_Dialogue_Database/recruit_isern_wagon.md#node-join_cold) 「표석에서 지어낸 말, 미안했어요. 같이 가요.」 (조건 `wreck_calc_found` 그리고 [마음이 상함(호감 0 미만): isern] 그리고 `isern_lied`) · `data/dialogues/recruit_isern_wagon.json:30`

## 단계와 풀이 길

### maren

일지 글: 편지는 마렌에게 쓰는 것이다. 수도에 두고 온 류트 연주자. 얼굴이 자꾸 흐려져서 쓴다고 한다.

영어: The letters are to Maren, a lute player Isern left behind in the capital. She writes because his face keeps blurring.

조건: 깃발 `isern_told_maren`

- 대화 [camp_isern_act1/maren](../04_Dialogue_Database/camp_isern_act1.md#node-maren) 「누구한테 쓰는 편지예요?」 → [`isern_told_maren`](../10_World_State_and_Flags/flags_ghij.md#isern_told_maren) · `data/dialogues/camp_isern_act1.json:14`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### pressed

일지 글: 불탄 마차의 계산서는 이세른의 필체였다. 쓴 기억은 없다고 한다. 손이 떨렸다.

영어: The calculation from the burned wagon is in Isern's hand. She says she doesn't remember writing it. Her fingers shook.

조건: 깃발 `isern_pressed`

- 대화 [camp_isern_act1/pressed](../04_Dialogue_Database/camp_isern_act1.md#node-pressed) 「베스페론 이름이 나왔을 때 펜을 떨어뜨렸죠. 그리고 이 필체, 당신 편지랑 같아요.」 (조건 `wreck_calc_found` 그리고 `isern_flinched`) → [`isern_pressed`](../10_World_State_and_Flags/flags_ghij.md#isern_pressed) · `data/dialogues/camp_isern_act1.json:12`
- 시뮬레이션에서 켜짐: alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### spared

일지 글: 계산서 이야기는 넘어갔다. 이세른은 왜 고마운지도 모르겠다면서 고맙다고 했다.

영어: We let the matter of the calculation go. Isern thanked us, and said she didn't know what for.

조건: 깃발 `isern_spared_doubt`

- 대화 [camp_isern_act1/spared](../04_Dialogue_Database/camp_isern_act1.md#node-spared) 「그럼 다른 I. M.이겠네요. 넘어가요.」 (조건 `wreck_calc_found`) → [`isern_spared_doubt`](../10_World_State_and_Flags/flags_ghij.md#isern_spared_doubt) · `data/dialogues/camp_isern_act1.json:13`
- 시뮬레이션에서 켜짐: alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### restored

일지 글: 이세른이 기억의 봉인을 풀었다. 베스페론의 수석 천문학자였다. 해를 묶은 계산이 이세른의 것이다.

영어: Isern broke the seal on her memory. She was Vesperon's chief astronomer. The calculation that bound the sun was hers.

조건: 깃발 `isern_memory_restored`

- 대화 [isern_letter/chose](../04_Dialogue_Database/isern_letter.md#node-chose) 「당신이 당신한테 쓴 편지예요. 당신이 정해요.」 (통찰(지혜) DC 15 성공) → [`isern_memory_restored`](../10_World_State_and_Flags/flags_ghij.md#isern_memory_restored) · `data/dialogues/isern_letter.json:91`
- 대화 [isern_letter/restored](../04_Dialogue_Database/isern_letter.md#node-restored) 「봉인을 깨요. 알아야 고칠 수 있어요.」 → [`isern_memory_restored`](../10_World_State_and_Flags/flags_ghij.md#isern_memory_restored) · `data/dialogues/isern_letter.json:109`
- 시뮬레이션에서 켜짐: fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### burned

일지 글: 이세른은 예전의 자신이 보낸 편지를 태웠다. 지금의 이세른으로 남기로 했다.

영어: Isern burned the letter from her old self. She chose to stay the Isern she is now.

조건: 깃발 `isern_letter_burned`

- 대화 [isern_letter/burned](../04_Dialogue_Database/isern_letter.md#node-burned) 「태워요. 지금의 당신으로 충분해요.」 → [`isern_letter_burned`](../10_World_State_and_Flags/flags_ghij.md#isern_letter_burned) · `data/dialogues/isern_letter.json:123`

### chose

일지 글: 이세른이 봉인을 풀기로 했다. 마렌의 얼굴이 보고 싶어서라고 한다. 그게 다라고.

영어: Isern chose to break the seal. She wants to see Maren's face, she says. That's all it is.

조건: 깃발 `isern_chose_himself`

- 대화 [isern_letter/chose](../04_Dialogue_Database/isern_letter.md#node-chose) 「당신이 당신한테 쓴 편지예요. 당신이 정해요.」 (통찰(지혜) DC 15 성공) → [`isern_chose_himself`](../10_World_State_and_Flags/flags_ghij.md#isern_chose_himself) · `data/dialogues/isern_letter.json:95`
- 시뮬레이션에서 켜짐: fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### isern_left

일지 글: 이세른이 떠났다. 어느 편에 설지는 그때 가서 정하겠다고 했다.

영어: Isern left. She'll decide which side she's on when the time comes, she said.

조건: 깃발 `isern_left`

- 대화 [camp_isern_act2/accuse](../04_Dialogue_Database/camp_isern_act2.md#node-accuse) 「당신도 공범이에요. 아침이 되면 모두에게 말하겠어요.」 (조건 `isern_memory_restored`) → [`isern_left`](../10_World_State_and_Flags/flags_ghij.md#isern_left) · `data/dialogues/camp_isern_act2.json:15`
- 시뮬레이션에서 켜짐: leave

### maren_met

일지 글: 해시계탑 계산의 방에서 마렌을 만났다. 마렌이 이세른에게 말했다. '순서가 틀렸어. 미안이 먼저지.'

영어: We met Maren in the calculation room in the Gnomon. 'Wrong order,' he told Isern. 'Sorry comes first.'

조건: 깃발 `maren_met`

- 대화 [isern_maren/greet](../04_Dialogue_Database/isern_maren.md#node-greet) → [`maren_met`](../10_World_State_and_Flags/flags_klmn.md#maren_met) · `data/dialogues/isern_maren.json:38`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### holds

일지 글: 이세른이 계산의 방에 남아 각도를 붙든다. 해가 어떻게 지느냐에 따라 걸어 내려오거나, 거기서 끝난다.

영어: Isern stays in the calculation room, holding the angle. Depending on how the sun sets, she'll walk down, or end there.

조건: 깃발 `isern_holds_angle`

- 대화 [isern_maren/reversed](../04_Dialogue_Database/isern_maren.md#node-reversed) 「계산을 뒤집어요, 이세른.」 (조건 [동행: isern] 그리고 `isern_memory_restored`) → [`isern_holds_angle`](../10_World_State_and_Flags/flags_ghij.md#isern_holds_angle) · `data/dialogues/isern_maren.json:181`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +1000(맵별 배율 적용)
- 시뮬레이션에서 켜짐: x_rite

### maren_freed

일지 글: 마렌이 해시계탑을 내려갔다.

영어: Maren left the Gnomon.

조건: 깃발 `maren_freed`

- 대화 [isern_maren/reversed](../04_Dialogue_Database/isern_maren.md#node-reversed) 「계산을 뒤집어요, 이세른.」 (조건 [동행: isern] 그리고 `isern_memory_restored`) → [`maren_freed`](../10_World_State_and_Flags/flags_klmn.md#maren_freed) · `data/dialogues/isern_maren.json:185`
- 대화 [isern_maren/fled](../04_Dialogue_Database/isern_maren.md#node-fled) 「계산은 두고, 마렌을 데리고 가요.」 (조건 [동행: isern]) → [`maren_freed`](../10_World_State_and_Flags/flags_klmn.md#maren_freed) · `data/dialogues/isern_maren.json:227`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +1000(맵별 배율 적용)
- 시뮬레이션에서 켜짐: leave, x_rite

### reversed — 완료

일지 글: 이세른이 계산을 뒤집었다.

영어: Isern reversed the calculation.

조건: 깃발 `isern_reversed_calc`

- 대화 [isern_maren/reversed](../04_Dialogue_Database/isern_maren.md#node-reversed) 「계산을 뒤집어요, 이세른.」 (조건 [동행: isern] 그리고 `isern_memory_restored`) → [`isern_reversed_calc`](../10_World_State_and_Flags/flags_ghij.md#isern_reversed_calc) · `data/dialogues/isern_maren.json:177`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +1000(맵별 배율 적용)
- 시뮬레이션에서 켜짐: x_rite

### heir — 완료

일지 글: 이세른이 왕의 후계자 자리를 받아들였다.

영어: Isern accepted the King's offer of succession.

조건: 깃발 `isern_took_heir`

- 대화 [isern_maren/heir](../04_Dialogue_Database/isern_maren.md#node-heir) 「왕의 제안을 받아들여요.」 (조건 [동행: isern]) → [`isern_took_heir`](../10_World_State_and_Flags/flags_ghij.md#isern_took_heir) · `data/dialogues/isern_maren.json:209`
- 시뮬레이션에서 켜짐: fight, king, seat, talk, x_erase, x_walk

### anchor

일지 글: 이세른이 닻의 빈자리에 섰다. 자기가 계산한 자리다.

영어: Isern stepped into the empty anchor's place. She had calculated it herself.

조건: 깃발 `isern_made_anchor`

- 대화 [spare_anchor/isern](../04_Dialogue_Database/spare_anchor.md#node-isern) 「[이세른] 이세른. 저 자리를 맡아 줘요.」 (조건 [동행: isern]) → [`isern_made_anchor`](../10_World_State_and_Flags/flags_ghij.md#isern_made_anchor) · `data/dialogues/spare_anchor.json:92`
- 시뮬레이션에서 켜짐: x_rite, x_walk

### fled — 완료

일지 글: 이세른은 마렌을 데리고 다시 도망쳤다.

영어: Isern fled again, taking Maren with her.

조건: 깃발 `isern_fled_with_maren`

- 대화 [isern_maren/fled](../04_Dialogue_Database/isern_maren.md#node-fled) 「계산은 두고, 마렌을 데리고 가요.」 (조건 [동행: isern]) → [`isern_fled_with_maren`](../10_World_State_and_Flags/flags_ghij.md#isern_fled_with_maren) · `data/dialogues/isern_maren.json:223`
- 시뮬레이션에서 켜짐: leave

### end_isern_made_anchor — 완료

일지 글: 이세른은 자기가 계산한 일곱째 자리에 섰다.

영어: Isern took the seventh point she had calculated.

조건: 깃발 `isern_made_anchor`

- 대화 [spare_anchor/isern](../04_Dialogue_Database/spare_anchor.md#node-isern) 「[이세른] 이세른. 저 자리를 맡아 줘요.」 (조건 [동행: isern]) → [`isern_made_anchor`](../10_World_State_and_Flags/flags_ghij.md#isern_made_anchor) · `data/dialogues/spare_anchor.json:92`
- 시뮬레이션에서 켜짐: x_rite, x_walk

### end_isern_left — 완료

일지 글: 이세른은 우리 곁을 떠났다.

영어: Isern has left us.

조건: 깃발 `isern_left`

- 대화 [camp_isern_act2/accuse](../04_Dialogue_Database/camp_isern_act2.md#node-accuse) 「당신도 공범이에요. 아침이 되면 모두에게 말하겠어요.」 (조건 `isern_memory_restored`) → [`isern_left`](../10_World_State_and_Flags/flags_ghij.md#isern_left) · `data/dialogues/camp_isern_act2.json:15`
- 시뮬레이션에서 켜짐: leave

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) | `isern_pressed`, `isern_spared_doubt`, `isern_told_maren` |
| [`act3_started`](../10_World_State_and_Flags/flags_abc.md#act3_started) | `isern_left` |
| [`anchors_given`](../10_World_State_and_Flags/flags_abc.md#anchors_given) | `isern_made_anchor` |
| [`anchors_left`](../10_World_State_and_Flags/flags_abc.md#anchors_left) | `isern_made_anchor` |
| [`isern_letter_burned`](../10_World_State_and_Flags/flags_ghij.md#isern_letter_burned) | `isern_chose_himself`, `isern_memory_restored` |
| [`isern_memory_restored`](../10_World_State_and_Flags/flags_ghij.md#isern_memory_restored) | `isern_chose_himself`, `isern_letter_burned` |

## 결과가 바꾸는 것

**`isern_pressed`** (단계 pressed)

- 대화 [isern_letter](../04_Dialogue_Database/isern_letter.md) — 구역 진입 대화 조건

**`isern_memory_restored`** (단계 restored)

- 대화 [bond_isern_1/greet](../04_Dialogue_Database/bond_isern_1.md#node-greet) — 조건부 대사
- 대화 [bond_isern_1/ask](../04_Dialogue_Database/bond_isern_1.md#node-ask) — 조건부 대사
- 대화 [bond_isern_1/spark](../04_Dialogue_Database/bond_isern_1.md#node-spark) — 조건부 대사
- 대화 [bond_isern_1/pal](../04_Dialogue_Database/bond_isern_1.md#node-pal) — 조건부 대사
- 대화 [bond_isern_2/heart](../04_Dialogue_Database/bond_isern_2.md#node-heart) — 조건부 대사
- 대화 [bond_isern_2/yes](../04_Dialogue_Database/bond_isern_2.md#node-yes) — 조건부 대사
- 대화 [bond_isern_2/no](../04_Dialogue_Database/bond_isern_2.md#node-no) — 조건부 대사
- 대화 [bond_isern_2/taken](../04_Dialogue_Database/bond_isern_2.md#node-taken) — 조건부 대사
- 대화 [bond_isern_3](../04_Dialogue_Database/bond_isern_3.md) — 긴 휴식 장면 조건
- 대화 [bond_isern_3](../04_Dialogue_Database/bond_isern_3.md) — 캠프 대화 조건
- 대화 [bond_isern_3/greet](../04_Dialogue_Database/bond_isern_3.md#node-greet) — 조건부 대사
- 대화 [bond_isern_3/pal](../04_Dialogue_Database/bond_isern_3.md#node-pal) — 조건부 대사
- 대화 [bond_isern_3/love](../04_Dialogue_Database/bond_isern_3.md#node-love) — 조건부 대사
- 대화 [bond_isern_3/good](../04_Dialogue_Database/bond_isern_3.md#node-good) — 조건부 대사
- 대화 [bond_isern_3/over](../04_Dialogue_Database/bond_isern_3.md#node-over) — 조건부 대사
- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 7 — 선택지 조건
- 대화 [camp_isern_act2/greet](../04_Dialogue_Database/camp_isern_act2.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [camp_isern_act2/greet](../04_Dialogue_Database/camp_isern_act2.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [camp_isern_act2/student](../04_Dialogue_Database/camp_isern_act2.md#node-student) — 조건부 대사
- 대화 [camp_isern_act2/daily](../04_Dialogue_Database/camp_isern_act2.md#node-daily) — 조건부 대사
- 대화 [camp_isern_act3/maren](../04_Dialogue_Database/camp_isern_act3.md#node-maren) — 조건부 대사
- 대화 [camp_isern_act3/chalk](../04_Dialogue_Database/camp_isern_act3.md#node-chalk) — 조건부 대사
- 대화 [camp_last_night/isern](../04_Dialogue_Database/camp_last_night.md#node-isern) — 조건부 대사
- 대화 [camp_last_night/isern_1](../04_Dialogue_Database/camp_last_night.md#node-isern_1) — 조건부 대사
- 대화 [camp_last_night/isern_2](../04_Dialogue_Database/camp_last_night.md#node-isern_2) — 조건부 대사
- 대화 [camp_last_night/isern_3](../04_Dialogue_Database/camp_last_night.md#node-isern_3) — 조건부 대사
- 대화 [clash_leonic_isern](../04_Dialogue_Database/clash_leonic_isern.md) — 캠프 대화 조건
- 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(isern)(꺼져 있어야 함)
- 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(isern)
- 대화 [isern_letter](../04_Dialogue_Database/isern_letter.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [isern_maren/isern](../04_Dialogue_Database/isern_maren.md#node-isern) 선택지 1 — 선택지 조건
- 대화 [isern_maren/reversed](../04_Dialogue_Database/isern_maren.md#node-reversed) — 조건부 대사(꺼져 있어야 함)
- 대화 [isern_maren/heir](../04_Dialogue_Database/isern_maren.md#node-heir) — 조건부 대사(꺼져 있어야 함)
- 대화 [osrel](../04_Dialogue_Database/osrel.md) — 구역 진입 대화 조건
- 대화 [spare_anchor/isern](../04_Dialogue_Database/spare_anchor.md#node-isern) — 조건부 대사(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `obs_board_a` — 장치 사용 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `obs_board_b` — 장치 사용 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `obs_board_c` — 장치 사용 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `obs_board_d` — 장치 사용 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `obs_board_e` — 장치 사용 조건
- 그 밖에 6곳 — [`isern_memory_restored`](../10_World_State_and_Flags/flags_ghij.md#isern_memory_restored)

**`isern_letter_burned`** (단계 burned)

- 대화 [bond_isern_3](../04_Dialogue_Database/bond_isern_3.md) — 긴 휴식 장면 조건
- 대화 [bond_isern_3](../04_Dialogue_Database/bond_isern_3.md) — 캠프 대화 조건
- 대화 [camp_isern_act2/greet](../04_Dialogue_Database/camp_isern_act2.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [isern_letter](../04_Dialogue_Database/isern_letter.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [isern_maren/isern](../04_Dialogue_Database/isern_maren.md#node-isern) 선택지 2 — 선택지 조건

**`isern_left`** (단계 isern_left)

- 대화 [isern_maren/greet](../04_Dialogue_Database/isern_maren.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [isern_maren/greet](../04_Dialogue_Database/isern_maren.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함)

**`isern_holds_angle`** (단계 holds)

- 에필로그 `isern/isern_3` — 에필로그 장면
- 에필로그 `isern/isern_4` — 에필로그 장면
- 에필로그 `isern/isern_5` — 에필로그 장면
- 에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함)

**`maren_freed`** (단계 maren_freed)

- [해시계탑](../02_World_and_Maps/gnomon.md)의 [마렌](../03_NPC_Database/maren.md)(`maren`) — 인물·적 등장 조건(꺼져 있어야 함)

**`isern_reversed_calc`** (단계 reversed)

- 대화 [isern_maren](../04_Dialogue_Database/isern_maren.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 6 — 선택지 조건

**`isern_took_heir`** (단계 heir)

- 대화 [isern_maren](../04_Dialogue_Database/isern_maren.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [isern_maren](../04_Dialogue_Database/isern_maren.md) — 시작 노드 갈림(after_heir)
- 에필로그 `isern/isern_6` — 에필로그 장면
- 에필로그 `isern/isern_7` — 에필로그 장면
- 에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함)

**`isern_made_anchor`** (단계 anchor)

- 에필로그 `isern/isern_1` — 에필로그 장면
- 에필로그 `isern/isern_2` — 에필로그 장면
- 에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함)

**`isern_fled_with_maren`** (단계 fled)

- 대화 [isern_maren](../04_Dialogue_Database/isern_maren.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 에필로그 `isern/isern_8` — 에필로그 장면
- 에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함)

**`isern_made_anchor`** (단계 end_isern_made_anchor)

- 에필로그 `isern/isern_1` — 에필로그 장면
- 에필로그 `isern/isern_2` — 에필로그 장면
- 에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함)

**`isern_left`** (단계 end_isern_left)

- 대화 [isern_maren/greet](../04_Dialogue_Database/isern_maren.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [isern_maren/greet](../04_Dialogue_Database/isern_maren.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함)

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) | `isern_memory_restored` — 퀘스트 단계 maren<br>`isern_memory_restored` — 퀘스트 시작 |

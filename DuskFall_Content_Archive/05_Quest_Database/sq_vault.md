# 시간 금고 (sq_vault)

> 저울 회관 지하에 이 장터의 첫 모래로 만든 반지가 있다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Vault of Hours |
| 영어 설명 | Beneath the Scale Hall lies a ring made from the market's first sand. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [거간꾼 트릭](../03_NPC_Database/trick.md), [저울지기 벨로](../03_NPC_Database/vello.md) |
| 관련 인물 | [거간꾼 트릭](../03_NPC_Database/trick.md), [저울지기 벨로](../03_NPC_Database/vello.md), [조합장 살로메 바인](../03_NPC_Database/salome.md) |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 끝나는 단계 | `returned`, `kept`, `sold`, `gone` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/lent_market_quests.json:6` |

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
  Q(["퀘스트 시작<br/>시간 금고"])
  p1["거간꾼 트릭<br/>대화 lm_trick/offer 1번<br/>할게요."]:::src
  p2["거간꾼 트릭<br/>대화 lm_trick/filed 1번<br/>…금고 일, 할게요."]:::src
  p3["저울지기 벨로<br/>대화 lm_vello/up 1번<br/>뭘요? 저 아무것도 못 들었는데요."]:::src
  p4["하루장터 물체·장치  glass_black <br/>장치 작동(순서 2.0/3.0번째)"]:::src
  p5["하루장터 물체·장치  glass_red <br/>장치 작동(순서 3.0/3.0번째)"]:::src
  p6["하루장터 물체·장치  glass_white <br/>장치 작동(순서 1.0/3.0번째)"]:::src
  p7["하루장터 물체·장치  glass_black <br/>장치 작동 — 순서 틀림"]:::src
  p8["하루장터 물체·장치  glass_red <br/>장치 작동 — 순서 틀림"]:::src
  p9["하루장터 물체·장치  glass_white <br/>장치 작동 — 순서 틀림"]:::src
  p10["하루장터 물체·장치  first_hour_stand <br/>장치 작동"]:::src
  s_ways["금고로 가는 길은 셋. 창구의 말, 창고 지붕에서 문서고 창,…"]
  s_alarm["모래시계 차례를 틀렸다. 저울 골렘이 일어났다."]
  s_golem["저울 골렘을 쓰러뜨렸다."]
  p11["하루장터의 저울 골렘( vault_golem )<br/> vault_golem  죽음(death_f…"]:::src
  s_open["모래시계 셋을 차례대로 뒤집어 금고를 열었다."]
  s_ring["첫 시간 반지를 손에 넣었다."]
  s_returned(["완료<br/>반지를 트릭에게 건넸다. 골목 벽돌 뒤에 묻혔다."]):::done
  p12["거간꾼 트릭<br/>대화 lm_trick/given 1번<br/>(골목을 떠난다)"]:::src
  p13["거간꾼 트릭<br/>대화 lm_trick/gift 1번<br/>(받는다)<br/>판정 통찰(지혜) DC 13 성공"]:::src
  s_kept(["완료<br/>반지를 우리가 갖기로 했다."]):::done
  p14["거간꾼 트릭<br/>대화 lm_trick/backed 1번<br/>(골목을 떠난다)<br/>판정 위협(매력) DC 15 성공"]:::src
  p15["거간꾼 트릭<br/>대화 lm_trick/fight<br/>조합이 이 골목을 알면 곤란할 텐데. 칼 내…<br/>판정 위협(매력) DC 15 실패"]:::src
  s_sold(["완료<br/>조합 편에 섰다. 트릭은 장터에서 사라졌다."]):::done
  p16["조합장 살로메 바인<br/>대화 lm_salome/inform 1번<br/>(받는다)"]:::src
  p17["조합장 살로메 바인<br/>대화 lm_salome/giveback 1번<br/>(받는다)"]:::src
  s_gone(["완료<br/>반지를 찾던 이도, 지키던 이도 이제 없다."]):::done
  p18["대화 lm_rally_talk/peace 1번<br/>(보낸다)<br/>판정 설득(매력) DC 12 성공"]:::src
  p19["하루장터의 조합장 살로메 바인( salome_plaza )<br/> salome_plaza  죽음(death_…"]:::src
  p20["하루장터의 조합장 살로메 바인( salome_plaza )<br/> salome_plaza  물러남(HP 20…"]:::src
  p21["하루장터의 조합장 살로메 바인( salome_sift )<br/> salome_sift  죽음(death_f…"]:::src
  m_lm_market_freed["그 밖의 1곳"]:::src
  p22["하루장터의 거간꾼 트릭( trick )<br/> trick  죽음(death_flags)"]:::src
  z1["이어지는 퀘스트<br/>모래의 출처"]:::next
  Q -. "lm_alarm" .-> p11
  Q -. "lm_first_hour" .-> p17
  Q -. "lm_heist_known" .-> p16
  Q -.-> p12
  Q -.-> p13
  Q -.-> p14
  Q -.-> p15
  Q -.-> p18
  Q -.-> p19
  Q -.-> p20
  Q -.-> p21
  Q -.-> p22
  m_lm_market_freed --> s_gone
  p1 --> Q
  p1 --> s_ways
  p10 --> Q
  p10 --> s_gone
  p10 --> s_kept
  p10 --> s_ring
  p11 --> s_golem
  p12 --> s_returned
  p13 --> s_returned
  p14 --> s_kept
  p15 --> s_kept
  p16 --> s_gone
  p16 --> s_sold
  p17 --> s_gone
  p17 --> s_sold
  p18 --> s_gone
  p19 --> s_gone
  p2 --> Q
  p2 --> s_ways
  p20 --> s_gone
  p21 --> s_gone
  p22 --> s_gone
  p3 --> Q
  p3 --> s_ways
  p4 --> Q
  p4 --> s_open
  p5 --> Q
  p5 --> s_open
  p6 --> Q
  p6 --> s_open
  p7 --> Q
  p7 --> s_alarm
  p8 --> Q
  p8 --> s_alarm
  p9 --> Q
  p9 --> s_alarm
  s_gone ==> z1
```

## 시작 조건

**`lm_heist_known`**

- 대화 [lm_trick/offer](../04_Dialogue_Database/lm_trick.md#node-offer) 선택지 1 「할게요.」 · `data/dialogues/lm_trick.json:12`
- 대화 [lm_trick/filed](../04_Dialogue_Database/lm_trick.md#node-filed) 선택지 1 「…금고 일, 할게요.」 · `data/dialogues/lm_trick.json:13`
- 대화 [lm_vello/up](../04_Dialogue_Database/lm_vello.md#node-up) 선택지 1 「뭘요? 저 아무것도 못 들었는데요.」 · `data/dialogues/lm_vello.json:10`

**`lm_vault_open`**

- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_black` (조건 꺼짐(`lm_vault_open`); 장치 작동(순서 2.0/3.0번째)) · `data/maps/lent_market.json:1523`
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_red` (조건 꺼짐(`lm_vault_open`); 장치 작동(순서 3.0/3.0번째)) · `data/maps/lent_market.json:1549`
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_white` (조건 꺼짐(`lm_vault_open`); 장치 작동(순서 1.0/3.0번째)) · `data/maps/lent_market.json:1575`

**`lm_alarm`**

- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_black` (조건 꺼짐(`lm_vault_open`); 장치 작동 — 순서 틀림) · `data/maps/lent_market.json:1523`
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_red` (조건 꺼짐(`lm_vault_open`); 장치 작동 — 순서 틀림) · `data/maps/lent_market.json:1549`
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_white` (조건 꺼짐(`lm_vault_open`); 장치 작동 — 순서 틀림) · `data/maps/lent_market.json:1575`

**`lm_first_hour`**

- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `first_hour_stand` (장치 작동) · `data/maps/lent_market.json:1612`

## 단계와 풀이 길

### ways

일지 글: 금고로 가는 길은 셋. 창구의 말, 창고 지붕에서 문서고 창, 야적장 밑의 기어오르는 구멍. 모래시계 차례는 위층 액자에 있다.

영어: Three ways to the vault: talk past the counter, take the warehouse roof to the archive window, or crawl up from under the yard. The order of the hourglasses is in a frame upstairs.

조건: 깃발 `lm_heist_known`

- 대화 [lm_trick/offer](../04_Dialogue_Database/lm_trick.md#node-offer) 선택지 1 「할게요.」 → [`lm_heist_known`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_known) · `data/dialogues/lm_trick.json:12`
- 대화 [lm_trick/filed](../04_Dialogue_Database/lm_trick.md#node-filed) 선택지 1 「…금고 일, 할게요.」 → [`lm_heist_known`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_known) · `data/dialogues/lm_trick.json:13`
- 대화 [lm_vello/up](../04_Dialogue_Database/lm_vello.md#node-up) 선택지 1 「뭘요? 저 아무것도 못 들었는데요.」 → [`lm_heist_known`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_known) · `data/dialogues/lm_vello.json:10`
- 시뮬레이션에서 켜짐: side, side_fight

### alarm

일지 글: 모래시계 차례를 틀렸다. 저울 골렘이 일어났다.

영어: We turned the hourglasses out of order. The scale golem is awake.

조건: 깃발 `lm_alarm`

- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_black` (조건 꺼짐(`lm_vault_open`); 장치 작동 — 순서 틀림) → [`lm_alarm`](../10_World_State_and_Flags/flags_klmn.md#lm_alarm) · `data/maps/lent_market.json:1523`
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_red` (조건 꺼짐(`lm_vault_open`); 장치 작동 — 순서 틀림) → [`lm_alarm`](../10_World_State_and_Flags/flags_klmn.md#lm_alarm) · `data/maps/lent_market.json:1549`
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_white` (조건 꺼짐(`lm_vault_open`); 장치 작동 — 순서 틀림) → [`lm_alarm`](../10_World_State_and_Flags/flags_klmn.md#lm_alarm) · `data/maps/lent_market.json:1575`
- 시뮬레이션에서 켜짐: side, side_fight

### golem

일지 글: 저울 골렘을 쓰러뜨렸다.

영어: We brought down the scale golem.

조건: 깃발 `lm_golem_down`

- [하루장터](../02_World_and_Maps/lent_market.md)의 저울 골렘(`vault_golem`) (조건 `lm_alarm` 그리고 꺼짐(`lm_golem_down`); `vault_golem` 죽음(death_flags)) → [`lm_golem_down`](../10_World_State_and_Flags/flags_klmn.md#lm_golem_down) · `data/maps/lent_market.json:249`
- 시뮬레이션에서 켜짐: side, side_fight

### open

일지 글: 모래시계 셋을 차례대로 뒤집어 금고를 열었다.

영어: We turned the three hourglasses in order, and the vault opened.

조건: 깃발 `lm_vault_open`

- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_black` (조건 꺼짐(`lm_vault_open`); 장치 작동(순서 2.0/3.0번째)) → [`lm_vault_open`](../10_World_State_and_Flags/flags_klmn.md#lm_vault_open) · `data/maps/lent_market.json:1523`
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_red` (조건 꺼짐(`lm_vault_open`); 장치 작동(순서 3.0/3.0번째)) → [`lm_vault_open`](../10_World_State_and_Flags/flags_klmn.md#lm_vault_open) · `data/maps/lent_market.json:1549`
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_white` (조건 꺼짐(`lm_vault_open`); 장치 작동(순서 1.0/3.0번째)) → [`lm_vault_open`](../10_World_State_and_Flags/flags_klmn.md#lm_vault_open) · `data/maps/lent_market.json:1575`

### ring

일지 글: 첫 시간 반지를 손에 넣었다.

영어: We have the First Hour.

조건: 깃발 `lm_first_hour`

- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `first_hour_stand` (장치 작동) → [`lm_first_hour`](../10_World_State_and_Flags/flags_klmn.md#lm_first_hour) · `data/maps/lent_market.json:1612`
- 시뮬레이션에서 켜짐: side, side_fight

### returned — 완료

일지 글: 반지를 트릭에게 건넸다. 골목 벽돌 뒤에 묻혔다.

영어: We gave the ring to Trick. It is buried behind a brick in the alley.

조건: 깃발 `lm_heist_returned`

- 대화 [lm_trick/given](../04_Dialogue_Database/lm_trick.md#node-given) 선택지 1 「(골목을 떠난다)」 → [`lm_heist_returned`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_returned) · `data/dialogues/lm_trick.json:18`
- 대화 [lm_trick/gift](../04_Dialogue_Database/lm_trick.md#node-gift) 선택지 1 「(받는다)」 (통찰(지혜) DC 13 성공) → [`lm_heist_returned`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_returned) · `data/dialogues/lm_trick.json:19`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +100(맵별 배율 적용); 경험치 +75(맵별 배율 적용); 금화 +400; 아이템 얻음: 가속 물약 ×3; 아이템 얻음: 최상급 치유 물약 ×2
- 시뮬레이션에서 켜짐: side, side_fight

### kept — 완료

일지 글: 반지를 우리가 갖기로 했다.

영어: We decided to keep the ring.

조건: (깃발 `lm_first_hour` 그리고 깃발 `lm_heist_kept`)

- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `first_hour_stand` (장치 작동) → [`lm_first_hour`](../10_World_State_and_Flags/flags_klmn.md#lm_first_hour) · `data/maps/lent_market.json:1612`
- 시뮬레이션에서 켜짐: side, side_fight
- 대화 [lm_trick/backed](../04_Dialogue_Database/lm_trick.md#node-backed) 선택지 1 「(골목을 떠난다)」 (위협(매력) DC 15 성공) → [`lm_heist_kept`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_kept) · `data/dialogues/lm_trick.json:21`
- 대화 [lm_trick/fight](../04_Dialogue_Database/lm_trick.md#node-fight) 「조합이 이 골목을 알면 곤란할 텐데. 칼 내려.」 (위협(매력) DC 15 실패) → [`lm_heist_kept`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_kept) · `data/dialogues/lm_trick.json:22`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +60(맵별 배율 적용)

### sold — 완료

일지 글: 조합 편에 섰다. 트릭은 장터에서 사라졌다.

영어: We sided with the Guild. Trick is gone from the market.

조건: 깃발 `lm_heist_sold`

- 대화 [lm_salome/inform](../04_Dialogue_Database/lm_salome.md#node-inform) 선택지 1 「(받는다)」 (조건 `lm_heist_known` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_kept`) 그리고 꺼짐(`lm_heist_sold`) 그리고 꺼짐(`lm_first_hour`)) → [`lm_heist_sold`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_sold) · `data/dialogues/lm_salome.json:51`
- 대화 [lm_salome/giveback](../04_Dialogue_Database/lm_salome.md#node-giveback) 선택지 1 「(받는다)」 (조건 `lm_first_hour` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_sold`)) → [`lm_heist_sold`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_sold) · `data/dialogues/lm_salome.json:54`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +40(맵별 배율 적용); 금화 +200; 금화 +250

### gone — 완료

일지 글: 반지를 찾던 이도, 지키던 이도 이제 없다.

영어: No one is left to want the ring or to guard it.

조건: (깃발 `lm_market_freed` 그리고 깃발 `lm_first_hour` 그리고 깃발 `lm_trick_gone`)

- 대화 [lm_rally_talk/peace](../04_Dialogue_Database/lm_rally_talk.md#node-peace) 선택지 1 「(보낸다)」 (조건 `lm_sift_seen` 그리고 `lm_loophole`; 설득(매력) DC 12 성공) → [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) · `data/dialogues/lm_rally_talk.json:15`
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_plaza`) (조건 `lm_uprising` 그리고 꺼짐(`lm_market_freed`); `salome_plaza` 죽음(death_flags)) → [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) · `data/maps/lent_market.json:285`
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_plaza`) (조건 `lm_uprising` 그리고 꺼짐(`lm_market_freed`); `salome_plaza` 물러남(HP 20%)) → [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) · `data/maps/lent_market.json:285`
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) (조건 `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); `salome_sift` 죽음(death_flags)) → [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) · `data/maps/lent_market.json:306`
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) (조건 `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); `salome_sift` 물러남(HP 20%)) → [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) · `data/maps/lent_market.json:306`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `first_hour_stand` (장치 작동) → [`lm_first_hour`](../10_World_State_and_Flags/flags_klmn.md#lm_first_hour) · `data/maps/lent_market.json:1612`
- 시뮬레이션에서 켜짐: side, side_fight
- 대화 [lm_salome/inform](../04_Dialogue_Database/lm_salome.md#node-inform) 선택지 1 「(받는다)」 (조건 `lm_heist_known` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_kept`) 그리고 꺼짐(`lm_heist_sold`) 그리고 꺼짐(`lm_first_hour`)) → [`lm_trick_gone`](../10_World_State_and_Flags/flags_klmn.md#lm_trick_gone) · `data/dialogues/lm_salome.json:51`
- 대화 [lm_salome/giveback](../04_Dialogue_Database/lm_salome.md#node-giveback) 선택지 1 「(받는다)」 (조건 `lm_first_hour` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_sold`)) → [`lm_trick_gone`](../10_World_State_and_Flags/flags_klmn.md#lm_trick_gone) · `data/dialogues/lm_salome.json:54`
- [하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)(`trick`) (조건 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`); `trick` 죽음(death_flags)) → [`lm_trick_gone`](../10_World_State_and_Flags/flags_klmn.md#lm_trick_gone) · `data/maps/lent_market.json:57`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +40(맵별 배율 적용); 금화 +200; 금화 +250

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`lm_heist_returned`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_returned) | `lm_heist_kept`, `lm_heist_sold`, `lm_trick_gone` |
| [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) | `lm_heist_sold` |
| [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | `lm_heist_sold` |
| [`lm_trick_gone`](../10_World_State_and_Flags/flags_klmn.md#lm_trick_gone) | `lm_heist_kept`, `lm_heist_returned` |
| [`lm_uprising`](../10_World_State_and_Flags/flags_klmn.md#lm_uprising) | `lm_heist_sold` |
| [`lm_vault_open`](../10_World_State_and_Flags/flags_klmn.md#lm_vault_open) | `lm_alarm` |

## 결과가 바꾸는 것

**`lm_heist_known`** (단계 ways)

- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 시작 노드 갈림(again)

**`lm_alarm`** (단계 alarm)

- [하루장터](../02_World_and_Maps/lent_market.md)의 저울 골렘(`vault_golem`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`vault_glass_0`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`vault_glass_1`) — 인물·적 등장 조건

**`lm_golem_down`** (단계 golem)

- [하루장터](../02_World_and_Maps/lent_market.md)의 저울 골렘(`vault_golem`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`vault_glass_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`vault_glass_1`) — 인물·적 등장 조건(꺼져 있어야 함)

**`lm_vault_open`** (단계 open)

- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_black` — 장치 사용 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_red` — 장치 사용 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_white` — 장치 사용 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md) 맵 변화 `lm_vault_open` — 맵 변화: unlock

**`lm_first_hour`** (단계 ring)

- 대화 [lm_ring_talk](../04_Dialogue_Database/lm_ring_talk.md) — 이어지는 장면 조건
- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 2 — 선택지 조건
- 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 시작 노드 갈림(ring)

**`lm_heist_returned`** (단계 returned)

- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 대화 뒤 한마디 조건(tis)
- 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 대화 뒤 한마디 조건(bruna)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)(`trick`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 사건 장부 `d_lm_heist_returned` — 사건 장부

**`lm_first_hour`** (단계 kept)

- 대화 [lm_ring_talk](../04_Dialogue_Database/lm_ring_talk.md) — 이어지는 장면 조건
- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 2 — 선택지 조건
- 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 시작 노드 갈림(ring)

**`lm_heist_kept`** (단계 kept)

- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 시작 노드 갈림(kept)
- 사건 장부 `d_lm_heist_kept` — 사건 장부

**`lm_heist_sold`** (단계 sold)

- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 시작 노드 갈림(ring)(꺼져 있어야 함)
- 사건 장부 `d_lm_heist_sold` — 사건 장부

**`lm_market_freed`** (단계 gone)

- 대화 [lm_after](../04_Dialogue_Database/lm_after.md) — 이어지는 장면 조건
- 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) — 시작 노드 갈림(gloves)
- 대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(void)
- 대화 [lm_folk_0](../04_Dialogue_Database/lm_folk_0.md) — 시작 노드 갈림(freed)
- 대화 [lm_folk_1](../04_Dialogue_Database/lm_folk_1.md) — 시작 노드 갈림(freed)
- 대화 [lm_folk_2](../04_Dialogue_Database/lm_folk_2.md) — 시작 노드 갈림(freed)
- 대화 [lm_folk_3](../04_Dialogue_Database/lm_folk_3.md) — 시작 노드 갈림(freed)
- 대화 [lm_orven/later](../04_Dialogue_Database/lm_orven.md#node-later) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_pim](../04_Dialogue_Database/lm_pim.md) — 시작 노드 갈림(freed)
- 대화 [lm_rally_talk](../04_Dialogue_Database/lm_rally_talk.md) — 이어지는 장면 조건(꺼져 있어야 함)
- 대화 [lm_riser](../04_Dialogue_Database/lm_riser.md) — 시작 노드 갈림(b)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [저울지기 벨로](../03_NPC_Database/vello.md)(`vello`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [조합장 살로메 바인](../03_NPC_Database/salome.md)(`salome`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [밀을 파는 사람](../03_NPC_Database/lent_market__folk_0.md)(`folk_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [하루를 사는 노인](../03_NPC_Database/lent_market__folk_1.md)(`folk_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [짐꾼](../03_NPC_Database/lent_market__folk_2.md)(`folk_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [줄 선 여행자](../03_NPC_Database/lent_market__folk_3.md)(`folk_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [조합 가게 점원](../03_NPC_Database/lent_market__stall_guild.md)(`stall_guild`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [빚꾼 장사꾼](../03_NPC_Database/lent_market__stall_folk.md)(`stall_folk`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래 재는 이](../03_NPC_Database/lent_market__hall_guard_1.md)(`hall_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_plaza`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래 재는 이(`rise_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래 재는 이(`sift_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 그 밖에 26곳 — [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed)

**`lm_first_hour`** (단계 gone)

- 대화 [lm_ring_talk](../04_Dialogue_Database/lm_ring_talk.md) — 이어지는 장면 조건
- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 2 — 선택지 조건
- 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 시작 노드 갈림(ring)

**`lm_trick_gone`** (단계 gone)

- [하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)(`trick`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_1`) — 인물·적 등장 조건(꺼져 있어야 함)

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [모래의 출처](../05_Quest_Database/sq_sand_source.md) | `lm_market_freed` — 퀘스트 단계 burned (완료)<br>`lm_market_freed` — 퀘스트 단계 exposed (완료) |

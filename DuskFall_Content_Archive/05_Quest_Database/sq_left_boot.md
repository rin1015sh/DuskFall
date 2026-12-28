# 왼짝 장화 (sq_left_boot)

> 맨발의 농부가 왼짝 장화를 찾는다. 까치가 물어 갔다고 한다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Left Boot |
| 영어 설명 | A barefoot farmer is looking for his left boot. He says a magpie took it. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [맨발의 농부](../03_NPC_Database/felik.md), [꼬마 고블린 모기](../03_NPC_Database/ashbrook_vale__midge.md) |
| 관련 인물 | [맨발의 농부](../03_NPC_Database/felik.md), [꼬마 고블린 모기](../03_NPC_Database/ashbrook_vale__midge.md), [까치](../03_NPC_Database/ashbrook_vale__magpie_mother.md) |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 끝나는 단계 | `buried`, `done` |
| 실패 단계 | `lost` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:562` |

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
  Q(["퀘스트 시작<br/>왼짝 장화"])
  p1["맨발의 농부<br/>대화 sq_felik/ask"]:::src
  p2["꼬마 고블린 모기<br/>대화 sq_midge/greet"]:::src
  s_ask["펠릭은 고블린 땅 서쪽 골짜기의 까치 둥지를 뒤져 보라고 한다…"]
  s_doubt["펠릭은 장화보다 뒤축에 더 마음을 쓴다."]
  p3["맨발의 농부<br/>대화 sq_felik/see<br/>(농부가 어디를 보며 말하는지 살핀다)<br/>판정 통찰(지혜) DC 12 성공"]:::src
  s_kid["고블린 아이 모기가 장화를 까치 새끼의 집으로 쓰고 있다."]
  s_nest["까치 새끼를 바위 꼭대기의 둥지에 돌려주었다."]
  p4["까치<br/>대화 sq_magpie/home<br/>(새끼를 빈자리에 내려놓는다)"]:::src
  s_got["왼짝 장화를 손에 넣었다. 뒤축에서 덜그럭 소리가 난다."]
  p5["꼬마 고블린 모기<br/>대화 sq_midge/trade<br/>새끼를 둥지에 올려 줬어."]:::src
  p6["꼬마 고블린 모기<br/>대화 sq_midge/ankle<br/>(발목부터 봐 준다)<br/>판정 의학(지혜) DC 10 성공"]:::src
  p7["꼬마 고블린 모기<br/>대화 sq_midge/hat<br/>집이 바뀌면 되지. 이 모자가 더 따뜻해.<br/>판정 설득(매력) DC 12 성공"]:::src
  p8["꼬마 고블린 모기<br/>대화 sq_midge/coin<br/>금화 다섯 닢이면 어때?<br/>판정 금화 5 지불"]:::src
  m_bt_got["그 밖의 2곳"]:::src
  s_truth["뒤축에는 펠릭이 불탄 농가의 죽은 안주인에게서 뺀 반지가 들어…"]
  p9["맨발의 농부<br/>대화 sq_felik/lie<br/>그 장화, 당신 거 맞아요?"]:::src
  p10["맨발의 농부<br/>대화 sq_felik/lie2<br/>어디서 난 거예요?"]:::src
  s_buried(["완료<br/>펠릭이 반지를 주인 곁에 묻어 주기로 했다."]):::done
  p11["맨발의 농부<br/>대화 sq_felik/names<br/>애들 이름이 뭐였어요?"]:::src
  p12["맨발의 농부<br/>대화 sq_felik/bury<br/>반지는 농가에 묻어 줘요. 장화는 가져가고."]:::src
  s_done(["완료<br/>장화 일은 끝났다."]):::done
  p13["맨발의 농부<br/>대화 sq_felik/back<br/>(장화를 돌려준다) 여기, 찾았어요."]:::src
  p14["맨발의 농부<br/>대화 sq_felik/pity<br/>이유는 안 물을게요. 잘 가요."]:::src
  m_bt_done["그 밖의 2곳"]:::src
  s_lost(["실패<br/>펠릭이 죽었다. 장화는 이제 임자가 없다."]):::fail
  p15["잿개울 골짜기의 맨발의 농부( felik )<br/> felik  죽음"]:::src
  Q -. "bt_kid" .-> p12
  Q -. "bt_kid" .-> p9
  Q -.-> p10
  Q -.-> p11
  Q -.-> p13
  Q -.-> p14
  Q -.-> p15
  Q -.-> p3
  Q -.-> p4
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  m_bt_done --> s_done
  m_bt_got --> s_got
  p1 --> Q
  p1 --> s_ask
  p10 --> s_truth
  p11 --> s_buried
  p11 --> s_done
  p12 --> s_buried
  p12 --> s_done
  p13 --> s_done
  p14 --> s_done
  p15 --> s_lost
  p2 --> Q
  p2 --> s_kid
  p3 --> s_doubt
  p4 --> s_nest
  p5 --> s_got
  p6 --> s_got
  p7 --> s_got
  p8 --> s_got
  p9 --> s_truth
  s_doubt -. "bt_doubt" .-> p12
  s_doubt -. "bt_doubt" .-> p9
  s_nest -. "bt_nest" .-> p5
```

## 시작 조건

**`bt_met`**

- 대화 [sq_felik/ask](../04_Dialogue_Database/sq_felik.md#node-ask) · `data/dialogues/sq_felik.json:10`

**`bt_kid`**

- 대화 [sq_midge/greet](../04_Dialogue_Database/sq_midge.md#node-greet) · `data/dialogues/sq_midge.json:10`

## 단계와 풀이 길

### ask

일지 글: 펠릭은 고블린 땅 서쪽 골짜기의 까치 둥지를 뒤져 보라고 한다.

영어: Felik says to try the magpie's nest in the gully west of the goblins' land.

조건: 깃발 `bt_met`

- 대화 [sq_felik/ask](../04_Dialogue_Database/sq_felik.md#node-ask) → [`bt_met`](../10_World_State_and_Flags/flags_abc.md#bt_met) · `data/dialogues/sq_felik.json:10`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### doubt

일지 글: 펠릭은 장화보다 뒤축에 더 마음을 쓴다.

영어: Felik seems to care more about the heel than about the boot.

조건: 깃발 `bt_doubt`

- 대화 [sq_felik/see](../04_Dialogue_Database/sq_felik.md#node-see) 「(농부가 어디를 보며 말하는지 살핀다)」 (통찰(지혜) DC 12 성공) → [`bt_doubt`](../10_World_State_and_Flags/flags_abc.md#bt_doubt) · `data/dialogues/sq_felik.json:12`

### kid

일지 글: 고블린 아이 모기가 장화를 까치 새끼의 집으로 쓰고 있다.

영어: Midge, a goblin child, is using the boot as a house for a magpie chick.

조건: 깃발 `bt_kid`

- 대화 [sq_midge/greet](../04_Dialogue_Database/sq_midge.md#node-greet) → [`bt_kid`](../10_World_State_and_Flags/flags_abc.md#bt_kid) · `data/dialogues/sq_midge.json:10`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### nest

일지 글: 까치 새끼를 바위 꼭대기의 둥지에 돌려주었다.

영어: Put the chick back in the nest on top of the rock.

조건: 깃발 `bt_nest`

- 대화 [sq_magpie/home](../04_Dialogue_Database/sq_magpie.md#node-home) 「(새끼를 빈자리에 내려놓는다)」 (조건 [소지품: magpie_chick]) → [`bt_nest`](../10_World_State_and_Flags/flags_abc.md#bt_nest) · `data/dialogues/sq_magpie.json:11`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +40(맵별 배율 적용); 금화 +1

### got

일지 글: 왼짝 장화를 손에 넣었다. 뒤축에서 덜그럭 소리가 난다.

영어: Got the left boot. The heel rattles.

조건: 깃발 `bt_got`

- 대화 [sq_midge/trade](../04_Dialogue_Database/sq_midge.md#node-trade) 「새끼를 둥지에 올려 줬어.」 (조건 `bt_nest`) → [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got) · `data/dialogues/sq_midge.json:15`
- 대화 [sq_midge/ankle](../04_Dialogue_Database/sq_midge.md#node-ankle) 「(발목부터 봐 준다)」 (의학(지혜) DC 10 성공) → [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got) · `data/dialogues/sq_midge.json:16`
- 대화 [sq_midge/hat](../04_Dialogue_Database/sq_midge.md#node-hat) 「집이 바뀌면 되지. 이 모자가 더 따뜻해.」 (설득(매력) DC 12 성공) → [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got) · `data/dialogues/sq_midge.json:18`
- 대화 [sq_midge/coin](../04_Dialogue_Database/sq_midge.md#node-coin) 「금화 다섯 닢이면 어때?」 (금화 5 지불) → [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got) · `data/dialogues/sq_midge.json:20`
- 대화 [sq_midge/food](../04_Dialogue_Database/sq_midge.md#node-food) 「(먹을 것을 내민다) 바꿀래?」 (조건 [소지품: dried_beef_sausage]) → [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got) · `data/dialogues/sq_midge.json:21`
- 대화 [sq_midge/scare](../04_Dialogue_Database/sq_midge.md#node-scare) 「(이를 드러내고 마주 으르렁거린다)」 (위협(매력) DC 10 성공) → [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got) · `data/dialogues/sq_midge.json:22`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +30(맵별 배율 적용); 경험치 +40(맵별 배율 적용); 경험치 +50(맵별 배율 적용); 아이템 얻음: 왼짝 장화 ×1
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### truth

일지 글: 뒤축에는 펠릭이 불탄 농가의 죽은 안주인에게서 뺀 반지가 들어 있었다.

영어: In the heel was a ring Felik took from the dead woman at the burned farm.

조건: 깃발 `bt_truth`

- 대화 [sq_felik/lie](../04_Dialogue_Database/sq_felik.md#node-lie) 「그 장화, 당신 거 맞아요?」 (조건 (`bt_doubt` 또는 `bt_kid`)) → [`bt_truth`](../10_World_State_and_Flags/flags_abc.md#bt_truth) · `data/dialogues/sq_felik.json:19`
- 대화 [sq_felik/lie2](../04_Dialogue_Database/sq_felik.md#node-lie2) 「어디서 난 거예요?」 (조건 [소지품: left_boot]) → [`bt_truth`](../10_World_State_and_Flags/flags_abc.md#bt_truth) · `data/dialogues/sq_felik.json:21`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### buried — 완료

일지 글: 펠릭이 반지를 주인 곁에 묻어 주기로 했다.

영어: Felik will bury the ring beside its owner.

조건: 깃발 `bt_buried`

- 대화 [sq_felik/names](../04_Dialogue_Database/sq_felik.md#node-names) 「애들 이름이 뭐였어요?」 (조건 [소지품: left_boot]) → [`bt_buried`](../10_World_State_and_Flags/flags_abc.md#bt_buried) · `data/dialogues/sq_felik.json:22`
- 대화 [sq_felik/bury](../04_Dialogue_Database/sq_felik.md#node-bury) 「반지는 농가에 묻어 줘요. 장화는 가져가고.」 (조건 (`bt_doubt` 또는 `bt_kid`) 그리고 [소지품: left_boot]) → [`bt_buried`](../10_World_State_and_Flags/flags_abc.md#bt_buried) · `data/dialogues/sq_felik.json:23`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +75(맵별 배율 적용)

### done — 완료

일지 글: 장화 일은 끝났다.

영어: The matter of the boot is settled.

조건: 깃발 `bt_done`

- 대화 [sq_felik/back](../04_Dialogue_Database/sq_felik.md#node-back) 「(장화를 돌려준다) 여기, 찾았어요.」 (조건 [소지품: left_boot]) → [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done) · `data/dialogues/sq_felik.json:18`
- 대화 [sq_felik/names](../04_Dialogue_Database/sq_felik.md#node-names) 「애들 이름이 뭐였어요?」 (조건 [소지품: left_boot]) → [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done) · `data/dialogues/sq_felik.json:22`
- 대화 [sq_felik/bury](../04_Dialogue_Database/sq_felik.md#node-bury) 「반지는 농가에 묻어 줘요. 장화는 가져가고.」 (조건 (`bt_doubt` 또는 `bt_kid`) 그리고 [소지품: left_boot]) → [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done) · `data/dialogues/sq_felik.json:23`
- 대화 [sq_felik/pity](../04_Dialogue_Database/sq_felik.md#node-pity) 「이유는 안 물을게요. 잘 가요.」 (조건 [소지품: left_boot]) → [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done) · `data/dialogues/sq_felik.json:24`
- 대화 [sq_felik/ring](../04_Dialogue_Database/sq_felik.md#node-ring) 「(반지를 받는다)」 (조건 [소지품: left_boot]) → [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done) · `data/dialogues/sq_felik.json:25`
- 대화 [sq_felik/mine](../04_Dialogue_Database/sq_felik.md#node-mine) 「장화는 내가 신기로 했어요.」 (조건 [소지품: left_boot]) → [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done) · `data/dialogues/sq_felik.json:26`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +40(맵별 배율 적용); 경험치 +50(맵별 배율 적용); 경험치 +75(맵별 배율 적용); 금화 +5; 아이템 얻음: 농가 안주인의 은반지 ×1
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### lost — 실패

일지 글: 펠릭이 죽었다. 장화는 이제 임자가 없다.

영어: Felik is dead. The boot has no owner now.

조건: 깃발 `dead_felik`

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [맨발의 농부](../03_NPC_Database/felik.md)(`felik`) (조건 꺼짐(`bt_done`); `felik` 죽음) → [`dead_felik`](../10_World_State_and_Flags/flags_def.md#dead_felik) · `data/maps/ashbrook_vale.json:586`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done) | `bt_buried`, `bt_doubt`, `bt_met`, `bt_truth`, `dead_felik` |

## 결과가 바꾸는 것

**`bt_met`** (단계 ask)

- 대화 [sq_felik](../04_Dialogue_Database/sq_felik.md) — 시작 노드 갈림(again)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [펠릭](../03_NPC_Database/lent_market__felik_market.md)(`felik_market`) — 인물·적 등장 조건

**`bt_doubt`** (단계 doubt)

- 대화 [sq_felik/again](../04_Dialogue_Database/sq_felik.md#node-again) 선택지 3 — 선택지 조건

**`bt_kid`** (단계 kid)

- 대화 [sq_felik/again](../04_Dialogue_Database/sq_felik.md#node-again) 선택지 3 — 선택지 조건
- 대화 [sq_midge](../04_Dialogue_Database/sq_midge.md) — 시작 노드 갈림(again)

**`bt_nest`** (단계 nest)

- 대화 [sq_magpie](../04_Dialogue_Database/sq_magpie.md) — 시작 노드 갈림(thanks)
- 대화 [sq_magpie/peck](../04_Dialogue_Database/sq_magpie.md#node-peck) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [sq_midge/again](../04_Dialogue_Database/sq_midge.md#node-again) 선택지 1 — 선택지 조건
- 대화 [sq_midge/again](../04_Dialogue_Database/sq_midge.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)

**`bt_got`** (단계 got)

- 대화 [sq_midge](../04_Dialogue_Database/sq_midge.md) — 시작 노드 갈림(done)

**`bt_buried`** (단계 buried)

- 대화 [sq_felik_market](../04_Dialogue_Database/sq_felik_market.md) — 시작 노드 갈림(buried)

**`bt_done`** (단계 done)

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [맨발의 농부](../03_NPC_Database/felik.md)(`felik`) — 인물·적 등장 조건(꺼져 있어야 함)

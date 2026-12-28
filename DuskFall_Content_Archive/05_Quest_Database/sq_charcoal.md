# 검은손의 겨울 (sq_charcoal)

> 언덕길 북쪽 숲에서 고블린 부대가 숯막 사람들에게 숯을 굽게 한다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Blackhand's Winter |
| 영어 설명 | In the wood north of the hill road, a goblin band is making the charcoal burners work for them. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [숯막 주인 마고](../03_NPC_Database/cw_mago.md), [마고의 남편 루드](../03_NPC_Database/rud.md), [가마 속의 아이 토비](../03_NPC_Database/charcoal_wood__tobi.md), [토비](../03_NPC_Database/charcoal_wood__tobi_home.md), [카락 검은손](../03_NPC_Database/cw_captain.md) |
| 관련 인물 | [숯막 주인 마고](../03_NPC_Database/cw_mago.md), [마고의 남편 루드](../03_NPC_Database/rud.md), [가마 속의 아이 토비](../03_NPC_Database/charcoal_wood__tobi.md), [토비](../03_NPC_Database/charcoal_wood__tobi_home.md), [카락 검은손](../03_NPC_Database/cw_captain.md), [바느질하는 고블린 니트](../03_NPC_Database/charcoal_wood__cw_goblin_sew.md) |
| 맵 | [언덕길](../02_World_and_Maps/ember_road.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 끝나는 단계 | `done_deal`, `done_drove`, `done_slain` |
| 실패 단계 | `lost` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/charcoal_wood_quests.json:5` |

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
  Q(["퀘스트 시작<br/>검은손의 겨울"])
  p1["언덕길 살펴보기 숯 부스러기가 떨어진 길  charcoal_t…"]:::src
  p2["숯막 주인 마고<br/>대화 cw_mago/greet"]:::src
  p3["마고의 남편 루드<br/>대화 cw_rud/greet"]:::src
  p4["가마 속의 아이 토비<br/>대화 cw_tobi/greet"]:::src
  p5["카락 검은손<br/>대화 cw_captain/truth<br/>썰매에서 장갑을 봤어. 마흔 켤레."]:::src
  p6["카락 검은손<br/>대화 cw_captain/deal<br/>팔 거야. 내가 가서 말할게.<br/>판정 설득(매력) DC 13 성공"]:::src
  p7["카락 검은손<br/>대화 cw_captain/drove<br/>짐 싸. 숯은 반만 가져가고.<br/>판정 위협(매력) DC 13 성공"]:::src
  p8["마고의 남편 루드<br/>대화 cw_rud/out<br/>(흙을 천으로 받치며 한 명씩 내보낸다)<br/>판정 은신(민첩) DC 13 성공"]:::src
  p9["숯굽는 숲의 카락 검은손( cw_captain )<br/> cw_captain  죽음"]:::src
  p10["얼어붙은 여울의 카락 검은손( karak_ford )<br/> karak_ford  죽음"]:::src
  s_sled["숯을 실은 썰매가 북쪽으로 갔다가 사람을 태우고 돌아왔다."]
  s_mago["마고의 남편과 아이들이 진영 밑 숯광에 갇혀 있다. 대장은 카…"]
  s_mittens["썰매에 고블린 아이의 벙어리장갑이 마흔 켤레 실려 있다."]
  p11["바느질하는 고블린 니트<br/>대화 cw_sewer/who<br/>누구 건데?"]:::src
  p12["숯굽는 숲 살펴보기 숯을 실은 썰매  sled_mittens "]:::src
  s_freed["숯광의 사람들을 도랑으로 빼냈다. 이제 카락에게는 인질이 없다…"]
  s_slain["카락 검은손이 쓰러졌다. 마고에게 알린다."]
  s_drove["카락이 숯을 반만 싣고 떠났다. 마고에게 알린다."]
  s_deal["카락이 값을 치르기로 했다. 갇힌 사람들은 풀려났다. 마고에게…"]
  s_done_deal(["완료<br/>고블린은 값을 치르고, 마고는 값을 받는다. 북쪽으로 숯이 간…"]):::done
  p13["숯막 주인 마고<br/>대화 cw_mago/end_slain<br/>다시는 못 오게 해 뒀어요."]:::src
  p14["숯막 주인 마고<br/>대화 cw_mago/end_deal<br/>값은 제대로 쳐 받으세요."]:::src
  s_done_drove(["완료<br/>부대는 숯을 반만 싣고 떠났다. 숯막은 다시 마고의 것이다."]):::done
  s_done_slain(["완료<br/>카락은 죽었고, 숯막은 다시 마고의 것이다."]):::done
  n_cw_deal{{"cw_deal 꺼져 있음"}}
  n_cw_drove{{"cw_drove 꺼져 있음"}}
  s_lost(["실패<br/>마고가 죽었다. 가마의 불이 꺼졌다."]):::fail
  p15["숯굽는 숲의 숯막 주인 마고( mago )<br/> mago  죽음"]:::src
  Q -. "cw_deal" .-> p10
  Q -. "cw_drove" .-> p10
  Q -. "cw_free" .-> p7
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p14
  Q -.-> p15
  n_cw_deal --> s_done_slain
  n_cw_drove --> s_done_slain
  p1 --> Q
  p1 --> s_sled
  p10 --> Q
  p10 --> s_done_slain
  p10 --> s_slain
  p11 --> s_mittens
  p12 --> s_mittens
  p13 --> s_done_deal
  p13 --> s_done_drove
  p13 --> s_done_slain
  p14 --> s_done_deal
  p14 --> s_done_drove
  p14 --> s_done_slain
  p15 --> s_lost
  p2 --> Q
  p2 --> s_mago
  p3 --> Q
  p4 --> Q
  p5 --> Q
  p5 --> s_mittens
  p6 --> Q
  p6 --> s_deal
  p6 --> s_done_deal
  p6 --> s_freed
  p7 --> Q
  p7 --> s_done_drove
  p7 --> s_drove
  p7 --> s_freed
  p8 --> Q
  p8 --> s_freed
  p9 --> Q
  p9 --> s_done_slain
  p9 --> s_slain
  s_mittens -. "cw_mittens" .-> p6
```

## 시작 조건

**대화 태그 `cw_sled_seen`**

- [언덕길](../02_World_and_Maps/ember_road.md) 살펴보기 숯 부스러기가 떨어진 길 `charcoal_track_sign` (살펴보기 성공) · `data/maps/ember_road.json:1014`

**`cw_met`**

- 대화 [cw_mago/greet](../04_Dialogue_Database/cw_mago.md#node-greet) · `data/dialogues/cw_mago.json:10`

**`cw_rud_met`**

- 대화 [cw_rud/greet](../04_Dialogue_Database/cw_rud.md#node-greet) · `data/dialogues/cw_rud.json:10`

**`cw_tobi_met`**

- 대화 [cw_tobi/greet](../04_Dialogue_Database/cw_tobi.md#node-greet) · `data/dialogues/cw_tobi.json:10`

**`cw_truth`**

- 대화 [cw_captain/truth](../04_Dialogue_Database/cw_captain.md#node-truth) 「썰매에서 장갑을 봤어. 마흔 켤레.」 (조건 `cw_mittens`) · `data/dialogues/cw_captain.json:13`

**`cw_deal`**

- 대화 [cw_captain/deal](../04_Dialogue_Database/cw_captain.md#node-deal) 「팔 거야. 내가 가서 말할게.」 (조건 `cw_mittens`; 설득(매력) DC 13 성공) · `data/dialogues/cw_captain.json:19`

**`cw_drove`**

- 대화 [cw_captain/drove](../04_Dialogue_Database/cw_captain.md#node-drove) 「짐 싸. 숯은 반만 가져가고.」 (조건 `cw_free`; 위협(매력) DC 13 성공) · `data/dialogues/cw_captain.json:20`

**`cw_free`**

- 대화 [cw_captain/deal](../04_Dialogue_Database/cw_captain.md#node-deal) 「팔 거야. 내가 가서 말할게.」 (조건 `cw_mittens`; 설득(매력) DC 13 성공) · `data/dialogues/cw_captain.json:19`
- 대화 [cw_captain/drove](../04_Dialogue_Database/cw_captain.md#node-drove) 「짐 싸. 숯은 반만 가져가고.」 (조건 `cw_free`; 위협(매력) DC 13 성공) · `data/dialogues/cw_captain.json:20`
- 대화 [cw_rud/out](../04_Dialogue_Database/cw_rud.md#node-out) 「(흙을 천으로 받치며 한 명씩 내보낸다)」 (은신(민첩) DC 13 성공) · `data/dialogues/cw_rud.json:16`

**`dead_cw_captain`**

- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`cw_captain`) (조건 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`); `cw_captain` 죽음) · `data/maps/charcoal_wood.json:123`
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) (조건 (`cw_deal` 또는 `cw_drove`) 그리고 꺼짐(`dead_cw_captain`); `karak_ford` 죽음) · `data/maps/frozen_ford.json:184`

## 단계와 풀이 길

### sled

일지 글: 숯을 실은 썰매가 북쪽으로 갔다가 사람을 태우고 돌아왔다.

영어: A sled went north loaded with charcoal and came back carrying people.

조건: 대화 태그 `cw_sled_seen`

- [언덕길](../02_World_and_Maps/ember_road.md) 살펴보기 숯 부스러기가 떨어진 길 `charcoal_track_sign` (살펴보기 성공) → [`cw_sled_seen`](../10_World_State_and_Flags/flags_abc.md#cw_sled_seen) · `data/maps/ember_road.json:1014`

### mago

일지 글: 마고의 남편과 아이들이 진영 밑 숯광에 갇혀 있다. 대장은 카락 검은손이다.

영어: Mago's husband and the children are locked in the coal cellar under the camp. The captain is Karak Blackhand.

조건: 깃발 `cw_met`

- 대화 [cw_mago/greet](../04_Dialogue_Database/cw_mago.md#node-greet) → [`cw_met`](../10_World_State_and_Flags/flags_abc.md#cw_met) · `data/dialogues/cw_mago.json:10`
- 시뮬레이션에서 켜짐: side, side_fight

### mittens

일지 글: 썰매에 고블린 아이의 벙어리장갑이 마흔 켤레 실려 있다.

영어: The sled holds forty pairs of mittens, sized for goblin children.

조건: 대화 태그 `cw_mittens`

- 대화 [cw_captain/truth](../04_Dialogue_Database/cw_captain.md#node-truth) 「썰매에서 장갑을 봤어. 마흔 켤레.」 (조건 `cw_mittens`) → [`cw_mittens`](../10_World_State_and_Flags/flags_abc.md#cw_mittens) · `data/dialogues/cw_captain.json:13`
- 대화 [cw_sewer/who](../04_Dialogue_Database/cw_sewer.md#node-who) 「누구 건데?」 → [`cw_mittens`](../10_World_State_and_Flags/flags_abc.md#cw_mittens) · `data/dialogues/cw_sewer.json:10`
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 살펴보기 숯을 실은 썰매 `sled_mittens` (살펴보기 성공) → [`cw_mittens`](../10_World_State_and_Flags/flags_abc.md#cw_mittens) · `data/maps/charcoal_wood.json:464`
- 시뮬레이션에서 켜짐: side, side_fight

### freed

일지 글: 숯광의 사람들을 도랑으로 빼냈다. 이제 카락에게는 인질이 없다.

영어: Got the captives out of the cellar through the ditch. Karak has no hostages now.

조건: 깃발 `cw_free`

- 대화 [cw_captain/deal](../04_Dialogue_Database/cw_captain.md#node-deal) 「팔 거야. 내가 가서 말할게.」 (조건 `cw_mittens`; 설득(매력) DC 13 성공) → [`cw_free`](../10_World_State_and_Flags/flags_abc.md#cw_free) · `data/dialogues/cw_captain.json:19`
- 대화 [cw_captain/drove](../04_Dialogue_Database/cw_captain.md#node-drove) 「짐 싸. 숯은 반만 가져가고.」 (조건 `cw_free`; 위협(매력) DC 13 성공) → [`cw_free`](../10_World_State_and_Flags/flags_abc.md#cw_free) · `data/dialogues/cw_captain.json:20`
- 대화 [cw_rud/out](../04_Dialogue_Database/cw_rud.md#node-out) 「(흙을 천으로 받치며 한 명씩 내보낸다)」 (은신(민첩) DC 13 성공) → [`cw_free`](../10_World_State_and_Flags/flags_abc.md#cw_free) · `data/dialogues/cw_rud.json:16`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +100(맵별 배율 적용); 경험치 +75(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side

### slain

일지 글: 카락 검은손이 쓰러졌다. 마고에게 알린다.

영어: Karak Blackhand is dead. Tell Mago.

조건: 깃발 `dead_cw_captain`

- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`cw_captain`) (조건 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`); `cw_captain` 죽음) → [`dead_cw_captain`](../10_World_State_and_Flags/flags_def.md#dead_cw_captain) · `data/maps/charcoal_wood.json:123`
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) (조건 (`cw_deal` 또는 `cw_drove`) 그리고 꺼짐(`dead_cw_captain`); `karak_ford` 죽음) → [`dead_cw_captain`](../10_World_State_and_Flags/flags_def.md#dead_cw_captain) · `data/maps/frozen_ford.json:184`
- 시뮬레이션에서 켜짐: side_fight

### drove

일지 글: 카락이 숯을 반만 싣고 떠났다. 마고에게 알린다.

영어: Karak left with half the charcoal. Tell Mago.

조건: 깃발 `cw_drove`

- 대화 [cw_captain/drove](../04_Dialogue_Database/cw_captain.md#node-drove) 「짐 싸. 숯은 반만 가져가고.」 (조건 `cw_free`; 위협(매력) DC 13 성공) → [`cw_drove`](../10_World_State_and_Flags/flags_abc.md#cw_drove) · `data/dialogues/cw_captain.json:20`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +100(맵별 배율 적용)

### deal

일지 글: 카락이 값을 치르기로 했다. 갇힌 사람들은 풀려났다. 마고에게 알린다.

영어: Karak agreed to pay. The captives are free. Tell Mago.

조건: 깃발 `cw_deal`

- 대화 [cw_captain/deal](../04_Dialogue_Database/cw_captain.md#node-deal) 「팔 거야. 내가 가서 말할게.」 (조건 `cw_mittens`; 설득(매력) DC 13 성공) → [`cw_deal`](../10_World_State_and_Flags/flags_abc.md#cw_deal) · `data/dialogues/cw_captain.json:19`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +100(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side

### done_deal — 완료

일지 글: 고블린은 값을 치르고, 마고는 값을 받는다. 북쪽으로 숯이 간다.

영어: The goblins pay, and Mago takes their silver. The charcoal goes north.

조건: (깃발 `cw_done` 그리고 깃발 `cw_deal`)

- 대화 [cw_mago/end_slain](../04_Dialogue_Database/cw_mago.md#node-end_slain) 「다시는 못 오게 해 뒀어요.」 → [`cw_done`](../10_World_State_and_Flags/flags_abc.md#cw_done) · `data/dialogues/cw_mago.json:24`
- 대화 [cw_mago/end_deal](../04_Dialogue_Database/cw_mago.md#node-end_deal) 「값은 제대로 쳐 받으세요.」 → [`cw_done`](../10_World_State_and_Flags/flags_abc.md#cw_done) · `data/dialogues/cw_mago.json:27`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +75(맵별 배율 적용); 금화 +45; 금화 +60; 아이템 얻음: 상급 치유 물약 ×1; 아이템 얻음: 상급 치유 물약 ×2
- 시뮬레이션에서 켜짐: side, side_fight
- 대화 [cw_captain/deal](../04_Dialogue_Database/cw_captain.md#node-deal) 「팔 거야. 내가 가서 말할게.」 (조건 `cw_mittens`; 설득(매력) DC 13 성공) → [`cw_deal`](../10_World_State_and_Flags/flags_abc.md#cw_deal) · `data/dialogues/cw_captain.json:19`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +100(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side

### done_drove — 완료

일지 글: 부대는 숯을 반만 싣고 떠났다. 숯막은 다시 마고의 것이다.

영어: The band left with half the charcoal. The kilns belong to Mago again.

조건: (깃발 `cw_done` 그리고 깃발 `cw_drove`)

- 대화 [cw_mago/end_slain](../04_Dialogue_Database/cw_mago.md#node-end_slain) 「다시는 못 오게 해 뒀어요.」 → [`cw_done`](../10_World_State_and_Flags/flags_abc.md#cw_done) · `data/dialogues/cw_mago.json:24`
- 대화 [cw_mago/end_deal](../04_Dialogue_Database/cw_mago.md#node-end_deal) 「값은 제대로 쳐 받으세요.」 → [`cw_done`](../10_World_State_and_Flags/flags_abc.md#cw_done) · `data/dialogues/cw_mago.json:27`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +75(맵별 배율 적용); 금화 +45; 금화 +60; 아이템 얻음: 상급 치유 물약 ×1; 아이템 얻음: 상급 치유 물약 ×2
- 시뮬레이션에서 켜짐: side, side_fight
- 대화 [cw_captain/drove](../04_Dialogue_Database/cw_captain.md#node-drove) 「짐 싸. 숯은 반만 가져가고.」 (조건 `cw_free`; 위협(매력) DC 13 성공) → [`cw_drove`](../10_World_State_and_Flags/flags_abc.md#cw_drove) · `data/dialogues/cw_captain.json:20`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +100(맵별 배율 적용)

### done_slain — 완료

일지 글: 카락은 죽었고, 숯막은 다시 마고의 것이다.

영어: Karak is dead, and the kilns belong to Mago again.

조건: (깃발 `cw_done` 그리고 깃발 `dead_cw_captain` 그리고 아님 깃발 `cw_deal` 그리고 아님 깃발 `cw_drove`)

- 대화 [cw_mago/end_slain](../04_Dialogue_Database/cw_mago.md#node-end_slain) 「다시는 못 오게 해 뒀어요.」 → [`cw_done`](../10_World_State_and_Flags/flags_abc.md#cw_done) · `data/dialogues/cw_mago.json:24`
- 대화 [cw_mago/end_deal](../04_Dialogue_Database/cw_mago.md#node-end_deal) 「값은 제대로 쳐 받으세요.」 → [`cw_done`](../10_World_State_and_Flags/flags_abc.md#cw_done) · `data/dialogues/cw_mago.json:27`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +75(맵별 배율 적용); 금화 +45; 금화 +60; 아이템 얻음: 상급 치유 물약 ×1; 아이템 얻음: 상급 치유 물약 ×2
- 시뮬레이션에서 켜짐: side, side_fight
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`cw_captain`) (조건 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`); `cw_captain` 죽음) → [`dead_cw_captain`](../10_World_State_and_Flags/flags_def.md#dead_cw_captain) · `data/maps/charcoal_wood.json:123`
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) (조건 (`cw_deal` 또는 `cw_drove`) 그리고 꺼짐(`dead_cw_captain`); `karak_ford` 죽음) → [`dead_cw_captain`](../10_World_State_and_Flags/flags_def.md#dead_cw_captain) · `data/maps/frozen_ford.json:184`
- 시뮬레이션에서 켜짐: side_fight
- `cw_deal`이(가) 꺼져 있어야 한다
- `cw_drove`이(가) 꺼져 있어야 한다

### lost — 실패

일지 글: 마고가 죽었다. 가마의 불이 꺼졌다.

영어: Mago is dead, and the kilns have gone out.

조건: 깃발 `dead_cw_mago`

- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯막 주인 마고](../03_NPC_Database/cw_mago.md)(`mago`) (조건 꺼짐(`dead_cw_mago`); `mago` 죽음) → [`dead_cw_mago`](../10_World_State_and_Flags/flags_def.md#dead_cw_mago) · `data/maps/charcoal_wood.json:30`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`cw_drove`](../10_World_State_and_Flags/flags_abc.md#cw_drove) | `cw_deal`, `cw_truth` |
| [`dead_cw_captain`](../10_World_State_and_Flags/flags_def.md#dead_cw_captain) | `cw_deal`, `cw_drove`, `cw_truth` |
| [`dead_cw_mago`](../10_World_State_and_Flags/flags_def.md#dead_cw_mago) | `cw_done`, `cw_met` |
| [`dead_rud`](../10_World_State_and_Flags/flags_def.md#dead_rud) | `cw_rud_met` |

## 결과가 바꾸는 것

**`cw_met`** (단계 mago)

- 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(again)

**`cw_mittens`** (단계 mittens)

- 대화 [cw_captain/greet](../04_Dialogue_Database/cw_captain.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [cw_gate/greet](../04_Dialogue_Database/cw_gate.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [cw_mago/slain](../04_Dialogue_Database/cw_mago.md#node-slain) 선택지 1 — 선택지 조건
- 대화 [ff_karak/deal](../04_Dialogue_Database/ff_karak.md#node-deal) 선택지 1 — 선택지 조건
- 대화 [ff_karak/drove](../04_Dialogue_Database/ff_karak.md#node-drove) 선택지 1 — 선택지 조건

**`cw_free`** (단계 freed)

- 대화 [cw_captain/greet](../04_Dialogue_Database/cw_captain.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [cw_captain/doubt](../04_Dialogue_Database/cw_captain.md#node-doubt) 선택지 2 — 선택지 조건
- 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(freed)
- 대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md)(`cw_jailer`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2` — 굳은 사람·장면 인물 등장 조건

**`dead_cw_captain`** (단계 slain)

- 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(slain)
- 대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)
- 대화 [cw_tobi/greet](../04_Dialogue_Database/cw_tobi.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [ff_mup/coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) 선택지 2 — 선택지 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`cw_captain`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2` — 굳은 사람·장면 인물 등장 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) — 인물·적 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/cw_cold` — 에필로그 장면

**`cw_drove`** (단계 drove)

- 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(drove)
- 대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)
- 대화 [cw_tobi/greet](../04_Dialogue_Database/cw_tobi.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [ff_karak](../04_Dialogue_Database/ff_karak.md) — 시작 노드 갈림(drove)
- 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 1 — 선택지 조건
- 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 1 — 선택지 조건
- 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 1 — 선택지 조건
- 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`cw_captain`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [문지기 우그](../03_NPC_Database/charcoal_wood__cw_gate.md)(`cw_gate`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯을 세는 병사](../03_NPC_Database/charcoal_wood__cw_guard_a.md)(`cw_guard_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [진영을 지키는 병사](../03_NPC_Database/charcoal_wood__cw_guard_b.md)(`cw_guard_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯마당 병사](../03_NPC_Database/charcoal_wood__cw_yard_guard.md)(`cw_yard_guard`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md)(`cw_jailer`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [바느질하는 고블린 니트](../03_NPC_Database/charcoal_wood__cw_goblin_sew.md)(`cw_goblin_sew`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 출입 제한 구역 `war_camp` — 출입 허락 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) — 인물·적 등장 조건

**`cw_deal`** (단계 deal)

- 대화 [cw_captain](../04_Dialogue_Database/cw_captain.md) — 시작 노드 갈림(after)
- 대화 [cw_gate](../04_Dialogue_Database/cw_gate.md) — 시작 노드 갈림(deal)
- 대화 [cw_guard](../04_Dialogue_Database/cw_guard.md) — 시작 노드 갈림(deal)
- 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(deal)
- 대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)
- 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 1 — 선택지 조건
- 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 1 — 선택지 조건
- 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 1 — 선택지 조건
- 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯마당 병사](../03_NPC_Database/charcoal_wood__cw_yard_guard.md)(`cw_yard_guard`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md)(`cw_jailer`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 출입 제한 구역 `war_camp` — 출입 허락 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) — 인물·적 등장 조건
- 에필로그 `byroads/cw_receipt` — 에필로그 장면

**`cw_done`** (단계 done_deal)

- 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(after)

**`cw_deal`** (단계 done_deal)

- 대화 [cw_captain](../04_Dialogue_Database/cw_captain.md) — 시작 노드 갈림(after)
- 대화 [cw_gate](../04_Dialogue_Database/cw_gate.md) — 시작 노드 갈림(deal)
- 대화 [cw_guard](../04_Dialogue_Database/cw_guard.md) — 시작 노드 갈림(deal)
- 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(deal)
- 대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)
- 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 1 — 선택지 조건
- 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 1 — 선택지 조건
- 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 1 — 선택지 조건
- 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯마당 병사](../03_NPC_Database/charcoal_wood__cw_yard_guard.md)(`cw_yard_guard`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md)(`cw_jailer`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 출입 제한 구역 `war_camp` — 출입 허락 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) — 인물·적 등장 조건
- 에필로그 `byroads/cw_receipt` — 에필로그 장면

**`cw_done`** (단계 done_drove)

- 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(after)

**`cw_drove`** (단계 done_drove)

- 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(drove)
- 대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)
- 대화 [cw_tobi/greet](../04_Dialogue_Database/cw_tobi.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [ff_karak](../04_Dialogue_Database/ff_karak.md) — 시작 노드 갈림(drove)
- 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 1 — 선택지 조건
- 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 1 — 선택지 조건
- 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 1 — 선택지 조건
- 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`cw_captain`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [문지기 우그](../03_NPC_Database/charcoal_wood__cw_gate.md)(`cw_gate`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯을 세는 병사](../03_NPC_Database/charcoal_wood__cw_guard_a.md)(`cw_guard_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [진영을 지키는 병사](../03_NPC_Database/charcoal_wood__cw_guard_b.md)(`cw_guard_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯마당 병사](../03_NPC_Database/charcoal_wood__cw_yard_guard.md)(`cw_yard_guard`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md)(`cw_jailer`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [바느질하는 고블린 니트](../03_NPC_Database/charcoal_wood__cw_goblin_sew.md)(`cw_goblin_sew`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 출입 제한 구역 `war_camp` — 출입 허락 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) — 인물·적 등장 조건

**`cw_done`** (단계 done_slain)

- 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(after)

**`dead_cw_captain`** (단계 done_slain)

- 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(slain)
- 대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)
- 대화 [cw_tobi/greet](../04_Dialogue_Database/cw_tobi.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [ff_mup/coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) 선택지 2 — 선택지 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`cw_captain`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2` — 굳은 사람·장면 인물 등장 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) — 인물·적 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/cw_cold` — 에필로그 장면

**`cw_deal`** (단계 done_slain)

- 대화 [cw_captain](../04_Dialogue_Database/cw_captain.md) — 시작 노드 갈림(after)
- 대화 [cw_gate](../04_Dialogue_Database/cw_gate.md) — 시작 노드 갈림(deal)
- 대화 [cw_guard](../04_Dialogue_Database/cw_guard.md) — 시작 노드 갈림(deal)
- 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(deal)
- 대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)
- 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 1 — 선택지 조건
- 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 1 — 선택지 조건
- 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 1 — 선택지 조건
- 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯마당 병사](../03_NPC_Database/charcoal_wood__cw_yard_guard.md)(`cw_yard_guard`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md)(`cw_jailer`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 출입 제한 구역 `war_camp` — 출입 허락 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) — 인물·적 등장 조건
- 에필로그 `byroads/cw_receipt` — 에필로그 장면

**`cw_drove`** (단계 done_slain)

- 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(drove)
- 대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)
- 대화 [cw_tobi/greet](../04_Dialogue_Database/cw_tobi.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [ff_karak](../04_Dialogue_Database/ff_karak.md) — 시작 노드 갈림(drove)
- 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 1 — 선택지 조건
- 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 1 — 선택지 조건
- 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 1 — 선택지 조건
- 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`cw_captain`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [문지기 우그](../03_NPC_Database/charcoal_wood__cw_gate.md)(`cw_gate`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯을 세는 병사](../03_NPC_Database/charcoal_wood__cw_guard_a.md)(`cw_guard_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [진영을 지키는 병사](../03_NPC_Database/charcoal_wood__cw_guard_b.md)(`cw_guard_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯마당 병사](../03_NPC_Database/charcoal_wood__cw_yard_guard.md)(`cw_yard_guard`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md)(`cw_jailer`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [바느질하는 고블린 니트](../03_NPC_Database/charcoal_wood__cw_goblin_sew.md)(`cw_goblin_sew`) — 인물·적 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2` — 굳은 사람·장면 인물 등장 조건
- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 출입 제한 구역 `war_camp` — 출입 허락 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) — 인물·적 등장 조건

**`dead_cw_mago`** (단계 lost)

- [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯막 주인 마고](../03_NPC_Database/cw_mago.md)(`mago`) — 인물·적 등장 조건(꺼져 있어야 함)

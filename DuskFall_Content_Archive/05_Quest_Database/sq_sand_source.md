# 모래의 출처 (sq_sand_source)

> 시간 모래는 어디서도 나지 않는다. 그런데 조합의 창고에서는 떨어지지 않는다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Where the Sand Comes From |
| 영어 설명 | Hour-sand is found nowhere, yet the Guild never runs out. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [체질꾼 베른](../03_NPC_Database/bern_sifter.md), [뱃사공 핌](../03_NPC_Database/pim.md), [조합장 살로메 바인](../03_NPC_Database/salome.md) |
| 관련 인물 | [체질꾼 베른](../03_NPC_Database/bern_sifter.md), [뱃사공 핌](../03_NPC_Database/pim.md), [조합장 살로메 바인](../03_NPC_Database/salome.md) |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 끝나는 단계 | `exposed`, `burned`, `share` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/lent_market_quests.json:7` |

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
  Q(["퀘스트 시작<br/>모래의 출처"])
  p1["하루장터 살펴보기 깨진 모래등  broken_lamp "]:::src
  p2["하루장터 살펴보기 체질하는 상  sift_tables "]:::src
  p3["하루장터 살펴보기 체질하는 상  sift_tables "]:::src
  p4["체질꾼 베른<br/>대화 lm_bern/told<br/>(손톱을 보인다) 이런 걸 옮기시죠."]:::src
  p5["뱃사공 핌<br/>대화 lm_pim/cart 1번<br/>잘 셌어."]:::src
  p6["하루장터 물체·장치  sift_furnace <br/>장치 작동"]:::src
  p7["하루장터 물체·장치  market_bell <br/>장치 작동"]:::src
  p8["조합장 살로메 바인<br/>대화 lm_salome/share 1번<br/>(인장을 목에 건다)"]:::src
  s_carts["야적장에 들어올 때 무겁던 수레가 나갈 때는 가볍다. 창고는 …"]
  s_nail["깨진 모래등 밑에서 손톱이 나왔다. 모래는 캔 것이 아니다."]
  s_bern["체질꾼 베른이 털어놓았다. 야적장 문을 열어 두었다."]
  s_seen["체질장을 보았다. 굳은 사람을 깎아 모래를 만든다. 장종을 쳐…"]
  s_witness["베른이 장마당에서 말하기로 했다. 장종을 치면 온다."]
  p9["체질꾼 베른<br/>대화 lm_bern/witness 1번<br/>고마워요.<br/>판정 설득(매력) DC 13 성공"]:::src
  s_crowd["장터 사람들이 모래를 내려놓았다."]
  p10["대화 lm_rally_talk/crowd<br/>체질장에 상이 열두 개 있어요. 셋은 비어 …<br/>판정 설득(매력) DC 12 성공"]:::src
  s_exposed(["완료<br/>조합이 물러났다. 남은 모래는 마흔 날 치. 빚꾼들이 스스로 …"]):::done
  p11["대화 lm_rally_talk/peace 1번<br/>(보낸다)<br/>판정 설득(매력) DC 12 성공"]:::src
  p12["하루장터의 조합장 살로메 바인( salome_plaza )<br/> salome_plaza  죽음(death_…"]:::src
  p13["하루장터의 조합장 살로메 바인( salome_plaza )<br/> salome_plaza  물러남(HP 20…"]:::src
  p14["하루장터의 조합장 살로메 바인( salome_sift )<br/> salome_sift  죽음(death_f…"]:::src
  m_lm_market_freed["그 밖의 1곳"]:::src
  n_lm_sand_burned{{"lm_sand_burned 꺼져 있음"}}
  s_burned(["완료<br/>모래를 모두 태웠다. 등이 꺼졌고, 사람들은 밧줄을 잡고 느리…"]):::done
  s_share(["완료<br/>조합의 인장을 받았다. 이제 저 저울에는 우리 몫도 올라간다."]):::done
  z1["이어지는 퀘스트<br/>시간 금고"]:::next
  Q -. "lm_bern_told" .-> p8
  Q -. "lm_nail" .-> p4
  Q -. "lm_nail" .-> p8
  Q -. "lm_rally" .-> p10
  Q -. "lm_rally" .-> p11
  Q -. "lm_sand_burned" .-> p14
  Q -. "lm_sift_seen" .-> p10
  Q -. "lm_sift_seen" .-> p11
  Q -. "lm_sift_seen" .-> p8
  Q -.-> p12
  Q -.-> p13
  Q -.-> p9
  m_lm_market_freed --> s_burned
  m_lm_market_freed --> s_exposed
  n_lm_sand_burned --> s_exposed
  p1 --> Q
  p1 --> s_nail
  p10 --> s_crowd
  p11 --> s_burned
  p11 --> s_exposed
  p12 --> s_burned
  p12 --> s_exposed
  p13 --> s_burned
  p13 --> s_exposed
  p14 --> s_burned
  p14 --> s_exposed
  p2 --> Q
  p2 --> s_seen
  p3 --> Q
  p3 --> s_seen
  p4 --> Q
  p4 --> s_bern
  p5 --> Q
  p5 --> s_carts
  p6 --> Q
  p6 --> s_burned
  p7 --> Q
  p8 --> Q
  p8 --> s_share
  p9 --> s_witness
  s_exposed ==> z1
```

## 시작 조건

**대화 태그 `lm_nail`**

- [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 깨진 모래등 `broken_lamp` (살펴보기 성공) · `data/maps/lent_market.json:1036`

**대화 태그 `lm_sift_seen`**

- [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 체질하는 상 `sift_tables` (살펴보기 성공) · `data/maps/lent_market.json:1057`
- [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 체질하는 상 `sift_tables` (살펴보기 실패) · `data/maps/lent_market.json:1057`

**`lm_bern_told`**

- 대화 [lm_bern/told](../04_Dialogue_Database/lm_bern.md#node-told) 「(손톱을 보인다) 이런 걸 옮기시죠.」 (조건 `lm_nail`) · `data/dialogues/lm_bern.json:13`

**`lm_pim_told`**

- 대화 [lm_pim/cart](../04_Dialogue_Database/lm_pim.md#node-cart) 선택지 1 「잘 셌어.」 · `data/dialogues/lm_pim.json:13`

**`lm_sand_burned`**

- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `sift_furnace` (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_share`); 장치 작동) · `data/maps/lent_market.json:970`

**`lm_rally`**

- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` (조건 (`lm_nail` 또는 `lm_sift_seen` 또는 `lm_bern_told`) 그리고 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_share`); 장치 작동) · `data/maps/lent_market.json:952`

**`lm_share`**

- 대화 [lm_salome/share](../04_Dialogue_Database/lm_salome.md#node-share) 선택지 1 「(인장을 목에 건다)」 (조건 (`lm_nail` 또는 `lm_sift_seen` 또는 `lm_bern_told`) 그리고 꺼짐(`lm_share`)) · `data/dialogues/lm_salome.json:67`

## 단계와 풀이 길

### carts

일지 글: 야적장에 들어올 때 무겁던 수레가 나갈 때는 가볍다. 창고는 비어 있다.

영어: Carts come into the yard heavy and leave light, yet the warehouse is empty.

조건: 깃발 `lm_pim_told`

- 대화 [lm_pim/cart](../04_Dialogue_Database/lm_pim.md#node-cart) 선택지 1 「잘 셌어.」 → [`lm_pim_told`](../10_World_State_and_Flags/flags_klmn.md#lm_pim_told) · `data/dialogues/lm_pim.json:13`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +20(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight

### nail

일지 글: 깨진 모래등 밑에서 손톱이 나왔다. 모래는 캔 것이 아니다.

영어: There was a fingernail under the broken sand lamp. The sand was never mined.

조건: 대화 태그 `lm_nail`

- [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 깨진 모래등 `broken_lamp` (살펴보기 성공) → [`lm_nail`](../10_World_State_and_Flags/flags_klmn.md#lm_nail) · `data/maps/lent_market.json:1036`

### bern

일지 글: 체질꾼 베른이 털어놓았다. 야적장 문을 열어 두었다.

영어: Bern the sifter told us everything, and left the yard door open.

조건: 깃발 `lm_bern_told`

- 대화 [lm_bern/told](../04_Dialogue_Database/lm_bern.md#node-told) 「(손톱을 보인다) 이런 걸 옮기시죠.」 (조건 `lm_nail`) → [`lm_bern_told`](../10_World_State_and_Flags/flags_klmn.md#lm_bern_told) · `data/dialogues/lm_bern.json:13`
- 시뮬레이션에서 켜짐: side, side_fight

### seen

일지 글: 체질장을 보았다. 굳은 사람을 깎아 모래를 만든다. 장종을 쳐 알리거나, 가마에 다 부을 수 있다.

영어: We saw the sifting hall. They file the stilled down to sand. We can ring the market bell and tell everyone, or pour it all into the furnace.

조건: 대화 태그 `lm_sift_seen`

- [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 체질하는 상 `sift_tables` (살펴보기 성공) → [`lm_sift_seen`](../10_World_State_and_Flags/flags_klmn.md#lm_sift_seen) · `data/maps/lent_market.json:1057`
- [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 체질하는 상 `sift_tables` (살펴보기 실패) → [`lm_sift_seen`](../10_World_State_and_Flags/flags_klmn.md#lm_sift_seen) · `data/maps/lent_market.json:1057`

### witness

일지 글: 베른이 장마당에서 말하기로 했다. 장종을 치면 온다.

영어: Bern has agreed to speak in the square. Ring the market bell.

조건: 깃발 `lm_bern_witness`

- 대화 [lm_bern/witness](../04_Dialogue_Database/lm_bern.md#node-witness) 선택지 1 「고마워요.」 (조건 꺼짐(`lm_bern_witness`) 그리고 꺼짐(`lm_share`); 설득(매력) DC 13 성공) → [`lm_bern_witness`](../10_World_State_and_Flags/flags_klmn.md#lm_bern_witness) · `data/dialogues/lm_bern.json:14`
- 시뮬레이션에서 켜짐: side, side_fight

### crowd

일지 글: 장터 사람들이 모래를 내려놓았다.

영어: The market folk set down their sand.

조건: 깃발 `lm_crowd_won`

- 대화 [lm_rally_talk/crowd](../04_Dialogue_Database/lm_rally_talk.md#node-crowd) 「체질장에 상이 열두 개 있어요. 셋은 비어 있고요. 다음은 누구 자리일까요?」 (조건 `lm_sift_seen`; 설득(매력) DC 12 성공) → [`lm_crowd_won`](../10_World_State_and_Flags/flags_klmn.md#lm_crowd_won) · `data/dialogues/lm_rally_talk.json:12`
- 시뮬레이션에서 켜짐: side, side_fight

### exposed — 완료

일지 글: 조합이 물러났다. 남은 모래는 마흔 날 치. 빚꾼들이 스스로 장을 꾸린다.

영어: The Guild is gone. There is sand for forty days, and the debtors run the market themselves.

조건: (깃발 `lm_market_freed` 그리고 아님 깃발 `lm_sand_burned`)

- 대화 [lm_rally_talk/peace](../04_Dialogue_Database/lm_rally_talk.md#node-peace) 선택지 1 「(보낸다)」 (조건 `lm_sift_seen` 그리고 `lm_loophole`; 설득(매력) DC 12 성공) → [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) · `data/dialogues/lm_rally_talk.json:15`
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_plaza`) (조건 `lm_uprising` 그리고 꺼짐(`lm_market_freed`); `salome_plaza` 죽음(death_flags)) → [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) · `data/maps/lent_market.json:531`
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_plaza`) (조건 `lm_uprising` 그리고 꺼짐(`lm_market_freed`); `salome_plaza` 물러남(HP 20%)) → [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) · `data/maps/lent_market.json:531`
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) (조건 `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); `salome_sift` 죽음(death_flags)) → [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) · `data/maps/lent_market.json:552`
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) (조건 `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); `salome_sift` 물러남(HP 20%)) → [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) · `data/maps/lent_market.json:552`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight
- `lm_sand_burned`이(가) 꺼져 있어야 한다

### burned — 완료

일지 글: 모래를 모두 태웠다. 등이 꺼졌고, 사람들은 밧줄을 잡고 느리게 산다.

영어: We burned all the sand. The lamps are out, and the people live slowly, hand over hand along the ropes.

조건: (깃발 `lm_market_freed` 그리고 깃발 `lm_sand_burned`)

- 대화 [lm_rally_talk/peace](../04_Dialogue_Database/lm_rally_talk.md#node-peace) 선택지 1 「(보낸다)」 (조건 `lm_sift_seen` 그리고 `lm_loophole`; 설득(매력) DC 12 성공) → [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) · `data/dialogues/lm_rally_talk.json:15`
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_plaza`) (조건 `lm_uprising` 그리고 꺼짐(`lm_market_freed`); `salome_plaza` 죽음(death_flags)) → [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) · `data/maps/lent_market.json:531`
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_plaza`) (조건 `lm_uprising` 그리고 꺼짐(`lm_market_freed`); `salome_plaza` 물러남(HP 20%)) → [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) · `data/maps/lent_market.json:531`
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) (조건 `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); `salome_sift` 죽음(death_flags)) → [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) · `data/maps/lent_market.json:552`
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) (조건 `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); `salome_sift` 물러남(HP 20%)) → [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) · `data/maps/lent_market.json:552`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `sift_furnace` (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_share`); 장치 작동) → [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) · `data/maps/lent_market.json:970`

### share — 완료

일지 글: 조합의 인장을 받았다. 이제 저 저울에는 우리 몫도 올라간다.

영어: We took the Guild's seal. Some of what goes on that scale is ours now.

조건: 깃발 `lm_share`

- 대화 [lm_salome/share](../04_Dialogue_Database/lm_salome.md#node-share) 선택지 1 「(인장을 목에 건다)」 (조건 (`lm_nail` 또는 `lm_sift_seen` 또는 `lm_bern_told`) 그리고 꺼짐(`lm_share`)) → [`lm_share`](../10_World_State_and_Flags/flags_klmn.md#lm_share) · `data/dialogues/lm_salome.json:67`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +75(맵별 배율 적용); 금화 +300; 아이템 얻음: 모래시계 조합 인장 ×1

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_bern_sifter`](../10_World_State_and_Flags/flags_def.md#dead_bern_sifter) | `lm_bern_told`, `lm_bern_witness` |
| [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim) | `lm_pim_told` |
| [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) | `lm_crowd_won`, `lm_rally`, `lm_sand_burned`, `lm_share` |
| [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | `lm_rally`, `lm_share` |
| [`lm_share`](../10_World_State_and_Flags/flags_klmn.md#lm_share) | `lm_bern_witness`, `lm_rally`, `lm_sand_burned` |
| [`lm_uprising`](../10_World_State_and_Flags/flags_klmn.md#lm_uprising) | `lm_crowd_won`, `lm_share` |

## 결과가 바꾸는 것

**`lm_nail`** (단계 nail)

- 대화 [lm_bern/greet](../04_Dialogue_Database/lm_bern.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [lm_dariya/debt](../04_Dialogue_Database/lm_dariya.md#node-debt) 선택지 3 — 선택지 조건
- 대화 [lm_rally_talk/start](../04_Dialogue_Database/lm_rally_talk.md#node-start) 선택지 3 — 선택지 조건
- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 2 — 선택지 조건
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` — 장치 사용 조건

**`lm_bern_told`** (단계 bern)

- 대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) — 시작 노드 갈림(again)
- 대화 [lm_dariya/debt](../04_Dialogue_Database/lm_dariya.md#node-debt) 선택지 3 — 선택지 조건
- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 2 — 선택지 조건
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` — 장치 사용 조건

**`lm_sift_seen`** (단계 seen)

- 대화 [lm_bern/greet](../04_Dialogue_Database/lm_bern.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [lm_dariya/debt](../04_Dialogue_Database/lm_dariya.md#node-debt) 선택지 3 — 선택지 조건
- 대화 [lm_rally_talk/start](../04_Dialogue_Database/lm_rally_talk.md#node-start) 선택지 2 — 선택지 조건
- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 2 — 선택지 조건
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` — 장치 사용 조건

**`lm_bern_witness`** (단계 witness)

- 대화 [lm_bern/again](../04_Dialogue_Database/lm_bern.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_rally_talk/start](../04_Dialogue_Database/lm_rally_talk.md#node-start) 선택지 1 — 선택지 조건

**`lm_crowd_won`** (단계 crowd)

- [하루장터](../02_World_and_Maps/lent_market.md)의 [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md)(`riser_0`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md)(`riser_1`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md)(`riser_2`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md) 아군 참전 `plaza` — 아군 참전 조건

**`lm_market_freed`** (단계 exposed)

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
- 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 대화 [sq_duncan](../04_Dialogue_Database/sq_duncan.md) — 시작 노드 갈림(freed)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [감독 바스코](../03_NPC_Database/lent_market__vasco.md)(`vasco`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [저울지기 벨로](../03_NPC_Database/vello.md)(`vello`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [조합장 살로메 바인](../03_NPC_Database/salome.md)(`salome`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [밀을 파는 사람](../03_NPC_Database/lent_market__folk_0.md)(`folk_0`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 [하루를 사는 노인](../03_NPC_Database/lent_market__folk_1.md)(`folk_1`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 [짐꾼](../03_NPC_Database/lent_market__folk_2.md)(`folk_2`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 [줄 선 여행자](../03_NPC_Database/lent_market__folk_3.md)(`folk_3`) — 인물·적 등장 조건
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
- 그 밖에 30곳 — [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed)

**`lm_sand_burned`** (단계 exposed)

- 대화 [lm_after](../04_Dialogue_Database/lm_after.md) — 시작 노드 갈림(burned)
- 대화 [lm_after](../04_Dialogue_Database/lm_after.md) — 대화 뒤 한마디 조건(iren)(꺼져 있어야 함)
- 대화 [lm_after](../04_Dialogue_Database/lm_after.md) — 대화 뒤 한마디 조건(orso)
- 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(still)
- 대화 [lm_dariya_calledan/greet](../04_Dialogue_Database/lm_dariya_calledan.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_dariya_calledan/greet](../04_Dialogue_Database/lm_dariya_calledan.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [lm_folk_0](../04_Dialogue_Database/lm_folk_0.md) — 시작 노드 갈림(dark)
- 대화 [lm_folk_1](../04_Dialogue_Database/lm_folk_1.md) — 시작 노드 갈림(dark)
- 대화 [lm_folk_2](../04_Dialogue_Database/lm_folk_2.md) — 시작 노드 갈림(dark)
- 대화 [lm_folk_3](../04_Dialogue_Database/lm_folk_3.md) — 시작 노드 갈림(dark)
- 대화 [lm_pim](../04_Dialogue_Database/lm_pim.md) — 시작 노드 갈림(dark)
- 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [감독 바스코](../03_NPC_Database/lent_market__vasco.md)(`vasco`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [저울지기 벨로](../03_NPC_Database/vello.md)(`vello`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [조합장 살로메 바인](../03_NPC_Database/salome.md)(`salome`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [조합 가게 점원](../03_NPC_Database/lent_market__stall_guild.md)(`stall_guild`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래 재는 이](../03_NPC_Database/lent_market__hall_guard_1.md)(`hall_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_0`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_1`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래 재는 이(`sift_guard_2`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_3`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_still` — 굳은 사람·장면 인물 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` — 장치 사용 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md) 맵 변화 `lm_sand_burned` — 맵 변화: break, link
- [하루장터](../02_World_and_Maps/lent_market.md) 화면 `mood6` — 빛과 색이 바뀜

**`lm_market_freed`** (단계 burned)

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
- 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 대화 [sq_duncan](../04_Dialogue_Database/sq_duncan.md) — 시작 노드 갈림(freed)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [감독 바스코](../03_NPC_Database/lent_market__vasco.md)(`vasco`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [저울지기 벨로](../03_NPC_Database/vello.md)(`vello`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [조합장 살로메 바인](../03_NPC_Database/salome.md)(`salome`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [밀을 파는 사람](../03_NPC_Database/lent_market__folk_0.md)(`folk_0`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 [하루를 사는 노인](../03_NPC_Database/lent_market__folk_1.md)(`folk_1`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 [짐꾼](../03_NPC_Database/lent_market__folk_2.md)(`folk_2`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 [줄 선 여행자](../03_NPC_Database/lent_market__folk_3.md)(`folk_3`) — 인물·적 등장 조건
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
- 그 밖에 30곳 — [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed)

**`lm_sand_burned`** (단계 burned)

- 대화 [lm_after](../04_Dialogue_Database/lm_after.md) — 시작 노드 갈림(burned)
- 대화 [lm_after](../04_Dialogue_Database/lm_after.md) — 대화 뒤 한마디 조건(iren)(꺼져 있어야 함)
- 대화 [lm_after](../04_Dialogue_Database/lm_after.md) — 대화 뒤 한마디 조건(orso)
- 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(still)
- 대화 [lm_dariya_calledan/greet](../04_Dialogue_Database/lm_dariya_calledan.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_dariya_calledan/greet](../04_Dialogue_Database/lm_dariya_calledan.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [lm_folk_0](../04_Dialogue_Database/lm_folk_0.md) — 시작 노드 갈림(dark)
- 대화 [lm_folk_1](../04_Dialogue_Database/lm_folk_1.md) — 시작 노드 갈림(dark)
- 대화 [lm_folk_2](../04_Dialogue_Database/lm_folk_2.md) — 시작 노드 갈림(dark)
- 대화 [lm_folk_3](../04_Dialogue_Database/lm_folk_3.md) — 시작 노드 갈림(dark)
- 대화 [lm_pim](../04_Dialogue_Database/lm_pim.md) — 시작 노드 갈림(dark)
- 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [감독 바스코](../03_NPC_Database/lent_market__vasco.md)(`vasco`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [저울지기 벨로](../03_NPC_Database/vello.md)(`vello`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [조합장 살로메 바인](../03_NPC_Database/salome.md)(`salome`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [조합 가게 점원](../03_NPC_Database/lent_market__stall_guild.md)(`stall_guild`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래 재는 이](../03_NPC_Database/lent_market__hall_guard_1.md)(`hall_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_0`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_1`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래 재는 이(`sift_guard_2`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_3`) — 인물·적 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_still` — 굳은 사람·장면 인물 등장 조건
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` — 장치 사용 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md) 맵 변화 `lm_sand_burned` — 맵 변화: break, link
- [하루장터](../02_World_and_Maps/lent_market.md) 화면 `mood6` — 빛과 색이 바뀜

**`lm_share`** (단계 share)

- 대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) — 시작 노드 갈림(signed)
- 대화 [lm_bern/again](../04_Dialogue_Database/lm_bern.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_folk_0](../04_Dialogue_Database/lm_folk_0.md) — 시작 노드 갈림(share)
- 대화 [lm_folk_1](../04_Dialogue_Database/lm_folk_1.md) — 시작 노드 갈림(share)
- 대화 [lm_folk_2](../04_Dialogue_Database/lm_folk_2.md) — 시작 노드 갈림(share)
- 대화 [lm_folk_3](../04_Dialogue_Database/lm_folk_3.md) — 시작 노드 갈림(share)
- 대화 [lm_guard](../04_Dialogue_Database/lm_guard.md) — 시작 노드 갈림(p)
- 대화 [lm_pim](../04_Dialogue_Database/lm_pim.md) — 시작 노드 갈림(seal)
- 대화 [lm_pim](../04_Dialogue_Database/lm_pim.md) — 대화 뒤 한마디 조건(iren)(꺼져 있어야 함)
- 대화 [lm_salome](../04_Dialogue_Database/lm_salome.md) — 시작 노드 갈림(partner)
- 대화 [lm_salome](../04_Dialogue_Database/lm_salome.md) — 대화 뒤 한마디 조건(torvan)
- 대화 [lm_salome](../04_Dialogue_Database/lm_salome.md) — 대화 뒤 한마디 조건(tis)(꺼져 있어야 함)
- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_stall](../04_Dialogue_Database/lm_stall.md) — 시작 노드 갈림(p)
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` — 장치 사용 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `sift_furnace` — 장치 사용 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_upper` — 출입 허락 조건
- [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `vault_front` — 출입 허락 조건
- [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_vault` — 출입 허락 조건

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [시간 금고](../05_Quest_Database/sq_vault.md) | `lm_market_freed` — 퀘스트 단계 gone (완료) |

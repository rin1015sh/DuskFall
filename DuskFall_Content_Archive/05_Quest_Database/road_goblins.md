# 남쪽 길의 고블린 (road_goblins)

> 습격당한 행렬 앞에서 고블린 무리가 길을 막고 있다. 용병 하나가 혼자 마차를 지키고 섰다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Goblins on the South Road |
| 영어 설명 | A band of goblins is blocking the road by the wrecked caravan. A lone mercenary stands guard over the wagon. |
| 갈래 | 1막 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md), [goblin_a](../03_NPC_Database/test_arena__goblin_a.md), [죽은 마부](../03_NPC_Database/_voices.md#voicedead_caravan), [쓰러진 상인 하몬](../03_NPC_Database/hamon.md) |
| 관련 인물 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md), [goblin_a](../03_NPC_Database/test_arena__goblin_a.md), [쓰러진 상인 하몬](../03_NPC_Database/hamon.md) |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [시험 동굴](../02_World_and_Maps/test_arena.md), [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |
| 끝나는 단계 | `peace`, `clear` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, king, leave, min, seat, side, solo, talk, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:139` |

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
  Q(["퀘스트 시작<br/>남쪽 길의 고블린"])
  p1["회색귀 두목 그루샥<br/>대화 goblin_toll/deal<br/>상자를 열면 반은 너희 거야. 대신 길을 비…<br/>판정 설득(매력) DC 10 성공"]:::src
  p2["회색귀 두목 그루샥<br/>대화 goblin_toll/fed<br/>내 식량 나눠 줄게. 지금, 여기서."]:::src
  p3["회색귀 두목 그루샥<br/>대화 goblin_toll/let_pass<br/>우리끼리 싸워 봐야 둘 다 손해야. 그냥 보…<br/>판정 설득(매력) DC 20(기본 15, …"]:::src
  p4["회색귀 두목 그루샥<br/>대화 goblin_toll/flee<br/>덤불에 숨은 놈까지 다 해도 몇 안 되잖아.…<br/>판정 위협(매력) DC 12 성공"]:::src
  ms_goblin_toll_passed["그 밖의 시작 2곳"]:::src
  p5["죽은 마부<br/>대화 dead_caravan/a2<br/>어디 숨겨 둔 게 있어요?"]:::src
  p6["쓰러진 상인 하몬<br/>대화 dying_merchant/wound<br/>정신 차려요. 손 치워 봐요, 상처 좀 볼게…"]:::src
  p7["회색귀 두목 그루샥<br/>대화 goblin_toll/hungry<br/>너희, 며칠 굶었지?"]:::src
  p8["회색귀 두목 그루샥<br/>대화 goblin_toll/secret<br/>(속마음 읽기) 네가 정말 원하는 게 뭐지?"]:::src
  p9["잿개울 골짜기 살펴보기 발자국  road_tracks "]:::src
  p10["잿개울 골짜기의 회색귀 두목 그루샥( grushak )<br/> grushak  죽음"]:::src
  p11["회색귀 옛 굴의 회색귀 두목 그루샥( grushak )<br/> grushak  죽음"]:::src
  p12["회색귀 옛 굴의 회색귀 두목 그루샥( grushak_well …<br/> grushak_well  죽음"]:::src
  p13["잿개울 골짜기의 회색귀 두목 그루샥( grushak )<br/> grushak  물러남(HP 50%)"]:::src
  s_toll["길을 막은 고블린 두목 그루샥과 말로 길을 텄다."]
  m_goblin_toll_passed["그 밖의 2곳"]:::src
  s_fed["고블린들은 굶주린 피난민이었다. 식량을 나누기로 했다. 서쪽 …"]
  s_chest["마차의 잠긴 궤짝에 식량이 있다."]
  s_ledge["동쪽 덤불에 고블린이 하나 숨어 있다."]
  s_peace(["완료<br/>그루샥이 창을 내리게 했다. 휘파람을 불자 덤불에 숨어 있던 …"]):::done
  n_dead_grushak{{"dead_grushak 꺼져 있음"}}
  s_clear(["완료<br/>남쪽 길이 조용해졌다."]):::done
  p14["잿개울 골짜기 구역 south_road<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화 해…"]:::src
  n_goblins_fed_watch{{"goblins_fed_watch 꺼져 있음"}}
  z1["이어지는 퀘스트<br/>움푹 땅의 회색귀"]:::next
  Q -.-> p14
  m_goblin_toll_passed --> s_toll
  ms_goblin_toll_passed --> Q
  n_dead_grushak --> s_peace
  n_goblins_fed_watch --> s_clear
  p1 --> Q
  p1 --> s_fed
  p1 --> s_peace
  p1 --> s_toll
  p10 --> Q
  p11 --> Q
  p12 --> Q
  p13 --> Q
  p14 --> s_clear
  p2 --> Q
  p2 --> s_fed
  p2 --> s_peace
  p2 --> s_toll
  p3 --> Q
  p3 --> s_toll
  p4 --> Q
  p4 --> s_ledge
  p4 --> s_toll
  p5 --> Q
  p5 --> s_chest
  p6 --> Q
  p6 --> s_chest
  p7 --> Q
  p7 --> s_chest
  p8 --> Q
  p8 --> s_chest
  p9 --> Q
  p9 --> s_ledge
  s_fed ==> z1
```

## 시작 조건

**`goblin_toll_passed`**

- 대화 [goblin_toll/deal](../04_Dialogue_Database/goblin_toll.md#node-deal) 「상자를 열면 반은 너희 거야. 대신 길을 비켜.」 (조건 `goblin_starving`; 설득(매력) DC 10 성공) · `data/dialogues/goblin_toll.json:279`
- 대화 [goblin_toll/fed](../04_Dialogue_Database/goblin_toll.md#node-fed) 「내 식량 나눠 줄게. 지금, 여기서.」 (조건 `goblin_starving`) · `data/dialogues/goblin_toll.json:300`
- 대화 [goblin_toll/let_pass](../04_Dialogue_Database/goblin_toll.md#node-let_pass) 「우리끼리 싸워 봐야 둘 다 손해야. 그냥 보내 줘.」 (설득(매력) DC 20(기본 15, 태도 hostile 보정) 성공) · `data/dialogues/goblin_toll.json:325`
- 대화 [goblin_toll/flee](../04_Dialogue_Database/goblin_toll.md#node-flee) 「덤불에 숨은 놈까지 다 해도 몇 안 되잖아. 비켜.」 (조건 `goblin_bluffing`; 위협(매력) DC 12 성공) · `data/dialogues/goblin_toll.json:342`
- 대화 [goblin_toll/paid](../04_Dialogue_Database/goblin_toll.md#node-paid) 「자, 20닢. 세어 봐. (금화 20닢)」 (금화 20 지불) · `data/dialogues/goblin_toll.json:390`
- 대화 [goblin_toll/tl_short_paid](../04_Dialogue_Database/goblin_toll.md#node-tl_short_paid) 「(금화를 꺼낸다)」 (조건 ([종족: gnome] 또는 [종족: halfling] 또는 [종족: dwarf]) 그리고 꺼짐(`tl_short_said`); 금화 10 지불) · `data/dialogues/goblin_toll.json:520`

**`knows_wagon_chest`**

- 대화 [dead_caravan/a2](../04_Dialogue_Database/dead_caravan.md#node-a2) 「어디 숨겨 둔 게 있어요?」 (조건 꺼짐(`dead_caravan_q2`)) · `data/dialogues/dead_caravan.json:22`
- 대화 [dying_merchant/wound](../04_Dialogue_Database/dying_merchant.md#node-wound) 「정신 차려요. 손 치워 봐요, 상처 좀 볼게요.」 · `data/dialogues/dying_merchant.json:134`
- 대화 [goblin_toll/hungry](../04_Dialogue_Database/goblin_toll.md#node-hungry) 「너희, 며칠 굶었지?」 (조건 `goblin_starving`) · `data/dialogues/goblin_toll.json:231`
- 대화 [goblin_toll/secret](../04_Dialogue_Database/goblin_toll.md#node-secret) 「(속마음 읽기) 네가 정말 원하는 게 뭐지?」 (조건 `thoughts`) · `data/dialogues/goblin_toll.json:363`

**`knows_brush_goblin`**

- 대화 [goblin_toll/flee](../04_Dialogue_Database/goblin_toll.md#node-flee) 「덤불에 숨은 놈까지 다 해도 몇 안 되잖아. 비켜.」 (조건 `goblin_bluffing`; 위협(매력) DC 12 성공) · `data/dialogues/goblin_toll.json:346`
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 발자국 `road_tracks` (살펴보기 성공) · `data/maps/ashbrook_vale.json:1240`

**`dead_grushak`**

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) (`grushak` 죽음) · `data/maps/ashbrook_vale.json:723`
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) (조건 `goblins_resettled` 그리고 꺼짐(`gw_grushak_guides`) 그리고 꺼짐(`dead_grushak`); `grushak` 죽음) · `data/maps/greyear_warren.json:29`
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) (조건 `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`); `grushak_well` 죽음) · `data/maps/greyear_warren.json:42`

**`grushak_ran`**

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) (`grushak` 물러남(HP 50%)) · `data/maps/ashbrook_vale.json:723`

## 단계와 풀이 길

### toll

일지 글: 길을 막은 고블린 두목 그루샥과 말로 길을 텄다.

영어: We talked our way past Grushak, the goblin boss on the road.

조건: 깃발 `goblin_toll_passed`

- 대화 [goblin_toll/deal](../04_Dialogue_Database/goblin_toll.md#node-deal) 「상자를 열면 반은 너희 거야. 대신 길을 비켜.」 (조건 `goblin_starving`; 설득(매력) DC 10 성공) → [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) · `data/dialogues/goblin_toll.json:279`
- 대화 [goblin_toll/fed](../04_Dialogue_Database/goblin_toll.md#node-fed) 「내 식량 나눠 줄게. 지금, 여기서.」 (조건 `goblin_starving`) → [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) · `data/dialogues/goblin_toll.json:300`
- 대화 [goblin_toll/let_pass](../04_Dialogue_Database/goblin_toll.md#node-let_pass) 「우리끼리 싸워 봐야 둘 다 손해야. 그냥 보내 줘.」 (설득(매력) DC 20(기본 15, 태도 hostile 보정) 성공) → [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) · `data/dialogues/goblin_toll.json:325`
- 대화 [goblin_toll/flee](../04_Dialogue_Database/goblin_toll.md#node-flee) 「덤불에 숨은 놈까지 다 해도 몇 안 되잖아. 비켜.」 (조건 `goblin_bluffing`; 위협(매력) DC 12 성공) → [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) · `data/dialogues/goblin_toll.json:342`
- 대화 [goblin_toll/paid](../04_Dialogue_Database/goblin_toll.md#node-paid) 「자, 20닢. 세어 봐. (금화 20닢)」 (금화 20 지불) → [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) · `data/dialogues/goblin_toll.json:390`
- 대화 [goblin_toll/tl_short_paid](../04_Dialogue_Database/goblin_toll.md#node-tl_short_paid) 「(금화를 꺼낸다)」 (조건 ([종족: gnome] 또는 [종족: halfling] 또는 [종족: dwarf]) 그리고 꺼짐(`tl_short_said`); 금화 10 지불) → [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) · `data/dialogues/goblin_toll.json:520`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +50(맵별 배율 적용); 금화 -20; 금화 -9
- 시뮬레이션에서 켜짐: alt, black, king, leave, min, seat, side, solo, talk, x_rite, x_walk

### fed

일지 글: 고블린들은 굶주린 피난민이었다. 식량을 나누기로 했다. 서쪽 움푹 땅에 '할매'와 나머지 무리가 있다.

영어: The goblins were starving refugees. We agreed to share food. 'Gran' and the rest are in the western hollow.

조건: 깃발 `goblins_fed_watch`

- 대화 [goblin_toll/deal](../04_Dialogue_Database/goblin_toll.md#node-deal) 「상자를 열면 반은 너희 거야. 대신 길을 비켜.」 (조건 `goblin_starving`; 설득(매력) DC 10 성공) → [`goblins_fed_watch`](../10_World_State_and_Flags/flags_ghij.md#goblins_fed_watch) · `data/dialogues/goblin_toll.json:283`
- 대화 [goblin_toll/fed](../04_Dialogue_Database/goblin_toll.md#node-fed) 「내 식량 나눠 줄게. 지금, 여기서.」 (조건 `goblin_starving`) → [`goblins_fed_watch`](../10_World_State_and_Flags/flags_ghij.md#goblins_fed_watch) · `data/dialogues/goblin_toll.json:304`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +50(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, king, leave, min, seat, side, solo, talk, x_rite, x_walk

### chest

일지 글: 마차의 잠긴 궤짝에 식량이 있다.

영어: There is food in the locked chest on the wagon.

조건: 깃발 `knows_wagon_chest`

- 대화 [dead_caravan/a2](../04_Dialogue_Database/dead_caravan.md#node-a2) 「어디 숨겨 둔 게 있어요?」 (조건 꺼짐(`dead_caravan_q2`)) → [`knows_wagon_chest`](../10_World_State_and_Flags/flags_klmn.md#knows_wagon_chest) · `data/dialogues/dead_caravan.json:22`
- 대화 [dying_merchant/wound](../04_Dialogue_Database/dying_merchant.md#node-wound) 「정신 차려요. 손 치워 봐요, 상처 좀 볼게요.」 → [`knows_wagon_chest`](../10_World_State_and_Flags/flags_klmn.md#knows_wagon_chest) · `data/dialogues/dying_merchant.json:134`
- 대화 [goblin_toll/hungry](../04_Dialogue_Database/goblin_toll.md#node-hungry) 「너희, 며칠 굶었지?」 (조건 `goblin_starving`) → [`knows_wagon_chest`](../10_World_State_and_Flags/flags_klmn.md#knows_wagon_chest) · `data/dialogues/goblin_toll.json:231`
- 대화 [goblin_toll/secret](../04_Dialogue_Database/goblin_toll.md#node-secret) 「(속마음 읽기) 네가 정말 원하는 게 뭐지?」 (조건 `thoughts`) → [`knows_wagon_chest`](../10_World_State_and_Flags/flags_klmn.md#knows_wagon_chest) · `data/dialogues/goblin_toll.json:363`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, seat, side, solo, talk, x_erase, x_rite, x_walk

### ledge

일지 글: 동쪽 덤불에 고블린이 하나 숨어 있다.

영어: One goblin is hiding in the brush to the east.

조건: 깃발 `knows_brush_goblin`

- 대화 [goblin_toll/flee](../04_Dialogue_Database/goblin_toll.md#node-flee) 「덤불에 숨은 놈까지 다 해도 몇 안 되잖아. 비켜.」 (조건 `goblin_bluffing`; 위협(매력) DC 12 성공) → [`knows_brush_goblin`](../10_World_State_and_Flags/flags_klmn.md#knows_brush_goblin) · `data/dialogues/goblin_toll.json:346`
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 발자국 `road_tracks` (살펴보기 성공) → [`knows_brush_goblin`](../10_World_State_and_Flags/flags_klmn.md#knows_brush_goblin) · `data/maps/ashbrook_vale.json:1240`

### peace — 완료

일지 글: 그루샥이 창을 내리게 했다. 휘파람을 불자 덤불에 숨어 있던 녀석까지 나왔다.

영어: Grushak had them put down their spears. He whistled, and even the one in the brush came out.

조건: (깃발 `goblins_fed_watch` 그리고 아님 깃발 `dead_grushak`)

- 대화 [goblin_toll/deal](../04_Dialogue_Database/goblin_toll.md#node-deal) 「상자를 열면 반은 너희 거야. 대신 길을 비켜.」 (조건 `goblin_starving`; 설득(매력) DC 10 성공) → [`goblins_fed_watch`](../10_World_State_and_Flags/flags_ghij.md#goblins_fed_watch) · `data/dialogues/goblin_toll.json:283`
- 대화 [goblin_toll/fed](../04_Dialogue_Database/goblin_toll.md#node-fed) 「내 식량 나눠 줄게. 지금, 여기서.」 (조건 `goblin_starving`) → [`goblins_fed_watch`](../10_World_State_and_Flags/flags_ghij.md#goblins_fed_watch) · `data/dialogues/goblin_toll.json:304`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +50(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, king, leave, min, seat, side, solo, talk, x_rite, x_walk
- `dead_grushak`이(가) 꺼져 있어야 한다

### clear — 완료

일지 글: 남쪽 길이 조용해졌다.

영어: The south road is quiet.

조건: (구역 정리 `south_road` 그리고 아님 깃발 `goblins_fed_watch`)

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 구역 south_road (구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) → `zone_cleared:south_road` · `data/maps/ashbrook_vale.json:861`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 구역 정리 경험치
- `goblins_fed_watch`이(가) 꺼져 있어야 한다

## 결과가 바꾸는 것

**`goblin_toll_passed`** (단계 toll)

- 대화 [goblin_toll](../04_Dialogue_Database/goblin_toll.md) — 시작 노드 갈림(settled)
- 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) — 시작 노드 갈림(standoff)(꺼져 있어야 함)

**`goblins_fed_watch`** (단계 fed)

- 대화 [greyear_hollow/greet](../04_Dialogue_Database/greyear_hollow.md#node-greet) 선택지 1 — 선택지 조건
- 퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 시작
- 사건 장부 `d_goblins_fed_watch` — 사건 장부

**`knows_wagon_chest`** (단계 chest)

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 맵 변화 `knows_wagon_chest` — 맵 변화: mark

**`knows_brush_goblin`** (단계 ledge)

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 맵 변화 `knows_brush_goblin` — 맵 변화: mark

**`goblins_fed_watch`** (단계 peace)

- 대화 [greyear_hollow/greet](../04_Dialogue_Database/greyear_hollow.md#node-greet) 선택지 1 — 선택지 조건
- 퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 시작
- 사건 장부 `d_goblins_fed_watch` — 사건 장부

**`dead_grushak`** (단계 peace)

- 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) — 시작 노드 갈림(standoff)(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) — 인물·적 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) — 인물·적 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/grushak_home` — 에필로그 장면(꺼져 있어야 함)
- 이름의 책 `grushak` — 이름의 책에 적힘

**`goblins_fed_watch`** (단계 clear)

- 대화 [greyear_hollow/greet](../04_Dialogue_Database/greyear_hollow.md#node-greet) 선택지 1 — 선택지 조건
- 퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 시작
- 사건 장부 `d_goblins_fed_watch` — 사건 장부

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) | `goblins_fed_watch` — 퀘스트 시작 |

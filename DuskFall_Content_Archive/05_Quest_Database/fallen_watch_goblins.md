# 무너진 감시탑의 고블린 (fallen_watch_goblins)

> 감시탑 아래 동굴과 공터에 고블린이 자리를 잡았다. 행렬을 덮친 것도 그들이다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Goblins of the Fallen Watch |
| 영어 설명 | Goblins have settled in the cave and clearing below the watchtower. They're the ones who hit the caravan. |
| 갈래 | 1막 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md), [goblin_a](../03_NPC_Database/test_arena__goblin_a.md), [죽은 마부](../03_NPC_Database/_voices.md#voicedead_caravan) |
| 관련 인물 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md), [goblin_a](../03_NPC_Database/test_arena__goblin_a.md) |
| 맵 | [무너진 초소](../02_World_and_Maps/fallen_watch.md), [시험 동굴](../02_World_and_Maps/test_arena.md), [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |
| 끝나는 단계 | `peace`, `cave` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:138` |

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
  Q(["퀘스트 시작<br/>무너진 감시탑의 고블린"])
  p1["맵 무너진 초소<br/>맵 방문"]:::src
  p2["회색귀 두목 그루샥<br/>대화 goblin_toll/deal<br/>상자를 열면 반은 너희 거야. 대신 길을 비…<br/>판정 설득(매력) DC 10 성공"]:::src
  p3["회색귀 두목 그루샥<br/>대화 goblin_toll/fed<br/>내 식량 나눠 줄게. 지금, 여기서."]:::src
  p4["회색귀 두목 그루샥<br/>대화 goblin_toll/let_pass<br/>우리끼리 싸워 봐야 둘 다 손해야. 그냥 보…<br/>판정 설득(매력) DC 20(기본 15, …"]:::src
  p5["회색귀 두목 그루샥<br/>대화 goblin_toll/flee<br/>덤불에 숨은 놈까지 다 해도 몇 안 되잖아.…<br/>판정 위협(매력) DC 12 성공"]:::src
  ms_goblin_toll_passed["그 밖의 시작 2곳"]:::src
  p6["죽은 마부<br/>대화 dead_caravan/a2<br/>어디 숨겨 둔 게 있어요?"]:::src
  p7["회색귀 두목 그루샥<br/>대화 goblin_toll/hungry<br/>너희, 며칠 굶었지?"]:::src
  p8["회색귀 두목 그루샥<br/>대화 goblin_toll/secret<br/>(속마음 읽기) 네가 정말 원하는 게 뭐지?"]:::src
  s_toll["공터의 고블린 두목 그루샥과 말로 길을 텄다."]
  m_goblin_toll_passed["그 밖의 2곳"]:::src
  s_fed["고블린들은 굶주린 피난민이었다. 식량을 나누기로 했다. 서쪽 …"]
  s_chest["동굴 안 잠긴 상자에 식량이 있다 — 열쇠는 절벽 위 큰 놈이…"]
  s_ledge["동굴 바위 턱 위 어둠에 고블린이 숨어 있다. 빛을 가져가자."]
  s_clearing["공터가 조용해졌다."]
  p9["무너진 초소 구역 clearing<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화 해…"]:::src
  s_peace(["완료<br/>동굴의 무리도 창을 내렸다. 그루샥이 턱 위를 보고 휘파람을 …"]):::done
  n_dead_grushak{{"dead_grushak 꺼져 있음"}}
  s_cave(["완료<br/>동굴이 조용해졌다."]):::done
  p10["무너진 초소 구역 고블린 동굴<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화 해…"]:::src
  n_goblins_fed_watch{{"goblins_fed_watch 꺼져 있음"}}
  z1["이어지는 퀘스트<br/>움푹 땅의 회색귀"]:::next
  z2["이어지는 퀘스트<br/>감시탑의 비문"]:::next
  Q -.-> p10
  Q -.-> p9
  m_goblin_toll_passed --> s_toll
  ms_goblin_toll_passed --> Q
  n_dead_grushak --> s_peace
  n_goblins_fed_watch --> s_cave
  p1 --> Q
  p10 --> s_cave
  p2 --> Q
  p2 --> s_fed
  p2 --> s_peace
  p2 --> s_toll
  p3 --> Q
  p3 --> s_fed
  p3 --> s_peace
  p3 --> s_toll
  p4 --> Q
  p4 --> s_toll
  p5 --> Q
  p5 --> s_ledge
  p5 --> s_toll
  p6 --> Q
  p6 --> s_chest
  p7 --> Q
  p7 --> s_chest
  p8 --> Q
  p8 --> s_chest
  p9 --> s_clearing
  s_cave ==> z2
  s_fed ==> z1
```

## 시작 조건

**맵 방문 `fallen_watch`**

- 맵 [무너진 초소](../02_World_and_Maps/fallen_watch.md) (맵 방문) · `data/maps/fallen_watch.json:1`

**`goblin_toll_passed`**

- 대화 [goblin_toll/deal](../04_Dialogue_Database/goblin_toll.md#node-deal) 「상자를 열면 반은 너희 거야. 대신 길을 비켜.」 (조건 `goblin_starving`; 설득(매력) DC 10 성공) · `data/dialogues/goblin_toll.json:34`
- 대화 [goblin_toll/fed](../04_Dialogue_Database/goblin_toll.md#node-fed) 「내 식량 나눠 줄게. 지금, 여기서.」 (조건 `goblin_starving`) · `data/dialogues/goblin_toll.json:35`
- 대화 [goblin_toll/let_pass](../04_Dialogue_Database/goblin_toll.md#node-let_pass) 「우리끼리 싸워 봐야 둘 다 손해야. 그냥 보내 줘.」 (설득(매력) DC 20(기본 15, 태도 hostile 보정) 성공) · `data/dialogues/goblin_toll.json:36`
- 대화 [goblin_toll/flee](../04_Dialogue_Database/goblin_toll.md#node-flee) 「덤불에 숨은 놈까지 다 해도 몇 안 되잖아. 비켜.」 (조건 `goblin_bluffing`; 위협(매력) DC 12 성공) · `data/dialogues/goblin_toll.json:37`
- 대화 [goblin_toll/paid](../04_Dialogue_Database/goblin_toll.md#node-paid) 「자, 20닢. 세어 봐. (금화 20닢)」 (금화 20 지불) · `data/dialogues/goblin_toll.json:41`
- 대화 [goblin_toll/tl_short_paid](../04_Dialogue_Database/goblin_toll.md#node-tl_short_paid) 「(금화를 꺼낸다)」 (조건 ([종족: gnome] 또는 [종족: halfling] 또는 [종족: dwarf]) 그리고 꺼짐(`tl_short_said`); 금화 10 지불) · `data/dialogues/goblin_toll.json:55`

**`knows_cave_chest`**

- 대화 [dead_caravan/a2](../04_Dialogue_Database/dead_caravan.md#node-a2) 「어디 숨겨 둔 게 있어요?」 (조건 꺼짐(`dead_caravan_q2`)) · `data/dialogues/dead_caravan.json:22`
- 대화 [goblin_toll/hungry](../04_Dialogue_Database/goblin_toll.md#node-hungry) 「너희, 며칠 굶었지?」 (조건 `goblin_starving`) · `data/dialogues/goblin_toll.json:29`
- 대화 [goblin_toll/secret](../04_Dialogue_Database/goblin_toll.md#node-secret) 「(속마음 읽기) 네가 정말 원하는 게 뭐지?」 (조건 `thoughts`) · `data/dialogues/goblin_toll.json:38`

**`knows_cave_ledge`**

- 대화 [goblin_toll/flee](../04_Dialogue_Database/goblin_toll.md#node-flee) 「덤불에 숨은 놈까지 다 해도 몇 안 되잖아. 비켜.」 (조건 `goblin_bluffing`; 위협(매력) DC 12 성공) · `data/dialogues/goblin_toll.json:37`

## 단계와 풀이 길

### toll

일지 글: 공터의 고블린 두목 그루샥과 말로 길을 텄다.

영어: We talked our way past Grushak, the goblin boss in the clearing.

조건: 깃발 `goblin_toll_passed`

- 대화 [goblin_toll/deal](../04_Dialogue_Database/goblin_toll.md#node-deal) 「상자를 열면 반은 너희 거야. 대신 길을 비켜.」 (조건 `goblin_starving`; 설득(매력) DC 10 성공) → [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) · `data/dialogues/goblin_toll.json:34`
- 대화 [goblin_toll/fed](../04_Dialogue_Database/goblin_toll.md#node-fed) 「내 식량 나눠 줄게. 지금, 여기서.」 (조건 `goblin_starving`) → [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) · `data/dialogues/goblin_toll.json:35`
- 대화 [goblin_toll/let_pass](../04_Dialogue_Database/goblin_toll.md#node-let_pass) 「우리끼리 싸워 봐야 둘 다 손해야. 그냥 보내 줘.」 (설득(매력) DC 20(기본 15, 태도 hostile 보정) 성공) → [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) · `data/dialogues/goblin_toll.json:36`
- 대화 [goblin_toll/flee](../04_Dialogue_Database/goblin_toll.md#node-flee) 「덤불에 숨은 놈까지 다 해도 몇 안 되잖아. 비켜.」 (조건 `goblin_bluffing`; 위협(매력) DC 12 성공) → [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) · `data/dialogues/goblin_toll.json:37`
- 대화 [goblin_toll/paid](../04_Dialogue_Database/goblin_toll.md#node-paid) 「자, 20닢. 세어 봐. (금화 20닢)」 (금화 20 지불) → [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) · `data/dialogues/goblin_toll.json:41`
- 대화 [goblin_toll/tl_short_paid](../04_Dialogue_Database/goblin_toll.md#node-tl_short_paid) 「(금화를 꺼낸다)」 (조건 ([종족: gnome] 또는 [종족: halfling] 또는 [종족: dwarf]) 그리고 꺼짐(`tl_short_said`); 금화 10 지불) → [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) · `data/dialogues/goblin_toll.json:55`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +50(맵별 배율 적용); 금화 -20; 금화 -9
- 시뮬레이션에서 켜짐: alt, black, king, leave, min, seat, side, solo, talk, x_rite, x_walk

### fed

일지 글: 고블린들은 굶주린 피난민이었다. 식량을 나누기로 했다. 서쪽 움푹 땅에 '할매'와 나머지 무리가 있다.

영어: The goblins were starving refugees. We agreed to share food. 'Gran' and the rest are in the western hollow.

조건: 깃발 `goblins_fed_watch`

- 대화 [goblin_toll/deal](../04_Dialogue_Database/goblin_toll.md#node-deal) 「상자를 열면 반은 너희 거야. 대신 길을 비켜.」 (조건 `goblin_starving`; 설득(매력) DC 10 성공) → [`goblins_fed_watch`](../10_World_State_and_Flags/flags_ghij.md#goblins_fed_watch) · `data/dialogues/goblin_toll.json:34`
- 대화 [goblin_toll/fed](../04_Dialogue_Database/goblin_toll.md#node-fed) 「내 식량 나눠 줄게. 지금, 여기서.」 (조건 `goblin_starving`) → [`goblins_fed_watch`](../10_World_State_and_Flags/flags_ghij.md#goblins_fed_watch) · `data/dialogues/goblin_toll.json:35`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +50(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, king, leave, min, seat, side, solo, talk, x_rite, x_walk

### chest

일지 글: 동굴 안 잠긴 상자에 식량이 있다 — 열쇠는 절벽 위 큰 놈이 목에 걸었다.

영어: Food in the locked cave chest — the big one on the cliff wears the key.

조건: 깃발 `knows_cave_chest`

- 대화 [dead_caravan/a2](../04_Dialogue_Database/dead_caravan.md#node-a2) 「어디 숨겨 둔 게 있어요?」 (조건 꺼짐(`dead_caravan_q2`)) → [`knows_cave_chest`](../10_World_State_and_Flags/flags_klmn.md#knows_cave_chest) · `data/dialogues/dead_caravan.json:22`
- 대화 [goblin_toll/hungry](../04_Dialogue_Database/goblin_toll.md#node-hungry) 「너희, 며칠 굶었지?」 (조건 `goblin_starving`) → [`knows_cave_chest`](../10_World_State_and_Flags/flags_klmn.md#knows_cave_chest) · `data/dialogues/goblin_toll.json:29`
- 대화 [goblin_toll/secret](../04_Dialogue_Database/goblin_toll.md#node-secret) 「(속마음 읽기) 네가 정말 원하는 게 뭐지?」 (조건 `thoughts`) → [`knows_cave_chest`](../10_World_State_and_Flags/flags_klmn.md#knows_cave_chest) · `data/dialogues/goblin_toll.json:38`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, seat, side, solo, talk, x_erase, x_rite, x_walk

### ledge

일지 글: 동굴 바위 턱 위 어둠에 고블린이 숨어 있다. 빛을 가져가자.

영어: Goblins hide on a dark ledge in the cave. Bring light.

조건: 깃발 `knows_cave_ledge`

- 대화 [goblin_toll/flee](../04_Dialogue_Database/goblin_toll.md#node-flee) 「덤불에 숨은 놈까지 다 해도 몇 안 되잖아. 비켜.」 (조건 `goblin_bluffing`; 위협(매력) DC 12 성공) → [`knows_cave_ledge`](../10_World_State_and_Flags/flags_klmn.md#knows_cave_ledge) · `data/dialogues/goblin_toll.json:37`

### clearing

일지 글: 공터가 조용해졌다.

영어: The clearing is quiet.

조건: 구역 정리 `clearing`

- [무너진 초소](../02_World_and_Maps/fallen_watch.md) 구역 clearing (구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) → `zone_cleared:clearing` · `data/maps/fallen_watch.json:87`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 구역 정리 경험치

### peace — 완료

일지 글: 동굴의 무리도 창을 내렸다. 그루샥이 턱 위를 보고 휘파람을 불자 숨어 있던 녀석까지 내려왔다.

영어: The band in the cave put down their spears too. Grushak whistled at the ledge, and even the hidden one climbed down.

조건: (깃발 `goblins_fed_watch` 그리고 아님 깃발 `dead_grushak`)

- 대화 [goblin_toll/deal](../04_Dialogue_Database/goblin_toll.md#node-deal) 「상자를 열면 반은 너희 거야. 대신 길을 비켜.」 (조건 `goblin_starving`; 설득(매력) DC 10 성공) → [`goblins_fed_watch`](../10_World_State_and_Flags/flags_ghij.md#goblins_fed_watch) · `data/dialogues/goblin_toll.json:34`
- 대화 [goblin_toll/fed](../04_Dialogue_Database/goblin_toll.md#node-fed) 「내 식량 나눠 줄게. 지금, 여기서.」 (조건 `goblin_starving`) → [`goblins_fed_watch`](../10_World_State_and_Flags/flags_ghij.md#goblins_fed_watch) · `data/dialogues/goblin_toll.json:35`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +50(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, king, leave, min, seat, side, solo, talk, x_rite, x_walk
- `dead_grushak`이(가) 꺼져 있어야 한다

### cave — 완료

일지 글: 동굴이 조용해졌다.

영어: The cave is quiet.

조건: (구역 정리 `cave` 그리고 아님 깃발 `goblins_fed_watch`)

- [무너진 초소](../02_World_and_Maps/fallen_watch.md) 구역 고블린 동굴 (구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) → `zone_cleared:cave` · `data/maps/fallen_watch.json:87`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 구역 정리 경험치
- `goblins_fed_watch`이(가) 꺼져 있어야 한다

## 결과가 바꾸는 것

**`goblin_toll_passed`** (단계 toll)

- 대화 [goblin_toll](../04_Dialogue_Database/goblin_toll.md) — 시작 노드 갈림(settled)

**`goblins_fed_watch`** (단계 fed)

- 대화 [greyear_hollow/greet](../04_Dialogue_Database/greyear_hollow.md#node-greet) 선택지 1 — 선택지 조건
- 퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 시작
- 사건 장부 `d_goblins_fed_watch` — 사건 장부

**`knows_cave_chest`** (단계 chest)

- [무너진 초소](../02_World_and_Maps/fallen_watch.md) 맵 변화 `knows_cave_chest` — 맵 변화: mark

**`knows_cave_ledge`** (단계 ledge)

- [무너진 초소](../02_World_and_Maps/fallen_watch.md) 맵 변화 `knows_cave_ledge` — 맵 변화: mark

**`goblins_fed_watch`** (단계 peace)

- 대화 [greyear_hollow/greet](../04_Dialogue_Database/greyear_hollow.md#node-greet) 선택지 1 — 선택지 조건
- 퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 시작
- 사건 장부 `d_goblins_fed_watch` — 사건 장부

**`dead_grushak`** (단계 peace)

- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) — 인물·적 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) — 인물·적 등장 조건(꺼져 있어야 함)
- 이름의 책 `grushak` — 이름의 책에 적힘

**`zone_cleared:cave`** (단계 cave)

- 퀘스트 [감시탑의 비문](../05_Quest_Database/watch_inscription.md) — 퀘스트 단계 cave (완료)

**`goblins_fed_watch`** (단계 cave)

- 대화 [greyear_hollow/greet](../04_Dialogue_Database/greyear_hollow.md#node-greet) 선택지 1 — 선택지 조건
- 퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 시작
- 사건 장부 `d_goblins_fed_watch` — 사건 장부

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) | `goblins_fed_watch` — 퀘스트 시작 |
| [감시탑의 비문](../05_Quest_Database/watch_inscription.md) | `zone_cleared:cave` — 퀘스트 단계 cave (완료) |

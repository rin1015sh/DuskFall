# 물 밑의 종 (sq_bell_below)

> 종골의 아랫마을은 십오 년 전에 잠겼다. 물 밑에서 아직 종이 울린다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Bell Below |
| 영어 설명 | The lower village of Bellhollow drowned fifteen years ago. A bell still rings beneath the water. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [그물 깁는 사람](../03_NPC_Database/drowned_bells__folk_0.md), [늙은 어부](../03_NPC_Database/drowned_bells__folk_1.md), [촌장 오다 벨름](../03_NPC_Database/oda_belm.md), [뱃사공 핌](../03_NPC_Database/pim.md), [젖은 종지기](../03_NPC_Database/_voices.md#voicedead_wet_walker) |
| 관련 인물 | [그물 깁는 사람](../03_NPC_Database/drowned_bells__folk_0.md), [늙은 어부](../03_NPC_Database/drowned_bells__folk_1.md), [촌장 오다 벨름](../03_NPC_Database/oda_belm.md), [뱃사공 핌](../03_NPC_Database/pim.md), [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md) |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md), [하루장터](../02_World_and_Maps/lent_market.md) |
| 끝나는 단계 | `right`, `broken`, `sold` |
| 실패 단계 | `lost` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/drowned_bells_quests.json:5` |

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
  Q(["퀘스트 시작<br/>물 밑의 종"])
  p1["대화 db_arrive/bell 1번<br/>(물 밑을 살펴보기로 한다)"]:::src
  p2["그물 깁는 사람<br/>대화 db_folk/a2 1번<br/>(물 쪽을 한 번 돌아본다)"]:::src
  p3["촌장 오다 벨름<br/>대화 db_oda/ask 1번<br/>손잡이부터 찾아올게요."]:::src
  p4["뱃사공 핌<br/>대화 db_pim/who 1번<br/>아직도 하고 있다고… 그럴 수도 있겠다."]:::src
  ms_db_bell_heard["그 밖의 시작 1곳"]:::src
  p5["맵 종골<br/>맵 방문"]:::src
  p6["촌장 오다 벨름<br/>대화 db_oda/bye<br/>다녀올게요."]:::src
  s_heard["물 밑의 종소리를 들었다. 둑의 수문을 열면 아랫마을이 드러난…"]
  m_db_bell_heard["그 밖의 1곳"]:::src
  s_rope["북서 채석장의 밧줄이 종루로 이어진다. 물을 빼지 않아도 위에…"]
  p7["뱃사공 핌<br/>대화 db_pim/way 1번<br/>부두에서 공방으로 가는 밧줄도 네 솜씨구나."]:::src
  p8["뱃사공 핌<br/>대화 db_pim/way 2번<br/>너 거길 혼자 올라갔어? 다음엔 어른이랑 가…"]:::src
  p9["종골 살펴보기 닳은 밧줄 고리  quarry_marks "]:::src
  s_dry["아랫마을의 물이 빠졌다. 종 구덩이는 아직 잠겨 있다. 물길은…"]
  p10["종골 물체·장치  sluice_winch <br/>장치 작동"]:::src
  p11["종골 물체·장치  sluice_gear <br/>장치 작동"]:::src
  s_order["조율종 넷을 차례대로 울려 공방 지하의 금고를 열었다."]
  p12["종골 물체·장치  tune_cracked <br/>장치 작동(순서 3.0/4.0번째)"]:::src
  p13["종골 물체·장치  tune_small <br/>장치 작동(순서 1.0/4.0번째)"]:::src
  p14["종골 물체·장치  tune_mute <br/>장치 작동(순서 4.0/4.0번째)"]:::src
  p15["종골 물체·장치  tune_great <br/>장치 작동(순서 2.0/4.0번째)"]:::src
  s_held["종루에서 종을 울리고 물속의 것들을 버텨 냈다."]
  p16["종골 버티기 전투  belfry <br/>4라운드 버팀 또는 전멸"]:::src
  s_pit["종 구덩이의 물이 빠졌다."]
  p17["종골 물체·장치  pit_valve <br/>장치 작동"]:::src
  s_rests["하겐이 종에 등을 대고 잠들었다. 싸우지 않았다."]
  p18["물에 묻힌 종장이 하겐<br/>대화 db_hagen/peace 1번<br/>(눈을 감겨 준다)"]:::src
  s_fought["하겐을 쓰러뜨렸다. 종은 멎었다."]
  p19["종골의 물에 묻힌 종장이 하겐( hagen_rote )<br/> hagen_rote  죽음(death_fl…"]:::src
  n_db_hagen_rests{{"db_hagen_rests 꺼져 있음"}}
  s_right(["완료<br/>종을 바로 세워 한 번 울렸다. 마을 사람들이 쉰둘의 이름을 …"]):::done
  p20["뱃사공 핌<br/>대화 db_pim_bell/right 1번<br/>(이름을 듣는다)"]:::src
  s_broken(["완료<br/>종을 깨뜨렸다. 하겐이 떼려던 추를 가져왔다."]):::done
  p21["뱃사공 핌<br/>대화 db_pim_bell/broken 1번<br/>(종추를 집어 든다)"]:::src
  s_sold(["완료<br/>종을 인양꾼에게 넘겼다. 말뚝마을은 비었다."]):::done
  p22["뱃사공 핌<br/>대화 db_pim_bell/sell 1번<br/>(돈을 받는다)"]:::src
  s_lost(["실패<br/>핌이 죽었다. 물 밑의 종을 어떻게 할지 정할 사람이 없다."]):::fail
  p23["종골의 뱃사공 핌( pim )<br/> pim  죽음"]:::src
  p24["종골의 뱃사공 핌( pim_pit )<br/> pim_pit  죽음"]:::src
  p25["종골의 뱃사공 핌( pim_after )<br/> pim_after  죽음"]:::src
  p26["하루장터의 뱃사공 핌( pim_runner )<br/> pim_runner  죽음"]:::src
  z1["이어지는 퀘스트<br/>건져 올린 몫"]:::next
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p14
  Q -.-> p15
  Q -.-> p16
  Q -.-> p17
  Q -.-> p18
  Q -.-> p19
  Q -.-> p23
  Q -.-> p26
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  m_db_bell_heard --> s_heard
  ms_db_bell_heard --> Q
  n_db_hagen_rests --> s_fought
  p1 --> Q
  p1 --> s_heard
  p10 --> s_dry
  p11 --> s_dry
  p12 --> s_order
  p13 --> s_order
  p14 --> s_order
  p15 --> s_order
  p16 --> s_held
  p17 --> s_pit
  p18 --> s_fought
  p18 --> s_rests
  p19 --> s_fought
  p2 --> Q
  p2 --> s_heard
  p20 --> s_right
  p21 --> s_broken
  p22 --> s_sold
  p23 --> s_lost
  p24 --> s_lost
  p25 --> s_lost
  p26 --> s_lost
  p3 --> Q
  p3 --> s_heard
  p4 --> Q
  p4 --> s_heard
  p5 --> Q
  p6 --> Q
  p7 --> s_rope
  p8 --> s_rope
  p9 --> s_rope
  s_broken -. "db_bell_broken" .-> p25
  s_dry ==> z1
  s_fought -. "db_hagen_done" .-> p20
  s_fought -. "db_hagen_done" .-> p21
  s_fought -. "db_hagen_done" .-> p22
  s_fought -. "db_hagen_done" .-> p24
  s_right -. "db_bell_right" .-> p25
```

## 시작 조건

**`db_bell_heard`**

- 대화 [db_arrive/bell](../04_Dialogue_Database/db_arrive.md#node-bell) 선택지 1 「(물 밑을 살펴보기로 한다)」 · `data/dialogues/db_arrive.json:12`
- 대화 [db_folk/a2](../04_Dialogue_Database/db_folk.md#node-a2) 선택지 1 「(물 쪽을 한 번 돌아본다)」 · `data/dialogues/db_folk.json:10`
- 대화 [db_oda/ask](../04_Dialogue_Database/db_oda.md#node-ask) 선택지 1 「손잡이부터 찾아올게요.」 (조건 꺼짐(`db_lower_dry`)) · `data/dialogues/db_oda.json:26`
- 대화 [db_pim/who](../04_Dialogue_Database/db_pim.md#node-who) 선택지 1 「아직도 하고 있다고… 그럴 수도 있겠다.」 · `data/dialogues/db_pim.json:10`
- 대화 [dead_wet_walker/a0](../04_Dialogue_Database/dead_wet_walker.md#node-a0) 「왜 물에서 걸어 나왔어요?」 (조건 꺼짐(`dead_wet_walker_q0`)) · `data/dialogues/dead_wet_walker.json:16`

**(맵 방문 `drowned_bells` 그리고 `db_met_oda`)**

- 맵 [종골](../02_World_and_Maps/drowned_bells.md) (맵 방문) · `data/maps/drowned_bells.json:1`

**(맵 방문 `drowned_bells` 그리고 `db_met_oda`)**

- 대화 [db_oda/bye](../04_Dialogue_Database/db_oda.md#node-bye) 「다녀올게요.」 · `data/dialogues/db_oda.json:56`

## 단계와 풀이 길

### heard

일지 글: 물 밑의 종소리를 들었다. 둑의 수문을 열면 아랫마을이 드러난다.

영어: We heard the bell beneath the water. Opening the sluice on the dam will bare the lower village.

조건: 깃발 `db_bell_heard`

- 대화 [db_arrive/bell](../04_Dialogue_Database/db_arrive.md#node-bell) 선택지 1 「(물 밑을 살펴보기로 한다)」 → [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard) · `data/dialogues/db_arrive.json:12`
- 대화 [db_folk/a2](../04_Dialogue_Database/db_folk.md#node-a2) 선택지 1 「(물 쪽을 한 번 돌아본다)」 → [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard) · `data/dialogues/db_folk.json:10`
- 대화 [db_oda/ask](../04_Dialogue_Database/db_oda.md#node-ask) 선택지 1 「손잡이부터 찾아올게요.」 (조건 꺼짐(`db_lower_dry`)) → [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard) · `data/dialogues/db_oda.json:26`
- 대화 [db_pim/who](../04_Dialogue_Database/db_pim.md#node-who) 선택지 1 「아직도 하고 있다고… 그럴 수도 있겠다.」 → [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard) · `data/dialogues/db_pim.json:10`
- 대화 [dead_wet_walker/a0](../04_Dialogue_Database/dead_wet_walker.md#node-a0) 「왜 물에서 걸어 나왔어요?」 (조건 꺼짐(`dead_wet_walker_q0`)) → [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard) · `data/dialogues/dead_wet_walker.json:16`
- 시뮬레이션에서 켜짐: side, side_fight

### rope

일지 글: 북서 채석장의 밧줄이 종루로 이어진다. 물을 빼지 않아도 위에서 들어갈 수 있다.

영어: The rope from the old quarry leads to the belfry. There's a way in from above without draining the water.

조건: (깃발 `db_pim_rope` 또는 대화 태그 `db_pim_rope`)

- 대화 [db_pim/way](../04_Dialogue_Database/db_pim.md#node-way) 선택지 1 「부두에서 공방으로 가는 밧줄도 네 솜씨구나.」 → [`db_pim_rope`](../10_World_State_and_Flags/flags_def.md#db_pim_rope) · `data/dialogues/db_pim.json:11`
- 대화 [db_pim/way](../04_Dialogue_Database/db_pim.md#node-way) 선택지 2 「너 거길 혼자 올라갔어? 다음엔 어른이랑 가.」 → [`db_pim_rope`](../10_World_State_and_Flags/flags_def.md#db_pim_rope) · `data/dialogues/db_pim.json:11`
- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 닳은 밧줄 고리 `quarry_marks` (살펴보기 성공) → [`db_pim_rope`](../10_World_State_and_Flags/flags_def.md#db_pim_rope) · `data/maps/drowned_bells.json:493`
- 시뮬레이션에서 켜짐: side, side_fight
- 대화 [db_pim/way](../04_Dialogue_Database/db_pim.md#node-way) 선택지 1 「부두에서 공방으로 가는 밧줄도 네 솜씨구나.」 → [`db_pim_rope`](../10_World_State_and_Flags/flags_def.md#db_pim_rope) · `data/dialogues/db_pim.json:11`
- 대화 [db_pim/way](../04_Dialogue_Database/db_pim.md#node-way) 선택지 2 「너 거길 혼자 올라갔어? 다음엔 어른이랑 가.」 → [`db_pim_rope`](../10_World_State_and_Flags/flags_def.md#db_pim_rope) · `data/dialogues/db_pim.json:11`
- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 닳은 밧줄 고리 `quarry_marks` (살펴보기 성공) → [`db_pim_rope`](../10_World_State_and_Flags/flags_def.md#db_pim_rope) · `data/maps/drowned_bells.json:493`
- 시뮬레이션에서 켜짐: side, side_fight

### dry

일지 글: 아랫마을의 물이 빠졌다. 종 구덩이는 아직 잠겨 있다. 물길은 공방 지하로 이어진다.

영어: The lower village is drained. The bell pit is still flooded. Its culvert runs from the foundry cellar.

조건: 깃발 `db_lower_dry`

- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch` (조건 `db_handle` 그리고 꺼짐(`db_lower_dry`); 장치 작동) → [`db_lower_dry`](../10_World_State_and_Flags/flags_def.md#db_lower_dry) · `data/maps/drowned_bells.json:251`
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_gear` (조건 꺼짐(`db_lower_dry`); 장치 작동) → [`db_lower_dry`](../10_World_State_and_Flags/flags_def.md#db_lower_dry) · `data/maps/drowned_bells.json:269`
- 시뮬레이션에서 켜짐: side, side_fight

### order

일지 글: 조율종 넷을 차례대로 울려 공방 지하의 금고를 열었다.

영어: We rang the four tuning bells in order and opened the vault beneath the foundry.

조건: 깃발 `db_vault_open`

- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `tune_cracked` (장치 작동(순서 3.0/4.0번째)) → [`db_vault_open`](../10_World_State_and_Flags/flags_def.md#db_vault_open) · `data/maps/drowned_bells.json:1077`
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `tune_small` (장치 작동(순서 1.0/4.0번째)) → [`db_vault_open`](../10_World_State_and_Flags/flags_def.md#db_vault_open) · `data/maps/drowned_bells.json:1102`
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `tune_mute` (장치 작동(순서 4.0/4.0번째)) → [`db_vault_open`](../10_World_State_and_Flags/flags_def.md#db_vault_open) · `data/maps/drowned_bells.json:1127`
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `tune_great` (장치 작동(순서 2.0/4.0번째)) → [`db_vault_open`](../10_World_State_and_Flags/flags_def.md#db_vault_open) · `data/maps/drowned_bells.json:1152`

### held

일지 글: 종루에서 종을 울리고 물속의 것들을 버텨 냈다.

영어: We rang the bell from the belfry and held against what came.

조건: 깃발 `db_tower_held`

- [종골](../02_World_and_Maps/drowned_bells.md) 버티기 전투 `belfry` (4라운드 버팀 또는 전멸) → [`db_tower_held`](../10_World_State_and_Flags/flags_def.md#db_tower_held) · `data/maps/drowned_bells.json:645`
- 시뮬레이션에서 켜짐: side, side_fight

### pit

일지 글: 종 구덩이의 물이 빠졌다.

영어: The bell pit is drained.

조건: 깃발 `db_pit_dry`

- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `pit_valve` (장치 작동) → [`db_pit_dry`](../10_World_State_and_Flags/flags_def.md#db_pit_dry) · `data/maps/drowned_bells.json:1279`
- 시뮬레이션에서 켜짐: side, side_fight

### rests

일지 글: 하겐이 종에 등을 대고 잠들었다. 싸우지 않았다.

영어: Hagen fell asleep with his back to the bell. There was no fight.

조건: 깃발 `db_hagen_rests`

- 대화 [db_hagen/peace](../04_Dialogue_Database/db_hagen.md#node-peace) 선택지 1 「(눈을 감겨 준다)」 (조건 `db_oda_confessed`) → [`db_hagen_rests`](../10_World_State_and_Flags/flags_def.md#db_hagen_rests) · `data/dialogues/db_hagen.json:26`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +110(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side

### fought

일지 글: 하겐을 쓰러뜨렸다. 종은 멎었다.

영어: We struck Hagen down. The bell has stopped.

조건: (깃발 `db_hagen_done` 그리고 아님 깃발 `db_hagen_rests`)

- 대화 [db_hagen/peace](../04_Dialogue_Database/db_hagen.md#node-peace) 선택지 1 「(눈을 감겨 준다)」 (조건 `db_oda_confessed`) → [`db_hagen_done`](../10_World_State_and_Flags/flags_def.md#db_hagen_done) · `data/dialogues/db_hagen.json:26`
- [종골](../02_World_and_Maps/drowned_bells.md)의 [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md)(`hagen_rote`) (조건 꺼짐(`db_hagen_done`); `hagen_rote` 죽음(death_flags)) → [`db_hagen_done`](../10_World_State_and_Flags/flags_def.md#db_hagen_done) · `data/maps/drowned_bells.json:153`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +110(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight
- `db_hagen_rests`이(가) 꺼져 있어야 한다

### right — 완료

일지 글: 종을 바로 세워 한 번 울렸다. 마을 사람들이 쉰둘의 이름을 불렀다.

영어: We righted the bell and rang it once. The village called out fifty-two names.

조건: 깃발 `db_bell_right`

- 대화 [db_pim_bell/right](../04_Dialogue_Database/db_pim_bell.md#node-right) 선택지 1 「(이름을 듣는다)」 → [`db_bell_right`](../10_World_State_and_Flags/flags_def.md#db_bell_right) · `data/dialogues/db_pim_bell.json:11`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +75(맵별 배율 적용); 아이템 얻음: 저녁 종 목걸이 ×1
- 시뮬레이션에서 켜짐: side, side_fight

### broken — 완료

일지 글: 종을 깨뜨렸다. 하겐이 떼려던 추를 가져왔다.

영어: We broke the bell and carried off the clapper Hagen had tried to pull.

조건: 깃발 `db_bell_broken`

- 대화 [db_pim_bell/broken](../04_Dialogue_Database/db_pim_bell.md#node-broken) 선택지 1 「(종추를 집어 든다)」 → [`db_bell_broken`](../10_World_State_and_Flags/flags_def.md#db_bell_broken) · `data/dialogues/db_pim_bell.json:12`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +75(맵별 배율 적용); 아이템 얻음: 종추 망치 ×1

### sold — 완료

일지 글: 종을 인양꾼에게 넘겼다. 말뚝마을은 비었다.

영어: We sold the bell to the salvagers. The stilt village stands empty.

조건: 깃발 `db_bell_sold`

- 대화 [db_pim_bell/sell](../04_Dialogue_Database/db_pim_bell.md#node-sell) 선택지 1 「(돈을 받는다)」 (조건 (`db_salvage_deal` 또는 `db_salvage_bought` 또는 `db_salvage_cowed`)) → [`db_bell_sold`](../10_World_State_and_Flags/flags_def.md#db_bell_sold) · `data/dialogues/db_pim_bell.json:13`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +75(맵별 배율 적용); 금화 +260; 아이템 얻음: 종 가루 ×3

### lost — 실패

일지 글: 핌이 죽었다. 물 밑의 종을 어떻게 할지 정할 사람이 없다.

영어: Pim is dead. No one is left to settle what becomes of the bell.

조건: 깃발 `dead_pim`

- [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`) (조건 꺼짐(`db_hagen_done`) 그리고 꺼짐(`dead_pim`); `pim` 죽음) → [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim) · `data/maps/drowned_bells.json:67`
- [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) (조건 `db_hagen_done` 그리고 꺼짐(`db_bell_right`) 그리고 꺼짐(`db_bell_broken`) 그리고 꺼짐(`db_bell_sold`) 그리고 꺼짐(`dead_pim`); `pim_pit` 죽음) → [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim) · `data/maps/drowned_bells.json:80`
- [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`) (조건 (`db_bell_right` 또는 `db_bell_broken`) 그리고 꺼짐(`dead_pim`); `pim_after` 죽음) → [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim) · `data/maps/drowned_bells.json:93`
- [하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_runner`) (조건 `db_pim_leaves` 그리고 꺼짐(`dead_pim`); `pim_runner` 죽음) → [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim) · `data/maps/lent_market.json:341`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`db_bell_broken`](../10_World_State_and_Flags/flags_def.md#db_bell_broken) | `db_bell_right`, `db_bell_sold` |
| [`db_bell_right`](../10_World_State_and_Flags/flags_def.md#db_bell_right) | `db_bell_broken`, `db_bell_sold` |
| [`db_bell_sold`](../10_World_State_and_Flags/flags_def.md#db_bell_sold) | `db_bell_broken`, `db_bell_right` |
| [`db_hagen_done`](../10_World_State_and_Flags/flags_def.md#db_hagen_done) | `db_hagen_rests` |
| [`db_oda_left`](../10_World_State_and_Flags/flags_def.md#db_oda_left) | `db_met_oda` |
| [`dead_oda_belm`](../10_World_State_and_Flags/flags_def.md#dead_oda_belm) | `db_met_oda` |
| [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim) | `db_bell_broken`, `db_bell_right`, `db_bell_sold` |

## 결과가 바꾸는 것

**`db_bell_heard`** (단계 heard)

- 대화 [db_pim/greet2](../04_Dialogue_Database/db_pim.md#node-greet2) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md) 맵 변화 `db_bell_heard` — 맵 변화: mark

**`db_lower_dry`** (단계 dry)

- 대화 [db_oda/again](../04_Dialogue_Database/db_oda.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_0`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_1`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_2`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_3`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md)의 종 울리는 망자(`drowned_4`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch` — 장치 사용 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_gear` — 장치 사용 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md) 물 `lower` — 물이 빠지는 조건
- [종골](../02_World_and_Maps/drowned_bells.md) 화면 `mood6` — 빛과 색이 바뀜
- 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 dealt (완료)
- 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 done (완료)

**`db_vault_open`** (단계 order)

- [종골](../02_World_and_Maps/drowned_bells.md) 맵 변화 `db_vault_open` — 맵 변화: unlock

**`db_tower_held`** (단계 held)

- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_2`) — 인물·적 등장 조건(꺼져 있어야 함)

**`db_pit_dry`** (단계 pit)

- [종골](../02_World_and_Maps/drowned_bells.md) 맵 변화 `db_pit_dry` — 맵 변화: mark
- [종골](../02_World_and_Maps/drowned_bells.md) 물 `pit` — 물이 빠지는 조건

**`db_hagen_rests`** (단계 rests)

- 대화 [db_hagen](../04_Dialogue_Database/db_hagen.md) — 대화 뒤 한마디 조건(torvan)
- 대화 [db_hagen](../04_Dialogue_Database/db_hagen.md) — 대화 뒤 한마디 조건(bruna)
- 사건 장부 `d_db_hagen_rests` — 사건 장부

**`db_hagen_done`** (단계 fought)

- 대화 [db_arrive](../04_Dialogue_Database/db_arrive.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [db_hagen](../04_Dialogue_Database/db_hagen.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [db_oda](../04_Dialogue_Database/db_oda.md) — 시작 노드 갈림(quiet)
- [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`) — 인물·적 등장 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md)의 [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md)(`hagen_rote`) — 인물·적 등장 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`pit_drowned_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`pit_drowned_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 종 울리는 망자(`pit_crier`) — 인물·적 등장 조건(꺼져 있어야 함)
- 마을 사람 말 `gossip_drowned_bells_10` — 마을 사람 말(꺼져 있어야 함)
- 마을 사람 말 `gossip_drowned_bells_11` — 마을 사람 말

**`db_hagen_rests`** (단계 fought)

- 대화 [db_hagen](../04_Dialogue_Database/db_hagen.md) — 대화 뒤 한마디 조건(torvan)
- 대화 [db_hagen](../04_Dialogue_Database/db_hagen.md) — 대화 뒤 한마디 조건(bruna)
- 사건 장부 `d_db_hagen_rests` — 사건 장부

**`db_bell_right`** (단계 right)

- 대화 [db_folk](../04_Dialogue_Database/db_folk.md) — 시작 노드 갈림(b)
- 대화 [db_pim_bell](../04_Dialogue_Database/db_pim_bell.md) — 대화 뒤 한마디 조건(iren)
- 대화 [db_renna](../04_Dialogue_Database/db_renna.md) — 시작 노드 갈림(calm)
- [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`) — 인물·적 등장 조건
- 에필로그 `byroads/db_bell` — 에필로그 장면
- 종 `bell_6` — 종소식 조건
- 상점 `shop_stilts` — 상점 특별 물건(tidecallers_robe)
- 조우 `gn_top_echoes` — 증원·도움 조건

**`db_bell_broken`** (단계 broken)

- 대화 [db_folk](../04_Dialogue_Database/db_folk.md) — 시작 노드 갈림(b)
- 대화 [db_renna](../04_Dialogue_Database/db_renna.md) — 시작 노드 갈림(calm)
- [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`) — 인물·적 등장 조건
- 종 `bell_6` — 종소식 조건

**`db_bell_sold`** (단계 sold)

- 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 시작 노드 갈림(sold)
- 대화 [db_pim_bell](../04_Dialogue_Database/db_pim_bell.md) — 대화 뒤 한마디 조건(orso)
- [종골](../02_World_and_Maps/drowned_bells.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna`) — 인물·적 등장 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 [그물 깁는 사람](../03_NPC_Database/drowned_bells__folk_0.md)(`folk_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 [늙은 어부](../03_NPC_Database/drowned_bells__folk_1.md)(`folk_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 사건 장부 `d_db_bell_sold` — 사건 장부

**`dead_pim`** (단계 lost)

- [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`) — 인물·적 등장 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_runner`) — 인물·적 등장 조건(꺼져 있어야 함)
- 이름의 책 `pim` — 이름의 책에 적힘

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [건져 올린 몫](../05_Quest_Database/sq_salvage.md) | `db_lower_dry` — 퀘스트 단계 dealt (완료)<br>`db_lower_dry` — 퀘스트 단계 done (완료) |

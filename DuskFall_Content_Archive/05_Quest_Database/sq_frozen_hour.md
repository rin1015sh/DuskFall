# 겨울의 한 시각 (sq_frozen_hour)

> 멈춘 들판 북쪽의 여울에 겨울의 한 시각이 열다섯 해째 걸려 있다. 나룻배 하나가 그 안에 갇혔다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | One Hour of Winter |
| 영어 설명 | North of the Amber Fields, one hour of winter has been caught on a ford for fifteen years, and a ferry is trapped inside it. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [나루터의 엘케](../03_NPC_Database/ff_elke.md), [서리 거인 흐루나](../03_NPC_Database/ff_hruna.md) |
| 관련 인물 | [나루터의 엘케](../03_NPC_Database/ff_elke.md), [서리 거인 흐루나](../03_NPC_Database/ff_hruna.md), [보모 할멈 뭅](../03_NPC_Database/ff_mup.md), [레모라즈](../03_NPC_Database/ff_worm.md) |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 끝나는 단계 | `thaw`, `left` |
| 실패 단계 | `lost` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 시뮬레이션 길에서는 완료되지 않음(정적 분석만) |
| 원본 | `data/content/regions/frozen_ford_quests.json:5` |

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
  Q(["퀘스트 시작<br/>겨울의 한 시각"])
  p1["나루터의 엘케<br/>대화 ff_elke/greet"]:::src
  p2["서리 거인 흐루나<br/>대화 ff_hruna/greet"]:::src
  s_elke["엘케의 남편이 얼음 속 나룻배에 있다. 강의 화로 셋을 피우면…"]
  s_order["화로는 아래쪽부터 위쪽으로 피운다. 물이 갈 데부터 만들어야 …"]
  p3["얼어붙은 여울 살펴보기 나루터 말뚝의 눈금  ford_notc…"]:::src
  s_fuel["화로에 넣을 땔감을 구했다."]
  p4["나루터의 엘케<br/>대화 ff_elke/bed<br/>그 침대를 쓸게요."]:::src
  p5["보모 할멈 뭅<br/>대화 ff_mup/coal_yes<br/>숯이 있으면 조금만 나눠 줘요."]:::src
  s_hruna["서리 거인 흐루나가 얼음을 지킨다. 얼음 밑에 남편과 아이가 …"]
  s_worm["얼음 밑 굴에서 뜨거운 것이 자고 있다. 거인 가족의 얼음이 …"]
  p6["얼어붙은 여울 살펴보기 녹아내리는 벽  worm_glow "]:::src
  s_worm_dead["얼음을 녹이던 벌레가 죽었다."]
  p7["얼어붙은 여울의 레모라즈( ff_worm )<br/> ff_worm  죽음(death_flags…"]:::src
  s_lit["화로 셋이 모두 탄다. 엘케에게 알린다."]
  p8["얼어붙은 여울 물체·장치  brazier_low <br/>장치 작동(순서 1.0/3.0번째)"]:::src
  p9["얼어붙은 여울 물체·장치  brazier_mid <br/>장치 작동(순서 2.0/3.0번째)"]:::src
  p10["얼어붙은 여울 물체·장치  brazier_up <br/>장치 작동(순서 3.0/3.0번째)"]:::src
  s_thaw(["완료<br/>강이 풀렸다. 겨울의 한 시각이 지나갔다."]):::done
  p11["나루터의 엘케<br/>대화 ff_elke/go2<br/>(식은 빵을 손에 들려 준다)"]:::src
  s_left(["완료<br/>엘케는 얼음을 그대로 두기로 했다."]):::done
  p12["나루터의 엘케<br/>대화 ff_elke/stay<br/>무서우면 이대로 두어도 돼요."]:::src
  n_ff_thaw{{"ff_thaw 꺼져 있음"}}
  s_lost(["실패<br/>엘케가 죽었다. 배를 기다리는 사람이 없다."]):::fail
  p13["얼어붙은 여울의 나루터의 엘케( elke )<br/> elke  죽음"]:::src
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  n_ff_thaw --> s_left
  n_ff_thaw --> s_lost
  p1 --> Q
  p1 --> s_elke
  p10 --> s_lit
  p11 --> s_thaw
  p12 --> s_left
  p13 --> s_lost
  p2 --> Q
  p2 --> s_hruna
  p3 --> s_order
  p4 --> s_fuel
  p5 --> s_fuel
  p6 --> s_worm
  p7 --> s_worm_dead
  p8 --> s_lit
  p9 --> s_lit
  s_fuel -. "ff_fuel" .-> p10
  s_fuel -. "ff_fuel" .-> p8
  s_fuel -. "ff_fuel" .-> p9
```

## 시작 조건

**`ff_elke_met`**

- 대화 [ff_elke/greet](../04_Dialogue_Database/ff_elke.md#node-greet) · `data/dialogues/ff_elke.json:10`

**`ff_hruna_met`**

- 대화 [ff_hruna/greet](../04_Dialogue_Database/ff_hruna.md#node-greet) · `data/dialogues/ff_hruna.json:10`

## 단계와 풀이 길

### elke

일지 글: 엘케의 남편이 얼음 속 나룻배에 있다. 강의 화로 셋을 피우면 얼음이 풀린다.

영어: Elke's husband is on the ferry in the ice. Lighting the three braziers on the river will break it.

조건: 깃발 `ff_elke_met`

- 대화 [ff_elke/greet](../04_Dialogue_Database/ff_elke.md#node-greet) → [`ff_elke_met`](../10_World_State_and_Flags/flags_def.md#ff_elke_met) · `data/dialogues/ff_elke.json:10`
- 시뮬레이션에서 켜짐: side, side_fight

### order

일지 글: 화로는 아래쪽부터 위쪽으로 피운다. 물이 갈 데부터 만들어야 한다.

영어: Light the braziers from downstream up. The water needs somewhere to go first.

조건: 대화 태그 `ff_order`

- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 살펴보기 나루터 말뚝의 눈금 `ford_notches` (살펴보기 성공) → [`ff_order`](../10_World_State_and_Flags/flags_def.md#ff_order) · `data/maps/frozen_ford.json:532`

### fuel

일지 글: 화로에 넣을 땔감을 구했다.

영어: Got something to burn in the braziers.

조건: 깃발 `ff_fuel`

- 대화 [ff_elke/bed](../04_Dialogue_Database/ff_elke.md#node-bed) 「그 침대를 쓸게요.」 (조건 꺼짐(`ff_fuel`)) → [`ff_fuel`](../10_World_State_and_Flags/flags_def.md#ff_fuel) · `data/dialogues/ff_elke.json:17`
- 대화 [ff_mup/coal_yes](../04_Dialogue_Database/ff_mup.md#node-coal_yes) 「숯이 있으면 조금만 나눠 줘요.」 (조건 (`cw_deal` 또는 `cw_drove` 또는 `cw_sent_half`) 그리고 꺼짐(`ff_fuel`)) → [`ff_fuel`](../10_World_State_and_Flags/flags_def.md#ff_fuel) · `data/dialogues/ff_mup.json:13`
- 시뮬레이션에서 켜짐: side, side_fight

### hruna

일지 글: 서리 거인 흐루나가 얼음을 지킨다. 얼음 밑에 남편과 아이가 있다.

영어: Hruna, a frost giant, is guarding the ice. Her husband and child are beneath it.

조건: 깃발 `ff_hruna_met`

- 대화 [ff_hruna/greet](../04_Dialogue_Database/ff_hruna.md#node-greet) → [`ff_hruna_met`](../10_World_State_and_Flags/flags_def.md#ff_hruna_met) · `data/dialogues/ff_hruna.json:10`
- 시뮬레이션에서 켜짐: side, side_fight

### worm

일지 글: 얼음 밑 굴에서 뜨거운 것이 자고 있다. 거인 가족의 얼음이 밑에서부터 녹는다.

영어: Something hot is asleep under the ice. It's melting the giants' ice from below.

조건: 대화 태그 `ff_worm_seen`

- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 살펴보기 녹아내리는 벽 `worm_glow` (살펴보기 성공) → [`ff_worm_seen`](../10_World_State_and_Flags/flags_def.md#ff_worm_seen) · `data/maps/frozen_ford.json:600`

### worm_dead

일지 글: 얼음을 녹이던 벌레가 죽었다.

영어: The worm that was melting the ice is dead.

조건: 깃발 `ff_worm_dead`

- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [레모라즈](../03_NPC_Database/ff_worm.md)(`ff_worm`) (조건 꺼짐(`ff_thaw`); `ff_worm` 죽음(death_flags)) → [`ff_worm_dead`](../10_World_State_and_Flags/flags_def.md#ff_worm_dead) · `data/maps/frozen_ford.json:193`
- 시뮬레이션에서 켜짐: side, side_fight

### lit

일지 글: 화로 셋이 모두 탄다. 엘케에게 알린다.

영어: All three braziers are burning. Tell Elke.

조건: 깃발 `ff_lit`

- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_low` (조건 `ff_fuel` 그리고 (`ff_hruna_yes` 또는 `dead_ff_hruna`); 장치 작동(순서 1.0/3.0번째)) → [`ff_lit`](../10_World_State_and_Flags/flags_def.md#ff_lit) · `data/maps/frozen_ford.json:398`
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_mid` (조건 `ff_fuel` 그리고 (`ff_hruna_yes` 또는 `dead_ff_hruna`); 장치 작동(순서 2.0/3.0번째)) → [`ff_lit`](../10_World_State_and_Flags/flags_def.md#ff_lit) · `data/maps/frozen_ford.json:432`
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_up` (조건 `ff_fuel` 그리고 (`ff_hruna_yes` 또는 `dead_ff_hruna`); 장치 작동(순서 3.0/3.0번째)) → [`ff_lit`](../10_World_State_and_Flags/flags_def.md#ff_lit) · `data/maps/frozen_ford.json:466`

### thaw — 완료

일지 글: 강이 풀렸다. 겨울의 한 시각이 지나갔다.

영어: The river has broken. The hour has passed.

조건: 깃발 `ff_thaw`

- 대화 [ff_elke/go2](../04_Dialogue_Database/ff_elke.md#node-go2) 「(식은 빵을 손에 들려 준다)」 → [`ff_thaw`](../10_World_State_and_Flags/flags_def.md#ff_thaw) · `data/dialogues/ff_elke.json:22`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +150(맵별 배율 적용)

### left — 완료

일지 글: 엘케는 얼음을 그대로 두기로 했다.

영어: Elke chose to leave the ice as it is.

조건: (깃발 `ff_left` 그리고 아님 깃발 `ff_thaw`)

- 대화 [ff_elke/stay](../04_Dialogue_Database/ff_elke.md#node-stay) 「무서우면 이대로 두어도 돼요.」 → [`ff_left`](../10_World_State_and_Flags/flags_def.md#ff_left) · `data/dialogues/ff_elke.json:23`
- `ff_thaw`이(가) 꺼져 있어야 한다

### lost — 실패

일지 글: 엘케가 죽었다. 배를 기다리는 사람이 없다.

영어: Elke is dead. No one is waiting for the ferry now.

조건: (깃발 `dead_ff_elke` 그리고 아님 깃발 `ff_thaw`)

- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [나루터의 엘케](../03_NPC_Database/ff_elke.md)(`elke`) (조건 꺼짐(`dead_ff_elke`); `elke` 죽음) → [`dead_ff_elke`](../10_World_State_and_Flags/flags_def.md#dead_ff_elke) · `data/maps/frozen_ford.json:26`
- `ff_thaw`이(가) 꺼져 있어야 한다

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_ff_elke`](../10_World_State_and_Flags/flags_def.md#dead_ff_elke) | `ff_elke_met`, `ff_left`, `ff_thaw` |
| [`dead_ff_hruna`](../10_World_State_and_Flags/flags_def.md#dead_ff_hruna) | `ff_hruna_met` |
| [`ff_thaw`](../10_World_State_and_Flags/flags_def.md#ff_thaw) | `ff_worm_dead` |

## 결과가 바꾸는 것

**`ff_elke_met`** (단계 elke)

- 대화 [ff_elke](../04_Dialogue_Database/ff_elke.md) — 시작 노드 갈림(again)

**`ff_order`** (단계 order)

- 대화 [ff_hruna/doubt](../04_Dialogue_Database/ff_hruna.md#node-doubt) 선택지 2 — 선택지 조건

**`ff_fuel`** (단계 fuel)

- 대화 [ff_elke/how](../04_Dialogue_Database/ff_elke.md#node-how) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_elke/giant](../04_Dialogue_Database/ff_elke.md#node-giant) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_elke/again](../04_Dialogue_Database/ff_elke.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_low` — 장치 사용 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_mid` — 장치 사용 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_up` — 장치 사용 조건

**`ff_hruna_met`** (단계 hruna)

- 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md) — 시작 노드 갈림(family)

**`ff_worm_seen`** (단계 worm)

- 대화 [ff_hruna/family](../04_Dialogue_Database/ff_hruna.md#node-family) 선택지 3 — 선택지 조건
- 대화 [ff_hruna/deal](../04_Dialogue_Database/ff_hruna.md#node-deal) 선택지 1 — 선택지 조건

**`ff_worm_dead`** (단계 worm_dead)

- 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md) — 시작 노드 갈림(yes)
- 대화 [ff_hruna/family](../04_Dialogue_Database/ff_hruna.md#node-family) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_hruna/family](../04_Dialogue_Database/ff_hruna.md#node-family) 선택지 4 — 선택지 조건

**`ff_lit`** (단계 lit)

- 대화 [ff_elke](../04_Dialogue_Database/ff_elke.md) — 시작 노드 갈림(lit)

**`ff_thaw`** (단계 thaw)

- 대화 [ff_elke](../04_Dialogue_Database/ff_elke.md) — 시작 노드 갈림(after)
- 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md) — 시작 노드 갈림(after)
- 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(grown)
- 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(sulk)
- 대화 [ff_karak](../04_Dialogue_Database/ff_karak.md) — 시작 노드 갈림(spring)
- 대화 [ff_mup](../04_Dialogue_Database/ff_mup.md) — 시작 노드 갈림(spring)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [뱃사공 요스트](../03_NPC_Database/ff_jost.md)(`jost`) — 인물·적 등장 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [흐루나의 남편 오름](../03_NPC_Database/frozen_ford__ff_orm.md)(`ff_orm`) — 인물·적 등장 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 서리 망령(`ff_shade_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 서리 망령(`ff_shade_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 서리 망령(`ff_shade_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [레모라즈](../03_NPC_Database/ff_worm.md)(`ff_worm`) — 인물·적 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `jost_ice` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `rider_a` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `orm_ice` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `giant_child_ice` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `giant_child` — 굳은 사람·장면 인물 등장 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물 `river` — 물이 빠지는 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 화면 `mood2` — 빛과 색이 바뀜(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 화면 `mood3` — 빛과 색이 바뀜
- 에필로그 `byroads/ff_ferry` — 에필로그 장면
- 에필로그 `byroads/ff_name` — 에필로그 장면
- 에필로그 `byroads/ff_still` — 에필로그 장면(꺼져 있어야 함)

**`ff_left`** (단계 left)

- 대화 [ff_elke](../04_Dialogue_Database/ff_elke.md) — 시작 노드 갈림(lit)(꺼져 있어야 함)
- 대화 [ff_elke](../04_Dialogue_Database/ff_elke.md) — 시작 노드 갈림(left)
- 에필로그 `byroads/ff_still` — 에필로그 장면

**`ff_thaw`** (단계 left)

- 대화 [ff_elke](../04_Dialogue_Database/ff_elke.md) — 시작 노드 갈림(after)
- 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md) — 시작 노드 갈림(after)
- 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(grown)
- 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(sulk)
- 대화 [ff_karak](../04_Dialogue_Database/ff_karak.md) — 시작 노드 갈림(spring)
- 대화 [ff_mup](../04_Dialogue_Database/ff_mup.md) — 시작 노드 갈림(spring)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [뱃사공 요스트](../03_NPC_Database/ff_jost.md)(`jost`) — 인물·적 등장 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [흐루나의 남편 오름](../03_NPC_Database/frozen_ford__ff_orm.md)(`ff_orm`) — 인물·적 등장 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 서리 망령(`ff_shade_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 서리 망령(`ff_shade_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 서리 망령(`ff_shade_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [레모라즈](../03_NPC_Database/ff_worm.md)(`ff_worm`) — 인물·적 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `jost_ice` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `rider_a` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `orm_ice` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `giant_child_ice` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `giant_child` — 굳은 사람·장면 인물 등장 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물 `river` — 물이 빠지는 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 화면 `mood2` — 빛과 색이 바뀜(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 화면 `mood3` — 빛과 색이 바뀜
- 에필로그 `byroads/ff_ferry` — 에필로그 장면
- 에필로그 `byroads/ff_name` — 에필로그 장면
- 에필로그 `byroads/ff_still` — 에필로그 장면(꺼져 있어야 함)

**`dead_ff_elke`** (단계 lost)

- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [나루터의 엘케](../03_NPC_Database/ff_elke.md)(`elke`) — 인물·적 등장 조건(꺼져 있어야 함)

**`ff_thaw`** (단계 lost)

- 대화 [ff_elke](../04_Dialogue_Database/ff_elke.md) — 시작 노드 갈림(after)
- 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md) — 시작 노드 갈림(after)
- 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(grown)
- 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(sulk)
- 대화 [ff_karak](../04_Dialogue_Database/ff_karak.md) — 시작 노드 갈림(spring)
- 대화 [ff_mup](../04_Dialogue_Database/ff_mup.md) — 시작 노드 갈림(spring)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [뱃사공 요스트](../03_NPC_Database/ff_jost.md)(`jost`) — 인물·적 등장 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [흐루나의 남편 오름](../03_NPC_Database/frozen_ford__ff_orm.md)(`ff_orm`) — 인물·적 등장 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 서리 망령(`ff_shade_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 서리 망령(`ff_shade_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 서리 망령(`ff_shade_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [레모라즈](../03_NPC_Database/ff_worm.md)(`ff_worm`) — 인물·적 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `jost_ice` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `rider_a` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `orm_ice` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `giant_child_ice` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `giant_child` — 굳은 사람·장면 인물 등장 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물 `river` — 물이 빠지는 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 화면 `mood2` — 빛과 색이 바뀜(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 화면 `mood3` — 빛과 색이 바뀜
- 에필로그 `byroads/ff_ferry` — 에필로그 장면
- 에필로그 `byroads/ff_name` — 에필로그 장면
- 에필로그 `byroads/ff_still` — 에필로그 장면(꺼져 있어야 함)

# 해 없는 시험 (sq_sunless_trial)

> 올루네 사원 납골당 아래, 사제들이 한 번씩 거쳐 갔다는 네 개의 방.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Sunless Trial |
| 영어 설명 | Beneath the crypt of Olune's temple are four rooms that every priest once had to pass through. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | 인물이 아닌 사건·살펴보기로 시작 |
| 관련 인물 | — |
| 맵 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md), [해 없는 시험](../02_World_and_Maps/sunless_trial.md) |
| 끝나는 단계 | `prize` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 시뮬레이션 길에서는 완료되지 않음(정적 분석만) |
| 원본 | `data/content/quests.json:565` |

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
  Q(["퀘스트 시작<br/>해 없는 시험"])
  p1["대화 trial_stair/read<br/>(글자를 손으로 짚어 본다)"]:::src
  p2["맵 해 없는 시험<br/>맵 방문"]:::src
  s_stair["납골당의 우는 석상 뒤에 아래로 내려가는 계단이 있다. '해를…"]
  s_hub["방 넷에서 빛 조각을 하나씩 모으면 북쪽 문이 열린다. 방마다…"]
  s_shade["그림자 걷기를 마쳤다."]
  p3["해 없는 시험 물체·장치  tl_shard_shadow <br/>장치 작동"]:::src
  s_star["보이지 않는 바닥을 건넜다."]
  p4["해 없는 시험 물체·장치  tl_shard_star <br/>장치 작동"]:::src
  s_heavy["넷의 무게로 문을 열었다."]
  p5["해 없는 시험 물체·장치  tl_shard_weight <br/>장치 작동"]:::src
  s_self["거울 앞의 나를 지나왔다."]
  p6["해 없는 시험 물체·장치  tl_shard_mirror <br/>장치 작동"]:::src
  s_open["빛 조각 넷을 모두 모았다. 북쪽 문이 열렸다."]
  p7["해 없는 시험 물체·장치  tl_shard_shadow <br/>장치 작동(tl_shards 4개 모두)"]:::src
  p8["해 없는 시험 물체·장치  tl_shard_star <br/>장치 작동(tl_shards 4개 모두)"]:::src
  p9["해 없는 시험 물체·장치  tl_shard_weight <br/>장치 작동(tl_shards 4개 모두)"]:::src
  p10["해 없는 시험 물체·장치  tl_shard_mirror <br/>장치 작동(tl_shards 4개 모두)"]:::src
  s_prize(["완료<br/>제단에서 하나를 골랐다. 나머지는 다음 사람의 것이다."]):::done
  p11["대화 trial_end/got_starsilver_greatsword<br/>(대검을 든다)"]:::src
  p12["대화 trial_end/got_devout_censer_mace<br/>(철퇴를 든다)"]:::src
  p13["대화 trial_end/got_gloves_of_the_spirit_fist<br/>(장갑을 든다)"]:::src
  p14["대화 trial_end/got_staff_of_arcane_might<br/>(지팡이를 든다)"]:::src
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p14
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  p1 --> Q
  p1 --> s_stair
  p10 --> s_open
  p11 --> s_prize
  p12 --> s_prize
  p13 --> s_prize
  p14 --> s_prize
  p2 --> Q
  p2 --> s_hub
  p3 --> s_shade
  p4 --> s_star
  p5 --> s_heavy
  p6 --> s_self
  p7 --> s_open
  p8 --> s_open
  p9 --> s_open
```

## 시작 조건

**`tl_told`**

- 대화 [trial_stair/read](../04_Dialogue_Database/trial_stair.md#node-read) 「(글자를 손으로 짚어 본다)」 (조건 꺼짐(`tl_told`)) · `data/dialogues/trial_stair.json:11`

**맵 방문 `sunless_trial`**

- 맵 [해 없는 시험](../02_World_and_Maps/sunless_trial.md) (맵 방문) · `data/maps/sunless_trial.json:1`

## 단계와 풀이 길

### stair

일지 글: 납골당의 우는 석상 뒤에 아래로 내려가는 계단이 있다. '해를 두고 오라'고 적혀 있다.

영어: There's a stair going down behind the weeping statue in the crypt. It says to leave the sun behind.

조건: 깃발 `tl_told`

- 대화 [trial_stair/read](../04_Dialogue_Database/trial_stair.md#node-read) 「(글자를 손으로 짚어 본다)」 (조건 꺼짐(`tl_told`)) → [`tl_told`](../10_World_State_and_Flags/flags_stuv.md#tl_told) · `data/dialogues/trial_stair.json:11`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### hub

일지 글: 방 넷에서 빛 조각을 하나씩 모으면 북쪽 문이 열린다. 방마다 문 옆에 글이 적혀 있다.

영어: There's a shard of light in each of the four rooms. Gather all of them, and the north door will open. There's a verse beside the door to every room.

조건: 맵 방문 `sunless_trial`

- 맵 [해 없는 시험](../02_World_and_Maps/sunless_trial.md) (맵 방문) → `map:sunless_trial` · `data/maps/sunless_trial.json:1`

### shade

일지 글: 그림자 걷기를 마쳤다.

영어: Finished the Shadow Walk.

조건: 깃발 `tl_shade`

- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_shadow` (장치 작동) → [`tl_shade`](../10_World_State_and_Flags/flags_stuv.md#tl_shade) · `data/maps/sunless_trial.json:37`

### star

일지 글: 보이지 않는 바닥을 건넜다.

영어: Crossed the unseen floor.

조건: 깃발 `tl_star`

- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_star` (장치 작동) → [`tl_star`](../10_World_State_and_Flags/flags_stuv.md#tl_star) · `data/maps/sunless_trial.json:57`

### heavy

일지 글: 넷의 무게로 문을 열었다.

영어: Opened the grate with the weight of four.

조건: 깃발 `tl_heavy`

- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_weight` (장치 작동) → [`tl_heavy`](../10_World_State_and_Flags/flags_stuv.md#tl_heavy) · `data/maps/sunless_trial.json:74`

### self

일지 글: 거울 앞의 나를 지나왔다.

영어: Got past the one in the mirror.

조건: 깃발 `tl_self`

- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_mirror` (조건 `tl_mirror_done`; 장치 작동) → [`tl_self`](../10_World_State_and_Flags/flags_stuv.md#tl_self) · `data/maps/sunless_trial.json:105`

### open

일지 글: 빛 조각 넷을 모두 모았다. 북쪽 문이 열렸다.

영어: All four shards are gathered. The north door is open.

조건: 깃발 `tl_open`

- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_shadow` (장치 작동(tl_shards 4개 모두)) → [`tl_open`](../10_World_State_and_Flags/flags_stuv.md#tl_open) · `data/maps/sunless_trial.json:37`
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_star` (장치 작동(tl_shards 4개 모두)) → [`tl_open`](../10_World_State_and_Flags/flags_stuv.md#tl_open) · `data/maps/sunless_trial.json:57`
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_weight` (장치 작동(tl_shards 4개 모두)) → [`tl_open`](../10_World_State_and_Flags/flags_stuv.md#tl_open) · `data/maps/sunless_trial.json:74`
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_mirror` (조건 `tl_mirror_done`; 장치 작동(tl_shards 4개 모두)) → [`tl_open`](../10_World_State_and_Flags/flags_stuv.md#tl_open) · `data/maps/sunless_trial.json:105`

### prize — 완료

일지 글: 제단에서 하나를 골랐다. 나머지는 다음 사람의 것이다.

영어: Took one thing from the altar. The rest belong to whoever comes next.

조건: 깃발 `tl_prize`

- 대화 [trial_end/got_starsilver_greatsword](../04_Dialogue_Database/trial_end.md#node-got_starsilver_greatsword) 「(대검을 든다)」 → [`tl_prize`](../10_World_State_and_Flags/flags_stuv.md#tl_prize) · `data/dialogues/trial_end.json:13`
- 대화 [trial_end/got_devout_censer_mace](../04_Dialogue_Database/trial_end.md#node-got_devout_censer_mace) 「(철퇴를 든다)」 → [`tl_prize`](../10_World_State_and_Flags/flags_stuv.md#tl_prize) · `data/dialogues/trial_end.json:14`
- 대화 [trial_end/got_gloves_of_the_spirit_fist](../04_Dialogue_Database/trial_end.md#node-got_gloves_of_the_spirit_fist) 「(장갑을 든다)」 → [`tl_prize`](../10_World_State_and_Flags/flags_stuv.md#tl_prize) · `data/dialogues/trial_end.json:15`
- 대화 [trial_end/got_staff_of_arcane_might](../04_Dialogue_Database/trial_end.md#node-got_staff_of_arcane_might) 「(지팡이를 든다)」 → [`tl_prize`](../10_World_State_and_Flags/flags_stuv.md#tl_prize) · `data/dialogues/trial_end.json:16`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +400(맵별 배율 적용); 아이템 얻음: 별은 대검 ×1; 아이템 얻음: 비전 위력 지팡이 ×1; 아이템 얻음: 헌신의 향로 철퇴 ×1; 아이템 얻음: 혼 주먹 장갑 ×1

## 결과가 바꾸는 것

**`tl_told`** (단계 stair)

- 대화 [trial_stair](../04_Dialogue_Database/trial_stair.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [trial_stair/greet](../04_Dialogue_Database/trial_stair.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)

**`tl_shade`** (단계 shade)

- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover0_tl_lamp_a_pool` — 움직이는 배경이 나타남(꺼져 있어야 함)
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover1_tl_lamp_a` — 움직이는 배경이 나타남(꺼져 있어야 함)
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover2_tl_lamp_b_pool` — 움직이는 배경이 나타남(꺼져 있어야 함)
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover3_tl_lamp_b` — 움직이는 배경이 나타남(꺼져 있어야 함)
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover4_tl_lamp_c_pool` — 움직이는 배경이 나타남(꺼져 있어야 함)
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover5_tl_lamp_c` — 움직이는 배경이 나타남(꺼져 있어야 함)
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover22_halo` — 움직이는 배경이 나타남

**`tl_star`** (단계 star)

- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover8_tl_step_33_22` — 움직이는 배경이 나타남
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover9_tl_step_33_21` — 움직이는 배경이 나타남
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover10_tl_step_34_20` — 움직이는 배경이 나타남
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover11_tl_step_35_20` — 움직이는 배경이 나타남
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover12_tl_step_36_19` — 움직이는 배경이 나타남
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover13_tl_step_37_19` — 움직이는 배경이 나타남
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover14_tl_step_38_20` — 움직이는 배경이 나타남
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover15_tl_step_39_20` — 움직이는 배경이 나타남
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover16_tl_step_40_19` — 움직이는 배경이 나타남
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover17_tl_step_40_18` — 움직이는 배경이 나타남
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover18_tl_step_39_17` — 움직이는 배경이 나타남
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover19_tl_step_38_17` — 움직이는 배경이 나타남
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover20_tl_step_37_16` — 움직이는 배경이 나타남
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover21_tl_step_37_15` — 움직이는 배경이 나타남
- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover23_halo` — 움직이는 배경이 나타남

**`tl_heavy`** (단계 heavy)

- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover24_halo` — 움직이는 배경이 나타남

**`tl_self`** (단계 self)

- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover25_halo` — 움직이는 배경이 나타남

**`tl_open`** (단계 open)

- [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 맵 변화 `tl_open` — 맵 변화: link, mark

**`tl_prize`** (단계 prize)

- 대화 [trial_end](../04_Dialogue_Database/trial_end.md) — 구역 진입 대화 조건(꺼져 있어야 함)

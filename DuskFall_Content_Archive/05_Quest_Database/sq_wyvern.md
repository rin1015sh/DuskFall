# 벼랑의 그림자 (sq_wyvern)

> 푸른 와이번이 열흘째 계단을 뒤진다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Shadow on the Cliff |
| 영어 설명 | For ten days a blue wyvern has been searching the stairs. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [사냥꾼 게르트](../03_NPC_Database/nh_gert.md), [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md) |
| 관련 인물 | [사냥꾼 게르트](../03_NPC_Database/nh_gert.md), [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md) |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 끝나는 단계 | `slain_nest`, `slain_bait`, `left` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/noonhold_quests.json:6` |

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
  Q(["퀘스트 시작<br/>벼랑의 그림자"])
  p1["사냥꾼 게르트<br/>대화 nh_gert/bye<br/>다녀올게요."]:::src
  p2["한낮 수도원 살펴보기 피 묻은 벼랑길  blood_steps "]:::src
  p3["한낮 수도원 살펴보기 피 묻은 벼랑길  blood_steps "]:::src
  p4["한낮 수도원 살펴보기 부러진 활  broken_bow "]:::src
  p5["한낮 수도원 살펴보기 부러진 활  broken_bow "]:::src
  p6["한낮 수도원 살펴보기 빈 둥지  nest_scrape "]:::src
  p7["한낮 수도원 살펴보기 빈 둥지  nest_scrape "]:::src
  p8["사냥꾼 게르트<br/>대화 nh_gert/how 1번<br/>염소 좀 빌릴게요."]:::src
  p9["한낮 수도원 물체·장치  egg_cradle <br/>장치 작동"]:::src
  p10["한낮 수도원의 벼랑의 푸른 어미( wyvern_mother )<br/> wyvern_mother  죽음(death…"]:::src
  p11["한낮 수도원의 벼랑의 푸른 어미( wyvern_baited )<br/> wyvern_baited  죽음(death…"]:::src
  s_trail["벼랑길에 염소를 끌고 간 자국과 부러진 활이 있다. 날개 달린…"]
  s_bait["게르트가 미끼 말뚝과 괴어 놓은 바위 둘을 알려 주었다."]
  s_stolen["둥지의 알이 없어졌다. 샌들 자국이 있다. 샌들을 신는 것은 …"]
  s_egg["수도원 숙사에서 알을 찾았다. 살아 있다. 어미에게 돌려줄 수…"]
  s_lured["미끼로 와이번을 불러냈다."]
  p12["한낮 수도원 물체·장치  bait_stake <br/>장치 작동"]:::src
  s_slain_nest(["완료<br/>둥지에서 와이번을 쓰러뜨렸다."]):::done
  n_nh_bait_set{{"nh_bait_set 꺼져 있음"}}
  s_slain_bait(["완료<br/>미끼 터에서 와이번을 쓰러뜨렸다."]):::done
  s_left(["완료<br/>알을 돌려주었다. 어미는 알을 쥐고 능선을 넘어갔다."]):::done
  p13["벼랑의 푸른 어미<br/>대화 nh_wyvern/calm 1번<br/>(앞니를 집는다)<br/>판정 동물 조련(지혜) DC 11 성공"]:::src
  Q -. "nh_bait_known" .-> p12
  Q -. "nh_has_egg" .-> p13
  n_nh_bait_set --> s_slain_nest
  p1 --> Q
  p10 --> Q
  p10 --> s_slain_bait
  p10 --> s_slain_nest
  p11 --> Q
  p11 --> s_slain_bait
  p11 --> s_slain_nest
  p12 --> s_lured
  p12 --> s_slain_bait
  p13 --> s_left
  p2 --> Q
  p2 --> s_trail
  p3 --> Q
  p3 --> s_trail
  p4 --> Q
  p4 --> s_trail
  p5 --> Q
  p5 --> s_trail
  p6 --> Q
  p6 --> s_stolen
  p7 --> Q
  p7 --> s_stolen
  p8 --> Q
  p8 --> s_bait
  p9 --> Q
  p9 --> s_egg
  s_lured -. "nh_bait_set" .-> p11
```

## 시작 조건

**`nh_gert_met`**

- 대화 [nh_gert/bye](../04_Dialogue_Database/nh_gert.md#node-bye) 「다녀올게요.」 · `data/dialogues/nh_gert.json:19`

**대화 태그 `nh_blood_seen`**

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 피 묻은 벼랑길 `blood_steps` (살펴보기 성공) · `data/maps/noonhold.json:643`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 피 묻은 벼랑길 `blood_steps` (살펴보기 실패) · `data/maps/noonhold.json:643`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 부러진 활 `broken_bow` (살펴보기 성공) · `data/maps/noonhold.json:659`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 부러진 활 `broken_bow` (살펴보기 실패) · `data/maps/noonhold.json:659`

**대화 태그 `nh_egg_stolen`**

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 빈 둥지 `nest_scrape` (살펴보기 성공) · `data/maps/noonhold.json:675`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 빈 둥지 `nest_scrape` (살펴보기 실패) · `data/maps/noonhold.json:675`

**`nh_bait_known`**

- 대화 [nh_gert/how](../04_Dialogue_Database/nh_gert.md#node-how) 선택지 1 「염소 좀 빌릴게요.」 · `data/dialogues/nh_gert.json:14`

**`nh_has_egg`**

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `egg_cradle` (장치 작동) · `data/maps/noonhold.json:1253`

**`nh_wyvern_slain`**

- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md)(`wyvern_mother`) (조건 꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`); `wyvern_mother` 죽음(death_flags)) · `data/maps/noonhold.json:306`
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 벼랑의 푸른 어미(`wyvern_baited`) (조건 `nh_bait_set` 그리고 꺼짐(`nh_wyvern_left`); `wyvern_baited` 죽음(death_flags)) · `data/maps/noonhold.json:315`

## 단계와 풀이 길

### trail

일지 글: 벼랑길에 염소를 끌고 간 자국과 부러진 활이 있다. 날개 달린 큰 것이다. 둥지는 위쪽일 것이다.

영어: There are drag marks and a broken bow on the cliff path. Something large, with wings. The nest must be higher up.

조건: 대화 태그 `nh_blood_seen`

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 피 묻은 벼랑길 `blood_steps` (살펴보기 성공) → [`nh_blood_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_blood_seen) · `data/maps/noonhold.json:643`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 피 묻은 벼랑길 `blood_steps` (살펴보기 실패) → [`nh_blood_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_blood_seen) · `data/maps/noonhold.json:643`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 부러진 활 `broken_bow` (살펴보기 성공) → [`nh_blood_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_blood_seen) · `data/maps/noonhold.json:659`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 부러진 활 `broken_bow` (살펴보기 실패) → [`nh_blood_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_blood_seen) · `data/maps/noonhold.json:659`

### bait

일지 글: 게르트가 미끼 말뚝과 괴어 놓은 바위 둘을 알려 주었다.

영어: Gert told us about the bait stake and the two boulders chocked above it.

조건: 깃발 `nh_bait_known`

- 대화 [nh_gert/how](../04_Dialogue_Database/nh_gert.md#node-how) 선택지 1 「염소 좀 빌릴게요.」 → [`nh_bait_known`](../10_World_State_and_Flags/flags_klmn.md#nh_bait_known) · `data/dialogues/nh_gert.json:14`
- 시뮬레이션에서 켜짐: side, side_fight

### stolen

일지 글: 둥지의 알이 없어졌다. 샌들 자국이 있다. 샌들을 신는 것은 위쪽 수도원 수사들이다.

영어: An egg is missing from the nest, and there are sandal prints. It's the monks up at the monastery who wear sandals.

조건: 대화 태그 `nh_egg_stolen`

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 빈 둥지 `nest_scrape` (살펴보기 성공) → [`nh_egg_stolen`](../10_World_State_and_Flags/flags_klmn.md#nh_egg_stolen) · `data/maps/noonhold.json:675`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 빈 둥지 `nest_scrape` (살펴보기 실패) → [`nh_egg_stolen`](../10_World_State_and_Flags/flags_klmn.md#nh_egg_stolen) · `data/maps/noonhold.json:675`

### egg

일지 글: 수도원 숙사에서 알을 찾았다. 살아 있다. 어미에게 돌려줄 수 있다.

영어: We found the egg in the monks' dormitory. It's alive. We could give it back to the mother.

조건: 깃발 `nh_has_egg`

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `egg_cradle` (장치 작동) → [`nh_has_egg`](../10_World_State_and_Flags/flags_klmn.md#nh_has_egg) · `data/maps/noonhold.json:1253`
- 시뮬레이션에서 켜짐: side, side_fight

### lured

일지 글: 미끼로 와이번을 불러냈다.

영어: We lured the wyvern down with bait.

조건: 깃발 `nh_bait_set`

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake` (조건 `nh_bait_known` 그리고 꺼짐(`nh_wyvern_slain`) 그리고 꺼짐(`nh_wyvern_left`); 장치 작동) → [`nh_bait_set`](../10_World_State_and_Flags/flags_klmn.md#nh_bait_set) · `data/maps/noonhold.json:534`
- 시뮬레이션에서 켜짐: side, side_fight

### slain_nest — 완료

일지 글: 둥지에서 와이번을 쓰러뜨렸다.

영어: We brought the wyvern down in her nest.

조건: (깃발 `nh_wyvern_slain` 그리고 아님 깃발 `nh_bait_set`)

- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md)(`wyvern_mother`) (조건 꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`); `wyvern_mother` 죽음(death_flags)) → [`nh_wyvern_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_slain) · `data/maps/noonhold.json:306`
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 벼랑의 푸른 어미(`wyvern_baited`) (조건 `nh_bait_set` 그리고 꺼짐(`nh_wyvern_left`); `wyvern_baited` 죽음(death_flags)) → [`nh_wyvern_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_slain) · `data/maps/noonhold.json:315`
- 시뮬레이션에서 켜짐: side, side_fight
- `nh_bait_set`이(가) 꺼져 있어야 한다

### slain_bait — 완료

일지 글: 미끼 터에서 와이번을 쓰러뜨렸다.

영어: We brought the wyvern down at the bait stake.

조건: (깃발 `nh_wyvern_slain` 그리고 깃발 `nh_bait_set`)

- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md)(`wyvern_mother`) (조건 꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`); `wyvern_mother` 죽음(death_flags)) → [`nh_wyvern_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_slain) · `data/maps/noonhold.json:306`
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 벼랑의 푸른 어미(`wyvern_baited`) (조건 `nh_bait_set` 그리고 꺼짐(`nh_wyvern_left`); `wyvern_baited` 죽음(death_flags)) → [`nh_wyvern_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_slain) · `data/maps/noonhold.json:315`
- 시뮬레이션에서 켜짐: side, side_fight
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake` (조건 `nh_bait_known` 그리고 꺼짐(`nh_wyvern_slain`) 그리고 꺼짐(`nh_wyvern_left`); 장치 작동) → [`nh_bait_set`](../10_World_State_and_Flags/flags_klmn.md#nh_bait_set) · `data/maps/noonhold.json:534`
- 시뮬레이션에서 켜짐: side, side_fight

### left — 완료

일지 글: 알을 돌려주었다. 어미는 알을 쥐고 능선을 넘어갔다.

영어: We gave back the egg. The mother carried it over the ridge.

조건: 깃발 `nh_wyvern_left`

- 대화 [nh_wyvern/calm](../04_Dialogue_Database/nh_wyvern.md#node-calm) 선택지 1 「(앞니를 집는다)」 (조건 `nh_has_egg`; 동물 조련(지혜) DC 11 성공) → [`nh_wyvern_left`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_left) · `data/dialogues/nh_wyvern.json:13`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +110(맵별 배율 적용); 아이템 얻음: 날개의 부적 ×1

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_nh_gert`](../10_World_State_and_Flags/flags_def.md#dead_nh_gert) | `nh_bait_known`, `nh_gert_met` |
| [`nh_wyvern_left`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_left) | `nh_bait_set`, `nh_wyvern_slain` |
| [`nh_wyvern_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_slain) | `nh_bait_set` |

## 결과가 바꾸는 것

**`nh_bait_known`** (단계 bait)

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake` — 장치 사용 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 맵 변화 `nh_bait_known` — 맵 변화: mark

**`nh_egg_stolen`** (단계 stolen)

- 대화 [nh_gert/before](../04_Dialogue_Database/nh_gert.md#node-before) 선택지 1 — 선택지 조건
- 대화 [nh_gert/again](../04_Dialogue_Database/nh_gert.md#node-again) 선택지 1 — 선택지 조건

**`nh_has_egg`** (단계 egg)

- 대화 [nh_wyvern/greet](../04_Dialogue_Database/nh_wyvern.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [nh_wyvern/greet](../04_Dialogue_Database/nh_wyvern.md#node-greet) 선택지 2 — 선택지 조건

**`nh_bait_set`** (단계 lured)

- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md)(`wyvern_mother`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 벼랑의 푸른 어미(`wyvern_baited`) — 인물·적 등장 조건

**`nh_wyvern_slain`** (단계 slain_nest)

- 대화 [nh_gert](../04_Dialogue_Database/nh_gert.md) — 시작 노드 갈림(slain)
- 대화 [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake` — 장치 사용 조건(꺼져 있어야 함)

**`nh_bait_set`** (단계 slain_nest)

- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md)(`wyvern_mother`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 벼랑의 푸른 어미(`wyvern_baited`) — 인물·적 등장 조건

**`nh_wyvern_slain`** (단계 slain_bait)

- 대화 [nh_gert](../04_Dialogue_Database/nh_gert.md) — 시작 노드 갈림(slain)
- 대화 [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake` — 장치 사용 조건(꺼져 있어야 함)

**`nh_bait_set`** (단계 slain_bait)

- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md)(`wyvern_mother`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 벼랑의 푸른 어미(`wyvern_baited`) — 인물·적 등장 조건

**`nh_wyvern_left`** (단계 left)

- 대화 [nh_gert](../04_Dialogue_Database/nh_gert.md) — 시작 노드 갈림(left)
- 대화 [nh_gert](../04_Dialogue_Database/nh_gert.md) — 대화 뒤 한마디 조건(orso)
- 대화 [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md) — 대화 뒤 한마디 조건(orso)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md)(`wyvern_mother`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 벼랑의 푸른 어미(`wyvern_baited`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake` — 장치 사용 조건(꺼져 있어야 함)

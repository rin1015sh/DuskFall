# 회색귀의 옛 굴 (sq_greyear_warren)

> 니브 할매가 말한 해 지는 쪽의 버섯굴. 경계 안에 있다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Old Greyear Warren |
| 영어 설명 | The mushroom warren Gran Niv spoke of, toward the sunset. It lies inside the border. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | 인물이 아닌 사건·살펴보기로 시작 |
| 관련 인물 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md), [원장 세레이 담](../03_NPC_Database/serei.md) |
| 맵 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md), [호박 평원](../02_World_and_Maps/amber_fields.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 끝나는 단계 | `end_resettled`, `cleared`, `end_sold` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 시뮬레이션 길에서는 완료되지 않음(정적 분석만) |
| 원본 | `data/content/regions/greyear_warren_quests.json:5` |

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
  Q(["퀘스트 시작<br/>회색귀의 옛 굴"])
  p1["맵 회색귀 옛 굴<br/>맵 방문"]:::src
  p2["호박 평원 살펴보기 작은 발자국  small_prints "]:::src
  s_resettled["정착한 회색귀의 두목 그루샥이 지름길을 열어 주었다."]
  p3["회색귀 두목 그루샥<br/>대화 gw_grushak/way 1번<br/>앞장서 줘."]:::src
  p4["회색귀 두목 그루샥<br/>대화 gw_grushak/way 2번<br/>우리는 정면으로 갈게. 너는 우물방에서 기다…"]:::src
  p5["회색귀 옛 굴 물체·장치  shortcut_lever <br/>장치 작동"]:::src
  s_grushak_waits["그루샥은 뒷길로 먼저 가서 우물방에서 기다린다. 우리는 큰 입…"]
  n_gw_shortcut_open{{"gw_shortcut_open 꺼져 있음"}}
  s_starved["굴 입구 스무 걸음 앞에 회색귀 셋이 굶어 쓰러져 있었다. 우…"]
  p6["회색귀 옛 굴 살펴보기 굶어 쓰러진 자리  starved_ca…"]:::src
  s_frozen["니브 할매의 무리는 저녁의 집 쉼터에 굳어 있었다."]
  p7["원장 세레이 담<br/>대화 abbess_serei/goblins_line<br/>(줄 끝의 작은 형체들을 본다)"]:::src
  p8["저녁의 집 본원 살펴보기 줄 끝의 작은 형체들  greyear…"]:::src
  s_brother["우물가에 니브의 동생 타브가 두레박을 든 채 굳어 있다."]
  p9["회색귀 옛 굴 살펴보기 우물가의 늙은 고블린  frozen_b…"]:::src
  s_map["니브가 그린 칼레단 물길을 얻었다. 물 관리청 밑에서 해시계탑…"]
  p10["회색귀 두목 그루샥<br/>대화 gw_grushak_well/map 1번<br/>(지도를 받는다)"]:::src
  p11["회색귀 옛 굴 살펴보기 벽의 손톱 글씨  niv_claw "]:::src
  p12["회색귀 옛 굴 살펴보기 벽의 손톱 글씨  niv_claw "]:::src
  s_end_resettled(["완료<br/>그루샥이 굳은 할배에게 할매의 말을 전했다."]):::done
  p13["회색귀 두목 그루샥<br/>대화 gw_grushak_well/words 1번<br/>들으셨을 거야."]:::src
  s_cleared(["완료<br/>옛 굴이 조용해졌다."]):::done
  p14["회색귀 옛 굴 구역 버섯밭 계단<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화 해…"]:::src
  s_end_sold(["완료<br/>벽에 니브의 손톱 글씨가 있다. 「돌아온다. 다정하게 저주하러…"]):::done
  z1["이어지는 퀘스트<br/>저녁의 집"]:::next
  Q -.-> p11
  Q -.-> p12
  Q -.-> p14
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  n_gw_shortcut_open --> s_grushak_waits
  p1 --> Q
  p10 --> s_map
  p11 --> s_end_sold
  p11 --> s_map
  p12 --> s_map
  p13 --> s_end_resettled
  p14 --> s_cleared
  p2 --> Q
  p3 --> s_grushak_waits
  p3 --> s_resettled
  p4 --> s_grushak_waits
  p4 --> s_resettled
  p5 --> s_resettled
  p6 --> s_starved
  p7 --> s_frozen
  p8 --> s_frozen
  p9 --> s_brother
  s_frozen ==> z1
  s_resettled -. "gw_grushak_guides" .-> p10
  s_resettled -. "gw_grushak_guides" .-> p13
```

## 시작 조건

**맵 방문 `greyear_warren`**

- 맵 [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) (맵 방문) · `data/maps/greyear_warren.json:1`

**대화 태그 `gw_prints`**

- [호박 평원](../02_World_and_Maps/amber_fields.md) 살펴보기 작은 발자국 `small_prints` (살펴보기 성공) · `data/maps/amber_fields.json:2351`

## 단계와 풀이 길

### resettled

일지 글: 정착한 회색귀의 두목 그루샥이 지름길을 열어 주었다.

영어: Grushak of the resettled Greyears opened the shortcut for us.

조건: (깃발 `gw_grushak_guides` 그리고 깃발 `gw_shortcut_open`)

- 대화 [gw_grushak/way](../04_Dialogue_Database/gw_grushak.md#node-way) 선택지 1 「앞장서 줘.」 → [`gw_grushak_guides`](../10_World_State_and_Flags/flags_ghij.md#gw_grushak_guides) · `data/dialogues/gw_grushak.json:11`
- 대화 [gw_grushak/way](../04_Dialogue_Database/gw_grushak.md#node-way) 선택지 2 「우리는 정면으로 갈게. 너는 우물방에서 기다려.」 → [`gw_grushak_guides`](../10_World_State_and_Flags/flags_ghij.md#gw_grushak_guides) · `data/dialogues/gw_grushak.json:11`
- 대화 [gw_grushak/way](../04_Dialogue_Database/gw_grushak.md#node-way) 선택지 1 「앞장서 줘.」 → [`gw_shortcut_open`](../10_World_State_and_Flags/flags_ghij.md#gw_shortcut_open) · `data/dialogues/gw_grushak.json:11`
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 물체·장치 `shortcut_lever` (조건 꺼짐(`gw_shortcut_open`); 장치 작동) → [`gw_shortcut_open`](../10_World_State_and_Flags/flags_ghij.md#gw_shortcut_open) · `data/maps/greyear_warren.json:266`
- 시뮬레이션에서 켜짐: side, side_fight

### grushak_waits

일지 글: 그루샥은 뒷길로 먼저 가서 우물방에서 기다린다. 우리는 큰 입구로 들어간다.

영어: Grushak went ahead by the back way and waits at the well. We take the big mouth.

조건: (깃발 `gw_grushak_guides` 그리고 아님 깃발 `gw_shortcut_open`)

- 대화 [gw_grushak/way](../04_Dialogue_Database/gw_grushak.md#node-way) 선택지 1 「앞장서 줘.」 → [`gw_grushak_guides`](../10_World_State_and_Flags/flags_ghij.md#gw_grushak_guides) · `data/dialogues/gw_grushak.json:11`
- 대화 [gw_grushak/way](../04_Dialogue_Database/gw_grushak.md#node-way) 선택지 2 「우리는 정면으로 갈게. 너는 우물방에서 기다려.」 → [`gw_grushak_guides`](../10_World_State_and_Flags/flags_ghij.md#gw_grushak_guides) · `data/dialogues/gw_grushak.json:11`
- `gw_shortcut_open`이(가) 꺼져 있어야 한다

### starved

일지 글: 굴 입구 스무 걸음 앞에 회색귀 셋이 굶어 쓰러져 있었다. 우리가 내쫓은 이들이다.

영어: Three Greyears lay starved twenty paces from home. We had driven them out.

조건: 대화 태그 `gw_starved`

- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 굶어 쓰러진 자리 `starved_camp` (조건 (`goblins_scattered` 또는 `goblins_slain`); 살펴보기 성공) → [`gw_starved`](../10_World_State_and_Flags/flags_ghij.md#gw_starved) · `data/maps/greyear_warren.json:506`

### frozen

일지 글: 니브 할매의 무리는 저녁의 집 쉼터에 굳어 있었다.

영어: Gran Niv's band stood frozen in the House's sanctuary.

조건: 깃발 `found_greyears_frozen`

- 대화 [abbess_serei/goblins_line](../04_Dialogue_Database/abbess_serei.md#node-goblins_line) 「(줄 끝의 작은 형체들을 본다)」 (조건 `goblins_sold`) → [`found_greyears_frozen`](../10_World_State_and_Flags/flags_def.md#found_greyears_frozen) · `data/dialogues/abbess_serei.json:47`
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 살펴보기 줄 끝의 작은 형체들 `greyears_frozen` (조건 `goblins_sold`; 살펴보기 성공) → [`found_greyears_frozen`](../10_World_State_and_Flags/flags_def.md#found_greyears_frozen) · `data/maps/house_of_evening.json:1504`

### brother

일지 글: 우물가에 니브의 동생 타브가 두레박을 든 채 굳어 있다.

영어: Niv's brother Tav stands frozen at the well, bucket in hand.

조건: 대화 태그 `gw_brother_seen`

- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 우물가의 늙은 고블린 `frozen_brother` (살펴보기 성공) → [`gw_brother_seen`](../10_World_State_and_Flags/flags_ghij.md#gw_brother_seen) · `data/maps/greyear_warren.json:545`

### map

일지 글: 니브가 그린 칼레단 물길을 얻었다. 물 관리청 밑에서 해시계탑까지 이어진다.

영어: We have Niv's drawing of the Calledan waterways, from beneath the Water Office to the Gnomon.

조건: 깃발 `greyear_tunnel_map`

- 대화 [gw_grushak_well/map](../04_Dialogue_Database/gw_grushak_well.md#node-map) 선택지 1 「(지도를 받는다)」 (조건 꺼짐(`greyear_tunnel_map`)) → [`greyear_tunnel_map`](../10_World_State_and_Flags/flags_ghij.md#greyear_tunnel_map) · `data/dialogues/gw_grushak_well.json:13`
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 벽의 손톱 글씨 `niv_claw` (살펴보기 성공) → [`greyear_tunnel_map`](../10_World_State_and_Flags/flags_ghij.md#greyear_tunnel_map) · `data/maps/greyear_warren.json:523`
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 벽의 손톱 글씨 `niv_claw` (살펴보기 실패) → [`greyear_tunnel_map`](../10_World_State_and_Flags/flags_ghij.md#greyear_tunnel_map) · `data/maps/greyear_warren.json:523`

### end_resettled — 완료

일지 글: 그루샥이 굳은 할배에게 할매의 말을 전했다.

영어: Grushak passed Gran's words to old Tav.

조건: 깃발 `gw_brother_told`

- 대화 [gw_grushak_well/words](../04_Dialogue_Database/gw_grushak_well.md#node-words) 선택지 1 「들으셨을 거야.」 (조건 꺼짐(`gw_brother_told`)) → [`gw_brother_told`](../10_World_State_and_Flags/flags_ghij.md#gw_brother_told) · `data/dialogues/gw_grushak_well.json:12`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +80(맵별 배율 적용)

### cleared — 완료

일지 글: 옛 굴이 조용해졌다.

영어: The old warren is quiet.

조건: 구역 정리 `warren`

- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 구역 버섯밭 계단 (구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) → `zone_cleared:warren` · `data/maps/greyear_warren.json:11`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 구역 정리 경험치

### end_sold — 완료

일지 글: 벽에 니브의 손톱 글씨가 있다. 「돌아온다. 다정하게 저주하러.」

영어: On the wall, Niv's claw-marks: "We'll be back. To curse you, kindly."

조건: 대화 태그 `gw_claw_read`

- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 벽의 손톱 글씨 `niv_claw` (살펴보기 성공) → [`gw_claw_read`](../10_World_State_and_Flags/flags_ghij.md#gw_claw_read) · `data/maps/greyear_warren.json:523`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_grushak`](../10_World_State_and_Flags/flags_def.md#dead_grushak) | `gw_brother_told`, `gw_grushak_guides` |

## 결과가 바꾸는 것

**`gw_grushak_guides`** (단계 resettled)

- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) — 인물·적 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) — 인물·적 등장 조건

**`gw_shortcut_open`** (단계 resettled)

- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 물체·장치 `shortcut_lever` — 장치 사용 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 맵 변화 `gw_shortcut_open` — 맵 변화: break

**`gw_grushak_guides`** (단계 grushak_waits)

- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) — 인물·적 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) — 인물·적 등장 조건

**`gw_shortcut_open`** (단계 grushak_waits)

- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 물체·장치 `shortcut_lever` — 장치 사용 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 맵 변화 `gw_shortcut_open` — 맵 변화: break

**`found_greyears_frozen`** (단계 frozen)

- 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 greyears

**`greyear_tunnel_map`** (단계 map)

- 대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) 선택지 8 — 선택지 조건
- 대화 [gw_grushak_well/greet](../04_Dialogue_Database/gw_grushak_well.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 이동 → 해시계탑 — 맵 이동 칸 조건

**`gw_brother_told`** (단계 end_resettled)

- 대화 [gw_grushak_well/greet](../04_Dialogue_Database/gw_grushak_well.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) | `found_greyears_frozen` — 퀘스트 단계 greyears |

# 두 원장 (sq_two_abbots)

> 한낮 수도원의 거울은 해가 지는 것을 막으려고 켜져 있다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Two Abbots |
| 영어 설명 | The mirrors of Noonhold burn to keep the sun from setting. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md), [원장 하룬 벨](../03_NPC_Database/harun_vell.md) |
| 관련 인물 | [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md), [원장 하룬 벨](../03_NPC_Database/harun_vell.md) |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 끝나는 단계 | `dark`, `broken`, `bright` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/noonhold_quests.json:7` |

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
  Q(["퀘스트 시작<br/>두 원장"])
  p1["한낮 수도원 살펴보기 강론대의 두루마리  nave_sermon…"]:::src
  p2["옛 원장 에드빈<br/>대화 nh_edwin/free 1번<br/>정오의 방에서 봬요."]:::src
  p3["원장 하룬 벨<br/>대화 nh_harun/yield 1번<br/>(일으켜 세워 데리고 나간다)<br/>판정 설득(매력) DC 14 성공"]:::src
  p4["한낮 수도원의 원장 하룬 벨( abbot_harun )<br/> abbot_harun  죽음(death_f…"]:::src
  p5["원장 하룬 벨<br/>대화 nh_harun/deal_yol 1번<br/>(값을 받는다)"]:::src
  p6["원장 하룬 벨<br/>대화 nh_harun/deal 1번<br/>(서랍을 비운다)"]:::src
  s_sermon["새 원장의 강론 밑에 옛 강론이 지워져 있다."]
  s_edwin["지하에 갇힌 옛 원장 에드빈을 풀어 주었다."]
  s_yielded["하룬이 거울 끈을 놓았다."]
  s_slain["하룬을 쓰러뜨렸다."]
  s_choose["거울이 아직 켜져 있다. 정오의 방에서 덮을지 깨뜨릴지 정해야…"]
  n_nh_mirrors_dark{{"nh_mirrors_dark 꺼져 있음"}}
  n_nh_mirror_broken{{"nh_mirror_broken 꺼져 있음"}}
  s_dark(["완료<br/>거울을 덮었다. 수사들이 저녁을 처음 보았다."]):::done
  p7["옛 원장 에드빈<br/>대화 nh_edwin_noon/cover 1번<br/>(받아 든다)"]:::src
  s_broken(["완료<br/>거울을 깨뜨렸다. 수도원은 비었다."]):::done
  p8["옛 원장 에드빈<br/>대화 nh_edwin_noon/smash 1번<br/>(조각 하나를 집는다)"]:::src
  p9["한낮 수도원 물체·장치  noon_great_mirror <br/>장치 작동"]:::src
  s_bright(["완료<br/>하룬과 손을 잡았다. 거울은 더 밝아지고, 처마의 샘은 말랐다…"]):::done
  Q -. "nh_edwin_free" .-> p7
  Q -. "nh_edwin_free" .-> p8
  Q -. "nh_harun_down" .-> p7
  Q -. "nh_harun_down" .-> p8
  Q -. "nh_harun_down" .-> p9
  n_nh_mirror_broken --> s_choose
  n_nh_mirrors_dark --> s_choose
  p1 --> Q
  p1 --> s_sermon
  p2 --> Q
  p2 --> s_edwin
  p3 --> Q
  p3 --> s_choose
  p3 --> s_yielded
  p4 --> Q
  p4 --> s_choose
  p4 --> s_slain
  p5 --> Q
  p5 --> s_bright
  p6 --> Q
  p6 --> s_bright
  p7 --> s_dark
  p8 --> s_broken
  p9 --> s_broken
```

## 시작 조건

**대화 태그 `nh_old_sermon`**

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 강론대의 두루마리 `nave_sermon` (살펴보기 성공) · `data/maps/noonhold.json:1172`

**`nh_edwin_free`**

- 대화 [nh_edwin/free](../04_Dialogue_Database/nh_edwin.md#node-free) 선택지 1 「정오의 방에서 봬요.」 · `data/dialogues/nh_edwin.json:12`

**`nh_harun_down`**

- 대화 [nh_harun/yield](../04_Dialogue_Database/nh_harun.md#node-yield) 선택지 1 「(일으켜 세워 데리고 나간다)」 (조건 `nh_altar_hands` 그리고 `nh_register`; 설득(매력) DC 14 성공) · `data/dialogues/nh_harun.json:34`
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) (조건 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`); `abbot_harun` 죽음(death_flags)) · `data/maps/noonhold.json:259`

**`nh_harun_kept`**

- 대화 [nh_harun/deal_yol](../04_Dialogue_Database/nh_harun.md#node-deal_yol) 선택지 1 「(값을 받는다)」 (조건 꺼짐(`nh_yol_free`) 그리고 `nh_yol_met`) · `data/dialogues/nh_harun.json:37`
- 대화 [nh_harun/deal](../04_Dialogue_Database/nh_harun.md#node-deal) 선택지 1 「(서랍을 비운다)」 (조건 `nh_yol_free`) · `data/dialogues/nh_harun.json:40`

## 단계와 풀이 길

### sermon

일지 글: 새 원장의 강론 밑에 옛 강론이 지워져 있다.

영어: An older sermon lies scraped away beneath the new abbot's.

조건: 대화 태그 `nh_old_sermon`

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 강론대의 두루마리 `nave_sermon` (살펴보기 성공) → [`nh_old_sermon`](../10_World_State_and_Flags/flags_klmn.md#nh_old_sermon) · `data/maps/noonhold.json:1172`

### edwin

일지 글: 지하에 갇힌 옛 원장 에드빈을 풀어 주었다.

영어: We freed Edwin, the old abbot, from the cellar.

조건: 깃발 `nh_edwin_free`

- 대화 [nh_edwin/free](../04_Dialogue_Database/nh_edwin.md#node-free) 선택지 1 「정오의 방에서 봬요.」 → [`nh_edwin_free`](../10_World_State_and_Flags/flags_klmn.md#nh_edwin_free) · `data/dialogues/nh_edwin.json:12`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +45(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight

### yielded

일지 글: 하룬이 거울 끈을 놓았다.

영어: Harun let go of the mirror cord.

조건: 깃발 `nh_harun_yielded`

- 대화 [nh_harun/yield](../04_Dialogue_Database/nh_harun.md#node-yield) 선택지 1 「(일으켜 세워 데리고 나간다)」 (조건 `nh_altar_hands` 그리고 `nh_register`; 설득(매력) DC 14 성공) → [`nh_harun_yielded`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_yielded) · `data/dialogues/nh_harun.json:34`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +110(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side

### slain

일지 글: 하룬을 쓰러뜨렸다.

영어: We struck Harun down.

조건: 깃발 `nh_harun_slain`

- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) (조건 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`); `abbot_harun` 죽음(death_flags)) → [`nh_harun_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_slain) · `data/maps/noonhold.json:259`
- 시뮬레이션에서 켜짐: side_fight

### choose

일지 글: 거울이 아직 켜져 있다. 정오의 방에서 덮을지 깨뜨릴지 정해야 한다. 옛 원장 에드빈의 말도 듣고 싶다. 갇혀 있다면 지하에서 먼저 꺼내야 한다.

영어: The mirror still burns. In the Noon Chamber we'll have to choose: cover it, or break it. We'd like to hear what Edwin, the old abbot, has to say. If he's still locked in the cellar, he has to come out first.

조건: (깃발 `nh_harun_down` 그리고 아님 깃발 `nh_mirrors_dark` 그리고 아님 깃발 `nh_mirror_broken`)

- 대화 [nh_harun/yield](../04_Dialogue_Database/nh_harun.md#node-yield) 선택지 1 「(일으켜 세워 데리고 나간다)」 (조건 `nh_altar_hands` 그리고 `nh_register`; 설득(매력) DC 14 성공) → [`nh_harun_down`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_down) · `data/dialogues/nh_harun.json:34`
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) (조건 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`); `abbot_harun` 죽음(death_flags)) → [`nh_harun_down`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_down) · `data/maps/noonhold.json:259`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +110(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight
- `nh_mirrors_dark`이(가) 꺼져 있어야 한다
- `nh_mirror_broken`이(가) 꺼져 있어야 한다

### dark — 완료

일지 글: 거울을 덮었다. 수사들이 저녁을 처음 보았다.

영어: We covered the mirror. The monks saw evening for the first time.

조건: 깃발 `nh_mirrors_dark`

- 대화 [nh_edwin_noon/cover](../04_Dialogue_Database/nh_edwin_noon.md#node-cover) 선택지 1 「(받아 든다)」 → [`nh_mirrors_dark`](../10_World_State_and_Flags/flags_klmn.md#nh_mirrors_dark) · `data/dialogues/nh_edwin_noon.json:11`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +75(맵별 배율 적용); 아이템 얻음: 저녁밥 전곤 ×1
- 시뮬레이션에서 켜짐: side, side_fight

### broken — 완료

일지 글: 거울을 깨뜨렸다. 수도원은 비었다.

영어: We broke the mirror. The monastery stands empty.

조건: 깃발 `nh_mirror_broken`

- 대화 [nh_edwin_noon/smash](../04_Dialogue_Database/nh_edwin_noon.md#node-smash) 선택지 1 「(조각 하나를 집는다)」 → [`nh_mirror_broken`](../10_World_State_and_Flags/flags_klmn.md#nh_mirror_broken) · `data/dialogues/nh_edwin_noon.json:12`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror` (조건 `nh_harun_down` 그리고 `dead_edwin_sorel` 그리고 꺼짐(`nh_mirrors_dark`); 장치 작동) → [`nh_mirror_broken`](../10_World_State_and_Flags/flags_klmn.md#nh_mirror_broken) · `data/maps/noonhold.json:1399`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +75(맵별 배율 적용); 아이템 얻음: 깨진 정오 ×1

### bright — 완료

일지 글: 하룬과 손을 잡았다. 거울은 더 밝아지고, 처마의 샘은 말랐다.

영어: We came to terms with Harun. The mirrors burn brighter, and the spring at the eaves has run dry.

조건: 깃발 `nh_harun_kept`

- 대화 [nh_harun/deal_yol](../04_Dialogue_Database/nh_harun.md#node-deal_yol) 선택지 1 「(값을 받는다)」 (조건 꺼짐(`nh_yol_free`) 그리고 `nh_yol_met`) → [`nh_harun_kept`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_kept) · `data/dialogues/nh_harun.json:37`
- 대화 [nh_harun/deal](../04_Dialogue_Database/nh_harun.md#node-deal) 선택지 1 「(서랍을 비운다)」 (조건 `nh_yol_free`) → [`nh_harun_kept`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_kept) · `data/dialogues/nh_harun.json:40`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +60(맵별 배율 적용); 금화 +150; 아이템 얻음: 원장의 볕 장갑 ×1

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_edwin_sorel`](../10_World_State_and_Flags/flags_def.md#dead_edwin_sorel) | `nh_edwin_free`, `nh_mirrors_dark` |
| [`dead_harun_vell`](../10_World_State_and_Flags/flags_def.md#dead_harun_vell) | `nh_harun_slain` |
| [`nh_harun_down`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_down) | `nh_harun_kept`, `nh_harun_slain`, `nh_harun_yielded` |
| [`nh_mirror_broken`](../10_World_State_and_Flags/flags_klmn.md#nh_mirror_broken) | `nh_mirrors_dark` |
| [`nh_mirrors_dark`](../10_World_State_and_Flags/flags_klmn.md#nh_mirrors_dark) | `nh_mirror_broken` |

## 결과가 바꾸는 것

**`nh_edwin_free`** (단계 edwin)

- 대화 [nh_harun/count](../04_Dialogue_Database/nh_harun.md#node-count) 선택지 2 — 선택지 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건

**`nh_harun_yielded`** (단계 yielded)

- 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 대화 뒤 한마디 조건(leonic)

**`nh_harun_slain`** (단계 slain)

- 대화 [nh_edwin_after](../04_Dialogue_Database/nh_edwin_after.md) — 시작 노드 갈림(b)

**`nh_harun_down`** (단계 choose)

- 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 대화 뒤 한마디 조건(iren)
- 대화 [nh_yol/greet](../04_Dialogue_Database/nh_yol.md#node-greet) 선택지 4 — 선택지 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_0)(`abbot_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_0)(`abbot_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_2)(`abbot_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror` — 장치 사용 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 맵 변화 `nh_harun_down` — 맵 변화: unlock
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 출입 제한 구역 `noon_dorm` — 출입 허락 조건

**`nh_mirrors_dark`** (단계 choose)

- 대화 [nh_edwin_noon](../04_Dialogue_Database/nh_edwin_noon.md) — 대화 뒤 한마디 조건(bruna)
- 대화 [nh_monk](../04_Dialogue_Database/nh_monk.md) — 시작 노드 갈림(dusk)
- 대화 [nh_nona](../04_Dialogue_Database/nh_nona.md) — 시작 노드 갈림(bell)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_court`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [문지기 수사 가브](../03_NPC_Database/gav.md)(`gav`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__gate_warden_3.md)(`gate_warden_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_0`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_1`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror` — 장치 사용 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood1` — 빛과 색이 바뀜(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood2` — 빛과 색이 바뀜
- 에필로그 `byroads/nh_dark` — 에필로그 장면
- 에필로그 `byroads/nh_bright` — 에필로그 장면(꺼져 있어야 함)
- 마을 사람 말 `gossip_noonhold_14` — 마을 사람 말(꺼져 있어야 함)
- 마을 사람 말 `gossip_noonhold_15` — 마을 사람 말

**`nh_mirror_broken`** (단계 choose)

- 대화 [nh_monk](../04_Dialogue_Database/nh_monk.md) — 시작 노드 갈림(dusk)
- 대화 [nh_nona](../04_Dialogue_Database/nh_nona.md) — 시작 노드 갈림(dark)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [문지기 수사 가브](../03_NPC_Database/gav.md)(`gav`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__gate_warden_3.md)(`gate_warden_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md)(`nave_monk_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md)(`nave_monk_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md)(`dorm_monk`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_0`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_1`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood1` — 빛과 색이 바뀜(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood2` — 빛과 색이 바뀜
- 에필로그 `byroads/nh_bright` — 에필로그 장면(꺼져 있어야 함)

**`nh_mirrors_dark`** (단계 dark)

- 대화 [nh_edwin_noon](../04_Dialogue_Database/nh_edwin_noon.md) — 대화 뒤 한마디 조건(bruna)
- 대화 [nh_monk](../04_Dialogue_Database/nh_monk.md) — 시작 노드 갈림(dusk)
- 대화 [nh_nona](../04_Dialogue_Database/nh_nona.md) — 시작 노드 갈림(bell)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_court`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [문지기 수사 가브](../03_NPC_Database/gav.md)(`gav`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__gate_warden_3.md)(`gate_warden_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_0`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_1`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror` — 장치 사용 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood1` — 빛과 색이 바뀜(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood2` — 빛과 색이 바뀜
- 에필로그 `byroads/nh_dark` — 에필로그 장면
- 에필로그 `byroads/nh_bright` — 에필로그 장면(꺼져 있어야 함)
- 마을 사람 말 `gossip_noonhold_14` — 마을 사람 말(꺼져 있어야 함)
- 마을 사람 말 `gossip_noonhold_15` — 마을 사람 말

**`nh_mirror_broken`** (단계 broken)

- 대화 [nh_monk](../04_Dialogue_Database/nh_monk.md) — 시작 노드 갈림(dusk)
- 대화 [nh_nona](../04_Dialogue_Database/nh_nona.md) — 시작 노드 갈림(dark)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [문지기 수사 가브](../03_NPC_Database/gav.md)(`gav`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__gate_warden_3.md)(`gate_warden_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md)(`nave_monk_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md)(`nave_monk_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md)(`dorm_monk`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_0`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_1`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood1` — 빛과 색이 바뀜(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood2` — 빛과 색이 바뀜
- 에필로그 `byroads/nh_bright` — 에필로그 장면(꺼져 있어야 함)

**`nh_harun_kept`** (단계 bright)

- 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 시작 노드 갈림(after)
- 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 대화 뒤 한마디 조건(torvan)
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 출입 제한 구역 `noon_dorm` — 출입 허락 조건
- 에필로그 `byroads/nh_bright` — 에필로그 장면
- 사건 장부 `d_nh_harun_kept` — 사건 장부

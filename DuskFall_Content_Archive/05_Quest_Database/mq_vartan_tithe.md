# 바르탄의 헌납 (mq_vartan_tithe)

> 경계는 바르탄 영지 앞에서 멈췄다. 영주가 어떻게 그렇게 했는지는 아무도 묻지 않는다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Vartan Tithe |
| 영어 설명 | The border stopped at the Vartan estate. Nobody asks how the lord managed it. |
| 갈래 | 메인 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [오렐 수사](../03_NPC_Database/orel.md) |
| 관련 인물 | [오렐 수사](../03_NPC_Database/orel.md), [오드릭 바르탄](../03_NPC_Database/odric.md) |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 끝나는 단계 | `saved`, `given`, `blackmail` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:114` |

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
  Q(["퀘스트 시작<br/>바르탄의 헌납"])
  p1["맵 바르탄 영지<br/>맵 방문"]:::src
  p2["오렐 수사<br/>대화 house_outpost/convoy<br/>경계 안으로 사람을 데려간다면서요."]:::src
  s_sends["영주가 사람들을 저녁의 집에 '보낸다'고 한다. 어디에든 적어…"]
  s_ledger["장원 서고의 장부에서 찾았다. 11년 동안 해마다 일흔 명 안…"]
  p3["바르탄 영지 살펴보기 영주의 장부  tithe_ledger "]:::src
  p4["바르탄 영지 살펴보기 맨 아래 서랍  tithe_ledger_…"]:::src
  p5["바르탄 영지 살펴보기 맨 아래 서랍  tithe_ledger_…"]:::src
  s_saved(["완료<br/>헌납을 막았다. 피난민들은 남았고, 경계는 언젠가 온다."]):::done
  p6["오드릭 바르탄<br/>대화 tithe_night/leonic_defy<br/>레오닉, 당신이 막아요. 당신 땅이기도 하잖…<br/>판정 설득(매력) DC 12 성공"]:::src
  p7["오드릭 바르탄<br/>대화 tithe_night/stand_down<br/>칸을 하나 더 만들어요. 피난민을 무장시켜서…<br/>판정 설득(매력) DC 18 성공"]:::src
  p8["오드릭 바르탄<br/>대화 tithe_night/fight<br/>그 줄 풀어. 두 번 말 안 해."]:::src
  p9["바르탄 영지의 오드릭 바르탄( odric )<br/> odric  물러남(HP 25%)"]:::src
  s_given(["완료<br/>우리는 헌납을 도왔다. 일흔 명이 이렌 경을 따라 경계로 걸어…"]):::done
  p10["오드릭 바르탄<br/>대화 tithe_night/given<br/>좋아요. 이백에 하죠."]:::src
  s_blackmail(["완료<br/>장부로 영주를 쥐었다. 올해 헌납은 없다. 일 년 동안은."]):::done
  p11["오드릭 바르탄<br/>대화 tithe_night/blackmail<br/>그 장부, 지금 내 손에 있어. 올해 헌납은…<br/>판정 위협(매력) DC 14 성공"]:::src
  z1["이어지는 퀘스트<br/>저녁의 집"]:::next
  z2["이어지는 퀘스트<br/>경계를 넘어"]:::next
  z3["이어지는 퀘스트<br/>미뤄진 헌납"]:::next
  Q -.-> p10
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  Q ==> z1
  p1 --> Q
  p10 --> s_given
  p11 --> s_blackmail
  p2 --> Q
  p2 --> s_sends
  p3 --> s_ledger
  p4 --> s_ledger
  p5 --> s_ledger
  p6 --> s_saved
  p7 --> s_saved
  p8 --> s_saved
  p9 --> s_saved
  s_blackmail ==> z2
  s_blackmail ==> z3
  s_given ==> z2
  s_ledger -. "tithe_ledger_found" .-> p11
  s_saved ==> z2
```

## 시작 조건

**맵 방문 `vartan_march`**

- 맵 [바르탄 영지](../02_World_and_Maps/vartan_march.md) (맵 방문) · `data/maps/vartan_march.json:1`

**`heard_lord_sends`**

- 대화 [house_outpost/convoy](../04_Dialogue_Database/house_outpost.md#node-convoy) 「경계 안으로 사람을 데려간다면서요.」 · `data/dialogues/house_outpost.json:160`

## 단계와 풀이 길

### sends

일지 글: 영주가 사람들을 저녁의 집에 '보낸다'고 한다. 어디에든 적어 두었을 것이다. 장원 서고부터 보자.

영어: They say the lord 'sends' people to the House. It must be written down somewhere. The manor archive is the place to start.

조건: 깃발 `heard_lord_sends`

- 대화 [house_outpost/convoy](../04_Dialogue_Database/house_outpost.md#node-convoy) 「경계 안으로 사람을 데려간다면서요.」 → [`heard_lord_sends`](../10_World_State_and_Flags/flags_ghij.md#heard_lord_sends) · `data/dialogues/house_outpost.json:160`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### ledger

일지 글: 장원 서고의 장부에서 찾았다. 11년 동안 해마다 일흔 명 안팎. '올해의 헌납'이라고 적혀 있다.

영어: Found it in the ledger in the manor archive. About seventy people a year, for eleven years. It says 'this year's tithe'.

조건: 대화 태그 `tithe_ledger_found`

- [바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 영주의 장부 `tithe_ledger` (살펴보기 성공) → [`tithe_ledger_found`](../10_World_State_and_Flags/flags_stuv.md#tithe_ledger_found) · `data/maps/vartan_march.json:1404`
- [바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 맨 아래 서랍 `tithe_ledger_leonic` (조건 [동행: leonic] 그리고 꺼짐(`tithe_ledger_found`); 살펴보기 성공) → [`tithe_ledger_found`](../10_World_State_and_Flags/flags_stuv.md#tithe_ledger_found) · `data/maps/vartan_march.json:1420`
- [바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 맨 아래 서랍 `tithe_ledger_leonic` (조건 [동행: leonic] 그리고 꺼짐(`tithe_ledger_found`); 살펴보기 실패) → [`tithe_ledger_found`](../10_World_State_and_Flags/flags_stuv.md#tithe_ledger_found) · `data/maps/vartan_march.json:1420`

### saved — 완료

일지 글: 헌납을 막았다. 피난민들은 남았고, 경계는 언젠가 온다.

영어: We stopped the tithe. The refugees stay. The border will come, someday.

조건: 깃발 `act1_refugees_saved`

- 대화 [tithe_night/leonic_defy](../04_Dialogue_Database/tithe_night.md#node-leonic_defy) 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 (조건 [동행: leonic]; 설득(매력) DC 12 성공) → [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) · `data/dialogues/tithe_night.json:36`
- 대화 [tithe_night/stand_down](../04_Dialogue_Database/tithe_night.md#node-stand_down) 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지키는 걸로요.」 (설득(매력) DC 18 성공) → [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) · `data/dialogues/tithe_night.json:59`
- 대화 [tithe_night/fight](../04_Dialogue_Database/tithe_night.md#node-fight) 「그 줄 풀어. 두 번 말 안 해.」 (그 인물(대화 상대)이 쓰러지거나 물러나면) → [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) · `data/dialogues/tithe_night.json:61`
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) (조건 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`); `odric` 물러남(HP 25%)) → [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) · `data/maps/vartan_march.json:403`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +250(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, fight, king, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### given — 완료

일지 글: 우리는 헌납을 도왔다. 일흔 명이 이렌 경을 따라 경계로 걸어갔다.

영어: We helped with the tithe. Seventy people followed Sir Iren to the border.

조건: 깃발 `act1_refugees_given`

- 대화 [tithe_night/given](../04_Dialogue_Database/tithe_night.md#node-given) 「좋아요. 이백에 하죠.」 → [`act1_refugees_given`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_given) · `data/dialogues/tithe_night.json:58`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 금화 +200
- 시뮬레이션에서 켜짐: dead, leave

### blackmail — 완료

일지 글: 장부로 영주를 쥐었다. 올해 헌납은 없다. 일 년 동안은.

영어: We hold the lord by his ledger. No tithe this year. For one year.

조건: 깃발 `act1_odric_blackmailed`

- 대화 [tithe_night/blackmail](../04_Dialogue_Database/tithe_night.md#node-blackmail) 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」 (조건 `tithe_ledger_found`; 위협(매력) DC 14 성공) → [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) · `data/dialogues/tithe_night.json:60`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 금화 +300
- 시뮬레이션에서 켜짐: black

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) | `act1_refugees_given`, `act1_refugees_saved` |
| [`act1_refugees_given`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_given) | `act1_odric_blackmailed`, `act1_refugees_saved` |
| [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) | `act1_odric_blackmailed`, `act1_refugees_given` |

## 결과가 바꾸는 것

**`heard_lord_sends`** (단계 sends)

- 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 lord

**`tithe_ledger_found`** (단계 ledger)

- 대화 [camp_leonic_act1/greet](../04_Dialogue_Database/camp_leonic_act1.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [recruit_leonic/greet](../04_Dialogue_Database/recruit_leonic.md#node-greet) 선택지 6 — 선택지 조건
- 대화 [recruit_leonic/after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) 선택지 2 — 선택지 조건
- 대화 [recruit_leonic/after_given](../04_Dialogue_Database/recruit_leonic.md#node-after_given) 선택지 1 — 선택지 조건
- 대화 [tithe_night/greet](../04_Dialogue_Database/tithe_night.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [tithe_night/decide](../04_Dialogue_Database/tithe_night.md#node-decide) 선택지 2 — 선택지 조건
- [바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 맨 아래 서랍 `tithe_ledger_leonic` — 살펴보기 조건(꺼져 있어야 함)

**`act1_refugees_saved`** (단계 saved)

- 대화 [border_threshold](../04_Dialogue_Database/border_threshold.md) — 구역 진입 대화 조건
- 대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md) — 시작 노드 갈림(seventy)
- 대화 [calledan_odric/lost](../04_Dialogue_Database/calledan_odric.md#node-lost) 선택지 1 — 선택지 조건
- 대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [eve_of_border](../04_Dialogue_Database/eve_of_border.md) — 긴 휴식 장면 조건
- 대화 [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) — 시작 노드 갈림(after_saved)
- 대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 선택지 2 — 선택지 조건
- 대화 [tithe_night](../04_Dialogue_Database/tithe_night.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [vartan_steward/greet](../04_Dialogue_Database/vartan_steward.md#node-greet) 선택지 4 — 선택지 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [할다](../03_NPC_Database/halda.md)(`halda`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 오세](../03_NPC_Database/ose.md)(`ose`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [과부 이다](../03_NPC_Database/ida.md)(`ida`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [피난민](../03_NPC_Database/_groups.md#amber_fieldsmill_refugee_0)(`mill_refugee_0`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [피난민](../03_NPC_Database/_groups.md#amber_fieldsmill_refugee_0)(`mill_refugee_1`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)(`mio_mother`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오](../03_NPC_Database/mio.md)(`mio`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md) 화면 `story3` — 바닥 이야기 장면이 나타남
- [호박 평원](../02_World_and_Maps/amber_fields.md) 화면 `story4` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`halda`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`inn_halda`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`inn_orel`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md)(`inn_keeper_other`) — 인물·적 등장 조건(꺼져 있어야 함)
- [캠프](../02_World_and_Maps/camp.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#vartan_marchtithe_monk_0)(`tithe_monk_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [영지 경비](../03_NPC_Database/_groups.md#vartan_marchtithe_guard_0)(`tithe_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [영지 경비](../03_NPC_Database/_groups.md#vartan_marchtithe_guard_0)(`tithe_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [영지 경비](../03_NPC_Database/_groups.md#vartan_marchtithe_guard_0)(`tithe_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [영지 경비](../03_NPC_Database/_groups.md#vartan_marchtithe_guard_0)(`tithe_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 컷신 `vartan_tithe`([바르탄 영지](../02_World_and_Maps/vartan_march.md)) — 컷신 조건(꺼져 있어야 함)
- 퀘스트 [경계를 넘어](../05_Quest_Database/mq_crossing.md) — 퀘스트 시작
- 에필로그 `regions/mill` — 에필로그 장면
- 종 `bell_2` — 종소식 조건
- 사건 장부 `d_act1_refugees_saved` — 사건 장부
- 마을 사람 말 `gossip_vartan_march_2` — 마을 사람 말(꺼져 있어야 함)

**`act1_refugees_given`** (단계 given)

- 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 2 — 선택지 조건
- 대화 [border_threshold](../04_Dialogue_Database/border_threshold.md) — 구역 진입 대화 조건
- 대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md) — 시작 노드 갈림(thanks)
- 대화 [camp_bruna_act1/greet](../04_Dialogue_Database/camp_bruna_act1.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [eve_of_border](../04_Dialogue_Database/eve_of_border.md) — 긴 휴식 장면 조건
- 대화 [eve_of_border/greet](../04_Dialogue_Database/eve_of_border.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [iren_convoy](../04_Dialogue_Database/iren_convoy.md) — 구역 진입 대화 조건
- 대화 [iren_tithe/greet](../04_Dialogue_Database/iren_tithe.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) — 시작 노드 갈림(after_given)
- 대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 선택지 2 — 선택지 조건
- 대화 [tithe_night](../04_Dialogue_Database/tithe_night.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [vartan_steward/greet](../04_Dialogue_Database/vartan_steward.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 대화 [vartan_steward/greet](../04_Dialogue_Database/vartan_steward.md#node-greet) 선택지 6 — 선택지 조건
- 대화 [vartan_steward/greet](../04_Dialogue_Database/vartan_steward.md#node-greet) 선택지 7 — 선택지 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldshouse_monk_0)(`house_monk_0`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldshouse_monk_0)(`house_monk_1`) — 인물·적 등장 조건
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 살펴보기 여섯째 줄 `shelter_row_six` — 살펴보기 조건
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#vartan_marchtithe_monk_0)(`tithe_monk_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [영지 경비](../03_NPC_Database/_groups.md#vartan_marchtithe_guard_0)(`tithe_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [영지 경비](../03_NPC_Database/_groups.md#vartan_marchtithe_guard_0)(`tithe_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [영지 경비](../03_NPC_Database/_groups.md#vartan_marchtithe_guard_0)(`tithe_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [영지 경비](../03_NPC_Database/_groups.md#vartan_marchtithe_guard_0)(`tithe_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/_groups.md#vartan_marchbound_refugee_0)(`bound_refugee_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/_groups.md#vartan_marchbound_refugee_0)(`bound_refugee_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/_groups.md#vartan_marchbound_refugee_0)(`bound_refugee_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/_groups.md#vartan_marchbound_refugee_0)(`bound_refugee_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/_groups.md#vartan_marchbound_refugee_0)(`bound_refugee_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/_groups.md#vartan_marchbound_refugee_0)(`bound_refugee_5`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/_groups.md#vartan_marchbound_refugee_0)(`bound_refugee_6`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/_groups.md#vartan_marchbound_refugee_0)(`bound_refugee_7`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/_groups.md#vartan_marchbound_refugee_0)(`bound_refugee_8`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/_groups.md#vartan_marchbound_refugee_0)(`bound_refugee_9`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/_groups.md#vartan_marchbound_refugee_0)(`bound_refugee_10`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/_groups.md#vartan_marchbound_refugee_0)(`bound_refugee_11`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 묶인 줄(북쪽) `rope_north` — 살펴보기 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 묶인 줄(가운데) `rope_middle` — 살펴보기 조건(꺼져 있어야 함)
- 그 밖에 11곳 — [`act1_refugees_given`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_given)

**`act1_odric_blackmailed`** (단계 blackmail)

- 대화 [border_threshold](../04_Dialogue_Database/border_threshold.md) — 구역 진입 대화 조건
- 대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md) — 시작 노드 갈림(ledger)
- 대화 [debt_collector](../04_Dialogue_Database/debt_collector.md) — 구역 진입 대화 조건
- 대화 [eve_of_border](../04_Dialogue_Database/eve_of_border.md) — 긴 휴식 장면 조건
- 대화 [eve_of_border/greet](../04_Dialogue_Database/eve_of_border.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [isern_observatory_door](../04_Dialogue_Database/isern_observatory_door.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) — 시작 노드 갈림(after_saved)
- 대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 선택지 2 — 선택지 조건
- 대화 [tithe_night](../04_Dialogue_Database/tithe_night.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [vartan_steward/greet](../04_Dialogue_Database/vartan_steward.md#node-greet) 선택지 5 — 선택지 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsdebt_0)(`debt_0`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsdebt_0)(`debt_1`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 경비](../03_NPC_Database/_groups.md#amber_fieldsdebt_2)(`debt_2`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 경비](../03_NPC_Database/_groups.md#amber_fieldsdebt_2)(`debt_3`) — 인물·적 등장 조건
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 맵 변화 `act1_odric_blackmailed` — 맵 변화: mark, unlock
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) — 인물·적 등장 조건
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#vartan_marchtithe_monk_0)(`tithe_monk_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [영지 경비](../03_NPC_Database/_groups.md#vartan_marchtithe_guard_0)(`tithe_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [영지 경비](../03_NPC_Database/_groups.md#vartan_marchtithe_guard_0)(`tithe_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [영지 경비](../03_NPC_Database/_groups.md#vartan_marchtithe_guard_0)(`tithe_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [영지 경비](../03_NPC_Database/_groups.md#vartan_marchtithe_guard_0)(`tithe_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md) 맵 변화 `act1_odric_blackmailed` — 맵 변화: mark, unlock
- [바르탄 영지](../02_World_and_Maps/vartan_march.md) 화면 `story5` — 바닥 이야기 장면이 나타남
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_0` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_1` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_2` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_3` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_4` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_5` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_6` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_7` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_home` — 살펴보기 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_saved` — 살펴보기 조건(꺼져 있어야 함)
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 빈 캠프 `vs_camp_saved` — 살펴보기 조건(꺼져 있어야 함)
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 멈춘 저녁 `vs_camp_home` — 살펴보기 조건
- 컷신 `vartan_tithe`([바르탄 영지](../02_World_and_Maps/vartan_march.md)) — 컷신 조건(꺼져 있어야 함)
- 그 밖에 4곳 — [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed)

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) | `heard_lord_sends` — 퀘스트 단계 lord |
| [경계를 넘어](../05_Quest_Database/mq_crossing.md) | `act1_odric_blackmailed` — 퀘스트 시작<br>`act1_refugees_given` — 퀘스트 시작<br>`act1_refugees_saved` — 퀘스트 시작 |
| [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md) | `act1_odric_blackmailed` — 퀘스트 시작 |

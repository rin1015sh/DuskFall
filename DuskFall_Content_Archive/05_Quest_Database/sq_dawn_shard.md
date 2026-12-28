# 새벽 조각 (sq_dawn_shard)

> 셋째 닻이 끊어질 때 떨어진 해 조각. 멈춘 사람 하나를 깨운다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Dawn Shard |
| 영어 설명 | A piece of the sun that fell when the third anchor broke. It wakes one stopped person. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [재망토 단장 마로크](../03_NPC_Database/marok.md) |
| 관련 인물 | [재망토 단장 마로크](../03_NPC_Database/marok.md), [토르방 하르크](../03_NPC_Database/torvan.md) |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 끝나는 단계 | `used`, `end_unused` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:307` |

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
  Q(["퀘스트 시작<br/>새벽 조각"])
  p1["재망토 단장 마로크<br/>대화 marok_camp/truce<br/>사이라가 그랬어요. 경계 안에서 당신을 찾으…"]:::src
  p2["호박 평원 살펴보기 유리 흙  fallen_sunshard "]:::src
  s_marok["마로크가 새벽 조각을 건넸다. 멈춘 사람을 하나만 깨울 수 있…"]
  s_crater["호박 평원의 구덩이에서 새벽 조각을 주웠다. 멈춘 사람을 하나…"]
  s_used(["완료<br/>새벽 조각으로 리네를 깨웠다."]):::done
  p3["토르방 하르크<br/>대화 torvan_rine/woken<br/>(뒤따라 뛴다)"]:::src
  p4["토르방 하르크<br/>대화 torvan_rine_alone/woken<br/>(숨을 죽인다)"]:::src
  s_end_unused(["완료<br/>새벽 조각은 끝내 쓰지 않았다."]):::done
  p5["대화 calledan_threshold/cross<br/>넘는다. 저녁 들판에는 다시 못 온다."]:::src
  z1["이어지는 퀘스트<br/>일곱째 관문"]:::next
  z2["이어지는 퀘스트<br/>반해 낙인"]:::next
  z3["이어지는 퀘스트<br/>일곱 닻"]:::next
  z4["이어지는 퀘스트<br/>일곱 번의 종"]:::next
  z5["이어지는 퀘스트<br/>해시계탑"]:::next
  Q -. "has_dawn_shard" .-> p4
  Q -.-> p3
  Q -.-> p5
  p1 --> Q
  p1 --> s_crater
  p1 --> s_marok
  p2 --> Q
  p2 --> s_crater
  p2 --> s_marok
  p3 --> s_used
  p4 --> s_used
  p5 --> s_end_unused
  s_end_unused ==> z2
  s_end_unused ==> z3
  s_end_unused ==> z4
  s_end_unused ==> z5
  s_used ==> z1
```

## 시작 조건

**`has_dawn_shard`**

- 대화 [marok_camp/truce](../04_Dialogue_Database/marok_camp.md#node-truce) 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 (조건 `ashcloak_truce` 그리고 꺼짐(`ashcloak_allied`)) · `data/dialogues/marok_camp.json:52`
- [호박 평원](../02_World_and_Maps/amber_fields.md) 살펴보기 유리 흙 `fallen_sunshard` (살펴보기 성공) · `data/maps/amber_fields.json:2582`

**대화 태그 `has_dawn_shard`**

- 대화 [marok_camp/truce](../04_Dialogue_Database/marok_camp.md#node-truce) 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 (조건 `ashcloak_truce` 그리고 꺼짐(`ashcloak_allied`)) · `data/dialogues/marok_camp.json:52`
- [호박 평원](../02_World_and_Maps/amber_fields.md) 살펴보기 유리 흙 `fallen_sunshard` (살펴보기 성공) · `data/maps/amber_fields.json:2582`

## 단계와 풀이 길

### marok

일지 글: 마로크가 새벽 조각을 건넸다. 멈춘 사람을 하나만 깨울 수 있다. 누구에게 쓸지 정해야 한다.

영어: Marok gave us a dawn shard. It will wake one stopped person, and only one. We have to decide who.

조건: 깃발 `has_dawn_shard`

- 대화 [marok_camp/truce](../04_Dialogue_Database/marok_camp.md#node-truce) 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 (조건 `ashcloak_truce` 그리고 꺼짐(`ashcloak_allied`)) → [`has_dawn_shard`](../10_World_State_and_Flags/flags_ghij.md#has_dawn_shard) · `data/dialogues/marok_camp.json:52`
- [호박 평원](../02_World_and_Maps/amber_fields.md) 살펴보기 유리 흙 `fallen_sunshard` (살펴보기 성공) → [`has_dawn_shard`](../10_World_State_and_Flags/flags_ghij.md#has_dawn_shard) · `data/maps/amber_fields.json:2582`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 아이템 얻음: 새벽 조각; 아이템 얻음: 새벽 조각 ×1
- 시뮬레이션에서 켜짐: alt, black, king, leave, seat, solo, talk, x_rite, x_walk

### crater

일지 글: 호박 평원의 구덩이에서 새벽 조각을 주웠다. 멈춘 사람을 하나만 깨울 수 있다. 누구에게 쓸지 정해야 한다.

영어: We found a dawn shard in the crater in the amber fields. It will wake one stopped person, and only one. We have to decide who.

조건: 대화 태그 `has_dawn_shard`

- 대화 [marok_camp/truce](../04_Dialogue_Database/marok_camp.md#node-truce) 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 (조건 `ashcloak_truce` 그리고 꺼짐(`ashcloak_allied`)) → [`has_dawn_shard`](../10_World_State_and_Flags/flags_ghij.md#has_dawn_shard) · `data/dialogues/marok_camp.json:52`
- [호박 평원](../02_World_and_Maps/amber_fields.md) 살펴보기 유리 흙 `fallen_sunshard` (살펴보기 성공) → [`has_dawn_shard`](../10_World_State_and_Flags/flags_ghij.md#has_dawn_shard) · `data/maps/amber_fields.json:2582`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 아이템 얻음: 새벽 조각; 아이템 얻음: 새벽 조각 ×1
- 시뮬레이션에서 켜짐: alt, black, king, leave, seat, solo, talk, x_rite, x_walk

### used — 완료

일지 글: 새벽 조각으로 리네를 깨웠다.

영어: Used the dawn shard to wake Rine.

조건: 깃발 `torvan_daughter_woken`

- 대화 [torvan_rine/woken](../04_Dialogue_Database/torvan_rine.md#node-woken) 「(뒤따라 뛴다)」 → [`torvan_daughter_woken`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_woken) · `data/dialogues/torvan_rine.json:137`
- 대화 [torvan_rine_alone/woken](../04_Dialogue_Database/torvan_rine_alone.md#node-woken) 「(숨을 죽인다)」 (조건 `has_dawn_shard`) → [`torvan_daughter_woken`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_woken) · `data/dialogues/torvan_rine_alone.json:95`
- 시뮬레이션에서 켜짐: fight, king, leave, seat, talk, x_erase, x_rite

### end_unused — 완료

일지 글: 새벽 조각은 끝내 쓰지 않았다.

영어: The dawn shard was never used.

조건: 깃발 `act3_started`

- 대화 [calledan_threshold/cross](../04_Dialogue_Database/calledan_threshold.md#node-cross) 「넘는다. 저녁 들판에는 다시 못 온다.」 (조건 `knows_wick`) → [`act3_started`](../10_World_State_and_Flags/flags_abc.md#act3_started) · `data/dialogues/calledan_threshold.json:64`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

## 결과가 바꾸는 것

**`has_dawn_shard`** (단계 marok)

- 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건
- 대화 [torvan_rine/greet](../04_Dialogue_Database/torvan_rine.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [torvan_rine_alone/greet](../04_Dialogue_Database/torvan_rine_alone.md#node-greet) 선택지 1 — 선택지 조건

**`has_dawn_shard`** (단계 crater)

- 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건
- 대화 [torvan_rine/greet](../04_Dialogue_Database/torvan_rine.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [torvan_rine_alone/greet](../04_Dialogue_Database/torvan_rine_alone.md#node-greet) 선택지 1 — 선택지 조건

**`torvan_daughter_woken`** (단계 used)

- 대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 긴 휴식 장면 조건
- 대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 캠프 대화 조건
- 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 7 — 선택지 조건
- 대화 [garden_vesperon/greet](../04_Dialogue_Database/garden_vesperon.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [garden_vesperon/ask](../04_Dialogue_Database/garden_vesperon.md#node-ask) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) — 시작 노드 갈림(greet_empty)
- 대화 [torvan_gate/greet](../04_Dialogue_Database/torvan_gate.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) — 조건부 대사(꺼져 있어야 함)
- 대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) — 조건부 대사
- 대화 [torvan_gate/stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) — 조건부 대사(꺼져 있어야 함)
- 대화 [torvan_gate/stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) — 조건부 대사
- 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 1 — 선택지 조건
- [숲속 캠프](../02_World_and_Maps/camp.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine_awake` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 손을 뻗은 아이 `rine_frozen` — 살펴보기 조건(꺼져 있어야 함)
- 컷신 `seventh_rine`([일곱째 관문](../02_World_and_Maps/seventh_gate.md)) — 컷신 조건(꺼져 있어야 함)
- 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 woken
- 사건 장부 `d_torvan_daughter_woken` — 사건 장부
- 동료끼리의 말 `banter_mister` — 동료끼리의 말

**`act3_started`** (단계 end_unused)

- 대화 [calledan_threshold](../04_Dialogue_Database/calledan_threshold.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [camp_bruna_act2](../04_Dialogue_Database/camp_bruna_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_bruna_act3](../04_Dialogue_Database/camp_bruna_act3.md) — 캠프 대화 조건
- 대화 [camp_iren_act2](../04_Dialogue_Database/camp_iren_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_iren_act3](../04_Dialogue_Database/camp_iren_act3.md) — 캠프 대화 조건
- 대화 [camp_isern_act2](../04_Dialogue_Database/camp_isern_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_isern_act3](../04_Dialogue_Database/camp_isern_act3.md) — 캠프 대화 조건
- 대화 [camp_leonic_act2](../04_Dialogue_Database/camp_leonic_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_leonic_act3](../04_Dialogue_Database/camp_leonic_act3.md) — 캠프 대화 조건
- 대화 [camp_orso_act2](../04_Dialogue_Database/camp_orso_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_orso_act3](../04_Dialogue_Database/camp_orso_act3.md) — 캠프 대화 조건
- 대화 [camp_sayra_act2](../04_Dialogue_Database/camp_sayra_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md) — 캠프 대화 조건
- 대화 [dream_garden_4](../04_Dialogue_Database/dream_garden_4.md) — 긴 휴식 장면 조건
- 대화 [night_anchor](../04_Dialogue_Database/night_anchor.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [night_border](../04_Dialogue_Database/night_border.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [night_tithe](../04_Dialogue_Database/night_tithe.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 act3
- 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 end_left (완료)
- 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 시작
- 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 gate
- 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 end_gate (완료)
- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 시작
- 종 `bell_5` — 종이 울리는 조건
- 동료끼리의 말 `banter_calledan_shadow` — 동료끼리의 말
- 동료끼리의 말 `banter_last_street` — 동료끼리의 말
- 동료끼리의 말 `banter_quiet_city` — 동료끼리의 말

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [일곱째 관문](../05_Quest_Database/cq_torvan.md) | `torvan_daughter_woken` — 퀘스트 단계 woken |
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | `act3_started` — 퀘스트 단계 act3 |
| [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) | `act3_started` — 퀘스트 단계 end_left (완료) |
| [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) | `act3_started` — 퀘스트 단계 end_gate (완료)<br>`act3_started` — 퀘스트 단계 gate<br>`act3_started` — 퀘스트 시작 |
| [해시계탑](../05_Quest_Database/mq_gnomon.md) | `act3_started` — 퀘스트 시작 |

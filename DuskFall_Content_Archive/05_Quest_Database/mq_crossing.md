# 경계를 넘어 (mq_crossing)

> 답은 황혼 경계 안에 있다. 넘으면 돌아올 수 없다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Across the Border |
| 영어 설명 | The answer lies beyond the dusk border. There's no coming back once we cross. |
| 갈래 | 메인 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [오드릭 바르탄](../03_NPC_Database/odric.md) |
| 관련 인물 | [오드릭 바르탄](../03_NPC_Database/odric.md) |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 끝나는 단계 | `crossed` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:128` |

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
  Q(["퀘스트 시작<br/>경계를 넘어"])
  p1["맵 바르탄 영지<br/>맵 방문"]:::src
  p2["오드릭 바르탄<br/>대화 tithe_night/leonic_defy<br/>레오닉, 당신이 막아요. 당신 땅이기도 하잖…<br/>판정 설득(매력) DC 12 성공"]:::src
  p3["오드릭 바르탄<br/>대화 tithe_night/stand_down<br/>칸을 하나 더 만들어요. 피난민을 무장시켜서…<br/>판정 설득(매력) DC 18 성공"]:::src
  p4["오드릭 바르탄<br/>대화 tithe_night/fight<br/>그 줄 풀어. 두 번 말 안 해."]:::src
  p5["바르탄 영지의 오드릭 바르탄( odric )<br/> odric  물러남(HP 25%)"]:::src
  p6["오드릭 바르탄<br/>대화 tithe_night/given<br/>좋아요. 이백에 하죠."]:::src
  p7["오드릭 바르탄<br/>대화 tithe_night/blackmail<br/>그 장부, 지금 내 손에 있어. 올해 헌납은…<br/>판정 위협(매력) DC 14 성공"]:::src
  s_seven["15년 전, 같은 낙인의 일곱이 해를 멈췄다."]
  p8["대화 eve_of_border/letter<br/>(사이라의 전령이 두고 간 편지를 편다)"]:::src
  p9["대화 eve_of_border/hymn<br/>(이렌이 건넨 낡은 찬송집을 편다)"]:::src
  p10["대화 eve_of_border/decree<br/>(오드릭의 서고에서 가져온 공문 꾸러미를 푼…"]:::src
  p11["대화 eve_of_border/dream<br/>(그냥 눈을 감는다)"]:::src
  s_crossed(["완료<br/>황혼 경계를 넘었다."]):::done
  p12["대화 border_threshold/cross<br/>넘는다. 남은 일은 여기 두고 간다."]:::src
  z1["이어지는 퀘스트<br/>반해 낙인"]:::next
  Q -. "act1_odric_blackmailed" .-> p10
  Q -. "act1_odric_blackmailed" .-> p11
  Q -. "act1_odric_blackmailed" .-> p12
  Q -. "act1_odric_blackmailed" .-> p8
  Q -. "act1_odric_blackmailed" .-> p9
  Q -. "act1_refugees_given" .-> p10
  Q -. "act1_refugees_given" .-> p11
  Q -. "act1_refugees_given" .-> p12
  Q -. "act1_refugees_given" .-> p8
  Q -. "act1_refugees_given" .-> p9
  Q -. "act1_refugees_saved" .-> p10
  Q -. "act1_refugees_saved" .-> p11
  Q -. "act1_refugees_saved" .-> p12
  Q -. "act1_refugees_saved" .-> p8
  Q -. "act1_refugees_saved" .-> p9
  p1 --> Q
  p10 --> s_seven
  p11 --> s_seven
  p12 --> s_crossed
  p2 --> Q
  p3 --> Q
  p4 --> Q
  p5 --> Q
  p6 --> Q
  p7 --> Q
  p8 --> s_seven
  p9 --> s_seven
  s_crossed ==> z1
  s_seven ==> z1
```

## 시작 조건

**(맵 방문 `vartan_march` 그리고 `act1_refugees_saved`)**

- 맵 [바르탄 영지](../02_World_and_Maps/vartan_march.md) (맵 방문) · `data/maps/vartan_march.json:1`

**(맵 방문 `vartan_march` 그리고 `act1_refugees_saved`)**

- 대화 [tithe_night/leonic_defy](../04_Dialogue_Database/tithe_night.md#node-leonic_defy) 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 (조건 [동행: leonic]; 설득(매력) DC 12 성공) · `data/dialogues/tithe_night.json:37`
- 대화 [tithe_night/stand_down](../04_Dialogue_Database/tithe_night.md#node-stand_down) 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지키는 걸로요.」 (설득(매력) DC 18 성공) · `data/dialogues/tithe_night.json:61`
- 대화 [tithe_night/fight](../04_Dialogue_Database/tithe_night.md#node-fight) 「그 줄 풀어. 두 번 말 안 해.」 (그 인물(대화 상대)이 쓰러지거나 물러나면) · `data/dialogues/tithe_night.json:63`
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) (조건 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`); `odric` 물러남(HP 25%)) · `data/maps/vartan_march.json:254`

**(맵 방문 `vartan_march` 그리고 `act1_refugees_given`)**

- 맵 [바르탄 영지](../02_World_and_Maps/vartan_march.md) (맵 방문) · `data/maps/vartan_march.json:1`

**(맵 방문 `vartan_march` 그리고 `act1_refugees_given`)**

- 대화 [tithe_night/given](../04_Dialogue_Database/tithe_night.md#node-given) 「좋아요. 이백에 하죠.」 · `data/dialogues/tithe_night.json:60`

**(맵 방문 `vartan_march` 그리고 `act1_odric_blackmailed`)**

- 맵 [바르탄 영지](../02_World_and_Maps/vartan_march.md) (맵 방문) · `data/maps/vartan_march.json:1`

**(맵 방문 `vartan_march` 그리고 `act1_odric_blackmailed`)**

- 대화 [tithe_night/blackmail](../04_Dialogue_Database/tithe_night.md#node-blackmail) 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」 (조건 `tithe_ledger_found`; 위협(매력) DC 14 성공) · `data/dialogues/tithe_night.json:62`

## 단계와 풀이 길

### seven

일지 글: 15년 전, 같은 낙인의 일곱이 해를 멈췄다.

영어: Fifteen years ago, seven with this same mark stopped the sun.

조건: 깃발 `act1_seven_truth`

- 대화 [eve_of_border/letter](../04_Dialogue_Database/eve_of_border.md#node-letter) 「(사이라의 전령이 두고 간 편지를 편다)」 (조건 `ashcloak_truce`) → [`act1_seven_truth`](../10_World_State_and_Flags/flags_abc.md#act1_seven_truth) · `data/dialogues/eve_of_border.json:73`
- 대화 [eve_of_border/hymn](../04_Dialogue_Database/eve_of_border.md#node-hymn) 「(이렌이 건넨 낡은 찬송집을 편다)」 (조건 `act1_refugees_given`) → [`act1_seven_truth`](../10_World_State_and_Flags/flags_abc.md#act1_seven_truth) · `data/dialogues/eve_of_border.json:95`
- 대화 [eve_of_border/decree](../04_Dialogue_Database/eve_of_border.md#node-decree) 「(오드릭의 서고에서 가져온 공문 꾸러미를 푼다)」 (조건 `act1_odric_blackmailed`) → [`act1_seven_truth`](../10_World_State_and_Flags/flags_abc.md#act1_seven_truth) · `data/dialogues/eve_of_border.json:117`
- 대화 [eve_of_border/dream](../04_Dialogue_Database/eve_of_border.md#node-dream) 「(그냥 눈을 감는다)」 → [`act1_seven_truth`](../10_World_State_and_Flags/flags_abc.md#act1_seven_truth) · `data/dialogues/eve_of_border.json:139`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### crossed — 완료

일지 글: 황혼 경계를 넘었다.

영어: We crossed the dusk border.

조건: 깃발 `act2_started`

- 대화 [border_threshold/cross](../04_Dialogue_Database/border_threshold.md#node-cross) 「넘는다. 남은 일은 여기 두고 간다.」 → [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) · `data/dialogues/border_threshold.json:89`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) | `act1_refugees_given`, `act1_refugees_saved` |
| [`act1_refugees_given`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_given) | `act1_odric_blackmailed`, `act1_refugees_saved` |
| [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) | `act1_odric_blackmailed`, `act1_refugees_given` |

## 결과가 바꾸는 것

**`act1_seven_truth`** (단계 seven)

- 대화 [eve_of_border](../04_Dialogue_Database/eve_of_border.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 seven

**`act2_started`** (단계 crossed)

- 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 긴 휴식 장면 조건
- 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 캠프 대화 조건
- 대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 긴 휴식 장면 조건
- 대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 캠프 대화 조건
- 대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 긴 휴식 장면 조건
- 대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 캠프 대화 조건
- 대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 긴 휴식 장면 조건
- 대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 캠프 대화 조건
- 대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 긴 휴식 장면 조건
- 대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 캠프 대화 조건
- 대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 긴 휴식 장면 조건
- 대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 캠프 대화 조건
- 대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 긴 휴식 장면 조건
- 대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 캠프 대화 조건
- 대화 [border_threshold](../04_Dialogue_Database/border_threshold.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [camp_bruna_act1](../04_Dialogue_Database/camp_bruna_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_bruna_act2](../04_Dialogue_Database/camp_bruna_act2.md) — 캠프 대화 조건
- 대화 [camp_iren_act1](../04_Dialogue_Database/camp_iren_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_iren_act2](../04_Dialogue_Database/camp_iren_act2.md) — 캠프 대화 조건
- 대화 [camp_isern_act1](../04_Dialogue_Database/camp_isern_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_isern_act2](../04_Dialogue_Database/camp_isern_act2.md) — 캠프 대화 조건
- 대화 [camp_leonic_act1](../04_Dialogue_Database/camp_leonic_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_leonic_act2](../04_Dialogue_Database/camp_leonic_act2.md) — 캠프 대화 조건
- 대화 [camp_orso_act1](../04_Dialogue_Database/camp_orso_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_orso_act2](../04_Dialogue_Database/camp_orso_act2.md) — 캠프 대화 조건
- 대화 [camp_sayra_act1](../04_Dialogue_Database/camp_sayra_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_sayra_act2](../04_Dialogue_Database/camp_sayra_act2.md) — 캠프 대화 조건
- 대화 [camp_tis_act1](../04_Dialogue_Database/camp_tis_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_tis_act2](../04_Dialogue_Database/camp_tis_act2.md) — 캠프 대화 조건
- 대화 [camp_torvan_act1](../04_Dialogue_Database/camp_torvan_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_torvan_act2](../04_Dialogue_Database/camp_torvan_act2.md) — 캠프 대화 조건
- 대화 [clash_orso_iren](../04_Dialogue_Database/clash_orso_iren.md) — 캠프 대화 조건
- 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건
- 대화 [lamplighter_bill](../04_Dialogue_Database/lamplighter_bill.md) — 긴 휴식 장면 조건
- 대화 [night_border](../04_Dialogue_Database/night_border.md) — 긴 휴식 장면 조건
- 대화 [night_well](../04_Dialogue_Database/night_well.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [sq_rowan](../04_Dialogue_Database/sq_rowan.md) — 시작 노드 갈림(taken)
- 대화 [sq_rowan](../04_Dialogue_Database/sq_rowan.md) — 시작 노드 갈림(mill)
- 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 구역 진입 대화 조건
- 대화 [vm_camp_night](../04_Dialogue_Database/vm_camp_night.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 그 밖에 6곳 — [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started)

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | `act1_seven_truth` — 퀘스트 단계 seven<br>`act2_started` — 퀘스트 단계 crossed |

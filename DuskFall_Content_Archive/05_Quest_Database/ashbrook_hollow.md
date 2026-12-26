# 움푹 땅의 회색귀 (ashbrook_hollow)

> 서쪽 능선 아래 움푹 땅에 고블린 무리가 숨어 있다. 굶주린 피난민이다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Greyears of the Hollow |
| 영어 설명 | A goblin band hides in the hollow below the western ridge. Starving refugees. |
| 갈래 | 1막 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md), [goblin_a](../03_NPC_Database/test_arena__goblin_a.md) |
| 관련 인물 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md), [goblin_a](../03_NPC_Database/test_arena__goblin_a.md), [이야기꾼 니브](../03_NPC_Database/hollow_boss.md), [감독관 브렉](../03_NPC_Database/ashbrook_vale__brek.md) |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [시험 동굴](../02_World_and_Maps/test_arena.md) |
| 끝나는 단계 | `resettled`, `sold`, `scattered`, `cleared` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, king, leave, seat, solo, talk, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:204` |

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
  Q(["퀘스트 시작<br/>움푹 땅의 회색귀"])
  p1["맵 잿개울 골짜기<br/>맵 방문"]:::src
  p2["회색귀 두목 그루샥<br/>대화 goblin_toll/deal<br/>상자를 열면 반은 너희 거야. 대신 길을 비…<br/>판정 설득(매력) DC 10 성공"]:::src
  p3["회색귀 두목 그루샥<br/>대화 goblin_toll/fed<br/>내 식량 나눠 줄게. 지금, 여기서."]:::src
  s_story["회색귀 부족은 경계 쪽에서 왔다. 살던 굴이 해가 지지 않는 …"]
  p4["이야기꾼 니브<br/>대화 greyear_hollow/why<br/>왜 여기 숨어 있어요?"]:::src
  p5["이야기꾼 니브<br/>대화 greyear_hollow/tl_spores<br/>그 항아리, 종균이죠? 흙을 말리면 안 돼요…"]:::src
  s_buyer["바르탄 광산 감독관 브렉이 고블린을 머릿수당 사겠다고 한다."]
  p6["감독관 브렉<br/>대화 vartan_recruiter/gob<br/>사람이 아니어도 된다고요?"]:::src
  p7["감독관 브렉<br/>대화 vartan_recruiter/tl_chains<br/>'상관없다'는 말, 저도 여러 번 들어 봤어…"]:::src
  s_resettled(["완료<br/>니브 할매의 무리가 남쪽 불탄 농가로 옮겨 갔다."]):::done
  p8["이야기꾼 니브<br/>대화 greyear_hollow/resettle<br/>남쪽에 불탄 농가가 비어 있어요. 거기라면 …<br/>판정 설득(매력) DC 15 성공"]:::src
  s_sold(["완료<br/>무리를 바르탄 광산에 넘겼다. 브렉이 머릿수를 세고 값을 치렀…"]):::done
  p9["이야기꾼 니브<br/>대화 greyear_hollow/sold<br/>사슬은 없어요. 일하면 밥이 나오고요.<br/>판정 기만(매력) DC 12 성공"]:::src
  s_scattered(["완료<br/>무리를 골짜기 밖으로 쫓아냈다."]):::done
  p10["이야기꾼 니브<br/>대화 greyear_hollow/scatter<br/>이 골짜기에서 나가. 지금 당장.<br/>판정 위협(매력) DC 14 성공"]:::src
  s_slain["움푹 땅에서 회색귀와 싸웠다."]
  p11["이야기꾼 니브<br/>대화 greyear_hollow/fight<br/>이 골짜기에서 나가. 지금 당장.<br/>판정 위협(매력) DC 14 실패"]:::src
  s_cleared(["완료<br/>움푹 땅이 조용해졌다."]):::done
  p12["잿개울 골짜기 구역 고블린 움푹 땅<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화 해…"]:::src
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  p1 --> Q
  p10 --> s_scattered
  p11 --> s_slain
  p12 --> s_cleared
  p2 --> Q
  p3 --> Q
  p4 --> s_story
  p5 --> s_story
  p6 --> s_buyer
  p7 --> s_buyer
  p8 --> s_resettled
  p9 --> s_sold
  s_buyer -. "vartan_recruiter_met" .-> p9
```

## 시작 조건

**맵 방문 `ashbrook_vale`**

- 맵 [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) (맵 방문) · `data/maps/ashbrook_vale.json:1`

**`goblins_fed_watch`**

- 대화 [goblin_toll/deal](../04_Dialogue_Database/goblin_toll.md#node-deal) 「상자를 열면 반은 너희 거야. 대신 길을 비켜.」 (조건 `goblin_starving`; 설득(매력) DC 10 성공) · `data/dialogues/goblin_toll.json:274`
- 대화 [goblin_toll/fed](../04_Dialogue_Database/goblin_toll.md#node-fed) 「내 식량 나눠 줄게. 지금, 여기서.」 (조건 `goblin_starving`) · `data/dialogues/goblin_toll.json:295`

## 단계와 풀이 길

### story

일지 글: 회색귀 부족은 경계 쪽에서 왔다. 살던 굴이 해가 지지 않는 저녁에 삼켜졌다고 한다.

영어: The Greyears came from over by the border. They say their warren was swallowed by the evening that never ends.

조건: 깃발 `greyear_story_heard`

- 대화 [greyear_hollow/why](../04_Dialogue_Database/greyear_hollow.md#node-why) 「왜 여기 숨어 있어요?」 → [`greyear_story_heard`](../10_World_State_and_Flags/flags_ghij.md#greyear_story_heard) · `data/dialogues/greyear_hollow.json:22`
- 대화 [greyear_hollow/tl_spores](../04_Dialogue_Database/greyear_hollow.md#node-tl_spores) 「그 항아리, 종균이죠? 흙을 말리면 안 돼요. 그늘에 두고 물을 하루 두 번.」 (조건 ([직업: druid] 또는 [직업: ranger] 또는 [숙련: nature]) 그리고 꺼짐(`tl_spores_said`)) → [`greyear_story_heard`](../10_World_State_and_Flags/flags_ghij.md#greyear_story_heard) · `data/dialogues/greyear_hollow.json:51`
- 시뮬레이션에서 켜짐: dead, fight, x_erase

### buyer

일지 글: 바르탄 광산 감독관 브렉이 고블린을 머릿수당 사겠다고 한다.

영어: Overseer Brek of the Vartan mines will buy goblins by the head.

조건: 깃발 `vartan_recruiter_met`

- 대화 [vartan_recruiter/gob](../04_Dialogue_Database/vartan_recruiter.md#node-gob) 「사람이 아니어도 된다고요?」 → [`vartan_recruiter_met`](../10_World_State_and_Flags/flags_stuv.md#vartan_recruiter_met) · `data/dialogues/vartan_recruiter.json:15`
- 대화 [vartan_recruiter/tl_chains](../04_Dialogue_Database/vartan_recruiter.md#node-tl_chains) 「'상관없다'는 말, 저도 여러 번 들어 봤어요. 그다음엔 늘 사슬이 나오던데요.」 (조건 ([종족: half_orc] 또는 [종족: tiefling] 또는 [종족: drow] 또는 [종족: dwarf]) 그리고 꺼짐(`tl_chains_said`)) → [`vartan_recruiter_met`](../10_World_State_and_Flags/flags_stuv.md#vartan_recruiter_met) · `data/dialogues/vartan_recruiter.json:22`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### resettled — 완료

일지 글: 니브 할매의 무리가 남쪽 불탄 농가로 옮겨 갔다.

영어: Gran Niv's band moved to the burned farm in the south.

조건: 깃발 `goblins_resettled`

- 대화 [greyear_hollow/resettle](../04_Dialogue_Database/greyear_hollow.md#node-resettle) 「남쪽에 불탄 농가가 비어 있어요. 거기라면 살 수 있을 거예요.」 (설득(매력) DC 15 성공) → [`goblins_resettled`](../10_World_State_and_Flags/flags_ghij.md#goblins_resettled) · `data/dialogues/greyear_hollow.json:35`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +75(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, king, leave, seat, solo, talk

### sold — 완료

일지 글: 무리를 바르탄 광산에 넘겼다. 브렉이 머릿수를 세고 값을 치렀다.

영어: We handed the band over to the Vartan mines. Brek counted heads and paid.

조건: 깃발 `goblins_sold`

- 대화 [greyear_hollow/sold](../04_Dialogue_Database/greyear_hollow.md#node-sold) 「사슬은 없어요. 일하면 밥이 나오고요.」 (조건 `vartan_recruiter_met`; 기만(매력) DC 12 성공) → [`goblins_sold`](../10_World_State_and_Flags/flags_ghij.md#goblins_sold) · `data/dialogues/greyear_hollow.json:44`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 금화 +60
- 시뮬레이션에서 켜짐: x_rite

### scattered — 완료

일지 글: 무리를 골짜기 밖으로 쫓아냈다.

영어: Drove the band out of the vale.

조건: 깃발 `goblins_scattered`

- 대화 [greyear_hollow/scatter](../04_Dialogue_Database/greyear_hollow.md#node-scatter) 「이 골짜기에서 나가. 지금 당장.」 (위협(매력) DC 14 성공) → [`goblins_scattered`](../10_World_State_and_Flags/flags_ghij.md#goblins_scattered) · `data/dialogues/greyear_hollow.json:48`
- 시뮬레이션에서 켜짐: x_walk

### slain

일지 글: 움푹 땅에서 회색귀와 싸웠다.

영어: We fought the Greyears in the hollow.

조건: 깃발 `goblins_slain`

- 대화 [greyear_hollow/fight](../04_Dialogue_Database/greyear_hollow.md#node-fight) 「이 골짜기에서 나가. 지금 당장.」 (위협(매력) DC 14 실패; 그 인물(대화 상대)이 죽으면) → [`goblins_slain`](../10_World_State_and_Flags/flags_ghij.md#goblins_slain) · `data/dialogues/greyear_hollow.json:49`
- 시뮬레이션에서 켜짐: dead, fight, x_erase

### cleared — 완료

일지 글: 움푹 땅이 조용해졌다.

영어: The hollow is quiet.

조건: 구역 정리 `hollow`

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 구역 고블린 움푹 땅 (구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) → `zone_cleared:hollow` · `data/maps/ashbrook_vale.json:722`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 구역 정리 경험치

## 결과가 바꾸는 것

**`greyear_story_heard`** (단계 story)

- 대화 [greyear_hollow/greet](../04_Dialogue_Database/greyear_hollow.md#node-greet) 선택지 6 — 선택지 조건

**`vartan_recruiter_met`** (단계 buyer)

- 대화 [greyear_hollow/greet](../04_Dialogue_Database/greyear_hollow.md#node-greet) 선택지 7 — 선택지 조건

**`goblins_resettled`** (단계 resettled)

- 대화 [calledan_inn_halda/greet](../04_Dialogue_Database/calledan_inn_halda.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [calledan_inn_merchant/greet](../04_Dialogue_Database/calledan_inn_merchant.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [calledan_inn_orel/greet](../04_Dialogue_Database/calledan_inn_orel.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md) — 시작 노드 갈림(settled)
- 대화 [recruit_bruna/terms](../04_Dialogue_Database/recruit_bruna.md#node-terms) 선택지 2 — 선택지 조건
- 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 4 — 선택지 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [고블린 전사](../03_NPC_Database/_groups.md#ashbrook_valefarm_settler_a)(`farm_settler_a`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [고블린 전사](../03_NPC_Database/_groups.md#ashbrook_valefarm_settler_a)(`farm_settler_b`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [고블린 전사](../03_NPC_Database/_groups.md#ashbrook_valefarm_settler_a)(`farm_settler_c`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story23` — 바닥 이야기 장면이 나타남
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) — 인물·적 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) — 인물·적 등장 조건
- 에필로그 `regions/greyears` — 에필로그 장면
- 종 `bell_2` — 종소식 조건
- 사건 장부 `d_goblins_resettled` — 사건 장부

**`goblins_sold`** (단계 sold)

- 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 3 — 선택지 조건
- 대화 [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md) — 시작 노드 갈림(settled)
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 살펴보기 줄 끝의 작은 형체들 `greyears_frozen` — 살펴보기 조건
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [사슬에 묶인 회색귀](../03_NPC_Database/_groups.md#vartan_marchchained_greyear_0)(`chained_greyear_0`) — 인물·적 등장 조건
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [사슬에 묶인 회색귀](../03_NPC_Database/_groups.md#vartan_marchchained_greyear_0)(`chained_greyear_1`) — 인물·적 등장 조건
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [사슬에 묶인 회색귀](../03_NPC_Database/_groups.md#vartan_marchchained_greyear_0)(`chained_greyear_2`) — 인물·적 등장 조건
- [바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 사슬에 묶인 회색귀 `chained_greyears` — 살펴보기 조건
- 에필로그 `regions/greyears_wake` — 에필로그 장면
- 종 `bell_2` — 종소식 조건
- 사건 장부 `d_goblins_sold` — 사건 장부

**`goblins_scattered`** (단계 scattered)

- 대화 [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md) — 시작 노드 갈림(settled)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_0`) — 인물·적 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_1`) — 인물·적 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_2`) — 인물·적 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_3`) — 인물·적 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 굶어 쓰러진 자리 `starved_camp` — 살펴보기 조건
- 사건 장부 `d_goblins_scattered` — 사건 장부

**`goblins_slain`** (단계 slain)

- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_0`) — 인물·적 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_1`) — 인물·적 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_2`) — 인물·적 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_3`) — 인물·적 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 굶어 쓰러진 자리 `starved_camp` — 살펴보기 조건
- 종 `bell_2` — 종소식 조건

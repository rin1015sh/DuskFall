# 어미버섯 (sq_mother_cap)

> 굳은 새끼 여덟이 열다섯 해 동안 하나도 닳지 않았다. 무언가 그 꿈을 먹고 있다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Mother Cap |
| 영어 설명 | Eight frozen children haven't worn at all in fifteen years. Something is eating their dreams. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md), [잠든 채 걷는 핍](../03_NPC_Database/pib.md), [어미버섯](../03_NPC_Database/mother_cap.md) |
| 관련 인물 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md), [잠든 채 걷는 핍](../03_NPC_Database/pib.md), [어미버섯](../03_NPC_Database/mother_cap.md) |
| 맵 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |
| 끝나는 단계 | `asleep`, `spared`, `burned_safe`, `burned_lost` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/greyear_warren_quests.json:6` |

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
  Q(["퀘스트 시작<br/>어미버섯"])
  p1["회색귀 두목 그루샥<br/>대화 gw_grushak/home 1번<br/>그래서 온 거구나. 부르러."]:::src
  p2["회색귀 두목 그루샥<br/>대화 gw_grushak/way 1번<br/>앞장서 줘."]:::src
  p3["회색귀 두목 그루샥<br/>대화 gw_grushak/way 2번<br/>우리는 정면으로 갈게. 너는 우물방에서 기다…"]:::src
  p4["회색귀 두목 그루샥<br/>대화 gw_grushak_well/carry 2번<br/>끊고 올게."]:::src
  ms_gw_know_kids["그 밖의 시작 5곳"]:::src
  p5["잠든 채 걷는 핍<br/>대화 gw_pib/mama 1번<br/>꿈이 다 없어지면 어떻게 되니?"]:::src
  p6["회색귀 두목 그루샥<br/>대화 gw_grushak_well/moved 1번<br/>(장갑을 받는다)"]:::src
  p7["잠든 채 걷는 핍<br/>대화 gw_pib/carry 1번<br/>(우물방에 줄을 세워 눕힌다)"]:::src
  p8["회색귀 옛 굴의 어미버섯( mother_cap )<br/> mother_cap  죽음(death_fl…"]:::src
  p9["어미버섯<br/>대화 gw_mother/sleep 1번<br/>(심지를 거둔다)<br/>판정 위협(매력) DC 17 성공"]:::src
  p10["어미버섯<br/>대화 gw_mother/spare 1번<br/>(갓을 집어 든다)"]:::src
  s_kids["새끼들의 발목마다 버섯 뿌리가 감겨 있다."]
  m_gw_know_kids["그 밖의 5곳"]:::src
  s_three["남은 꿈은 셋이다. 다 먹히면 새끼들은 저 걸어 다니는 버섯이…"]
  p11["어미버섯<br/>대화 gw_mother/tl_taste<br/>뿌리 끝이 하얗게 말랐네. 배부른 게 아니라…"]:::src
  p12["잠든 채 걷는 핍<br/>대화 gw_pib/gone 1번<br/>…데리러 올게."]:::src
  s_roots["뿌리 마디 셋을 끊었다. 이제 새끼들을 옮길 수 있다."]
  p13["회색귀 옛 굴 물체·장치  root_knot_a <br/>장치 작동(gw_knots 3개 모두)"]:::src
  p14["회색귀 옛 굴 물체·장치  root_knot_b <br/>장치 작동(gw_knots 3개 모두)"]:::src
  p15["회색귀 옛 굴 물체·장치  root_knot_c <br/>장치 작동(gw_knots 3개 모두)"]:::src
  s_moved["새끼 여덟을 우물방으로 옮겼다."]
  s_asleep(["완료<br/>어미버섯이 홀씨로 돌아가 잠들었다."]):::done
  s_spared(["완료<br/>꿈 하나를 주고 어미버섯에게 새끼들을 맡겼다."]):::done
  s_burned_safe(["완료<br/>새끼들을 옮긴 뒤 어미버섯을 쓰러뜨렸다."]):::done
  s_burned_lost(["완료<br/>어미버섯을 쓰러뜨렸다. 뿌리가 마르고, 새끼들이 닳기 시작했다…"]):::done
  n_gw_kids_moved{{"gw_kids_moved 꺼져 있음"}}
  Q -. "gw_know_kids" .-> p6
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p14
  Q -.-> p15
  m_gw_know_kids --> s_kids
  ms_gw_know_kids --> Q
  n_gw_kids_moved --> s_burned_lost
  p1 --> Q
  p1 --> s_kids
  p10 --> Q
  p10 --> s_spared
  p11 --> s_three
  p12 --> s_three
  p13 --> s_roots
  p14 --> s_roots
  p15 --> s_roots
  p2 --> Q
  p2 --> s_kids
  p3 --> Q
  p3 --> s_kids
  p4 --> Q
  p4 --> s_kids
  p5 --> Q
  p6 --> Q
  p6 --> s_burned_safe
  p6 --> s_moved
  p7 --> Q
  p7 --> s_burned_safe
  p7 --> s_moved
  p8 --> Q
  p8 --> s_burned_lost
  p8 --> s_burned_safe
  p9 --> Q
  p9 --> s_asleep
  s_roots -. "gw_roots_cut" .-> p6
  s_roots -. "gw_roots_cut" .-> p7
```

## 시작 조건

**대화 태그 `gw_know_kids`**

- 대화 [gw_grushak/home](../04_Dialogue_Database/gw_grushak.md#node-home) 선택지 1 「그래서 온 거구나. 부르러.」 · `data/dialogues/gw_grushak.json:10`
- 대화 [gw_grushak/way](../04_Dialogue_Database/gw_grushak.md#node-way) 선택지 1 「앞장서 줘.」 · `data/dialogues/gw_grushak.json:11`
- 대화 [gw_grushak/way](../04_Dialogue_Database/gw_grushak.md#node-way) 선택지 2 「우리는 정면으로 갈게. 너는 우물방에서 기다려.」 · `data/dialogues/gw_grushak.json:11`
- 대화 [gw_grushak_well/carry](../04_Dialogue_Database/gw_grushak_well.md#node-carry) 선택지 2 「끊고 올게.」 (조건 `gw_know_kids` 그리고 꺼짐(`gw_kids_moved`)) · `data/dialogues/gw_grushak_well.json:15`
- 대화 [gw_pib/greet](../04_Dialogue_Database/gw_pib.md#node-greet) 선택지 4 「아니야. 더 자.」 · `data/dialogues/gw_pib.json:9`
- 대화 [gw_pib/mama](../04_Dialogue_Database/gw_pib.md#node-mama) 선택지 1 「꿈이 다 없어지면 어떻게 되니?」 · `data/dialogues/gw_pib.json:10`
- 대화 [gw_pib/talk](../04_Dialogue_Database/gw_pib.md#node-talk) 선택지 2 「그럼 나머지 반도 좀 자.」 · `data/dialogues/gw_pib.json:12`
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 닳지 않은 새끼들 `unworn_kids` (살펴보기 성공) · `data/maps/greyear_warren.json:561`
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 닳지 않은 새끼들 `unworn_kids` (살펴보기 실패) · `data/maps/greyear_warren.json:561`

**`gw_know_kids`**

- 대화 [gw_grushak/home](../04_Dialogue_Database/gw_grushak.md#node-home) 선택지 1 「그래서 온 거구나. 부르러.」 · `data/dialogues/gw_grushak.json:10`
- 대화 [gw_grushak/way](../04_Dialogue_Database/gw_grushak.md#node-way) 선택지 1 「앞장서 줘.」 · `data/dialogues/gw_grushak.json:11`
- 대화 [gw_grushak/way](../04_Dialogue_Database/gw_grushak.md#node-way) 선택지 2 「우리는 정면으로 갈게. 너는 우물방에서 기다려.」 · `data/dialogues/gw_grushak.json:11`
- 대화 [gw_grushak_well/carry](../04_Dialogue_Database/gw_grushak_well.md#node-carry) 선택지 2 「끊고 올게.」 (조건 `gw_know_kids` 그리고 꺼짐(`gw_kids_moved`)) · `data/dialogues/gw_grushak_well.json:15`
- 대화 [gw_pib/greet](../04_Dialogue_Database/gw_pib.md#node-greet) 선택지 4 「아니야. 더 자.」 · `data/dialogues/gw_pib.json:9`
- 대화 [gw_pib/mama](../04_Dialogue_Database/gw_pib.md#node-mama) 선택지 1 「꿈이 다 없어지면 어떻게 되니?」 · `data/dialogues/gw_pib.json:10`
- 대화 [gw_pib/talk](../04_Dialogue_Database/gw_pib.md#node-talk) 선택지 2 「그럼 나머지 반도 좀 자.」 · `data/dialogues/gw_pib.json:12`
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 닳지 않은 새끼들 `unworn_kids` (살펴보기 성공) · `data/maps/greyear_warren.json:561`
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 닳지 않은 새끼들 `unworn_kids` (살펴보기 실패) · `data/maps/greyear_warren.json:561`

**`gw_heard_mother`**

- 대화 [gw_pib/mama](../04_Dialogue_Database/gw_pib.md#node-mama) 선택지 1 「꿈이 다 없어지면 어떻게 되니?」 · `data/dialogues/gw_pib.json:10`

**`gw_kids_moved`**

- 대화 [gw_grushak_well/moved](../04_Dialogue_Database/gw_grushak_well.md#node-moved) 선택지 1 「(장갑을 받는다)」 (조건 `gw_know_kids` 그리고 꺼짐(`gw_kids_moved`) 그리고 `gw_roots_cut`) · `data/dialogues/gw_grushak_well.json:16`
- 대화 [gw_pib/carry](../04_Dialogue_Database/gw_pib.md#node-carry) 선택지 1 「(우물방에 줄을 세워 눕힌다)」 (조건 `gw_roots_cut`) · `data/dialogues/gw_pib.json:13`

**`gw_mother_burned`**

- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [어미버섯](../03_NPC_Database/mother_cap.md)(`mother_cap`) (조건 꺼짐(`gw_mother_asleep`); `mother_cap` 죽음(death_flags)) · `data/maps/greyear_warren.json:15`

**`gw_mother_asleep`**

- 대화 [gw_mother/sleep](../04_Dialogue_Database/gw_mother.md#node-sleep) 선택지 1 「(심지를 거둔다)」 (위협(매력) DC 17 성공) · `data/dialogues/gw_mother.json:35`

**`gw_mother_spared`**

- 대화 [gw_mother/spare](../04_Dialogue_Database/gw_mother.md#node-spare) 선택지 1 「(갓을 집어 든다)」 · `data/dialogues/gw_mother.json:38`

## 단계와 풀이 길

### kids

일지 글: 새끼들의 발목마다 버섯 뿌리가 감겨 있다.

영어: Mushroom roots circle the children's ankles.

조건: 깃발 `gw_know_kids`

- 대화 [gw_grushak/home](../04_Dialogue_Database/gw_grushak.md#node-home) 선택지 1 「그래서 온 거구나. 부르러.」 → [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) · `data/dialogues/gw_grushak.json:10`
- 대화 [gw_grushak/way](../04_Dialogue_Database/gw_grushak.md#node-way) 선택지 1 「앞장서 줘.」 → [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) · `data/dialogues/gw_grushak.json:11`
- 대화 [gw_grushak/way](../04_Dialogue_Database/gw_grushak.md#node-way) 선택지 2 「우리는 정면으로 갈게. 너는 우물방에서 기다려.」 → [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) · `data/dialogues/gw_grushak.json:11`
- 대화 [gw_grushak_well/carry](../04_Dialogue_Database/gw_grushak_well.md#node-carry) 선택지 2 「끊고 올게.」 (조건 `gw_know_kids` 그리고 꺼짐(`gw_kids_moved`)) → [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) · `data/dialogues/gw_grushak_well.json:15`
- 대화 [gw_pib/greet](../04_Dialogue_Database/gw_pib.md#node-greet) 선택지 4 「아니야. 더 자.」 → [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) · `data/dialogues/gw_pib.json:9`
- 대화 [gw_pib/mama](../04_Dialogue_Database/gw_pib.md#node-mama) 선택지 1 「꿈이 다 없어지면 어떻게 되니?」 → [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) · `data/dialogues/gw_pib.json:10`
- 대화 [gw_pib/talk](../04_Dialogue_Database/gw_pib.md#node-talk) 선택지 2 「그럼 나머지 반도 좀 자.」 → [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) · `data/dialogues/gw_pib.json:12`
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 닳지 않은 새끼들 `unworn_kids` (살펴보기 성공) → [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) · `data/maps/greyear_warren.json:561`
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 닳지 않은 새끼들 `unworn_kids` (살펴보기 실패) → [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) · `data/maps/greyear_warren.json:561`
- 시뮬레이션에서 켜짐: side, side_fight

### three

일지 글: 남은 꿈은 셋이다. 다 먹히면 새끼들은 저 걸어 다니는 버섯이 된다. 뿌리 마디를 끊어야 한다.

영어: Three dreams are left. Once they're gone, the children will turn into those walking mushrooms. The root knots have to be cut.

조건: 깃발 `gw_dreams_running_out`

- 대화 [gw_mother/tl_taste](../04_Dialogue_Database/gw_mother.md#node-tl_taste) 「뿌리 끝이 하얗게 말랐네. 배부른 게 아니라 굶고 있잖아.」 (조건 ([직업: druid] 또는 [직업: ranger] 또는 [직업: warlock]) 그리고 꺼짐(`tl_taste_said`)) → [`gw_dreams_running_out`](../10_World_State_and_Flags/flags_ghij.md#gw_dreams_running_out) · `data/dialogues/gw_mother.json:45`
- 대화 [gw_pib/gone](../04_Dialogue_Database/gw_pib.md#node-gone) 선택지 1 「…데리러 올게.」 → [`gw_dreams_running_out`](../10_World_State_and_Flags/flags_ghij.md#gw_dreams_running_out) · `data/dialogues/gw_pib.json:11`
- 시뮬레이션에서 켜짐: side, side_fight

### roots

일지 글: 뿌리 마디 셋을 끊었다. 이제 새끼들을 옮길 수 있다.

영어: We cut the three root knots. The children can be moved now.

조건: 깃발 `gw_roots_cut`

- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 물체·장치 `root_knot_a` (장치 작동(gw_knots 3개 모두)) → [`gw_roots_cut`](../10_World_State_and_Flags/flags_ghij.md#gw_roots_cut) · `data/maps/greyear_warren.json:285`
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 물체·장치 `root_knot_b` (장치 작동(gw_knots 3개 모두)) → [`gw_roots_cut`](../10_World_State_and_Flags/flags_ghij.md#gw_roots_cut) · `data/maps/greyear_warren.json:303`
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 물체·장치 `root_knot_c` (장치 작동(gw_knots 3개 모두)) → [`gw_roots_cut`](../10_World_State_and_Flags/flags_ghij.md#gw_roots_cut) · `data/maps/greyear_warren.json:321`
- 시뮬레이션에서 켜짐: side, side_fight

### moved

일지 글: 새끼 여덟을 우물방으로 옮겼다.

영어: We carried all eight children to the well room.

조건: 깃발 `gw_kids_moved`

- 대화 [gw_grushak_well/moved](../04_Dialogue_Database/gw_grushak_well.md#node-moved) 선택지 1 「(장갑을 받는다)」 (조건 `gw_know_kids` 그리고 꺼짐(`gw_kids_moved`) 그리고 `gw_roots_cut`) → [`gw_kids_moved`](../10_World_State_and_Flags/flags_ghij.md#gw_kids_moved) · `data/dialogues/gw_grushak_well.json:16`
- 대화 [gw_pib/carry](../04_Dialogue_Database/gw_pib.md#node-carry) 선택지 1 「(우물방에 줄을 세워 눕힌다)」 (조건 `gw_roots_cut`) → [`gw_kids_moved`](../10_World_State_and_Flags/flags_ghij.md#gw_kids_moved) · `data/dialogues/gw_pib.json:13`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 아이템 얻음: 그루샥의 악수 ×1; 아이템 얻음: 상급 치유 물약 ×1

### asleep — 완료

일지 글: 어미버섯이 홀씨로 돌아가 잠들었다.

영어: The Mother Cap went back to spores and slept.

조건: 깃발 `gw_mother_asleep`

- 대화 [gw_mother/sleep](../04_Dialogue_Database/gw_mother.md#node-sleep) 선택지 1 「(심지를 거둔다)」 (위협(매력) DC 17 성공) → [`gw_mother_asleep`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_asleep) · `data/dialogues/gw_mother.json:35`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +150(맵별 배율 적용); 아이템 얻음: 홀씨 지팡이 ×1

### spared — 완료

일지 글: 꿈 하나를 주고 어미버섯에게 새끼들을 맡겼다.

영어: We gave up a dream and left the children in the Mother Cap's keeping.

조건: 깃발 `gw_mother_spared`

- 대화 [gw_mother/spare](../04_Dialogue_Database/gw_mother.md#node-spare) 선택지 1 「(갓을 집어 든다)」 → [`gw_mother_spared`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_spared) · `data/dialogues/gw_mother.json:38`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +150(맵별 배율 적용); 아이템 얻음: 꿈의 갓 ×1
- 시뮬레이션에서 켜짐: side, side_fight

### burned_safe — 완료

일지 글: 새끼들을 옮긴 뒤 어미버섯을 쓰러뜨렸다.

영어: We moved the children, then brought the Mother Cap down.

조건: (깃발 `gw_mother_burned` 그리고 깃발 `gw_kids_moved`)

- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [어미버섯](../03_NPC_Database/mother_cap.md)(`mother_cap`) (조건 꺼짐(`gw_mother_asleep`); `mother_cap` 죽음(death_flags)) → [`gw_mother_burned`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_burned) · `data/maps/greyear_warren.json:15`
- 대화 [gw_grushak_well/moved](../04_Dialogue_Database/gw_grushak_well.md#node-moved) 선택지 1 「(장갑을 받는다)」 (조건 `gw_know_kids` 그리고 꺼짐(`gw_kids_moved`) 그리고 `gw_roots_cut`) → [`gw_kids_moved`](../10_World_State_and_Flags/flags_ghij.md#gw_kids_moved) · `data/dialogues/gw_grushak_well.json:16`
- 대화 [gw_pib/carry](../04_Dialogue_Database/gw_pib.md#node-carry) 선택지 1 「(우물방에 줄을 세워 눕힌다)」 (조건 `gw_roots_cut`) → [`gw_kids_moved`](../10_World_State_and_Flags/flags_ghij.md#gw_kids_moved) · `data/dialogues/gw_pib.json:13`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 아이템 얻음: 그루샥의 악수 ×1; 아이템 얻음: 상급 치유 물약 ×1

### burned_lost — 완료

일지 글: 어미버섯을 쓰러뜨렸다. 뿌리가 마르고, 새끼들이 닳기 시작했다.

영어: We brought the Mother Cap down. The roots withered, and the children began to wear.

조건: (깃발 `gw_mother_burned` 그리고 아님 깃발 `gw_kids_moved`)

- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [어미버섯](../03_NPC_Database/mother_cap.md)(`mother_cap`) (조건 꺼짐(`gw_mother_asleep`); `mother_cap` 죽음(death_flags)) → [`gw_mother_burned`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_burned) · `data/maps/greyear_warren.json:15`
- `gw_kids_moved`이(가) 꺼져 있어야 한다

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_pib`](../10_World_State_and_Flags/flags_def.md#dead_pib) | `gw_heard_mother` |
| [`gw_kids_moved`](../10_World_State_and_Flags/flags_ghij.md#gw_kids_moved) | `gw_heard_mother` |
| [`gw_mother_asleep`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_asleep) | `gw_mother_burned`, `gw_mother_spared` |

## 결과가 바꾸는 것

**`gw_know_kids`** (단계 kids)

- 대화 [gw_grushak_well/greet](../04_Dialogue_Database/gw_grushak_well.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [gw_grushak_well/greet2](../04_Dialogue_Database/gw_grushak_well.md#node-greet2) 선택지 1 — 선택지 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 맵 변화 `gw_know_kids` — 맵 변화: mark

**`gw_dreams_running_out`** (단계 three)

- 대화 [gw_mother/why](../04_Dialogue_Database/gw_mother.md#node-why) 선택지 1 — 선택지 조건

**`gw_roots_cut`** (단계 roots)

- 대화 [gw_grushak_well/carry](../04_Dialogue_Database/gw_grushak_well.md#node-carry) 선택지 1 — 선택지 조건
- 대화 [gw_pib/greet](../04_Dialogue_Database/gw_pib.md#node-greet) 선택지 3 — 선택지 조건

**`gw_kids_moved`** (단계 moved)

- 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 시작 노드 갈림(done)
- 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 대화 뒤 한마디 조건(bruna)
- 대화 [gw_grushak_well/greet](../04_Dialogue_Database/gw_grushak_well.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [gw_grushak_well/greet2](../04_Dialogue_Database/gw_grushak_well.md#node-greet2) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [gw_mother/greet](../04_Dialogue_Database/gw_mother.md#node-greet) 선택지 2 — 선택지 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib`) — 인물·적 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib_well`) — 인물·적 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_0` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_1` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_2` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_3` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_4` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_4` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_5` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_5` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_6` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_6` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_7` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_7` — 굳은 사람·장면 인물 등장 조건
- 에필로그 `byroads/gw_kids_wake` — 에필로그 장면
- 에필로그 `byroads/gw_kids_worn` — 에필로그 장면(꺼져 있어야 함)
- 사건 장부 `d_gw_kids_moved` — 사건 장부

**`gw_mother_asleep`** (단계 asleep)

- 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 시작 노드 갈림(done)
- 대화 [gw_mother](../04_Dialogue_Database/gw_mother.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [gw_mother](../04_Dialogue_Database/gw_mother.md) — 대화 뒤 한마디 조건(iren)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [어미버섯](../03_NPC_Database/mother_cap.md)(`mother_cap`) — 인물·적 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 버섯 걸음이(`mother_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 버섯 걸음이(`mother_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)

**`gw_mother_spared`** (단계 spared)

- 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 시작 노드 갈림(done)
- 대화 [gw_mother](../04_Dialogue_Database/gw_mother.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [gw_mother](../04_Dialogue_Database/gw_mother.md) — 시작 노드 갈림(full)
- 대화 [gw_mother](../04_Dialogue_Database/gw_mother.md) — 대화 뒤 한마디 조건(isern)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 버섯 걸음이(`mother_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 버섯 걸음이(`mother_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 사건 장부 `d_gw_mother_spared` — 사건 장부

**`gw_mother_burned`** (단계 burned_safe)

- 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 시작 노드 갈림(done)
- 대화 [gw_mother](../04_Dialogue_Database/gw_mother.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 에필로그 `byroads/gw_kids_worn` — 에필로그 장면
- 사건 장부 `d_gw_mother_burned` — 사건 장부

**`gw_kids_moved`** (단계 burned_safe)

- 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 시작 노드 갈림(done)
- 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 대화 뒤 한마디 조건(bruna)
- 대화 [gw_grushak_well/greet](../04_Dialogue_Database/gw_grushak_well.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [gw_grushak_well/greet2](../04_Dialogue_Database/gw_grushak_well.md#node-greet2) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [gw_mother/greet](../04_Dialogue_Database/gw_mother.md#node-greet) 선택지 2 — 선택지 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib`) — 인물·적 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib_well`) — 인물·적 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_0` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_1` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_2` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_3` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_4` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_4` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_5` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_5` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_6` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_6` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_7` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_7` — 굳은 사람·장면 인물 등장 조건
- 에필로그 `byroads/gw_kids_wake` — 에필로그 장면
- 에필로그 `byroads/gw_kids_worn` — 에필로그 장면(꺼져 있어야 함)
- 사건 장부 `d_gw_kids_moved` — 사건 장부

**`gw_mother_burned`** (단계 burned_lost)

- 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 시작 노드 갈림(done)
- 대화 [gw_mother](../04_Dialogue_Database/gw_mother.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 에필로그 `byroads/gw_kids_worn` — 에필로그 장면
- 사건 장부 `d_gw_mother_burned` — 사건 장부

**`gw_kids_moved`** (단계 burned_lost)

- 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 시작 노드 갈림(done)
- 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 대화 뒤 한마디 조건(bruna)
- 대화 [gw_grushak_well/greet](../04_Dialogue_Database/gw_grushak_well.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [gw_grushak_well/greet2](../04_Dialogue_Database/gw_grushak_well.md#node-greet2) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [gw_mother/greet](../04_Dialogue_Database/gw_mother.md#node-greet) 선택지 2 — 선택지 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib`) — 인물·적 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib_well`) — 인물·적 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_0` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_1` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_2` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_3` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_4` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_4` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_5` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_5` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_6` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_6` — 굳은 사람·장면 인물 등장 조건
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_7` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_7` — 굳은 사람·장면 인물 등장 조건
- 에필로그 `byroads/gw_kids_wake` — 에필로그 장면
- 에필로그 `byroads/gw_kids_worn` — 에필로그 장면(꺼져 있어야 함)
- 사건 장부 `d_gw_kids_moved` — 사건 장부

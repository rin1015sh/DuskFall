# 등불 값 (cq_leonic)

> 레오닉 바르탄, 영주의 둘째 딸이다. 아버지가 영지를 지켰다고 믿는다. 그림자가 이상하다고 하면 빛 때문이라며 말을 돌린다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Lamplighter's Price |
| 영어 설명 | Leonic Vartan, the lord's second daughter. She believes her father saved this land. Mention her shadow and she blames the light, and changes the subject. |
| 갈래 | 동료 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md) |
| 관련 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md), [오드릭 바르탄](../03_NPC_Database/odric.md), [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md) |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 끝나는 단계 | `lord`, `son`, `lamp_out` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:467` |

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
  Q(["퀘스트 시작<br/>등불 값"])
  p1["레오닉 바르탄<br/>대화 recruit_leonic/join<br/>직접 확인해 봐요. 아무한테도 말 안 할 테…"]:::src
  p2["레오닉 바르탄<br/>대화 recruit_leonic/join_ask<br/>아버지한테 직접 물어봐요. 우리가 옆에 있을…"]:::src
  p3["레오닉 바르탄<br/>대화 recruit_leonic/join_after<br/>그럼 우리랑 가요."]:::src
  p4["레오닉 바르탄<br/>대화 recruit_leonic/join_cold<br/>내가 또 그런 짓을 하려고 하면, 말해 줄 …"]:::src
  s_shadow["레오닉의 그림자는 반 박자 늦게 움직인다."]
  p5["레오닉 바르탄<br/>대화 recruit_leonic/shadow<br/>그림자가 늦게 움직이네요. 당신 것만."]:::src
  s_defied["헌납의 밤, 레오닉이 모자를 벗고 아버지에게 맞섰다."]
  p6["오드릭 바르탄<br/>대화 tithe_night/leonic_defy<br/>레오닉, 당신이 막아요. 당신 땅이기도 하잖…<br/>판정 설득(매력) DC 12 성공"]:::src
  s_stood["헌납의 밤, 레오닉은 아버지 곁에 남았다."]
  p7["오드릭 바르탄<br/>대화 tithe_night/leonic_stays<br/>레오닉, 아버지 말씀대로 해요. 이천 명이 …"]:::src
  s_doubts["레오닉은 아버지에게 맞서지 못했다. 다음에는 모자를 벗고 서 …"]
  p8["레오닉 바르탄<br/>대화 camp_leonic_act1/doubts<br/>도리 말고요. 당신은 뭘 원했어요?<br/>판정 설득(매력) DC 13 성공"]:::src
  s_dark["레오닉이 아버지가 옳았다고 했다. 저도 셈을 배워야겠다고. 이…"]
  p9["레오닉 바르탄<br/>대화 camp_leonic_act1/dark<br/>잘한 거예요. 셈할 줄 아는 게 죄는 아니에…"]:::src
  s_pact["레오닉은 열두 살 때 그림자와 계약했다. 경계가 멈춘 것이 그…"]
  p10["레오닉 바르탄<br/>대화 camp_leonic_act1/ledger<br/>장부에 이런 줄이 있었어요. '레오닉에게는 …"]:::src
  s_broken["레오닉이 계약을 깼다. 점등인이 준 힘이 사라졌고, 바르탄 영…"]
  p11["점등인 카일렌 모르<br/>대화 lamplighter_bill/broken<br/>계약을 깨요, 레오닉. 뒷일은 같이 감당해요…"]:::src
  s_renegotiated["레오닉이 점등인을 속여 다른 값을 치렀다."]
  p12["점등인 카일렌 모르<br/>대화 lamplighter_bill/reneg<br/>눈이라고만 했지, 누구 눈인지는 안 정했죠.…<br/>판정 기만(매력) DC 17 성공"]:::src
  s_paid["레오닉이 점등인에게 우리 중 한 사람의 눈을 값으로 주었다."]
  p13["점등인 카일렌 모르<br/>대화 lamplighter_bill/paid<br/>값을 치러요, 레오닉. 누구 눈을 줄지는 당…"]:::src
  s_lord(["완료<br/>레오닉이 영지를 맡아 피난민에게 땅을 열었다."]):::done
  p14["점등인 카일렌 모르<br/>대화 gnomon_gate/opened<br/>(오드릭에게) 영지는 레오닉한테 맡기세요. …<br/>판정 설득(매력) DC 16 성공"]:::src
  s_son(["완료<br/>레오닉이 헌납을 이어 간다. 아버지보다 능숙하게."]):::done
  p15["점등인 카일렌 모르<br/>대화 gnomon_gate/kept<br/>레오닉, 아버지가 하던 대로 해요. 이번엔 …"]:::src
  s_lamp_out(["완료<br/>등불이 꺼졌다."]):::done
  p16["점등인 카일렌 모르<br/>대화 gnomon_gate/lamp_out<br/>레오닉, 저 등이 당신을 묶은 불이죠. 꺼요…"]:::src
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p14
  Q -.-> p16
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  p1 --> Q
  p10 --> s_pact
  p11 --> s_broken
  p12 --> s_renegotiated
  p13 --> s_paid
  p14 --> s_lord
  p15 --> s_son
  p16 --> s_lamp_out
  p2 --> Q
  p3 --> Q
  p4 --> Q
  p5 --> s_shadow
  p6 --> s_defied
  p7 --> s_stood
  p8 --> s_doubts
  p9 --> s_dark
  s_dark -. "leonic_dark" .-> p13
  s_dark -. "leonic_dark" .-> p15
  s_stood -. "leonic_stood_by_father" .-> p8
  s_stood -. "leonic_stood_by_father" .-> p9
```

## 시작 조건

**`leonic_recruited`**

- 대화 [recruit_leonic/join](../04_Dialogue_Database/recruit_leonic.md#node-join) 「직접 확인해 봐요. 아무한테도 말 안 할 테니까.」 (조건 `camp_roll_seen` 그리고 `leonic_secret_kept` 그리고 꺼짐([마음이 상함(호감 0 미만): leonic])) · `data/dialogues/recruit_leonic.json:55`
- 대화 [recruit_leonic/join_ask](../04_Dialogue_Database/recruit_leonic.md#node-join_ask) 「아버지한테 직접 물어봐요. 우리가 옆에 있을게요.」 (조건 `tithe_ledger_found` 그리고 꺼짐(`leonic_read_ledger`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐([마음이 상함(호감 0 미만): leonic])) · `data/dialogues/recruit_leonic.json:56`
- 대화 [recruit_leonic/join_after](../04_Dialogue_Database/recruit_leonic.md#node-join_after) 「그럼 우리랑 가요.」 · `data/dialogues/recruit_leonic.json:57`
- 대화 [recruit_leonic/join_cold](../04_Dialogue_Database/recruit_leonic.md#node-join_cold) 「내가 또 그런 짓을 하려고 하면, 말해 줄 사람이 필요해서요.」 (조건 [마음이 상함(호감 0 미만): leonic]) · `data/dialogues/recruit_leonic.json:63`

## 단계와 풀이 길

### shadow

일지 글: 레오닉의 그림자는 반 박자 늦게 움직인다.

영어: Leonic's shadow moves half a beat late.

조건: 깃발 `leonic_pact_glimpsed`

- 대화 [recruit_leonic/shadow](../04_Dialogue_Database/recruit_leonic.md#node-shadow) 「그림자가 늦게 움직이네요. 당신 것만.」 (조건 `leonic_shadow_lag`) → [`leonic_pact_glimpsed`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_glimpsed) · `data/dialogues/recruit_leonic.json:22`
- 시뮬레이션에서 켜짐: alt, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### defied

일지 글: 헌납의 밤, 레오닉이 모자를 벗고 아버지에게 맞섰다.

영어: On the night of the tithe, Leonic took off her hat and stood up to her father.

조건: 깃발 `leonic_defied_father`

- 대화 [tithe_night/leonic_defy](../04_Dialogue_Database/tithe_night.md#node-leonic_defy) 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 (조건 [동행: leonic]; 설득(매력) DC 12 성공) → [`leonic_defied_father`](../10_World_State_and_Flags/flags_klmn.md#leonic_defied_father) · `data/dialogues/tithe_night.json:36`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +250(맵별 배율 적용)

### stood

일지 글: 헌납의 밤, 레오닉은 아버지 곁에 남았다.

영어: On the night of the tithe, Leonic stayed at her father's side.

조건: 깃발 `leonic_stood_by_father`

- 대화 [tithe_night/leonic_stays](../04_Dialogue_Database/tithe_night.md#node-leonic_stays) 「레오닉, 아버지 말씀대로 해요. 이천 명이 걸렸어요.」 (조건 [동행: leonic]) → [`leonic_stood_by_father`](../10_World_State_and_Flags/flags_klmn.md#leonic_stood_by_father) · `data/dialogues/tithe_night.json:37`

### doubts

일지 글: 레오닉은 아버지에게 맞서지 못했다. 다음에는 모자를 벗고 서 보겠다고 한다. 아마도, 라고 덧붙였다.

영어: Leonic couldn't stand up to her father. Next time, she says, she'll try it with her hat off. Perhaps, she added.

조건: 깃발 `leonic_doubts_father`

- 대화 [camp_leonic_act1/doubts](../04_Dialogue_Database/camp_leonic_act1.md#node-doubts) 「도리 말고요. 당신은 뭘 원했어요?」 (조건 `leonic_stood_by_father`; 설득(매력) DC 13 성공) → [`leonic_doubts_father`](../10_World_State_and_Flags/flags_klmn.md#leonic_doubts_father) · `data/dialogues/camp_leonic_act1.json:13`

### dark

일지 글: 레오닉이 아버지가 옳았다고 했다. 저도 셈을 배워야겠다고. 이번에는 그림자가 늦지 않았다.

영어: Leonic says her father was right, and that she ought to learn to count as well. This time her shadow wasn't late.

조건: 깃발 `leonic_dark`

- 대화 [camp_leonic_act1/dark](../04_Dialogue_Database/camp_leonic_act1.md#node-dark) 「잘한 거예요. 셈할 줄 아는 게 죄는 아니에요.」 (조건 `leonic_stood_by_father`) → [`leonic_dark`](../10_World_State_and_Flags/flags_klmn.md#leonic_dark) · `data/dialogues/camp_leonic_act1.json:15`

### pact

일지 글: 레오닉은 열두 살 때 그림자와 계약했다. 경계가 멈춘 것이 그 덕인 줄 알았다. 더는 아직 말하지 못하겠다고 한다.

영어: At twelve, Leonic made a pact with a shadow. She thought that was why the border had stopped. She can't tell us the rest yet.

조건: 깃발 `leonic_pact_mentioned`

- 대화 [camp_leonic_act1/ledger](../04_Dialogue_Database/camp_leonic_act1.md#node-ledger) 「장부에 이런 줄이 있었어요. '레오닉에게는 말하지 말 것.'」 (조건 `tithe_ledger_found`) → [`leonic_pact_mentioned`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_mentioned) · `data/dialogues/camp_leonic_act1.json:16`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### broken

일지 글: 레오닉이 계약을 깼다. 점등인이 준 힘이 사라졌고, 바르탄 영지에 경계가 밀려든다.

영어: Leonic broke the pact. The power the Lamplighter gave her is gone, and the border is moving onto Vartan land.

조건: 깃발 `leonic_pact_broken`

- 대화 [lamplighter_bill/broken](../04_Dialogue_Database/lamplighter_bill.md#node-broken) 「계약을 깨요, 레오닉. 뒷일은 같이 감당해요.」 (조건 [동행: leonic]) → [`leonic_pact_broken`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_broken) · `data/dialogues/lamplighter_bill.json:184`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt

### renegotiated

일지 글: 레오닉이 점등인을 속여 다른 값을 치렀다.

영어: Leonic tricked the Lamplighter into taking a different price.

조건: 깃발 `leonic_pact_renegotiated`

- 대화 [lamplighter_bill/reneg](../04_Dialogue_Database/lamplighter_bill.md#node-reneg) 「눈이라고만 했지, 누구 눈인지는 안 정했죠. 다른 걸 내밀어 봐요, 레오닉.」 (조건 [동행: leonic]; 기만(매력) DC 17 성공) → [`leonic_pact_renegotiated`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_renegotiated) · `data/dialogues/lamplighter_bill.json:202`

### paid

일지 글: 레오닉이 점등인에게 우리 중 한 사람의 눈을 값으로 주었다.

영어: Leonic paid the Lamplighter with the eyes of one of our own.

조건: 깃발 `leonic_paid_with_ally`

- 대화 [lamplighter_bill/paid](../04_Dialogue_Database/lamplighter_bill.md#node-paid) 「값을 치러요, 레오닉. 누구 눈을 줄지는 당신이 고르고요.」 (조건 [동행: leonic] 그리고 `leonic_dark`) → [`leonic_paid_with_ally`](../10_World_State_and_Flags/flags_klmn.md#leonic_paid_with_ally) · `data/dialogues/lamplighter_bill.json:209`

### lord — 완료

일지 글: 레오닉이 영지를 맡아 피난민에게 땅을 열었다.

영어: Leonic took the estate and opened the land to refugees.

조건: 깃발 `leonic_opened_land`

- 대화 [gnomon_gate/opened](../04_Dialogue_Database/gnomon_gate.md#node-opened) 「(오드릭에게) 영지는 레오닉한테 맡기세요. 이천 명을 살릴 셈이 있대요.」 (조건 [동행: leonic]; 설득(매력) DC 16 성공) → [`leonic_opened_land`](../10_World_State_and_Flags/flags_klmn.md#leonic_opened_land) · `data/dialogues/gnomon_gate.json:52`

### son — 완료

일지 글: 레오닉이 헌납을 이어 간다. 아버지보다 능숙하게.

영어: Leonic continues the tithe. More skilfully than her father.

조건: 깃발 `leonic_kept_tithe`

- 대화 [gnomon_gate/kept](../04_Dialogue_Database/gnomon_gate.md#node-kept) 「레오닉, 아버지가 하던 대로 해요. 이번엔 당신이 고르고요.」 (조건 [동행: leonic] 그리고 `leonic_dark`) → [`leonic_kept_tithe`](../10_World_State_and_Flags/flags_klmn.md#leonic_kept_tithe) · `data/dialogues/gnomon_gate.json:67`

### lamp_out — 완료

일지 글: 등불이 꺼졌다.

영어: The lamp went out.

조건: 깃발 `leonic_lamp_out`

- 대화 [gnomon_gate/lamp_out](../04_Dialogue_Database/gnomon_gate.md#node-lamp_out) 「레오닉, 저 등이 당신을 묶은 불이죠. 꺼요. 당신 손으로.」 (조건 [동행: leonic]) → [`leonic_lamp_out`](../10_World_State_and_Flags/flags_klmn.md#leonic_lamp_out) · `data/dialogues/gnomon_gate.json:75`
- 시뮬레이션에서 켜짐: alt

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) | `leonic_defied_father`, `leonic_stood_by_father` |
| [`act1_refugees_given`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_given) | `leonic_defied_father`, `leonic_stood_by_father` |
| [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) | `leonic_defied_father`, `leonic_stood_by_father` |
| [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) | `leonic_dark`, `leonic_doubts_father`, `leonic_pact_mentioned` |
| [`leonic_pact_broken`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_broken) | `leonic_pact_renegotiated`, `leonic_paid_with_ally` |
| [`leonic_pact_renegotiated`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_renegotiated) | `leonic_pact_broken`, `leonic_paid_with_ally` |
| [`leonic_paid_with_ally`](../10_World_State_and_Flags/flags_klmn.md#leonic_paid_with_ally) | `leonic_pact_broken`, `leonic_pact_renegotiated` |
| [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited) | `leonic_pact_glimpsed` |

## 결과가 바꾸는 것

**`leonic_pact_glimpsed`** (단계 shadow)

- 대화 [tithe_night/decide](../04_Dialogue_Database/tithe_night.md#node-decide) 선택지 4 — 선택지 조건

**`leonic_defied_father`** (단계 defied)

- 대화 [camp_leonic_act1/greet](../04_Dialogue_Database/camp_leonic_act1.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) — 시작 노드 갈림(after_defied)
- 사건 장부 `d_leonic_defied_father` — 사건 장부
- 동료끼리의 말 `banter_hat_off` — 동료끼리의 말

**`leonic_stood_by_father`** (단계 stood)

- 대화 [camp_leonic_act1/greet](../04_Dialogue_Database/camp_leonic_act1.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) — 시작 노드 갈림(after_stood)
- 사건 장부 `d_leonic_stood_by_father` — 사건 장부
- 동료끼리의 말 `banter_bad_customer` — 동료끼리의 말

**`leonic_dark`** (단계 dark)

- 대화 [gnomon_gate/leonic](../04_Dialogue_Database/gnomon_gate.md#node-leonic) 선택지 4 — 선택지 조건
- 대화 [lamplighter_bill/leonic](../04_Dialogue_Database/lamplighter_bill.md#node-leonic) 선택지 4 — 선택지 조건
- 대화 [lamplighter_bill/insist](../04_Dialogue_Database/lamplighter_bill.md#node-insist) 선택지 2 — 선택지 조건
- 동료끼리의 말 `banter_bad_customer` — 동료끼리의 말

**`leonic_pact_broken`** (단계 broken)

- 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 긴 휴식 장면 조건
- 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 캠프 대화 조건
- 대화 [calledan_inn_halda/greet](../04_Dialogue_Database/calledan_inn_halda.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [calledan_inn_merchant/greet](../04_Dialogue_Database/calledan_inn_merchant.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [calledan_inn_orel/greet](../04_Dialogue_Database/calledan_inn_orel.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [camp_last_night/leonic_2](../04_Dialogue_Database/camp_last_night.md#node-leonic_2) — 조건부 대사
- 대화 [camp_leonic_act2/greet](../04_Dialogue_Database/camp_leonic_act2.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [camp_leonic_act3/hat](../04_Dialogue_Database/camp_leonic_act3.md#node-hat) — 조건부 대사
- 대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) 선택지 7 — 선택지 조건
- 대화 [lamplighter_bells/leonic](../04_Dialogue_Database/lamplighter_bells.md#node-leonic) — 조건부 대사
- 대화 [lamplighter_bill](../04_Dialogue_Database/lamplighter_bill.md) — 긴 휴식 장면 조건(꺼져 있어야 함)

**`leonic_pact_renegotiated`** (단계 renegotiated)

- 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 긴 휴식 장면 조건
- 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 캠프 대화 조건
- 대화 [camp_last_night/leonic_2](../04_Dialogue_Database/camp_last_night.md#node-leonic_2) — 조건부 대사
- 대화 [camp_leonic_act2/greet](../04_Dialogue_Database/camp_leonic_act2.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [camp_leonic_act3/hat](../04_Dialogue_Database/camp_leonic_act3.md#node-hat) — 조건부 대사
- 대화 [lamplighter_bill](../04_Dialogue_Database/lamplighter_bill.md) — 긴 휴식 장면 조건(꺼져 있어야 함)

**`leonic_paid_with_ally`** (단계 paid)

- 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 긴 휴식 장면 조건
- 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 캠프 대화 조건
- 대화 [camp_last_night/leonic_2](../04_Dialogue_Database/camp_last_night.md#node-leonic_2) — 조건부 대사
- 대화 [camp_leonic_act2/greet](../04_Dialogue_Database/camp_leonic_act2.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [camp_leonic_act2/greet](../04_Dialogue_Database/camp_leonic_act2.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [camp_leonic_act3/hat](../04_Dialogue_Database/camp_leonic_act3.md#node-hat) — 조건부 대사
- 대화 [lamplighter_bells/deal](../04_Dialogue_Database/lamplighter_bells.md#node-deal) 선택지 3 — 선택지 조건
- 대화 [lamplighter_bill](../04_Dialogue_Database/lamplighter_bill.md) — 긴 휴식 장면 조건(꺼져 있어야 함)

**`leonic_opened_land`** (단계 lord)

- 대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md) — 시작 노드 갈림(greet)
- 대화 [calledan_odric/greet](../04_Dialogue_Database/calledan_odric.md#node-greet) — 조건부 대사
- 대화 [calledan_odric/greet](../04_Dialogue_Database/calledan_odric.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) — 조건부 대사
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_4` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_5` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_6` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_7` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 에필로그 `leonic/leonic_3` — 에필로그 장면
- 에필로그 `leonic/leonic_4` — 에필로그 장면

**`leonic_kept_tithe`** (단계 son)

- 에필로그 `leonic/leonic_5` — 에필로그 장면
- 에필로그 `leonic/leonic_6` — 에필로그 장면

**`leonic_lamp_out`** (단계 lamp_out)

- 대화 [lamplighter_bells/leonic](../04_Dialogue_Database/lamplighter_bells.md#node-leonic) — 조건부 대사
- 에필로그 `leonic/leonic_1` — 에필로그 장면
- 에필로그 `leonic/leonic_2` — 에필로그 장면
- 에필로그 `love_leonic` — 에필로그 묶음 love_leonic(꺼져 있어야 함)

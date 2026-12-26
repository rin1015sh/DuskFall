# 저녁의 집 (mq_house_of_evening)

> 죽어 가는 이들을 경계 안으로 데려가는 요양원. 낙인을 고친다고 한다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The House of Evening |
| 영어 설명 | A hospice that carries the dying across the border. They say it can cure the mark. |
| 갈래 | 메인 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [브루나 오스케](../03_NPC_Database/bruna.md), [오렐 수사](../03_NPC_Database/orel.md), [원장 세레이 담](../03_NPC_Database/serei.md) |
| 관련 인물 | [브루나 오스케](../03_NPC_Database/bruna.md), [오렐 수사](../03_NPC_Database/orel.md), [원장 세레이 담](../03_NPC_Database/serei.md) |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md), [왕도 칼레단](../02_World_and_Maps/calledan.md), [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |
| 끝나는 단계 | `freed`, `protected`, `seized`, `door`, `end_serei_dead` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:94` |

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
  Q(["퀘스트 시작<br/>저녁의 집"])
  p1["브루나 오스케<br/>대화 recruit_bruna/who<br/>그럼 누가 고칠 수 있어요?"]:::src
  p2["브루나 오스케<br/>대화 recruit_bruna_camp/mark<br/>치유사를 찾고 있어요. 이 손등의 낙인 때문…"]:::src
  p3["오렐 수사<br/>대화 house_outpost/cure<br/>이 낙인을 고칠 수 있다던데요."]:::src
  p4["원장 세레이 담<br/>대화 abbess_serei/called<br/>왕께서 부르신다고요?"]:::src
  p5["원장 세레이 담<br/>대화 abbess_serei/shelter"]:::src
  s_rumor["저녁의 집 사람들이 경계 앞 바르탄 영지에 와 있다고 한다. …"]
  s_offer["오렐 수사: 낙인은 '부르심'이며 본원 원장이 거둬 준다."]
  s_lord["바르탄 영주가 사람들을 저녁의 집에 '보내 준다'고 한다. 제…"]
  p6["오렐 수사<br/>대화 house_outpost/convoy<br/>경계 안으로 사람을 데려간다면서요."]:::src
  s_iren["저녁의 집 기사 이렌 경은 그들의 첫 환자였다. 경계 밖에 오…"]
  p7["오렐 수사<br/>대화 house_outpost/iren<br/>입구의 기사는 누구예요?"]:::src
  s_truth["본원 지하 쉼터를 보았다. 사람들이 굳은 채 닳고 있다. 낙인…"]
  s_greyears["쉼터 줄 끝에 니브 할매와 회색귀 새끼들이 있었다."]
  p8["원장 세레이 담<br/>대화 abbess_serei/goblins_line<br/>(줄 끝의 작은 형체들을 본다)"]:::src
  p9["저녁의 집 본원 살펴보기 줄 끝의 작은 형체들  greyear…"]:::src
  s_freed(["완료<br/>저녁 등불이 꺼지고 쉼터의 사람들이 깨어났다."]):::done
  p10["원장 세레이 담<br/>대화 abbess_serei/freed_peace<br/>이 사람들을 놓아주세요.<br/>판정 설득(매력) DC 18 성공"]:::src
  p11["원장 세레이 담<br/>대화 abbess_serei/freed_fight<br/>(저녁 등불을 깬다)"]:::src
  p12["원장 세레이 담<br/>대화 abbess_serei/lamp_broken"]:::src
  s_protected(["완료<br/>쉼터를 그대로 두었다. 마지막 저녁에 해시계탑 문이 열린다."]):::done
  p13["원장 세레이 담<br/>대화 abbess_serei/protected<br/>그대로 두세요. 대신 왕께 가는 길을 열어 …"]:::src
  s_seized(["완료<br/>저녁의 집이 우리 말을 듣는다."]):::done
  p14["원장 세레이 담<br/>대화 abbess_serei/seized<br/>이제 이 집은 우리 거야. 수사들부터 물려.<br/>판정 위협(매력) DC 18 성공"]:::src
  p15["원장 세레이 담<br/>대화 abbess_serei/seize_fight<br/>이제 이 집은 우리 거야. 수사들부터 물려.<br/>판정 위협(매력) DC 18 실패"]:::src
  s_door(["완료<br/>저녁의 집 사제들이 해시계탑 문을 열었다."]):::done
  p16["대화 calledan_factions/house<br/>(세레이에게) 원장님, 저 문 좀 열어 주시…"]:::src
  p17["대화 calledan_factions/house_seized<br/>(수사들에게) 이 집이 누구 말을 듣는지 잊…"]:::src
  p18["대화 calledan_factions/house_heir<br/>(오렐 수사에게) 원장님 열쇠, 당신이 갖고…"]:::src
  s_end_serei_dead(["완료<br/>세레이 원장이 죽었다. 저녁의 집은 대답을 잃었다."]):::done
  p19["왕도 칼레단의 원장 세레이 담( serei_square )<br/> serei_square  죽음"]:::src
  p20["왕도 칼레단의 원장 세레이 담( block_serei )<br/> block_serei  죽음"]:::src
  p21["저녁의 집 본원의 원장 세레이 담( serei )<br/> serei  죽음"]:::src
  p22["저녁의 집 본원의 원장 세레이 담( serei_below )<br/> serei_below  죽음"]:::src
  m_dead_serei["그 밖의 1곳"]:::src
  z1["이어지는 퀘스트<br/>반해 낙인"]:::next
  z2["이어지는 퀘스트<br/>바르탄의 헌납"]:::next
  z3["이어지는 퀘스트<br/>회색귀의 옛 굴"]:::next
  z4["이어지는 퀘스트<br/>재 망토"]:::next
  z5["이어지는 퀘스트<br/>해시계탑"]:::next
  Q -. "house_cure_offered" .-> p4
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p14
  Q -.-> p15
  Q -.-> p21
  Q -.-> p22
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  Q ==> z1
  m_dead_serei --> s_end_serei_dead
  p1 --> Q
  p1 --> s_rumor
  p10 --> s_freed
  p11 --> s_freed
  p12 --> s_freed
  p13 --> s_protected
  p14 --> s_seized
  p15 --> s_seized
  p16 --> s_door
  p17 --> s_door
  p18 --> s_door
  p19 --> s_end_serei_dead
  p2 --> Q
  p2 --> s_rumor
  p20 --> s_end_serei_dead
  p21 --> s_end_serei_dead
  p22 --> s_end_serei_dead
  p3 --> Q
  p3 --> s_offer
  p4 --> Q
  p4 --> s_truth
  p5 --> Q
  p5 --> s_truth
  p6 --> s_lord
  p7 --> s_iren
  p8 --> s_greyears
  p9 --> s_greyears
  s_door ==> z4
  s_door ==> z5
  s_end_serei_dead -. "dead_serei" .-> p18
  s_freed -. "house_kept_freed" .-> p20
  s_greyears ==> z3
  s_lord ==> z2
  s_protected -. "house_protected" .-> p16
  s_protected -. "house_protected" .-> p18
  s_protected -. "house_protected" .-> p19
  s_seized -. "house_seized" .-> p17
  s_seized -. "house_seized" .-> p19
```

## 시작 조건

**`heard_house_rumor`**

- 대화 [recruit_bruna/who](../04_Dialogue_Database/recruit_bruna.md#node-who) 「그럼 누가 고칠 수 있어요?」 (조건 꺼짐(`knows_dusk_handprint`)) · `data/dialogues/recruit_bruna.json:24`
- 대화 [recruit_bruna_camp/mark](../04_Dialogue_Database/recruit_bruna_camp.md#node-mark) 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) · `data/dialogues/recruit_bruna_camp.json:19`

**`house_cure_offered`**

- 대화 [house_outpost/cure](../04_Dialogue_Database/house_outpost.md#node-cure) 「이 낙인을 고칠 수 있다던데요.」 · `data/dialogues/house_outpost.json:99`

**`house_truth_seen`**

- 대화 [abbess_serei/called](../04_Dialogue_Database/abbess_serei.md#node-called) 「왕께서 부르신다고요?」 (조건 `house_cure_offered`) · `data/dialogues/abbess_serei.json:27`
- 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) · `data/dialogues/abbess_serei.json:40`

## 단계와 풀이 길

### rumor

일지 글: 저녁의 집 사람들이 경계 앞 바르탄 영지에 와 있다고 한다. 뭐든 고친다는데, 말을 꺼낸 브루나가 진저리를 쳤다.

영어: They say people from the House of Evening have come to the Vartan estate, by the border, and can cure anything. Bruna shuddered as he told us.

조건: 깃발 `heard_house_rumor`

- 대화 [recruit_bruna/who](../04_Dialogue_Database/recruit_bruna.md#node-who) 「그럼 누가 고칠 수 있어요?」 (조건 꺼짐(`knows_dusk_handprint`)) → [`heard_house_rumor`](../10_World_State_and_Flags/flags_ghij.md#heard_house_rumor) · `data/dialogues/recruit_bruna.json:24`
- 대화 [recruit_bruna_camp/mark](../04_Dialogue_Database/recruit_bruna_camp.md#node-mark) 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) → [`heard_house_rumor`](../10_World_State_and_Flags/flags_ghij.md#heard_house_rumor) · `data/dialogues/recruit_bruna_camp.json:19`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### offer

일지 글: 오렐 수사: 낙인은 '부르심'이며 본원 원장이 거둬 준다.

영어: Brother Orel: the mark is a 'calling', and the Abbess at the mother house will lift it.

조건: 깃발 `house_cure_offered`

- 대화 [house_outpost/cure](../04_Dialogue_Database/house_outpost.md#node-cure) 「이 낙인을 고칠 수 있다던데요.」 → [`house_cure_offered`](../10_World_State_and_Flags/flags_ghij.md#house_cure_offered) · `data/dialogues/house_outpost.json:99`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### lord

일지 글: 바르탄 영주가 사람들을 저녁의 집에 '보내 준다'고 한다. 제 발로 가는 사람만 있는 것은 아니다.

영어: It seems Lord Vartan 'sends' people to the House. Not all of them go by choice.

조건: 깃발 `heard_lord_sends`

- 대화 [house_outpost/convoy](../04_Dialogue_Database/house_outpost.md#node-convoy) 「경계 안으로 사람을 데려간다면서요.」 → [`heard_lord_sends`](../10_World_State_and_Flags/flags_ghij.md#heard_lord_sends) · `data/dialogues/house_outpost.json:160`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### iren

일지 글: 저녁의 집 기사 이렌 경은 그들의 첫 환자였다. 경계 밖에 오래 있으면 안 된다고 한다.

영어: Sir Iren, the House's knight, was their first patient. He mustn't stay outside the border long.

조건: 깃발 `met_iren`

- 대화 [house_outpost/iren](../04_Dialogue_Database/house_outpost.md#node-iren) 「입구의 기사는 누구예요?」 (조건 `saw_iren_pause`) → [`met_iren`](../10_World_State_and_Flags/flags_klmn.md#met_iren) · `data/dialogues/house_outpost.json:198`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### truth

일지 글: 본원 지하 쉼터를 보았다. 사람들이 굳은 채 닳고 있다. 낙인자는 '왕의 손님'이라고 부른다.

영어: We've seen the sanctuary beneath the mother house. People stand frozen there, wearing away. The marked are called 'the King's guests'.

조건: 깃발 `house_truth_seen`

- 대화 [abbess_serei/called](../04_Dialogue_Database/abbess_serei.md#node-called) 「왕께서 부르신다고요?」 (조건 `house_cure_offered`) → [`house_truth_seen`](../10_World_State_and_Flags/flags_ghij.md#house_truth_seen) · `data/dialogues/abbess_serei.json:27`
- 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) → [`house_truth_seen`](../10_World_State_and_Flags/flags_ghij.md#house_truth_seen) · `data/dialogues/abbess_serei.json:40`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### greyears

일지 글: 쉼터 줄 끝에 니브 할매와 회색귀 새끼들이 있었다.

영어: At the end of a row in the sanctuary stood Gran Niv and the Greyear young.

조건: 깃발 `found_greyears_frozen`

- 대화 [abbess_serei/goblins_line](../04_Dialogue_Database/abbess_serei.md#node-goblins_line) 「(줄 끝의 작은 형체들을 본다)」 (조건 `goblins_sold`) → [`found_greyears_frozen`](../10_World_State_and_Flags/flags_def.md#found_greyears_frozen) · `data/dialogues/abbess_serei.json:47`
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 살펴보기 줄 끝의 작은 형체들 `greyears_frozen` (조건 `goblins_sold`; 살펴보기 성공) → [`found_greyears_frozen`](../10_World_State_and_Flags/flags_def.md#found_greyears_frozen) · `data/maps/house_of_evening.json:1504`

### freed — 완료

일지 글: 저녁 등불이 꺼지고 쉼터의 사람들이 깨어났다.

영어: The evening lamp went out, and the people in the sanctuary woke.

조건: 깃발 `house_kept_freed`

- 대화 [abbess_serei/freed_peace](../04_Dialogue_Database/abbess_serei.md#node-freed_peace) 「이 사람들을 놓아주세요.」 (설득(매력) DC 18 성공) → [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed) · `data/dialogues/abbess_serei.json:53`
- 대화 [abbess_serei/freed_fight](../04_Dialogue_Database/abbess_serei.md#node-freed_fight) 「(저녁 등불을 깬다)」 (조건 꺼짐(`evening_lamp_broken`); 그 인물(대화 상대)이 쓰러지거나 물러나면) → [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed) · `data/dialogues/abbess_serei.json:54`
- 대화 [abbess_serei/lamp_broken](../04_Dialogue_Database/abbess_serei.md#node-lamp_broken) (그 인물(대화 상대)이 쓰러지거나 물러나면) → [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed) · `data/dialogues/abbess_serei.json:60`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +400(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk

### protected — 완료

일지 글: 쉼터를 그대로 두었다. 마지막 저녁에 해시계탑 문이 열린다.

영어: We left the sanctuary as it was. On the last evening, the Gnomon's door will open.

조건: 깃발 `house_protected`

- 대화 [abbess_serei/protected](../04_Dialogue_Database/abbess_serei.md#node-protected) 「그대로 두세요. 대신 왕께 가는 길을 열어 주세요.」 → [`house_protected`](../10_World_State_and_Flags/flags_ghij.md#house_protected) · `data/dialogues/abbess_serei.json:55`
- 시뮬레이션에서 켜짐: x_rite

### seized — 완료

일지 글: 저녁의 집이 우리 말을 듣는다.

영어: The House of Evening answers to us now.

조건: 깃발 `house_seized`

- 대화 [abbess_serei/seized](../04_Dialogue_Database/abbess_serei.md#node-seized) 「이제 이 집은 우리 거야. 수사들부터 물려.」 (위협(매력) DC 18 성공) → [`house_seized`](../10_World_State_and_Flags/flags_ghij.md#house_seized) · `data/dialogues/abbess_serei.json:56`
- 대화 [abbess_serei/seize_fight](../04_Dialogue_Database/abbess_serei.md#node-seize_fight) 「이제 이 집은 우리 거야. 수사들부터 물려.」 (위협(매력) DC 18 실패; 그 인물(대화 상대)이 쓰러지거나 물러나면) → [`house_seized`](../10_World_State_and_Flags/flags_ghij.md#house_seized) · `data/dialogues/abbess_serei.json:57`
- 시뮬레이션에서 켜짐: x_erase, x_walk

### door — 완료

일지 글: 저녁의 집 사제들이 해시계탑 문을 열었다.

영어: The House's priests opened the Gnomon's door.

조건: 깃발 `act3_with_house`

- 대화 [calledan_factions/house](../04_Dialogue_Database/calledan_factions.md#node-house) 「(세레이에게) 원장님, 저 문 좀 열어 주시겠어요?」 (조건 `house_protected` 그리고 꺼짐(`dead_serei`)) → [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house) · `data/dialogues/calledan_factions.json:115`
- 대화 [calledan_factions/house_seized](../04_Dialogue_Database/calledan_factions.md#node-house_seized) 「(수사들에게) 이 집이 누구 말을 듣는지 잊었어? 문으로 가.」 (조건 `house_seized`) → [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house) · `data/dialogues/calledan_factions.json:123`
- 대화 [calledan_factions/house_heir](../04_Dialogue_Database/calledan_factions.md#node-house_heir) 「(오렐 수사에게) 원장님 열쇠, 당신이 갖고 있죠. 문을 열어요.」 (조건 `house_protected` 그리고 `dead_serei` 그리고 꺼짐(`dead_orel`)) → [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house) · `data/dialogues/calledan_factions.json:169`
- 시뮬레이션에서 켜짐: x_erase, x_rite

### end_serei_dead — 완료

일지 글: 세레이 원장이 죽었다. 저녁의 집은 대답을 잃었다.

영어: Abbess Serei is dead. The House has lost its answer.

조건: 깃발 `dead_serei`

- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) (조건 (`house_protected` 또는 `house_seized`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`); `serei_square` 죽음) → [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) · `data/maps/calledan.json:1442`
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`block_serei`) (조건 `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` 그리고 꺼짐(`dead_serei`); `block_serei` 죽음) → [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) · `data/maps/calledan.json:1452`
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei`) (조건 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`); `serei` 죽음) → [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) · `data/maps/house_of_evening.json:412`
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_below`) (조건 `serei_went_down` 그리고 꺼짐(`dead_serei`); `serei_below` 죽음) → [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) · `data/maps/house_of_evening.json:423`
- [올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei`) (조건 `serei_met_bruna` 그리고 꺼짐(`dead_serei`); `serei` 죽음) → [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) · `data/maps/olune_sanctum.json:876`
- 시뮬레이션에서 켜짐: black, dead, fight, leave, talk, x_erase

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) | `house_kept_freed`, `house_protected`, `house_seized`, `house_truth_seen` |
| [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) | `heard_house_rumor` |

## 결과가 바꾸는 것

**`heard_house_rumor`** (단계 rumor)

- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 rumor
- 마을 사람 말 `gossip_vartan_march_3` — 마을 사람 말

**`house_cure_offered`** (단계 offer)

- 대화 [abbess_serei/greet](../04_Dialogue_Database/abbess_serei.md#node-greet) 선택지 1 — 선택지 조건
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 맵 변화 `house_cure_offered` — 맵 변화: unlock
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `cloister` — 출입 허락 조건
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `chapel` — 출입 허락 조건
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `abbess_hall` — 출입 허락 조건
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `dormitory` — 출입 허락 조건
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 cure

**`heard_lord_sends`** (단계 lord)

- 퀘스트 [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md) — 퀘스트 시작
- 퀘스트 [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md) — 퀘스트 단계 sends

**`house_truth_seen`** (단계 truth)

- 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건
- 대화 [garden_vesperon/why2](../04_Dialogue_Database/garden_vesperon.md#node-why2) 선택지 2 — 선택지 조건
- 대화 [house_waiting/greet](../04_Dialogue_Database/house_waiting.md#node-greet) 선택지 3 — 선택지 조건
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 harvest
- 종 `bell_3` — 종이 울리는 조건
- 마을 사람 말 `gossip_house_of_evening_9` — 마을 사람 말(꺼져 있어야 함)

**`found_greyears_frozen`** (단계 greyears)

- 퀘스트 [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) — 퀘스트 단계 frozen

**`house_kept_freed`** (단계 freed)

- 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(after)
- 대화 [fenel_last/line](../04_Dialogue_Database/fenel_last.md#node-line) 선택지 2 — 선택지 조건
- 대화 [house_cook](../04_Dialogue_Database/house_cook.md) — 시작 노드 갈림(freed)
- 대화 [house_doubter](../04_Dialogue_Database/house_doubter.md) — 시작 노드 갈림(freed)
- 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 3 — 선택지 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 물든 마법사](../03_NPC_Database/rr_house_0.md)(`rr_house_0`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 물든 마법사(`rr_house_1`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 사제 시종(`rr_house_2`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3)(`rr_house_3`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3)(`rr_house_4`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_5`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_0.md)(`rr_hound_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md)(`rr_hound_late_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`block_serei`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_0`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_1`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md)(`procession_0`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md)(`procession_1`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md)(`procession_2`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [쉼터에서 깨어난 노인](../03_NPC_Database/calledan__inn_elder.md)(`inn_elder`) — 인물·적 등장 조건
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 맵 변화 `house_kept_freed` — 맵 변화: link
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mood5` — 빛과 색이 바뀜(꺼져 있어야 함)
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mood6` — 빛과 색이 바뀜
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mover0_wake_w0` — 움직이는 배경이 나타남
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mover1_wake_w1` — 움직이는 배경이 나타남
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mover2_wake_w2` — 움직이는 배경이 나타남
- 그 밖에 16곳 — [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed)

**`house_protected`** (단계 protected)

- 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(after)
- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건
- 에필로그 `regions/house_grows` — 에필로그 장면
- 종 `bell_3` — 종이 울리는 조건
- 종 `bell_3` — 종소식 조건
- 사건 장부 `d_house_protected` — 사건 장부

**`house_seized`** (단계 seized)

- 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(after)
- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 6 — 선택지 조건
- 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [젊은 수사](../03_NPC_Database/calledan__house_asks.md)(`house_asks`) — 인물·적 등장 조건
- 종 `bell_3` — 종이 울리는 조건
- 종 `bell_3` — 종소식 조건
- 사건 장부 `d_house_seized` — 사건 장부

**`act3_with_house`** (단계 door)

- 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건
- 대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) 선택지 5 — 선택지 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledansquare_brother_0)(`square_brother_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledansquare_brother_0)(`square_brother_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledangate_brother_0)(`gate_brother_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledangate_brother_0)(`gate_brother_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood1` — 빛과 색이 바뀜
- 퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 end_house (완료)
- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 house

**`dead_serei`** (단계 end_serei_dead)

- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`block_serei`) — 인물·적 등장 조건(꺼져 있어야 함)
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei`) — 인물·적 등장 조건(꺼져 있어야 함)
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_below`) — 인물·적 등장 조건(꺼져 있어야 함)
- [올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei`) — 인물·적 등장 조건(꺼져 있어야 함)
- 이름의 책 `serei` — 이름의 책에 적힘

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | `heard_house_rumor` — 퀘스트 단계 rumor<br>`house_cure_offered` — 퀘스트 단계 cure<br>`house_truth_seen` — 퀘스트 단계 harvest |
| [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md) | `heard_lord_sends` — 퀘스트 단계 sends<br>`heard_lord_sends` — 퀘스트 시작 |
| [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) | `found_greyears_frozen` — 퀘스트 단계 frozen |
| [재 망토](../05_Quest_Database/mq_ashcloak.md) | `act3_with_house` — 퀘스트 단계 end_house (완료) |
| [해시계탑](../05_Quest_Database/mq_gnomon.md) | `act3_with_house` — 퀘스트 단계 house |

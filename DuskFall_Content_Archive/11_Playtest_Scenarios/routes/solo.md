# 경로 solo: 동료 없이

엔진 통주행 기록(`13_Raw_Data/sim/solo.json`)을 그대로 옮겼다. 전투는 적을 바로 쓰러뜨리는 방식으로 넘겼으므로 난이도 시험은 아니다. 캠프에서 인사만 하고 끝난 대화는 뺐다.

| 맵 | 도착 레벨 | 파티 |
|---|---|---|
| [초소 지하 감방](../../02_World_and_Maps/tithe_cells.md) | 1 | fighter |
| [잿개울 골짜기](../../02_World_and_Maps/ashbrook_vale.md) | 2 | fighter |
| [언덕길](../../02_World_and_Maps/ember_road.md) | 3 | fighter |
| [바르탄 영지](../../02_World_and_Maps/vartan_march.md) | 4 | fighter |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 5 | fighter |
| [저녁의 집 본원](../../02_World_and_Maps/house_of_evening.md) | 6 | fighter |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 7 | fighter |
| [옛 천문관](../../02_World_and_Maps/old_observatory.md) | 7 | fighter |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 8 | fighter |
| [일곱째 관문](../../02_World_and_Maps/seventh_gate.md) | 8 | fighter |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 8 | fighter |
| [올루네 사원](../../02_World_and_Maps/olune_sanctum.md) | 8 | fighter |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 9 | fighter |
| [호박 정원](../../02_World_and_Maps/amber_garden.md) | 9 | fighter |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 9 | fighter |
| [왕도 칼레단](../../02_World_and_Maps/calledan.md) | 9 | fighter |
| [해시계탑](../../02_World_and_Maps/gnomon.md) | 10 | fighter |

## 전투

1. 초소 지하 감방·cell_row(수금꾼 1)
2. 초소 지하 감방·수금꾼의 방(수금꾼 2)
3. 초소 지하 감방·기름 창고(수금꾼 2)
4. 잿개울 골짜기·거미 숲(거대 거미 2)
5. 잿개울 골짜기·불탄 농가(늑대 2)
6. 언덕길·늑대 굴(늑대 3, 다이어 울프 1)
7. 언덕길·불탄 마차 행렬(늘어진 그림자 4)
8. 바르탄 영지·버려진 초소(호박 망령 2, 구울 1)
9. 호박 평원·떨어진 해 구덩이(호박 망령 4)
10. 호박 평원·꺼진 등불 길(종 울리는 망자 1)
11. 호박 평원·멈춘 축제 행렬(황혼 사냥개 3)
12. 호박 평원·field_wraiths_a(호박 망령 2, 종 울리는 망자 1)
13. 호박 평원·field_wraiths_b(호박 망령 4, 와이번 1)
14. 옛 천문관·stacks(황혼 물든 마법사 3)
15. 옛 천문관·calc_room(황혼 물든 마법사 3, 부원장 오스렐 1)
16. 일곱째 관문·일곱째 관문 광장(호박 망령 4, 구울 1)
17. 일곱째 관문·tower_stair(늘어진 그림자 4)
18. 올루네 사원·cloister(호박 망령 4)
19. 올루네 사원·종루(종 지기 1, 호박 망령 3)
20. 왕도 칼레단·축제 거리(호박 망령 5, 종 울리는 망자 1)
21. 왕도 칼레단·천문원 구역(황혼 물든 마법사 5)
22. 왕도 칼레단·west_tower(깊은 그림자 5)
23. 왕도 칼레단·칼레단 하수로(깊은 그림자 3, 거대 거미 4)
24. 해시계탑·hall(호박 망령 4)
25. 해시계탑·gallery(궁정 마법사 3, 왕의 시종 골렘 1)

## 대화와 고를 말


### 초소 지하 감방

- [tc_tis](../../04_Dialogue_Database/tc_tis.md): 1번 「여기가 어디야? 저 사람들은 누구고?」 → 2번 「방금 하늘이 꿀렁한 거, 너도 느꼈어?」 → 6번 「나는 혼자 갈게.」 ⇒ `tc_tis_met`, `tc_asked_where`, `tc_asked_quake`
- [tc_trapped](../../04_Dialogue_Database/tc_trapped.md): 4번 「(등으로 들보를 받친다. 다치겠지만 틀림없이 된다)」 ⇒ `tc_freed_corin`, `tc_braced`
- [tc_tis](../../04_Dialogue_Database/tc_tis.md): 6번 「나는 혼자 갈게.」

### 잿개울 골짜기

- [goblin_toll](../../04_Dialogue_Database/goblin_toll.md): 3번 「너희, 며칠 굶었지?」 → 2번 「내 식량 나눠 줄게. 지금, 여기서.」 ⇒ `knows_wagon_chest`, `goblin_toll_passed`, `goblins_fed_watch`
- [recruit_torvan](../../04_Dialogue_Database/recruit_torvan.md): 1번 「행렬은 어떻게 됐어요?」 → 1번 「(다른 걸 묻는다)」 → 2번 「창살 달린 마차요. 저, 거기 실려 왔어요.」 → 1번 「당신이 알고 한 일은 아니잖아요.」 → 1번 「(다른 걸 묻는다)」 → 3번 「지하에 있던 사람을 둘 꺼냈어요. 살아 있어요.」 → 1번 「(다른 걸 묻는다)」 → 5번 「왜 제 손을 봐요? 당신도 있는 거죠, 이 표식.」 → 1번 「없애고 싶지 않아요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「이거, 행렬 짐에서 나왔어요. (나무 말 인형)」 → 1번 「(다른 걸 묻는다)」 → 7번 「같이 가요. 혼자서는 무리예요.」 → 1번 「그럼 도와줄게요.」 → 1번 「(다른 걸 묻는다)」 → 8번 「그 칼, 두고 가. 어차피 못 쓸 텐데.」 [위협(매력) DC 14 성공] ⇒ `torvan_met`, `torvan_knows_cargo`, `torvan_told_freed`, `torvan_horse_returned`, `torvan_asked`
- [dying_merchant](../../04_Dialogue_Database/dying_merchant.md): 2번 「당신 마차에 창살이 달려 있네요. 나도 저기 실려 왔어요.」 → 1번 「저기 서 있는 용병은요? 저 사람도 알았어요?」 → 1번 「…손 치워 봐요. 상처 좀 볼게요.」 ⇒ `tc_wagon_said`, `tc_torvan_unaware`, `heard_ashbrook_healer`, `wagon_latch_known`, `knows_wagon_chest`
- [recruit_bruna](../../04_Dialogue_Database/recruit_bruna.md): 1번 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 → 1번 「방금 소매 내렸죠. 거기도 있는 거예요?」 → 1번 「사제도 못 고치면, 누구한테 가야 해요?」 → 2번 「거긴 나중에요. 당신은 오늘 밤이 급해 보여요.」 → 3번 「무덤 일은 무덤지기가 알아서 해요.」 ⇒ `bruna_met`, `knows_dusk_handprint`, `heard_house_rumor`
- [vartan_recruiter](../../04_Dialogue_Database/vartan_recruiter.md): 1번 「사람이 아니어도 된다고요?」 → 1번 「(다른 걸 묻는다)」 → 2번 「바르탄 영지는 어떤 곳이에요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「관심 없어요. 광산은 어두워서요.」 ⇒ `vartan_recruiter_met`
- [bandit_toll](../../04_Dialogue_Database/bandit_toll.md): 6번 「창을 거꾸로 쥐었네. 수비대에서 며칠 있었어?」 → 1번 「고마워. 창은 이제 맞게 쥐었네.」 ⇒ `bandit_toll_passed`, `tl_spear_said`, `captain_was_guard`
- [recruit_tis](../../04_Dialogue_Database/recruit_tis.md): 2번 「그 자루에 들어간 손, 여전하네.」 → 1번 「우리랑 가. 싫으면 지금 여기서 크게 말할게.」 [위협(매력) DC 12 성공] ⇒ `tc_tis_again`, `tis_met`, `tis_coerced`, `tis_fled_toll`
- [recruit_isern](../../04_Dialogue_Database/recruit_isern.md): 7번 「뭘 그렇게 읽고 있어요?」 → 1번 「그 석 줄, 어디로 갔을까요?」 → 1번 「찾으면 같이 가 주는 거예요?」 → 1번 「(다른 걸 묻는다)」 → 1번 「사당 문턱에 뒤집혀 깔려 있었어요. '저녁이 오면 문을 닫고…」 → 1번 「(다른 걸 묻는다)」 → 2번 「농가 울타리를 괴고 있었어요. '종이 울리면 열어라.'」 → 1번 「(다른 걸 묻는다)」 → 3번 「다리 옆에서 빨랫돌로 쓰고 있던데요. '닫는 손은 안쪽에 남…」 → 1번 「(다른 걸 묻는다)」 → 9번 「비문 끝의 문양, 제 손에 있는 거랑 같아요.」 → 1번 「결론은 같이 찾으면 되죠.」 → 2번 「돌은 직접 찾으세요.」 ⇒ `isern_met`, `isern_shared_mark`, `isern_asked`, `isern_got_shrine`, `isern_got_farm`, `isern_got_bridge`
- [torvan_graves](../../04_Dialogue_Database/torvan_graves.md): 1번 「(말없이 삽을 하나 더 집는다)」 → 1번 「(다른 이야기를 꺼낸다)」 → 3번 「같이 가자는 말, 아직 유효해요.」 → 3번 「조건은 안 받아요.」 ⇒ `torvan_graves_done`, `torvan_unsure`
- [tower_captain](../../04_Dialogue_Database/tower_captain.md): 2번 「(옛 순찰 노래의 첫 줄을 흥얼거린다) 일곱째 순찰, 해 기…」 → 1번 「종이 울리면 문을 열어라.」 ⇒ `tower_stood_down`
- [greyear_hollow](../../04_Dialogue_Database/greyear_hollow.md): 1번 「그루샥이 보냈어요. 먹을 걸 나누기로 했거든요.」 → 1번 「남쪽 농가로 가요. 우리가 길을 봐 줄게요.」 [설득(매력) DC 10 성공] ⇒ `goblins_resettled`
- [recruit_isern](../../04_Dialogue_Database/recruit_isern.md): 7번 「뭘 그렇게 읽고 있어요?」 → 1번 「그 석 줄, 어디로 갔을까요?」 → 1번 「찾으면 같이 가 주는 거예요?」 → 1번 「(다른 걸 묻는다)」 → 10번 「처음 보는 글자를 참 잘 읽으시네요.」 → 1번 「(다른 걸 묻는다)」 → 12번 「그림자째로 비켜 드릴게요.」 ⇒ `isern_asked`
- [torvan_graves](../../04_Dialogue_Database/torvan_graves.md): 3번 「같이 가자는 말, 아직 유효해요.」 → 3번 「조건은 안 받아요.」 ⇒ `torvan_unsure`
- [recruit_bruna](../../04_Dialogue_Database/recruit_bruna.md): 1번 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 → 1번 「방금 소매 내렸죠. 거기도 있는 거예요?」 → 1번 「사제도 못 고치면, 누구한테 가야 해요?」 → 2번 「거긴 나중에요. 당신은 오늘 밤이 급해 보여요.」 → 3번 「무덤 일은 무덤지기가 알아서 해요.」 ⇒ `bruna_met`, `knows_dusk_handprint`, `heard_house_rumor`
- [dying_merchant](../../04_Dialogue_Database/dying_merchant.md): 3번 「이거 뭐예요? 우리 손등에 있는 거.」 → 1번 「당신은요? 배에서 피가 나잖아요.」 ⇒ `heard_ashbrook_healer`, `wagon_latch_known`, `knows_wagon_chest`
- [vartan_recruiter](../../04_Dialogue_Database/vartan_recruiter.md): 1번 「사람이 아니어도 된다고요?」 → 1번 「(다른 걸 묻는다)」 → 2번 「바르탄 영지는 어떤 곳이에요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「관심 없어요. 광산은 어두워서요.」 ⇒ `vartan_recruiter_met`

### 캠프

- [dream_garden_1](../../04_Dialogue_Database/dream_garden_1.md): 1번 「여기가 어디예요?」 → 1번 「(다른 걸 묻는다)」 → 2번 「날 기다린 것처럼 말하네요. 누구세요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「내 손에 이거, 당신이 한 거예요?」 → 3번 「공짜로 주는 것치고는 너무 다정한데요. 대가는요?」 → 1번 「(그래도 손을 잡는다)」 ⇒ `mark_spread_1`, `dream1_seen`

### 언덕길

- [kiln_couple](../../04_Dialogue_Database/kiln_couple.md): 1번 「손등을 보고도 주네요.」 → 1번 「…그럼 염치없이 한 잔만 더요.」 → 2번 「이 앞길은 어때요? 조심할 거라도 있어요?」 → 1번 「바위 위에 누가 있군요.」 → 1번 「우리한테 왜 알려 줘요? 그 애들도 손님인데.」 → 1번 「그 바위, 얼마나 단단해요?」 → 2번 「못 들은 걸로 할게요.」 ⇒ `ember_warned`, `kiln_message`
- [kiln_couple](../../04_Dialogue_Database/kiln_couple.md): 1번 「손등을 보고도 주네요.」 → 1번 「…그럼 염치없이 한 잔만 더요.」 → 2번 「이 앞길은 어때요? 조심할 거라도 있어요?」 → 1번 「바위 위에 누가 있군요.」 → 1번 「우리한테 왜 알려 줘요? 그 애들도 손님인데.」 → 1번 「그 바위, 얼마나 단단해요?」 → 2번 「못 들은 걸로 할게요.」 ⇒ `ember_warned`, `kiln_message`
- [ashcloak_ambush](../../04_Dialogue_Database/ashcloak_ambush.md): 1번 「메라가 안부 전하래요. 죽 남았다고.」 → 2번 「죽 나눠 먹을 사이인데, 왜 쏘려는 거예요?」 → 1번 「베스페론이 누군데요?」 → 2번 「왕이 골랐다고 칼… 아니, 화살을 우리가 맞아요?」 → 1번 「우릴 쏘면 이게 끝난다고, 정말 그렇게 믿어요?」 [설득(매력) DC 15 성공] ⇒ `sayra_met`, `knows_vesperon_name`, `ashcloak_truce`
- [recruit_isern_wagon](../../04_Dialogue_Database/recruit_isern_wagon.md): 2번 「내가 하나 보태 줄까요? 뭘 찾는데요?」 → 1번 「찾아볼게요.」 ⇒ `isern_at_wagon`
- [recruit_isern_wagon](../../04_Dialogue_Database/recruit_isern_wagon.md): 1번 「이 계산서도 거기서 나온 거예요?」 → 4번 「혼자 가세요.」 ⇒ `isern_at_wagon`
- [kiln_couple](../../04_Dialogue_Database/kiln_couple.md): 1번 「(먹는다)」 ⇒ `kiln_porridge`
- [kiln_couple](../../04_Dialogue_Database/kiln_couple.md): 1번 「손등을 보고도 주네요.」 → 1번 「…그럼 염치없이 한 잔만 더요.」 → 2번 「이 앞길은 어때요? 조심할 거라도 있어요?」 → 1번 「바위 위에 누가 있군요.」 → 1번 「우리한테 왜 알려 줘요? 그 애들도 손님인데.」 → 1번 「그 바위, 얼마나 단단해요?」 → 2번 「못 들은 걸로 할게요.」 ⇒ `ember_warned`, `kiln_message`
- [kiln_couple](../../04_Dialogue_Database/kiln_couple.md): 1번 「손등을 보고도 주네요.」 → 1번 「…그럼 염치없이 한 잔만 더요.」 → 2번 「이 앞길은 어때요? 조심할 거라도 있어요?」 → 1번 「바위 위에 누가 있군요.」 → 1번 「우리한테 왜 알려 줘요? 그 애들도 손님인데.」 → 1번 「그 바위, 얼마나 단단해요?」 → 2번 「못 들은 걸로 할게요.」 ⇒ `ember_warned`, `kiln_message`
- [recruit_isern_wagon](../../04_Dialogue_Database/recruit_isern_wagon.md): 1번 「이 계산서도 거기서 나온 거예요?」 → 4번 「혼자 가세요.」 ⇒ `isern_at_wagon`

### 바르탄 영지

- [torvan_bors](../../04_Dialogue_Database/torvan_bors.md): 2번 「사람을 잘못 봤어요.」
- [recruit_bruna_camp](../../04_Dialogue_Database/recruit_bruna_camp.md): 3번 「발 쪽을 들게요. 어디로 모셔요?」 → 1번 「(끊기는 자리를 이어 부른다)」 → 4번 「여기 사람들이 더 급해 보여요.」 ⇒ `bruna_met`, `bruna_at_march`, `bruna_camp_funeral`
- [tis_ida](../../04_Dialogue_Database/tis_ida.md): 2번 「사람을 잘못 보셨어요.」
- [recruit_tis_camp](../../04_Dialogue_Database/recruit_tis_camp.md): 3번 「(물러난다)」
- [recruit_torvan_march](../../04_Dialogue_Database/recruit_torvan_march.md): 4번 「(지나간다)」 ⇒ `torvan_at_march`
- [tithe_night](../../04_Dialogue_Database/tithe_night.md): 1번 「한 명만 골라서 물어봐도 돼요? 가고 싶으냐고.」 → 1번 「그 셈에 당신 이름은 안 들어 있네요.」 → 3번 「손을 보탤게요. 값부터 듣고요.」 → 2번 「…아니요. 그 값엔 못 하겠어요. 어떤 값에도요.」 → 1번 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」 [설득(매력) DC 18 성공] ⇒ `act1_refugees_saved`
- [border_threshold](../../04_Dialogue_Database/border_threshold.md): 3번 「아직이다.」
- [house_outpost](../../04_Dialogue_Database/house_outpost.md): 1번 「이 낙인을 고칠 수 있다던데요.」 → 1번 「공짜는 아닐 거 아니에요.」 → 1번 「(다른 걸 묻는다)」 → 2번 「저녁의 집은 뭐 하는 곳이에요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「경계 안으로 사람을 데려간다면서요.」 → 1번 「(다른 걸 묻는다)」 → 4번 「그 말, 몇 번이나 해 봤어요?」 → 1번 「(다른 걸 묻는다)」 → 5번 「입구의 기사는 누구예요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「다음에요.」 ⇒ `house_cure_offered`, `heard_lord_sends`, `met_iren`
- [bruna_mio](../../04_Dialogue_Database/bruna_mio.md): 2번 「이마 좀 짚어 볼게요. 이불부터 걷고요.」 [의학(지혜) DC 14 성공]
- [recruit_leonic](../../04_Dialogue_Database/recruit_leonic.md): 5번 「(인사하고 물러난다)」 ⇒ `leonic_met`
- [house_outpost](../../04_Dialogue_Database/house_outpost.md): 1번 「이 낙인을 고칠 수 있다던데요.」 → 1번 「공짜는 아닐 거 아니에요.」 → 1번 「(다른 걸 묻는다)」 → 2번 「저녁의 집은 뭐 하는 곳이에요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「경계 안으로 사람을 데려간다면서요.」 → 1번 「(다른 걸 묻는다)」 → 4번 「그 말, 몇 번이나 해 봤어요?」 → 1번 「(다른 걸 묻는다)」 → 5번 「입구의 기사는 누구예요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「다음에요.」 ⇒ `house_cure_offered`, `heard_lord_sends`, `met_iren`
- [recruit_bruna_camp](../../04_Dialogue_Database/recruit_bruna_camp.md): 3번 「발 쪽을 들게요. 어디로 모셔요?」 → 1번 「(끊기는 자리를 이어 부른다)」 → 4번 「여기 사람들이 더 급해 보여요.」 ⇒ `bruna_met`, `bruna_at_march`, `bruna_camp_funeral`
- [torvan_bors](../../04_Dialogue_Database/torvan_bors.md): 2번 「사람을 잘못 봤어요.」
- [tis_ida](../../04_Dialogue_Database/tis_ida.md): 2번 「사람을 잘못 보셨어요.」
- [recruit_tis_camp](../../04_Dialogue_Database/recruit_tis_camp.md): 3번 「(물러난다)」
- [recruit_leonic](../../04_Dialogue_Database/recruit_leonic.md): 5번 「(인사하고 물러난다)」 ⇒ `leonic_met`
- [bruna_mio](../../04_Dialogue_Database/bruna_mio.md): 2번 「이마 좀 짚어 볼게요. 이불부터 걷고요.」 [의학(지혜) DC 14 성공]
- [recruit_torvan_march](../../04_Dialogue_Database/recruit_torvan_march.md): 4번 「(지나간다)」 ⇒ `torvan_at_march`

### 캠프

- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 4번 「재망토랑 불 나눠 쬘 생각 없어. 가.」 ⇒ `sayra_met`
- [eve_of_border](../../04_Dialogue_Database/eve_of_border.md): 1번 「(사이라의 전령이 두고 간 편지를 편다)」 → 1번 「(눈을 감는다)」 ⇒ `act1_seven_truth`, `dream2_seen`
- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 4번 「재망토랑 불 나눠 쬘 생각 없어. 가.」 ⇒ `sayra_met`

### 바르탄 영지

- [border_threshold](../../04_Dialogue_Database/border_threshold.md): 2번 「넘는다. 남은 일은 여기 두고 간다.」 ⇒ `act2_started`

### 호박 평원

- [marok_camp](../../04_Dialogue_Database/marok_camp.md): 10번 「천막 입구를 다 동쪽으로 냈네요. 잠깐 자다가도 보이게.」 → 1번 「…」 → 11번 「단장. 신고합니다.」 → 1번 「…」 → 2번 「닻이 뭐예요?」 → 1번 「일곱째 관문에도 닻이 있어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 → 1번 「(다른 걸 묻는다)」 → 9번 「나중에 올게요.」 ⇒ `knows_seven_anchors`, `marok_asked_cut`, `has_dawn_shard`, `ashcloak_allied`, `tl_wind_said`, `tl_muster_said`
- [tis_rowena](../../04_Dialogue_Database/tis_rowena.md): 2번 「여기는 어떤 곳이에요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「실례했어요. 물은 괜찮아요.」
- [halda_mill](../../04_Dialogue_Database/halda_mill.md): 2번 「다들 지낼 만해요?」 → 1번 「…할다 씨는요? 어제 뭐 했는지 기억나요?」 → 3번 「또 들를게요.」
- [ose_healer](../../04_Dialogue_Database/ose_healer.md): 4번 「고마워요. 지금은 다친 사람이 없어요.」
- [orso_toll](../../04_Dialogue_Database/orso_toll.md): 2번 「아내분 일은 유감이에요.」
- [lamplighter_bells](../../04_Dialogue_Database/lamplighter_bells.md): 1번 「몇 번 울렸는데요, 저 종?」 → 1번 「(다른 걸 묻는다)」 → 2번 「닻이 저절로도 무너져요? 우리가 안 끊어도?」 → 1번 「(다른 걸 묻는다)」 → 3번 「우릴 기다렸다는 당신은 누구예요?」 → 1번 「(다른 걸 묻는다)」 → 5번 「내 손의 이 점, 뭔지 알아요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「등지기는 거래를 한다던데요. 값부터 들어 볼게요.」 → 5번 「준 눈은 어떻게 돌려받아요?」 → 1번 「서른부터 서른여섯. 외워 둘게요.」 → 6번 「값만 들었어요. 거래는 안 해요.」 → 7번 「할 말 다 했으면 비켜 줘요. 칼레단으로 갈 거니까.」 ⇒ `knows_seven_bells`, `knows_wick`
- [tis_rowena](../../04_Dialogue_Database/tis_rowena.md): 2번 「여기는 어떤 곳이에요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「실례했어요. 물은 괜찮아요.」
- [halda_mill](../../04_Dialogue_Database/halda_mill.md): 2번 「다들 지낼 만해요?」 → 1번 「…할다 씨는요? 어제 뭐 했는지 기억나요?」 → 3번 「또 들를게요.」
- [ose_healer](../../04_Dialogue_Database/ose_healer.md): 4번 「고마워요. 지금은 다친 사람이 없어요.」
- [marok_camp](../../04_Dialogue_Database/marok_camp.md): 2번 「닻이 뭐예요?」 → 1번 「일곱째 관문에도 닻이 있어요?」 → 1번 「(다른 걸 묻는다)」 → 9번 「나중에 올게요.」 ⇒ `knows_seven_anchors`, `marok_asked_cut`
- [orso_toll](../../04_Dialogue_Database/orso_toll.md): 2번 「아내분 일은 유감이에요.」

### 캠프

- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 4번 「재망토랑 불 나눠 쬘 생각 없어. 가.」 ⇒ `sayra_met`
- [dream_garden_3](../../04_Dialogue_Database/dream_garden_3.md): 1번 「거기까지 걸어가면 뭐가 있는데요?」 → 1번 「다 말해 준다고는 안 하네요.」 → 2번 「들고 있던 꽃은 어쨌어요?」 → 1번 「(노인의 빈손에서 눈을 뗀다)」 → 4번 「(손등이 따끔거린다) 또 뭘 주려는 거예요?」 → 1번 「(손을 잡는다)」 ⇒ `dream3_seen`, `mark_spread_2`
- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 4번 「재망토랑 불 나눠 쬘 생각 없어. 가.」 ⇒ `sayra_met`

### 저녁의 집 본원

- [house_waiting](../../04_Dialogue_Database/house_waiting.md): 1번 「안에서 뭘 하는지 알아요?」 → 1번 「그것만 듣고요?」 → 2번 「둘은 어떤 사이예요?」 → 1번 「그럼 겨울은 아직 안 온 거네요. 둘 다.」 → 1번 「가을엔 할 일이 많죠.」 → 4번 「(지나간다)」 ⇒ `waiting_known`
- [house_waiting](../../04_Dialogue_Database/house_waiting.md): 1번 「안에서 뭘 하는지 알아요?」 → 1번 「그것만 듣고요?」 → 2번 「둘은 어떤 사이예요?」 → 1번 「그럼 겨울은 아직 안 온 거네요. 둘 다.」 → 1번 「가을엔 할 일이 많죠.」 → 4번 「(지나간다)」 ⇒ `waiting_known`
- [iren_shelter_guard](../../04_Dialogue_Database/iren_shelter_guard.md): 2번 「당신 손끝, 비쳐 보여요.」 → 1번 「등불은 저 뒤예요.」 → 1번 「당신이 데려온 사람들, 지금 닳고 있어요. 같이 보러 가요.」 [설득(매력) DC 18 성공] ⇒ `iren_met`, `iren_went_home`, `iren_withdrew`
- [shelter_threshold](../../04_Dialogue_Database/shelter_threshold.md): 1번 「(가까운 얼굴 앞에 손을 대 본다)」 ⇒ `serei_went_down`
- [iren_hospice](../../04_Dialogue_Database/iren_hospice.md): 1번 「저녁의 집은 아이를 받지 않았어요. 당신 기억이 흐려지는 거…」 → 1번 「숨 쉬어요.」 → 2번 「이건 자비가 아니라 저장고예요.」 [설득(매력) DC 16 성공] ⇒ `iren_turned`
- [iren_hospice](../../04_Dialogue_Database/iren_hospice.md): 듣기만 한다
- [abbess_serei](../../04_Dialogue_Database/abbess_serei.md): 1번 「앞줄 분들, 닳고 있어요. 보이잖아요.」 → 1번 「방금 놀라셨죠.」 → 4번 「이 사람들을 놓아주세요.」 [설득(매력) DC 18 성공] ⇒ `house_truth_seen`, `house_kept_freed`
- [house_doubter](../../04_Dialogue_Database/house_doubter.md): 듣기만 한다
- [house_cook](../../04_Dialogue_Database/house_cook.md): 듣기만 한다
- [iren_hospice](../../04_Dialogue_Database/iren_hospice.md): 듣기만 한다
- [abbess_serei](../../04_Dialogue_Database/abbess_serei.md): 듣기만 한다
- [house_waiting](../../04_Dialogue_Database/house_waiting.md): 1번 「안에서 뭘 하는지 알아요?」 → 1번 「그것만 듣고요?」 → 2번 「둘은 어떤 사이예요?」 → 1번 「그럼 겨울은 아직 안 온 거네요. 둘 다.」 → 1번 「가을엔 할 일이 많죠.」 → 3번 「앞줄 사람들은 닳고 있어요. 팔 건너로 손이 보여요.」 → 1번 「여기서는 말할 사람이 있잖아요.」 ⇒ `waiting_known`, `waiting_sent_home`
- [house_cook](../../04_Dialogue_Database/house_cook.md): 듣기만 한다
- [house_doubter](../../04_Dialogue_Database/house_doubter.md): 듣기만 한다
- [abbess_serei](../../04_Dialogue_Database/abbess_serei.md): 듣기만 한다
- [iren_hospice](../../04_Dialogue_Database/iren_hospice.md): 듣기만 한다

### 캠프

- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 4번 「재망토랑 불 나눠 쬘 생각 없어. 가.」 ⇒ `sayra_met`

### 호박 평원

- [halda_mill](../../04_Dialogue_Database/halda_mill.md): 2번 「다들 지낼 만해요?」 → 1번 「…할다 씨는요? 어제 뭐 했는지 기억나요?」 → 3번 「또 들를게요.」
- [ose_healer](../../04_Dialogue_Database/ose_healer.md): 4번 「고마워요. 지금은 다친 사람이 없어요.」
- [tis_rowena](../../04_Dialogue_Database/tis_rowena.md): 2번 「여기는 어떤 곳이에요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「실례했어요. 물은 괜찮아요.」
- [orso_toll](../../04_Dialogue_Database/orso_toll.md): 2번 「아내분 일은 유감이에요.」
- [marok_camp](../../04_Dialogue_Database/marok_camp.md): 2번 「닻이 뭐예요?」 → 1번 「일곱째 관문에도 닻이 있어요?」 → 1번 「(다른 걸 묻는다)」 → 9번 「나중에 올게요.」 ⇒ `knows_seven_anchors`, `marok_asked_cut`

### 캠프

- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 4번 「재망토랑 불 나눠 쬘 생각 없어. 가.」 ⇒ `sayra_met`

### 일곱째 관문

- [seventh_anchor](../../04_Dialogue_Database/seventh_anchor.md): 1번 「마로크가 보냈어요. 당신을 끊어 달라고.」 → 1번 「(다른 걸 묻는다)」 → 2번 「아버지 말고 당신은요? 끝내고 싶어요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「끊을게요. 전할 말 있어요?」 ⇒ `knows_cut_hastens`, `seventh_anchor_cut`
- [sky_sinks](../../04_Dialogue_Database/sky_sinks.md): 1번 「저 사람들은 왜 누워 있어요?」 → 1번 「우리가 닻을 끊었어요. 그래서 해가 내려갔고요.」
- [gate_villager](../../04_Dialogue_Database/gate_villager.md): 1번 「이제 어디로 갈 거예요?」
- [gate_villager](../../04_Dialogue_Database/gate_villager.md): 1번 「이제 어디로 갈 거예요?」
- [gate_villager](../../04_Dialogue_Database/gate_villager.md): 1번 「이제 어디로 갈 거예요?」
- [gate_villager](../../04_Dialogue_Database/gate_villager.md): 1번 「이제 어디로 갈 거예요?」

### 캠프

- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 4번 「재망토랑 불 나눠 쬘 생각 없어. 가.」 ⇒ `sayra_met`

### 올루네 사원

- [olune_last](../../04_Dialogue_Database/olune_last.md): 2번 「왜 아직 못 떠나셨어요?」 → 1번 「사제들한테 대답한 그 목소리는요?」 → 4번 「이대로 해가 지면 어떻게 돼요?」 → 1번 「절반이나요.」 → 5번 「내가 손을 잡을게요. 이제 쉬세요.」 ⇒ `knows_vesperon_goal`, `knows_sunset_cost`, `olune_released`

### 캠프

- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 4번 「재망토랑 불 나눠 쬘 생각 없어. 가.」 ⇒ `sayra_met`

### 호박 정원

- [garden_vesperon](../../04_Dialogue_Database/garden_vesperon.md): 1번 「왜 해를 멈췄어요?」 → 1번 「(말없이 다음 말을 기다린다)」 → 1번 「(끝까지 듣는다)」 → 1번 「기억은 해 둘게요. 약속은 아니에요.」 ⇒ `vesperon_met`, `knows_vesperon_goal`, `vesperon_heard_out`

### 캠프

- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 4번 「재망토랑 불 나눠 쬘 생각 없어. 가.」 ⇒ `sayra_met`

### 호박 평원

- [calledan_threshold](../../04_Dialogue_Database/calledan_threshold.md): 1번 「넘는다. 저녁 들판에는 다시 못 온다.」 ⇒ `act3_started`

### 왕도 칼레단

- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [calledan_arrival](../../04_Dialogue_Database/calledan_arrival.md): 1번 「(거리 서쪽 그늘에서 움직인 것을 눈으로 좇는다)」
- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [calledan_inn_halda](../../04_Dialogue_Database/calledan_inn_halda.md): 4번 「농가 고블린들은 잘 있어요?」 → 1번 「한 그릇 주세요.」 → 5번 「이 먼 데까지 왜 왔어요?」 → 1번 「국자는 내려놓고 있어요, 그럼.」 → 1번 「물건 좀 볼게요.」
- [calledan_fence](../../04_Dialogue_Database/calledan_fence.md): 4번 「가게도 아닌데 여기 얼마나 서 있었어요?」 → 1번 「해가 다시 움직이면요?」 → 1번 「(사과를 받는다) 이사 가기 전에 물건 좀 볼게요.」
- [calledan_factions](../../04_Dialogue_Database/calledan_factions.md): 8번 「어느 쪽 편도 안 들어요. 다들 비켜요.」 → 1번 「(세 무리가 서로 노려보는 틈으로 빠져나간다)」 [은신(민첩) DC 15 성공] ⇒ `act3_alone`, `square_passed`
- [calledan_halda](../../04_Dialogue_Database/calledan_halda.md): 3번 「(가진 보급품을 나눈다)」 → 1번 「나쁜 얘기도 조금은 해도 돼요.」 → 1번 「방앗간 사람들은 어때요?」 → 1번 「그 둘째 절, 나중에 들으러 갈게요.」 → 2번 「여긴 왜 왔어요?」 → 1번 「하루 치라. 꼭 받아 가요.」 → 4번 「광장이 위험해질지도 몰라요. 사람들을 뒤로 물려 두세요.」 → 1번 「네. 손 놓지 말라고 해 주세요.」 → 5번 「또 봐요.」 ⇒ `halda_fed`, `halda_square`
- [gnomon_gate](../../04_Dialogue_Database/gnomon_gate.md): 4번 「문 여는 값이 있을 것 아니에요. 얼마예요?」 → 2번 「잠은 못 줘요. 위에서 쓸 거라서요.」 → 9번 「(꺼진 등에 적힌 번호를 읽는다. 서른에서 서른여섯까지)」 → 1번 「(서른부터. 순서를 기억해 둔다)」 → 6번 「카일렌 모르. 궁정 점등관. 해 질 녘마다 궁의 등을 켜던 …」 [설득(매력) DC 20 성공] ⇒ `gate_open`, `lamplighter_yielded`
- [gnomon_gate](../../04_Dialogue_Database/gnomon_gate.md): 듣기만 한다
- [calledan_odric](../../04_Dialogue_Database/calledan_odric.md): 1번 「그 땅 사람들은 살았어요. 땅만 없는 거예요.」 → 1번 「다음에 보면 먼저 숙여요.」 → 3번 「그 열 명한테 물어는 봤어요? 셈에 들어가겠냐고?」 ⇒ `odric_met_3`
- [lg_well](../../04_Dialogue_Database/lg_well.md): 1번 「(돌을 세 번 두드려 답한다)」
- [calledan_fence](../../04_Dialogue_Database/calledan_fence.md): 4번 「가게도 아닌데 여기 얼마나 서 있었어요?」 → 1번 「해가 다시 움직이면요?」 → 1번 「(사과를 받는다) 이사 가기 전에 물건 좀 볼게요.」
- [calledan_halda](../../04_Dialogue_Database/calledan_halda.md): 1번 「방앗간 사람들은 어때요?」 → 1번 「그 둘째 절, 나중에 들으러 갈게요.」 → 2번 「여긴 왜 왔어요?」 → 1번 「하루 치라. 꼭 받아 가요.」 → 5번 「또 봐요.」
- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [calledan_inn_halda](../../04_Dialogue_Database/calledan_inn_halda.md): 4번 「농가 고블린들은 잘 있어요?」 → 1번 「한 그릇 주세요.」 → 5번 「이 먼 데까지 왜 왔어요?」 → 1번 「국자는 내려놓고 있어요, 그럼.」 → 1번 「물건 좀 볼게요.」
- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [gnomon_gate](../../04_Dialogue_Database/gnomon_gate.md): 듣기만 한다
- [calledan_odric](../../04_Dialogue_Database/calledan_odric.md): 3번 「그 열 명한테 물어는 봤어요? 셈에 들어가겠냐고?」

### 캠프

- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 4번 「재망토랑 불 나눠 쬘 생각 없어. 가.」 ⇒ `sayra_met`
- [dream_garden_4](../../04_Dialogue_Database/dream_garden_4.md): 1번 「이번엔 무슨 선물인데요?」 → 1번 「(손을 잡는다)」 ⇒ `dream4_seen`, `mark_spread_3`
- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 4번 「재망토랑 불 나눠 쬘 생각 없어. 가.」 ⇒ `sayra_met`
- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 4번 「재망토랑 불 나눠 쬘 생각 없어. 가.」 ⇒ `sayra_met`

### 해시계탑

- [spare_anchor](../../04_Dialogue_Database/spare_anchor.md): 3번 「하나도 안 줘. 다들 뛰어!」 ⇒ `anchors_left`
- [isern_maren](../../04_Dialogue_Database/isern_maren.md): 3번 「이세른은 여기 없어요.」 ⇒ `maren_met`
- [isern_maren](../../04_Dialogue_Database/isern_maren.md): 3번 「이세른은 여기 없어요.」 ⇒ `maren_met`
- [gnomon_threshold](../../04_Dialogue_Database/gnomon_threshold.md): 1번 「올라간다. 여기서부터는 끝까지다.」 ⇒ `gnomon_climbed`
- [vesperon_last](../../04_Dialogue_Database/vesperon_last.md): 1번 「정원에서 당신 말을 끝까지 들었어요. 이번엔 당신 차례예요.」 → 1번 「그럼 물어보세요. 당신이 묻고 내가 답할게요.」 → 1번 「리네가 자라고 싶대요. 다섯 살은 이제 그만하고 싶다고요. …」 → 1번 「(다음 물음을 기다린다)」 → 1번 「(하스트의 인장이 찍힌 판결문을 편다) 왕은 백성의 끝을 세…」 → 1번 「(마지막 물음을 기다린다)」 → 7번 「(내 손을 내려다본다. 대답하지 못한다)」 → 1번 「(그의 손을 지켜본다)」 → 1번 「(그의 손이 내려오기를 기다린다)」 ⇒ `knows_sunset_cost`, `act3_vesperon_yielded`, `king_q1`, `king_q2`
- [last_bell](../../04_Dialogue_Database/last_bell.md): 2번 「(해가 지게 둔다. 늙은 왕이 이름을 읽는다)」 ⇒ `act3_sun_set_free`, `world_sun_set`

## 결말

에필로그: names_read, gate_village, sanctuary, greyears, seventh_post, iren_9, scar

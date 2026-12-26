# 경로 black: 오드릭을 협박한다

엔진 통주행 기록(`13_Raw_Data/sim/black.json`)을 그대로 옮겼다. 전투는 적을 바로 쓰러뜨리는 방식으로 넘겼으므로 난이도 시험은 아니다. 캠프에서 인사만 하고 끝난 대화는 뺐다.

| 맵 | 도착 레벨 | 파티 |
|---|---|---|
| [무너진 초소](../../02_World_and_Maps/fallen_watch.md) | 1 | fighter, rogue |
| [잿개울 골짜기](../../02_World_and_Maps/ashbrook_vale.md) | 2 | fighter, rogue, isern, torvan |
| [언덕길](../../02_World_and_Maps/ember_road.md) | 3 | fighter, tis, isern, torvan |
| [바르탄 영지](../../02_World_and_Maps/vartan_march.md) | 4 | fighter, tis, isern, torvan |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 5 | fighter, tis, orso, torvan |
| [저녁의 집 본원](../../02_World_and_Maps/house_of_evening.md) | 6 | fighter, tis, orso, torvan |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 7 | fighter, tis, orso, torvan |
| [옛 천문관](../../02_World_and_Maps/old_observatory.md) | 7 | fighter, tis, orso, torvan |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 8 | fighter, tis, orso, torvan |
| [일곱째 관문](../../02_World_and_Maps/seventh_gate.md) | 8 | fighter, tis, orso, torvan |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 8 | fighter, tis, orso, torvan |
| [올루네 사원](../../02_World_and_Maps/olune_sanctum.md) | 8 | fighter, tis, orso, torvan |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 9 | fighter, tis, orso, torvan |
| [호박 정원](../../02_World_and_Maps/amber_garden.md) | 9 | fighter, tis, orso, torvan |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 9 | fighter, tis, orso, torvan |
| [왕도 칼레단](../../02_World_and_Maps/calledan.md) | 9 | fighter, tis, orso, torvan |
| [해시계탑](../../02_World_and_Maps/gnomon.md) | 10 | fighter, tis, orso, torvan |

## 전투

1. 무너진 초소·고블린 동굴(고블린 전사 4)
2. 무너진 초소·절벽 위(고블린 전사 4, 오우거 2)
3. 잿개울 골짜기·불탄 농가(늑대 2)
4. 잿개울 골짜기·거미 숲(거대 거미 2)
5. 언덕길·늑대 굴(다이어 울프 1, 늑대 3)
6. 언덕길·불탄 마차 행렬(늘어진 그림자 4)
7. 바르탄 영지·버려진 초소(호박 망령 2, 구울 1)
8. 호박 평원·떨어진 해 구덩이(호박 망령 4)
9. 호박 평원·꺼진 등불 길(종 울리는 망자 1)
10. 호박 평원·field_wraiths_a(호박 망령 2, 종 울리는 망자 1)
11. 호박 평원·멈춘 축제 행렬(황혼 사냥개 3)
12. 호박 평원·field_wraiths_b(호박 망령 4, 와이번 1)
13. 옛 천문관·stacks(황혼 물든 마법사 3)
14. 옛 천문관·calc_room(황혼 물든 마법사 3, 부원장 오스렐 1)
15. 일곱째 관문·일곱째 관문 광장(구울 1, 호박 망령 4)
16. 일곱째 관문·tower_stair(늘어진 그림자 4)
17. 올루네 사원·cloister(호박 망령 4)
18. 올루네 사원·종루(호박 망령 3, 종 지기 1)
19. 왕도 칼레단·축제 거리(호박 망령 5, 종 울리는 망자 1)
20. 왕도 칼레단·축제 광장(사제 2, 원장 세레이 담 1)
21. 왕도 칼레단·천문원 구역(황혼 물든 마법사 5)
22. 왕도 칼레단·west_tower(깊은 그림자 5)
23. 왕도 칼레단·칼레단 하수로(깊은 그림자 3, 거대 거미 4)
24. 해시계탑·hall(호박 망령 4)
25. 해시계탑·gallery(궁정 마법사 3, 왕의 시종 골렘 1)

## 대화와 고를 말


### 무너진 초소

- [recruit_isern](../../04_Dialogue_Database/recruit_isern.md): 1번 「뭘 그렇게 읽고 있어요?」 → 2번 「그 짐작, 우리랑 같이 다니면서 해 볼래요?」 → 1번 「동굴 벽에 더 오래된 글이 있다던데요. 거긴 혼자 못 들어가…」 [설득(매력) DC 12 성공] ⇒ `isern_recruited`
- [goblin_toll](../../04_Dialogue_Database/goblin_toll.md): 3번 「너희, 며칠 굶었지?」 → 2번 「내 식량 나눠 줄게. 지금, 여기서.」 ⇒ `knows_cave_chest`, `goblin_toll_passed`, `goblins_fed_watch`
- [recruit_torvan](../../04_Dialogue_Database/recruit_torvan.md): 1번 「행렬은 어떻게 됐어요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「같이 내려가요. 혼자서는 무리예요.」 → 1번 「고블린이 그 시간을 줄 것 같아요?」 [설득(매력) DC 12 성공] ⇒ `torvan_recruited`
- [dying_merchant](../../04_Dialogue_Database/dying_merchant.md): 2번 「이거 뭐예요? 우리 손등에 있는 거.」 → 1번 「당신은요? 배에서 피가 나잖아요.」 ⇒ `heard_ashbrook_healer`
- [dying_merchant](../../04_Dialogue_Database/dying_merchant.md): 2번 「이거 뭐예요? 우리 손등에 있는 거.」 → 1번 「당신은요? 배에서 피가 나잖아요.」 ⇒ `heard_ashbrook_healer`

### 캠프

- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 5번 「방해했네요. 마저 써요.」 ⇒ `isern_told_maren`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [dream_garden_1](../../04_Dialogue_Database/dream_garden_1.md): 1번 「여기가 어디예요?」 → 1번 「(다른 걸 묻는다)」 → 2번 「날 기다린 것처럼 말하네요. 누구세요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「내 손에 이거, 당신이 한 거예요?」 → 3번 「공짜로 주는 것치고는 너무 다정한데요. 대가는요?」 → 1번 「(그래도 손을 잡는다)」 ⇒ `mark_spread_1`, `dream1_seen`
- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 5번 「방해했네요. 마저 써요.」 ⇒ `isern_told_maren`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 5번 「방해했네요. 마저 써요.」 ⇒ `isern_told_maren`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 5번 「방해했네요. 마저 써요.」 ⇒ `isern_told_maren`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」

### 잿개울 골짜기

- [recruit_bruna](../../04_Dialogue_Database/recruit_bruna.md): 1번 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 → 1번 「방금 소매 내렸죠. 거기도 있는 거예요?」 → 1번 「사제도 못 고치면, 누구한테 가야 해요?」 → 2번 「거긴 나중에요. 당신은 오늘 밤이 급해 보여요.」 → 2번 「장례 노래를 다시 불러 주면 누워 있지 않을까요?」 [종교(지능) DC 13 성공] → 1번 「(노래를 따라 부른다)」 [종교(지능) DC 13 성공] ⇒ `knows_dusk_handprint`, `heard_house_rumor`, `bruna_song_sung`, `bruna_recruited`
- [greyear_hollow](../../04_Dialogue_Database/greyear_hollow.md): 1번 「그루샥이 보냈어요. 먹을 걸 나누기로 했거든요.」 → 1번 「남쪽 농가로 가요. 우리가 길을 봐 줄게요.」 [설득(매력) DC 10 성공] ⇒ `goblins_resettled`
- [tower_captain](../../04_Dialogue_Database/tower_captain.md): 2번 「(옛 순찰 노래의 첫 줄을 흥얼거린다) 일곱째 순찰, 해 기…」 → 1번 「종이 울리면 문을 열어라.」 ⇒ `tower_stood_down`
- [bandit_toll](../../04_Dialogue_Database/bandit_toll.md): 6번 「창을 거꾸로 쥐었네. 수비대에서 며칠 있었어?」 → 1번 「고마워. 창은 이제 맞게 쥐었네.」 ⇒ `bandit_toll_passed`, `tl_spear_said`, `captain_was_guard`
- [recruit_tis](../../04_Dialogue_Database/recruit_tis.md): 1번 「점이나 봐 줘. 비싸면 안 믿을 거야.」 → 2번 「방금 그 목소리, 누구 거야?」 → 1번 「(다른 걸 묻는다)」 → 2번 「손금 보는 손 말고, 자루에 들어가 있는 손 얘기 좀 하자.」 → 1번 「우리랑 가. 싫으면 지금 여기서 크게 말할게.」 [위협(매력) DC 12 성공] ⇒ `tis_recruited`, `tis_coerced`
- [vartan_recruiter](../../04_Dialogue_Database/vartan_recruiter.md): 1번 「사람이 아니어도 된다고요?」 → 1번 「(다른 걸 묻는다)」 → 2번 「바르탄 영지는 어떤 곳이에요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「관심 없어요. 광산은 어두워서요.」 ⇒ `vartan_recruiter_met`
- [vartan_recruiter](../../04_Dialogue_Database/vartan_recruiter.md): 1번 「사람이 아니어도 된다고요?」 → 1번 「(다른 걸 묻는다)」 → 2번 「바르탄 영지는 어떤 곳이에요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「관심 없어요. 광산은 어두워서요.」 ⇒ `vartan_recruiter_met`

### 캠프

- [camp_tis_act1](../../04_Dialogue_Database/camp_tis_act1.md): 1번 「목소리 흉내, 언제부터 했어?」 → 1번 「(동전이 다시 구를 때까지 기다린다)」 → 4번 「협박한 거, 미안해.」 → 1번 「(다른 걸 묻는다)」 → 7번 「점쟁이님, 내일 날씨는요?」 → 1번 「(다른 걸 묻는다)」 → 8번 「그만 자자.」 ⇒ `tis_told_father`
- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 5번 「방해했네요. 마저 써요.」 ⇒ `isern_told_maren`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act1](../../04_Dialogue_Database/camp_bruna_act1.md): 5번 「올루네는 어떤 신이에요?」 → 1번 「그래서 신고 자는군요.」 → 6번 「사제 말고, 하고 싶은 거 있어요?」 → 1번 「쓴 걸로 한 잔 예약할게요.」 → 7번 「종은 왜 안 울려요?」 → 1번 「칠 날이 오겠죠.」 → 8번 「잘 자요.」 ⇒ `bruna_told_brewery`
- [camp_tis_act1](../../04_Dialogue_Database/camp_tis_act1.md): 1번 「목소리 흉내, 언제부터 했어?」 → 1번 「(동전이 다시 구를 때까지 기다린다)」 → 4번 「협박한 거, 미안해.」 → 1번 「(다른 걸 묻는다)」 → 7번 「점쟁이님, 내일 날씨는요?」 → 1번 「(다른 걸 묻는다)」 → 8번 「그만 자자.」 ⇒ `tis_told_father`
- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 5번 「방해했네요. 마저 써요.」 ⇒ `isern_told_maren`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act1](../../04_Dialogue_Database/camp_bruna_act1.md): 5번 「올루네는 어떤 신이에요?」 → 1번 「그래서 신고 자는군요.」 → 6번 「사제 말고, 하고 싶은 거 있어요?」 → 1번 「쓴 걸로 한 잔 예약할게요.」 → 7번 「종은 왜 안 울려요?」 → 1번 「칠 날이 오겠죠.」 → 8번 「잘 자요.」 ⇒ `bruna_told_brewery`
- [camp_tis_act1](../../04_Dialogue_Database/camp_tis_act1.md): 1번 「목소리 흉내, 언제부터 했어?」 → 1번 「(동전이 다시 구를 때까지 기다린다)」 → 4번 「협박한 거, 미안해.」 → 1번 「(다른 걸 묻는다)」 → 7번 「점쟁이님, 내일 날씨는요?」 → 1번 「(다른 걸 묻는다)」 → 8번 「그만 자자.」 ⇒ `tis_told_father`
- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 5번 「방해했네요. 마저 써요.」 ⇒ `isern_told_maren`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act1](../../04_Dialogue_Database/camp_bruna_act1.md): 5번 「올루네는 어떤 신이에요?」 → 1번 「그래서 신고 자는군요.」 → 6번 「사제 말고, 하고 싶은 거 있어요?」 → 1번 「쓴 걸로 한 잔 예약할게요.」 → 7번 「종은 왜 안 울려요?」 → 1번 「칠 날이 오겠죠.」 → 8번 「잘 자요.」 ⇒ `bruna_told_brewery`
- [camp_tis_act1](../../04_Dialogue_Database/camp_tis_act1.md): 1번 「목소리 흉내, 언제부터 했어?」 → 1번 「(동전이 다시 구를 때까지 기다린다)」 → 4번 「협박한 거, 미안해.」 → 1번 「(다른 걸 묻는다)」 → 7번 「점쟁이님, 내일 날씨는요?」 → 1번 「(다른 걸 묻는다)」 → 8번 「그만 자자.」 ⇒ `tis_told_father`
- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 5번 「방해했네요. 마저 써요.」 ⇒ `isern_told_maren`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act1](../../04_Dialogue_Database/camp_bruna_act1.md): 5번 「올루네는 어떤 신이에요?」 → 1번 「그래서 신고 자는군요.」 → 6번 「사제 말고, 하고 싶은 거 있어요?」 → 1번 「쓴 걸로 한 잔 예약할게요.」 → 7번 「종은 왜 안 울려요?」 → 1번 「칠 날이 오겠죠.」 → 8번 「잘 자요.」 ⇒ `bruna_told_brewery`

### 언덕길

- [kiln_couple](../../04_Dialogue_Database/kiln_couple.md): 1번 「손등을 보고도 주네요.」 → 1번 「…그럼 염치없이 한 잔만 더요.」 → 2번 「이 앞길은 어때요? 조심할 거라도 있어요?」 → 1번 「바위 위에 누가 있군요.」 → 1번 「우리한테 왜 알려 줘요? 그 애들도 손님인데.」 → 1번 「그 바위, 얼마나 단단해요?」 → 2번 「못 들은 걸로 할게요.」 ⇒ `ember_warned`, `kiln_message`
- [kiln_couple](../../04_Dialogue_Database/kiln_couple.md): 1번 「손등을 보고도 주네요.」 → 1번 「…그럼 염치없이 한 잔만 더요.」 → 2번 「이 앞길은 어때요? 조심할 거라도 있어요?」 → 1번 「바위 위에 누가 있군요.」 → 1번 「우리한테 왜 알려 줘요? 그 애들도 손님인데.」 → 1번 「그 바위, 얼마나 단단해요?」 → 2번 「못 들은 걸로 할게요.」 ⇒ `ember_warned`, `kiln_message`
- [ashcloak_ambush](../../04_Dialogue_Database/ashcloak_ambush.md): 1번 「메라가 안부 전하래요. 죽 남았다고.」 → 2번 「죽 나눠 먹을 사이인데, 왜 쏘려는 거예요?」 → 1번 「베스페론이 누군데요?」 → 1번 「이세른, 괜찮아요? 펜 떨어뜨렸어요.」 → 1번 「들었죠, 계속하래요. 그래서 우린 어떻게 되는데요?」 → 1번 「우릴 쏘면 이게 끝난다고, 정말 그렇게 믿어요?」 [설득(매력) DC 15 성공] ⇒ `knows_vesperon_name`, `isern_flinched`, `ashcloak_truce`
- [kiln_couple](../../04_Dialogue_Database/kiln_couple.md): 1번 「(먹는다)」 ⇒ `kiln_porridge`
- [kiln_couple](../../04_Dialogue_Database/kiln_couple.md): 1번 「손등을 보고도 주네요.」 → 1번 「…그럼 염치없이 한 잔만 더요.」 → 2번 「이 앞길은 어때요? 조심할 거라도 있어요?」 → 1번 「바위 위에 누가 있군요.」 → 1번 「우리한테 왜 알려 줘요? 그 애들도 손님인데.」 → 1번 「그 바위, 얼마나 단단해요?」 → 2번 「못 들은 걸로 할게요.」 ⇒ `ember_warned`, `kiln_message`
- [kiln_couple](../../04_Dialogue_Database/kiln_couple.md): 1번 「손등을 보고도 주네요.」 → 1번 「…그럼 염치없이 한 잔만 더요.」 → 2번 「이 앞길은 어때요? 조심할 거라도 있어요?」 → 1번 「바위 위에 누가 있군요.」 → 1번 「우리한테 왜 알려 줘요? 그 애들도 손님인데.」 → 1번 「그 바위, 얼마나 단단해요?」 → 2번 「못 들은 걸로 할게요.」 ⇒ `ember_warned`, `kiln_message`

### 캠프

- [camp_tis_act1](../../04_Dialogue_Database/camp_tis_act1.md): 1번 「목소리 흉내, 언제부터 했어?」 → 1번 「(동전이 다시 구를 때까지 기다린다)」 → 4번 「협박한 거, 미안해.」 → 1번 「(다른 걸 묻는다)」 → 7번 「점쟁이님, 내일 날씨는요?」 → 1번 「(다른 걸 묻는다)」 → 8번 「그만 자자.」 ⇒ `tis_told_father`
- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 1번 「불탄 마차에서 계산서가 나왔어요. 서명이 I. M.이던데요.」 → 3번 「그럼 다른 I. M.이겠네요. 넘어가요.」 → 1번 「…」 → 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 1번 「불탄 마차에서 계산서가 나왔어요. 서명이 I. M.이던데요.」 → 1번 「베스페론 이름이 나왔을 때 펜을 떨어뜨렸죠. 그리고 이 필체…」 ⇒ `isern_pressed`, `isern_spared_doubt`, `isern_told_maren`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 4번 「베스페론이라는 이름, 알아요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act1](../../04_Dialogue_Database/camp_bruna_act1.md): 5번 「올루네는 어떤 신이에요?」 → 1번 「그래서 신고 자는군요.」 → 6번 「사제 말고, 하고 싶은 거 있어요?」 → 1번 「쓴 걸로 한 잔 예약할게요.」 → 7번 「종은 왜 안 울려요?」 → 1번 「칠 날이 오겠죠.」 → 8번 「잘 자요.」 ⇒ `bruna_told_brewery`
- [camp_tis_act1](../../04_Dialogue_Database/camp_tis_act1.md): 1번 「목소리 흉내, 언제부터 했어?」 → 1번 「(동전이 다시 구를 때까지 기다린다)」 → 4번 「협박한 거, 미안해.」 → 1번 「(다른 걸 묻는다)」 → 7번 「점쟁이님, 내일 날씨는요?」 → 1번 「(다른 걸 묻는다)」 → 8번 「그만 자자.」 ⇒ `tis_told_father`
- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 1번 「불탄 마차에서 계산서가 나왔어요. 서명이 I. M.이던데요.」 → 3번 「그럼 다른 I. M.이겠네요. 넘어가요.」 → 1번 「…」 → 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 5번 「방해했네요. 마저 써요.」 ⇒ `isern_spared_doubt`, `isern_told_maren`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 4번 「베스페론이라는 이름, 알아요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act1](../../04_Dialogue_Database/camp_bruna_act1.md): 5번 「올루네는 어떤 신이에요?」 → 1번 「그래서 신고 자는군요.」 → 6번 「사제 말고, 하고 싶은 거 있어요?」 → 1번 「쓴 걸로 한 잔 예약할게요.」 → 7번 「종은 왜 안 울려요?」 → 1번 「칠 날이 오겠죠.」 → 8번 「잘 자요.」 ⇒ `bruna_told_brewery`
- [camp_tis_act1](../../04_Dialogue_Database/camp_tis_act1.md): 1번 「목소리 흉내, 언제부터 했어?」 → 1번 「(동전이 다시 구를 때까지 기다린다)」 → 4번 「협박한 거, 미안해.」 → 1번 「(다른 걸 묻는다)」 → 7번 「점쟁이님, 내일 날씨는요?」 → 1번 「(다른 걸 묻는다)」 → 8번 「그만 자자.」 ⇒ `tis_told_father`
- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 1번 「불탄 마차에서 계산서가 나왔어요. 서명이 I. M.이던데요.」 → 3번 「그럼 다른 I. M.이겠네요. 넘어가요.」 → 1번 「…」 → 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 5번 「방해했네요. 마저 써요.」 ⇒ `isern_spared_doubt`, `isern_told_maren`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 4번 「베스페론이라는 이름, 알아요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act1](../../04_Dialogue_Database/camp_bruna_act1.md): 5번 「올루네는 어떤 신이에요?」 → 1번 「그래서 신고 자는군요.」 → 6번 「사제 말고, 하고 싶은 거 있어요?」 → 1번 「쓴 걸로 한 잔 예약할게요.」 → 7번 「종은 왜 안 울려요?」 → 1번 「칠 날이 오겠죠.」 → 8번 「잘 자요.」 ⇒ `bruna_told_brewery`
- [camp_tis_act1](../../04_Dialogue_Database/camp_tis_act1.md): 1번 「목소리 흉내, 언제부터 했어?」 → 1번 「(동전이 다시 구를 때까지 기다린다)」 → 4번 「협박한 거, 미안해.」 → 1번 「(다른 걸 묻는다)」 → 7번 「점쟁이님, 내일 날씨는요?」 → 1번 「(다른 걸 묻는다)」 → 8번 「그만 자자.」 ⇒ `tis_told_father`
- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 1번 「불탄 마차에서 계산서가 나왔어요. 서명이 I. M.이던데요.」 → 3번 「그럼 다른 I. M.이겠네요. 넘어가요.」 → 1번 「…」 → 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 5번 「방해했네요. 마저 써요.」 ⇒ `isern_spared_doubt`, `isern_told_maren`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 4번 「베스페론이라는 이름, 알아요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act1](../../04_Dialogue_Database/camp_bruna_act1.md): 5번 「올루네는 어떤 신이에요?」 → 1번 「그래서 신고 자는군요.」 → 6번 「사제 말고, 하고 싶은 거 있어요?」 → 1번 「쓴 걸로 한 잔 예약할게요.」 → 7번 「종은 왜 안 울려요?」 → 1번 「칠 날이 오겠죠.」 → 8번 「잘 자요.」 ⇒ `bruna_told_brewery`

### 바르탄 영지

- [tithe_night](../../04_Dialogue_Database/tithe_night.md): 1번 「한 명만 골라서 물어봐도 돼요? 가고 싶으냐고.」 → 1번 「그 셈에 당신 이름은 안 들어 있네요.」 → 2번 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」 [위협(매력) DC 14 성공] ⇒ `act1_odric_blackmailed`
- [border_threshold](../../04_Dialogue_Database/border_threshold.md): 1번 「[토르방] (벽 앞에 멈춰 선 토르방 곁으로 간다)」 → 2번 「조금만 더 있다 가요.」
- [recruit_leonic](../../04_Dialogue_Database/recruit_leonic.md): 1번 「같은 거라니요? 이 손등 말이에요?」 → 1번 「(다른 걸 묻는다)」 → 2번 「그림자가 늦게 움직이네요. 당신 것만.」 → 1번 「(다른 걸 묻는다)」 → 3번 「이 캠프는 뭐예요? 영주님이 만든 거예요?」 → 1번 「(다른 걸 묻는다)」 → 4번 「같이 다닐래요? 손등 얘기할 사람도 필요하잖아요.」 ⇒ `leonic_pact_glimpsed`, `leonic_recruited`
- [tis_ida](../../04_Dialogue_Database/tis_ida.md): 1번 「[티스] (티스의 손이 굳는다)」 → 2번 「이다 씨. 그 목소리가 누구 건지, 이미 알고 계셨죠?」 ⇒ `tis_widow_told`
- [torvan_bors](../../04_Dialogue_Database/torvan_bors.md): 1번 「[토르방] (토르방이 앞으로 나선다)」 → 1번 「그날 명령, 누가 내렸어요?」 → 2번 「들었죠, 토르방. 이제 당신 차례예요.」 → 2번 「명령은 위에서 왔어요. 이 사람도 도구였을 뿐이에요.」 [설득(매력) DC 12 성공] ⇒ `knows_marok_order`, `torvan_captain_spared`
- [bruna_mio](../../04_Dialogue_Database/bruna_mio.md): 2번 「이마 좀 짚어 볼게요. 이불부터 걷고요.」 [의학(지혜) DC 14 성공]
- [house_outpost](../../04_Dialogue_Database/house_outpost.md): 1번 「이 낙인을 고칠 수 있다던데요.」 → 1번 「공짜는 아닐 거 아니에요.」 → 1번 「(다른 걸 묻는다)」 → 2번 「저녁의 집은 뭐 하는 곳이에요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「경계 안으로 사람을 데려간다면서요.」 → 1번 「(다른 걸 묻는다)」 → 4번 「그 말, 몇 번이나 해 봤어요?」 → 1번 「(다른 걸 묻는다)」 → 5번 「입구의 기사는 누구예요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「다음에요.」 ⇒ `house_cure_offered`, `heard_lord_sends`, `met_iren`
- [recruit_orso](../../04_Dialogue_Database/recruit_orso.md): 5번 「꺼내 줄게. 대신 같이 가자.」 ⇒ `orso_recruited`
- [border_threshold](../../04_Dialogue_Database/border_threshold.md): 1번 「[토르방] (벽 앞에 멈춰 선 토르방 곁으로 간다)」 → 2번 「조금만 더 있다 가요.」
- [house_outpost](../../04_Dialogue_Database/house_outpost.md): 1번 「이 낙인을 고칠 수 있다던데요.」 → 1번 「공짜는 아닐 거 아니에요.」 → 1번 「(다른 걸 묻는다)」 → 2번 「저녁의 집은 뭐 하는 곳이에요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「경계 안으로 사람을 데려간다면서요.」 → 1번 「(다른 걸 묻는다)」 → 4번 「그 말, 몇 번이나 해 봤어요?」 → 1번 「(다른 걸 묻는다)」 → 5번 「입구의 기사는 누구예요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「다음에요.」 ⇒ `house_cure_offered`, `heard_lord_sends`, `met_iren`
- [torvan_bors](../../04_Dialogue_Database/torvan_bors.md): 듣기만 한다
- [tis_ida](../../04_Dialogue_Database/tis_ida.md): 듣기만 한다
- [bruna_mio](../../04_Dialogue_Database/bruna_mio.md): 2번 「이마 좀 짚어 볼게요. 이불부터 걷고요.」 [의학(지혜) DC 14 성공]

### 캠프

- [camp_tis_act1](../../04_Dialogue_Database/camp_tis_act1.md): 1번 「목소리 흉내, 언제부터 했어?」 → 1번 「(동전이 다시 구를 때까지 기다린다)」 → 3번 「이다 씨한테 사실대로 말했잖아. 후련해?」 → 1번 「(다른 걸 묻는다)」 → 4번 「협박한 거, 미안해.」 → 1번 「(다른 걸 묻는다)」 → 7번 「점쟁이님, 내일 날씨는요?」 → 1번 「(다른 걸 묻는다)」 → 8번 「그만 자자.」 ⇒ `tis_told_father`
- [camp_orso_act1](../../04_Dialogue_Database/camp_orso_act1.md): 1번 「어디 출신이야?」 → 1번 「…」 → 2번 「굳은 사람 물건 파는 거, 아무렇지도 않아?」 → 1번 「…」 → 5번 「노래 하나 해 줘.」 → 1번 「…」 → 6번 「쉬어.」 ⇒ `orso_told_mother`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 4번 「베스페론이라는 이름, 알아요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act1](../../04_Dialogue_Database/camp_bruna_act1.md): 5번 「올루네는 어떤 신이에요?」 → 1번 「그래서 신고 자는군요.」 → 6번 「사제 말고, 하고 싶은 거 있어요?」 → 1번 「쓴 걸로 한 잔 예약할게요.」 → 7번 「종은 왜 안 울려요?」 → 1번 「칠 날이 오겠죠.」 → 8번 「잘 자요.」 ⇒ `bruna_told_brewery`
- [camp_leonic_act1](../../04_Dialogue_Database/camp_leonic_act1.md): 3번 「장부에 이런 줄이 있었어요. '레오닉에게는 말하지 말 것.'」 → 1번 「…」 → 4번 「모자 안 더워요?」 → 1번 「…」 → 5번 「쉬어요.」 ⇒ `leonic_pact_mentioned`
- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 1번 「불탄 마차에서 계산서가 나왔어요. 서명이 I. M.이던데요.」 → 3번 「그럼 다른 I. M.이겠네요. 넘어가요.」 → 1번 「…」 → 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 5번 「방해했네요. 마저 써요.」 ⇒ `isern_spared_doubt`, `isern_told_maren`
- [eve_of_border](../../04_Dialogue_Database/eve_of_border.md): 1번 「(사이라의 전령이 두고 간 편지를 편다)」 → 1번 「(눈을 감는다)」 ⇒ `act1_seven_truth`, `dream2_seen`
- [camp_tis_act1](../../04_Dialogue_Database/camp_tis_act1.md): 1번 「목소리 흉내, 언제부터 했어?」 → 1번 「(동전이 다시 구를 때까지 기다린다)」 → 3번 「이다 씨한테 사실대로 말했잖아. 후련해?」 → 1번 「(다른 걸 묻는다)」 → 4번 「협박한 거, 미안해.」 → 1번 「(다른 걸 묻는다)」 → 7번 「점쟁이님, 내일 날씨는요?」 → 1번 「(다른 걸 묻는다)」 → 8번 「그만 자자.」 ⇒ `tis_told_father`
- [camp_orso_act1](../../04_Dialogue_Database/camp_orso_act1.md): 1번 「어디 출신이야?」 → 1번 「…」 → 2번 「굳은 사람 물건 파는 거, 아무렇지도 않아?」 → 1번 「…」 → 5번 「노래 하나 해 줘.」 → 1번 「…」 → 6번 「쉬어.」 ⇒ `orso_told_mother`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 4번 「베스페론이라는 이름, 알아요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act1](../../04_Dialogue_Database/camp_bruna_act1.md): 5번 「올루네는 어떤 신이에요?」 → 1번 「그래서 신고 자는군요.」 → 6번 「사제 말고, 하고 싶은 거 있어요?」 → 1번 「쓴 걸로 한 잔 예약할게요.」 → 7번 「종은 왜 안 울려요?」 → 1번 「칠 날이 오겠죠.」 → 8번 「잘 자요.」 ⇒ `bruna_told_brewery`
- [camp_leonic_act1](../../04_Dialogue_Database/camp_leonic_act1.md): 3번 「장부에 이런 줄이 있었어요. '레오닉에게는 말하지 말 것.'」 → 1번 「…」 → 4번 「모자 안 더워요?」 → 1번 「…」 → 5번 「쉬어요.」 ⇒ `leonic_pact_mentioned`
- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 1번 「불탄 마차에서 계산서가 나왔어요. 서명이 I. M.이던데요.」 → 3번 「그럼 다른 I. M.이겠네요. 넘어가요.」 → 1번 「…」 → 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 5번 「방해했네요. 마저 써요.」 ⇒ `isern_spared_doubt`, `isern_told_maren`
- [camp_tis_act1](../../04_Dialogue_Database/camp_tis_act1.md): 1번 「목소리 흉내, 언제부터 했어?」 → 1번 「(동전이 다시 구를 때까지 기다린다)」 → 3번 「이다 씨한테 사실대로 말했잖아. 후련해?」 → 1번 「(다른 걸 묻는다)」 → 4번 「협박한 거, 미안해.」 → 1번 「(다른 걸 묻는다)」 → 7번 「점쟁이님, 내일 날씨는요?」 → 1번 「(다른 걸 묻는다)」 → 8번 「그만 자자.」 ⇒ `tis_told_father`
- [camp_orso_act1](../../04_Dialogue_Database/camp_orso_act1.md): 1번 「어디 출신이야?」 → 1번 「…」 → 2번 「굳은 사람 물건 파는 거, 아무렇지도 않아?」 → 1번 「…」 → 5번 「노래 하나 해 줘.」 → 1번 「…」 → 6번 「쉬어.」 ⇒ `orso_told_mother`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 4번 「베스페론이라는 이름, 알아요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act1](../../04_Dialogue_Database/camp_bruna_act1.md): 5번 「올루네는 어떤 신이에요?」 → 1번 「그래서 신고 자는군요.」 → 6번 「사제 말고, 하고 싶은 거 있어요?」 → 1번 「쓴 걸로 한 잔 예약할게요.」 → 7번 「종은 왜 안 울려요?」 → 1번 「칠 날이 오겠죠.」 → 8번 「잘 자요.」 ⇒ `bruna_told_brewery`
- [camp_leonic_act1](../../04_Dialogue_Database/camp_leonic_act1.md): 3번 「장부에 이런 줄이 있었어요. '레오닉에게는 말하지 말 것.'」 → 1번 「…」 → 4번 「모자 안 더워요?」 → 1번 「…」 → 5번 「쉬어요.」 ⇒ `leonic_pact_mentioned`
- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 1번 「불탄 마차에서 계산서가 나왔어요. 서명이 I. M.이던데요.」 → 3번 「그럼 다른 I. M.이겠네요. 넘어가요.」 → 1번 「…」 → 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 5번 「방해했네요. 마저 써요.」 ⇒ `isern_spared_doubt`, `isern_told_maren`
- [camp_tis_act1](../../04_Dialogue_Database/camp_tis_act1.md): 1번 「목소리 흉내, 언제부터 했어?」 → 1번 「(동전이 다시 구를 때까지 기다린다)」 → 3번 「이다 씨한테 사실대로 말했잖아. 후련해?」 → 1번 「(다른 걸 묻는다)」 → 4번 「협박한 거, 미안해.」 → 1번 「(다른 걸 묻는다)」 → 7번 「점쟁이님, 내일 날씨는요?」 → 1번 「(다른 걸 묻는다)」 → 8번 「그만 자자.」 ⇒ `tis_told_father`
- [camp_orso_act1](../../04_Dialogue_Database/camp_orso_act1.md): 1번 「어디 출신이야?」 → 1번 「…」 → 2번 「굳은 사람 물건 파는 거, 아무렇지도 않아?」 → 1번 「…」 → 5번 「노래 하나 해 줘.」 → 1번 「…」 → 6번 「쉬어.」 ⇒ `orso_told_mother`
- [camp_torvan_act1](../../04_Dialogue_Database/camp_torvan_act1.md): 4번 「베스페론이라는 이름, 알아요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「무슨 생각을 그렇게 해요? 칼 다 닳겠네.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act1](../../04_Dialogue_Database/camp_bruna_act1.md): 5번 「올루네는 어떤 신이에요?」 → 1번 「그래서 신고 자는군요.」 → 6번 「사제 말고, 하고 싶은 거 있어요?」 → 1번 「쓴 걸로 한 잔 예약할게요.」 → 7번 「종은 왜 안 울려요?」 → 1번 「칠 날이 오겠죠.」 → 8번 「잘 자요.」 ⇒ `bruna_told_brewery`
- [camp_leonic_act1](../../04_Dialogue_Database/camp_leonic_act1.md): 3번 「장부에 이런 줄이 있었어요. '레오닉에게는 말하지 말 것.'」 → 1번 「…」 → 4번 「모자 안 더워요?」 → 1번 「…」 → 5번 「쉬어요.」 ⇒ `leonic_pact_mentioned`
- [camp_isern_act1](../../04_Dialogue_Database/camp_isern_act1.md): 1번 「불탄 마차에서 계산서가 나왔어요. 서명이 I. M.이던데요.」 → 3번 「그럼 다른 I. M.이겠네요. 넘어가요.」 → 1번 「…」 → 2번 「누구한테 쓰는 편지예요?」 → 1번 「…」 → 4번 「엘프는 잠을 안 잔다던데, 밤새 뭐 해요?」 → 1번 「…」 → 5번 「방해했네요. 마저 써요.」 ⇒ `isern_spared_doubt`, `isern_told_maren`

### 바르탄 영지

- [border_threshold](../../04_Dialogue_Database/border_threshold.md): 1번 「[토르방] (벽 앞에 멈춰 선 토르방 곁으로 간다)」 → 1번 「같이 넘어가요. 돌아올 길이 없어도.」 ⇒ `act2_started`

### 호박 평원

- [marok_camp](../../04_Dialogue_Database/marok_camp.md): 10번 「천막 입구를 다 동쪽으로 냈네요. 잠깐 자다가도 보이게.」 → 1번 「…」 → 11번 「단장. 신고합니다.」 → 1번 「…」 → 2번 「닻이 뭐예요?」 → 1번 「일곱째 관문에도 닻이 있어요?」 → 1번 「(다른 걸 묻는다)」 → 4번 「(토르방이 앞으로 나선다)」 → 1번 「(다른 걸 묻는다)」 → 6번 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 → 1번 「(다른 걸 묻는다)」 → 9번 「나중에 올게요.」 ⇒ `knows_seven_anchors`, `marok_asked_cut`, `torvan_met_marok`, `has_dawn_shard`, `ashcloak_allied`, `tl_wind_said`, `tl_muster_said`
- [tis_rowena](../../04_Dialogue_Database/tis_rowena.md): 1번 「[티스] (티스가 앞으로 나선다)」 → 1번 「왜 떠나셨어요? 티스가 찾았어요.」 → 1번 「(티스를 본다)」 → 1번 「티스, 거짓말로라도 데리고 나가자. 아빠가 죽어 간다고 해.」 [기만(매력) DC 17 성공] ⇒ `met_rowena`, `tis_mother_tricked`
- [debt_collector](../../04_Dialogue_Database/debt_collector.md): 1번 「빚은 영주가 졌잖아요. 서명한 사람한테 가서 받아요.」 [설득(매력) DC 16 성공] ⇒ `debt_shifted_to_odric`
- [per_arrives](../../04_Dialogue_Database/per_arrives.md): 1번 「[티스] (티스가 달려간다)」 ⇒ `per_in_camp`
- [debt_collector](../../04_Dialogue_Database/debt_collector.md): 듣기만 한다
- [lamplighter_bells](../../04_Dialogue_Database/lamplighter_bells.md): 1번 「몇 번 울렸는데요, 저 종?」 → 1번 「(다른 걸 묻는다)」 → 2번 「닻이 저절로도 무너져요? 우리가 안 끊어도?」 → 1번 「(다른 걸 묻는다)」 → 3번 「우릴 기다렸다는 당신은 누구예요?」 → 1번 「(다른 걸 묻는다)」 → 5번 「내 손의 이 점, 뭔지 알아요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「등지기는 거래를 한다던데요. 값부터 들어 볼게요.」 → 5번 「준 눈은 어떻게 돌려받아요?」 → 1번 「서른부터 서른여섯. 외워 둘게요.」 → 6번 「값만 들었어요. 거래는 안 해요.」 → 7번 「할 말 다 했으면 비켜 줘요. 칼레단으로 갈 거니까.」 ⇒ `knows_seven_bells`, `knows_wick`
- [orso_toll](../../04_Dialogue_Database/orso_toll.md): 1번 「(오르소가 숨을 멈춘다)」 → 1번 「사실대로 말해, 오르소.」 ⇒ `orso_confessed`
- [orso_toll](../../04_Dialogue_Database/orso_toll.md): 듣기만 한다
- [tis_rowena](../../04_Dialogue_Database/tis_rowena.md): 듣기만 한다
- [debt_collector](../../04_Dialogue_Database/debt_collector.md): 듣기만 한다
- [marok_camp](../../04_Dialogue_Database/marok_camp.md): 2번 「닻이 뭐예요?」 → 1번 「일곱째 관문에도 닻이 있어요?」 → 1번 「(다른 걸 묻는다)」 → 4번 「(토르방이 앞으로 나선다)」 → 1번 「(다른 걸 묻는다)」 → 9번 「나중에 올게요.」 ⇒ `knows_seven_anchors`, `marok_asked_cut`, `torvan_met_marok`

### 캠프

- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [dream_garden_3](../../04_Dialogue_Database/dream_garden_3.md): 1번 「거기까지 걸어가면 뭐가 있는데요?」 → 1번 「다 말해 준다고는 안 하네요.」 → 2번 「들고 있던 꽃은 어쨌어요?」 → 1번 「(노인의 빈손에서 눈을 뗀다)」 → 4번 「(손등이 따끔거린다) 또 뭘 주려는 거예요?」 → 1번 「(손을 잡는다)」 ⇒ `dream3_seen`, `mark_spread_2`
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」

### 저녁의 집 본원

- [house_waiting](../../04_Dialogue_Database/house_waiting.md): 1번 「안에서 뭘 하는지 알아요?」 → 1번 「그것만 듣고요?」 → 2번 「둘은 어떤 사이예요?」 → 1번 「그럼 겨울은 아직 안 온 거네요. 둘 다.」 → 1번 「가을엔 할 일이 많죠.」 → 4번 「(지나간다)」 ⇒ `waiting_known`
- [house_waiting](../../04_Dialogue_Database/house_waiting.md): 1번 「안에서 뭘 하는지 알아요?」 → 1번 「그것만 듣고요?」 → 2번 「둘은 어떤 사이예요?」 → 1번 「그럼 겨울은 아직 안 온 거네요. 둘 다.」 → 1번 「가을엔 할 일이 많죠.」 → 4번 「(지나간다)」 ⇒ `waiting_known`
- [iren_shelter_guard](../../04_Dialogue_Database/iren_shelter_guard.md): 2번 「당신 손끝, 비쳐 보여요.」 → 1번 「등불은 저 뒤예요.」 → 1번 「당신이 데려온 사람들, 지금 닳고 있어요. 같이 보러 가요.」 [설득(매력) DC 18 성공] ⇒ `iren_withdrew`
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

- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」

### 호박 평원

- [orso_toll](../../04_Dialogue_Database/orso_toll.md): 듣기만 한다
- [tis_rowena](../../04_Dialogue_Database/tis_rowena.md): 듣기만 한다
- [debt_collector](../../04_Dialogue_Database/debt_collector.md): 듣기만 한다
- [marok_camp](../../04_Dialogue_Database/marok_camp.md): 2번 「닻이 뭐예요?」 → 1번 「일곱째 관문에도 닻이 있어요?」 → 1번 「(다른 걸 묻는다)」 → 4번 「(토르방이 앞으로 나선다)」 → 1번 「(다른 걸 묻는다)」 → 9번 「나중에 올게요.」 ⇒ `knows_seven_anchors`, `marok_asked_cut`, `torvan_met_marok`

### 캠프

- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 1번 「(이름의 책을 내민다) 읽어 줄 이름이 있어요.」 → 1번 「(그은 줄을 본다)」 → 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」

### 호박 평원

- [orso_toll](../../04_Dialogue_Database/orso_toll.md): 듣기만 한다

### 캠프

- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」

### 일곱째 관문

- [torvan_faces](../../04_Dialogue_Database/torvan_faces.md): 1번 「아는 사람들이군요. 그럼 어떻게 해요?」
- [torvan_rine](../../04_Dialogue_Database/torvan_rine.md): 2번 「새벽 조각이 있어요. 지금 깨울 수 있어요.」 → 1번 「(숨을 죽인다)」 → 1번 「리네, 이 아저씨가 네 아빠야.」 [설득(매력) DC 15 성공] ⇒ `torvan_daughter_woken`, `rine_knows_father`
- [seventh_anchor](../../04_Dialogue_Database/seventh_anchor.md): 1번 「마로크가 보냈어요. 당신을 끊어 달라고.」 → 1번 「(다른 걸 묻는다)」 → 2번 「아버지 말고 당신은요? 끝내고 싶어요?」 → 1번 「(다른 걸 묻는다)」 → 3번 「끊을게요. 전할 말 있어요?」 ⇒ `knows_cut_hastens`, `seventh_anchor_cut`
- [sky_sinks](../../04_Dialogue_Database/sky_sinks.md): 1번 「저 사람들은 왜 누워 있어요?」 → 1번 「우리가 닻을 끊었어요. 그래서 해가 내려갔고요.」
- [gate_villager](../../04_Dialogue_Database/gate_villager.md): 1번 「이제 어디로 갈 거예요?」
- [gate_villager](../../04_Dialogue_Database/gate_villager.md): 1번 「이제 어디로 갈 거예요?」
- [gate_villager](../../04_Dialogue_Database/gate_villager.md): 1번 「이제 어디로 갈 거예요?」
- [gate_villager](../../04_Dialogue_Database/gate_villager.md): 1번 「이제 어디로 갈 거예요?」

### 캠프

- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [rine_camp](../../04_Dialogue_Database/rine_camp.md): 1번 「아빠가 너 많이 기다렸어.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」

### 올루네 사원

- [olune_last](../../04_Dialogue_Database/olune_last.md): 2번 「왜 아직 못 떠나셨어요?」 → 1번 「사제들한테 대답한 그 목소리는요?」 → 4번 「이대로 해가 지면 어떻게 돼요?」 → 1번 「절반이나요.」 → 5번 「내가 손을 잡을게요. 이제 쉬세요.」 ⇒ `knows_vesperon_goal`, `knows_sunset_cost`, `olune_released`

### 캠프

- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [rine_camp](../../04_Dialogue_Database/rine_camp.md): 1번 「아빠가 너 많이 기다렸어.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」

### 호박 정원

- [garden_vesperon](../../04_Dialogue_Database/garden_vesperon.md): 1번 「왜 해를 멈췄어요?」 → 1번 「(말없이 다음 말을 기다린다)」 → 1번 「(끝까지 듣는다)」 → 1번 「기억은 해 둘게요. 약속은 아니에요.」 ⇒ `vesperon_met`, `knows_vesperon_goal`, `vesperon_heard_out`

### 캠프

- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 3번 「그 노인이 당신을 가장 좋은 학생이라고 불렀죠.」 → 1번 「…」 → 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [rine_camp](../../04_Dialogue_Database/rine_camp.md): 1번 「아빠가 너 많이 기다렸어.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 3번 「그 노인이 당신을 가장 좋은 학생이라고 불렀죠.」 → 1번 「…」 → 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 3번 「그 노인이 당신을 가장 좋은 학생이라고 불렀죠.」 → 1번 「…」 → 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 3번 「그 노인이 당신을 가장 좋은 학생이라고 불렀죠.」 → 1번 「…」 → 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 3번 「그 노인이 당신을 가장 좋은 학생이라고 불렀죠.」 → 1번 「…」 → 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 3번 「그 노인이 당신을 가장 좋은 학생이라고 불렀죠.」 → 1번 「…」 → 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 3번 「그 노인이 당신을 가장 좋은 학생이라고 불렀죠.」 → 1번 「…」 → 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act2](../../04_Dialogue_Database/camp_orso_act2.md): 1번 「엄마가 준 방울을 내줬네.」 → 1번 「…」 → 5번 「수도가 가까워지네.」 → 1번 「…」 → 6번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act2](../../04_Dialogue_Database/camp_bruna_act2.md): 5번 「헤다한테 편지는 썼어요?」 → 1번 「나가서 직접 줘요.」 → 6번 「잘 자요.」
- [camp_leonic_act2](../../04_Dialogue_Database/camp_leonic_act2.md): 5번 「예의 차리지 말고요. 지금 어때요?」 → 1번 「…」 → 6번 「쉬어요.」
- [camp_isern_act2](../../04_Dialogue_Database/camp_isern_act2.md): 3번 「그 노인이 당신을 가장 좋은 학생이라고 불렀죠.」 → 1번 「…」 → 5번 「명상할 때는 뭘 봐요?」 → 1번 「…」 → 6번 「쉬어요.」

### 호박 평원

- [calledan_threshold](../../04_Dialogue_Database/calledan_threshold.md): 1번 「넘는다. 저녁 들판에는 다시 못 온다.」 ⇒ `act3_started`

### 왕도 칼레단

- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [calledan_arrival](../../04_Dialogue_Database/calledan_arrival.md): 1번 「(거리 서쪽 그늘에서 움직인 것을 눈으로 좇는다)」
- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [calledan_inn_orel](../../04_Dialogue_Database/calledan_inn_orel.md): 8번 「문지방에 재를 뿌려 뒀네요. 누가 밤에 나가는지 보려고.」 → 1번 「내일 밤도 없을 거예요, 벌레는.」 → 5번 「농가 고블린들은 잘 있어요?」 → 1번 「잘 먹었다고 하면 돼요.」 → 1번 「물건 좀 볼게요.」 ⇒ `tl_ash_said`, `orel_watching`
- [orso_mother](../../04_Dialogue_Database/orso_mother.md): 1번 「(어머니의 다른 손에서 쪽지를 본다)」 → 2번 「노래를 불러 드려.」 ⇒ `orso_sang_for_mother`
- [lg_well](../../04_Dialogue_Database/lg_well.md): 1번 「(돌을 세 번 두드려 답한다)」
- [calledan_fence](../../04_Dialogue_Database/calledan_fence.md): 2번 「(티스 쪽을 눈짓한다) 둘이 아는 사이예요?」 → 1번 「티스는 뭐래요?」
- [calledan_factions](../../04_Dialogue_Database/calledan_factions.md): 8번 「어느 쪽 편도 안 들어요. 다들 비켜요.」 → 3번 「(칼자루에 손을 얹고, 막아서는 이들에게 똑바로 걸어간다)」 ⇒ `act3_alone`, `square_blocked`
- [fenel_last](../../04_Dialogue_Database/fenel_last.md): 2번 「찾던 줄, 찾았어요?」 → 3번 「그럼 그 빚은 받을 사람이 없네요. 떼였다고 쳐요.」 → 1번 「항목 이름은 당신이 정해요.」 → 3번 「그 장부, 왕한테 보여 줘야겠어요.」 → 1번 「맞아요. 전부 맞아요. 그게 문제예요.」 → 1번 「(표지 위의 손이 떨어지기를 기다린다)」 → 2번 「찾던 줄, 찾았어요?」 → 2번 「첫 줄 사람들, 깨어났어요. 장부엔 아직 안 적혔겠지만.」 ⇒ `fenel_named`, `fenel_mother_woke`, `fenel_ledger_given`, `fenel_closed`
- [gnomon_gate](../../04_Dialogue_Database/gnomon_gate.md): 4번 「문 여는 값이 있을 것 아니에요. 얼마예요?」 → 2번 「잠은 못 줘요. 위에서 쓸 거라서요.」 → 9번 「(꺼진 등에 적힌 번호를 읽는다. 서른에서 서른여섯까지)」 → 1번 「(서른부터. 순서를 기억해 둔다)」 → 6번 「카일렌 모르. 궁정 점등관. 해 질 녘마다 궁의 등을 켜던 …」 [설득(매력) DC 20 성공] ⇒ `gate_open`, `lamplighter_yielded`
- [gnomon_gate](../../04_Dialogue_Database/gnomon_gate.md): 듣기만 한다
- [calledan_odric](../../04_Dialogue_Database/calledan_odric.md): 2번 「그럼 이제 왕한테 줄 것도 없네요.」 → 1번 「(사슬에서 눈을 뗀다)」 → 3번 「그 열 명한테 물어는 봤어요? 셈에 들어가겠냐고?」 ⇒ `odric_met_3`
- [calledan_fence](../../04_Dialogue_Database/calledan_fence.md): 2번 「(티스 쪽을 눈짓한다) 둘이 아는 사이예요?」 → 1번 「티스는 뭐래요?」
- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [calledan_inn_orel](../../04_Dialogue_Database/calledan_inn_orel.md): 5번 「농가 고블린들은 잘 있어요?」 → 1번 「잘 먹었다고 하면 돼요.」 → 1번 「물건 좀 볼게요.」
- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [calledan_awakened](../../04_Dialogue_Database/calledan_awakened.md): 1번 「위험해요. 여관에 있어요.」
- [gnomon_gate](../../04_Dialogue_Database/gnomon_gate.md): 듣기만 한다
- [calledan_odric](../../04_Dialogue_Database/calledan_odric.md): 3번 「그 열 명한테 물어는 봤어요? 셈에 들어가겠냐고?」

### 캠프

- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act3](../../04_Dialogue_Database/camp_orso_act3.md): 1번 「엄마 앞에서 부른 거, 무슨 노래였어?」 → 1번 「…」 → 3번 「끝나면 뭐 할 거야?」 → 1번 「…」 → 4번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act3](../../04_Dialogue_Database/camp_bruna_act3.md): 1번 「(이름의 책을 내민다) 읽어 줄 이름이 있어요.」 → 1번 「빈칸으로 둬요.」 → 2번 「내일 끝나면 뭐 할 거예요?」 → 1번 「삽은 같이 들어요.」 → 3번 「무서워요?」 → 1번 「(종을 주워 준다)」 → 4번 「잘 자요.」
- [camp_leonic_act3](../../04_Dialogue_Database/camp_leonic_act3.md): 1번 「아버지가 저 안에 있다던데요.」 → 1번 「…」 → 2번 「그 모자, 어떻게 할 거예요?」 → 1번 「…」 → 3번 「쉬어요.」
- [camp_isern_act3](../../04_Dialogue_Database/camp_isern_act3.md): 1번 「마렌을 만나면 뭐라고 할 거예요?」 → 1번 「틀리면 고쳐 달라고 해요.」 → 2번 「분필은 왜 들고 있어요?」 → 1번 「못 지우면 옆에 이어 써요.」 → 3번 「쉬어요.」
- [rine_camp](../../04_Dialogue_Database/rine_camp.md): 1번 「아빠가 너 많이 기다렸어.」
- [dream_garden_4](../../04_Dialogue_Database/dream_garden_4.md): 1번 「이번엔 무슨 선물인데요?」 → 1번 「(손을 잡는다)」 ⇒ `dream4_seen`, `mark_spread_3`
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act3](../../04_Dialogue_Database/camp_orso_act3.md): 1번 「엄마 앞에서 부른 거, 무슨 노래였어?」 → 1번 「…」 → 3번 「끝나면 뭐 할 거야?」 → 1번 「…」 → 4번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act3](../../04_Dialogue_Database/camp_bruna_act3.md): 2번 「내일 끝나면 뭐 할 거예요?」 → 1번 「삽은 같이 들어요.」 → 3번 「무서워요?」 → 1번 「(종을 주워 준다)」 → 4번 「잘 자요.」
- [camp_leonic_act3](../../04_Dialogue_Database/camp_leonic_act3.md): 1번 「아버지가 저 안에 있다던데요.」 → 1번 「…」 → 2번 「그 모자, 어떻게 할 거예요?」 → 1번 「…」 → 3번 「쉬어요.」
- [camp_isern_act3](../../04_Dialogue_Database/camp_isern_act3.md): 1번 「마렌을 만나면 뭐라고 할 거예요?」 → 1번 「틀리면 고쳐 달라고 해요.」 → 2번 「분필은 왜 들고 있어요?」 → 1번 「못 지우면 옆에 이어 써요.」 → 3번 「쉬어요.」
- [rine_camp](../../04_Dialogue_Database/rine_camp.md): 1번 「아빠가 너 많이 기다렸어.」
- [camp_last_night](../../04_Dialogue_Database/camp_last_night.md): 1번 「(토르방 곁에 앉는다)」 → 1번 「내일 문이 닫히면, 이번엔 같이 잡아요.」 → 1번 「…」 → 2번 「(티스 곁에 앉는다)」 → 1번 「그 왕, 우리 둘이 속이자.」 → 1번 「…」 → 8번 「(오르소 곁에 앉는다)」 → 1번 「거래하자. 내가 치면 너도 치는 걸로.」 → 1번 「…」 → 9번 「(불을 끄고 눕는다)」 ⇒ `last_night_seen`, `night_torvan`, `vow_torvan`, `night_tis`, `vow_tis`, `night_orso`, `vow_orso`
- [tis_last_night](../../04_Dialogue_Database/tis_last_night.md): 4번 「(밖에서 서성이는 로웨나를 들여보낸다)」 ⇒ `tis_last_night_seen`, `tis_curtain_opened`, `tis_family_together`
- [camp_orso_act3](../../04_Dialogue_Database/camp_orso_act3.md): 1번 「엄마 앞에서 부른 거, 무슨 노래였어?」 → 1번 「…」 → 3번 「끝나면 뭐 할 거야?」 → 1번 「…」 → 4번 「쉬어.」
- [torvan_gate](../../04_Dialogue_Database/torvan_gate.md): 3번 「문 앞에는 다른 사람도 설 수 있어요. 아이 곁에는 당신뿐이…」 [설득(매력) DC 18 성공] ⇒ `torvan_stayed_with_rine`
- [camp_bruna_act3](../../04_Dialogue_Database/camp_bruna_act3.md): 2번 「내일 끝나면 뭐 할 거예요?」 → 1번 「삽은 같이 들어요.」 → 3번 「무서워요?」 → 1번 「(종을 주워 준다)」 → 4번 「잘 자요.」
- [camp_leonic_act3](../../04_Dialogue_Database/camp_leonic_act3.md): 1번 「아버지가 저 안에 있다던데요.」 → 1번 「…」 → 2번 「그 모자, 어떻게 할 거예요?」 → 1번 「…」 → 3번 「쉬어요.」
- [camp_isern_act3](../../04_Dialogue_Database/camp_isern_act3.md): 1번 「마렌을 만나면 뭐라고 할 거예요?」 → 1번 「틀리면 고쳐 달라고 해요.」 → 2번 「분필은 왜 들고 있어요?」 → 1번 「못 지우면 옆에 이어 써요.」 → 3번 「쉬어요.」
- [rine_camp](../../04_Dialogue_Database/rine_camp.md): 1번 「아빠가 너 많이 기다렸어.」
- [camp_tis_act2](../../04_Dialogue_Database/camp_tis_act2.md): 1번 「티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어.」 → 1번 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 [설득(매력) DC 13 성공] → 1번 「(동전을 주워 건넨다)」 → 2번 「아버지는 좀 어때?」 → 1번 「(다른 걸 묻는다)」 → 3번 「엄마가 계속 물어보지? 아빠 괜찮냐고.」 → 1번 「(더 묻지 않는다)」 → 5번 「내 말투 흉내 내지 마.」 → 1번 「(다른 걸 묻는다)」 → 6번 「잘 자.」 ⇒ `tis_own_voice`
- [camp_orso_act3](../../04_Dialogue_Database/camp_orso_act3.md): 1번 「엄마 앞에서 부른 거, 무슨 노래였어?」 → 1번 「…」 → 3번 「끝나면 뭐 할 거야?」 → 1번 「…」 → 4번 「쉬어.」
- [camp_torvan_act2](../../04_Dialogue_Database/camp_torvan_act2.md): 1번 「리네가 당신을 뭐라고 불러요?」 → 1번 「괜찮은 사람은 칼을 멈추지 않아요.」 [통찰(지혜) DC 12 성공] → 1번 「(더 묻지 않는다)」 → 3번 「마로크를 만나니 어땠어요?」 → 1번 「(다른 걸 묻는다)」 → 6번 「리네가 스튜를 두 그릇이나 먹던데요.」 → 1번 「(다른 걸 묻는다)」 → 7번 「쉬어요.」 ⇒ `torvan_accepts_rine`
- [camp_bruna_act3](../../04_Dialogue_Database/camp_bruna_act3.md): 2번 「내일 끝나면 뭐 할 거예요?」 → 1번 「삽은 같이 들어요.」 → 3번 「무서워요?」 → 1번 「(종을 주워 준다)」 → 4번 「잘 자요.」
- [camp_leonic_act3](../../04_Dialogue_Database/camp_leonic_act3.md): 1번 「아버지가 저 안에 있다던데요.」 → 1번 「…」 → 2번 「그 모자, 어떻게 할 거예요?」 → 1번 「…」 → 3번 「쉬어요.」
- [camp_isern_act3](../../04_Dialogue_Database/camp_isern_act3.md): 1번 「마렌을 만나면 뭐라고 할 거예요?」 → 1번 「틀리면 고쳐 달라고 해요.」 → 2번 「분필은 왜 들고 있어요?」 → 1번 「못 지우면 옆에 이어 써요.」 → 3번 「쉬어요.」

### 해시계탑

- [spare_anchor](../../04_Dialogue_Database/spare_anchor.md): 3번 「하나도 안 줘. 다들 뛰어!」 ⇒ `anchors_left`
- [isern_maren](../../04_Dialogue_Database/isern_maren.md): 3번 「이세른은 여기 없어요.」 ⇒ `maren_met`
- [isern_maren](../../04_Dialogue_Database/isern_maren.md): 3번 「이세른은 여기 없어요.」 ⇒ `maren_met`
- [gnomon_threshold](../../04_Dialogue_Database/gnomon_threshold.md): 1번 「올라간다. 여기서부터는 끝까지다.」 ⇒ `gnomon_climbed`
- [vesperon_last](../../04_Dialogue_Database/vesperon_last.md): 5번 「그 손 내려요. 심지는 내 손에 있어요. 해는 내가 잡을게요.」 ⇒ `act3_claimed_seat`
- [last_bell](../../04_Dialogue_Database/last_bell.md): 3번 「(해를 잡는다)」 → 1번 「(손가락을 편다. 끝을 남긴다)」 ⇒ `world_sun_set`, `act3_player_caught_sun`, `player_kept_endings`

## 결말

에필로그: player_night, greyears, seventh_post, fenel_mother, fenel_name, torvan_7, tis_4, isern_9, bruna_6, leonic_7, orso_3, iren_9, full

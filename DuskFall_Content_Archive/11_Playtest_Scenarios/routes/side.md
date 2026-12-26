# 경로 side: 여섯 지역을 말로

엔진 통주행 기록(`13_Raw_Data/sim/side.json`)을 그대로 옮겼다. 전투는 적을 바로 쓰러뜨리는 방식으로 넘겼으므로 난이도 시험은 아니다. 캠프에서 인사만 하고 끝난 대화는 뺐다.

| 맵 | 도착 레벨 | 파티 |
|---|---|---|
| [초소 지하 감방](../../02_World_and_Maps/tithe_cells.md) | 1 | fighter |
| [잿개울 골짜기](../../02_World_and_Maps/ashbrook_vale.md) | 2 | fighter |
| [종골](../../02_World_and_Maps/drowned_bells.md) | 3 | fighter, torvan, tis |
| [잿개울 골짜기](../../02_World_and_Maps/ashbrook_vale.md) | 3 | fighter, torvan, tis |
| [언덕길](../../02_World_and_Maps/ember_road.md) | 3 | fighter, torvan, tis |
| [한낮 수도원](../../02_World_and_Maps/noonhold.md) | 4 | fighter, torvan, tis |
| [언덕길](../../02_World_and_Maps/ember_road.md) | 4 | fighter, torvan, tis |
| [바르탄 영지](../../02_World_and_Maps/vartan_march.md) | 4 | fighter, torvan, tis |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 5 | fighter, torvan, tis, bruna |
| [하루장터](../../02_World_and_Maps/lent_market.md) | 6 | fighter, torvan, tis, bruna |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 6 | fighter, torvan, tis, bruna |
| [회색귀 옛 굴](../../02_World_and_Maps/greyear_warren.md) | 7 | fighter, torvan, tis, bruna |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 7 | fighter, torvan, tis, bruna |
| [별배 무덤](../../02_World_and_Maps/starwreck.md) | 7 | fighter, torvan, tis, bruna |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 7 | fighter, torvan, tis, bruna |
| [왕도 칼레단](../../02_World_and_Maps/calledan.md) | 8 | fighter, torvan, tis, bruna |
| [빛 없는 옥](../../02_World_and_Maps/lightless_gaol.md) | 8 | fighter, torvan, tis, bruna |
| [왕도 칼레단](../../02_World_and_Maps/calledan.md) | 8 | fighter, torvan, tis, bruna |
| [해시계탑](../../02_World_and_Maps/gnomon.md) | 9 | fighter, torvan, tis, bruna |

## 전투

1. 초소 지하 감방·cell_row(수금꾼 1)
2. 초소 지하 감방·수금꾼의 방(수금꾼 2)
3. 초소 지하 감방·기름 창고(수금꾼 2)
4. 종골·물에 묻은 마을(종 울리는 망자 1, 물에 묻힌 사람 4)
5. 종골·물 위의 종루(물에 묻힌 사람 3)
6. 언덕길·불탄 마차 행렬(늘어진 그림자 4)
7. 한낮 수도원·미끼 터(벼랑의 푸른 어미 1)
8. 한낮 수도원·마른 폭포 협곡(광신도 지도자 1, 재가 된 순례자 2)
9. 한낮 수도원·재 창고(재가 된 순례자 4)
10. 호박 평원·멈춘 축제 행렬(황혼 사냥개 3)
11. 하루장터·모래 투기장(개 부리는 이 오슬로 1)
12. 하루장터·vault_front(유리 사냥개 2, 저울 골렘 1)
13. 하루장터·모래 투기장(유리 사냥개 4, 저울 골렘 1)
14. 하루장터·모래 투기장(모래시계 조합 경비 2, 느린 칼 하단 1)
15. 호박 평원·field_wraiths_a(호박 망령 2, 종 울리는 망자 1)
16. 회색귀 옛 굴·버섯 숲(홀씨 피리꾼 1, 버섯 걸음이 2)
17. 회색귀 옛 굴·버섯밭 계단(홀씨 피리꾼 1, 버섯 걸음이 3)
18. 별배 무덤·wreck_field_east(별벌레 2, 별쇠 파수병 1)
19. 별배 무덤·파편밭(별벌레 3, 별쇠 파수병 1)
20. 빛 없는 옥·첫째 옥(등불 간수 3, 사슬잡이 간수 1)
21. 빛 없는 옥·큰 배수로(등불 간수 3, 사슬잡이 간수 1, 간수장 바스크 1)
22. 빛 없는 옥·물 감옥(물 밑의 죄수 4)
23. 해시계탑·hall(호박 망령 4)
24. 해시계탑·gallery(궁정 마법사 3, 왕의 시종 골렘 1)

## 대화와 고를 말


### 잿개울 골짜기

- [goblin_toll](../../04_Dialogue_Database/goblin_toll.md): 3번 「너희, 며칠 굶었지?」 → 2번 「내 식량 나눠 줄게. 지금, 여기서.」 ⇒ `knows_wagon_chest`, `goblin_toll_passed`, `goblins_fed_watch`
- [recruit_torvan](../../04_Dialogue_Database/recruit_torvan.md): 2번 「(그의 이야기를 더 듣는다)」 → 8번 「그 칼, 두고 가. 어차피 못 쓸 텐데.」 [위협(매력) DC 14 성공] ⇒ `torvan_met`
- [recruit_isern](../../04_Dialogue_Database/recruit_isern.md): 12번 「그림자째로 비켜 드릴게요.」 ⇒ `isern_met`
- [bandit_toll](../../04_Dialogue_Database/bandit_toll.md): 2번 「탑의 두목이 우리를 불렀어. 늦으면 네 탓이라고 전할게.」 [기만(매력) DC 12 성공] ⇒ `bandit_toll_passed`, `tower_bluff`
- [recruit_tis](../../04_Dialogue_Database/recruit_tis.md): 3번 「네 장갑 밑에도 있네. 이 표식.」 ⇒ `tis_met`, `tis_owes`, `tis_shared_mark`
- [recruit_bruna](../../04_Dialogue_Database/recruit_bruna.md): 8번 「산 사람은 이만 비켜 드릴게요.」 ⇒ `bruna_met`
- [recruit_isern](../../04_Dialogue_Database/recruit_isern.md): 12번 「그림자째로 비켜 드릴게요.」
- [recruit_bruna](../../04_Dialogue_Database/recruit_bruna.md): 8번 「산 사람은 이만 비켜 드릴게요.」 ⇒ `bruna_met`
- [torvan_graves](../../04_Dialogue_Database/torvan_graves.md): 9번 「일어나. 죽은 놈들은 어디 안 가. 네 칼이 필요해.」 [위협(매력) DC 14 성공] ⇒ `torvan_recruited`, `torvan_coerced`
- [tis_road](../../04_Dialogue_Database/tis_road.md): 4번 「빚 갚으러 온 거야?」 → 1번 「통행소에서 네 이름, 한 번도 안 불었어.」 → 1번 「가자.」 ⇒ `tis_road_met`, `tis_recruited`

### 캠프

- [dream_garden_1](../../04_Dialogue_Database/dream_garden_1.md): 3번 「내 손에 이거, 당신이 한 거예요?」 → 1번 「(손을 잡는다) 어떻게 쓰는 건지 알려 주세요.」 ⇒ `mark_spread_1`, `dream1_seen`

### 종골

- [db_arrive](../../04_Dialogue_Database/db_arrive.md): 1번 「(귀를 기울인다)」
- [db_folk](../../04_Dialogue_Database/db_folk.md): 1번 「쉰둘이 누구예요?」
- [db_renna](../../04_Dialogue_Database/db_renna.md): 2번 「이야기요. 그날 밤 얘기.」 → 1번 「왜 여태 말 안 했어요?」 → 1번 「아무한테나 옮기진 않을게요.」
- [db_folk](../../04_Dialogue_Database/db_folk.md): 1번 「쉰둘이 누구예요?」
- [db_oda](../../04_Dialogue_Database/db_oda.md): 1번 「그럼 종부터 멈춰야겠네요.」 → 1번 「손잡이부터 찾아올게요.」 ⇒ `db_met_oda`
- [db_pim](../../04_Dialogue_Database/db_pim.md): 1번 「누가 친다고 생각해?」 → 1번 「아직도 하고 있다고… 그럴 수도 있겠다.」 → 2번 「아래로 내려가는 길이 있니?」 → 1번 「부두에서 공방으로 가는 밧줄도 네 솜씨구나.」 → 3번 「인양꾼들은 어떤 사람들이야?」 → 1번 「고마워. 그물 밑이라 이거지.」 → 4번 「또 올게.」
- [db_diver](../../04_Dialogue_Database/db_diver.md): 듣기만 한다
- [db_lasko](../../04_Dialogue_Database/db_lasko.md): 1번 「그 '때'가 언제인데?」 → 2번 「도둑 아니었어. 여기, 읽어 봐.」
- [db_diver](../../04_Dialogue_Database/db_diver.md): 듣기만 한다
- [db_diver](../../04_Dialogue_Database/db_diver.md): 듣기만 한다
- [db_diver](../../04_Dialogue_Database/db_diver.md): 듣기만 한다
- [db_hagen](../../04_Dialogue_Database/db_hagen.md): 5번 「(함께 추를 붙든다)」 → 1번 「오다가 닫았어요. 위에 있던 백서른 명을 살리려고.」 [설득(매력) DC 12 성공]
- [db_pim_bell](../../04_Dialogue_Database/db_pim_bell.md): 1번 「바로 세워서 한 번 울리자. 쉰둘을 위해서.」
- [db_pim_after](../../04_Dialogue_Database/db_pim_after.md): 1번 「혼자 괜찮겠어?」
- [db_pim_after](../../04_Dialogue_Database/db_pim_after.md): 1번 「혼자 괜찮겠어?」
- [db_oda](../../04_Dialogue_Database/db_oda.md): 1번 「조용해졌으니 물을게요. 이 글씨, 아시죠?」 → 2번 「당신이 정할 일이 아니에요. 내가 말할게요. 오늘, 다 모아…」
- [db_folk](../../04_Dialogue_Database/db_folk.md): 듣기만 한다
- [db_renna](../../04_Dialogue_Database/db_renna.md): 2번 「(문패를 건넨다) 이거, 주인이 있을 것 같아서요.」
- [db_folk](../../04_Dialogue_Database/db_folk.md): 듣기만 한다
- [db_diver](../../04_Dialogue_Database/db_diver.md): 듣기만 한다
- [db_diver](../../04_Dialogue_Database/db_diver.md): 듣기만 한다
- [db_lasko](../../04_Dialogue_Database/db_lasko.md): 듣기만 한다
- [db_diver](../../04_Dialogue_Database/db_diver.md): 듣기만 한다
- [db_diver](../../04_Dialogue_Database/db_diver.md): 듣기만 한다
- [db_renna](../../04_Dialogue_Database/db_renna.md): 1번 「오늘은 다 말랐어요?」
- [db_folk](../../04_Dialogue_Database/db_folk.md): 듣기만 한다
- [db_pim_after](../../04_Dialogue_Database/db_pim_after.md): 1번 「혼자 괜찮겠어?」

### 잿개울 골짜기

- [recruit_isern](../../04_Dialogue_Database/recruit_isern.md): 12번 「그림자째로 비켜 드릴게요.」
- [recruit_bruna](../../04_Dialogue_Database/recruit_bruna.md): 8번 「산 사람은 이만 비켜 드릴게요.」 ⇒ `bruna_met`
- [recruit_isern](../../04_Dialogue_Database/recruit_isern.md): 12번 「그림자째로 비켜 드릴게요.」
- [recruit_bruna](../../04_Dialogue_Database/recruit_bruna.md): 8번 「산 사람은 이만 비켜 드릴게요.」 ⇒ `bruna_met`

### 언덕길

- [ashcloak_ambush](../../04_Dialogue_Database/ashcloak_ambush.md): 2번 「왜 우릴 죽이려는 거예요? 우린 이게 뭔지도 몰라요.」 → 2번 「그래서 우릴 어쩔 건데요?」 → 1번 「우릴 쏘면 이게 끝난다고, 정말 그렇게 믿어요?」 [설득(매력) DC 15 성공] ⇒ `sayra_met`, `knows_vesperon_name`, `ashcloak_truce`
- [recruit_isern_wagon](../../04_Dialogue_Database/recruit_isern_wagon.md): 3번 「(자리를 뜬다)」 ⇒ `isern_at_wagon`

### 한낮 수도원

- [nh_nona](../../04_Dialogue_Database/nh_nona.md): 2번 「저 위 수도원, 어떤 곳이에요?」 → 1번 「예전 원장님은 지금 어디 계세요?」 → 1번 「…아픈 게 아니네요.」 → 3번 「계단 말고 다른 길은 없어요?」 → 1번 「와이번이 대답을 해 주면 좋겠네요.」 → 1번 「다른 물건도 볼게요.」
- [nh_gav](../../04_Dialogue_Database/nh_gav.md): 1번 「(손등을 보인다)」 → 1번 「그래서, 다 나았어요?」
- [nh_hesta](../../04_Dialogue_Database/nh_hesta.md): 1번 「내려온 사람은 있어요?」 → 1번 「안 되죠. 가서 볼게요.」 ⇒ `nh_hesta_met`
- [nh_gert](../../04_Dialogue_Database/nh_gert.md): 1번 「원래는 어땠는데요?」 → 2번 「그래도 막아야죠. 어떻게 잡아요?」 → 1번 「염소 좀 빌릴게요.」 ⇒ `nh_gert_met`
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 3번 「올라간 순례자들은 어디로 가요?」
- [nh_gav](../../04_Dialogue_Database/nh_gav.md): 듣기만 한다
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 3번 「올라간 순례자들은 어디로 가요?」
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 3번 「올라간 순례자들은 어디로 가요?」
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 3번 「올라간 순례자들은 어디로 가요?」
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 3번 「올라간 순례자들은 어디로 가요?」
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 3번 「올라간 순례자들은 어디로 가요?」
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 3번 「올라간 순례자들은 어디로 가요?」
- [nh_harun](../../04_Dialogue_Database/nh_harun.md): 1번 「스물두 번 다 그렇게 말했어요?」 → 1번 「그만둬도 돼요. 지금 끈만 놓으면 돼요.」 [설득(매력) DC 14 성공]
- [nh_yol](../../04_Dialogue_Database/nh_yol.md): 1번 「헤스타가 샌들을 깁고 있어요. 두 켤레요.」
- [nh_yuni](../../04_Dialogue_Database/nh_yuni.md): 1번 「네가 놓은 거구나.」 → 1번 「정오의 방에서 무슨 일이 있는 거야?」 → 1번 「나가자. 문은 열려 있어.」
- [nh_yol](../../04_Dialogue_Database/nh_yol.md): 듣기만 한다
- [nh_yuni](../../04_Dialogue_Database/nh_yuni.md): 듣기만 한다
- [nh_edwin](../../04_Dialogue_Database/nh_edwin.md): 1번 「왜 여기 갇히셨어요?」 → 1번 「하룬 원장은 왜 그렇게까지 해요?」 → 1번 「같이 나가요. 저녁 드셔야죠.」
- [nh_edwin_noon](../../04_Dialogue_Database/nh_edwin_noon.md): 1번 「(담요를 같이 덮는다. 수도원은 에드빈에게 맡긴다)」
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 듣기만 한다
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 듣기만 한다
- [nh_edwin_after](../../04_Dialogue_Database/nh_edwin_after.md): 듣기만 한다
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 듣기만 한다
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 듣기만 한다
- [nh_hesta](../../04_Dialogue_Database/nh_hesta.md): 듣기만 한다
- [nh_yol](../../04_Dialogue_Database/nh_yol.md): 듣기만 한다
- [nh_gert](../../04_Dialogue_Database/nh_gert.md): 듣기만 한다
- [nh_yuni](../../04_Dialogue_Database/nh_yuni.md): 듣기만 한다
- [nh_nona](../../04_Dialogue_Database/nh_nona.md): 1번 「빵 말고 다른 것도 볼게요.」
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 듣기만 한다
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 듣기만 한다
- [nh_edwin_after](../../04_Dialogue_Database/nh_edwin_after.md): 듣기만 한다
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 듣기만 한다
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 듣기만 한다
- [nh_monk](../../04_Dialogue_Database/nh_monk.md): 듣기만 한다
- [nh_hesta](../../04_Dialogue_Database/nh_hesta.md): 듣기만 한다
- [nh_yol](../../04_Dialogue_Database/nh_yol.md): 듣기만 한다
- [nh_gert](../../04_Dialogue_Database/nh_gert.md): 듣기만 한다

### 언덕길

- [recruit_isern_wagon](../../04_Dialogue_Database/recruit_isern_wagon.md): 3번 「(자리를 뜬다)」 ⇒ `isern_at_wagon`

### 바르탄 영지

- [recruit_leonic](../../04_Dialogue_Database/recruit_leonic.md): 7번 「인사는 다음에 제대로 할게요.」 ⇒ `leonic_met`
- [recruit_bruna_camp](../../04_Dialogue_Database/recruit_bruna_camp.md): 3번 「발 쪽을 들게요. 어디로 모셔요?」 → 1번 「(끊기는 자리를 이어 부른다)」 → 1번 「같이 가요. 삽은 제가 들게요.」 ⇒ `bruna_met`, `bruna_at_march`, `bruna_camp_funeral`, `bruna_recruited`
- [tithe_night](../../04_Dialogue_Database/tithe_night.md): 1번 「한 명만 골라서 물어봐도 돼요? 가고 싶으냐고.」 → 1번 「그 셈에 당신 이름은 안 들어 있네요.」 → 1번 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」 [설득(매력) DC 18 성공] ⇒ `act1_refugees_saved`

### 캠프

- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 2번 「그 장갑, 벗어 봐.」 → 1번 「같이 가자.」 → 1번 「안 번지면?」 ⇒ `sayra_met`, `sayra_asked`, `wait_sayra`
- [eve_of_border](../../04_Dialogue_Database/eve_of_border.md): 4번 「(그냥 눈을 감는다)」 ⇒ `act1_seven_truth`, `dream2_seen`
- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 1번 「이제 같이 갈래?」 ⇒ `sayra_recruited`

### 바르탄 영지

- [border_threshold](../../04_Dialogue_Database/border_threshold.md): 2번 「넘는다. 남은 일은 여기 두고 간다.」 ⇒ `act2_started`

### 호박 평원

- [lamplighter_bells](../../04_Dialogue_Database/lamplighter_bells.md): 7번 「할 말 다 했으면 비켜 줘요. 칼레단으로 갈 거니까.」 ⇒ `knows_seven_bells`, `knows_wick`

### 하루장터

- [lm_guard](../../04_Dialogue_Database/lm_guard.md): 듣기만 한다
- [lm_arrive](../../04_Dialogue_Database/lm_arrive.md): 1번 「(등 밑의 사람들을 본다)」
- [lm_pim](../../04_Dialogue_Database/lm_pim.md): 1번 「뭔데?」
- [lm_stall](../../04_Dialogue_Database/lm_stall.md): 듣기만 한다
- [lm_folk_0](../../04_Dialogue_Database/lm_folk_0.md): 듣기만 한다
- [lm_folk_2](../../04_Dialogue_Database/lm_folk_2.md): 듣기만 한다
- [lm_bern](../../04_Dialogue_Database/lm_bern.md): 1번 「(손톱을 보인다) 이런 걸 옮기시죠.」 → 1번 「장마당에서 직접 말해 줘요.」 [설득(매력) DC 13 성공] ⇒ `lm_bern_told`, `lm_sift_known`
- [lm_knife](../../04_Dialogue_Database/lm_knife.md): 듣기만 한다
- [lm_trick](../../04_Dialogue_Database/lm_trick.md): 1번 「큰 거라면, 얼마나요?」 → 2번 「처음 깎았다니, 뭘 깎아요?」 → 1번 「…금고 일, 할게요.」
- [lm_knife](../../04_Dialogue_Database/lm_knife.md): 듣기만 한다
- [lm_berge](../../04_Dialogue_Database/lm_berge.md): 2번 「잠깐, 규칙부터 더 들을게요.」 → 1번 「첫 판부터 해 보죠.」 ⇒ `lm_pit_one`
- [lm_rally_talk](../../04_Dialogue_Database/lm_rally_talk.md): 1번 「(베른이 앞으로 나온다)」 → 1번 「(살로메를 본다)」 → 1번 「계약서를 읽을게요. '그 하루가 저물 때' 갚는다. 저문 날…」 ⇒ `lm_crowd_won`
- [lm_after](../../04_Dialogue_Database/lm_after.md): 듣기만 한다
- [lm_riser](../../04_Dialogue_Database/lm_riser.md): 듣기만 한다
- [lm_riser](../../04_Dialogue_Database/lm_riser.md): 듣기만 한다
- [lm_riser](../../04_Dialogue_Database/lm_riser.md): 듣기만 한다
- [lm_stall_folk](../../04_Dialogue_Database/lm_stall_folk.md): 듣기만 한다
- [lm_folk_1](../../04_Dialogue_Database/lm_folk_1.md): 듣기만 한다
- [lm_dariya](../../04_Dialogue_Database/lm_dariya.md): 1번 「하나면 갚을 만하네요.」 ⇒ `lm_dariya_free`, `lm_dariya_voided`
- [lm_yus](../../04_Dialogue_Database/lm_yus.md): 1번 「느린 동안에는 뭐가 보였어요?」
- [lm_folk_3](../../04_Dialogue_Database/lm_folk_3.md): 듣기만 한다
- [lm_orven](../../04_Dialogue_Database/lm_orven.md): 1번 「요즘 어때요?」
- [lm_ring_talk](../../04_Dialogue_Database/lm_ring_talk.md): 듣기만 한다
- [lm_bern](../../04_Dialogue_Database/lm_bern.md): 듣기만 한다
- [lm_knife](../../04_Dialogue_Database/lm_knife.md): 듣기만 한다
- [lm_trick](../../04_Dialogue_Database/lm_trick.md): 2번 「(반지를 건넨다)」
- [lm_folk_2](../../04_Dialogue_Database/lm_folk_2.md): 듣기만 한다
- [lm_riser](../../04_Dialogue_Database/lm_riser.md): 듣기만 한다
- [lm_riser](../../04_Dialogue_Database/lm_riser.md): 듣기만 한다
- [lm_stall_folk](../../04_Dialogue_Database/lm_stall_folk.md): 듣기만 한다
- [lm_folk_0](../../04_Dialogue_Database/lm_folk_0.md): 듣기만 한다
- [lm_riser](../../04_Dialogue_Database/lm_riser.md): 듣기만 한다
- [lm_berge](../../04_Dialogue_Database/lm_berge.md): 듣기만 한다
- [lm_folk_1](../../04_Dialogue_Database/lm_folk_1.md): 듣기만 한다
- [lm_yus](../../04_Dialogue_Database/lm_yus.md): 1번 「느린 동안에는 뭐가 보였어요?」
- [lm_dariya](../../04_Dialogue_Database/lm_dariya.md): 듣기만 한다
- [lm_folk_3](../../04_Dialogue_Database/lm_folk_3.md): 듣기만 한다
- [lm_pim](../../04_Dialogue_Database/lm_pim.md): 듣기만 한다
- [lm_orven](../../04_Dialogue_Database/lm_orven.md): 1번 「요즘 어때요?」
- [lm_bern](../../04_Dialogue_Database/lm_bern.md): 듣기만 한다
- [lm_folk_2](../../04_Dialogue_Database/lm_folk_2.md): 듣기만 한다
- [lm_riser](../../04_Dialogue_Database/lm_riser.md): 듣기만 한다
- [lm_riser](../../04_Dialogue_Database/lm_riser.md): 듣기만 한다
- [lm_stall_folk](../../04_Dialogue_Database/lm_stall_folk.md): 듣기만 한다
- [lm_folk_0](../../04_Dialogue_Database/lm_folk_0.md): 듣기만 한다
- [lm_riser](../../04_Dialogue_Database/lm_riser.md): 듣기만 한다
- [lm_berge](../../04_Dialogue_Database/lm_berge.md): 듣기만 한다
- [lm_folk_1](../../04_Dialogue_Database/lm_folk_1.md): 듣기만 한다
- [lm_yus](../../04_Dialogue_Database/lm_yus.md): 1번 「느린 동안에는 뭐가 보였어요?」
- [lm_dariya](../../04_Dialogue_Database/lm_dariya.md): 듣기만 한다
- [lm_folk_3](../../04_Dialogue_Database/lm_folk_3.md): 듣기만 한다
- [lm_pim](../../04_Dialogue_Database/lm_pim.md): 듣기만 한다
- [lm_orven](../../04_Dialogue_Database/lm_orven.md): 1번 「요즘 어때요?」

### 회색귀 옛 굴

- [gw_pib](../../04_Dialogue_Database/gw_pib.md): 1번 「엄마가 누구니?」 → 1번 「꿈이 다 없어지면 어떻게 되니?」
- [gw_mother](../../04_Dialogue_Database/gw_mother.md): 1번 「애들은 왜 붙들고 있어?」 → 1번 「꿈이 셋밖에 안 남았다던데. '조금' 먹었다고?」 → 2번 「내 꿈을 하나 줄게. 저 셋은 남겨 둬.」
- [gw_pib](../../04_Dialogue_Database/gw_pib.md): 1번 「엄마가 누구니?」 → 1번 「꿈이 다 없어지면 어떻게 되니?」

### 별배 무덤

- [sw_madi](../../04_Dialogue_Database/sw_madi.md): 2번 「저 밑에 뭐가 있어요?」 → 1번 「(한 걸음 다가선다) 다른 것도 물어볼게요.」
- [sw_yug](../../04_Dialogue_Database/sw_yug.md): 1번 「저 소리로 시간을 재세요?」 → 1번 「그럼 저걸 멈추면 곤란하시겠네요.」 → 1번 「해 볼게요.」 → 2번 「배 얘기를 더 해 주세요.」 → 1번 「살아남은 사람은요?」
- [sw_warden](../../04_Dialogue_Database/sw_warden.md): 1번 「하늘이 부르면, 우리가 간다.」
- [sw_ain](../../04_Dialogue_Database/sw_ain.md): 1번 「돌렸어요. 마을은 무사해요.」 → 1번 「떨어졌어요. 이번에는 끝까지요.」 → 1번 「멈췄어요. 열다섯 해째.」 → 1번 「줄을 던져 주세요. 끝은 우리가 낼게요.」
- [sw_ain](../../04_Dialogue_Database/sw_ain.md): 듣기만 한다
- [sw_yug](../../04_Dialogue_Database/sw_yug.md): 1번 「이제 시간은 어떻게 재요?」
- [sw_madi](../../04_Dialogue_Database/sw_madi.md): 2번 「저 밑에 뭐가 있어요?」 → 1번 「(한 걸음 다가선다) 다른 것도 물어볼게요.」 → 3번 「별심장이라는 거, 들어 봤어요?」 → 2번 「그 조각 하나에 사람 목숨이 들 텐데요.」
- [sw_yug](../../04_Dialogue_Database/sw_yug.md): 듣기만 한다
- [sw_madi](../../04_Dialogue_Database/sw_madi.md): 2번 「저 밑에 뭐가 있어요?」 → 1번 「(한 걸음 다가선다) 다른 것도 물어볼게요.」 → 3번 「별심장이라는 거, 들어 봤어요?」 → 2번 「그 조각 하나에 사람 목숨이 들 텐데요.」

### 호박 평원

- [calledan_threshold](../../04_Dialogue_Database/calledan_threshold.md): 1번 「넘는다. 저녁 들판에는 다시 못 온다.」 ⇒ `act3_started`

### 왕도 칼레단

- [calledan_arrival](../../04_Dialogue_Database/calledan_arrival.md): 1번 「(거리 서쪽 그늘에서 움직인 것을 눈으로 좇는다)」
- [calledan_factions](../../04_Dialogue_Database/calledan_factions.md): 8번 「어느 쪽 편도 안 들어요. 다들 비켜요.」 → 1번 「(세 무리가 서로 노려보는 틈으로 빠져나간다)」 [은신(민첩) DC 15 성공] ⇒ `act3_alone`, `square_passed`
- [gnomon_gate](../../04_Dialogue_Database/gnomon_gate.md): 6번 「카일렌 모르. 궁정 점등관. 해 질 녘마다 궁의 등을 켜던 …」 [설득(매력) DC 20 성공] ⇒ `gate_open`, `lamplighter_yielded`

### 캠프

- [camp_sayra_act3](../../04_Dialogue_Database/camp_sayra_act3.md): 1번 「읽어 봐.」 → 1번 「명령이잖아. 지켜도 돼.」 ⇒ `sayra_took_oath`
- [dream_garden_4](../../04_Dialogue_Database/dream_garden_4.md): 1번 「이번엔 무슨 선물인데요?」 → 1번 「(손을 잡는다)」 ⇒ `dream4_seen`, `mark_spread_3`

### 왕도 칼레단

- [lg_well](../../04_Dialogue_Database/lg_well.md): 1번 「(돌을 세 번 두드려 답한다)」

### 빛 없는 옥

- [lg_turnkey](../../04_Dialogue_Database/lg_turnkey.md): 3번 「누구 명으로 여기를 지키지?」 → 1번 「점등인이군.」 → 2번 「됐어. 한밤중이야. 그러니까 이제 쉬어.」 [기만(매력) DC 13 성공]
- [lg_turnkey](../../04_Dialogue_Database/lg_turnkey.md): 3번 「누구 명으로 여기를 지키지?」 → 1번 「점등인이군.」 → 1번 「아직.」
- [lg_turnkey](../../04_Dialogue_Database/lg_turnkey.md): 3번 「누구 명으로 여기를 지키지?」 → 1번 「점등인이군.」 → 1번 「아직.」
- [lg_turnkey](../../04_Dialogue_Database/lg_turnkey.md): 3번 「누구 명으로 여기를 지키지?」 → 1번 「점등인이군.」 → 1번 「아직.」
- [lg_turnkey](../../04_Dialogue_Database/lg_turnkey.md): 3번 「누구 명으로 여기를 지키지?」 → 1번 「점등인이군.」 → 1번 「아직.」
- [lg_havel](../../04_Dialogue_Database/lg_havel.md): 1번 「십오 년이에요.」 → 1번 「그럼 만나러 가요. 싸울 수 있어요?」
- [lg_miro](../../04_Dialogue_Database/lg_miro.md): 1번 「들었어. 그래서 온 거야.」 → 1번 「배수로 가는 길 알아?」
- [lg_descend](../../04_Dialogue_Database/lg_descend.md): 1번 「(지켜본다)」
- [lg_waiting](../../04_Dialogue_Database/lg_waiting.md): 1번 「수문을 올리면 온 옥이 들어요. 큰 숨 네 번 쉴 동안은 우…」
- [lg_waiting](../../04_Dialogue_Database/lg_waiting.md): 1번 「수문을 올리면 온 옥이 들어요. 큰 숨 네 번 쉴 동안은 우…」
- [lg_taul](../../04_Dialogue_Database/lg_taul.md): 1번 「안 잠겨 있던데요. 왜 안 나가요?」 → 3번 「나와요. 하던 일을 마치러 오면, 그때 우리가 막을게요.」
- [lg_vera](../../04_Dialogue_Database/lg_vera.md): 1번 「왜 여기 갇혔어요?」 → 1번 「간수였군요.」 → 1번 「배수로에서 만나요.」
- [lg_roen](../../04_Dialogue_Database/lg_roen.md): 1번 「왕을 재판하셨다면서요.」 → 1번 「판결문의 나머지는 어디 있어요?」 → 2번 「종이 말고, 직접 읽어 주세요. 광장에서.」 → 1번 「도르나가 위에 있어요. 판사님이 멈추면 그다음 줄부터 읽을 …」 ⇒ `lg_judge_known`
- [lg_dorna](../../04_Dialogue_Database/lg_dorna.md): 1번 「우린 심문하러 온 게 아니에요.」 → 1번 「그 판결문이 뭔데요?」 → 1번 「반쪽부터 챙길게요.」

### 캠프

- [torvan_gate](../../04_Dialogue_Database/torvan_gate.md): 3번 「문 앞에는 다른 사람도 설 수 있어요. 아이 곁에는 당신뿐이…」 [설득(매력) DC 18 성공] ⇒ `torvan_stayed_with_rine`
- [tis_last_night](../../04_Dialogue_Database/tis_last_night.md): 1번 「(말없이 곁에 선다)」 ⇒ `tis_last_night_seen`, `tis_last_lie`

### 왕도 칼레단

- [lg_after](../../04_Dialogue_Database/lg_after.md): 듣기만 한다

### 해시계탑

- [spare_anchor](../../04_Dialogue_Database/spare_anchor.md): 3번 「하나도 안 줘. 다들 뛰어!」 ⇒ `anchors_left`
- [isern_maren](../../04_Dialogue_Database/isern_maren.md): 3번 「이세른은 여기 없어요.」 ⇒ `maren_met`
- [gnomon_threshold](../../04_Dialogue_Database/gnomon_threshold.md): 1번 「올라간다. 여기서부터는 끝까지다.」 ⇒ `gnomon_climbed`
- [vesperon_last](../../04_Dialogue_Database/vesperon_last.md): 4번 「당신을 도울게요. 같이 멈춰요, 영영.」 ⇒ `act3_sided_with_vesperon`
- [bruna_bell](../../04_Dialogue_Database/bruna_bell.md): 1번 「쳐요, 브루나.」 ⇒ `bruna_rang_bell`
- [last_bell](../../04_Dialogue_Database/last_bell.md): 7번 「(해시계 바늘을 부순다. 해를 붙든 것이 한꺼번에 풀리도록)」 ⇒ `world_sun_set`, `act3_gnomon_shattered`

## 결말

에필로그: shattered, mill, lm_free, lg_home, torvan_7, tis_7, bruna_4, sayra_5, scar

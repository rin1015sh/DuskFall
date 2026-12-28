# 경로 min: 꼭 지나야 하는 곳만, 말로

엔진 통주행 기록(`13_Raw_Data/sim/min.json`)을 그대로 옮겼다. 전투는 적을 바로 쓰러뜨리는 방식으로 넘겼으므로 난이도 시험은 아니다. 캠프에서 인사만 하고 끝난 대화는 뺐다.

| 맵 | 도착 레벨 | 파티 |
|---|---|---|
| [초소 지하 감방](../../02_World_and_Maps/tithe_cells.md) | 1 | fighter |
| [잿개울 골짜기](../../02_World_and_Maps/ashbrook_vale.md) | 2 | fighter |
| [언덕길](../../02_World_and_Maps/ember_road.md) | 3 | fighter, torvan, tis |
| [바르탄 영지](../../02_World_and_Maps/vartan_march.md) | 4 | fighter, torvan, tis |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 5 | fighter, torvan, tis, bruna |
| [왕도 칼레단](../../02_World_and_Maps/calledan.md) | 8 | fighter, torvan, tis, bruna |
| [해시계탑](../../02_World_and_Maps/gnomon.md) | 9 | fighter, torvan, tis, bruna |

## 전투

1. 초소 지하 감방·수금꾼의 방(수금꾼 1)
2. 초소 지하 감방·내려앉는 복도(수금꾼 2)
3. 초소 지하 감방·기름 창고(산적 칼잡이 1, 수금꾼 2)
4. 언덕길·불탄 마차 행렬(늘어진 그림자 4)
5. 호박 평원·멈춘 축제 행렬(황혼 사냥개 3)
6. 해시계탑·hall(호박 망령 4)
7. 해시계탑·gallery(궁정 마법사 3, 왕의 시종 골렘 1)

## 대화와 고를 말


### 초소 지하 감방

- [tc_revolt](../../04_Dialogue_Database/tc_revolt.md): 1번 「좋아요. 셋을 세면 같이 들어가요.」 ⇒ `tc_revolt_met`, `tc_revolt`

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

### 숲속 캠프

- [dream_garden_1](../../04_Dialogue_Database/dream_garden_1.md): 3번 「내 손에 이거, 당신이 한 거예요?」 → 1번 「(손을 잡는다) 어떻게 쓰는 건지 알려 주세요.」 ⇒ `mark_spread_1`, `dream1_seen`

### 언덕길

- [ashcloak_ambush](../../04_Dialogue_Database/ashcloak_ambush.md): 2번 「왜 우릴 죽이려는 거예요? 우린 이게 뭔지도 몰라요.」 → 2번 「그래서 우릴 어쩔 건데요?」 → 1번 「우릴 쏘면 이게 끝난다고, 정말 그렇게 믿어요?」 [설득(매력) DC 15 성공] ⇒ `sayra_met`, `knows_vesperon_name`, `ashcloak_truce`
- [recruit_isern_wagon](../../04_Dialogue_Database/recruit_isern_wagon.md): 3번 「(자리를 뜬다)」 ⇒ `isern_at_wagon`

### 바르탄 영지

- [recruit_leonic](../../04_Dialogue_Database/recruit_leonic.md): 7번 「인사는 다음에 제대로 할게요.」 ⇒ `leonic_met`
- [recruit_bruna_camp](../../04_Dialogue_Database/recruit_bruna_camp.md): 3번 「발 쪽을 들게요. 어디로 모셔요?」 → 1번 「(끊기는 자리를 이어 부른다)」 → 1번 「같이 가요. 삽은 제가 들게요.」 ⇒ `bruna_met`, `bruna_at_march`, `bruna_camp_funeral`, `bruna_recruited`
- [tithe_night](../../04_Dialogue_Database/tithe_night.md): 1번 「한 명만 골라서 물어봐도 돼요? 가고 싶으냐고.」 → 1번 「그 셈에 당신 이름은 안 들어 있네요.」 → 1번 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」 [설득(매력) DC 18 성공] ⇒ `act1_refugees_saved`

### 숲속 캠프

- [bond_tis_1](../../04_Dialogue_Database/bond_tis_1.md): 2번 「내 비밀은 이거예요. 컵 말고 당신만 보고 있었어요.」 ⇒ `bond_tis_1`, `spark_tis`
- [bond_bruna_1](../../04_Dialogue_Database/bond_bruna_1.md): 2번 「돌아볼 때마다 당신이 있어서 그래요.」 ⇒ `bond_bruna_1`, `spark_bruna`
- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 2번 「그 장갑, 벗어 봐.」 → 1번 「같이 가자.」 → 1번 「안 번지면?」 ⇒ `sayra_met`, `sayra_asked`, `wait_sayra`
- [eve_of_border](../../04_Dialogue_Database/eve_of_border.md): 4번 「(그냥 눈을 감는다)」 ⇒ `act1_seven_truth`, `dream2_seen`
- [recruit_sayra](../../04_Dialogue_Database/recruit_sayra.md): 1번 「이제 같이 갈래?」 ⇒ `sayra_recruited`

### 바르탄 영지

- [border_threshold](../../04_Dialogue_Database/border_threshold.md): 2번 「넘는다. 남은 일은 여기 두고 간다.」 ⇒ `act2_started`

### 호박 평원

- [lamplighter_bells](../../04_Dialogue_Database/lamplighter_bells.md): 7번 「할 말 다 했으면 비켜 줘요. 칼레단으로 갈 거니까.」 ⇒ `knows_seven_bells`, `knows_wick`

### 숲속 캠프

- [bond_sayra_1](../../04_Dialogue_Database/bond_sayra_1.md): 2번 「오늘은 여기서 같이 지켜요. 가까운 데서 봐도 돼요.」 ⇒ `bond_sayra_1`, `spark_sayra`
- [night_border](../../04_Dialogue_Database/night_border.md): 9번 「(자리에 눕는다)」 ⇒ `night_border`

### 호박 평원

- [calledan_threshold](../../04_Dialogue_Database/calledan_threshold.md): 1번 「넘는다. 저녁 들판에는 다시 못 온다.」 ⇒ `act3_started`

### 왕도 칼레단

- [calledan_arrival](../../04_Dialogue_Database/calledan_arrival.md): 1번 「(거리 서쪽 그늘에서 움직인 것을 눈으로 좇는다)」
- [calledan_factions](../../04_Dialogue_Database/calledan_factions.md): 8번 「어느 쪽 편도 안 들어요. 다들 비켜요.」 → 1번 「(세 무리가 서로 노려보는 틈으로 빠져나간다)」 [은신(민첩) DC 15 성공] ⇒ `act3_alone`, `square_passed`
- [gnomon_gate](../../04_Dialogue_Database/gnomon_gate.md): 6번 「카일렌 모르. 궁정 점등관. 해 질 녘마다 궁의 등을 켜던 …」 [설득(매력) DC 20 성공] ⇒ `gate_open`, `lamplighter_yielded`

### 숲속 캠프

- [camp_sayra_act3](../../04_Dialogue_Database/camp_sayra_act3.md): 2번 「읽어 봐.」 → 1번 「명령이잖아. 지켜도 돼.」 ⇒ `sayra_took_oath`
- [dream_garden_4](../../04_Dialogue_Database/dream_garden_4.md): 1번 「이번엔 무슨 선물인데요?」 → 1번 「(손을 잡는다)」 ⇒ `dream4_seen`, `mark_spread_3`
- [bond_sayra_2](../../04_Dialogue_Database/bond_sayra_2.md): 1번 「(활을 내려놓고 맨손을 잡는다)」 → 1번 「오늘 보초는 남한테 맡겨요.」 ⇒ `love_sayra`, `bond_sayra_2`

### 해시계탑

- [spare_anchor](../../04_Dialogue_Database/spare_anchor.md): 3번 「하나도 안 줘. 다들 뛰어!」 ⇒ `anchors_left`
- [isern_maren](../../04_Dialogue_Database/isern_maren.md): 3번 「이세른은 여기 없어요.」 ⇒ `maren_met`
- [gnomon_threshold](../../04_Dialogue_Database/gnomon_threshold.md): 1번 「올라간다. 여기서부터는 끝까지다.」 ⇒ `gnomon_climbed`
- [vesperon_last](../../04_Dialogue_Database/vesperon_last.md): 4번 「당신을 도울게요. 같이 멈춰요, 영영.」 ⇒ `act3_sided_with_vesperon`
- [bruna_bell](../../04_Dialogue_Database/bruna_bell.md): 1번 「쳐요, 브루나.」 ⇒ `bruna_rang_bell`
- [last_bell](../../04_Dialogue_Database/last_bell.md): 7번 「(해시계 바늘을 부순다. 해를 붙든 것이 한꺼번에 풀리도록)」 ⇒ `world_sun_set`, `act3_gnomon_shattered`

## 결말

에필로그: shattered, mill, torvan_9, tis_7, bruna_4, sayra_5, scar

# 조건을 채우지 못했을 때

시험 50개.

## UC-001 호박 평원: 조건이 없으면 보이지 않아야 할 말 35개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-001 |
| 목적 | 호박 평원: 조건이 없으면 보이지 않아야 할 말 35개 |
| 시작 조건 | 호박 평원. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [af_mio](../04_Dialogue_Database/af_mio.md)/greet 1번 「[브루나] (브루나가 이마에 손등을 댄다)」: [동행: bruna] 그리고 꺼짐(`mio_met`)<br>[af_mio](../04_Dialogue_Database/af_mio.md)/greet 3번 「종 치는 법은 배웠어?」: `mio_met` 그리고 꺼짐(`mio_keeps_bell`)<br>[ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md)/greet 1번 「(손등을 들어 보인다)」: `ashcloak_fled` 그리고 꺼짐(`mark_spread_2`)<br>[ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md)/greet 2번 「(소매를 내려 손등을 가린다)」: `ashcloak_fled` 그리고 `mark_spread_2`<br>[ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md)/greet 3번 「(망토들의 얼굴을 살핀다)」: `ashcloak_slain`<br>[calledan_threshold](../04_Dialogue_Database/calledan_threshold.md)/greet 1번 「넘는다. 저녁 들판에는 다시 못 온다.」: `knows_wick`<br>[debt_collector](../04_Dialogue_Database/debt_collector.md)/greet 3번 「[오르소] 이 사람으로 하죠. 오르소요. 반쪽 해도 있어요.」: [동행: orso]<br>[debt_collector](../04_Dialogue_Database/debt_collector.md)/greet 5번 「서명한 사람 앞으로 달아 두는 게 장부가 깔끔하지 않겠어요?」: `suggested`<br>[lamplighter_bells](../04_Dialogue_Database/lamplighter_bells.md)/greet 4번 「[레오닉] (모자를 쥔 레오닉 곁에 선다)」: [동행: leonic]<br>[lamplighter_bells](../04_Dialogue_Database/lamplighter_bells.md)/deal 1번 「손등에 든 저녁을 빼 주세요. 값은… 우리 중 다른 사람 눈…」: `brand_used` 그리고 꺼짐(`eye_lent`)<br>[lamplighter_bells](../04_Dialogue_Database/lamplighter_bells.md)/deal 2번 「손등에 든 저녁을 빼 주세요. 눈은 내 걸로 가져가요.」: `brand_used` 그리고 꺼짐(`eye_lent`)<br>[lamplighter_bells](../04_Dialogue_Database/lamplighter_bells.md)/deal 3번 「[레오닉] 레오닉이 진 빚은 내가 질게요. 그 사람 눈은 돌…」: `leonic_paid_with_ally` 그리고 `eye_lent` 그리고 꺼짐(`leonic_debt_taken`)<br>[lamplighter_bells](../04_Dialogue_Database/lamplighter_bells.md)/deal 4번 「이름의 책을 읽었어요. 우리 쪽에서 죽은 사람도 되돌릴 수 …」: `read_book_of_names` 그리고 꺼짐(`name_erased`)<br>[marok_camp](../04_Dialogue_Database/marok_camp.md)/greet 1번 「사이라 일로 왔어요. 언덕길에서… 우리가 죽였어요.」: `ashcloak_slain`<br>[marok_camp](../04_Dialogue_Database/marok_camp.md)/greet 4번 「(토르방이 앞으로 나선다)」: [동행: torvan] 그리고 `knows_marok_order`<br>[marok_camp](../04_Dialogue_Database/marok_camp.md)/greet 5번 「(사이라가 앞으로 나선다)」: [동행: sayra] 그리고 꺼짐(`sayra_marok_accepts`) 그리고 꺼짐(`sayra_exiled`)<br>[marok_camp](../04_Dialogue_Database/marok_camp.md)/greet 6번 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」: `ashcloak_truce` 그리고 꺼짐(`ashcloak_allied`)<br>[marok_camp](../04_Dialogue_Database/marok_camp.md)/greet 7번 「언덕길에선 서로 물러섰잖아요. 이번엔 같은 쪽에 서요.」: `ashcloak_fled` 그리고 꺼짐(`ashcloak_allied`)<br>[marok_camp](../04_Dialogue_Database/marok_camp.md)/greet 8번 「관문 탑에 올라갔다 왔어요. 카스를 끊었어요.」: `seventh_anchor_cut`<br>[marok_camp](../04_Dialogue_Database/marok_camp.md)/greet 10번 「천막 입구를 다 동쪽으로 냈네요. 잠깐 자다가도 보이게.」: ([직업: ranger] 또는 [배경: outlander] 또는 [숙련: survival]) 그리고 꺼짐(`tl_wind_said`)<br>[marok_camp](../04_Dialogue_Database/marok_camp.md)/greet 11번 「단장. 신고합니다.」: ([직업: fighter] 또는 [직업: paladin] 또는 [배경: soldier]) 그리고 꺼짐(`tl_muster_said`)<br>[marok_camp](../04_Dialogue_Database/marok_camp.md)/sayra 1번 「숨기려면 숨길 수 있었어요. 제 발로 와서 당신한테 제일 먼…」: `sayra_will_tell`<br>[marok_camp](../04_Dialogue_Database/marok_camp.md)/vengeance 3번 「여기서 그 이름을 부르게 해 주세요. 그다음엔 베셔도 돼요.」: ([직업: cleric] 또는 [직업: paladin] 또는 [직업: druid] 또는 [배경: acolyte]) 그리고 꺼짐(`tl_rite_said`)<br>[orso_toll](../04_Dialogue_Database/orso_toll.md)/greet 1번 「(오르소가 숨을 멈춘다)」: [동행: orso]<br>[ose_healer](../04_Dialogue_Database/ose_healer.md)/greet 2번 「할다가 안 보이네요.」: `bell_5` 그리고 꺼짐(`dead_halda`)<br>[ose_healer](../04_Dialogue_Database/ose_healer.md)/greet 3번 「할다의 가게는요?」: `dead_halda`<br>[per_arrives](../04_Dialogue_Database/per_arrives.md)/greet 1번 「[티스] (티스가 달려간다)」: [동행: tis]<br>[sq_denna](../04_Dialogue_Database/sq_denna.md)/wait 1번 「(독을 자리에 내려놓는다)」: [소지품: soy_crock]<br>[sq_denna](../04_Dialogue_Database/sq_denna.md)/wait 2번 「깨졌어요. 제 잘못이에요. 이만큼 남았어요.」: [소지품: soy_dregs] 그리고 꺼짐([소지품: soy_crock])<br>[sq_denna](../04_Dialogue_Database/sq_denna.md)/wait 3번 「(깨진 독을 이어 붙여 내놓는다) 한 번 깨졌었어요.」: [주문 보유: mending] 그리고 [소지품: soy_dregs] 그리고 꺼짐([소지품: soy_crock])<br>[sq_denna](../04_Dialogue_Database/sq_denna.md)/wait 4번 「여기요. 그 독이에요. (다른 독을 내민다)」: [소지품: plain_crock] 그리고 꺼짐([소지품: soy_crock])<br>[sq_denna](../04_Dialogue_Database/sq_denna.md)/honest 1번 「이 독이면 될까요?」: [소지품: plain_crock]<br>[sq_denna](../04_Dialogue_Database/sq_denna.md)/swap_no 1번 「깨졌어요. 이만큼 남았어요.」: [소지품: soy_dregs]<br>[sq_denna](../04_Dialogue_Database/sq_denna.md)/after 2번 「이 아이를 좀 맡아 주시겠어요?」: `wl_out` 그리고 꺼짐(`wl_saved`)<br>[tis_rowena](../04_Dialogue_Database/tis_rowena.md)/greet 1번 「[티스] (티스가 앞으로 나선다)」: [동행: tis] |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [호박 평원](../02_World_and_Maps/amber_fields.md) |

## UC-002 호박 평원: 잠긴 물건 7개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-002 |
| 목적 | 호박 평원: 잠긴 물건 7개 |
| 시작 조건 | 호박 평원 |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `af_medusa_chest` 칸 22,97: DC 15.0<br>`af_circus_chest` 칸 37,73: DC 10.0<br>`ashcloak_chest` 칸 80,6: DC 20.0<br>`house_offering_box` 칸 20,40: DC 15.0<br>`debt_cart_box` 칸 47,92: DC 15.0<br>`stillvale_cellar_box` 칸 93,120: DC 10.0<br>`river_chest` 칸 232,23: DC 15.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/amber_fields.json:1985` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [호박 평원](../02_World_and_Maps/amber_fields.md) |

## UC-003 호박 정원: 조건이 없으면 보이지 않아야 할 말 9개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-003 |
| 목적 | 호박 정원: 조건이 없으면 보이지 않아야 할 말 9개 |
| 시작 조건 | 호박 정원. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=amber_garden --level=9 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md)/greet 3번 「리네를 토르방한테 돌려줄 수 있어요?」: [동행: torvan] 그리고 꺼짐(`bargain_for_torvan`) 그리고 꺼짐(`torvan_daughter_woken`)<br>[garden_vesperon](../04_Dialogue_Database/garden_vesperon.md)/greet 4번 「마렌을 놓아줄 수 있어요? 이세른이 듣고 있어요.」: [동행: isern] 그리고 꺼짐(`bargain_for_isern`)<br>[garden_vesperon](../04_Dialogue_Database/garden_vesperon.md)/greet 5번 「이렌의 병, 당신은 고칠 수 있어요?」: [동행: iren] 그리고 꺼짐(`bargain_for_iren`)<br>[garden_vesperon](../04_Dialogue_Database/garden_vesperon.md)/greet 6번 「아직 말 안 한 게 있죠. 거짓말은 안 했지만.」: `vesperon_sincere`<br>[garden_vesperon](../04_Dialogue_Database/garden_vesperon.md)/ask 3번 「리네를 토르방한테 돌려줄 수 있어요?」: [동행: torvan] 그리고 꺼짐(`bargain_for_torvan`) 그리고 꺼짐(`torvan_daughter_woken`)<br>[garden_vesperon](../04_Dialogue_Database/garden_vesperon.md)/ask 4번 「마렌을 놓아줄 수 있어요? 이세른이 듣고 있어요.」: [동행: isern] 그리고 꺼짐(`bargain_for_isern`)<br>[garden_vesperon](../04_Dialogue_Database/garden_vesperon.md)/ask 5번 「이렌의 병, 당신은 고칠 수 있어요?」: [동행: iren] 그리고 꺼짐(`bargain_for_iren`)<br>[garden_vesperon](../04_Dialogue_Database/garden_vesperon.md)/ask 6번 「아직 말 안 한 게 있죠. 거짓말은 안 했지만.」: `vesperon_sincere`<br>[garden_vesperon](../04_Dialogue_Database/garden_vesperon.md)/why2 2번 「쉼터 사람들은 멈춘 채로 닳고 있어요. 알고 있죠?」: `house_truth_seen` |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [호박 정원](../02_World_and_Maps/amber_garden.md) |

## UC-004 잿개울 골짜기: 조건이 없으면 보이지 않아야 할 말 97개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-004 |
| 목적 | 잿개울 골짜기: 조건이 없으면 보이지 않아야 할 말 97개 |
| 시작 조건 | 잿개울 골짜기. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [bandit_toll](../04_Dialogue_Database/bandit_toll.md)/greet 2번 「탑의 두목이 우리를 불렀어. 늦으면 네 탓이라고 전할게.」: `fears_captain`<br>[bandit_toll](../04_Dialogue_Database/bandit_toll.md)/greet 3번 「탑 위 두목한테 맞는 게 무섭지? 두목은 저 위에 있고, 우…」: `fears_captain`<br>[bandit_toll](../04_Dialogue_Database/bandit_toll.md)/greet 6번 「창을 거꾸로 쥐었네. 수비대에서 며칠 있었어?」: ([직업: fighter] 또는 [배경: soldier]) 그리고 꺼짐(`tl_spear_said`)<br>[bandit_toll](../04_Dialogue_Database/bandit_toll.md)/greet 7번 「자루 셋 중에 하나가 가볍네. 두목이 세 보면 누가 맞을까?」: ([직업: rogue] 또는 [배경: criminal] 또는 [배경: urchin]) 그리고 꺼짐(`tl_sack_said`)<br>[bandit_toll](../04_Dialogue_Database/bandit_toll.md)/greet 8번 「나야, 나. 우리한테까지 다리값을 받을 거야?」: `charmed`<br>[bandit_toll](../04_Dialogue_Database/bandit_toll.md)/greet 9번 「(탑 패거리의 얼굴로) 두목이 찾아. 누가 다리에서 놀고 있…」: `disguised`<br>[beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md)/greet 1번 「왜 여기 있어? 여긴 불 냄새가 나는데.」: `animals`<br>[beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md)/greet 3번 「(햄을 꺼내 던져 준다)」: [소지품: honeyed_ham]<br>[beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md)/speech 2번 「(가진 햄을 내려놓는다)」: [소지품: honeyed_ham]<br>[beast_grove_spiders](../04_Dialogue_Database/beast_grove_spiders.md)/greet 3번 「(가진 햄을 실 위에 올려놓는다)」: [소지품: honeyed_ham]<br>[dying_merchant](../04_Dialogue_Database/dying_merchant.md)/greet 2번 「당신 마차에 창살이 달려 있네요. 나도 저기 실려 왔어요.」: `tc_prisoner` 그리고 꺼짐(`tc_wagon_said`)<br>[dying_merchant](../04_Dialogue_Database/dying_merchant.md)/greet 5번 「끝까지 여기 있을게요. 이름이 뭐예요?」: ([직업: cleric] 또는 [직업: paladin] 또는 [숙련: medicine]) 그리고 꺼짐(`tl_stay_said`)<br>[goblin_toll](../04_Dialogue_Database/goblin_toll.md)/greet 2번 「덤불에 숨은 놈까지 다 해도 몇 안 되잖아. 비켜.」: `goblin_bluffing`<br>[goblin_toll](../04_Dialogue_Database/goblin_toll.md)/greet 3번 「너희, 며칠 굶었지?」: `goblin_starving`<br>[goblin_toll](../04_Dialogue_Database/goblin_toll.md)/greet 4번 「(속마음 읽기) 네가 정말 원하는 게 뭐지?」: `thoughts`<br>[goblin_toll](../04_Dialogue_Database/goblin_toll.md)/greet 8번 「(통행세 상자를 한 팔로 들어 올린다) 이거 몇이서 날랐어?」: ([직업: barbarian] 또는 [종족: half_orc] 또는 [종족: dragonborn]) 그리고 꺼짐(`tl_lift_said`)<br>[goblin_toll](../04_Dialogue_Database/goblin_toll.md)/greet 9번 「저 돌무더기, 새로 쌓은 거네. 이름을 알려 주면 내가 불러…」: ([직업: cleric] 또는 [직업: paladin] 또는 [배경: acolyte]) 그리고 꺼짐(`tl_grave_said`)<br>[goblin_toll](../04_Dialogue_Database/goblin_toll.md)/greet 10번 「나도 키 큰 것들 사이에서 살아. 하루 종일 무릎만 보면서.」: ([종족: gnome] 또는 [종족: halfling] 또는 [종족: dwarf]) 그리고 꺼짐(`tl_short_said`)<br>[goblin_toll](../04_Dialogue_Database/goblin_toll.md)/greet 11번 「신발은 봐주라. 친구잖아.」: `charmed`<br>[greyear_hollow](../04_Dialogue_Database/greyear_hollow.md)/greet 1번 「그루샥이 보냈어요. 먹을 걸 나누기로 했거든요.」: `goblins_fed_watch`<br>[greyear_hollow](../04_Dialogue_Database/greyear_hollow.md)/greet 3번 「버섯굴의 회색귀 부족이군요. 동쪽 국경 너머의.」: `greyear_origin_known`<br>[greyear_hollow](../04_Dialogue_Database/greyear_hollow.md)/greet 4번 「싸울 수 있는 건 몇 안 되네요. 우리도 싸울 생각 없어요.」: `hollow_hungry`<br>[greyear_hollow](../04_Dialogue_Database/greyear_hollow.md)/greet 6번 「농가에 지하실이 있어요. 해도 안 들고 축축하고, 버섯한텐 …」: `greyear_story_heard`<br>[greyear_hollow](../04_Dialogue_Database/greyear_hollow.md)/greet 7번 「바르탄 영주가 일꾼을 구한대요. 밥은 준다던데요.」: `vartan_recruiter_met`<br>[greyear_hollow](../04_Dialogue_Database/greyear_hollow.md)/greet 10번 「그 항아리, 종균이죠? 흙을 말리면 안 돼요. 그늘에 두고 …」: ([직업: druid] 또는 [직업: ranger] 또는 [숙련: nature]) 그리고 꺼짐(`tl_spores_said`)<br>[greyear_hollow](../04_Dialogue_Database/greyear_hollow.md)/refuse 2번 「문서로 써 줄게요. 빈 농가를 서른 해 빌린다고. 그런 법이…」: ([배경: noble] 또는 [배경: sage] 또는 [배경: acolyte]) 그리고 꺼짐(`tl_deed_said`)<br>[greyear_hollow](../04_Dialogue_Database/greyear_hollow.md)/refuse 3번 「종이에 써 둘게요. 니브 할매가 갖고 있어요.」: `charmed` 그리고 꺼짐(`tl_deed_said`)<br>[recruit_bruna](../04_Dialogue_Database/recruit_bruna.md)/greet 3번 「올루네의 사제시죠? 그 노래, 저도 같이 부를게요.」: `knows_olune` 그리고 꺼짐(`bruna_fight_together`)<br>[recruit_bruna](../04_Dialogue_Database/recruit_bruna.md)/greet 4번 「다 눕혔어요. 이제 삽 내려놔도 돼요.」: `bruna_graves_laid`<br>[recruit_bruna](../04_Dialogue_Database/recruit_bruna.md)/greet 6번 「좀 자야겠어요. 무덤 주인들보다 안색이 나빠요.」: `bruna_exhausted`<br>[recruit_bruna](../04_Dialogue_Database/recruit_bruna.md)/mark 1번 「방금 소매 내렸죠. 거기도 있는 거예요?」: `bruna_hides_mark`<br>[recruit_bruna](../04_Dialogue_Database/recruit_bruna.md)/ask 3번 「이름은 벌써 봤어요. 여섯 다.」: `bruna_names_found` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`)<br>[recruit_bruna](../04_Dialogue_Database/recruit_bruna.md)/terms 1번 「이름은 벌써 봤어요. 여섯 다.」: `bruna_names_found` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`)<br>[recruit_bruna](../04_Dialogue_Database/recruit_bruna.md)/terms 2번 「아랫마을 농가에 그런 할머니가 있어요.」: `goblins_resettled` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`)<br>[recruit_bruna](../04_Dialogue_Database/recruit_bruna.md)/waiting 1번 「이제 갈 수 있겠어요?」: (`bruna_names_given` 또는 `bruna_graves_minded`) 그리고 꺼짐([마음이 상함(호감 0 미만): bruna])<br>[recruit_bruna](../04_Dialogue_Database/recruit_bruna.md)/waiting 2번 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」: `bruna_names_found` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`) 그리고 꺼짐(`bruna_graves_minded`)<br>[recruit_bruna](../04_Dialogue_Database/recruit_bruna.md)/waiting 3번 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」: `bruna_names_found` 그리고 [마음이 상함(호감 0 미만): bruna] 그리고 꺼짐(`bruna_names_given`)<br>[recruit_bruna](../04_Dialogue_Database/recruit_bruna.md)/waiting 4번 「농가에 고블린 할머니가 들어왔어요. 무덤을 봐 줄 수 있대요.」: `goblins_resettled` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`) 그리고 꺼짐(`bruna_graves_minded`)<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/greet 1번 「사당 문턱에 뒤집혀 깔려 있었어요. '저녁이 오면 문을 닫고…」: `isern_asked` 그리고 `isern_line_shrine` 그리고 꺼짐(`isern_got_shrine`)<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/greet 2번 「농가 울타리를 괴고 있었어요. '종이 울리면 열어라.'」: `isern_asked` 그리고 `isern_line_farm` 그리고 꺼짐(`isern_got_farm`)<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/greet 3번 「다리 옆에서 빨랫돌로 쓰고 있던데요. '닫는 손은 안쪽에 남…」: `isern_asked` 그리고 `isern_line_bridge` 그리고 꺼짐(`isern_got_bridge`)<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/greet 4번 「세 줄이 다 모였어요. 이제 뭐라고 읽혀요?」: `isern_got_shrine` 그리고 `isern_got_farm` 그리고 `isern_got_bridge` 그리고 꺼짐([마음이 상함(호감 0 미만): isern])<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/greet 5번 「세 줄이 다 모였어요. 이제 뭐라고 읽혀요?」: `isern_got_shrine` 그리고 `isern_got_farm` 그리고 `isern_got_bridge` 그리고 [마음이 상함(호감 0 미만): isern]<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/greet 6번 「나머지는 이렇게 적혀 있었어요. (지어낸다)」: `isern_asked` 그리고 꺼짐(`isern_lied`) 그리고 모두 꺼짐(`isern_got_shrine` 또는 `isern_got_farm`) 그리고 꺼짐(`isern_got_bridge`)<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/greet 9번 「비문 끝의 문양, 제 손에 있는 거랑 같아요.」: `inscription_dusk_rune` 그리고 꺼짐(`isern_shared_mark`)<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/greet 10번 「처음 보는 글자를 참 잘 읽으시네요.」: `isern_knows_script`<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/greet 13번 「셋째 줄은 '이경, 문 닫음. 이상 없음.'이에요. 순찰 기…」: (`ancient_text` 또는 `any_creature`) 그리고 꺼짐(`isern_corrected`)<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/talk 1번 「사당 문턱에 뒤집혀 깔려 있었어요. '저녁이 오면 문을 닫고…」: `isern_asked` 그리고 `isern_line_shrine` 그리고 꺼짐(`isern_got_shrine`)<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/talk 2번 「농가 울타리를 괴고 있었어요. '종이 울리면 열어라.'」: `isern_asked` 그리고 `isern_line_farm` 그리고 꺼짐(`isern_got_farm`)<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/talk 3번 「다리 옆에서 빨랫돌로 쓰고 있던데요. '닫는 손은 안쪽에 남…」: `isern_asked` 그리고 `isern_line_bridge` 그리고 꺼짐(`isern_got_bridge`)<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/talk 4번 「세 줄이 다 모였어요. 이제 뭐라고 읽혀요?」: `isern_got_shrine` 그리고 `isern_got_farm` 그리고 `isern_got_bridge` 그리고 꺼짐([마음이 상함(호감 0 미만): isern])<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/talk 5번 「세 줄이 다 모였어요. 이제 뭐라고 읽혀요?」: `isern_got_shrine` 그리고 `isern_got_farm` 그리고 `isern_got_bridge` 그리고 [마음이 상함(호감 0 미만): isern]<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/talk 6번 「나머지는 이렇게 적혀 있었어요. (지어낸다)」: `isern_asked` 그리고 꺼짐(`isern_lied`) 그리고 모두 꺼짐(`isern_got_shrine` 또는 `isern_got_farm`) 그리고 꺼짐(`isern_got_bridge`)<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/talk 9번 「비문 끝의 문양, 제 손에 있는 거랑 같아요.」: `inscription_dusk_rune` 그리고 꺼짐(`isern_shared_mark`)<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/talk 10번 「처음 보는 글자를 참 잘 읽으시네요.」: `isern_knows_script`<br>[recruit_isern](../04_Dialogue_Database/recruit_isern.md)/talk 13번 「셋째 줄은 '이경, 문 닫음. 이상 없음.'이에요. 순찰 기…」: (`ancient_text` 또는 `any_creature`) 그리고 꺼짐(`isern_corrected`)<br>[recruit_tis](../04_Dialogue_Database/recruit_tis.md)/tc_again 1번 「내 금화부터 내놔.」: `tc_tis_gold` 그리고 꺼짐(`tc_gold_back`)<br>[recruit_tis](../04_Dialogue_Database/recruit_tis.md)/greet 2번 「손금 보는 손 말고, 자루에 들어가 있는 손 얘기 좀 하자.」: `tis_not_bandit` 그리고 꺼짐(`tis_owes`)<br>[recruit_tis](../04_Dialogue_Database/recruit_tis.md)/greet 3번 「네 장갑 밑에도 있네. 이 표식.」: `tis_glove_mark` 그리고 꺼짐(`tis_owes`)<br>[recruit_tis](../04_Dialogue_Database/recruit_tis.md)/greet 5번 「마지막 음을 반 박자 끌었네. 좋은 손님은 거기서 지갑을 열…」: ([직업: bard] 또는 [배경: entertainer] 또는 [배경: charlatan]) 그리고 꺼짐(`tl_trade_said`)<br>[recruit_tis](../04_Dialogue_Database/recruit_tis.md)/greet 6번 「점괘 판 밑에 동전 숨겼지? 나도 거기 숨겼어.」: ([배경: urchin] 또는 [직업: rogue]) 그리고 꺼짐(`tl_stash_said`)<br>[recruit_torvan](../04_Dialogue_Database/recruit_torvan.md)/talk 2번 「창살 달린 마차요. 저, 거기 실려 왔어요.」: `tc_prisoner` 그리고 꺼짐(`torvan_knows_cargo`)<br>[recruit_torvan](../04_Dialogue_Database/recruit_torvan.md)/talk 3번 「지하에 있던 사람을 둘 꺼냈어요. 살아 있어요.」: `tc_freed_corin` 그리고 `torvan_knows_cargo` 그리고 꺼짐(`torvan_told_freed`)<br>[recruit_torvan](../04_Dialogue_Database/recruit_torvan.md)/talk 4번 「그 다리로는 얼마 못 가요. 천부터 다시 감죠.」: `torvan_leg_hurt` 그리고 꺼짐(`torvan_leg_tended`)<br>[recruit_torvan](../04_Dialogue_Database/recruit_torvan.md)/talk 5번 「왜 제 손을 봐요? 당신도 있는 거죠, 이 표식.」: `torvan_sees_mark`<br>[recruit_torvan](../04_Dialogue_Database/recruit_torvan.md)/talk 6번 「이거, 행렬 짐에서 나왔어요. (나무 말 인형)」: `found_wooden_horse` 그리고 꺼짐(`torvan_horse_returned`)<br>[sq_bean](../04_Dialogue_Database/sq_bean.md)/bark 2번 「너, 누굴 기다리는 거야?」: [주문 보유: speak_with_animals]<br>[sq_bean](../04_Dialogue_Database/sq_bean.md)/bark 3번 「(먹을 것을 하나 던져 준다)」: [소지품: dried_beef_sausage]<br>[sq_bean](../04_Dialogue_Database/sq_bean.md)/glad 1번 「너, 누굴 기다리는 거야?」: [주문 보유: speak_with_animals]<br>[sq_felik](../04_Dialogue_Database/sq_felik.md)/again 1번 「(그 앞에서 장화의 뒤축을 비틀어 본다)」: [소지품: left_boot]<br>[sq_felik](../04_Dialogue_Database/sq_felik.md)/again 2번 「(장화를 돌려준다) 여기, 찾았어요.」: [소지품: left_boot]<br>[sq_felik](../04_Dialogue_Database/sq_felik.md)/again 3번 「그 장화, 당신 거 맞아요?」: (`bt_doubt` 또는 `bt_kid`)<br>[sq_felik](../04_Dialogue_Database/sq_felik.md)/again 4번 「장화는 내가 신기로 했어요.」: [소지품: left_boot]<br>[sq_felik](../04_Dialogue_Database/sq_felik.md)/lie 1번 「반지는 농가에 묻어 줘요. 장화는 가져가고.」: [소지품: left_boot]<br>[sq_felik](../04_Dialogue_Database/sq_felik.md)/lie 2번 「(장화를 통째로 준다) 못 들은 걸로 하죠.」: [소지품: left_boot]<br>[sq_felik](../04_Dialogue_Database/sq_felik.md)/lie 3번 「도둑질은 도둑질이에요. 둘 다 내가 갖죠.」: [소지품: left_boot]<br>[sq_magpie](../04_Dialogue_Database/sq_magpie.md)/peck 1번 「(새끼를 빈자리에 내려놓는다)」: [소지품: magpie_chick]<br>[sq_magpie](../04_Dialogue_Database/sq_magpie.md)/peck 2번 「하나 떨어뜨렸죠? 고블린 아이가 데리고 있어요.」: [주문 보유: speak_with_animals] 그리고 꺼짐(`bt_nest`)<br>[sq_mariel](../04_Dialogue_Database/sq_mariel.md)/hide 1번 「위니가 집에서 기다려요. 콩이랑 같이요.」: `wn_home`<br>[sq_midge](../04_Dialogue_Database/sq_midge.md)/again 1번 「새끼를 둥지에 올려 줬어.」: `bt_nest`<br>[sq_midge](../04_Dialogue_Database/sq_midge.md)/again 3번 「(먹을 것을 내민다) 바꿀래?」: [소지품: dried_beef_sausage]<br>[sq_winny](../04_Dialogue_Database/sq_winny.md)/again 3번 「콩이가 길을 안대. 저 녀석을 따라가자.」: `wn_dog`<br>[sq_winny](../04_Dialogue_Database/sq_winny.md)/look 3번 「콩이가 길을 안대. 저 녀석을 따라가자.」: `wn_dog`<br>[sq_winny_home](../04_Dialogue_Database/sq_winny_home.md)/wait 1번 「엄마는 농가 지하실에 계셔. 곧 오실 거야.」: `wn_mother`<br>[tis_road](../04_Dialogue_Database/tis_road.md)/greet 2번 「내 금화는 아직 안 돌려줬는데.」: `tc_tis_gold` 그리고 꺼짐(`tc_gold_back`)<br>[tis_road](../04_Dialogue_Database/tis_road.md)/greet 3번 「빚 갚으러 온 거야?」: [마음이 기욺(호감 +2 이상): tis]<br>[tis_road](../04_Dialogue_Database/tis_road.md)/debt_cool 1번 「통행소에서 네 이름, 한 번도 안 불었어.」: `tis_covered`<br>[torvan_graves](../04_Dialogue_Database/torvan_graves.md)/greet 3번 「같이 가자는 말, 아직 유효해요.」: `torvan_graves_done` 그리고 [마음이 기욺(호감 +2 이상): torvan]<br>[torvan_graves](../04_Dialogue_Database/torvan_graves.md)/greet 4번 「같이 가자는 말, 아직 유효해요.」: `torvan_graves_done` 그리고 꺼짐([마음이 기욺(호감 +2 이상): torvan])<br>[torvan_graves](../04_Dialogue_Database/torvan_graves.md)/greet 5번 「창살 달린 마차요. 저, 거기 실려 왔어요.」: `tc_prisoner` 그리고 꺼짐(`torvan_knows_cargo`)<br>[torvan_graves](../04_Dialogue_Database/torvan_graves.md)/greet 6번 「지하에 있던 사람을 둘 꺼냈어요. 살아 있어요.」: `tc_freed_corin` 그리고 `torvan_knows_cargo` 그리고 꺼짐(`torvan_told_freed`)<br>[torvan_graves](../04_Dialogue_Database/torvan_graves.md)/greet 7번 「이거, 행렬 짐에서 나왔어요. (나무 말 인형)」: `found_wooden_horse` 그리고 꺼짐(`torvan_horse_returned`)<br>[tower_captain](../04_Dialogue_Database/tower_captain.md)/greet 1번 「당신이 불렀다고 했더니 비켜 주던데요.」: `tower_bluff`<br>[tower_captain](../04_Dialogue_Database/tower_captain.md)/greet 2번 「(옛 순찰 노래의 첫 줄을 흥얼거린다) 일곱째 순찰, 해 기…」: (`captain_was_guard` 또는 [직업: bard] 또는 [배경: soldier])<br>[tower_captain](../04_Dialogue_Database/tower_captain.md)/greet 6번 「애들 데리고 내려가요. 여기서 죽을 나이들이 아니잖아요.」: `charmed`<br>[tower_captain](../04_Dialogue_Database/tower_captain.md)/why 1번 「해산하세요. 여태 그 말을 해 준 사람이 없었다면, 제가 할…」: ([직업: fighter] 또는 [직업: paladin] 또는 [배경: soldier] 또는 [배경: noble])<br>[vartan_recruiter](../04_Dialogue_Database/vartan_recruiter.md)/greet 4번 「'상관없다'는 말, 저도 여러 번 들어 봤어요. 그다음엔 늘…」: ([종족: half_orc] 또는 [종족: tiefling] 또는 [종족: drow] 또는 [종족: dwarf]) 그리고 꺼짐(`tl_chains_said`) |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## UC-005 잿개울 골짜기: 잠긴 물건 4개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-005 |
| 목적 | 잿개울 골짜기: 잠긴 물건 4개 |
| 시작 조건 | 잿개울 골짜기 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `av_poachers_chest` 칸 120,93: DC 10.0<br>`wagon_chest` 칸 84,125: DC 15.0<br>`toll_chest` 칸 86,66: DC 10.0<br>`tower_chest` 칸 88,20: DC 15.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/ashbrook_vale.json:873` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## UC-006 왕도 칼레단: 조건이 없으면 보이지 않아야 할 말 52개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-006 |
| 목적 | 왕도 칼레단: 조건이 없으면 보이지 않아야 할 말 52개 |
| 시작 조건 | 왕도 칼레단. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md)/greet 1번 「(마로크에게) 약속대로 왔어요. 우리가 설 자리는 어디예요?」: `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`seventh_anchor_cut`)<br>[calledan_factions](../04_Dialogue_Database/calledan_factions.md)/greet 2번 「(마로크에게) 약속대로 왔어요. 카스가 지키던 데를 지나서요.」: `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 `seventh_anchor_cut`<br>[calledan_factions](../04_Dialogue_Database/calledan_factions.md)/greet 3번 「(재망토 부관들에게) 단장이 한 약속은 아직 살아 있어요?」: `ashcloak_allied` 그리고 `dead_marok`<br>[calledan_factions](../04_Dialogue_Database/calledan_factions.md)/greet 4번 「(세레이에게) 원장님, 저 문 좀 열어 주시겠어요?」: `house_protected` 그리고 꺼짐(`dead_serei`)<br>[calledan_factions](../04_Dialogue_Database/calledan_factions.md)/greet 5번 「(오렐 수사에게) 원장님 열쇠, 당신이 갖고 있죠. 문을 열…」: `house_protected` 그리고 `dead_serei` 그리고 꺼짐(`dead_orel`)<br>[calledan_factions](../04_Dialogue_Database/calledan_factions.md)/greet 6번 「(수사들에게) 이 집이 누구 말을 듣는지 잊었어? 문으로 가.」: `house_seized`<br>[calledan_factions](../04_Dialogue_Database/calledan_factions.md)/greet 7번 「이세른, 저 마법사들 중에 오스렐이 있어요? 주문부터 멈추게…」: [동행: isern] 그리고 `isern_memory_restored` 그리고 꺼짐(`dead_osrel`)<br>[calledan_fence](../04_Dialogue_Database/calledan_fence.md)/greet 2번 「(티스 쪽을 눈짓한다) 둘이 아는 사이예요?」: [동행: tis]<br>[calledan_halda](../04_Dialogue_Database/calledan_halda.md)/greet 3번 「(가진 보급품을 나눈다)」: [소지품: supply_pack] 그리고 꺼짐(`halda_fed`)<br>[calledan_inn_halda](../04_Dialogue_Database/calledan_inn_halda.md)/greet 2번 「고요골 소식은 없어요?」: `tis_mother_exposed`<br>[calledan_inn_halda](../04_Dialogue_Database/calledan_inn_halda.md)/greet 3번 「바르탄 영지는 어떻게 됐대요?」: `leonic_pact_broken`<br>[calledan_inn_halda](../04_Dialogue_Database/calledan_inn_halda.md)/greet 4번 「농가 고블린들은 잘 있어요?」: `goblins_resettled`<br>[calledan_inn_merchant](../04_Dialogue_Database/calledan_inn_merchant.md)/greet 2번 「고요골 소식은 없어요?」: `tis_mother_exposed`<br>[calledan_inn_merchant](../04_Dialogue_Database/calledan_inn_merchant.md)/greet 3번 「바르탄 영지는 어떻게 됐대요?」: `leonic_pact_broken`<br>[calledan_inn_merchant](../04_Dialogue_Database/calledan_inn_merchant.md)/greet 4번 「농가 고블린들한테서는 뭐 온 거 없어요?」: `goblins_resettled`<br>[calledan_inn_orel](../04_Dialogue_Database/calledan_inn_orel.md)/greet 2번 「(편지를 꺼내 놓는다) '친절한 분들입니다.'」: `orel_letters_read` 그리고 꺼짐(`orel_faced`)<br>[calledan_inn_orel](../04_Dialogue_Database/calledan_inn_orel.md)/greet 3번 「고요골 소식은 들은 거 없어요?」: `tis_mother_exposed`<br>[calledan_inn_orel](../04_Dialogue_Database/calledan_inn_orel.md)/greet 4번 「바르탄 영지는요?」: `leonic_pact_broken`<br>[calledan_inn_orel](../04_Dialogue_Database/calledan_inn_orel.md)/greet 5번 「농가 고블린들은 잘 있어요?」: `goblins_resettled`<br>[calledan_inn_orel](../04_Dialogue_Database/calledan_inn_orel.md)/greet 8번 「문지방에 재를 뿌려 뒀네요. 누가 밤에 나가는지 보려고.」: ([직업: rogue] 또는 [배경: criminal] 또는 [숙련: perception]) 그리고 꺼짐(`tl_ash_said`)<br>[calledan_odric](../04_Dialogue_Database/calledan_odric.md)/greet 1번 「(장부의 마지막 장을 내민다)」: `vartan_last_page` 그리고 꺼짐(`odric_page_returned`)<br>[calledan_odric](../04_Dialogue_Database/calledan_odric.md)/greet 2번 「레오닉이 벌써 다른 셈을 가져왔잖아요.」: `leonic_opened_land`<br>[calledan_odric](../04_Dialogue_Database/calledan_odric.md)/lost 1번 「그 땅 사람들은 살았어요. 땅만 없는 거예요.」: `act1_refugees_saved`<br>[calledan_odric](../04_Dialogue_Database/calledan_odric.md)/page 1번 「등을 넘겨줬어요. 이제 앉아 있어요.」: `vs_lamp_carried`<br>[calledan_odric](../04_Dialogue_Database/calledan_odric.md)/page_rest 1번 「부인 편지도 읽었어요.」: `vartan_mother_letter`<br>[calledan_odric](../04_Dialogue_Database/calledan_odric.md)/page_lit 1번 「부인 편지도 읽었어요.」: `vartan_mother_letter`<br>[fenel_last](../04_Dialogue_Database/fenel_last.md)/greet 1번 「들판에서 쓰러뜨렸었죠. 멀쩡하네요.」: `spared_fenel`<br>[fenel_last](../04_Dialogue_Database/fenel_last.md)/line 2번 「첫 줄 사람들, 깨어났어요. 장부엔 아직 안 적혔겠지만.」: `house_kept_freed`<br>[fenel_last](../04_Dialogue_Database/fenel_last.md)/king 2번 「숫자가 아니라 이름이라고요. 당신도 이름을 찾았잖아요.」: (`fenel_shared` 또는 `fenel_beaten` 또는 `fenel_seeks_self`)<br>[gnomon_gate](../04_Dialogue_Database/gnomon_gate.md)/greet 2번 「(오드릭에게) 뒷면에 적은 이름들, 갖고 있죠? 지금 꺼내요.」: `odric_wrote_names` 그리고 꺼짐([동행: leonic]) 그리고 꺼짐(`odric_freed_ten`)<br>[gnomon_gate](../04_Dialogue_Database/gnomon_gate.md)/greet 3번 「[레오닉] (레오닉이 앞으로 나선다)」: [동행: leonic]<br>[gnomon_gate](../04_Dialogue_Database/gnomon_gate.md)/greet 5번 「(함께 온 수사들에게 고갯짓한다) 저녁의 집이 왔어요. 문을…」: `act3_with_house`<br>[gnomon_gate](../04_Dialogue_Database/gnomon_gate.md)/greet 7번 「레오닉은 계약을 끝냈어요. 빌린 눈도 없이 그 문을 언제까지…」: `leonic_pact_broken`<br>[gnomon_gate](../04_Dialogue_Database/gnomon_gate.md)/greet 8번 「(정문은 두고 하수로로 간다. 그루샥이 그려 준 지도가 있다)」: `greyear_tunnel_map`<br>[gnomon_gate](../04_Dialogue_Database/gnomon_gate.md)/leonic 1번 「(오드릭에게) 열 명 이름, 직접 적었잖아요. 따님한테 보여…」: `odric_wrote_names`<br>[gnomon_gate](../04_Dialogue_Database/gnomon_gate.md)/leonic 3번 「(오드릭에게) 당신도 저 열을 더는 세고 싶지 않잖아요. 레…」: (`odric_waits` 또는 `odric_shaken`)<br>[gnomon_gate](../04_Dialogue_Database/gnomon_gate.md)/leonic 4번 「레오닉, 아버지가 하던 대로 해요. 이번엔 당신이 고르고요.」: `leonic_dark`<br>[lm_dariya_calledan](../04_Dialogue_Database/lm_dariya_calledan.md)/greet 2번 「유스는… 좀 어때요?」: `lm_sand_burned`<br>[sq_corbin](../04_Dialogue_Database/sq_corbin.md)/greet 1번 「둔칸이 전해 달래요.」: `dn_bro`<br>[sq_corbin](../04_Dialogue_Database/sq_corbin.md)/duncan 1번 「하루장터에서 일해요. 품삯은 받아 줬고, 이제 당신한테 온대…」: `dn_done`<br>[sq_feren](../04_Dialogue_Database/sq_feren.md)/greet 1번 「(봉한 상자를 건넨다) 오데트가 보냈어요.」: [소지품: sealed_box]<br>[sq_feren](../04_Dialogue_Database/sq_feren.md)/greet 2번 「(반지를 건넨다) 오데트가 보냈어요.」: [소지품: odette_ring]<br>[sq_feren](../04_Dialogue_Database/sq_feren.md)/say 1번 「오데트도 그랬어요. '늦은 건 너야'라고 전하래요.」: `rw_sent` 그리고 꺼짐(`rw_own`)<br>[sq_feren](../04_Dialogue_Database/sq_feren.md)/years 1번 「오데트는 당신을 기다리면서 자기 하루를 다 팔았어요.」: `rw_met`<br>[sq_feren](../04_Dialogue_Database/sq_feren.md)/ring 1번 「흰 아침이었대요. 새가 스무 마리쯤, 빵 냄새가 나는.」: (`rw_told` 또는 `bx_opened`)<br>[sq_feren](../04_Dialogue_Database/sq_feren.md)/ring 2번 「기다리지 말래요.」: `rw_own`<br>[sq_gatekeeper](../04_Dialogue_Database/sq_gatekeeper.md)/name 1번 「여관 숙박부에 당신 이야기가 있어요.」: (`lc_hint_gate` 또는 `lc_book`)<br>[sq_gatekeeper](../04_Dialogue_Database/sq_gatekeeper.md)/closed 3번 「여관 숙박부에 당신 이야기가 있어요.」: (`lc_hint_gate` 또는 `lc_book`)<br>[sq_haslow](../04_Dialogue_Database/sq_haslow.md)/greet 1번 「마리엘이 전해 달래요. 문은 아직 빨갛다고.」: `wn_grandpa`<br>[sq_haslow](../04_Dialogue_Database/sq_haslow.md)/red 1번 「(잿개울의 빨간 문을 봤다고 말한다)」: (`wn_home` 또는 `wn_done`)<br>[sq_haslow](../04_Dialogue_Database/sq_haslow.md)/truth 1번 「딸이 하나 있어요. 위니. 신발을 늘 바꿔 신어요.」: `wn_done`<br>[st_last_march_square](../04_Dialogue_Database/st_last_march_square.md)/greet 1번 「몇이나 왔습니까?」: `march_lamp_6` |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## UC-007 왕도 칼레단: 잠긴 물건 26개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-007 |
| 목적 | 왕도 칼레단: 잠긴 물건 26개 |
| 시작 조건 | 왕도 칼레단 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `ca_clay_chest` 칸 85,119: DC 20.0<br>`ca_forge_chest` 칸 83,43: DC 20.0<br>`ca_knights_chest` 칸 138,41: DC 20.0<br>`ca_devil_chest` 칸 150,30: DC 20.0<br>`alley_chest` 칸 52,70: DC 15.0<br>`garden_chest` 칸 104,125: DC 15.0<br>`inn_guest_chest` 칸 217,10: DC 15.0<br>`teven_chest` 칸 205,56: DC 15.0<br>`archive_strongbox` 칸 106,14: DC 20.0<br>`librarian_chest` 칸 219,107: DC 15.0<br>`float_chest` 칸 252,4: DC 15.0<br>`roof_chest` 칸 278,27: DC 20.0<br>`ch_weaver_chest` 칸 11,124: DC 10.0<br>`ch_manor_box` 칸 19,68: DC 15.0<br>`ch_singer_case` 칸 42,82: DC 10.0<br>`ch_clerk_box` 칸 37,42: DC 15.0<br>`ch_dowry` 칸 46,42: DC 15.0<br>`ch_palace_coffer` 칸 86,36: DC 20.0<br>`ch_tax_box` 칸 72,16: DC 20.0<br>`ch_court_shelf` 칸 82,16: DC 15.0<br>`ch_star_box` 칸 135,14: DC 15.0<br>`ch_vestry` 칸 149,14: DC 10.0<br>`ch_apoth_drawer` 칸 101,52: DC 15.0<br>`ch_printer_till` 칸 107,80: DC 10.0<br>`ch_tavern_till` 칸 86,114: DC 10.0<br>`ch_armorer_chest` 칸 138,99: DC 20.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/calledan.json:822` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## UC-008 숲속 캠프: 조건이 없으면 보이지 않아야 할 말 6개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-008 |
| 목적 | 숲속 캠프: 조건이 없으면 보이지 않아야 할 말 6개 |
| 시작 조건 | 숲속 캠프. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [recruit_iren_camp](../04_Dialogue_Database/recruit_iren_camp.md)/greet 2번 「같이 가요. 이번엔 걸어야 할 줄도 없잖아요.」: [마음이 상함(호감 0 미만): iren]<br>[recruit_iren_camp](../04_Dialogue_Database/recruit_iren_camp.md)/why 1번 「같이 가요. 이번엔 걸어야 할 줄도 없잖아요.」: [마음이 상함(호감 0 미만): iren]<br>[recruit_orso_camp](../04_Dialogue_Database/recruit_orso_camp.md)/sold 2번 「안 팔아.」: [마음이 상함(호감 0 미만): orso]<br>[recruit_sayra](../04_Dialogue_Database/recruit_sayra.md)/greet 2번 「그 장갑, 벗어 봐.」: `sayra_glove`<br>[recruit_sayra](../04_Dialogue_Database/recruit_sayra.md)/morning 2번 「이제 같이 갈래?」: [마음이 상함(호감 0 미만): sayra]<br>[recruit_sayra](../04_Dialogue_Database/recruit_sayra.md)/tell_after 2번 「그럼 가까이 있어.」: [마음이 상함(호감 0 미만): sayra] |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [숲속 캠프](../02_World_and_Maps/camp.md) |

## UC-009 숯굽는 숲: 조건이 없으면 보이지 않아야 할 말 14개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-009 |
| 목적 | 숯굽는 숲: 조건이 없으면 보이지 않아야 할 말 14개 |
| 시작 조건 | 숯굽는 숲. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [cw_captain](../04_Dialogue_Database/cw_captain.md)/greet 3번 「썰매에서 장갑을 봤어. 마흔 켤레.」: `cw_mittens`<br>[cw_captain](../04_Dialogue_Database/cw_captain.md)/greet 4번 「숯광이 비었을 텐데. 내려가 봤나?」: `cw_free`<br>[cw_captain](../04_Dialogue_Database/cw_captain.md)/bargain 2번 「(벙어리장갑의 엄지 하나를 풀어 준다)」: `cw_hands`<br>[cw_captain](../04_Dialogue_Database/cw_captain.md)/doubt 2번 「숯광은 벌써 비었어. 셈을 다시 해.」: `cw_free`<br>[cw_captain](../04_Dialogue_Database/cw_captain.md)/threat 4번 「사흘 뒤 일은 사흘 뒤에 생각해. 지금은 짐을 싸고.」: `suggested`<br>[cw_gate](../04_Dialogue_Database/cw_gate.md)/greet 2번 「북쪽 겨울 이야기를 하러 왔어.」: `cw_mittens`<br>[cw_jailer](../04_Dialogue_Database/cw_jailer.md)/greet 5번 「(병사의 얼굴로 하품을 한다) 교대. 올라가.」: `disguised`<br>[cw_mago](../04_Dialogue_Database/cw_mago.md)/slain 1번 「북쪽에 저들의 아이들이 있어요. 벙어리장갑을 봤어요.」: `cw_mittens`<br>[cw_ogre](../04_Dialogue_Database/cw_ogre.md)/greet 1번 「(보급품 한 꾸러미를 통째로 내민다)」: [소지품: supply_pack]<br>[cw_ogre](../04_Dialogue_Database/cw_ogre.md)/why 1번 「(보급품 한 꾸러미를 내민다)」: [소지품: supply_pack]<br>[cw_ogre](../04_Dialogue_Database/cw_ogre.md)/free 2번 「저 아래 사람들 좀 지켜 줄래? 거기 밥 있어.」: `cw_ogre_fed`<br>[cw_rud](../04_Dialogue_Database/cw_rud.md)/how 2번 「간수는 이제 신경 쓰지 않아도 돼요.」: `cw_jailer_gone`<br>[cw_tobi](../04_Dialogue_Database/cw_tobi.md)/greet 1번 「벤노가 빵 말고 다른 것도 전해 달래. 이제 나와도 된다고.」: `cw_tobi_known`<br>[cw_tobi](../04_Dialogue_Database/cw_tobi.md)/greet 3번 「고블린은 다 갔어.」: (`cw_drove` 또는 `dead_cw_captain`) |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## UC-010 숯굽는 숲: 잠긴 물건 1개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-010 |
| 목적 | 숯굽는 숲: 잠긴 물건 1개 |
| 시작 조건 | 숯굽는 숲 |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `captain_chest` 칸 12,16: DC 15.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/charcoal_wood.json:368` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## UC-011 종골: 조건이 없으면 보이지 않아야 할 말 19개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-011 |
| 목적 | 종골: 조건이 없으면 보이지 않아야 할 말 19개 |
| 시작 조건 | 종골. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [db_hagen](../04_Dialogue_Database/db_hagen.md)/greet 1번 「오다가 마을 사람들 앞에서 말했어요. 수문을 닫은 건 자기라…」: `db_oda_confessed`<br>[db_hagen](../04_Dialogue_Database/db_hagen.md)/greet 2번 「(편지를 읽어 준다) 답장이 왔어요. '미안해요.'」: `db_letter` 그리고 꺼짐(`db_oda_confessed`)<br>[db_hagen](../04_Dialogue_Database/db_hagen.md)/greet 4번 「위에 백서른 명이 살아 있어요. 당신이 벌어 준 시간으로요.」: `db_doorways`<br>[db_hagen](../04_Dialogue_Database/db_hagen.md)/greet 7번 「(종소리를 입으로 받는다. 한 음 낮게, 길게. 끝나는 소리…」: ([직업: bard] 또는 [배경: entertainer] 또는 [숙련: performance]) 그리고 꺼짐(`tl_last_note_said`)<br>[db_hagen](../04_Dialogue_Database/db_hagen.md)/pull 3번 「(추를 두 팔로 안아 버틴다)」: ([직업: barbarian] 또는 [직업: monk] 또는 [종족: half_orc] 또는 [종족: dragonborn]) 그리고 꺼짐(`tl_hold_said`)<br>[db_lasko](../04_Dialogue_Database/db_lasko.md)/greet 3번 「당신 아버지, 아무것도 안 훔쳤어. 여기 적혀 있어.」: (`db_ledger` 또는 `db_letter`)<br>[db_lasko](../04_Dialogue_Database/db_lasko.md)/greet 8번 「라스코, 물 밑 일은 같이 하자. 몫은 셋으로 나누고.」: `charmed`<br>[db_lasko](../04_Dialogue_Database/db_lasko.md)/again 1번 「아버지 일로 왔어. 당신이 직접 읽어. 안 훔쳤다고 적혀 있…」: (`db_ledger` 또는 `db_letter`)<br>[db_lasko](../04_Dialogue_Database/db_lasko.md)/when 2번 「도둑 아니었어. 여기, 읽어 봐.」: (`db_ledger` 또는 `db_letter`)<br>[db_lasko](../04_Dialogue_Database/db_lasko.md)/after 1번 「당신 아버지 일이야. (글을 보여 준다)」: (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_lasko_cleared`)<br>[db_oda](../04_Dialogue_Database/db_oda.md)/greet 4번 「(적힌 글을 내민다) 이 글씨, 누구 건지 아시죠?」: (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)<br>[db_oda](../04_Dialogue_Database/db_oda.md)/greet 6번 「저도 마을에서 고맙다는 말깨나 들어 봤어요. 듣기 싫은 것도…」: ([배경: village_champion] 또는 [배경: haunted] 또는 [직업: bard]) 그리고 꺼짐(`tl_hero_said`)<br>[db_oda](../04_Dialogue_Database/db_oda.md)/again 2번 「이것 좀 보세요. 아는 글씨죠?」: (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)<br>[db_oda](../04_Dialogue_Database/db_oda.md)/truth 5번 「여기서는 거짓말이 안 나와요. 그러니까 이 자리에서, 다들 …」: `truth`<br>[db_oda](../04_Dialogue_Database/db_oda.md)/quiet 1번 「조용해졌으니 물을게요. 이 글씨, 아시죠?」: (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)<br>[db_pim](../04_Dialogue_Database/db_pim.md)/greet 2번 「레나 아주머니 가게는?」: `dead_renna`<br>[db_pim_bell](../04_Dialogue_Database/db_pim_bell.md)/greet 3번 「(라스코에게 넘긴다. 청동값은 제대로 받는다)」: (`db_salvage_deal` 또는 `db_salvage_bought` 또는 `db_salvage_cowed`)<br>[db_renna](../04_Dialogue_Database/db_renna.md)/greet 3번 「(문패를 건넨다) 종탑에 있던 거예요.」: `db_nameplates` 그리고 꺼짐(`db_plates_given`)<br>[db_renna](../04_Dialogue_Database/db_renna.md)/calm 2번 「(문패를 건넨다) 이거, 주인이 있을 것 같아서요.」: `db_nameplates` 그리고 꺼짐(`db_plates_given`) |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [종골](../02_World_and_Maps/drowned_bells.md) |

## UC-012 종골: 잠긴 물건 9개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-012 |
| 목적 | 종골: 잠긴 물건 9개 |
| 시작 조건 | 종골 |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `db_hag_chest` 칸 77,29: DC 15.0<br>`quarry_chest` 칸 15,5: DC 15.0<br>`street_chest` 칸 27,42: DC 15.0<br>`vault_door` 칸 184,32: DC 20.0<br>`founder_chest` 칸 184,30: DC 0.0<br>`ringer_locker` 칸 216,9: DC 25.0<br>`db_oda_chest` 칸 40,11: DC 15.0<br>`db_sunk_box_1` 칸 30,35: DC 15.0<br>`db_sunk_box_3` 칸 49,48: DC 10.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/drowned_bells.json:195` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [종골](../02_World_and_Maps/drowned_bells.md) |

## UC-013 언덕길: 조건이 없으면 보이지 않아야 할 말 14개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-013 |
| 목적 | 언덕길: 조건이 없으면 보이지 않아야 할 말 14개 |
| 시작 조건 | 언덕길. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=ember_road --level=3 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md)/greet 1번 「메라가 안부 전하래요. 죽 남았다고.」: `kiln_message`<br>[ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md)/greet 3번 「재로 물들인 망토면… 에셀모어 기사들이죠?」: `ashcloak_heraldry`<br>[ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md)/greet 4번 「[토르방] 그 망토. 일곱째 관문에서 봤다.」: [동행: torvan]<br>[ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md)/vesperon 1번 「이세른, 괜찮아요? 펜 떨어뜨렸어요.」: [동행: isern]<br>[ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md)/decide 2번 「당신도 쏘기 싫잖아요. 활 내리고 다른 길을 같이 찾아요.」: `ashcloak_reluctant`<br>[ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md)/decide 3번 「저는 이 힘을 안 썼어요. 쓰라고 부를 때도요. 앞으로도 안…」: `mark_refused_1`<br>[ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md)/decide 6번 「활이 무겁죠. 내려도 돼요.」: `suggested`<br>[beast_den_alpha](../04_Dialogue_Database/beast_den_alpha.md)/greet 1번 「골짜기의 늑대가 말했어. 여기 안 깬 아이가 있다고.」: `den_pup_known`<br>[beast_den_alpha](../04_Dialogue_Database/beast_den_alpha.md)/greet 2번 「그 아이, 언제부터 이랬어?」: `animals`<br>[recruit_isern_wagon](../04_Dialogue_Database/recruit_isern_wagon.md)/greet 1번 「이 계산서도 거기서 나온 거예요?」: `wreck_calc_found`<br>[recruit_isern_wagon](../04_Dialogue_Database/recruit_isern_wagon.md)/stranger 1번 「이 계산서도 거기서 나온 거예요?」: `wreck_calc_found`<br>[recruit_isern_wagon](../04_Dialogue_Database/recruit_isern_wagon.md)/calc 2번 「표석에서 지어낸 말, 미안했어요. 같이 가요.」: [마음이 상함(호감 0 미만): isern] 그리고 `isern_lied`<br>[recruit_isern_wagon](../04_Dialogue_Database/recruit_isern_wagon.md)/calc 3번 「같이 가요. 못 믿겠으면 내 말은 다 받아 적어요.」: [마음이 상함(호감 0 미만): isern] 그리고 꺼짐(`isern_lied`)<br>[sq_rund](../04_Dialogue_Database/sq_rund.md)/ask 3번 「(치유 물약을 건넨다)」: [소지품: potion_of_healing] |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [언덕길](../02_World_and_Maps/ember_road.md) |

## UC-014 언덕길: 잠긴 물건 2개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-014 |
| 목적 | 언덕길: 잠긴 물건 2개 |
| 시작 조건 | 언덕길 |
| 빠른 시작 | `godot --path . -- --map=ember_road --level=3 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `wagon_strongbox` 칸 66,31: DC 10.0<br>`gorge_strongbox` 칸 70,40: DC 15.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/ember_road.json:670` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [언덕길](../02_World_and_Maps/ember_road.md) |

## UC-015 얼어붙은 여울: 조건이 없으면 보이지 않아야 할 말 15개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-015 |
| 목적 | 얼어붙은 여울: 조건이 없으면 보이지 않아야 할 말 15개 |
| 시작 조건 | 얼어붙은 여울. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [ff_hruna](../04_Dialogue_Database/ff_hruna.md)/family 3번 「벽 안쪽에 뜨거운 것이 있어요. 밑에서부터 녹고 있어요.」: `ff_worm_seen` 그리고 꺼짐(`ff_worm_dead`)<br>[ff_hruna](../04_Dialogue_Database/ff_hruna.md)/family 4번 「얼음을 녹이던 것을 우리가 죽였어요.」: `ff_worm_dead`<br>[ff_hruna](../04_Dialogue_Database/ff_hruna.md)/doubt 2번 「아래쪽부터 열면 물이 먼저 빠져요. 아이가 제일 먼저 숨을 …」: `ff_order`<br>[ff_hruna](../04_Dialogue_Database/ff_hruna.md)/deal 1번 「왜 따뜻한지 알아냈어요. 벽 안쪽에 뜨거운 것이 자고 있어요.」: `ff_worm_seen`<br>[ff_iskil](../04_Dialogue_Database/ff_iskil.md)/why 1번 「바위에 그은 줄을 봤어. 열다섯 해 동안 한 번도 안 자랐더…」: `ff_tally`<br>[ff_karak](../04_Dialogue_Database/ff_karak.md)/deal 1번 「엄지가 두 개인 장갑은 누가 껴요?」: (`cw_mittens` 또는 `cw_truth`)<br>[ff_karak](../04_Dialogue_Database/ff_karak.md)/drove 1번 「엄지가 두 개인 장갑은 누가 껴요?」: (`cw_mittens` 또는 `cw_truth`)<br>[ff_mog](../04_Dialogue_Database/ff_mog.md)/greet 1번 「뭅 할머니가 너를 찾아.」: `ff_mup_asked`<br>[ff_mup](../04_Dialogue_Database/ff_mup.md)/greet 3번 「숯이 있으면 조금만 나눠 줘요.」: (`cw_deal` 또는 `cw_drove` 또는 `cw_sent_half`) 그리고 꺼짐(`ff_fuel`)<br>[ff_mup](../04_Dialogue_Database/ff_mup.md)/coal_no 1번 「(가진 숯을 불에 넣어 준다)」: [소지품: lump_of_coal] 그리고 꺼짐(`ff_gave_coal`)<br>[ff_mup](../04_Dialogue_Database/ff_mup.md)/coal_no 2번 「대장이라면… 카락이요?」: `dead_cw_captain` 그리고 꺼짐(`ff_mup_told`)<br>[ff_mup](../04_Dialogue_Database/ff_mup.md)/again 1번 「숯이 있으면 조금만 나눠 줘요.」: (`cw_deal` 또는 `cw_drove` 또는 `cw_sent_half`) 그리고 꺼짐(`ff_fuel`)<br>[ff_mup](../04_Dialogue_Database/ff_mup.md)/found 1번 「숯이 있으면 조금만 나눠 줘요.」: (`cw_deal` 또는 `cw_drove` 또는 `cw_sent_half`) 그리고 꺼짐(`ff_fuel`)<br>[ff_mup](../04_Dialogue_Database/ff_mup.md)/found2 1번 「숯이 있으면 조금만 나눠 줘요.」: (`cw_deal` 또는 `cw_drove` 또는 `cw_sent_half`) 그리고 꺼짐(`ff_fuel`)<br>[ff_mup](../04_Dialogue_Database/ff_mup.md)/spring 1번 「모그가 돌아왔어요.」: `ff_mog_home` 그리고 꺼짐(`ff_mup_paid`) |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## UC-016 얼어붙은 여울: 잠긴 물건 2개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-016 |
| 목적 | 얼어붙은 여울: 잠긴 물건 2개 |
| 시작 조건 | 얼어붙은 여울 |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `ff_white_dragon_chest` 칸 54,21: DC 15.0<br>`hoard_chest` 칸 6,5: DC 20.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/frozen_ford.json:410` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## UC-017 거인의 돌계단: 조건이 없으면 보이지 않아야 할 말 44개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-017 |
| 목적 | 거인의 돌계단: 조건이 없으면 보이지 않아야 할 말 44개 |
| 시작 조건 | 거인의 돌계단. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=9 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [gs_borun](../04_Dialogue_Database/gs_borun.md)/whom 2번 「꼭대기에 폭풍 거인이 있어요. 당신이 말한 그 사람 같아요.」: `gs_vesna_met`<br>[gs_borun](../04_Dialogue_Database/gs_borun.md)/wind 2번 「바람이 아니에요. 누가 손으로 밀었어요.」: `gs_pushed` 그리고 꺼짐(`gs_vesna_met`)<br>[gs_borun](../04_Dialogue_Database/gs_borun.md)/golem 2번 「단에 묘비가 섞여 있어요.」: `gs_graves` 그리고 꺼짐(`gs_graves_told`)<br>[gs_borun](../04_Dialogue_Database/gs_borun.md)/again 3번 「꼭대기에 베스나가 있어요. 당신을 기다리는 게 아니라, 말리…」: `gs_vesna_met`<br>[gs_borun](../04_Dialogue_Database/gs_borun.md)/again 4번 「단에 묘비가 섞여 있어요.」: `gs_graves` 그리고 꺼짐(`gs_graves_told`)<br>[gs_borun](../04_Dialogue_Database/gs_borun.md)/again 5번 「사천백 년이 걸려요. 위다가 셈을 해 봤어요.」: (`gs_sums` 또는 `gs_sums_told`)<br>[gs_borun](../04_Dialogue_Database/gs_borun.md)/again 6번 「그 해는 하늘에 걸린 게 아니에요. 칼레단에서 누가 붙들고 …」: `gs_needle`<br>[gs_borun](../04_Dialogue_Database/gs_borun.md)/stop 1번 「맨 위 세 단만 마저 놓아요. 그 위에 옆자리가 있어요.」: `gs_vesna_met`<br>[gs_borun](../04_Dialogue_Database/gs_borun.md)/stopped 1번 「꼭대기에 베스나가 있어요. 당신을 말리려고요.」: `gs_vesna_met` 그리고 꺼짐(`gs_borun_knows`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/floor 4번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_goat`<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/floor 5번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/floor 6번 「그럼 표결합시다.」: `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/again 4번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_goat`<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/again 5번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/again 6번 「그럼 표결합시다.」: `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/lion_y 4번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_goat`<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/lion_y 5번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/lion_y 6번 「그럼 표결합시다.」: `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/lion_n 4번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_goat`<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/lion_n 5번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/lion_n 6번 「그럼 표결합시다.」: `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/goat 1번 「(양배추를 내민다)」: [소지품: cabbage]<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/goat 2번 「(사과를 내민다)」: [소지품: red_apple]<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/goat_y 4번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_goat`<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/goat_y 5번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/goat_y 6번 「그럼 표결합시다.」: `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/goat_n 4번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_goat`<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/goat_n 5번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/goat_n 6번 「그럼 표결합시다.」: `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/dragon_y 4번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_goat`<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/dragon_y 5번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/dragon_y 6번 「그럼 표결합시다.」: `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/dragon_n 4번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_goat`<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/dragon_n 5번 「그럼 표결합시다.」: `gs_vote_lion` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_goat`)<br>[gs_chimera](../04_Dialogue_Database/gs_chimera.md)/dragon_n 6번 「그럼 표결합시다.」: `gs_vote_goat` 그리고 `gs_vote_dragon` 그리고 꺼짐(`gs_vote_lion`)<br>[gs_golem](../04_Dialogue_Database/gs_golem.md)/order 4번 「아래부터, 빈자리부터 채워.」: (`gs_order` 또는 `gs_borun_knows`)<br>[gs_golem](../04_Dialogue_Database/gs_golem.md)/right 1번 「(지켜본다)」: (`gs_vesna_yes` 또는 `dead_gs_vesna`)<br>[gs_vesna](../04_Dialogue_Database/gs_vesna.md)/push 2번 「당신을 위해서 쌓는 거예요.」: `gs_borun_why`<br>[gs_vesna](../04_Dialogue_Database/gs_vesna.md)/down 1번 「당신을 위해서 쌓는 거예요.」: `gs_borun_why`<br>[gs_vesna](../04_Dialogue_Database/gs_vesna.md)/down 2번 「당신이 단을 미는 걸 그 사람도 알아요.」: (`gs_borun_knows` 또는 `gs_pushed`)<br>[gs_vesna](../04_Dialogue_Database/gs_vesna.md)/again 1번 「당신을 위해서 쌓는 거예요.」: `gs_borun_why`<br>[gs_vesna](../04_Dialogue_Database/gs_vesna.md)/again 2번 「당신이 단을 미는 걸 그 사람도 알아요.」: (`gs_borun_knows` 또는 `gs_pushed`)<br>[gs_wida](../04_Dialogue_Database/gs_wida.md)/again 1번 「줄을 되찾았어요.」: `gs_rope` 그리고 (`gs_nest_ok` 또는 `dead_gs_three`) 그리고 꺼짐(`gs_wida_paid`)<br>[gs_wida](../04_Dialogue_Database/gs_wida.md)/again 2번 「맨 위에서 누가 밀어 떨어뜨리고 있어요.」: `gs_vesna_met` |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## UC-018 거인의 돌계단: 잠긴 물건 2개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-018 |
| 목적 | 거인의 돌계단: 잠긴 물건 2개 |
| 시작 조건 | 거인의 돌계단 |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=9 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `gs_red_dragon_chest` 칸 54,73: DC 20.0<br>`nest_hoard` 칸 31,46: DC 20.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/giant_stair.json:145` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## UC-019 해시계탑: 조건이 없으면 보이지 않아야 할 말 43개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-019 |
| 목적 | 해시계탑: 조건이 없으면 보이지 않아야 할 말 43개 |
| 시작 조건 | 해시계탑. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [bruna_high_priest](../04_Dialogue_Database/bruna_high_priest.md)/greet 1번 「양조장 이름이 뭐였죠?」: `bruna_told_brewery`<br>[iren_last](../04_Dialogue_Database/iren_last.md)/greet 2번 「흰 천을 벗은 날 이미 골랐잖아요. 깜빡이는 별, 같이 봐요.」: `iren_turned`<br>[iren_last](../04_Dialogue_Database/iren_last.md)/greet 3번 「하스킨 씨는 손녀를 봤을 거예요. 당신이 보내 줘서. 당신도…」: `iren_let_one_go`<br>[iren_last](../04_Dialogue_Database/iren_last.md)/greet 4번 「해는 내가 잡아요. 말해 봐요. 살고 싶어요?」: `act3_claimed_seat`<br>[iren_last](../04_Dialogue_Database/iren_last.md)/greet 5번 「우리도 왕의 편이에요. 왕의 곁에 서요.」: `act3_sided_with_vesperon`<br>[isern_maren](../04_Dialogue_Database/isern_maren.md)/greet 1번 「(이세른이 마렌 앞에 선다)」: [동행: isern]<br>[isern_maren](../04_Dialogue_Database/isern_maren.md)/greet 2번 「(먼저 와 있던 이세른에게 다가간다)」: `isern_left`<br>[isern_maren](../04_Dialogue_Database/isern_maren.md)/isern 1번 「계산을 뒤집어요, 이세른.」: `isern_memory_restored`<br>[isern_maren](../04_Dialogue_Database/isern_maren.md)/isern 2번 「기억이 없어도 식은 눈앞에 있잖아요. 뒤집어 봐요.」: `isern_letter_burned`<br>[isern_maren](../04_Dialogue_Database/isern_maren.md)/isern 4번 「왕과는 얘기가 끝났어요. 당신 자리는 그쪽이에요.」: `bargain_for_isern`<br>[last_bell](../04_Dialogue_Database/last_bell.md)/greet 1번 「(해가 지게 둔다)」: `act3_vesperon_fell`<br>[last_bell](../04_Dialogue_Database/last_bell.md)/greet 2번 「(해가 지게 둔다. 늙은 왕이 이름을 읽는다)」: `act3_vesperon_yielded`<br>[last_bell](../04_Dialogue_Database/last_bell.md)/greet 3번 「(해를 잡는다)」: `act3_claimed_seat` 그리고 `mark_spread_3`<br>[last_bell](../04_Dialogue_Database/last_bell.md)/greet 4번 「(손을 뻗는다. 닿지 않는다. 해가 지게 둔다)」: `act3_claimed_seat` 그리고 꺼짐(`mark_spread_3`)<br>[last_bell](../04_Dialogue_Database/last_bell.md)/greet 5번 「(왕과 함께 당긴다)」: `act3_sided_with_vesperon`<br>[last_bell](../04_Dialogue_Database/last_bell.md)/greet 6번 「(이세른의 계산대로, 지는 해를 브루나에게 보낸다)」: `bruna_mantle_taken` 그리고 `isern_reversed_calc`<br>[sayra_last](../04_Dialogue_Database/sayra_last.md)/greet 2번 「이번엔 놓지 마. 쏘지 말고, 내 손을 잡아.」: `sayra_let_go_revealed`<br>[spare_anchor](../04_Dialogue_Database/spare_anchor.md)/greet 1번 「[이렌] 이렌. 저 빛 속에 서 줘요.」: [동행: iren]<br>[spare_anchor](../04_Dialogue_Database/spare_anchor.md)/greet 2번 「[이세른] 이세른. 저 자리를 맡아 줘요.」: [동행: isern]<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/greet 1번 「정원에서 당신 말을 끝까지 들었어요. 이번엔 당신 차례예요.」: `vesperon_heard_out`<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/greet 3번 「내 답은 정원에서랑 같아요. 당신을 막으러 왔어요.」: `vesperon_defied`<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/greet 5번 「그 손 내려요. 심지는 내 손에 있어요. 해는 내가 잡을게요.」: `knows_wick` 그리고 `mark_spread_3`<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q1 1번 「리네가 자라고 싶대요. 다섯 살은 이제 그만하고 싶다고요. …」: `torvan_daughter_woken`<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q1 2번 「테반이 전해 달랬어요. 울어도 된다고.」: `first_anchor_cut`<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q1 3번 「백마흔 해 동안 이름을 읽었다고 했죠. 끝난 이름만 읽을 수…」: `vesperon_heard_out`<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q1 4번 「[토르방] (토르방이 앞으로 나온다) 다섯 살 그대로라고 했…」: `bargain_for_torvan` 그리고 [동행: torvan]<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q1 5번 「[이렌] (이렌이 숨을 한 번 고른다) 저를 첫 번째로 고쳐…」: `bargain_for_iren` 그리고 [동행: iren]<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q2 1번 「(하스트의 인장이 찍힌 판결문을 편다) 왕은 백성의 끝을 세…」: `lg_verdict` 그리고 `lg_verdict_sealed` 그리고 꺼짐(`lg_sold`)<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q2 2번 「(로엔의 판결문을 편다) 왕은 백성의 끝을 세금이라 부를 수…」: `lg_verdict` 그리고 꺼짐(`lg_verdict_sealed`) 그리고 꺼짐(`lg_sold`)<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q2 3번 「쉼터에서 깨어난 사람들이 벌써 치렀어요. 아파도 살고 싶대요…」: `house_kept_freed`<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q2 4번 「이렌이 당신 대신 물어봤어요, 몇이나 원했느냐고. 그 많은 …」: `iren_withdrew`<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q2 5번 「(페넬의 장부를 편다) 여기 다 적혀 있어요. 값은 벌써 나…」: `fenel_ledger_given`<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q2 6번 「우리는 우리 중 누구도 닻으로 내주지 않았어요. 당신은 당신…」: `anchors_left`<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q2 7번 「[브루나] (브루나가 뜨거운 손을 든다) 내가 치를게요, 이…」: `bruna_mantle_taken` 그리고 [동행: bruna]<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q3 1번 「(손을 펴 보인다) 당신이 내민 손, 세 번 다 뿌리쳤어요.…」: `mark_refused_1` 그리고 `mark_refused_2` 그리고 `mark_refused_3`<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q3 2번 「(광장에서 글 읽는 소리가 올라온다) 들려요? 하스트 판사예…」: `lg_judge_free` 그리고 `lg_home`<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q3 3번 「당신한테 온 편지가 여섯 통 있어요. 부치지도 못한 거예요.…」: `tl_roen_letters`<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q3 4번 「(이름을 적은 책을 편다. 줄이 모두 그어져 있다) 내가 끝…」: [이름의 책: read]<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/q3 5번 「이름의 책 마지막 장이 비어 있었죠. 나는 거기 쓸 이름을 …」: [이름의 책: none] 그리고 `read_book_of_names`<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/weigh 1번 「(그의 손이 내려오기를 기다린다)」: (`king_q1` 또는 `king_q2`) 그리고 (`king_q2` 또는 `king_q3`) 그리고 (`king_q1` 또는 `king_q3`)<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/weigh 2번 「(왜 끝나야 하는지, 그 답만 닿았다. 칼을 뽑는다)」: `king_q1` 그리고 꺼짐(`king_q2`) 그리고 꺼짐(`king_q3`)<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/weigh 3번 「(누가 값을 치르는지, 그 답만 닿았다. 칼을 뽑는다)」: 꺼짐(`king_q1`) 그리고 `king_q2` 그리고 꺼짐(`king_q3`)<br>[vesperon_last](../04_Dialogue_Database/vesperon_last.md)/weigh 4번 「(무엇이 다른지, 그 답만 닿았다. 칼을 뽑는다)」: 꺼짐(`king_q1`) 그리고 꺼짐(`king_q2`) 그리고 `king_q3` |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [해시계탑](../02_World_and_Maps/gnomon.md) |

## UC-020 해시계탑: 잠긴 물건 1개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-020 |
| 목적 | 해시계탑: 잠긴 물건 1개 |
| 시작 조건 | 해시계탑 |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `king_chest` 칸 118,42: DC 20.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/gnomon.json:478` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [해시계탑](../02_World_and_Maps/gnomon.md) |

## UC-021 회색귀 옛 굴: 조건이 없으면 보이지 않아야 할 말 8개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-021 |
| 목적 | 회색귀 옛 굴: 조건이 없으면 보이지 않아야 할 말 8개 |
| 시작 조건 | 회색귀 옛 굴. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=greyear_warren --level=7 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md)/greet 2번 「새끼들을 옮길 수 있을까?」: `gw_know_kids` 그리고 꺼짐(`gw_kids_moved`)<br>[gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md)/greet2 1번 「새끼들을 옮길 수 있을까?」: `gw_know_kids` 그리고 꺼짐(`gw_kids_moved`)<br>[gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md)/carry 1번 「끊었어. 옮기자.」: `gw_roots_cut`<br>[gw_mother](../04_Dialogue_Database/gw_mother.md)/greet 2번 「새끼들은 벌써 데려갔어. 네 품은 비었어.」: `gw_kids_moved`<br>[gw_mother](../04_Dialogue_Database/gw_mother.md)/why 1번 「꿈이 셋밖에 안 남았다던데. '조금' 먹었다고?」: `gw_dreams_running_out`<br>[gw_mother](../04_Dialogue_Database/gw_mother.md)/why 5번 「뿌리 끝이 하얗게 말랐네. 배부른 게 아니라 굶고 있잖아.」: ([직업: druid] 또는 [직업: ranger] 또는 [직업: warlock]) 그리고 꺼짐(`tl_taste_said`)<br>[gw_pib](../04_Dialogue_Database/gw_pib.md)/greet 3번 「(뿌리를 끊었다) 가자. 우물방으로.」: `gw_roots_cut`<br>[gw_pib_after](../04_Dialogue_Database/gw_pib_after.md)/greet 2번 「다른 애들 이름은 정했어?」: `bell_4` 그리고 꺼짐(`gw_pups_named`) |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |

## UC-022 회색귀 옛 굴: 잠긴 물건 4개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-022 |
| 목적 | 회색귀 옛 굴: 잠긴 물건 4개 |
| 시작 조건 | 회색귀 옛 굴 |
| 빠른 시작 | `godot --path . -- --map=greyear_warren --level=7 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `gw_green_dragon_chest` 칸 29,25: DC 15.0<br>`terrace_chest` 칸 136,4: DC 15.0<br>`gallery_chest` 칸 236,7: DC 10.0<br>`well_box` 칸 173,16: DC 15.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/greyear_warren.json:266` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |

## UC-023 고갯길: 잠긴 물건 1개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-023 |
| 목적 | 고갯길: 잠긴 물건 1개 |
| 시작 조건 | 고갯길 |
| 빠른 시작 | `godot --path . -- --map=high_pass --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `nest_chest` 칸 18,25: DC 15.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/high_pass.json:82` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [고갯길](../02_World_and_Maps/high_pass.md) |

## UC-024 저녁의 집 본원: 조건이 없으면 보이지 않아야 할 말 16개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-024 |
| 목적 | 저녁의 집 본원: 조건이 없으면 보이지 않아야 할 말 16개 |
| 시작 조건 | 저녁의 집 본원. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=7 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [abbess_serei](../04_Dialogue_Database/abbess_serei.md)/greet 1번 「치료를 받을 수 있다면서요.」: `house_cure_offered`<br>[abbess_serei](../04_Dialogue_Database/abbess_serei.md)/greet 2번 「이렌 경을 데려왔어요.」: `iren_recruited`<br>[abbess_serei](../04_Dialogue_Database/abbess_serei.md)/greet 4번 「[브루나] 그 목소리, 저도 들었어요.」: [동행: bruna]<br>[abbess_serei](../04_Dialogue_Database/abbess_serei.md)/greet 6번 「그걸 다, 진심으로 믿으세요?」: `serei_believes`<br>[abbess_serei](../04_Dialogue_Database/abbess_serei.md)/greet 8번 「종을 닦던 손이라면 저녁 기도의 마지막 구절도 아시겠네요.」: ([직업: cleric] 또는 [배경: acolyte] 또는 [숙련: religion]) 그리고 꺼짐(`tl_prayer_said`)<br>[abbess_serei](../04_Dialogue_Database/abbess_serei.md)/shelter 1번 「앞줄 분들, 닳고 있어요. 보이잖아요.」: `shelter_fading`<br>[abbess_serei](../04_Dialogue_Database/abbess_serei.md)/shelter 2번 「(바르탄에서 온 줄을 본다)」: `act1_refugees_given`<br>[abbess_serei](../04_Dialogue_Database/abbess_serei.md)/shelter 3번 「(줄 끝의 작은 형체들을 본다)」: `goblins_sold`<br>[abbess_serei](../04_Dialogue_Database/abbess_serei.md)/shelter 5번 「부엌에서 삼백 명 자리에 빵 마흔 개를 구워요. 아무도 배고…」: `house_bread_count`<br>[abbess_serei](../04_Dialogue_Database/abbess_serei.md)/shelter 9번 「(쉼터 명부를 펼친다) '수도로 보낼 것.' 왕한테 바칠 명…」: `shelter_ledger_taken`<br>[abbess_serei](../04_Dialogue_Database/abbess_serei.md)/shelter 11번 「'닫아 주소서.' 마지막 말은 그거예요. 문을 연 채로 두면…」: `serei_forgot_prayer` 그리고 꺼짐(`tl_breath_said`)<br>[abbess_serei](../04_Dialogue_Database/abbess_serei.md)/shelter 12번 「숨이 들어가기만 하고 안 나오네요. 이건 쉬는 게 아니에요.…」: [직업: monk] 그리고 꺼짐(`tl_monk_said`)<br>[house_waiting](../04_Dialogue_Database/house_waiting.md)/greet 3번 「앞줄 사람들은 닳고 있어요. 팔 건너로 손이 보여요.」: (`house_saw_rows` 또는 `shelter_fading` 또는 `house_truth_seen`)<br>[house_waiting](../04_Dialogue_Database/house_waiting.md)/truth 1번 「여기서는 말할 사람이 있잖아요.」: `waiting_known`<br>[iren_hospice](../04_Dialogue_Database/iren_hospice.md)/truth 3번 「하스킨 씨 손은 놓았잖아요. 놓아도 된다는 걸 당신은 알아요.」: `iren_let_one_go`<br>[orel_letters](../04_Dialogue_Database/orel_letters.md)/greet 1번 「(묶음을 푼다)」: (`serei_went_down` 또는 `dead_serei` 또는 `house_seized` 또는 `house_kept_freed` 또는 `house_protected`) |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## UC-025 저녁의 집 본원: 잠긴 물건 5개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-025 |
| 목적 | 저녁의 집 본원: 잠긴 물건 5개 |
| 시작 조건 | 저녁의 집 본원 |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=7 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `he_pilgrims_chest` 칸 34,88: DC 15.0<br>`main_gate` 칸 82,118: DC 20.0<br>`sewer_grate` 칸 43,30: DC 20.0<br>`abbess_chest` 칸 116,62: DC 15.0<br>`dorm_cellar_box` 칸 117,114: DC 10.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/house_of_evening.json:323` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## UC-026 하루장터: 조건이 없으면 보이지 않아야 할 말 63개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-026 |
| 목적 | 하루장터: 조건이 없으면 보이지 않아야 할 말 63개 |
| 시작 조건 | 하루장터. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [lm_berge](../04_Dialogue_Database/lm_berge.md)/prize 4번 「다리야의 빚이요. 아무거나라고 했잖아요.」: `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`lm_market_freed`)<br>[lm_bern](../04_Dialogue_Database/lm_bern.md)/greet 1번 「(손톱을 보인다) 이런 걸 옮기시죠.」: `lm_nail`<br>[lm_bern](../04_Dialogue_Database/lm_bern.md)/greet 2번 「체질장에 다녀왔어요. 상을 봤고요.」: `lm_sift_seen`<br>[lm_bern](../04_Dialogue_Database/lm_bern.md)/told 3번 「베른, 혼자 말하라는 게 아니에요. 내가 옆에 서 있을게요.」: `charmed`<br>[lm_dariya](../04_Dialogue_Database/lm_dariya.md)/debt 3번 「모래를 뭘로 만드는지 알아요. 손 놓고, 앉아서 들어요.」: (`lm_nail` 또는 `lm_sift_seen` 또는 `lm_bern_told`)<br>[lm_dariya](../04_Dialogue_Database/lm_dariya.md)/again 1번 「(빚 장부를 건넨다)」: `lm_ledger` 그리고 꺼짐(`lm_dariya_free`)<br>[lm_rally_talk](../04_Dialogue_Database/lm_rally_talk.md)/start 1번 「(베른이 앞으로 나온다)」: `lm_bern_witness` 그리고 꺼짐(`dead_bern_sifter`)<br>[lm_rally_talk](../04_Dialogue_Database/lm_rally_talk.md)/start 2번 「체질장에 상이 열두 개 있어요. 셋은 비어 있고요. 다음은 …」: `lm_sift_seen`<br>[lm_rally_talk](../04_Dialogue_Database/lm_rally_talk.md)/start 3번 「(손톱을 들어 보인다) 이게 모래에서 나왔어요. 사람 손톱이…」: `lm_nail`<br>[lm_rally_talk](../04_Dialogue_Database/lm_rally_talk.md)/crowd 1번 「계약서를 읽을게요. '그 하루가 저물 때' 갚는다. 저문 날…」: `lm_loophole`<br>[lm_rally_talk](../04_Dialogue_Database/lm_rally_talk.md)/crowd 2번 「빚 장부는 여기 있어요. 조합이 받을 건 이제 하나도 없고요.」: `lm_ledger`<br>[lm_salome](../04_Dialogue_Database/lm_salome.md)/greet 1번 「다리야의 빚 얘기를 하러 왔어요.」: `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`)<br>[lm_salome](../04_Dialogue_Database/lm_salome.md)/greet 2번 「모래가 어디서 나는지 알아요.」: (`lm_nail` 또는 `lm_sift_seen` 또는 `lm_bern_told`) 그리고 꺼짐(`lm_share`)<br>[lm_salome](../04_Dialogue_Database/lm_salome.md)/greet 3번 「누가 금고를 노리고 있어요. 거간꾼 트릭이요.」: `lm_heist_known` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_kept`) 그리고 꺼짐(`lm_heist_sold`) 그리고 꺼짐(`lm_first_hour`)<br>[lm_salome](../04_Dialogue_Database/lm_salome.md)/greet 4번 「(첫 시간 반지를 내려놓는다)」: `lm_first_hour` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_sold`)<br>[lm_salome](../04_Dialogue_Database/lm_salome.md)/greet 7번 「숨으로 셈하시는 분은 처음이 아니에요. 제 쪽은 이자를 꿈으…」: [직업: warlock] 그리고 꺼짐(`tl_patron_said`)<br>[lm_salome](../04_Dialogue_Database/lm_salome.md)/debt 2번 「계약서에는 '그 하루가 저물 때'라고 적혀 있던데요.」: `lm_loophole`<br>[lm_salome](../04_Dialogue_Database/lm_salome.md)/debt 6번 「그 저울, 검인이 열다섯 해째 없네요. 검인 없는 저울로 단…」: ([직업: rogue] 또는 [배경: guild_crafter] 또는 [배경: criminal]) 그리고 꺼짐(`tl_seal_said`)<br>[lm_salome](../04_Dialogue_Database/lm_salome.md)/debt 7번 「받을 수 있는 만큼만 받아요. 절반.」: `suggested`<br>[lm_salome](../04_Dialogue_Database/lm_salome.md)/partner 1번 「다리야의 빚, 지워 주세요. 제 지분에서요.」: `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`)<br>[lm_salome](../04_Dialogue_Database/lm_salome.md)/partner 2번 「(첫 시간 반지를 내려놓는다)」: `lm_first_hour` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_sold`)<br>[lm_stall](../04_Dialogue_Database/lm_stall.md)/a 2번 「이 상자, 얼마 쳐줘요?」: [소지품: sealed_box]<br>[lm_stall](../04_Dialogue_Database/lm_stall.md)/p 2번 「이 상자, 얼마 쳐줘요?」: [소지품: sealed_box]<br>[lm_trick](../04_Dialogue_Database/lm_trick.md)/keep 4번 「반지 하나에 칼까지 뽑을 일은 아니잖아. 넣어 둬.」: `suggested`<br>[lm_vello](../04_Dialogue_Database/lm_vello.md)/greet 3번 「(카야의 모래병을 올려놓는다)」: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 `sd_bottle` 그리고 꺼짐(`sd_done`)<br>[lm_vello](../04_Dialogue_Database/lm_vello.md)/greet 4번 「어제 제가 뭘 했어요?」: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 `sd_sold`<br>[lm_vello](../04_Dialogue_Database/lm_vello.md)/greet 8번 「(조합 옷깃을 세운다) 위에서 저울을 보러 왔네. 자네 것부…」: `disguised` 그리고 꺼짐(`lm_hall_pass`)<br>[lm_vello](../04_Dialogue_Database/lm_vello.md)/greet 9번 「점심때 됐죠? 다녀와요. 자리는 봐 줄게요.」: `charmed` 그리고 꺼짐(`lm_hall_pass`)<br>[sd_harl](../04_Dialogue_Database/sd_harl.md)/after 2번 「(카야의 모래병을 준다)」: `sd_bottle` 그리고 꺼짐(`sd_done`)<br>[sd_wall](../04_Dialogue_Database/sd_wall.md)/wall 1번 「하를이 두 병, 우르사와 덴이 한 병씩. 장부에는 세 병. …」: `sd_c_vello` 그리고 `sd_c_harl` 그리고 `sd_c_ama`<br>[sq_cat_butter](../04_Dialogue_Database/sq_cat_butter.md)/greet 1번 「왜 집에 안 가?」: ([주문 보유: speak_with_animals] 또는 `animals`)<br>[sq_cat_butter](../04_Dialogue_Database/sq_cat_butter.md)/greet 2번 「(물고기를 하나 내민다)」: [소지품: fish]<br>[sq_cat_dozy](../04_Dialogue_Database/sq_cat_dozy.md)/greet 1번 「왜 집에 안 가?」: ([주문 보유: speak_with_animals] 또는 `animals`)<br>[sq_cat_dozy](../04_Dialogue_Database/sq_cat_dozy.md)/greet 2번 「(물고기를 하나 내민다)」: [소지품: fish]<br>[sq_cat_granny](../04_Dialogue_Database/sq_cat_granny.md)/greet 1번 「왜 집에 안 가?」: ([주문 보유: speak_with_animals] 또는 `animals`)<br>[sq_cat_granny](../04_Dialogue_Database/sq_cat_granny.md)/greet 2번 「(물고기를 하나 내민다)」: [소지품: fish]<br>[sq_cat_mittens](../04_Dialogue_Database/sq_cat_mittens.md)/greet 1번 「왜 집에 안 가?」: ([주문 보유: speak_with_animals] 또는 `animals`)<br>[sq_cat_mittens](../04_Dialogue_Database/sq_cat_mittens.md)/greet 2번 「(물고기를 하나 내민다)」: [소지품: fish]<br>[sq_cat_patch](../04_Dialogue_Database/sq_cat_patch.md)/greet 1번 「왜 집에 안 가?」: ([주문 보유: speak_with_animals] 또는 `animals`)<br>[sq_cat_patch](../04_Dialogue_Database/sq_cat_patch.md)/greet 2번 「(물고기를 하나 내민다)」: [소지품: fish]<br>[sq_cat_soot](../04_Dialogue_Database/sq_cat_soot.md)/greet 1번 「왜 집에 안 가?」: ([주문 보유: speak_with_animals] 또는 `animals`)<br>[sq_cat_soot](../04_Dialogue_Database/sq_cat_soot.md)/greet 2번 「(물고기를 하나 내민다)」: [소지품: fish]<br>[sq_duncan](../04_Dialogue_Database/sq_duncan.md)/again 1번 「(모래병을 건넨다) 당신 하루예요.」: [소지품: wage_day]<br>[sq_duncan](../04_Dialogue_Database/sq_duncan.md)/again 2번 「(봉한 상자를 건넨다) 당신 하루가 이 안에 섞여 있어요.」: [소지품: sealed_box] 그리고 `rw_choice`<br>[sq_mila](../04_Dialogue_Database/sq_mila.md)/wait 1번 「고양이들 낮잠을 팔았죠?」: `ct_truth`<br>[sq_odette](../04_Dialogue_Database/sq_odette.md)/greet 1번 「(봉한 상자를 건넨다) 전령 룬드가 보냈어요.」: [소지품: sealed_box]<br>[sq_odette](../04_Dialogue_Database/sq_odette.md)/greet 2번 「(빈 상자를 건넨다) …열어 봤어요.」: [소지품: empty_box]<br>[sq_odette](../04_Dialogue_Database/sq_odette.md)/greet 3번 「(빈 상자를 건넨다) 받을 때부터 비어 있었어요.」: [소지품: empty_box]<br>[sq_odette](../04_Dialogue_Database/sq_odette.md)/greet 4번 「상자는 길에서 잃어버렸어요.」: `bx_sold`<br>[sq_odette](../04_Dialogue_Database/sq_odette.md)/greet 5번 「상자는 팔았어요. 조합에.」: `bx_sold`<br>[sq_odette](../04_Dialogue_Database/sq_odette.md)/sealed 1번 「안에 아침이 들었죠.」: `bx_heard`<br>[sq_odette](../04_Dialogue_Database/sq_odette.md)/ask 3번 「이걸 만든 하루들은 누구 거였는데요?」: `dn_asked`<br>[sq_odette](../04_Dialogue_Database/sq_odette.md)/after 1번 「상자는 둔칸에게 줬어요. 품삯을 못 받은 사람이에요.」: `dn_box` 그리고 꺼짐(`rw_know`)<br>[sq_pepper](../04_Dialogue_Database/sq_pepper.md)/greet 1번 「네가 대장이야?」: ([주문 보유: speak_with_animals] 또는 `animals`)<br>[sq_pepper](../04_Dialogue_Database/sq_pepper.md)/greet 2번 「(고양이처럼 둥글게 앉는다)」: `ct_soot` 그리고 `ct_butter` 그리고 `ct_mittens` 그리고 `ct_patch` 그리고 `ct_dozy` 그리고 `ct_granny`<br>[sq_pepper](../04_Dialogue_Database/sq_pepper.md)/greet 3번 「(물고기를 내민다)」: [소지품: fish]<br>[sq_vasco](../04_Dialogue_Database/sq_vasco.md)/greet 1번 「둔칸이라는 일꾼이 하루치를 못 받았다던데요.」: `dn_asked`<br>[sq_vasco](../04_Dialogue_Database/sq_vasco.md)/dun 1번 「장부에 적힌 서명이 전부 같은 글씨던데요.」: [소지품: foreman_ledger]<br>[sq_vasco](../04_Dialogue_Database/sq_vasco.md)/dun 6번 「우리 얼굴 봐서 하루만 돌려줘요. 하루잖아요.」: `charmed`<br>[sq_vasco](../04_Dialogue_Database/sq_vasco.md)/name 1번 「'둔칸'이라고 적혀 있는데요.」: `dn_met`<br>[sq_winny_market](../04_Dialogue_Database/sq_winny_market.md)/alone 1번 「봤어요. 혼자 가라고 했어요.」: `wn_alone`<br>[sq_winny_market](../04_Dialogue_Database/sq_winny_market.md)/alone 2번 「다리 옆 돌 위에 앉아 있었어요.」: 꺼짐(`wn_alone`) 그리고 `wn_met`<br>[sq_winny_market](../04_Dialogue_Database/sq_winny_market.md)/alone 3번 「아니요, 못 봤어요.」: `wn_met` |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [하루장터](../02_World_and_Maps/lent_market.md) |

## UC-027 하루장터: 잠긴 물건 7개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-027 |
| 목적 | 하루장터: 잠긴 물건 7개 |
| 시작 조건 | 하루장터 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `lm_gladiator_chest` 칸 19,13: DC 15.0<br>`sift_yard_door` 칸 69,62: DC 20.0<br>`roof_chest` 칸 62,47: DC 15.0<br>`sift_chest` 칸 139,26: DC 15.0<br>`archive_chest` 칸 194,6: DC 15.0<br>`hours_door` 칸 187,30: DC 20.0<br>`hours_chest` 칸 192,33: DC 15.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/lent_market.json:733` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [하루장터](../02_World_and_Maps/lent_market.md) |

## UC-028 빛 없는 옥: 조건이 없으면 보이지 않아야 할 말 22개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-028 |
| 목적 | 빛 없는 옥: 조건이 없으면 보이지 않아야 할 말 22개 |
| 시작 조건 | 빛 없는 옥. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=9 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [fenel_vault](../04_Dialogue_Database/fenel_vault.md)/greet 2번 「장터 금고에서 쪽지를 봤어요. 뒷면까지요.」: `fenel_seeks_self`<br>[fenel_vault](../04_Dialogue_Database/fenel_vault.md)/race 4번 「그 장부, 무겁죠. 잠깐 내려놔요.」: `suggested`<br>[lg_bask](../04_Dialogue_Database/lg_bask.md)/greet 1번 「(앉는다) 화로에서 종이를 도로 꺼낸 거, 당신이지.」: `lg_half`<br>[lg_bask](../04_Dialogue_Database/lg_bask.md)/greet 3번 「(표찰을 보인다) 순찰이다.」: `lg_pass`<br>[lg_bask](../04_Dialogue_Database/lg_bask.md)/terms 1번 「(타다 만 반쪽을 꺼낸다) 반쪽이라도 오백이지? 가져가.」: `lg_half` 그리고 꺼짐(`lg_verdict`) 그리고 꺼짐(`lg_judge_free`)<br>[lg_bask](../04_Dialogue_Database/lg_bask.md)/terms 2번 「(완성된 판결문을 꺼낸다) 끝까지 다 쓰인 거야. 오백 내놔.」: `lg_verdict` 그리고 꺼짐(`lg_judge_free`)<br>[lg_bask](../04_Dialogue_Database/lg_bask.md)/terms 3번 「왕의 명령서를 읽었어. '죽이면 그 말이 옳은 것이 된다.'…」: `lg_royal_order`<br>[lg_bask](../04_Dialogue_Database/lg_bask.md)/terms 6번 「교대 신고. 인원 여섯, 이상 없음. 밤번 인수합니다.」: ([직업: fighter] 또는 [직업: paladin] 또는 [배경: soldier]) 그리고 꺼짐(`tl_relief_said`)<br>[lg_bask](../04_Dialogue_Database/lg_bask.md)/page 1번 「왕의 명령서도 봤어. '죽이면 그 말이 옳은 것이 된다.' …」: `lg_royal_order`<br>[lg_pavel](../04_Dialogue_Database/lg_pavel.md)/greet 3번 「명부에 당신 이름만 잉크 색이 다르던데요.」: `lg_pavel_ink`<br>[lg_pavel](../04_Dialogue_Database/lg_pavel.md)/again 2번 「명부에 당신 이름만 잉크 색이 다르더군요.」: `lg_pavel_ink` 그리고 꺼짐(`lg_pavel_known`)<br>[lg_roen](../04_Dialogue_Database/lg_roen.md)/greet 3번 「서른 줄이면 종이 석 장에 잉크 반 병이에요. 나머지 반 병…」: ([직업: wizard] 또는 [직업: bard] 또는 [배경: sage]) 그리고 꺼짐(`tl_ink_said`)<br>[lg_roen](../04_Dialogue_Database/lg_roen.md)/rest 1번 「(타다 만 반쪽을 내민다) 이거 말씀이죠?」: `lg_half`<br>[lg_roen](../04_Dialogue_Database/lg_roen.md)/write 1번 「(보관실에서 가져온 인장을 건넨다)」: `lg_seal`<br>[lg_roen](../04_Dialogue_Database/lg_roen.md)/write 3번 「그걸 직접 읽어 주세요. 광장에서.」: `lg_half`<br>[lg_roen](../04_Dialogue_Database/lg_roen.md)/ask 1번 「도르나가 위에 있어요. 판사님이 멈추면 그다음 줄부터 읽을 …」: (`lg_free_dorna` 또는 `lg_met_dorna`)<br>[lg_roen](../04_Dialogue_Database/lg_roen.md)/decline 1번 「(타다 만 반쪽을 내민다)」: `lg_half`<br>[lg_roen](../04_Dialogue_Database/lg_roen.md)/again 1번 「(그을린 반쪽을 촛불 옆에 내려놓는다)」: `lg_half`<br>[lg_taul](../04_Dialogue_Database/lg_taul.md)/why 1번 「판결문에 적혀 있어요. '이에 모든 형을 멈춘다.'」: (`lg_verdict` 또는 `lg_judge_free` 또는 `lg_roen_stay`)<br>[lg_taul](../04_Dialogue_Database/lg_taul.md)/want 2번 「그 판결은 멈췄어요. 여기 적혀 있어요. '이에 모든 형을 …」: (`lg_verdict` 또는 `lg_judge_free` 또는 `lg_roen_stay`)<br>[lg_taul](../04_Dialogue_Database/lg_taul.md)/again 1번 「판사가 썼어요. '이에 모든 형을 멈춘다.'」: (`lg_verdict` 또는 `lg_judge_free` 또는 `lg_roen_stay`)<br>[lg_turnkey](../04_Dialogue_Database/lg_turnkey.md)/greet 6번 「(간수의 얼굴로 등을 들어 보인다) 교대.」: `disguised` |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## UC-029 빛 없는 옥: 잠긴 물건 15개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-029 |
| 목적 | 빛 없는 옥: 잠긴 물건 15개 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=9 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `drain_wicket` 칸 49,34: DC 20.0, 열쇠 감방 열쇠 뭉치<br>`storm_gate` 칸 53,7: DC 25.0<br>`drain_chest` 칸 62,10: DC 15.0<br>`cell_havel` 칸 20,9: DC 15.0, 열쇠 감방 열쇠 뭉치<br>`cell_siena` 칸 25,9: DC 15.0, 열쇠 감방 열쇠 뭉치<br>`cell_empty` 칸 30,9: DC 10.0, 열쇠 감방 열쇠 뭉치<br>`cell_pavel` 칸 35,9: DC 15.0, 열쇠 감방 열쇠 뭉치<br>`cell_miro` 칸 40,9: DC 15.0, 열쇠 감방 열쇠 뭉치<br>`store_door` 칸 38,18: DC 15.0, 열쇠 감방 열쇠 뭉치<br>`store_chest` 칸 46,22: DC 15.0<br>`question_door` 칸 156,10: DC 15.0, 열쇠 감방 열쇠 뭉치<br>`warden_chest` 칸 164,8: DC 20.0<br>`vault_door` 칸 204,4: DC 25.0<br>`deep_door` 칸 218,19: DC 15.0, 열쇠 감방 열쇠 뭉치<br>`royal_seizures` 칸 197,2: DC 0.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/lightless_gaol.json:437` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## UC-030 기억의 투기장: 조건이 없으면 보이지 않아야 할 말 31개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-030 |
| 목적 | 기억의 투기장: 조건이 없으면 보이지 않아야 할 말 31개 |
| 시작 조건 | 기억의 투기장. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=memory_arena --level=12 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [ma_eben](../04_Dialogue_Database/ma_eben.md)/where 1번 「(마지막 장을 편다)」: `ma_won_8` 그리고 `ma_told_pit` 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`ma_left_blank`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/where 2번 「형제의 장, 정말로 그랬어요?」: `ma_fire_done` 그리고 꺼짐(`ma_told_fire`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/where 3번 「긴 겨울이라는 흰 용, 정말로 그랬어요?」: `dead_ma_white` 그리고 꺼짐(`ma_told_white`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/where 4번 「늪의 어머니라는 검은 용, 정말로 그랬어요?」: `dead_ma_black` 그리고 꺼짐(`ma_told_black`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/where 5번 「거짓말하는 숲이라는 초록 용, 정말로 그랬어요?」: `dead_ma_green` 그리고 꺼짐(`ma_told_green`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/where 6번 「모래 위의 천둥이라는 푸른 용, 정말로 그랬어요?」: `dead_ma_blue` 그리고 꺼짐(`ma_told_blue`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/where 7번 「성을 먹은 불이라는 붉은 용, 정말로 그랬어요?」: `dead_ma_red` 그리고 꺼짐(`ma_told_red`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/where 8번 「재의 왕자, 정말로 그랬어요?」: `dead_ma_balor` 그리고 꺼짐(`ma_told_balor`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/where 9번 「계약을 쓴 자, 정말로 그랬어요?」: `dead_ma_pit` 그리고 꺼짐(`ma_told_pit`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again 1번 「(마지막 장을 편다)」: `ma_won_8` 그리고 `ma_told_pit` 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`ma_left_blank`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again 2번 「형제의 장, 정말로 그랬어요?」: `ma_fire_done` 그리고 꺼짐(`ma_told_fire`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again 3번 「긴 겨울이라는 흰 용, 정말로 그랬어요?」: `dead_ma_white` 그리고 꺼짐(`ma_told_white`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again 4번 「늪의 어머니라는 검은 용, 정말로 그랬어요?」: `dead_ma_black` 그리고 꺼짐(`ma_told_black`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again 5번 「거짓말하는 숲이라는 초록 용, 정말로 그랬어요?」: `dead_ma_green` 그리고 꺼짐(`ma_told_green`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again 6번 「모래 위의 천둥이라는 푸른 용, 정말로 그랬어요?」: `dead_ma_blue` 그리고 꺼짐(`ma_told_blue`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again 7번 「성을 먹은 불이라는 붉은 용, 정말로 그랬어요?」: `dead_ma_red` 그리고 꺼짐(`ma_told_red`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again 8번 「재의 왕자, 정말로 그랬어요?」: `dead_ma_balor` 그리고 꺼짐(`ma_told_balor`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again 9번 「계약을 쓴 자, 정말로 그랬어요?」: `dead_ma_pit` 그리고 꺼짐(`ma_told_pit`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/pick 5번 「모래 위의 천둥이라는 푸른 용의 장」: 꺼짐(`ma_call_blue`) 그리고 `ma_won_3`<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/pick 6번 「성을 먹은 불이라는 붉은 용의 장」: 꺼짐(`ma_call_red`) 그리고 `ma_won_3`<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/pick 7번 「재의 왕자의 장」: 꺼짐(`ma_call_balor`) 그리고 `ma_won_5`<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/pick 8번 「계약을 쓴 자의 장」: 꺼짐(`ma_call_pit`) 그리고 `ma_won_5`<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again2 1번 「(마지막 장을 편다)」: `ma_won_8` 그리고 `ma_told_pit` 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`ma_left_blank`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again2 2번 「형제의 장, 정말로 그랬어요?」: `ma_fire_done` 그리고 꺼짐(`ma_told_fire`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again2 3번 「긴 겨울이라는 흰 용, 정말로 그랬어요?」: `dead_ma_white` 그리고 꺼짐(`ma_told_white`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again2 4번 「늪의 어머니라는 검은 용, 정말로 그랬어요?」: `dead_ma_black` 그리고 꺼짐(`ma_told_black`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again2 5번 「거짓말하는 숲이라는 초록 용, 정말로 그랬어요?」: `dead_ma_green` 그리고 꺼짐(`ma_told_green`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again2 6번 「모래 위의 천둥이라는 푸른 용, 정말로 그랬어요?」: `dead_ma_blue` 그리고 꺼짐(`ma_told_blue`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again2 7번 「성을 먹은 불이라는 붉은 용, 정말로 그랬어요?」: `dead_ma_red` 그리고 꺼짐(`ma_told_red`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again2 8번 「재의 왕자, 정말로 그랬어요?」: `dead_ma_balor` 그리고 꺼짐(`ma_told_balor`)<br>[ma_eben](../04_Dialogue_Database/ma_eben.md)/again2 9번 「계약을 쓴 자, 정말로 그랬어요?」: `dead_ma_pit` 그리고 꺼짐(`ma_told_pit`) |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [기억의 투기장](../02_World_and_Maps/memory_arena.md) |

## UC-031 이름의 서고: 조건이 없으면 보이지 않아야 할 말 17개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-031 |
| 목적 | 이름의 서고: 조건이 없으면 보이지 않아야 할 말 17개 |
| 시작 조건 | 이름의 서고. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=name_library --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [nl_belic](../04_Dialogue_Database/nl_belic.md)/then 2번 「이름의 책은 열다섯 해 전에 끝났어요. 이 약정은 전부 무효…」: `nl_clause` 그리고 `read_book_of_names`<br>[nl_belic](../04_Dialogue_Database/nl_belic.md)/stop 1번 「이름의 책은 열다섯 해 전에 끝났어요. 이 약정은 전부 무효…」: `nl_clause` 그리고 `read_book_of_names`<br>[nl_belic](../04_Dialogue_Database/nl_belic.md)/again 2번 「이름의 책은 열다섯 해 전에 끝났어요. 이 약정은 전부 무효…」: `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_belic_scared`)<br>[nl_belic](../04_Dialogue_Database/nl_belic.md)/again 4번 「빌린 돈을 갚을게요.」: `nl_signed` 그리고 꺼짐(`nl_repaid`)<br>[nl_cornel](../04_Dialogue_Database/nl_cornel.md)/what2 1번 「판결문이었을 거예요. 왕이 재판을 받을 뻔한 적이 있어요.」: (`lg_half` 또는 `lg_seal` 또는 `lg_judge_free`)<br>[nl_golem](../04_Dialogue_Database/nl_golem.md)/names 1번 「그가 빌린 책이 연체됐어요.」: `nl_card`<br>[nl_golem](../04_Dialogue_Database/nl_golem.md)/names 2번 「그가 책을 훼손했어요. 서명까지 했고요.」: `nl_margin` 그리고 꺼짐(`nl_void`) 그리고 꺼짐(`dead_nl_belic`)<br>[nl_golem](../04_Dialogue_Database/nl_golem.md)/book 1번 「『계약법 총론』.」: `nl_card`<br>[nl_golem](../04_Dialogue_Database/nl_golem.md)/card 1번 「그가 책을 훼손했어요. 서명까지 했고요.」: `nl_margin` 그리고 꺼짐(`nl_void`) 그리고 꺼짐(`dead_nl_belic`)<br>[nl_golem](../04_Dialogue_Database/nl_golem.md)/again 2번 「그가 책을 훼손했어요. 서명까지 했고요.」: `nl_margin` 그리고 꺼짐(`nl_void`) 그리고 꺼짐(`dead_nl_belic`)<br>[nl_sissera](../04_Dialogue_Database/nl_sissera.md)/greet 2번 「약정이 전부 무효예요. 이름책이 끝났으니까요.」: `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_names_free`)<br>[nl_sissera](../04_Dialogue_Database/nl_sissera.md)/greet 3번 「벨리크가 저를 매수하려 했어요.」: `nl_belic_scared` 그리고 꺼짐(`nl_bribed`) 그리고 꺼짐(`nl_names_free`)<br>[nl_sissera](../04_Dialogue_Database/nl_sissera.md)/audit 2번 「약정이 전부 무효예요. 이름책이 끝났으니까요.」: `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_names_free`)<br>[nl_sissera](../04_Dialogue_Database/nl_sissera.md)/error 1번 「약정이 전부 무효예요. 이름책이 끝났으니까요.」: `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_names_free`)<br>[nl_sissera](../04_Dialogue_Database/nl_sissera.md)/bribe 1번 「이름책이 끝났으니 약정은 전부 무효예요.」: `nl_clause` 그리고 `read_book_of_names`<br>[nl_sissera](../04_Dialogue_Database/nl_sissera.md)/again 1번 「약정이 전부 무효예요. 이름책이 끝났으니까요.」: `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_names_free`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`)<br>[nl_sissera](../04_Dialogue_Database/nl_sissera.md)/again 2번 「벨리크가 저를 매수하려 했어요.」: `nl_belic_scared` 그리고 꺼짐(`nl_bribed`) 그리고 꺼짐(`nl_names_free`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`) |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [이름의 서고](../02_World_and_Maps/name_library.md) |

## UC-032 이름의 서고: 잠긴 물건 2개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-032 |
| 목적 | 이름의 서고: 잠긴 물건 2개 |
| 시작 조건 | 이름의 서고 |
| 빠른 시작 | `godot --path . -- --map=name_library --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `nl_vault_door` 칸 12,9: DC 25.0<br>`nl_safe` 칸 30,4: DC 25.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/name_library.json:94` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [이름의 서고](../02_World_and_Maps/name_library.md) |

## UC-033 한낮 수도원: 조건이 없으면 보이지 않아야 할 말 25개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-033 |
| 목적 | 한낮 수도원: 조건이 없으면 보이지 않아야 할 말 25개 |
| 시작 조건 | 한낮 수도원. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [nh_gav](../04_Dialogue_Database/nh_gav.md)/greet 3번 「계단에 신발 놓은 사람, 누군지 아시죠?」: `nh_shoes_stair`<br>[nh_gav](../04_Dialogue_Database/nh_gav.md)/greet 7번 「가브, 우리 사이에 창은 좀 치우죠.」: `charmed`<br>[nh_gav](../04_Dialogue_Database/nh_gav.md)/greet 8번 「(수사의 얼굴로 고개를 숙인다) 원장님이 부르셨소.」: `disguised`<br>[nh_gert](../04_Dialogue_Database/nh_gert.md)/before 1번 「둥지에 알이 없어요. 샌들 자국이 있었고요.」: `nh_egg_stolen`<br>[nh_gert](../04_Dialogue_Database/nh_gert.md)/again 1번 「둥지에 가 봤어요. 알이 없고, 샌들 자국이 있던데요.」: `nh_egg_stolen` 그리고 꺼짐(`nh_egg_known`)<br>[nh_harun](../04_Dialogue_Database/nh_harun.md)/greet 2번 「돌판에 탄 손이 스물둘이에요. 나간 사람은 없고요. 그만하세…」: `nh_altar_hands` 그리고 `nh_register`<br>[nh_harun](../04_Dialogue_Database/nh_harun.md)/greet 3번 「아래 수사들이 창을 내려놨어요. 이제 다들 알아요.」: `nh_monks_told`<br>[nh_harun](../04_Dialogue_Database/nh_harun.md)/greet 4번 「욜 하른을 부르세요. 우린 문 쪽을 보고 있을게요.」: 꺼짐(`nh_yol_free`) 그리고 `nh_yol_met`<br>[nh_harun](../04_Dialogue_Database/nh_harun.md)/greet 5번 「수도원 일엔 참견 안 할게요. 대신 값은 쳐 주셔야죠.」: `nh_yol_free`<br>[nh_harun](../04_Dialogue_Database/nh_harun.md)/greet 8번 「(손바닥에 작은 빛을 켠다. 뜨겁지 않은 빛이다) 빛이 꼭 …」: ([직업: sorcerer] 또는 [종족: astran] 또는 [직업: paladin]) 그리고 꺼짐(`tl_own_light_said`)<br>[nh_harun](../04_Dialogue_Database/nh_harun.md)/count 1번 「그만둬도 돼요. 지금 끈만 놓으면 돼요.」: (`nh_altar_hands` 또는 `nh_register` 또는 `nh_monks_told`)<br>[nh_harun](../04_Dialogue_Database/nh_harun.md)/count 2번 「아이들이 저녁을 못 먹었죠.」: `nh_edwin_free`<br>[nh_harun](../04_Dialogue_Database/nh_harun.md)/count 5번 「세면 더 못 자요. 저도 해 봤어요. 이름으로 불러 봐요.」: ([직업: monk] 또는 [배경: haunted]) 그리고 꺼짐(`tl_counting_said`)<br>[nh_hesta](../04_Dialogue_Database/nh_hesta.md)/greet 4번 「끈이 모자라면 두 가닥을 엇갈려 꿰 봐요. 하나로도 버텨요.」: ([배경: guild_crafter] 또는 [배경: village_champion] 또는 [종족: gnome]) 그리고 꺼짐(`tl_strap_said`)<br>[nh_hesta](../04_Dialogue_Database/nh_hesta.md)/again 1번 「참회방에 있어요. 살아 있고요.」: `nh_yol_met` 그리고 꺼짐(`nh_yol_free`)<br>[nh_monk](../04_Dialogue_Database/nh_monk.md)/greet 1번 「명부에 나간 날이 하나도 없던데요. 재 속에는 단추가 있었고…」: `nh_register` 그리고 `nh_ash_seen`<br>[nh_monk](../04_Dialogue_Database/nh_monk.md)/greet 2번 「(재 속의 단추를 손에 쥐여 준다)」: `nh_register` 그리고 `nh_ash_seen` 그리고 `nh_altar_hands`<br>[nh_wyvern](../04_Dialogue_Database/nh_wyvern.md)/greet 1번 「(알을 꺼내 바닥에 내려놓고 물러선다)」: `nh_has_egg`<br>[nh_wyvern](../04_Dialogue_Database/nh_wyvern.md)/greet 2번 「(알을 앞으로 든 채 눈을 맞추지 않는다)」: `nh_has_egg` 그리고 `nh_egg_known`<br>[nh_yol](../04_Dialogue_Database/nh_yol.md)/greet 1번 「헤스타가 샌들을 깁고 있어요. 두 켤레요.」: `nh_hesta_met`<br>[nh_yol](../04_Dialogue_Database/nh_yol.md)/greet 2번 「명부에 나간 사람이 없어요. 재 속엔 단추가 있었고요.」: `nh_register` 그리고 `nh_ash_seen`<br>[nh_yol](../04_Dialogue_Database/nh_yol.md)/greet 4번 「원장은 이제 없어요. 차례도 없고요.」: `nh_harun_down`<br>[nh_yol](../04_Dialogue_Database/nh_yol.md)/greet 6번 「욜, 일어나요. 내려가서 헤스타한테 얼굴부터 보여 줘요.」: `suggested`<br>[nh_yuni](../04_Dialogue_Database/nh_yuni.md)/eaves 2번 「노나 할머니 보따리는?」: `dead_nh_nona`<br>[nh_yuni](../04_Dialogue_Database/nh_yuni.md)/eaves2 2번 「노나 할머니 보따리는?」: `dead_nh_nona` |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## UC-034 한낮 수도원: 잠긴 물건 5개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-034 |
| 목적 | 한낮 수도원: 잠긴 물건 5개 |
| 시작 조건 | 한낮 수도원 |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `noon_vault_door` 칸 137,12: DC 20.0<br>`ledge_chest` 칸 9,52: DC 15.0<br>`penance_door` 칸 176,9: DC 15.0<br>`edwin_door` 칸 179,60: DC 15.0<br>`cellar_chest` 칸 183,70: DC 15.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/noonhold.json:92` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## UC-035 옛 천문관: 조건이 없으면 보이지 않아야 할 말 1개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-035 |
| 목적 | 옛 천문관: 조건이 없으면 보이지 않아야 할 말 1개 |
| 시작 조건 | 옛 천문관. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=old_observatory --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [osrel](../04_Dialogue_Database/osrel.md)/greet 4번 「(벽의 옛 글을 소리 내어 끝까지 읽는다) …여기까지, 틀린…」: (`ancient_text` 또는 `any_creature`) |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [옛 천문관](../02_World_and_Maps/old_observatory.md) |

## UC-036 옛 천문관: 잠긴 물건 7개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-036 |
| 목적 | 옛 천문관: 잠긴 물건 7개 |
| 시작 조건 | 옛 천문관 |
| 빠른 시작 | `godot --path . -- --map=old_observatory --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `ob_golem_chest` 칸 65,39: DC 15.0<br>`ob_mage_chest` 칸 12,53: DC 15.0<br>`observatory_door` 칸 40,29: DC 20.0<br>`stacks_chest` 칸 33,27: DC 15.0<br>`calc_office_chest` 칸 143,21: DC 20.0<br>`ring_chest` 칸 137,43: DC 20.0<br>`dome_chest` 칸 184,20: DC 15.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/old_observatory.json:53` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [옛 천문관](../02_World_and_Maps/old_observatory.md) |

## UC-037 올루네 사원: 조건이 없으면 보이지 않아야 할 말 7개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-037 |
| 목적 | 올루네 사원: 조건이 없으면 보이지 않아야 할 말 7개 |
| 시작 조건 | 올루네 사원. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=olune_sanctum --level=9 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [cloister_song](../04_Dialogue_Database/cloister_song.md)/greet 1번 「둘이 부르면 장례라면서요. 불러요. 이번에도 따라갈게요.」: `bruna_song_sung`<br>[olune_last](../04_Dialogue_Database/olune_last.md)/greet 1번 「[브루나] (한 걸음 나가 무릎을 꿇는다)」: [동행: bruna]<br>[olune_last](../04_Dialogue_Database/olune_last.md)/why 2번 「씨앗도 저물어야 싹이 나요. 문을 닫는 건 끝내는 게 아니에…」: ([직업: druid] 또는 [직업: ranger] 또는 [직업: monk]) 그리고 꺼짐(`tl_seed_said`)<br>[olune_last](../04_Dialogue_Database/olune_last.md)/voice 1번 「편히 보내 드려요, 브루나. 당신 일이잖아요.」: [동행: bruna]<br>[olune_last](../04_Dialogue_Database/olune_last.md)/voice 2번 「마지막 빛을 받아요, 브루나. 누군가는 이어야 해요.」: [동행: bruna]<br>[olune_last](../04_Dialogue_Database/olune_last.md)/voice 3번 「그 목소리는 대답이라도 해 줬잖아요. 받아들여요, 브루나.」: [동행: bruna] 그리고 `bruna_voice_answered`<br>[serei_olune](../04_Dialogue_Database/serei_olune.md)/greet 1번 「[브루나] 원장님도 들었죠, 그 목소리.」: [동행: bruna] |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |

## UC-038 올루네 사원: 잠긴 물건 4개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-038 |
| 목적 | 올루네 사원: 잠긴 물건 4개 |
| 시작 조건 | 올루네 사원 |
| 빠른 시작 | `godot --path . -- --map=olune_sanctum --level=9 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `os_oni_chest` 칸 27,29: DC 20.0<br>`os_chimera_chest` 칸 76,53: DC 15.0<br>`crypt_chest` 칸 142,15: DC 15.0<br>`chapel_chest` 칸 160,27: DC 15.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/olune_sanctum.json:147` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |

## UC-039 일곱째 관문: 조건이 없으면 보이지 않아야 할 말 4개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-039 |
| 목적 | 일곱째 관문: 조건이 없으면 보이지 않아야 할 말 4개 |
| 시작 조건 | 일곱째 관문. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=seventh_gate --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [sayra_gate](../04_Dialogue_Database/sayra_gate.md)/know 1번 「(토르방이 사이라를 본다)」: [동행: torvan]<br>[seventh_anchor](../04_Dialogue_Database/seventh_anchor.md)/greet 1번 「마로크가 보냈어요. 당신을 끊어 달라고.」: (`marok_asked_cut` 또는 `knows_marok_order`)<br>[torvan_rine](../04_Dialogue_Database/torvan_rine.md)/greet 1번 「새벽 조각이 있어요. 지금 깨울 수 있어요.」: `has_dawn_shard`<br>[torvan_rine_alone](../04_Dialogue_Database/torvan_rine_alone.md)/greet 1번 「새벽 조각을 가져왔어요. 이거면 깨울 수 있어요.」: `has_dawn_shard` |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |

## UC-040 일곱째 관문: 잠긴 물건 4개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-040 |
| 목적 | 일곱째 관문: 잠긴 물건 4개 |
| 시작 조건 | 일곱째 관문 |
| 빠른 시작 | `godot --path . -- --map=seventh_gate --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `sg_vampires_chest` 칸 10,36: DC 15.0<br>`sg_mummies_chest` 칸 35,18: DC 15.0<br>`kas_chest` 칸 130,29: DC 15.0<br>`wall_chest` 칸 160,46: DC 15.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/seventh_gate.json:943` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |

## UC-041 별배 무덤: 조건이 없으면 보이지 않아야 할 말 13개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-041 |
| 목적 | 별배 무덤: 조건이 없으면 보이지 않아야 할 말 13개 |
| 시작 조건 | 별배 무덤. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [sq_osk](../04_Dialogue_Database/sq_osk.md)/wait 1번 「다섯 개 다 찾았어요.」: [소지품: star_rivet*5]<br>[sq_osk](../04_Dialogue_Database/sq_osk.md)/wait 3번 「이거, 값이 꽤 나가던데요.」: [소지품: star_rivet]<br>[sq_osk](../04_Dialogue_Database/sq_osk.md)/after_kept 1번 「…이거, 가져가세요.」: [소지품: star_rivet*5]<br>[sw_ain](../04_Dialogue_Database/sw_ain.md)/years 1번 「북쪽 굴에 돌무더기가 여덟 있어요.」: `sw_survivors`<br>[sw_ain](../04_Dialogue_Database/sw_ain.md)/years 3번 「별판이 열다섯 해 치 어긋나 있어요. 당신 계산은 맞았어요.…」: ([직업: wizard] 또는 [배경: sage] 또는 [종족: astran]) 그리고 꺼짐(`tl_chart_said`)<br>[sw_ain](../04_Dialogue_Database/sw_ain.md)/crew 2번 「(이렌) 아인. 나야. 데리러 못 와서… 미안해.」: [동행: iren]<br>[sw_ain](../04_Dialogue_Database/sw_ain.md)/choice 3번 「(이세른) 그 별판의 기록을 제가 받아도 될까요? 저도 정확…」: [동행: isern] 그리고 꺼짐(`sw_heart_broken`)<br>[sw_ain_camp](../04_Dialogue_Database/sw_ain_camp.md)/greet 2번 「(이렌의 쪽지를 건넨다)」: `sw_survivors` 그리고 꺼짐(`sw_note_given`)<br>[sw_captain](../04_Dialogue_Database/sw_captain.md)/greet 1번 「당직 교대하러 왔어요. 별판, 종, 돛, 심장 순서로요.」: `sw_order_known`<br>[sw_madi](../04_Dialogue_Database/sw_madi.md)/greet 3번 「별심장이라는 거, 들어 봤어요?」: (`sw_heart_seen` 또는 `sw_heard_ship`)<br>[sw_madi](../04_Dialogue_Database/sw_madi.md)/greet 4번 「(별심장 조각을 내민다) 이거, 살래요? (금화 400)」: `sw_heart_broken` 그리고 꺼짐(`sw_shard_sold`)<br>[sw_madi](../04_Dialogue_Database/sw_madi.md)/waiting 1번 「(별심장 조각을 내민다) 이거, 살래요? (금화 400)」: `sw_heart_broken` 그리고 꺼짐(`sw_shard_sold`)<br>[sw_warden](../04_Dialogue_Database/sw_warden.md)/greet 1번 「하늘이 부르면, 우리가 간다.」: `sw_watchword` |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [별배 무덤](../02_World_and_Maps/starwreck.md) |

## UC-042 별배 무덤: 잠긴 물건 5개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-042 |
| 목적 | 별배 무덤: 잠긴 물건 5개 |
| 시작 조건 | 별배 무덤 |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `bridge_pack` 칸 17,23: DC 15.0<br>`camp_cache` 칸 125,10: DC 15.0<br>`hold_locker` 칸 47,18: DC 20.0<br>`captain_chest` 칸 163,4: DC 15.0<br>`prow_chest` 칸 14,23: DC 15.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/starwreck.json:193` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [별배 무덤](../02_World_and_Maps/starwreck.md) |

## UC-043 해 없는 시험: 조건이 없으면 보이지 않아야 할 말 2개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-043 |
| 목적 | 해 없는 시험: 조건이 없으면 보이지 않아야 할 말 2개 |
| 시작 조건 | 해 없는 시험. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=sunless_trial --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [trial_mirror](../04_Dialogue_Database/trial_mirror.md)/greet 3번 「(무기를 바닥에 내려놓는다)」: (`tl_verse_four` 또는 `tl_mirror_fought` 또는 `tl_mirror_read`)<br>[trial_mirror](../04_Dialogue_Database/trial_mirror.md)/again 1번 「(무기를 바닥에 내려놓는다)」: (`tl_verse_four` 또는 `tl_mirror_fought` 또는 `tl_mirror_read`) |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [해 없는 시험](../02_World_and_Maps/sunless_trial.md) |

## UC-044 해 없는 시험: 잠긴 물건 3개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-044 |
| 목적 | 해 없는 시험: 잠긴 물건 3개 |
| 시작 조건 | 해 없는 시험 |
| 빠른 시작 | `godot --path . -- --map=sunless_trial --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `tl_grate` 칸 8,33: DC 20.0<br>`tl_door_a` 칸 23,14: DC 25.0<br>`tl_door_b` 칸 24,14: DC 25.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/sunless_trial.json:91` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [해 없는 시험](../02_World_and_Maps/sunless_trial.md) |

## UC-045 초소 지하 감방: 조건이 없으면 보이지 않아야 할 말 18개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-045 |
| 목적 | 초소 지하 감방: 조건이 없으면 보이지 않아야 할 말 18개 |
| 시작 조건 | 초소 지하 감방. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=tithe_cells --level=1 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [tc_gaoler](../04_Dialogue_Database/tc_gaoler.md)/greet 6번 「(조끼 단추를 만지작거린다) 다음 차례야. 열쇠 줘.」: `disguised`<br>[tc_odile](../04_Dialogue_Database/tc_odile.md)/greet 4번 「같이 나가요. 지금이면 나갈 수 있어요.」: 꺼짐(`tc_od_come`) 그리고 `tc_od_gone`<br>[tc_odile](../04_Dialogue_Database/tc_odile.md)/again 4번 「같이 나가요. 지금이면 나갈 수 있어요.」: 꺼짐(`tc_od_come`) 그리고 `tc_od_gone`<br>[tc_odile](../04_Dialogue_Database/tc_odile.md)/who 4번 「같이 나가요. 지금이면 나갈 수 있어요.」: 꺼짐(`tc_od_come`) 그리고 `tc_od_gone`<br>[tc_odile](../04_Dialogue_Database/tc_odile.md)/rest 4번 「같이 나가요. 지금이면 나갈 수 있어요.」: 꺼짐(`tc_od_come`) 그리고 `tc_od_gone`<br>[tc_odile](../04_Dialogue_Database/tc_odile.md)/gone 4번 「같이 나가요. 지금이면 나갈 수 있어요.」: 꺼짐(`tc_od_come`) 그리고 `tc_od_gone`<br>[tc_odile](../04_Dialogue_Database/tc_odile.md)/come 4번 「같이 나가요. 지금이면 나갈 수 있어요.」: 꺼짐(`tc_od_come`) 그리고 `tc_od_gone`<br>[tc_revolt](../04_Dialogue_Database/tc_revolt.md)/won 1번 「장부는 저 위 방에 있어요. 이름이 다 적혀 있을 거예요.」: `tc_ledger`<br>[tc_tis](../04_Dialogue_Database/tc_tis.md)/greet 6번 「간수가 하나라며. 나를 미끼로 쓸 생각이지?」: `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>[tc_tis](../04_Dialogue_Database/tc_tis.md)/again 6번 「간수가 하나라며. 나를 미끼로 쓸 생각이지?」: `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>[tc_tis](../04_Dialogue_Database/tc_tis.md)/where 6번 「간수가 하나라며. 나를 미끼로 쓸 생각이지?」: `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>[tc_tis](../04_Dialogue_Database/tc_tis.md)/quake 6번 「간수가 하나라며. 나를 미끼로 쓸 생각이지?」: `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>[tc_tis](../04_Dialogue_Database/tc_tis.md)/bait 6번 「간수가 하나라며. 나를 미끼로 쓸 생각이지?」: `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>[tc_tis](../04_Dialogue_Database/tc_tis.md)/no_bait 6번 「간수가 하나라며. 나를 미끼로 쓸 생각이지?」: `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>[tc_tis](../04_Dialogue_Database/tc_tis.md)/tools 6번 「간수가 하나라며. 나를 미끼로 쓸 생각이지?」: `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>[tc_tis](../04_Dialogue_Database/tc_tis.md)/hint 6번 「간수가 하나라며. 나를 미끼로 쓸 생각이지?」: `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>[tc_trapped](../04_Dialogue_Database/tc_trapped.md)/greet 3번 「티스, 반대쪽 좀 잡아.」: [동행: tis]<br>[tc_trapped](../04_Dialogue_Database/tc_trapped.md)/slips 1번 「티스, 반대쪽 좀 잡아.」: [동행: tis] |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |

## UC-046 초소 지하 감방: 잠긴 물건 2개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-046 |
| 목적 | 초소 지하 감방: 잠긴 물건 2개 |
| 시작 조건 | 초소 지하 감방 |
| 빠른 시작 | `godot --path . -- --map=tithe_cells --level=1 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `cell_a` 칸 4,6: DC 10.0, 열쇠 간수의 열쇠 꾸러미<br>`belongings_door` 칸 6,10: DC 10.0, 열쇠 간수의 열쇠 꾸러미 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/tithe_cells.json:394` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |

## UC-047 바르탄 영지: 조건이 없으면 보이지 않아야 할 말 42개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-047 |
| 목적 | 바르탄 영지: 조건이 없으면 보이지 않아야 할 말 42개 |
| 시작 조건 | 바르탄 영지. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [border_threshold](../04_Dialogue_Database/border_threshold.md)/greet 1번 「[토르방] (벽 앞에 멈춰 선 토르방 곁으로 간다)」: [동행: torvan]<br>[bruna_mio](../04_Dialogue_Database/bruna_mio.md)/greet 1번 「[브루나] (브루나가 아이 이마에 손을 얹는다)」: [동행: bruna]<br>[house_outpost](../04_Dialogue_Database/house_outpost.md)/greet 4번 「그 말, 몇 번이나 해 봤어요?」: `orel_rehearsed`<br>[house_outpost](../04_Dialogue_Database/house_outpost.md)/greet 5번 「입구의 기사는 누구예요?」: `saw_iren_pause`<br>[orso_relics](../04_Dialogue_Database/orso_relics.md)/greet 1번 「[티스] (티스가 상자 하나의 이름표를 본다)」: [동행: tis]<br>[recruit_bruna_camp](../04_Dialogue_Database/recruit_bruna_camp.md)/greet 2번 「사당의 여섯 사람, 이름을 찾았어요.」: `bruna_names_found` 그리고 `bruna_asked` 그리고 꺼짐(`bruna_names_given`) 그리고 꺼짐([마음이 상함(호감 0 미만): bruna])<br>[recruit_bruna_camp](../04_Dialogue_Database/recruit_bruna_camp.md)/sung 2번 「맞아요. 내가 했어요. 변명은 안 할게요.」: [마음이 상함(호감 0 미만): bruna]<br>[recruit_bruna_camp](../04_Dialogue_Database/recruit_bruna_camp.md)/sung 3번 「다 사정이 있었어요.」: [마음이 상함(호감 0 미만): bruna]<br>[recruit_leonic](../04_Dialogue_Database/recruit_leonic.md)/greet 2번 「그림자가 늦게 움직이네요. 당신 것만.」: `leonic_shadow_lag`<br>[recruit_leonic](../04_Dialogue_Database/recruit_leonic.md)/greet 5번 「피난민 명단에 점이 찍힌 이름이 있어요. 세어 보니 일흔이에…」: `camp_roll_seen`<br>[recruit_leonic](../04_Dialogue_Database/recruit_leonic.md)/greet 6번 「당신 아버지 장부예요. 읽어 볼래요?」: `tithe_ledger_found`<br>[recruit_leonic](../04_Dialogue_Database/recruit_leonic.md)/roll 1번 「직접 확인해 봐요. 아무한테도 말 안 할 테니까.」: `leonic_secret_kept` 그리고 꺼짐([마음이 상함(호감 0 미만): leonic])<br>[recruit_leonic](../04_Dialogue_Database/recruit_leonic.md)/ledger 2번 「이제 어떻게 할래요?」: (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed`) 그리고 꺼짐([마음이 상함(호감 0 미만): leonic])<br>[recruit_leonic](../04_Dialogue_Database/recruit_leonic.md)/ledger 3번 「이걸 왜 우리가 갖고 있는지는 안 물어봐요?」: [마음이 상함(호감 0 미만): leonic]<br>[recruit_leonic](../04_Dialogue_Database/recruit_leonic.md)/after_stood 2번 「같이 가요.」: [마음이 상함(호감 0 미만): leonic]<br>[recruit_leonic](../04_Dialogue_Database/recruit_leonic.md)/after_saved 1번 「그림자 얘기는 내가 했어요. 줄을 풀려고요. 미안해요.」: `leonic_secret_told`<br>[recruit_leonic](../04_Dialogue_Database/recruit_leonic.md)/after_saved 2번 「장부예요. 11년 치가 다 적혀 있어요.」: `tithe_ledger_found` 그리고 꺼짐(`leonic_read_ledger`)<br>[recruit_leonic](../04_Dialogue_Database/recruit_leonic.md)/after_saved 4번 「당신 아버지가 해마다 보낸 거예요. 이제 어떻게 할래요?」: 꺼짐(`leonic_secret_told`) 그리고 [마음이 상함(호감 0 미만): leonic]<br>[recruit_leonic](../04_Dialogue_Database/recruit_leonic.md)/after_given 1번 「장부예요. 11년 치가 다 적혀 있어요.」: `tithe_ledger_found` 그리고 꺼짐(`leonic_read_ledger`)<br>[recruit_orso](../04_Dialogue_Database/recruit_orso.md)/greet 4번 「농담 그만하고, 마지막으로 먹은 게 언제야?」: `orso_scared`<br>[recruit_torvan_march](../04_Dialogue_Database/recruit_torvan_march.md)/greet 2번 「내가 한 일은 들었겠죠. 변명은 안 해요.」: [마음이 상함(호감 0 미만): torvan]<br>[recruit_torvan_march](../04_Dialogue_Database/recruit_torvan_march.md)/greet 3번 「같이 가요. 이번에는 대답을 들려줄게요.」: [마음이 상함(호감 0 미만): torvan]<br>[recruit_torvan_march](../04_Dialogue_Database/recruit_torvan_march.md)/stranger 1번 「그중 하나가 나예요.」: `tc_prisoner`<br>[sq_well](../04_Dialogue_Database/sq_well.md)/greet 4번 「(그 노래, 뒤 소절을 알고 있다. 이어 부른다)」: ([직업: bard] 또는 [동행: bruna])<br>[sq_well](../04_Dialogue_Database/sq_well.md)/down 1번 「나와. 숨을 곳을 알아.」: `cr_done` 그리고 꺼짐(`cr_lie`)<br>[sq_well](../04_Dialogue_Database/sq_well.md)/down 3번 「(빵과 마른 담요를 준다) 조금만 더 버텨.」: ([소지품: white_bread] 또는 [소지품: supply_pack])<br>[sq_well](../04_Dialogue_Database/sq_well.md)/fedgreet 1번 「이제 나와. 숨을 곳을 알아.」: `cr_done` 그리고 꺼짐(`cr_lie`)<br>[tis_ida](../04_Dialogue_Database/tis_ida.md)/greet 1번 「[티스] (티스의 손이 굳는다)」: [동행: tis]<br>[tis_ida](../04_Dialogue_Database/tis_ida.md)/tis 2번 「이다 씨. 그 목소리가 누구 건지, 이미 알고 계셨죠?」: `ida_knows`<br>[tithe_night](../04_Dialogue_Database/tithe_night.md)/greet 2번 「환자를 묶어서 보내는 요양원은 처음 보네요.」: `odric_lying`<br>[tithe_night](../04_Dialogue_Database/tithe_night.md)/greet 3번 「4년째 일흔둘, 5년째 예순여덟. 올해 일흔은 잿개울 사람들…」: `tithe_ledger_found`<br>[tithe_night](../04_Dialogue_Database/tithe_night.md)/greet 4번 「[레오닉] (레오닉이 앞으로 나선다)」: [동행: leonic]<br>[tithe_night](../04_Dialogue_Database/tithe_night.md)/greet 5번 「(줄 뒤에서 큰 모자를 쓴 사람이 걸어온다)」: 꺼짐([동행: leonic]) 그리고 `leonic_asked` 그리고 꺼짐([마음이 상함(호감 0 미만): leonic]) 그리고 꺼짐(`leonic_recruited`)<br>[tithe_night](../04_Dialogue_Database/tithe_night.md)/leonic 3번 「오드릭, 우리 얼굴을 봐서라도 레오닉 말을 끝까지 들어 줘요.」: `charmed`<br>[tithe_night](../04_Dialogue_Database/tithe_night.md)/decide 2번 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」: `tithe_ledger_found`<br>[tithe_night](../04_Dialogue_Database/tithe_night.md)/decide 4번 「따님 그림자가 반 박자 늦더라고요. 이 사람들 앞에서 이유를…」: `leonic_pact_glimpsed` 그리고 꺼짐([동행: leonic]) 그리고 꺼짐(`leonic_recruited`)<br>[tithe_night](../04_Dialogue_Database/tithe_night.md)/decide 6번 「셈을 하셨다니 하나만 물을게요. 저 줄에 선 사람, 이름 하…」: ([직업: paladin] 또는 [직업: cleric] 또는 [배경: noble]) 그리고 꺼짐(`tl_names_said`)<br>[tithe_night](../04_Dialogue_Database/tithe_night.md)/decide 7번 「저도 서명한 적 있어요. 적힌 값이 다인 계약은 없더라고요.…」: [직업: warlock] 그리고 꺼짐(`tl_signed_said`)<br>[tithe_night](../04_Dialogue_Database/tithe_night.md)/decide 8번 「그럼 셈이 틀렸어요. 마흔 해 뒤엔 이 땅에 보낼 사람이 없…」: `odric_doubts` 그리고 꺼짐(`tl_sum_said`)<br>[tithe_night](../04_Dialogue_Database/tithe_night.md)/decide 9번 「일 년만 기다려요. 일 년이면 다른 길이 나와요.」: `suggested`<br>[torvan_bors](../04_Dialogue_Database/torvan_bors.md)/greet 1번 「[토르방] (토르방이 앞으로 나선다)」: [동행: torvan]<br>[torvan_bors](../04_Dialogue_Database/torvan_bors.md)/order 1번 「[토르방] 재망토라면 우리도 만났어요. 언덕길에서.」: `torvan_knew_ashcloak` |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## UC-048 바르탄 영지: 잠긴 물건 11개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-048 |
| 목적 | 바르탄 영지: 잠긴 물건 11개 |
| 시작 조건 | 바르탄 영지 |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `vm_deserters_chest` 칸 105,12: DC 15.0<br>`vm_graves_chest` 칸 84,76: DC 15.0<br>`vm_wererats_chest` 칸 55,12: DC 10.0<br>`vm_cult_chest` 칸 96,65: DC 15.0<br>`servant_door` 칸 50,34: DC 15.0<br>`cellar_door` 칸 61,29: DC 25.0<br>`relic_chest` 칸 62,27: DC 20.0<br>`manor_strongbox` 칸 77,31: DC 15.0<br>`gallery_chest` 칸 218,14: DC 15.0<br>`bf_plinth_chest` 칸 143,24: DC 15.0<br>`east_wing_chest` 칸 266,86: DC 15.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/vartan_march.json:514` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## UC-049 바르탄, 먹힌 뒤: 조건이 없으면 보이지 않아야 할 말 5개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-049 |
| 목적 | 바르탄, 먹힌 뒤: 조건이 없으면 보이지 않아야 할 말 5개 |
| 시작 조건 | 바르탄, 먹힌 뒤. 깃발을 켜지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=vartan_swallowed --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 기본 파티(파이터, 로그) |
| 행동 | 아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다. |
| 대화 선택지 | [vartan_steward](../04_Dialogue_Database/vartan_steward.md)/greet 3번 「[레오닉] (레오닉이 모자를 벗는다)」: [동행: leonic]<br>[vartan_steward](../04_Dialogue_Database/vartan_steward.md)/greet 4번 「일흔 명은 걸어서 나갔어요. 전부.」: `act1_refugees_saved`<br>[vartan_steward](../04_Dialogue_Database/vartan_steward.md)/greet 5번 「캠프 사람들은… 집에 있었어요.」: `act1_odric_blackmailed` 그리고 꺼짐(`act1_refugees_given`)<br>[vartan_steward](../04_Dialogue_Database/vartan_steward.md)/greet 6번 「일흔은 문으로 갔어요. 내가 거들었어요.」: `act1_refugees_given`<br>[vartan_steward](../04_Dialogue_Database/vartan_steward.md)/greet 7번 「다 나갔어요. 마지막 한 사람까지요.」: `act1_refugees_given` 그리고 꺼짐(`vs_steward_knows`) |
| 예상 결과 | 조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다<br>조건을 채우면 나온다 |
| 확인할 월드 상태 | 바뀌는 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 선택지의 `requires`를 본다 |
| 원본 | `data/dialogues` |
| 미리 돌려 본 결과 | 모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met) |
| 관련 문서 | [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) |

## UC-050 바르탄, 먹힌 뒤: 잠긴 물건 3개

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | UC-050 |
| 목적 | 바르탄, 먹힌 뒤: 잠긴 물건 3개 |
| 시작 조건 | 바르탄, 먹힌 뒤 |
| 빠른 시작 | `godot --path . -- --map=vartan_swallowed --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 열쇠 없이 |
| 행동 | `vs_nightmares_chest` 칸 140,71: DC 15.0<br>`servant_door` 칸 50,34: DC 15.0<br>`bf_plinth_chest` 칸 143,24: DC 15.0 |
| 대화 선택지 | 없음 |
| 예상 결과 | 열쇠가 없으면 자물쇠 따기 판정을 한다<br>실패하면 열리지 않는다 |
| 확인할 월드 상태 | 열린 물건만 상태가 바뀐다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 맵 데이터의 `lock`을 본다 |
| 원본 | `data/maps/vartan_swallowed.json:78` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) |

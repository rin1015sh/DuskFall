# flags.md — 플래그·태그 등록부

> 정본 규칙: 프롬프트 5.5절. 플래그 = 대화 `set_flag`로 켜는 세계 플래그. 태그 = 대화 `auto` 판정·맵 조사(`examines[].success.unlock`)로 켜지는 대화 태그.
> 대화 `requires`는 둘 다 읽는다. 퀘스트 조건은 플래그는 `{"flag"}`, 태그는 `{"tag"}`로 읽는다.
> **굵은 이름 = 결말·막 전환 판정에 쓰는 플래그.** 읽는 곳의 `[막-번호]`는 대화 JSON 없이 장면 카드(바크·조사·맵 배치)에서 읽는 곳이다.
> '태그·엔진' = 엔진이 자동으로 켜 줘야 하는 태그(엔진 확인 필요 — engine_needs.md).

## 1막

| 이름 | 종류 | 뜻 | 켜는 곳 | 읽는 곳 |
| --- | --- | --- | --- | --- |
| `tc_prisoner` | 플래그 | 감방에서 깨어남(튜토리얼로 시작) | 컷신 `cells_wake` | 컷신 `vale_arrive`·`vale_from_below`<br>`dying_merchant` 선택지<br>배움 카드 |
| `tc_tis_joined` | 플래그 | 티스와 잠깐 함께 나감(영입 아님) | `tc_tis` | `recruit_tis` 시작<br>기름 창고의 조장(spawn when) |
| `tc_tis_gold`·`tc_tis_caught`·`tc_tis_asked` | 플래그 | 티스가 금화를 가져감 / 손을 붙잡힘 / 함께 가자는 말을 들음 | `tc_tis_exit` | `recruit_tis` 선택지(2단계에서 더 씀) |
| `tc_freed_corin`·`tc_left_corin`·`tc_braced`·`tc_tis_helped` | 플래그 | 갇힌 부녀를 꺼냄 / 두고 감 / 등으로 받침 / 티스가 도움 | `tc_trapped` | `tc_tis_exit` 시작, deeds, 퀘스트 `mq_cells` |
| `bruna_graves_laid`·`bruna_camp_funeral` | 플래그 | 사당의 죽은 이들을 다 눕힘 / 캠프에서 장례 | 조우 `ab_shrine`·`recruit_bruna_camp` | `recruit_bruna`, 퀘스트 `shrine_graves` |
| `goblin_toll_passed` | 플래그 | 공터 고블린과 말로 길을 틈(기존) | `goblin_toll` | 퀘스트 `road_goblins` |
| `knows_wagon_chest` | 플래그 | 마차의 잠긴 식량 궤짝을 앎 — 맵 flag_effects mark | `goblin_toll` | 퀘스트 `road_goblins` |
| `knows_brush_goblin` | 플래그 | 동쪽 덤불의 숨은 고블린 | 기존 대화·조사(현행 유지) | 퀘스트 `road_goblins`<br>ashbrook_vale flag_effects |
| `bandit_toll_passed` | 플래그 | 다리 통행소를 싸우지 않고 지남(기존) | bandit_toll(기존) | 퀘스트 `ashbrook_toll` |
| `tower_bluff` | 플래그 | 통행소에서 탑의 두목이 보냈다고 속임(기존) | bandit_toll(기존) | 퀘스트 `ashbrook_toll` |
| `thoughts` | 태그·엔진 | 주문 '속마음 읽기' 해금 태그(기존) | 엔진(주문 dialogue_unlock) | `goblin_toll` 선택지 |
| `goblin_bluffing` | 태그 | 고블린 두목이 허세임을 간파 | `goblin_toll(auto)` | `goblin_toll` 선택지 |
| `goblin_starving` | 태그 | 고블린이 굶주렸음을 간파 | `goblin_toll(auto)` | `goblin_toll` 선택지 |
| `goblins_fed_watch` | 플래그 | 그루샥 무리에게 식량을 나누기로 함 → 움푹 땅 평화 갈래 | `goblin_toll` | `greyear_hollow` 선택지<br>퀘스트 `ashbrook_hollow`<br>퀘스트 `road_goblins` |
| `grushak_ran` | 플래그 | 그루샥이 반쯤 다쳐 무리와 달아남 | 스폰 retreat | `recruit_torvan` 시작, 퀘스트 `road_goblins` |
| `heard_ashbrook_healer` | 플래그 | 잿개울 사당의 치유사 소문 | `dying_merchant` | 퀘스트 `mq_halfsun`<br>퀘스트 `mq_healer` |
| `found_wooden_horse` | 태그 | 행렬 짐 더미에서 나무 말 인형 발견 | ashbrook_vale 조사 `caravan_packs`(새 examine, 아이템 wooden_horse) | `recruit_torvan` 선택지 |
| `torvan_leg_hurt` | 태그 | 토르방의 다친 다리를 알아봄 | `recruit_torvan(auto)` | `recruit_torvan` 선택지 |
| `torvan_sees_mark` | 태그 | 토르방이 낙인을 알아봄 | `recruit_torvan(auto)` | `recruit_torvan` 선택지 |
| `wagon_latch_known` | 플래그 | 궤짝 바닥 고리를 앎(자물쇠가 열림) | `dying_merchant`·`dead_caravan` | ashbrook_vale flag_effects |
| `torvan_met`·`isern_met`·`tis_met` | 플래그 | 만남 — 이때부터 곁에서 한 일을 본다 | 첫 대화 | regard.json `met`, 스폰 posts, 퀘스트 |
| `torvan_asked`·`torvan_knows_cargo`·`torvan_told_freed`·`torvan_leg_tended` | 플래그 | 같이 가자고 함 / 짐이 사람이었다고 말함 / 꺼낸 부녀 이야기 / 다리를 봐 줌 | `recruit_torvan`·`torvan_graves` | 같은 대화, 퀘스트 `torvan_thirteen` |
| `torvan_graves_done`·`torvan_unsure`·`torvan_pushed`·`torvan_at_march` | 플래그 | 무덤을 같이 팜 / 아직 모르겠다고 함 / 위협이 안 통함 / 바르탄 캠프에서 만남 | `torvan_graves`·`recruit_torvan_march` | 같은 대화, 스폰 when |
| `isern_line_shrine`·`_farm`·`_bridge` | 태그 | 떼어 간 석 줄을 찾음 | ashbrook_vale 조사 셋 | `recruit_isern`, 퀘스트 `watch_inscription` |
| `isern_asked`·`isern_got_*`·`isern_lied`·`isern_lines_done`·`isern_at_wagon` | 플래그 | 부탁받음 / 한 줄씩 건넴 / 지어냄 / 석 줄 완성 / 불탄 마차에서 만남 | `recruit_isern`·`recruit_isern_wagon` | 같은 대화, 스폰 when |
| `tis_owes`·`tis_covered`·`tis_outconned`·`tis_shared_mark` | 플래그 | 티스가 빚을 짐(고갯길에서 기다림)과 그 까닭 | `recruit_tis` | 스폰 posts, `tis_road` |
| `tis_coerced`·`tis_road_met`·`tis_at_march` | 플래그 | 협박당해 달아남 / 고갯길에서 만남 / 먼저 떠남 | `recruit_tis`·`tis_road` | `recruit_tis_camp` 시작 |
| `torvan_recruited` | 플래그 | 토르방 영입 | `recruit_torvan` | 퀘스트 `cq_torvan`<br>companions.md [C-토르방-1] 시작 조건 |
| `torvan_coerced` | 플래그 | 위협으로 영입 — 1막 첫 캠프 대화 하나가 닫힘 | `recruit_torvan` | `camp_torvan_act1` 선택지<br>companions.md 1막 캠프 대화(토르방) 분기 |
| `torvan_horse_returned` | 플래그 | 나무 말을 돌려줌 — 딸 이야기가 처음 나오는 열쇠 | `recruit_torvan` | `camp_torvan_act1` 선택지<br>companions.md 1막 캠프 대화 '리네' 해금 |
| `isern_knows_script` | 태그 | 이세른이 모른다던 글자를 읽음(진실 8 떡밥) | `recruit_isern(auto)` | `recruit_isern` 선택지<br>퀘스트 `watch_inscription` |
| `inscription_dusk_rune` | 태그 | 비문의 반원 문양 = 낙인 | `recruit_isern(auto)` | `recruit_isern` 선택지<br>퀘스트 `watch_inscription` |
| `isern_corrected` | 플래그 | 역사 판정으로 이세른을 고쳐 줌 — 그녀의 신뢰 | `recruit_isern` | `camp_isern_act1` 선택지<br>companions.md [C-이세른-1] DC −2 |
| `isern_recruited` | 플래그 | 이세른 영입 | `recruit_isern` | 퀘스트 `cq_isern`<br>퀘스트 `watch_inscription`<br>companions.md [C-이세른-1] 시작 조건 |
| `dream_old_man_sad` | 태그 | 노인이 꽃을 '붙들고만' 있음을 간파 | `dream_garden_1(auto)` | `dream_garden_1` 선택지 |
| **`mark_spread_1`** | 플래그 | 낙인 1단계 수락(B1-4) — 결말 E3 조건 mark_spread_3의 1단계 | `dream_garden_1` | 퀘스트 `mq_dream_garden`<br>2막 꿈 대화 분기, 낙인 능력 해금(엔진 효과 모델 — engine_needs) |
| **`mark_refused_1`** | 플래그 | 낙인 1막 거부(B1-4) — 3막 '놓아 주기' 조건의 1/3 | `dream_garden_1` | `ashcloak_ambush` 선택지<br>`vesperon_last` 선택지<br>퀘스트 `mq_dream_garden` |
| `dream1_seen` | 플래그 | 첫 꿈을 봄 | `dream_garden_1` | 퀘스트 `mq_dream_garden`<br>퀘스트 `mq_halfsun` |
| `dream2_seen` | 플래그 | 두 번째 꿈 | `eve_of_border` | 퀘스트 `mq_dream_garden` |
| `vartan_recruiter_met` | 플래그 | 바르탄 광산 감독관을 만남 — 고블린 팔기 선택지 | `vartan_recruiter` | `greyear_hollow` 선택지<br>퀘스트 `ashbrook_hollow` |
| `tis_not_bandit` | 태그 | 티스가 산적이 아님을 간파 | `recruit_tis(auto)` | `recruit_tis` 선택지<br>퀘스트 `ashbrook_toll` |
| `tis_glove_mark` | 태그 | 티스 장갑 밑 낙인 | `recruit_tis(auto)` | `recruit_tis` 선택지 |
| `tis_recruited` | 플래그 | 티스 영입 | `recruit_tis`<br>`recruit_tis_camp` | 퀘스트 `ashbrook_toll`<br>퀘스트 `cq_tis`<br>companions.md [C-티스-1] 시작 조건 |
| `tis_coerced` | 플래그 | 협박으로 영입 | `recruit_tis` | `camp_tis_act1` 선택지<br>companions.md 1막 캠프 대화(티스) 분기 |
| `tis_covered` | 플래그 | 비밀을 덮어 주고 영입 | `recruit_tis` | `camp_tis_act1` 선택지<br>companions.md 1막 캠프 대화(티스) 분기 |
| `tis_outconned` | 플래그 | 되속이기로 영입 | `recruit_tis` | `camp_tis_act1` 선택지<br>companions.md 1막 캠프 대화(티스) 분기 |
| `tis_fled_toll` | 플래그 | 고자질 → 티스가 달아남 | `recruit_tis` | 퀘스트 `ashbrook_toll`<br>[1-14] 바르탄 캠프에 티스 재등장(spawn 조건 — engine_needs), companions.md recruit_tis_camp |
| `bruna_met`·`leonic_met`·`iren_met`·`sayra_met`·`orso_met` | 플래그 | 만남 — 이때부터 하는 일을 본다 | 첫 대화 | regard.json `met` |
| `bruna_asked` | 플래그 | 같이 가자고 했고 "무덤을 두고는 못 간다"고 함 | `recruit_bruna` | 같은 대화 시작, 퀘스트 `bruna_six` |
| `bruna_names_found` | 태그 | 여섯 사람의 이름을 봄 | ashbrook_vale 조사 `toll_board`(굴림 없음) | `recruit_bruna`·`recruit_bruna_camp` |
| `bruna_names_given`·`bruna_graves_minded` | 플래그 | 이름을 불러 줌 / 니브가 무덤을 맡음 | `recruit_bruna`(`_camp`) | 같은 대화, 퀘스트 `bruna_six` |
| `bruna_at_march` | 플래그 | 바르탄 캠프에서 만남(사당에서는 사라짐) | `recruit_bruna_camp` | 스폰 when |
| `leonic_asked`·`leonic_pressed` | 플래그 | 사양함 / 명단을 보고도 망설임 | `recruit_leonic` | `tithe_night` 선택지(leonic_comes), 퀘스트 `leonic_roll` |
| `leonic_secret_kept`·`leonic_secret_told` | 플래그 | 그림자를 비밀로 하기로 함 / 영주 앞에서 말함 | `recruit_leonic` / `tithe_night` | `recruit_leonic` 갈래 |
| `leonic_read_ledger` | 플래그 | 레오닉이 아버지의 장부를 읽음 | `recruit_leonic` | 퀘스트 `leonic_roll` |
| `iren_asked`·`iren_weighed`·`iren_went_home` | 플래그 | 호송 길에서 거절 / 이백 냥 이야기로 하룻밤 더 / 저녁의 집으로 돌아감 | `iren_convoy`·`recruit_iren_camp`·`iren_shelter_guard` | `recruit_iren_camp` 시작, camp 스폰 when |
| `sayra_asked` | 플래그 | 하룻밤 지켜보겠다고 함 | `recruit_sayra` | 같은 대화 시작 |
| `orso_freed`·`orso_came`·`orso_slept` | 플래그 | 철창에서 풀려남 / 캠프에 옴 / 신발을 신고 하룻밤 | `recruit_orso`·`recruit_orso_camp` | `orso_relics` 진입, 스폰 when |
| `wait_iren`·`wait_sayra`·`wait_orso` | 플래그 | 하룻밤 기다림(긴 휴식에 지워짐) | 각 캠프 대화 | 같은 대화 시작 |
| `knows_olune` | 태그 | 브루나가 올루네 사제임을 앎 | `recruit_bruna(auto)` | `recruit_bruna` 선택지 |
| `bruna_exhausted` | 태그 | 브루나가 지쳤음을 간파 | `recruit_bruna(auto)` | `recruit_bruna` 선택지 |
| `bruna_hides_mark` | 태그 | 브루나도 낙인을 숨김 | `recruit_bruna(auto)` | `recruit_bruna` 선택지 |
| `knows_dusk_handprint` | 플래그 | 진실 2: 낙인 = 저녁 손자국 | `recruit_bruna` | 퀘스트 `mq_halfsun`<br>퀘스트 `mq_healer`<br>퀘스트 `shrine_graves` |
| `heard_house_rumor` | 플래그 | 저녁의 집 소문 | `recruit_bruna` | 퀘스트 `mq_halfsun`<br>퀘스트 `mq_house_of_evening` |
| `bruna_fight_together` | 플래그 | 사당 전투를 함께 하기로(또는 노래 실패) — 숨은 시체 등장 | `recruit_bruna` | `recruit_bruna` 선택지<br>퀘스트 `shrine_graves`<br>ashbrook_vale 사당 구역 적 등장(engine_needs: 플래그로 스폰) |
| `bruna_song_sung` | 플래그 | 노래로 무덤을 눕힘 — 전투 없음 | `recruit_bruna` | 퀘스트 `shrine_graves`<br>`cloister_song` 판정 DC 12<br>companions.md [C-브루나-1] 분기(목소리 유혹 DC −2) |
| `bruna_recruited` | 플래그 | 브루나 영입 | `recruit_bruna` | 퀘스트 `cq_bruna`<br>companions.md [C-브루나-1] 시작 조건 |
| `hollow_hungry` | 태그 | 움푹 땅 무리 대부분이 새끼·늙은이 | `greyear_hollow(auto)` | `greyear_hollow` 선택지 |
| `greyear_origin_known` | 태그 | 회색귀 부족의 출신을 앎 | `greyear_hollow(auto)` | `greyear_hollow` 선택지 |
| `greyear_story_heard` | 플래그 | 회색귀의 굴이 저녁에 삼켜진 이야기 | `greyear_hollow` | `greyear_hollow` 선택지<br>퀘스트 `ashbrook_hollow` |
| **`goblins_resettled`** | 플래그 | B1-2: 무리가 불탄 농가에 정착 | `greyear_hollow` | 퀘스트 `ashbrook_hollow`<br>퀘스트 `sq_greyear_warren`<br>[2-S01] 지름길, 03_act3 7.2 에필로그 |
| **`goblins_sold`** | 플래그 | B1-2: 무리를 바르탄 광산에 팖 | `greyear_hollow` | `abbess_serei` 선택지<br>퀘스트 `ashbrook_hollow`<br>퀘스트 `sq_greyear_warren`<br>[2-05] 쉼터 줄 끝, 03_act3 7.2 |
| `goblins_scattered` | 플래그 | B1-2: 무리를 쫓아냄 | `greyear_hollow` | 퀘스트 `ashbrook_hollow`<br>[2-S01] 굴 입구 흔적 |
| **`goblins_slain`** | 플래그 | B1-2: 무리와 싸움 | `greyear_hollow` | 퀘스트 `ashbrook_hollow`<br>[2-S01] 망령 소굴 |
| `saw_dusk_wolf` | 태그 | 숲의 황혼 물든 늑대를 살펴봄(작은 떡밥) | ashbrook_vale 조사 `dusk_wolf_corpse`(새 examine, grove 구역) | 퀘스트 `ashbrook_beasts` |
| `ashcloak_reluctant` | 태그 | 사이라가 내키지 않아 함 | `ashcloak_ambush(auto)` | `ashcloak_ambush` 선택지 |
| `ashcloak_heraldry` | 태그 | 재망토 = 에셀모어 기사의 상복 | `ashcloak_ambush(auto)` | `ashcloak_ambush` 선택지 |
| `knows_vesperon_name` | 플래그 | 진실 4: 베스페론의 이름 | `ashcloak_ambush` | `camp_torvan_act1` 선택지<br>퀘스트 `mq_ashcloak`<br>퀘스트 `mq_halfsun` |
| `torvan_knew_ashcloak` | 플래그 | 토르방이 재망토를 알아봄 | `ashcloak_ambush` | `torvan_bors` 선택지<br>companions.md [C-토르방-1] 보르스 대화 추가 선택지 |
| `isern_flinched` | 플래그 | 베스페론 이름에 이세른이 펜을 떨어뜨림 | `ashcloak_ambush` | `camp_isern_act1` 선택지<br>companions.md [C-이세른-1] '몰아붙이기' 선택지 해금 |
| **`ashcloak_truce`** | 플래그 | B1-3: 휴전 | `ashcloak_ambush` | `eve_of_border` 선택지<br>`marok_camp` 선택지<br>퀘스트 `mq_ashcloak`<br>[2-03] 정찰대 중립 |
| `ashcloak_fled` | 플래그 | B1-3: 재망토가 물러남 | `ashcloak_ambush` | `marok_camp` 선택지<br>퀘스트 `mq_ashcloak`<br>[2-S03] 추격조 |
| **`ashcloak_slain`** | 플래그 | B1-3: 재망토와 싸움 | `ashcloak_ambush` | `marok_camp` 선택지<br>퀘스트 `mq_ashcloak`<br>[2-S03] 복수조, [3-03] 적대 |
| `leonic_shadow_lag` | 태그 | 레오닉 그림자가 늦게 움직임 | `recruit_leonic(auto)` | `recruit_leonic` 선택지 |
| `leonic_pact_glimpsed` | 플래그 | 점등인 계약의 첫 징후를 짚음 | `recruit_leonic` | 퀘스트 `cq_leonic`<br>companions.md [C-레오닉-2] 선택지(2막) |
| `leonic_recruited` | 플래그 | 레오닉 영입 | `recruit_leonic` | 퀘스트 `cq_leonic`<br>companions.md [C-레오닉-1] 시작 조건 |
| `orel_rehearsed` | 태그 | 오렐 수사의 말이 연습된 것임을 간파 | `house_outpost(auto)` | `house_outpost` 선택지 |
| `saw_iren_pause` | 태그 | 이렌이 숨을 멈추는 것을 봄 | `house_outpost(auto)`<br>`iren_tithe(auto)` | `house_outpost` 선택지 |
| `house_cure_offered` | 플래그 | 표면 목표 1: 저녁의 집이 낙인을 고친다 | `house_outpost` | `abbess_serei` 선택지<br>퀘스트 `mq_halfsun`<br>퀘스트 `mq_house_of_evening`<br>[2-04] 정문 열림 |
| `heard_lord_sends` | 플래그 | 영주가 사람을 '보낸다' | `house_outpost` | 퀘스트 `mq_house_of_evening`<br>퀘스트 `mq_vartan_tithe` |
| `met_iren` | 플래그 | 이렌을 앎 | `house_outpost` | 퀘스트 `mq_house_of_evening` |
| `tithe_ledger_found` | 태그 | 헌납 장부 발견 | vartan_march 조사 `tithe_ledger`(새 examine, 장원 서고 — 지능·조사 DC 14. 실패해도 레오닉 동행 시 그녀가 서랍을 열어 줌: 별도 examine `tithe_ledger_leonic` DC 5) | `camp_leonic_act1` 선택지<br>`tithe_night` 선택지<br>퀘스트 `mq_vartan_tithe` |
| `odric_lying` | 태그 | 끌려가는 이들이 묶여 있음을 간파 | `tithe_night(auto)` | `tithe_night` 선택지 |
| `leonic_defied_father` | 플래그 | 레오닉이 아버지에게 맞섬(평화 구원) | `tithe_night` | `camp_leonic_act1` 선택지<br>퀘스트 `cq_leonic`<br>companions.md [C-레오닉-2] 시작 분기 |
| `leonic_stood_by_father` | 플래그 | 레오닉이 아버지 편에 남음 | `tithe_night` | `camp_leonic_act1` 선택지<br>퀘스트 `cq_leonic`<br>companions.md 1막 캠프 대화(레오닉) — leonic_dark 판정 |
| **`act1_refugees_saved`** | 플래그 | B1-1 선: 헌납을 막음 | `tithe_night` | `camp_torvan_act1` 선택지<br>퀘스트 `mq_crossing`<br>퀘스트 `mq_vartan_tithe`<br>[2-02] 물방앗간 피난처, 03_act3 7.2 |
| **`act1_refugees_given`** | 플래그 | B1-1 악: 헌납을 도움 | `tithe_night` | `abbess_serei` 선택지<br>`camp_bruna_act1` 선택지<br>`camp_torvan_act1` 선택지<br>`eve_of_border` 선택지<br>퀘스트 `mq_crossing`<br>퀘스트 `mq_vartan_tithe`<br>[2-02] 출장 수도원, [2-05] 쉼터의 일흔 |
| **`act1_odric_blackmailed`** | 플래그 | B1-1 기회주의: 오드릭 협박 | `tithe_night` | `eve_of_border` 선택지<br>퀘스트 `mq_crossing`<br>퀘스트 `mq_vartan_tithe`<br>퀘스트 `sq_deferred_tithe`<br>[2-S02] 빚쟁이, [2-09] 천문관 열쇠 |
| `act1_seven_truth` | 플래그 | 진실 6: 15년 전 같은 표식의 일곱 | `eve_of_border` | 퀘스트 `mq_crossing`<br>퀘스트 `mq_halfsun` |
| **`act2_started`** | 플래그 | 2막 시작(막 전환) | `border_threshold` | 퀘스트 `mq_crossing`<br>퀘스트 `mq_halfsun`<br>2막 전체 |
| `torvan_in_party` | 태그·엔진 | 토르방이 파티에 있음 | 엔진 자동(engine_needs) | `ashcloak_ambush` 선택지<br>`border_threshold` 선택지<br>`camp_last_night` 선택지<br>`camp_sayra_act1` 선택지<br>`garden_vesperon` 선택지<br>`marok_camp` 선택지<br>`sayra_gate` 선택지<br>`torvan_bors` 선택지 |
| `isern_in_party` | 태그·엔진 | 이세른이 파티에 있음 | 엔진 자동(engine_needs) | `ashcloak_ambush` 선택지<br>`camp_last_night` 선택지<br>`garden_vesperon` 선택지<br>`isern_maren` 선택지<br>`spare_anchor` 선택지 |
| `leonic_in_party` | 태그·엔진 | 레오닉이 파티에 있음 | 엔진 자동(engine_needs) | `camp_last_night` 선택지<br>`gnomon_gate` 선택지<br>`lamplighter_bells` 선택지<br>`lamplighter_bill` 선택지<br>`tithe_night` 선택지 |
| `tis_in_party` | 태그·엔진 | 티스가 파티에 있음 | 엔진 자동(engine_needs) | `camp_last_night` 선택지<br>`orso_relics` 선택지<br>`per_arrives` 선택지<br>`tis_ida` 선택지<br>`tis_rowena` 선택지 |
| `bruna_in_party` | 태그·엔진 | 브루나가 파티에 있음 | 엔진 자동(engine_needs) | `abbess_serei` 선택지<br>`bruna_mio` 선택지<br>`camp_last_night` 선택지<br>`camp_orso_act1` 선택지<br>`olune_last` 선택지 |
| `wreck_calc_found` | 태그 | 불탄 마차의 천문원 계산서(I. M. 서명) | ember_road 조사 `wreck_chest`(지능·조사 DC 12) | `camp_isern_act1` 선택지 |
| `knows_marok_order` | 플래그 | 관문 폐쇄 명령서 서명 = 마로크 엘스 | `torvan_bors` | `marok_camp` 선택지<br>퀘스트 `cq_torvan` |
| `torvan_captain_killed` | 플래그 | 토르방이 보르스를 벰 | `torvan_bors` | 퀘스트 `cq_torvan`<br>[C-토르방-2] 첫 캠프 대사, 에필로그 |
| `torvan_captain_spared` | 플래그 | 보르스를 살려 둠 | `torvan_bors` | 퀘스트 `cq_torvan`<br>[2-02] 피난처의 보르스 바크 |
| `torvan_captain_given` | 플래그 | 보르스를 저녁의 집에 보냄 | `torvan_bors` | 퀘스트 `cq_torvan`<br>[2-11] 관문 입구의 굳은 보르스 |
| `torvan_told_rine` | 플래그 | 딸 리네 이야기를 처음 들음 | `camp_torvan_act1` | 퀘스트 `cq_torvan` |
| `torvan_trusts_party` | 플래그 | 헌납을 막아 토르방의 신뢰를 얻음 | `camp_torvan_act1` | `torvan_gate` 선택지 |
| `torvan_stays_bitter` | 플래그 | 악 루트에서도 딸 때문에 남음(설득 20) | `camp_torvan_act1` | `camp_torvan_act2` 선택지 |
| **`torvan_left`** | 플래그 | 악 루트 — 토르방 이탈 | `camp_torvan_act1`<br>`camp_torvan_act2` | 퀘스트 `cq_torvan`<br>engine leave_party, 03_act3 7.3 |
| `ida_knows` | 태그 | 이다가 이미 알고 있음 | `tis_ida(auto)` | `tis_ida` 선택지 |
| `tis_widow_told` | 플래그 | 티스가 과부에게 사실대로 말함 | `tis_ida` | `camp_tis_act1` 선택지<br>퀘스트 `cq_tis` |
| `tis_widow_voiced` | 플래그 | 한 번 더 목소리 — 표식이 진짜 목소리를 끌어옴 | `tis_ida` | `camp_tis_act1` 선택지<br>퀘스트 `cq_tis` |
| `tis_told_father` | 플래그 | 티스의 아버지 이야기 | `camp_tis_act1` | 퀘스트 `cq_tis` |
| `tis_voice_scared` | 플래그 | 티스가 표식 목소리를 두려워함 | `camp_tis_act1` | 퀘스트 `cq_tis` |
| **`bruna_voice_answered`** | 플래그 | 브루나가 목소리(베스페론)를 부름 | `bruna_mio` | `camp_bruna_act1` 선택지<br>`olune_last` 선택지<br>퀘스트 `cq_bruna` |
| `bruna_voice_refused` | 플래그 | 목소리를 부르지 않음 | `bruna_mio` | `camp_bruna_act1` 선택지<br>퀘스트 `cq_bruna` |
| `bruna_told_brewery` | 플래그 | 양조장 꿈 | `camp_bruna_act1` | `bruna_high_priest` 선택지<br>퀘스트 `cq_bruna` |
| **`bruna_left`** | 플래그 | 악 루트 — 브루나 이탈 | `camp_bruna_act1` | 퀘스트 `cq_bruna`<br>engine leave_party, 결말 슬라이드 |
| `isern_told_maren` | 플래그 | 마렌 이야기 | `camp_isern_act1` | 퀘스트 `cq_isern` |
| `isern_pressed` | 플래그 | 계산서로 이세른을 몰아붙임 — 2막 진실이 빨라짐 | `camp_isern_act1` | 퀘스트 `cq_isern` |
| `isern_spared_doubt` | 플래그 | 넘어가 줌 — 2막에 그가 스스로 말함 | `camp_isern_act1` | 퀘스트 `cq_isern` |
| **`leonic_dark`** | 플래그 | 어두운 레오닉 — '셈을 배우겠다' | `camp_leonic_act1` | `gnomon_gate` 선택지<br>`lamplighter_bill` 선택지<br>퀘스트 `cq_leonic`<br>[C-레오닉-2] 값을 치르기 선택지, 결말 '아버지의 딸' |
| `leonic_doubts_father` | 플래그 | 아버지 편에 남았지만 흔들림 | `camp_leonic_act1` | 퀘스트 `cq_leonic` |
| `leonic_hat_off` | 플래그 | 레오닉이 사람들 앞에서 모자를 벗음 | `camp_leonic_act1` | `lamplighter_bill` 선택지 |
| `leonic_pact_mentioned` | 플래그 | 계약이 있다고 처음 말함 | `camp_leonic_act1` | 퀘스트 `cq_leonic` |
| `iren_told_illness` | 플래그 | 이렌의 병 이야기(선 루트에서도) | `iren_tithe` | 퀘스트 `cq_iren` |
| **`iren_withdrew`** | 플래그 | 선 루트 — 이렌이 헌납에서 물러남 | `iren_tithe` | `vesperon_last` 선택지<br>퀘스트 `cq_iren`<br>[C-이렌-2] 선 루트 NPC로 재등장 |
| **`iren_recruited`** | 플래그 | 악 루트 — 이렌 영입 | `recruit_iren_camp` | `abbess_serei` 선택지<br>퀘스트 `cq_iren` |
| `iren_let_one_go` | 플래그 | 노인 하스킨을 놓아줌 — 이렌의 첫 흔들림 | `iren_convoy` | `camp_iren_act1` 선택지<br>`iren_hospice` 선택지<br>`iren_last` 선택지<br>퀘스트 `cq_iren` |
| `iren_convoy_complete` | 플래그 | 끝까지 호송 | `iren_convoy` | 퀘스트 `cq_iren` |
| `iren_mentioned_stars` | 플래그 | 고향 별 이야기 | `camp_iren_act1` | 퀘스트 `cq_iren` |
| `dead_marok` | 태그·엔진 | 마로크 엘스 사망(엔진: story_id `marok` 사망 시 자동) | 엔진 자동(engine_needs H13) | `calledan_factions` 선택지<br>`camp_sayra_act3` 선택지<br>퀘스트 `mq_ashcloak`<br>calledan_factions, camp_sayra_act3, mq_ashcloak |
| `dead_serei` | 태그·엔진 | 세레이 담 사망(story_id `serei`) | 엔진 자동(H13) | `calledan_factions` 선택지<br>퀘스트 `mq_house_of_evening`<br>calledan_factions, mq_house_of_evening |
| `dead_orel` | 태그·엔진 | 오렐 수사 사망(story_id `orel`) | 엔진 자동(H13) | `calledan_factions` 선택지<br>calledan_factions house_heir |
| `dead_osrel` | 태그·엔진 | 부원장 오스렐 사망(story_id `osrel`) | 엔진 자동(H13) | `calledan_factions` 선택지<br>calledan_factions osrel |
| `dead_teven` | 태그·엔진 | 첫째 닻 테반 사망(story_id `teven`) | 엔진 자동(H13) | 퀘스트 `sq_first_anchor`<br>sq_first_anchor |

## 2막

| 이름 | 종류 | 뜻 | 켜는 곳 | 읽는 곳 |
| --- | --- | --- | --- | --- |
| `dream3_seen` | 플래그 | 세 번째 꿈 — 호박 정원 위치 | `dream_garden_3` | 퀘스트 `mq_dream_garden` |
| **`mark_spread_2`** | 플래그 | 낙인 2단계(저녁 걸음) — E3 조건 사다리 | `dream_garden_3` | 퀘스트 `mq_dream_garden` |
| **`mark_refused_2`** | 플래그 | 낙인 2막 거부 — '놓아 주기' 2/3 | `dream_garden_3` | `vesperon_last` 선택지<br>퀘스트 `mq_dream_garden` |
| `serei_believes` | 태그 | 세레이가 진심으로 믿음 | `abbess_serei(auto)` | `abbess_serei` 선택지 |
| `serei_met_bruna` | 플래그 | 세레이와 브루나가 같은 목소리를 들었음을 확인 | `abbess_serei` | `camp_bruna_act2` 선택지<br>맵 olune_sanctum 스폰(세레이) |
| `house_truth_seen` | 플래그 | 진실 7·반전 1: 치료 = 수집 | `abbess_serei` | `garden_vesperon` 선택지<br>퀘스트 `mq_halfsun`<br>퀘스트 `mq_house_of_evening` |
| `shelter_fading` | 태그 | 쉼터 앞줄이 닳고 있음을 간파 | `abbess_serei(auto)` | `abbess_serei` 선택지 |
| `found_greyears_frozen` | 플래그 | 팔린 회색귀가 쉼터에 굳어 있음(B1-2 결과) | `abbess_serei` | 퀘스트 `mq_house_of_evening`<br>퀘스트 `sq_greyear_warren` |
| **`house_kept_freed`** | 플래그 | B2-1: 쉼터를 해방 | `abbess_serei` | `vesperon_last` 선택지<br>퀘스트 `mq_house_of_evening`<br>[3-01] 성문 행렬, 03_act3 7.2 |
| **`house_protected`** | 플래그 | B2-1: 쉼터 보호 — 해시계탑 문이 열림 | `abbess_serei` | `calledan_factions` 선택지<br>퀘스트 `mq_house_of_evening`<br>03_act3 7.2 |
| **`house_seized`** | 플래그 | B2-1: 저녁의 집 차지 | `abbess_serei` | `calledan_factions` 선택지<br>`camp_torvan_act2` 선택지<br>퀘스트 `mq_house_of_evening` |
| **`ashcloak_allied`** | 플래그 | 재망토 동맹 | `marok_camp` | `calledan_factions` 선택지<br>퀘스트 `mq_ashcloak` |
| `marok_forgave` | 플래그 | 사이라 일을 용서받음 | `marok_camp` | 퀘스트 `mq_ashcloak` |
| `knows_seven_anchors` | 플래그 | 진실 8(반): 일곱 닻 | `marok_camp` | 퀘스트 `mq_halfsun`<br>퀘스트 `mq_seven_anchors` |
| `marok_asked_cut` | 플래그 | 마로크가 아들 카스를 끊어 달라 청함 | `marok_camp` | 퀘스트 `mq_ashcloak`<br>퀘스트 `mq_seven_anchors` |
| `torvan_met_marok` | 플래그 | 토르방과 마로크 대면 | `marok_camp` | `camp_torvan_act2` 선택지 |
| `has_dawn_shard` | 플래그·태그(아이템은 리네에게 쓰면 사라짐) | 새벽 조각 소지(마로크=플래그, 구덩이 조사=태그) | `marok_camp`<br>amber_fields 조사 `fallen_sunshard`(지혜·지각 DC 14, 아이템 dawn_shard) | `torvan_rine` 선택지<br>퀘스트 `sq_dawn_shard` |
| `knows_cut_hastens` | 플래그 | 진실 10·반전 2: 끊으면 해넘이가 빨라짐 | `seventh_anchor` | 퀘스트 `mq_halfsun`<br>퀘스트 `mq_seven_anchors` |
| **`seventh_anchor_cut`** | 플래그 | B2-2: 카스를 끊음 — 시한 단축, 관문 마을 깨어남 | `seventh_anchor` | `torvan_rine`·`sayra_gate` 시작 갈래, `sky_sinks`, `marok_camp` 선택지, 맵 seventh_gate 스폰·figures·하늘 밝기<br>퀘스트 `mq_seven_anchors`<br>[3-01] 종 순서, [3-S01] 닫힘, 03_act3 7.2 |
| `os_priests_rest` | 플래그 | 회랑 사제들을 장례 노래로 눕힘 — 전투 없음 | `cloister_song` | 맵 olune_sanctum 스폰·figures |
| `seventh_anchor_kept` | 플래그 | B2-2: 닻 유지 | `seventh_anchor` | 퀘스트 `mq_seven_anchors`<br>퀘스트 `sq_first_anchor`<br>03_act3 7.2 |
| `vesperon_met` | 플래그 | 베스페론 첫 대면 | `garden_vesperon` | `camp_isern_act2` 선택지<br>퀘스트 `mq_dream_garden` |
| `vesperon_sincere` | 태그 | 베스페론이 거짓말을 안 함 | `garden_vesperon(auto)` | `garden_vesperon` 선택지 |
| `knows_vesperon_goal` | 플래그 | 진실 9: 끝맺음의 자리 | `garden_vesperon`<br>`olune_last` | 퀘스트 `mq_halfsun` |
| **`vesperon_heard_out`** | 플래그 | B2-4: 끝까지 들음 — 3막 설득 DC 낮아짐 | `garden_vesperon` | `vesperon_last` 선택지<br>퀘스트 `mq_dream_garden` |
| **`vesperon_defied`** | 플래그 | B2-4: 거부 — 3막 대면이 전투로 시작 | `garden_vesperon` | `vesperon_last` 선택지<br>퀘스트 `mq_dream_garden` |
| **`vesperon_bargained`** | 플래그 | B2-4: 동료 소원 거래 | `garden_vesperon` | 퀘스트 `mq_dream_garden` |
| `bargain_for_torvan` | 플래그 | 거래 대상: 토르방(리네) | `garden_vesperon` | `torvan_gate` 선택지 |
| `bargain_for_isern` | 플래그 | 거래 대상: 이세른(마렌) | `garden_vesperon` | `isern_maren` 선택지 |
| `bargain_for_iren` | 플래그 | 거래 대상: 이렌(병) | `garden_vesperon` | `camp_iren_act2` 선택지 |
| `garden_awake` | 플래그 | 정원 석상이 깨어 있음(빠져나가면 꺼진다) | `garden_vesperon` | 맵 amber_garden 스폰·figures |
| `dead_keeper_<이름>` | 엔진 | 쓰러뜨린 정원 수호자(lisea·first·second·third·grandson·teacher) | 엔진 자동(`story_id`) | 맵 amber_garden 스폰·figures |
| `bark_garden_vesperon_<동료>` | 엔진 | 대화 뒤 한마디를 이미 함 | 엔진 자동(after_talk) | 대화 `after` |
| `knows_seven_bells` | 플래그 | 진실 11: 일곱 번의 종 | `lamplighter_bells` | 퀘스트 `mq_halfsun`<br>퀘스트 `mq_seven_bells` |
| `knows_wick` | 플래그 | 진실 11: 주인공 낙인 = 해의 심지 | `lamplighter_bells` | `calledan_threshold` 선택지<br>`vesperon_last` 선택지<br>퀘스트 `mq_halfsun`<br>퀘스트 `mq_seven_bells` |
| **`act3_started`** | 플래그 | 3막 시작(막 전환) | `calledan_threshold` | 퀘스트 `mq_gnomon`<br>퀘스트 `mq_halfsun`<br>퀘스트 `mq_seven_anchors`<br>퀘스트 `mq_seven_bells`<br>퀘스트 `sq_dawn_shard`<br>3막 전체 |
| `per_in_camp` | 플래그 | 티스의 아버지 페르가 캠프에 | `per_arrives` | `camp_tis_act2` 선택지<br>[3-05] 페르의 침상 |
| `met_rowena` | 플래그 | 티스가 로웨나를 만남 | `tis_rowena` | `camp_tis_act2` 선택지 |
| `rine_knows_father` | 플래그 | 리네가 아빠를 알아봄 | `torvan_rine` | 퀘스트 `cq_torvan` |
| `torvan_accepts_rine` | 플래그 | '아저씨면 됐다' | `camp_torvan_act2` | 퀘스트 `cq_torvan` |
| `tis_own_voice` | 플래그 | 티스가 자기 목소리로 이름을 부름 | `camp_tis_act2` | `tis_last_night` 선택지<br>퀘스트 `cq_tis` |
| `tis_left` | 플래그 | 폭로로 티스 이탈 | `camp_tis_act2` | 퀘스트 `cq_tis` |
| `isern_chose_himself` | 플래그 | 이세른이 스스로 봉인을 깸 | `isern_letter` | 퀘스트 `cq_isern` |
| `isern_left` | 플래그 | '공범'으로 이세른 이탈(3막 계산의 방에서 재등장) | `camp_isern_act2` | `isern_maren` 선택지<br>퀘스트 `cq_isern` |
| **`olune_released`** | 플래그 | B2-3(브루나 없음): 올루네를 보냄 | `olune_last` | 결말 슬라이드(03_act3 8절) |
| **`olune_given_to_king`** | 플래그 | B2-3(브루나 없음): 자리를 왕에게 | `olune_last` | 결말 슬라이드(03_act3 8절) |
| `iren_in_party` | 태그·엔진 | 이렌이 파티에 있음 | 엔진 자동 | `camp_last_night` 선택지<br>`garden_vesperon` 선택지<br>`spare_anchor` 선택지 |
| **`torvan_daughter_woken`** | 플래그 | [C-토르방-2] 리네를 깨움(뒤에 닻을 끊어 깨어나도) | `torvan_rine`, `torvan_rine_alone`(떠난 토르방) | `camp_torvan_act2` 선택지<br>`vesperon_last` 선택지<br>퀘스트 `cq_torvan`<br>퀘스트 `sq_dawn_shard` |
| **`torvan_daughter_left`** | 플래그 | [C-토르방-2] 끝까지 기다림 | `torvan_rine` | `camp_torvan_act2` 선택지<br>`torvan_gate` 선택지<br>퀘스트 `cq_torvan` |
| `tis_mother_tricked` | 플래그 | [C-티스-2] 엄마를 속여 데려옴 | `tis_rowena` | `camp_tis_act2` 선택지<br>`tis_last_night` 선택지<br>퀘스트 `cq_tis`<br>camp_tis_act2 |
| **`tis_mother_let_go`** | 플래그 | [C-티스-2] 엄마를 놓아줌 | `tis_rowena` | 퀘스트 `cq_tis`<br>결말 '엄마의 저녁으로' |
| `tis_mother_exposed` | 플래그 | [C-티스-2] 고요골 폭로 | `tis_rowena` | 퀘스트 `cq_tis`<br>[3-S02] 고요골 소식 |
| **`isern_memory_restored`** | 플래그 | [C-이세른-2] 봉인을 깸 — 3막 계산 뒤집기 가능 | `isern_letter` | `calledan_factions` 선택지<br>`camp_isern_act2` 선택지<br>`isern_maren` 선택지<br>퀘스트 `cq_isern`<br>퀘스트 `mq_seven_anchors` |
| `observatory_sealed_open` | 플래그 | 이세른의 인장으로 천문관 문이 열림 | `isern_observatory_door` | 맵 old_observatory unlock |
| `osrel_withdrew` | 플래그 | 오스렐이 설득되어 물러남 | `osrel` | (3막 `calledan_factions` osrel은 `!dead_osrel`로) |
| `isern_letter_burned` | 플래그 | [C-이세른-2] 편지를 태움 — 3막 DC 22 | `isern_letter` | `camp_isern_act2` 선택지<br>`isern_maren` 선택지<br>퀘스트 `cq_isern` |
| **`bruna_goddess_released`** | 플래그 | [C-브루나-2] 올루네를 보냄 | `olune_last` | `camp_bruna_act2` 선택지<br>퀘스트 `cq_bruna` |
| **`bruna_mantle_taken`** | 플래그 | [C-브루나-2] 올루네의 빛 — E5 조건 | `olune_last` | `camp_bruna_act2` 선택지<br>`last_bell` 선택지<br>퀘스트 `cq_bruna` |
| **`bruna_voice_embraced`** | 플래그 | [C-브루나-2] 목소리 수락 — 브루나 이탈, 3막 적 | `olune_last` | 퀘스트 `cq_bruna` |
| **`leonic_pact_broken`** | 플래그 | [C-레오닉-2] 계약 깨기 | `lamplighter_bill` | `camp_leonic_act2` 선택지<br>`gnomon_gate` 선택지<br>퀘스트 `cq_leonic`<br>[3-S02] 바르탄 소식, [3-06] 오드릭 |
| `leonic_pact_renegotiated` | 플래그 | [C-레오닉-2] 재협상 | `lamplighter_bill` | `camp_leonic_act2` 선택지<br>퀘스트 `cq_leonic` |
| **`leonic_paid_with_ally`** | 플래그 | [C-레오닉-2] 동료의 눈으로 값을 치름(악) | `lamplighter_bill` | `camp_leonic_act2` 선택지<br>퀘스트 `cq_leonic`<br>2막 단계 처리: 파티의 티스/이세른 이탈·실명 — engine_needs |
| **`iren_faith_kept`** | 플래그 | [C-이렌-2] 믿음 유지 | `iren_hospice` | `camp_iren_act2` 선택지<br>퀘스트 `cq_iren` |
| **`iren_turned`** | 플래그 | [C-이렌-2] 저녁의 집에 등을 돌림 | `iren_hospice` | `camp_iren_act2` 선택지<br>`iren_last` 선택지<br>퀘스트 `cq_iren` |
| **`iren_freed_kept`** | 플래그 | [C-이렌-2] 멈춘 이들을 깨움 | `iren_hospice` | `camp_iren_act2` 선택지<br>퀘스트 `cq_iren` |

## 3막·결말

| 이름 | 종류 | 뜻 | 켜는 곳 | 읽는 곳 |
| --- | --- | --- | --- | --- |
| `dream4_seen` | 플래그 | 마지막 꿈 | `dream_garden_4` | 퀘스트 `mq_dream_garden` |
| **`mark_spread_3`** | 플래그 | 낙인 3단계 — E3 조건 | `dream_garden_4` | `camp_sayra_act3` 선택지<br>`last_bell` 선택지<br>퀘스트 `mq_dream_garden` |
| **`mark_refused_3`** | 플래그 | 세 번째 거부 — '놓아 주기'(E1b) 조건 | `dream_garden_4` | `vesperon_last` 선택지<br>퀘스트 `mq_dream_garden` |
| **`act3_with_ashcloak`** | 플래그 | B3-1: 재망토와 함께 | `calledan_factions` | 퀘스트 `mq_ashcloak`<br>퀘스트 `mq_gnomon` |
| **`act3_with_house`** | 플래그 | B3-1: 저녁의 집과 함께 — 정문이 열림 | `calledan_factions` | `gnomon_gate` 선택지<br>퀘스트 `mq_ashcloak`<br>퀘스트 `mq_gnomon`<br>퀘스트 `mq_house_of_evening` |
| **`act3_alone`** | 플래그 | B3-1: 혼자 | `calledan_factions` | 퀘스트 `mq_ashcloak`<br>퀘스트 `mq_gnomon` |
| `observatory_calmed` | 플래그 | 이세른·오스렐이 황혼 물든 마법사를 멈춤 | `calledan_factions` | 퀘스트 `mq_gnomon` |
| `greyear_tunnel_map` | 태그 | 회색귀 하수로 지도(2막 옛 굴, resettled) | greyear_warren 조사 `greyear_map`(지혜·생존 DC 10) | `gnomon_gate` 선택지 |
| `lamplighter_yielded` | 플래그 | 점등인이 등을 내려놓음(설득) | `gnomon_gate` | 퀘스트 `mq_gnomon` |
| **`leonic_opened_land`** | 플래그 | [C-레오닉-3] 영지를 엶 | `gnomon_gate` | 퀘스트 `cq_leonic` |
| **`leonic_kept_tithe`** | 플래그 | [C-레오닉-3] 헌납을 이어 감 | `gnomon_gate` | 퀘스트 `cq_leonic` |
| **`leonic_lamp_out`** | 플래그 | [C-레오닉-3] 마지막 등불을 끔 | `gnomon_gate` | 퀘스트 `cq_leonic` |
| **`iren_made_anchor`** | 플래그 | B3-2: 이렌을 예비 닻으로 | `spare_anchor` | 퀘스트 `cq_iren` |
| **`isern_made_anchor`** | 플래그 | B3-2: 이세른을 예비 닻으로 | `spare_anchor` | 퀘스트 `cq_isern` |
| `anchors_given` | 플래그 | 예비 닻을 내줌 — 설득 선택지 하나 | `spare_anchor` | `vesperon_last` 선택지<br>퀘스트 `mq_gnomon` |
| `anchors_left` | 플래그 | 예비 닻 없음 — 베스페론이 먼저 잡기 시작 | `spare_anchor` | 퀘스트 `mq_gnomon` |
| `knows_sunset_cost` | 플래그 | 진실 12: 자연 해넘이의 대가 — 올루네([2-14])·오스렐 계산 조사([2-09] `osrel_calc`)·베스페론([3-11]) 셋 중 어디서든 | `olune_last`<br>`vesperon_last`<br>[2-09] 조사 `osrel_calc`(같은 이름으로 unlock) | 퀘스트 `mq_halfsun` |
| `first_anchor_cut` | 플래그 | 첫째 닻 테반을 끊음 — 설득 선택지 | `first_anchor` | `vesperon_last` 선택지<br>퀘스트 `sq_first_anchor` |
| `first_anchor_kept` | 플래그 | [3-S01] 테반을 그대로 둠 — `sq_first_anchor` 끝맺음 | `first_anchor` | 퀘스트 `sq_first_anchor` |
| `knows_teven_why` | 플래그 | 테반이 자원한 이유 | `first_anchor` | 퀘스트 `sq_first_anchor` |
| **`act3_vesperon_yielded`** | 플래그 | B3-3: 베스페론이 내려놓음 | `vesperon_last` | `last_bell` 선택지<br>퀘스트 `mq_gnomon` |
| **`act3_vesperon_fell`** | 플래그 | B3-3: 베스페론과 싸움 | `vesperon_last` | `last_bell` 선택지<br>퀘스트 `mq_gnomon` |
| **`act3_sided_with_vesperon`** | 플래그 | B3-3: 베스페론 편 | `vesperon_last` | `iren_last` 선택지<br>`last_bell` 선택지<br>퀘스트 `mq_gnomon` |
| **`act3_claimed_seat`** | 플래그 | B3-3: 주인공이 해를 잡겠다고 함 | `vesperon_last` | `iren_last` 선택지<br>`last_bell` 선택지<br>퀘스트 `mq_gnomon` |
| **`act3_sun_set_free`** | 플래그 | B3-4 → E1·E1b | `last_bell` | 퀘스트 `mq_gnomon`<br>퀘스트 `mq_halfsun` |
| **`act3_player_caught_sun`** | 플래그 | B3-4 → E3 | `last_bell` | 퀘스트 `mq_gnomon`<br>퀘스트 `mq_halfsun` |
| **`player_kept_endings`** | 플래그 | E3 변형: 끝을 남김 | `last_bell` | 결말 슬라이드(03_act3 8절) |
| **`player_erased_endings`** | 플래그 | E3 변형: 끝을 없앰 | `last_bell` | 결말 슬라이드(03_act3 8절) |
| **`act3_vesperon_caught_sun`** | 플래그 | B3-4 → E4 | `last_bell` | 퀘스트 `mq_gnomon`<br>퀘스트 `mq_halfsun` |
| **`act3_rite_rewritten`** | 플래그 | B3-4 → E5 | `last_bell` | 퀘스트 `mq_gnomon`<br>퀘스트 `mq_halfsun` |
| **`act3_gnomon_shattered`** | 플래그 | B3-4 → E2 | `last_bell` | 퀘스트 `mq_gnomon`<br>퀘스트 `mq_halfsun` |
| **`act3_walked_away`** | 플래그 | E6 | `gnomon_threshold` | 퀘스트 `cq_orso`<br>퀘스트 `mq_dream_garden`<br>퀘스트 `mq_gnomon`<br>퀘스트 `mq_halfsun` |
| `last_night_seen` | 플래그 | [3-05] 마지막 야영을 봄 — 정문 `not_yet` 권유가 사라짐 | `camp_last_night`<br>camp_last_night | `gnomon_gate` 선택지<br>퀘스트 `mq_seven_bells`<br>gnomon_gate |
| **`world_sun_set`** | 플래그 | 결말 세계 상태: 해가 졌다(E1·E1b·E2·E3a·E5) — 에필로그 동료 슬라이드 조건 | `last_bell` | 퀘스트 `cq_sayra`<br>03_act3 7.3·7.4 에필로그 |
| **`world_endless`** | 플래그 | 결말 세계 상태: 저녁이 끝나지 않는다(E3b·E4·E6) — 에필로그 동료 슬라이드 조건 | `gnomon_threshold`<br>`last_bell` | 퀘스트 `cq_sayra`<br>03_act3 7.3·7.4 에필로그 |
| `mark_ash_fallen` | 플래그 | [3-11] 손을 펴 낙인이 재가 됨(세 번 거부 → 베스페론이 내려놓음) | `vesperon_last` | 퀘스트 `mq_gnomon`<br>03_act3 7.4 에필로그 |
| **`isern_holds_angle`** | 플래그 | [C-이세른-3] 이세른이 계산의 방에 남아 각도를 붙듦(파티 이탈) | `isern_maren` | 퀘스트 `cq_isern`<br>engine leave_party, 03_act3 7.3 |
| **`torvan_held_gate`** | 플래그 | [C-토르방-3] 관문을 지키러 감(최종장 이탈) | `torvan_gate` | 퀘스트 `cq_torvan`<br>결말 슬라이드 |
| **`torvan_stayed_with_rine`** | 플래그 | [C-토르방-3] 아이 곁에 | `torvan_gate` | 퀘스트 `cq_torvan`<br>결말 슬라이드 |
| `tis_last_night_seen` | 플래그 | 페르의 마지막 밤 | `tis_last_night` | 퀘스트 `cq_tis` |
| **`tis_last_lie`** | 플래그 | [C-티스-3] 마지막 거짓말 | `tis_last_night` | 퀘스트 `cq_tis`<br>결말 슬라이드 |
| **`tis_curtain_opened`** | 플래그 | [C-티스-3] 커튼을 걷음 | `tis_last_night` | 퀘스트 `cq_tis`<br>결말 슬라이드 |
| `tis_family_together` | 플래그 | 로웨나가 자기 목소리로 | `tis_last_night` | 퀘스트 `cq_tis`<br>결말 슬라이드 변형 |
| `maren_met` | 플래그 | 마렌과 만남 | `isern_maren` | 퀘스트 `cq_isern` |
| `maren_freed` | 플래그 | 마렌이 탑을 떠남 | `isern_maren` | 퀘스트 `cq_isern`<br>결말 슬라이드 |
| **`isern_reversed_calc`** | 플래그 | [C-이세른-3] 계산을 뒤집음 — E5 조건 | `isern_maren` | `last_bell` 선택지<br>퀘스트 `cq_isern` |
| **`isern_took_heir`** | 플래그 | [C-이세른-3] 후계 | `isern_maren` | 퀘스트 `cq_isern`<br>결말 슬라이드 |
| **`isern_fled_with_maren`** | 플래그 | [C-이세른-3] 두 번째 도망 | `isern_maren` | 퀘스트 `cq_isern`<br>결말 슬라이드 |
| **`bruna_rang_bell`** | 플래그 | [C-브루나-3] 종을 침 | `bruna_bell` | 퀘스트 `cq_bruna`<br>결말 슬라이드 |
| **`bruna_silenced_bell`** | 플래그 | [C-브루나-3] 종을 치지 않음 | `bruna_bell` | 퀘스트 `cq_bruna`<br>결말 슬라이드 |
| `bruna_put_down_bell` | 플래그 | 대사제 브루나가 종을 떨어뜨림 | `bruna_high_priest` | 퀘스트 `cq_bruna`<br>결말 슬라이드 변형 |
| **`iren_chose_end`** | 플래그 | [C-이렌-3] 자기 끝을 고름 | `iren_last` | 퀘스트 `cq_iren`<br>결말 슬라이드 |
| **`iren_begged_player`** | 플래그 | [C-이렌-3] 주인공에게 애원(E3) | `iren_last` | 퀘스트 `cq_iren`<br>결말 슬라이드 |
| **`iren_kept_by_king`** | 플래그 | [C-이렌-3] 왕의 기사(E4) | `iren_last` | 퀘스트 `cq_iren`<br>결말 슬라이드 |
| `iren_fought_last` | 플래그 | [C-이렌-3] 마지막에 싸움 | `iren_last` | 퀘스트 `cq_iren`<br>결말 슬라이드 변형 |

## 루트 전용 동료(사이라·오르소)

| 이름 | 종류 | 뜻 | 켜는 곳 | 읽는 곳 |
| --- | --- | --- | --- | --- |
| `sayra_in_party` | 태그·엔진 | 사이라가 파티에 있음 | 엔진 자동(engine_needs) | `camp_last_night` 선택지<br>`marok_camp` 선택지 |
| `orso_in_party` | 태그·엔진 | 오르소가 파티에 있음 | 엔진 자동(engine_needs) | `camp_last_night` 선택지<br>`debt_collector` 선택지<br>`orso_toll` 선택지 |
| `sayra_glove` | 태그 | 사이라가 왼손 장갑을 자꾸 고쳐 낌(통찰) | `recruit_sayra(auto)` | `recruit_sayra` 선택지 |
| **`sayra_recruited`** | 플래그 | [1-19] 사이라 영입 — 선 루트 전용(act1_refugees_saved + ashcloak_truce) | `recruit_sayra` | 퀘스트 `cq_sayra`<br>companions.md [C-사이라-1] |
| `sayra_will_tell` | 플래그 | [C-사이라-1] 단장에게 직접 말하기로 함 — marok_camp 설득 DC 12 선택지 | `camp_sayra_act1` | `marok_camp` 선택지<br>퀘스트 `cq_sayra` |
| `sayra_secret_kept` | 플래그 | [C-사이라-1] 비밀을 그녀의 일로 둠 | `camp_sayra_act1` | 퀘스트 `cq_sayra` |
| `sayra_told_origin` | 플래그 | 사이라가 일곱째 관문 마을 출신임을 말함 | `camp_sayra_act1` | `camp_sayra_act1` 선택지<br>퀘스트 `cq_sayra` |
| `sayra_recognized_torvan` | 플래그 | 사이라가 토르방을 알아볼 뻔함 | `camp_sayra_act1` | 퀘스트 `cq_sayra` |
| **`sayra_marok_accepts`** | 플래그 | [2-06] 마로크가 사이라를 받아들임 — 3막 마로크 명령 편지 분기 | `marok_camp` | `camp_sayra_act2` 선택지<br>퀘스트 `cq_sayra`<br>결말 슬라이드 |
| **`sayra_exiled`** | 플래그 | [2-06] 마로크가 사이라를 내보냄 | `marok_camp` | `camp_sayra_act2` 선택지<br>퀘스트 `cq_sayra`<br>결말 슬라이드 |
| `sayra_let_go_revealed` | 플래그 | [C-사이라-2] 리네의 손을 놓은 것이 사이라임이 밝혀짐 | `sayra_gate` | `sayra_last` 선택지<br>퀘스트 `cq_sayra` |
| `sayra_confessed_torvan` | 플래그 | [C-사이라-2] 토르방에게 말함 | `sayra_gate` | `camp_sayra_act2` 선택지<br>퀘스트 `cq_sayra` |
| **`sayra_forgiven`** | 플래그 | [C-사이라-2] 토르방이 용서함 | `sayra_gate` | `camp_sayra_act2` 선택지<br>퀘스트 `cq_sayra`<br>결말 슬라이드 변형 |
| `sayra_confessed_player` | 플래그 | [C-사이라-2] 주인공에게만 말함 | `sayra_gate` | 퀘스트 `cq_sayra` |
| `sayra_kept_rine_secret` | 플래그 | [C-사이라-2] 아무에게도 말하지 않음 | `sayra_gate` | `camp_sayra_act2` 선택지<br>퀘스트 `cq_sayra` |
| **`sayra_took_oath`** | 플래그 | [C-사이라-3] 마로크의 마지막 명령을 지킴 — 꼭대기에서 해를 잡으려 하면 sayra_last | `camp_sayra_act3` | 퀘스트 `cq_sayra`<br>engine 조건부 대화 시작 |
| **`sayra_cast_cloak`** | 플래그 | [C-사이라-3] 재 망토를 태움 | `camp_sayra_act3` | 퀘스트 `cq_sayra`<br>결말 슬라이드 |
| **`sayra_lowered_bow`** | 플래그 | [C-사이라-3] 꼭대기에서 활을 놓음 | `sayra_last` | 퀘스트 `cq_sayra`<br>결말 슬라이드 |
| **`sayra_fought_last`** | 플래그 | [C-사이라-3] 꼭대기에서 쏨(전투) | `sayra_last` | 퀘스트 `cq_sayra`<br>결말 슬라이드 |
| `orso_scared` | 태그 | 오르소가 사흘 굶었음을 간파 | `recruit_orso(auto)` | `recruit_orso` 선택지 |
| **`orso_recruited`** | 플래그 | [1-S06] 오르소 영입 — 기회주의 루트 전용(act1_odric_blackmailed의 서고 열쇠) | `recruit_orso_camp` | 퀘스트 `cq_orso`<br>companions.md [C-오르소-1] |
| `knows_relic_trade` | 플래그 | 영주가 헌납된 이들의 물건을 사들임을 앎 | `recruit_orso` | 퀘스트 `cq_orso` |
| `orso_took_loot` | 플래그 | [C-오르소-1] 유물을 챙김(+250 금화) | `orso_relics` | `camp_orso_act2` 선택지<br>퀘스트 `cq_orso` |
| `orso_returned_relics` | 플래그 | [C-오르소-1] 피난민 캠프에 돌려줌 | `orso_relics` | `camp_orso_act1` 선택지<br>퀘스트 `cq_orso` |
| `orso_left_relics` | 플래그 | [C-오르소-1] 건드리지 않음 | `orso_relics` | 퀘스트 `cq_orso` |
| `orso_told_mother` | 플래그 | 오르소의 어머니 이야기 | `camp_orso_act1` | 퀘스트 `cq_orso` |
| `debt_shifted_to_odric` | 플래그 | [2-S02] 미뤄진 헌납을 영주 장부로 돌림 | `debt_collector` | 퀘스트 `sq_deferred_tithe`<br>3막 장원 바크 |
| `debt_forged` | 플래그 | [2-S02] 위조 영수증 | `debt_collector` | 퀘스트 `sq_deferred_tithe` |
| **`orso_given_to_house`** | 플래그 | [2-S02] 오르소를 저녁의 집에 넘김(파티 이탈) | `debt_collector` | 퀘스트 `cq_orso`<br>퀘스트 `sq_deferred_tithe`<br>engine leave_party, 결말 슬라이드 |
| **`orso_confessed`** | 플래그 | [C-오르소-2] 페란에게 고백 | `orso_toll` | `camp_orso_act2` 선택지<br>퀘스트 `cq_orso`<br>결말 슬라이드 변형 |
| `orso_lied` | 플래그 | [C-오르소-2] 거짓말 | `orso_toll` | `camp_orso_act2` 선택지<br>퀘스트 `cq_orso` |
| `orso_paid_off` | 플래그 | [C-오르소-2] 금화로 갚음 | `orso_toll` | `camp_orso_act2` 선택지<br>퀘스트 `cq_orso` |
| **`orso_took_ring`** | 플래그 | [C-오르소-3] 어머니의 반지를 가져감 | `orso_mother` | `camp_orso_act3` 선택지<br>퀘스트 `cq_orso`<br>결말 슬라이드 |
| **`orso_sang_for_mother`** | 플래그 | [C-오르소-3] 어머니 앞에서 노래함 | `orso_mother` | `camp_orso_act3` 선택지<br>퀘스트 `cq_orso`<br>결말 슬라이드 |

## 3막 맵을 만들며 더한 플래그 (2026-12-24)

| 이름 | 뜻 | 켜는 곳 | 읽는 곳 |
| --- | --- | --- | --- |
| `square_passed` | 광장을 혼자 지나감 | `calledan_factions` slipped·climbed, 구역 벗어나기 | 광장 무리 스폰 |
| `square_blocked` | 광장에서 막힘 | `calledan_factions` blocked | 막는 무리 스폰 |
| `gate_open` | 해시계탑 문이 열림 | `gnomon_gate`, 가로등 일곱, 점등인 처치 | 이동 칸 |
| `sewer_way_found` | 하수로 길을 앎 | 물 관리청 도면·여관 이야기 | 하수로 입구 |
| `lamplighter_remembers` | 점등인이 이름을 떠올림 | 가로등 일곱 | 퀘스트·대화 |
| `kings_order` | 왕명 패를 가짐 | 시종장 조사 | 골렘 스폰 |
| `gnomon_climbed` | 마지막 계단을 오름 | `gnomon_threshold` up | 다시 묻지 않기 |
| `vesperon_fight` | 왕과 싸움이 시작됨 | `vesperon_last` fight | 거울 레버 |

`calledan_open`은 없앴다 — 성문은 `knows_wick`으로 열린다.

## 문을 닫은 날·팔아 버린 하루 (2026-12-27)

| 깃발 | 켜는 곳 | 보는 곳 |
| --- | --- | --- |
| `gate_day_done` | gate_day.gd finish | 관문 광장의 굳은 사람·살펴보기 |
| `gate_day_tried` | 리네에게 달려감 | `torvan_gate_day` 시작 |
| `gd_out_<mira·osk·ruo·jon·nella·dell·teo>` | 먼저 내보냄 | 칼레단·하루장터·호박 평원의 그 사람, 광장에는 없음 |
| `gd_teo_gift` | 테오의 병을 받음 | `gd_teo` |
| `sd_sold`·`sd_note` | 벨로에게 하루를 팖·쪽지를 봄 | 장마당 인물, 일지 |
| `sd_c_<bomi·harl·vello·ama>` | 증언 | 빈 쪽방 벽의 셈 |
| `sd_bottle` → `sd_given_<kaya·harl·guild>`·`sd_done` | 병을 찾음 → 줌 | 카야가 깨어남, 보미·하를의 말, 일지 |
| `sd_harl_paid`·`sd_sorry` | 하를에게 모랫값·사과 | `sd_harl` |

# 깃발 — KLMN

345개

## kiln_message

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [kiln_couple/why](../04_Dialogue_Database/kiln_couple.md#node-why) 「우리한테 왜 알려 줘요? 그 애들도 손님인데.」 (통찰(지혜) DC 12 성공) · `data/dialogues/kiln_couple.json:153`
- 바꿈: 대화 [ashcloak_ambush/greet](../04_Dialogue_Database/ashcloak_ambush.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [kiln_couple](../04_Dialogue_Database/kiln_couple.md) — 시작 노드 갈림(after_truce)
- 바꿈: 대화 [kiln_couple/rocks](../04_Dialogue_Database/kiln_couple.md#node-rocks) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## kiln_porridge

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, king, leave, seat, solo, talk, x_rite, x_walk

- 켬: 대화 [kiln_couple/eaten](../04_Dialogue_Database/kiln_couple.md#node-eaten) 「(먹는다)」 · `data/dialogues/kiln_couple.json:235`
- 바꿈: 대화 [kiln_couple](../04_Dialogue_Database/kiln_couple.md) — 시작 노드 갈림(after_truce)(꺼져 있어야 함)

## king_q1

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, solo, talk

- 켬: 대화 [vesperon_last/q1_yes](../04_Dialogue_Database/vesperon_last.md#node-q1_yes) 「리네가 자라고 싶대요. 다섯 살은 이제 그만하고 싶다고요. 끝이 없는 데서는 아이가 안 자라요.」 (조건 `vesperon_heard_out` 그리고 `torvan_daughter_woken`) · `data/dialogues/vesperon_last.json:167`
- 바꿈: 대화 [vesperon_last/weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) 선택지 1 — 선택지 조건
- 바꿈: 대화 [vesperon_last/weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) 선택지 2 — 선택지 조건
- 바꿈: 대화 [vesperon_last/weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [vesperon_last/weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [vesperon_last/weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) 선택지 5 — 선택지 조건(꺼져 있어야 함)

## king_q2

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, solo, talk

- 켬: 대화 [vesperon_last/q2_yes](../04_Dialogue_Database/vesperon_last.md#node-q2_yes) 「(하스트의 인장이 찍힌 판결문을 편다) 왕은 백성의 끝을 세금이라 부를 수 없다. 여기 그렇게 적혀 있어요. 태우라고 할 수도 있었는데 못 했죠. 옳은 줄 아니까.」 (조건 `vesperon_heard_out` 그리고 `torvan_daughter_woken` 그리고 `lg_verdict` 그리고 `lg_verdict_sealed` 그리고 꺼짐(`lg_sold`)) · `data/dialogues/vesperon_last.json:170`
- 바꿈: 대화 [vesperon_last/weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) 선택지 1 — 선택지 조건
- 바꿈: 대화 [vesperon_last/weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [vesperon_last/weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) 선택지 3 — 선택지 조건
- 바꿈: 대화 [vesperon_last/weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [vesperon_last/weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) 선택지 5 — 선택지 조건(꺼져 있어야 함)

## king_q3

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, talk

- 켬: 대화 [vesperon_last/q3_ash](../04_Dialogue_Database/vesperon_last.md#node-q3_ash) 「(손을 펴 보인다) 당신이 내민 손, 세 번 다 뿌리쳤어요. 이 손은 한 번도 당신 것이었던 적이 없어요.」 (조건 `vesperon_heard_out` 그리고 `torvan_daughter_woken` 그리고 `lg_verdict` 그리고 `lg_verdict_sealed` 그리고 꺼짐(`lg_sold`) 그리고 `mark_refused_1` 그리고 `mark_refused_2` 그리고 `mark_refused_3`) · `data/dialogues/vesperon_last.json:173`
- 켬: 대화 [vesperon_last/q3_yes](../04_Dialogue_Database/vesperon_last.md#node-q3_yes) 「(광장에서 글 읽는 소리가 올라온다) 들려요? 하스트 판사예요. 당신한테 하나만 물어 달랬어요. 그 사람들에게 물었느냐고. 나는 물었어요.」 (조건 `vesperon_heard_out` 그리고 `torvan_daughter_woken` 그리고 `lg_verdict` 그리고 `lg_verdict_sealed` 그리고 꺼짐(`lg_sold`) 그리고 `lg_judge_free` 그리고 `lg_home`) · `data/dialogues/vesperon_last.json:174`
- 바꿈: 대화 [vesperon_last/weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) 선택지 1 — 선택지 조건
- 바꿈: 대화 [vesperon_last/weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [vesperon_last/weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [vesperon_last/weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) 선택지 4 — 선택지 조건
- 바꿈: 대화 [vesperon_last/weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) 선택지 5 — 선택지 조건(꺼져 있어야 함)

## kings_order

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md) 살펴보기 굳은 시종장 `chamberlain_ex` (살펴보기 성공) · `data/maps/gnomon.json:352`
- 바꿈: [해시계탑](../02_World_and_Maps/gnomon.md)의 왕의 시종 골렘(`king_golem`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [해시계탑](../02_World_and_Maps/gnomon.md) 장면 인물 `golem_rest` — 굳은 사람·장면 인물 등장 조건

## knows_brush_goblin

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [goblin_toll/flee](../04_Dialogue_Database/goblin_toll.md#node-flee) 「덤불에 숨은 놈까지 다 해도 몇 안 되잖아. 비켜.」 (조건 `goblin_bluffing`; 위협(매력) DC 12 성공) · `data/dialogues/goblin_toll.json:346`
- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 발자국 `road_tracks` (살펴보기 성공) · `data/maps/ashbrook_vale.json:1240`
- 바꿈: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 맵 변화 `knows_brush_goblin` — 맵 변화: mark
- 바꿈: 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) — 퀘스트 시작
- 바꿈: 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) — 퀘스트 단계 ledge

## knows_cut_hastens

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [seventh_anchor/father](../04_Dialogue_Database/seventh_anchor.md#node-father) 「마로크가 보냈어요. 당신을 끊어 달라고.」 (조건 (`marok_asked_cut` 또는 `knows_marok_order`)) · `data/dialogues/seventh_anchor.json:58`
- 켬: 대화 [seventh_anchor/cut](../04_Dialogue_Database/seventh_anchor.md#node-cut) 「끊을게요. 전할 말 있어요?」 · `data/dialogues/seventh_anchor.json:100`
- 켬: 대화 [seventh_anchor/kept](../04_Dialogue_Database/seventh_anchor.md#node-kept) 「아직은 못 끊어요. 더 버텨 줘요.」 · `data/dialogues/seventh_anchor.json:122`
- 켬: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)(`kas`) (조건 꺼짐(`seventh_anchor_cut`); `kas` 죽음(death_flags)) · `data/maps/seventh_gate.json:429`
- 바꿈: 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 hastens
- 바꿈: 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 hastens

## knows_dusk_handprint

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_bruna/mark](../04_Dialogue_Database/recruit_bruna.md#node-mark) 「치유사를 찾고 있었어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) · `data/dialogues/recruit_bruna.json:20`
- 켬: 대화 [recruit_bruna_camp/mark](../04_Dialogue_Database/recruit_bruna_camp.md#node-mark) 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) · `data/dialogues/recruit_bruna_camp.json:19`
- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 장례 기록장 `shrine_register` (살펴보기 성공) · `data/maps/ashbrook_vale.json:1391`
- 바꿈: 대화 [recruit_bruna/laid](../04_Dialogue_Database/recruit_bruna.md#node-laid) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 handprint
- 바꿈: 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 handprint_record
- 바꿈: 퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 시작
- 바꿈: 퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 단계 met (완료)
- 바꿈: 퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 단계 met_record (완료)
- 바꿈: 퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 시작

## knows_marok_order

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [torvan_bors/order](../04_Dialogue_Database/torvan_bors.md#node-order) 「그날 명령, 누가 내렸어요?」 (조건 [동행: torvan]) · `data/dialogues/torvan_bors.json:86`
- 바꿈: 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 order

## knows_olune

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [recruit_bruna/greet](../04_Dialogue_Database/recruit_bruna.md#node-greet) · `data/dialogues/recruit_bruna.json:10`
- 바꿈: 대화 [recruit_bruna/greet](../04_Dialogue_Database/recruit_bruna.md#node-greet) 선택지 3 — 선택지 조건

## knows_relic_trade

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [recruit_orso/relics](../04_Dialogue_Database/recruit_orso.md#node-relics) 「뭘 했길래 갇혔어?」 · `data/dialogues/recruit_orso.json:21`
- 바꿈: 퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 trade

## knows_seven_anchors

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite

- 켬: 대화 [marok_camp/anchors](../04_Dialogue_Database/marok_camp.md#node-anchors) 「닻이 뭐예요?」 · `data/dialogues/marok_camp.json:42`
- 켬: 대화 [marok_camp/son](../04_Dialogue_Database/marok_camp.md#node-son) 「일곱째 관문에도 닻이 있어요?」 · `data/dialogues/marok_camp.json:46`
- 켬: [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster` (조건 꺼짐([동행: isern]); 살펴보기 성공) · `data/maps/old_observatory.json:11`
- 켬: [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster_isern` (조건 [동행: isern]; 살펴보기 성공) · `data/maps/old_observatory.json:11`
- 켬: [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster_isern` (조건 [동행: isern]; 살펴보기 실패) · `data/maps/old_observatory.json:11`
- 바꿈: 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건
- 바꿈: 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 anchors
- 바꿈: 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 시작
- 바꿈: 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 list
- 바꿈: 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 list_read

## knows_seven_bells

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [lamplighter_bells/greet](../04_Dialogue_Database/lamplighter_bells.md#node-greet) · `data/dialogues/lamplighter_bells.json:17`
- 바꿈: 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 bells
- 바꿈: 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 시작
- 바꿈: 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 bells

## knows_sunset_cost

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, seat, solo, talk

- 켬: 대화 [olune_last/cost](../04_Dialogue_Database/olune_last.md#node-cost) 「이대로 해가 지면 어떻게 돼요?」 · `data/dialogues/olune_last.json:32`
- 켬: 대화 [vesperon_last/talk](../04_Dialogue_Database/vesperon_last.md#node-talk) 「정원에서 당신 말을 끝까지 들었어요. 이번엔 당신 차례예요.」 (조건 `vesperon_heard_out`) · `data/dialogues/vesperon_last.json:108`
- 켬: [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 오스렐의 계산 `osrel_calc` (조건 꺼짐(`isern_memory_restored`); 살펴보기 성공) · `data/maps/old_observatory.json:11`
- 켬: [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 오스렐의 계산 `osrel_calc_isern` (조건 `isern_memory_restored`; 살펴보기 성공) · `data/maps/old_observatory.json:11`
- 켬: [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 오스렐의 계산 `osrel_calc_isern` (조건 `isern_memory_restored`; 살펴보기 실패) · `data/maps/old_observatory.json:11`
- 바꿈: 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 cost

## knows_teven_why

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: x_rite

- 켬: 대화 [first_anchor/why](../04_Dialogue_Database/first_anchor.md#node-why) 「장의사는 아니에요. 왜 이 자리에 자원했어요?」 · `data/dialogues/first_anchor.json:51`
- 바꿈: 퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) — 퀘스트 단계 why
- 바꿈: 종 `bell_4` — 종소식 조건

## knows_vesperon_goal

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [garden_vesperon/why2](../04_Dialogue_Database/garden_vesperon.md#node-why2) 「(말없이 다음 말을 기다린다)」 · `data/dialogues/garden_vesperon.json:265`
- 켬: 대화 [garden_vesperon/defied](../04_Dialogue_Database/garden_vesperon.md#node-defied) 「더 들을 것 없어요. 여기서 당신을 막을 거예요.」 · `data/dialogues/garden_vesperon.json:502`
- 켬: 대화 [olune_last/voice](../04_Dialogue_Database/olune_last.md#node-voice) 「사제들한테 대답한 목소리, 당신은 아니죠. 누구예요?」 · `data/dialogues/olune_last.json:24`
- 바꿈: 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(isern)
- 바꿈: 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(bruna)
- 바꿈: 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 goal

## knows_vesperon_name

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [ashcloak_ambush/why](../04_Dialogue_Database/ashcloak_ambush.md#node-why) 「왜 우릴 죽이려는 거예요? 우린 이게 뭔지도 몰라요.」 · `data/dialogues/ashcloak_ambush.json:72`
- 켬: 대화 [ashcloak_ambush/withdraw](../04_Dialogue_Database/ashcloak_ambush.md#node-withdraw) 「활 내려. 다섯으로는 우리 못 막아.」 (위협(매력) DC 16 성공) · `data/dialogues/ashcloak_ambush.json:254`
- 켬: 대화 [ashcloak_ambush/fight](../04_Dialogue_Database/ashcloak_ambush.md#node-fight) 「활 내려. 다섯으로는 우리 못 막아.」 (위협(매력) DC 16 실패) · `data/dialogues/ashcloak_ambush.json:278`
- 켬: [언덕길](../02_World_and_Maps/ember_road.md) 살펴보기 재망토 가방 `ashcloak_orders` (살펴보기 성공) · `data/maps/ember_road.json:822`
- 바꿈: 대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 name
- 바꿈: 퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 시작
- 바꿈: 퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 ambush

## knows_wagon_chest

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, seat, side, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [dead_caravan/a2](../04_Dialogue_Database/dead_caravan.md#node-a2) 「어디 숨겨 둔 게 있어요?」 (조건 꺼짐(`dead_caravan_q2`)) · `data/dialogues/dead_caravan.json:22`
- 켬: 대화 [dying_merchant/wound](../04_Dialogue_Database/dying_merchant.md#node-wound) 「정신 차려요. 손 치워 봐요, 상처 좀 볼게요.」 · `data/dialogues/dying_merchant.json:134`
- 켬: 대화 [goblin_toll/hungry](../04_Dialogue_Database/goblin_toll.md#node-hungry) 「너희, 며칠 굶었지?」 (조건 `goblin_starving`) · `data/dialogues/goblin_toll.json:231`
- 켬: 대화 [goblin_toll/secret](../04_Dialogue_Database/goblin_toll.md#node-secret) 「(속마음 읽기) 네가 정말 원하는 게 뭐지?」 (조건 `thoughts`) · `data/dialogues/goblin_toll.json:363`
- 바꿈: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 맵 변화 `knows_wagon_chest` — 맵 변화: mark
- 바꿈: 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) — 퀘스트 시작
- 바꿈: 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) — 퀘스트 단계 chest

## knows_wick

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [lamplighter_bells/wick](../04_Dialogue_Database/lamplighter_bells.md#node-wick) 「내 손의 이 점, 뭔지 알아요?」 · `data/dialogues/lamplighter_bells.json:89`
- 켬: 대화 [lamplighter_bells/leave](../04_Dialogue_Database/lamplighter_bells.md#node-leave) 「할 말 다 했으면 비켜 줘요. 칼레단으로 갈 거니까.」 · `data/dialogues/lamplighter_bells.json:111`
- 바꿈: 대화 [calledan_threshold/greet](../04_Dialogue_Database/calledan_threshold.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [calledan_threshold/greet](../04_Dialogue_Database/calledan_threshold.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 wick
- 바꿈: 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 wick

## lamplighter_remembers

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `gate_lamp_a` (장치 작동(gate_lamps 7개 모두)) · `data/maps/calledan.json:899`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `gate_lamp_b` (장치 작동(gate_lamps 7개 모두)) · `data/maps/calledan.json:924`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `gate_lamp_c` (장치 작동(gate_lamps 7개 모두)) · `data/maps/calledan.json:949`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `gate_lamp_d` (장치 작동(gate_lamps 7개 모두)) · `data/maps/calledan.json:974`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `gate_lamp_e` (장치 작동(gate_lamps 7개 모두)) · `data/maps/calledan.json:999`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `gate_lamp_f` (장치 작동(gate_lamps 7개 모두)) · `data/maps/calledan.json:1024`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `gate_lamp_g` (장치 작동(gate_lamps 7개 모두)) · `data/maps/calledan.json:1049`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_4` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_5` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_6` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_7` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `gate_lamp_a` — 장치 작동 무리 진정 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `gate_lamp_b` — 장치 작동 무리 진정 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `gate_lamp_c` — 장치 작동 무리 진정 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `gate_lamp_d` — 장치 작동 무리 진정 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `gate_lamp_e` — 장치 작동 무리 진정 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `gate_lamp_f` — 장치 작동 무리 진정 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `gate_lamp_g` — 장치 작동 무리 진정 조건
- 바꿈: 컷신 `calledan_gate`([왕도 칼레단](../02_World_and_Maps/calledan.md)) — 컷신 조건(꺼져 있어야 함)

## lamplighter_yielded

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black, king, leave, min, seat, side, solo, talk, x_rite, x_walk

- 켬: 대화 [gnomon_gate/lamp_down](../04_Dialogue_Database/gnomon_gate.md#node-lamp_down) 「카일렌 모르. 궁정 점등관. 해 질 녘마다 궁의 등을 켜던 사람. 그게 당신이죠.」 (설득(매력) DC 20 성공) · `data/dialogues/gnomon_gate.json:124`
- 바꿈: 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 lamp

## last_night_seen

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [camp_last_night/sleep](../04_Dialogue_Database/camp_last_night.md#node-sleep) 「(불을 끄고 눕는다)」 · `data/dialogues/camp_last_night.json:19`
- 바꿈: 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 바꿈: 대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tis_last_night](../04_Dialogue_Database/tis_last_night.md) — 캠프 대화 조건
- 바꿈: 대화 [torvan_gate](../04_Dialogue_Database/torvan_gate.md) — 캠프 대화 조건
- 바꿈: 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 sixth
- 바꿈: 종 `bell_6` — 종이 울리는 조건

## lc_a

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [sq_haslow/saw](../04_Dialogue_Database/sq_haslow.md#node-saw) 「(잿개울의 빨간 문을 봤다고 말한다)」 (조건 (`wn_home` 또는 `wn_done`)) · `data/dialogues/sq_haslow.json:15`
- 켬: 대화 [sq_haslow/door](../04_Dialogue_Database/sq_haslow.md#node-door) 「마리엘이 전해 달래요. 문은 아직 빨갛다고.」 (조건 `wn_grandpa`) · `data/dialogues/sq_haslow.json:16`
- 켬: 대화 [sq_haslow/soft](../04_Dialogue_Database/sq_haslow.md#node-soft) 「문이 빨가면 아이도 잘 찾을 거예요. 아이한테도 길이니까.」 (설득(매력) DC 15 성공) · `data/dialogues/sq_haslow.json:17`
- 켬: 대화 [sq_haslow/soft2](../04_Dialogue_Database/sq_haslow.md#node-soft2) 「저도 몰라요. 직접 보러 가요.」 · `data/dialogues/sq_haslow.json:18`
- 바꿈: 대화 [sq_haslow](../04_Dialogue_Database/sq_haslow.md) — 시작 노드 갈림(done)
- 바꿈: 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(last)
- 바꿈: 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 a

## lc_a_true

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [sq_haslow/door](../04_Dialogue_Database/sq_haslow.md#node-door) 「마리엘이 전해 달래요. 문은 아직 빨갛다고.」 (조건 `wn_grandpa`) · `data/dialogues/sq_haslow.json:16`
- 바꾸는 것 없음

## lc_b

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [sq_feren/same](../04_Dialogue_Database/sq_feren.md#node-same) 「늦은 건 너래요.」 (조건 [소지품: odette_ring] 그리고 꺼짐(`rw_own`)) · `data/dialogues/sq_feren.json:13`
- 켬: 대화 [sq_feren/cost](../04_Dialogue_Database/sq_feren.md#node-cost) 「오데트는 당신을 기다리면서 자기 하루를 다 팔았어요.」 (조건 `rw_met`) · `data/dialogues/sq_feren.json:15`
- 켬: 대화 [sq_feren/watch](../04_Dialogue_Database/sq_feren.md#node-watch) 「(문 쪽 의자에 앉는다) 내가 대신 볼게요. 좀 쉬어요.」 (통찰(지혜) DC 14 성공) · `data/dialogues/sq_feren.json:16`
- 켬: 대화 [sq_feren/practice](../04_Dialogue_Database/sq_feren.md#node-practice) 「그 말, 지금 해 봐요. 연습 삼아.」 (설득(매력) DC 15 성공) · `data/dialogues/sq_feren.json:17`
- 켬: 대화 [sq_feren/box](../04_Dialogue_Database/sq_feren.md#node-box) 「(봉한 상자를 건넨다) 오데트가 보냈어요.」 (조건 [소지품: sealed_box]) · `data/dialogues/sq_feren.json:18`
- 켬: 대화 [sq_feren/story](../04_Dialogue_Database/sq_feren.md#node-story) 「흰 아침이었대요. 새가 스무 마리쯤, 빵 냄새가 나는.」 (조건 [소지품: odette_ring] 그리고 (`rw_told` 또는 `bx_opened`)) · `data/dialogues/sq_feren.json:20`
- 켬: 대화 [sq_feren/dont](../04_Dialogue_Database/sq_feren.md#node-dont) 「기다리지 말래요.」 (조건 [소지품: odette_ring] 그리고 `rw_own`) · `data/dialogues/sq_feren.json:21`
- 바꿈: 대화 [sq_feren](../04_Dialogue_Database/sq_feren.md) — 시작 노드 갈림(done)
- 바꿈: 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(last)
- 바꿈: 퀘스트 [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) — 퀘스트 단계 done (완료)
- 바꿈: 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 b

## lc_b_morning

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_feren/box](../04_Dialogue_Database/sq_feren.md#node-box) 「(봉한 상자를 건넨다) 오데트가 보냈어요.」 (조건 [소지품: sealed_box]) · `data/dialogues/sq_feren.json:18`
- 바꾸는 것 없음

## lc_book

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md) 살펴보기 숙박부 `inn_ledger` (살펴보기 성공) · `data/maps/calledan.json:11`
- 바꿈: 대화 [sq_gatekeeper/name](../04_Dialogue_Database/sq_gatekeeper.md#node-name) 선택지 1 — 선택지 조건
- 바꿈: 대화 [sq_gatekeeper/closed](../04_Dialogue_Database/sq_gatekeeper.md#node-closed) 선택지 3 — 선택지 조건

## lc_c

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [sq_corbin/free](../04_Dialogue_Database/sq_corbin.md#node-free) 「하루장터에서 일해요. 품삯은 받아 줬고, 이제 당신한테 온대요.」 (조건 `dn_bro` 그리고 `dn_done`) · `data/dialogues/sq_corbin.json:13`
- 켬: 대화 [sq_corbin/slow](../04_Dialogue_Database/sq_corbin.md#node-slow) 「하루장터에서 일해요. 하루치를 못 받아서 느려졌어요.」 (조건 `dn_bro` 그리고 꺼짐(`dn_done`)) · `data/dialogues/sq_corbin.json:14`
- 켬: 대화 [sq_corbin/sing](../04_Dialogue_Database/sq_corbin.md#node-sing) 「(류트를 바로 놓고 첫 소절을 뜯는다)」 (공연(매력) DC 13 성공) · `data/dialogues/sq_corbin.json:16`
- 켬: 대화 [sq_corbin/line](../04_Dialogue_Database/sq_corbin.md#node-line) 「끝은 이렇게 하면 어때요. '일어나면 내가 있을게.'」 (설득(매력) DC 14 성공) · `data/dialogues/sq_corbin.json:17`
- 바꿈: 대화 [sq_corbin](../04_Dialogue_Database/sq_corbin.md) — 시작 노드 갈림(done)
- 바꿈: 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(last)
- 바꿈: 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 c

## lc_c_true

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_corbin/free](../04_Dialogue_Database/sq_corbin.md#node-free) 「하루장터에서 일해요. 품삯은 받아 줬고, 이제 당신한테 온대요.」 (조건 `dn_bro` 그리고 `dn_done`) · `data/dialogues/sq_corbin.json:13`
- 바꾸는 것 없음

## lc_d

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [sq_gatekeeper/lived](../04_Dialogue_Database/sq_gatekeeper.md#node-lived) 「그럼 그 마흔 명은 살았네요. 당신이 문을 닫아서.」 · `data/dialogues/sq_gatekeeper.json:13`
- 켬: 대화 [sq_gatekeeper/book](../04_Dialogue_Database/sq_gatekeeper.md#node-book) 「여관 숙박부에 당신 이야기가 있어요.」 (조건 (`lc_hint_gate` 또는 `lc_book`)) · `data/dialogues/sq_gatekeeper.json:15`
- 바꿈: 대화 [sq_gatekeeper](../04_Dialogue_Database/sq_gatekeeper.md) — 시작 노드 갈림(done)
- 바꿈: 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(last)
- 바꿈: 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 d

## lc_d_true

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_gatekeeper/book](../04_Dialogue_Database/sq_gatekeeper.md#node-book) 「여관 숙박부에 당신 이야기가 있어요.」 (조건 (`lc_hint_gate` 또는 `lc_book`)) · `data/dialogues/sq_gatekeeper.json:15`
- 바꾸는 것 없음

## lc_done

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_selma/toast](../04_Dialogue_Database/sq_selma.md#node-toast) 「(잔을 든다) 마지막 손님들을 위해.」 · `data/dialogues/sq_selma.json:22`
- 바꿈: 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(closed)
- 바꿈: 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 done (완료)

## lc_gate

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [sq_selma/again](../04_Dialogue_Database/sq_selma.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## lc_hint_gate

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_selma/gate](../04_Dialogue_Database/sq_selma.md#node-gate) 「구석의 문지기는 왜 이름을 안 말해요?」 (조건 꺼짐(`lc_gate`)) · `data/dialogues/sq_selma.json:19`
- 바꿈: 대화 [sq_gatekeeper/name](../04_Dialogue_Database/sq_gatekeeper.md#node-name) 선택지 1 — 선택지 조건
- 바꿈: 대화 [sq_gatekeeper/closed](../04_Dialogue_Database/sq_gatekeeper.md#node-closed) 선택지 3 — 선택지 조건

## lc_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_selma/greet](../04_Dialogue_Database/sq_selma.md#node-greet) · `data/dialogues/sq_selma.json:10`
- 바꿈: 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(again)
- 바꿈: 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 시작
- 바꿈: 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 met

## lc_quest

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_selma/guests](../04_Dialogue_Database/sq_selma.md#node-guests) 「저 손님들은 누구라고 했죠?」 · `data/dialogues/sq_selma.json:13`
- 바꿈: 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 quest

## lc_selma

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_selma/selma](../04_Dialogue_Database/sq_selma.md#node-selma) 「당신 얘기도 들려줘요, 셀마.」 · `data/dialogues/sq_selma.json:21`
- 바꾸는 것 없음

## leonic_asked

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_leonic/ask](../04_Dialogue_Database/recruit_leonic.md#node-ask) 「같이 다닐래요? 손등 얘기할 사람도 필요하잖아요.」 (조건 꺼짐(`leonic_asked`)) · `data/dialogues/recruit_leonic.json:32`
- 바꿈: 대화 [recruit_leonic/greet](../04_Dialogue_Database/recruit_leonic.md#node-greet) — 조건부 대사
- 바꿈: 대화 [recruit_leonic/greet](../04_Dialogue_Database/recruit_leonic.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tithe_night/greet](../04_Dialogue_Database/tithe_night.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 퀘스트 [점 찍힌 이름](../05_Quest_Database/leonic_roll.md) — 퀘스트 시작

## leonic_dark

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [camp_leonic_act1/dark](../04_Dialogue_Database/camp_leonic_act1.md#node-dark) 「잘한 거예요. 셈할 줄 아는 게 죄는 아니에요.」 (조건 `leonic_stood_by_father`) · `data/dialogues/camp_leonic_act1.json:15`
- 바꿈: 대화 [gnomon_gate/leonic](../04_Dialogue_Database/gnomon_gate.md#node-leonic) 선택지 4 — 선택지 조건
- 바꿈: 대화 [lamplighter_bill/leonic](../04_Dialogue_Database/lamplighter_bill.md#node-leonic) 선택지 4 — 선택지 조건
- 바꿈: 대화 [lamplighter_bill/insist](../04_Dialogue_Database/lamplighter_bill.md#node-insist) 선택지 2 — 선택지 조건
- 바꿈: 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 dark
- 바꿈: 동료끼리의 말 `banter_bad_customer` — 동료끼리의 말

## leonic_debt_taken

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lamplighter_bells/debt](../04_Dialogue_Database/lamplighter_bells.md#node-debt) 「[레오닉] 레오닉이 진 빚은 내가 질게요. 그 사람 눈은 돌려줘요.」 (조건 `leonic_paid_with_ally` 그리고 `eye_lent` 그리고 꺼짐(`leonic_debt_taken`)) · `data/dialogues/lamplighter_bells.json:121`
- 바꿈: 대화 [lamplighter_bells/deal](../04_Dialogue_Database/lamplighter_bells.md#node-deal) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## leonic_defied_father

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tithe_night/leonic_defy](../04_Dialogue_Database/tithe_night.md#node-leonic_defy) 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 (조건 [동행: leonic]; 설득(매력) DC 12 성공) · `data/dialogues/tithe_night.json:37`
- 바꿈: 대화 [camp_leonic_act1/greet](../04_Dialogue_Database/camp_leonic_act1.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) — 시작 노드 갈림(after_defied)
- 바꿈: 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 defied
- 바꿈: 사건 장부 `d_leonic_defied_father` — 사건 장부
- 바꿈: 동료끼리의 말 `banter_hat_off` — 동료끼리의 말

## leonic_doubts_father

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [camp_leonic_act1/doubts](../04_Dialogue_Database/camp_leonic_act1.md#node-doubts) 「도리 말고요. 당신은 뭘 원했어요?」 (조건 `leonic_stood_by_father`; 설득(매력) DC 13 성공) · `data/dialogues/camp_leonic_act1.json:13`
- 바꿈: 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 doubts

## leonic_hat_off

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [camp_leonic_act1/defied](../04_Dialogue_Database/camp_leonic_act1.md#node-defied) 「아버지한테 그렇게 맞서고 나서, 괜찮아요?」 (조건 `leonic_defied_father`) · `data/dialogues/camp_leonic_act1.json:11`
- 바꿈: 대화 [lamplighter_bill/leonic](../04_Dialogue_Database/lamplighter_bill.md#node-leonic) 선택지 3 — 선택지 조건

## leonic_kept_tithe

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [gnomon_gate/kept](../04_Dialogue_Database/gnomon_gate.md#node-kept) 「레오닉, 아버지가 하던 대로 해요. 이번엔 당신이 고르고요.」 (조건 [동행: leonic] 그리고 `leonic_dark`) · `data/dialogues/gnomon_gate.json:67`
- 바꿈: 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 son (완료)
- 바꿈: 에필로그 `leonic/leonic_5` — 에필로그 장면
- 바꿈: 에필로그 `leonic/leonic_6` — 에필로그 장면

## leonic_lamp_out

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt

- 켬: 대화 [gnomon_gate/lamp_out](../04_Dialogue_Database/gnomon_gate.md#node-lamp_out) 「레오닉, 저 등이 당신을 묶은 불이죠. 꺼요. 당신 손으로.」 (조건 [동행: leonic]) · `data/dialogues/gnomon_gate.json:75`
- 바꿈: 대화 [lamplighter_bells/leonic](../04_Dialogue_Database/lamplighter_bells.md#node-leonic) — 조건부 대사
- 바꿈: 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 lamp_out (완료)
- 바꿈: 에필로그 `leonic/leonic_1` — 에필로그 장면
- 바꿈: 에필로그 `leonic/leonic_2` — 에필로그 장면
- 바꿈: 에필로그 `love_leonic` — 에필로그 묶음 love_leonic(꺼져 있어야 함)

## leonic_left

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 에필로그 `love_leonic` — 에필로그 묶음 love_leonic(꺼져 있어야 함)

## leonic_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_leonic/greet](../04_Dialogue_Database/recruit_leonic.md#node-greet) · `data/dialogues/recruit_leonic.json:10`
- 켬: 대화 [recruit_leonic/after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) · `data/dialogues/recruit_leonic.json:74`
- 켬: 대화 [recruit_leonic/after_given](../04_Dialogue_Database/recruit_leonic.md#node-after_given) · `data/dialogues/recruit_leonic.json:85`
- 바꿈: 대화 [recruit_leonic/after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) — 조건부 대사(꺼져 있어야 함)

## leonic_opened_land

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [gnomon_gate/opened](../04_Dialogue_Database/gnomon_gate.md#node-opened) 「(오드릭에게) 영지는 레오닉한테 맡기세요. 이천 명을 살릴 셈이 있대요.」 (조건 [동행: leonic]; 설득(매력) DC 16 성공) · `data/dialogues/gnomon_gate.json:52`
- 바꿈: 대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md) — 시작 노드 갈림(greet)
- 바꿈: 대화 [calledan_odric/greet](../04_Dialogue_Database/calledan_odric.md#node-greet) — 조건부 대사
- 바꿈: 대화 [calledan_odric/greet](../04_Dialogue_Database/calledan_odric.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) — 조건부 대사
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_4` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_5` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_6` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_7` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 lord (완료)
- 바꿈: 에필로그 `leonic/leonic_3` — 에필로그 장면
- 바꿈: 에필로그 `leonic/leonic_4` — 에필로그 장면

## leonic_pact_broken

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt

- 켬: 대화 [lamplighter_bill/broken](../04_Dialogue_Database/lamplighter_bill.md#node-broken) 「계약을 깨요, 레오닉. 뒷일은 같이 감당해요.」 (조건 [동행: leonic]) · `data/dialogues/lamplighter_bill.json:184`
- 바꿈: 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 캠프 대화 조건
- 바꿈: 대화 [calledan_inn_halda/greet](../04_Dialogue_Database/calledan_inn_halda.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [calledan_inn_merchant/greet](../04_Dialogue_Database/calledan_inn_merchant.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [calledan_inn_orel/greet](../04_Dialogue_Database/calledan_inn_orel.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [camp_last_night/leonic_2](../04_Dialogue_Database/camp_last_night.md#node-leonic_2) — 조건부 대사
- 바꿈: 대화 [camp_leonic_act2/greet](../04_Dialogue_Database/camp_leonic_act2.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [camp_leonic_act3/hat](../04_Dialogue_Database/camp_leonic_act3.md#node-hat) — 조건부 대사
- 바꿈: 대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) 선택지 7 — 선택지 조건
- 바꿈: 대화 [lamplighter_bells/leonic](../04_Dialogue_Database/lamplighter_bells.md#node-leonic) — 조건부 대사
- 바꿈: 대화 [lamplighter_bill](../04_Dialogue_Database/lamplighter_bill.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 broken

## leonic_pact_glimpsed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_leonic/shadow](../04_Dialogue_Database/recruit_leonic.md#node-shadow) 「그림자가 늦게 움직이네요. 당신 것만.」 (조건 `leonic_shadow_lag`) · `data/dialogues/recruit_leonic.json:22`
- 바꿈: 대화 [tithe_night/decide](../04_Dialogue_Database/tithe_night.md#node-decide) 선택지 4 — 선택지 조건
- 바꿈: 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 shadow

## leonic_pact_mentioned

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [camp_leonic_act1/ledger](../04_Dialogue_Database/camp_leonic_act1.md#node-ledger) 「장부에 이런 줄이 있었어요. '레오닉에게는 말하지 말 것.'」 (조건 `tithe_ledger_found`) · `data/dialogues/camp_leonic_act1.json:16`
- 바꿈: 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 pact

## leonic_pact_renegotiated

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lamplighter_bill/reneg](../04_Dialogue_Database/lamplighter_bill.md#node-reneg) 「눈이라고만 했지, 누구 눈인지는 안 정했죠. 다른 걸 내밀어 봐요, 레오닉.」 (조건 [동행: leonic]; 기만(매력) DC 17 성공) · `data/dialogues/lamplighter_bill.json:202`
- 바꿈: 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 캠프 대화 조건
- 바꿈: 대화 [camp_last_night/leonic_2](../04_Dialogue_Database/camp_last_night.md#node-leonic_2) — 조건부 대사
- 바꿈: 대화 [camp_leonic_act2/greet](../04_Dialogue_Database/camp_leonic_act2.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [camp_leonic_act3/hat](../04_Dialogue_Database/camp_leonic_act3.md#node-hat) — 조건부 대사
- 바꿈: 대화 [lamplighter_bill](../04_Dialogue_Database/lamplighter_bill.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 renegotiated

## leonic_paid_with_ally

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lamplighter_bill/paid](../04_Dialogue_Database/lamplighter_bill.md#node-paid) 「값을 치러요, 레오닉. 누구 눈을 줄지는 당신이 고르고요.」 (조건 [동행: leonic] 그리고 `leonic_dark`) · `data/dialogues/lamplighter_bill.json:209`
- 바꿈: 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 캠프 대화 조건
- 바꿈: 대화 [camp_last_night/leonic_2](../04_Dialogue_Database/camp_last_night.md#node-leonic_2) — 조건부 대사
- 바꿈: 대화 [camp_leonic_act2/greet](../04_Dialogue_Database/camp_leonic_act2.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [camp_leonic_act2/greet](../04_Dialogue_Database/camp_leonic_act2.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 대화 [camp_leonic_act3/hat](../04_Dialogue_Database/camp_leonic_act3.md#node-hat) — 조건부 대사
- 바꿈: 대화 [lamplighter_bells/deal](../04_Dialogue_Database/lamplighter_bells.md#node-deal) 선택지 3 — 선택지 조건
- 바꿈: 대화 [lamplighter_bill](../04_Dialogue_Database/lamplighter_bill.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 paid

## leonic_pressed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, dead, fight, king, leave, seat, talk, x_erase, x_walk

- 켬: 대화 [recruit_leonic/not_yet](../04_Dialogue_Database/recruit_leonic.md#node-not_yet) 「서기 말고, 당신 눈으로 본 걸 믿어 봐요.」 (조건 `camp_roll_seen` 그리고 꺼짐(`leonic_secret_kept`) 그리고 꺼짐([마음이 상함(호감 0 미만): leonic]) 그리고 꺼짐(`leonic_pressed`); 설득(매력) DC 14 실패) · `data/dialogues/recruit_leonic.json:46`
- 바꿈: 대화 [recruit_leonic/roll](../04_Dialogue_Database/recruit_leonic.md#node-roll) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## leonic_read_ledger

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 「장부예요. 11년 치가 다 적혀 있어요.」 (조건 `tithe_ledger_found` 그리고 꺼짐(`leonic_read_ledger`)) · `data/dialogues/recruit_leonic.json:49`
- 바꿈: 대화 [recruit_leonic/after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [recruit_leonic/after_given](../04_Dialogue_Database/recruit_leonic.md#node-after_given) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [점 찍힌 이름](../05_Quest_Database/leonic_roll.md) — 퀘스트 단계 ledger

## leonic_read_letter

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [leonic_mother_letter/fold](../04_Dialogue_Database/leonic_mother_letter.md#node-fold) 「…」 · `data/dialogues/leonic_mother_letter.json:108`
- 바꿈: 대화 [leonic_mother_letter](../04_Dialogue_Database/leonic_mother_letter.md) — 자리 대화 조건(꺼져 있어야 함)

## leonic_recruited

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_leonic/join](../04_Dialogue_Database/recruit_leonic.md#node-join) 「직접 확인해 봐요. 아무한테도 말 안 할 테니까.」 (조건 `camp_roll_seen` 그리고 `leonic_secret_kept` 그리고 꺼짐([마음이 상함(호감 0 미만): leonic])) · `data/dialogues/recruit_leonic.json:55`
- 켬: 대화 [recruit_leonic/join_ask](../04_Dialogue_Database/recruit_leonic.md#node-join_ask) 「아버지한테 직접 물어봐요. 우리가 옆에 있을게요.」 (조건 `tithe_ledger_found` 그리고 꺼짐(`leonic_read_ledger`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐([마음이 상함(호감 0 미만): leonic])) · `data/dialogues/recruit_leonic.json:56`
- 켬: 대화 [recruit_leonic/join_after](../04_Dialogue_Database/recruit_leonic.md#node-join_after) 「그럼 우리랑 가요.」 · `data/dialogues/recruit_leonic.json:57`
- 켬: 대화 [recruit_leonic/join_cold](../04_Dialogue_Database/recruit_leonic.md#node-join_cold) 「내가 또 그런 짓을 하려고 하면, 말해 줄 사람이 필요해서요.」 (조건 [마음이 상함(호감 0 미만): leonic]) · `data/dialogues/recruit_leonic.json:63`
- 바꿈: 대화 [tithe_night/greet](../04_Dialogue_Database/tithe_night.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tithe_night/decide](../04_Dialogue_Database/tithe_night.md#node-decide) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [레오닉 바르탄](../03_NPC_Database/leonic.md)(`leonic`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [점 찍힌 이름](../05_Quest_Database/leonic_roll.md) — 퀘스트 단계 joined (완료)
- 바꿈: 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 시작
- 바꿈: 에필로그 `leonic` — 에필로그 묶음 leonic

## leonic_secret_kept

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_leonic/kept](../04_Dialogue_Database/recruit_leonic.md#node-kept) 「아무한테도 말 안 할게요. 아버지한테도요.」 (조건 `leonic_shadow_lag` 그리고 꺼짐(`leonic_secret_kept`)) · `data/dialogues/recruit_leonic.json:26`
- 바꿈: 대화 [recruit_leonic/shadow](../04_Dialogue_Database/recruit_leonic.md#node-shadow) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [recruit_leonic/roll](../04_Dialogue_Database/recruit_leonic.md#node-roll) 선택지 1 — 선택지 조건
- 바꿈: 대화 [recruit_leonic/roll](../04_Dialogue_Database/recruit_leonic.md#node-roll) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [점 찍힌 이름](../05_Quest_Database/leonic_roll.md) — 퀘스트 단계 secret

## leonic_secret_told

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: x_rite

- 켬: 대화 [tithe_night/told_shadow](../04_Dialogue_Database/tithe_night.md#node-told_shadow) 「따님 그림자가 반 박자 늦더라고요. 이 사람들 앞에서 이유를 말해 볼까요?」 (조건 `leonic_pact_glimpsed` 그리고 꺼짐([동행: leonic]) 그리고 꺼짐(`leonic_recruited`)) · `data/dialogues/tithe_night.json:52`
- 바꿈: 대화 [recruit_leonic/after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) 선택지 1 — 선택지 조건
- 바꿈: 대화 [recruit_leonic/after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [recruit_leonic/after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [점 찍힌 이름](../05_Quest_Database/leonic_roll.md) — 퀘스트 단계 told

## leonic_shadow_lag

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [recruit_leonic/greet](../04_Dialogue_Database/recruit_leonic.md#node-greet) · `data/dialogues/recruit_leonic.json:10`
- 바꿈: 대화 [recruit_leonic/greet](../04_Dialogue_Database/recruit_leonic.md#node-greet) 선택지 2 — 선택지 조건

## leonic_stood_by_father

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tithe_night/leonic_stays](../04_Dialogue_Database/tithe_night.md#node-leonic_stays) 「레오닉, 아버지 말씀대로 해요. 이천 명이 걸렸어요.」 (조건 [동행: leonic]) · `data/dialogues/tithe_night.json:38`
- 바꿈: 대화 [camp_leonic_act1/greet](../04_Dialogue_Database/camp_leonic_act1.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) — 시작 노드 갈림(after_stood)
- 바꿈: 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 stood
- 바꿈: 사건 장부 `d_leonic_stood_by_father` — 사건 장부
- 바꿈: 동료끼리의 말 `banter_bad_customer` — 동료끼리의 말

## leonic_walked_out

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [clash_leonic_isern/goes](../04_Dialogue_Database/clash_leonic_isern.md#node-goes) 「하나만 더 달라져 봐요. 남아요.」 (조건 [동료 반감 −3 이하: leonic]; 설득(매력) DC 16 실패) · `data/dialogues/clash_leonic_isern.json:298`
- 켬: 대화 [favor_leonic/last_0](../04_Dialogue_Database/favor_leonic.md#node-last_0) 「그쪽이 더 어려운 거예요. 잘 가요.」 · `data/dialogues/favor_leonic.json:201`
- 켬: 대화 [favor_leonic/last_1](../04_Dialogue_Database/favor_leonic.md#node-last_1) 「아버지한테 돌아갈 거예요?」 · `data/dialogues/favor_leonic.json:219`
- 바꿈: 에필로그 `leonic/leonic_walked` — 에필로그 장면
- 바꿈: 에필로그 `love_leonic` — 에필로그 묶음 love_leonic(꺼져 있어야 함)

## lg_answered

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [lg_well/answer](../04_Dialogue_Database/lg_well.md#node-answer) 선택지 1 「(밧줄을 살핀다)」 · `data/dialogues/lg_well.json:12`
- 바꾸는 것 없음

## lg_bask_turned

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_bask/turn](../04_Dialogue_Database/lg_bask.md#node-turn) 선택지 1 「손, 물에 담가. …고마워.」 (조건 `lg_half` 그리고 `lg_royal_order`; 설득(매력) DC 14 성공) · `data/dialogues/lg_bask.json:35`
- 바꿈: 대화 [lg_bask](../04_Dialogue_Database/lg_bask.md) — 시작 노드 갈림(dark)
- 바꿈: 대화 [lg_bask](../04_Dialogue_Database/lg_bask.md) — 대화 뒤 한마디 조건(torvan)

## lg_crack

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 벼랑 턱의 그을음 없는 돌 `ledge_soot` (살펴보기 성공) · `data/maps/lightless_gaol.json:533`
- 바꾸는 것 없음

## lg_dealt

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_bask/turn](../04_Dialogue_Database/lg_bask.md#node-turn) 선택지 1 「손, 물에 담가. …고마워.」 (조건 `lg_half` 그리고 `lg_royal_order`; 설득(매력) DC 14 성공) · `data/dialogues/lg_bask.json:35`
- 켬: 대화 [lg_bask/sell](../04_Dialogue_Database/lg_bask.md#node-sell) 선택지 1 「(돈을 챙긴다)」 (조건 `lg_half` 그리고 꺼짐(`lg_verdict`) 그리고 꺼짐(`lg_judge_free`)) · `data/dialogues/lg_bask.json:38`
- 켬: 대화 [lg_bask/sell_full](../04_Dialogue_Database/lg_bask.md#node-sell_full) 선택지 1 「(돈을 챙긴다)」 (조건 `lg_verdict` 그리고 꺼짐(`lg_judge_free`)) · `data/dialogues/lg_bask.json:41`
- 바꿈: 대화 [lg_bask](../04_Dialogue_Database/lg_bask.md) — 시작 노드 갈림(quiet)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 사슬잡이 간수(`chase_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 변화 `lg_dealt` — 맵 변화: unlock
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `gaol_yard` — 출입 허락 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `gate_hall` — 출입 허락 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `first_gaol` — 출입 허락 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `guard_post` — 출입 허락 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `gaol_upper` — 출입 허락 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `warden_office` — 출입 허락 조건
- 바꿈: 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 bask

## lg_drain_known

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [dead_gaol_eight/a1](../04_Dialogue_Database/dead_gaol_eight.md#node-a1) 「이 물길은 어디로 나가요?」 (조건 꺼짐(`dead_gaol_eight_q1`)) · `data/dialogues/dead_gaol_eight.json:19`
- 켬: 대화 [lg_miro/way](../04_Dialogue_Database/lg_miro.md#node-way) 선택지 1 「이번엔 우리가 남아서 돌릴게.」 · `data/dialogues/lg_miro.json:13`
- 켬: 대화 [lg_waiting/plan](../04_Dialogue_Database/lg_waiting.md#node-plan) 선택지 1 「(감개 쪽을 본다)」 · `data/dialogues/lg_waiting.json:10`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 수문 앞의 뼈 `gate_dead` (살펴보기 성공) · `data/maps/lightless_gaol.json:549`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `storm_winch` — 장치 사용 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 변화 `lg_drain_known` — 맵 변화: mark
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 gate

## lg_fled

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 빠져나가기 `storm_drain` (전투 구역을 빠져나감) · `data/maps/lightless_gaol.json:799`
- 바꿈: 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(vera)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 사슬잡이 간수(`chase_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_1`) — 인물·적 등장 조건(꺼져 있어야 함)

## lg_free_dorna

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_dorna` (조건 `lg_met_dorna`; 장치 작동) · `data/maps/lightless_gaol.json:1419`
- 바꿈: 대화 [lg_roen/ask](../04_Dialogue_Database/lg_roen.md#node-ask) 선택지 1 — 선택지 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`lg_face_dorna`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna_wait`) — 인물·적 등장 조건

## lg_free_havel

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_havel` (조건 `lg_met_havel`; 장치 작동) · `data/maps/lightless_gaol.json:1133`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel_wait`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 아군 참전 `storm_drain` — 아군 참전 조건

## lg_free_miro

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_miro` (조건 `lg_met_miro`; 장치 작동) · `data/maps/lightless_gaol.json:1202`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`lg_face_miro`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro_wait`) — 인물·적 등장 조건

## lg_free_pavel

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_pavel` (조건 `lg_met_pavel` 그리고 꺼짐(`lg_riot`); 장치 작동) · `data/maps/lightless_gaol.json:1179`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel_wait`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_0`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_1`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 장면 인물 `pavel_lost` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)

## lg_free_siena

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_siena` (조건 `lg_met_siena` 그리고 꺼짐(`lg_riot`); 장치 작동) · `data/maps/lightless_gaol.json:1156`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`lg_face_siena`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena_wait`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 장면 인물 `siena_lost` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)

## lg_free_vera

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_vera` (조건 `lg_met_vera`; 장치 작동) · `data/maps/lightless_gaol.json:1804`
- 바꿈: 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(vera)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera_wait`) — 인물·적 등장 조건

## lg_gate_up

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `storm_winch` (조건 (`lg_saved_1` 또는 `lg_drain_known`); 장치 작동) · `data/maps/lightless_gaol.json:459`
- 바꿈: 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 이어지는 장면 조건
- 바꿈: 대화 [lg_descend](../04_Dialogue_Database/lg_descend.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [lg_well](../04_Dialogue_Database/lg_well.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__yard_a.md)(`yard_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__yard_a.md)(`yard_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [사슬잡이 간수](../03_NPC_Database/lightless_gaol__yard_c.md)(`yard_c`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md)(`block_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md)(`block_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md)(`post_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [사슬잡이 간수](../03_NPC_Database/lightless_gaol__post_b.md)(`post_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md)(`upper_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md)(`upper_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`riot_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`riot_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`riot_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 사슬잡이 간수(`riot_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_0`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_1`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 사슬잡이 간수(`chase_2`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_3`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_0`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_1`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 이동 → 왕도 칼레단 — 맵 이동 칸 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 변화 `lg_gate_up` — 맵 변화: mark
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 변화 `lg_gate_up` — 맵 변화: unlock
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 버티기 전투 `storm_drain` — 버티기 전투 조건
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 시작
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 run

## lg_half

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 심문실 화로 `ash_brazier` (살펴보기 성공) · `data/maps/lightless_gaol.json:1457`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 심문실 화로 `ash_brazier` (살펴보기 실패) · `data/maps/lightless_gaol.json:1457`
- 바꿈: 대화 [lg_bask/greet](../04_Dialogue_Database/lg_bask.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 1 — 선택지 조건
- 바꿈: 대화 [lg_roen/rest](../04_Dialogue_Database/lg_roen.md#node-rest) 선택지 1 — 선택지 조건
- 바꿈: 대화 [lg_roen/write](../04_Dialogue_Database/lg_roen.md#node-write) 선택지 3 — 선택지 조건
- 바꿈: 대화 [lg_roen/decline](../04_Dialogue_Database/lg_roen.md#node-decline) 선택지 1 — 선택지 조건
- 바꿈: 대화 [lg_roen/again](../04_Dialogue_Database/lg_roen.md#node-again) 선택지 1 — 선택지 조건
- 바꿈: 대화 [nl_cornel/what2](../04_Dialogue_Database/nl_cornel.md#node-what2) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 시작
- 바꿈: 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 half

## lg_held

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 버티기 전투 `storm_drain` (조건 `lg_gate_up`; 4라운드 버팀 또는 전멸) · `data/maps/lightless_gaol.json:789`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 사슬잡이 간수(`chase_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_1`) — 인물·적 등장 조건(꺼져 있어야 함)

## lg_home

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1 「(받는다) 광장에서 봐요.」 · `data/dialogues/lg_after.json:13`
- 켬: 대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1 「(반지를 쥔다)」 · `data/dialogues/lg_after.json:14`
- 켬: 대화 [lg_after/three](../04_Dialogue_Database/lg_after.md#node-three) 선택지 1 「(받는다) 광장에서 봐요.」 · `data/dialogues/lg_after.json:15`
- 켬: 대화 [lg_after/one](../04_Dialogue_Database/lg_after.md#node-one) 선택지 1 「잊지 말아요. 나한테도 알려 주고요.」 · `data/dialogues/lg_after.json:16`
- 켬: 대화 [lg_after/none](../04_Dialogue_Database/lg_after.md#node-none) 선택지 1 「(걷는다)」 · `data/dialogues/lg_after.json:17`
- 바꿈: 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 이어지는 장면 조건(꺼져 있어야 함)
- 바꿈: 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 2 — 선택지 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`lg_face_siena`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`lg_face_miro`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`lg_face_dorna`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_six (완료)
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_vera (완료)
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_three (완료)
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_one (완료)
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_none (완료)
- 바꿈: 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_written (완료)
- 바꿈: 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_walks (완료)
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_loose (완료)
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_oath (완료)
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_left (완료)
- 바꿈: 에필로그 `byroads/lg_home` — 에필로그 장면
- 바꿈: 사건 장부 `d_lg_home` — 사건 장부

## lg_home_six

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1 「(받는다) 광장에서 봐요.」 · `data/dialogues/lg_after.json:13`
- 바꿈: 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 대화 뒤 한마디 조건(bruna)

## lg_judge_free

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side

- 켬: 대화 [lg_roen/come](../04_Dialogue_Database/lg_roen.md#node-come) 선택지 1 「배수로에서 봬요.」 (조건 (`lg_free_dorna` 또는 `lg_met_dorna`)) · `data/dialogues/lg_roen.json:50`
- 바꿈: 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lg_taul/why](../04_Dialogue_Database/lg_taul.md#node-why) 선택지 1 — 선택지 조건
- 바꿈: 대화 [lg_taul/want](../04_Dialogue_Database/lg_taul.md#node-want) 선택지 2 — 선택지 조건
- 바꿈: 대화 [lg_taul/again](../04_Dialogue_Database/lg_taul.md#node-again) 선택지 1 — 선택지 조건
- 바꿈: 대화 [nl_cornel/what2](../04_Dialogue_Database/nl_cornel.md#node-what2) 선택지 1 — 선택지 조건
- 바꿈: 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 2 — 선택지 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 walks
- 바꿈: 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_walks (완료)

## lg_judge_known

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lg_dorna/greet](../04_Dialogue_Database/lg_dorna.md#node-greet) 선택지 2 「여덟 부요? 판결문 말이에요?」 · `data/dialogues/lg_dorna.json:10`
- 켬: 대화 [lg_dorna/free](../04_Dialogue_Database/lg_dorna.md#node-free) 선택지 1 「그 판결문이 뭔데요?」 · `data/dialogues/lg_dorna.json:11`
- 켬: 대화 [lg_roen/trial](../04_Dialogue_Database/lg_roen.md#node-trial) 「왕을 재판하셨다면서요.」 · `data/dialogues/lg_roen.json:16`
- 켬: 대화 [lg_roen/come](../04_Dialogue_Database/lg_roen.md#node-come) 선택지 1 「배수로에서 봬요.」 (조건 (`lg_free_dorna` 또는 `lg_met_dorna`)) · `data/dialogues/lg_roen.json:50`
- 켬: 대화 [lg_roen/bye](../04_Dialogue_Database/lg_roen.md#node-bye) 「조금 더 찾아볼게요.」 · `data/dialogues/lg_roen.json:63`
- 바꿈: 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 시작
- 바꿈: 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 half

## lg_key_seven

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_bask/turn](../04_Dialogue_Database/lg_bask.md#node-turn) 선택지 1 「손, 물에 담가. …고마워.」 (조건 `lg_half` 그리고 `lg_royal_order`; 설득(매력) DC 14 성공) · `data/dialogues/lg_bask.json:35`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 간수장의 서랍 `warden_desk` (살펴보기 성공) · `data/maps/lightless_gaol.json:1479`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `nine_7` — 장치 사용 조건

## lg_knock

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [lg_well/answer](../04_Dialogue_Database/lg_well.md#node-answer) 선택지 1 「(밧줄을 살핀다)」 · `data/dialogues/lg_well.json:12`
- 켬: 대화 [lg_well/listen](../04_Dialogue_Database/lg_well.md#node-listen) 선택지 1 「(밧줄을 살핀다)」 · `data/dialogues/lg_well.json:13`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md) 살펴보기 탑 마당의 마른 우물 `gaol_well_look` (살펴보기 성공) · `data/maps/calledan.json:1442`
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 시작
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 listen

## lg_knock_marks

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 우물 벽의 자국 `well_rope` (살펴보기 성공) · `data/maps/lightless_gaol.json:517`
- 바꾸는 것 없음

## lg_lamp_origin

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lg_turnkey/orders](../04_Dialogue_Database/lg_turnkey.md#node-orders) 선택지 1 「점등인이군.」 · `data/dialogues/lg_turnkey.json:10`
- 바꾸는 것 없음

## lg_last_words

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 문에 새긴 글 `last_door_words` (살펴보기 성공) · `data/maps/lightless_gaol.json:1850`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 문에 새긴 글 `last_door_words` (살펴보기 실패) · `data/maps/lightless_gaol.json:1850`
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 시작
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 door

## lg_met_dorna

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lg_dorna/mold](../04_Dialogue_Database/lg_dorna.md#node-mold) 선택지 1 「(밀랍 본을 받는다)」 · `data/dialogues/lg_dorna.json:13`
- 바꿈: 대화 [lg_dorna](../04_Dialogue_Database/lg_dorna.md) — 시작 노드 갈림(again)
- 바꿈: 대화 [lg_roen/ask](../04_Dialogue_Database/lg_roen.md#node-ask) 선택지 1 — 선택지 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_dorna` — 장치 사용 조건

## lg_met_havel

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lg_havel/fight](../04_Dialogue_Database/lg_havel.md#node-fight) 선택지 1 「배수로에서 만나요. 족쇄부터 풀게요.」 · `data/dialogues/lg_havel.json:13`
- 바꿈: 대화 [lg_havel](../04_Dialogue_Database/lg_havel.md) — 시작 노드 갈림(again)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_havel` — 장치 사용 조건

## lg_met_miro

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lg_miro/way](../04_Dialogue_Database/lg_miro.md#node-way) 선택지 1 「이번엔 우리가 남아서 돌릴게.」 · `data/dialogues/lg_miro.json:13`
- 바꿈: 대화 [lg_miro](../04_Dialogue_Database/lg_miro.md) — 시작 노드 갈림(again)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_miro` — 장치 사용 조건
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 six

## lg_met_pavel

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_pavel/turned](../04_Dialogue_Database/lg_pavel.md#node-turned) 선택지 1 「발목 이리 줘요. 족쇄부터 풀게요.」 · `data/dialogues/lg_pavel.json:13`
- 켬: 대화 [lg_pavel/go](../04_Dialogue_Database/lg_pavel.md#node-go) 선택지 1 「(족쇄를 살핀다)」 · `data/dialogues/lg_pavel.json:16`
- 바꿈: 대화 [lg_pavel](../04_Dialogue_Database/lg_pavel.md) — 시작 노드 갈림(again)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_pavel` — 장치 사용 조건

## lg_met_roen

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_roen/bye](../04_Dialogue_Database/lg_roen.md#node-bye) 「조금 더 찾아볼게요.」 · `data/dialogues/lg_roen.json:63`
- 바꿈: 대화 [lg_roen](../04_Dialogue_Database/lg_roen.md) — 시작 노드 갈림(again)

## lg_met_siena

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_siena/walk](../04_Dialogue_Database/lg_siena.md#node-walk) 선택지 1 「조용히 나갈 거예요. 배수로에서 봐요.」 · `data/dialogues/lg_siena.json:12`
- 바꿈: 대화 [lg_siena](../04_Dialogue_Database/lg_siena.md) — 시작 노드 갈림(again)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_siena` — 장치 사용 조건

## lg_met_taul

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lg_taul/oath](../04_Dialogue_Database/lg_taul.md#node-oath) 선택지 1 「거기서 봐요.」 (조건 (`lg_verdict` 또는 `lg_judge_free` 또는 `lg_roen_stay`)) · `data/dialogues/lg_taul.json:16`
- 켬: 대화 [lg_taul/wild](../04_Dialogue_Database/lg_taul.md#node-wild) 선택지 1 「(빈 방을 본다)」 · `data/dialogues/lg_taul.json:17`
- 켬: 대화 [lg_taul/ended](../04_Dialogue_Database/lg_taul.md#node-ended) 선택지 1 「(두건을 챙긴다)」 · `data/dialogues/lg_taul.json:18`
- 켬: 대화 [lg_taul/left](../04_Dialogue_Database/lg_taul.md#node-left) 선택지 1 「(문을 닫는다)」 · `data/dialogues/lg_taul.json:19`
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 시작
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 door

## lg_met_vera

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lg_vera/go](../04_Dialogue_Database/lg_vera.md#node-go) 선택지 1 「아무도 안 남아요. 베라도요.」 · `data/dialogues/lg_vera.json:13`
- 바꿈: 대화 [lg_vera](../04_Dialogue_Database/lg_vera.md) — 시작 노드 갈림(again)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_vera` — 장치 사용 조건

## lg_pass

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side

- 켬: 대화 [lg_turnkey/relief](../04_Dialogue_Database/lg_turnkey.md#node-relief) 선택지 1 「(표찰을 단다)」 (조건 꺼짐(`lg_pass`); 기만(매력) DC 16 성공) · `data/dialogues/lg_turnkey.json:15`
- 바꿈: 대화 [lg_bask/greet](../04_Dialogue_Database/lg_bask.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [lg_turnkey/greet](../04_Dialogue_Database/lg_turnkey.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lg_turnkey/greet2](../04_Dialogue_Database/lg_turnkey.md#node-greet2) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lg_turnkey/hand](../04_Dialogue_Database/lg_turnkey.md#node-hand) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `gaol_yard` — 출입 허락 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `gate_hall` — 출입 허락 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `first_gaol` — 출입 허락 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `guard_post` — 출입 허락 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `gaol_upper` — 출입 허락 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `warden_office` — 출입 허락 조건

## lg_pavel_ink

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_miro/why](../04_Dialogue_Database/lg_miro.md#node-why) 선택지 1 「빵장수면, 파벨?」 · `data/dialogues/lg_miro.json:12`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 죄수 명부 `gaol_register` (살펴보기 성공) · `data/maps/lightless_gaol.json:1265`
- 바꿈: 대화 [lg_pavel/greet](../04_Dialogue_Database/lg_pavel.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [lg_pavel/again](../04_Dialogue_Database/lg_pavel.md#node-again) 선택지 2 — 선택지 조건

## lg_pavel_known

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_pavel/turned](../04_Dialogue_Database/lg_pavel.md#node-turned) 선택지 1 「발목 이리 줘요. 족쇄부터 풀게요.」 · `data/dialogues/lg_pavel.json:13`
- 켬: 대화 [lg_pavel/leave](../04_Dialogue_Database/lg_pavel.md#node-leave) 「그럼 계속 여기 있어. 나머지 다섯은 우리가 데려갈 테니까.」 (조건 꺼짐(`lg_pavel_known`); 통찰(지혜) DC 15 성공) · `data/dialogues/lg_pavel.json:15`
- 바꿈: 대화 [lg_pavel/again](../04_Dialogue_Database/lg_pavel.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lg_pavel/again](../04_Dialogue_Database/lg_pavel.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## lg_pavel_left

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_pavel/leave](../04_Dialogue_Database/lg_pavel.md#node-leave) 「그럼 계속 여기 있어. 나머지 다섯은 우리가 데려갈 테니까.」 (조건 꺼짐(`lg_pavel_known`); 통찰(지혜) DC 15 성공) · `data/dialogues/lg_pavel.json:15`
- 바꿈: 대화 [lg_pavel](../04_Dialogue_Database/lg_pavel.md) — 시작 노드 갈림(left)

## lg_pavel_turned

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_pavel/turned](../04_Dialogue_Database/lg_pavel.md#node-turned) 선택지 1 「발목 이리 줘요. 족쇄부터 풀게요.」 · `data/dialogues/lg_pavel.json:13`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_1`) — 인물·적 등장 조건(꺼져 있어야 함)

## lg_pipe_open

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 지름길 `202.0,22.0-51.0,38.0` (빗장·밧줄을 풂(b쪽 끝에서)) · `data/maps/lightless_gaol.json:667`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 지름길 `202.0,22.0-51.0,38.0` — 지름길 열림

## lg_register

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 죄수 명부 `gaol_register` (살펴보기 성공) · `data/maps/lightless_gaol.json:1265`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 죄수 명부 `gaol_register` (살펴보기 실패) · `data/maps/lightless_gaol.json:1265`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 변화 `lg_register` — 맵 변화: mark
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 six

## lg_riot

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `master_bar` (장치 작동) · `data/maps/lightless_gaol.json:1226`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md)(`block_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md)(`block_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md)(`post_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [사슬잡이 간수](../03_NPC_Database/lightless_gaol__post_b.md)(`post_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md)(`upper_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`riot_0`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`riot_1`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`riot_2`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 사슬잡이 간수(`riot_3`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 장면 인물 `siena_lost` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 장면 인물 `pavel_lost` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_siena` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_pavel` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 riot

## lg_roen_stay

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side_fight

- 켬: 대화 [lg_roen/stays](../04_Dialogue_Database/lg_roen.md#node-stays) 선택지 1 「(고개를 숙인다)」 (조건 `lg_half`) · `data/dialogues/lg_roen.json:38`
- 바꿈: 대화 [lg_roen](../04_Dialogue_Database/lg_roen.md) — 시작 노드 갈림(waiting)
- 바꿈: 대화 [lg_taul/why](../04_Dialogue_Database/lg_taul.md#node-why) 선택지 1 — 선택지 조건
- 바꿈: 대화 [lg_taul/want](../04_Dialogue_Database/lg_taul.md#node-want) 선택지 2 — 선택지 조건
- 바꿈: 대화 [lg_taul/again](../04_Dialogue_Database/lg_taul.md#node-again) 선택지 1 — 선택지 조건

## lg_royal_order

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 간수장의 서랍 `warden_desk` (살펴보기 성공) · `data/maps/lightless_gaol.json:1479`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 간수장의 서랍 `warden_desk` (살펴보기 실패) · `data/maps/lightless_gaol.json:1479`
- 바꿈: 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 3 — 선택지 조건
- 바꿈: 대화 [lg_bask/page](../04_Dialogue_Database/lg_bask.md#node-page) 선택지 1 — 선택지 조건

## lg_rule

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lg_descend/watch](../04_Dialogue_Database/lg_descend.md#node-watch) 선택지 1 「(불을 낮춘다)」 · `data/dialogues/lg_descend.json:12`
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 시작
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 rule

## lg_saved_1

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_havel` (조건 `lg_met_havel`; 장치 작동(lg_saved 1개 모두)) · `data/maps/lightless_gaol.json:1133`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_siena` (조건 `lg_met_siena` 그리고 꺼짐(`lg_riot`); 장치 작동(lg_saved 1개 모두)) · `data/maps/lightless_gaol.json:1156`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_pavel` (조건 `lg_met_pavel` 그리고 꺼짐(`lg_riot`); 장치 작동(lg_saved 1개 모두)) · `data/maps/lightless_gaol.json:1179`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_miro` (조건 `lg_met_miro`; 장치 작동(lg_saved 1개 모두)) · `data/maps/lightless_gaol.json:1202`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_dorna` (조건 `lg_met_dorna`; 장치 작동(lg_saved 1개 모두)) · `data/maps/lightless_gaol.json:1419`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_vera` (조건 `lg_met_vera`; 장치 작동(lg_saved 1개 모두)) · `data/maps/lightless_gaol.json:1804`
- 바꿈: 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(one)
- 바꿈: 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(none)(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `storm_winch` — 장치 사용 조건
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 gate
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_one (완료)
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_none (완료)(꺼져 있어야 함)

## lg_saved_3

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_havel` (조건 `lg_met_havel`; 장치 작동(lg_saved 3개 모두)) · `data/maps/lightless_gaol.json:1133`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_siena` (조건 `lg_met_siena` 그리고 꺼짐(`lg_riot`); 장치 작동(lg_saved 3개 모두)) · `data/maps/lightless_gaol.json:1156`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_pavel` (조건 `lg_met_pavel` 그리고 꺼짐(`lg_riot`); 장치 작동(lg_saved 3개 모두)) · `data/maps/lightless_gaol.json:1179`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_miro` (조건 `lg_met_miro`; 장치 작동(lg_saved 3개 모두)) · `data/maps/lightless_gaol.json:1202`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_dorna` (조건 `lg_met_dorna`; 장치 작동(lg_saved 3개 모두)) · `data/maps/lightless_gaol.json:1419`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_vera` (조건 `lg_met_vera`; 장치 작동(lg_saved 3개 모두)) · `data/maps/lightless_gaol.json:1804`
- 바꿈: 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(vera)
- 바꿈: 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(three)
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_three (완료)
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_one (완료)(꺼져 있어야 함)
- 바꿈: 에필로그 `byroads/lg_home` — 에필로그 장면

## lg_saved_6

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_havel` (조건 `lg_met_havel`; 장치 작동(lg_saved 6개 모두)) · `data/maps/lightless_gaol.json:1133`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_siena` (조건 `lg_met_siena` 그리고 꺼짐(`lg_riot`); 장치 작동(lg_saved 6개 모두)) · `data/maps/lightless_gaol.json:1156`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_pavel` (조건 `lg_met_pavel` 그리고 꺼짐(`lg_riot`); 장치 작동(lg_saved 6개 모두)) · `data/maps/lightless_gaol.json:1179`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_miro` (조건 `lg_met_miro`; 장치 작동(lg_saved 6개 모두)) · `data/maps/lightless_gaol.json:1202`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_dorna` (조건 `lg_met_dorna`; 장치 작동(lg_saved 6개 모두)) · `data/maps/lightless_gaol.json:1419`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_vera` (조건 `lg_met_vera`; 장치 작동(lg_saved 6개 모두)) · `data/maps/lightless_gaol.json:1804`
- 바꿈: 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(six)
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_six (완료)
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_three (완료)(꺼져 있어야 함)

## lg_seal

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 압수품 선반 `seal_press` (살펴보기 성공) · `data/maps/lightless_gaol.json:1831`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 압수품 선반 `seal_press` (살펴보기 실패) · `data/maps/lightless_gaol.json:1831`
- 바꿈: 대화 [lg_roen/write](../04_Dialogue_Database/lg_roen.md#node-write) 선택지 1 — 선택지 조건
- 바꿈: 대화 [nl_cornel/what2](../04_Dialogue_Database/nl_cornel.md#node-what2) 선택지 1 — 선택지 조건

## lg_slow_time

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 빈 감방의 벽 `cell_tally` (살펴보기 성공) · `data/maps/lightless_gaol.json:1284`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 빈 감방의 벽 `cell_tally` (살펴보기 실패) · `data/maps/lightless_gaol.json:1284`
- 바꾸는 것 없음

## lg_sold

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_bask/sell](../04_Dialogue_Database/lg_bask.md#node-sell) 선택지 1 「(돈을 챙긴다)」 (조건 `lg_half` 그리고 꺼짐(`lg_verdict`) 그리고 꺼짐(`lg_judge_free`)) · `data/dialogues/lg_bask.json:38`
- 켬: 대화 [lg_bask/sell_full](../04_Dialogue_Database/lg_bask.md#node-sell_full) 선택지 1 「(돈을 챙긴다)」 (조건 `lg_verdict` 그리고 꺼짐(`lg_judge_free`)) · `data/dialogues/lg_bask.json:41`
- 바꿈: 대화 [lg_bask](../04_Dialogue_Database/lg_bask.md) — 대화 뒤 한마디 조건(tis)
- 바꿈: 대화 [lg_roen](../04_Dialogue_Database/lg_roen.md) — 시작 노드 갈림(sold)
- 바꿈: 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 written(꺼져 있어야 함)
- 바꿈: 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_sold (완료)
- 바꿈: 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_written (완료)(꺼져 있어야 함)
- 바꿈: 사건 장부 `d_lg_sold` — 사건 장부

## lg_taul_down

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) (조건 `lg_taul_wild` 그리고 `lg_gate_up` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`); `taul_wild` 죽음(death_flags)) · `data/maps/lightless_gaol.json:232`
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_wild (완료)
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_loose (완료)(꺼져 있어야 함)

## lg_taul_ended

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_taul/ended](../04_Dialogue_Database/lg_taul.md#node-ended) 선택지 1 「(두건을 챙긴다)」 · `data/dialogues/lg_taul.json:18`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_done (완료)

## lg_taul_left

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_taul/left](../04_Dialogue_Database/lg_taul.md#node-left) 선택지 1 「(문을 닫는다)」 · `data/dialogues/lg_taul.json:19`
- 바꿈: 대화 [lg_taul](../04_Dialogue_Database/lg_taul.md) — 시작 노드 갈림(again)
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_left (완료)

## lg_taul_oath

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_taul/oath](../04_Dialogue_Database/lg_taul.md#node-oath) 선택지 1 「거기서 봐요.」 (조건 (`lg_verdict` 또는 `lg_judge_free` 또는 `lg_roen_stay`)) · `data/dialogues/lg_taul.json:16`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 아군 참전 `storm_drain` — 아군 참전 조건
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 oath
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_oath (완료)

## lg_taul_wild

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lg_taul/wild](../04_Dialogue_Database/lg_taul.md#node-wild) 선택지 1 「(빈 방을 본다)」 · `data/dialogues/lg_taul.json:17`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 wild
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_wild (완료)
- 바꿈: 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_loose (완료)

## lg_taul_wire

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lg_taul/oath](../04_Dialogue_Database/lg_taul.md#node-oath) 선택지 1 「거기서 봐요.」 (조건 (`lg_verdict` 또는 `lg_judge_free` 또는 `lg_roen_stay`)) · `data/dialogues/lg_taul.json:16`
- 켬: 대화 [lg_taul/wild](../04_Dialogue_Database/lg_taul.md#node-wild) 선택지 1 「(빈 방을 본다)」 · `data/dialogues/lg_taul.json:17`
- 켬: 대화 [lg_taul/ended](../04_Dialogue_Database/lg_taul.md#node-ended) 선택지 1 「(두건을 챙긴다)」 · `data/dialogues/lg_taul.json:18`
- 켬: 대화 [lg_taul/left](../04_Dialogue_Database/lg_taul.md#node-left) 선택지 1 「(문을 닫는다)」 · `data/dialogues/lg_taul.json:19`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `nine_9` — 장치 사용 조건

## lg_vault_open

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `nine_1` (장치 작동(lg_nine 9개 모두)) · `data/maps/lightless_gaol.json:1613`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `nine_2` (장치 작동(lg_nine 9개 모두)) · `data/maps/lightless_gaol.json:1631`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `nine_3` (장치 작동(lg_nine 9개 모두)) · `data/maps/lightless_gaol.json:1649`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `nine_4` (장치 작동(lg_nine 9개 모두)) · `data/maps/lightless_gaol.json:1667`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `nine_5` (장치 작동(lg_nine 9개 모두)) · `data/maps/lightless_gaol.json:1685`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `nine_6` (장치 작동(lg_nine 9개 모두)) · `data/maps/lightless_gaol.json:1703`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `nine_7` (조건 `lg_key_seven`; 장치 작동(lg_nine 9개 모두)) · `data/maps/lightless_gaol.json:1721`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `nine_8` (조건 `lg_wax_mold`; 장치 작동(lg_nine 9개 모두)) · `data/maps/lightless_gaol.json:1739`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `nine_9` (조건 `lg_taul_wire`; 장치 작동(lg_nine 9개 모두)) · `data/maps/lightless_gaol.json:1757`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 변화 `lg_vault_open` — 맵 변화: unlock

## lg_vera_stayed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1 「(반지를 쥔다)」 · `data/dialogues/lg_after.json:14`
- 바꿈: 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 대화 뒤 한마디 조건(torvan)
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_six (완료)(꺼져 있어야 함)
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_vera (완료)
- 바꿈: 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_three (완료)(꺼져 있어야 함)

## lg_verdict

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side_fight

- 켬: 대화 [lg_roen/stays](../04_Dialogue_Database/lg_roen.md#node-stays) 선택지 1 「(고개를 숙인다)」 (조건 `lg_half`) · `data/dialogues/lg_roen.json:38`
- 바꿈: 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 2 — 선택지 조건
- 바꿈: 대화 [lg_taul/why](../04_Dialogue_Database/lg_taul.md#node-why) 선택지 1 — 선택지 조건
- 바꿈: 대화 [lg_taul/want](../04_Dialogue_Database/lg_taul.md#node-want) 선택지 2 — 선택지 조건
- 바꿈: 대화 [lg_taul/again](../04_Dialogue_Database/lg_taul.md#node-again) 선택지 1 — 선택지 조건
- 바꿈: 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 1 — 선택지 조건
- 바꿈: 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 2 — 선택지 조건
- 바꿈: 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 written
- 바꿈: 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_written (완료)

## lg_verdict_sealed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side_fight

- 켬: 대화 [lg_roen/seal](../04_Dialogue_Database/lg_roen.md#node-seal) 선택지 1 「(봉인된 판결문을 받는다) 이제 같이 가요.」 (조건 `lg_half` 그리고 `lg_seal`) · `data/dialogues/lg_roen.json:35`
- 바꿈: 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 1 — 선택지 조건
- 바꿈: 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## lg_water_dry

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `water_valve` (장치 작동) · `data/maps/lightless_gaol.json:1787`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 물 밑의 죄수(`water_0`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 물 밑의 죄수(`water_1`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 물 밑의 죄수(`water_2`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 물 밑의 죄수(`water_3`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물 `lg_cells` — 물이 빠지는 조건

## lg_wax_mold

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lg_dorna/mold](../04_Dialogue_Database/lg_dorna.md#node-mold) 선택지 1 「(밀랍 본을 받는다)」 · `data/dialogues/lg_dorna.json:13`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `nine_8` — 장치 사용 조건

## lm_after_done

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_after/fought](../04_Dialogue_Database/lm_after.md#node-fought) 선택지 1 「(지팡이를 집어 든다)」 · `data/dialogues/lm_after.json:12`
- 켬: 대화 [lm_after/burned](../04_Dialogue_Database/lm_after.md#node-burned) 선택지 1 「(살로메의 지팡이를 주워 든다)」 · `data/dialogues/lm_after.json:13`
- 켬: 대화 [lm_after/quiet](../04_Dialogue_Database/lm_after.md#node-quiet) 선택지 1 「(함께 등을 센다)」 · `data/dialogues/lm_after.json:14`
- 바꾸는 것 없음

## lm_alarm

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_black` (조건 꺼짐(`lm_vault_open`); 장치 작동 — 순서 틀림) · `data/maps/lent_market.json:1695`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_red` (조건 꺼짐(`lm_vault_open`); 장치 작동 — 순서 틀림) · `data/maps/lent_market.json:1721`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_white` (조건 꺼짐(`lm_vault_open`); 장치 작동 — 순서 틀림) · `data/maps/lent_market.json:1747`
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 저울 골렘(`vault_golem`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`vault_glass_0`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`vault_glass_1`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 시작
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 alarm

## lm_bern_told

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_bern/told](../04_Dialogue_Database/lm_bern.md#node-told) 「(손톱을 보인다) 이런 걸 옮기시죠.」 (조건 `lm_nail`) · `data/dialogues/lm_bern.json:13`
- 바꿈: 대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) — 시작 노드 갈림(again)
- 바꿈: 대화 [lm_dariya/debt](../04_Dialogue_Database/lm_dariya.md#node-debt) 선택지 3 — 선택지 조건
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` — 장치 사용 조건
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 시작
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 bern

## lm_bern_witness

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_bern/witness](../04_Dialogue_Database/lm_bern.md#node-witness) 선택지 1 「고마워요.」 (조건 꺼짐(`lm_bern_witness`) 그리고 꺼짐(`lm_share`); 설득(매력) DC 13 성공) · `data/dialogues/lm_bern.json:14`
- 바꿈: 대화 [lm_bern/again](../04_Dialogue_Database/lm_bern.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_rally_talk/start](../04_Dialogue_Database/lm_rally_talk.md#node-start) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 witness

## lm_bout1

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `gong_one` (조건 `lm_pit_one`; 장치 작동) · `data/maps/lent_market.json:903`
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 개 부리는 이 오슬로(`houndmaster`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_0`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_1`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_2`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_3`) — 인물·적 등장 조건

## lm_bout1_won

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 개 부리는 이 오슬로(`houndmaster`) (조건 `lm_bout1` 그리고 꺼짐(`lm_bout1_won`); `houndmaster` 죽음(death_flags)) · `data/maps/lent_market.json:508`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 개 부리는 이 오슬로(`houndmaster`) (조건 `lm_bout1` 그리고 꺼짐(`lm_bout1_won`); `houndmaster` 물러남(HP 0%)) · `data/maps/lent_market.json:508`
- 바꿈: 대화 [lm_berge](../04_Dialogue_Database/lm_berge.md) — 시작 노드 갈림(two)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 개 부리는 이 오슬로(`houndmaster`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_3`) — 인물·적 등장 조건(꺼져 있어야 함)

## lm_bout2

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `gong_two` (조건 `lm_pit_two`; 장치 작동) · `data/maps/lent_market.json:921`
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 저울 골렘(`bout_golem`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_glass_0`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_glass_1`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_glass_2`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_glass_3`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 버티기 전투 `arena` — 버티기 전투 조건

## lm_bout2_won

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 버티기 전투 `arena` (조건 `lm_bout2`; 4라운드 버팀 또는 전멸) · `data/maps/lent_market.json:1274`
- 바꿈: 대화 [lm_berge](../04_Dialogue_Database/lm_berge.md) — 시작 노드 갈림(three)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 저울 골렘(`bout_golem`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_glass_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_glass_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_glass_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_glass_3`) — 인물·적 등장 조건(꺼져 있어야 함)

## lm_bout3

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `gong_three` (조건 `lm_pit_three`; 장치 작동) · `data/maps/lent_market.json:939`
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 느린 칼 하단(`hadan`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`bout_second_0`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`bout_second_1`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래 재는 이(`bout_second_2`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 맵 변화 `lm_bout3` — 맵 변화: break

## lm_bout3_won

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 느린 칼 하단(`hadan`) (조건 `lm_bout3` 그리고 꺼짐(`lm_bout3_won`); `hadan` 죽음(death_flags)) · `data/maps/lent_market.json:527`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 느린 칼 하단(`hadan`) (조건 `lm_bout3` 그리고 꺼짐(`lm_bout3_won`); `hadan` 물러남(HP 25%)) · `data/maps/lent_market.json:527`
- 바꿈: 대화 [lm_berge](../04_Dialogue_Database/lm_berge.md) — 시작 노드 갈림(prize)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 느린 칼 하단(`hadan`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`bout_second_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`bout_second_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래 재는 이(`bout_second_2`) — 인물·적 등장 조건(꺼져 있어야 함)

## lm_crowd_won

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_rally_talk/crowd](../04_Dialogue_Database/lm_rally_talk.md#node-crowd) 「체질장에 상이 열두 개 있어요. 셋은 비어 있고요. 다음은 누구 자리일까요?」 (조건 `lm_sift_seen`; 설득(매력) DC 12 성공) · `data/dialogues/lm_rally_talk.json:12`
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md)(`riser_0`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md)(`riser_1`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md)(`riser_2`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 아군 참전 `plaza` — 아군 참전 조건
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 crowd

## lm_dariya_free

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_berge/debt](../04_Dialogue_Database/lm_berge.md#node-debt) 선택지 1 「관중석이 다 들었어요. 딴말하기 없기예요.」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`lm_market_freed`)) · `data/dialogues/lm_berge.json:18`
- 켬: 대화 [lm_dariya/burn](../04_Dialogue_Database/lm_dariya.md#node-burn) 「(빚 장부를 건넨다)」 (조건 `lm_ledger` 그리고 꺼짐(`lm_dariya_free`)) · `data/dialogues/lm_dariya.json:17`
- 켬: 대화 [lm_dariya/void](../04_Dialogue_Database/lm_dariya.md#node-void) · `data/dialogues/lm_dariya.json:18`
- 켬: 대화 [lm_salome/paid](../04_Dialogue_Database/lm_salome.md#node-paid) 선택지 1 「(등을 받아 다리야에게 보낸다)」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`)) · `data/dialogues/lm_salome.json:42`
- 켬: 대화 [lm_salome/loophole](../04_Dialogue_Database/lm_salome.md#node-loophole) 선택지 1 「(받아들인다)」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 `lm_loophole`) · `data/dialogues/lm_salome.json:45`
- 켬: 대화 [lm_salome/loophole](../04_Dialogue_Database/lm_salome.md#node-loophole) 선택지 2 「조용히 있겠다고는 안 했어요.」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 `lm_loophole`) · `data/dialogues/lm_salome.json:46`
- 바꿈: 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(thanks)
- 바꿈: 대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(still)
- 바꿈: 대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(later)
- 바꿈: 대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 대화 뒤 한마디 조건(tis)(꺼져 있어야 함)
- 바꿈: 대화 [lm_dariya/again](../04_Dialogue_Database/lm_dariya.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square` — 아군 참전 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `square` — 아군 참전 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_slow` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_still` — 굳은 사람·장면 인물 등장 조건

## lm_dariya_loophole

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_salome/loophole](../04_Dialogue_Database/lm_salome.md#node-loophole) 선택지 1 「(받아들인다)」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 `lm_loophole`) · `data/dialogues/lm_salome.json:45`
- 켬: 대화 [lm_salome/loophole](../04_Dialogue_Database/lm_salome.md#node-loophole) 선택지 2 「조용히 있겠다고는 안 했어요.」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 `lm_loophole`) · `data/dialogues/lm_salome.json:46`
- 바꿈: 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 loophole (완료)

## lm_dariya_lost

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_salome/sold](../04_Dialogue_Database/lm_salome.md#node-sold) 선택지 1 「(금화를 챙긴다)」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`)) · `data/dialogues/lm_salome.json:49`
- 바꿈: 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_orven](../04_Dialogue_Database/lm_orven.md) — 시작 노드 갈림(lost)
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square` — 아군 참전 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `square` — 아군 참전 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_slow` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_still` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `dariya_taken` — 굳은 사람·장면 인물 등장 조건
- 바꿈: 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 lost (완료)
- 바꿈: 사건 장부 `d_lm_dariya_lost` — 사건 장부

## lm_dariya_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_dariya/debt](../04_Dialogue_Database/lm_dariya.md#node-debt) 「무슨 일이 있었어요?」 · `data/dialogues/lm_dariya.json:13`
- 켬: 대화 [lm_dariya/bye](../04_Dialogue_Database/lm_dariya.md#node-bye) 「금방 올게요.」 · `data/dialogues/lm_dariya.json:22`
- 바꿈: 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4 — 선택지 조건
- 바꿈: 대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(again)
- 바꿈: 대화 [lm_orven/later](../04_Dialogue_Database/lm_orven.md#node-later) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 1 — 선택지 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 맵 변화 `lm_dariya_met` — 맵 변화: mark
- 바꿈: 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 시작
- 바꿈: 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 met

## lm_dariya_paid

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_salome/paid](../04_Dialogue_Database/lm_salome.md#node-paid) 선택지 1 「(등을 받아 다리야에게 보낸다)」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`)) · `data/dialogues/lm_salome.json:42`
- 바꿈: 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 paid (완료)
- 바꿈: 사건 장부 `d_lm_dariya_paid` — 사건 장부

## lm_dariya_stands

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_dariya_calledan/stand](../04_Dialogue_Database/lm_dariya_calledan.md#node-stand) 선택지 1 「이자는 안 받을게요.」 · `data/dialogues/lm_dariya_calledan.json:15`
- 바꿈: 대화 [lm_dariya_calledan](../04_Dialogue_Database/lm_dariya_calledan.md) — 시작 노드 갈림(after)

## lm_dariya_stolen

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_dariya/burn](../04_Dialogue_Database/lm_dariya.md#node-burn) 「(빚 장부를 건넨다)」 (조건 `lm_ledger` 그리고 꺼짐(`lm_dariya_free`)) · `data/dialogues/lm_dariya.json:17`
- 바꿈: 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 stolen (완료)
- 바꿈: 사건 장부 `d_lm_dariya_stolen` — 사건 장부

## lm_dariya_voided

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_dariya/void](../04_Dialogue_Database/lm_dariya.md#node-void) · `data/dialogues/lm_dariya.json:18`
- 바꿈: 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 voided (완료)

## lm_dariya_won

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_berge/debt](../04_Dialogue_Database/lm_berge.md#node-debt) 선택지 1 「관중석이 다 들었어요. 딴말하기 없기예요.」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`lm_market_freed`)) · `data/dialogues/lm_berge.json:18`
- 바꿈: 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 won (완료)
- 바꿈: 사건 장부 `d_lm_dariya_won` — 사건 장부

## lm_day_repaid

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_dariya/thanks](../04_Dialogue_Database/lm_dariya.md#node-thanks) 선택지 1 「(받는다)」 · `data/dialogues/lm_dariya.json:19`
- 바꿈: 대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(thanks)(꺼져 있어야 함)
- 바꿈: 대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 대화 뒤 한마디 조건(leonic)

## lm_first_hour

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `first_hour_stand` (장치 작동) · `data/maps/lent_market.json:1784`
- 바꿈: 대화 [lm_ring_talk](../04_Dialogue_Database/lm_ring_talk.md) — 이어지는 장면 조건
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 2 — 선택지 조건
- 바꿈: 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 시작 노드 갈림(ring)
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 시작
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 ring
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 kept (완료)
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 gone (완료)

## lm_gloves_given

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_bern/gloves](../04_Dialogue_Database/lm_bern.md#node-gloves) 선택지 1 「(장갑을 받는다)」 · `data/dialogues/lm_bern.json:18`
- 바꿈: 대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) — 시작 노드 갈림(done)
- 바꿈: 대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) — 대화 뒤 한마디 조건(bruna)

## lm_golem_down

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 저울 골렘(`vault_golem`) (조건 `lm_alarm` 그리고 꺼짐(`lm_golem_down`); `vault_golem` 죽음(death_flags)) · `data/maps/lent_market.json:504`
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 저울 골렘(`vault_golem`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`vault_glass_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`vault_glass_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 golem

## lm_half_price

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_salome/half](../04_Dialogue_Database/lm_salome.md#node-half) 「삼백은 아무도 못 갚아요. 못 받을 삼백보다 받을 백오십이 낫죠.」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`); 설득(매력) DC 15 성공) · `data/dialogues/lm_salome.json:33`
- 바꾸는 것 없음

## lm_hall_pass

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_salome/inform](../04_Dialogue_Database/lm_salome.md#node-inform) 선택지 1 「(받는다)」 (조건 `lm_heist_known` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_kept`) 그리고 꺼짐(`lm_heist_sold`) 그리고 꺼짐(`lm_first_hour`)) · `data/dialogues/lm_salome.json:52`
- 켬: 대화 [lm_salome/giveback](../04_Dialogue_Database/lm_salome.md#node-giveback) 선택지 1 「(받는다)」 (조건 `lm_first_hour` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_sold`)) · `data/dialogues/lm_salome.json:55`
- 켬: 대화 [lm_salome/share](../04_Dialogue_Database/lm_salome.md#node-share) 선택지 1 「(인장을 목에 건다)」 (조건 (`lm_nail` 또는 `lm_sift_seen` 또는 `lm_bern_told`) 그리고 꺼짐(`lm_share`)) · `data/dialogues/lm_salome.json:68`
- 켬: 대화 [lm_vello/pass](../04_Dialogue_Database/lm_vello.md#node-pass) 선택지 1 「(통행패를 챙긴다)」 (조건 꺼짐(`lm_hall_pass`); 기만(매력) DC 14 성공) · `data/dialogues/lm_vello.json:11`
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 8 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 9 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_upper` — 출입 허락 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `vault_front` — 출입 허락 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_vault` — 출입 허락 조건

## lm_heard_road

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md) 살펴보기 모래가 묻은 이정표 `lent_market_sign` (살펴보기 성공) · `data/maps/amber_fields.json:2957`
- 바꾸는 것 없음

## lm_heist_gift

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_trick/gift](../04_Dialogue_Database/lm_trick.md#node-gift) 선택지 1 「(받는다)」 (통찰(지혜) DC 13 성공) · `data/dialogues/lm_trick.json:19`
- 바꿈: 동료끼리의 말 `banter_trick_vials` — 동료끼리의 말

## lm_heist_kept

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_trick/backed](../04_Dialogue_Database/lm_trick.md#node-backed) 선택지 1 「(골목을 떠난다)」 (위협(매력) DC 15 성공) · `data/dialogues/lm_trick.json:21`
- 켬: 대화 [lm_trick/fight](../04_Dialogue_Database/lm_trick.md#node-fight) 「조합이 이 골목을 알면 곤란할 텐데. 칼 내려.」 (위협(매력) DC 15 실패) · `data/dialogues/lm_trick.json:22`
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 시작 노드 갈림(kept)
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 kept (완료)
- 바꿈: 사건 장부 `d_lm_heist_kept` — 사건 장부

## lm_heist_known

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_trick/offer](../04_Dialogue_Database/lm_trick.md#node-offer) 선택지 1 「할게요.」 · `data/dialogues/lm_trick.json:12`
- 켬: 대화 [lm_trick/filed](../04_Dialogue_Database/lm_trick.md#node-filed) 선택지 1 「…금고 일, 할게요.」 · `data/dialogues/lm_trick.json:13`
- 켬: 대화 [lm_vello/up](../04_Dialogue_Database/lm_vello.md#node-up) 선택지 1 「뭘요? 저 아무것도 못 들었는데요.」 · `data/dialogues/lm_vello.json:10`
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 시작 노드 갈림(again)
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 시작
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 ways

## lm_heist_returned

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_trick/given](../04_Dialogue_Database/lm_trick.md#node-given) 선택지 1 「(골목을 떠난다)」 · `data/dialogues/lm_trick.json:18`
- 켬: 대화 [lm_trick/gift](../04_Dialogue_Database/lm_trick.md#node-gift) 선택지 1 「(받는다)」 (통찰(지혜) DC 13 성공) · `data/dialogues/lm_trick.json:19`
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 대화 뒤 한마디 조건(tis)
- 바꿈: 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 대화 뒤 한마디 조건(bruna)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)(`trick`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 returned (완료)
- 바꿈: 사건 장부 `d_lm_heist_returned` — 사건 장부

## lm_heist_sold

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_salome/inform](../04_Dialogue_Database/lm_salome.md#node-inform) 선택지 1 「(받는다)」 (조건 `lm_heist_known` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_kept`) 그리고 꺼짐(`lm_heist_sold`) 그리고 꺼짐(`lm_first_hour`)) · `data/dialogues/lm_salome.json:52`
- 켬: 대화 [lm_salome/giveback](../04_Dialogue_Database/lm_salome.md#node-giveback) 선택지 1 「(받는다)」 (조건 `lm_first_hour` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_sold`)) · `data/dialogues/lm_salome.json:55`
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 시작 노드 갈림(ring)(꺼져 있어야 함)
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 sold (완료)
- 바꿈: 사건 장부 `d_lm_heist_sold` — 사건 장부

## lm_ledger

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 빚 장부 `debt_ledger` (살펴보기 성공) · `data/maps/lent_market.json:1815`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 빚 장부 `debt_ledger` (살펴보기 실패) · `data/maps/lent_market.json:1815`
- 바꿈: 대화 [lm_dariya/again](../04_Dialogue_Database/lm_dariya.md#node-again) 선택지 1 — 선택지 조건
- 바꿈: 대화 [lm_rally_talk/crowd](../04_Dialogue_Database/lm_rally_talk.md#node-crowd) 선택지 2 — 선택지 조건
- 바꿈: 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 시작
- 바꿈: 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 ledger

## lm_loophole

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 빌린 하루의 계약서 `lent_contract` (살펴보기 성공) · `data/maps/lent_market.json:1604`
- 바꿈: 대화 [lm_rally_talk/crowd](../04_Dialogue_Database/lm_rally_talk.md#node-crowd) 선택지 1 — 선택지 조건
- 바꿈: 대화 [lm_salome/debt](../04_Dialogue_Database/lm_salome.md#node-debt) 선택지 2 — 선택지 조건
- 바꿈: 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 loop

## lm_market_freed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_rally_talk/peace](../04_Dialogue_Database/lm_rally_talk.md#node-peace) 선택지 1 「(보낸다)」 (조건 `lm_sift_seen` 그리고 `lm_loophole`; 설득(매력) DC 12 성공) · `data/dialogues/lm_rally_talk.json:15`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_plaza`) (조건 `lm_uprising` 그리고 꺼짐(`lm_market_freed`); `salome_plaza` 죽음(death_flags)) · `data/maps/lent_market.json:540`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_plaza`) (조건 `lm_uprising` 그리고 꺼짐(`lm_market_freed`); `salome_plaza` 물러남(HP 20%)) · `data/maps/lent_market.json:540`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) (조건 `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); `salome_sift` 죽음(death_flags)) · `data/maps/lent_market.json:561`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) (조건 `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); `salome_sift` 물러남(HP 20%)) · `data/maps/lent_market.json:561`
- 바꿈: 대화 [lm_after](../04_Dialogue_Database/lm_after.md) — 이어지는 장면 조건
- 바꿈: 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) — 시작 노드 갈림(gloves)
- 바꿈: 대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(void)
- 바꿈: 대화 [lm_folk_0](../04_Dialogue_Database/lm_folk_0.md) — 시작 노드 갈림(freed)
- 바꿈: 대화 [lm_folk_1](../04_Dialogue_Database/lm_folk_1.md) — 시작 노드 갈림(freed)
- 바꿈: 대화 [lm_folk_2](../04_Dialogue_Database/lm_folk_2.md) — 시작 노드 갈림(freed)
- 바꿈: 대화 [lm_folk_3](../04_Dialogue_Database/lm_folk_3.md) — 시작 노드 갈림(freed)
- 바꿈: 대화 [lm_orven/later](../04_Dialogue_Database/lm_orven.md#node-later) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_pim](../04_Dialogue_Database/lm_pim.md) — 시작 노드 갈림(freed)
- 바꿈: 대화 [lm_rally_talk](../04_Dialogue_Database/lm_rally_talk.md) — 이어지는 장면 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_riser](../04_Dialogue_Database/lm_riser.md) — 시작 노드 갈림(b)
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sq_duncan](../04_Dialogue_Database/sq_duncan.md) — 시작 노드 갈림(freed)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [감독 바스코](../03_NPC_Database/lent_market__vasco.md)(`vasco`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [저울지기 벨로](../03_NPC_Database/vello.md)(`vello`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [조합장 살로메 바인](../03_NPC_Database/salome.md)(`salome`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [밀을 파는 사람](../03_NPC_Database/lent_market__folk_0.md)(`folk_0`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [하루를 사는 노인](../03_NPC_Database/lent_market__folk_1.md)(`folk_1`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [짐꾼](../03_NPC_Database/lent_market__folk_2.md)(`folk_2`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [줄 선 여행자](../03_NPC_Database/lent_market__folk_3.md)(`folk_3`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [조합 가게 점원](../03_NPC_Database/lent_market__stall_guild.md)(`stall_guild`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [빚꾼 장사꾼](../03_NPC_Database/lent_market__stall_folk.md)(`stall_folk`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래 재는 이](../03_NPC_Database/lent_market__hall_guard_1.md)(`hall_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_plaza`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래 재는 이(`rise_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래 재는 이(`sift_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_4` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_5` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_6` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_7` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `returned_0` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `returned_1` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `returned_2` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `returned_3` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `returned_4` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `returned_5` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `sift_furnace` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_upper` — 출입 허락 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `vault_front` — 출입 허락 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_vault` — 출입 허락 조건
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 gone (완료)
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 exposed (완료)
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 burned (완료)
- 바꿈: 에필로그 `byroads/lm_free` — 에필로그 장면
- 바꿈: 종 `bell_6` — 종소식 조건
- 바꿈: 종 `bell_6` — 종소식 조건(꺼져 있어야 함)
- 바꿈: 사건 장부 `d_lm_market_freed` — 사건 장부
- 바꿈: 마을 사람 말 `gossip_lent_market_12` — 마을 사람 말(꺼져 있어야 함)
- 바꿈: 마을 사람 말 `gossip_lent_market_13` — 마을 사람 말

## lm_nail

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 깨진 모래등 `broken_lamp` (살펴보기 성공) · `data/maps/lent_market.json:1049`
- 바꿈: 대화 [lm_bern/greet](../04_Dialogue_Database/lm_bern.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [lm_dariya/debt](../04_Dialogue_Database/lm_dariya.md#node-debt) 선택지 3 — 선택지 조건
- 바꿈: 대화 [lm_rally_talk/start](../04_Dialogue_Database/lm_rally_talk.md#node-start) 선택지 3 — 선택지 조건
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` — 장치 사용 조건
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 시작
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 nail

## lm_orven_fed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_orven/greet](../04_Dialogue_Database/lm_orven.md#node-greet) 선택지 2 「(그릇을 받는다)」 · `data/dialogues/lm_orven.json:10`
- 바꿈: 대화 [lm_orven](../04_Dialogue_Database/lm_orven.md) — 시작 노드 갈림(later)

## lm_pim_told

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_pim/cart](../04_Dialogue_Database/lm_pim.md#node-cart) 선택지 1 「잘 셌어.」 · `data/dialogues/lm_pim.json:13`
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 시작
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 carts

## lm_pit_champion

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 1 「(유리 곡도를 고른다)」 · `data/dialogues/lm_berge.json:17`
- 켬: 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 2 「(느린 칼의 장화를 고른다)」 · `data/dialogues/lm_berge.json:17`
- 켬: 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 3 「(개 부리는 이의 두건을 고른다)」 · `data/dialogues/lm_berge.json:17`
- 켬: 대화 [lm_berge/debt](../04_Dialogue_Database/lm_berge.md#node-debt) 선택지 1 「관중석이 다 들었어요. 딴말하기 없기예요.」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`lm_market_freed`)) · `data/dialogues/lm_berge.json:18`
- 바꿈: 대화 [lm_berge](../04_Dialogue_Database/lm_berge.md) — 시작 노드 갈림(champ)

## lm_pit_one

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_berge/one](../04_Dialogue_Database/lm_berge.md#node-one) 「첫 판, 지금 할게요.」 · `data/dialogues/lm_berge.json:12`
- 바꿈: 대화 [lm_berge](../04_Dialogue_Database/lm_berge.md) — 시작 노드 갈림(wait1)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `gong_one` — 장치 사용 조건

## lm_pit_three

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_berge/three](../04_Dialogue_Database/lm_berge.md#node-three) 선택지 1 「깨요. 하나도 남기지 말고.」 · `data/dialogues/lm_berge.json:16`
- 바꿈: 대화 [lm_berge](../04_Dialogue_Database/lm_berge.md) — 시작 노드 갈림(three)(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `gong_three` — 장치 사용 조건

## lm_pit_two

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_berge/two](../04_Dialogue_Database/lm_berge.md#node-two) 선택지 1 「서 있기만 하면 된다 이거죠. 할게요.」 · `data/dialogues/lm_berge.json:15`
- 바꿈: 대화 [lm_berge](../04_Dialogue_Database/lm_berge.md) — 시작 노드 갈림(two)(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `gong_two` — 장치 사용 조건

## lm_prize_blade

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 1 「(유리 곡도를 고른다)」 · `data/dialogues/lm_berge.json:17`
- 바꾸는 것 없음

## lm_prize_boots

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 2 「(느린 칼의 장화를 고른다)」 · `data/dialogues/lm_berge.json:17`
- 바꾸는 것 없음

## lm_prize_debt

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_berge/debt](../04_Dialogue_Database/lm_berge.md#node-debt) 선택지 1 「관중석이 다 들었어요. 딴말하기 없기예요.」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`lm_market_freed`)) · `data/dialogues/lm_berge.json:18`
- 바꾸는 것 없음

## lm_prize_hood

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 3 「(개 부리는 이의 두건을 고른다)」 · `data/dialogues/lm_berge.json:17`
- 바꾸는 것 없음

## lm_rally

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` (조건 (`lm_nail` 또는 `lm_sift_seen` 또는 `lm_bern_told`) 그리고 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_share`); 장치 작동) · `data/maps/lent_market.json:963`
- 바꿈: 대화 [lm_rally_talk](../04_Dialogue_Database/lm_rally_talk.md) — 이어지는 장면 조건
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 시작

## lm_rally_lost

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_rally_talk/back_off](../04_Dialogue_Database/lm_rally_talk.md#node-back_off) 「(종에서 손을 떼고 물러난다)」 (조건 `lm_sift_seen`; 설득(매력) DC 12 실패) · `data/dialogues/lm_rally_talk.json:14`
- 바꾸는 것 없음

## lm_roof_known

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_pim/cart](../04_Dialogue_Database/lm_pim.md#node-cart) 선택지 1 「잘 셌어.」 · `data/dialogues/lm_pim.json:13`
- 켬: 대화 [lm_trick/offer](../04_Dialogue_Database/lm_trick.md#node-offer) 선택지 1 「할게요.」 · `data/dialogues/lm_trick.json:12`
- 켬: 대화 [lm_trick/filed](../04_Dialogue_Database/lm_trick.md#node-filed) 선택지 1 「…금고 일, 할게요.」 · `data/dialogues/lm_trick.json:13`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 벽의 신발 자국 `roof_scuffs` (살펴보기 성공) · `data/maps/lent_market.json:1092`
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 맵 변화 `lm_roof_known` — 맵 변화: mark

## lm_salome_dead

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_plaza`) (조건 `lm_uprising` 그리고 꺼짐(`lm_market_freed`); `salome_plaza` 죽음(death_flags)) · `data/maps/lent_market.json:540`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) (조건 `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); `salome_sift` 죽음(death_flags)) · `data/maps/lent_market.json:561`
- 바꾸는 것 없음

## lm_salome_fled

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_plaza`) (조건 `lm_uprising` 그리고 꺼짐(`lm_market_freed`); `salome_plaza` 물러남(HP 20%)) · `data/maps/lent_market.json:540`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) (조건 `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); `salome_sift` 물러남(HP 20%)) · `data/maps/lent_market.json:561`
- 바꾸는 것 없음

## lm_salome_left

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_rally_talk/peace](../04_Dialogue_Database/lm_rally_talk.md#node-peace) 선택지 1 「(보낸다)」 (조건 `lm_sift_seen` 그리고 `lm_loophole`; 설득(매력) DC 12 성공) · `data/dialogues/lm_rally_talk.json:15`
- 바꿈: 대화 [lm_after](../04_Dialogue_Database/lm_after.md) — 시작 노드 갈림(quiet)

## lm_salome_warned

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_salome/loophole](../04_Dialogue_Database/lm_salome.md#node-loophole) 선택지 2 「조용히 있겠다고는 안 했어요.」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 `lm_loophole`) · `data/dialogues/lm_salome.json:46`
- 켬: 대화 [lm_salome/warned](../04_Dialogue_Database/lm_salome.md#node-warned) 선택지 1 「(돌아선다)」 (조건 (`lm_nail` 또는 `lm_sift_seen` 또는 `lm_bern_told`) 그리고 꺼짐(`lm_share`)) · `data/dialogues/lm_salome.json:71`
- 바꾸는 것 없음

## lm_sand_burned

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `sift_furnace` (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_share`); 장치 작동) · `data/maps/lent_market.json:981`
- 바꿈: 대화 [lm_after](../04_Dialogue_Database/lm_after.md) — 시작 노드 갈림(burned)
- 바꿈: 대화 [lm_after](../04_Dialogue_Database/lm_after.md) — 대화 뒤 한마디 조건(iren)(꺼져 있어야 함)
- 바꿈: 대화 [lm_after](../04_Dialogue_Database/lm_after.md) — 대화 뒤 한마디 조건(orso)
- 바꿈: 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(still)
- 바꿈: 대화 [lm_dariya_calledan/greet](../04_Dialogue_Database/lm_dariya_calledan.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_dariya_calledan/greet](../04_Dialogue_Database/lm_dariya_calledan.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [lm_folk_0](../04_Dialogue_Database/lm_folk_0.md) — 시작 노드 갈림(dark)
- 바꿈: 대화 [lm_folk_1](../04_Dialogue_Database/lm_folk_1.md) — 시작 노드 갈림(dark)
- 바꿈: 대화 [lm_folk_2](../04_Dialogue_Database/lm_folk_2.md) — 시작 노드 갈림(dark)
- 바꿈: 대화 [lm_folk_3](../04_Dialogue_Database/lm_folk_3.md) — 시작 노드 갈림(dark)
- 바꿈: 대화 [lm_pim](../04_Dialogue_Database/lm_pim.md) — 시작 노드 갈림(dark)
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [감독 바스코](../03_NPC_Database/lent_market__vasco.md)(`vasco`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [저울지기 벨로](../03_NPC_Database/vello.md)(`vello`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [조합장 살로메 바인](../03_NPC_Database/salome.md)(`salome`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [조합 가게 점원](../03_NPC_Database/lent_market__stall_guild.md)(`stall_guild`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래 재는 이](../03_NPC_Database/lent_market__hall_guard_1.md)(`hall_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_0`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_1`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래 재는 이(`sift_guard_2`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_3`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_still` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 맵 변화 `lm_sand_burned` — 맵 변화: break, link
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 화면 `mood6` — 빛과 색이 바뀜
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 시작
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 exposed (완료)(꺼져 있어야 함)
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 burned (완료)

## lm_seen_carry

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_arrive/carry](../04_Dialogue_Database/lm_arrive.md#node-carry) 선택지 1 「(여인숙을 눈여겨봐 둔다)」 · `data/dialogues/lm_arrive.json:12`
- 켬: 대화 [lm_orven/news](../04_Dialogue_Database/lm_orven.md#node-news) 선택지 1 「제가 들여다볼게요.」 (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_dariya_met`)) · `data/dialogues/lm_orven.json:11`
- 바꿈: 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 시작
- 바꿈: 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 carry

## lm_share

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_salome/share](../04_Dialogue_Database/lm_salome.md#node-share) 선택지 1 「(인장을 목에 건다)」 (조건 (`lm_nail` 또는 `lm_sift_seen` 또는 `lm_bern_told`) 그리고 꺼짐(`lm_share`)) · `data/dialogues/lm_salome.json:68`
- 바꿈: 대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) — 시작 노드 갈림(signed)
- 바꿈: 대화 [lm_bern/again](../04_Dialogue_Database/lm_bern.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_folk_0](../04_Dialogue_Database/lm_folk_0.md) — 시작 노드 갈림(share)
- 바꿈: 대화 [lm_folk_1](../04_Dialogue_Database/lm_folk_1.md) — 시작 노드 갈림(share)
- 바꿈: 대화 [lm_folk_2](../04_Dialogue_Database/lm_folk_2.md) — 시작 노드 갈림(share)
- 바꿈: 대화 [lm_folk_3](../04_Dialogue_Database/lm_folk_3.md) — 시작 노드 갈림(share)
- 바꿈: 대화 [lm_guard](../04_Dialogue_Database/lm_guard.md) — 시작 노드 갈림(p)
- 바꿈: 대화 [lm_pim](../04_Dialogue_Database/lm_pim.md) — 시작 노드 갈림(seal)
- 바꿈: 대화 [lm_pim](../04_Dialogue_Database/lm_pim.md) — 대화 뒤 한마디 조건(iren)(꺼져 있어야 함)
- 바꿈: 대화 [lm_salome](../04_Dialogue_Database/lm_salome.md) — 시작 노드 갈림(partner)
- 바꿈: 대화 [lm_salome](../04_Dialogue_Database/lm_salome.md) — 대화 뒤 한마디 조건(torvan)
- 바꿈: 대화 [lm_salome](../04_Dialogue_Database/lm_salome.md) — 대화 뒤 한마디 조건(tis)(꺼져 있어야 함)
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_stall](../04_Dialogue_Database/lm_stall.md) — 시작 노드 갈림(p)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `sift_furnace` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_upper` — 출입 허락 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `vault_front` — 출입 허락 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_vault` — 출입 허락 조건
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 시작
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 share (완료)

## lm_sift_known

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_bern/told](../04_Dialogue_Database/lm_bern.md#node-told) 「(손톱을 보인다) 이런 걸 옮기시죠.」 (조건 `lm_nail`) · `data/dialogues/lm_bern.json:13`
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 맵 변화 `lm_sift_known` — 맵 변화: mark, unlock

## lm_sift_seen

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 체질하는 상 `sift_tables` (살펴보기 성공) · `data/maps/lent_market.json:1070`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 체질하는 상 `sift_tables` (살펴보기 실패) · `data/maps/lent_market.json:1070`
- 바꿈: 대화 [lm_bern/greet](../04_Dialogue_Database/lm_bern.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [lm_dariya/debt](../04_Dialogue_Database/lm_dariya.md#node-debt) 선택지 3 — 선택지 조건
- 바꿈: 대화 [lm_rally_talk/start](../04_Dialogue_Database/lm_rally_talk.md#node-start) 선택지 2 — 선택지 조건
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` — 장치 사용 조건
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 시작
- 바꿈: 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 seen

## lm_trick_gone

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_salome/inform](../04_Dialogue_Database/lm_salome.md#node-inform) 선택지 1 「(받는다)」 (조건 `lm_heist_known` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_kept`) 그리고 꺼짐(`lm_heist_sold`) 그리고 꺼짐(`lm_first_hour`)) · `data/dialogues/lm_salome.json:52`
- 켬: 대화 [lm_salome/giveback](../04_Dialogue_Database/lm_salome.md#node-giveback) 선택지 1 「(받는다)」 (조건 `lm_first_hour` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_sold`)) · `data/dialogues/lm_salome.json:55`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)(`trick`) (조건 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`); `trick` 죽음(death_flags)) · `data/maps/lent_market.json:289`
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)(`trick`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 gone (완료)

## lm_uprising

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_rally_talk/fight](../04_Dialogue_Database/lm_rally_talk.md#node-fight) 「거기, 창 든 놈들. 너희 품삯은 누구였는데?」 (조건 `lm_sift_seen`; 설득(매력) DC 12 성공; 위협(매력) DC 16 실패) · `data/dialogues/lm_rally_talk.json:16`
- 바꿈: 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_rally_talk](../04_Dialogue_Database/lm_rally_talk.md) — 이어지는 장면 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [감독 바스코](../03_NPC_Database/lent_market__vasco.md)(`vasco`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [조합장 살로메 바인](../03_NPC_Database/salome.md)(`salome`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [밀을 파는 사람](../03_NPC_Database/lent_market__folk_0.md)(`folk_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [하루를 사는 노인](../03_NPC_Database/lent_market__folk_1.md)(`folk_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [짐꾼](../03_NPC_Database/lent_market__folk_2.md)(`folk_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [줄 선 여행자](../03_NPC_Database/lent_market__folk_3.md)(`folk_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [조합 가게 점원](../03_NPC_Database/lent_market__stall_guild.md)(`stall_guild`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_plaza`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_0`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_1`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래 재는 이(`rise_guard_2`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_3`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_4`) — 인물·적 등장 조건

## lm_vault_open

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_black` (조건 꺼짐(`lm_vault_open`); 장치 작동(순서 2.0/3.0번째)) · `data/maps/lent_market.json:1695`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_red` (조건 꺼짐(`lm_vault_open`); 장치 작동(순서 3.0/3.0번째)) · `data/maps/lent_market.json:1721`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_white` (조건 꺼짐(`lm_vault_open`); 장치 작동(순서 1.0/3.0번째)) · `data/maps/lent_market.json:1747`
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_black` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_red` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `glass_white` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 맵 변화 `lm_vault_open` — 맵 변화: unlock
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 시작
- 바꿈: 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 open

## lm_yus_promise

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_dariya/still](../04_Dialogue_Database/lm_dariya.md#node-still) 선택지 1 「꼭 지게 할게요. 물 식기 전에요.」 · `data/dialogues/lm_dariya.json:21`
- 바꾸는 것 없음

## love_bruna

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk

- 켬: 대화 [bond_bruna_2/yes](../04_Dialogue_Database/bond_bruna_2.md#node-yes) 「어떡하긴요. 내일 아침은 달걀로 해요.」 · `data/dialogues/bond_bruna_2.json:14`
- 바꿈: 에필로그 `love_bruna` — 에필로그 묶음 love_bruna

## love_iren

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: dead, leave

- 켬: 대화 [bond_iren_2/yes](../04_Dialogue_Database/bond_iren_2.md#node-yes) 「욕심내요. 나도 낼 테니까.」 · `data/dialogues/bond_iren_2.json:14`
- 바꿈: 에필로그 `love_iren` — 에필로그 묶음 love_iren

## love_isern

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [bond_isern_2/yes](../04_Dialogue_Database/bond_isern_2.md#node-yes) 「검산해 봤는데 맞아요. 나도 그래요.」 · `data/dialogues/bond_isern_2.json:14`
- 바꿈: 에필로그 `love_isern` — 에필로그 묶음 love_isern

## love_leonic

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, x_rite

- 켬: 대화 [bond_leonic_2/yes](../04_Dialogue_Database/bond_leonic_2.md#node-yes) 「값은 안 받을게요. 나도 그러니까.」 · `data/dialogues/bond_leonic_2.json:14`
- 바꿈: 에필로그 `love_leonic` — 에필로그 묶음 love_leonic

## love_orso

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [bond_orso_2/yes](../04_Dialogue_Database/bond_orso_2.md#node-yes) 「그럼 노래로 해요. 들을게요.」 · `data/dialogues/bond_orso_2.json:14`
- 바꿈: 에필로그 `love_orso` — 에필로그 묶음 love_orso

## love_sayra

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, king, min, seat, side, talk, x_rite, x_walk

- 켬: 대화 [bond_sayra_2/yes](../04_Dialogue_Database/bond_sayra_2.md#node-yes) 「(활을 내려놓고 맨손을 잡는다)」 · `data/dialogues/bond_sayra_2.json:14`
- 바꿈: 에필로그 `love_sayra` — 에필로그 묶음 love_sayra

## love_tis

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, side, side_fight, talk

- 켬: 대화 [bond_tis_2/yes](../04_Dialogue_Database/bond_tis_2.md#node-yes) 「믿어요. 다른 목소리였어도 알아들었을 거예요.」 · `data/dialogues/bond_tis_2.json:14`
- 바꿈: 에필로그 `love_tis` — 에필로그 묶음 love_tis

## love_torvan

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk

- 켬: 대화 [bond_torvan_2/yes](../04_Dialogue_Database/bond_torvan_2.md#node-yes) 「나도 당신 쪽을 보고 자요.」 · `data/dialogues/bond_torvan_2.json:14`
- 바꿈: 에필로그 `love_torvan` — 에필로그 묶음 love_torvan

## ma_book_seen

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md) 살펴보기 펼쳐진 책 『왕이 이긴 싸움들』 `ma_book_look` (살펴보기 성공) · `data/maps/name_library.json:177`
- 바꾸는 것 없음

## ma_call_balor

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ma_eben/read_balor](../04_Dialogue_Database/ma_eben.md#node-read_balor) 「재의 왕자의 장」 (조건 꺼짐(`ma_won_8`) 그리고 꺼짐(`ma_call_balor`) 그리고 `ma_won_5`) · `data/dialogues/ma_eben.json:22`
- 바꿈: 대화 [ma_eben/pick](../04_Dialogue_Database/ma_eben.md#node-pick) 선택지 7 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [재의 왕자](../03_NPC_Database/ma_balor.md)(`ma_balor`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)

## ma_call_black

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ma_eben/read_black](../04_Dialogue_Database/ma_eben.md#node-read_black) 「늪의 어머니라는 검은 용의 장」 (조건 꺼짐(`ma_won_8`) 그리고 꺼짐(`ma_call_black`)) · `data/dialogues/ma_eben.json:18`
- 바꿈: 대화 [ma_eben/pick](../04_Dialogue_Database/ma_eben.md#node-pick) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [늪의 어머니](../03_NPC_Database/ma_black.md)(`ma_black`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_0` — 물이 빠지는 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_1` — 물이 빠지는 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_2` — 물이 빠지는 조건(꺼져 있어야 함)

## ma_call_blue

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ma_eben/read_blue](../04_Dialogue_Database/ma_eben.md#node-read_blue) 「모래 위의 천둥이라는 푸른 용의 장」 (조건 꺼짐(`ma_won_8`) 그리고 꺼짐(`ma_call_blue`) 그리고 `ma_won_3`) · `data/dialogues/ma_eben.json:20`
- 바꿈: 대화 [ma_eben/pick](../04_Dialogue_Database/ma_eben.md#node-pick) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [모래 위의 천둥](../03_NPC_Database/ma_blue.md)(`ma_blue`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)

## ma_call_fire

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ma_eben/read_fire](../04_Dialogue_Database/ma_eben.md#node-read_fire) 「불 거인 형제의 장」 (조건 꺼짐(`ma_won_8`) 그리고 꺼짐(`ma_call_fire`)) · `data/dialogues/ma_eben.json:16`
- 바꿈: 대화 [ma_eben/pick](../04_Dialogue_Database/ma_eben.md#node-pick) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [형 카드룬](../03_NPC_Database/ma_fire_a.md)(`ma_fire_a`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [아우 카드렉](../03_NPC_Database/ma_fire_b.md)(`ma_fire_b`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)

## ma_call_green

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ma_eben/read_green](../04_Dialogue_Database/ma_eben.md#node-read_green) 「거짓말하는 숲이라는 초록 용의 장」 (조건 꺼짐(`ma_won_8`) 그리고 꺼짐(`ma_call_green`)) · `data/dialogues/ma_eben.json:19`
- 바꿈: 대화 [ma_eben/pick](../04_Dialogue_Database/ma_eben.md#node-pick) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [거짓말하는 숲](../03_NPC_Database/ma_green.md)(`ma_green`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)

## ma_call_pit

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ma_eben/read_pit](../04_Dialogue_Database/ma_eben.md#node-read_pit) 「계약을 쓴 자의 장」 (조건 꺼짐(`ma_won_8`) 그리고 꺼짐(`ma_call_pit`) 그리고 `ma_won_5`) · `data/dialogues/ma_eben.json:23`
- 바꿈: 대화 [ma_eben/pick](../04_Dialogue_Database/ma_eben.md#node-pick) 선택지 8 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [계약을 쓴 자](../03_NPC_Database/ma_pit.md)(`ma_pit`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)

## ma_call_red

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ma_eben/read_red](../04_Dialogue_Database/ma_eben.md#node-read_red) 「성을 먹은 불이라는 붉은 용의 장」 (조건 꺼짐(`ma_won_8`) 그리고 꺼짐(`ma_call_red`) 그리고 `ma_won_3`) · `data/dialogues/ma_eben.json:21`
- 바꿈: 대화 [ma_eben/pick](../04_Dialogue_Database/ma_eben.md#node-pick) 선택지 6 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [성을 먹은 불](../03_NPC_Database/ma_red.md)(`ma_red`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_0` — 물이 빠지는 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_1` — 물이 빠지는 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_2` — 물이 빠지는 조건(꺼져 있어야 함)

## ma_call_white

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ma_eben/read_white](../04_Dialogue_Database/ma_eben.md#node-read_white) 「긴 겨울이라는 흰 용의 장」 (조건 꺼짐(`ma_won_8`) 그리고 꺼짐(`ma_call_white`)) · `data/dialogues/ma_eben.json:17`
- 바꿈: 대화 [ma_eben/pick](../04_Dialogue_Database/ma_eben.md#node-pick) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [긴 겨울](../03_NPC_Database/ma_white.md)(`ma_white`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_0` — 물이 빠지는 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_1` — 물이 빠지는 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_2` — 물이 빠지는 조건(꺼져 있어야 함)

## ma_eben_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ma_eben/greet](../04_Dialogue_Database/ma_eben.md#node-greet) · `data/dialogues/ma_eben.json:10`
- 바꿈: 대화 [ma_eben](../04_Dialogue_Database/ma_eben.md) — 시작 노드 갈림(again)
- 바꿈: 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 시작
- 바꿈: 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 met

## ma_fire_done

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_fire_a` (조건 `dead_ma_fire_a`; 맵 변화 연결(ma_brothers 2개 모두)) · `data/maps/memory_arena.json:123`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_fire_b` (조건 `dead_ma_fire_b`; 맵 변화 연결(ma_brothers 2개 모두)) · `data/maps/memory_arena.json:124`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 2 — 선택지 조건
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 2 — 선택지 조건
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 2 — 선택지 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `ma_fire_done` — 맵 변화: link
- 바꿈: 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 fire

## ma_left_blank

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ma_eben/blank](../04_Dialogue_Database/ma_eben.md#node-blank) 「비워 둬요. 아직 안 끝났으니까.」 (조건 `ma_won_8` 그리고 `ma_told_pit` 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`ma_left_blank`)) · `data/dialogues/ma_eben.json:36`
- 바꿈: 대화 [ma_eben](../04_Dialogue_Database/ma_eben.md) — 시작 노드 갈림(writing)
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 left (완료)
- 바꿈: 에필로그 `byroads/ma_book_open` — 에필로그 장면

## ma_told_balor

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ma_eben/true_balor](../04_Dialogue_Database/ma_eben.md#node-true_balor) 「재의 왕자, 정말로 그랬어요?」 (조건 `dead_ma_balor` 그리고 꺼짐(`ma_told_balor`)) · `data/dialogues/ma_eben.json:30`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 8 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 8 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 8 — 선택지 조건(꺼져 있어야 함)

## ma_told_black

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ma_eben/true_black](../04_Dialogue_Database/ma_eben.md#node-true_black) 「늪의 어머니라는 검은 용, 정말로 그랬어요?」 (조건 `dead_ma_black` 그리고 꺼짐(`ma_told_black`)) · `data/dialogues/ma_eben.json:26`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 4 — 선택지 조건(꺼져 있어야 함)

## ma_told_blue

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ma_eben/true_blue](../04_Dialogue_Database/ma_eben.md#node-true_blue) 「모래 위의 천둥이라는 푸른 용, 정말로 그랬어요?」 (조건 `dead_ma_blue` 그리고 꺼짐(`ma_told_blue`)) · `data/dialogues/ma_eben.json:28`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 6 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 6 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 6 — 선택지 조건(꺼져 있어야 함)

## ma_told_fire

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ma_eben/true_fire](../04_Dialogue_Database/ma_eben.md#node-true_fire) 「형제의 장, 정말로 그랬어요?」 (조건 `ma_fire_done` 그리고 꺼짐(`ma_told_fire`)) · `data/dialogues/ma_eben.json:24`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## ma_told_green

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ma_eben/true_green](../04_Dialogue_Database/ma_eben.md#node-true_green) 「거짓말하는 숲이라는 초록 용, 정말로 그랬어요?」 (조건 `dead_ma_green` 그리고 꺼짐(`ma_told_green`)) · `data/dialogues/ma_eben.json:27`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 5 — 선택지 조건(꺼져 있어야 함)

## ma_told_pit

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ma_eben/true_pit](../04_Dialogue_Database/ma_eben.md#node-true_pit) 「계약을 쓴 자, 정말로 그랬어요?」 (조건 `dead_ma_pit` 그리고 꺼짐(`ma_told_pit`)) · `data/dialogues/ma_eben.json:31`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 1 — 선택지 조건
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 9 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 1 — 선택지 조건
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 9 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 1 — 선택지 조건
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 9 — 선택지 조건(꺼져 있어야 함)

## ma_told_red

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ma_eben/true_red](../04_Dialogue_Database/ma_eben.md#node-true_red) 「성을 먹은 불이라는 붉은 용, 정말로 그랬어요?」 (조건 `dead_ma_red` 그리고 꺼짐(`ma_told_red`)) · `data/dialogues/ma_eben.json:29`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 7 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 7 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 7 — 선택지 조건(꺼져 있어야 함)

## ma_told_white

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ma_eben/true_white](../04_Dialogue_Database/ma_eben.md#node-true_white) 「긴 겨울이라는 흰 용, 정말로 그랬어요?」 (조건 `dead_ma_white` 그리고 꺼짐(`ma_told_white`)) · `data/dialogues/ma_eben.json:25`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## ma_why

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ma_eben/why](../04_Dialogue_Database/ma_eben.md#node-why) 「왜 안 적었어요?」 (조건 `ma_fire_done` 그리고 꺼짐(`ma_told_fire`) 그리고 꺼짐(`ma_why`)) · `data/dialogues/ma_eben.json:32`
- 바꿈: 대화 [ma_eben/true_fire](../04_Dialogue_Database/ma_eben.md#node-true_fire) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/true_white](../04_Dialogue_Database/ma_eben.md#node-true_white) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/true_black](../04_Dialogue_Database/ma_eben.md#node-true_black) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/true_green](../04_Dialogue_Database/ma_eben.md#node-true_green) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/true_blue](../04_Dialogue_Database/ma_eben.md#node-true_blue) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/true_red](../04_Dialogue_Database/ma_eben.md#node-true_red) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/true_balor](../04_Dialogue_Database/ma_eben.md#node-true_balor) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/true_pit](../04_Dialogue_Database/ma_eben.md#node-true_pit) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## ma_won_3

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_white` (조건 `dead_ma_white`; 맵 변화 연결(ma_pages 3개 모두)) · `data/maps/memory_arena.json:116`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_black` (조건 `dead_ma_black`; 맵 변화 연결(ma_pages 3개 모두)) · `data/maps/memory_arena.json:117`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_green` (조건 `dead_ma_green`; 맵 변화 연결(ma_pages 3개 모두)) · `data/maps/memory_arena.json:118`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_blue` (조건 `dead_ma_blue`; 맵 변화 연결(ma_pages 3개 모두)) · `data/maps/memory_arena.json:119`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_red` (조건 `dead_ma_red`; 맵 변화 연결(ma_pages 3개 모두)) · `data/maps/memory_arena.json:120`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_balor` (조건 `dead_ma_balor`; 맵 변화 연결(ma_pages 3개 모두)) · `data/maps/memory_arena.json:121`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_pit` (조건 `dead_ma_pit`; 맵 변화 연결(ma_pages 3개 모두)) · `data/maps/memory_arena.json:122`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `ma_fire_done` (조건 `ma_fire_done`; 맵 변화 연결(ma_pages 3개 모두)) · `data/maps/memory_arena.json:125`
- 바꿈: 대화 [ma_eben/pick](../04_Dialogue_Database/ma_eben.md#node-pick) 선택지 5 — 선택지 조건
- 바꿈: 대화 [ma_eben/pick](../04_Dialogue_Database/ma_eben.md#node-pick) 선택지 6 — 선택지 조건

## ma_won_5

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_white` (조건 `dead_ma_white`; 맵 변화 연결(ma_pages 5개 모두)) · `data/maps/memory_arena.json:116`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_black` (조건 `dead_ma_black`; 맵 변화 연결(ma_pages 5개 모두)) · `data/maps/memory_arena.json:117`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_green` (조건 `dead_ma_green`; 맵 변화 연결(ma_pages 5개 모두)) · `data/maps/memory_arena.json:118`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_blue` (조건 `dead_ma_blue`; 맵 변화 연결(ma_pages 5개 모두)) · `data/maps/memory_arena.json:119`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_red` (조건 `dead_ma_red`; 맵 변화 연결(ma_pages 5개 모두)) · `data/maps/memory_arena.json:120`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_balor` (조건 `dead_ma_balor`; 맵 변화 연결(ma_pages 5개 모두)) · `data/maps/memory_arena.json:121`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_pit` (조건 `dead_ma_pit`; 맵 변화 연결(ma_pages 5개 모두)) · `data/maps/memory_arena.json:122`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `ma_fire_done` (조건 `ma_fire_done`; 맵 변화 연결(ma_pages 5개 모두)) · `data/maps/memory_arena.json:125`
- 바꿈: 대화 [ma_eben/pick](../04_Dialogue_Database/ma_eben.md#node-pick) 선택지 7 — 선택지 조건
- 바꿈: 대화 [ma_eben/pick](../04_Dialogue_Database/ma_eben.md#node-pick) 선택지 8 — 선택지 조건

## ma_won_8

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_white` (조건 `dead_ma_white`; 맵 변화 연결(ma_pages 8개 모두)) · `data/maps/memory_arena.json:116`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_black` (조건 `dead_ma_black`; 맵 변화 연결(ma_pages 8개 모두)) · `data/maps/memory_arena.json:117`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_green` (조건 `dead_ma_green`; 맵 변화 연결(ma_pages 8개 모두)) · `data/maps/memory_arena.json:118`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_blue` (조건 `dead_ma_blue`; 맵 변화 연결(ma_pages 8개 모두)) · `data/maps/memory_arena.json:119`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_red` (조건 `dead_ma_red`; 맵 변화 연결(ma_pages 8개 모두)) · `data/maps/memory_arena.json:120`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_balor` (조건 `dead_ma_balor`; 맵 변화 연결(ma_pages 8개 모두)) · `data/maps/memory_arena.json:121`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_pit` (조건 `dead_ma_pit`; 맵 변화 연결(ma_pages 8개 모두)) · `data/maps/memory_arena.json:122`
- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `ma_fire_done` (조건 `ma_fire_done`; 맵 변화 연결(ma_pages 8개 모두)) · `data/maps/memory_arena.json:125`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 1 — 선택지 조건
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 10 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 1 — 선택지 조건
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 10 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 1 — 선택지 조건
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 10 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 blank

## ma_wrote

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ma_eben/wrote](../04_Dialogue_Database/ma_eben.md#node-wrote) 「(적는다 — '그리고 날이 저물었다.')」 (조건 `ma_won_8` 그리고 `ma_told_pit` 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`ma_left_blank`)) · `data/dialogues/ma_eben.json:35`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 wrote (완료)
- 바꿈: 에필로그 `byroads/ma_book_closed` — 에필로그 장면
- 바꿈: 에필로그 `byroads/ma_book_open` — 에필로그 장면(꺼져 있어야 함)

## march_gift

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [st_last_march_square/all](../04_Dialogue_Database/st_last_march_square.md#node-all) 선택지 1 「(병을 받는다)」 (조건 `march_lamp_6` 그리고 꺼짐(`march_gift`)) · `data/dialogues/st_last_march_square.json:73`
- 바꿈: 대화 [st_last_march_square/all](../04_Dialogue_Database/st_last_march_square.md#node-all) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## march_lamp_1

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켜는 곳 없음
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `march_fig_1` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 변화 `march_lamp_1` — 맵 변화: link
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood3` — 빛과 색이 바뀜

## march_lamp_2

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켜는 곳 없음
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `march_fig_2` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 변화 `march_lamp_2` — 맵 변화: link
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood4` — 빛과 색이 바뀜

## march_lamp_3

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켜는 곳 없음
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `march_fig_3` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 변화 `march_lamp_3` — 맵 변화: link
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood5` — 빛과 색이 바뀜

## march_lamp_4

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켜는 곳 없음
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `march_fig_4` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 변화 `march_lamp_4` — 맵 변화: link
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood6` — 빛과 색이 바뀜

## march_lamp_5

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켜는 곳 없음
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `march_fig_5` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 변화 `march_lamp_5` — 맵 변화: link
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood7` — 빛과 색이 바뀜

## march_lamp_6

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켜는 곳 없음
- 바꿈: 대화 [st_last_march_square/greet](../04_Dialogue_Database/st_last_march_square.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [st_last_march_square/greet](../04_Dialogue_Database/st_last_march_square.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `march_fig_6` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 변화 `march_lamp_6` — 맵 변화: link
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood8` — 빛과 색이 바뀜

## maren_freed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: leave, x_rite

- 켬: 대화 [isern_maren/reversed](../04_Dialogue_Database/isern_maren.md#node-reversed) 「계산을 뒤집어요, 이세른.」 (조건 [동행: isern] 그리고 `isern_memory_restored`) · `data/dialogues/isern_maren.json:185`
- 켬: 대화 [isern_maren/fled](../04_Dialogue_Database/isern_maren.md#node-fled) 「계산은 두고, 마렌을 데리고 가요.」 (조건 [동행: isern]) · `data/dialogues/isern_maren.json:227`
- 바꿈: [해시계탑](../02_World_and_Maps/gnomon.md)의 [마렌](../03_NPC_Database/maren.md)(`maren`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 maren_freed

## maren_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [isern_maren/greet](../04_Dialogue_Database/isern_maren.md#node-greet) · `data/dialogues/isern_maren.json:38`
- 바꿈: 퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 maren_met

## mark_ash_fallen

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [vesperon_last/q3_ash](../04_Dialogue_Database/vesperon_last.md#node-q3_ash) 「(손을 펴 보인다) 당신이 내민 손, 세 번 다 뿌리쳤어요. 이 손은 한 번도 당신 것이었던 적이 없어요.」 (조건 `vesperon_heard_out` 그리고 `torvan_daughter_woken` 그리고 `lg_verdict` 그리고 `lg_verdict_sealed` 그리고 꺼짐(`lg_sold`) 그리고 `mark_refused_1` 그리고 `mark_refused_2` 그리고 `mark_refused_3`) · `data/dialogues/vesperon_last.json:173`
- 바꿈: 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 ash
- 바꿈: 에필로그 `last/ash` — 에필로그 장면

## mark_refused_1

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: x_rite

- 켬: 대화 [dream_garden_1/refuse](../04_Dialogue_Database/dream_garden_1.md#node-refuse) 「(손을 뺀다) 내 것도 아닌 힘은 됐어요.」 · `data/dialogues/dream_garden_1.json:182`
- 바꿈: 대화 [ashcloak_ambush/decide](../04_Dialogue_Database/ashcloak_ambush.md#node-decide) 선택지 3 — 선택지 조건
- 바꿈: 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 refused
- 바꿈: 낙인의 힘 `clear_eyes` — 낙인의 힘 획득

## mark_refused_2

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: x_rite

- 켬: 대화 [dream_garden_3/refuse](../04_Dialogue_Database/dream_garden_3.md#node-refuse) 「(손을 잡지 않는다) 내 발로 걸을게요.」 · `data/dialogues/dream_garden_3.json:98`
- 바꿈: 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 refused2

## mark_refused_3

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: x_rite

- 켬: 대화 [dream_garden_4/refuse](../04_Dialogue_Database/dream_garden_4.md#node-refuse) 「(손을 잡지 않는다) 그런 건 쥐고 싶지 않아요.」 · `data/dialogues/dream_garden_4.json:87`
- 바꿈: 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 refused3 (완료)

## mark_spread_1

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_walk

- 켬: 대화 [dream_garden_1/accept](../04_Dialogue_Database/dream_garden_1.md#node-accept) 「(손을 잡는다) 어떻게 쓰는 건지 알려 주세요.」 · `data/dialogues/dream_garden_1.json:164`
- 바꿈: 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 accepted
- 바꿈: 낙인의 힘 `held_breath` — 낙인의 힘 획득

## mark_spread_2

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk

- 켬: 대화 [dream_garden_3/accept](../04_Dialogue_Database/dream_garden_3.md#node-accept) 「(손을 잡는다)」 · `data/dialogues/dream_garden_3.json:84`
- 바꿈: 대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 spread2
- 바꿈: 낙인의 힘 `evening_walk` — 낙인의 힘 획득

## mark_spread_3

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_walk

- 켬: 대화 [dream_garden_4/accept](../04_Dialogue_Database/dream_garden_4.md#node-accept) 「(손을 잡는다)」 · `data/dialogues/dream_garden_4.json:73`
- 바꿈: 대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 대화 [vesperon_last/claim](../04_Dialogue_Database/vesperon_last.md#node-claim) — 조건부 대사
- 바꿈: 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 spread3 (완료)
- 바꿈: 에필로그 `tis/tis_2` — 에필로그 장면
- 바꿈: 낙인의 힘 `amber_gaze` — 낙인의 힘 획득

## marok_asked_cut

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite

- 켬: 대화 [marok_camp/son](../04_Dialogue_Database/marok_camp.md#node-son) 「일곱째 관문에도 닻이 있어요?」 · `data/dialogues/marok_camp.json:46`
- 바꿈: 대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 asked
- 바꿈: 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 marok

## marok_forgave

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [marok_camp/forgave](../04_Dialogue_Database/marok_camp.md#node-forgave) 「사이라가 먼저 겨눴어요. 그래도, 미안해요.」 (조건 `ashcloak_slain`; 설득(매력) DC 20 성공) · `data/dialogues/marok_camp.json:38`
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_5`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md)(`rr_hound_late_0`) — 인물·적 등장 조건
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_1`) — 인물·적 등장 조건
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_2`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 forgave

## met_iren

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [house_outpost/iren](../04_Dialogue_Database/house_outpost.md#node-iren) 「입구의 기사는 누구예요?」 (조건 `saw_iren_pause`) · `data/dialogues/house_outpost.json:198`
- 바꿈: 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 iren

## met_rowena

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, talk, x_erase

- 켬: 대화 [tis_rowena/tis](../04_Dialogue_Database/tis_rowena.md#node-tis) 「[티스] (티스가 앞으로 나선다)」 (조건 [동행: tis]) · `data/dialogues/tis_rowena.json:90`
- 바꿈: 대화 [camp_tis_act2/greet](../04_Dialogue_Database/camp_tis_act2.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [이웃 마타](../03_NPC_Database/per_neighbor.md)(`per_neighbor`) — 인물·적 등장 조건

## mio_keeps_bell

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, fight, king, seat, x_rite, x_walk

- 켬: 대화 [af_mio/keeper](../04_Dialogue_Database/af_mio.md#node-keeper) 「미오가 하면 되겠네요. 끝까지 손을 안 떼니까.」 (조건 `mio_met` 그리고 꺼짐(`mio_keeps_bell`)) · `data/dialogues/af_mio.json:109`
- 바꿈: 대화 [af_mio/greet](../04_Dialogue_Database/af_mio.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 에필로그 `bruna/bruna_mio` — 에필로그 장면

## mio_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, fight, king, seat, x_rite, x_walk

- 켬: 대화 [af_mio/bruna](../04_Dialogue_Database/af_mio.md#node-bruna) 「[브루나] (브루나가 이마에 손등을 댄다)」 (조건 [동행: bruna] 그리고 꺼짐(`mio_met`)) · `data/dialogues/af_mio.json:76`
- 바꿈: 대화 [af_mio/greet](../04_Dialogue_Database/af_mio.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [af_mio/greet](../04_Dialogue_Database/af_mio.md#node-greet) 선택지 3 — 선택지 조건

## mio_mother_keeps_bell

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [af_mio/grown](../04_Dialogue_Database/af_mio.md#node-grown) 「아이한테는 너무 무거운 일이에요. 어른이 하세요.」 (조건 `mio_met` 그리고 꺼짐(`mio_keeps_bell`)) · `data/dialogues/af_mio.json:123`
- 바꿈: 에필로그 `byroads/mio_bell` — 에필로그 장면

## name_erased

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lamplighter_bells/name_yes](../04_Dialogue_Database/lamplighter_bells.md#node-name_yes) 「지워요. 대신 그 사람을 돌려줘요.」 (조건 `read_book_of_names` 그리고 꺼짐(`name_erased`)) · `data/dialogues/lamplighter_bells.json:123`
- 바꿈: 대화 [lamplighter_bells/deal](../04_Dialogue_Database/lamplighter_bells.md#node-deal) 선택지 4 — 선택지 조건(꺼져 있어야 함)

## nh_admitted

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_gav/mark](../04_Dialogue_Database/nh_gav.md#node-mark) 선택지 2 「(안으로 든다)」 · `data/dialogues/nh_gav.json:12`
- 켬: 대화 [nh_gav/cured](../04_Dialogue_Database/nh_gav.md#node-cured) 선택지 1 「(안으로 든다)」 · `data/dialogues/nh_gav.json:13`
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 출입 제한 구역 `noon_dorm` — 출입 허락 조건

## nh_altar_hands

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 정오의 단 `noon_altar` (살펴보기 성공) · `data/maps/noonhold.json:558`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 정오의 단 `noon_altar` (살펴보기 실패) · `data/maps/noonhold.json:558`
- 바꿈: 대화 [nh_harun/greet](../04_Dialogue_Database/nh_harun.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [nh_harun/count](../04_Dialogue_Database/nh_harun.md#node-count) 선택지 1 — 선택지 조건
- 바꿈: 대화 [nh_monk/greet](../04_Dialogue_Database/nh_monk.md#node-greet) 선택지 2 — 선택지 조건

## nh_ash_seen

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 협곡에 쌓인 재 `gorge_ash` (살펴보기 성공) · `data/maps/noonhold.json:109`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 협곡에 쌓인 재 `gorge_ash` (살펴보기 실패) · `data/maps/noonhold.json:109`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 재 더미 `ash_heap` (살펴보기 성공) · `data/maps/noonhold.json:560`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 재 더미 `ash_heap` (살펴보기 실패) · `data/maps/noonhold.json:560`
- 바꿈: 대화 [nh_monk/greet](../04_Dialogue_Database/nh_monk.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [nh_monk/greet](../04_Dialogue_Database/nh_monk.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [nh_yol/greet](../04_Dialogue_Database/nh_yol.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 시작
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 ash

## nh_bait_known

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_gert/how](../04_Dialogue_Database/nh_gert.md#node-how) 선택지 1 「염소 좀 빌릴게요.」 · `data/dialogues/nh_gert.json:14`
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake` — 장치 사용 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 맵 변화 `nh_bait_known` — 맵 변화: mark
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 시작
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 단계 bait

## nh_bait_set

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake` (조건 `nh_bait_known` 그리고 꺼짐(`nh_wyvern_slain`) 그리고 꺼짐(`nh_wyvern_left`); 장치 작동) · `data/maps/noonhold.json:94`
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md)(`wyvern_mother`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 벼랑의 푸른 어미(`wyvern_baited`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 단계 lured
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 단계 slain_nest (완료)(꺼져 있어야 함)
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 단계 slain_bait (완료)

## nh_blood_seen

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 피 묻은 벼랑길 `blood_steps` (살펴보기 성공) · `data/maps/noonhold.json:110`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 피 묻은 벼랑길 `blood_steps` (살펴보기 실패) · `data/maps/noonhold.json:110`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 부러진 활 `broken_bow` (살펴보기 성공) · `data/maps/noonhold.json:111`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 부러진 활 `broken_bow` (살펴보기 실패) · `data/maps/noonhold.json:111`
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 시작
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 단계 trail

## nh_brand_truth

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_edwin/free](../04_Dialogue_Database/nh_edwin.md#node-free) 선택지 1 「정오의 방에서 봬요.」 · `data/dialogues/nh_edwin.json:12`
- 켬: 대화 [nh_harun/yield](../04_Dialogue_Database/nh_harun.md#node-yield) 선택지 1 「(일으켜 세워 데리고 나간다)」 (조건 `nh_altar_hands` 그리고 `nh_register`; 설득(매력) DC 14 성공) · `data/dialogues/nh_harun.json:34`
- 켬: 대화 [nh_monk/told](../04_Dialogue_Database/nh_monk.md#node-told) 선택지 1 「문을 열어 주세요. 아직 갇힌 사람이 있어요.」 (조건 `nh_register` 그리고 `nh_ash_seen`; 설득(매력) DC 12 성공) · `data/dialogues/nh_monk.json:13`
- 켬: 대화 [nh_yuni/noon](../04_Dialogue_Database/nh_yuni.md#node-noon) 선택지 1 「나가자. 문은 열려 있어.」 · `data/dialogues/nh_yuni.json:13`
- 켬: 대화 [nh_yuni/noon](../04_Dialogue_Database/nh_yuni.md#node-noon) 선택지 2 「조금만 더 숨어 있어. 다시 올게.」 · `data/dialogues/nh_yuni.json:13`
- 바꿈: 대화 [nh_yuni](../04_Dialogue_Database/nh_yuni.md) — 대화 뒤 한마디 조건(isern)
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 truth

## nh_edwin_free

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_edwin/free](../04_Dialogue_Database/nh_edwin.md#node-free) 선택지 1 「정오의 방에서 봬요.」 · `data/dialogues/nh_edwin.json:12`
- 바꿈: 대화 [nh_harun/count](../04_Dialogue_Database/nh_harun.md#node-count) 선택지 2 — 선택지 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 시작
- 바꿈: 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 edwin

## nh_egg_known

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nh_gert/egg](../04_Dialogue_Database/nh_gert.md#node-egg) 선택지 1 「알은 우리가 찾아서 돌려줄게요.」 (조건 `nh_egg_stolen` 그리고 꺼짐(`nh_egg_known`)) · `data/dialogues/nh_gert.json:13`
- 바꿈: 대화 [nh_gert/again](../04_Dialogue_Database/nh_gert.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nh_wyvern/greet](../04_Dialogue_Database/nh_wyvern.md#node-greet) 선택지 2 — 선택지 조건

## nh_egg_stolen

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 빈 둥지 `nest_scrape` (살펴보기 성공) · `data/maps/noonhold.json:112`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 빈 둥지 `nest_scrape` (살펴보기 실패) · `data/maps/noonhold.json:112`
- 바꿈: 대화 [nh_gert/before](../04_Dialogue_Database/nh_gert.md#node-before) 선택지 1 — 선택지 조건
- 바꿈: 대화 [nh_gert/again](../04_Dialogue_Database/nh_gert.md#node-again) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 시작
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 단계 stolen

## nh_gate_open

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_gav/mark](../04_Dialogue_Database/nh_gav.md#node-mark) 선택지 2 「(안으로 든다)」 · `data/dialogues/nh_gav.json:12`
- 켬: 대화 [nh_gav/cured](../04_Dialogue_Database/nh_gav.md#node-cured) 선택지 1 「(안으로 든다)」 · `data/dialogues/nh_gav.json:13`
- 켬: 대화 [nh_gav/pass](../04_Dialogue_Database/nh_gav.md#node-pass) 선택지 1 「(지나간다)」 (설득(매력) DC 13 성공) · `data/dialogues/nh_gav.json:15`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [문지기 수사 가브](../03_NPC_Database/gav.md)(`gav`) (조건 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`); `gav` 죽음(death_flags)) · `data/maps/noonhold.json:47`
- 바꿈: 대화 [nh_gav](../04_Dialogue_Database/nh_gav.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [nh_gav](../04_Dialogue_Database/nh_gav.md) — 시작 노드 갈림(again)

## nh_gert_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_gert/bye](../04_Dialogue_Database/nh_gert.md#node-bye) 「다녀올게요.」 · `data/dialogues/nh_gert.json:19`
- 바꿈: 대화 [nh_gert](../04_Dialogue_Database/nh_gert.md) — 시작 노드 갈림(again)
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 시작

## nh_gert_paid

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_gert/slain](../04_Dialogue_Database/nh_gert.md#node-slain) 선택지 1 「(망토를 받는다)」 · `data/dialogues/nh_gert.json:15`
- 켬: 대화 [nh_gert/left](../04_Dialogue_Database/nh_gert.md#node-left) 선택지 1 「(짐을 받는다)」 · `data/dialogues/nh_gert.json:16`
- 바꿈: 대화 [nh_gert](../04_Dialogue_Database/nh_gert.md) — 시작 노드 갈림(calm)

## nh_harun_down

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_harun/yield](../04_Dialogue_Database/nh_harun.md#node-yield) 선택지 1 「(일으켜 세워 데리고 나간다)」 (조건 `nh_altar_hands` 그리고 `nh_register`; 설득(매력) DC 14 성공) · `data/dialogues/nh_harun.json:34`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) (조건 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`); `abbot_harun` 죽음(death_flags)) · `data/maps/noonhold.json:55`
- 바꿈: 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 대화 뒤 한마디 조건(iren)
- 바꿈: 대화 [nh_yol/greet](../04_Dialogue_Database/nh_yol.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_0.md)(`abbot_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_1.md)(`abbot_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_2.md)(`abbot_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror` — 장치 사용 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 맵 변화 `nh_harun_down` — 맵 변화: unlock
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 출입 제한 구역 `noon_dorm` — 출입 허락 조건
- 바꿈: 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 시작
- 바꿈: 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 choose

## nh_harun_kept

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nh_harun/deal_yol](../04_Dialogue_Database/nh_harun.md#node-deal_yol) 선택지 1 「(값을 받는다)」 (조건 꺼짐(`nh_yol_free`) 그리고 `nh_yol_met`) · `data/dialogues/nh_harun.json:37`
- 켬: 대화 [nh_harun/deal](../04_Dialogue_Database/nh_harun.md#node-deal) 선택지 1 「(서랍을 비운다)」 (조건 `nh_yol_free`) · `data/dialogues/nh_harun.json:40`
- 바꿈: 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 시작 노드 갈림(after)
- 바꿈: 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 대화 뒤 한마디 조건(torvan)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 출입 제한 구역 `noon_dorm` — 출입 허락 조건
- 바꿈: 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 시작
- 바꿈: 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 bright (완료)
- 바꿈: 에필로그 `byroads/nh_bright` — 에필로그 장면
- 바꿈: 사건 장부 `d_nh_harun_kept` — 사건 장부

## nh_harun_slain

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side_fight

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) (조건 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`); `abbot_harun` 죽음(death_flags)) · `data/maps/noonhold.json:55`
- 바꿈: 대화 [nh_edwin_after](../04_Dialogue_Database/nh_edwin_after.md) — 시작 노드 갈림(b)
- 바꿈: 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 slain

## nh_harun_yielded

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side

- 켬: 대화 [nh_harun/yield](../04_Dialogue_Database/nh_harun.md#node-yield) 선택지 1 「(일으켜 세워 데리고 나간다)」 (조건 `nh_altar_hands` 그리고 `nh_register`; 설득(매력) DC 14 성공) · `data/dialogues/nh_harun.json:34`
- 바꿈: 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 대화 뒤 한마디 조건(leonic)
- 바꿈: 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 yielded

## nh_has_egg

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `egg_cradle` (장치 작동) · `data/maps/noonhold.json:512`
- 바꿈: 대화 [nh_wyvern/greet](../04_Dialogue_Database/nh_wyvern.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [nh_wyvern/greet](../04_Dialogue_Database/nh_wyvern.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 시작
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 단계 egg

## nh_heard_road

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [언덕길](../02_World_and_Maps/ember_road.md) 살펴보기 해를 새긴 이정표 `noon_milestone` (살펴보기 성공) · `data/maps/ember_road.json:1011`
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 시작

## nh_hesta_lie

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nh_hesta/lie](../04_Dialogue_Database/nh_hesta.md#node-lie) 선택지 1 「(보낸다)」 (기만(매력) DC 13 성공) · `data/dialogues/nh_hesta.json:44`
- 바꿈: 대화 [nh_hesta](../04_Dialogue_Database/nh_hesta.md) — 대화 뒤 한마디 조건(tis)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [헤스타 하른](../03_NPC_Database/hesta_harn.md)(`hesta`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 lied (완료)
- 바꿈: 사건 장부 `d_nh_hesta_lie` — 사건 장부

## nh_hesta_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_hesta/greet](../04_Dialogue_Database/nh_hesta.md#node-greet) 선택지 3 「찾아볼게요.」 · `data/dialogues/nh_hesta.json:14`
- 켬: 대화 [nh_hesta/down](../04_Dialogue_Database/nh_hesta.md#node-down) 선택지 1 「안 되죠. 가서 볼게요.」 · `data/dialogues/nh_hesta.json:18`
- 켬: 대화 [nh_hesta/mark](../04_Dialogue_Database/nh_hesta.md#node-mark) 선택지 1 「욜 하른이라고 했죠. 찾아볼게요.」 · `data/dialogues/nh_hesta.json:21`
- 켬: 대화 [nh_hesta/bye](../04_Dialogue_Database/nh_hesta.md#node-bye) 「아직 찾는 중이에요.」 · `data/dialogues/nh_hesta.json:52`
- 바꿈: 대화 [nh_hesta](../04_Dialogue_Database/nh_hesta.md) — 시작 노드 갈림(again)
- 바꿈: 대화 [nh_hesta](../04_Dialogue_Database/nh_hesta.md) — 대화 뒤 한마디 조건(sayra)
- 바꿈: 대화 [nh_yol/greet](../04_Dialogue_Database/nh_yol.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 맵 변화 `nh_hesta_met` — 맵 변화: mark
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 시작
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 yol

## nh_hesta_reunited

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_hesta/home](../04_Dialogue_Database/nh_hesta.md#node-home) 선택지 1 「(샌들을 받는다)」 · `data/dialogues/nh_hesta.json:31`
- 바꿈: 대화 [nh_hesta](../04_Dialogue_Database/nh_hesta.md) — 시작 노드 갈림(after)
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 reunited (완료)

## nh_hesta_truth

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nh_hesta/truth](../04_Dialogue_Database/nh_hesta.md#node-truth) 선택지 1 「(곁에 앉아 있는다)」 · `data/dialogues/nh_hesta.json:38`
- 바꿈: 대화 [nh_hesta](../04_Dialogue_Database/nh_hesta.md) — 시작 노드 갈림(after_truth)
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 told_truth (완료)
- 바꿈: 사건 장부 `d_nh_hesta_truth` — 사건 장부

## nh_mirror_broken

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nh_edwin_noon/smash](../04_Dialogue_Database/nh_edwin_noon.md#node-smash) 선택지 1 「(조각 하나를 집는다)」 · `data/dialogues/nh_edwin_noon.json:12`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror` (조건 `nh_harun_down` 그리고 `dead_edwin_sorel` 그리고 꺼짐(`nh_mirrors_dark`); 장치 작동) · `data/maps/noonhold.json:556`
- 바꿈: 대화 [nh_monk](../04_Dialogue_Database/nh_monk.md) — 시작 노드 갈림(dusk)
- 바꿈: 대화 [nh_nona](../04_Dialogue_Database/nh_nona.md) — 시작 노드 갈림(dark)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) — 인물·적 등장 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) — 인물·적 등장 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [문지기 수사 가브](../03_NPC_Database/gav.md)(`gav`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__gate_warden_3.md)(`gate_warden_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md)(`nave_monk_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md)(`nave_monk_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md)(`dorm_monk`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_0`) — 인물·적 등장 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_1`) — 인물·적 등장 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood1` — 빛과 색이 바뀜(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood2` — 빛과 색이 바뀜
- 바꿈: 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 choose(꺼져 있어야 함)
- 바꿈: 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 broken (완료)
- 바꿈: 에필로그 `byroads/nh_bright` — 에필로그 장면(꺼져 있어야 함)

## nh_mirrors_aligned

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `mirror_rooster` (장치 작동(순서 1.0/7.0번째)) · `data/maps/noonhold.json:85`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `mirror_dew` (장치 작동(순서 2.0/7.0번째)) · `data/maps/noonhold.json:86`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `mirror_plough` (장치 작동(순서 3.0/7.0번째)) · `data/maps/noonhold.json:87`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `mirror_well` (장치 작동(순서 4.0/7.0번째)) · `data/maps/noonhold.json:88`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `mirror_roof` (장치 작동(순서 5.0/7.0번째)) · `data/maps/noonhold.json:89`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `mirror_shade` (장치 작동(순서 6.0/7.0번째)) · `data/maps/noonhold.json:90`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `mirror_bell` (장치 작동(순서 7.0/7.0번째)) · `data/maps/noonhold.json:91`
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 맵 변화 `nh_mirrors_aligned` — 맵 변화: unlock

## nh_mirrors_bright

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nh_harun/deal_yol](../04_Dialogue_Database/nh_harun.md#node-deal_yol) 선택지 1 「(값을 받는다)」 (조건 꺼짐(`nh_yol_free`) 그리고 `nh_yol_met`) · `data/dialogues/nh_harun.json:37`
- 켬: 대화 [nh_harun/deal](../04_Dialogue_Database/nh_harun.md#node-deal) 선택지 1 「(서랍을 비운다)」 (조건 `nh_yol_free`) · `data/dialogues/nh_harun.json:40`
- 바꿈: 대화 [nh_monk](../04_Dialogue_Database/nh_monk.md) — 시작 노드 갈림(bright)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) — 인물·적 등장 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) — 인물·적 등장 조건

## nh_mirrors_dark

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_edwin_noon/cover](../04_Dialogue_Database/nh_edwin_noon.md#node-cover) 선택지 1 「(받아 든다)」 · `data/dialogues/nh_edwin_noon.json:11`
- 바꿈: 대화 [nh_edwin_noon](../04_Dialogue_Database/nh_edwin_noon.md) — 대화 뒤 한마디 조건(bruna)
- 바꿈: 대화 [nh_monk](../04_Dialogue_Database/nh_monk.md) — 시작 노드 갈림(dusk)
- 바꿈: 대화 [nh_nona](../04_Dialogue_Database/nh_nona.md) — 시작 노드 갈림(bell)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) — 인물·적 등장 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) — 인물·적 등장 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_court`) — 인물·적 등장 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [문지기 수사 가브](../03_NPC_Database/gav.md)(`gav`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__gate_warden_3.md)(`gate_warden_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_0`) — 인물·적 등장 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_1`) — 인물·적 등장 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood1` — 빛과 색이 바뀜(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood2` — 빛과 색이 바뀜
- 바꿈: 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 choose(꺼져 있어야 함)
- 바꿈: 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 dark (완료)
- 바꿈: 에필로그 `byroads/nh_dark` — 에필로그 장면
- 바꿈: 에필로그 `byroads/nh_bright` — 에필로그 장면(꺼져 있어야 함)
- 바꿈: 마을 사람 말 `gossip_noonhold_14` — 마을 사람 말(꺼져 있어야 함)
- 바꿈: 마을 사람 말 `gossip_noonhold_15` — 마을 사람 말

## nh_monks_told

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nh_monk/told](../04_Dialogue_Database/nh_monk.md#node-told) 선택지 1 「문을 열어 주세요. 아직 갇힌 사람이 있어요.」 (조건 `nh_register` 그리고 `nh_ash_seen`; 설득(매력) DC 12 성공) · `data/dialogues/nh_monk.json:13`
- 바꿈: 대화 [nh_harun/greet](../04_Dialogue_Database/nh_harun.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [nh_harun/count](../04_Dialogue_Database/nh_harun.md#node-count) 선택지 1 — 선택지 조건
- 바꿈: 대화 [nh_monk](../04_Dialogue_Database/nh_monk.md) — 시작 노드 갈림(after)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md)(`dorm_monk`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_0.md)(`abbot_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_1.md)(`abbot_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_2.md)(`abbot_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 맵 변화 `nh_monks_told` — 맵 변화: unlock
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 출입 제한 구역 `noon_dorm` — 출입 허락 조건
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 told

## nh_old_sermon

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 강론대의 두루마리 `nave_sermon` (살펴보기 성공) · `data/maps/noonhold.json:465`
- 바꿈: 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 시작
- 바꿈: 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 sermon

## nh_register

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 순례 명부 `pilgrim_register` (살펴보기 성공) · `data/maps/noonhold.json:515`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 순례 명부 `pilgrim_register` (살펴보기 실패) · `data/maps/noonhold.json:515`
- 바꿈: 대화 [nh_harun/greet](../04_Dialogue_Database/nh_harun.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [nh_harun/count](../04_Dialogue_Database/nh_harun.md#node-count) 선택지 1 — 선택지 조건
- 바꿈: 대화 [nh_monk/greet](../04_Dialogue_Database/nh_monk.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [nh_monk/greet](../04_Dialogue_Database/nh_monk.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [nh_yol/greet](../04_Dialogue_Database/nh_yol.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 시작
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 register

## nh_shoes

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 신발 선반 `shoe_shelf` (살펴보기 성공) · `data/maps/noonhold.json:516`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 신발 선반 `shoe_shelf` (살펴보기 실패) · `data/maps/noonhold.json:516`
- 바꾸는 것 없음

## nh_shoes_stair

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 계단에 놓인 신발 `stair_shoes` (살펴보기 성공) · `data/maps/noonhold.json:107`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 계단에 놓인 신발 `stair_shoes` (살펴보기 실패) · `data/maps/noonhold.json:107`
- 바꿈: 대화 [nh_gav/greet](../04_Dialogue_Database/nh_gav.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 시작
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 shoes

## nh_wyvern_left

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nh_wyvern/calm](../04_Dialogue_Database/nh_wyvern.md#node-calm) 선택지 1 「(앞니를 집는다)」 (조건 `nh_has_egg`; 동물 조련(지혜) DC 11 성공) · `data/dialogues/nh_wyvern.json:13`
- 바꿈: 대화 [nh_gert](../04_Dialogue_Database/nh_gert.md) — 시작 노드 갈림(left)
- 바꿈: 대화 [nh_gert](../04_Dialogue_Database/nh_gert.md) — 대화 뒤 한마디 조건(orso)
- 바꿈: 대화 [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md) — 대화 뒤 한마디 조건(orso)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md)(`wyvern_mother`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 벼랑의 푸른 어미(`wyvern_baited`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 단계 left (완료)

## nh_wyvern_slain

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md)(`wyvern_mother`) (조건 꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`); `wyvern_mother` 죽음(death_flags)) · `data/maps/noonhold.json:68`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 벼랑의 푸른 어미(`wyvern_baited`) (조건 `nh_bait_set` 그리고 꺼짐(`nh_wyvern_left`); `wyvern_baited` 죽음(death_flags)) · `data/maps/noonhold.json:69`
- 바꿈: 대화 [nh_gert](../04_Dialogue_Database/nh_gert.md) — 시작 노드 갈림(slain)
- 바꿈: 대화 [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 시작
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 단계 slain_nest (완료)
- 바꿈: 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 단계 slain_bait (완료)

## nh_yol_burned

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nh_harun/deal_yol](../04_Dialogue_Database/nh_harun.md#node-deal_yol) 선택지 1 「(값을 받는다)」 (조건 꺼짐(`nh_yol_free`) 그리고 `nh_yol_met`) · `data/dialogues/nh_harun.json:37`
- 바꿈: 대화 [nh_hesta](../04_Dialogue_Database/nh_hesta.md) — 시작 노드 갈림(ash)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_cell`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 사건 장부 `d_nh_yol_burned` — 사건 장부

## nh_yol_free

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_yol/hesta](../04_Dialogue_Database/nh_yol.md#node-hesta) 선택지 1 「많이요. 지하에 재 버리는 구멍이 있어요. 그리로 나가요.」 (조건 `nh_hesta_met`) · `data/dialogues/nh_yol.json:11`
- 켬: 대화 [nh_yol/proof](../04_Dialogue_Database/nh_yol.md#node-proof) 선택지 1 「지하에 재 버리는 구멍이 있어요. 그리로 나가면 돼요.」 (조건 `nh_register` 그리고 `nh_ash_seen`) · `data/dialogues/nh_yol.json:12`
- 바꿈: 대화 [nh_harun/greet](../04_Dialogue_Database/nh_harun.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nh_harun/greet](../04_Dialogue_Database/nh_harun.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 대화 [nh_hesta](../04_Dialogue_Database/nh_hesta.md) — 시작 노드 갈림(home)
- 바꿈: 대화 [nh_hesta/again](../04_Dialogue_Database/nh_hesta.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nh_yol](../04_Dialogue_Database/nh_yol.md) — 시작 노드 갈림(home)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_eaves`) — 인물·적 등장 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_cell`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 yol_free
- 바꿈: 사건 장부 `d_nh_yol_free` — 사건 장부

## nh_yol_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_yol/hesta](../04_Dialogue_Database/nh_yol.md#node-hesta) 선택지 1 「많이요. 지하에 재 버리는 구멍이 있어요. 그리로 나가요.」 (조건 `nh_hesta_met`) · `data/dialogues/nh_yol.json:11`
- 켬: 대화 [nh_yol/proof](../04_Dialogue_Database/nh_yol.md#node-proof) 선택지 1 「지하에 재 버리는 구멍이 있어요. 그리로 나가면 돼요.」 (조건 `nh_register` 그리고 `nh_ash_seen`) · `data/dialogues/nh_yol.json:12`
- 켬: 대화 [nh_yol/no](../04_Dialogue_Database/nh_yol.md#node-no) 「거기서 나온 사람은 하나도 없어요. 같이 내려가요.」 (설득(매력) DC 13 실패) · `data/dialogues/nh_yol.json:13`
- 켬: 대화 [nh_yol/leave](../04_Dialogue_Database/nh_yol.md#node-leave) 「타고 싶으면 타세요. 안 말려요.」 · `data/dialogues/nh_yol.json:14`
- 바꿈: 대화 [nh_harun/greet](../04_Dialogue_Database/nh_harun.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [nh_hesta/again](../04_Dialogue_Database/nh_hesta.md#node-again) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 시작

## nh_yuni_free

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_yuni/free](../04_Dialogue_Database/nh_yuni.md#node-free) 선택지 1 「처마에서 보자.」 · `data/dialogues/nh_yuni.json:16`
- 바꿈: 대화 [nh_yuni](../04_Dialogue_Database/nh_yuni.md) — 시작 노드 갈림(eaves)
- 바꿈: 대화 [nh_yuni](../04_Dialogue_Database/nh_yuni.md) — 대화 뒤 한마디 조건(bruna)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_mill`) — 인물·적 등장 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_eaves`) — 인물·적 등장 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_cell`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 시작
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 yuni

## nh_yuni_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_yuni/wait](../04_Dialogue_Database/nh_yuni.md#node-wait) 「아직이야. 조금만 더 기다려.」 · `data/dialogues/nh_yuni.json:15`
- 켬: 대화 [nh_yuni/free](../04_Dialogue_Database/nh_yuni.md#node-free) 선택지 1 「처마에서 보자.」 · `data/dialogues/nh_yuni.json:16`
- 바꿈: 대화 [nh_yuni](../04_Dialogue_Database/nh_yuni.md) — 시작 노드 갈림(again)
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 시작

## nh_yuni_mill_gift

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nh_yuni_mill/salve](../04_Dialogue_Database/nh_yuni_mill.md#node-salve) 선택지 1 「(받는다)」 (조건 꺼짐(`nh_yuni_mill_gift`)) · `data/dialogues/nh_yuni_mill.json:12`
- 바꿈: 대화 [nh_yuni_mill/greet](../04_Dialogue_Database/nh_yuni_mill.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nh_yuni_mill/help](../04_Dialogue_Database/nh_yuni_mill.md#node-help) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## nh_yuni_salve

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_yuni/eaves](../04_Dialogue_Database/nh_yuni.md#node-eaves) 선택지 1 「(연고를 받는다)」 · `data/dialogues/nh_yuni.json:17`
- 바꿈: 대화 [nh_yuni](../04_Dialogue_Database/nh_yuni.md) — 시작 노드 갈림(eaves2)

## night_anchor

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [night_anchor/sleep](../04_Dialogue_Database/night_anchor.md#node-sleep) 「(자리에 눕는다)」 · `data/dialogues/night_anchor.json:19`
- 바꿈: 대화 [night_anchor](../04_Dialogue_Database/night_anchor.md) — 긴 휴식 장면 조건(꺼져 있어야 함)

## night_anchor_bruna

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [night_anchor/bruna](../04_Dialogue_Database/night_anchor.md#node-bruna) 「(브루나 곁에 앉는다)」 (조건 [here: bruna] 그리고 꺼짐(`night_anchor_bruna`)) · `data/dialogues/night_anchor.json:14`
- 바꿈: 대화 [night_anchor/greet](../04_Dialogue_Database/night_anchor.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)

## night_anchor_iren

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [night_anchor/iren](../04_Dialogue_Database/night_anchor.md#node-iren) 「(이렌 곁에 앉는다)」 (조건 [here: iren] 그리고 꺼짐(`night_anchor_iren`)) · `data/dialogues/night_anchor.json:16`
- 바꿈: 대화 [night_anchor/greet](../04_Dialogue_Database/night_anchor.md#node-greet) 선택지 6 — 선택지 조건(꺼져 있어야 함)

## night_anchor_isern

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [night_anchor/isern](../04_Dialogue_Database/night_anchor.md#node-isern) 「(이세른 곁에 앉는다)」 (조건 [here: isern] 그리고 꺼짐(`night_anchor_isern`)) · `data/dialogues/night_anchor.json:13`
- 바꿈: 대화 [night_anchor/greet](../04_Dialogue_Database/night_anchor.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## night_anchor_leonic

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [night_anchor/leonic](../04_Dialogue_Database/night_anchor.md#node-leonic) 「(레오닉 곁에 앉는다)」 (조건 [here: leonic] 그리고 꺼짐(`night_anchor_leonic`)) · `data/dialogues/night_anchor.json:15`
- 바꿈: 대화 [night_anchor/greet](../04_Dialogue_Database/night_anchor.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)

## night_anchor_orso

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [night_anchor/orso](../04_Dialogue_Database/night_anchor.md#node-orso) 「(오르소 곁에 앉는다)」 (조건 [here: orso] 그리고 꺼짐(`night_anchor_orso`)) · `data/dialogues/night_anchor.json:18`
- 바꿈: 대화 [night_anchor/greet](../04_Dialogue_Database/night_anchor.md#node-greet) 선택지 8 — 선택지 조건(꺼져 있어야 함)

## night_anchor_sayra

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [night_anchor/sayra](../04_Dialogue_Database/night_anchor.md#node-sayra) 「(사이라 곁에 앉는다)」 (조건 [here: sayra] 그리고 꺼짐(`night_anchor_sayra`)) · `data/dialogues/night_anchor.json:17`
- 바꿈: 대화 [night_anchor/greet](../04_Dialogue_Database/night_anchor.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)

## night_anchor_tis

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [night_anchor/tis](../04_Dialogue_Database/night_anchor.md#node-tis) 「(티스 곁에 앉는다)」 (조건 [here: tis] 그리고 꺼짐(`night_anchor_tis`)) · `data/dialogues/night_anchor.json:12`
- 바꿈: 대화 [night_anchor/greet](../04_Dialogue_Database/night_anchor.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## night_anchor_torvan

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [night_anchor/torvan](../04_Dialogue_Database/night_anchor.md#node-torvan) 「(토르방 곁에 앉는다)」 (조건 [here: torvan] 그리고 꺼짐(`night_anchor_torvan`)) · `data/dialogues/night_anchor.json:11`
- 바꿈: 대화 [night_anchor/greet](../04_Dialogue_Database/night_anchor.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## night_border

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk

- 켬: 대화 [night_border/sleep](../04_Dialogue_Database/night_border.md#node-sleep) 「(자리에 눕는다)」 · `data/dialogues/night_border.json:19`
- 바꿈: 대화 [night_border](../04_Dialogue_Database/night_border.md) — 긴 휴식 장면 조건(꺼져 있어야 함)

## night_border_bruna

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [night_border/bruna](../04_Dialogue_Database/night_border.md#node-bruna) 「(브루나 곁에 앉는다)」 (조건 [here: bruna] 그리고 꺼짐(`night_border_bruna`)) · `data/dialogues/night_border.json:14`
- 바꿈: 대화 [night_border/greet](../04_Dialogue_Database/night_border.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)

## night_border_iren

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: dead, leave

- 켬: 대화 [night_border/iren](../04_Dialogue_Database/night_border.md#node-iren) 「(이렌 곁에 앉는다)」 (조건 [here: iren] 그리고 꺼짐(`night_border_iren`)) · `data/dialogues/night_border.json:16`
- 바꿈: 대화 [night_border/greet](../04_Dialogue_Database/night_border.md#node-greet) 선택지 6 — 선택지 조건(꺼져 있어야 함)

## night_border_isern

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [night_border/isern](../04_Dialogue_Database/night_border.md#node-isern) 「(이세른 곁에 앉는다)」 (조건 [here: isern] 그리고 꺼짐(`night_border_isern`)) · `data/dialogues/night_border.json:13`
- 바꿈: 대화 [night_border/greet](../04_Dialogue_Database/night_border.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## night_border_leonic

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [night_border/leonic](../04_Dialogue_Database/night_border.md#node-leonic) 「(레오닉 곁에 앉는다)」 (조건 [here: leonic] 그리고 꺼짐(`night_border_leonic`)) · `data/dialogues/night_border.json:15`
- 바꿈: 대화 [night_border/greet](../04_Dialogue_Database/night_border.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)

## night_border_orso

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [night_border/orso](../04_Dialogue_Database/night_border.md#node-orso) 「(오르소 곁에 앉는다)」 (조건 [here: orso] 그리고 꺼짐(`night_border_orso`)) · `data/dialogues/night_border.json:18`
- 바꿈: 대화 [night_border/greet](../04_Dialogue_Database/night_border.md#node-greet) 선택지 8 — 선택지 조건(꺼져 있어야 함)

## night_border_sayra

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, king, seat, talk, x_rite, x_walk

- 켬: 대화 [night_border/sayra](../04_Dialogue_Database/night_border.md#node-sayra) 「(사이라 곁에 앉는다)」 (조건 [here: sayra] 그리고 꺼짐(`night_border_sayra`)) · `data/dialogues/night_border.json:17`
- 바꿈: 대화 [night_border/greet](../04_Dialogue_Database/night_border.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)

## night_border_tis

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [night_border/tis](../04_Dialogue_Database/night_border.md#node-tis) 「(티스 곁에 앉는다)」 (조건 [here: tis] 그리고 꺼짐(`night_border_tis`)) · `data/dialogues/night_border.json:12`
- 바꿈: 대화 [night_border/greet](../04_Dialogue_Database/night_border.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## night_border_torvan

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, fight, king, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [night_border/torvan](../04_Dialogue_Database/night_border.md#node-torvan) 「(토르방 곁에 앉는다)」 (조건 [here: torvan] 그리고 꺼짐(`night_border_torvan`)) · `data/dialogues/night_border.json:11`
- 바꿈: 대화 [night_border/greet](../04_Dialogue_Database/night_border.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## night_bruna

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, seat, x_rite

- 켬: 대화 [camp_last_night/bruna_1](../04_Dialogue_Database/camp_last_night.md#node-bruna_1) 「내일은 우리 장례 치르지 말아요.」 (조건 [동행: bruna] 그리고 꺼짐(`night_bruna`)) · `data/dialogues/camp_last_night.json:29`
- 켬: 대화 [camp_last_night/bruna_2](../04_Dialogue_Database/camp_last_night.md#node-bruna_2) 「술은 뭐가 제일 좋아요?」 (조건 [동행: bruna] 그리고 꺼짐(`night_bruna`)) · `data/dialogues/camp_last_night.json:30`
- 켬: 대화 [camp_last_night/bruna_3](../04_Dialogue_Database/camp_last_night.md#node-bruna_3) 「기도는 했어요?」 (조건 [동행: bruna] 그리고 꺼짐(`night_bruna`)) · `data/dialogues/camp_last_night.json:31`
- 켬: 대화 [camp_last_night/bruna_love](../04_Dialogue_Database/camp_last_night.md#node-bruna_love) 「내일모레 아침은 뭐예요?」 (조건 [동행: bruna] 그리고 꺼짐(`night_bruna`) 그리고 [love: bruna]) · `data/dialogues/camp_last_night.json:47`
- 바꿈: 대화 [camp_last_night/greet](../04_Dialogue_Database/camp_last_night.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)

## night_iren

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: dead

- 켬: 대화 [camp_last_night/iren_1](../04_Dialogue_Database/camp_last_night.md#node-iren_1) 「끝이 와도 내가 손을 잡고 있을게요.」 (조건 [동행: iren] 그리고 꺼짐(`night_iren`)) · `data/dialogues/camp_last_night.json:35`
- 켬: 대화 [camp_last_night/iren_2](../04_Dialogue_Database/camp_last_night.md#node-iren_2) 「숨은 쉬고 있어요?」 (조건 [동행: iren] 그리고 꺼짐(`night_iren`)) · `data/dialogues/camp_last_night.json:36`
- 켬: 대화 [camp_last_night/iren_3](../04_Dialogue_Database/camp_last_night.md#node-iren_3) 「경계 밖에서 먹은 것 중에 뭐가 제일 맛있었어요?」 (조건 [동행: iren] 그리고 꺼짐(`night_iren`)) · `data/dialogues/camp_last_night.json:37`
- 켬: 대화 [camp_last_night/iren_love](../04_Dialogue_Database/camp_last_night.md#node-iren_love) 「(손목의 흰 천을 보여 준다)」 (조건 [동행: iren] 그리고 꺼짐(`night_iren`) 그리고 [love: iren]) · `data/dialogues/camp_last_night.json:49`
- 바꿈: 대화 [camp_last_night/greet](../04_Dialogue_Database/camp_last_night.md#node-greet) 선택지 6 — 선택지 조건(꺼져 있어야 함)

## night_isern

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: fight, king, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [camp_last_night/isern_1](../04_Dialogue_Database/camp_last_night.md#node-isern_1) 「쓰러지면 내가 깨울게요.」 (조건 [동행: isern] 그리고 꺼짐(`night_isern`)) · `data/dialogues/camp_last_night.json:26`
- 켬: 대화 [camp_last_night/isern_2](../04_Dialogue_Database/camp_last_night.md#node-isern_2) 「계산은 끝났어요?」 (조건 [동행: isern] 그리고 꺼짐(`night_isern`)) · `data/dialogues/camp_last_night.json:27`
- 켬: 대화 [camp_last_night/isern_3](../04_Dialogue_Database/camp_last_night.md#node-isern_3) 「편지는 썼어요?」 (조건 [동행: isern] 그리고 꺼짐(`night_isern`)) · `data/dialogues/camp_last_night.json:28`
- 켬: 대화 [camp_last_night/isern_love](../04_Dialogue_Database/camp_last_night.md#node-isern_love) 「오늘 편지는 썼어요?」 (조건 [동행: isern] 그리고 꺼짐(`night_isern`) 그리고 [love: isern]) · `data/dialogues/camp_last_night.json:46`
- 바꿈: 대화 [camp_last_night/greet](../04_Dialogue_Database/camp_last_night.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## night_leonic

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt

- 켬: 대화 [camp_last_night/leonic_1](../04_Dialogue_Database/camp_last_night.md#node-leonic_1) 「내일은 내가 옆에 설게요.」 (조건 [동행: leonic] 그리고 꺼짐(`night_leonic`)) · `data/dialogues/camp_last_night.json:32`
- 켬: 대화 [camp_last_night/leonic_2](../04_Dialogue_Database/camp_last_night.md#node-leonic_2) 「오늘은 모자 벗고 얘기해요.」 (조건 [동행: leonic] 그리고 꺼짐(`night_leonic`)) · `data/dialogues/camp_last_night.json:33`
- 켬: 대화 [camp_last_night/leonic_3](../04_Dialogue_Database/camp_last_night.md#node-leonic_3) 「칭찬 하나 할게요. 여기까지 잘 왔어요.」 (조건 [동행: leonic] 그리고 꺼짐(`night_leonic`)) · `data/dialogues/camp_last_night.json:34`
- 켬: 대화 [camp_last_night/leonic_love](../04_Dialogue_Database/camp_last_night.md#node-leonic_love) 「오늘도 함께 있겠습니다.」 (조건 [동행: leonic] 그리고 꺼짐(`night_leonic`) 그리고 [love: leonic]) · `data/dialogues/camp_last_night.json:48`
- 바꿈: 대화 [camp_last_night/greet](../04_Dialogue_Database/camp_last_night.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)

## night_orso

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [camp_last_night/orso_1](../04_Dialogue_Database/camp_last_night.md#node-orso_1) 「거래하자. 내가 치면 너도 치는 걸로.」 (조건 [동행: orso] 그리고 꺼짐(`night_orso`)) · `data/dialogues/camp_last_night.json:41`
- 켬: 대화 [camp_last_night/orso_2](../04_Dialogue_Database/camp_last_night.md#node-orso_2) 「내일 부를 노래는 있어?」 (조건 [동행: orso] 그리고 꺼짐(`night_orso`)) · `data/dialogues/camp_last_night.json:42`
- 켬: 대화 [camp_last_night/orso_3](../04_Dialogue_Database/camp_last_night.md#node-orso_3) 「그 줄, 왜 안 고쳐?」 (조건 [동행: orso] 그리고 꺼짐(`night_orso`)) · `data/dialogues/camp_last_night.json:43`
- 켬: 대화 [camp_last_night/orso_love](../04_Dialogue_Database/camp_last_night.md#node-orso_love) 「그 노래, 다 썼어요?」 (조건 [동행: orso] 그리고 꺼짐(`night_orso`) 그리고 [love: orso]) · `data/dialogues/camp_last_night.json:51`
- 바꿈: 대화 [camp_last_night/greet](../04_Dialogue_Database/camp_last_night.md#node-greet) 선택지 8 — 선택지 조건(꺼져 있어야 함)

## night_sayra

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: x_walk

- 켬: 대화 [camp_last_night/sayra_1](../04_Dialogue_Database/camp_last_night.md#node-sayra_1) 「활 말고, 손을 빌려줘.」 (조건 [동행: sayra] 그리고 꺼짐(`night_sayra`)) · `data/dialogues/camp_last_night.json:38`
- 켬: 대화 [camp_last_night/sayra_2](../04_Dialogue_Database/camp_last_night.md#node-sayra_2) 「보초는 내가 설게.」 (조건 [동행: sayra] 그리고 꺼짐(`night_sayra`)) · `data/dialogues/camp_last_night.json:39`
- 켬: 대화 [camp_last_night/sayra_3](../04_Dialogue_Database/camp_last_night.md#node-sayra_3) 「장갑은 왜 자꾸 고쳐 껴?」 (조건 [동행: sayra] 그리고 꺼짐(`night_sayra`)) · `data/dialogues/camp_last_night.json:40`
- 켬: 대화 [camp_last_night/sayra_love](../04_Dialogue_Database/camp_last_night.md#node-sayra_love) 「(왼쪽 장갑을 끼고 손을 내민다)」 (조건 [동행: sayra] 그리고 꺼짐(`night_sayra`) 그리고 [love: sayra]) · `data/dialogues/camp_last_night.json:50`
- 바꿈: 대화 [camp_last_night/greet](../04_Dialogue_Database/camp_last_night.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)

## night_tis

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, talk, x_erase

- 켬: 대화 [camp_last_night/tis_1](../04_Dialogue_Database/camp_last_night.md#node-tis_1) 「그 왕, 우리 둘이 속이자.」 (조건 [동행: tis] 그리고 꺼짐(`night_tis`)) · `data/dialogues/camp_last_night.json:23`
- 켬: 대화 [camp_last_night/tis_2](../04_Dialogue_Database/camp_last_night.md#node-tis_2) 「지금 누구 목소리가 제일 듣고 싶어?」 (조건 [동행: tis] 그리고 꺼짐(`night_tis`)) · `data/dialogues/camp_last_night.json:24`
- 켬: 대화 [camp_last_night/tis_3](../04_Dialogue_Database/camp_last_night.md#node-tis_3) 「내일은 거짓말 하지 마. 하나만 빼고.」 (조건 [동행: tis] 그리고 꺼짐(`night_tis`)) · `data/dialogues/camp_last_night.json:25`
- 켬: 대화 [camp_last_night/tis_love](../04_Dialogue_Database/camp_last_night.md#node-tis_love) 「(동전 두 개를 꺼내 보인다)」 (조건 [동행: tis] 그리고 꺼짐(`night_tis`) 그리고 [love: tis]) · `data/dialogues/camp_last_night.json:45`
- 바꿈: 대화 [camp_last_night/greet](../04_Dialogue_Database/camp_last_night.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## night_tithe

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk

- 켬: 대화 [night_tithe/sleep](../04_Dialogue_Database/night_tithe.md#node-sleep) 「(자리에 눕는다)」 · `data/dialogues/night_tithe.json:19`
- 바꿈: 대화 [night_tithe](../04_Dialogue_Database/night_tithe.md) — 긴 휴식 장면 조건(꺼져 있어야 함)

## night_tithe_bruna

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [night_tithe/bruna](../04_Dialogue_Database/night_tithe.md#node-bruna) 「(브루나 곁에 앉는다)」 (조건 [here: bruna] 그리고 꺼짐(`night_tithe_bruna`)) · `data/dialogues/night_tithe.json:14`
- 바꿈: 대화 [night_tithe/greet](../04_Dialogue_Database/night_tithe.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)

## night_tithe_iren

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: dead, leave

- 켬: 대화 [night_tithe/iren](../04_Dialogue_Database/night_tithe.md#node-iren) 「(이렌 곁에 앉는다)」 (조건 [here: iren] 그리고 꺼짐(`night_tithe_iren`)) · `data/dialogues/night_tithe.json:16`
- 바꿈: 대화 [night_tithe/greet](../04_Dialogue_Database/night_tithe.md#node-greet) 선택지 6 — 선택지 조건(꺼져 있어야 함)

## night_tithe_isern

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [night_tithe/isern](../04_Dialogue_Database/night_tithe.md#node-isern) 「(이세른 곁에 앉는다)」 (조건 [here: isern] 그리고 꺼짐(`night_tithe_isern`)) · `data/dialogues/night_tithe.json:13`
- 바꿈: 대화 [night_tithe/greet](../04_Dialogue_Database/night_tithe.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## night_tithe_leonic

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [night_tithe/leonic](../04_Dialogue_Database/night_tithe.md#node-leonic) 「(레오닉 곁에 앉는다)」 (조건 [here: leonic] 그리고 꺼짐(`night_tithe_leonic`)) · `data/dialogues/night_tithe.json:15`
- 바꿈: 대화 [night_tithe/greet](../04_Dialogue_Database/night_tithe.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)

## night_tithe_orso

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [night_tithe/orso](../04_Dialogue_Database/night_tithe.md#node-orso) 「(오르소 곁에 앉는다)」 (조건 [here: orso] 그리고 꺼짐(`night_tithe_orso`)) · `data/dialogues/night_tithe.json:18`
- 바꿈: 대화 [night_tithe/greet](../04_Dialogue_Database/night_tithe.md#node-greet) 선택지 8 — 선택지 조건(꺼져 있어야 함)

## night_tithe_sayra

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, king, seat, talk, x_rite, x_walk

- 켬: 대화 [night_tithe/sayra](../04_Dialogue_Database/night_tithe.md#node-sayra) 「(사이라 곁에 앉는다)」 (조건 [here: sayra] 그리고 꺼짐(`night_tithe_sayra`)) · `data/dialogues/night_tithe.json:17`
- 바꿈: 대화 [night_tithe/greet](../04_Dialogue_Database/night_tithe.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)

## night_tithe_tis

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [night_tithe/tis](../04_Dialogue_Database/night_tithe.md#node-tis) 「(티스 곁에 앉는다)」 (조건 [here: tis] 그리고 꺼짐(`night_tithe_tis`)) · `data/dialogues/night_tithe.json:12`
- 바꿈: 대화 [night_tithe/greet](../04_Dialogue_Database/night_tithe.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## night_tithe_torvan

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [night_tithe/torvan](../04_Dialogue_Database/night_tithe.md#node-torvan) 「(토르방 곁에 앉는다)」 (조건 [here: torvan] 그리고 꺼짐(`night_tithe_torvan`)) · `data/dialogues/night_tithe.json:11`
- 바꿈: 대화 [night_tithe/greet](../04_Dialogue_Database/night_tithe.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## night_torvan

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: fight, king, seat, talk, x_erase, x_rite

- 켬: 대화 [camp_last_night/torvan_1](../04_Dialogue_Database/camp_last_night.md#node-torvan_1) 「내일 문이 닫히면, 이번엔 같이 잡아요.」 (조건 [동행: torvan] 그리고 꺼짐(`night_torvan`)) · `data/dialogues/camp_last_night.json:20`
- 켬: 대화 [camp_last_night/torvan_2](../04_Dialogue_Database/camp_last_night.md#node-torvan_2) 「나무 말은 다 깎았어요?」 (조건 [동행: torvan] 그리고 꺼짐(`night_torvan`)) · `data/dialogues/camp_last_night.json:21`
- 켬: 대화 [camp_last_night/torvan_3](../04_Dialogue_Database/camp_last_night.md#node-torvan_3) 「무서워요?」 (조건 [동행: torvan] 그리고 꺼짐(`night_torvan`)) · `data/dialogues/camp_last_night.json:22`
- 켬: 대화 [camp_last_night/torvan_love](../04_Dialogue_Database/camp_last_night.md#node-torvan_love) 「(말없이 그의 손을 잡는다)」 (조건 [동행: torvan] 그리고 꺼짐(`night_torvan`) 그리고 [love: torvan]) · `data/dialogues/camp_last_night.json:44`
- 바꿈: 대화 [camp_last_night/greet](../04_Dialogue_Database/camp_last_night.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## nl_audit_hint

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side

- 켬: 대화 [nl_sissera/error](../04_Dialogue_Database/nl_sissera.md#node-error) 「틀린 곳을 찾으면 어떻게 하는데요?」 (조건 꺼짐(`nl_audit_hint`)) · `data/dialogues/nl_sissera.json:12`
- 바꿈: 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## nl_belic_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nl_belic/greet](../04_Dialogue_Database/nl_belic.md#node-greet) · `data/dialogues/nl_belic.json:10`
- 켬: 대화 [nl_belic/robbed](../04_Dialogue_Database/nl_belic.md#node-robbed) · `data/dialogues/nl_belic.json:23`
- 바꿈: 대화 [nl_belic](../04_Dialogue_Database/nl_belic.md) — 시작 노드 갈림(again)
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 시작
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 belic
- 바꿈: 에필로그 `byroads/nl_foreclosed` — 에필로그 장면

## nl_belic_plan

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nl_belic/then](../04_Dialogue_Database/nl_belic.md#node-then) 「해가 뜨면 그 이름들은 어떻게 되죠?」 · `data/dialogues/nl_belic.json:13`
- 바꾸는 것 없음

## nl_belic_scared

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nl_belic/void](../04_Dialogue_Database/nl_belic.md#node-void) 「이름의 책은 열다섯 해 전에 끝났어요. 이 약정은 전부 무효예요.」 (조건 `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_belic_scared`)) · `data/dialogues/nl_belic.json:16`
- 바꿈: 대화 [nl_belic/again](../04_Dialogue_Database/nl_belic.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건

## nl_bookmark

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side

- 켬: 대화 [nl_golem/after](../04_Dialogue_Database/nl_golem.md#node-after) · `data/dialogues/nl_golem.json:21`
- 바꿈: 대화 [nl_golem](../04_Dialogue_Database/nl_golem.md) — 시작 노드 갈림(after2)
- 바꿈: 에필로그 `byroads/nl_patron` — 에필로그 장면

## nl_bribed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nl_belic/bribe](../04_Dialogue_Database/nl_belic.md#node-bribe) 「(돈을 받는다)」 (조건 `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_belic_scared`)) · `data/dialogues/nl_belic.json:17`
- 바꿈: 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 bribed (완료)

## nl_card

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md) 살펴보기 대출 카드 `nl_cards` (살펴보기 성공) · `data/maps/name_library.json:173`
- 바꿈: 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 1 — 선택지 조건
- 바꿈: 대화 [nl_golem/book](../04_Dialogue_Database/nl_golem.md#node-book) 선택지 1 — 선택지 조건

## nl_clause

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md) 살펴보기 대부 약정서 `nl_contract` (살펴보기 성공) · `data/maps/name_library.json:175`
- 바꿈: 대화 [nl_belic/then](../04_Dialogue_Database/nl_belic.md#node-then) 선택지 2 — 선택지 조건
- 바꿈: 대화 [nl_belic/stop](../04_Dialogue_Database/nl_belic.md#node-stop) 선택지 1 — 선택지 조건
- 바꿈: 대화 [nl_belic/again](../04_Dialogue_Database/nl_belic.md#node-again) 선택지 2 — 선택지 조건
- 바꿈: 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [nl_sissera/audit](../04_Dialogue_Database/nl_sissera.md#node-audit) 선택지 2 — 선택지 조건
- 바꿈: 대화 [nl_sissera/error](../04_Dialogue_Database/nl_sissera.md#node-error) 선택지 1 — 선택지 조건
- 바꿈: 대화 [nl_sissera/bribe](../04_Dialogue_Database/nl_sissera.md#node-bribe) 선택지 1 — 선택지 조건
- 바꿈: 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 시작
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 clause

## nl_cornel_free

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nl_cornel/free](../04_Dialogue_Database/nl_cornel.md#node-free) 「두고 가도 돼요.」 · `data/dialogues/nl_cornel.json:19`
- 바꿈: 대화 [nl_cornel](../04_Dialogue_Database/nl_cornel.md) — 시작 노드 갈림(free2)
- 바꿈: 퀘스트 [빈 이름표](../05_Quest_Database/sq_two_blanks.md) — 퀘스트 단계 unnamed (완료)

## nl_cornel_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nl_cornel/greet](../04_Dialogue_Database/nl_cornel.md#node-greet) · `data/dialogues/nl_cornel.json:10`
- 켬: 대화 [nl_cornel/choose](../04_Dialogue_Database/nl_cornel.md#node-choose) · `data/dialogues/nl_cornel.json:16`
- 바꿈: 대화 [nl_cornel](../04_Dialogue_Database/nl_cornel.md) — 시작 노드 갈림(again)
- 바꿈: 퀘스트 [빈 이름표](../05_Quest_Database/sq_two_blanks.md) — 퀘스트 시작
- 바꿈: 퀘스트 [빈 이름표](../05_Quest_Database/sq_two_blanks.md) — 퀘스트 단계 met

## nl_cornel_named

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nl_cornel/take](../04_Dialogue_Database/nl_cornel.md#node-take) 「그 이름으로 할 일이 남았어요.」 · `data/dialogues/nl_cornel.json:18`
- 바꿈: 대화 [nl_cornel](../04_Dialogue_Database/nl_cornel.md) — 시작 노드 갈림(named2)
- 바꿈: 퀘스트 [빈 이름표](../05_Quest_Database/sq_two_blanks.md) — 퀘스트 단계 named (완료)
- 바꿈: 에필로그 `byroads/nl_verdict` — 에필로그 장면

## nl_cornel_told

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nl_cornel/what2](../04_Dialogue_Database/nl_cornel.md#node-what2) 「(손끝의 검댕을 본다)」 (조건 꺼짐(`nl_cornel_told`); 통찰(지혜) DC 14 성공) · `data/dialogues/nl_cornel.json:13`
- 바꿈: 대화 [nl_cornel/again](../04_Dialogue_Database/nl_cornel.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [빈 이름표](../05_Quest_Database/sq_two_blanks.md) — 퀘스트 단계 told

## nl_evicted

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side

- 켬: 대화 [nl_belic/flee](../04_Dialogue_Database/nl_belic.md#node-flee) 「감사관한테 뭐라고 할 거예요?」 · `data/dialogues/nl_belic.json:24`
- 켬: 대화 [nl_golem/evict](../04_Dialogue_Database/nl_golem.md#node-evict) 「규칙 셋째 줄이요.」 (조건 `nl_margin` 그리고 꺼짐(`nl_void`) 그리고 꺼짐(`dead_nl_belic`)) · `data/dialogues/nl_golem.json:17`
- 바꿈: 대화 [nl_golem](../04_Dialogue_Database/nl_golem.md) — 시작 노드 갈림(after)
- 바꿈: 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 gone
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_evicted (완료)
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_stolen (완료)(꺼져 있어야 함)
- 바꿈: 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

## nl_golem_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nl_golem/greet](../04_Dialogue_Database/nl_golem.md#node-greet) · `data/dialogues/nl_golem.json:10`
- 바꿈: 대화 [nl_golem](../04_Dialogue_Database/nl_golem.md) — 시작 노드 갈림(again)

## nl_hint_book

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nl_golem/upstairs](../04_Dialogue_Database/nl_golem.md#node-upstairs) 「위에 이름의 책이 있죠?」 · `data/dialogues/nl_golem.json:14`
- 바꾸는 것 없음

## nl_margin

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md) 살펴보기 『계약법 총론』 `nl_margin` (살펴보기 성공) · `data/maps/name_library.json:174`
- 바꿈: 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 2 — 선택지 조건
- 바꿈: 대화 [nl_golem/card](../04_Dialogue_Database/nl_golem.md#node-card) 선택지 1 — 선택지 조건
- 바꿈: 대화 [nl_golem/again](../04_Dialogue_Database/nl_golem.md#node-again) 선택지 2 — 선택지 조건
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 margin

## nl_marthe_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nl_marthe/greet](../04_Dialogue_Database/nl_marthe.md#node-greet) · `data/dialogues/nl_marthe.json:10`
- 켬: 대화 [nl_marthe/named](../04_Dialogue_Database/nl_marthe.md#node-named) · `data/dialogues/nl_marthe.json:16`
- 바꿈: 대화 [nl_marthe](../04_Dialogue_Database/nl_marthe.md) — 시작 노드 갈림(again)
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 시작
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 marthe

## nl_marthe_named

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nl_marthe/called](../04_Dialogue_Database/nl_marthe.md#node-called) 「마르테.」 · `data/dialogues/nl_marthe.json:17`
- 바꿈: 대화 [nl_marthe](../04_Dialogue_Database/nl_marthe.md) — 시작 노드 갈림(done)
- 바꿈: 에필로그 `byroads/nl_supper` — 에필로그 장면

## nl_names_free

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_jars` (장치 작동) · `data/maps/name_library.json:124`
- 바꿈: 대화 [nl_belic](../04_Dialogue_Database/nl_belic.md) — 시작 노드 갈림(robbed)
- 바꿈: 대화 [nl_cornel](../04_Dialogue_Database/nl_cornel.md) — 시작 노드 갈림(choose)
- 바꿈: 대화 [nl_marthe](../04_Dialogue_Database/nl_marthe.md) — 시작 노드 갈림(named)
- 바꿈: 대화 [nl_sissera](../04_Dialogue_Database/nl_sissera.md) — 시작 노드 갈림(closed)
- 바꿈: 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_sissera/audit](../04_Dialogue_Database/nl_sissera.md#node-audit) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_sissera/error](../04_Dialogue_Database/nl_sissera.md#node-error) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe_named`) — 인물·적 등장 조건
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_void (완료)
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_evicted (완료)
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_dead (완료)
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_stolen (완료)
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 bribed (완료)(꺼져 있어야 함)
- 바꿈: 에필로그 `byroads/nl_supper` — 에필로그 장면
- 바꿈: 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

## nl_promised

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nl_marthe/promise](../04_Dialogue_Database/nl_marthe.md#node-promise) 「이름을 찾아올게요.」 · `data/dialogues/nl_marthe.json:14`
- 바꾸는 것 없음

## nl_repaid

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nl_belic/repay](../04_Dialogue_Database/nl_belic.md#node-repay) 「빌린 돈을 갚을게요.」 (조건 `nl_signed` 그리고 꺼짐(`nl_repaid`); 금화 500 지불) · `data/dialogues/nl_belic.json:22`
- 바꿈: 대화 [nl_belic/again](../04_Dialogue_Database/nl_belic.md#node-again) 선택지 4 — 선택지 조건(꺼져 있어야 함)

## nl_rules

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md) 살펴보기 도서관 규칙 `nl_rules` (살펴보기 성공) · `data/maps/name_library.json:172`
- 바꾸는 것 없음

## nl_signed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nl_belic/sign](../04_Dialogue_Database/nl_belic.md#node-sign) 「(서명한다)」 (조건 꺼짐(`nl_signed`) 그리고 꺼짐(`nl_signed`)) · `data/dialogues/nl_belic.json:20`
- 바꿈: 대화 [nl_belic/loan](../04_Dialogue_Database/nl_belic.md#node-loan) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_belic/again](../04_Dialogue_Database/nl_belic.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_belic/again](../04_Dialogue_Database/nl_belic.md#node-again) 선택지 4 — 선택지 조건

## nl_sissera_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side

- 켬: 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) · `data/dialogues/nl_sissera.json:10`
- 바꿈: 대화 [nl_sissera](../04_Dialogue_Database/nl_sissera.md) — 시작 노드 갈림(again)

## nl_track_seen

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md) 살펴보기 열린 지하 계단 `library_stair_look` (살펴보기 성공) · `data/maps/calledan.json:1463`
- 바꾸는 것 없음

## nl_void

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nl_sissera/void2](../04_Dialogue_Database/nl_sissera.md#node-void2) 「벨리크는요?」 (조건 `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_names_free`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`)) · `data/dialogues/nl_sissera.json:15`
- 바꿈: 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_golem/card](../04_Dialogue_Database/nl_golem.md#node-card) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_golem/again](../04_Dialogue_Database/nl_golem.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_sissera](../04_Dialogue_Database/nl_sissera.md) — 시작 노드 갈림(done)
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 gone
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_void (완료)
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_stolen (완료)(꺼져 있어야 함)
- 바꿈: 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

# 퀘스트를 미루거나 건너뛸 때

시험 18개.

## SK-001 2막으로 넘어가면 닫히는 것과 새로 열리는 것

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-001 |
| 목적 | 2막으로 넘어가면 닫히는 것과 새로 열리는 것 |
| 시작 조건 | 앞의 곁가지 퀘스트를 하나도 하지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --flags=act2_started --debug=1` |
| 필요한 캐릭터·아이템 | 비교를 위해 넘어가기 전에 저장 |
| 행동 | 넘어가게 하는 일: 대화 `border_threshold/cross` 「넘는다. 남은 일은 여기 두고 간다.」<br>넘어간 뒤 아래 자리를 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 사라지거나 닫힌다: 대화 [border_threshold](../04_Dialogue_Database/border_threshold.md)<br>사라지거나 닫힌다: 대화 [camp_bruna_act1](../04_Dialogue_Database/camp_bruna_act1.md)<br>사라지거나 닫힌다: 대화 [camp_iren_act1](../04_Dialogue_Database/camp_iren_act1.md)<br>사라지거나 닫힌다: 대화 [camp_isern_act1](../04_Dialogue_Database/camp_isern_act1.md)<br>사라지거나 닫힌다: 대화 [camp_leonic_act1](../04_Dialogue_Database/camp_leonic_act1.md)<br>사라지거나 닫힌다: 대화 [camp_orso_act1](../04_Dialogue_Database/camp_orso_act1.md)<br>사라지거나 닫힌다: 대화 [camp_sayra_act1](../04_Dialogue_Database/camp_sayra_act1.md)<br>사라지거나 닫힌다: 대화 [camp_tis_act1](../04_Dialogue_Database/camp_tis_act1.md)<br>사라지거나 닫힌다: 대화 [camp_torvan_act1](../04_Dialogue_Database/camp_torvan_act1.md)<br>사라지거나 닫힌다: 대화 [night_well](../04_Dialogue_Database/night_well.md)<br>사라지거나 닫힌다: 대화 [vm_camp_night](../04_Dialogue_Database/vm_camp_night.md)<br>열린다: 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md)<br>열린다: 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md)<br>열린다: 대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md)<br>열린다: 대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md)<br>열린다: 대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md)<br>열린다: 대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md)<br>열린다: 대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md)<br>열린다: 대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md)<br>열린다: 대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md)<br>열린다: 대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md)<br>열린다: 대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md)<br>열린다: 대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md)<br>그 밖의 24곳 |
| 확인할 월드 상태 | `act2_started` 켜짐 |
| 후속 콘텐츠 | [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) |
| 실패 시 확인할 사항 | 각 자리의 `when`을 본다 |
| 원본 | `data/dialogues/border_threshold.json:89` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) |

## SK-002 3막으로 넘어가면 닫히는 것과 새로 열리는 것

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-002 |
| 목적 | 3막으로 넘어가면 닫히는 것과 새로 열리는 것 |
| 시작 조건 | 앞의 곁가지 퀘스트를 하나도 하지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=act3_started --debug=1` |
| 필요한 캐릭터·아이템 | 비교를 위해 넘어가기 전에 저장 |
| 행동 | 넘어가게 하는 일: 대화 `calledan_threshold/cross` 「넘는다. 저녁 들판에는 다시 못 온다.」<br>넘어간 뒤 아래 자리를 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 사라지거나 닫힌다: 대화 [calledan_threshold](../04_Dialogue_Database/calledan_threshold.md)<br>사라지거나 닫힌다: 대화 [camp_bruna_act2](../04_Dialogue_Database/camp_bruna_act2.md)<br>사라지거나 닫힌다: 대화 [camp_iren_act2](../04_Dialogue_Database/camp_iren_act2.md)<br>사라지거나 닫힌다: 대화 [camp_isern_act2](../04_Dialogue_Database/camp_isern_act2.md)<br>사라지거나 닫힌다: 대화 [camp_leonic_act2](../04_Dialogue_Database/camp_leonic_act2.md)<br>사라지거나 닫힌다: 대화 [camp_orso_act2](../04_Dialogue_Database/camp_orso_act2.md)<br>사라지거나 닫힌다: 대화 [camp_sayra_act2](../04_Dialogue_Database/camp_sayra_act2.md)<br>사라지거나 닫힌다: 대화 [night_anchor](../04_Dialogue_Database/night_anchor.md)<br>사라지거나 닫힌다: 대화 [night_border](../04_Dialogue_Database/night_border.md)<br>사라지거나 닫힌다: 대화 [night_tithe](../04_Dialogue_Database/night_tithe.md)<br>열린다: 대화 [camp_bruna_act3](../04_Dialogue_Database/camp_bruna_act3.md)<br>열린다: 대화 [camp_iren_act3](../04_Dialogue_Database/camp_iren_act3.md)<br>열린다: 대화 [camp_isern_act3](../04_Dialogue_Database/camp_isern_act3.md)<br>열린다: 대화 [camp_leonic_act3](../04_Dialogue_Database/camp_leonic_act3.md)<br>열린다: 대화 [camp_orso_act3](../04_Dialogue_Database/camp_orso_act3.md)<br>열린다: 대화 [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md)<br>열린다: 대화 [dream_garden_4](../04_Dialogue_Database/dream_garden_4.md)<br>열린다: 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md)<br>열린다: 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md)<br>열린다: 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md)<br>열린다: 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md)<br>열린다: 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md)<br>그 밖의 6곳 |
| 확인할 월드 상태 | `act3_started` 켜짐 |
| 후속 콘텐츠 | [`act3_started`](../10_World_State_and_Flags/flags_abc.md#act3_started) |
| 실패 시 확인할 사항 | 각 자리의 `when`을 본다 |
| 원본 | `data/dialogues/calledan_threshold.json:64` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [`act3_started`](../10_World_State_and_Flags/flags_abc.md#act3_started) |

## SK-003 종이 3번 울리면 닫히는 것과 새로 열리는 것

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-003 |
| 목적 | 종이 3번 울리면 닫히는 것과 새로 열리는 것 |
| 시작 조건 | 앞의 곁가지 퀘스트를 하나도 하지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --flags=bell_3 --debug=1` |
| 필요한 캐릭터·아이템 | 비교를 위해 넘어가기 전에 저장 |
| 행동 | 넘어가게 하는 일: 종 `bell_3`(종 3번째)<br>넘어간 뒤 아래 자리를 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 열린다: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)(`mio_mother`)<br>열린다: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오](../03_NPC_Database/mio.md)(`mio`)<br>열린다: [호박 평원](../02_World_and_Maps/amber_fields.md) 화면 `mood0`<br>열린다: [종골](../02_World_and_Maps/drowned_bells.md) 화면 `mood0`<br>열린다: [하루장터](../02_World_and_Maps/lent_market.md) 화면 `mood0`<br>열린다: 마을 사람 말 `gossip_amber_fields_6` |
| 확인할 월드 상태 | `bell_3` 켜짐 |
| 후속 콘텐츠 | [`bell_3`](../10_World_State_and_Flags/flags_abc.md#bell_3) |
| 실패 시 확인할 사항 | 각 자리의 `when`을 본다 |
| 원본 | `data/content/bells.json:69` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [`bell_3`](../10_World_State_and_Flags/flags_abc.md#bell_3) |

## SK-004 종이 4번 울리면 닫히는 것과 새로 열리는 것

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-004 |
| 목적 | 종이 4번 울리면 닫히는 것과 새로 열리는 것 |
| 시작 조건 | 앞의 곁가지 퀘스트를 하나도 하지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --flags=bell_4 --debug=1` |
| 필요한 캐릭터·아이템 | 비교를 위해 넘어가기 전에 저장 |
| 행동 | 넘어가게 하는 일: 종 `bell_4`(종 4번째)<br>넘어간 뒤 아래 자리를 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 열린다: 대화 [gw_pib_after/greet](../04_Dialogue_Database/gw_pib_after.md#node-greet) 선택지 2<br>열린다: [호박 평원](../02_World_and_Maps/amber_fields.md) 화면 `mood1`<br>열린다: [종골](../02_World_and_Maps/drowned_bells.md) 화면 `mood1`<br>열린다: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mood0`<br>열린다: [하루장터](../02_World_and_Maps/lent_market.md) 화면 `mood1` |
| 확인할 월드 상태 | `bell_4` 켜짐 |
| 후속 콘텐츠 | [`bell_4`](../10_World_State_and_Flags/flags_abc.md#bell_4) |
| 실패 시 확인할 사항 | 각 자리의 `when`을 본다 |
| 원본 | `data/content/bells.json:114` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [`bell_4`](../10_World_State_and_Flags/flags_abc.md#bell_4) |

## SK-005 종이 5번 울리면 닫히는 것과 새로 열리는 것

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-005 |
| 목적 | 종이 5번 울리면 닫히는 것과 새로 열리는 것 |
| 시작 조건 | 앞의 곁가지 퀘스트를 하나도 하지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --flags=bell_5 --debug=1` |
| 필요한 캐릭터·아이템 | 비교를 위해 넘어가기 전에 저장 |
| 행동 | 넘어가게 하는 일: 종 `bell_5`(종 5번째)<br>넘어간 뒤 아래 자리를 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 사라지거나 닫힌다: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [할다](../03_NPC_Database/halda.md)(`halda`)<br>열린다: 대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md)<br>열린다: 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 2<br>열린다: [호박 평원](../02_World_and_Maps/amber_fields.md) 살펴보기 경계가 서 있던 자리 `border_gone`<br>열린다: [호박 평원](../02_World_and_Maps/amber_fields.md) 맵 이동 → 바르탄, 먹힌 뒤<br>열린다: [호박 평원](../02_World_and_Maps/amber_fields.md) 화면 `mood2`<br>열린다: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`halda`)<br>열린다: [종골](../02_World_and_Maps/drowned_bells.md) 화면 `mood2`<br>열린다: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mood1`<br>열린다: [하루장터](../02_World_and_Maps/lent_market.md) 화면 `mood2`<br>열린다: 퀘스트 [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md)<br>열린다: 마을 사람 말 `gossip_seventh_gate_18` |
| 확인할 월드 상태 | `bell_5` 켜짐 |
| 후속 콘텐츠 | [`bell_5`](../10_World_State_and_Flags/flags_abc.md#bell_5) |
| 실패 시 확인할 사항 | 각 자리의 `when`을 본다 |
| 원본 | `data/content/bells.json:165` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [`bell_5`](../10_World_State_and_Flags/flags_abc.md#bell_5) |

## SK-006 종이 6번 울리면 닫히는 것과 새로 열리는 것

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-006 |
| 목적 | 종이 6번 울리면 닫히는 것과 새로 열리는 것 |
| 시작 조건 | 앞의 곁가지 퀘스트를 하나도 하지 않은 상태 |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --flags=bell_6 --debug=1` |
| 필요한 캐릭터·아이템 | 비교를 위해 넘어가기 전에 저장 |
| 행동 | 넘어가게 하는 일: 종 `bell_6`(종 6번째)<br>넘어간 뒤 아래 자리를 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 열린다: [왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood0` |
| 확인할 월드 상태 | `bell_6` 켜짐 |
| 후속 콘텐츠 | [`bell_6`](../10_World_State_and_Flags/flags_abc.md#bell_6) |
| 실패 시 확인할 사항 | 각 자리의 `when`을 본다 |
| 원본 | `data/content/bells.json:209` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [`bell_6`](../10_World_State_and_Flags/flags_abc.md#bell_6) |

## SK-007 저녁의 집 본원을(를) 아예 들르지 않는다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-007 |
| 목적 | 저녁의 집 본원을(를) 아예 들르지 않는다 |
| 시작 조건 | 이 맵에 가지 않고 본편을 끝까지 간다 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=act2_started,act3_started,knows_wick --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 칼레단부터 결말까지 간다. 최소 경로 [min](routes/min.md)이 같은 조건이다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 본편이 막히지 않는다<br>끝나지 않은 채 남는 퀘스트: [반해 낙인](../05_Quest_Database/mq_halfsun.md), [저녁의 집](../05_Quest_Database/mq_house_of_evening.md), [멈춘 숨](../05_Quest_Database/cq_iren.md), [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) |
| 확인할 월드 상태 | 다른 맵이 읽는 깃발 가운데 꺼진 채 남는 것: `serei_believes`, `house_truth_seen`, `serei_met_bruna`, `shelter_fading`, `house_kept_freed`, `evening_lamp_broken`, `house_protected`, `house_seized`, `serei_went_down`, `tl_prayer_said`, `serei_forgot_prayer`, `tl_breath_said`, `tl_monk_said`, `house_bread_count` 외 14개 |
| 후속 콘텐츠 | 에필로그에 이 지역 장면이 나오지 않는다 |
| 실패 시 확인할 사항 | 칼레단과 해시계탑의 조건을 본다 |
| 원본 | `data/maps/house_of_evening.json` |
| 미리 돌려 본 결과 | 최소 경로 시뮬레이션에서 확인 |
| 관련 문서 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## SK-008 옛 천문관을(를) 아예 들르지 않는다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-008 |
| 목적 | 옛 천문관을(를) 아예 들르지 않는다 |
| 시작 조건 | 이 맵에 가지 않고 본편을 끝까지 간다 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=act2_started,act3_started,knows_wick --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 칼레단부터 결말까지 간다. 최소 경로 [min](routes/min.md)이 같은 조건이다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 본편이 막히지 않는다<br>끝나지 않은 채 남는 퀘스트: [반해 낙인](../05_Quest_Database/mq_halfsun.md), [일곱 닻](../05_Quest_Database/mq_seven_anchors.md), [부치지 못한 편지](../05_Quest_Database/cq_isern.md) |
| 확인할 월드 상태 | 다른 맵이 읽는 깃발 가운데 꺼진 채 남는 것: `isern_memory_restored`, `isern_letter_burned`, `knows_seven_anchors`, `dead_osrel` |
| 후속 콘텐츠 | 에필로그에 이 지역 장면이 나오지 않는다 |
| 실패 시 확인할 사항 | 칼레단과 해시계탑의 조건을 본다 |
| 원본 | `data/maps/old_observatory.json` |
| 미리 돌려 본 결과 | 최소 경로 시뮬레이션에서 확인 |
| 관련 문서 | [옛 천문관](../02_World_and_Maps/old_observatory.md) |

## SK-009 일곱째 관문을(를) 아예 들르지 않는다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-009 |
| 목적 | 일곱째 관문을(를) 아예 들르지 않는다 |
| 시작 조건 | 이 맵에 가지 않고 본편을 끝까지 간다 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=act2_started,act3_started,knows_wick --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 칼레단부터 결말까지 간다. 최소 경로 [min](routes/min.md)이 같은 조건이다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 본편이 막히지 않는다<br>끝나지 않은 채 남는 퀘스트: [반해 낙인](../05_Quest_Database/mq_halfsun.md), [일곱 닻](../05_Quest_Database/mq_seven_anchors.md), [새벽 조각](../05_Quest_Database/sq_dawn_shard.md), [일곱째 관문](../05_Quest_Database/cq_torvan.md), [놓은 손](../05_Quest_Database/cq_sayra.md) |
| 확인할 월드 상태 | 다른 맵이 읽는 깃발 가운데 꺼진 채 남는 것: `sayra_let_go_revealed`, `sayra_confessed_torvan`, `sayra_forgiven`, `sayra_confessed_player`, `sayra_kept_rine_secret`, `seventh_anchor_cut`, `seventh_anchor_kept`, `torvan_daughter_woken`, `rine_knows_father`, `torvan_daughter_left` |
| 후속 콘텐츠 | 에필로그에 이 지역 장면이 나오지 않는다 |
| 실패 시 확인할 사항 | 칼레단과 해시계탑의 조건을 본다 |
| 원본 | `data/maps/seventh_gate.json` |
| 미리 돌려 본 결과 | 최소 경로 시뮬레이션에서 확인 |
| 관련 문서 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |

## SK-010 올루네 사원을(를) 아예 들르지 않는다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-010 |
| 목적 | 올루네 사원을(를) 아예 들르지 않는다 |
| 시작 조건 | 이 맵에 가지 않고 본편을 끝까지 간다 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=act2_started,act3_started,knows_wick --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 칼레단부터 결말까지 간다. 최소 경로 [min](routes/min.md)이 같은 조건이다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 본편이 막히지 않는다<br>끝나지 않은 채 남는 퀘스트: [반해 낙인](../05_Quest_Database/mq_halfsun.md), [저녁의 집](../05_Quest_Database/mq_house_of_evening.md), [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md), [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md) |
| 확인할 월드 상태 | 다른 맵이 읽는 깃발 가운데 꺼진 채 남는 것: `os_priests_rest`, `knows_vesperon_goal`, `bruna_goddess_released`, `bruna_mantle_taken`, `bruna_voice_embraced`, `olune_released`, `olune_given_to_king`, `tl_seed_said`, `tl_told`, `dead_serei` |
| 후속 콘텐츠 | 에필로그에 이 지역 장면이 나오지 않는다 |
| 실패 시 확인할 사항 | 칼레단과 해시계탑의 조건을 본다 |
| 원본 | `data/maps/olune_sanctum.json` |
| 미리 돌려 본 결과 | 최소 경로 시뮬레이션에서 확인 |
| 관련 문서 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |

## SK-011 호박 정원을(를) 아예 들르지 않는다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-011 |
| 목적 | 호박 정원을(를) 아예 들르지 않는다 |
| 시작 조건 | 이 맵에 가지 않고 본편을 끝까지 간다 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=act2_started,act3_started,knows_wick --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 칼레단부터 결말까지 간다. 최소 경로 [min](routes/min.md)이 같은 조건이다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 본편이 막히지 않는다<br>끝나지 않은 채 남는 퀘스트: [반해 낙인](../05_Quest_Database/mq_halfsun.md), [정원의 노인](../05_Quest_Database/mq_dream_garden.md) |
| 확인할 월드 상태 | 다른 맵이 읽는 깃발 가운데 꺼진 채 남는 것: `vesperon_sincere`, `vesperon_met`, `knows_vesperon_goal`, `vesperon_heard_out`, `bargain_for_torvan`, `bargain_for_isern`, `bargain_for_iren`, `vesperon_defied` |
| 후속 콘텐츠 | 에필로그에 이 지역 장면이 나오지 않는다 |
| 실패 시 확인할 사항 | 칼레단과 해시계탑의 조건을 본다 |
| 원본 | `data/maps/amber_garden.json` |
| 미리 돌려 본 결과 | 최소 경로 시뮬레이션에서 확인 |
| 관련 문서 | [호박 정원](../02_World_and_Maps/amber_garden.md) |

## SK-012 종골을(를) 아예 들르지 않는다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-012 |
| 목적 | 종골을(를) 아예 들르지 않는다 |
| 시작 조건 | 이 맵에 가지 않고 본편을 끝까지 간다 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=act2_started,act3_started,knows_wick --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 칼레단부터 결말까지 간다. 최소 경로 [min](routes/min.md)이 같은 조건이다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 본편이 막히지 않는다<br>끝나지 않은 채 남는 퀘스트: [조용한 종](../05_Quest_Database/sq_quiet_bells.md), [물 밑의 종](../05_Quest_Database/sq_bell_below.md), [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md), [건져 올린 몫](../05_Quest_Database/sq_salvage.md) |
| 확인할 월드 상태 | 다른 맵이 읽는 깃발 가운데 꺼진 채 남는 것: `db_bell_heard`, `db_hagen_rests`, `db_hagen_done`, `tl_last_note_said`, `tl_hold_said`, `db_handle`, `db_salvage_deal`, `db_lasko_met`, `db_lasko_cleared`, `db_salvage_bought`, `db_salvage_cowed`, `db_oda_done`, `db_oda_confessed`, `db_oda_exposed` 외 22개 |
| 후속 콘텐츠 | 에필로그에 이 지역 장면이 나오지 않는다 |
| 실패 시 확인할 사항 | 칼레단과 해시계탑의 조건을 본다 |
| 원본 | `data/maps/drowned_bells.json` |
| 미리 돌려 본 결과 | 최소 경로 시뮬레이션에서 확인 |
| 관련 문서 | [종골](../02_World_and_Maps/drowned_bells.md) |

## SK-013 회색귀 옛 굴을(를) 아예 들르지 않는다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-013 |
| 목적 | 회색귀 옛 굴을(를) 아예 들르지 않는다 |
| 시작 조건 | 이 맵에 가지 않고 본편을 끝까지 간다 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=act2_started,act3_started,knows_wick --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 칼레단부터 결말까지 간다. 최소 경로 [min](routes/min.md)이 같은 조건이다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 본편이 막히지 않는다<br>끝나지 않은 채 남는 퀘스트: [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md), [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md), [어미버섯](../05_Quest_Database/sq_mother_cap.md) |
| 확인할 월드 상태 | 다른 맵이 읽는 깃발 가운데 꺼진 채 남는 것: `gw_know_kids`, `gw_brother_told`, `greyear_tunnel_map`, `gw_kids_moved`, `gw_grushak_home`, `gw_mother_asleep`, `gw_mother_spared`, `tl_taste_said`, `gw_dreams_running_out`, `gw_pups_named`, `dead_grushak`, `gw_mother_burned`, `gw_roots_cut` |
| 후속 콘텐츠 | 에필로그에 이 지역 장면이 나오지 않는다 |
| 실패 시 확인할 사항 | 칼레단과 해시계탑의 조건을 본다 |
| 원본 | `data/maps/greyear_warren.json` |
| 미리 돌려 본 결과 | 최소 경로 시뮬레이션에서 확인 |
| 관련 문서 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |

## SK-014 하루장터을(를) 아예 들르지 않는다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-014 |
| 목적 | 하루장터을(를) 아예 들르지 않는다 |
| 시작 조건 | 이 맵에 가지 않고 본편을 끝까지 간다 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=act2_started,act3_started,knows_wick --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 칼레단부터 결말까지 간다. 최소 경로 [min](routes/min.md)이 같은 조건이다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 본편이 막히지 않는다<br>끝나지 않은 채 남는 퀘스트: [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md), [받지 못한 품삯](../05_Quest_Database/sq_wages.md), [고양이 회의](../05_Quest_Database/sq_cat_council.md), [물 밑의 종](../05_Quest_Database/sq_bell_below.md), [빌린 하루](../05_Quest_Database/sq_borrowed_day.md), [시간 금고](../05_Quest_Database/sq_vault.md), [모래의 출처](../05_Quest_Database/sq_sand_source.md), [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) |
| 확인할 월드 상태 | 다른 맵이 읽는 깃발 가운데 꺼진 채 남는 것: `fenel_trail_1`, `fenel_seeks_self`, `lm_pit_one`, `lm_pit_two`, `lm_pit_three`, `lm_pit_champion`, `lm_dariya_free`, `lm_bern_told`, `lm_bern_witness`, `lm_gloves_given`, `lm_dariya_met`, `lm_day_repaid`, `lm_orven_fed`, `lm_salome_left` 외 64개 |
| 후속 콘텐츠 | 에필로그에 이 지역 장면이 나오지 않는다 |
| 실패 시 확인할 사항 | 칼레단과 해시계탑의 조건을 본다 |
| 원본 | `data/maps/lent_market.json` |
| 미리 돌려 본 결과 | 최소 경로 시뮬레이션에서 확인 |
| 관련 문서 | [하루장터](../02_World_and_Maps/lent_market.md) |

## SK-015 빛 없는 옥을(를) 아예 들르지 않는다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-015 |
| 목적 | 빛 없는 옥을(를) 아예 들르지 않는다 |
| 시작 조건 | 이 맵에 가지 않고 본편을 끝까지 간다 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=act2_started,act3_started,knows_wick --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 칼레단부터 결말까지 간다. 최소 경로 [min](routes/min.md)이 같은 조건이다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 본편이 막히지 않는다<br>끝나지 않은 채 남는 퀘스트: [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md), [왕을 재판한 사람](../05_Quest_Database/sq_judge.md), [마지막 형](../05_Quest_Database/sq_last_sentence.md) |
| 확인할 월드 상태 | 다른 맵이 읽는 깃발 가운데 꺼진 채 남는 것: `dead_gaol_eight_q0`, `dead_gaol_eight_q1`, `dead_gaol_eight_q2`, `dead_gaol_eight_done`, `fenel_shared`, `fenel_vault_done`, `fenel_beaten`, `lg_dealt`, `lg_bask_turned`, `lg_sold`, `tl_relief_said`, `lg_met_dorna`, `lg_met_havel`, `lg_pavel_ink` 외 33개 |
| 후속 콘텐츠 | 에필로그에 이 지역 장면이 나오지 않는다 |
| 실패 시 확인할 사항 | 칼레단과 해시계탑의 조건을 본다 |
| 원본 | `data/maps/lightless_gaol.json` |
| 미리 돌려 본 결과 | 최소 경로 시뮬레이션에서 확인 |
| 관련 문서 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## SK-016 한낮 수도원을(를) 아예 들르지 않는다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-016 |
| 목적 | 한낮 수도원을(를) 아예 들르지 않는다 |
| 시작 조건 | 이 맵에 가지 않고 본편을 끝까지 간다 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=act2_started,act3_started,knows_wick --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 칼레단부터 결말까지 간다. 최소 경로 [min](routes/min.md)이 같은 조건이다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 본편이 막히지 않는다<br>끝나지 않은 채 남는 퀘스트: [사라진 순례자](../05_Quest_Database/sq_pilgrims.md), [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md), [두 원장](../05_Quest_Database/sq_two_abbots.md) |
| 확인할 월드 상태 | 다른 맵이 읽는 깃발 가운데 꺼진 채 남는 것: `nh_edwin_free`, `nh_brand_truth`, `nh_mirrors_dark`, `nh_mirror_broken`, `nh_gate_open`, `nh_egg_known`, `nh_gert_paid`, `nh_gert_met`, `nh_harun_down`, `nh_harun_yielded`, `nh_harun_kept`, `nh_mirrors_bright`, `nh_yol_burned`, `tl_own_light_said` 외 23개 |
| 후속 콘텐츠 | 에필로그에 이 지역 장면이 나오지 않는다 |
| 실패 시 확인할 사항 | 칼레단과 해시계탑의 조건을 본다 |
| 원본 | `data/maps/noonhold.json` |
| 미리 돌려 본 결과 | 최소 경로 시뮬레이션에서 확인 |
| 관련 문서 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## SK-017 별배 무덤을(를) 아예 들르지 않는다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-017 |
| 목적 | 별배 무덤을(를) 아예 들르지 않는다 |
| 시작 조건 | 이 맵에 가지 않고 본편을 끝까지 간다 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=act2_started,act3_started,knows_wick --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 칼레단부터 결말까지 간다. 최소 경로 [min](routes/min.md)이 같은 조건이다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 본편이 막히지 않는다<br>끝나지 않은 채 남는 퀘스트: [별 줍는 사람](../05_Quest_Database/sq_star_picker.md), [스무 해째 추락](../05_Quest_Database/sq_long_fall.md), [마지막 항해사](../05_Quest_Database/sq_navigator.md) |
| 확인할 월드 상태 | 다른 맵이 읽는 깃발 가운데 꺼진 채 남는 것: `st_asked`, `st_done`, `st_kept`, `sw_watchword`, `sw_line_lit`, `sw_ain_ashore`, `tl_chart_said`, `sw_note_given`, `sw_aboard`, `sw_shard_sold`, `sw_madi_offer`, `sw_warden_stood`, `sw_heard_ship`, `sw_yug_thanked` 외 6개 |
| 후속 콘텐츠 | 에필로그에 이 지역 장면이 나오지 않는다 |
| 실패 시 확인할 사항 | 칼레단과 해시계탑의 조건을 본다 |
| 원본 | `data/maps/starwreck.json` |
| 미리 돌려 본 결과 | 최소 경로 시뮬레이션에서 확인 |
| 관련 문서 | [별배 무덤](../02_World_and_Maps/starwreck.md) |

## SK-018 바르탄, 먹힌 뒤을(를) 아예 들르지 않는다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | SK-018 |
| 목적 | 바르탄, 먹힌 뒤을(를) 아예 들르지 않는다 |
| 시작 조건 | 이 맵에 가지 않고 본편을 끝까지 간다 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=act2_started,act3_started,knows_wick --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 칼레단부터 결말까지 간다. 최소 경로 [min](routes/min.md)이 같은 조건이다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 본편이 막히지 않는다<br>끝나지 않은 채 남는 퀘스트: [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) |
| 확인할 월드 상태 | 다른 맵이 읽는 깃발 가운데 꺼진 채 남는 것: `leonic_read_letter`, `vs_steward_knows`, `vs_lamp_carried`, `vartan_last_page`, `vartan_mother_letter` |
| 후속 콘텐츠 | 에필로그에 이 지역 장면이 나오지 않는다 |
| 실패 시 확인할 사항 | 칼레단과 해시계탑의 조건을 본다 |
| 원본 | `data/maps/vartan_swallowed.json` |
| 미리 돌려 본 결과 | 최소 경로 시뮬레이션에서 확인 |
| 관련 문서 | [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) |

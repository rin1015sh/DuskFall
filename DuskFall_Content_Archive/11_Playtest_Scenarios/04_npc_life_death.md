# 인물의 생존과 사망

시험 46개.

## LD-001 항해사 아인을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-001 |
| 목적 | 항해사 아인을(를) 죽인다 |
| 시작 조건 | 별배 무덤 · 켤 깃발: `sw_loop_broken` |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --flags=sw_loop_broken --goto=169,33 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 항해사 아인을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md): 나온다 |
| 확인할 월드 상태 | `dead_ain` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain_camp`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/starwreck.json:71` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [항해사 아인](../03_NPC_Database/ain.md), [`dead_ain`](../10_World_State_and_Flags/flags_def.md#dead_ain), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## LD-002 체질꾼 베른을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-002 |
| 목적 | 체질꾼 베른을(를) 죽인다 |
| 시작 조건 | 하루장터 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=67,59 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 체질꾼 베른을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [lm_rally_talk/start](../04_Dialogue_Database/lm_rally_talk.md#node-start) 선택지 1: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_bern_sifter` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/lent_market.json:81` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [체질꾼 베른](../03_NPC_Database/bern_sifter.md), [`dead_bern_sifter`](../10_World_State_and_Flags/flags_def.md#dead_bern_sifter), [하루장터](../02_World_and_Maps/lent_market.md) |

## LD-003 보르스 데일을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-003 |
| 목적 | 보르스 데일을(를) 죽인다 |
| 시작 조건 | 호박 평원 · 켤 깃발: `act1_refugees_saved`, `torvan_captain_spared` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=act1_refugees_saved,torvan_captain_spared --goto=40,120 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 보르스 데일을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md): 나온다 |
| 확인할 월드 상태 | `dead_bors` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_fields.json:576` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [보르스 데일](../03_NPC_Database/bors.md), [`dead_bors`](../10_World_State_and_Flags/flags_def.md#dead_bors), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## LD-004 다리야을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-004 |
| 목적 | 다리야을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lm_dariya_free`, `square_blocked` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=lm_dariya_free,square_blocked --goto=70,77 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 다리야을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`): 달라지거나 나오지 않는다<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`): 달라지거나 나오지 않는다<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square`: 달라지거나 나오지 않는다<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `square`: 달라지거나 나오지 않는다<br>퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md): 나온다 |
| 확인할 월드 상태 | `dead_dariya` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`), [하루장터](../02_World_and_Maps/lent_market.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:1481` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [다리야](../03_NPC_Database/dariya.md), [`dead_dariya`](../10_World_State_and_Flags/flags_def.md#dead_dariya), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-005 옛 원장 에드빈을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-005 |
| 목적 | 옛 원장 에드빈을(를) 죽인다 |
| 시작 조건 | 한낮 수도원 |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --goto=182,60 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 옛 원장 에드빈을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror`: 나온다 |
| 확인할 월드 상태 | `dead_edwin_sorel` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_court`), [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/noonhold.json:143` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md), [`dead_edwin_sorel`](../10_World_State_and_Flags/flags_def.md#dead_edwin_sorel), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## LD-006 수금 수사 페넬을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-006 |
| 목적 | 수금 수사 페넬을(를) 죽인다 |
| 시작 조건 | 호박 평원 · 켤 깃발: `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=act1_odric_blackmailed --goto=48,90 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 수금 수사 페넬을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [fenel_note](../04_Dialogue_Database/fenel_note.md): 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_fenel` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_fields.json:611` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [수금 수사 페넬](../03_NPC_Database/fenel.md), [`dead_fenel`](../10_World_State_and_Flags/flags_def.md#dead_fenel), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## LD-007 수금 수사 페넬을(를) 비살상으로 쓰러뜨린다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-007 |
| 목적 | 수금 수사 페넬을(를) 비살상으로 쓰러뜨린다 |
| 시작 조건 | 호박 평원 · 켤 깃발: `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=act1_odric_blackmailed --goto=48,90 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 수금 수사 페넬을(를) 공격해 쓰러뜨린다(마지막 일격은 비살상).<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [fenel_last/greet](../04_Dialogue_Database/fenel_last.md#node-greet) 선택지 1: 나온다<br>대화 [fenel_note](../04_Dialogue_Database/fenel_note.md): 나온다 |
| 확인할 월드 상태 | `spared_fenel` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_fields.json:611` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [수금 수사 페넬](../03_NPC_Database/fenel.md), [`spared_fenel`](../10_World_State_and_Flags/flags_stuv.md#spared_fenel), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## LD-008 회색귀 두목 그루샥을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-008 |
| 목적 | 회색귀 두목 그루샥을(를) 죽인다 |
| 시작 조건 | 잿개울 골짜기 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=78,120 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 회색귀 두목 그루샥을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md): 달라지거나 나오지 않는다<br>퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md): 나온다<br>퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md): 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_grushak` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`), [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:82` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md), [`dead_grushak`](../10_World_State_and_Flags/flags_def.md#dead_grushak), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## LD-009 할다을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-009 |
| 목적 | 할다을(를) 죽인다 |
| 시작 조건 | 호박 평원 · 켤 깃발: `act1_refugees_saved` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=act1_refugees_saved --goto=32,108 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 할다을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 2: 달라지거나 나오지 않는다<br>대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 3: 나온다 |
| 확인할 월드 상태 | `dead_halda` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`halda`), [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`inn_halda`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_fields.json:573` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [할다](../03_NPC_Database/halda.md), [`dead_halda`](../10_World_State_and_Flags/flags_def.md#dead_halda), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## LD-010 원장 하룬 벨을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-010 |
| 목적 | 원장 하룬 벨을(를) 죽인다 |
| 시작 조건 | 한낮 수도원 |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --goto=174,35 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 원장 하룬 벨을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_harun_vell` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/noonhold.json:259` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [원장 하룬 벨](../03_NPC_Database/harun_vell.md), [`dead_harun_vell`](../10_World_State_and_Flags/flags_def.md#dead_harun_vell), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## LD-011 헤스타 하른을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-011 |
| 목적 | 헤스타 하른을(를) 죽인다 |
| 시작 조건 | 한낮 수도원 |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --goto=45,66 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 헤스타 하른을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md): 나온다 |
| 확인할 월드 상태 | `dead_hesta_harn` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/noonhold.json:26` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [헤스타 하른](../03_NPC_Database/hesta_harn.md), [`dead_hesta_harn`](../10_World_State_and_Flags/flags_def.md#dead_hesta_harn), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## LD-012 첫째의 석상을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-012 |
| 목적 | 첫째의 석상을(를) 죽인다 |
| 시작 조건 | 호박 정원 · 켤 깃발: `garden_awake` |
| 빠른 시작 | `godot --path . -- --map=amber_garden --level=9 --create=0 --flags=garden_awake --goto=12,22 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 첫째의 석상을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_first`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_keeper_first` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_garden.json:229` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [첫째의 석상](../03_NPC_Database/keeper_first.md), [`dead_keeper_first`](../10_World_State_and_Flags/flags_def.md#dead_keeper_first), [호박 정원](../02_World_and_Maps/amber_garden.md) |

## LD-013 손자의 석상을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-013 |
| 목적 | 손자의 석상을(를) 죽인다 |
| 시작 조건 | 호박 정원 · 켤 깃발: `garden_awake` |
| 빠른 시작 | `godot --path . -- --map=amber_garden --level=9 --create=0 --flags=garden_awake --goto=28,22 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 손자의 석상을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_grandson`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_keeper_grandson` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_garden.json:307` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [손자의 석상](../03_NPC_Database/keeper_grandson.md), [`dead_keeper_grandson`](../10_World_State_and_Flags/flags_def.md#dead_keeper_grandson), [호박 정원](../02_World_and_Maps/amber_garden.md) |

## LD-014 왕비의 석상을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-014 |
| 목적 | 왕비의 석상을(를) 죽인다 |
| 시작 조건 | 호박 정원 · 켤 깃발: `garden_awake` |
| 빠른 시작 | `godot --path . -- --map=amber_garden --level=9 --create=0 --flags=garden_awake --goto=12,17 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 왕비의 석상을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_lisea`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_keeper_lisea` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_garden.json:203` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕비의 석상](../03_NPC_Database/keeper_lisea.md), [`dead_keeper_lisea`](../10_World_State_and_Flags/flags_def.md#dead_keeper_lisea), [호박 정원](../02_World_and_Maps/amber_garden.md) |

## LD-015 둘째의 석상을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-015 |
| 목적 | 둘째의 석상을(를) 죽인다 |
| 시작 조건 | 호박 정원 · 켤 깃발: `garden_awake` |
| 빠른 시작 | `godot --path . -- --map=amber_garden --level=9 --create=0 --flags=garden_awake --goto=12,27 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 둘째의 석상을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_second`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_keeper_second` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_garden.json:255` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [둘째의 석상](../03_NPC_Database/keeper_second.md), [`dead_keeper_second`](../10_World_State_and_Flags/flags_def.md#dead_keeper_second), [호박 정원](../02_World_and_Maps/amber_garden.md) |

## LD-016 스승의 석상을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-016 |
| 목적 | 스승의 석상을(를) 죽인다 |
| 시작 조건 | 호박 정원 · 켤 깃발: `garden_awake` |
| 빠른 시작 | `godot --path . -- --map=amber_garden --level=9 --create=0 --flags=garden_awake --goto=28,27 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 스승의 석상을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_teacher`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_keeper_teacher` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_garden.json:333` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [스승의 석상](../03_NPC_Database/keeper_teacher.md), [`dead_keeper_teacher`](../10_World_State_and_Flags/flags_def.md#dead_keeper_teacher), [호박 정원](../02_World_and_Maps/amber_garden.md) |

## LD-017 셋째의 석상을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-017 |
| 목적 | 셋째의 석상을(를) 죽인다 |
| 시작 조건 | 호박 정원 · 켤 깃발: `garden_awake` |
| 빠른 시작 | `godot --path . -- --map=amber_garden --level=9 --create=0 --flags=garden_awake --goto=28,17 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 셋째의 석상을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_third`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_keeper_third` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_garden.json:281` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [셋째의 석상](../03_NPC_Database/keeper_third.md), [`dead_keeper_third`](../10_World_State_and_Flags/flags_def.md#dead_keeper_third), [호박 정원](../02_World_and_Maps/amber_garden.md) |

## LD-018 점등인 카일렌 모르을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-018 |
| 목적 | 점등인 카일렌 모르을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --goto=133,64 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 점등인 카일렌 모르을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 코드 `brand`: 나온다 |
| 확인할 월드 상태 | `dead_lamplighter` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:1466` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md), [`dead_lamplighter`](../10_World_State_and_Flags/flags_def.md#dead_lamplighter), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-019 인양꾼 라스코 둔을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-019 |
| 목적 | 인양꾼 라스코 둔을(를) 죽인다 |
| 시작 조건 | 종골 |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --goto=44,71 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 인양꾼 라스코 둔을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lasko_dunn` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/drowned_bells.json:106` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md), [`dead_lasko_dunn`](../10_World_State_and_Flags/flags_def.md#dead_lasko_dunn), [종골](../02_World_and_Maps/drowned_bells.md) |

## LD-020 간수장 바스크을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-020 |
| 목적 | 간수장 바스크을(를) 죽인다 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --goto=170,6 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 간수장 바스크을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_bask` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:346` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [간수장 바스크](../03_NPC_Database/lg_bask.md), [`dead_lg_bask`](../10_World_State_and_Flags/flags_def.md#dead_lg_bask), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## LD-021 서기 도르나을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-021 |
| 목적 | 서기 도르나을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lg_home`, `lg_free_dorna` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=lg_home,lg_free_dorna --goto=87,80 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 서기 도르나을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_dorna` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna_wait`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:1490` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [서기 도르나](../03_NPC_Database/lg_dorna.md), [`dead_lg_dorna`](../10_World_State_and_Flags/flags_def.md#dead_lg_dorna), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-022 재망토 하벨을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-022 |
| 목적 | 재망토 하벨을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lg_home`, `lg_free_havel` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=lg_home,lg_free_havel --goto=67,79 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 재망토 하벨을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_havel` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel_wait`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:1487` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [재망토 하벨](../03_NPC_Database/lg_havel.md), [`dead_lg_havel`](../10_World_State_and_Flags/flags_def.md#dead_lg_havel), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-023 심부름꾼 미로을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-023 |
| 목적 | 심부름꾼 미로을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lg_home`, `lg_free_miro` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=lg_home,lg_free_miro --goto=62,78 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 심부름꾼 미로을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_miro` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro_wait`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:1489` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [심부름꾼 미로](../03_NPC_Database/lg_miro.md), [`dead_lg_miro`](../10_World_State_and_Flags/flags_def.md#dead_lg_miro), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-024 빵장수 파벨을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-024 |
| 목적 | 빵장수 파벨을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lg_home`, `lg_free_pavel`, `lg_pavel_turned` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=lg_home,lg_free_pavel,lg_pavel_turned --goto=90,78 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 빵장수 파벨을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_pavel` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel_wait`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:1492` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [빵장수 파벨](../03_NPC_Database/lg_pavel.md), [`dead_lg_pavel`](../10_World_State_and_Flags/flags_def.md#dead_lg_pavel), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-025 판사 로엔 하스트을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-025 |
| 목적 | 판사 로엔 하스트을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lg_home`, `lg_judge_free` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=lg_home,lg_judge_free --goto=76,81 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 판사 로엔 하스트을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_roen` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:1493` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [판사 로엔 하스트](../03_NPC_Database/lg_roen.md), [`dead_lg_roen`](../10_World_State_and_Flags/flags_def.md#dead_lg_roen), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-026 노래꾼 시에나을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-026 |
| 목적 | 노래꾼 시에나을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lg_home`, `lg_free_siena` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=lg_home,lg_free_siena --goto=72,81 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 노래꾼 시에나을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_siena` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena_wait`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:1488` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [노래꾼 시에나](../03_NPC_Database/lg_siena.md), [`dead_lg_siena`](../10_World_State_and_Flags/flags_def.md#dead_lg_siena), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-027 형리 타울을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-027 |
| 목적 | 형리 타울을(를) 죽인다 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --goto=197,22 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 형리 타울을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_taul` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:208` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [형리 타울](../03_NPC_Database/lg_taul.md), [`dead_lg_taul`](../10_World_State_and_Flags/flags_def.md#dead_lg_taul), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## LD-028 등지기 베라을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-028 |
| 목적 | 등지기 베라을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lg_home`, `lg_free_vera` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=lg_home,lg_free_vera --goto=84,81 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 등지기 베라을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_vera` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera_wait`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:1491` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [등지기 베라](../03_NPC_Database/lg_vera.md), [`dead_lg_vera`](../10_World_State_and_Flags/flags_def.md#dead_lg_vera), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-029 유리 줍는 마디을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-029 |
| 목적 | 유리 줍는 마디을(를) 죽인다 |
| 시작 조건 | 별배 무덤 |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --goto=29,38 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 유리 줍는 마디을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_madi` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/starwreck.json:48` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [유리 줍는 마디](../03_NPC_Database/madi.md), [`dead_madi`](../10_World_State_and_Flags/flags_def.md#dead_madi), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## LD-030 재망토 단장 마로크을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-030 |
| 목적 | 재망토 단장 마로크을(를) 죽인다 |
| 시작 조건 | 호박 평원 |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --goto=82,13 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 재망토 단장 마로크을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1: 달라지거나 나오지 않는다<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2: 달라지거나 나오지 않는다<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 3: 나온다<br>대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 1: 달라지거나 나오지 않는다<br>대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 2: 나온다<br>대화 [camp_sayra_act3/spread](../04_Dialogue_Database/camp_sayra_act3.md#node-spread) 선택지 1: 달라지거나 나오지 않는다<br>대화 [camp_sayra_act3/spread](../04_Dialogue_Database/camp_sayra_act3.md#node-spread) 선택지 2: 나온다<br>퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md): 나온다 |
| 확인할 월드 상태 | `dead_marok` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_fields.json:583` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [재망토 단장 마로크](../03_NPC_Database/marok.md), [`dead_marok`](../10_World_State_and_Flags/flags_def.md#dead_marok), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## LD-031 사냥꾼 게르트을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-031 |
| 목적 | 사냥꾼 게르트을(를) 죽인다 |
| 시작 조건 | 한낮 수도원 |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --goto=50,69 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 사냥꾼 게르트을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_nh_gert` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/noonhold.json:39` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [사냥꾼 게르트](../03_NPC_Database/nh_gert.md), [`dead_nh_gert`](../10_World_State_and_Flags/flags_def.md#dead_nh_gert), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## LD-032 처마지기 노나을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-032 |
| 목적 | 처마지기 노나을(를) 죽인다 |
| 시작 조건 | 한낮 수도원 |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --goto=33,68 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 처마지기 노나을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [nh_yuni/eaves](../04_Dialogue_Database/nh_yuni.md#node-eaves) 선택지 2: 나온다<br>대화 [nh_yuni/eaves2](../04_Dialogue_Database/nh_yuni.md#node-eaves2) 선택지 2: 나온다 |
| 확인할 월드 상태 | `dead_nh_nona` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/noonhold.json:65` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [처마지기 노나](../03_NPC_Database/nh_nona.md), [`dead_nh_nona`](../10_World_State_and_Flags/flags_def.md#dead_nh_nona), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## LD-033 치유사 유니을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-033 |
| 목적 | 치유사 유니을(를) 죽인다 |
| 시작 조건 | 호박 평원 · 켤 깃발: `nh_yuni_free` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=nh_yuni_free --goto=41,110 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 치유사 유니을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_nh_yuni` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_cell`), [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_eaves`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_fields.json:651` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [치유사 유니](../03_NPC_Database/nh_yuni.md), [`dead_nh_yuni`](../10_World_State_and_Flags/flags_def.md#dead_nh_yuni), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## LD-034 촌장 오다 벨름을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-034 |
| 목적 | 촌장 오다 벨름을(를) 죽인다 |
| 시작 조건 | 종골 |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --goto=31,19 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 촌장 오다 벨름을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md): 나온다 |
| 확인할 월드 상태 | `dead_oda_belm` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/drowned_bells.json:29` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [촌장 오다 벨름](../03_NPC_Database/oda_belm.md), [`dead_oda_belm`](../10_World_State_and_Flags/flags_def.md#dead_oda_belm), [종골](../02_World_and_Maps/drowned_bells.md) |

## LD-035 오드릭 바르탄을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-035 |
| 목적 | 오드릭 바르탄을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --goto=139,63 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 오드릭 바르탄을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_odric` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:1471` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [오드릭 바르탄](../03_NPC_Database/odric.md), [`dead_odric`](../10_World_State_and_Flags/flags_def.md#dead_odric), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-036 오렐 수사을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-036 |
| 목적 | 오렐 수사을(를) 죽인다 |
| 시작 조건 | 호박 평원 · 켤 깃발: `act1_refugees_given` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=act1_refugees_given --goto=20,46 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 오렐 수사을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5: 달라지거나 나오지 않는다<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md)(`inn_keeper_other`): 나온다 |
| 확인할 월드 상태 | `dead_orel` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`inn_orel`), [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_fields.json:580` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [오렐 수사](../03_NPC_Database/orel.md), [`dead_orel`](../10_World_State_and_Flags/flags_def.md#dead_orel), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## LD-037 부원장 오스렐을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-037 |
| 목적 | 부원장 오스렐을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --goto=76,75 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 부원장 오스렐을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 7: 달라지거나 나오지 않는다<br>대화 [osrel](../04_Dialogue_Database/osrel.md): 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_osrel` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [옛 천문관](../02_World_and_Maps/old_observatory.md)의 [부원장 오스렐](../03_NPC_Database/osrel.md)(`osrel`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:1445` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [부원장 오스렐](../03_NPC_Database/osrel.md), [`dead_osrel`](../10_World_State_and_Flags/flags_def.md#dead_osrel), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-038 잠든 채 걷는 핍을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-038 |
| 목적 | 잠든 채 걷는 핍을(를) 죽인다 |
| 시작 조건 | 회색귀 옛 굴 |
| 빠른 시작 | `godot --path . -- --map=greyear_warren --level=7 --create=0 --goto=262,14 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 잠든 채 걷는 핍을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_pib` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib_well`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/greyear_warren.json:53` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [잠든 채 걷는 핍](../03_NPC_Database/pib.md), [`dead_pib`](../10_World_State_and_Flags/flags_def.md#dead_pib), [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |

## LD-039 뱃사공 핌을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-039 |
| 목적 | 뱃사공 핌을(를) 죽인다 |
| 시작 조건 | 종골 |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --goto=24,25 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 뱃사공 핌을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_pim` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`), [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`), [하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_runner`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/drowned_bells.json:43` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [뱃사공 핌](../03_NPC_Database/pim.md), [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim), [종골](../02_World_and_Maps/drowned_bells.md) |

## LD-040 베 짜는 레나을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-040 |
| 목적 | 베 짜는 레나을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `db_oda_covered` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=db_oda_covered --goto=66,80 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 베 짜는 레나을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [db_pim/greet](../04_Dialogue_Database/db_pim.md#node-greet) 선택지 2: 나온다 |
| 확인할 월드 상태 | `dead_renna` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [종골](../02_World_and_Maps/drowned_bells.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:1497` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [베 짜는 레나](../03_NPC_Database/renna.md), [`dead_renna`](../10_World_State_and_Flags/flags_def.md#dead_renna), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-041 원장 세레이 담을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-041 |
| 목적 | 원장 세레이 담을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `house_protected` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=house_protected --goto=88,68 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 원장 세레이 담을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4: 달라지거나 나오지 않는다<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5: 나온다<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1: 나온다<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2: 달라지거나 나오지 않는다<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md): 나온다 |
| 확인할 월드 상태 | `dead_serei` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`block_serei`), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei`), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_below`), [올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:1442` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [원장 세레이 담](../03_NPC_Database/serei.md), [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-042 들보에 깔린 남자을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-042 |
| 목적 | 들보에 깔린 남자을(를) 죽인다 |
| 시작 조건 | 초소 지하 감방 |
| 빠른 시작 | `godot --path . -- --map=tithe_cells --level=1 --create=0 --goto=9,21 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 들보에 깔린 남자을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_tc_corin` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/tithe_cells.json:78` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [들보에 깔린 남자](../03_NPC_Database/tc_corin.md), [`dead_tc_corin`](../10_World_State_and_Flags/flags_def.md#dead_tc_corin), [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |

## LD-043 테반 루크을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-043 |
| 목적 | 테반 루크을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --goto=209,78 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 테반 루크을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md): 나온다<br>종 `bell_4`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_teven` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:810` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [테반 루크](../03_NPC_Database/teven.md), [`dead_teven`](../10_World_State_and_Flags/flags_def.md#dead_teven), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-044 욜 하른을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-044 |
| 목적 | 욜 하른을(를) 죽인다 |
| 시작 조건 | 한낮 수도원 · 켤 깃발: `nh_yol_free` |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --flags=nh_yol_free --goto=46,67 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 욜 하른을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_yol_harn` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_cell`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/noonhold.json:91` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [욜 하른](../03_NPC_Database/yol_harn.md), [`dead_yol_harn`](../10_World_State_and_Flags/flags_def.md#dead_yol_harn), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## LD-045 시계지기 유그을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-045 |
| 목적 | 시계지기 유그을(를) 죽인다 |
| 시작 조건 | 별배 무덤 |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --goto=35,39 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 시계지기 유그을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_yug` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/starwreck.json:24` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [시계지기 유그](../03_NPC_Database/yug.md), [`dead_yug`](../10_World_State_and_Flags/flags_def.md#dead_yug), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## LD-046 유스을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-046 |
| 목적 | 유스을(를) 죽인다 |
| 시작 조건 | 하루장터 · 켤 깃발: `lm_dariya_free` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=lm_dariya_free --goto=25,30 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 유스을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_yus` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/lent_market.json:44` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [유스](../03_NPC_Database/yus.md), [`dead_yus`](../10_World_State_and_Flags/flags_def.md#dead_yus), [하루장터](../02_World_and_Maps/lent_market.md) |

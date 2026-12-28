# 인물의 생존과 사망

시험 82개.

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
| 원본 | `data/maps/starwreck.json:83` |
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
| 원본 | `data/maps/lent_market.json:325` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [체질꾼 베른](../03_NPC_Database/bern_sifter.md), [`dead_bern_sifter`](../10_World_State_and_Flags/flags_def.md#dead_bern_sifter), [하루장터](../02_World_and_Maps/lent_market.md) |

## LD-003 보르스 데일을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-003 |
| 목적 | 보르스 데일을(를) 죽인다 |
| 시작 조건 | 호박 평원 · 켤 깃발: `act1_refugees_saved`, `torvan_captain_spared` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --flags=act1_refugees_saved,torvan_captain_spared --goto=40,120 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 보르스 데일을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md): 나온다 |
| 확인할 월드 상태 | `dead_bors` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_fields.json:874` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [보르스 데일](../03_NPC_Database/bors.md), [`dead_bors`](../10_World_State_and_Flags/flags_def.md#dead_bors), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## LD-004 카락 검은손을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-004 |
| 목적 | 카락 검은손을(를) 죽인다 |
| 시작 조건 | 숯굽는 숲 |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=4 --create=0 --goto=15,13 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 카락 검은손을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md): 나온다<br>대화 [cw_rud](../04_Dialogue_Database/cw_rud.md): 나온다<br>대화 [cw_tobi/greet](../04_Dialogue_Database/cw_tobi.md#node-greet) 선택지 3: 나온다<br>대화 [ff_mup/coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) 선택지 2: 나온다<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`): 나온다<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0`: 달라지거나 나오지 않는다<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1`: 달라지거나 나오지 않는다<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2`: 달라지거나 나오지 않는다<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3`: 달라지거나 나오지 않는다<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0`: 나온다<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1`: 나온다<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2`: 나온다<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md): 나온다<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md): 나온다<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md): 나온다<br>에필로그 `byroads/cw_cold`: 나온다 |
| 확인할 월드 상태 | `dead_cw_captain` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/charcoal_wood.json:123` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [카락 검은손](../03_NPC_Database/cw_captain.md), [`dead_cw_captain`](../10_World_State_and_Flags/flags_def.md#dead_cw_captain), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## LD-005 숯막 주인 마고을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-005 |
| 목적 | 숯막 주인 마고을(를) 죽인다 |
| 시작 조건 | 숯굽는 숲 |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=4 --create=0 --goto=30,30 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 숯막 주인 마고을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md): 나온다 |
| 확인할 월드 상태 | `dead_cw_mago` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/charcoal_wood.json:30` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [숯막 주인 마고](../03_NPC_Database/cw_mago.md), [`dead_cw_mago`](../10_World_State_and_Flags/flags_def.md#dead_cw_mago), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## LD-006 다리야을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-006 |
| 목적 | 다리야을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lm_dariya_free`, `square_blocked` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=lm_dariya_free,square_blocked --goto=70,77 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 다리야을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`): 달라지거나 나오지 않는다<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`): 달라지거나 나오지 않는다<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square`: 달라지거나 나오지 않는다<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `square`: 달라지거나 나오지 않는다<br>퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md): 나온다 |
| 확인할 월드 상태 | `dead_dariya` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`), [하루장터](../02_World_and_Maps/lent_market.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:434` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [다리야](../03_NPC_Database/dariya.md), [`dead_dariya`](../10_World_State_and_Flags/flags_def.md#dead_dariya), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-007 간장독 할머니을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-007 |
| 목적 | 간장독 할머니을(를) 죽인다 |
| 시작 조건 | 호박 평원 · 켤 깃발: `act1_refugees_saved`, `cr_done` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --flags=act1_refugees_saved,cr_done --goto=27,112 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 간장독 할머니을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md): 나온다 |
| 확인할 월드 상태 | `dead_denna` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [간장독 할머니](../03_NPC_Database/denna.md)(`denna`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_fields.json:818` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [간장독 할머니](../03_NPC_Database/denna.md), [`dead_denna`](../10_World_State_and_Flags/flags_def.md#dead_denna), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## LD-008 느린 일꾼을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-008 |
| 목적 | 느린 일꾼을(를) 죽인다 |
| 시작 조건 | 하루장터 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=33,38 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 느린 일꾼을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [받지 못한 품삯](../05_Quest_Database/sq_wages.md): 나온다 |
| 확인할 월드 상태 | `dead_duncan` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/lent_market.json:198` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [느린 일꾼](../03_NPC_Database/duncan.md), [`dead_duncan`](../10_World_State_and_Flags/flags_def.md#dead_duncan), [하루장터](../02_World_and_Maps/lent_market.md) |

## LD-009 옛 원장 에드빈을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-009 |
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
| 원본 | `data/maps/noonhold.json:44` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md), [`dead_edwin_sorel`](../10_World_State_and_Flags/flags_def.md#dead_edwin_sorel), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## LD-010 맨발의 농부을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-010 |
| 목적 | 맨발의 농부을(를) 죽인다 |
| 시작 조건 | 잿개울 골짜기 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=56,101 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 맨발의 농부을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [왼짝 장화](../05_Quest_Database/sq_left_boot.md): 나온다 |
| 확인할 월드 상태 | `dead_felik` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:586` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [맨발의 농부](../03_NPC_Database/felik.md), [`dead_felik`](../10_World_State_and_Flags/flags_def.md#dead_felik), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## LD-011 수금 수사 페넬을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-011 |
| 목적 | 수금 수사 페넬을(를) 죽인다 |
| 시작 조건 | 호박 평원 · 켤 깃발: `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --flags=act1_odric_blackmailed --goto=48,90 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 수금 수사 페넬을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [fenel_note](../04_Dialogue_Database/fenel_note.md): 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_fenel` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_fields.json:1193` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [수금 수사 페넬](../03_NPC_Database/fenel.md), [`dead_fenel`](../10_World_State_and_Flags/flags_def.md#dead_fenel), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## LD-012 수금 수사 페넬을(를) 비살상으로 쓰러뜨린다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-012 |
| 목적 | 수금 수사 페넬을(를) 비살상으로 쓰러뜨린다 |
| 시작 조건 | 호박 평원 · 켤 깃발: `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --flags=act1_odric_blackmailed --goto=48,90 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 수금 수사 페넬을(를) 공격해 쓰러뜨린다(마지막 일격은 비살상).<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [fenel_last/greet](../04_Dialogue_Database/fenel_last.md#node-greet) 선택지 1: 나온다<br>대화 [fenel_note](../04_Dialogue_Database/fenel_note.md): 나온다 |
| 확인할 월드 상태 | `spared_fenel` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_fields.json:1193` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [수금 수사 페넬](../03_NPC_Database/fenel.md), [`spared_fenel`](../10_World_State_and_Flags/flags_stuv.md#spared_fenel), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## LD-013 나루터의 엘케을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-013 |
| 목적 | 나루터의 엘케을(를) 죽인다 |
| 시작 조건 | 얼어붙은 여울 |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=8 --create=0 --goto=33,41 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 나루터의 엘케을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md): 나온다 |
| 확인할 월드 상태 | `dead_ff_elke` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/frozen_ford.json:37` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [나루터의 엘케](../03_NPC_Database/ff_elke.md), [`dead_ff_elke`](../10_World_State_and_Flags/flags_def.md#dead_ff_elke), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## LD-014 서리 거인 흐루나을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-014 |
| 목적 | 서리 거인 흐루나을(를) 죽인다 |
| 시작 조건 | 얼어붙은 여울 |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=8 --create=0 --goto=38,20 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 서리 거인 흐루나을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [ff_orm](../04_Dialogue_Database/ff_orm.md): 나온다<br>대화 [ff_orm](../04_Dialogue_Database/ff_orm.md): 나온다<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_low`: 나온다<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_mid`: 나온다<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_up`: 나온다<br>에필로그 `byroads/ff_ferry`: 달라지거나 나오지 않는다<br>에필로그 `byroads/ff_name`: 나온다 |
| 확인할 월드 상태 | `dead_ff_hruna` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/frozen_ford.json:85` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [서리 거인 흐루나](../03_NPC_Database/ff_hruna.md), [`dead_ff_hruna`](../10_World_State_and_Flags/flags_def.md#dead_ff_hruna), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## LD-015 뱃사공 요스트을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-015 |
| 목적 | 뱃사공 요스트을(를) 죽인다 |
| 시작 조건 | 얼어붙은 여울 · 켤 깃발: `ff_thaw` |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=8 --create=0 --flags=ff_thaw --goto=34,42 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 뱃사공 요스트을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_ff_jost` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/frozen_ford.json:62` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [뱃사공 요스트](../03_NPC_Database/ff_jost.md), [`dead_ff_jost`](../10_World_State_and_Flags/flags_def.md#dead_ff_jost), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## LD-016 보모 할멈 뭅을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-016 |
| 목적 | 보모 할멈 뭅을(를) 죽인다 |
| 시작 조건 | 얼어붙은 여울 |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=8 --create=0 --goto=17,46 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 보모 할멈 뭅을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_ff_mup` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/frozen_ford.json:166` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [보모 할멈 뭅](../03_NPC_Database/ff_mup.md), [`dead_ff_mup`](../10_World_State_and_Flags/flags_def.md#dead_ff_mup), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## LD-017 종지기 그렌을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-017 |
| 목적 | 종지기 그렌을(를) 죽인다 |
| 시작 조건 | 종골 |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --goto=36,19 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 종지기 그렌을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [조용한 종](../05_Quest_Database/sq_quiet_bells.md): 나온다 |
| 확인할 월드 상태 | `dead_gren` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/drowned_bells.json:30` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [종지기 그렌](../03_NPC_Database/gren.md), [`dead_gren`](../10_World_State_and_Flags/flags_def.md#dead_gren), [종골](../02_World_and_Maps/drowned_bells.md) |

## LD-018 회색귀 두목 그루샥을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-018 |
| 목적 | 회색귀 두목 그루샥을(를) 죽인다 |
| 시작 조건 | 잿개울 골짜기 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=78,120 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 회색귀 두목 그루샥을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md): 달라지거나 나오지 않는다<br>퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md): 나온다<br>퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md): 달라지거나 나오지 않는다<br>에필로그 `byroads/grushak_home`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_grushak` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`), [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:723` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md), [`dead_grushak`](../10_World_State_and_Flags/flags_def.md#dead_grushak), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## LD-019 보룬을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-019 |
| 목적 | 보룬을(를) 죽인다 |
| 시작 조건 | 거인의 돌계단 |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=9 --create=0 --goto=31,31 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 보룬을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [gs_vesna](../04_Dialogue_Database/gs_vesna.md): 나온다<br>대화 [gs_wida](../04_Dialogue_Database/gs_wida.md): 나온다<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md): 나온다<br>에필로그 `byroads/gs_sunrise`: 달라지거나 나오지 않는다<br>에필로그 `byroads/gs_empty_seat`: 달라지거나 나오지 않는다<br>에필로그 `byroads/gs_rested`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_gs_borun` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun_top`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/giant_stair.json:51` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [보룬](../03_NPC_Database/gs_borun.md), [`dead_gs_borun`](../10_World_State_and_Flags/flags_def.md#dead_gs_borun), [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## LD-020 하나 더을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-020 |
| 목적 | 하나 더을(를) 죽인다 |
| 시작 조건 | 거인의 돌계단 |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=9 --create=0 --goto=23,40 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 하나 더을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_gs_golem` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)(`one_more_top`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/giant_stair.json:98` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [하나 더](../03_NPC_Database/gs_golem.md), [`dead_gs_golem`](../10_World_State_and_Flags/flags_def.md#dead_gs_golem), [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## LD-021 세 입을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-021 |
| 목적 | 세 입을(를) 죽인다 |
| 시작 조건 | 거인의 돌계단 |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=9 --create=0 --goto=29,49 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 세 입을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 1: 나온다<br>퀘스트 [다수결](../05_Quest_Database/sq_three_mouths.md): 달라지거나 나오지 않는다<br>퀘스트 [다수결](../05_Quest_Database/sq_three_mouths.md): 나온다<br>에필로그 `byroads/gs_vote`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_gs_three` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/giant_stair.json:122` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [세 입](../03_NPC_Database/gs_three.md), [`dead_gs_three`](../10_World_State_and_Flags/flags_def.md#dead_gs_three), [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## LD-022 베스나을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-022 |
| 목적 | 베스나을(를) 죽인다 |
| 시작 조건 | 거인의 돌계단 |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=9 --create=0 --goto=31,12 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 베스나을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md): 나온다<br>대화 [gs_borun](../04_Dialogue_Database/gs_borun.md): 나온다<br>대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 1: 나온다<br>대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 2: 달라지거나 나오지 않는다<br>대화 [gs_wida](../04_Dialogue_Database/gs_wida.md): 나온다<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md): 달라지거나 나오지 않는다<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md): 나온다<br>에필로그 `byroads/gs_sunrise`: 달라지거나 나오지 않는다<br>에필로그 `byroads/gs_empty_seat`: 나온다 |
| 확인할 월드 상태 | `dead_gs_vesna` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/giant_stair.json:75` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [베스나](../03_NPC_Database/gs_vesna.md), [`dead_gs_vesna`](../10_World_State_and_Flags/flags_def.md#dead_gs_vesna), [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## LD-023 측량사 위다을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-023 |
| 목적 | 측량사 위다을(를) 죽인다 |
| 시작 조건 | 거인의 돌계단 |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=9 --create=0 --goto=33,71 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 측량사 위다을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_gs_wida` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/giant_stair.json:28` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [측량사 위다](../03_NPC_Database/gs_wida.md), [`dead_gs_wida`](../10_World_State_and_Flags/flags_def.md#dead_gs_wida), [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## LD-024 할다을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-024 |
| 목적 | 할다을(를) 죽인다 |
| 시작 조건 | 호박 평원 · 켤 깃발: `act1_refugees_saved` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --flags=act1_refugees_saved --goto=32,108 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 할다을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 2: 달라지거나 나오지 않는다<br>대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 3: 나온다 |
| 확인할 월드 상태 | `dead_halda` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`halda`), [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`inn_halda`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_fields.json:838` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [할다](../03_NPC_Database/halda.md), [`dead_halda`](../10_World_State_and_Flags/flags_def.md#dead_halda), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## LD-025 원장 하룬 벨을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-025 |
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
| 원본 | `data/maps/noonhold.json:55` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [원장 하룬 벨](../03_NPC_Database/harun_vell.md), [`dead_harun_vell`](../10_World_State_and_Flags/flags_def.md#dead_harun_vell), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## LD-026 헤스타 하른을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-026 |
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
| 원본 | `data/maps/noonhold.json:35` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [헤스타 하른](../03_NPC_Database/hesta_harn.md), [`dead_hesta_harn`](../10_World_State_and_Flags/flags_def.md#dead_hesta_harn), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## LD-027 우편지기 도린을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-027 |
| 목적 | 우편지기 도린을(를) 죽인다 |
| 시작 조건 | 고갯길 |
| 빠른 시작 | `godot --path . -- --map=high_pass --level=8 --create=0 --goto=52,17 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 우편지기 도린을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [늦은 편지](../05_Quest_Database/sq_late_mail.md): 나온다 |
| 확인할 월드 상태 | `dead_hp_dorrin` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/high_pass.json:31` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [우편지기 도린](../03_NPC_Database/hp_dorrin.md), [`dead_hp_dorrin`](../10_World_State_and_Flags/flags_def.md#dead_hp_dorrin), [고갯길](../02_World_and_Maps/high_pass.md) |

## LD-028 흰 이빨 이스킬을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-028 |
| 목적 | 흰 이빨 이스킬을(를) 죽인다 |
| 시작 조건 | 얼어붙은 여울 |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=8 --create=0 --goto=9,7 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 흰 이빨 이스킬을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md): 나온다<br>대화 [ff_mog](../04_Dialogue_Database/ff_mog.md): 나온다<br>퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md): 달라지거나 나오지 않는다<br>퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md): 나온다<br>에필로그 `byroads/ff_wings`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_iskil` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/frozen_ford.json:108` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [흰 이빨 이스킬](../03_NPC_Database/iskil.md), [`dead_iskil`](../10_World_State_and_Flags/flags_def.md#dead_iskil), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## LD-029 첫째의 석상을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-029 |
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

## LD-030 손자의 석상을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-030 |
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

## LD-031 왕비의 석상을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-031 |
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

## LD-032 둘째의 석상을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-032 |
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

## LD-033 스승의 석상을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-033 |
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

## LD-034 셋째의 석상을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-034 |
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

## LD-035 점등인 카일렌 모르을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-035 |
| 목적 | 점등인 카일렌 모르을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --goto=133,64 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 점등인 카일렌 모르을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 코드 `brand`: 나온다 |
| 확인할 월드 상태 | `dead_lamplighter` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:305` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md), [`dead_lamplighter`](../10_World_State_and_Flags/flags_def.md#dead_lamplighter), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-036 인양꾼 라스코 둔을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-036 |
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
| 원본 | `data/maps/drowned_bells.json:139` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md), [`dead_lasko_dunn`](../10_World_State_and_Flags/flags_def.md#dead_lasko_dunn), [종골](../02_World_and_Maps/drowned_bells.md) |

## LD-037 간수장 바스크을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-037 |
| 목적 | 간수장 바스크을(를) 죽인다 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=9 --create=0 --goto=170,6 --debug=1` |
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

## LD-038 서기 도르나을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-038 |
| 목적 | 서기 도르나을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lg_home`, `lg_free_dorna` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=lg_home,lg_free_dorna --goto=87,80 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 서기 도르나을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_dorna` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna_wait`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:523` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [서기 도르나](../03_NPC_Database/lg_dorna.md), [`dead_lg_dorna`](../10_World_State_and_Flags/flags_def.md#dead_lg_dorna), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-039 재망토 하벨을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-039 |
| 목적 | 재망토 하벨을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lg_home`, `lg_free_havel` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=lg_home,lg_free_havel --goto=67,79 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 재망토 하벨을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_havel` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel_wait`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:484` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [재망토 하벨](../03_NPC_Database/lg_havel.md), [`dead_lg_havel`](../10_World_State_and_Flags/flags_def.md#dead_lg_havel), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-040 심부름꾼 미로을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-040 |
| 목적 | 심부름꾼 미로을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lg_home`, `lg_free_miro` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=lg_home,lg_free_miro --goto=62,78 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 심부름꾼 미로을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_miro` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro_wait`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:510` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [심부름꾼 미로](../03_NPC_Database/lg_miro.md), [`dead_lg_miro`](../10_World_State_and_Flags/flags_def.md#dead_lg_miro), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-041 빵장수 파벨을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-041 |
| 목적 | 빵장수 파벨을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lg_home`, `lg_free_pavel`, `lg_pavel_turned` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=lg_home,lg_free_pavel,lg_pavel_turned --goto=90,78 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 빵장수 파벨을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_pavel` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel_wait`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:549` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [빵장수 파벨](../03_NPC_Database/lg_pavel.md), [`dead_lg_pavel`](../10_World_State_and_Flags/flags_def.md#dead_lg_pavel), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-042 판사 로엔 하스트을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-042 |
| 목적 | 판사 로엔 하스트을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lg_home`, `lg_judge_free` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=lg_home,lg_judge_free --goto=76,81 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 판사 로엔 하스트을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_roen` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:562` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [판사 로엔 하스트](../03_NPC_Database/lg_roen.md), [`dead_lg_roen`](../10_World_State_and_Flags/flags_def.md#dead_lg_roen), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-043 노래꾼 시에나을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-043 |
| 목적 | 노래꾼 시에나을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lg_home`, `lg_free_siena` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=lg_home,lg_free_siena --goto=72,81 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 노래꾼 시에나을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_siena` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena_wait`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:497` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [노래꾼 시에나](../03_NPC_Database/lg_siena.md), [`dead_lg_siena`](../10_World_State_and_Flags/flags_def.md#dead_lg_siena), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-044 형리 타울을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-044 |
| 목적 | 형리 타울을(를) 죽인다 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=9 --create=0 --goto=197,22 --debug=1` |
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

## LD-045 등지기 베라을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-045 |
| 목적 | 등지기 베라을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `lg_home`, `lg_free_vera` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=lg_home,lg_free_vera --goto=84,81 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 등지기 베라을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_lg_vera` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera`), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera_wait`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:536` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [등지기 베라](../03_NPC_Database/lg_vera.md), [`dead_lg_vera`](../10_World_State_and_Flags/flags_def.md#dead_lg_vera), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-046 재의 왕자을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-046 |
| 목적 | 재의 왕자을(를) 죽인다 |
| 시작 조건 | 기억의 투기장 · 켤 깃발: `ma_call_balor` |
| 빠른 시작 | `godot --path . -- --map=memory_arena --level=12 --create=0 --flags=ma_call_balor --goto=25,16 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 재의 왕자을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 8: 나온다<br>대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 8: 나온다<br>대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 8: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`): 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_balor`: 나온다<br>퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md): 나온다 |
| 확인할 월드 상태 | `dead_ma_balor` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/memory_arena.json:28` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [재의 왕자](../03_NPC_Database/ma_balor.md), [`dead_ma_balor`](../10_World_State_and_Flags/flags_def.md#dead_ma_balor), [기억의 투기장](../02_World_and_Maps/memory_arena.md) |

## LD-047 늪의 어머니을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-047 |
| 목적 | 늪의 어머니을(를) 죽인다 |
| 시작 조건 | 기억의 투기장 · 켤 깃발: `ma_call_black` |
| 빠른 시작 | `godot --path . -- --map=memory_arena --level=12 --create=0 --flags=ma_call_black --goto=25,15 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 늪의 어머니을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 4: 나온다<br>대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 4: 나온다<br>대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 4: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`): 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_black`: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_0`: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_1`: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_2`: 나온다<br>퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md): 나온다 |
| 확인할 월드 상태 | `dead_ma_black` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/memory_arena.json:24` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [늪의 어머니](../03_NPC_Database/ma_black.md), [`dead_ma_black`](../10_World_State_and_Flags/flags_def.md#dead_ma_black), [기억의 투기장](../02_World_and_Maps/memory_arena.md) |

## LD-048 모래 위의 천둥을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-048 |
| 목적 | 모래 위의 천둥을(를) 죽인다 |
| 시작 조건 | 기억의 투기장 · 켤 깃발: `ma_call_blue` |
| 빠른 시작 | `godot --path . -- --map=memory_arena --level=12 --create=0 --flags=ma_call_blue --goto=25,15 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 모래 위의 천둥을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 6: 나온다<br>대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 6: 나온다<br>대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 6: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`): 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_blue`: 나온다<br>퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md): 나온다 |
| 확인할 월드 상태 | `dead_ma_blue` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/memory_arena.json:26` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [모래 위의 천둥](../03_NPC_Database/ma_blue.md), [`dead_ma_blue`](../10_World_State_and_Flags/flags_def.md#dead_ma_blue), [기억의 투기장](../02_World_and_Maps/memory_arena.md) |

## LD-049 기록관 에벤을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-049 |
| 목적 | 기록관 에벤을(를) 죽인다 |
| 시작 조건 | 기억의 투기장 |
| 빠른 시작 | `godot --path . -- --map=memory_arena --level=12 --create=0 --goto=27,33 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 기록관 에벤을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md): 나온다 |
| 확인할 월드 상태 | `dead_ma_eben` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/memory_arena.json:30` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [기록관 에벤](../03_NPC_Database/ma_eben.md), [`dead_ma_eben`](../10_World_State_and_Flags/flags_def.md#dead_ma_eben), [기억의 투기장](../02_World_and_Maps/memory_arena.md) |

## LD-050 형 카드룬을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-050 |
| 목적 | 형 카드룬을(를) 죽인다 |
| 시작 조건 | 기억의 투기장 · 켤 깃발: `ma_call_fire` |
| 빠른 시작 | `godot --path . -- --map=memory_arena --level=12 --create=0 --flags=ma_call_fire --goto=21,16 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 형 카드룬을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`): 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_fire_a`: 나온다 |
| 확인할 월드 상태 | `dead_ma_fire_a` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/memory_arena.json:21` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [형 카드룬](../03_NPC_Database/ma_fire_a.md), [`dead_ma_fire_a`](../10_World_State_and_Flags/flags_def.md#dead_ma_fire_a), [기억의 투기장](../02_World_and_Maps/memory_arena.md) |

## LD-051 아우 카드렉을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-051 |
| 목적 | 아우 카드렉을(를) 죽인다 |
| 시작 조건 | 기억의 투기장 · 켤 깃발: `ma_call_fire` |
| 빠른 시작 | `godot --path . -- --map=memory_arena --level=12 --create=0 --flags=ma_call_fire --goto=29,16 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 아우 카드렉을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`): 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_fire_b`: 나온다 |
| 확인할 월드 상태 | `dead_ma_fire_b` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/memory_arena.json:22` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [아우 카드렉](../03_NPC_Database/ma_fire_b.md), [`dead_ma_fire_b`](../10_World_State_and_Flags/flags_def.md#dead_ma_fire_b), [기억의 투기장](../02_World_and_Maps/memory_arena.md) |

## LD-052 거짓말하는 숲을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-052 |
| 목적 | 거짓말하는 숲을(를) 죽인다 |
| 시작 조건 | 기억의 투기장 · 켤 깃발: `ma_call_green` |
| 빠른 시작 | `godot --path . -- --map=memory_arena --level=12 --create=0 --flags=ma_call_green --goto=25,15 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 거짓말하는 숲을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 5: 나온다<br>대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 5: 나온다<br>대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 5: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`): 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_green`: 나온다<br>퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md): 나온다 |
| 확인할 월드 상태 | `dead_ma_green` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/memory_arena.json:25` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [거짓말하는 숲](../03_NPC_Database/ma_green.md), [`dead_ma_green`](../10_World_State_and_Flags/flags_def.md#dead_ma_green), [기억의 투기장](../02_World_and_Maps/memory_arena.md) |

## LD-053 계약을 쓴 자을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-053 |
| 목적 | 계약을 쓴 자을(를) 죽인다 |
| 시작 조건 | 기억의 투기장 · 켤 깃발: `ma_call_pit` |
| 빠른 시작 | `godot --path . -- --map=memory_arena --level=12 --create=0 --flags=ma_call_pit --goto=25,16 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 계약을 쓴 자을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 9: 나온다<br>대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 9: 나온다<br>대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 9: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`): 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_pit`: 나온다<br>퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md): 나온다 |
| 확인할 월드 상태 | `dead_ma_pit` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/memory_arena.json:29` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [계약을 쓴 자](../03_NPC_Database/ma_pit.md), [`dead_ma_pit`](../10_World_State_and_Flags/flags_def.md#dead_ma_pit), [기억의 투기장](../02_World_and_Maps/memory_arena.md) |

## LD-054 성을 먹은 불을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-054 |
| 목적 | 성을 먹은 불을(를) 죽인다 |
| 시작 조건 | 기억의 투기장 · 켤 깃발: `ma_call_red` |
| 빠른 시작 | `godot --path . -- --map=memory_arena --level=12 --create=0 --flags=ma_call_red --goto=25,15 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 성을 먹은 불을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 7: 나온다<br>대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 7: 나온다<br>대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 7: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`): 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_red`: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_0`: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_1`: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_2`: 나온다<br>퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md): 나온다 |
| 확인할 월드 상태 | `dead_ma_red` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/memory_arena.json:27` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [성을 먹은 불](../03_NPC_Database/ma_red.md), [`dead_ma_red`](../10_World_State_and_Flags/flags_def.md#dead_ma_red), [기억의 투기장](../02_World_and_Maps/memory_arena.md) |

## LD-055 긴 겨울을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-055 |
| 목적 | 긴 겨울을(를) 죽인다 |
| 시작 조건 | 기억의 투기장 · 켤 깃발: `ma_call_white` |
| 빠른 시작 | `godot --path . -- --map=memory_arena --level=12 --create=0 --flags=ma_call_white --goto=25,15 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 긴 겨울을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 3: 나온다<br>대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 3: 나온다<br>대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 3: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`): 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_white`: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_0`: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_1`: 나온다<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_2`: 나온다<br>퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md): 나온다 |
| 확인할 월드 상태 | `dead_ma_white` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/memory_arena.json:23` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [긴 겨울](../03_NPC_Database/ma_white.md), [`dead_ma_white`](../10_World_State_and_Flags/flags_def.md#dead_ma_white), [기억의 투기장](../02_World_and_Maps/memory_arena.md) |

## LD-056 유리 줍는 마디을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-056 |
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
| 원본 | `data/maps/starwreck.json:60` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [유리 줍는 마디](../03_NPC_Database/madi.md), [`dead_madi`](../10_World_State_and_Flags/flags_def.md#dead_madi), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## LD-057 재망토 단장 마로크을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-057 |
| 목적 | 재망토 단장 마로크을(를) 죽인다 |
| 시작 조건 | 호박 평원 |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --goto=82,13 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 재망토 단장 마로크을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1: 달라지거나 나오지 않는다<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2: 달라지거나 나오지 않는다<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 3: 나온다<br>대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 2: 달라지거나 나오지 않는다<br>대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 3: 나온다<br>대화 [camp_sayra_act3/spread](../04_Dialogue_Database/camp_sayra_act3.md#node-spread) 선택지 1: 달라지거나 나오지 않는다<br>대화 [camp_sayra_act3/spread](../04_Dialogue_Database/camp_sayra_act3.md#node-spread) 선택지 2: 나온다<br>퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md): 나온다 |
| 확인할 월드 상태 | `dead_marok` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_fields.json:948` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [재망토 단장 마로크](../03_NPC_Database/marok.md), [`dead_marok`](../10_World_State_and_Flags/flags_def.md#dead_marok), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## LD-058 그릇 장수 밀라을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-058 |
| 목적 | 그릇 장수 밀라을(를) 죽인다 |
| 시작 조건 | 하루장터 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=42,44 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 그릇 장수 밀라을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [고양이 회의](../05_Quest_Database/sq_cat_council.md): 나온다 |
| 확인할 월드 상태 | `dead_mila` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/lent_market.json:33` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [그릇 장수 밀라](../03_NPC_Database/mila.md), [`dead_mila`](../10_World_State_and_Flags/flags_def.md#dead_mila), [하루장터](../02_World_and_Maps/lent_market.md) |

## LD-059 사냥꾼 게르트을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-059 |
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
| 원본 | `data/maps/noonhold.json:36` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [사냥꾼 게르트](../03_NPC_Database/nh_gert.md), [`dead_nh_gert`](../10_World_State_and_Flags/flags_def.md#dead_nh_gert), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## LD-060 처마지기 노나을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-060 |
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
| 원본 | `data/maps/noonhold.json:38` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [처마지기 노나](../03_NPC_Database/nh_nona.md), [`dead_nh_nona`](../10_World_State_and_Flags/flags_def.md#dead_nh_nona), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## LD-061 치유사 유니을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-061 |
| 목적 | 치유사 유니을(를) 죽인다 |
| 시작 조건 | 호박 평원 · 켤 깃발: `nh_yuni_free` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --flags=nh_yuni_free --goto=41,110 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 치유사 유니을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_nh_yuni` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_cell`), [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_eaves`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_fields.json:1438` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [치유사 유니](../03_NPC_Database/nh_yuni.md), [`dead_nh_yuni`](../10_World_State_and_Flags/flags_def.md#dead_nh_yuni), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## LD-062 채권관 벨리크을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-062 |
| 목적 | 채권관 벨리크을(를) 죽인다 |
| 시작 조건 | 이름의 서고 |
| 빠른 시작 | `godot --path . -- --map=name_library --level=10 --create=0 --goto=23,6 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 채권관 벨리크을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 2: 달라지거나 나오지 않는다<br>대화 [nl_golem/card](../04_Dialogue_Database/nl_golem.md#node-card) 선택지 1: 달라지거나 나오지 않는다<br>대화 [nl_golem/again](../04_Dialogue_Database/nl_golem.md#node-again) 선택지 2: 달라지거나 나오지 않는다<br>대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1: 달라지거나 나오지 않는다<br>대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2: 달라지거나 나오지 않는다<br>[이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar`: 나온다<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md): 나온다<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md): 나온다<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md): 달라지거나 나오지 않는다<br>에필로그 `byroads/nl_foreclosed`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_nl_belic` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/name_library.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [채권관 벨리크](../03_NPC_Database/nl_belic.md), [`dead_nl_belic`](../10_World_State_and_Flags/flags_def.md#dead_nl_belic), [이름의 서고](../02_World_and_Maps/name_library.md) |

## LD-063 이름 없는 남자을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-063 |
| 목적 | 이름 없는 남자을(를) 죽인다 |
| 시작 조건 | 이름의 서고 |
| 빠른 시작 | `godot --path . -- --map=name_library --level=10 --create=0 --goto=8,26 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 이름 없는 남자을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [빈 이름표](../05_Quest_Database/sq_two_blanks.md): 나온다<br>에필로그 `byroads/nl_verdict`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_nl_cornel` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/name_library.json:21` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [이름 없는 남자](../03_NPC_Database/nl_cornel.md), [`dead_nl_cornel`](../10_World_State_and_Flags/flags_def.md#dead_nl_cornel), [이름의 서고](../02_World_and_Maps/name_library.md) |

## LD-064 사서을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-064 |
| 목적 | 사서을(를) 죽인다 |
| 시작 조건 | 이름의 서고 |
| 빠른 시작 | `godot --path . -- --map=name_library --level=10 --create=0 --goto=23,27 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 사서을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 에필로그 `byroads/nl_patron`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_nl_golem` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/name_library.json:16` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [사서](../03_NPC_Database/nl_golem.md), [`dead_nl_golem`](../10_World_State_and_Flags/flags_def.md#dead_nl_golem), [이름의 서고](../02_World_and_Maps/name_library.md) |

## LD-065 이름 없는 여자을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-065 |
| 목적 | 이름 없는 여자을(를) 죽인다 |
| 시작 조건 | 이름의 서고 |
| 빠른 시작 | `godot --path . -- --map=name_library --level=10 --create=0 --goto=5,22 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 이름 없는 여자을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 에필로그 `byroads/nl_supper`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_nl_marthe` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe_named`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/name_library.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [이름 없는 여자](../03_NPC_Database/nl_marthe.md), [`dead_nl_marthe`](../10_World_State_and_Flags/flags_def.md#dead_nl_marthe), [이름의 서고](../02_World_and_Maps/name_library.md) |

## LD-066 감사관 시세라을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-066 |
| 목적 | 감사관 시세라을(를) 죽인다 |
| 시작 조건 | 이름의 서고 |
| 빠른 시작 | `godot --path . -- --map=name_library --level=10 --create=0 --goto=41,8 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 감사관 시세라을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_nl_sissera` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/name_library.json:18` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감사관 시세라](../03_NPC_Database/nl_sissera.md), [`dead_nl_sissera`](../10_World_State_and_Flags/flags_def.md#dead_nl_sissera), [이름의 서고](../02_World_and_Maps/name_library.md) |

## LD-067 촌장 오다 벨름을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-067 |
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
| 원본 | `data/maps/drowned_bells.json:49` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [촌장 오다 벨름](../03_NPC_Database/oda_belm.md), [`dead_oda_belm`](../10_World_State_and_Flags/flags_def.md#dead_oda_belm), [종골](../02_World_and_Maps/drowned_bells.md) |

## LD-068 오드릭 바르탄을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-068 |
| 목적 | 오드릭 바르탄을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --goto=139,63 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 오드릭 바르탄을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md): 나온다 |
| 확인할 월드 상태 | `dead_odric` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:321` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [오드릭 바르탄](../03_NPC_Database/odric.md), [`dead_odric`](../10_World_State_and_Flags/flags_def.md#dead_odric), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-069 오렐 수사을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-069 |
| 목적 | 오렐 수사을(를) 죽인다 |
| 시작 조건 | 호박 평원 · 켤 깃발: `act1_refugees_given` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --flags=act1_refugees_given --goto=20,46 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 오렐 수사을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5: 달라지거나 나오지 않는다<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md)(`inn_keeper_other`): 나온다 |
| 확인할 월드 상태 | `dead_orel` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`inn_orel`), [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/amber_fields.json:917` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [오렐 수사](../03_NPC_Database/orel.md), [`dead_orel`](../10_World_State_and_Flags/flags_def.md#dead_orel), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## LD-070 별 줍는 노인을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-070 |
| 목적 | 별 줍는 노인을(를) 죽인다 |
| 시작 조건 | 별배 무덤 |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --goto=28,40 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 별 줍는 노인을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [별 줍는 사람](../05_Quest_Database/sq_star_picker.md): 나온다 |
| 확인할 월드 상태 | `dead_osk` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/starwreck.json:29` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [별 줍는 노인](../03_NPC_Database/osk.md), [`dead_osk`](../10_World_State_and_Flags/flags_def.md#dead_osk), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## LD-071 천문원장 오스렐을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-071 |
| 목적 | 천문원장 오스렐을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --goto=76,75 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 천문원장 오스렐을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 7: 달라지거나 나오지 않는다<br>대화 [osrel](../04_Dialogue_Database/osrel.md): 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_osrel` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [옛 천문관](../02_World_and_Maps/old_observatory.md)의 [천문원장 오스렐](../03_NPC_Database/osrel.md)(`osrel`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:144` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [천문원장 오스렐](../03_NPC_Database/osrel.md), [`dead_osrel`](../10_World_State_and_Flags/flags_def.md#dead_osrel), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-072 잠든 채 걷는 핍을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-072 |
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
| 원본 | `data/maps/greyear_warren.json:55` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [잠든 채 걷는 핍](../03_NPC_Database/pib.md), [`dead_pib`](../10_World_State_and_Flags/flags_def.md#dead_pib), [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |

## LD-073 뱃사공 핌을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-073 |
| 목적 | 뱃사공 핌을(를) 죽인다 |
| 시작 조건 | 종골 |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --goto=24,25 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 뱃사공 핌을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md): 나온다 |
| 확인할 월드 상태 | `dead_pim` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`), [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`), [하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_runner`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/drowned_bells.json:76` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [뱃사공 핌](../03_NPC_Database/pim.md), [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim), [종골](../02_World_and_Maps/drowned_bells.md) |

## LD-074 베 짜는 레나을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-074 |
| 목적 | 베 짜는 레나을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `db_oda_covered` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=db_oda_covered --goto=66,80 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 베 짜는 레나을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [db_pim/greet](../04_Dialogue_Database/db_pim.md#node-greet) 선택지 2: 나온다<br>에필로그 `byroads/renna_voice`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_renna` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [종골](../02_World_and_Maps/drowned_bells.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:612` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [베 짜는 레나](../03_NPC_Database/renna.md), [`dead_renna`](../10_World_State_and_Flags/flags_def.md#dead_renna), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-075 마고의 남편 루드을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-075 |
| 목적 | 마고의 남편 루드을(를) 죽인다 |
| 시작 조건 | 숯굽는 숲 |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=4 --create=0 --goto=111,9 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 마고의 남편 루드을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_rud` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/charcoal_wood.json:73` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [마고의 남편 루드](../03_NPC_Database/rud.md), [`dead_rud`](../10_World_State_and_Flags/flags_def.md#dead_rud), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## LD-076 눈먼 셀마을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-076 |
| 목적 | 눈먼 셀마을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --goto=46,102 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 눈먼 셀마을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md): 나온다 |
| 확인할 월드 상태 | `dead_selma` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:11` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [눈먼 셀마](../03_NPC_Database/selma.md), [`dead_selma`](../10_World_State_and_Flags/flags_def.md#dead_selma), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-077 원장 세레이을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-077 |
| 목적 | 원장 세레이을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 · 켤 깃발: `house_protected` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=house_protected --goto=88,68 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 원장 세레이을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4: 달라지거나 나오지 않는다<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5: 나온다<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1: 나온다<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2: 달라지거나 나오지 않는다<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md): 나온다 |
| 확인할 월드 상태 | `dead_serei` 켜짐 |
| 후속 콘텐츠 | 다음 자리에 다시 나오지 않는다: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`block_serei`), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei`), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_below`), [올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei`) |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:111` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [원장 세레이](../03_NPC_Database/serei.md), [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-078 들보에 깔린 남자을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-078 |
| 목적 | 들보에 깔린 남자을(를) 죽인다 |
| 시작 조건 | 초소 지하 감방 |
| 빠른 시작 | `godot --path . -- --map=tithe_cells --level=1 --create=0 --goto=9,26 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 들보에 깔린 남자을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 다른 콘텐츠의 변화는 없다 |
| 확인할 월드 상태 | `dead_tc_corin` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/tithe_cells.json:156` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [들보에 깔린 남자](../03_NPC_Database/tc_corin.md), [`dead_tc_corin`](../10_World_State_and_Flags/flags_def.md#dead_tc_corin), [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |

## LD-079 테반 루크을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-079 |
| 목적 | 테반 루크을(를) 죽인다 |
| 시작 조건 | 왕도 칼레단 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --goto=209,78 --debug=1` |
| 필요한 캐릭터·아이템 | 대조를 위해 공격 전에 F5로 저장 |
| 행동 | 테반 루크을(를) 공격해 쓰러뜨린다.<br>전투가 끝난 뒤 관련된 맵과 인물을 확인한다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md): 나온다<br>종 `bell_4`: 달라지거나 나오지 않는다 |
| 확인할 월드 상태 | `dead_teven` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다 |
| 원본 | `data/maps/calledan.json:11` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [테반 루크](../03_NPC_Database/teven.md), [`dead_teven`](../10_World_State_and_Flags/flags_def.md#dead_teven), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## LD-080 욜 하른을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-080 |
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
| 원본 | `data/maps/noonhold.json:40` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [욜 하른](../03_NPC_Database/yol_harn.md), [`dead_yol_harn`](../10_World_State_and_Flags/flags_def.md#dead_yol_harn), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## LD-081 시계지기 유그을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-081 |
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
| 원본 | `data/maps/starwreck.json:36` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [시계지기 유그](../03_NPC_Database/yug.md), [`dead_yug`](../10_World_State_and_Flags/flags_def.md#dead_yug), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## LD-082 유스을(를) 죽인다

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | LD-082 |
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
| 원본 | `data/maps/lent_market.json:264` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [유스](../03_NPC_Database/yus.md), [`dead_yus`](../10_World_State_and_Flags/flags_def.md#dead_yus), [하루장터](../02_World_and_Maps/lent_market.md) |

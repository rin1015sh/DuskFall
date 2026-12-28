# 아이템에 따른 분기

시험 93개.

## IT-001 치유 물약을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-001 |
| 목적 | 치유 물약을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `tc_rebels_free`, `hada_met` · 꺼져 있어야 할 깃발: `hada_seal` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=tc_rebels_free,hada_met --goto=68,95 --debug=1 --give=potion_of_healing` |
| 필요한 캐릭터·아이템 | 치유 물약 |
| 행동 | 하다에게 말을 건다. |
| 대화 선택지 | again → 1번 「밀 이삭 셋을 묶은 도장, 본 적 있어요?」<br>seal → 2번 「당신이 갖고 있어요. 여기도 다치는 사람이 있잖아요.」 |
| 예상 결과 | seal 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 치유 물약 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `ashcloak_armory` 호박 평원 물체·장치 `ashcloak_armory`; 품·시체 — 재망토 기사 `ashcloak_camp_2` 호박 평원의 재망토 기사(`ashcloak_camp_2`); 품·시체 — 재망토 기사 `ashcloak_camp_3` 호박 평원의 재망토 기사(`ashcloak_camp_3`) |
| 실패 시 확인할 사항 | hada_march 조건과 seal 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:60`<br>`data/dialogues/hada_march.json:14` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [hada_march](../04_Dialogue_Database/hada_march.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-002 치유 물약을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-002 |
| 목적 | 치유 물약을(를) 지니고 있을 때 |
| 시작 조건 | 언덕길 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ember_road --level=3 --create=0 --goto=18,68 --debug=1 --give=potion_of_healing` |
| 필요한 캐릭터·아이템 | 치유 물약<br>[소지품: potion_of_healing] |
| 행동 | 다친 전령에게 말을 건다. |
| 대화 선택지 | ask → 3번 「(치유 물약을 건넨다)」 |
| 예상 결과 | ask 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 치유 물약 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `ashcloak_armory` 호박 평원 물체·장치 `ashcloak_armory`; 품·시체 — 재망토 기사 `ashcloak_camp_2` 호박 평원의 재망토 기사(`ashcloak_camp_2`); 품·시체 — 재망토 기사 `ashcloak_camp_3` 호박 평원의 재망토 기사(`ashcloak_camp_3`) |
| 실패 시 확인할 사항 | sq_rund 조건과 ask 노드의 효과를 본다 |
| 원본 | `data/maps/ember_road.json:554`<br>`data/dialogues/sq_rund.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_rund](../04_Dialogue_Database/sq_rund.md), [언덕길](../02_World_and_Maps/ember_road.md) |

## IT-003 보급 꾸러미을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-003 |
| 목적 | 보급 꾸러미을(를) 지니고 있을 때 |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: `bell_5`, `act1_refugees_saved` · 꺼져 있어야 할 깃발: `dead_halda`, `halda_fed` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --flags=bell_5,act1_refugees_saved --goto=58,78 --debug=1 --give=supply_pack` |
| 필요한 캐릭터·아이템 | 보급 꾸러미<br>[소지품: supply_pack] |
| 행동 | 할다에게 말을 건다. |
| 대화 선택지 | greet → 3번 「(가진 보급품을 나눈다)」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 보급 꾸러미 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 저녁의 집 수사 `rr_house_3` 호박 평원의 저녁의 집 수사(`rr_house_3`); 증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`) 조우 `af_ashcloak_hunt`; 물체·상자 `arbor_chest` 호박 정원 물체·장치 `arbor_chest` |
| 실패 시 확인할 사항 | calledan_halda 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/calledan.json:588`<br>`data/dialogues/calledan_halda.json:13` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [calledan_halda](../04_Dialogue_Database/calledan_halda.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## IT-004 보급 꾸러미을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-004 |
| 목적 | 보급 꾸러미을(를) 지니고 있을 때 |
| 시작 조건 | 숯굽는 숲 · 켜져 있어야 할 깃발: `cw_ogre_ally` |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=4 --create=0 --flags=cw_ogre_ally --goto=34,35 --debug=1 --give=supply_pack` |
| 필요한 캐릭터·아이템 | 보급 꾸러미<br>[소지품: supply_pack] |
| 행동 | 뭉치에게 말을 건다. |
| 대화 선택지 | greet → 1번 「(보급품 한 꾸러미를 통째로 내민다)」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 보급 꾸러미 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 저녁의 집 수사 `rr_house_3` 호박 평원의 저녁의 집 수사(`rr_house_3`); 증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`) 조우 `af_ashcloak_hunt`; 물체·상자 `arbor_chest` 호박 정원 물체·장치 `arbor_chest` |
| 실패 시 확인할 사항 | cw_ogre 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/charcoal_wood.json:201`<br>`data/dialogues/cw_ogre.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [cw_ogre](../04_Dialogue_Database/cw_ogre.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## IT-005 보급 꾸러미을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-005 |
| 목적 | 보급 꾸러미을(를) 지니고 있을 때 |
| 시작 조건 | 숯굽는 숲 · 켜져 있어야 할 깃발: `cw_ogre_ally` |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=4 --create=0 --flags=cw_ogre_ally --goto=34,35 --debug=1 --give=supply_pack` |
| 필요한 캐릭터·아이템 | 보급 꾸러미<br>[소지품: supply_pack] |
| 행동 | 뭉치에게 말을 건다. |
| 대화 선택지 | greet → 4번 「너 여기 왜 묶여 있어?」 (판정 통찰(지혜) DC 10 — 성공)<br>why → 1번 「(보급품 한 꾸러미를 내민다)」 |
| 예상 결과 | why 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 보급 꾸러미 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 저녁의 집 수사 `rr_house_3` 호박 평원의 저녁의 집 수사(`rr_house_3`); 증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`) 조우 `af_ashcloak_hunt`; 물체·상자 `arbor_chest` 호박 정원 물체·장치 `arbor_chest` |
| 실패 시 확인할 사항 | cw_ogre 조건과 why 노드의 효과를 본다 |
| 원본 | `data/maps/charcoal_wood.json:201`<br>`data/dialogues/cw_ogre.json:12` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [cw_ogre](../04_Dialogue_Database/cw_ogre.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## IT-006 보급 꾸러미을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-006 |
| 목적 | 보급 꾸러미을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `wl_done`, `wl_out` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1 --give=supply_pack` |
| 필요한 캐릭터·아이템 | 보급 꾸러미<br>([소지품: white_bread] 또는 [소지품: supply_pack]) |
| 행동 | 구역 진입: 바르탄 영지 구역 「old_well」(`old_well`) · 조건이 맞는 동안 되풀이 · 우선순위 15. |
| 대화 선택지 | greet → 2번 「(밧줄을 타고 내려간다)」 (판정 운동(근력) DC 10 — 성공)<br>down → 3번 「(빵과 마른 담요를 준다) 조금만 더 버텨.」 |
| 예상 결과 | down 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 보급 꾸러미 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 저녁의 집 수사 `rr_house_3` 호박 평원의 저녁의 집 수사(`rr_house_3`); 증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`) 조우 `af_ashcloak_hunt`; 물체·상자 `arbor_chest` 호박 정원 물체·장치 `arbor_chest` |
| 실패 시 확인할 사항 | sq_well 조건과 down 노드의 효과를 본다 |
| 원본 | `data/dialogues/sq_well.json:5`<br>`data/dialogues/sq_well.json:18` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_well](../04_Dialogue_Database/sq_well.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-007 꿀 햄을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-007 |
| 목적 | 꿀 햄을(를) 지니고 있을 때 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `animals` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=animals --debug=1 --give=honeyed_ham` |
| 필요한 캐릭터·아이템 | 꿀 햄<br>[소지품: honeyed_ham] |
| 행동 | 자리·물건에 말 걸기(살펴보기): 잿개울 골짜기 세력 `vale_wolves`. |
| 대화 선택지 | greet → 3번 「(햄을 꺼내 던져 준다)」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 꿀 햄 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `stillvale_larder` 호박 평원 물체·장치 `stillvale_larder`; 물체·상자 `wagon_chest`(잠김 DC 15) 잿개울 골짜기 물체·장치 `wagon_chest`; 물체·상자 `farm_crate` 잿개울 골짜기 물체·장치 `farm_crate` |
| 실패 시 확인할 사항 | beast_farm_wolves 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/dialogues/beast_farm_wolves.json:7`<br>`data/dialogues/beast_farm_wolves.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## IT-008 꿀 햄을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-008 |
| 목적 | 꿀 햄을(를) 지니고 있을 때 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `animals` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=animals --debug=1 --give=honeyed_ham` |
| 필요한 캐릭터·아이템 | 꿀 햄<br>[소지품: honeyed_ham] |
| 행동 | 자리·물건에 말 걸기(살펴보기): 잿개울 골짜기 세력 `vale_wolves`. |
| 대화 선택지 | greet → 1번 「왜 여기 있어? 여긴 불 냄새가 나는데.」<br>speech → 2번 「(가진 햄을 내려놓는다)」 |
| 예상 결과 | speech 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 꿀 햄 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `stillvale_larder` 호박 평원 물체·장치 `stillvale_larder`; 물체·상자 `wagon_chest`(잠김 DC 15) 잿개울 골짜기 물체·장치 `wagon_chest`; 물체·상자 `farm_crate` 잿개울 골짜기 물체·장치 `farm_crate` |
| 실패 시 확인할 사항 | beast_farm_wolves 조건과 speech 노드의 효과를 본다 |
| 원본 | `data/dialogues/beast_farm_wolves.json:7`<br>`data/dialogues/beast_farm_wolves.json:16` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## IT-009 꿀 햄을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-009 |
| 목적 | 꿀 햄을(를) 지니고 있을 때 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `animals` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=animals --debug=1 --give=honeyed_ham` |
| 필요한 캐릭터·아이템 | 꿀 햄<br>[소지품: honeyed_ham] |
| 행동 | 자리·물건에 말 걸기(살펴보기): 잿개울 골짜기 세력 `grove_spiders`. |
| 대화 선택지 | greet → 3번 「(가진 햄을 실 위에 올려놓는다)」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 꿀 햄 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `stillvale_larder` 호박 평원 물체·장치 `stillvale_larder`; 물체·상자 `wagon_chest`(잠김 DC 15) 잿개울 골짜기 물체·장치 `wagon_chest`; 물체·상자 `farm_crate` 잿개울 골짜기 물체·장치 `farm_crate` |
| 실패 시 확인할 사항 | beast_grove_spiders 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/dialogues/beast_grove_spiders.json:7`<br>`data/dialogues/beast_grove_spiders.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [beast_grove_spiders](../04_Dialogue_Database/beast_grove_spiders.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## IT-010 양배추을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-010 |
| 목적 | 양배추을(를) 지니고 있을 때 |
| 시작 조건 | 거인의 돌계단 · 켜져 있어야 할 깃발: `gs_three_met` · 꺼져 있어야 할 깃발: `dead_gs_three`, `gs_vote_goat`, `gs_no_goat` |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=9 --create=0 --flags=gs_three_met --goto=29,49 --debug=1 --give=cabbage` |
| 필요한 캐릭터·아이템 | 양배추<br>[소지품: cabbage] |
| 행동 | 세 입에게 말을 건다. |
| 대화 선택지 | again → 2번 「(염소에게 말한다)」<br>goat → 1번 「(양배추를 내민다)」 |
| 예상 결과 | goat 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 양배추 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳:  |
| 실패 시 확인할 사항 | gs_chimera 조건과 goat 노드의 효과를 본다 |
| 원본 | `data/maps/giant_stair.json:122`<br>`data/dialogues/gs_chimera.json:16` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gs_chimera](../04_Dialogue_Database/gs_chimera.md), [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## IT-011 흰 빵을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-011 |
| 목적 | 흰 빵을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `wl_done`, `wl_out` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1 --give=white_bread` |
| 필요한 캐릭터·아이템 | 흰 빵<br>([소지품: white_bread] 또는 [소지품: supply_pack]) |
| 행동 | 구역 진입: 바르탄 영지 구역 「old_well」(`old_well`) · 조건이 맞는 동안 되풀이 · 우선순위 15. |
| 대화 선택지 | greet → 2번 「(밧줄을 타고 내려간다)」 (판정 운동(근력) DC 10 — 성공)<br>down → 3번 「(빵과 마른 담요를 준다) 조금만 더 버텨.」 |
| 예상 결과 | down 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 흰 빵 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `stillvale_larder` 호박 평원 물체·장치 `stillvale_larder`; 품·시체 — 간장독 할머니 `denna_mill` 호박 평원의 간장독 할머니(`denna_mill`); 품·시체 — 로완의 누이 리스 `lis_mill` 호박 평원의 로완의 누이 리스(`lis_mill`) |
| 실패 시 확인할 사항 | sq_well 조건과 down 노드의 효과를 본다 |
| 원본 | `data/dialogues/sq_well.json:5`<br>`data/dialogues/sq_well.json:18` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_well](../04_Dialogue_Database/sq_well.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-012 물고기을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-012 |
| 목적 | 물고기을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `ct_cruel` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=23,48 --debug=1 --give=fish` |
| 필요한 캐릭터·아이템 | 물고기<br>[소지품: fish] |
| 행동 | 버터에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(물고기를 하나 내민다)」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 물고기 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 산적 두목 `tower_captain` 잿개울 골짜기의 두목 하르트 벤(`tower_captain`); 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` 왕도 칼레단의 쉼터에서 깨어난 노인(`inn_elder`); 물체·상자 `db_toads_crate` 종골 물체·장치 `db_toads_crate` |
| 실패 시 확인할 사항 | sq_cat_butter 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:103`<br>`data/dialogues/sq_cat_butter.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_cat_butter](../04_Dialogue_Database/sq_cat_butter.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-013 물고기을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-013 |
| 목적 | 물고기을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `ct_cruel` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=23,48 --debug=1 --give=fish` |
| 필요한 캐릭터·아이템 | 물고기<br>[소지품: fish] |
| 행동 | 버터에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(물고기를 하나 내민다)」 |
| 예상 결과 | fish 노드에 닿는다: 「물고기가 사라지는 데에는 눈 한 번 깜빡할 시간이면 충분합니다. 고양이가 당신의 신발에 뺨을 한 번 문지르고, 지붕 쪽을 봅니다.」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 물고기 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 산적 두목 `tower_captain` 잿개울 골짜기의 두목 하르트 벤(`tower_captain`); 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` 왕도 칼레단의 쉼터에서 깨어난 노인(`inn_elder`); 물체·상자 `db_toads_crate` 종골 물체·장치 `db_toads_crate` |
| 실패 시 확인할 사항 | sq_cat_butter 조건과 fish 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:103`<br>`data/dialogues/sq_cat_butter.json:13` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_cat_butter](../04_Dialogue_Database/sq_cat_butter.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-014 물고기을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-014 |
| 목적 | 물고기을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `ct_cruel` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=12,54 --debug=1 --give=fish` |
| 필요한 캐릭터·아이템 | 물고기<br>[소지품: fish] |
| 행동 | 잠꾸러기에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(물고기를 하나 내민다)」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 물고기 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 산적 두목 `tower_captain` 잿개울 골짜기의 두목 하르트 벤(`tower_captain`); 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` 왕도 칼레단의 쉼터에서 깨어난 노인(`inn_elder`); 물체·상자 `db_toads_crate` 종골 물체·장치 `db_toads_crate` |
| 실패 시 확인할 사항 | sq_cat_dozy 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:67`<br>`data/dialogues/sq_cat_dozy.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_cat_dozy](../04_Dialogue_Database/sq_cat_dozy.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-015 물고기을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-015 |
| 목적 | 물고기을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `ct_cruel` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=12,54 --debug=1 --give=fish` |
| 필요한 캐릭터·아이템 | 물고기<br>[소지품: fish] |
| 행동 | 잠꾸러기에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(물고기를 하나 내민다)」 |
| 예상 결과 | fish 노드에 닿는다: 「물고기가 사라지는 데에는 눈 한 번 깜빡할 시간이면 충분합니다. 고양이가 당신의 신발에 뺨을 한 번 문지르고, 지붕 쪽을 봅니다.」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 물고기 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 산적 두목 `tower_captain` 잿개울 골짜기의 두목 하르트 벤(`tower_captain`); 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` 왕도 칼레단의 쉼터에서 깨어난 노인(`inn_elder`); 물체·상자 `db_toads_crate` 종골 물체·장치 `db_toads_crate` |
| 실패 시 확인할 사항 | sq_cat_dozy 조건과 fish 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:67`<br>`data/dialogues/sq_cat_dozy.json:13` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_cat_dozy](../04_Dialogue_Database/sq_cat_dozy.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-016 물고기을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-016 |
| 목적 | 물고기을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `ct_cruel` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=44,61 --debug=1 --give=fish` |
| 필요한 캐릭터·아이템 | 물고기<br>[소지품: fish] |
| 행동 | 할멈에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(물고기를 하나 내민다)」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 물고기 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 산적 두목 `tower_captain` 잿개울 골짜기의 두목 하르트 벤(`tower_captain`); 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` 왕도 칼레단의 쉼터에서 깨어난 노인(`inn_elder`); 물체·상자 `db_toads_crate` 종골 물체·장치 `db_toads_crate` |
| 실패 시 확인할 사항 | sq_cat_granny 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:55`<br>`data/dialogues/sq_cat_granny.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_cat_granny](../04_Dialogue_Database/sq_cat_granny.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-017 물고기을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-017 |
| 목적 | 물고기을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `ct_cruel` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=44,61 --debug=1 --give=fish` |
| 필요한 캐릭터·아이템 | 물고기<br>[소지품: fish] |
| 행동 | 할멈에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(물고기를 하나 내민다)」 |
| 예상 결과 | fish 노드에 닿는다: 「물고기가 사라지는 데에는 눈 한 번 깜빡할 시간이면 충분합니다. 고양이가 당신의 신발에 뺨을 한 번 문지르고, 지붕 쪽을 봅니다.」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 물고기 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 산적 두목 `tower_captain` 잿개울 골짜기의 두목 하르트 벤(`tower_captain`); 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` 왕도 칼레단의 쉼터에서 깨어난 노인(`inn_elder`); 물체·상자 `db_toads_crate` 종골 물체·장치 `db_toads_crate` |
| 실패 시 확인할 사항 | sq_cat_granny 조건과 fish 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:55`<br>`data/dialogues/sq_cat_granny.json:13` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_cat_granny](../04_Dialogue_Database/sq_cat_granny.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-018 물고기을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-018 |
| 목적 | 물고기을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `ct_cruel` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=10,38 --debug=1 --give=fish` |
| 필요한 캐릭터·아이템 | 물고기<br>[소지품: fish] |
| 행동 | 반장갑에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(물고기를 하나 내민다)」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 물고기 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 산적 두목 `tower_captain` 잿개울 골짜기의 두목 하르트 벤(`tower_captain`); 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` 왕도 칼레단의 쉼터에서 깨어난 노인(`inn_elder`); 물체·상자 `db_toads_crate` 종골 물체·장치 `db_toads_crate` |
| 실패 시 확인할 사항 | sq_cat_mittens 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:91`<br>`data/dialogues/sq_cat_mittens.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_cat_mittens](../04_Dialogue_Database/sq_cat_mittens.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-019 물고기을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-019 |
| 목적 | 물고기을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `ct_cruel` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=10,38 --debug=1 --give=fish` |
| 필요한 캐릭터·아이템 | 물고기<br>[소지품: fish] |
| 행동 | 반장갑에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(물고기를 하나 내민다)」 |
| 예상 결과 | fish 노드에 닿는다: 「물고기가 사라지는 데에는 눈 한 번 깜빡할 시간이면 충분합니다. 고양이가 당신의 신발에 뺨을 한 번 문지르고, 지붕 쪽을 봅니다.」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 물고기 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 산적 두목 `tower_captain` 잿개울 골짜기의 두목 하르트 벤(`tower_captain`); 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` 왕도 칼레단의 쉼터에서 깨어난 노인(`inn_elder`); 물체·상자 `db_toads_crate` 종골 물체·장치 `db_toads_crate` |
| 실패 시 확인할 사항 | sq_cat_mittens 조건과 fish 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:91`<br>`data/dialogues/sq_cat_mittens.json:13` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_cat_mittens](../04_Dialogue_Database/sq_cat_mittens.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-020 물고기을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-020 |
| 목적 | 물고기을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `ct_cruel` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=51,47 --debug=1 --give=fish` |
| 필요한 캐릭터·아이템 | 물고기<br>[소지품: fish] |
| 행동 | 세모에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(물고기를 하나 내민다)」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 물고기 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 산적 두목 `tower_captain` 잿개울 골짜기의 두목 하르트 벤(`tower_captain`); 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` 왕도 칼레단의 쉼터에서 깨어난 노인(`inn_elder`); 물체·상자 `db_toads_crate` 종골 물체·장치 `db_toads_crate` |
| 실패 시 확인할 사항 | sq_cat_patch 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:79`<br>`data/dialogues/sq_cat_patch.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_cat_patch](../04_Dialogue_Database/sq_cat_patch.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-021 물고기을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-021 |
| 목적 | 물고기을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `ct_cruel` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=51,47 --debug=1 --give=fish` |
| 필요한 캐릭터·아이템 | 물고기<br>[소지품: fish] |
| 행동 | 세모에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(물고기를 하나 내민다)」 |
| 예상 결과 | fish 노드에 닿는다: 「물고기가 사라지는 데에는 눈 한 번 깜빡할 시간이면 충분합니다. 고양이가 당신의 신발에 뺨을 한 번 문지르고, 지붕 쪽을 봅니다.」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 물고기 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 산적 두목 `tower_captain` 잿개울 골짜기의 두목 하르트 벤(`tower_captain`); 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` 왕도 칼레단의 쉼터에서 깨어난 노인(`inn_elder`); 물체·상자 `db_toads_crate` 종골 물체·장치 `db_toads_crate` |
| 실패 시 확인할 사항 | sq_cat_patch 조건과 fish 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:79`<br>`data/dialogues/sq_cat_patch.json:13` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_cat_patch](../04_Dialogue_Database/sq_cat_patch.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-022 물고기을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-022 |
| 목적 | 물고기을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `ct_cruel` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=14,23 --debug=1 --give=fish` |
| 필요한 캐릭터·아이템 | 물고기<br>[소지품: fish] |
| 행동 | 까망이에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(물고기를 하나 내민다)」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 물고기 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 산적 두목 `tower_captain` 잿개울 골짜기의 두목 하르트 벤(`tower_captain`); 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` 왕도 칼레단의 쉼터에서 깨어난 노인(`inn_elder`); 물체·상자 `db_toads_crate` 종골 물체·장치 `db_toads_crate` |
| 실패 시 확인할 사항 | sq_cat_soot 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:115`<br>`data/dialogues/sq_cat_soot.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_cat_soot](../04_Dialogue_Database/sq_cat_soot.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-023 물고기을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-023 |
| 목적 | 물고기을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `ct_cruel` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=14,23 --debug=1 --give=fish` |
| 필요한 캐릭터·아이템 | 물고기<br>[소지품: fish] |
| 행동 | 까망이에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(물고기를 하나 내민다)」 |
| 예상 결과 | fish 노드에 닿는다: 「물고기가 사라지는 데에는 눈 한 번 깜빡할 시간이면 충분합니다. 고양이가 당신의 신발에 뺨을 한 번 문지르고, 지붕 쪽을 봅니다.」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 물고기 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 산적 두목 `tower_captain` 잿개울 골짜기의 두목 하르트 벤(`tower_captain`); 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` 왕도 칼레단의 쉼터에서 깨어난 노인(`inn_elder`); 물체·상자 `db_toads_crate` 종골 물체·장치 `db_toads_crate` |
| 실패 시 확인할 사항 | sq_cat_soot 조건과 fish 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:115`<br>`data/dialogues/sq_cat_soot.json:13` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_cat_soot](../04_Dialogue_Database/sq_cat_soot.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-024 물고기을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-024 |
| 목적 | 물고기을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=66,48 --debug=1 --give=fish` |
| 필요한 캐릭터·아이템 | 물고기<br>[소지품: fish] |
| 행동 | 후추에게 말을 건다. |
| 대화 선택지 | greet → 3번 「(물고기를 내민다)」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 물고기 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 산적 두목 `tower_captain` 잿개울 골짜기의 두목 하르트 벤(`tower_captain`); 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` 왕도 칼레단의 쉼터에서 깨어난 노인(`inn_elder`); 물체·상자 `db_toads_crate` 종골 물체·장치 `db_toads_crate` |
| 실패 시 확인할 사항 | sq_pepper 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:44`<br>`data/dialogues/sq_pepper.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_pepper](../04_Dialogue_Database/sq_pepper.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-025 물고기을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-025 |
| 목적 | 물고기을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=66,48 --debug=1 --give=fish` |
| 필요한 캐릭터·아이템 | 물고기<br>[소지품: fish] |
| 행동 | 후추에게 말을 건다. |
| 대화 선택지 | greet → 3번 「(물고기를 내민다)」 |
| 예상 결과 | proud 노드에 닿는다: 「후추가 물고기를 봅니다. 당신을 봅니다. 앞발로 물고기를 지붕 밖으로 [drop]툭[/drop] 밀어 버립니다. 아래에서 버터의 환호성이 들립니」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 물고기 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 시체 — 산적 두목 `tower_captain` 잿개울 골짜기의 두목 하르트 벤(`tower_captain`); 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` 왕도 칼레단의 쉼터에서 깨어난 노인(`inn_elder`); 물체·상자 `db_toads_crate` 종골 물체·장치 `db_toads_crate` |
| 실패 시 확인할 사항 | sq_pepper 조건과 proud 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:44`<br>`data/dialogues/sq_pepper.json:15` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_pepper](../04_Dialogue_Database/sq_pepper.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-026 말린 소고기 소시지을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-026 |
| 목적 | 말린 소고기 소시지을(를) 지니고 있을 때 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `wn_shrine` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=wn_shrine --goto=62,111 --debug=1 --give=dried_beef_sausage` |
| 필요한 캐릭터·아이템 | 말린 소고기 소시지<br>[소지품: dried_beef_sausage] |
| 행동 | 콩이에게 말을 건다. |
| 대화 선택지 | bark → 3번 「(먹을 것을 하나 던져 준다)」 |
| 예상 결과 | bark 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 말린 소고기 소시지 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 품·시체 — 고요골 사람 `stillvale_2` 호박 평원의 고요골 사람(`stillvale_2`) |
| 실패 시 확인할 사항 | sq_bean 조건과 bark 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:598`<br>`data/dialogues/sq_bean.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_bean](../04_Dialogue_Database/sq_bean.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## IT-027 말린 소고기 소시지을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-027 |
| 목적 | 말린 소고기 소시지을(를) 지니고 있을 때 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `bt_kid` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=bt_kid --goto=6,58 --debug=1 --give=dried_beef_sausage` |
| 필요한 캐릭터·아이템 | 말린 소고기 소시지<br>[소지품: dried_beef_sausage] |
| 행동 | 꼬마 고블린 모기에게 말을 건다. |
| 대화 선택지 | again → 3번 「(먹을 것을 내민다) 바꿀래?」 |
| 예상 결과 | again 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 말린 소고기 소시지 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 품·시체 — 고요골 사람 `stillvale_2` 호박 평원의 고요골 사람(`stillvale_2`) |
| 실패 시 확인할 사항 | sq_midge 조건과 again 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:575`<br>`data/dialogues/sq_midge.json:11` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_midge](../04_Dialogue_Database/sq_midge.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## IT-028 빨간 사과을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-028 |
| 목적 | 빨간 사과을(를) 지니고 있을 때 |
| 시작 조건 | 거인의 돌계단 · 켜져 있어야 할 깃발: `gs_three_met` · 꺼져 있어야 할 깃발: `dead_gs_three`, `gs_vote_goat`, `gs_no_goat` |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=9 --create=0 --flags=gs_three_met --goto=29,49 --debug=1 --give=red_apple` |
| 필요한 캐릭터·아이템 | 빨간 사과<br>[소지품: red_apple] |
| 행동 | 세 입에게 말을 건다. |
| 대화 선택지 | again → 2번 「(염소에게 말한다)」<br>goat → 2번 「(사과를 내민다)」 |
| 예상 결과 | goat 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 빨간 사과 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 품·시체 — 대장장이 욘 `gd_jon` 호박 평원의 대장장이 욘(`gd_jon`); 품·시체 — 할다 `halda` 호박 평원의 할다(`halda`); 품·시체 — 고요골 사람 `stillvale_4` 호박 평원의 고요골 사람(`stillvale_4`) |
| 실패 시 확인할 사항 | gs_chimera 조건과 goat 노드의 효과를 본다 |
| 원본 | `data/maps/giant_stair.json:122`<br>`data/dialogues/gs_chimera.json:16` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gs_chimera](../04_Dialogue_Database/gs_chimera.md), [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## IT-029 간수의 열쇠 꾸러미(으)로 cell_a 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-029 |
| 목적 | 간수의 열쇠 꾸러미(으)로 cell_a 열기 |
| 시작 조건 | 초소 지하 감방 |
| 빠른 시작 | `godot --path . -- --map=tithe_cells --level=1 --create=0 --goto=4,6 --debug=1 --give=tc_ring` |
| 필요한 캐릭터·아이템 | 간수의 열쇠 꾸러미 |
| 행동 | `cell_a`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 품·시체 — 졸린 간수 `gaoler` 초소 지하 감방의 졸린 간수(`gaoler`); 대화 `tc_gaoler` 노드 `fooled` 대화 tc_gaoler/fooled |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/tithe_cells.json:394` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [간수의 열쇠 꾸러미](../07_Item_and_Equipment_Database/item_misc.md#tc_ring), [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |

## IT-030 간수의 열쇠 꾸러미(으)로 belongings_door 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-030 |
| 목적 | 간수의 열쇠 꾸러미(으)로 belongings_door 열기 |
| 시작 조건 | 초소 지하 감방 |
| 빠른 시작 | `godot --path . -- --map=tithe_cells --level=1 --create=0 --goto=6,10 --debug=1 --give=tc_ring` |
| 필요한 캐릭터·아이템 | 간수의 열쇠 꾸러미 |
| 행동 | `belongings_door`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 품·시체 — 졸린 간수 `gaoler` 초소 지하 감방의 졸린 간수(`gaoler`); 대화 `tc_gaoler` 노드 `fooled` 대화 tc_gaoler/fooled |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/tithe_cells.json:425` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [간수의 열쇠 꾸러미](../07_Item_and_Equipment_Database/item_misc.md#tc_ring), [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |

## IT-031 새벽 조각을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-031 |
| 목적 | 새벽 조각을(를) 지니고 있을 때 |
| 시작 조건 | 일곱째 관문 · 켜져 있어야 할 깃발: `seventh_anchor_cut`, `has_dawn_shard` · 꺼져 있어야 할 깃발: `torvan_daughter_woken` |
| 빠른 시작 | `godot --path . -- --load=talk_10_seventh_gate --flags=seventh_anchor_cut,has_dawn_shard --debug=1 --give=dawn_shard` |
| 필요한 캐릭터·아이템 | 새벽 조각<br>토르방 하르크이(가) 파티에 있어야 한다 |
| 행동 | 구역 진입: 일곱째 관문 구역 「일곱째 관문 광장」(`square`) · 필요한 인물 `torvan` · 조건이 맞는 동안 되풀이 · 우선순위 6. |
| 대화 선택지 | greet → 1번 「새벽 조각이 있어요. 지금 깨울 수 있어요.」 |
| 예상 결과 | shard 노드에 닿는다: 「[gold]새벽 조각[/gold]이 당신 손안에서 부서집니다. 거기서 나온 빛이 물처럼 흘러, 아이의 뻗은 손끝에서 팔로, 팔에서 뺨으로 번져 」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 새벽 조각 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 살펴보기 「유리 흙」 성공 호박 평원 살펴보기 유리 흙 `fallen_sunshard`; 대화 `marok_camp` 노드 `truce` 대화 marok_camp/truce |
| 실패 시 확인할 사항 | torvan_rine 조건과 shard 노드의 효과를 본다 |
| 원본 | `data/dialogues/torvan_rine.json:19`<br>`data/dialogues/torvan_rine.json:92` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [torvan_rine](../04_Dialogue_Database/torvan_rine.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |

## IT-032 새벽 조각을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-032 |
| 목적 | 새벽 조각을(를) 지니고 있을 때 |
| 시작 조건 | 일곱째 관문 · 켜져 있어야 할 깃발: `torvan_left`, `has_dawn_shard` · 꺼져 있어야 할 깃발: `torvan_daughter_woken`, `seventh_anchor_cut` |
| 빠른 시작 | `godot --path . -- --map=seventh_gate --level=8 --create=0 --flags=torvan_left,has_dawn_shard --goto=41,58 --debug=1 --give=dawn_shard` |
| 필요한 캐릭터·아이템 | 새벽 조각 |
| 행동 | 토르방 하르크에게 말을 건다. |
| 대화 선택지 | greet → 1번 「새벽 조각을 가져왔어요. 이거면 깨울 수 있어요.」 |
| 예상 결과 | shard 노드에 닿는다: 「[gold]새벽 조각[/gold]이 당신 손안에서 부서집니다. 거기서 나온 빛이 물처럼 흘러, 아이의 뻗은 손끝에서 팔로, 팔에서 뺨으로 번져 」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 새벽 조각 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 살펴보기 「유리 흙」 성공 호박 평원 살펴보기 유리 흙 `fallen_sunshard`; 대화 `marok_camp` 노드 `truce` 대화 marok_camp/truce |
| 실패 시 확인할 사항 | torvan_rine_alone 조건과 shard 노드의 효과를 본다 |
| 원본 | `data/maps/seventh_gate.json:871`<br>`data/dialogues/torvan_rine_alone.json:66` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [torvan_rine_alone](../04_Dialogue_Database/torvan_rine_alone.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |

## IT-033 숯 한 덩이을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-033 |
| 목적 | 숯 한 덩이을(를) 지니고 있을 때 |
| 시작 조건 | 얼어붙은 여울 · 켜져 있어야 할 깃발: `ff_mog_home` · 꺼져 있어야 할 깃발: `dead_ff_mup`, `ff_mup_paid`, `cw_deal`, `cw_drove`, `cw_sent_half`, `ff_fuel` |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=8 --create=0 --flags=ff_mog_home --goto=17,46 --debug=1 --give=lump_of_coal` |
| 필요한 캐릭터·아이템 | 숯 한 덩이<br>[소지품: lump_of_coal] |
| 행동 | 보모 할멈 뭅에게 말을 건다. |
| 대화 선택지 | found → 2번 「숯이 있으면 조금만 나눠 줘요.」<br>coal_no → 1번 「(가진 숯을 불에 넣어 준다)」 |
| 예상 결과 | coal_no 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 숯 한 덩이 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `kiln_b` 숯굽는 숲 물체·장치 `kiln_b` |
| 실패 시 확인할 사항 | ff_mup 조건과 coal_no 노드의 효과를 본다 |
| 원본 | `data/maps/frozen_ford.json:166`<br>`data/dialogues/ff_mup.json:14` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [ff_mup](../04_Dialogue_Database/ff_mup.md), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## IT-034 이름이 적힌 하루을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-034 |
| 목적 | 이름이 적힌 하루을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: `dn_met` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=dn_met --goto=33,38 --debug=1 --give=wage_day` |
| 필요한 캐릭터·아이템 | 이름이 적힌 하루<br>[소지품: wage_day] |
| 행동 | 느린 일꾼에게 말을 건다. |
| 대화 선택지 | again → 1번 「(모래병을 건넨다) 당신 하루예요.」 |
| 예상 결과 | again 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 이름이 적힌 하루 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_vasco` 노드 `give` 대화 sq_vasco/give; 대화 `sq_vasco` 노드 `all` 대화 sq_vasco/all; 대화 `sq_vasco` 노드 `bribe` 대화 sq_vasco/bribe |
| 실패 시 확인할 사항 | sq_duncan 조건과 again 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:198`<br>`data/dialogues/sq_duncan.json:15` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_duncan](../04_Dialogue_Database/sq_duncan.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-035 까치 새끼을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-035 |
| 목적 | 까치 새끼을(를) 지니고 있을 때 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=9,50 --debug=1 --give=magpie_chick` |
| 필요한 캐릭터·아이템 | 까치 새끼<br>[소지품: magpie_chick] |
| 행동 | 까치에게 말을 건다. |
| 대화 선택지 | peck → 1번 「(새끼를 빈자리에 내려놓는다)」 |
| 예상 결과 | peck 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 까치 새끼 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_midge` 노드 `nest` 대화 sq_midge/nest |
| 실패 시 확인할 사항 | sq_magpie 조건과 peck 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:564`<br>`data/dialogues/sq_magpie.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_magpie](../04_Dialogue_Database/sq_magpie.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## IT-036 까치 새끼을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-036 |
| 목적 | 까치 새끼을(를) 지니고 있을 때 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `bt_kid` · 꺼져 있어야 할 깃발: `bt_nest`, `item:magpie_chick` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=bt_kid --goto=6,58 --debug=1 --give=magpie_chick` |
| 필요한 캐릭터·아이템 | 까치 새끼 |
| 행동 | 꼬마 고블린 모기에게 말을 건다. |
| 대화 선택지 | again → 2번 「그 새, 둥지에 데려다줄까?」 |
| 예상 결과 | again 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 까치 새끼 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_midge` 노드 `nest` 대화 sq_midge/nest |
| 실패 시 확인할 사항 | sq_midge 조건과 again 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:575`<br>`data/dialogues/sq_midge.json:11` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_midge](../04_Dialogue_Database/sq_midge.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## IT-037 감독의 품삯 장부을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-037 |
| 목적 | 감독의 품삯 장부을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: `dn_asked` · 꺼져 있어야 할 깃발: `lm_market_freed`, `lm_sand_burned`, `lm_uprising` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=dn_asked --goto=48,38 --debug=1 --give=foreman_ledger` |
| 필요한 캐릭터·아이템 | 감독의 품삯 장부<br>[소지품: foreman_ledger] |
| 행동 | 감독 바스코에게 말을 건다. |
| 대화 선택지 | greet → 1번 「둔칸이라는 일꾼이 하루치를 못 받았다던데요.」<br>dun → 1번 「장부에 적힌 서명이 전부 같은 글씨던데요.」 |
| 예상 결과 | dun 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 감독의 품삯 장부 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `vasco_desk` 하루장터 물체·장치 `vasco_desk` |
| 실패 시 확인할 사항 | sq_vasco 조건과 dun 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:186`<br>`data/dialogues/sq_vasco.json:11` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_vasco](../04_Dialogue_Database/sq_vasco.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-038 왼짝 장화을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-038 |
| 목적 | 왼짝 장화을(를) 지니고 있을 때 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `bt_met` · 꺼져 있어야 할 깃발: `bt_done` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=bt_met --goto=56,101 --debug=1 --give=left_boot` |
| 필요한 캐릭터·아이템 | 왼짝 장화<br>[소지품: left_boot] |
| 행동 | 맨발의 농부에게 말을 건다. |
| 대화 선택지 | again → 1번 「(그 앞에서 장화의 뒤축을 비틀어 본다)」 |
| 예상 결과 | again 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 왼짝 장화 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_midge` 노드 `trade` 대화 sq_midge/trade; 대화 `sq_midge` 노드 `ankle` 대화 sq_midge/ankle; 대화 `sq_midge` 노드 `hat` 대화 sq_midge/hat |
| 실패 시 확인할 사항 | sq_felik 조건과 again 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:586`<br>`data/dialogues/sq_felik.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_felik](../04_Dialogue_Database/sq_felik.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## IT-039 왼짝 장화을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-039 |
| 목적 | 왼짝 장화을(를) 지니고 있을 때 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `bt_met` · 꺼져 있어야 할 깃발: `bt_done` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=bt_met --goto=56,101 --debug=1 --give=left_boot` |
| 필요한 캐릭터·아이템 | 왼짝 장화<br>[소지품: left_boot] |
| 행동 | 맨발의 농부에게 말을 건다. |
| 대화 선택지 | again → 2번 「(장화를 돌려준다) 여기, 찾았어요.」 |
| 예상 결과 | again 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 왼짝 장화 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_midge` 노드 `trade` 대화 sq_midge/trade; 대화 `sq_midge` 노드 `ankle` 대화 sq_midge/ankle; 대화 `sq_midge` 노드 `hat` 대화 sq_midge/hat |
| 실패 시 확인할 사항 | sq_felik 조건과 again 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:586`<br>`data/dialogues/sq_felik.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_felik](../04_Dialogue_Database/sq_felik.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## IT-040 왼짝 장화을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-040 |
| 목적 | 왼짝 장화을(를) 지니고 있을 때 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `bt_met` · 꺼져 있어야 할 깃발: `bt_done` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=bt_met --goto=56,101 --debug=1 --give=left_boot` |
| 필요한 캐릭터·아이템 | 왼짝 장화<br>[소지품: left_boot] |
| 행동 | 맨발의 농부에게 말을 건다. |
| 대화 선택지 | again → 4번 「장화는 내가 신기로 했어요.」 |
| 예상 결과 | again 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 왼짝 장화 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_midge` 노드 `trade` 대화 sq_midge/trade; 대화 `sq_midge` 노드 `ankle` 대화 sq_midge/ankle; 대화 `sq_midge` 노드 `hat` 대화 sq_midge/hat |
| 실패 시 확인할 사항 | sq_felik 조건과 again 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:586`<br>`data/dialogues/sq_felik.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_felik](../04_Dialogue_Database/sq_felik.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## IT-041 왼짝 장화을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-041 |
| 목적 | 왼짝 장화을(를) 지니고 있을 때 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `bt_met`, `bt_doubt` · 꺼져 있어야 할 깃발: `bt_done` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=bt_met,bt_doubt --goto=56,101 --debug=1 --give=left_boot` |
| 필요한 캐릭터·아이템 | 왼짝 장화<br>[소지품: left_boot] |
| 행동 | 맨발의 농부에게 말을 건다. |
| 대화 선택지 | again → 3번 「그 장화, 당신 거 맞아요?」<br>lie → 1번 「반지는 농가에 묻어 줘요. 장화는 가져가고.」 |
| 예상 결과 | lie 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 왼짝 장화 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_midge` 노드 `trade` 대화 sq_midge/trade; 대화 `sq_midge` 노드 `ankle` 대화 sq_midge/ankle; 대화 `sq_midge` 노드 `hat` 대화 sq_midge/hat |
| 실패 시 확인할 사항 | sq_felik 조건과 lie 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:586`<br>`data/dialogues/sq_felik.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_felik](../04_Dialogue_Database/sq_felik.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## IT-042 왼짝 장화을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-042 |
| 목적 | 왼짝 장화을(를) 지니고 있을 때 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `bt_met`, `bt_doubt` · 꺼져 있어야 할 깃발: `bt_done` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=bt_met,bt_doubt --goto=56,101 --debug=1 --give=left_boot` |
| 필요한 캐릭터·아이템 | 왼짝 장화<br>[소지품: left_boot] |
| 행동 | 맨발의 농부에게 말을 건다. |
| 대화 선택지 | again → 3번 「그 장화, 당신 거 맞아요?」<br>lie → 2번 「(장화를 통째로 준다) 못 들은 걸로 하죠.」 |
| 예상 결과 | lie 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 왼짝 장화 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_midge` 노드 `trade` 대화 sq_midge/trade; 대화 `sq_midge` 노드 `ankle` 대화 sq_midge/ankle; 대화 `sq_midge` 노드 `hat` 대화 sq_midge/hat |
| 실패 시 확인할 사항 | sq_felik 조건과 lie 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:586`<br>`data/dialogues/sq_felik.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_felik](../04_Dialogue_Database/sq_felik.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## IT-043 왼짝 장화을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-043 |
| 목적 | 왼짝 장화을(를) 지니고 있을 때 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `bt_met`, `bt_doubt` · 꺼져 있어야 할 깃발: `bt_done` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=bt_met,bt_doubt --goto=56,101 --debug=1 --give=left_boot` |
| 필요한 캐릭터·아이템 | 왼짝 장화<br>[소지품: left_boot] |
| 행동 | 맨발의 농부에게 말을 건다. |
| 대화 선택지 | again → 3번 「그 장화, 당신 거 맞아요?」<br>lie → 3번 「도둑질은 도둑질이에요. 둘 다 내가 갖죠.」 |
| 예상 결과 | lie 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 왼짝 장화 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_midge` 노드 `trade` 대화 sq_midge/trade; 대화 `sq_midge` 노드 `ankle` 대화 sq_midge/ankle; 대화 `sq_midge` 노드 `hat` 대화 sq_midge/hat |
| 실패 시 확인할 사항 | sq_felik 조건과 lie 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:586`<br>`data/dialogues/sq_felik.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_felik](../04_Dialogue_Database/sq_felik.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## IT-044 왼짝 장화을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-044 |
| 목적 | 왼짝 장화을(를) 지니고 있을 때 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `bt_met`, `bt_doubt` · 꺼져 있어야 할 깃발: `bt_done`, `item:left_boot` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=bt_met,bt_doubt --goto=56,101 --debug=1 --give=left_boot` |
| 필요한 캐릭터·아이템 | 왼짝 장화 |
| 행동 | 맨발의 농부에게 말을 건다. |
| 대화 선택지 | again → 3번 「그 장화, 당신 거 맞아요?」<br>lie → 4번 「장화를 찾으면 그때 얘기해요.」 |
| 예상 결과 | lie 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 왼짝 장화 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_midge` 노드 `trade` 대화 sq_midge/trade; 대화 `sq_midge` 노드 `ankle` 대화 sq_midge/ankle; 대화 `sq_midge` 노드 `hat` 대화 sq_midge/hat |
| 실패 시 확인할 사항 | sq_felik 조건과 lie 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:586`<br>`data/dialogues/sq_felik.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_felik](../04_Dialogue_Database/sq_felik.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## IT-045 봉한 상자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-045 |
| 목적 | 봉한 상자을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `lm_market_freed`, `lm_sand_burned`, `lm_uprising` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=40,41 --debug=1 --give=sealed_box` |
| 필요한 캐릭터·아이템 | 봉한 상자<br>[소지품: sealed_box] |
| 행동 | 조합 가게 점원에게 말을 건다. |
| 대화 선택지 | a → 2번 「이 상자, 얼마 쳐줘요?」 |
| 예상 결과 | a 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 봉한 상자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_rund` 노드 `take` 대화 sq_rund/take |
| 실패 시 확인할 사항 | lm_stall 조건과 a 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:411`<br>`data/dialogues/lm_stall.json:9` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_stall](../04_Dialogue_Database/lm_stall.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-046 봉한 상자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-046 |
| 목적 | 봉한 상자을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: `lm_share` · 꺼져 있어야 할 깃발: `lm_market_freed`, `lm_sand_burned`, `lm_uprising` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=lm_share --goto=40,41 --debug=1 --give=sealed_box` |
| 필요한 캐릭터·아이템 | 봉한 상자<br>[소지품: sealed_box] |
| 행동 | 조합 가게 점원에게 말을 건다. |
| 대화 선택지 | p → 2번 「이 상자, 얼마 쳐줘요?」 |
| 예상 결과 | p 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 봉한 상자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_rund` 노드 `take` 대화 sq_rund/take |
| 실패 시 확인할 사항 | lm_stall 조건과 p 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:411`<br>`data/dialogues/lm_stall.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_stall](../04_Dialogue_Database/lm_stall.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-047 봉한 상자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-047 |
| 목적 | 봉한 상자을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: `lm_share` · 꺼져 있어야 할 깃발: `lm_market_freed`, `lm_sand_burned`, `lm_uprising` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=lm_share --goto=40,41 --debug=1 --give=sealed_box` |
| 필요한 캐릭터·아이템 | 봉한 상자<br>[소지품: sealed_box] |
| 행동 | 조합 가게 점원에게 말을 건다. |
| 대화 선택지 | p → 2번 「이 상자, 얼마 쳐줘요?」<br>morning → 1번 「팔게요.」 |
| 예상 결과 | morning 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 봉한 상자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_rund` 노드 `take` 대화 sq_rund/take |
| 실패 시 확인할 사항 | lm_stall 조건과 morning 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:411`<br>`data/dialogues/lm_stall.json:11` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_stall](../04_Dialogue_Database/lm_stall.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-048 봉한 상자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-048 |
| 목적 | 봉한 상자을(를) 지니고 있을 때 |
| 시작 조건 | 숲속 캠프 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `bx_night` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --debug=1 --give=sealed_box` |
| 필요한 캐릭터·아이템 | 봉한 상자<br>[소지품: sealed_box] |
| 행동 | 긴 휴식 · 우선순위 35. |
| 대화 선택지 | sound → 1번 「(상자를 연다)」 |
| 예상 결과 | open 노드에 닿는다: 「봉인이 뜯기는 순간 빛이 쏟아집니다. 노을빛이 아니라 [gold]흰 아침 빛[/gold]입니다. 풀잎에 이슬이 맺히고, 누군가의 부엌에서 빵 굽」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 봉한 상자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_rund` 노드 `take` 대화 sq_rund/take |
| 실패 시 확인할 사항 | sq_box_night 조건과 open 노드의 효과를 본다 |
| 원본 | `data/dialogues/sq_box_night.json:5`<br>`data/dialogues/sq_box_night.json:11` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_box_night](../04_Dialogue_Database/sq_box_night.md), [숲속 캠프](../02_World_and_Maps/camp.md) |

## IT-049 봉한 상자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-049 |
| 목적 | 봉한 상자을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: `dn_met`, `rw_choice` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=dn_met,rw_choice --goto=33,38 --debug=1 --give=sealed_box` |
| 필요한 캐릭터·아이템 | 봉한 상자<br>[소지품: sealed_box] |
| 행동 | 느린 일꾼에게 말을 건다. |
| 대화 선택지 | again → 2번 「(봉한 상자를 건넨다) 당신 하루가 이 안에 섞여 있어요.」 |
| 예상 결과 | again 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 봉한 상자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_rund` 노드 `take` 대화 sq_rund/take |
| 실패 시 확인할 사항 | sq_duncan 조건과 again 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:198`<br>`data/dialogues/sq_duncan.json:15` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_duncan](../04_Dialogue_Database/sq_duncan.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-050 봉한 상자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-050 |
| 목적 | 봉한 상자을(를) 지니고 있을 때 |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --goto=44,107 --debug=1 --give=sealed_box` |
| 필요한 캐릭터·아이템 | 봉한 상자<br>[소지품: sealed_box] |
| 행동 | 페렌에게 말을 건다. |
| 대화 선택지 | greet → 1번 「(봉한 상자를 건넨다) 오데트가 보냈어요.」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 봉한 상자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_rund` 노드 `take` 대화 sq_rund/take |
| 실패 시 확인할 사항 | sq_feren 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/calledan.json:11`<br>`data/dialogues/sq_feren.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_feren](../04_Dialogue_Database/sq_feren.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## IT-051 봉한 상자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-051 |
| 목적 | 봉한 상자을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=23,38 --debug=1 --give=sealed_box` |
| 필요한 캐릭터·아이템 | 봉한 상자<br>[소지품: sealed_box] |
| 행동 | 오데트에게 말을 건다. |
| 대화 선택지 | greet → 1번 「(봉한 상자를 건넨다) 전령 룬드가 보냈어요.」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 봉한 상자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_rund` 노드 `take` 대화 sq_rund/take |
| 실패 시 확인할 사항 | sq_odette 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:209`<br>`data/dialogues/sq_odette.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_odette](../04_Dialogue_Database/sq_odette.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-052 봉한 상자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-052 |
| 목적 | 봉한 상자을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=23,38 --debug=1 --give=sealed_box` |
| 필요한 캐릭터·아이템 | 봉한 상자<br>[소지품: sealed_box] |
| 행동 | 오데트에게 말을 건다. |
| 대화 선택지 | greet → 1번 「(봉한 상자를 건넨다) 전령 룬드가 보냈어요.」<br>sealed → 3번 「난 전했으니 이만.」<br>ask → 2번 「당신이 써요. 그 아침은 당신 거예요.」 |
| 예상 결과 | own 노드에 닿는다: 「오데트가 당신을 빤히 보다가 상자를 무릎으로 끌어당깁니다. 「…내 거라고요. [slow]그 생각을 한 번도 안 했네.[/slow]」 봉인이 뜯기」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 봉한 상자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_rund` 노드 `take` 대화 sq_rund/take |
| 실패 시 확인할 사항 | sq_odette 조건과 own 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:209`<br>`data/dialogues/sq_odette.json:18` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_odette](../04_Dialogue_Database/sq_odette.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-053 빈 상자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-053 |
| 목적 | 빈 상자을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=23,38 --debug=1 --give=empty_box` |
| 필요한 캐릭터·아이템 | 빈 상자<br>[소지품: empty_box] |
| 행동 | 오데트에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(빈 상자를 건넨다) …열어 봤어요.」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 빈 상자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_box_night` 노드 `open` 대화 sq_box_night/open |
| 실패 시 확인할 사항 | sq_odette 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:209`<br>`data/dialogues/sq_odette.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_odette](../04_Dialogue_Database/sq_odette.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-054 빈 상자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-054 |
| 목적 | 빈 상자을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=23,38 --debug=1 --give=empty_box` |
| 필요한 캐릭터·아이템 | 빈 상자<br>[소지품: empty_box] |
| 행동 | 오데트에게 말을 건다. |
| 대화 선택지 | greet → 3번 「(빈 상자를 건넨다) 받을 때부터 비어 있었어요.」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 빈 상자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_box_night` 노드 `open` 대화 sq_box_night/open |
| 실패 시 확인할 사항 | sq_odette 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:209`<br>`data/dialogues/sq_odette.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_odette](../04_Dialogue_Database/sq_odette.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-055 빈 상자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-055 |
| 목적 | 빈 상자을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=23,38 --debug=1 --give=empty_box` |
| 필요한 캐릭터·아이템 | 빈 상자<br>[소지품: empty_box] |
| 행동 | 오데트에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(빈 상자를 건넨다) …열어 봤어요.」<br>confess → 1번 「흰색이요. 새가 스무 마리쯤 날아갔어요. 빵 냄새가 났고.」 |
| 예상 결과 | told 노드에 닿는다: 「오데트가 눈을 감고 듣습니다. 다 듣고도 한동안 눈을 뜨지 않습니다. 「[slow]빵 냄새까지.[/slow] …비싸게 샀는데, 값은 했네.」 그」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 빈 상자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_box_night` 노드 `open` 대화 sq_box_night/open |
| 실패 시 확인할 사항 | sq_odette 조건과 told 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:209`<br>`data/dialogues/sq_odette.json:20` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_odette](../04_Dialogue_Database/sq_odette.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-056 빈 상자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-056 |
| 목적 | 빈 상자을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=23,38 --debug=1 --give=empty_box` |
| 필요한 캐릭터·아이템 | 빈 상자<br>[소지품: empty_box]<br>금화 100 |
| 행동 | 오데트에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(빈 상자를 건넨다) …열어 봤어요.」<br>confess → 2번 「미안해요. 값은 치를게요. (금화 100)」 |
| 예상 결과 | pay 노드에 닿는다: 「오데트가 금화를 세지도 않고 밀어냈다가, 마음을 바꿔 열 닢만 집습니다. 「[grin]내 하루가 이것밖에 안 해요. 나머지는 넣어 둬요.[/gr」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 빈 상자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_box_night` 노드 `open` 대화 sq_box_night/open |
| 실패 시 확인할 사항 | sq_odette 조건과 pay 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:209`<br>`data/dialogues/sq_odette.json:21` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_odette](../04_Dialogue_Database/sq_odette.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-057 빈 상자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-057 |
| 목적 | 빈 상자을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --goto=23,38 --debug=1 --give=empty_box` |
| 필요한 캐릭터·아이템 | 빈 상자<br>[소지품: empty_box] |
| 행동 | 오데트에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(빈 상자를 건넨다) …열어 봤어요.」<br>confess → 3번 「별거 없었어요.」 |
| 예상 결과 | nothing 노드에 닿는다: 「「[slow]…그래요.[/slow]」 오데트가 빈 상자를 의자 밑에 넣습니다. 더는 당신을 보지 않습니다.」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 빈 상자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_box_night` 노드 `open` 대화 sq_box_night/open |
| 실패 시 확인할 사항 | sq_odette 조건과 nothing 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:209`<br>`data/dialogues/sq_odette.json:22` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_odette](../04_Dialogue_Database/sq_odette.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-058 오데트의 가느다란 반지을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-058 |
| 목적 | 오데트의 가느다란 반지을(를) 지니고 있을 때 |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --goto=44,107 --debug=1 --give=odette_ring` |
| 필요한 캐릭터·아이템 | 오데트의 가느다란 반지<br>[소지품: odette_ring] |
| 행동 | 페렌에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(반지를 건넨다) 오데트가 보냈어요.」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 오데트의 가느다란 반지 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `sq_odette` 노드 `own` 대화 sq_odette/own; 대화 `sq_odette` 노드 `told` 대화 sq_odette/told; 대화 `sq_odette` 노드 `pay` 대화 sq_odette/pay |
| 실패 시 확인할 사항 | sq_feren 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/calledan.json:11`<br>`data/dialogues/sq_feren.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_feren](../04_Dialogue_Database/sq_feren.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## IT-059 예순 해 된 간장독을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-059 |
| 목적 | 예순 해 된 간장독을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `cr_asked` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=cr_asked --goto=48,106 --debug=1 --give=soy_crock` |
| 필요한 캐릭터·아이템 | 예순 해 된 간장독<br>[소지품: soy_crock] |
| 행동 | 간장독 할머니에게 말을 건다. |
| 대화 선택지 | wait → 1번 「(독을 자리에 내려놓는다)」 |
| 예상 결과 | wait 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 예순 해 된 간장독 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `denna_crock` 바르탄 영지 물체·장치 `denna_crock` |
| 실패 시 확인할 사항 | sq_denna 조건과 wait 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:49`<br>`data/dialogues/sq_denna.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_denna](../04_Dialogue_Database/sq_denna.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-060 예순 해 된 간장독을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-060 |
| 목적 | 예순 해 된 간장독을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `cr_asked` · 꺼져 있어야 할 깃발: `item:soy_crock` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=cr_asked --goto=48,106 --debug=1 --give=soy_crock` |
| 필요한 캐릭터·아이템 | 예순 해 된 간장독<br>[소지품: soy_dregs] |
| 행동 | 간장독 할머니에게 말을 건다. |
| 대화 선택지 | wait → 2번 「깨졌어요. 제 잘못이에요. 이만큼 남았어요.」 |
| 예상 결과 | wait 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 예순 해 된 간장독 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `denna_crock` 바르탄 영지 물체·장치 `denna_crock` |
| 실패 시 확인할 사항 | sq_denna 조건과 wait 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:49`<br>`data/dialogues/sq_denna.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_denna](../04_Dialogue_Database/sq_denna.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-061 예순 해 된 간장독을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-061 |
| 목적 | 예순 해 된 간장독을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `cr_asked` · 꺼져 있어야 할 깃발: `item:soy_crock` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=cr_asked --goto=48,106 --debug=1 --give=soy_crock` |
| 필요한 캐릭터·아이템 | 예순 해 된 간장독<br>[주문 보유: mending]<br>[소지품: soy_dregs] |
| 행동 | 간장독 할머니에게 말을 건다. |
| 대화 선택지 | wait → 3번 「(깨진 독을 이어 붙여 내놓는다) 한 번 깨졌었어요.」 |
| 예상 결과 | wait 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 예순 해 된 간장독 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `denna_crock` 바르탄 영지 물체·장치 `denna_crock` |
| 실패 시 확인할 사항 | sq_denna 조건과 wait 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:49`<br>`data/dialogues/sq_denna.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_denna](../04_Dialogue_Database/sq_denna.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-062 예순 해 된 간장독을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-062 |
| 목적 | 예순 해 된 간장독을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `cr_asked` · 꺼져 있어야 할 깃발: `item:soy_crock` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=cr_asked --goto=48,106 --debug=1 --give=soy_crock` |
| 필요한 캐릭터·아이템 | 예순 해 된 간장독<br>[소지품: plain_crock] |
| 행동 | 간장독 할머니에게 말을 건다. |
| 대화 선택지 | wait → 4번 「여기요. 그 독이에요. (다른 독을 내민다)」 (판정 기만(매력) DC 13 — 성공) |
| 예상 결과 | wait 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 예순 해 된 간장독 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `denna_crock` 바르탄 영지 물체·장치 `denna_crock` |
| 실패 시 확인할 사항 | sq_denna 조건과 wait 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:49`<br>`data/dialogues/sq_denna.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_denna](../04_Dialogue_Database/sq_denna.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-063 예순 해 된 간장독을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-063 |
| 목적 | 예순 해 된 간장독을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `cr_asked` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=cr_asked --goto=48,106 --debug=1 --give=soy_crock` |
| 필요한 캐릭터·아이템 | 예순 해 된 간장독<br>[소지품: soy_crock] |
| 행동 | 간장독 할머니에게 말을 건다. |
| 대화 선택지 | wait → 1번 「(독을 자리에 내려놓는다)」 |
| 예상 결과 | whole 노드에 닿는다: 「독이 자리에 꼭 맞습니다. 할머니가 뚜껑을 열고 새끼손가락을 넣었다가 입에 댑니다. 한참 아무 말도 하지 않습니다. 「[sad]…그대로네.[/s」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 예순 해 된 간장독 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `denna_crock` 바르탄 영지 물체·장치 `denna_crock` |
| 실패 시 확인할 사항 | sq_denna 조건과 whole 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:49`<br>`data/dialogues/sq_denna.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_denna](../04_Dialogue_Database/sq_denna.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-064 간장 한 국자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-064 |
| 목적 | 간장 한 국자을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `cr_asked` · 꺼져 있어야 할 깃발: `item:soy_crock` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=cr_asked --goto=48,106 --debug=1 --give=soy_dregs` |
| 필요한 캐릭터·아이템 | 간장 한 국자<br>[소지품: soy_dregs] |
| 행동 | 간장독 할머니에게 말을 건다. |
| 대화 선택지 | wait → 2번 「깨졌어요. 제 잘못이에요. 이만큼 남았어요.」 |
| 예상 결과 | wait 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 간장 한 국자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳:  |
| 실패 시 확인할 사항 | sq_denna 조건과 wait 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:49`<br>`data/dialogues/sq_denna.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_denna](../04_Dialogue_Database/sq_denna.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-065 간장 한 국자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-065 |
| 목적 | 간장 한 국자을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `cr_asked` · 꺼져 있어야 할 깃발: `item:soy_crock` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=cr_asked --goto=48,106 --debug=1 --give=soy_dregs` |
| 필요한 캐릭터·아이템 | 간장 한 국자<br>[주문 보유: mending]<br>[소지품: soy_dregs] |
| 행동 | 간장독 할머니에게 말을 건다. |
| 대화 선택지 | wait → 3번 「(깨진 독을 이어 붙여 내놓는다) 한 번 깨졌었어요.」 |
| 예상 결과 | wait 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 간장 한 국자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳:  |
| 실패 시 확인할 사항 | sq_denna 조건과 wait 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:49`<br>`data/dialogues/sq_denna.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_denna](../04_Dialogue_Database/sq_denna.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-066 간장 한 국자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-066 |
| 목적 | 간장 한 국자을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `cr_asked` · 꺼져 있어야 할 깃발: `item:soy_crock` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=cr_asked --goto=48,106 --debug=1 --give=soy_dregs` |
| 필요한 캐릭터·아이템 | 간장 한 국자<br>[소지품: soy_dregs]<br>[소지품: plain_crock] |
| 행동 | 간장독 할머니에게 말을 건다. |
| 대화 선택지 | wait → 2번 「깨졌어요. 제 잘못이에요. 이만큼 남았어요.」<br>honest → 1번 「이 독이면 될까요?」 |
| 예상 결과 | seed 노드에 닿는다: 「새 독의 바닥에 검은 한 국자가 고입니다. 할머니가 그 위로 소금물을 붓습니다. 「예순 해 뒤에 맛보러 와.」 농담인 줄 알았는데 웃지 않습니다」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 간장 한 국자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳:  |
| 실패 시 확인할 사항 | sq_denna 조건과 seed 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:49`<br>`data/dialogues/sq_denna.json:22` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_denna](../04_Dialogue_Database/sq_denna.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-067 간장 한 국자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-067 |
| 목적 | 간장 한 국자을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `cr_asked` · 꺼져 있어야 할 깃발: `item:soy_crock` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=cr_asked --goto=48,106 --debug=1 --give=soy_dregs` |
| 필요한 캐릭터·아이템 | 간장 한 국자<br>[주문 보유: mending]<br>[소지품: soy_dregs] |
| 행동 | 간장독 할머니에게 말을 건다. |
| 대화 선택지 | wait → 3번 「(깨진 독을 이어 붙여 내놓는다) 한 번 깨졌었어요.」 |
| 예상 결과 | mended 노드에 닿는다: 「할머니의 손가락이 이어 붙인 금을 따라갑니다. 「금이 어디로 갔는지 알겠네. 이쪽으로 떨어졌구나.」 한 국자 남은 간장을 도로 부으며 그가 말합」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 간장 한 국자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳:  |
| 실패 시 확인할 사항 | sq_denna 조건과 mended 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:49`<br>`data/dialogues/sq_denna.json:23` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_denna](../04_Dialogue_Database/sq_denna.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-068 간장 한 국자을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-068 |
| 목적 | 간장 한 국자을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `cr_asked` · 꺼져 있어야 할 깃발: `item:soy_crock` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=cr_asked --goto=48,106 --debug=1 --give=soy_dregs` |
| 필요한 캐릭터·아이템 | 간장 한 국자<br>[소지품: plain_crock]<br>[소지품: soy_dregs] |
| 행동 | 간장독 할머니에게 말을 건다. |
| 대화 선택지 | wait → 4번 「여기요. 그 독이에요. (다른 독을 내민다)」 (판정 기만(매력) DC 13 — 실패)<br>swap_no → 1번 「깨졌어요. 이만큼 남았어요.」 |
| 예상 결과 | swap_no 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 간장 한 국자 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳:  |
| 실패 시 확인할 사항 | sq_denna 조건과 swap_no 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:49`<br>`data/dialogues/sq_denna.json:25` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_denna](../04_Dialogue_Database/sq_denna.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-069 빈 독을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-069 |
| 목적 | 빈 독을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `cr_asked` · 꺼져 있어야 할 깃발: `item:soy_crock` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=cr_asked --goto=48,106 --debug=1 --give=plain_crock` |
| 필요한 캐릭터·아이템 | 빈 독<br>[소지품: plain_crock] |
| 행동 | 간장독 할머니에게 말을 건다. |
| 대화 선택지 | wait → 4번 「여기요. 그 독이에요. (다른 독을 내민다)」 (판정 기만(매력) DC 13 — 성공) |
| 예상 결과 | wait 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 빈 독 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `camp_crock` 바르탄 영지 물체·장치 `camp_crock` |
| 실패 시 확인할 사항 | sq_denna 조건과 wait 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:49`<br>`data/dialogues/sq_denna.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_denna](../04_Dialogue_Database/sq_denna.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-070 빈 독을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-070 |
| 목적 | 빈 독을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `cr_asked` · 꺼져 있어야 할 깃발: `item:soy_crock` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=cr_asked --goto=48,106 --debug=1 --give=plain_crock` |
| 필요한 캐릭터·아이템 | 빈 독<br>[소지품: soy_dregs]<br>[소지품: plain_crock] |
| 행동 | 간장독 할머니에게 말을 건다. |
| 대화 선택지 | wait → 2번 「깨졌어요. 제 잘못이에요. 이만큼 남았어요.」<br>honest → 1번 「이 독이면 될까요?」 |
| 예상 결과 | honest 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 빈 독 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `camp_crock` 바르탄 영지 물체·장치 `camp_crock` |
| 실패 시 확인할 사항 | sq_denna 조건과 honest 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:49`<br>`data/dialogues/sq_denna.json:20` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_denna](../04_Dialogue_Database/sq_denna.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-071 빈 독을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-071 |
| 목적 | 빈 독을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `cr_asked` · 꺼져 있어야 할 깃발: `item:soy_crock` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=cr_asked --goto=48,106 --debug=1 --give=plain_crock` |
| 필요한 캐릭터·아이템 | 빈 독<br>[소지품: soy_dregs]<br>[소지품: plain_crock] |
| 행동 | 간장독 할머니에게 말을 건다. |
| 대화 선택지 | wait → 2번 「깨졌어요. 제 잘못이에요. 이만큼 남았어요.」<br>honest → 1번 「이 독이면 될까요?」 |
| 예상 결과 | seed 노드에 닿는다: 「새 독의 바닥에 검은 한 국자가 고입니다. 할머니가 그 위로 소금물을 붓습니다. 「예순 해 뒤에 맛보러 와.」 농담인 줄 알았는데 웃지 않습니다」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 빈 독 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `camp_crock` 바르탄 영지 물체·장치 `camp_crock` |
| 실패 시 확인할 사항 | sq_denna 조건과 seed 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:49`<br>`data/dialogues/sq_denna.json:22` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_denna](../04_Dialogue_Database/sq_denna.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-072 빈 독을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-072 |
| 목적 | 빈 독을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `cr_asked` · 꺼져 있어야 할 깃발: `item:soy_crock` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=cr_asked --goto=48,106 --debug=1 --give=plain_crock` |
| 필요한 캐릭터·아이템 | 빈 독<br>[소지품: plain_crock] |
| 행동 | 간장독 할머니에게 말을 건다. |
| 대화 선택지 | wait → 4번 「여기요. 그 독이에요. (다른 독을 내민다)」 (판정 기만(매력) DC 13 — 성공) |
| 예상 결과 | swap_ok 노드에 닿는다: 「할머니가 새끼손가락을 넣었다가 입에 댑니다. 「…그래. [slow]이 맛이지.[/slow] 수고했다.」 당신이 돌아선 뒤에도 그는 오래 독을 들」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 빈 독 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `camp_crock` 바르탄 영지 물체·장치 `camp_crock` |
| 실패 시 확인할 사항 | sq_denna 조건과 swap_ok 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:49`<br>`data/dialogues/sq_denna.json:24` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_denna](../04_Dialogue_Database/sq_denna.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-073 빈 독을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-073 |
| 목적 | 빈 독을(를) 지니고 있을 때 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `cr_asked` · 꺼져 있어야 할 깃발: `item:soy_crock` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=cr_asked --goto=48,106 --debug=1 --give=plain_crock` |
| 필요한 캐릭터·아이템 | 빈 독<br>[소지품: plain_crock] |
| 행동 | 간장독 할머니에게 말을 건다. |
| 대화 선택지 | wait → 4번 「여기요. 그 독이에요. (다른 독을 내민다)」 (판정 기만(매력) DC 13 — 실패)<br>swap_no → 2번 「(독을 두고 도망치듯 나온다)」 |
| 예상 결과 | flee 노드에 닿는다: 「등 뒤에서 그가 말합니다. 「독은 고맙다.」 그 말이 제일 무겁습니다.」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 빈 독 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `camp_crock` 바르탄 영지 물체·장치 `camp_crock` |
| 실패 시 확인할 사항 | sq_denna 조건과 flee 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:49`<br>`data/dialogues/sq_denna.json:26` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_denna](../04_Dialogue_Database/sq_denna.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## IT-074 별쇠 못을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-074 |
| 목적 | 별쇠 못을(를) 지니고 있을 때 |
| 시작 조건 | 별배 무덤 · 켜져 있어야 할 깃발: `st_asked` |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --flags=st_asked --goto=28,40 --debug=1 --give=star_rivet` |
| 필요한 캐릭터·아이템 | 별쇠 못<br>[소지품: star_rivet] |
| 행동 | 별 줍는 노인에게 말을 건다. |
| 대화 선택지 | wait → 3번 「이거, 값이 꽤 나가던데요.」 |
| 예상 결과 | wait 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 별쇠 못 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `star_rivet_4` 별배 무덤 물체·장치 `star_rivet_4`; 물체·상자 `star_rivet_3` 별배 무덤 물체·장치 `star_rivet_3`; 물체·상자 `star_rivet_2` 별배 무덤 물체·장치 `star_rivet_2` |
| 실패 시 확인할 사항 | sq_osk 조건과 wait 노드의 효과를 본다 |
| 원본 | `data/maps/starwreck.json:29`<br>`data/dialogues/sq_osk.json:15` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_osk](../04_Dialogue_Database/sq_osk.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## IT-075 별쇠 못을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-075 |
| 목적 | 별쇠 못을(를) 지니고 있을 때 |
| 시작 조건 | 별배 무덤 · 켜져 있어야 할 깃발: `st_done`, `st_kept` |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --flags=st_done,st_kept --goto=28,40 --debug=1 --give=star_rivet` |
| 필요한 캐릭터·아이템 | 별쇠 못<br>[소지품: star_rivet*5] |
| 행동 | 별 줍는 노인에게 말을 건다. |
| 대화 선택지 | after_kept → 1번 「…이거, 가져가세요.」<br>count → 1번 「넷은 부러졌어요. 하나는… 빠졌고요.」 |
| 예상 결과 | truth 노드에 닿는다: 「노인이 그 하나를 집어 들고 엄지로 오래 문지릅니다. 「…왼쪽 셋째 줄. 그날 술을 마셨어. 딸이 태어난 날이라서.」 그가 고개를 끄덕입니다. 」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 별쇠 못 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `star_rivet_4` 별배 무덤 물체·장치 `star_rivet_4`; 물체·상자 `star_rivet_3` 별배 무덤 물체·장치 `star_rivet_3`; 물체·상자 `star_rivet_2` 별배 무덤 물체·장치 `star_rivet_2` |
| 실패 시 확인할 사항 | sq_osk 조건과 truth 노드의 효과를 본다 |
| 원본 | `data/maps/starwreck.json:29`<br>`data/dialogues/sq_osk.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_osk](../04_Dialogue_Database/sq_osk.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## IT-076 별쇠 못을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-076 |
| 목적 | 별쇠 못을(를) 지니고 있을 때 |
| 시작 조건 | 별배 무덤 · 켜져 있어야 할 깃발: `st_done`, `st_kept` |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --flags=st_done,st_kept --goto=28,40 --debug=1 --give=star_rivet` |
| 필요한 캐릭터·아이템 | 별쇠 못<br>[소지품: star_rivet*5] |
| 행동 | 별 줍는 노인에게 말을 건다. |
| 대화 선택지 | after_kept → 1번 「…이거, 가져가세요.」<br>count → 3번 「하나가 빠졌어요. 하지만 넷이 먼저 부러졌어요. 하나로는 못 버텨요.」 (판정 조사(지능) DC 13 — 성공) |
| 예상 결과 | proof 노드에 닿는다: 「당신은 못을 순서대로 늘어놓습니다. 부러진 넷의 단면은 녹이 슬었고, 빠진 하나의 구멍 자리는 깨끗합니다. 넷이 먼저였습니다. 노인이 그 순서를」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 별쇠 못 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `star_rivet_4` 별배 무덤 물체·장치 `star_rivet_4`; 물체·상자 `star_rivet_3` 별배 무덤 물체·장치 `star_rivet_3`; 물체·상자 `star_rivet_2` 별배 무덤 물체·장치 `star_rivet_2` |
| 실패 시 확인할 사항 | sq_osk 조건과 proof 노드의 효과를 본다 |
| 원본 | `data/maps/starwreck.json:29`<br>`data/dialogues/sq_osk.json:20` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_osk](../04_Dialogue_Database/sq_osk.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## IT-077 별쇠 못을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-077 |
| 목적 | 별쇠 못을(를) 지니고 있을 때 |
| 시작 조건 | 별배 무덤 · 켜져 있어야 할 깃발: `st_done`, `st_kept` |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --flags=st_done,st_kept --goto=28,40 --debug=1 --give=star_rivet` |
| 필요한 캐릭터·아이템 | 별쇠 못<br>[소지품: star_rivet*5] |
| 행동 | 별 줍는 노인에게 말을 건다. |
| 대화 선택지 | after_kept → 1번 「…이거, 가져가세요.」<br>count → 2번 「다섯 다 부러졌어요. 하늘이 그런 거예요.」 (판정 기만(매력) DC 12 — 성공) |
| 예상 결과 | lie 노드에 닿는다: 「노인이 길게 숨을 내쉽니다. 「하늘이 그랬군.」 그가 못을 받아 하나씩 주머니에 넣습니다. 멀쩡한 하나에서 손이 멈춥니다. 아주 잠깐입니다. 「」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 별쇠 못 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `star_rivet_4` 별배 무덤 물체·장치 `star_rivet_4`; 물체·상자 `star_rivet_3` 별배 무덤 물체·장치 `star_rivet_3`; 물체·상자 `star_rivet_2` 별배 무덤 물체·장치 `star_rivet_2` |
| 실패 시 확인할 사항 | sq_osk 조건과 lie 노드의 효과를 본다 |
| 원본 | `data/maps/starwreck.json:29`<br>`data/dialogues/sq_osk.json:21` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sq_osk](../04_Dialogue_Database/sq_osk.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## IT-078 첫 시간을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-078 |
| 목적 | 첫 시간을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: `lm_share`, `lm_first_hour` · 꺼져 있어야 할 깃발: `lm_market_freed`, `lm_sand_burned`, `lm_uprising`, `lm_heist_returned`, `lm_heist_sold` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=lm_share,lm_first_hour --goto=67,30 --debug=1 --give=first_hour` |
| 필요한 캐릭터·아이템 | 첫 시간 |
| 행동 | 조합장 살로메 바인에게 말을 건다. |
| 대화 선택지 | partner → 2번 「(첫 시간 반지를 내려놓는다)」<br>giveback → 1번 「(받는다)」 |
| 예상 결과 | giveback 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 첫 시간 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `lm_ring_talk` 노드 `start` 선택지 1 대화 lm_ring_talk/start 선택지 1 |
| 실패 시 확인할 사항 | lm_salome 조건과 giveback 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:238`<br>`data/dialogues/lm_salome.json:54` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_salome](../04_Dialogue_Database/lm_salome.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-079 첫 시간을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-079 |
| 목적 | 첫 시간을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: `lm_first_hour` · 꺼져 있어야 할 깃발: `lm_heist_returned`, `lm_trick_gone`, `lm_heist_sold` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=lm_first_hour --goto=49,61 --debug=1 --give=first_hour` |
| 필요한 캐릭터·아이템 | 첫 시간 |
| 행동 | 거간꾼 트릭에게 말을 건다. |
| 대화 선택지 | ring → 2번 「(반지를 건넨다)」<br>given → 1번 「(골목을 떠난다)」 |
| 예상 결과 | given 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 첫 시간 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `lm_ring_talk` 노드 `start` 선택지 1 대화 lm_ring_talk/start 선택지 1 |
| 실패 시 확인할 사항 | lm_trick 조건과 given 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:289`<br>`data/dialogues/lm_trick.json:18` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_trick](../04_Dialogue_Database/lm_trick.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-080 첫 시간을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-080 |
| 목적 | 첫 시간을(를) 지니고 있을 때 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: `lm_first_hour` · 꺼져 있어야 할 깃발: `lm_heist_returned`, `lm_trick_gone`, `lm_heist_sold` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=lm_first_hour --goto=49,61 --debug=1 --give=first_hour` |
| 필요한 캐릭터·아이템 | 첫 시간 |
| 행동 | 거간꾼 트릭에게 말을 건다. |
| 대화 선택지 | ring → 1번 「도둑한테 할머니라. 지어낸 얘기죠?」 (판정 통찰(지혜) DC 13 — 성공)<br>true → 1번 「(반지를 건넨다) 돈은 됐어요.」<br>gift → 1번 「(받는다)」 |
| 예상 결과 | gift 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 첫 시간 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `lm_ring_talk` 노드 `start` 선택지 1 대화 lm_ring_talk/start 선택지 1 |
| 실패 시 확인할 사항 | lm_trick 조건과 gift 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:289`<br>`data/dialogues/lm_trick.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_trick](../04_Dialogue_Database/lm_trick.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-081 로엔의 판결문을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-081 |
| 목적 | 로엔의 판결문을(를) 지니고 있을 때 |
| 시작 조건 | 빛 없는 옥 · 켜져 있어야 할 깃발: `lg_verdict` · 꺼져 있어야 할 깃발: `lg_gate_up`, `dead_lg_bask`, `lg_judge_free` |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=9 --create=0 --flags=lg_verdict --goto=170,6 --debug=1 --give=roens_verdict` |
| 필요한 캐릭터·아이템 | 로엔의 판결문 |
| 행동 | 간수장 바스크에게 말을 건다. |
| 대화 선택지 | greet → 2번 「죄수들을 데려가겠어.」<br>terms → 2번 「(완성된 판결문을 꺼낸다) 끝까지 다 쓰인 거야. 오백 내놔.」<br>sell_full → 1번 「(돈을 챙긴다)」 |
| 예상 결과 | sell_full 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 로엔의 판결문 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 대화 `lg_roen` 노드 `stays` 선택지 1 대화 lg_roen/stays 선택지 1 |
| 실패 시 확인할 사항 | lg_bask 조건과 sell_full 노드의 효과를 본다 |
| 원본 | `data/maps/lightless_gaol.json:346`<br>`data/dialogues/lg_bask.json:40` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lg_bask](../04_Dialogue_Database/lg_bask.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-082 감방 열쇠 뭉치(으)로 drain_wicket 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-082 |
| 목적 | 감방 열쇠 뭉치(으)로 drain_wicket 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=9 --create=0 --goto=49,34 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `drain_wicket`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:437` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-083 감방 열쇠 뭉치(으)로 cell_havel 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-083 |
| 목적 | 감방 열쇠 뭉치(으)로 cell_havel 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=9 --create=0 --goto=20,9 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `cell_havel`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1007` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-084 감방 열쇠 뭉치(으)로 cell_siena 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-084 |
| 목적 | 감방 열쇠 뭉치(으)로 cell_siena 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=9 --create=0 --goto=25,9 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `cell_siena`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1018` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-085 감방 열쇠 뭉치(으)로 cell_empty 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-085 |
| 목적 | 감방 열쇠 뭉치(으)로 cell_empty 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=9 --create=0 --goto=30,9 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `cell_empty`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1029` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-086 감방 열쇠 뭉치(으)로 cell_pavel 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-086 |
| 목적 | 감방 열쇠 뭉치(으)로 cell_pavel 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=9 --create=0 --goto=35,9 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `cell_pavel`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1040` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-087 감방 열쇠 뭉치(으)로 cell_miro 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-087 |
| 목적 | 감방 열쇠 뭉치(으)로 cell_miro 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=9 --create=0 --goto=40,9 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `cell_miro`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1051` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-088 감방 열쇠 뭉치(으)로 store_door 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-088 |
| 목적 | 감방 열쇠 뭉치(으)로 store_door 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=9 --create=0 --goto=38,18 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `store_door`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1072` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-089 감방 열쇠 뭉치(으)로 question_door 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-089 |
| 목적 | 감방 열쇠 뭉치(으)로 question_door 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=9 --create=0 --goto=156,10 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `question_door`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1398` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-090 감방 열쇠 뭉치(으)로 deep_door 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-090 |
| 목적 | 감방 열쇠 뭉치(으)로 deep_door 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=9 --create=0 --goto=218,19 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `deep_door`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1602` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-091 별심장 조각을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-091 |
| 목적 | 별심장 조각을(를) 지니고 있을 때 |
| 시작 조건 | 별배 무덤 · 켜져 있어야 할 깃발: `sw_heart_broken` · 꺼져 있어야 할 깃발: `dead_madi`, `sw_shard_sold` |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --flags=sw_heart_broken --goto=29,38 --debug=1 --give=starheart_shard` |
| 필요한 캐릭터·아이템 | 별심장 조각 |
| 행동 | 유리 줍는 마디에게 말을 건다. |
| 대화 선택지 | greet → 4번 「(별심장 조각을 내민다) 이거, 살래요? (금화 400)」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 별심장 조각 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `starheart` 별배 무덤 물체·장치 `starheart`; 대화 `sw_ain` 노드 `isern` 선택지 1 대화 sw_ain/isern 선택지 1 |
| 실패 시 확인할 사항 | sw_madi 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/starwreck.json:60`<br>`data/dialogues/sw_madi.json:12` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sw_madi](../04_Dialogue_Database/sw_madi.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## IT-092 별심장 조각을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-092 |
| 목적 | 별심장 조각을(를) 지니고 있을 때 |
| 시작 조건 | 별배 무덤 · 켜져 있어야 할 깃발: `sw_madi_offer`, `sw_heart_broken` · 꺼져 있어야 할 깃발: `dead_madi`, `sw_shard_sold` |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --flags=sw_madi_offer,sw_heart_broken --goto=29,38 --debug=1 --give=starheart_shard` |
| 필요한 캐릭터·아이템 | 별심장 조각 |
| 행동 | 유리 줍는 마디에게 말을 건다. |
| 대화 선택지 | waiting → 1번 「(별심장 조각을 내민다) 이거, 살래요? (금화 400)」 |
| 예상 결과 | waiting 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 별심장 조각 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `starheart` 별배 무덤 물체·장치 `starheart`; 대화 `sw_ain` 노드 `isern` 선택지 1 대화 sw_ain/isern 선택지 1 |
| 실패 시 확인할 사항 | sw_madi 조건과 waiting 노드의 효과를 본다 |
| 원본 | `data/maps/starwreck.json:60`<br>`data/dialogues/sw_madi.json:198` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sw_madi](../04_Dialogue_Database/sw_madi.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## IT-093 이렌 콜의 쪽지을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-093 |
| 목적 | 이렌 콜의 쪽지을(를) 지니고 있을 때 |
| 시작 조건 | 별배 무덤 · 켜져 있어야 할 깃발: `sw_ain_ashore`, `sw_survivors` · 꺼져 있어야 할 깃발: `dead_ain`, `sw_note_given` |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --flags=sw_ain_ashore,sw_survivors --goto=37,41 --debug=1 --give=kols_letter` |
| 필요한 캐릭터·아이템 | 이렌 콜의 쪽지 |
| 행동 | 항해사 아인에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(이렌의 쪽지를 건넨다)」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 이렌 콜의 쪽지 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `camp_cache`(잠김 DC 15) 별배 무덤 물체·장치 `camp_cache` |
| 실패 시 확인할 사항 | sw_ain_camp 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/starwreck.json:107`<br>`data/dialogues/sw_ain_camp.json:9` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sw_ain_camp](../04_Dialogue_Database/sw_ain_camp.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

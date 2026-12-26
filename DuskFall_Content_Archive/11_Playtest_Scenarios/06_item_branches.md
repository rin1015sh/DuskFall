# 아이템에 따른 분기

시험 23개.

## IT-001 보급 꾸러미을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-001 |
| 목적 | 보급 꾸러미을(를) 지니고 있을 때 |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: `bell_5`, `act1_refugees_saved` · 꺼져 있어야 할 깃발: `dead_halda`, `halda_fed` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=bell_5,act1_refugees_saved --goto=58,78 --debug=1 --give=supply_pack` |
| 필요한 캐릭터·아이템 | 보급 꾸러미<br>[소지품: supply_pack] |
| 행동 | 할다에게 말을 건다. |
| 대화 선택지 | greet → 3번 「(가진 보급품을 나눈다)」 |
| 예상 결과 | greet 노드에 닿는다<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 보급 꾸러미 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `arbor_chest` 호박 정원 물체·장치 `arbor_chest`; 물체·상자 `inn_stores` 왕도 칼레단 물체·장치 `inn_stores`; 물체·상자 `dam_crate` 종골 물체·장치 `dam_crate` |
| 실패 시 확인할 사항 | calledan_halda 조건과 greet 노드의 효과를 본다 |
| 원본 | `data/maps/calledan.json:1495`<br>`data/dialogues/calledan_halda.json:13` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [calledan_halda](../04_Dialogue_Database/calledan_halda.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## IT-002 꿀 햄을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-002 |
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

## IT-003 꿀 햄을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-003 |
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

## IT-004 꿀 햄을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-004 |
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

## IT-005 간수의 열쇠 꾸러미(으)로 cell_a 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-005 |
| 목적 | 간수의 열쇠 꾸러미(으)로 cell_a 열기 |
| 시작 조건 | 초소 지하 감방 |
| 빠른 시작 | `godot --path . -- --map=tithe_cells --level=1 --create=0 --goto=4,6 --debug=1 --give=tc_ring` |
| 필요한 캐릭터·아이템 | 간수의 열쇠 꾸러미 |
| 행동 | `cell_a`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_hook` 초소 지하 감방 물체·장치 `key_hook` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/tithe_cells.json:293` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [간수의 열쇠 꾸러미](../07_Item_and_Equipment_Database/item_misc.md#tc_ring), [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |

## IT-006 간수의 열쇠 꾸러미(으)로 belongings_door 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-006 |
| 목적 | 간수의 열쇠 꾸러미(으)로 belongings_door 열기 |
| 시작 조건 | 초소 지하 감방 |
| 빠른 시작 | `godot --path . -- --map=tithe_cells --level=1 --create=0 --goto=6,10 --debug=1 --give=tc_ring` |
| 필요한 캐릭터·아이템 | 간수의 열쇠 꾸러미 |
| 행동 | `belongings_door`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_hook` 초소 지하 감방 물체·장치 `key_hook` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/tithe_cells.json:324` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [간수의 열쇠 꾸러미](../07_Item_and_Equipment_Database/item_misc.md#tc_ring), [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |

## IT-007 새벽 조각을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-007 |
| 목적 | 새벽 조각을(를) 지니고 있을 때 |
| 시작 조건 | 일곱째 관문 · 켜져 있어야 할 깃발: `seventh_anchor_cut`, `has_dawn_shard` · 꺼져 있어야 할 깃발: `torvan_daughter_woken` |
| 빠른 시작 | `godot --path . -- --load=talk_10_seventh_gate --flags=seventh_anchor_cut,has_dawn_shard --debug=1 --give=dawn_shard` |
| 필요한 캐릭터·아이템 | 새벽 조각<br>토르방 하르크이(가) 파티에 있어야 한다 |
| 행동 | 구역 진입: 일곱째 관문 구역 「일곱째 관문 광장」(`square`) · 필요한 인물 `torvan` · 조건이 맞는 동안 되풀이 · 우선순위 6. |
| 대화 선택지 | greet → 2번 「새벽 조각이 있어요. 지금 깨울 수 있어요.」 |
| 예상 결과 | shard 노드에 닿는다: 「[gold]새벽 조각[/gold]이 당신 손안에서 부서집니다. 거기서 나온 빛이 물처럼 흘러, 아이의 뻗은 손끝에서 팔로, 팔에서 뺨으로 번져 」<br>같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다 |
| 확인할 월드 상태 | 소지품에서 새벽 조각 하나가 줄어드는지 본다 |
| 후속 콘텐츠 | 얻는 곳: 살펴보기 「유리 흙」 성공 호박 평원 살펴보기 유리 흙 `fallen_sunshard`; 대화 `marok_camp` 노드 `truce` 대화 marok_camp/truce |
| 실패 시 확인할 사항 | torvan_rine 조건과 shard 노드의 효과를 본다 |
| 원본 | `data/dialogues/torvan_rine.json:19`<br>`data/dialogues/torvan_rine.json:99` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [torvan_rine](../04_Dialogue_Database/torvan_rine.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |

## IT-008 새벽 조각을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-008 |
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
| 원본 | `data/maps/seventh_gate.json:845`<br>`data/dialogues/torvan_rine_alone.json:62` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [torvan_rine_alone](../04_Dialogue_Database/torvan_rine_alone.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |

## IT-009 첫 시간을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-009 |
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
| 원본 | `data/maps/lent_market.json:29`<br>`data/dialogues/lm_salome.json:53` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_salome](../04_Dialogue_Database/lm_salome.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-010 첫 시간을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-010 |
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
| 원본 | `data/maps/lent_market.json:57`<br>`data/dialogues/lm_trick.json:18` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_trick](../04_Dialogue_Database/lm_trick.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-011 첫 시간을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-011 |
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
| 원본 | `data/maps/lent_market.json:57`<br>`data/dialogues/lm_trick.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_trick](../04_Dialogue_Database/lm_trick.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## IT-012 로엔의 판결문을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-012 |
| 목적 | 로엔의 판결문을(를) 지니고 있을 때 |
| 시작 조건 | 빛 없는 옥 · 켜져 있어야 할 깃발: `lg_verdict` · 꺼져 있어야 할 깃발: `lg_gate_up`, `dead_lg_bask`, `lg_judge_free` |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --flags=lg_verdict --goto=170,6 --debug=1 --give=roens_verdict` |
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

## IT-013 감방 열쇠 뭉치(으)로 drain_wicket 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-013 |
| 목적 | 감방 열쇠 뭉치(으)로 drain_wicket 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --goto=49,34 --debug=1 --give=lg_cell_keys` |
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

## IT-014 감방 열쇠 뭉치(으)로 cell_havel 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-014 |
| 목적 | 감방 열쇠 뭉치(으)로 cell_havel 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --goto=20,9 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `cell_havel`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1072` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-015 감방 열쇠 뭉치(으)로 cell_siena 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-015 |
| 목적 | 감방 열쇠 뭉치(으)로 cell_siena 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --goto=25,9 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `cell_siena`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1083` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-016 감방 열쇠 뭉치(으)로 cell_empty 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-016 |
| 목적 | 감방 열쇠 뭉치(으)로 cell_empty 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --goto=30,9 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `cell_empty`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1094` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-017 감방 열쇠 뭉치(으)로 cell_pavel 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-017 |
| 목적 | 감방 열쇠 뭉치(으)로 cell_pavel 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --goto=35,9 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `cell_pavel`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1105` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-018 감방 열쇠 뭉치(으)로 cell_miro 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-018 |
| 목적 | 감방 열쇠 뭉치(으)로 cell_miro 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --goto=40,9 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `cell_miro`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1116` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-019 감방 열쇠 뭉치(으)로 store_door 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-019 |
| 목적 | 감방 열쇠 뭉치(으)로 store_door 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --goto=38,18 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `store_door`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1137` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-020 감방 열쇠 뭉치(으)로 question_door 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-020 |
| 목적 | 감방 열쇠 뭉치(으)로 question_door 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --goto=156,10 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `question_door`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1463` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-021 감방 열쇠 뭉치(으)로 deep_door 열기

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-021 |
| 목적 | 감방 열쇠 뭉치(으)로 deep_door 열기 |
| 시작 조건 | 빛 없는 옥 |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --goto=218,19 --debug=1 --give=lg_cell_keys` |
| 필요한 캐릭터·아이템 | 감방 열쇠 뭉치 |
| 행동 | `deep_door`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다. |
| 대화 선택지 | 없음 |
| 예상 결과 | 지니면 판정 없이 열린다<br>없으면 자물쇠 판정이나 부수기를 해야 한다 |
| 확인할 월드 상태 | 칸이 열린다 |
| 후속 콘텐츠 | 얻는 곳: 물체·상자 `key_board` 빛 없는 옥 물체·장치 `key_board` |
| 실패 시 확인할 사항 | 맵 데이터의 `lock.key`를 본다 |
| 원본 | `data/maps/lightless_gaol.json:1667` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## IT-022 별심장 조각을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-022 |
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
| 원본 | `data/maps/starwreck.json:48`<br>`data/dialogues/sw_madi.json:9` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sw_madi](../04_Dialogue_Database/sw_madi.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## IT-023 이렌 콜의 쪽지을(를) 지니고 있을 때

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | IT-023 |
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
| 원본 | `data/maps/starwreck.json:95`<br>`data/dialogues/sw_ain_camp.json:9` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sw_ain_camp](../04_Dialogue_Database/sw_ain_camp.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

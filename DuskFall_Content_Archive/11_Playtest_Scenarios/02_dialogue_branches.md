# 주요 대화 분기

시험 64개.

## DB-001 십일조의 밤: 피난민: act1_refugees_saved

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-001 |
| 목적 | 십일조의 밤: 피난민: act1_refugees_saved |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `act1_refugees_saved`, `act1_refugees_given`, `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --recruit=leonic --goto=108,94 --debug=1` |
| 필요한 캐릭터·아이템 | 레오닉 바르탄이(가) 파티에 있어야 한다 |
| 행동 | 오드릭 바르탄에게 말을 건다. |
| 대화 선택지 | greet → 4번 「[레오닉] (레오닉이 앞으로 나선다)」<br>leonic → 1번 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 (판정 설득(매력) DC 12 — 성공) |
| 예상 결과 | leonic_defy 노드에 닿는다: 「레오닉이 모자를 벗습니다. 숨겨 온 뿔이 드러나자 경비병 몇이 눈을 피합니다. 레오닉: 「[stern]경비대. [drop]줄을 푸십시오.[/dr」 |
| 확인할 월드 상태 | `act1_refugees_saved` 켜짐 |
| 후속 콘텐츠 | 대화 [border_threshold](../04_Dialogue_Database/border_threshold.md) — 구역 진입 대화 조건<br>대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md) — 시작 노드 갈림(seventy)<br>대화 [calledan_odric/lost](../04_Dialogue_Database/calledan_odric.md#node-lost) 선택지 1 — 선택지 조건<br>대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [eve_of_border](../04_Dialogue_Database/eve_of_border.md) — 긴 휴식 장면 조건<br>꺼짐: 대화 [tithe_night](../04_Dialogue_Database/tithe_night.md) — 구역 진입 대화 조건<br>그 밖의 28곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | tithe_night 조건과 leonic_defy 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:403`<br>`data/dialogues/tithe_night.json:31` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→leonic→leonic_defy |
| 관련 문서 | [tithe_night](../04_Dialogue_Database/tithe_night.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## DB-002 십일조의 밤: 피난민: act1_refugees_saved

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-002 |
| 목적 | 십일조의 밤: 피난민: act1_refugees_saved |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `act1_refugees_saved`, `act1_refugees_given`, `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --goto=108,94 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 오드릭 바르탄에게 말을 건다. |
| 대화 선택지 | greet → 1번 「한 명만 골라서 물어봐도 돼요? 가고 싶으냐고.」<br>want → 1번 「그 셈에 당신 이름은 안 들어 있네요.」<br>decide → 1번 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지키는 걸로요.」 (판정 설득(매력) DC 18 — 성공) |
| 예상 결과 | stand_down 노드에 닿는다: 「오드릭은 줄 선 사람들을 입속으로 세어 나가다가 그만둡니다. 「[stern]…일 년이오. 일 년 안에 다른 길을 가져오시오. 못 가져오면, 그때」 |
| 확인할 월드 상태 | `act1_refugees_saved` 켜짐 |
| 후속 콘텐츠 | 대화 [border_threshold](../04_Dialogue_Database/border_threshold.md) — 구역 진입 대화 조건<br>대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md) — 시작 노드 갈림(seventy)<br>대화 [calledan_odric/lost](../04_Dialogue_Database/calledan_odric.md#node-lost) 선택지 1 — 선택지 조건<br>대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [eve_of_border](../04_Dialogue_Database/eve_of_border.md) — 긴 휴식 장면 조건<br>꺼짐: 대화 [tithe_night](../04_Dialogue_Database/tithe_night.md) — 구역 진입 대화 조건<br>그 밖의 28곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | tithe_night 조건과 stand_down 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:403`<br>`data/dialogues/tithe_night.json:49` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→want→decide→stand_down |
| 관련 문서 | [tithe_night](../04_Dialogue_Database/tithe_night.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## DB-003 십일조의 밤: 피난민: act1_refugees_saved

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-003 |
| 목적 | 십일조의 밤: 피난민: act1_refugees_saved |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `act1_refugees_saved`, `act1_refugees_given`, `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --goto=108,94 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 오드릭 바르탄에게 말을 건다.<br>이어지는 전투에서 이긴다.<br>상대는 HP 25%에서 물러난다(`odric_yielded, act1_refugees_saved`). 죽어야 켜지는 깃발은 그 HP에 닿기 전에 한 번에 쓰러뜨려야 확인된다. |
| 대화 선택지 | greet → 6번 「그 줄 풀어. 두 번 말 안 해.」 |
| 예상 결과 | fight 노드에 닿는다: 「「[stern]일 년 치를 여기서 잃을 수는 없소. [b]경비대![/b][/stern]」 오드릭이 뒤로 물러서며 덧붙입니다. 이 와중에도 줄 선」<br>전투가 시작된다 |
| 확인할 월드 상태 | `act1_refugees_saved` 켜짐 |
| 후속 콘텐츠 | 대화 [border_threshold](../04_Dialogue_Database/border_threshold.md) — 구역 진입 대화 조건<br>대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md) — 시작 노드 갈림(seventy)<br>대화 [calledan_odric/lost](../04_Dialogue_Database/calledan_odric.md#node-lost) 선택지 1 — 선택지 조건<br>대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [eve_of_border](../04_Dialogue_Database/eve_of_border.md) — 긴 휴식 장면 조건<br>꺼짐: 대화 [tithe_night](../04_Dialogue_Database/tithe_night.md) — 구역 진입 대화 조건<br>그 밖의 28곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | tithe_night 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:403`<br>`data/dialogues/tithe_night.json:51` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→fight (전투는 시작까지) |
| 관련 문서 | [tithe_night](../04_Dialogue_Database/tithe_night.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## DB-004 십일조의 밤: 피난민: act1_refugees_given

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-004 |
| 목적 | 십일조의 밤: 피난민: act1_refugees_given |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `act1_refugees_saved`, `act1_refugees_given`, `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --goto=108,94 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 오드릭 바르탄에게 말을 건다. |
| 대화 선택지 | greet → 5번 「마침 손이 비네요. 호송 일, 값은 얼마예요?」<br>help → 1번 「좋아요. 이백에 하죠.」 |
| 예상 결과 | given 노드에 닿는다: 「줄이 움직이기 시작합니다. 한 여자가 지나가면서 당신의 얼굴을 빤히 봅니다. 외워 두려는 것 같습니다. [slow]그러고는 앞을 봅니다.[/sl」 |
| 확인할 월드 상태 | `act1_refugees_given` 켜짐 |
| 후속 콘텐츠 | 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 2 — 선택지 조건<br>대화 [border_threshold](../04_Dialogue_Database/border_threshold.md) — 구역 진입 대화 조건<br>대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md) — 시작 노드 갈림(thanks)<br>대화 [camp_bruna_act1/greet](../04_Dialogue_Database/camp_bruna_act1.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [eve_of_border](../04_Dialogue_Database/eve_of_border.md) — 긴 휴식 장면 조건<br>그 밖의 40곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | tithe_night 조건과 given 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:403`<br>`data/dialogues/tithe_night.json:48` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→help→given |
| 관련 문서 | [tithe_night](../04_Dialogue_Database/tithe_night.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## DB-005 십일조의 밤: 피난민: act1_odric_blackmailed

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-005 |
| 목적 | 십일조의 밤: 피난민: act1_odric_blackmailed |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `tithe_ledger_found` · 꺼져 있어야 할 깃발: `act1_refugees_saved`, `act1_refugees_given`, `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=tithe_ledger_found --goto=108,94 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 오드릭 바르탄에게 말을 건다. |
| 대화 선택지 | greet → 1번 「한 명만 골라서 물어봐도 돼요? 가고 싶으냐고.」<br>want → 1번 「그 셈에 당신 이름은 안 들어 있네요.」<br>decide → 2번 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」 (판정 위협(매력) DC 14 — 성공) |
| 예상 결과 | blackmail 노드에 닿는다: 「오드릭의 얼굴이 하얗게 질립니다. 「…[tremble]무엇을 원하시오.[/tremble]」 당신의 요구를 다 듣고 나서야 그는 다시 셈을 하기 」 |
| 확인할 월드 상태 | `act1_odric_blackmailed` 켜짐 |
| 후속 콘텐츠 | 대화 [border_threshold](../04_Dialogue_Database/border_threshold.md) — 구역 진입 대화 조건<br>대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md) — 시작 노드 갈림(ledger)<br>대화 [debt_collector](../04_Dialogue_Database/debt_collector.md) — 구역 진입 대화 조건<br>대화 [eve_of_border](../04_Dialogue_Database/eve_of_border.md) — 긴 휴식 장면 조건<br>대화 [eve_of_border/greet](../04_Dialogue_Database/eve_of_border.md#node-greet) 선택지 3 — 선택지 조건<br>꺼짐: 대화 [isern_observatory_door](../04_Dialogue_Database/isern_observatory_door.md) — 구역 진입 대화 조건<br>그 밖의 33곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | tithe_night 조건과 blackmail 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:403`<br>`data/dialogues/tithe_night.json:50` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→want→decide→blackmail |
| 관련 문서 | [tithe_night](../04_Dialogue_Database/tithe_night.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## DB-006 회색귀 골짜기: 고블린: goblins_resettled

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-006 |
| 목적 | 회색귀 골짜기: 고블린: goblins_resettled |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=30,41 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이야기꾼 니브에게 말을 건다. |
| 대화 선택지 | greet → 5번 「남쪽에 불탄 농가가 비어 있어요. 거기라면 살 수 있을 거예요.」 (판정 설득(매력) DC 15 — 성공) |
| 예상 결과 | resettle 노드에 닿는다: 「「[wary]…지붕이 있나? 땅 밑에 그늘이 있나?[/wary]」 니브가 아기들 머릿수를 셉니다. 빠뜨린 아이가 있을까 봐 처음부터 한 번 더 」 |
| 확인할 월드 상태 | `goblins_resettled` 켜짐 |
| 후속 콘텐츠 | 대화 [calledan_inn_halda/greet](../04_Dialogue_Database/calledan_inn_halda.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [calledan_inn_merchant/greet](../04_Dialogue_Database/calledan_inn_merchant.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [calledan_inn_orel/greet](../04_Dialogue_Database/calledan_inn_orel.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md) — 시작 노드 갈림(settled)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [고블린 전사](../03_NPC_Database/_groups.md#ashbrook_valefarm_settler_a)(`farm_settler_a`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [고블린 전사](../03_NPC_Database/_groups.md#ashbrook_valefarm_settler_a)(`farm_settler_b`) — 인물·적 등장 조건<br>그 밖의 7곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | greyear_hollow 조건과 resettle 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:86`<br>`data/dialogues/greyear_hollow.json:35` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→resettle |
| 관련 문서 | [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## DB-007 회색귀 골짜기: 고블린: goblins_sold

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-007 |
| 목적 | 회색귀 골짜기: 고블린: goblins_sold |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `vartan_recruiter_met` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=vartan_recruiter_met --goto=30,41 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이야기꾼 니브에게 말을 건다. |
| 대화 선택지 | greet → 7번 「바르탄 영주가 일꾼을 구한대요. 밥은 준다던데요.」<br>sold_offer → 1번 「사슬은 없어요. 일하면 밥이 나오고요.」 (판정 기만(매력) DC 12 — 성공) |
| 예상 결과 | sold 노드에 닿는다: 「「좋다. 아기들이 먹을 수 있다면.」 니브가 무리를 이끌고 동쪽 길로 떠납니다. 길 저편에서 감독관 브렉이 이쪽으로 손을 흔들고 있습니다.」 |
| 확인할 월드 상태 | `goblins_sold` 켜짐 |
| 후속 콘텐츠 | 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 3 — 선택지 조건<br>대화 [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md) — 시작 노드 갈림(settled)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 살펴보기 줄 끝의 작은 형체들 `greyears_frozen` — 살펴보기 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [사슬에 묶인 회색귀](../03_NPC_Database/_groups.md#vartan_marchchained_greyear_0)(`chained_greyear_0`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [사슬에 묶인 회색귀](../03_NPC_Database/_groups.md#vartan_marchchained_greyear_0)(`chained_greyear_1`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [사슬에 묶인 회색귀](../03_NPC_Database/_groups.md#vartan_marchchained_greyear_0)(`chained_greyear_2`) — 인물·적 등장 조건<br>그 밖의 4곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | greyear_hollow 조건과 sold 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:86`<br>`data/dialogues/greyear_hollow.json:44` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→sold_offer→sold |
| 관련 문서 | [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## DB-008 회색귀 골짜기: 고블린: goblins_scattered

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-008 |
| 목적 | 회색귀 골짜기: 고블린: goblins_scattered |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=30,41 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이야기꾼 니브에게 말을 건다. |
| 대화 선택지 | greet → 8번 「이 골짜기에서 나가. 지금 당장.」 (판정 위협(매력) DC 14 — 성공) |
| 예상 결과 | scatter 노드에 닿는다: 「「일어나라, 아기들. 다 아는 이야기지.」 고블린들이 짐을 챙겨 능선 너머로 뿔뿔이 흩어집니다. 맨 뒤에 가던 니브가 당신을 돌아봅니다. 「[s」 |
| 확인할 월드 상태 | `goblins_scattered` 켜짐 |
| 후속 콘텐츠 | 대화 [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md) — 시작 노드 갈림(settled)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_0`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_1`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_2`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_3`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 굶어 쓰러진 자리 `starved_camp` — 살펴보기 조건<br>그 밖의 1곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | greyear_hollow 조건과 scatter 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:86`<br>`data/dialogues/greyear_hollow.json:48` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→scatter |
| 관련 문서 | [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## DB-009 회색귀 골짜기: 고블린: goblins_slain

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-009 |
| 목적 | 회색귀 골짜기: 고블린: goblins_slain |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=30,41 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이야기꾼 니브에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 8번 「이 골짜기에서 나가. 지금 당장.」 (판정 위협(매력) DC 14 — 실패) |
| 예상 결과 | fight 노드에 닿는다: 「「[stern]아기들, 뒤로 가서 눈 감아라. …그럼 이 할매도 칼을 든다. [red]선 채로 굳어라, 키 큰 것.[/red] [slow]천천히」<br>전투가 시작된다 |
| 확인할 월드 상태 | `goblins_slain` 켜짐 |
| 후속 콘텐츠 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_0`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_1`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_2`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_3`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 굶어 쓰러진 자리 `starved_camp` — 살펴보기 조건<br>종 `bell_2` — 종소식 조건 |
| 실패 시 확인할 사항 | greyear_hollow 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:86`<br>`data/dialogues/greyear_hollow.json:49` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→fight (전투는 시작까지) |
| 관련 문서 | [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## DB-010 잿빛 망토의 매복: ashcloak_truce

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-010 |
| 목적 | 잿빛 망토의 매복: ashcloak_truce |
| 시작 조건 | 언덕길 · 켜져 있어야 할 깃발: `kiln_message` |
| 빠른 시작 | `godot --path . -- --map=ember_road --level=3 --create=0 --flags=kiln_message --goto=40,29 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 사이라 벨에게 말을 건다. |
| 대화 선택지 | greet → 1번 「메라가 안부 전하래요. 죽 남았다고.」<br>mera → 1번 「죽 식기 전에 같이 내려가요.」 (판정 설득(매력) DC 10 — 성공) |
| 예상 결과 | truce 노드에 닿는다: 「사이라가 제일 먼저 시위를 풉니다. 「[tired]…내려. 다들 내려.[/tired]」 그 말에 바위 위 여기저기서 참았던 숨을 내쉽니다. 쏘고」 |
| 확인할 월드 상태 | `ashcloak_truce` 켜짐 |
| 후속 콘텐츠 | 대화 [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md) — 시작 노드 갈림(settled)<br>대화 [eve_of_border/greet](../04_Dialogue_Database/eve_of_border.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [kiln_couple](../04_Dialogue_Database/kiln_couple.md) — 시작 노드 갈림(after_truce)<br>대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 6 — 선택지 조건<br>꺼짐: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_scout_0)(`crater_scout_0`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_ally_0)(`crater_ally_0`) — 인물·적 등장 조건<br>그 밖의 4곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | ashcloak_ambush 조건과 truce 노드의 효과를 본다 |
| 원본 | `data/maps/ember_road.json:80`<br>`data/dialogues/ashcloak_ambush.json:216` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→mera→truce |
| 관련 문서 | [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md), [언덕길](../02_World_and_Maps/ember_road.md) |

## DB-011 잿빛 망토의 매복: ashcloak_fled

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-011 |
| 목적 | 잿빛 망토의 매복: ashcloak_fled |
| 시작 조건 | 언덕길 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ember_road --level=3 --create=0 --goto=40,29 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 사이라 벨에게 말을 건다. |
| 대화 선택지 | greet → 5번 「활 내려. 다섯으로는 우리 못 막아.」 (판정 위협(매력) DC 16 — 성공) |
| 예상 결과 | withdraw 노드에 닿는다: 「기사 하나가 먼저 활을 내립니다. 사이라가 그쪽을 노려보지만 말리지는 않습니다. 「[stern]…내려. 다 내려. 착각하지 마. 너희가 센 게 」 |
| 확인할 월드 상태 | `ashcloak_fled` 켜짐 |
| 후속 콘텐츠 | 대화 [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md) — 시작 노드 갈림(settled)<br>대화 [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) — 구역 진입 대화 조건<br>대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 7 — 선택지 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md)(`hunt_scout_0`) — 인물·적 등장 조건<br>그 밖의 2곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | ashcloak_ambush 조건과 withdraw 노드의 효과를 본다 |
| 원본 | `data/maps/ember_road.json:80`<br>`data/dialogues/ashcloak_ambush.json:237` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→withdraw |
| 관련 문서 | [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md), [언덕길](../02_World_and_Maps/ember_road.md) |

## DB-012 잿빛 망토의 매복: ashcloak_slain

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-012 |
| 목적 | 잿빛 망토의 매복: ashcloak_slain |
| 시작 조건 | 언덕길 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ember_road --level=3 --create=0 --goto=40,29 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 사이라 벨에게 말을 건다.<br>이어지는 전투에서 이긴다.<br>상대는 HP 50%에서 물러난다(`ashcloak_fled`). 무릎을 꿇었을 때 더 때리면 죽는다. 죽어야 켜지는 깃발은 이렇게 확인한다. |
| 대화 선택지 | greet → 5번 「활 내려. 다섯으로는 우리 못 막아.」 (판정 위협(매력) DC 16 — 실패) |
| 예상 결과 | fight 노드에 닿는다: 「시위가 끝까지 당겨집니다. 사이라의 손이 내내 떨리고 있었는데, 이제 떨리지 않습니다. 「[angry]빌어먹을. …베스페론한테 넘기느니 여기서 」<br>전투가 시작된다 |
| 확인할 월드 상태 | `ashcloak_slain` 켜짐 |
| 후속 콘텐츠 | 대화 [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) — 구역 진입 대화 조건<br>대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [kiln_couple](../04_Dialogue_Database/kiln_couple.md) — 시작 노드 갈림(after_slain)<br>대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 1 — 선택지 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)(`hunt_avenger_0`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)(`hunt_avenger_1`) — 인물·적 등장 조건<br>그 밖의 26곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | ashcloak_ambush 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/ember_road.json:80`<br>`data/dialogues/ashcloak_ambush.json:258` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→fight (전투는 시작까지) |
| 관련 문서 | [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md), [언덕길](../02_World_and_Maps/ember_road.md) |

## DB-013 저녁의 집: house_kept_freed

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-013 |
| 목적 | 저녁의 집: house_kept_freed |
| 시작 조건 | 저녁의 집 본원 · 켜져 있어야 할 깃발: `serei_went_down` · 꺼져 있어야 할 깃발: `dead_serei` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --flags=serei_went_down --goto=82,34 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 원장 세레이 담에게 말을 건다. |
| 대화 선택지 | shelter → 4번 「이 사람들을 놓아주세요.」 (판정 설득(매력) DC 18 — 성공) |
| 예상 결과 | freed_peace 노드에 닿는다: 「세레이는 앞줄의 투명한 얼굴들을 하나씩 들여다봅니다. 「[sad]…돌려주실 거라고 믿었어요. 믿어야 했어요. 안 믿으면 [tremble]내가 이」 |
| 확인할 월드 상태 | `house_kept_freed` 켜짐 |
| 후속 콘텐츠 | 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(after)<br>대화 [fenel_last/line](../04_Dialogue_Database/fenel_last.md#node-line) 선택지 2 — 선택지 조건<br>대화 [house_cook](../04_Dialogue_Database/house_cook.md) — 시작 노드 갈림(freed)<br>대화 [house_doubter](../04_Dialogue_Database/house_doubter.md) — 시작 노드 갈림(freed)<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건<br>그 밖의 50곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | abbess_serei 조건과 freed_peace 노드의 효과를 본다 |
| 원본 | `data/maps/house_of_evening.json:423`<br>`data/dialogues/abbess_serei.json:53` |
| 미리 돌려 본 결과 | 엔진에서 확인: shelter→freed_peace |
| 관련 문서 | [abbess_serei](../04_Dialogue_Database/abbess_serei.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## DB-014 저녁의 집: house_kept_freed

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-014 |
| 목적 | 저녁의 집: house_kept_freed |
| 시작 조건 | 저녁의 집 본원 · 켜져 있어야 할 깃발: `serei_went_down` · 꺼져 있어야 할 깃발: `dead_serei`, `evening_lamp_broken` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --flags=serei_went_down --goto=82,34 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 원장 세레이 담에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | shelter → 6번 「(저녁 등불을 깬다)」 |
| 예상 결과 | freed_fight 노드에 닿는다: 「등불이 깨지자 줄마다 기침이 터져 나옵니다. 세레이는 바닥에 흩어진 유리 조각을 맨손으로 그러모읍니다. 「무슨 짓을— 이분들이 아파요! 안 들려」<br>전투가 시작된다 |
| 확인할 월드 상태 | `house_kept_freed` 켜짐 |
| 후속 콘텐츠 | 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(after)<br>대화 [fenel_last/line](../04_Dialogue_Database/fenel_last.md#node-line) 선택지 2 — 선택지 조건<br>대화 [house_cook](../04_Dialogue_Database/house_cook.md) — 시작 노드 갈림(freed)<br>대화 [house_doubter](../04_Dialogue_Database/house_doubter.md) — 시작 노드 갈림(freed)<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건<br>그 밖의 50곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | abbess_serei 조건과 freed_fight 노드의 효과를 본다 |
| 원본 | `data/maps/house_of_evening.json:423`<br>`data/dialogues/abbess_serei.json:54` |
| 미리 돌려 본 결과 | 엔진에서 확인: shelter→freed_fight (전투는 시작까지) |
| 관련 문서 | [abbess_serei](../04_Dialogue_Database/abbess_serei.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## DB-015 저녁의 집: house_kept_freed

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-015 |
| 목적 | 저녁의 집: house_kept_freed |
| 시작 조건 | 저녁의 집 본원 · 켜져 있어야 할 깃발: `evening_lamp_broken` · 꺼져 있어야 할 깃발: `serei_went_down`, `dead_serei` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --flags=evening_lamp_broken --goto=113,66 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 원장 세레이 담에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | 없음 |
| 예상 결과 | lamp_broken 노드에 닿는다: 「깨진 등불 아래에서 앞줄 사람들이 무릎을 꿇고 숨을 몰아쉽니다. 그 등을 쓸어 주던 세레이가 고개를 드는데, 늘 있던 웃음이 보이지 않습니다. 」<br>전투가 시작된다 |
| 확인할 월드 상태 | `house_kept_freed` 켜짐 |
| 후속 콘텐츠 | 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(after)<br>대화 [fenel_last/line](../04_Dialogue_Database/fenel_last.md#node-line) 선택지 2 — 선택지 조건<br>대화 [house_cook](../04_Dialogue_Database/house_cook.md) — 시작 노드 갈림(freed)<br>대화 [house_doubter](../04_Dialogue_Database/house_doubter.md) — 시작 노드 갈림(freed)<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건<br>그 밖의 50곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | abbess_serei 조건과 lamp_broken 노드의 효과를 본다 |
| 원본 | `data/maps/house_of_evening.json:412`<br>`data/dialogues/abbess_serei.json:60` |
| 미리 돌려 본 결과 | 엔진에서 확인: lamp_broken (전투는 시작까지) |
| 관련 문서 | [abbess_serei](../04_Dialogue_Database/abbess_serei.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## DB-016 저녁의 집: house_protected

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-016 |
| 목적 | 저녁의 집: house_protected |
| 시작 조건 | 저녁의 집 본원 · 켜져 있어야 할 깃발: `serei_went_down` · 꺼져 있어야 할 깃발: `dead_serei` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --flags=serei_went_down --goto=82,34 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 원장 세레이 담에게 말을 건다. |
| 대화 선택지 | shelter → 7번 「그대로 두세요. 대신 왕께 가는 길을 열어 주세요.」 |
| 예상 결과 | protected 노드에 닿는다: 「「[smile]고마워요. 이분들도 고마워하실 거예요. 해시계탑 문은 우리 사제들이 열어요. 마지막 저녁에 오시겠어요? 왕의 손님으로요.[/smi」 |
| 확인할 월드 상태 | `house_protected` 켜짐 |
| 후속 콘텐츠 | 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(after)<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건<br>그 밖의 4곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | abbess_serei 조건과 protected 노드의 효과를 본다 |
| 원본 | `data/maps/house_of_evening.json:423`<br>`data/dialogues/abbess_serei.json:55` |
| 미리 돌려 본 결과 | 엔진에서 확인: shelter→protected |
| 관련 문서 | [abbess_serei](../04_Dialogue_Database/abbess_serei.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## DB-017 저녁의 집: house_seized

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-017 |
| 목적 | 저녁의 집: house_seized |
| 시작 조건 | 저녁의 집 본원 · 켜져 있어야 할 깃발: `serei_went_down` · 꺼져 있어야 할 깃발: `dead_serei` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --flags=serei_went_down --goto=82,34 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 원장 세레이 담에게 말을 건다. |
| 대화 선택지 | shelter → 8번 「이제 이 집은 우리 거야. 수사들부터 물려.」 (판정 위협(매력) DC 18 — 성공) |
| 예상 결과 | seized 노드에 닿는다: 「세레이가 허리에 찬 열쇠 꾸러미를 풀어 당신에게 내밀자, 수사들이 서로 얼굴을 봅니다. 「…저녁은 누구의 것도 아니에요. 그래도, 좋아요. 왕께」 |
| 확인할 월드 상태 | `house_seized` 켜짐 |
| 후속 콘텐츠 | 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(after)<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 6 — 선택지 조건<br>대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건<br>그 밖의 4곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | abbess_serei 조건과 seized 노드의 효과를 본다 |
| 원본 | `data/maps/house_of_evening.json:423`<br>`data/dialogues/abbess_serei.json:56` |
| 미리 돌려 본 결과 | 엔진에서 확인: shelter→seized |
| 관련 문서 | [abbess_serei](../04_Dialogue_Database/abbess_serei.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## DB-018 저녁의 집: house_seized

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-018 |
| 목적 | 저녁의 집: house_seized |
| 시작 조건 | 저녁의 집 본원 · 켜져 있어야 할 깃발: `serei_went_down` · 꺼져 있어야 할 깃발: `dead_serei` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --flags=serei_went_down --goto=82,34 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 원장 세레이 담에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | shelter → 8번 「이제 이 집은 우리 거야. 수사들부터 물려.」 (판정 위협(매력) DC 18 — 실패) |
| 예상 결과 | seize_fight 노드에 닿는다: 「원장은 화를 내지 않습니다. 가까운 줄의 담요부터 여며 주고, 그러고 나서야 수사들을 향해 손을 듭니다. 「[stern]목소리를 낮춰 주시겠어요」<br>전투가 시작된다 |
| 확인할 월드 상태 | `house_seized` 켜짐 |
| 후속 콘텐츠 | 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(after)<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 6 — 선택지 조건<br>대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건<br>그 밖의 4곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | abbess_serei 조건과 seize_fight 노드의 효과를 본다 |
| 원본 | `data/maps/house_of_evening.json:423`<br>`data/dialogues/abbess_serei.json:57` |
| 미리 돌려 본 결과 | 엔진에서 확인: shelter→seize_fight (전투는 시작까지) |
| 관련 문서 | [abbess_serei](../04_Dialogue_Database/abbess_serei.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## DB-019 일곱째 닻: seventh_anchor_cut

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-019 |
| 목적 | 일곱째 닻: seventh_anchor_cut |
| 시작 조건 | 일곱째 관문 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `seventh_anchor_cut` |
| 빠른 시작 | `godot --path . -- --map=seventh_gate --level=8 --create=0 --goto=129,54 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 카스 엘스에게 말을 건다. |
| 대화 선택지 | greet → 3번 「끊을게요. 전할 말 있어요?」 |
| 예상 결과 | cut 노드에 닿는다: 「「고맙습니다. 아버지께… 아니, 됐습니다. [slow]말 안 해도 아실 겁니다.[/slow]」 빛줄기가 끊어집니다. 하늘이 손가락 한 마디만큼 」 |
| 확인할 월드 상태 | `seventh_anchor_cut` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 8 — 선택지 조건<br>대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) — 시작 노드 갈림(greet_empty)<br>대화 [sky_sinks](../04_Dialogue_Database/sky_sinks.md) — 구역 진입 대화 조건<br>꺼짐: 대화 [torvan_faces](../04_Dialogue_Database/torvan_faces.md) — 구역 진입 대화 조건<br>그 밖의 53곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | seventh_anchor 조건과 cut 노드의 효과를 본다 |
| 원본 | `data/maps/seventh_gate.json:392`<br>`data/dialogues/seventh_anchor.json:88` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→cut |
| 관련 문서 | [seventh_anchor](../04_Dialogue_Database/seventh_anchor.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |

## DB-020 일곱째 닻: seventh_anchor_kept

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-020 |
| 목적 | 일곱째 닻: seventh_anchor_kept |
| 시작 조건 | 일곱째 관문 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `seventh_anchor_cut` |
| 빠른 시작 | `godot --path . -- --map=seventh_gate --level=8 --create=0 --goto=129,54 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 카스 엘스에게 말을 건다. |
| 대화 선택지 | greet → 4번 「아직은 못 끊어요. 더 버텨 줘요.」 |
| 예상 결과 | kept 노드에 닿는다: 「「예. 그럼 계속 붙들고 있겠습니다. 제 근무니까요.」 카스가 굳은 어깨를 펴 보려 하지만 잘 되지 않습니다. 「다만 알아 두십시오. 끊으면 [」 |
| 확인할 월드 상태 | `seventh_anchor_kept` 켜짐 |
| 후속 콘텐츠 | [왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 변화 `seventh_anchor_kept` — 맵 변화: break<br>에필로그 `regions/gate_evening` — 에필로그 장면<br>종 `bell_4` — 종이 울리는 조건<br>종 `bell_4` — 종소식 조건<br>사건 장부 `d_seventh_anchor_kept` — 사건 장부 |
| 실패 시 확인할 사항 | seventh_anchor 조건과 kept 노드의 효과를 본다 |
| 원본 | `data/maps/seventh_gate.json:392`<br>`data/dialogues/seventh_anchor.json:110` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→kept |
| 관련 문서 | [seventh_anchor](../04_Dialogue_Database/seventh_anchor.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |

## DB-021 올루네의 끝: bruna_goddess_released

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-021 |
| 목적 | 올루네의 끝: bruna_goddess_released |
| 시작 조건 | 올루네 사원 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `bruna_goddess_released`, `bruna_mantle_taken`, `bruna_voice_embraced`, `olune_released`, `olune_given_to_king` |
| 빠른 시작 | `godot --path . -- --load=talk_12_olune_sanctum --debug=1` |
| 필요한 캐릭터·아이템 | 브루나 오스케이(가) 파티에 있어야 한다 |
| 행동 | 구역 진입: 올루네 사원 구역 「sanctum_heart」(`sanctum_heart`) · 조건이 맞는 동안 되풀이 · 우선순위 9. |
| 대화 선택지 | greet → 3번 「사제들한테 대답한 목소리, 당신은 아니죠. 누구예요?」<br>voice → 1번 「편히 보내 드려요, 브루나. 당신 일이잖아요.」 |
| 예상 결과 | released 노드에 닿는다: 「브루나가 허리의 종을 풀어 [gold]한 번 칩니다.[/gold] 15년 만에 울리는 종입니다. 그러자 여신의 손가락이 펴지고, 여신은 숨을 길」 |
| 확인할 월드 상태 | `bruna_goddess_released` 켜짐 |
| 후속 콘텐츠 | 대화 [camp_bruna_act2/greet](../04_Dialogue_Database/camp_bruna_act2.md#node-greet) 선택지 2 — 선택지 조건<br>꺼짐: 대화 [olune_last](../04_Dialogue_Database/olune_last.md) — 구역 진입 대화 조건<br>대화 [serei_olune](../04_Dialogue_Database/serei_olune.md) — 시작 노드 갈림(after_rest)<br>꺼짐: [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `olune` — 굳은 사람·장면 인물 등장 조건<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mood1` — 빛과 색이 바뀜<br>꺼짐: [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover21_olune_open` — 움직이는 배경이 나타남<br>그 밖의 7곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | olune_last 조건과 released 노드의 효과를 본다 |
| 원본 | `data/dialogues/olune_last.json:5`<br>`data/dialogues/olune_last.json:35` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→voice→released |
| 관련 문서 | [olune_last](../04_Dialogue_Database/olune_last.md), [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |

## DB-022 올루네의 끝: bruna_mantle_taken

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-022 |
| 목적 | 올루네의 끝: bruna_mantle_taken |
| 시작 조건 | 올루네 사원 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `bruna_goddess_released`, `bruna_mantle_taken`, `bruna_voice_embraced`, `olune_released`, `olune_given_to_king` |
| 빠른 시작 | `godot --path . -- --load=talk_12_olune_sanctum --debug=1` |
| 필요한 캐릭터·아이템 | 브루나 오스케이(가) 파티에 있어야 한다 |
| 행동 | 구역 진입: 올루네 사원 구역 「sanctum_heart」(`sanctum_heart`) · 조건이 맞는 동안 되풀이 · 우선순위 9. |
| 대화 선택지 | greet → 3번 「사제들한테 대답한 목소리, 당신은 아니죠. 누구예요?」<br>voice → 2번 「마지막 빛을 받아요, 브루나. 누군가는 이어야 해요.」 |
| 예상 결과 | mantle 노드에 닿는다: 「「[sad]미안하다, 브루나. 너는 양조장이 하고 싶었지.[/sad]」 여신의 손가락이 펴지고, 쥐고 있던 빛이 브루나의 손등으로 흘러듭니다. 」 |
| 확인할 월드 상태 | `bruna_mantle_taken` 켜짐 |
| 후속 콘텐츠 | 대화 [camp_bruna_act2/greet](../04_Dialogue_Database/camp_bruna_act2.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 6 — 선택지 조건<br>꺼짐: 대화 [olune_last](../04_Dialogue_Database/olune_last.md) — 구역 진입 대화 조건<br>대화 [serei_olune](../04_Dialogue_Database/serei_olune.md) — 시작 노드 갈림(after_mantle)<br>대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 7 — 선택지 조건<br>꺼짐: [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `olune` — 굳은 사람·장면 인물 등장 조건<br>그 밖의 6곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | olune_last 조건과 mantle 노드의 효과를 본다 |
| 원본 | `data/dialogues/olune_last.json:5`<br>`data/dialogues/olune_last.json:36` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→voice→mantle |
| 관련 문서 | [olune_last](../04_Dialogue_Database/olune_last.md), [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |

## DB-023 올루네의 끝: bruna_voice_embraced

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-023 |
| 목적 | 올루네의 끝: bruna_voice_embraced |
| 시작 조건 | 올루네 사원 · 켜져 있어야 할 깃발: `bruna_voice_answered` · 꺼져 있어야 할 깃발: `bruna_goddess_released`, `bruna_mantle_taken`, `bruna_voice_embraced`, `olune_released`, `olune_given_to_king` |
| 빠른 시작 | `godot --path . -- --load=talk_12_olune_sanctum --flags=bruna_voice_answered --debug=1` |
| 필요한 캐릭터·아이템 | 브루나 오스케이(가) 파티에 있어야 한다 |
| 행동 | 구역 진입: 올루네 사원 구역 「sanctum_heart」(`sanctum_heart`) · 조건이 맞는 동안 되풀이 · 우선순위 9. |
| 대화 선택지 | greet → 3번 「사제들한테 대답한 목소리, 당신은 아니죠. 누구예요?」<br>voice → 3번 「그 목소리는 대답이라도 해 줬잖아요. 받아들여요, 브루나.」 |
| 예상 결과 | embraced 노드에 닿는다: 「브루나가 여신의 손을 놓습니다. 그러자 사원 어딘가에서 [wave]다정한 목소리[/wave]가 크게 대답하고, 브루나의 손등이 호박빛으로 타오릅」 |
| 확인할 월드 상태 | `bruna_voice_embraced` 켜짐 |
| 후속 콘텐츠 | 대화 [bruna_high_priest](../04_Dialogue_Database/bruna_high_priest.md) — 구역 진입 대화 조건<br>꺼짐: 대화 [olune_last](../04_Dialogue_Database/olune_last.md) — 구역 진입 대화 조건<br>대화 [serei_olune](../04_Dialogue_Database/serei_olune.md) — 시작 노드 갈림(after_given)<br>[해시계탑](../02_World_and_Maps/gnomon.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`high_priest_bruna`) — 인물·적 등장 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md)의 [저녁의 수사](../03_NPC_Database/_groups.md#gnomonchapel_brother_0)(`chapel_brother_0`) — 인물·적 등장 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md)의 [저녁의 수사](../03_NPC_Database/_groups.md#gnomonchapel_brother_0)(`chapel_brother_1`) — 인물·적 등장 조건<br>그 밖의 9곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | olune_last 조건과 embraced 노드의 효과를 본다 |
| 원본 | `data/dialogues/olune_last.json:5`<br>`data/dialogues/olune_last.json:37` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→voice→embraced |
| 관련 문서 | [olune_last](../04_Dialogue_Database/olune_last.md), [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |

## DB-024 올루네의 끝: olune_released

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-024 |
| 목적 | 올루네의 끝: olune_released |
| 시작 조건 | 올루네 사원 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `bruna_goddess_released`, `bruna_mantle_taken`, `bruna_voice_embraced`, `olune_released`, `olune_given_to_king` |
| 빠른 시작 | `godot --path . -- --map=olune_sanctum --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 올루네 사원 구역 「sanctum_heart」(`sanctum_heart`) · 조건이 맞는 동안 되풀이 · 우선순위 9. |
| 대화 선택지 | greet → 3번 「사제들한테 대답한 목소리, 당신은 아니죠. 누구예요?」<br>voice → 5번 「내가 손을 잡을게요. 이제 쉬세요.」 |
| 예상 결과 | o_released 노드에 닿는다: 「당신은 허공에 들린 손을 잡아 천천히 내려 줍니다. 굳어 있던 손가락이 하나씩 펴집니다. 「[smile][slow]문 닫아라, 얘야.[/slow」 |
| 확인할 월드 상태 | `olune_released` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [olune_last](../04_Dialogue_Database/olune_last.md) — 구역 진입 대화 조건<br>대화 [serei_olune](../04_Dialogue_Database/serei_olune.md) — 시작 노드 갈림(after_rest)<br>꺼짐: [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `olune` — 굳은 사람·장면 인물 등장 조건<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mood1` — 빛과 색이 바뀜<br>꺼짐: [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover21_olune_open` — 움직이는 배경이 나타남<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover22_olune_after` — 움직이는 배경이 나타남<br>그 밖의 5곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | olune_last 조건과 o_released 노드의 효과를 본다 |
| 원본 | `data/dialogues/olune_last.json:5`<br>`data/dialogues/olune_last.json:38` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→voice→o_released |
| 관련 문서 | [olune_last](../04_Dialogue_Database/olune_last.md), [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |

## DB-025 올루네의 끝: olune_given_to_king

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-025 |
| 목적 | 올루네의 끝: olune_given_to_king |
| 시작 조건 | 올루네 사원 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `bruna_goddess_released`, `bruna_mantle_taken`, `bruna_voice_embraced`, `olune_released`, `olune_given_to_king` |
| 빠른 시작 | `godot --path . -- --map=olune_sanctum --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 올루네 사원 구역 「sanctum_heart」(`sanctum_heart`) · 조건이 맞는 동안 되풀이 · 우선순위 9. |
| 대화 선택지 | greet → 3번 「사제들한테 대답한 목소리, 당신은 아니죠. 누구예요?」<br>voice → 6번 「그 자리, 왕에게 넘겨요. 당신은 이제 못 닫잖아요.」 |
| 예상 결과 | o_given 노드에 닿는다: 「여신의 눈이 당신에게 잠시 머뭅니다. 「[tired]…[slow]그래. 누군가는 앉아야겠지.[/slow][/tired]」 문고리를 쥐고 있던 손」 |
| 확인할 월드 상태 | `olune_given_to_king` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [olune_last](../04_Dialogue_Database/olune_last.md) — 구역 진입 대화 조건<br>대화 [serei_olune](../04_Dialogue_Database/serei_olune.md) — 시작 노드 갈림(after_given)<br>꺼짐: [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `olune` — 굳은 사람·장면 인물 등장 조건<br>꺼짐: [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover21_olune_open` — 움직이는 배경이 나타남<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover22_olune_after` — 움직이는 배경이 나타남<br>꺼짐: 컷신 `olune_goddess`([올루네 사원](../02_World_and_Maps/olune_sanctum.md)) — 컷신 조건<br>그 밖의 3곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | olune_last 조건과 o_given 노드의 효과를 본다 |
| 원본 | `data/dialogues/olune_last.json:5`<br>`data/dialogues/olune_last.json:39` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→voice→o_given |
| 관련 문서 | [olune_last](../04_Dialogue_Database/olune_last.md), [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |

## DB-026 정원의 베스페론: vesperon_heard_out

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-026 |
| 목적 | 정원의 베스페론: vesperon_heard_out |
| 시작 조건 | 호박 정원 · 켜져 있어야 할 깃발: `vesperon_met` · 꺼져 있어야 할 깃발: `vesperon_heard_out`, `vesperon_defied` |
| 빠른 시작 | `godot --path . -- --map=amber_garden --level=9 --create=0 --flags=vesperon_met --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 호박 정원 구역 「chair」(`chair`) · 조건이 맞는 동안 되풀이 · 우선순위 5. |
| 대화 선택지 | ask → 1번 「왜 해를 멈췄어요?」<br>why1 → 1번 「(말없이 다음 말을 기다린다)」<br>why2 → 1번 「(끝까지 듣는다)」<br>why3 → 1번 「기억은 해 둘게요. 약속은 아니에요.」 |
| 예상 결과 | heard 노드에 닿는다: 「「[smile]끝까지 들어 주어서 고맙구나. 백마흔 해 동안 사람들은 내가 읽는 이름만 들었지, 내 말을 끝까지 들어 준 적은 없었단다. …이제」 |
| 확인할 월드 상태 | `vesperon_heard_out` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 구역 진입 대화 조건<br>대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 3 — 선택지 조건 |
| 실패 시 확인할 사항 | garden_vesperon 조건과 heard 노드의 효과를 본다 |
| 원본 | `data/dialogues/garden_vesperon.json:5`<br>`data/dialogues/garden_vesperon.json:346` |
| 미리 돌려 본 결과 | 엔진에서 확인: ask→why1→why2→why3→heard |
| 관련 문서 | [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md), [호박 정원](../02_World_and_Maps/amber_garden.md) |

## DB-027 정원의 베스페론: vesperon_defied

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-027 |
| 목적 | 정원의 베스페론: vesperon_defied |
| 시작 조건 | 호박 정원 · 켜져 있어야 할 깃발: `vesperon_met` · 꺼져 있어야 할 깃발: `vesperon_heard_out`, `vesperon_defied` |
| 빠른 시작 | `godot --path . -- --map=amber_garden --level=9 --create=0 --flags=vesperon_met --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 호박 정원 구역 「chair」(`chair`) · 조건이 맞는 동안 되풀이 · 우선순위 5. |
| 대화 선택지 | ask → 7번 「더 들을 것 없어요. 여기서 당신을 막을 거예요.」 |
| 예상 결과 | defied 노드에 닿는다: 「「[smile]막겠다고. 그래, 그래도 된단다. [wave]문은 늘 열려 있으니까.[/wave][/smile]」 노인의 모습이 웃는 얼굴 그대로」 |
| 확인할 월드 상태 | `vesperon_defied` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 구역 진입 대화 조건<br>대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 3 — 선택지 조건<br>꺼짐: [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `vesperon` — 굳은 사람·장면 인물 등장 조건 |
| 실패 시 확인할 사항 | garden_vesperon 조건과 defied 노드의 효과를 본다 |
| 원본 | `data/dialogues/garden_vesperon.json:5`<br>`data/dialogues/garden_vesperon.json:479` |
| 미리 돌려 본 결과 | 엔진에서 확인: ask→defied (전투는 시작까지) |
| 관련 문서 | [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md), [호박 정원](../02_World_and_Maps/amber_garden.md) |

## DB-028 정원의 베스페론: vesperon_bargained

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-028 |
| 목적 | 정원의 베스페론: vesperon_bargained |
| 시작 조건 | 호박 정원 · 켜져 있어야 할 깃발: `vesperon_met` · 꺼져 있어야 할 깃발: `vesperon_heard_out`, `vesperon_defied`, `bargain_for_torvan`, `torvan_daughter_woken` |
| 빠른 시작 | `godot --path . -- --load=talk_14_amber_garden --flags=vesperon_met --debug=1` |
| 필요한 캐릭터·아이템 | 토르방 하르크이(가) 파티에 있어야 한다 |
| 행동 | 구역 진입: 호박 정원 구역 「chair」(`chair`) · 조건이 맞는 동안 되풀이 · 우선순위 5. |
| 대화 선택지 | ask → 3번 「리네를 토르방한테 돌려줄 수 있어요?」 |
| 예상 결과 | b_torvan 노드에 닿는다: 「토르방이 숨을 멈춥니다. 「[smile]돌려주다마다. 내가 신이 되면 그 아이는 다섯 살 그대로, 아픈 데 없이, [wave]언제까지나[/wav」 |
| 확인할 월드 상태 | `vesperon_bargained` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | garden_vesperon 조건과 b_torvan 노드의 효과를 본다 |
| 원본 | `data/dialogues/garden_vesperon.json:5`<br>`data/dialogues/garden_vesperon.json:380` |
| 미리 돌려 본 결과 | 엔진에서 확인: ask→b_torvan |
| 관련 문서 | [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md), [호박 정원](../02_World_and_Maps/amber_garden.md) |

## DB-029 정원의 베스페론: vesperon_bargained

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-029 |
| 목적 | 정원의 베스페론: vesperon_bargained |
| 시작 조건 | 호박 정원 · 켜져 있어야 할 깃발: `vesperon_met` · 꺼져 있어야 할 깃발: `vesperon_heard_out`, `vesperon_defied`, `bargain_for_isern` |
| 빠른 시작 | `godot --path . -- --load=talk_14_amber_garden --flags=vesperon_met --debug=1` |
| 필요한 캐릭터·아이템 | 이세른 몰라스이(가) 파티에 있어야 한다 |
| 행동 | 구역 진입: 호박 정원 구역 「chair」(`chair`) · 조건이 맞는 동안 되풀이 · 우선순위 5. |
| 대화 선택지 | ask → 4번 「마렌을 놓아줄 수 있어요? 이세른이 듣고 있어요.」 |
| 예상 결과 | b_isern 노드에 닿는다: 「「마렌은 셋째 닻이 끊어지던 밤에 벌써 풀려났단다. 지금은 내 탑에서 깨어 있지. 네가 오면 둘을 함께 있게 해 주마. 내 학생과 그 연인을, 」 |
| 확인할 월드 상태 | `vesperon_bargained` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | garden_vesperon 조건과 b_isern 노드의 효과를 본다 |
| 원본 | `data/dialogues/garden_vesperon.json:5`<br>`data/dialogues/garden_vesperon.json:413` |
| 미리 돌려 본 결과 | 엔진에서 확인: ask→b_isern |
| 관련 문서 | [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md), [호박 정원](../02_World_and_Maps/amber_garden.md) |

## DB-030 정원의 베스페론: vesperon_bargained

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-030 |
| 목적 | 정원의 베스페론: vesperon_bargained |
| 시작 조건 | 호박 정원 · 켜져 있어야 할 깃발: `vesperon_met` · 꺼져 있어야 할 깃발: `vesperon_heard_out`, `vesperon_defied`, `bargain_for_iren` |
| 빠른 시작 | `godot --path . -- --load=talk_14_amber_garden --flags=vesperon_met --debug=1` |
| 필요한 캐릭터·아이템 | 이렌 콜이(가) 파티에 있어야 한다 |
| 행동 | 구역 진입: 호박 정원 구역 「chair」(`chair`) · 조건이 맞는 동안 되풀이 · 우선순위 5. |
| 대화 선택지 | ask → 5번 「이렌의 병, 당신은 고칠 수 있어요?」 |
| 예상 결과 | b_iren 노드에 닿는다: 「「[smile]이렌. 내 첫 기사가 되어 줄 아이로구나. 내가 신이 되면 누구보다 너부터 고쳐 주마. [slow]약속한단다.[/slow][/sm」 |
| 확인할 월드 상태 | `vesperon_bargained` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | garden_vesperon 조건과 b_iren 노드의 효과를 본다 |
| 원본 | `data/dialogues/garden_vesperon.json:5`<br>`data/dialogues/garden_vesperon.json:446` |
| 미리 돌려 본 결과 | 엔진에서 확인: ask→b_iren |
| 관련 문서 | [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md), [호박 정원](../02_World_and_Maps/amber_garden.md) |

## DB-031 첫 꿈의 표식: mark_spread_1

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-031 |
| 목적 | 첫 꿈의 표식: mark_spread_1 |
| 시작 조건 | 캠프 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `dream1_seen` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 긴 휴식 · 우선순위 10. |
| 대화 선택지 | greet → 3번 「내 손에 이거, 당신이 한 거예요?」<br>mark → 1번 「(손을 잡는다) 어떻게 쓰는 건지 알려 주세요.」 |
| 예상 결과 | accept 노드에 닿는다: 「「[smile]그래, 착하구나.[/smile]」 당신 손등의 반원이 [gold]호박빛[/gold]으로 달아오릅니다. 막 떨어지려던 꽃잎 하나가 」 |
| 확인할 월드 상태 | `mark_spread_1` 켜짐 |
| 후속 콘텐츠 | 낙인의 힘 `held_breath` — 낙인의 힘 획득 |
| 실패 시 확인할 사항 | dream_garden_1 조건과 accept 노드의 효과를 본다 |
| 원본 | `data/dialogues/dream_garden_1.json:5`<br>`data/dialogues/dream_garden_1.json:156` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→mark→accept |
| 관련 문서 | [dream_garden_1](../04_Dialogue_Database/dream_garden_1.md), [캠프](../02_World_and_Maps/camp.md) |

## DB-032 첫 꿈의 표식: mark_refused_1

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-032 |
| 목적 | 첫 꿈의 표식: mark_refused_1 |
| 시작 조건 | 캠프 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `dream1_seen` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 긴 휴식 · 우선순위 10. |
| 대화 선택지 | greet → 3번 「내 손에 이거, 당신이 한 거예요?」<br>mark → 2번 「(손을 뺀다) 내 것도 아닌 힘은 됐어요.」 |
| 예상 결과 | refuse 노드에 닿는다: 「노인은 섭섭한 기색 없이 손을 거둡니다. 「그래도 된단다. 문은 늘 열려 있으니까.」 그 사이에 받치고 있던 꽃에서 꽃잎이 한 장 떨어집니다. 」 |
| 확인할 월드 상태 | `mark_refused_1` 켜짐 |
| 후속 콘텐츠 | 대화 [ashcloak_ambush/decide](../04_Dialogue_Database/ashcloak_ambush.md#node-decide) 선택지 3 — 선택지 조건<br>대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 1 — 선택지 조건<br>낙인의 힘 `clear_eyes` — 낙인의 힘 획득 |
| 실패 시 확인할 사항 | dream_garden_1 조건과 refuse 노드의 효과를 본다 |
| 원본 | `data/dialogues/dream_garden_1.json:5`<br>`data/dialogues/dream_garden_1.json:174` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→mark→refuse |
| 관련 문서 | [dream_garden_1](../04_Dialogue_Database/dream_garden_1.md), [캠프](../02_World_and_Maps/camp.md) |

## DB-033 셋째 꿈의 표식: mark_spread_2

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-033 |
| 목적 | 셋째 꿈의 표식: mark_spread_2 |
| 시작 조건 | 캠프 · 켜져 있어야 할 깃발: `act2_started`, `house_truth_seen` · 꺼져 있어야 할 깃발: `dream3_seen` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=act2_started,house_truth_seen --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 긴 휴식 · 우선순위 40. |
| 대화 선택지 | greet → 4번 「(손등이 따끔거린다) 또 뭘 주려는 거예요?」<br>gift → 1번 「(손을 잡는다)」 |
| 예상 결과 | accept 노드에 닿는다: 「당신이 마음먹은 쪽으로 발밑의 그림자가 한 뼘 늘어납니다. 「처음 걸음마를 뗀 아이처럼 잘하는구나. 기다리고 있으마.」」 |
| 확인할 월드 상태 | `mark_spread_2` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 2 — 선택지 조건<br>낙인의 힘 `evening_walk` — 낙인의 힘 획득 |
| 실패 시 확인할 사항 | dream_garden_3 조건과 accept 노드의 효과를 본다 |
| 원본 | `data/dialogues/dream_garden_3.json:5`<br>`data/dialogues/dream_garden_3.json:77` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→gift→accept |
| 관련 문서 | [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md), [캠프](../02_World_and_Maps/camp.md) |

## DB-034 셋째 꿈의 표식: mark_refused_2

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-034 |
| 목적 | 셋째 꿈의 표식: mark_refused_2 |
| 시작 조건 | 캠프 · 켜져 있어야 할 깃발: `act2_started`, `house_truth_seen` · 꺼져 있어야 할 깃발: `dream3_seen` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=act2_started,house_truth_seen --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 긴 휴식 · 우선순위 40. |
| 대화 선택지 | greet → 4번 「(손등이 따끔거린다) 또 뭘 주려는 거예요?」<br>gift → 2번 「(손을 잡지 않는다) 내 발로 걸을게요.」 |
| 예상 결과 | refuse 노드에 닿는다: 「「[smile]그래도 된단다. 문은 늘— 아, 이 말은 전에도 했던가. 기다리고 있으마.[/smile]」 노인은 멋쩍게 웃으면서 손을 거둡니다.」 |
| 확인할 월드 상태 | `mark_refused_2` 켜짐 |
| 후속 콘텐츠 | 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 1 — 선택지 조건 |
| 실패 시 확인할 사항 | dream_garden_3 조건과 refuse 노드의 효과를 본다 |
| 원본 | `data/dialogues/dream_garden_3.json:5`<br>`data/dialogues/dream_garden_3.json:91` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→gift→refuse |
| 관련 문서 | [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md), [캠프](../02_World_and_Maps/camp.md) |

## DB-035 넷째 꿈의 표식: mark_spread_3

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-035 |
| 목적 | 넷째 꿈의 표식: mark_spread_3 |
| 시작 조건 | 캠프 · 켜져 있어야 할 깃발: `act3_started` · 꺼져 있어야 할 깃발: `dream4_seen` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=act3_started --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 긴 휴식 · 우선순위 80. |
| 대화 선택지 | greet → 1번 「이번엔 무슨 선물인데요?」<br>gift → 1번 「(손을 잡는다)」 |
| 예상 결과 | accept 노드에 닿는다: 「손등의 반원이 차올라 온전한 원이 됩니다. [gold]해[/gold] 하나가 통째로 당신 손에 들어 있는데, 이상하게도 뜨겁지 않습니다. 「[s」 |
| 확인할 월드 상태 | `mark_spread_3` 켜짐 |
| 후속 콘텐츠 | 대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 3 — 선택지 조건<br>꺼짐: 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [vesperon_last/claim](../04_Dialogue_Database/vesperon_last.md#node-claim) — 조건부 대사<br>에필로그 `tis/tis_2` — 에필로그 장면<br>그 밖의 1곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | dream_garden_4 조건과 accept 노드의 효과를 본다 |
| 원본 | `data/dialogues/dream_garden_4.json:5`<br>`data/dialogues/dream_garden_4.json:66` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→gift→accept |
| 관련 문서 | [dream_garden_4](../04_Dialogue_Database/dream_garden_4.md), [캠프](../02_World_and_Maps/camp.md) |

## DB-036 넷째 꿈의 표식: mark_refused_3

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-036 |
| 목적 | 넷째 꿈의 표식: mark_refused_3 |
| 시작 조건 | 캠프 · 켜져 있어야 할 깃발: `act3_started` · 꺼져 있어야 할 깃발: `dream4_seen` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=act3_started --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 긴 휴식 · 우선순위 80. |
| 대화 선택지 | greet → 1번 「이번엔 무슨 선물인데요?」<br>gift → 2번 「(손을 잡지 않는다) 그런 건 쥐고 싶지 않아요.」 |
| 예상 결과 | refuse 노드에 닿는다: 「노인은 내민 손을 거두지 못한 채 당신의 손을 바라봅니다. 「[sad]세 번째로 내민 손인데, 뿌리치는구나.[/sad]」 웃고는 있는데, 얼굴의」 |
| 확인할 월드 상태 | `mark_refused_3` 켜짐 |
| 후속 콘텐츠 | 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 1 — 선택지 조건 |
| 실패 시 확인할 사항 | dream_garden_4 조건과 refuse 노드의 효과를 본다 |
| 원본 | `data/dialogues/dream_garden_4.json:5`<br>`data/dialogues/dream_garden_4.json:80` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→gift→refuse |
| 관련 문서 | [dream_garden_4](../04_Dialogue_Database/dream_garden_4.md), [캠프](../02_World_and_Maps/camp.md) |

## DB-037 칼레단 광장의 편: act3_with_ashcloak

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-037 |
| 목적 | 칼레단 광장의 편: act3_with_ashcloak |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: `ashcloak_allied` · 꺼져 있어야 할 깃발: `dead_marok`, `seventh_anchor_cut` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=ashcloak_allied --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 왕도 칼레단 구역 「축제 광장」(`square`). |
| 대화 선택지 | greet → 1번 「(마로크에게) 약속대로 왔어요. 우리가 설 자리는 어디예요?」 |
| 예상 결과 | ashcloak 노드에 닿는다: 「마로크가 해시계탑과 당신을 번갈아 재어 보더니 손짓을 합니다. 그러자 재 망토들이 당신 곁으로 와서 섭니다. 마로크 엘스: 「문은 점등인이 지키」 |
| 확인할 월드 상태 | `act3_with_ashcloak` 켜짐 |
| 후속 콘텐츠 | 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledansquare_knight_0)(`square_knight_0`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledansquare_knight_0)(`square_knight_1`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledansquare_knight_0)(`square_knight_2`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md)(`gate_knight_0`) — 인물·적 등장 조건<br>그 밖의 7곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | calledan_factions 조건과 ashcloak 노드의 효과를 본다 |
| 원본 | `data/dialogues/calledan_factions.json:5`<br>`data/dialogues/calledan_factions.json:113` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→ashcloak |
| 관련 문서 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## DB-038 칼레단 광장의 편: act3_with_ashcloak

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-038 |
| 목적 | 칼레단 광장의 편: act3_with_ashcloak |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: `ashcloak_allied`, `seventh_anchor_cut` · 꺼져 있어야 할 깃발: `dead_marok` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=ashcloak_allied,seventh_anchor_cut --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 왕도 칼레단 구역 「축제 광장」(`square`). |
| 대화 선택지 | greet → 2번 「(마로크에게) 약속대로 왔어요. 카스가 지키던 데를 지나서요.」 |
| 예상 결과 | ashcloak_cut 노드에 닿는다: 「마로크가 손짓을 하자 재 망토들이 당신 곁으로 와서 섭니다. 마로크 엘스: 「문은 점등인이 지키네. 등불은 우리가 붙잡지. 자네들은 올라가게.」」 |
| 확인할 월드 상태 | `act3_with_ashcloak` 켜짐 |
| 후속 콘텐츠 | 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledansquare_knight_0)(`square_knight_0`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledansquare_knight_0)(`square_knight_1`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledansquare_knight_0)(`square_knight_2`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md)(`gate_knight_0`) — 인물·적 등장 조건<br>그 밖의 7곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | calledan_factions 조건과 ashcloak_cut 노드의 효과를 본다 |
| 원본 | `data/dialogues/calledan_factions.json:5`<br>`data/dialogues/calledan_factions.json:114` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→ashcloak_cut |
| 관련 문서 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## DB-039 칼레단 광장의 편: act3_with_ashcloak

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-039 |
| 목적 | 칼레단 광장의 편: act3_with_ashcloak |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: `ashcloak_allied`, `dead_marok` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=ashcloak_allied,dead_marok --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 왕도 칼레단 구역 「축제 광장」(`square`). |
| 대화 선택지 | greet → 3번 「(재망토 부관들에게) 단장이 한 약속은 아직 살아 있어요?」 |
| 예상 결과 | ashcloak_heir 노드에 닿는다: 「기사들이 서로 눈치를 보다가, 가장 나이 든 기사가 앞으로 나옵니다. 재망토 고참 기사: 「[stern]단장님은 당신들 손에 쓰러졌지. [sha」 |
| 확인할 월드 상태 | `act3_with_ashcloak` 켜짐 |
| 후속 콘텐츠 | 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledansquare_knight_0)(`square_knight_0`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledansquare_knight_0)(`square_knight_1`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledansquare_knight_0)(`square_knight_2`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md)(`gate_knight_0`) — 인물·적 등장 조건<br>그 밖의 7곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | calledan_factions 조건과 ashcloak_heir 노드의 효과를 본다 |
| 원본 | `data/dialogues/calledan_factions.json:5`<br>`data/dialogues/calledan_factions.json:148` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→ashcloak_heir |
| 관련 문서 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## DB-040 칼레단 광장의 편: act3_with_house

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-040 |
| 목적 | 칼레단 광장의 편: act3_with_house |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: `house_protected` · 꺼져 있어야 할 깃발: `dead_serei` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=house_protected --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 왕도 칼레단 구역 「축제 광장」(`square`). |
| 대화 선택지 | greet → 4번 「(세레이에게) 원장님, 저 문 좀 열어 주시겠어요?」 |
| 예상 결과 | house 노드에 닿는다: 「세레이는 잠시 망설이다가 고개를 숙입니다. 세레이 담: 「왕의 손님이신데 문 앞에 세워 둘 수는 없겠지요? 수사님들, 문으로 가 주세요.」 그러」 |
| 확인할 월드 상태 | `act3_with_house` 켜짐 |
| 후속 콘텐츠 | 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건<br>대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) 선택지 5 — 선택지 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledansquare_brother_0)(`square_brother_0`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledansquare_brother_0)(`square_brother_1`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledangate_brother_0)(`gate_brother_0`) — 인물·적 등장 조건<br>그 밖의 4곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | calledan_factions 조건과 house 노드의 효과를 본다 |
| 원본 | `data/dialogues/calledan_factions.json:5`<br>`data/dialogues/calledan_factions.json:115` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→house |
| 관련 문서 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## DB-041 칼레단 광장의 편: act3_with_house

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-041 |
| 목적 | 칼레단 광장의 편: act3_with_house |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: `house_seized` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=house_seized --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 왕도 칼레단 구역 「축제 광장」(`square`). |
| 대화 선택지 | greet → 6번 「(수사들에게) 이 집이 누구 말을 듣는지 잊었어? 문으로 가.」 |
| 예상 결과 | house_seized 노드에 닿는다: 「수사들은 머뭇거리다가 당신 뒤로 줄을 섭니다. 맨 앞의 수사가 당신을 보지 않고 앞만 보며 말합니다. 저녁의 집 수사: 「저녁은 누구의 것도 아」 |
| 확인할 월드 상태 | `act3_with_house` 켜짐 |
| 후속 콘텐츠 | 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건<br>대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) 선택지 5 — 선택지 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledansquare_brother_0)(`square_brother_0`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledansquare_brother_0)(`square_brother_1`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledangate_brother_0)(`gate_brother_0`) — 인물·적 등장 조건<br>그 밖의 4곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | calledan_factions 조건과 house_seized 노드의 효과를 본다 |
| 원본 | `data/dialogues/calledan_factions.json:5`<br>`data/dialogues/calledan_factions.json:116` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→house_seized |
| 관련 문서 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## DB-042 칼레단 광장의 편: act3_with_house

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-042 |
| 목적 | 칼레단 광장의 편: act3_with_house |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: `house_protected`, `dead_serei` · 꺼져 있어야 할 깃발: `dead_orel` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=house_protected,dead_serei --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 왕도 칼레단 구역 「축제 광장」(`square`). |
| 대화 선택지 | greet → 5번 「(오렐 수사에게) 원장님 열쇠, 당신이 갖고 있죠. 문을 열어요.」 |
| 예상 결과 | house_heir 노드에 닿는다: 「오렐은 원장의 열쇠를 꺼내다가 두 번이나 떨어뜨립니다. 오렐 수사: 「[sad]저녁의 집은 누구도 서두르게 하지 않습니다. 저녁의 집은… [tr」 |
| 확인할 월드 상태 | `act3_with_house` 켜짐 |
| 후속 콘텐츠 | 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건<br>대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) 선택지 5 — 선택지 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledansquare_brother_0)(`square_brother_0`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledansquare_brother_0)(`square_brother_1`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledangate_brother_0)(`gate_brother_0`) — 인물·적 등장 조건<br>그 밖의 4곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | calledan_factions 조건과 house_heir 노드의 효과를 본다 |
| 원본 | `data/dialogues/calledan_factions.json:5`<br>`data/dialogues/calledan_factions.json:162` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→house_heir |
| 관련 문서 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## DB-043 칼레단 광장의 편: act3_alone

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-043 |
| 목적 | 칼레단 광장의 편: act3_alone |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: `isern_memory_restored` · 꺼져 있어야 할 깃발: `dead_osrel` |
| 빠른 시작 | `godot --path . -- --load=talk_16_calledan --flags=isern_memory_restored --debug=1` |
| 필요한 캐릭터·아이템 | 이세른 몰라스이(가) 파티에 있어야 한다 |
| 행동 | 구역 진입: 왕도 칼레단 구역 「축제 광장」(`square`). |
| 대화 선택지 | greet → 7번 「이세른, 저 마법사들 중에 오스렐이 있어요? 주문부터 멈추게 해요.」 |
| 예상 결과 | osrel 노드에 닿는다: 「이세른이 마법사들 사이로 걸어 들어가 한 사람의 소매를 붙듭니다. 오스렐의 입이 멎고, 나머지 마법사들도 하나둘 주문을 그칩니다. 오스렐: 「[」 |
| 확인할 월드 상태 | `act3_alone` 켜짐 |
| 후속 콘텐츠 | 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood1` — 빛과 색이 바뀜 |
| 실패 시 확인할 사항 | calledan_factions 조건과 osrel 노드의 효과를 본다 |
| 원본 | `data/dialogues/calledan_factions.json:5`<br>`data/dialogues/calledan_factions.json:130` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→osrel |
| 관련 문서 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## DB-044 칼레단 광장의 편: act3_alone

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-044 |
| 목적 | 칼레단 광장의 편: act3_alone |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 왕도 칼레단 구역 「축제 광장」(`square`). |
| 대화 선택지 | greet → 8번 「어느 쪽 편도 안 들어요. 다들 비켜요.」 |
| 예상 결과 | alone 노드에 닿는다: 「세 무리가 다시 서로에게 무기를 겨눕니다. 탑의 정문은 점등인이 지키고 있고, 다른 길이라면 남쪽 물 관리청 아래에 하수로가 있습니다. 어느 쪽」 |
| 확인할 월드 상태 | `act3_alone` 켜짐 |
| 후속 콘텐츠 | 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood1` — 빛과 색이 바뀜 |
| 실패 시 확인할 사항 | calledan_factions 조건과 alone 노드의 효과를 본다 |
| 원본 | `data/dialogues/calledan_factions.json:5`<br>`data/dialogues/calledan_factions.json:176` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→alone |
| 관련 문서 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## DB-045 여벌 닻: anchors_given

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-045 |
| 목적 | 여벌 닻: anchors_given |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `anchors_given`, `anchors_left` |
| 빠른 시작 | `godot --path . -- --load=talk_17_gnomon --debug=1` |
| 필요한 캐릭터·아이템 | 이렌 콜이(가) 파티에 있어야 한다 |
| 행동 | 구역 진입: 해시계탑 구역 「닻의 방」(`anchor_chamber`). |
| 대화 선택지 | greet → 1번 「[이렌] 이렌. 저 빛 속에 서 줘요.」 |
| 예상 결과 | iren 노드에 닿는다: 「이렌이 앞으로 나섭니다. 숨이 멎었다가, 다시 이어집니다. 이렌: 「…죽지 않고, 영원히 멈추는 거죠. 제가 원하던 거였어요.」 그러고는 빛에 」 |
| 확인할 월드 상태 | `anchors_given` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [spare_anchor](../04_Dialogue_Database/spare_anchor.md) — 구역 진입 대화 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 장면 인물 `spare_beam` — 굳은 사람·장면 인물 등장 조건 |
| 실패 시 확인할 사항 | spare_anchor 조건과 iren 노드의 효과를 본다 |
| 원본 | `data/dialogues/spare_anchor.json:5`<br>`data/dialogues/spare_anchor.json:57` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→iren |
| 관련 문서 | [spare_anchor](../04_Dialogue_Database/spare_anchor.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-046 여벌 닻: anchors_given

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-046 |
| 목적 | 여벌 닻: anchors_given |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `anchors_given`, `anchors_left` |
| 빠른 시작 | `godot --path . -- --load=talk_17_gnomon --debug=1` |
| 필요한 캐릭터·아이템 | 이세른 몰라스이(가) 파티에 있어야 한다 |
| 행동 | 구역 진입: 해시계탑 구역 「닻의 방」(`anchor_chamber`). |
| 대화 선택지 | greet → 2번 「[이세른] 이세른. 저 자리를 맡아 줘요.」 |
| 예상 결과 | isern 노드에 닿는다: 「이세른이 빛줄기가 닿는 바닥을 눈으로 재어 봅니다. 이세른: 「[proud]일곱째 점은 내가 계산한 자리야. 그러니 거기 설 사람을 고르라면, 」 |
| 확인할 월드 상태 | `anchors_given` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [spare_anchor](../04_Dialogue_Database/spare_anchor.md) — 구역 진입 대화 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 장면 인물 `spare_beam` — 굳은 사람·장면 인물 등장 조건 |
| 실패 시 확인할 사항 | spare_anchor 조건과 isern 노드의 효과를 본다 |
| 원본 | `data/dialogues/spare_anchor.json:5`<br>`data/dialogues/spare_anchor.json:80` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→isern |
| 관련 문서 | [spare_anchor](../04_Dialogue_Database/spare_anchor.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-047 여벌 닻: anchors_left

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-047 |
| 목적 | 여벌 닻: anchors_left |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `anchors_given`, `anchors_left` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 해시계탑 구역 「닻의 방」(`anchor_chamber`). |
| 대화 선택지 | greet → 3번 「하나도 안 줘. 다들 뛰어!」 |
| 예상 결과 | none 노드에 닿는다: 「천장의 목소리가 웃습니다. 「그래, 뛰렴. 그럼 나는 너희를 기다리지 않고 [wave]먼저 잡기 시작하마.[/wave]」 위층에서 무언가 무겁게」 |
| 확인할 월드 상태 | `anchors_left` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [spare_anchor](../04_Dialogue_Database/spare_anchor.md) — 구역 진입 대화 조건<br>대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 6 — 선택지 조건 |
| 실패 시 확인할 사항 | spare_anchor 조건과 none 노드의 효과를 본다 |
| 원본 | `data/dialogues/spare_anchor.json:5`<br>`data/dialogues/spare_anchor.json:103` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→none |
| 관련 문서 | [spare_anchor](../04_Dialogue_Database/spare_anchor.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-048 이세른과 마렌: isern_reversed_calc

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-048 |
| 목적 | 이세른과 마렌: isern_reversed_calc |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `isern_memory_restored` · 꺼져 있어야 할 깃발: `maren_freed` |
| 빠른 시작 | `godot --path . -- --load=talk_17_gnomon --flags=isern_memory_restored --goto=183,15 --debug=1` |
| 필요한 캐릭터·아이템 | 이세른 몰라스이(가) 파티에 있어야 한다 |
| 행동 | 마렌에게 말을 건다. |
| 대화 선택지 | greet → 1번 「(이세른이 마렌 앞에 선다)」<br>isern → 1번 「계산을 뒤집어요, 이세른.」 |
| 예상 결과 | reversed 노드에 닿는다: 「이세른이 15년 전의 식 위에 새 줄을 긋습니다. 그러자 일곱째 점이 탑 꼭대기를 비켜 갑니다. 이세른이 당신을 돌아봅니다. 이세른: 「[ste」 |
| 확인할 월드 상태 | `isern_reversed_calc` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [isern_maren](../04_Dialogue_Database/isern_maren.md) — 구역 진입 대화 조건<br>대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 6 — 선택지 조건 |
| 실패 시 확인할 사항 | isern_maren 조건과 reversed 노드의 효과를 본다 |
| 원본 | `data/maps/gnomon.json:837`<br>`data/dialogues/isern_maren.json:158` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→isern→reversed |
| 관련 문서 | [isern_maren](../04_Dialogue_Database/isern_maren.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-049 이세른과 마렌: isern_took_heir

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-049 |
| 목적 | 이세른과 마렌: isern_took_heir |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `maren_freed` |
| 빠른 시작 | `godot --path . -- --load=talk_17_gnomon --goto=183,15 --debug=1` |
| 필요한 캐릭터·아이템 | 이세른 몰라스이(가) 파티에 있어야 한다 |
| 행동 | 마렌에게 말을 건다. |
| 대화 선택지 | greet → 1번 「(이세른이 마렌 앞에 선다)」<br>isern → 3번 「왕의 제안을 받아들여요.」 |
| 예상 결과 | heir 노드에 닿는다: 「천장의 목소리가 부드러워집니다. 베스페론: 「[smile][wave]잘 왔다, 아이야.[/wave] 네 자리는 그동안 한 번도 치우지 않았단다.」 |
| 확인할 월드 상태 | `isern_took_heir` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [isern_maren](../04_Dialogue_Database/isern_maren.md) — 구역 진입 대화 조건<br>대화 [isern_maren](../04_Dialogue_Database/isern_maren.md) — 시작 노드 갈림(after_heir)<br>에필로그 `isern/isern_6` — 에필로그 장면<br>에필로그 `isern/isern_7` — 에필로그 장면 |
| 실패 시 확인할 사항 | isern_maren 조건과 heir 노드의 효과를 본다 |
| 원본 | `data/maps/gnomon.json:837`<br>`data/dialogues/isern_maren.json:189` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→isern→heir |
| 관련 문서 | [isern_maren](../04_Dialogue_Database/isern_maren.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-050 이세른과 마렌: isern_fled_with_maren

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-050 |
| 목적 | 이세른과 마렌: isern_fled_with_maren |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `maren_freed` |
| 빠른 시작 | `godot --path . -- --load=talk_17_gnomon --goto=183,15 --debug=1` |
| 필요한 캐릭터·아이템 | 이세른 몰라스이(가) 파티에 있어야 한다 |
| 행동 | 마렌에게 말을 건다. |
| 대화 선택지 | greet → 1번 「(이세른이 마렌 앞에 선다)」<br>isern → 5번 「계산은 두고, 마렌을 데리고 가요.」 |
| 예상 결과 | fled 노드에 닿는다: 「이세른이 마렌의 손을 잡습니다. 이세른: 「[smile]가자. 남쪽 바다로. 별이 잘 보인대.[/smile]」 계단 앞에서 이세른이 당신을 돌아」 |
| 확인할 월드 상태 | `isern_fled_with_maren` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [isern_maren](../04_Dialogue_Database/isern_maren.md) — 구역 진입 대화 조건<br>에필로그 `isern/isern_8` — 에필로그 장면 |
| 실패 시 확인할 사항 | isern_maren 조건과 fled 노드의 효과를 본다 |
| 원본 | `data/maps/gnomon.json:837`<br>`data/dialogues/isern_maren.json:204` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→isern→fled |
| 관련 문서 | [isern_maren](../04_Dialogue_Database/isern_maren.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-051 마지막 종: act3_sun_set_free

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-051 |
| 목적 | 마지막 종: act3_sun_set_free |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=10 --create=0 --flags=act3_vesperon_fell --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 10. |
| 대화 선택지 | greet → 1번 「(해가 지게 둔다)」 |
| 예상 결과 | free_fell 노드에 닿는다: 「[slow]해가 집니다.[/slow] 15년 만입니다. 하늘이 보라에서 남색으로, 남색에서 검정으로 넘어갑니다. 그리고 그 검은 하늘에, 별이 」 |
| 확인할 월드 상태 | `act3_sun_set_free` 켜짐 |
| 후속 콘텐츠 | 에필로그 `world/names_read` — 에필로그 장면<br>에필로그 `world/sunset` — 에필로그 장면<br>에필로그 `regions/gate_village` — 에필로그 장면<br>에필로그 `regions/sanctuary` — 에필로그 장면<br>에필로그 `regions/greyears_wake` — 에필로그 장면<br>에필로그 `regions/den_pup` — 에필로그 장면<br>그 밖의 8곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | last_bell 조건과 free_fell 노드의 효과를 본다 |
| 원본 | `data/dialogues/last_bell.json:5`<br>`data/dialogues/last_bell.json:99` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→free_fell |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-052 마지막 종: act3_sun_set_free

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-052 |
| 목적 | 마지막 종: act3_sun_set_free |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell`, `act3_vesperon_yielded` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=10 --create=0 --flags=act3_vesperon_fell,act3_vesperon_yielded --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 10. |
| 대화 선택지 | greet → 2번 「(해가 지게 둔다. 늙은 왕이 이름을 읽는다)」 |
| 예상 결과 | free_yielded 노드에 닿는다: 「베스페론이 마지막 이름을 읽습니다. 자기 이름입니다. 그리고 해가 집니다. 늙은 왕은 고개를 젖혀 별을 올려다봅니다. 베스페론: 「[sad][s」 |
| 확인할 월드 상태 | `act3_sun_set_free` 켜짐 |
| 후속 콘텐츠 | 에필로그 `world/names_read` — 에필로그 장면<br>에필로그 `world/sunset` — 에필로그 장면<br>에필로그 `regions/gate_village` — 에필로그 장면<br>에필로그 `regions/sanctuary` — 에필로그 장면<br>에필로그 `regions/greyears_wake` — 에필로그 장면<br>에필로그 `regions/den_pup` — 에필로그 장면<br>그 밖의 8곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | last_bell 조건과 free_yielded 노드의 효과를 본다 |
| 원본 | `data/dialogues/last_bell.json:5`<br>`data/dialogues/last_bell.json:117` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→free_yielded |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-053 마지막 종: act3_vesperon_caught_sun

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-053 |
| 목적 | 마지막 종: act3_vesperon_caught_sun |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell`, `act3_sided_with_vesperon` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=10 --create=0 --flags=act3_vesperon_fell,act3_sided_with_vesperon --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 10. |
| 대화 선택지 | greet → 5번 「(왕과 함께 당긴다)」 |
| 예상 결과 | vesperon 노드에 닿는다: 「당신과 왕이 함께 해를 당깁니다. 해는 지평선 바로 위에서 멈추고, 다시는 움직이지 않습니다. 베스페론이 소리 내어 웃습니다. 머리는 여전히 하」 |
| 확인할 월드 상태 | `act3_vesperon_caught_sun` 켜짐 |
| 후속 콘텐츠 | 에필로그 `world/king_god` — 에필로그 장면 |
| 실패 시 확인할 사항 | last_bell 조건과 vesperon 노드의 효과를 본다 |
| 원본 | `data/dialogues/last_bell.json:5`<br>`data/dialogues/last_bell.json:200` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→vesperon |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-054 마지막 종: act3_player_caught_sun

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-054 |
| 목적 | 마지막 종: act3_player_caught_sun |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell`, `act3_claimed_seat`, `mark_spread_3` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=10 --create=0 --flags=act3_vesperon_fell,act3_claimed_seat,mark_spread_3 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 10. |
| 대화 선택지 | greet → 3번 「(해를 잡는다)」 |
| 예상 결과 | player 노드에 닿는다: 「[gold]해[/gold]가 당신의 손바닥에 들어옵니다. 뜨겁지 않습니다. 세상의 모든 하루가 당신 손안에서 숨을 쉬고 있습니다. [slow]손」 |
| 확인할 월드 상태 | `act3_player_caught_sun` 켜짐 |
| 후속 콘텐츠 | 에필로그 `last/full` — 에필로그 장면 |
| 실패 시 확인할 사항 | last_bell 조건과 player 노드의 효과를 본다 |
| 원본 | `data/dialogues/last_bell.json:5`<br>`data/dialogues/last_bell.json:135` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→player |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-055 마지막 종: act3_rite_rewritten

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-055 |
| 목적 | 마지막 종: act3_rite_rewritten |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell`, `bruna_mantle_taken`, `isern_reversed_calc` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=10 --create=0 --flags=act3_vesperon_fell,bruna_mantle_taken,isern_reversed_calc --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 10. |
| 대화 선택지 | greet → 6번 「(이세른의 계산대로, 지는 해를 브루나에게 보낸다)」 |
| 예상 결과 | rewritten 노드에 닿는다: 「해가 이세른이 계산한 대로 각도를 바꿉니다. 아래층 계산의 방에서 이세른이 그 각도를 붙들고 있습니다. 해는 꼭대기가 아니라 브루나의 손등을 향」 |
| 확인할 월드 상태 | `act3_rite_rewritten` 켜짐 |
| 후속 콘텐츠 | 에필로그 `world/gentle` — 에필로그 장면<br>에필로그 `regions/gate_evening` — 에필로그 장면<br>에필로그 `regions/sanctuary` — 에필로그 장면<br>에필로그 `regions/den_pup` — 에필로그 장면<br>에필로그 `regions/ashcloaks` — 에필로그 장면<br>에필로그 `torvan/torvan_3` — 에필로그 장면<br>그 밖의 2곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | last_bell 조건과 rewritten 노드의 효과를 본다 |
| 원본 | `data/dialogues/last_bell.json:5`<br>`data/dialogues/last_bell.json:218` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→rewritten |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-056 마지막 종: act3_gnomon_shattered

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-056 |
| 목적 | 마지막 종: act3_gnomon_shattered |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=10 --create=0 --flags=act3_vesperon_fell --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 10. |
| 대화 선택지 | greet → 7번 「(해시계 바늘을 부순다. 해를 붙든 것이 한꺼번에 풀리도록)」 |
| 예상 결과 | shatter 노드에 닿는다: 「바늘이 부러집니다. 붙들어 줄 것을 잃은 해가 한순간에 떨어집니다. 칼레단 전체가 15년을 한꺼번에 받습니다. 꽃을 던지던 손도, 웃던 입도, 」 |
| 확인할 월드 상태 | `act3_gnomon_shattered` 켜짐 |
| 후속 콘텐츠 | 에필로그 `world/shattered` — 에필로그 장면<br>에필로그 `torvan/torvan_6` — 에필로그 장면 |
| 실패 시 확인할 사항 | last_bell 조건과 shatter 노드의 효과를 본다 |
| 원본 | `data/dialogues/last_bell.json:5`<br>`data/dialogues/last_bell.json:236` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→shatter |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-057 세상의 끝모습: world_sun_set

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-057 |
| 목적 | 세상의 끝모습: world_sun_set |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=10 --create=0 --flags=act3_vesperon_fell --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 10. |
| 대화 선택지 | greet → 1번 「(해가 지게 둔다)」 |
| 예상 결과 | free_fell 노드에 닿는다: 「[slow]해가 집니다.[/slow] 15년 만입니다. 하늘이 보라에서 남색으로, 남색에서 검정으로 넘어갑니다. 그리고 그 검은 하늘에, 별이 」 |
| 확인할 월드 상태 | `world_sun_set` 켜짐 |
| 후속 콘텐츠 | 컷신 `gnomon_last_light`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건<br>에필로그 `regions/mill` — 에필로그 장면<br>에필로그 `byroads/fenel_mother` — 에필로그 장면<br>에필로그 `byroads/fenel_name` — 에필로그 장면<br>에필로그 `byroads/orel_beds` — 에필로그 장면<br>에필로그 `torvan/torvan_1` — 에필로그 장면<br>그 밖의 25곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | last_bell 조건과 free_fell 노드의 효과를 본다 |
| 원본 | `data/dialogues/last_bell.json:5`<br>`data/dialogues/last_bell.json:99` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→free_fell |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-058 세상의 끝모습: world_sun_set

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-058 |
| 목적 | 세상의 끝모습: world_sun_set |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell`, `act3_vesperon_yielded` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=10 --create=0 --flags=act3_vesperon_fell,act3_vesperon_yielded --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 10. |
| 대화 선택지 | greet → 2번 「(해가 지게 둔다. 늙은 왕이 이름을 읽는다)」 |
| 예상 결과 | free_yielded 노드에 닿는다: 「베스페론이 마지막 이름을 읽습니다. 자기 이름입니다. 그리고 해가 집니다. 늙은 왕은 고개를 젖혀 별을 올려다봅니다. 베스페론: 「[sad][s」 |
| 확인할 월드 상태 | `world_sun_set` 켜짐 |
| 후속 콘텐츠 | 컷신 `gnomon_last_light`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건<br>에필로그 `regions/mill` — 에필로그 장면<br>에필로그 `byroads/fenel_mother` — 에필로그 장면<br>에필로그 `byroads/fenel_name` — 에필로그 장면<br>에필로그 `byroads/orel_beds` — 에필로그 장면<br>에필로그 `torvan/torvan_1` — 에필로그 장면<br>그 밖의 25곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | last_bell 조건과 free_yielded 노드의 효과를 본다 |
| 원본 | `data/dialogues/last_bell.json:5`<br>`data/dialogues/last_bell.json:117` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→free_yielded |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-059 세상의 끝모습: world_sun_set

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-059 |
| 목적 | 세상의 끝모습: world_sun_set |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell`, `act3_claimed_seat`, `mark_spread_3` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=10 --create=0 --flags=act3_vesperon_fell,act3_claimed_seat,mark_spread_3 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 10. |
| 대화 선택지 | greet → 3번 「(해를 잡는다)」<br>player → 1번 「(손가락을 편다. 끝을 남긴다)」 |
| 예상 결과 | keep 노드에 닿는다: 「당신은 하루를 닫습니다. 잠든 사람이 깨지 않게 문을 닫을 때처럼, 소리가 나지 않게 닫습니다. [slow]해가 집니다. 당신의 손으로.[/sl」 |
| 확인할 월드 상태 | `world_sun_set` 켜짐 |
| 후속 콘텐츠 | 컷신 `gnomon_last_light`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건<br>에필로그 `regions/mill` — 에필로그 장면<br>에필로그 `byroads/fenel_mother` — 에필로그 장면<br>에필로그 `byroads/fenel_name` — 에필로그 장면<br>에필로그 `byroads/orel_beds` — 에필로그 장면<br>에필로그 `torvan/torvan_1` — 에필로그 장면<br>그 밖의 25곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | last_bell 조건과 keep 노드의 효과를 본다 |
| 원본 | `data/dialogues/last_bell.json:5`<br>`data/dialogues/last_bell.json:164` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→player→keep |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-060 세상의 끝모습: world_sun_set

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-060 |
| 목적 | 세상의 끝모습: world_sun_set |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell`, `bruna_mantle_taken`, `isern_reversed_calc` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=10 --create=0 --flags=act3_vesperon_fell,bruna_mantle_taken,isern_reversed_calc --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 10. |
| 대화 선택지 | greet → 6번 「(이세른의 계산대로, 지는 해를 브루나에게 보낸다)」 |
| 예상 결과 | rewritten 노드에 닿는다: 「해가 이세른이 계산한 대로 각도를 바꿉니다. 아래층 계산의 방에서 이세른이 그 각도를 붙들고 있습니다. 해는 꼭대기가 아니라 브루나의 손등을 향」 |
| 확인할 월드 상태 | `world_sun_set` 켜짐 |
| 후속 콘텐츠 | 컷신 `gnomon_last_light`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건<br>에필로그 `regions/mill` — 에필로그 장면<br>에필로그 `byroads/fenel_mother` — 에필로그 장면<br>에필로그 `byroads/fenel_name` — 에필로그 장면<br>에필로그 `byroads/orel_beds` — 에필로그 장면<br>에필로그 `torvan/torvan_1` — 에필로그 장면<br>그 밖의 25곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | last_bell 조건과 rewritten 노드의 효과를 본다 |
| 원본 | `data/dialogues/last_bell.json:5`<br>`data/dialogues/last_bell.json:218` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→rewritten |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-061 세상의 끝모습: world_sun_set

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-061 |
| 목적 | 세상의 끝모습: world_sun_set |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=10 --create=0 --flags=act3_vesperon_fell --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 10. |
| 대화 선택지 | greet → 7번 「(해시계 바늘을 부순다. 해를 붙든 것이 한꺼번에 풀리도록)」 |
| 예상 결과 | shatter 노드에 닿는다: 「바늘이 부러집니다. 붙들어 줄 것을 잃은 해가 한순간에 떨어집니다. 칼레단 전체가 15년을 한꺼번에 받습니다. 꽃을 던지던 손도, 웃던 입도, 」 |
| 확인할 월드 상태 | `world_sun_set` 켜짐 |
| 후속 콘텐츠 | 컷신 `gnomon_last_light`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건<br>에필로그 `regions/mill` — 에필로그 장면<br>에필로그 `byroads/fenel_mother` — 에필로그 장면<br>에필로그 `byroads/fenel_name` — 에필로그 장면<br>에필로그 `byroads/orel_beds` — 에필로그 장면<br>에필로그 `torvan/torvan_1` — 에필로그 장면<br>그 밖의 25곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | last_bell 조건과 shatter 노드의 효과를 본다 |
| 원본 | `data/dialogues/last_bell.json:5`<br>`data/dialogues/last_bell.json:236` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→shatter |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-062 세상의 끝모습: world_endless

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-062 |
| 목적 | 세상의 끝모습: world_endless |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `gnomon_climbed` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 해시계탑 구역 「last_stair」(`last_stair`) · 조건이 맞는 동안 되풀이. |
| 대화 선택지 | greet → 2번 「(돌아선다. 해는 남의 손에 맡기고, 여기서 영영 떠난다)」 |
| 예상 결과 | away 노드에 닿는다: 「당신들은 계단을 내려가 성문을 지나고, 들판을 지나, 말없이 걷습니다. 등 뒤에서 [gold]일곱 번째 종[/gold]이 웁니다. 걸음이 빨라집」 |
| 확인할 월드 상태 | `world_endless` 켜짐 |
| 후속 콘텐츠 | 컷신 `gnomon_endless`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건<br>에필로그 `regions/house_grows` — 에필로그 장면<br>꺼짐: 에필로그 `regions/seventh_post` — 에필로그 장면<br>에필로그 `torvan/torvan_5` — 에필로그 장면<br>에필로그 `torvan/torvan_8` — 에필로그 장면<br>에필로그 `tis/tis_2` — 에필로그 장면<br>그 밖의 10곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | gnomon_threshold 조건과 away 노드의 효과를 본다 |
| 원본 | `data/dialogues/gnomon_threshold.json:5`<br>`data/dialogues/gnomon_threshold.json:58` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→away |
| 관련 문서 | [gnomon_threshold](../04_Dialogue_Database/gnomon_threshold.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-063 세상의 끝모습: world_endless

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-063 |
| 목적 | 세상의 끝모습: world_endless |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell`, `act3_claimed_seat`, `mark_spread_3` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=10 --create=0 --flags=act3_vesperon_fell,act3_claimed_seat,mark_spread_3 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 10. |
| 대화 선택지 | greet → 3번 「(해를 잡는다)」<br>player → 2번 「(손을 쥔다. 끝을 없앤다)」 |
| 예상 결과 | erase 노드에 닿는다: 「당신은 손을 쥡니다. 그러자 해가 멈춥니다. [drop]이번에는 영원히.[/drop] 당신의 손안에서 멈춥니다.」 |
| 확인할 월드 상태 | `world_endless` 켜짐 |
| 후속 콘텐츠 | 컷신 `gnomon_endless`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건<br>에필로그 `regions/house_grows` — 에필로그 장면<br>꺼짐: 에필로그 `regions/seventh_post` — 에필로그 장면<br>에필로그 `torvan/torvan_5` — 에필로그 장면<br>에필로그 `torvan/torvan_8` — 에필로그 장면<br>에필로그 `tis/tis_2` — 에필로그 장면<br>그 밖의 10곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | last_bell 조건과 erase 노드의 효과를 본다 |
| 원본 | `data/dialogues/last_bell.json:5`<br>`data/dialogues/last_bell.json:182` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→player→erase |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## DB-064 세상의 끝모습: world_endless

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | DB-064 |
| 목적 | 세상의 끝모습: world_endless |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell`, `act3_sided_with_vesperon` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=10 --create=0 --flags=act3_vesperon_fell,act3_sided_with_vesperon --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 10. |
| 대화 선택지 | greet → 5번 「(왕과 함께 당긴다)」 |
| 예상 결과 | vesperon 노드에 닿는다: 「당신과 왕이 함께 해를 당깁니다. 해는 지평선 바로 위에서 멈추고, 다시는 움직이지 않습니다. 베스페론이 소리 내어 웃습니다. 머리는 여전히 하」 |
| 확인할 월드 상태 | `world_endless` 켜짐 |
| 후속 콘텐츠 | 컷신 `gnomon_endless`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건<br>에필로그 `regions/house_grows` — 에필로그 장면<br>꺼짐: 에필로그 `regions/seventh_post` — 에필로그 장면<br>에필로그 `torvan/torvan_5` — 에필로그 장면<br>에필로그 `torvan/torvan_8` — 에필로그 장면<br>에필로그 `tis/tis_2` — 에필로그 장면<br>그 밖의 10곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | last_bell 조건과 vesperon 노드의 효과를 본다 |
| 원본 | `data/dialogues/last_bell.json:5`<br>`data/dialogues/last_bell.json:200` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→vesperon |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

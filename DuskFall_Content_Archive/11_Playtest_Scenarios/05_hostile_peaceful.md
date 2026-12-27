# 적대와 평화

시험 156개.

## HP-001 원장 세레이(abbess_serei): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-001 |
| 목적 | 원장 세레이(abbess_serei): 싸우게 되는 길 |
| 시작 조건 | 저녁의 집 본원 · 켜져 있어야 할 깃발: `serei_went_down` · 꺼져 있어야 할 깃발: `dead_serei`, `evening_lamp_broken` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --flags=serei_went_down --goto=82,34 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 원장 세레이에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | shelter → 6번 「(저녁 등불을 깬다)」 |
| 예상 결과 | freed_fight 노드에 닿는다: 「등불이 깨지자 줄마다 기침이 터져 나옵니다. 세레이는 바닥에 흩어진 유리 조각을 맨손으로 그러모읍니다. 「무슨 짓을— 이분들이 아파요! 안 들려」<br>전투가 시작된다 |
| 확인할 월드 상태 | `evening_lamp_broken` 켜짐(대화 때)<br>`house_kept_freed` 켜짐(이긴 뒤) |
| 후속 콘텐츠 | 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(lamp_broken)<br>꺼짐: 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 6 — 선택지 조건<br>꺼짐: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_0.md)(`long_shadow_0`) — 인물·적 등장 조건<br>꺼짐: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_0.md)(`long_shadow_1`) — 인물·적 등장 조건<br>꺼짐: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_2.md)(`long_shadow_2`) — 인물·적 등장 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 맵 변화 `evening_lamp_broken` — 맵 변화: break<br>그 밖의 58곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | abbess_serei 조건과 freed_fight 노드의 효과를 본다 |
| 원본 | `data/maps/house_of_evening.json:472`<br>`data/dialogues/abbess_serei.json:54` |
| 미리 돌려 본 결과 | 엔진에서 확인: shelter→freed_fight (전투는 시작까지) |
| 관련 문서 | [abbess_serei](../04_Dialogue_Database/abbess_serei.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## HP-002 원장 세레이(abbess_serei): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-002 |
| 목적 | 원장 세레이(abbess_serei): 싸우게 되는 길 |
| 시작 조건 | 저녁의 집 본원 · 켜져 있어야 할 깃발: `serei_went_down` · 꺼져 있어야 할 깃발: `dead_serei` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --flags=serei_went_down --goto=82,34 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 원장 세레이에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | shelter → 8번 「이제 이 집은 우리 거야. 수사들부터 물려.」 (판정 위협(매력) DC 18 — 실패) |
| 예상 결과 | seize_fight 노드에 닿는다: 「원장은 화를 내지 않습니다. 가까운 줄의 담요부터 여며 주고, 그러고 나서야 수사들을 향해 손을 듭니다. 「[stern]목소리를 낮춰 주시겠어요」<br>전투가 시작된다 |
| 확인할 월드 상태 | `house_seized` 켜짐(이긴 뒤) |
| 후속 콘텐츠 | 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(after)<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 6 — 선택지 조건<br>대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건<br>그 밖의 4곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | abbess_serei 조건과 seize_fight 노드의 효과를 본다 |
| 원본 | `data/maps/house_of_evening.json:472`<br>`data/dialogues/abbess_serei.json:57` |
| 미리 돌려 본 결과 | 엔진에서 확인: shelter→seize_fight (전투는 시작까지) |
| 관련 문서 | [abbess_serei](../04_Dialogue_Database/abbess_serei.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## HP-003 원장 세레이(abbess_serei): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-003 |
| 목적 | 원장 세레이(abbess_serei): 싸우게 되는 길 |
| 시작 조건 | 저녁의 집 본원 · 켜져 있어야 할 깃발: `evening_lamp_broken` · 꺼져 있어야 할 깃발: `serei_went_down`, `dead_serei` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --flags=evening_lamp_broken --goto=113,66 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 원장 세레이에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | 없음 |
| 예상 결과 | lamp_broken 노드에 닿는다: 「깨진 등불 아래에서 앞줄 사람들이 무릎을 꿇고 숨을 몰아쉽니다. 그 등을 쓸어 주던 세레이가 고개를 드는데, 늘 있던 웃음이 보이지 않습니다. 」<br>전투가 시작된다 |
| 확인할 월드 상태 | `house_kept_freed` 켜짐(이긴 뒤) |
| 후속 콘텐츠 | 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(after)<br>대화 [fenel_last/line](../04_Dialogue_Database/fenel_last.md#node-line) 선택지 2 — 선택지 조건<br>대화 [house_cook](../04_Dialogue_Database/house_cook.md) — 시작 노드 갈림(freed)<br>대화 [house_doubter](../04_Dialogue_Database/house_doubter.md) — 시작 노드 갈림(freed)<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건<br>그 밖의 50곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | abbess_serei 조건과 lamp_broken 노드의 효과를 본다 |
| 원본 | `data/maps/house_of_evening.json:461`<br>`data/dialogues/abbess_serei.json:60` |
| 미리 돌려 본 결과 | 엔진에서 확인: lamp_broken (전투는 시작까지) |
| 관련 문서 | [abbess_serei](../04_Dialogue_Database/abbess_serei.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## HP-004 원장 세레이(abbess_serei): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-004 |
| 목적 | 원장 세레이(abbess_serei): 싸우지 않는 길 |
| 시작 조건 | 저녁의 집 본원 · 켜져 있어야 할 깃발: `serei_went_down` · 꺼져 있어야 할 깃발: `dead_serei` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --flags=serei_went_down --goto=82,34 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 원장 세레이에게 말을 건다. |
| 대화 선택지 | shelter → 4번 「이 사람들을 놓아주세요.」 (판정 설득(매력) DC 18 — 성공) |
| 예상 결과 | freed_peace 노드에 닿는다: 「세레이는 앞줄의 투명한 얼굴들을 하나씩 들여다봅니다. 「[sad]…돌려주실 거라고 믿었어요. 믿어야 했어요. 안 믿으면 [tremble]내가 이」 |
| 확인할 월드 상태 | `house_kept_freed` 켜짐 |
| 후속 콘텐츠 | 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(after)<br>대화 [fenel_last/line](../04_Dialogue_Database/fenel_last.md#node-line) 선택지 2 — 선택지 조건<br>대화 [house_cook](../04_Dialogue_Database/house_cook.md) — 시작 노드 갈림(freed)<br>대화 [house_doubter](../04_Dialogue_Database/house_doubter.md) — 시작 노드 갈림(freed)<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건<br>그 밖의 50곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | abbess_serei 조건과 freed_peace 노드의 효과를 본다 |
| 원본 | `data/maps/house_of_evening.json:472`<br>`data/dialogues/abbess_serei.json:53` |
| 미리 돌려 본 결과 | 엔진에서 확인: shelter→freed_peace |
| 관련 문서 | [abbess_serei](../04_Dialogue_Database/abbess_serei.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## HP-005 원장 세레이(abbess_serei): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-005 |
| 목적 | 원장 세레이(abbess_serei): 싸우지 않는 길 |
| 시작 조건 | 저녁의 집 본원 · 켜져 있어야 할 깃발: `serei_went_down` · 꺼져 있어야 할 깃발: `dead_serei` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --flags=serei_went_down --goto=82,34 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 원장 세레이에게 말을 건다. |
| 대화 선택지 | shelter → 7번 「그대로 두세요. 대신 왕께 가는 길을 열어 주세요.」 |
| 예상 결과 | protected 노드에 닿는다: 「「[smile]고마워요. 이분들도 고마워하실 거예요. 해시계탑 문은 우리 사제들이 열어요. 마지막 저녁에 오시겠어요? 왕의 손님으로요.[/smi」 |
| 확인할 월드 상태 | `house_protected` 켜짐 |
| 후속 콘텐츠 | 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(after)<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건<br>그 밖의 4곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | abbess_serei 조건과 protected 노드의 효과를 본다 |
| 원본 | `data/maps/house_of_evening.json:472`<br>`data/dialogues/abbess_serei.json:55` |
| 미리 돌려 본 결과 | 엔진에서 확인: shelter→protected |
| 관련 문서 | [abbess_serei](../04_Dialogue_Database/abbess_serei.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## HP-006 원장 세레이(abbess_serei): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-006 |
| 목적 | 원장 세레이(abbess_serei): 싸우지 않는 길 |
| 시작 조건 | 저녁의 집 본원 · 켜져 있어야 할 깃발: `serei_went_down` · 꺼져 있어야 할 깃발: `dead_serei` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --flags=serei_went_down --goto=82,34 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 원장 세레이에게 말을 건다. |
| 대화 선택지 | shelter → 8번 「이제 이 집은 우리 거야. 수사들부터 물려.」 (판정 위협(매력) DC 18 — 성공) |
| 예상 결과 | seized 노드에 닿는다: 「세레이가 허리에 찬 열쇠 꾸러미를 풀어 당신에게 내밀자, 수사들이 서로 얼굴을 봅니다. 「…저녁은 누구의 것도 아니에요. 그래도, 좋아요. 왕께」 |
| 확인할 월드 상태 | `house_seized` 켜짐 |
| 후속 콘텐츠 | 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(after)<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 6 — 선택지 조건<br>대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건<br>그 밖의 4곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | abbess_serei 조건과 seized 노드의 효과를 본다 |
| 원본 | `data/maps/house_of_evening.json:472`<br>`data/dialogues/abbess_serei.json:56` |
| 미리 돌려 본 결과 | 엔진에서 확인: shelter→seized |
| 관련 문서 | [abbess_serei](../04_Dialogue_Database/abbess_serei.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## HP-007 사이라 벨(ashcloak_ambush): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-007 |
| 목적 | 사이라 벨(ashcloak_ambush): 싸우게 되는 길 |
| 시작 조건 | 언덕길 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ember_road --level=3 --create=0 --goto=40,29 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 사이라 벨에게 말을 건다.<br>이어지는 전투에서 이긴다.<br>상대는 HP 50%에서 물러난다(`ashcloak_fled`). 무릎을 꿇었을 때 더 때리면 죽는다. 죽어야 켜지는 깃발은 이렇게 확인한다. |
| 대화 선택지 | greet → 5번 「활 내려. 다섯으로는 우리 못 막아.」 (판정 위협(매력) DC 16 — 실패) |
| 예상 결과 | fight 노드에 닿는다: 「시위가 끝까지 당겨집니다. 사이라의 손이 내내 떨리고 있었는데, 이제 떨리지 않습니다. 「[angry]빌어먹을. …베스페론한테 넘기느니 여기서 」<br>전투가 시작된다 |
| 확인할 월드 상태 | `knows_vesperon_name` 켜짐(대화 때)<br>`ashcloak_slain` 켜짐(이긴 뒤) |
| 후속 콘텐츠 | 대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) — 구역 진입 대화 조건<br>대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [kiln_couple](../04_Dialogue_Database/kiln_couple.md) — 시작 노드 갈림(after_slain)<br>대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 1 — 선택지 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)(`hunt_avenger_0`) — 인물·적 등장 조건<br>그 밖의 27곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | ashcloak_ambush 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/ember_road.json:562`<br>`data/dialogues/ashcloak_ambush.json:263` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→fight (전투는 시작까지) |
| 관련 문서 | [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md), [언덕길](../02_World_and_Maps/ember_road.md) |

## HP-008 사이라 벨(ashcloak_ambush): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-008 |
| 목적 | 사이라 벨(ashcloak_ambush): 싸우지 않는 길 |
| 시작 조건 | 언덕길 · 켜져 있어야 할 깃발: `kiln_message` |
| 빠른 시작 | `godot --path . -- --map=ember_road --level=3 --create=0 --flags=kiln_message --goto=40,29 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 사이라 벨에게 말을 건다. |
| 대화 선택지 | greet → 1번 「메라가 안부 전하래요. 죽 남았다고.」<br>mera → 1번 「죽 식기 전에 같이 내려가요.」 (판정 설득(매력) DC 10 — 성공) |
| 예상 결과 | truce 노드에 닿는다: 「사이라가 제일 먼저 시위를 풉니다. 「[tired]…내려. 다들 내려.[/tired]」 그 말에 바위 위 여기저기서 참았던 숨을 내쉽니다. 「[」 |
| 확인할 월드 상태 | `ashcloak_truce` 켜짐 |
| 후속 콘텐츠 | 대화 [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md) — 시작 노드 갈림(settled)<br>대화 [eve_of_border/greet](../04_Dialogue_Database/eve_of_border.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [kiln_couple](../04_Dialogue_Database/kiln_couple.md) — 시작 노드 갈림(after_truce)<br>대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 6 — 선택지 조건<br>꺼짐: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_scout_0)(`crater_scout_0`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md)(`crater_ally_0`) — 인물·적 등장 조건<br>그 밖의 4곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | ashcloak_ambush 조건과 truce 노드의 효과를 본다 |
| 원본 | `data/maps/ember_road.json:562`<br>`data/dialogues/ashcloak_ambush.json:221` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→mera→truce |
| 관련 문서 | [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md), [언덕길](../02_World_and_Maps/ember_road.md) |

## HP-009 사이라 벨(ashcloak_ambush): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-009 |
| 목적 | 사이라 벨(ashcloak_ambush): 싸우지 않는 길 |
| 시작 조건 | 언덕길 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ember_road --level=3 --create=0 --goto=40,29 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 사이라 벨에게 말을 건다. |
| 대화 선택지 | greet → 5번 「활 내려. 다섯으로는 우리 못 막아.」 (판정 위협(매력) DC 16 — 성공) |
| 예상 결과 | withdraw 노드에 닿는다: 「기사 하나가 먼저 활을 내립니다. 사이라가 그쪽을 노려보지만 말리지는 않습니다. 「[stern]…내려. 다 내려. 착각하지 마. 너희가 센 게 」 |
| 확인할 월드 상태 | `ashcloak_fled` 켜짐<br>`knows_vesperon_name` 켜짐 |
| 후속 콘텐츠 | 대화 [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md) — 시작 노드 갈림(settled)<br>대화 [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) — 구역 진입 대화 조건<br>대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 7 — 선택지 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md)(`hunt_scout_0`) — 인물·적 등장 조건<br>그 밖의 3곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | ashcloak_ambush 조건과 withdraw 노드의 효과를 본다 |
| 원본 | `data/maps/ember_road.json:562`<br>`data/dialogues/ashcloak_ambush.json:242` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→withdraw |
| 관련 문서 | [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md), [언덕길](../02_World_and_Maps/ember_road.md) |

## HP-010 재망토 정찰대(ashcloak_hunt): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-010 |
| 목적 | 재망토 정찰대(ashcloak_hunt): 싸우게 되는 길 |
| 시작 조건 | 호박 평원 · 켜져 있어야 할 깃발: `ashcloak_fled`, `mark_spread_2` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=ashcloak_fled,mark_spread_2 --goto=39,18 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 재망토 정찰대에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 2번 「(소매를 내려 손등을 가린다)」 |
| 예상 결과 | spread 노드에 닿는다: 「「[sad]가려도 보인다. 거기까지 번졌잖아. …[shake]시발,[/shake] 안 번지길 바랐는데.[/sad]」」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | ashcloak_hunt 조건과 spread 노드의 효과를 본다 |
| 원본 | `data/maps/amber_fields.json:965`<br>`data/dialogues/ashcloak_hunt.json:76` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→spread (전투는 시작까지) |
| 관련 문서 | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## HP-011 재망토 정찰대(ashcloak_hunt): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-011 |
| 목적 | 재망토 정찰대(ashcloak_hunt): 싸우게 되는 길 |
| 시작 조건 | 호박 평원 · 켜져 있어야 할 깃발: `ashcloak_fled`, `ashcloak_slain` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=ashcloak_fled,ashcloak_slain --goto=39,18 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 재망토 정찰대에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 3번 「(망토들의 얼굴을 살핀다)」 |
| 예상 결과 | vengeance 노드에 닿는다: 「「[angry]언덕길에서 다섯. 전부 내 밥을 나눠 먹던 놈들이다. 이름은 하나씩 불러 주지. [red]네놈들이 뒈질 때까지,[/red] [sl」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | ashcloak_hunt 조건과 vengeance 노드의 효과를 본다 |
| 원본 | `data/maps/amber_fields.json:965`<br>`data/dialogues/ashcloak_hunt.json:89` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→vengeance (전투는 시작까지) |
| 관련 문서 | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## HP-012 재망토 정찰대(ashcloak_hunt): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-012 |
| 목적 | 재망토 정찰대(ashcloak_hunt): 싸우지 않는 길 |
| 시작 조건 | 호박 평원 · 켜져 있어야 할 깃발: `ashcloak_fled` · 꺼져 있어야 할 깃발: `mark_spread_2` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=ashcloak_fled --goto=39,18 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 재망토 정찰대에게 말을 건다. |
| 대화 선택지 | greet → 1번 「(손등을 들어 보인다)」 |
| 예상 결과 | pass 노드에 닿는다: 「「…아직 안 번졌군. 부관님 말이 맞았어. 가라. 오늘은 못 본 걸로 한다.」」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | ashcloak_hunt 조건과 pass 노드의 효과를 본다 |
| 원본 | `data/maps/amber_fields.json:965`<br>`data/dialogues/ashcloak_hunt.json:63` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→pass |
| 관련 문서 | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## HP-013 통행소 산적(bandit_toll): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-013 |
| 목적 | 통행소 산적(bandit_toll): 싸우게 되는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=73,72 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 통행소 산적에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 1번 「물이 이렇게 얕은데 다리값을 내라고? 하류로 돌아가면 한 푼도 못 받을 텐데.」 (판정 설득(매력) DC 15 — 실패) |
| 예상 결과 | angry 노드에 닿는다: 「「주둥이 놀리는 값은 따로 받아야겠네. [shout]개자식들, 주머니째 털어 버려![/shout]」」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | bandit_toll 조건과 angry 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:722`<br>`data/dialogues/bandit_toll.json:23` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→angry (전투는 시작까지) |
| 관련 문서 | [bandit_toll](../04_Dialogue_Database/bandit_toll.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-014 통행소 산적(bandit_toll): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-014 |
| 목적 | 통행소 산적(bandit_toll): 싸우게 되는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=73,72 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 통행소 산적에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 5번 「통행세는 칼끝으로 낼게. 누가 먼저 받을래?」 |
| 예상 결과 | fight 노드에 닿는다: 「「[stern]야, 느그 어미가 너 다리 밑에서 주웠다고 하디? 잘됐네. 거기 도로 처박아 줄게.[/stern]」 그런데 웃는 놈이 하나도 없습」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | bandit_toll 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:722`<br>`data/dialogues/bandit_toll.json:24` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→fight (전투는 시작까지) |
| 관련 문서 | [bandit_toll](../04_Dialogue_Database/bandit_toll.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-015 통행소 산적(bandit_toll): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-015 |
| 목적 | 통행소 산적(bandit_toll): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=73,72 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 통행소 산적에게 말을 건다. |
| 대화 선택지 | greet → 1번 「물이 이렇게 얕은데 다리값을 내라고? 하류로 돌아가면 한 푼도 못 받을 텐데.」 (판정 설득(매력) DC 15 — 성공) |
| 예상 결과 | let_pass 노드에 닿는다: 「「[wary]…쳇. 재수가 없으려니까. 지나가. 마음 바뀌기 전에 빨리.[/wary]」」 |
| 확인할 월드 상태 | `bandit_toll_passed` 켜짐 |
| 후속 콘텐츠 | 대화 [bandit_toll](../04_Dialogue_Database/bandit_toll.md) — 시작 노드 갈림(settled) |
| 실패 시 확인할 사항 | bandit_toll 조건과 let_pass 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:722`<br>`data/dialogues/bandit_toll.json:19` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→let_pass |
| 관련 문서 | [bandit_toll](../04_Dialogue_Database/bandit_toll.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-016 통행소 산적(bandit_toll): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-016 |
| 목적 | 통행소 산적(bandit_toll): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `fears_captain` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=fears_captain --goto=73,72 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 통행소 산적에게 말을 건다. |
| 대화 선택지 | greet → 2번 「탑의 두목이 우리를 불렀어. 늦으면 네 탓이라고 전할게.」 (판정 기만(매력) DC 12 — 성공) |
| 예상 결과 | scared_pass 노드에 닿는다: 「「[tremble]두, 두목이?[/tremble] 시발, 그걸 왜 이제 말해! 올라가, 얼른. …우리가 붙잡았단 말은 하지 말고. 어?」」 |
| 확인할 월드 상태 | `bandit_toll_passed` 켜짐<br>`tower_bluff` 켜짐 |
| 후속 콘텐츠 | 대화 [bandit_toll](../04_Dialogue_Database/bandit_toll.md) — 시작 노드 갈림(settled)<br>대화 [tower_captain/greet](../04_Dialogue_Database/tower_captain.md#node-greet) 선택지 1 — 선택지 조건 |
| 실패 시 확인할 사항 | bandit_toll 조건과 scared_pass 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:722`<br>`data/dialogues/bandit_toll.json:20` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→scared_pass |
| 관련 문서 | [bandit_toll](../04_Dialogue_Database/bandit_toll.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-017 통행소 산적(bandit_toll): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-017 |
| 목적 | 통행소 산적(bandit_toll): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `fears_captain` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=fears_captain --goto=73,72 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 통행소 산적에게 말을 건다. |
| 대화 선택지 | greet → 3번 「탑 위 두목한테 맞는 게 무섭지? 두목은 저 위에 있고, 우리는 여기 있어.」 (판정 위협(매력) DC 12 — 성공) |
| 예상 결과 | flee 노드에 닿는다: 「산적 하나가 창을 내리자 나머지도 눈치를 보며 따라 내립니다. 다리로 가는 길이 열렸습니다. 「[wary]…두목한텐 아무도 안 지나갔다고 할 거」 |
| 확인할 월드 상태 | `bandit_toll_passed` 켜짐 |
| 후속 콘텐츠 | 대화 [bandit_toll](../04_Dialogue_Database/bandit_toll.md) — 시작 노드 갈림(settled) |
| 실패 시 확인할 사항 | bandit_toll 조건과 flee 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:722`<br>`data/dialogues/bandit_toll.json:21` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→flee |
| 관련 문서 | [bandit_toll](../04_Dialogue_Database/bandit_toll.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-018 통행소 산적(bandit_toll): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-018 |
| 목적 | 통행소 산적(bandit_toll): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=73,72 --debug=1` |
| 필요한 캐릭터·아이템 | 금화 40 |
| 행동 | 통행소 산적에게 말을 건다. |
| 대화 선택지 | greet → 4번 「자, 받아. (금화 40닢)」 |
| 예상 결과 | paid 노드에 닿는다: 「「[proud]진작 그럴 것이지. 탑 근처엔 얼씬도 하지 마라. 거긴 돈으로도 안 돼.[/proud]」」 |
| 확인할 월드 상태 | `bandit_toll_passed` 켜짐 |
| 후속 콘텐츠 | 대화 [bandit_toll](../04_Dialogue_Database/bandit_toll.md) — 시작 노드 갈림(settled) |
| 실패 시 확인할 사항 | bandit_toll 조건과 paid 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:722`<br>`data/dialogues/bandit_toll.json:22` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→paid |
| 관련 문서 | [bandit_toll](../04_Dialogue_Database/bandit_toll.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-019 굴의 어미(beast_den_alpha): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-019 |
| 목적 | 굴의 어미(beast_den_alpha): 싸우게 되는 길 |
| 시작 조건 | 언덕길 · 켜져 있어야 할 깃발: `animals` |
| 빠른 시작 | `godot --path . -- --map=ember_road --level=3 --create=0 --flags=animals --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 자리·물건에 말 걸기(살펴보기): 언덕길 세력 `den_wolves`.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 3번 「(천천히 뒤로 물러나 앉는다)」 (판정 동물 조련(지혜) DC 14 — 실패) |
| 예상 결과 | bite 노드에 닿는다: 「어미가 새끼를 타 넘어 당신 앞을 막아섭니다. 짖지도 않고 으르렁대지도 않습니다. 어두운 벽 쪽에서 [red]눈[/red]이 하나씩 켜집니다. 」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | beast_den_alpha 조건과 bite 노드의 효과를 본다 |
| 원본 | `data/dialogues/beast_den_alpha.json:7`<br>`data/dialogues/beast_den_alpha.json:25` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→bite |
| 관련 문서 | [beast_den_alpha](../04_Dialogue_Database/beast_den_alpha.md), [언덕길](../02_World_and_Maps/ember_road.md) |

## HP-020 굴의 어미(beast_den_alpha): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-020 |
| 목적 | 굴의 어미(beast_den_alpha): 싸우지 않는 길 |
| 시작 조건 | 언덕길 · 켜져 있어야 할 깃발: `animals`, `den_pup_known` |
| 빠른 시작 | `godot --path . -- --map=ember_road --level=3 --create=0 --flags=animals,den_pup_known --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 자리·물건에 말 걸기(살펴보기): 언덕길 세력 `den_wolves`. |
| 대화 선택지 | greet → 1번 「골짜기의 늑대가 말했어. 여기 안 깬 아이가 있다고.」 |
| 예상 결과 | told 노드에 닿는다: 「「[wary]찢긴 귀 냄새가 난다. 너한테서. 살았군. 셋도?[/wary]」 당신이 고개를 끄덕이자 큰 늑대가 길게 숨을 내쉽니다. 「가라. 굴」 |
| 확인할 월드 상태 | `den_wolves_spared` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | beast_den_alpha 조건과 told 노드의 효과를 본다 |
| 원본 | `data/dialogues/beast_den_alpha.json:7`<br>`data/dialogues/beast_den_alpha.json:17` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→told |
| 관련 문서 | [beast_den_alpha](../04_Dialogue_Database/beast_den_alpha.md), [언덕길](../02_World_and_Maps/ember_road.md) |

## HP-021 굴의 어미(beast_den_alpha): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-021 |
| 목적 | 굴의 어미(beast_den_alpha): 싸우지 않는 길 |
| 시작 조건 | 언덕길 · 켜져 있어야 할 깃발: `animals` |
| 빠른 시작 | `godot --path . -- --map=ember_road --level=3 --create=0 --flags=animals --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 자리·물건에 말 걸기(살펴보기): 언덕길 세력 `den_wolves`. |
| 대화 선택지 | greet → 4번 「(새끼의 가슴에 손을 대 보게 해 달라고 한다)」 (판정 의학(지혜) DC 13 — 성공) |
| 예상 결과 | heart 노드에 닿는다: 「손바닥을 대고 기다려도 아무것도 느껴지지 않습니다. 그런데 막 손을 떼려는 순간, 가슴 안쪽에서 톡 하고 한 번 뜁니다. 어미는 당신의 얼굴을 」 |
| 확인할 월드 상태 | `den_wolves_spared` 켜짐<br>`den_pup_promise` 켜짐 |
| 후속 콘텐츠 | 에필로그 `regions/den_pup` — 에필로그 장면 |
| 실패 시 확인할 사항 | beast_den_alpha 조건과 heart 노드의 효과를 본다 |
| 원본 | `data/dialogues/beast_den_alpha.json:7`<br>`data/dialogues/beast_den_alpha.json:22` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→heart |
| 관련 문서 | [beast_den_alpha](../04_Dialogue_Database/beast_den_alpha.md), [언덕길](../02_World_and_Maps/ember_road.md) |

## HP-022 굴의 어미(beast_den_alpha): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-022 |
| 목적 | 굴의 어미(beast_den_alpha): 싸우지 않는 길 |
| 시작 조건 | 언덕길 · 켜져 있어야 할 깃발: `animals` |
| 빠른 시작 | `godot --path . -- --map=ember_road --level=3 --create=0 --flags=animals --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 자리·물건에 말 걸기(살펴보기): 언덕길 세력 `den_wolves`. |
| 대화 선택지 | greet → 2번 「그 아이, 언제부터 이랬어?」<br>pup → 1번 「해가 지면 깨어날지도 몰라. 우리가 그걸 하러 가는 길이야.」 |
| 예상 결과 | wait 노드에 닿는다: 「「해가 지면.」 늑대는 그 말을 뼈다귀처럼 천천히 씹어 봅니다. 「기다린다. 기다리는 건 잘한다. 지나가라.」」 |
| 확인할 월드 상태 | `den_wolves_spared` 켜짐<br>`den_pup_promise` 켜짐 |
| 후속 콘텐츠 | 에필로그 `regions/den_pup` — 에필로그 장면 |
| 실패 시 확인할 사항 | beast_den_alpha 조건과 wait 노드의 효과를 본다 |
| 원본 | `data/dialogues/beast_den_alpha.json:7`<br>`data/dialogues/beast_den_alpha.json:23` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→pup→wait |
| 관련 문서 | [beast_den_alpha](../04_Dialogue_Database/beast_den_alpha.md), [언덕길](../02_World_and_Maps/ember_road.md) |

## HP-023 굴의 어미(beast_den_alpha): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-023 |
| 목적 | 굴의 어미(beast_den_alpha): 싸우지 않는 길 |
| 시작 조건 | 언덕길 · 켜져 있어야 할 깃발: `animals` |
| 빠른 시작 | `godot --path . -- --map=ember_road --level=3 --create=0 --flags=animals --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 자리·물건에 말 걸기(살펴보기): 언덕길 세력 `den_wolves`. |
| 대화 선택지 | greet → 3번 「(천천히 뒤로 물러나 앉는다)」 (판정 동물 조련(지혜) DC 14 — 성공) |
| 예상 결과 | let 노드에 닿는다: 「늑대는 당신 냄새를 한 번 맡더니 다시 새끼에게 고개를 묻습니다. 그러자 다른 늑대들도 벽 쪽으로 비켜섭니다. 굴 한가운데로 길이 났습니다. 지」 |
| 확인할 월드 상태 | `den_wolves_spared` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | beast_den_alpha 조건과 let 노드의 효과를 본다 |
| 원본 | `data/dialogues/beast_den_alpha.json:7`<br>`data/dialogues/beast_den_alpha.json:24` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→let |
| 관련 문서 | [beast_den_alpha](../04_Dialogue_Database/beast_den_alpha.md), [언덕길](../02_World_and_Maps/ember_road.md) |

## HP-024 귀가 찢긴 늑대(beast_farm_wolves): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-024 |
| 목적 | 귀가 찢긴 늑대(beast_farm_wolves): 싸우게 되는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `animals` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=animals --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 자리·물건에 말 걸기(살펴보기): 잿개울 골짜기 세력 `vale_wolves`.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 2번 「(몸을 낮추고 옆으로 돌아앉는다. 눈은 마주치지 않는다)」 (판정 동물 조련(지혜) DC 12 — 실패) |
| 예상 결과 | bite 노드에 닿는다: 「늑대의 귀가 뒤로 납작하게 눕습니다. 두 마리가 헛간을 등지고 나란히 섭니다. 헛간에서 나던 작은 소리도 뚝 그쳤습니다. 이제 한 발짝도 물러서」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | beast_farm_wolves 조건과 bite 노드의 효과를 본다 |
| 원본 | `data/dialogues/beast_farm_wolves.json:7`<br>`data/dialogues/beast_farm_wolves.json:24` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→bite |
| 관련 문서 | [beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-025 귀가 찢긴 늑대(beast_farm_wolves): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-025 |
| 목적 | 귀가 찢긴 늑대(beast_farm_wolves): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `animals` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=animals --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 자리·물건에 말 걸기(살펴보기): 잿개울 골짜기 세력 `vale_wolves`. |
| 대화 선택지 | greet → 2번 「(몸을 낮추고 옆으로 돌아앉는다. 눈은 마주치지 않는다)」 (판정 동물 조련(지혜) DC 12 — 성공) |
| 예상 결과 | trust 노드에 닿는다: 「늑대가 먼저 고개를 돌립니다. 그러자 헛간에서 새끼 셋이 기어 나오고, 그중 한 마리는 당신 장화 끈을 물고 늘어집니다. 어미가 새끼를 하나씩 」 |
| 확인할 월드 상태 | `vale_wolves_spared` 켜짐 |
| 후속 콘텐츠 | 사건 장부 `d_vale_wolves_spared` — 사건 장부 |
| 실패 시 확인할 사항 | beast_farm_wolves 조건과 trust 노드의 효과를 본다 |
| 원본 | `data/dialogues/beast_farm_wolves.json:7`<br>`data/dialogues/beast_farm_wolves.json:21` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→trust |
| 관련 문서 | [beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-026 귀가 찢긴 늑대(beast_farm_wolves): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-026 |
| 목적 | 귀가 찢긴 늑대(beast_farm_wolves): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `animals` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=animals --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 자리·물건에 말 걸기(살펴보기): 잿개울 골짜기 세력 `vale_wolves`. |
| 대화 선택지 | greet → 1번 「왜 여기 있어? 여긴 불 냄새가 나는데.」<br>speech → 1번 「아니. 북쪽 강가에 빈 굴이 있어. 거긴 사람이 안 가.」 |
| 예상 결과 | leave 노드에 닿는다: 「「강. 물고기.」 늑대가 코로 새끼 셋을 깨워 데리고 나갑니다. 그러다 한 번 멈춰 서서 당신을 돌아봅니다. 「동쪽 굴에 가면, 안 깬 하나가 」 |
| 확인할 월드 상태 | `vale_wolves_spared` 켜짐<br>`den_pup_known` 켜짐 |
| 후속 콘텐츠 | 사건 장부 `d_vale_wolves_spared` — 사건 장부<br>대화 [beast_den_alpha/greet](../04_Dialogue_Database/beast_den_alpha.md#node-greet) 선택지 1 — 선택지 조건 |
| 실패 시 확인할 사항 | beast_farm_wolves 조건과 leave 노드의 효과를 본다 |
| 원본 | `data/dialogues/beast_farm_wolves.json:7`<br>`data/dialogues/beast_farm_wolves.json:22` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→speech→leave |
| 관련 문서 | [beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-027 귀가 찢긴 늑대(beast_farm_wolves): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-027 |
| 목적 | 귀가 찢긴 늑대(beast_farm_wolves): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `animals` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=animals --debug=1` |
| 필요한 캐릭터·아이템 | [소지품: honeyed_ham] |
| 행동 | 자리·물건에 말 걸기(살펴보기): 잿개울 골짜기 세력 `vale_wolves`. |
| 대화 선택지 | greet → 3번 「(햄을 꺼내 던져 준다)」 |
| 예상 결과 | fed 노드에 닿는다: 「늑대는 햄 냄새를 맡더니 한 입도 먹지 않고 헛간 안으로 물고 들어갑니다. 곧 안에서 서로 먹겠다고 다투는 소리가 납니다. 이윽고 새끼 셋이 배」 |
| 확인할 월드 상태 | `vale_wolves_spared` 켜짐 |
| 후속 콘텐츠 | 사건 장부 `d_vale_wolves_spared` — 사건 장부 |
| 실패 시 확인할 사항 | beast_farm_wolves 조건과 fed 노드의 효과를 본다 |
| 원본 | `data/dialogues/beast_farm_wolves.json:7`<br>`data/dialogues/beast_farm_wolves.json:23` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→fed |
| 관련 문서 | [beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-028 알을 품은 거미(beast_grove_spiders): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-028 |
| 목적 | 알을 품은 거미(beast_grove_spiders): 싸우게 되는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `animals` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=animals --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 자리·물건에 말 걸기(살펴보기): 잿개울 골짜기 세력 `grove_spiders`.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 1번 「숲길만 비워 주면 우리는 줄 하나 안 건드려.」 (판정 자연(지능) DC 12 — 실패) |
| 예상 결과 | hungry 노드에 닿는다: 「「[stern][slow]정했어.[/slow][/stern]」 그 말과 함께 당신 발밑에 깔려 있던 줄이 한꺼번에 팽팽해집니다.」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | beast_grove_spiders 조건과 hungry 노드의 효과를 본다 |
| 원본 | `data/dialogues/beast_grove_spiders.json:7`<br>`data/dialogues/beast_grove_spiders.json:22` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→hungry |
| 관련 문서 | [beast_grove_spiders](../04_Dialogue_Database/beast_grove_spiders.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-029 알을 품은 거미(beast_grove_spiders): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-029 |
| 목적 | 알을 품은 거미(beast_grove_spiders): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `animals` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=animals --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 자리·물건에 말 걸기(살펴보기): 잿개울 골짜기 세력 `grove_spiders`. |
| 대화 선택지 | greet → 1번 「숲길만 비워 주면 우리는 줄 하나 안 건드려.」 (판정 자연(지능) DC 12 — 성공) |
| 예상 결과 | deal 노드에 닿는다: 「「길 하나. 좋아. 나무 사이는 내 것, 길은 네 것.」 거미들이 나무 위로 올라가고, 길을 막던 줄 하나가 끊어져 바람에 날아갑니다. 「셋째 」 |
| 확인할 월드 상태 | `grove_spiders_spared` 켜짐 |
| 후속 콘텐츠 | 사건 장부 `d_grove_spiders_spared` — 사건 장부 |
| 실패 시 확인할 사항 | beast_grove_spiders 조건과 deal 노드의 효과를 본다 |
| 원본 | `data/dialogues/beast_grove_spiders.json:7`<br>`data/dialogues/beast_grove_spiders.json:20` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→deal |
| 관련 문서 | [beast_grove_spiders](../04_Dialogue_Database/beast_grove_spiders.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-030 알을 품은 거미(beast_grove_spiders): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-030 |
| 목적 | 알을 품은 거미(beast_grove_spiders): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `animals` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=animals --debug=1` |
| 필요한 캐릭터·아이템 | [소지품: honeyed_ham] |
| 행동 | 자리·물건에 말 걸기(살펴보기): 잿개울 골짜기 세력 `grove_spiders`. |
| 대화 선택지 | greet → 3번 「(가진 햄을 실 위에 올려놓는다)」 |
| 예상 결과 | paid 노드에 닿는다: 「「[surprise]달아. 꿀이야? 여기까지 단 게 온 적이 없는데.[/surprise]」 눈 여덟 개가 모두 햄에 가 있습니다. 당신이 거미줄」 |
| 확인할 월드 상태 | `grove_spiders_spared` 켜짐 |
| 후속 콘텐츠 | 사건 장부 `d_grove_spiders_spared` — 사건 장부 |
| 실패 시 확인할 사항 | beast_grove_spiders 조건과 paid 노드의 효과를 본다 |
| 원본 | `data/dialogues/beast_grove_spiders.json:7`<br>`data/dialogues/beast_grove_spiders.json:21` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→paid |
| 관련 문서 | [beast_grove_spiders](../04_Dialogue_Database/beast_grove_spiders.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-031 브루나 오스케(bruna_high_priest): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-031 |
| 목적 | 브루나 오스케(bruna_high_priest): 싸우게 되는 길 |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `bruna_voice_embraced`, `bruna_told_brewery` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=bruna_voice_embraced,bruna_told_brewery --goto=147,8 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 브루나 오스케에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 1번 「양조장 이름이 뭐였죠?」 (판정 설득(매력) DC 15 — 실패) |
| 예상 결과 | fight 노드에 닿는다: 「브루나는 종을 감은 천을 한 번 더 단단히 조입니다. 「[sad]이런 염병, 왜 하필 당신들이에요. [tremble]미안해요. 진짜로.[/tre」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | bruna_high_priest 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/gnomon.json:621`<br>`data/dialogues/bruna_high_priest.json:88` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→fight (전투는 시작까지) |
| 관련 문서 | [bruna_high_priest](../04_Dialogue_Database/bruna_high_priest.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## HP-032 브루나 오스케(bruna_high_priest): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-032 |
| 목적 | 브루나 오스케(bruna_high_priest): 싸우지 않는 길 |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `bruna_voice_embraced`, `bruna_told_brewery` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=bruna_voice_embraced,bruna_told_brewery --goto=147,8 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 브루나 오스케에게 말을 건다. |
| 대화 선택지 | greet → 1번 「양조장 이름이 뭐였죠?」 (판정 설득(매력) DC 15 — 성공) |
| 예상 결과 | brewery 노드에 닿는다: 「브루나의 손에서 종이 미끄러집니다. 감아 둔 천이 풀리면서, 종은 바닥에 떨어져 [gold]맑게 웁니다.[/gold] 「[sad]…하루 끝. 하」 |
| 확인할 월드 상태 | `bruna_put_down_bell` 켜짐 |
| 후속 콘텐츠 | 에필로그 `bruna/bruna_2` — 에필로그 장면 |
| 실패 시 확인할 사항 | bruna_high_priest 조건과 brewery 노드의 효과를 본다 |
| 원본 | `data/maps/gnomon.json:621`<br>`data/dialogues/bruna_high_priest.json:71` |
| 미리 돌려 본 결과 | 엔진에서 확인: greet→brewery |
| 관련 문서 | [bruna_high_priest](../04_Dialogue_Database/bruna_high_priest.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## HP-033 카락 검은손(cw_captain): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-033 |
| 목적 | 카락 검은손(cw_captain): 싸우게 되는 길 |
| 시작 조건 | 숯굽는 숲 · 켜져 있어야 할 깃발: `cw_mittens` · 꺼져 있어야 할 깃발: `cw_drove`, `dead_cw_captain` |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=6 --create=0 --flags=cw_mittens --goto=15,13 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 카락 검은손에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 3번 「썰매에서 장갑을 봤어. 마흔 켤레.」<br>truth → 3번 「그래도 네가 한 일은 끝이 있어야 해. (무기를 뽑는다)」 |
| 예상 결과 | war 노드에 닿는다: 「「[drop]그래. 그럼 셈은 이걸로 하지.[/drop]」 도끼날이 불에서 나옵니다.」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | cw_captain 조건과 war 노드의 효과를 본다 |
| 원본 | `data/maps/charcoal_wood.json:118`<br>`data/dialogues/cw_captain.json:21` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [cw_captain](../04_Dialogue_Database/cw_captain.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## HP-034 카락 검은손(cw_captain): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-034 |
| 목적 | 카락 검은손(cw_captain): 싸우지 않는 길 |
| 시작 조건 | 숯굽는 숲 · 켜져 있어야 할 깃발: `cw_mittens` · 꺼져 있어야 할 깃발: `cw_drove`, `dead_cw_captain` |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=6 --create=0 --flags=cw_mittens --goto=15,13 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 카락 검은손에게 말을 건다. |
| 대화 선택지 | greet → 3번 「썰매에서 장갑을 봤어. 마흔 켤레.」<br>truth → 1번 「그럼 처음부터 그렇게 말했어야지. 값을 치르고 사.」<br>bargain → 1번 「팔 거야. 내가 가서 말할게.」 (판정 설득(매력) DC 13 — 성공) |
| 예상 결과 | deal 노드에 닿는다: 「카락이 새까만 손을 내밉니다. 잡고 나니 [smile]당신 손도 새까맣습니다.[/smile] 「한 썰매에 은화 마흔. 이틀 굽고 하루 쉬고. [」 |
| 확인할 월드 상태 | `cw_deal` 켜짐<br>`cw_free` 켜짐 |
| 후속 콘텐츠 | 대화 [cw_captain](../04_Dialogue_Database/cw_captain.md) — 시작 노드 갈림(after)<br>대화 [cw_gate](../04_Dialogue_Database/cw_gate.md) — 시작 노드 갈림(deal)<br>대화 [cw_guard](../04_Dialogue_Database/cw_guard.md) — 시작 노드 갈림(deal)<br>대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(deal)<br>대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)<br>대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 3 — 선택지 조건<br>그 밖의 24곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | cw_captain 조건과 deal 노드의 효과를 본다 |
| 원본 | `data/maps/charcoal_wood.json:118`<br>`data/dialogues/cw_captain.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [cw_captain](../04_Dialogue_Database/cw_captain.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## HP-035 카락 검은손(cw_captain): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-035 |
| 목적 | 카락 검은손(cw_captain): 싸우지 않는 길 |
| 시작 조건 | 숯굽는 숲 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `cw_drove`, `dead_cw_captain` |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=6 --create=0 --goto=15,13 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 카락 검은손에게 말을 건다. |
| 대화 선택지 | greet → 4번 「숯광이 비었을 텐데. 내려가 봤나?」<br>empty → 3번 「짐 싸. 숯은 반만 가져가고.」 (판정 위협(매력) DC 13 — 성공) |
| 예상 결과 | drove 노드에 닿는다: 「카락이 주위를 봅니다. 남은 병사를 세는 눈입니다. 「…반.」 그가 일어섭니다. 「반이면 사흘이다. [slow]사흘 뒤 일은 사흘 뒤에.[/sl」 |
| 확인할 월드 상태 | `cw_drove` 켜짐<br>`cw_free` 켜짐 |
| 후속 콘텐츠 | 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(drove)<br>대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)<br>대화 [cw_tobi/greet](../04_Dialogue_Database/cw_tobi.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [ff_karak](../04_Dialogue_Database/ff_karak.md) — 시작 노드 갈림(drove)<br>대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 3 — 선택지 조건<br>꺼짐: 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 4 — 선택지 조건<br>그 밖의 27곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | cw_captain 조건과 drove 노드의 효과를 본다 |
| 원본 | `data/maps/charcoal_wood.json:118`<br>`data/dialogues/cw_captain.json:20` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [cw_captain](../04_Dialogue_Database/cw_captain.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## HP-036 문지기 우그(cw_gate): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-036 |
| 목적 | 문지기 우그(cw_gate): 싸우게 되는 길 |
| 시작 조건 | 숯굽는 숲 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `cw_drove` |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=6 --create=0 --goto=19,22 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 문지기 우그에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 4번 「비켜.」<br>move → 1번 「(무기를 뽑는다)」 |
| 예상 결과 | war 노드에 닿는다: 「「[shout]적이다! 암호 틀린 적![/shout]」」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | cw_gate 조건과 war 노드의 효과를 본다 |
| 원본 | `data/maps/charcoal_wood.json:130`<br>`data/dialogues/cw_gate.json:15` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [cw_gate](../04_Dialogue_Database/cw_gate.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## HP-037 문지기 우그(cw_gate): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-037 |
| 목적 | 문지기 우그(cw_gate): 싸우지 않는 길 |
| 시작 조건 | 숯굽는 숲 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `cw_drove` |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=6 --create=0 --goto=19,22 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 문지기 우그에게 말을 건다. |
| 대화 선택지 | greet → 1번 「숯을 사러 왔어. 대장하고 이야기하고 싶은데.」 |
| 예상 결과 | buy 노드에 닿는다: 「「사는 거야? 뺏는 거 말고?」 우그가 뒤를 보고 외칩니다. 「대장! [shout]손님이래![/shout]」 안에서 짧은 대답이 옵니다. 우그가」 |
| 확인할 월드 상태 | `cw_let_in` 켜짐 |
| 후속 콘텐츠 | 대화 [cw_gate](../04_Dialogue_Database/cw_gate.md) — 시작 노드 갈림(inside)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 출입 제한 구역 `war_camp` — 출입 허락 조건 |
| 실패 시 확인할 사항 | cw_gate 조건과 buy 노드의 효과를 본다 |
| 원본 | `data/maps/charcoal_wood.json:130`<br>`data/dialogues/cw_gate.json:11` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [cw_gate](../04_Dialogue_Database/cw_gate.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## HP-038 문지기 우그(cw_gate): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-038 |
| 목적 | 문지기 우그(cw_gate): 싸우지 않는 길 |
| 시작 조건 | 숯굽는 숲 · 켜져 있어야 할 깃발: `cw_mittens` · 꺼져 있어야 할 깃발: `cw_drove` |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=6 --create=0 --flags=cw_mittens --goto=19,22 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 문지기 우그에게 말을 건다. |
| 대화 선택지 | greet → 2번 「북쪽 겨울 이야기를 하러 왔어.」 |
| 예상 결과 | winter 노드에 닿는다: 「우그의 귀가 천천히 내려갑니다. 「[slow]…아는구나.[/slow] 들어가. 대장은 불 옆에 있어.」」 |
| 확인할 월드 상태 | `cw_let_in` 켜짐 |
| 후속 콘텐츠 | 대화 [cw_gate](../04_Dialogue_Database/cw_gate.md) — 시작 노드 갈림(inside)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 출입 제한 구역 `war_camp` — 출입 허락 조건 |
| 실패 시 확인할 사항 | cw_gate 조건과 winter 노드의 효과를 본다 |
| 원본 | `data/maps/charcoal_wood.json:130`<br>`data/dialogues/cw_gate.json:12` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [cw_gate](../04_Dialogue_Database/cw_gate.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## HP-039 조는 간수 보름(cw_jailer): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-039 |
| 목적 | 조는 간수 보름(cw_jailer): 싸우게 되는 길 |
| 시작 조건 | 숯굽는 숲 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `cw_deal`, `cw_drove`, `cw_free` |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=6 --create=0 --goto=121,11 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 조는 간수 보름에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 1번 「그래, 교대. 올라가서 자.」 (판정 기만(매력) DC 12 — 실패) |
| 예상 결과 | no 노드에 닿는다: 「두 눈이 다 열립니다. 「…너 털이 없네.」 생각하는 데 시간이 조금 걸립니다. 「[shout]침입자다![/shout]」」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | cw_jailer 조건과 no 노드의 효과를 본다 |
| 원본 | `data/maps/charcoal_wood.json:174`<br>`data/dialogues/cw_jailer.json:14` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [cw_jailer](../04_Dialogue_Database/cw_jailer.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## HP-040 조는 간수 보름(cw_jailer): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-040 |
| 목적 | 조는 간수 보름(cw_jailer): 싸우지 않는 길 |
| 시작 조건 | 숯굽는 숲 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `cw_deal`, `cw_drove`, `cw_free` |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=6 --create=0 --goto=121,11 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 조는 간수 보름에게 말을 건다. |
| 대화 선택지 | greet → 1번 「그래, 교대. 올라가서 자.」 (판정 기만(매력) DC 12 — 성공) |
| 예상 결과 | up 노드에 닿는다: 「「[tired]으응… 고마워.[/tired] 추워, 여기.」 버그베어가 목도리를 끌며 뚜껑 쪽으로 올라갑니다. 한 번도 돌아보지 않습니다.」 |
| 확인할 월드 상태 | `cw_jailer_gone` 켜짐<br>`cw_jailer_asleep` 켜짐 |
| 후속 콘텐츠 | 대화 [cw_rud/how](../04_Dialogue_Database/cw_rud.md#node-how) 선택지 2 — 선택지 조건<br>대화 [cw_jailer](../04_Dialogue_Database/cw_jailer.md) — 시작 노드 갈림(again) |
| 실패 시 확인할 사항 | cw_jailer 조건과 up 노드의 효과를 본다 |
| 원본 | `data/maps/charcoal_wood.json:174`<br>`data/dialogues/cw_jailer.json:11` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [cw_jailer](../04_Dialogue_Database/cw_jailer.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## HP-041 조는 간수 보름(cw_jailer): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-041 |
| 목적 | 조는 간수 보름(cw_jailer): 싸우지 않는 길 |
| 시작 조건 | 숯굽는 숲 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `cw_deal`, `cw_drove`, `cw_free` |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=6 --create=0 --goto=121,11 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 조는 간수 보름에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(자장가처럼 낮게 흥얼거린다)」 (판정 공연(매력) DC 10 — 성공) |
| 예상 결과 | sleep 노드에 닿는다: 「눈이 다시 감깁니다. 코 고는 소리가 동굴만큼 깊어집니다.」 |
| 확인할 월드 상태 | `cw_jailer_asleep` 켜짐 |
| 후속 콘텐츠 | 대화 [cw_jailer](../04_Dialogue_Database/cw_jailer.md) — 시작 노드 갈림(again) |
| 실패 시 확인할 사항 | cw_jailer 조건과 sleep 노드의 효과를 본다 |
| 원본 | `data/maps/charcoal_wood.json:174`<br>`data/dialogues/cw_jailer.json:12` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [cw_jailer](../04_Dialogue_Database/cw_jailer.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## HP-042 마고의 남편 루드(cw_rud): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-042 |
| 목적 | 마고의 남편 루드(cw_rud): 싸우게 되는 길 |
| 시작 조건 | 숯굽는 숲 · 켜져 있어야 할 깃발: `cw_free` · 꺼져 있어야 할 깃발: `dead_rud` |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=6 --create=0 --flags=cw_free --goto=32,31 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 마고의 남편 루드에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 1번 「도랑으로 나가는 구멍이 있어요. 지금 가요.」<br>how → 1번 「(흙을 천으로 받치며 한 명씩 내보낸다)」 (판정 은신(민첩) DC 13 — 실패) |
| 예상 결과 | wake 노드에 닿는다: 「흙덩이 하나가 [drop]쿵[/drop] 떨어집니다. 그림자 속에서 버그베어가 벌떡 일어납니다. 「[shout]어? 누구야![/shout]」」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | cw_rud 조건과 wake 노드의 효과를 본다 |
| 원본 | `data/maps/charcoal_wood.json:81`<br>`data/dialogues/cw_rud.json:15` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [cw_rud](../04_Dialogue_Database/cw_rud.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## HP-043 마고의 남편 루드(cw_rud): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-043 |
| 목적 | 마고의 남편 루드(cw_rud): 싸우지 않는 길 |
| 시작 조건 | 숯굽는 숲 · 켜져 있어야 할 깃발: `cw_free` · 꺼져 있어야 할 깃발: `dead_rud` |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=6 --create=0 --flags=cw_free --goto=32,31 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 마고의 남편 루드에게 말을 건다. |
| 대화 선택지 | greet → 1번 「도랑으로 나가는 구멍이 있어요. 지금 가요.」<br>how → 3번 「먼저 저놈부터 어떻게 해 볼게요.」 |
| 예상 결과 | wait 노드에 닿는다: 「「빨리요. 막내가 재채기를 참고 있어요.」」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | cw_rud 조건과 wait 노드의 효과를 본다 |
| 원본 | `data/maps/charcoal_wood.json:81`<br>`data/dialogues/cw_rud.json:14` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [cw_rud](../04_Dialogue_Database/cw_rud.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## HP-044 마고의 남편 루드(cw_rud): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-044 |
| 목적 | 마고의 남편 루드(cw_rud): 싸우지 않는 길 |
| 시작 조건 | 숯굽는 숲 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `dead_rud` |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=6 --create=0 --goto=32,31 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 마고의 남편 루드에게 말을 건다. |
| 대화 선택지 | greet → 1번 「도랑으로 나가는 구멍이 있어요. 지금 가요.」<br>how → 1번 「(흙을 천으로 받치며 한 명씩 내보낸다)」 (판정 은신(민첩) DC 13 — 성공) |
| 예상 결과 | out 노드에 닿는다: 「한 명, 또 한 명. 마지막으로 루드가 구멍 앞에서 돌아봅니다. 벽에 숯으로 그은 줄이 서른한 개 있습니다. 루드가 손바닥으로 그 줄을 전부 문」 |
| 확인할 월드 상태 | `cw_free` 켜짐 |
| 후속 콘텐츠 | 대화 [cw_captain/greet](../04_Dialogue_Database/cw_captain.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [cw_captain/doubt](../04_Dialogue_Database/cw_captain.md#node-doubt) 선택지 2 — 선택지 조건<br>대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(freed)<br>대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)<br>꺼짐: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) — 인물·적 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건<br>그 밖의 8곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | cw_rud 조건과 out 노드의 효과를 본다 |
| 원본 | `data/maps/charcoal_wood.json:81`<br>`data/dialogues/cw_rud.json:16` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [cw_rud](../04_Dialogue_Database/cw_rud.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## HP-045 물에 묻힌 종장이 하겐(db_hagen): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-045 |
| 목적 | 물에 묻힌 종장이 하겐(db_hagen): 싸우게 되는 길 |
| 시작 조건 | 종골 · 켜져 있어야 할 깃발: `db_letter` · 꺼져 있어야 할 깃발: `db_hagen_done`, `db_oda_confessed` |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --flags=db_letter --goto=148,16 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 물에 묻힌 종장이 하겐에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 2번 「(편지를 읽어 준다) 답장이 왔어요. '미안해요.'」 (판정 설득(매력) DC 13 — 실패) |
| 예상 결과 | rage 노드에 닿는다: 「「아니야. 수문은 아직 열려 있어. [shake]애들이 계단에 있다고![/shake] [shout]염병할, 아직 시간이 있어![/shout]」 」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | db_hagen 조건과 rage 노드의 효과를 본다 |
| 원본 | `data/maps/drowned_bells.json:153`<br>`data/dialogues/db_hagen.json:28` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [db_hagen](../04_Dialogue_Database/db_hagen.md), [종골](../02_World_and_Maps/drowned_bells.md) |

## HP-046 물에 묻힌 종장이 하겐(db_hagen): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-046 |
| 목적 | 물에 묻힌 종장이 하겐(db_hagen): 싸우지 않는 길 |
| 시작 조건 | 종골 · 켜져 있어야 할 깃발: `db_oda_confessed` · 꺼져 있어야 할 깃발: `db_hagen_done` |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --flags=db_oda_confessed --goto=148,16 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 물에 묻힌 종장이 하겐에게 말을 건다. |
| 대화 선택지 | greet → 1번 「오다가 마을 사람들 앞에서 말했어요. 수문을 닫은 건 자기라고.」<br>peace → 1번 「(눈을 감겨 준다)」 |
| 예상 결과 | peace 노드에 닿는다 |
| 확인할 월드 상태 | `db_hagen_rests` 켜짐<br>`db_hagen_done` 켜짐 |
| 후속 콘텐츠 | 대화 [db_hagen](../04_Dialogue_Database/db_hagen.md) — 대화 뒤 한마디 조건(torvan)<br>대화 [db_hagen](../04_Dialogue_Database/db_hagen.md) — 대화 뒤 한마디 조건(bruna)<br>사건 장부 `d_db_hagen_rests` — 사건 장부<br>꺼짐: 대화 [db_arrive](../04_Dialogue_Database/db_arrive.md) — 구역 진입 대화 조건<br>꺼짐: 대화 [db_hagen](../04_Dialogue_Database/db_hagen.md) — 구역 진입 대화 조건<br>대화 [db_oda](../04_Dialogue_Database/db_oda.md) — 시작 노드 갈림(quiet)<br>그 밖의 8곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | db_hagen 조건과 peace 노드의 효과를 본다 |
| 원본 | `data/maps/drowned_bells.json:153`<br>`data/dialogues/db_hagen.json:25` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [db_hagen](../04_Dialogue_Database/db_hagen.md), [종골](../02_World_and_Maps/drowned_bells.md) |

## HP-047 인양꾼 라스코 둔(db_lasko): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-047 |
| 목적 | 인양꾼 라스코 둔(db_lasko): 싸우게 되는 길 |
| 시작 조건 | 종골 · 켜져 있어야 할 깃발: `db_lasko_met` · 꺼져 있어야 할 깃발: `dead_lasko_dunn` |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --flags=db_lasko_met --goto=44,71 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 인양꾼 라스코 둔에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | again → 3번 「(칼을 뽑는다)」 |
| 예상 결과 | fight 노드에 닿는다: 「「그럼 그렇지. 마을에서 보냈네.」 라스코가 일어서고, 작살을 든 잠수꾼 하나가 히죽 웃습니다. 잠수꾼: 「[grin]니 애미가 물가에서 뒈지라」<br>전투가 시작된다 |
| 확인할 월드 상태 | `db_salvage_fight` 켜짐(대화 때) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | db_lasko 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/drowned_bells.json:130`<br>`data/dialogues/db_lasko.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [db_lasko](../04_Dialogue_Database/db_lasko.md), [종골](../02_World_and_Maps/drowned_bells.md) |

## HP-048 인양꾼 라스코 둔(db_lasko): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-048 |
| 목적 | 인양꾼 라스코 둔(db_lasko): 싸우지 않는 길 |
| 시작 조건 | 종골 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `dead_lasko_dunn` |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --goto=44,71 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 인양꾼 라스코 둔에게 말을 건다. |
| 대화 선택지 | greet → 2번 「건진 건 셋으로 나누자. 마을, 너희, 우리.」 (판정 설득(매력) DC 13 — 실패) |
| 예상 결과 | nodeal 노드에 닿는다: 「「나누자고? 지랄. 마을 놈들도 그랬어. 다 같이 나누자, 해 놓고 장부엔 우리 이름만 적더라. [shake]도둑이라고.[/shake] 가. 다」 |
| 확인할 월드 상태 | `db_lasko_met` 켜짐 |
| 후속 콘텐츠 | 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 시작 노드 갈림(again) |
| 실패 시 확인할 사항 | db_lasko 조건과 nodeal 노드의 효과를 본다 |
| 원본 | `data/maps/drowned_bells.json:130`<br>`data/dialogues/db_lasko.json:15` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [db_lasko](../04_Dialogue_Database/db_lasko.md), [종골](../02_World_and_Maps/drowned_bells.md) |

## HP-049 인양꾼 라스코 둔(db_lasko): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-049 |
| 목적 | 인양꾼 라스코 둔(db_lasko): 싸우지 않는 길 |
| 시작 조건 | 종골 · 켜져 있어야 할 깃발: `db_handle`, `db_ledger` · 꺼져 있어야 할 깃발: `dead_lasko_dunn`, `db_lasko_cleared` |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --flags=db_handle,db_ledger --goto=44,71 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 인양꾼 라스코 둔에게 말을 건다. |
| 대화 선택지 | after → 1번 「당신 아버지 일이야. (글을 보여 준다)」 |
| 예상 결과 | father2 노드에 닿는다: 「라스코는 두 번을 읽고 나서 종이를 접어 돌려줍니다. 말은 한마디도 없습니다. 대신 깃발을 내려 이름이 적힌 자리를 소매로 닦고는, 다시 높이 」 |
| 확인할 월드 상태 | `db_lasko_cleared` 켜짐 |
| 후속 콘텐츠 | 대화 [db_diver](../04_Dialogue_Database/db_diver.md) — 시작 노드 갈림(b)<br>대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 시작 노드 갈림(friend)<br>대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 대화 뒤 한마디 조건(sayra)<br>꺼짐: 대화 [db_lasko/after](../04_Dialogue_Database/db_lasko.md#node-after) 선택지 1 — 선택지 조건 |
| 실패 시 확인할 사항 | db_lasko 조건과 father2 노드의 효과를 본다 |
| 원본 | `data/maps/drowned_bells.json:130`<br>`data/dialogues/db_lasko.json:23` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [db_lasko](../04_Dialogue_Database/db_lasko.md), [종골](../02_World_and_Maps/drowned_bells.md) |

## HP-050 수금 수사 페넬(debt_collector): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-050 |
| 목적 | 수금 수사 페넬(debt_collector): 싸우게 되는 길 |
| 시작 조건 | 호박 평원 · 켜져 있어야 할 깃발: `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=act1_odric_blackmailed --goto=48,90 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 수금 수사 페넬에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 1번 「빚은 영주가 졌잖아요. 서명한 사람한테 가서 받아요.」 (판정 설득(매력) DC 16 — 실패) |
| 예상 결과 | fight 노드에 닿는다: 「페넬은 읽던 쪽에 끈을 끼우고 조용히 장부를 덮습니다. 「[stern]'징수 곤란.' 이렇게 적으면 다음 칸은 제 소관이 아니에요. [slow]」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | debt_collector 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/amber_fields.json:1168`<br>`data/dialogues/debt_collector.json:141` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [debt_collector](../04_Dialogue_Database/debt_collector.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## HP-051 수금 수사 페넬(debt_collector): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-051 |
| 목적 | 수금 수사 페넬(debt_collector): 싸우지 않는 길 |
| 시작 조건 | 호박 평원 · 켜져 있어야 할 깃발: `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=act1_odric_blackmailed --goto=48,90 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 수금 수사 페넬에게 말을 건다. |
| 대화 선택지 | greet → 1번 「빚은 영주가 졌잖아요. 서명한 사람한테 가서 받아요.」 (판정 설득(매력) DC 16 — 성공) |
| 예상 결과 | odric 노드에 닿는다: 「「…맞는 말씀이네요. 서명은 영주님 것이니까요.」 페넬이 장부에서 한 줄을 긋고, 다른 쪽에 그대로 옮겨 적습니다. 「영주님 앞으로 일흔 명분,」 |
| 확인할 월드 상태 | `debt_shifted_to_odric` 켜짐 |
| 후속 콘텐츠 | 대화 [debt_collector](../04_Dialogue_Database/debt_collector.md) — 시작 노드 갈림(settled)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건 |
| 실패 시 확인할 사항 | debt_collector 조건과 odric 노드의 효과를 본다 |
| 원본 | `data/maps/amber_fields.json:1168`<br>`data/dialogues/debt_collector.json:86` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [debt_collector](../04_Dialogue_Database/debt_collector.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## HP-052 수금 수사 페넬(debt_collector): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-052 |
| 목적 | 수금 수사 페넬(debt_collector): 싸우지 않는 길 |
| 시작 조건 | 호박 평원 · 켜져 있어야 할 깃발: `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=act1_odric_blackmailed --goto=48,90 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 수금 수사 페넬에게 말을 건다. |
| 대화 선택지 | greet → 2번 「여기 영수증이에요. 영주가 벌써 치렀어요.」 (판정 기만(매력) DC 15 — 성공) |
| 예상 결과 | forged 노드에 닿는다: 「페넬이 영수증을 등불에 비춰 봅니다. 그러고는 뒤집어서 한 번 더 비춰 봅니다. 「[wary]…서명이 조금 떨렸네요. 연세가 있으시니까요. 좋아」 |
| 확인할 월드 상태 | `debt_forged` 켜짐 |
| 후속 콘텐츠 | 대화 [debt_collector](../04_Dialogue_Database/debt_collector.md) — 시작 노드 갈림(settled)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건 |
| 실패 시 확인할 사항 | debt_collector 조건과 forged 노드의 효과를 본다 |
| 원본 | `data/maps/amber_fields.json:1168`<br>`data/dialogues/debt_collector.json:103` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [debt_collector](../04_Dialogue_Database/debt_collector.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## HP-053 수금 수사 페넬(debt_collector): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-053 |
| 목적 | 수금 수사 페넬(debt_collector): 싸우지 않는 길 |
| 시작 조건 | 호박 평원 · 켜져 있어야 할 깃발: `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --load=talk_05_amber_fields --flags=act1_odric_blackmailed --goto=48,90 --debug=1` |
| 필요한 캐릭터·아이템 | 오르소 케인이(가) 파티에 있어야 한다 |
| 행동 | 수금 수사 페넬에게 말을 건다. |
| 대화 선택지 | greet → 3번 「[오르소] 이 사람으로 하죠. 오르소요. 반쪽 해도 있어요.」 |
| 예상 결과 | give_orso 노드에 닿는다: 「오르소의 얼굴에서 웃음이 굳습니다. 오르소: 「[surprise]…뭐? 하. 그래, 거래지. 나라도 그랬을 거야. [fade]아마.[/fade]」 |
| 확인할 월드 상태 | `orso_given_to_house` 켜짐 |
| 후속 콘텐츠 | 대화 [debt_collector](../04_Dialogue_Database/debt_collector.md) — 시작 노드 갈림(settled)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건<br>에필로그 `orso/orso_1` — 에필로그 장면<br>에필로그 `orso/orso_2` — 에필로그 장면<br>꺼짐: 에필로그 `love_orso` — 에필로그 묶음 love_orso |
| 실패 시 확인할 사항 | debt_collector 조건과 give_orso 노드의 효과를 본다 |
| 원본 | `data/maps/amber_fields.json:1168`<br>`data/dialogues/debt_collector.json:120` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [debt_collector](../04_Dialogue_Database/debt_collector.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## HP-054 서리 거인 흐루나(ff_hruna): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-054 |
| 목적 | 서리 거인 흐루나(ff_hruna): 싸우게 되는 길 |
| 시작 조건 | 얼어붙은 여울 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `dead_ff_hruna` |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=6 --create=0 --goto=38,20 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 서리 거인 흐루나에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 3번 「비켜요. 이 강을 열 거예요.」<br>no → 1번 「(무기를 든다)」 |
| 예상 결과 | war 노드에 닿는다: 「거인이 한 손으로 일어섭니다. 「[whisper]잠깐만 놓으마.[/whisper]」 당신에게 한 말이 아닙니다.」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | ff_hruna 조건과 war 노드의 효과를 본다 |
| 원본 | `data/maps/frozen_ford.json:74`<br>`data/dialogues/ff_hruna.json:22` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [ff_hruna](../04_Dialogue_Database/ff_hruna.md), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## HP-055 서리 거인 흐루나(ff_hruna): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-055 |
| 목적 | 서리 거인 흐루나(ff_hruna): 싸우지 않는 길 |
| 시작 조건 | 얼어붙은 여울 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `dead_ff_hruna` |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=6 --create=0 --goto=38,20 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 서리 거인 흐루나에게 말을 건다. |
| 대화 선택지 | deal → 2번 「그 전에 할 말이 있어요.」<br>doubt → 1번 「뱃사공들은 봄마다 이 강을 열었어요. 아무도 빠져 죽지 않게.」 (판정 설득(매력) DC 20 — 실패) |
| 예상 결과 | notyet 노드에 닿는다: 「「말은 얼지 않아서 믿을 수가 없다.」 거인이 얼음으로 눈을 돌립니다. 「요즘 아이의 손이 따뜻하다. [slow]왜 그런지 알아 오면 듣겠다.[」 |
| 확인할 월드 상태 | `ff_hruna_deal` 켜짐 |
| 후속 콘텐츠 | 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md) — 시작 노드 갈림(deal) |
| 실패 시 확인할 사항 | ff_hruna 조건과 notyet 노드의 효과를 본다 |
| 원본 | `data/maps/frozen_ford.json:74`<br>`data/dialogues/ff_hruna.json:15` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [ff_hruna](../04_Dialogue_Database/ff_hruna.md), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## HP-056 서리 거인 흐루나(ff_hruna): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-056 |
| 목적 | 서리 거인 흐루나(ff_hruna): 싸우지 않는 길 |
| 시작 조건 | 얼어붙은 여울 · 켜져 있어야 할 깃발: `ff_worm_seen` · 꺼져 있어야 할 깃발: `dead_ff_hruna` |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=6 --create=0 --flags=ff_worm_seen --goto=38,20 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 서리 거인 흐루나에게 말을 건다. |
| 대화 선택지 | deal → 1번 「왜 따뜻한지 알아냈어요. 벽 안쪽에 뜨거운 것이 자고 있어요.」 |
| 예상 결과 | worm 노드에 닿는다: 「「[surprise]…따뜻해졌다고 생각했다.[/surprise] 아이의 손이.」 거인이 하마터면 얼음에서 손을 뗄 뻔합니다. 「나는 그 틈에 못」 |
| 확인할 월드 상태 | `ff_hruna_deal` 켜짐 |
| 후속 콘텐츠 | 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md) — 시작 노드 갈림(deal) |
| 실패 시 확인할 사항 | ff_hruna 조건과 worm 노드의 효과를 본다 |
| 원본 | `data/maps/frozen_ford.json:74`<br>`data/dialogues/ff_hruna.json:16` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [ff_hruna](../04_Dialogue_Database/ff_hruna.md), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## HP-057 흰 이빨 이스킬(ff_iskil): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-057 |
| 목적 | 흰 이빨 이스킬(ff_iskil): 싸우게 되는 길 |
| 시작 조건 | 얼어붙은 여울 · 켜져 있어야 할 깃발: `ff_mog_home` · 꺼져 있어야 할 깃발: `dead_iskil` |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=6 --create=0 --flags=ff_mog_home --goto=9,7 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 흰 이빨 이스킬에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | alone → 1번 「이 겨울이 왜 네 거라는 거야?」<br>why → 4번 「그 겨울, 우리가 끝낼 거야.」 |
| 예상 결과 | war 노드에 닿는다: 「「[shout]내 거야![/shout]」 용이 아이를 날개로 밀어내고, 겨울을 통째로 들이마십니다.」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | ff_iskil 조건과 war 노드의 효과를 본다 |
| 원본 | `data/maps/frozen_ford.json:97`<br>`data/dialogues/ff_iskil.json:25` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [ff_iskil](../04_Dialogue_Database/ff_iskil.md), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## HP-058 흰 이빨 이스킬(ff_iskil): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-058 |
| 목적 | 흰 이빨 이스킬(ff_iskil): 싸우지 않는 길 |
| 시작 조건 | 얼어붙은 여울 · 켜져 있어야 할 깃발: `ff_mog_home`, `ff_tally` · 꺼져 있어야 할 깃발: `dead_iskil` |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=6 --create=0 --flags=ff_mog_home,ff_tally --goto=9,7 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 흰 이빨 이스킬에게 말을 건다. |
| 대화 선택지 | alone → 1번 「이 겨울이 왜 네 거라는 거야?」<br>why → 1번 「바위에 그은 줄을 봤어. 열다섯 해 동안 한 번도 안 자랐더라.」<br>grow → 1번 「얼음이 풀리면 너도 자랄 거야.」<br>thaw → 1번 「강이 풀리면 하늘에서 봐.」 |
| 예상 결과 | gift 노드에 닿는다: 「「이거. 우는 소리가 나서 잠을 못 잤다.」 용이 지팡이 하나를 발로 밀어 줍니다. 「상자는 열어 보든지. [slow]자라면 어차피 작아질 보물」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | ff_iskil 조건과 gift 노드의 효과를 본다 |
| 원본 | `data/maps/frozen_ford.json:97`<br>`data/dialogues/ff_iskil.json:18` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [ff_iskil](../04_Dialogue_Database/ff_iskil.md), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## HP-059 흰 이빨 이스킬(ff_iskil): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-059 |
| 목적 | 흰 이빨 이스킬(ff_iskil): 싸우지 않는 길 |
| 시작 조건 | 얼어붙은 여울 · 켜져 있어야 할 깃발: `ff_iskil_met` · 꺼져 있어야 할 깃발: `dead_iskil`, `ff_mog_home` |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=6 --create=0 --flags=ff_iskil_met --goto=9,7 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 흰 이빨 이스킬에게 말을 건다. |
| 대화 선택지 | again → 1번 「이 겨울이 왜 네 거라는 거야?」<br>why → 3번 「아이는 할머니한테 돌려보내자. 기다리고 있어.」 (판정 설득(매력) DC 15 — 성공) |
| 예상 결과 | letgo 노드에 닿는다: 「「가고 싶으면 가라. 잡은 적 없다.」 아이가 아주 천천히 일어납니다. 용이 꼬리 끝을 내려다봅니다. 「…내일 또 와도 된다. 오라는 게 아니라」 |
| 확인할 월드 상태 | `ff_mog_home` 켜짐 |
| 후속 콘텐츠 | 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(alone)<br>꺼짐: 대화 [ff_iskil/why](../04_Dialogue_Database/ff_iskil.md#node-why) 선택지 3 — 선택지 조건<br>대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent2)<br>대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent)<br>대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent0)<br>대화 [ff_mup](../04_Dialogue_Database/ff_mup.md) — 시작 노드 갈림(found)<br>그 밖의 3곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | ff_iskil 조건과 letgo 노드의 효과를 본다 |
| 원본 | `data/maps/frozen_ford.json:97`<br>`data/dialogues/ff_iskil.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [ff_iskil](../04_Dialogue_Database/ff_iskil.md), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## HP-060 베스페론(garden_vesperon): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-060 |
| 목적 | 베스페론(garden_vesperon): 싸우게 되는 길 |
| 시작 조건 | 호박 정원 · 켜져 있어야 할 깃발: `vesperon_met` · 꺼져 있어야 할 깃발: `vesperon_heard_out`, `vesperon_defied` |
| 빠른 시작 | `godot --path . -- --map=amber_garden --level=9 --create=0 --flags=vesperon_met --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 호박 정원 구역 「chair」(`chair`) · 조건이 맞는 동안 되풀이 · 우선순위 5.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | ask → 7번 「더 들을 것 없어요. 여기서 당신을 막을 거예요.」 |
| 예상 결과 | defied 노드에 닿는다: 「「[smile]막겠다고. 그래, 그래도 된단다. [wave]문은 늘 열려 있으니까.[/wave][/smile]」 노인의 모습이 웃는 얼굴 그대로」<br>전투가 시작된다 |
| 확인할 월드 상태 | `vesperon_defied` 켜짐(대화 때)<br>`garden_awake` 켜짐(대화 때)<br>`knows_vesperon_goal` 켜짐(대화 때) |
| 후속 콘텐츠 | 꺼짐: 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 구역 진입 대화 조건<br>대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 3 — 선택지 조건<br>꺼짐: [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `vesperon` — 굳은 사람·장면 인물 등장 조건<br>[호박 정원](../02_World_and_Maps/amber_garden.md)의 [왕비의 석상](../03_NPC_Database/keeper_lisea.md)(`keeper_lisea`) — 인물·적 등장 조건<br>[호박 정원](../02_World_and_Maps/amber_garden.md)의 [첫째의 석상](../03_NPC_Database/keeper_first.md)(`keeper_first`) — 인물·적 등장 조건<br>[호박 정원](../02_World_and_Maps/amber_garden.md)의 [둘째의 석상](../03_NPC_Database/keeper_second.md)(`keeper_second`) — 인물·적 등장 조건<br>그 밖의 18곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | garden_vesperon 조건과 defied 노드의 효과를 본다 |
| 원본 | `data/dialogues/garden_vesperon.json:5`<br>`data/dialogues/garden_vesperon.json:487` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md), [호박 정원](../02_World_and_Maps/amber_garden.md) |

## HP-061 베스페론(garden_vesperon): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-061 |
| 목적 | 베스페론(garden_vesperon): 싸우지 않는 길 |
| 시작 조건 | 호박 정원 · 켜져 있어야 할 깃발: `vesperon_met` · 꺼져 있어야 할 깃발: `vesperon_heard_out`, `vesperon_defied` |
| 빠른 시작 | `godot --path . -- --map=amber_garden --level=9 --create=0 --flags=vesperon_met --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 호박 정원 구역 「chair」(`chair`) · 조건이 맞는 동안 되풀이 · 우선순위 5. |
| 대화 선택지 | ask → 8번 「오늘은 이만 갈게요.」 |
| 예상 결과 | leave_be 노드에 닿는다: 「「그러려무나. 이 저녁은 어디로도 가지 않으니, 네가 언제 돌아오더라도 꼭 이대로 있을 게다.」」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | garden_vesperon 조건과 leave_be 노드의 효과를 본다 |
| 원본 | `data/dialogues/garden_vesperon.json:5`<br>`data/dialogues/garden_vesperon.json:211` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md), [호박 정원](../02_World_and_Maps/amber_garden.md) |

## HP-062 베스페론(garden_vesperon): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-062 |
| 목적 | 베스페론(garden_vesperon): 싸우지 않는 길 |
| 시작 조건 | 호박 정원 · 켜져 있어야 할 깃발: `vesperon_met` · 꺼져 있어야 할 깃발: `vesperon_heard_out`, `vesperon_defied` |
| 빠른 시작 | `godot --path . -- --map=amber_garden --level=9 --create=0 --flags=vesperon_met --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 호박 정원 구역 「chair」(`chair`) · 조건이 맞는 동안 되풀이 · 우선순위 5. |
| 대화 선택지 | ask → 1번 「왜 해를 멈췄어요?」<br>why1 → 1번 「(말없이 다음 말을 기다린다)」<br>why2 → 1번 「(끝까지 듣는다)」<br>why3 → 1번 「기억은 해 둘게요. 약속은 아니에요.」 |
| 예상 결과 | heard 노드에 닿는다: 「「[smile]끝까지 들어 주어서 고맙구나. 백마흔 해 동안 사람들은 내가 읽는 이름만 들었지, 내 말을 끝까지 들어 준 적은 없었단다. …이제」 |
| 확인할 월드 상태 | `vesperon_heard_out` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 구역 진입 대화 조건<br>대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 3 — 선택지 조건 |
| 실패 시 확인할 사항 | garden_vesperon 조건과 heard 노드의 효과를 본다 |
| 원본 | `data/dialogues/garden_vesperon.json:5`<br>`data/dialogues/garden_vesperon.json:354` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md), [호박 정원](../02_World_and_Maps/amber_garden.md) |

## HP-063 점등인 카일렌 모르(gnomon_gate): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-063 |
| 목적 | 점등인 카일렌 모르(gnomon_gate): 싸우게 되는 길 |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --goto=133,64 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 점등인 카일렌 모르에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 6번 「카일렌 모르. 궁정 점등관. 해 질 녘마다 궁의 등을 켜던 사람. 그게 당신이죠.」 (판정 설득(매력) DC 20 — 실패) |
| 예상 결과 | fight 노드에 닿는다: 「점등인이 등을 들어 올립니다. 그러자 광장의 그림자가 모두 당신들 쪽으로 눕습니다. 「말씀은 여기까지 듣겠습니다. 앞에 계신 분부터 켜 드리지요」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | gnomon_gate 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/calledan.json:3531`<br>`data/dialogues/gnomon_gate.json:146` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## HP-064 점등인 카일렌 모르(gnomon_gate): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-064 |
| 목적 | 점등인 카일렌 모르(gnomon_gate): 싸우지 않는 길 |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: `leonic_dark` |
| 빠른 시작 | `godot --path . -- --load=talk_16_calledan --flags=leonic_dark --goto=133,64 --debug=1` |
| 필요한 캐릭터·아이템 | 레오닉 바르탄이(가) 파티에 있어야 한다 |
| 행동 | 점등인 카일렌 모르에게 말을 건다. |
| 대화 선택지 | greet → 3번 「[레오닉] (레오닉이 앞으로 나선다)」<br>leonic → 4번 「레오닉, 아버지가 하던 대로 해요. 이번엔 당신이 고르고요.」 |
| 예상 결과 | kept 노드에 닿는다: 「레오닉이 모자를 고쳐 씁니다. 레오닉: 「[stern]아버지, 열은 적습니다. [slow]이번에는 제가 고르겠습니다.[/slow][/stern]」 |
| 확인할 월드 상태 | `gate_open` 켜짐<br>`leonic_kept_tithe` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md) — 구역 진입 대화 조건<br>대화 [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md) — 시작 노드 갈림(settled)<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md)(`gate_shade_0`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md)(`gate_shade_1`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md)(`gate_shade_2`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md)(`gate_shade_3`) — 인물·적 등장 조건<br>그 밖의 5곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | gnomon_gate 조건과 kept 노드의 효과를 본다 |
| 원본 | `data/maps/calledan.json:3531`<br>`data/dialogues/gnomon_gate.json:67` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## HP-065 점등인 카일렌 모르(gnomon_gate): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-065 |
| 목적 | 점등인 카일렌 모르(gnomon_gate): 싸우지 않는 길 |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: `act3_with_house` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=act3_with_house --goto=133,64 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 점등인 카일렌 모르에게 말을 건다. |
| 대화 선택지 | greet → 5번 「(함께 온 수사들에게 고갯짓한다) 저녁의 집이 왔어요. 문을 열어 주세요.」 |
| 예상 결과 | house_door 노드에 닿는다: 「수사들이 정문의 빗장을 풉니다. 점등인은 말리지 않고 지켜보다가 들고 있던 등불을 내립니다. 「…저녁의 집이 여신다면, 열린 것입니다. 올라가십」 |
| 확인할 월드 상태 | `gate_open` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md) — 구역 진입 대화 조건<br>대화 [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md) — 시작 노드 갈림(settled)<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md)(`gate_shade_0`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md)(`gate_shade_1`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md)(`gate_shade_2`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md)(`gate_shade_3`) — 인물·적 등장 조건<br>그 밖의 3곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | gnomon_gate 조건과 house_door 노드의 효과를 본다 |
| 원본 | `data/maps/calledan.json:3531`<br>`data/dialogues/gnomon_gate.json:96` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## HP-066 점등인 카일렌 모르(gnomon_gate): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-066 |
| 목적 | 점등인 카일렌 모르(gnomon_gate): 싸우지 않는 길 |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --goto=133,64 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 점등인 카일렌 모르에게 말을 건다. |
| 대화 선택지 | greet → 6번 「카일렌 모르. 궁정 점등관. 해 질 녘마다 궁의 등을 켜던 사람. 그게 당신이죠.」 (판정 설득(매력) DC 20 — 성공) |
| 예상 결과 | lamp_down 노드에 닿는다: 「점등인의 손에서 등이 흔들립니다. 「[sad]…해 질 녘마다. 예, 그랬지요. 궁의 등은 서른여덟, 아니요, 서른일곱 개였습니다. 마지막 해넘이」 |
| 확인할 월드 상태 | `gate_open` 켜짐<br>`lamplighter_yielded` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md) — 구역 진입 대화 조건<br>대화 [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md) — 시작 노드 갈림(settled)<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md)(`gate_shade_0`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md)(`gate_shade_1`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md)(`gate_shade_2`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md)(`gate_shade_3`) — 인물·적 등장 조건<br>그 밖의 3곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | gnomon_gate 조건과 lamp_down 노드의 효과를 본다 |
| 원본 | `data/maps/calledan.json:3531`<br>`data/dialogues/gnomon_gate.json:113` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## HP-067 점등인 카일렌 모르(gnomon_gate): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-067 |
| 목적 | 점등인 카일렌 모르(gnomon_gate): 싸우지 않는 길 |
| 시작 조건 | 왕도 칼레단 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --goto=133,64 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 점등인 카일렌 모르에게 말을 건다. |
| 대화 선택지 | greet → 4번 「문 여는 값이 있을 것 아니에요. 얼마예요?」<br>price → 1번 「(하룻밤을 내준다) 어차피 잠도 안 올 거예요.」 |
| 예상 결과 | night_paid 노드에 닿는다: 「갑자기 하품이 나옵니다. 당신만이 아니라 일행 모두가 한꺼번에 하품을 합니다. 점등인의 등불이 그만큼 밝아집니다. 「[tired]…열다섯 해 만」 |
| 확인할 월드 상태 | `gate_open` 켜짐<br>`gate_night_paid` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md) — 구역 진입 대화 조건<br>대화 [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md) — 시작 노드 갈림(settled)<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md)(`gate_shade_0`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md)(`gate_shade_1`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md)(`gate_shade_2`) — 인물·적 등장 조건<br>꺼짐: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md)(`gate_shade_3`) — 인물·적 등장 조건<br>그 밖의 3곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | gnomon_gate 조건과 night_paid 노드의 효과를 본다 |
| 원본 | `data/maps/calledan.json:3531`<br>`data/dialogues/gnomon_gate.json:192` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## HP-068 회색귀 두목 그루샥(goblin_toll): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-068 |
| 목적 | 회색귀 두목 그루샥(goblin_toll): 싸우게 되는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=78,120 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 회색귀 두목 그루샥에게 말을 건다.<br>이어지는 전투에서 이긴다.<br>상대는 HP 50%에서 물러난다(`grushak_ran`). 죽어야 켜지는 깃발은 그 HP에 닿기 전에 한 번에 쓰러뜨려야 확인된다. |
| 대화 선택지 | greet → 1번 「우리끼리 싸워 봐야 둘 다 손해야. 그냥 보내 줘.」 (판정 설득(매력) DC 20(기본 15, 태도 hostile 보정) — 실패) |
| 예상 결과 | angry 노드에 닿는다: 「「말 많다! 말은 못 먹는다! [shout]쳐라![/shout]」」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | goblin_toll 조건과 angry 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:705`<br>`data/dialogues/goblin_toll.json:399` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [goblin_toll](../04_Dialogue_Database/goblin_toll.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-069 회색귀 두목 그루샥(goblin_toll): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-069 |
| 목적 | 회색귀 두목 그루샥(goblin_toll): 싸우게 되는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=78,120 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 회색귀 두목 그루샥에게 말을 건다.<br>이어지는 전투에서 이긴다.<br>상대는 HP 50%에서 물러난다(`grushak_ran`). 죽어야 켜지는 깃발은 그 HP에 닿기 전에 한 번에 쓰러뜨려야 확인된다. |
| 대화 선택지 | greet → 7번 「금화 대신 칼을 주지.」 |
| 예상 결과 | fight 노드에 닿는다: 「「[grin]좋다! 이긴 쪽이 진 쪽 짐 다 먹는다![/grin]」」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | goblin_toll 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:705`<br>`data/dialogues/goblin_toll.json:412` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [goblin_toll](../04_Dialogue_Database/goblin_toll.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-070 회색귀 두목 그루샥(goblin_toll): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-070 |
| 목적 | 회색귀 두목 그루샥(goblin_toll): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `goblin_starving` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=goblin_starving --goto=78,120 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 회색귀 두목 그루샥에게 말을 건다. |
| 대화 선택지 | greet → 3번 「너희, 며칠 굶었지?」<br>hungry → 1번 「상자를 열면 반은 너희 거야. 대신 길을 비켜.」 (판정 설득(매력) DC 10 — 성공) |
| 예상 결과 | deal 노드에 닿는다: 「「[surprise]반? 진짜 반? …약속이다, 키 큰 것. 약속 깨면 우리가 네 신발을 먹는다.[/surprise]」」 |
| 확인할 월드 상태 | `goblin_toll_passed` 켜짐<br>`goblins_fed_watch` 켜짐 |
| 후속 콘텐츠 | 대화 [goblin_toll](../04_Dialogue_Database/goblin_toll.md) — 시작 노드 갈림(settled)<br>꺼짐: 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) — 시작 노드 갈림(standoff)<br>대화 [greyear_hollow/greet](../04_Dialogue_Database/greyear_hollow.md#node-greet) 선택지 1 — 선택지 조건<br>사건 장부 `d_goblins_fed_watch` — 사건 장부 |
| 실패 시 확인할 사항 | goblin_toll 조건과 deal 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:705`<br>`data/dialogues/goblin_toll.json:271` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [goblin_toll](../04_Dialogue_Database/goblin_toll.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-071 회색귀 두목 그루샥(goblin_toll): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-071 |
| 목적 | 회색귀 두목 그루샥(goblin_toll): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `goblin_starving` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=goblin_starving --goto=78,120 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 회색귀 두목 그루샥에게 말을 건다. |
| 대화 선택지 | greet → 3번 「너희, 며칠 굶었지?」<br>hungry → 2번 「내 식량 나눠 줄게. 지금, 여기서.」 |
| 예상 결과 | fed 노드에 닿는다: 「고블린들이 두 손으로 빵을 받아 듭니다. 그중 한 마리가 울음을 터뜨리자 그루샥이 녀석의 뒤통수를 때립니다. 「울지 마, 멍청아. …지나가라. 」 |
| 확인할 월드 상태 | `goblin_toll_passed` 켜짐<br>`goblins_fed_watch` 켜짐 |
| 후속 콘텐츠 | 대화 [goblin_toll](../04_Dialogue_Database/goblin_toll.md) — 시작 노드 갈림(settled)<br>꺼짐: 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) — 시작 노드 갈림(standoff)<br>대화 [greyear_hollow/greet](../04_Dialogue_Database/greyear_hollow.md#node-greet) 선택지 1 — 선택지 조건<br>사건 장부 `d_goblins_fed_watch` — 사건 장부 |
| 실패 시 확인할 사항 | goblin_toll 조건과 fed 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:705`<br>`data/dialogues/goblin_toll.json:292` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [goblin_toll](../04_Dialogue_Database/goblin_toll.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-072 회색귀 두목 그루샥(goblin_toll): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-072 |
| 목적 | 회색귀 두목 그루샥(goblin_toll): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=78,120 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 회색귀 두목 그루샥에게 말을 건다. |
| 대화 선택지 | greet → 1번 「우리끼리 싸워 봐야 둘 다 손해야. 그냥 보내 줘.」 (판정 설득(매력) DC 20(기본 15, 태도 hostile 보정) — 성공) |
| 예상 결과 | let_pass 노드에 닿는다: 「「…좋다. 오늘만이다. 내일 오면 또 받는다.」」 |
| 확인할 월드 상태 | `goblin_toll_passed` 켜짐 |
| 후속 콘텐츠 | 대화 [goblin_toll](../04_Dialogue_Database/goblin_toll.md) — 시작 노드 갈림(settled)<br>꺼짐: 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) — 시작 노드 갈림(standoff) |
| 실패 시 확인할 사항 | goblin_toll 조건과 let_pass 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:705`<br>`data/dialogues/goblin_toll.json:317` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [goblin_toll](../04_Dialogue_Database/goblin_toll.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-073 회색귀 두목 그루샥(goblin_toll): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-073 |
| 목적 | 회색귀 두목 그루샥(goblin_toll): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `goblin_bluffing` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=goblin_bluffing --goto=78,120 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 회색귀 두목 그루샥에게 말을 건다. |
| 대화 선택지 | greet → 2번 「덤불에 숨은 놈까지 다 해도 몇 안 되잖아. 비켜.」 (판정 위협(매력) DC 12 — 성공) |
| 예상 결과 | flee 노드에 닿는다: 「고블린들이 슬금슬금 물러납니다. 그런데 한 놈이 동쪽 덤불을 힐끔 돌아보다가 그루샥에게 발등을 밟힙니다. 「[wary]안 봤다. 아무것도 안 봤」 |
| 확인할 월드 상태 | `goblin_toll_passed` 켜짐<br>`knows_brush_goblin` 켜짐 |
| 후속 콘텐츠 | 대화 [goblin_toll](../04_Dialogue_Database/goblin_toll.md) — 시작 노드 갈림(settled)<br>꺼짐: 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) — 시작 노드 갈림(standoff)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 맵 변화 `knows_brush_goblin` — 맵 변화: mark |
| 실패 시 확인할 사항 | goblin_toll 조건과 flee 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:705`<br>`data/dialogues/goblin_toll.json:334` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [goblin_toll](../04_Dialogue_Database/goblin_toll.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-074 회색귀 두목 그루샥(goblin_toll): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-074 |
| 목적 | 회색귀 두목 그루샥(goblin_toll): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=78,120 --debug=1` |
| 필요한 캐릭터·아이템 | 금화 20 |
| 행동 | 회색귀 두목 그루샥에게 말을 건다. |
| 대화 선택지 | greet → 6번 「자, 20닢. 세어 봐. (금화 20닢)」 |
| 예상 결과 | paid 노드에 닿는다: 「「[grin]히히. 진짜 금이다. 지나가라. 신발은 봐준다.[/grin]」」 |
| 확인할 월드 상태 | `goblin_toll_passed` 켜짐 |
| 후속 콘텐츠 | 대화 [goblin_toll](../04_Dialogue_Database/goblin_toll.md) — 시작 노드 갈림(settled)<br>꺼짐: 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) — 시작 노드 갈림(standoff) |
| 실패 시 확인할 사항 | goblin_toll 조건과 paid 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:705`<br>`data/dialogues/goblin_toll.json:378` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [goblin_toll](../04_Dialogue_Database/goblin_toll.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-075 회색귀 두목 그루샥(goblin_toll): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-075 |
| 목적 | 회색귀 두목 그루샥(goblin_toll): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `tl_short_said` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=78,120 --debug=1` |
| 필요한 캐릭터·아이템 | ([종족: gnome] 또는 [종족: halfling] 또는 [종족: dwarf])<br>금화 10 |
| 행동 | 회색귀 두목 그루샥에게 말을 건다. |
| 대화 선택지 | greet → 10번 「나도 키 큰 것들 사이에서 살아. 하루 종일 무릎만 보면서.」<br>tl_short → 1번 「(금화를 꺼낸다)」 |
| 예상 결과 | tl_short_paid 노드에 닿는다: 「「[grin]히히. 키 작은 것끼리는 속이는 거 아니다. 한 닢은 도로 가져가라.[/grin]」」 |
| 확인할 월드 상태 | `goblin_toll_passed` 켜짐 |
| 후속 콘텐츠 | 대화 [goblin_toll](../04_Dialogue_Database/goblin_toll.md) — 시작 노드 갈림(settled)<br>꺼짐: 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) — 시작 노드 갈림(standoff) |
| 실패 시 확인할 사항 | goblin_toll 조건과 tl_short_paid 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:705`<br>`data/dialogues/goblin_toll.json:508` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [goblin_toll](../04_Dialogue_Database/goblin_toll.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-076 이야기꾼 니브(greyear_hollow): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-076 |
| 목적 | 이야기꾼 니브(greyear_hollow): 싸우게 되는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=30,41 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이야기꾼 니브에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 8번 「이 골짜기에서 나가. 지금 당장.」 (판정 위협(매력) DC 14 — 실패) |
| 예상 결과 | fight 노드에 닿는다: 「「[stern]아기들, 뒤로 가서 눈 감아라. …그럼 이 할매도 칼을 든다. [red]선 채로 굳어라, 키 큰 것.[/red] [slow]천천히」<br>전투가 시작된다 |
| 확인할 월드 상태 | `goblins_slain` 켜짐(이긴 뒤) |
| 후속 콘텐츠 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_0`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_1`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_2`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_3`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 굶어 쓰러진 자리 `starved_camp` — 살펴보기 조건<br>종 `bell_2` — 종소식 조건 |
| 실패 시 확인할 사항 | greyear_hollow 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:724`<br>`data/dialogues/greyear_hollow.json:49` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-077 이야기꾼 니브(greyear_hollow): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-077 |
| 목적 | 이야기꾼 니브(greyear_hollow): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=30,41 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이야기꾼 니브에게 말을 건다. |
| 대화 선택지 | greet → 5번 「남쪽에 불탄 농가가 비어 있어요. 거기라면 살 수 있을 거예요.」 (판정 설득(매력) DC 15 — 성공) |
| 예상 결과 | resettle 노드에 닿는다: 「「[wary]…지붕이 있나? 땅 밑에 그늘이 있나?[/wary]」 니브가 아기들 머릿수를 셉니다. 빠뜨린 아이가 있을까 봐 처음부터 한 번 더 」 |
| 확인할 월드 상태 | `goblins_resettled` 켜짐 |
| 후속 콘텐츠 | 대화 [calledan_inn_halda/greet](../04_Dialogue_Database/calledan_inn_halda.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [calledan_inn_merchant/greet](../04_Dialogue_Database/calledan_inn_merchant.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [calledan_inn_orel/greet](../04_Dialogue_Database/calledan_inn_orel.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md) — 시작 노드 갈림(settled)<br>대화 [recruit_bruna/terms](../04_Dialogue_Database/recruit_bruna.md#node-terms) 선택지 2 — 선택지 조건<br>대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 4 — 선택지 조건<br>그 밖의 9곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | greyear_hollow 조건과 resettle 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:724`<br>`data/dialogues/greyear_hollow.json:35` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-078 이야기꾼 니브(greyear_hollow): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-078 |
| 목적 | 이야기꾼 니브(greyear_hollow): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `vartan_recruiter_met` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=vartan_recruiter_met --goto=30,41 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이야기꾼 니브에게 말을 건다. |
| 대화 선택지 | greet → 7번 「바르탄 영주가 일꾼을 구한대요. 밥은 준다던데요.」<br>sold_offer → 1번 「사슬은 없어요. 일하면 밥이 나오고요.」 (판정 기만(매력) DC 12 — 성공) |
| 예상 결과 | sold 노드에 닿는다: 「「좋다. 아기들이 먹을 수 있다면.」 니브가 무리를 이끌고 동쪽 길로 떠납니다. 길 저편에서 감독관 브렉이 이쪽으로 손을 흔들고 있습니다.」 |
| 확인할 월드 상태 | `goblins_sold` 켜짐 |
| 후속 콘텐츠 | 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 3 — 선택지 조건<br>대화 [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md) — 시작 노드 갈림(settled)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 살펴보기 줄 끝의 작은 형체들 `greyears_frozen` — 살펴보기 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_0.md)(`chained_greyear_0`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_1.md)(`chained_greyear_1`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_2.md)(`chained_greyear_2`) — 인물·적 등장 조건<br>그 밖의 4곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | greyear_hollow 조건과 sold 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:724`<br>`data/dialogues/greyear_hollow.json:44` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-079 이야기꾼 니브(greyear_hollow): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-079 |
| 목적 | 이야기꾼 니브(greyear_hollow): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=30,41 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 이야기꾼 니브에게 말을 건다. |
| 대화 선택지 | greet → 8번 「이 골짜기에서 나가. 지금 당장.」 (판정 위협(매력) DC 14 — 성공) |
| 예상 결과 | scatter 노드에 닿는다: 「「일어나라, 아기들. 다 아는 이야기지.」 고블린들이 짐을 챙겨 능선 너머로 뿔뿔이 흩어집니다. 맨 뒤에 가던 니브가 당신을 돌아봅니다. 「[s」 |
| 확인할 월드 상태 | `goblins_scattered` 켜짐 |
| 후속 콘텐츠 | 대화 [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md) — 시작 노드 갈림(settled)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_0`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_1`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_2`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_3`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 굶어 쓰러진 자리 `starved_camp` — 살펴보기 조건<br>그 밖의 1곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | greyear_hollow 조건과 scatter 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:724`<br>`data/dialogues/greyear_hollow.json:48` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-080 세 입(gs_chimera): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-080 |
| 목적 | 세 입(gs_chimera): 싸우게 되는 길 |
| 시작 조건 | 거인의 돌계단 · 켜져 있어야 할 깃발: `gs_three_met` · 꺼져 있어야 할 깃발: `dead_gs_three` |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=6 --create=0 --flags=gs_three_met --goto=29,49 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 세 입에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | again → 7번 「(무기를 든다)」 |
| 예상 결과 | war 노드에 닿는다: 「「[stern]먹는다, 찬성?[/stern]」 「…찬성.」 「[grin]찬성![/grin]」 만장일치입니다.」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | gs_chimera 조건과 war 노드의 효과를 본다 |
| 원본 | `data/maps/giant_stair.json:120`<br>`data/dialogues/gs_chimera.json:24` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gs_chimera](../04_Dialogue_Database/gs_chimera.md), [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## HP-081 세 입(gs_chimera): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-081 |
| 목적 | 세 입(gs_chimera): 싸우지 않는 길 |
| 시작 조건 | 거인의 돌계단 · 켜져 있어야 할 깃발: `gs_three_met`, `gs_vote_lion`, `gs_vote_goat` · 꺼져 있어야 할 깃발: `dead_gs_three` |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=6 --create=0 --flags=gs_three_met,gs_vote_lion,gs_vote_goat --goto=29,49 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 세 입에게 말을 건다. |
| 대화 선택지 | again → 4번 「그럼 표결합시다.」 |
| 예상 결과 | pass 노드에 닿는다: 「「[stern]두 표. 가결.[/stern]」 사자가 앞발로 바닥을 칩니다. 셋이 저마다 다른 쪽으로 비키려다 다리가 꼬입니다. 두 번째에는 같」 |
| 확인할 월드 상태 | `gs_nest_ok` 켜짐<br>`gs_rope` 켜짐 |
| 후속 콘텐츠 | 대화 [gs_chimera](../04_Dialogue_Database/gs_chimera.md) — 시작 노드 갈림(ok)<br>대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 1 — 선택지 조건<br>에필로그 `byroads/gs_vote` — 에필로그 장면<br>꺼짐: 대화 [gs_borun/wind](../04_Dialogue_Database/gs_borun.md#node-wind) 선택지 3 — 선택지 조건<br>꺼짐: 대화 [gs_borun/golem](../04_Dialogue_Database/gs_borun.md#node-golem) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [gs_borun/pushed](../04_Dialogue_Database/gs_borun.md#node-pushed) 선택지 1 — 선택지 조건<br>그 밖의 8곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | gs_chimera 조건과 pass 노드의 효과를 본다 |
| 원본 | `data/maps/giant_stair.json:120`<br>`data/dialogues/gs_chimera.json:22` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gs_chimera](../04_Dialogue_Database/gs_chimera.md), [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## HP-082 세 입(gs_chimera): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-082 |
| 목적 | 세 입(gs_chimera): 싸우지 않는 길 |
| 시작 조건 | 거인의 돌계단 · 켜져 있어야 할 깃발: `gs_nest_ok` · 꺼져 있어야 할 깃발: `dead_gs_three` |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=6 --create=0 --flags=gs_nest_ok --goto=29,49 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 세 입에게 말을 건다. |
| 대화 선택지 | 없음 |
| 예상 결과 | ok 노드에 닿는다: 「「[stern]통행 허가.[/stern]」 「안녕.」 「[whisper]다음 달 치 잊지 마.[/whisper]」」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | gs_chimera 조건과 ok 노드의 효과를 본다 |
| 원본 | `data/maps/giant_stair.json:120`<br>`data/dialogues/gs_chimera.json:23` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gs_chimera](../04_Dialogue_Database/gs_chimera.md), [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## HP-083 베스나(gs_vesna): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-083 |
| 목적 | 베스나(gs_vesna): 싸우게 되는 길 |
| 시작 조건 | 거인의 돌계단 · 켜져 있어야 할 깃발: `gs_vesna_met` · 꺼져 있어야 할 깃발: `dead_gs_vesna` |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=6 --create=0 --flags=gs_vesna_met --goto=31,12 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 베스나에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | again → 4번 「비켜요. 이 계단은 내가 끝내겠어요.」<br>war0 → 1번 「(무기를 든다)」 |
| 예상 결과 | war 노드에 닿는다: 「「[shout]바람이 세지![/shout]」 아래에서 들으라는 듯이, 거인이 천둥으로 외칩니다.」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | gs_vesna 조건과 war 노드의 효과를 본다 |
| 원본 | `data/maps/giant_stair.json:73`<br>`data/dialogues/gs_vesna.json:21` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gs_vesna](../04_Dialogue_Database/gs_vesna.md), [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## HP-084 베스나(gs_vesna): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-084 |
| 목적 | 베스나(gs_vesna): 싸우지 않는 길 |
| 시작 조건 | 거인의 돌계단 · 켜져 있어야 할 깃발: `gs_vesna_met` · 꺼져 있어야 할 깃발: `dead_gs_vesna` |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=6 --create=0 --flags=gs_vesna_met --goto=31,12 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 베스나에게 말을 건다. |
| 대화 선택지 | again → 3번 「왜 내려가지 않아요?」<br>down → 3번 「열다섯 해 동안 같은 계단의 양쪽 끝에 앉아 있었던 거네요.」 (판정 설득(매력) DC 15 — 실패) |
| 예상 결과 | notyet 노드에 닿는다: 「「그래. 양쪽 끝. [slow]딱 좋은 거리야.[/slow]」 거인이 다시 엎드립니다. 「저 사람이 왜 저러는지 알게 되면 말해 줘. 해가 뭐가」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | gs_vesna 조건과 notyet 노드의 효과를 본다 |
| 원본 | `data/maps/giant_stair.json:73`<br>`data/dialogues/gs_vesna.json:16` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gs_vesna](../04_Dialogue_Database/gs_vesna.md), [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## HP-085 베스나(gs_vesna): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-085 |
| 목적 | 베스나(gs_vesna): 싸우지 않는 길 |
| 시작 조건 | 거인의 돌계단 · 켜져 있어야 할 깃발: `gs_vesna_met`, `gs_borun_why` · 꺼져 있어야 할 깃발: `dead_gs_vesna` |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=6 --create=0 --flags=gs_vesna_met,gs_borun_why --goto=31,12 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 베스나에게 말을 건다. |
| 대화 선택지 | again → 1번 「당신을 위해서 쌓는 거예요.」<br>foryou → 1번 「오늘 하루만 밀지 말아요. 올라오게.」 |
| 예상 결과 | yes 노드에 닿는다: 「「…하루만.」 거인이 뒤로 물러나 앉아 머리를 매만집니다. 정전기 때문에 [grin]더 엉망이 됩니다.[/grin] 「하나 더한테 시켜. 돌은 」 |
| 확인할 월드 상태 | `gs_vesna_yes` 켜짐 |
| 후속 콘텐츠 | 대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 2 — 선택지 조건<br>대화 [gs_vesna](../04_Dialogue_Database/gs_vesna.md) — 시작 노드 갈림(wait) |
| 실패 시 확인할 사항 | gs_vesna 조건과 yes 노드의 효과를 본다 |
| 원본 | `data/maps/giant_stair.json:73`<br>`data/dialogues/gs_vesna.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gs_vesna](../04_Dialogue_Database/gs_vesna.md), [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## HP-086 어미버섯(gw_mother): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-086 |
| 목적 | 어미버섯(gw_mother): 싸우게 되는 길 |
| 시작 조건 | 회색귀 옛 굴 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `gw_mother_asleep` |
| 빠른 시작 | `godot --path . -- --map=greyear_warren --level=7 --create=0 --goto=308,12 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 어미버섯에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 3번 「(불을 켠다)」 |
| 예상 결과 | fight 노드에 닿는다: 「숨 쉬던 갓이 딱 멎습니다. 「[angry][drop]그럼 전부 두고 가.[/drop][/angry]」 이제는 아이 목소리도, 니브의 목소리도 」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | gw_mother 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/greyear_warren.json:15`<br>`data/dialogues/gw_mother.json:44` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gw_mother](../04_Dialogue_Database/gw_mother.md), [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |

## HP-087 어미버섯(gw_mother): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-087 |
| 목적 | 어미버섯(gw_mother): 싸우지 않는 길 |
| 시작 조건 | 회색귀 옛 굴 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `gw_mother_asleep` |
| 빠른 시작 | `godot --path . -- --map=greyear_warren --level=7 --create=0 --goto=308,12 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 어미버섯에게 말을 건다. |
| 대화 선택지 | greet → 1번 「애들은 왜 붙들고 있어?」<br>why → 3번 「놔. 하나도 남김없이. 안 놓으면 뿌리부터 태운다.」 (판정 위협(매력) DC 17 — 성공)<br>sleep → 1번 「(심지를 거둔다)」 |
| 예상 결과 | sleep 노드에 닿는다 |
| 확인할 월드 상태 | `gw_mother_asleep` 켜짐 |
| 후속 콘텐츠 | 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 시작 노드 갈림(done)<br>꺼짐: 대화 [gw_mother](../04_Dialogue_Database/gw_mother.md) — 구역 진입 대화 조건<br>대화 [gw_mother](../04_Dialogue_Database/gw_mother.md) — 대화 뒤 한마디 조건(iren)<br>꺼짐: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [어미버섯](../03_NPC_Database/mother_cap.md)(`mother_cap`) — 인물·적 등장 조건<br>꺼짐: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 버섯 걸음이(`mother_guard_0`) — 인물·적 등장 조건<br>꺼짐: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 버섯 걸음이(`mother_guard_1`) — 인물·적 등장 조건 |
| 실패 시 확인할 사항 | gw_mother 조건과 sleep 노드의 효과를 본다 |
| 원본 | `data/maps/greyear_warren.json:15`<br>`data/dialogues/gw_mother.json:34` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gw_mother](../04_Dialogue_Database/gw_mother.md), [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |

## HP-088 어미버섯(gw_mother): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-088 |
| 목적 | 어미버섯(gw_mother): 싸우지 않는 길 |
| 시작 조건 | 회색귀 옛 굴 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `gw_mother_asleep` |
| 빠른 시작 | `godot --path . -- --map=greyear_warren --level=7 --create=0 --goto=308,12 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 어미버섯에게 말을 건다. |
| 대화 선택지 | greet → 1번 「애들은 왜 붙들고 있어?」<br>why → 2번 「그럼 계속 지켜 줘. 대신 내 꿈을 하나 두고 갈게.」<br>spare → 1번 「(갓을 집어 든다)」 |
| 예상 결과 | spare 노드에 닿는다 |
| 확인할 월드 상태 | `gw_mother_spared` 켜짐 |
| 후속 콘텐츠 | 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 시작 노드 갈림(done)<br>꺼짐: 대화 [gw_mother](../04_Dialogue_Database/gw_mother.md) — 구역 진입 대화 조건<br>대화 [gw_mother](../04_Dialogue_Database/gw_mother.md) — 시작 노드 갈림(full)<br>대화 [gw_mother](../04_Dialogue_Database/gw_mother.md) — 대화 뒤 한마디 조건(isern)<br>꺼짐: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 버섯 걸음이(`mother_guard_0`) — 인물·적 등장 조건<br>꺼짐: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 버섯 걸음이(`mother_guard_1`) — 인물·적 등장 조건<br>그 밖의 1곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | gw_mother 조건과 spare 노드의 효과를 본다 |
| 원본 | `data/maps/greyear_warren.json:15`<br>`data/dialogues/gw_mother.json:37` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gw_mother](../04_Dialogue_Database/gw_mother.md), [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |

## HP-089 이렌 콜(iren_last): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-089 |
| 목적 | 이렌 콜(iren_last): 싸우게 되는 길 |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell` |
| 빠른 시작 | `godot --path . -- --load=talk_17_gnomon --flags=act3_vesperon_fell --debug=1` |
| 필요한 캐릭터·아이템 | 이렌 콜이(가) 파티에 있어야 한다 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 40.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 1번 「별을 보고 싶다고 했잖아요. 밤이 와야 떠요.」 (판정 설득(매력) DC 18 — 실패) |
| 예상 결과 | fight 노드에 닿는다: 「「밤이 오면, [fade]저는 없어요.[/fade] …미안해요. 아프지 않게 할게요.」 이렌의 숨이 멎습니다. 그리고 검이 움직입니다.」<br>전투가 시작된다 |
| 확인할 월드 상태 | `iren_fought_last` 켜짐(대화 때) |
| 후속 콘텐츠 | [해시계탑](../02_World_and_Maps/gnomon.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren_foe`) — 인물·적 등장 조건<br>에필로그 `iren/iren_8` — 에필로그 장면 |
| 실패 시 확인할 사항 | iren_last 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/dialogues/iren_last.json:5`<br>`data/dialogues/iren_last.json:151` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [iren_last](../04_Dialogue_Database/iren_last.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## HP-090 이렌 콜(iren_last): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-090 |
| 목적 | 이렌 콜(iren_last): 싸우지 않는 길 |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell` |
| 빠른 시작 | `godot --path . -- --load=talk_17_gnomon --flags=act3_vesperon_fell --debug=1` |
| 필요한 캐릭터·아이템 | 이렌 콜이(가) 파티에 있어야 한다 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 40. |
| 대화 선택지 | greet → 1번 「별을 보고 싶다고 했잖아요. 밤이 와야 떠요.」 (판정 설득(매력) DC 18 — 성공) |
| 예상 결과 | end 노드에 닿는다: 「당신을 향하던 검끝이 천천히 내려갑니다. 「[smile]…그러네요. 보고 싶어요. 우리 별. 깜빡이는 거.[/smile]」 이렌은 검을 바닥에 」 |
| 확인할 월드 상태 | `iren_chose_end` 켜짐 |
| 후속 콘텐츠 | 에필로그 `iren/iren_6_haskin` — 에필로그 장면<br>에필로그 `iren/iren_6` — 에필로그 장면<br>에필로그 `iren/iren_7` — 에필로그 장면<br>에필로그 `love_iren/love_iren_sun` — 에필로그 장면 |
| 실패 시 확인할 사항 | iren_last 조건과 end 노드의 효과를 본다 |
| 원본 | `data/dialogues/iren_last.json:5`<br>`data/dialogues/iren_last.json:109` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [iren_last](../04_Dialogue_Database/iren_last.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## HP-091 이렌 콜(iren_last): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-091 |
| 목적 | 이렌 콜(iren_last): 싸우지 않는 길 |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_vesperon_fell`, `act3_claimed_seat` |
| 빠른 시작 | `godot --path . -- --load=talk_17_gnomon --flags=act3_vesperon_fell,act3_claimed_seat --debug=1` |
| 필요한 캐릭터·아이템 | 이렌 콜이(가) 파티에 있어야 한다 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 40. |
| 대화 선택지 | greet → 4번 「해는 내가 잡아요. 말해 봐요. 살고 싶어요?」 |
| 예상 결과 | begged 노드에 닿는다: 「이렌이 당신 앞에 무릎을 꿇습니다. 그런데 검은 아직 손에 쥐고 있습니다. 「[tremble]살려 주세요.[/tremble] 당신이 신이 되면…」 |
| 확인할 월드 상태 | `iren_begged_player` 켜짐 |
| 후속 콘텐츠 | 에필로그 `iren/iren_4` — 에필로그 장면<br>에필로그 `iren/iren_5` — 에필로그 장면 |
| 실패 시 확인할 사항 | iren_last 조건과 begged 노드의 효과를 본다 |
| 원본 | `data/dialogues/iren_last.json:5`<br>`data/dialogues/iren_last.json:123` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [iren_last](../04_Dialogue_Database/iren_last.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## HP-092 이렌 콜(iren_shelter_guard): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-092 |
| 목적 | 이렌 콜(iren_shelter_guard): 싸우게 되는 길 |
| 시작 조건 | 저녁의 집 본원 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 저녁의 집 본원 구역 「shelter_stairs」(`shelter_stairs`) · 필요한 인물 `iren_guard` · 우선순위 2.<br>이어지는 전투에서 이긴다.<br>상대는 HP 15%에서 물러난다(`iren_fled_shelter`). 죽어야 켜지는 깃발은 그 HP에 닿기 전에 한 번에 쓰러뜨려야 확인된다. |
| 대화 선택지 | greet → 1번 「당신이 데려온 사람들, 지금 닳고 있어요. 같이 보러 가요.」 (판정 설득(매력) DC 18 — 실패) |
| 예상 결과 | blocked 노드에 닿는다: 「이렌이 천천히 검을 뽑습니다. 그러면서도 목소리는 조금도 커지지 않습니다. 「[sad]못 비켜요. 저 안을 보면, 제가 못 서 있을 것 같아서요」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | iren_shelter_guard 조건과 blocked 노드의 효과를 본다 |
| 원본 | `data/dialogues/iren_shelter_guard.json:7`<br>`data/dialogues/iren_shelter_guard.json:20` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [iren_shelter_guard](../04_Dialogue_Database/iren_shelter_guard.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## HP-093 이렌 콜(iren_shelter_guard): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-093 |
| 목적 | 이렌 콜(iren_shelter_guard): 싸우지 않는 길 |
| 시작 조건 | 저녁의 집 본원 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 저녁의 집 본원 구역 「shelter_stairs」(`shelter_stairs`) · 필요한 인물 `iren_guard` · 우선순위 2. |
| 대화 선택지 | greet → 1번 「당신이 데려온 사람들, 지금 닳고 있어요. 같이 보러 가요.」 (판정 설득(매력) DC 18 — 성공) |
| 예상 결과 | stood_aside 노드에 닿는다: 「이렌의 가슴이 멎었다가 다시 움직입니다. 「[fear]…첫 줄이요. 제가 처음 모셔 온 분들이 거기 계세요. 혼자서는 못 보겠더라고요. [slo」 |
| 확인할 월드 상태 | `iren_withdrew` 켜짐 |
| 후속 콘텐츠 | 대화 [iren_hospice](../04_Dialogue_Database/iren_hospice.md) — 구역 진입 대화 조건<br>대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 4 — 선택지 조건<br>꺼짐: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren_guard`) — 인물·적 등장 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>꺼짐: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>꺼짐: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [저녁의 집 수사](../03_NPC_Database/vartan_march__tithe_monk_0.md)(`tithe_monk_0`) — 인물·적 등장 조건 |
| 실패 시 확인할 사항 | iren_shelter_guard 조건과 stood_aside 노드의 효과를 본다 |
| 원본 | `data/dialogues/iren_shelter_guard.json:7`<br>`data/dialogues/iren_shelter_guard.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [iren_shelter_guard](../04_Dialogue_Database/iren_shelter_guard.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## HP-094 이렌 콜(iren_shelter_guard): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-094 |
| 목적 | 이렌 콜(iren_shelter_guard): 싸우지 않는 길 |
| 시작 조건 | 저녁의 집 본원 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 저녁의 집 본원 구역 「shelter_stairs」(`shelter_stairs`) · 필요한 인물 `iren_guard` · 우선순위 2. |
| 대화 선택지 | greet → 4번 「(돌아선다)」 |
| 예상 결과 | leave 노드에 닿는다: 「이렌은 당신에게 고개를 숙여 인사합니다. 하지만 길에서 비키지는 않습니다.」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | iren_shelter_guard 조건과 leave 노드의 효과를 본다 |
| 원본 | `data/dialogues/iren_shelter_guard.json:7`<br>`data/dialogues/iren_shelter_guard.json:21` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [iren_shelter_guard](../04_Dialogue_Database/iren_shelter_guard.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## HP-095 law_body(law_body): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-095 |
| 목적 | law_body(law_body): 싸우게 되는 길 |
| 시작 조건 | 캠프 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 범죄가 들켜 추궁받을 때.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 3번 「그다음이 당신이어도 괜찮으면 계속 물어봐요.」 (판정 위협(매력) DC = 12 + 죄의 크기×2 − 평판×2 — 실패)<br>fight → 1번 「(싸운다)」 |
| 예상 결과 | fight 노드에 닿는다<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | law_body 조건과 fight 노드의 효과를 본다 |
| 원본 | `scripts/rules/law.gd`<br>`data/dialogues/law_body.json:238` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [law_body](../04_Dialogue_Database/law_body.md), [캠프](../02_World_and_Maps/camp.md) |

## HP-096 추궁하는 사람(law_confront): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-096 |
| 목적 | 추궁하는 사람(law_confront): 싸우게 되는 길 |
| 시작 조건 | 캠프 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 범죄가 들켜 추궁받을 때.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 9번 「(칼을 뽑는다)」<br>fight → 1번 「(싸운다)」 |
| 예상 결과 | fight 노드에 닿는다<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | law_confront 조건과 fight 노드의 효과를 본다 |
| 원본 | `scripts/rules/law.gd`<br>`data/dialogues/law_confront.json:387` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [law_confront](../04_Dialogue_Database/law_confront.md), [캠프](../02_World_and_Maps/camp.md) |

## HP-097 간수장 바스크(lg_bask): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-097 |
| 목적 | 간수장 바스크(lg_bask): 싸우게 되는 길 |
| 시작 조건 | 빛 없는 옥 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `lg_gate_up`, `dead_lg_bask` |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --goto=170,6 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 간수장 바스크에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 4번 「(칼을 뽑는다)」 |
| 예상 결과 | fight 노드에 닿는다: 「바스크가 큰 등을 들고 일어서자 방 안의 그림자가 모두 한쪽으로 쓰러집니다. 「말로 될 거였으면 스무 밤 전에 됐어, [shake]시발.[/sh」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | lg_bask 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/lightless_gaol.json:346`<br>`data/dialogues/lg_bask.json:45` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lg_bask](../04_Dialogue_Database/lg_bask.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## HP-098 간수장 바스크(lg_bask): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-098 |
| 목적 | 간수장 바스크(lg_bask): 싸우지 않는 길 |
| 시작 조건 | 빛 없는 옥 · 켜져 있어야 할 깃발: `lg_half`, `lg_royal_order` · 꺼져 있어야 할 깃발: `lg_gate_up`, `dead_lg_bask` |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --flags=lg_half,lg_royal_order --goto=170,6 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 간수장 바스크에게 말을 건다. |
| 대화 선택지 | greet → 1번 「(앉는다) 화로에서 종이를 도로 꺼낸 거, 당신이지.」<br>page → 1번 「왕의 명령서도 봤어. '죽이면 그 말이 옳은 것이 된다.' 그래서 못 태운 거지.」 (판정 설득(매력) DC 14 — 성공)<br>turn → 1번 「손, 물에 담가. …고마워.」 |
| 예상 결과 | turn 노드에 닿는다 |
| 확인할 월드 상태 | `lg_dealt` 켜짐<br>`lg_bask_turned` 켜짐<br>`lg_key_seven` 켜짐 |
| 후속 콘텐츠 | 대화 [lg_bask](../04_Dialogue_Database/lg_bask.md) — 시작 노드 갈림(quiet)<br>꺼짐: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`) — 인물·적 등장 조건<br>꺼짐: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_0`) — 인물·적 등장 조건<br>꺼짐: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_1`) — 인물·적 등장 조건<br>꺼짐: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 사슬잡이 간수(`chase_2`) — 인물·적 등장 조건<br>꺼짐: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_3`) — 인물·적 등장 조건<br>그 밖의 12곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | lg_bask 조건과 turn 노드의 효과를 본다 |
| 원본 | `data/maps/lightless_gaol.json:346`<br>`data/dialogues/lg_bask.json:34` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lg_bask](../04_Dialogue_Database/lg_bask.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## HP-099 간수장 바스크(lg_bask): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-099 |
| 목적 | 간수장 바스크(lg_bask): 싸우지 않는 길 |
| 시작 조건 | 빛 없는 옥 · 켜져 있어야 할 깃발: `lg_half` · 꺼져 있어야 할 깃발: `lg_gate_up`, `dead_lg_bask`, `lg_verdict`, `lg_judge_free` |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --flags=lg_half --goto=170,6 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 간수장 바스크에게 말을 건다. |
| 대화 선택지 | greet → 2번 「죄수들을 데려가겠어.」<br>terms → 1번 「(타다 만 반쪽을 꺼낸다) 반쪽이라도 오백이지? 가져가.」<br>sell → 1번 「(돈을 챙긴다)」 |
| 예상 결과 | sell 노드에 닿는다 |
| 확인할 월드 상태 | `lg_dealt` 켜짐<br>`lg_sold` 켜짐 |
| 후속 콘텐츠 | 대화 [lg_bask](../04_Dialogue_Database/lg_bask.md) — 시작 노드 갈림(quiet)<br>꺼짐: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`) — 인물·적 등장 조건<br>꺼짐: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_0`) — 인물·적 등장 조건<br>꺼짐: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_1`) — 인물·적 등장 조건<br>꺼짐: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 사슬잡이 간수(`chase_2`) — 인물·적 등장 조건<br>꺼짐: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_3`) — 인물·적 등장 조건<br>그 밖의 14곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | lg_bask 조건과 sell 노드의 효과를 본다 |
| 원본 | `data/maps/lightless_gaol.json:346`<br>`data/dialogues/lg_bask.json:37` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lg_bask](../04_Dialogue_Database/lg_bask.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## HP-100 간수장 바스크(lg_bask): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-100 |
| 목적 | 간수장 바스크(lg_bask): 싸우지 않는 길 |
| 시작 조건 | 빛 없는 옥 · 켜져 있어야 할 깃발: `lg_verdict` · 꺼져 있어야 할 깃발: `lg_gate_up`, `dead_lg_bask`, `lg_judge_free` |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --flags=lg_verdict --goto=170,6 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 간수장 바스크에게 말을 건다. |
| 대화 선택지 | greet → 2번 「죄수들을 데려가겠어.」<br>terms → 2번 「(완성된 판결문을 꺼낸다) 끝까지 다 쓰인 거야. 오백 내놔.」<br>sell_full → 1번 「(돈을 챙긴다)」 |
| 예상 결과 | sell_full 노드에 닿는다 |
| 확인할 월드 상태 | `lg_dealt` 켜짐<br>`lg_sold` 켜짐 |
| 후속 콘텐츠 | 대화 [lg_bask](../04_Dialogue_Database/lg_bask.md) — 시작 노드 갈림(quiet)<br>꺼짐: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`) — 인물·적 등장 조건<br>꺼짐: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_0`) — 인물·적 등장 조건<br>꺼짐: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_1`) — 인물·적 등장 조건<br>꺼짐: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 사슬잡이 간수(`chase_2`) — 인물·적 등장 조건<br>꺼짐: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_3`) — 인물·적 등장 조건<br>그 밖의 14곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | lg_bask 조건과 sell_full 노드의 효과를 본다 |
| 원본 | `data/maps/lightless_gaol.json:346`<br>`data/dialogues/lg_bask.json:40` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lg_bask](../04_Dialogue_Database/lg_bask.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## HP-101 등불 간수(lg_turnkey): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-101 |
| 목적 | 등불 간수(lg_turnkey): 싸우게 되는 길 |
| 시작 조건 | 빛 없는 옥 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `lg_gate_up`, `lg_pass` |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --goto=24,33 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 등불 간수에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 1번 「교대다. 네 등은 기름이 다 됐어.」 (판정 기만(매력) DC 16 — 실패) |
| 예상 결과 | caught 노드에 닿는다: 「등불이 당신 눈높이까지 쑥 올라옵니다. 「얼굴이 없다. [b]표찰도 없다.[/b]」 그 말이 떨어지자마자 다른 등불들이 한꺼번에 이쪽으로 돌아섭」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | lg_turnkey 조건과 caught 노드의 효과를 본다 |
| 원본 | `data/maps/lightless_gaol.json:242`<br>`data/dialogues/lg_turnkey.json:16` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## HP-102 등불 간수(lg_turnkey): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-102 |
| 목적 | 등불 간수(lg_turnkey): 싸우지 않는 길 |
| 시작 조건 | 빛 없는 옥 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `lg_gate_up` |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --goto=24,33 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 등불 간수에게 말을 건다. |
| 대화 선택지 | greet → 3번 「누구 명으로 여기를 지키지?」<br>orders → 1번 「점등인이군.」<br>greet2 → 1번 「아직.」 |
| 예상 결과 | notyet 노드에 닿는다: 「「[slow]그럼 계속 걸어야겠군.[/slow]」 간수는 등을 고쳐 들고 가던 길을 마저 갑니다. 발소리가 조금도 빨라지거나 느려지지 않습니다.」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | lg_turnkey 조건과 notyet 노드의 효과를 본다 |
| 원본 | `data/maps/lightless_gaol.json:242`<br>`data/dialogues/lg_turnkey.json:12` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## HP-103 거간꾼 트릭(lm_trick): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-103 |
| 목적 | 거간꾼 트릭(lm_trick): 싸우게 되는 길 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: `lm_first_hour` · 꺼져 있어야 할 깃발: `lm_heist_returned`, `lm_trick_gone`, `lm_heist_sold` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=lm_first_hour --goto=49,61 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 거간꾼 트릭에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | ring → 3번 「안 줄래요. 내가 가질 거예요.」<br>keep → 1번 「조합이 이 골목을 알면 곤란할 텐데. 칼 내려.」 (판정 위협(매력) DC 15 — 실패) |
| 예상 결과 | fight 노드에 닿는다: 「트릭이 칼을 뽑아 듭니다. 「[angry]그건 못 들고 나가. [whisper]할머니, 미안. 좀 시끄러울 거야.[/whisper][/angry」<br>전투가 시작된다 |
| 확인할 월드 상태 | `lm_heist_kept` 켜짐(대화 때) |
| 후속 콘텐츠 | 꺼짐: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 시작 노드 갈림(kept)<br>사건 장부 `d_lm_heist_kept` — 사건 장부 |
| 실패 시 확인할 사항 | lm_trick 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:280`<br>`data/dialogues/lm_trick.json:22` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_trick](../04_Dialogue_Database/lm_trick.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## HP-104 거간꾼 트릭(lm_trick): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-104 |
| 목적 | 거간꾼 트릭(lm_trick): 싸우지 않는 길 |
| 시작 조건 | 하루장터 · 켜져 있어야 할 깃발: `lm_heist_known` · 꺼져 있어야 할 깃발: `lm_heist_returned`, `lm_trick_gone` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=lm_heist_known --goto=49,61 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 거간꾼 트릭에게 말을 건다. |
| 대화 선택지 | again → 2번 「다녀올게요.」 |
| 예상 결과 | bye 노드에 닿는다: 「트릭은 다시 손가락 위로 동전을 굴리기 시작합니다.」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | lm_trick 조건과 bye 노드의 효과를 본다 |
| 원본 | `data/maps/lent_market.json:280`<br>`data/dialogues/lm_trick.json:24` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_trick](../04_Dialogue_Database/lm_trick.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## HP-105 재망토 단장 마로크(marok_camp): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-105 |
| 목적 | 재망토 단장 마로크(marok_camp): 싸우게 되는 길 |
| 시작 조건 | 호박 평원 · 켜져 있어야 할 깃발: `ashcloak_slain` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=ashcloak_slain --goto=82,13 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 재망토 단장 마로크에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 1번 「사이라 일로 왔어요. 언덕길에서… 우리가 죽였어요.」<br>vengeance → 1번 「사이라가 먼저 겨눴어요. 그래도, 미안해요.」 (판정 설득(매력) DC 20 — 실패) |
| 예상 결과 | fight 노드에 닿는다: 「「[shake]너 같은 개자식한테 죽으라고 키운 애가 아니다.[/shake]」 마로크가 탁자를 밀치자 지도 위의 돌들이 바닥으로 쏟아집니다. 「」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | marok_camp 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/amber_fields.json:923`<br>`data/dialogues/marok_camp.json:41` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [marok_camp](../04_Dialogue_Database/marok_camp.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## HP-106 재망토 단장 마로크(marok_camp): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-106 |
| 목적 | 재망토 단장 마로크(marok_camp): 싸우지 않는 길 |
| 시작 조건 | 호박 평원 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --goto=82,13 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 재망토 단장 마로크에게 말을 건다. |
| 대화 선택지 | greet → 9번 「나중에 올게요.」 |
| 예상 결과 | leave 노드에 닿는다: 「마로크는 벌써 지도에서 다음 돌을 옮기고 있습니다. 「해 조심하고.」」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | marok_camp 조건과 leave 노드의 효과를 본다 |
| 원본 | `data/maps/amber_fields.json:923`<br>`data/dialogues/marok_camp.json:61` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [marok_camp](../04_Dialogue_Database/marok_camp.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## HP-107 문지기 수사 가브(nh_gav): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-107 |
| 목적 | 문지기 수사 가브(nh_gav): 싸우게 되는 길 |
| 시작 조건 | 한낮 수도원 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `nh_gate_open` |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 한낮 수도원 구역 「무너진 아랫계단」(`broken_stairs`) · 필요한 인물 `gav`.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 4번 「비켜. 그 창 부러뜨리기 전에.」 (판정 위협(매력) DC 14 — 실패) |
| 예상 결과 | fight 노드에 닿는다: 「「묻기를, 한낮을 더럽히는 자를 [shout]어찌하는가![/shout]」 이번에는 답을 외우지 않습니다. 대신 그의 창끝에 [gold]빛[/go」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | nh_gav 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/dialogues/nh_gav.json:9`<br>`data/dialogues/nh_gav.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [nh_gav](../04_Dialogue_Database/nh_gav.md), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## HP-108 문지기 수사 가브(nh_gav): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-108 |
| 목적 | 문지기 수사 가브(nh_gav): 싸우지 않는 길 |
| 시작 조건 | 한낮 수도원 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `nh_gate_open` |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 한낮 수도원 구역 「무너진 아랫계단」(`broken_stairs`) · 필요한 인물 `gav`. |
| 대화 선택지 | greet → 2번 「원장님께 볼일이 있어요.」 (판정 설득(매력) DC 13 — 실패) |
| 예상 결과 | stay 노드에 닿는다: 「창이 내려와 길을 가로로 막습니다. 「[stern]볼일이 있으면 부르심을 받소. 원장님은 아무도 부르신 적이 없소.[/stern]」」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | nh_gav 조건과 stay 노드의 효과를 본다 |
| 원본 | `data/dialogues/nh_gav.json:9`<br>`data/dialogues/nh_gav.json:16` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [nh_gav](../04_Dialogue_Database/nh_gav.md), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## HP-109 원장 하룬 벨(nh_harun): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-109 |
| 목적 | 원장 하룬 벨(nh_harun): 싸우게 되는 길 |
| 시작 조건 | 한낮 수도원 · 켜져 있어야 할 깃발: `nh_altar_hands`, `nh_register` · 꺼져 있어야 할 깃발: `nh_harun_down`, `dead_harun_vell` |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --flags=nh_altar_hands,nh_register --goto=174,35 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 원장 하룬 벨에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 2번 「돌판에 탄 손이 스물둘이에요. 나간 사람은 없고요. 그만하세요.」 (판정 설득(매력) DC 14 — 실패) |
| 예상 결과 | rage 노드에 닿는다: 「하룬이 거울 끈을 주먹에 감아쥡니다. 「그만두면 해가 져요. 눈 돌리지 마세요. 보고 있으면 안 져요. 보고 있으면— [shake]보라고.[/s」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | nh_harun 조건과 rage 노드의 효과를 본다 |
| 원본 | `data/maps/noonhold.json:259`<br>`data/dialogues/nh_harun.json:42` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [nh_harun](../04_Dialogue_Database/nh_harun.md), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## HP-110 원장 하룬 벨(nh_harun): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-110 |
| 목적 | 원장 하룬 벨(nh_harun): 싸우지 않는 길 |
| 시작 조건 | 한낮 수도원 · 켜져 있어야 할 깃발: `nh_altar_hands`, `nh_register` · 꺼져 있어야 할 깃발: `nh_harun_down`, `dead_harun_vell` |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --flags=nh_altar_hands,nh_register --goto=174,35 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 원장 하룬 벨에게 말을 건다. |
| 대화 선택지 | greet → 2번 「돌판에 탄 손이 스물둘이에요. 나간 사람은 없고요. 그만하세요.」 (판정 설득(매력) DC 14 — 성공)<br>yield → 1번 「(일으켜 세워 데리고 나간다)」 |
| 예상 결과 | yield 노드에 닿는다 |
| 확인할 월드 상태 | `nh_harun_down` 켜짐<br>`nh_harun_yielded` 켜짐<br>`nh_brand_truth` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 구역 진입 대화 조건<br>대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 대화 뒤 한마디 조건(iren)<br>대화 [nh_yol/greet](../04_Dialogue_Database/nh_yol.md#node-greet) 선택지 4 — 선택지 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건<br>꺼짐: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) — 인물·적 등장 조건<br>꺼짐: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_0.md)(`abbot_guard_0`) — 인물·적 등장 조건<br>그 밖의 7곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | nh_harun 조건과 yield 노드의 효과를 본다 |
| 원본 | `data/maps/noonhold.json:259`<br>`data/dialogues/nh_harun.json:33` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [nh_harun](../04_Dialogue_Database/nh_harun.md), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## HP-111 채권관 벨리크(nl_belic): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-111 |
| 목적 | 채권관 벨리크(nl_belic): 싸우게 되는 길 |
| 시작 조건 | 이름의 서고 · 켜져 있어야 할 깃발: `nl_names_free` · 꺼져 있어야 할 깃발: `nl_void`, `nl_evicted`, `dead_nl_belic` |
| 빠른 시작 | `godot --path . -- --map=name_library --level=6 --create=0 --flags=nl_names_free --goto=23,6 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 채권관 벨리크에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | robbed → 1번 「(무기를 든다)」 |
| 예상 결과 | war 노드에 닿는다: 「「서면으로 해 주시면 좋았을 텐데요.」 벨리크가 안경을 접어 안주머니에 넣습니다.」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | nl_belic 조건과 war 노드의 효과를 본다 |
| 원본 | `data/maps/name_library.json:17`<br>`data/dialogues/nl_belic.json:25` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [nl_belic](../04_Dialogue_Database/nl_belic.md), [이름의 서고](../02_World_and_Maps/name_library.md) |

## HP-112 채권관 벨리크(nl_belic): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-112 |
| 목적 | 채권관 벨리크(nl_belic): 싸우지 않는 길 |
| 시작 조건 | 이름의 서고 · 켜져 있어야 할 깃발: `nl_belic_met`, `nl_clause`, `read_book_of_names` · 꺼져 있어야 할 깃발: `nl_void`, `nl_evicted`, `dead_nl_belic`, `nl_belic_scared` |
| 빠른 시작 | `godot --path . -- --map=name_library --level=6 --create=0 --flags=nl_belic_met,nl_clause,read_book_of_names --goto=23,6 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 채권관 벨리크에게 말을 건다. |
| 대화 선택지 | again → 2번 「이름의 책은 열다섯 해 전에 끝났어요. 이 약정은 전부 무효예요.」<br>void → 1번 「(돈을 받는다)」 |
| 예상 결과 | bribe 노드에 닿는다: 「「현명하십니다.」 자루는 묵직합니다. 벨리크가 손수 문까지 배웅합니다. 기다리는 방에서 누군가 번호표를 만지작거리는 소리가 들립니다.」 |
| 확인할 월드 상태 | `nl_bribed` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 3 — 선택지 조건<br>꺼짐: 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건 |
| 실패 시 확인할 사항 | nl_belic 조건과 bribe 노드의 효과를 본다 |
| 원본 | `data/maps/name_library.json:17`<br>`data/dialogues/nl_belic.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [nl_belic](../04_Dialogue_Database/nl_belic.md), [이름의 서고](../02_World_and_Maps/name_library.md) |

## HP-113 채권관 벨리크(nl_belic): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-113 |
| 목적 | 채권관 벨리크(nl_belic): 싸우지 않는 길 |
| 시작 조건 | 이름의 서고 · 켜져 있어야 할 깃발: `nl_belic_met`, `nl_clause`, `read_book_of_names` · 꺼져 있어야 할 깃발: `nl_void`, `nl_evicted`, `dead_nl_belic`, `nl_belic_scared` |
| 빠른 시작 | `godot --path . -- --map=name_library --level=6 --create=0 --flags=nl_belic_met,nl_clause,read_book_of_names --goto=23,6 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 채권관 벨리크에게 말을 건다. |
| 대화 선택지 | again → 2번 「이름의 책은 열다섯 해 전에 끝났어요. 이 약정은 전부 무효예요.」<br>void → 2번 「좋은 생각이네요. 감사관한테 가 볼게요.」 |
| 예상 결과 | auditor 노드에 닿는다: 「「잠깐, 잠깐만요. [shake]잠깐만요![/shake]」 등 뒤에서 의자가 넘어집니다.」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | nl_belic 조건과 auditor 노드의 효과를 본다 |
| 원본 | `data/maps/name_library.json:17`<br>`data/dialogues/nl_belic.json:18` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [nl_belic](../04_Dialogue_Database/nl_belic.md), [이름의 서고](../02_World_and_Maps/name_library.md) |

## HP-114 사서(nl_golem): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-114 |
| 목적 | 사서(nl_golem): 싸우게 되는 길 |
| 시작 조건 | 이름의 서고 · 켜져 있어야 할 깃발: `nl_golem_met` · 꺼져 있어야 할 깃발: `dead_nl_golem` |
| 빠른 시작 | `godot --path . -- --map=name_library --level=6 --create=0 --flags=nl_golem_met --goto=23,27 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 사서에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | again → 4번 「(책장에 불을 붙인다)」<br>fire0 → 1번 「(정말로 불을 붙인다)」 |
| 예상 결과 | fire 노드에 닿는다: 「「규칙 둘째 줄.」 골렘이 들고 있던 책을 조심스럽게 내려놓습니다. 그다음에 칼날 팔을 폅니다.」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | nl_golem 조건과 fire 노드의 효과를 본다 |
| 원본 | `data/maps/name_library.json:16`<br>`data/dialogues/nl_golem.json:20` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [nl_golem](../04_Dialogue_Database/nl_golem.md), [이름의 서고](../02_World_and_Maps/name_library.md) |

## HP-115 사서(nl_golem): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-115 |
| 목적 | 사서(nl_golem): 싸우지 않는 길 |
| 시작 조건 | 이름의 서고 · 켜져 있어야 할 깃발: `nl_golem_met`, `nl_margin` · 꺼져 있어야 할 깃발: `dead_nl_golem`, `nl_void`, `dead_nl_belic` |
| 빠른 시작 | `godot --path . -- --map=name_library --level=6 --create=0 --flags=nl_golem_met,nl_margin --goto=23,27 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 사서에게 말을 건다. |
| 대화 선택지 | again → 2번 「[whisper]그가 책을 훼손했어요. 서명까지 했고요.[/whisper]」<br>margin → 1번 「규칙 셋째 줄이요.」 |
| 예상 결과 | evict 노드에 닿는다: 「쇠 발소리가 대부계로 들어갑니다. 「아, 사서님. 무슨 일로—」 그리고 [shake]무언가 큰 것이 계단을 한 칸씩 끌려 올라가는 소리[/sha」 |
| 확인할 월드 상태 | `nl_evicted` 켜짐 |
| 후속 콘텐츠 | 대화 [nl_golem](../04_Dialogue_Database/nl_golem.md) — 시작 노드 갈림(after)<br>꺼짐: 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건<br>꺼짐: [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건<br>[이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건<br>꺼짐: 에필로그 `byroads/nl_foreclosed` — 에필로그 장면 |
| 실패 시 확인할 사항 | nl_golem 조건과 evict 노드의 효과를 본다 |
| 원본 | `data/maps/name_library.json:16`<br>`data/dialogues/nl_golem.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [nl_golem](../04_Dialogue_Database/nl_golem.md), [이름의 서고](../02_World_and_Maps/name_library.md) |

## HP-116 사서(nl_golem): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-116 |
| 목적 | 사서(nl_golem): 싸우지 않는 길 |
| 시작 조건 | 이름의 서고 · 켜져 있어야 할 깃발: `nl_evicted` · 꺼져 있어야 할 깃발: `dead_nl_golem` |
| 빠른 시작 | `godot --path . -- --map=name_library --level=6 --create=0 --flags=nl_evicted --goto=23,27 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 사서에게 말을 건다. |
| 대화 선택지 | 없음 |
| 예상 결과 | after 노드에 닿는다: 「골렘이 『계약법 총론』의 여백을 아주 작은 지우개로 문지르고 있습니다. 당신을 보고 멈추더니, 책갈피처럼 접힌 두루마리를 하나 내밉니다. 「[w」 |
| 확인할 월드 상태 | `nl_bookmark` 켜짐 |
| 후속 콘텐츠 | 대화 [nl_golem](../04_Dialogue_Database/nl_golem.md) — 시작 노드 갈림(after2)<br>에필로그 `byroads/nl_patron` — 에필로그 장면 |
| 실패 시 확인할 사항 | nl_golem 조건과 after 노드의 효과를 본다 |
| 원본 | `data/maps/name_library.json:16`<br>`data/dialogues/nl_golem.json:21` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [nl_golem](../04_Dialogue_Database/nl_golem.md), [이름의 서고](../02_World_and_Maps/name_library.md) |

## HP-117 감사관 시세라(nl_sissera): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-117 |
| 목적 | 감사관 시세라(nl_sissera): 싸우게 되는 길 |
| 시작 조건 | 이름의 서고 · 켜져 있어야 할 깃발: `nl_sissera_met` · 꺼져 있어야 할 깃발: `dead_nl_sissera` |
| 빠른 시작 | `godot --path . -- --map=name_library --level=6 --create=0 --flags=nl_sissera_met --goto=41,8 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 감사관 시세라에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | again → 4번 「(장부를 빼앗는다)」<br>war0 → 1번 「(무기를 든다)」 |
| 예상 결과 | war 노드에 닿는다: 「「기록해 두겠다.」 감사관이 [b]일어섭니다.[/b] 천장에 머리가 닿습니다.」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | nl_sissera 조건과 war 노드의 효과를 본다 |
| 원본 | `data/maps/name_library.json:18`<br>`data/dialogues/nl_sissera.json:18` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [nl_sissera](../04_Dialogue_Database/nl_sissera.md), [이름의 서고](../02_World_and_Maps/name_library.md) |

## HP-118 감사관 시세라(nl_sissera): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-118 |
| 목적 | 감사관 시세라(nl_sissera): 싸우지 않는 길 |
| 시작 조건 | 이름의 서고 · 켜져 있어야 할 깃발: `nl_sissera_met`, `nl_clause`, `read_book_of_names` · 꺼져 있어야 할 깃발: `dead_nl_sissera`, `nl_names_free`, `nl_evicted`, `dead_nl_belic` |
| 빠른 시작 | `godot --path . -- --map=name_library --level=6 --create=0 --flags=nl_sissera_met,nl_clause,read_book_of_names --goto=41,8 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 감사관 시세라에게 말을 건다. |
| 대화 선택지 | again → 1번 「약정이 전부 무효예요. 이름책이 끝났으니까요.」<br>void → 1번 「벨리크는요?」 |
| 예상 결과 | void2 노드에 닿는다: 「「[stern]벨리크.[/stern]」 큰 소리는 아닌데, 옆방에서 무언가가 [shake]우당탕[/shake] 넘어집니다. 「서류 챙겨라. 본사」 |
| 확인할 월드 상태 | `nl_void` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 2 — 선택지 조건<br>꺼짐: 대화 [nl_golem/card](../04_Dialogue_Database/nl_golem.md#node-card) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [nl_golem/again](../04_Dialogue_Database/nl_golem.md#node-again) 선택지 2 — 선택지 조건<br>대화 [nl_sissera](../04_Dialogue_Database/nl_sissera.md) — 시작 노드 갈림(done)<br>꺼짐: [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건<br>[이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건<br>그 밖의 1곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | nl_sissera 조건과 void2 노드의 효과를 본다 |
| 원본 | `data/maps/name_library.json:18`<br>`data/dialogues/nl_sissera.json:15` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [nl_sissera](../04_Dialogue_Database/nl_sissera.md), [이름의 서고](../02_World_and_Maps/name_library.md) |

## HP-119 감사관 시세라(nl_sissera): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-119 |
| 목적 | 감사관 시세라(nl_sissera): 싸우지 않는 길 |
| 시작 조건 | 이름의 서고 · 켜져 있어야 할 깃발: `nl_void` · 꺼져 있어야 할 깃발: `dead_nl_sissera` |
| 빠른 시작 | `godot --path . -- --map=name_library --level=6 --create=0 --flags=nl_void --goto=41,8 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 감사관 시세라에게 말을 건다. |
| 대화 선택지 | 없음 |
| 예상 결과 | done 노드에 닿는다: 「감사관이 짐을 싸고 있습니다. 짐은 펜 하나입니다. 「집은 [slow]춥다.[/slow]」 그 말이 이렇게 [smile]따뜻하게[/smile] 」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | nl_sissera 조건과 done 노드의 효과를 본다 |
| 원본 | `data/maps/name_library.json:18`<br>`data/dialogues/nl_sissera.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [nl_sissera](../04_Dialogue_Database/nl_sissera.md), [이름의 서고](../02_World_and_Maps/name_library.md) |

## HP-120 천문원장 오스렐(osrel): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-120 |
| 목적 | 천문원장 오스렐(osrel): 싸우게 되는 길 |
| 시작 조건 | 옛 천문관 · 켜져 있어야 할 깃발: `isern_memory_restored` · 꺼져 있어야 할 깃발: `dead_osrel` |
| 빠른 시작 | `godot --path . -- --load=talk_08_old_observatory --flags=isern_memory_restored --debug=1` |
| 필요한 캐릭터·아이템 | 이세른 몰라스이(가) 파티에 있어야 한다 |
| 행동 | 구역 진입: 옛 천문관 구역 「calc_room」(`calc_room`) · 필요한 인물 `osrel` · 우선순위 5.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 1번 「그날 일곱 점을 잰 기록을 봤어요. 당신 셈은 처음부터 맞았어요.」 (판정 역사(지능) DC 15 — 실패) |
| 예상 결과 | refuse 노드에 닿는다: 「「[angry]아니야. [tremble]아니야![/tremble] 넌 이세른이 아니야. 이세른이라면 틀렸다고 했을 거야.[/angry]」 벽의 」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | osrel 조건과 refuse 노드의 효과를 본다 |
| 원본 | `data/dialogues/osrel.json:12`<br>`data/dialogues/osrel.json:87` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [osrel](../04_Dialogue_Database/osrel.md), [옛 천문관](../02_World_and_Maps/old_observatory.md) |

## HP-121 천문원장 오스렐(osrel): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-121 |
| 목적 | 천문원장 오스렐(osrel): 싸우지 않는 길 |
| 시작 조건 | 옛 천문관 · 켜져 있어야 할 깃발: `isern_memory_restored` · 꺼져 있어야 할 깃발: `dead_osrel` |
| 빠른 시작 | `godot --path . -- --load=talk_08_old_observatory --flags=isern_memory_restored --debug=1` |
| 필요한 캐릭터·아이템 | 이세른 몰라스이(가) 파티에 있어야 한다 |
| 행동 | 구역 진입: 옛 천문관 구역 「calc_room」(`calc_room`) · 필요한 인물 `osrel` · 우선순위 5. |
| 대화 선택지 | greet → 1번 「그날 일곱 점을 잰 기록을 봤어요. 당신 셈은 처음부터 맞았어요.」 (판정 역사(지능) DC 15 — 성공) |
| 예상 결과 | yield 노드에 닿는다: 「이세른: 「오스렐. 네 셈은 맞았어. [slow]틀린 건 그걸 자랑스러워한 나야.[/slow]」 오스렐이 분필을 떨어뜨리고 소리 없이 웁니다. 」 |
| 확인할 월드 상태 | `osrel_withdrew` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | osrel 조건과 yield 노드의 효과를 본다 |
| 원본 | `data/dialogues/osrel.json:12`<br>`data/dialogues/osrel.json:70` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [osrel](../04_Dialogue_Database/osrel.md), [옛 천문관](../02_World_and_Maps/old_observatory.md) |

## HP-122 브루나 오스케(recruit_bruna): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-122 |
| 목적 | 브루나 오스케(recruit_bruna): 싸우게 되는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `bruna_at_march`, `bruna_fight_together` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=64,112 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 브루나 오스케에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 5번 「손이 모자라 보이는데, 도울 일 있어요?」<br>help → 1번 「같이 막을게요.」 |
| 예상 결과 | fight_prep 노드에 닿는다: 「「고마워요, 진짜로. 무덤 사이에 서지 말고 길 쪽에서 받아요, 발목 잡히니까. 기름 등잔은 내 거니까 깨도 돼요. 저 사람들도 불은 싫어하거든」<br>전투가 시작된다 |
| 확인할 월드 상태 | `bruna_fight_together` 켜짐(대화 때) |
| 후속 콘텐츠 | 대화 [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) — 시작 노드 갈림(still_up)<br>꺼짐: 대화 [recruit_bruna/greet](../04_Dialogue_Database/recruit_bruna.md#node-greet) 선택지 3 — 선택지 조건<br>꺼짐: 대화 [recruit_bruna/greet](../04_Dialogue_Database/recruit_bruna.md#node-greet) 선택지 5 — 선택지 조건<br>꺼짐: 대화 [recruit_bruna/who](../04_Dialogue_Database/recruit_bruna.md#node-who) 선택지 2 — 선택지 조건<br>꺼짐: 대화 [recruit_bruna/graves](../04_Dialogue_Database/recruit_bruna.md#node-graves) 선택지 1 — 선택지 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_a`) — 인물·적 등장 조건<br>그 밖의 19곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | recruit_bruna 조건과 fight_prep 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:744`<br>`data/dialogues/recruit_bruna.json:40` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-123 브루나 오스케(recruit_bruna): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-123 |
| 목적 | 브루나 오스케(recruit_bruna): 싸우게 되는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `knows_olune` · 꺼져 있어야 할 깃발: `bruna_at_march`, `bruna_fight_together` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=knows_olune --goto=64,112 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 브루나 오스케에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 3번 「올루네의 사제시죠? 그 노래, 저도 같이 부를게요.」<br>song_offer → 1번 「(노래를 따라 부른다)」 (판정 종교(지능) DC 13 — 실패) |
| 예상 결과 | song_fail 노드에 닿는다: 「노래가 엇나가고, 흙 아래에서 손 하나가 불쑥 올라옵니다. 「[surprise]아이고, 형씨, 누워. 누우라니까! …안 눕네. 괜찮아요, 원래 」<br>전투가 시작된다 |
| 확인할 월드 상태 | `bruna_fight_together` 켜짐(대화 때) |
| 후속 콘텐츠 | 대화 [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) — 시작 노드 갈림(still_up)<br>꺼짐: 대화 [recruit_bruna/greet](../04_Dialogue_Database/recruit_bruna.md#node-greet) 선택지 3 — 선택지 조건<br>꺼짐: 대화 [recruit_bruna/greet](../04_Dialogue_Database/recruit_bruna.md#node-greet) 선택지 5 — 선택지 조건<br>꺼짐: 대화 [recruit_bruna/who](../04_Dialogue_Database/recruit_bruna.md#node-who) 선택지 2 — 선택지 조건<br>꺼짐: 대화 [recruit_bruna/graves](../04_Dialogue_Database/recruit_bruna.md#node-graves) 선택지 1 — 선택지 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_a`) — 인물·적 등장 조건<br>그 밖의 19곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | recruit_bruna 조건과 song_fail 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:744`<br>`data/dialogues/recruit_bruna.json:49` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-124 브루나 오스케(recruit_bruna): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-124 |
| 목적 | 브루나 오스케(recruit_bruna): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `bruna_fight_together` · 꺼져 있어야 할 깃발: `bruna_at_march` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=bruna_fight_together --goto=64,112 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 브루나 오스케에게 말을 건다. |
| 대화 선택지 | 없음 |
| 예상 결과 | still_up 노드에 닿는다: 「「[shout]아직이에요![/shout] 저기 아직 서 있잖아요. 얘기는 다 눕히고 해요, 다 눕히고.」」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | recruit_bruna 조건과 still_up 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:744`<br>`data/dialogues/recruit_bruna.json:50` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-125 브루나 오스케(recruit_bruna): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-125 |
| 목적 | 브루나 오스케(recruit_bruna): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `bruna_asked`, `bruna_names_found` · 꺼져 있어야 할 깃발: `bruna_at_march`, `bruna_names_given` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=bruna_asked,bruna_names_found --goto=64,112 --debug=1` |
| 필요한 캐릭터·아이템 | [마음이 상함(호감 0 미만): bruna] |
| 행동 | 브루나 오스케에게 말을 건다. |
| 대화 선택지 | waiting → 3번 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」 |
| 예상 결과 | names_cold 노드에 닿는다: 「브루나는 이름 여섯을 다 받아 적고, 한 사람씩 불러 줍니다. 다 끝나고 나서야 당신을 봅니다. 「[sad]고마워요. 이건 진심이에요. 근데 같」 |
| 확인할 월드 상태 | `bruna_names_given` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [recruit_bruna/ask](../04_Dialogue_Database/recruit_bruna.md#node-ask) 선택지 3 — 선택지 조건<br>꺼짐: 대화 [recruit_bruna/terms](../04_Dialogue_Database/recruit_bruna.md#node-terms) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [recruit_bruna/terms](../04_Dialogue_Database/recruit_bruna.md#node-terms) 선택지 2 — 선택지 조건<br>대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) — 조건부 대사<br>대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 1 — 선택지 조건<br>꺼짐: 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 2 — 선택지 조건<br>그 밖의 4곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | recruit_bruna 조건과 names_cold 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:744`<br>`data/dialogues/recruit_bruna.json:86` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-126 토르방 하르크(recruit_torvan): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-126 |
| 목적 | 토르방 하르크(recruit_torvan): 싸우게 되는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `torvan_recruited`, `torvan_at_march`, `goblin_toll_passed`, `dead_grushak`, `grushak_ran` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=79,125 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 토르방 하르크에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | standoff → 1번 「혼자서 넷을요? 같이 칠게요.」 |
| 예상 결과 | fight 노드에 닿는다: 「남자가 당신을 곁눈질합니다. 「왼쪽을 맡아라. [stern]내 앞으로는 나오지 말고.[/stern]」」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | recruit_torvan 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:683`<br>`data/dialogues/recruit_torvan.json:15` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-127 토르방 하르크(recruit_torvan): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-127 |
| 목적 | 토르방 하르크(recruit_torvan): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `torvan_recruited`, `torvan_at_march`, `goblin_toll_passed`, `dead_grushak`, `grushak_ran` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=79,125 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 토르방 하르크에게 말을 건다. |
| 대화 선택지 | standoff → 2번 「싸우지 않고 끝낼 수도 있어요. 제가 말해 볼게요.」 |
| 예상 결과 | let_talk 노드에 닿는다: 「「말.」 남자는 그 낱말을 처음 들어 본 사람처럼 되풀이합니다. 「해 봐라. 안 되면 옆으로 비켜. 칼 길이만큼.」」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | recruit_torvan 조건과 let_talk 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:683`<br>`data/dialogues/recruit_torvan.json:16` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-128 토르방 하르크(recruit_torvan): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-128 |
| 목적 | 토르방 하르크(recruit_torvan): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `torvan_recruited`, `torvan_at_march`, `goblin_toll_passed`, `dead_grushak`, `grushak_ran` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=79,125 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 토르방 하르크에게 말을 건다. |
| 대화 선택지 | standoff → 3번 「그럼 수고하세요.」 |
| 예상 결과 | leave0 노드에 닿는다: 「「그래. 가.」 남자는 끝까지 돌아보지 않습니다.」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | recruit_torvan 조건과 leave0 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:683`<br>`data/dialogues/recruit_torvan.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-129 사이라 벨(sayra_last): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-129 |
| 목적 | 사이라 벨(sayra_last): 싸우게 되는 길 |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_claimed_seat`, `sayra_took_oath` |
| 빠른 시작 | `godot --path . -- --load=talk_17_gnomon --flags=act3_claimed_seat,sayra_took_oath --debug=1` |
| 필요한 캐릭터·아이템 | 사이라 벨이(가) 파티에 있어야 한다 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 20.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 1번 「사이라. 나는 끝을 남길 거야. 믿어 줘.」 (판정 설득(매력) DC 16 — 실패) |
| 예상 결과 | fight 노드에 닿는다: 「당신을 겨눈 화살촉이 내내 떨리고 있었는데, 이제 떨리지 않습니다. 「[sad]…미안해. [drop]셋, 안 셀게.[/drop][/sad]」」<br>전투가 시작된다 |
| 확인할 월드 상태 | `sayra_fought_last` 켜짐(대화 때) |
| 후속 콘텐츠 | [해시계탑](../02_World_and_Maps/gnomon.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra_foe`) — 인물·적 등장 조건<br>에필로그 `sayra/sayra_1` — 에필로그 장면<br>에필로그 `sayra/sayra_2` — 에필로그 장면<br>꺼짐: 에필로그 `love_sayra` — 에필로그 묶음 love_sayra |
| 실패 시 확인할 사항 | sayra_last 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/dialogues/sayra_last.json:5`<br>`data/dialogues/sayra_last.json:86` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sayra_last](../04_Dialogue_Database/sayra_last.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## HP-130 사이라 벨(sayra_last): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-130 |
| 목적 | 사이라 벨(sayra_last): 싸우지 않는 길 |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `act3_claimed_seat`, `sayra_took_oath` |
| 빠른 시작 | `godot --path . -- --load=talk_17_gnomon --flags=act3_claimed_seat,sayra_took_oath --debug=1` |
| 필요한 캐릭터·아이템 | 사이라 벨이(가) 파티에 있어야 한다 |
| 행동 | 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 20. |
| 대화 선택지 | greet → 1번 「사이라. 나는 끝을 남길 거야. 믿어 줘.」 (판정 설득(매력) DC 16 — 성공) |
| 예상 결과 | lower 노드에 닿는다: 「시위가 천천히 풀리고, 화살이 사이라의 발치에 떨어집니다. 「[tired]…15년 전엔 손을 놨는데. 오늘은 활을 놓네.[/tired]」 사이라」 |
| 확인할 월드 상태 | `sayra_lowered_bow` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | sayra_last 조건과 lower 노드의 효과를 본다 |
| 원본 | `data/dialogues/sayra_last.json:5`<br>`data/dialogues/sayra_last.json:72` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sayra_last](../04_Dialogue_Database/sayra_last.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## HP-131 선장 오르마(sw_captain): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-131 |
| 목적 | 선장 오르마(sw_captain): 싸우게 되는 길 |
| 시작 조건 | 별배 무덤 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `sw_loop_broken` |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --goto=158,33 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 선장 오르마에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 4번 「당신들은 스무 해 전에 죽었어.」<br>dead → 1번 「(무기를 든다)」 |
| 예상 결과 | dead 노드에 닿는다<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | sw_captain 조건과 dead 노드의 효과를 본다 |
| 원본 | `data/maps/starwreck.json:126`<br>`data/dialogues/sw_captain.json:16` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sw_captain](../04_Dialogue_Database/sw_captain.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## HP-132 선장 오르마(sw_captain): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-132 |
| 목적 | 선장 오르마(sw_captain): 싸우게 되는 길 |
| 시작 조건 | 별배 무덤 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `sw_loop_broken` |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --goto=158,33 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 선장 오르마에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 2번 「명령을 내려 주세요, 선장님.」 (판정 설득(매력) DC 15 — 실패) |
| 예상 결과 | fight 노드에 닿는다: 「「내 승무원 가운데 그런 얼굴은 없다. 침입자다! [shout]갑판을 지켜라![/shout]」 선원들이 똑같은 순간에 똑같은 몸짓으로 칼을 뽑습」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | sw_captain 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/starwreck.json:126`<br>`data/dialogues/sw_captain.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sw_captain](../04_Dialogue_Database/sw_captain.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## HP-133 선장 오르마(sw_captain): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-133 |
| 목적 | 선장 오르마(sw_captain): 싸우지 않는 길 |
| 시작 조건 | 별배 무덤 · 켜져 있어야 할 깃발: `sw_order_known` · 꺼져 있어야 할 깃발: `sw_loop_broken` |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --flags=sw_order_known --goto=158,33 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 선장 오르마에게 말을 건다. |
| 대화 선택지 | greet → 1번 「당직 교대하러 왔어요. 별판, 종, 돛, 심장 순서로요.」<br>watch → 1번 「고맙습니다, 선장님. 지금 가요.」 |
| 예상 결과 | watch 노드에 닿는다 |
| 확인할 월드 상태 | `sw_aboard` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 구역 진입 대화 조건<br>대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 시작 노드 갈림(wait)<br>대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 대화 뒤 한마디 조건(isern)<br>대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 대화 뒤 한마디 조건(sayra) |
| 실패 시 확인할 사항 | sw_captain 조건과 watch 노드의 효과를 본다 |
| 원본 | `data/maps/starwreck.json:126`<br>`data/dialogues/sw_captain.json:13` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sw_captain](../04_Dialogue_Database/sw_captain.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## HP-134 선장 오르마(sw_captain): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-134 |
| 목적 | 선장 오르마(sw_captain): 싸우지 않는 길 |
| 시작 조건 | 별배 무덤 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `sw_loop_broken` |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --goto=158,33 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 선장 오르마에게 말을 건다. |
| 대화 선택지 | greet → 2번 「명령을 내려 주세요, 선장님.」 (판정 설득(매력) DC 15 — 성공)<br>orders → 1번 「알아 올게요.」 |
| 예상 결과 | orders 노드에 닿는다 |
| 확인할 월드 상태 | `sw_aboard` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 구역 진입 대화 조건<br>대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 시작 노드 갈림(wait)<br>대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 대화 뒤 한마디 조건(isern)<br>대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 대화 뒤 한마디 조건(sayra) |
| 실패 시 확인할 사항 | sw_captain 조건과 orders 노드의 효과를 본다 |
| 원본 | `data/maps/starwreck.json:126`<br>`data/dialogues/sw_captain.json:14` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sw_captain](../04_Dialogue_Database/sw_captain.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## HP-135 선장 오르마(sw_captain): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-135 |
| 목적 | 선장 오르마(sw_captain): 싸우지 않는 길 |
| 시작 조건 | 별배 무덤 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `sw_loop_broken` |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --goto=158,33 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 선장 오르마에게 말을 건다. |
| 대화 선택지 | greet → 3번 「선장님. 이 시간, 전에도 겪지 않으셨어요?」 (판정 통찰(지혜) DC 15 — 성공)<br>again → 1번 「이번에는 다를 거예요.」 |
| 예상 결과 | again 노드에 닿는다 |
| 확인할 월드 상태 | `sw_aboard` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 구역 진입 대화 조건<br>대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 시작 노드 갈림(wait)<br>대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 대화 뒤 한마디 조건(isern)<br>대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 대화 뒤 한마디 조건(sayra) |
| 실패 시 확인할 사항 | sw_captain 조건과 again 노드의 효과를 본다 |
| 원본 | `data/maps/starwreck.json:126`<br>`data/dialogues/sw_captain.json:15` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sw_captain](../04_Dialogue_Database/sw_captain.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## HP-136 별심장 파수(sw_warden): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-136 |
| 목적 | 별심장 파수(sw_warden): 싸우게 되는 길 |
| 시작 조건 | 별배 무덤 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --goto=41,18 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 별심장 파수에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 2번 「암호는 오늘 바뀌었다. 확인해 봐.」 (판정 기만(매력) DC 18 — 실패) |
| 예상 결과 | fight 노드에 닿는다: 「「[calm][slow]암호 불일치. 침입자.[/slow] 심장을 지킨다. 심장을 지킨다. [fade]심장을….[/fade][/calm]」 같은」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | sw_warden 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/starwreck.json:131`<br>`data/dialogues/sw_warden.json:14` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sw_warden](../04_Dialogue_Database/sw_warden.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## HP-137 별심장 파수(sw_warden): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-137 |
| 목적 | 별심장 파수(sw_warden): 싸우지 않는 길 |
| 시작 조건 | 별배 무덤 · 켜져 있어야 할 깃발: `sw_watchword` |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --flags=sw_watchword --goto=41,18 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 별심장 파수에게 말을 건다. |
| 대화 선택지 | greet → 1번 「하늘이 부르면, 우리가 간다.」<br>stand → 1번 「(별쇠를 뽑아 든다)」 |
| 예상 결과 | stand 노드에 닿는다 |
| 확인할 월드 상태 | `sw_warden_stood` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [sw_ain/choice](../04_Dialogue_Database/sw_ain.md#node-choice) 선택지 4 — 선택지 조건<br>꺼짐: 대화 [sw_warden](../04_Dialogue_Database/sw_warden.md) — 구역 진입 대화 조건<br>대화 [sw_warden](../04_Dialogue_Database/sw_warden.md) — 시작 노드 갈림(idle) |
| 실패 시 확인할 사항 | sw_warden 조건과 stand 노드의 효과를 본다 |
| 원본 | `data/maps/starwreck.json:131`<br>`data/dialogues/sw_warden.json:12` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sw_warden](../04_Dialogue_Database/sw_warden.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## HP-138 졸린 간수(tc_gaoler): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-138 |
| 목적 | 졸린 간수(tc_gaoler): 싸우게 되는 길 |
| 시작 조건 | 초소 지하 감방 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `tc_gaoler_fooled` |
| 빠른 시작 | `godot --path . -- --map=tithe_cells --level=1 --create=0 --goto=20,8 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 졸린 간수에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 4번 「시끄럽게 굴면 다친다. 열쇠 내놔.」 |
| 예상 결과 | fight 노드에 닿는다: 「간수가 의자째 뒤로 넘어지며 몽둥이를 더듬습니다. 「[shout]자루가, 자루가 걸어 나왔다![/shout]」」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | tc_gaoler 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/tithe_cells.json:23`<br>`data/dialogues/tc_gaoler.json:16` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [tc_gaoler](../04_Dialogue_Database/tc_gaoler.md), [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |

## HP-139 졸린 간수(tc_gaoler): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-139 |
| 목적 | 졸린 간수(tc_gaoler): 싸우지 않는 길 |
| 시작 조건 | 초소 지하 감방 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `tc_gaoler_fooled`, `tc_gaoler_ring` |
| 빠른 시작 | `godot --path . -- --map=tithe_cells --level=1 --create=0 --goto=20,8 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 졸린 간수에게 말을 건다. |
| 대화 선택지 | greet → 3번 「(의자 밑의 주사위를 집는다) 한 판 할까? 열쇠 걸고.」 |
| 예상 결과 | dice 노드에 닿는다: 「간수의 눈이 번쩍 뜨입니다. 「[grin]…주사위?[/grin] 야간조는 셋인데 둘은 내기를 안 해. 사흘을 혼자 굴렸다고.」 간수는 열쇠 꾸러」 |
| 확인할 월드 상태 | `tc_gaoler_ok` 켜짐 |
| 후속 콘텐츠 | 대화 [tc_gaoler](../04_Dialogue_Database/tc_gaoler.md) — 시작 노드 갈림(greet)<br>[초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 출입 제한 구역 `cell_row` — 출입 허락 조건 |
| 실패 시 확인할 사항 | tc_gaoler 조건과 dice 노드의 효과를 본다 |
| 원본 | `data/maps/tithe_cells.json:23`<br>`data/dialogues/tc_gaoler.json:12` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [tc_gaoler](../04_Dialogue_Database/tc_gaoler.md), [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |

## HP-140 졸린 간수(tc_gaoler): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-140 |
| 목적 | 졸린 간수(tc_gaoler): 싸우지 않는 길 |
| 시작 조건 | 초소 지하 감방 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `tc_gaoler_fooled` |
| 빠른 시작 | `godot --path . -- --map=tithe_cells --level=1 --create=0 --goto=20,8 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 졸린 간수에게 말을 건다. |
| 대화 선택지 | greet → 1번 「그래, 교대다. 열쇠 주고 올라가서 자.」 (판정 기만(매력) DC 12 — 실패)<br>unsure → 1번 「모자는 위에서 누가 밟았어. 하늘 흔들릴 때.」 |
| 예상 결과 | sky 노드에 닿는다: 「「…하늘이 흔들렸어?」 간수가 몸을 조금 일으킵니다. 「난 또 내가 취한 줄 알았네. [tired]그럼 진짜로 흔들린 거였구나.[/tired]」」 |
| 확인할 월드 상태 | `tc_gaoler_ok` 켜짐 |
| 후속 콘텐츠 | 대화 [tc_gaoler](../04_Dialogue_Database/tc_gaoler.md) — 시작 노드 갈림(greet)<br>[초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 출입 제한 구역 `cell_row` — 출입 허락 조건 |
| 실패 시 확인할 사항 | tc_gaoler 조건과 sky 노드의 효과를 본다 |
| 원본 | `data/maps/tithe_cells.json:23`<br>`data/dialogues/tc_gaoler.json:13` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [tc_gaoler](../04_Dialogue_Database/tc_gaoler.md), [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |

## HP-141 오드릭 바르탄(tithe_night): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-141 |
| 목적 | 오드릭 바르탄(tithe_night): 싸우게 되는 길 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `act1_refugees_saved`, `act1_refugees_given`, `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --goto=108,94 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 오드릭 바르탄에게 말을 건다.<br>이어지는 전투에서 이긴다.<br>상대는 HP 25%에서 물러난다(`odric_yielded, act1_refugees_saved`). 죽어야 켜지는 깃발은 그 HP에 닿기 전에 한 번에 쓰러뜨려야 확인된다. |
| 대화 선택지 | greet → 7번 「그 줄 풀어. 두 번 말 안 해.」 |
| 예상 결과 | fight 노드에 닿는다: 「「[stern]일 년 치를 여기서 잃을 수는 없소. [b]경비대![/b][/stern]」 오드릭이 뒤로 물러서며 덧붙입니다. 「줄은 다치지 않게」<br>전투가 시작된다 |
| 확인할 월드 상태 | `act1_refugees_saved` 켜짐(이긴 뒤) |
| 후속 콘텐츠 | 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 긴 휴식 장면 조건<br>대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 캠프 대화 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 긴 휴식 장면 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 캠프 대화 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 긴 휴식 장면 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 캠프 대화 조건<br>그 밖의 49곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | tithe_night 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:732`<br>`data/dialogues/tithe_night.json:61` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [tithe_night](../04_Dialogue_Database/tithe_night.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## HP-142 오드릭 바르탄(tithe_night): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-142 |
| 목적 | 오드릭 바르탄(tithe_night): 싸우지 않는 길 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `act1_refugees_saved`, `act1_refugees_given`, `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --recruit=leonic --goto=108,94 --debug=1` |
| 필요한 캐릭터·아이템 | 레오닉 바르탄이(가) 파티에 있어야 한다 |
| 행동 | 오드릭 바르탄에게 말을 건다. |
| 대화 선택지 | greet → 4번 「[레오닉] (레오닉이 앞으로 나선다)」<br>leonic → 1번 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 (판정 설득(매력) DC 12 — 성공) |
| 예상 결과 | leonic_defy 노드에 닿는다: 「레오닉이 모자를 벗습니다. 숨겨 온 뿔이 드러나자 경비병 몇이 눈을 피합니다. 레오닉: 「[stern]경비대. [drop]줄을 푸십시오.[/dr」 |
| 확인할 월드 상태 | `act1_refugees_saved` 켜짐<br>`leonic_defied_father` 켜짐 |
| 후속 콘텐츠 | 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 긴 휴식 장면 조건<br>대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 캠프 대화 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 긴 휴식 장면 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 캠프 대화 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 긴 휴식 장면 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 캠프 대화 조건<br>그 밖의 53곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | tithe_night 조건과 leonic_defy 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:732`<br>`data/dialogues/tithe_night.json:36` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [tithe_night](../04_Dialogue_Database/tithe_night.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## HP-143 오드릭 바르탄(tithe_night): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-143 |
| 목적 | 오드릭 바르탄(tithe_night): 싸우지 않는 길 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `act1_refugees_saved`, `act1_refugees_given`, `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --goto=108,94 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 오드릭 바르탄에게 말을 건다. |
| 대화 선택지 | greet → 6번 「마침 손이 비네요. 호송 일, 값은 얼마예요?」<br>help → 1번 「좋아요. 이백에 하죠.」 |
| 예상 결과 | given 노드에 닿는다: 「줄이 움직이기 시작합니다. 한 여자가 지나가면서 당신의 얼굴을 빤히 봅니다. 외워 두려는 것 같습니다. 그러고는 앞을 봅니다.」 |
| 확인할 월드 상태 | `act1_refugees_given` 켜짐 |
| 후속 콘텐츠 | 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 2 — 선택지 조건<br>대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 긴 휴식 장면 조건<br>대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 캠프 대화 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 긴 휴식 장면 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 캠프 대화 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 긴 휴식 장면 조건<br>그 밖의 59곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | tithe_night 조건과 given 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:732`<br>`data/dialogues/tithe_night.json:58` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [tithe_night](../04_Dialogue_Database/tithe_night.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## HP-144 오드릭 바르탄(tithe_night): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-144 |
| 목적 | 오드릭 바르탄(tithe_night): 싸우지 않는 길 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `act1_refugees_saved`, `act1_refugees_given`, `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --goto=108,94 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 오드릭 바르탄에게 말을 건다. |
| 대화 선택지 | greet → 1번 「한 명만 골라서 물어봐도 돼요? 가고 싶으냐고.」<br>want → 1번 「그 셈에 당신 이름은 안 들어 있네요.」<br>decide → 1번 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지키는 걸로요.」 (판정 설득(매력) DC 18 — 성공) |
| 예상 결과 | stand_down 노드에 닿는다: 「오드릭은 줄 선 사람들을 입속으로 세어 나가다가 그만둡니다. 「[stern]…일 년이오. 일 년 안에 다른 길을 가져오시오. 못 가져오면, 그때」 |
| 확인할 월드 상태 | `act1_refugees_saved` 켜짐 |
| 후속 콘텐츠 | 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 긴 휴식 장면 조건<br>대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 캠프 대화 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 긴 휴식 장면 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 캠프 대화 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 긴 휴식 장면 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 캠프 대화 조건<br>그 밖의 49곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | tithe_night 조건과 stand_down 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:732`<br>`data/dialogues/tithe_night.json:59` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [tithe_night](../04_Dialogue_Database/tithe_night.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## HP-145 오드릭 바르탄(tithe_night): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-145 |
| 목적 | 오드릭 바르탄(tithe_night): 싸우지 않는 길 |
| 시작 조건 | 바르탄 영지 · 켜져 있어야 할 깃발: `tithe_ledger_found` · 꺼져 있어야 할 깃발: `act1_refugees_saved`, `act1_refugees_given`, `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=tithe_ledger_found --goto=108,94 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 오드릭 바르탄에게 말을 건다. |
| 대화 선택지 | greet → 1번 「한 명만 골라서 물어봐도 돼요? 가고 싶으냐고.」<br>want → 1번 「그 셈에 당신 이름은 안 들어 있네요.」<br>decide → 2번 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」 (판정 위협(매력) DC 14 — 성공) |
| 예상 결과 | blackmail 노드에 닿는다: 「오드릭의 얼굴이 하얗게 질립니다. 「…[tremble]무엇을 원하시오.[/tremble]」 당신의 요구를 다 듣고 나서야 그는 다시 셈을 하기 」 |
| 확인할 월드 상태 | `act1_odric_blackmailed` 켜짐 |
| 후속 콘텐츠 | 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 긴 휴식 장면 조건<br>대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 캠프 대화 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 긴 휴식 장면 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 캠프 대화 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 긴 휴식 장면 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 캠프 대화 조건<br>그 밖의 51곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | tithe_night 조건과 blackmail 노드의 효과를 본다 |
| 원본 | `data/maps/vartan_march.json:732`<br>`data/dialogues/tithe_night.json:60` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [tithe_night](../04_Dialogue_Database/tithe_night.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## HP-146 두목 하르트 벤(tower_captain): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-146 |
| 목적 | 두목 하르트 벤(tower_captain): 싸우게 되는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=82,21 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 두목 하르트 벤에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 4번 「부하가 둘 남았네. 셈해 봐.」 (판정 위협(매력) DC 15 — 실패) |
| 예상 결과 | fight 노드에 닿는다: 「「[stern]그래. 말은 다 했다.[/stern]」 그가 숫돌을 내려놓습니다. 이상할 만큼 조심스러운 손길입니다. 「스무 해 지킨 자리야, 시」<br>전투가 시작된다 |
| 확인할 월드 상태 | 새 깃발 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | tower_captain 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:727`<br>`data/dialogues/tower_captain.json:41` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [tower_captain](../04_Dialogue_Database/tower_captain.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-147 두목 하르트 벤(tower_captain): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-147 |
| 목적 | 두목 하르트 벤(tower_captain): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: `captain_was_guard` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=captain_was_guard --goto=82,21 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 두목 하르트 벤에게 말을 건다. |
| 대화 선택지 | greet → 2번 「(옛 순찰 노래의 첫 줄을 흥얼거린다) 일곱째 순찰, 해 기우는 쪽을…」<br>song → 1번 「종이 울리면 문을 열어라.」 |
| 예상 결과 | stand_down 노드에 닿는다: 「그가 일어서서 옷깃을 여밉니다. 단추가 두 개 떨어지고 없습니다. 「[stern]일곱째 초소, [drop]해산.[/drop][/stern]」 그」 |
| 확인할 월드 상태 | `tower_stood_down` 켜짐 |
| 후속 콘텐츠 | 에필로그 `regions/seventh_post` — 에필로그 장면<br>사건 장부 `d_tower_stood_down` — 사건 장부 |
| 실패 시 확인할 사항 | tower_captain 조건과 stand_down 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:727`<br>`data/dialogues/tower_captain.json:38` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [tower_captain](../04_Dialogue_Database/tower_captain.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-148 두목 하르트 벤(tower_captain): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-148 |
| 목적 | 두목 하르트 벤(tower_captain): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=82,21 --debug=1` |
| 필요한 캐릭터·아이템 | 금화 60 |
| 행동 | 두목 하르트 벤에게 말을 건다. |
| 대화 선택지 | greet → 3번 「왜 하필 이 탑이에요?」<br>why → 3번 「다리에서 받은 돈으로 뭘 하려고요?」<br>money → 1번 「(금화 60닢을 내려놓는다) 이걸로 끝내요.」 |
| 예상 결과 | paid 노드에 닿는다: 「그는 돈을 세지도 않고 자루 하나에 쓸어 넣어 묶습니다. 「여섯 집에 열 닢씩. 됐군. …탑은 비울 테니 석상이나 잘 봐 줘. 머리는 [b]우물」 |
| 확인할 월드 상태 | `tower_paid_off` 켜짐 |
| 후속 콘텐츠 | 사건 장부 `d_tower_paid_off` — 사건 장부 |
| 실패 시 확인할 사항 | tower_captain 조건과 paid 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:727`<br>`data/dialogues/tower_captain.json:39` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [tower_captain](../04_Dialogue_Database/tower_captain.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-149 두목 하르트 벤(tower_captain): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-149 |
| 목적 | 두목 하르트 벤(tower_captain): 싸우지 않는 길 |
| 시작 조건 | 잿개울 골짜기 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --goto=82,21 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 두목 하르트 벤에게 말을 건다. |
| 대화 선택지 | greet → 4번 「부하가 둘 남았네. 셈해 봐.」 (판정 위협(매력) DC 15 — 성공) |
| 예상 결과 | leave_cold 노드에 닿는다: 「그가 부하들을 돌아봅니다. 하나는 많아야 열아홉쯤 되어 보입니다. 「[tired]…셈은 됐다. 너희가 이겼어. 이 새끼들 등은 찌르지 마라. [」 |
| 확인할 월드 상태 | `tower_driven_off` 켜짐 |
| 후속 콘텐츠 | 사건 장부 `d_tower_driven_off` — 사건 장부 |
| 실패 시 확인할 사항 | tower_captain 조건과 leave_cold 노드의 효과를 본다 |
| 원본 | `data/maps/ashbrook_vale.json:727`<br>`data/dialogues/tower_captain.json:40` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [tower_captain](../04_Dialogue_Database/tower_captain.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## HP-150 거울 속의 나(trial_mirror): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-150 |
| 목적 | 거울 속의 나(trial_mirror): 싸우게 되는 길 |
| 시작 조건 | 해 없는 시험 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `tl_mirror_done` |
| 빠른 시작 | `godot --path . -- --map=sunless_trial --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 해 없는 시험 구역 「거울 앞의 나」(`tl_mirror`) · 조건이 맞는 동안 되풀이 · 우선순위 20.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 4번 「(무기를 뽑는다)」 |
| 예상 결과 | fight 노드에 닿는다: 「당신이 무기를 뽑습니다. 그도 같은 무기를, 같은 손으로 뽑습니다. [drop]이번에는 늦지 않았습니다.[/drop]」<br>전투가 시작된다 |
| 확인할 월드 상태 | `tl_mirror_seen` 켜짐(대화 때)<br>`tl_mirror_fought` 켜짐(대화 때) |
| 후속 콘텐츠 | [해 없는 시험](../02_World_and_Maps/sunless_trial.md)의 [거울 속의 나](../03_NPC_Database/sunless_trial__tl_reflection.md)(`tl_reflection`) — 인물·적 등장 조건<br>대화 [trial_mirror/greet](../04_Dialogue_Database/trial_mirror.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [trial_mirror/again](../04_Dialogue_Database/trial_mirror.md#node-again) 선택지 1 — 선택지 조건 |
| 실패 시 확인할 사항 | trial_mirror 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/dialogues/trial_mirror.json:5`<br>`data/dialogues/trial_mirror.json:18` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [trial_mirror](../04_Dialogue_Database/trial_mirror.md), [해 없는 시험](../02_World_and_Maps/sunless_trial.md) |

## HP-151 거울 속의 나(trial_mirror): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-151 |
| 목적 | 거울 속의 나(trial_mirror): 싸우지 않는 길 |
| 시작 조건 | 해 없는 시험 · 켜져 있어야 할 깃발: `tl_verse_four` · 꺼져 있어야 할 깃발: `tl_mirror_done` |
| 빠른 시작 | `godot --path . -- --map=sunless_trial --level=6 --create=0 --flags=tl_verse_four --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 해 없는 시험 구역 「거울 앞의 나」(`tl_mirror`) · 조건이 맞는 동안 되풀이 · 우선순위 20. |
| 대화 선택지 | greet → 3번 「(무기를 바닥에 내려놓는다)」 |
| 예상 결과 | lay 노드에 닿는다: 「쇠가 돌바닥에 닿는 소리가 두 번 납니다. 그가 빈손을 내밀고, 당신도 내밉니다. 손끝이 닿은 자리는 차가운 유리입니다. 거울에는 이제 당신 혼」 |
| 확인할 월드 상태 | `tl_mirror_done` 켜짐 |
| 후속 콘텐츠 | 꺼짐: 대화 [trial_mirror](../04_Dialogue_Database/trial_mirror.md) — 구역 진입 대화 조건<br>꺼짐: [해 없는 시험](../02_World_and_Maps/sunless_trial.md)의 [거울 속의 나](../03_NPC_Database/sunless_trial__tl_reflection.md)(`tl_reflection`) — 인물·적 등장 조건<br>[해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_mirror` — 장치 사용 조건 |
| 실패 시 확인할 사항 | trial_mirror 조건과 lay 노드의 효과를 본다 |
| 원본 | `data/dialogues/trial_mirror.json:5`<br>`data/dialogues/trial_mirror.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [trial_mirror](../04_Dialogue_Database/trial_mirror.md), [해 없는 시험](../02_World_and_Maps/sunless_trial.md) |

## HP-152 거울 속의 나(trial_mirror): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-152 |
| 목적 | 거울 속의 나(trial_mirror): 싸우지 않는 길 |
| 시작 조건 | 해 없는 시험 · 켜져 있어야 할 깃발: 없음 · 꺼져 있어야 할 깃발: `tl_mirror_done` |
| 빠른 시작 | `godot --path . -- --map=sunless_trial --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 구역 진입: 해 없는 시험 구역 「거울 앞의 나」(`tl_mirror`) · 조건이 맞는 동안 되풀이 · 우선순위 20. |
| 대화 선택지 | greet → 5번 「(거울에서 물러난다)」 |
| 예상 결과 | leave 노드에 닿는다: 「당신이 물러서자 그도 물러섭니다. 거울은 급할 것이 없습니다.」 |
| 확인할 월드 상태 | 새 깃발 없음. 상대가 적으로 바뀌지 않는다 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | trial_mirror 조건과 leave 노드의 효과를 본다 |
| 원본 | `data/dialogues/trial_mirror.json:5`<br>`data/dialogues/trial_mirror.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [trial_mirror](../04_Dialogue_Database/trial_mirror.md), [해 없는 시험](../02_World_and_Maps/sunless_trial.md) |

## HP-153 베스페론(vesperon_last): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-153 |
| 목적 | 베스페론(vesperon_last): 싸우게 되는 길 |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --goto=183,43 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 베스페론에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 6번 「더 들을 말 없어. (칼을 뽑는다)」 |
| 예상 결과 | fight 노드에 닿는다: 「왕이 한숨을 쉽니다. 「[tired]그래도 된단다. 문은 늘— 아니, [slow]이번에는 닫혀 있구나.[/slow][/tired]」 그의 손에서」<br>전투가 시작된다 |
| 확인할 월드 상태 | `vesperon_fight` 켜짐(대화 때)<br>`act3_vesperon_fell` 켜짐(이긴 뒤) |
| 후속 콘텐츠 | 꺼짐: 대화 [vesperon_last](../04_Dialogue_Database/vesperon_last.md) — 구역 진입 대화 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_a` — 장치 사용 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_b` — 장치 사용 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_c` — 장치 사용 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_d` — 장치 사용 조건<br>꺼짐: 컷신 `gnomon_king`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건<br>그 밖의 9곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | vesperon_last 조건과 fight 노드의 효과를 본다 |
| 원본 | `data/maps/gnomon.json:1221`<br>`data/dialogues/vesperon_last.json:142` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [vesperon_last](../04_Dialogue_Database/vesperon_last.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## HP-154 베스페론(vesperon_last): 싸우게 되는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-154 |
| 목적 | 베스페론(vesperon_last): 싸우게 되는 길 |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `vesperon_heard_out`, `torvan_daughter_woken`, `king_q1` · 꺼져 있어야 할 깃발: `king_q2`, `king_q3` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=vesperon_heard_out,torvan_daughter_woken,king_q1 --goto=183,43 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 베스페론에게 말을 건다.<br>이어지는 전투에서 이긴다. |
| 대화 선택지 | greet → 1번 「정원에서 당신 말을 끝까지 들었어요. 이번엔 당신 차례예요.」<br>talk → 1번 「그럼 물어보세요. 당신이 묻고 내가 답할게요.」<br>q1 → 1번 「리네가 자라고 싶대요. 다섯 살은 이제 그만하고 싶다고요. 끝이 없는 데서는 아이가 안 자라요.」<br>q1_yes → 1번 「(다음 물음을 기다린다)」<br>q2 → 8번 「당신도 나도 대신 정할 수 없어요. 치를 사람들한테 물어봐야죠. 물어봤어요, 한 번이라도?」 (판정 설득(매력) DC 20 — 실패)<br>q2_no → 1번 「(마지막 물음을 기다린다)」<br>q3 → 6번 「별로 안 다를지도 몰라요. 그래도 나는 누가 틀렸다고 하면 이 손을 멈출 거예요. 당신은 그 말을 들어 본 지 얼마나 됐어요?」 (판정 설득(매력) DC 20 — 실패)<br>q3_no → 1번 「(그의 손을 지켜본다)」<br>weigh → 2번 「(왜 끝나야 하는지, 그 답만 닿았다. 칼을 뽑는다)」 |
| 예상 결과 | shaken 노드에 닿는다: 「해를 쥐고 있던 왕의 손 하나가 벌써 조금 풀려 있습니다. 「[sad]하나는 네 말이 맞았단다. 하나로 접기에는 [slow]내가 읽은 이름이 너」<br>전투가 시작된다 |
| 확인할 월드 상태 | `vesperon_fight` 켜짐(대화 때)<br>`act3_vesperon_fell` 켜짐(이긴 뒤) |
| 후속 콘텐츠 | 꺼짐: 대화 [vesperon_last](../04_Dialogue_Database/vesperon_last.md) — 구역 진입 대화 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_a` — 장치 사용 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_b` — 장치 사용 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_c` — 장치 사용 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_d` — 장치 사용 조건<br>꺼짐: 컷신 `gnomon_king`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건<br>그 밖의 9곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | vesperon_last 조건과 shaken 노드의 효과를 본다 |
| 원본 | `data/maps/gnomon.json:1221`<br>`data/dialogues/vesperon_last.json:177` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [vesperon_last](../04_Dialogue_Database/vesperon_last.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## HP-155 베스페론(vesperon_last): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-155 |
| 목적 | 베스페론(vesperon_last): 싸우지 않는 길 |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: `vesperon_heard_out`, `torvan_daughter_woken`, `lg_verdict`, `lg_verdict_sealed`, `mark_refused_1`, `mark_refused_2`, `mark_refused_3`, `king_q1`, `king_q2` · 꺼져 있어야 할 깃발: `lg_sold` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=vesperon_heard_out,torvan_daughter_woken,lg_verdict,lg_verdict_sealed,mark_refused_1,mark_refused_2,mark_refused_3,king_q1,king_q2 --goto=183,43 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 베스페론에게 말을 건다. |
| 대화 선택지 | greet → 1번 「정원에서 당신 말을 끝까지 들었어요. 이번엔 당신 차례예요.」<br>talk → 1번 「그럼 물어보세요. 당신이 묻고 내가 답할게요.」<br>q1 → 1번 「리네가 자라고 싶대요. 다섯 살은 이제 그만하고 싶다고요. 끝이 없는 데서는 아이가 안 자라요.」<br>q1_yes → 1번 「(다음 물음을 기다린다)」<br>q2 → 1번 「(하스트의 인장이 찍힌 판결문을 편다) 왕은 백성의 끝을 세금이라 부를 수 없다. 여기 그렇게 적혀 있어요. 태우라고 할 수도 있었는데 못 했죠. 옳은 줄 아니까.」<br>q2_yes → 1번 「(마지막 물음을 기다린다)」<br>q3 → 1번 「(손을 펴 보인다) 당신이 내민 손, 세 번 다 뿌리쳤어요. 이 손은 한 번도 당신 것이었던 적이 없어요.」<br>q3_ash → 1번 「(재가 떨어진 손등을 문질러 본다. 맨살이다)」<br>weigh → 1번 「(그의 손이 내려오기를 기다린다)」 |
| 예상 결과 | yield 노드에 닿는다: 「베스페론의 두 손이 천천히 내려옵니다. 해도 그 손을 따라 한 뼘 내려앉습니다. 「[sad][slow]…리세아. 첫째. 둘째. 셋째.[/slow」 |
| 확인할 월드 상태 | `act3_vesperon_yielded` 켜짐 |
| 후속 콘텐츠 | 대화 [bruna_bell](../04_Dialogue_Database/bruna_bell.md) — 이어지는 장면 조건<br>대화 [iren_last](../04_Dialogue_Database/iren_last.md) — 이어지는 장면 조건<br>대화 [last_bell](../04_Dialogue_Database/last_bell.md) — 이어지는 장면 조건<br>대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 2 — 선택지 조건<br>꺼짐: 대화 [vesperon_last](../04_Dialogue_Database/vesperon_last.md) — 구역 진입 대화 조건<br>꺼짐: 컷신 `gnomon_king`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건<br>그 밖의 2곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | vesperon_last 조건과 yield 노드의 효과를 본다 |
| 원본 | `data/maps/gnomon.json:1221`<br>`data/dialogues/vesperon_last.json:109` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [vesperon_last](../04_Dialogue_Database/vesperon_last.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## HP-156 베스페론(vesperon_last): 싸우지 않는 길

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | HP-156 |
| 목적 | 베스페론(vesperon_last): 싸우지 않는 길 |
| 시작 조건 | 해시계탑 · 켜져 있어야 할 깃발: 없음 |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --goto=183,43 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 베스페론에게 말을 건다. |
| 대화 선택지 | greet → 4번 「당신을 도울게요. 같이 멈춰요, 영영.」 |
| 예상 결과 | sided 노드에 닿는다: 「왕이 웃습니다. 정원에서 당신을 맞아 주던 그 웃음입니다. 「[smile]고맙구나. 그럼 네 손을 빌려주렴. 마지막 종이 울리거든 둘이서 함께 」 |
| 확인할 월드 상태 | `act3_sided_with_vesperon` 켜짐 |
| 후속 콘텐츠 | 대화 [bruna_bell](../04_Dialogue_Database/bruna_bell.md) — 이어지는 장면 조건<br>대화 [iren_last](../04_Dialogue_Database/iren_last.md) — 이어지는 장면 조건<br>대화 [iren_last/greet](../04_Dialogue_Database/iren_last.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [last_bell](../04_Dialogue_Database/last_bell.md) — 이어지는 장면 조건<br>대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 5 — 선택지 조건<br>꺼짐: 대화 [vesperon_last](../04_Dialogue_Database/vesperon_last.md) — 구역 진입 대화 조건<br>그 밖의 2곳은 깃발 문서에 있다 |
| 실패 시 확인할 사항 | vesperon_last 조건과 sided 노드의 효과를 본다 |
| 원본 | `data/maps/gnomon.json:1221`<br>`data/dialogues/vesperon_last.json:127` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [vesperon_last](../04_Dialogue_Database/vesperon_last.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

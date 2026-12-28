# 퀘스트별 대안 경로

시험 69개.

## QA-001 밀가루 열일곱 자루: 끝나는 길 1가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-001 |
| 목적 | 밀가루 열일곱 자루: 끝나는 길 1가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 맵 초소 지하 감방(맵 방문) |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `out` 「감방에서 나왔다. 누가, 왜 사람을 모으는지는 아직 모른다.」: 맵 잿개울 골짜기(맵 방문) |
| 대화 선택지 | 정확한 말은 [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `map:ashbrook_vale` |
| 후속 콘텐츠 | 이어지는 퀘스트: [반해 낙인](../05_Quest_Database/mq_halfsun.md), [잿개울의 치유사](../05_Quest_Database/mq_healer.md), [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md), [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md), [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:5에서 본다 |
| 원본 | `data/content/quests.json:5` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: 없음 |
| 관련 문서 | [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## QA-002 반해 낙인: 끝나는 길 6가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-002 |
| 목적 | 반해 낙인: 끝나는 길 6가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 맵 잿개울 골짜기(맵 방문) |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `free` 「해가 졌다. 15년 만에. 별이 떴다.」: 대화 `last_bell/free_fell` 「(해가 지게 둔다)」 / 대화 `last_bell/free_yielded` 「(해가 지게 둔다. 늙은 왕이 이름을 읽는다)」<br>완료 `shattered` 「해시계 바늘을 부쉈다. 칼레단이 재가 되었다.」: 대화 `last_bell/shatter` 「(해시계 바늘을 부순다. 해를 붙든 것이 한꺼번에 풀리도록)」<br>완료 `caught` 「해를 잡았다. 낙인이 있는 그 손으로.」: 대화 `last_bell/player` 「(해를 잡는다)」<br>완료 `king` 「왕과 함께 해를 붙잡았다. 해는 다시 움직이지 않는다.」: 대화 `last_bell/vesperon` 「(왕과 함께 당긴다)」<br>완료 `rewritten` 「지는 해를 브루나에게 보냈다. 모두에게 저녁 하나가 주어졌다.」: 대화 `last_bell/rewritten` 「(이세른의 계산대로, 지는 해를 브루나에게 보낸다)」<br>완료 `away` 「우리는 등을 돌렸다. 등 뒤에서 일곱 번째 종이 울렸다.」: 대화 `gnomon_threshold/away` 「(돌아선다. 해는 남의 손에 맡기고, 여기서 영영 떠난다)」 |
| 대화 선택지 | 정확한 말은 [반해 낙인](../05_Quest_Database/mq_halfsun.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `act3_sun_set_free`, `act3_gnomon_shattered`, `act3_player_caught_sun`, `act3_vesperon_caught_sun`, `act3_rite_rewritten`, `act3_walked_away` |
| 후속 콘텐츠 | 이어지는 퀘스트: [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md), [잿개울의 치유사](../05_Quest_Database/mq_healer.md), [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md), [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md), [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md), [정원의 노인](../05_Quest_Database/mq_dream_garden.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:6에서 본다 |
| 원본 | `data/content/quests.json:6` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [반해 낙인](../05_Quest_Database/mq_halfsun.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## QA-003 잿개울의 치유사: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-003 |
| 목적 | 잿개울의 치유사: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 쓰러진 상인 하몬 대화 `dying_merchant/wound` 「정신 차려요. 손 치워 봐요, 상처 좀 볼게요.」 / 쓰러진 상인 하몬 대화 `dying_merchant/mark` 「이거 뭐예요? 우리 손등에 있는 거.」 / 맵 잿개울 골짜기(맵 방문) / 브루나 오스케 대화 `recruit_bruna/mark` 「치유사를 찾고 있었어요. 이 손등의 낙인 때문에.」 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `met` 「사제 브루나를 만났다. 그도 낙인을 고칠 수 없다.」: 브루나 오스케 대화 `recruit_bruna/mark` 「치유사를 찾고 있었어요. 이 손등의 낙인 때문에.」 / 브루나 오스케 대화 `recruit_bruna_camp/mark` 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 / 잿개울 골짜기 살펴보기 장례 기록장 `shrine_register`(살펴보기 성공)<br>완료 `met_record` 「사당의 장례 기록장에서 '저녁 손자국'이라는 말을 찾았다. 고칠 줄 아는 이는 적혀 있지 않다.」: 브루나 오스케 대화 `recruit_bruna/mark` 「치유사를 찾고 있었어요. 이 손등의 낙인 때문에.」 / 브루나 오스케 대화 `recruit_bruna_camp/mark` 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 / 잿개울 골짜기 살펴보기 장례 기록장 `shrine_register`(살펴보기 성공) |
| 대화 선택지 | 정확한 말은 [잿개울의 치유사](../05_Quest_Database/mq_healer.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `knows_dusk_handprint` |
| 후속 콘텐츠 | 이어지는 퀘스트: [반해 낙인](../05_Quest_Database/mq_halfsun.md), [사당의 무덤](../05_Quest_Database/shrine_graves.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:39에서 본다 |
| 원본 | `data/content/quests.json:39` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [잿개울의 치유사](../05_Quest_Database/mq_healer.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## QA-004 정원의 노인: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-004 |
| 목적 | 정원의 노인: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 베스페론 대화 `dream_garden_1/accept` 「(손을 잡는다) 어떻게 쓰는 건지 알려 주세요.」 / 베스페론 대화 `dream_garden_1/refuse` 「(손을 뺀다) 내 것도 아닌 힘은 됐어요.」 |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `spread3` 「반원이 꽉 찬 원이 되었다. 이 손이면 해를 잡을 수 있다.」: 베스페론 대화 `dream_garden_4/accept` 「(손을 잡는다)」<br>완료 `refused3` 「세 번 다 뿌리쳤다. 이제 노인의 손은 여기까지 닿지 못한다.」: 베스페론 대화 `dream_garden_4/refuse` 「(손을 잡지 않는다) 그런 건 쥐고 싶지 않아요.」<br>완료 `end_away` 「마지막 계단에서 돌아섰다. 노인의 정원은 다시 꿈에 나오지 않았다.」: 대화 `gnomon_threshold/away` 「(돌아선다. 해는 남의 손에 맡기고, 여기서 영영 떠난다)」 |
| 대화 선택지 | 정확한 말은 [정원의 노인](../05_Quest_Database/mq_dream_garden.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `mark_spread_3`, `mark_refused_3`, `act3_walked_away` |
| 후속 콘텐츠 | 이어지는 퀘스트: [반해 낙인](../05_Quest_Database/mq_halfsun.md), [해시계탑](../05_Quest_Database/mq_gnomon.md), [입장료](../05_Quest_Database/cq_orso.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:51에서 본다 |
| 원본 | `data/content/quests.json:51` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [정원의 노인](../05_Quest_Database/mq_dream_garden.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## QA-005 재 망토: 끝나는 길 4가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-005 |
| 목적 | 재 망토: 끝나는 길 4가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 사이라 벨 대화 `ashcloak_ambush/why` 「왜 우릴 죽이려는 거예요? 우린 이게 뭔지도 몰라요.」 / 사이라 벨 대화 `ashcloak_ambush/withdraw` 「활 내려. 다섯으로는 우리 못 막아.」 / 맵 언덕길(맵 방문) |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `together` 「칼레단 광장 — 재망토가 점등인을 붙잡고 우리를 올려 보냈다.」: 대화 `calledan_factions/ashcloak` 「(마로크에게) 약속대로 왔어요. 우리가 설 자리는 어디예요?」 / 대화 `calledan_factions/ashcloak_cut` 「(마로크에게) 약속대로 왔어요. 카스가 지키던 데를 지나서요.」 / 대화 `calledan_factions/ashcloak_heir` 「(재망토 부관들에게) 단장이 한 약속은 아직 살아 있어요?」<br>완료 `end_alone` 「칼레단 광장에서 재망토와 손잡지 않고 우리끼리 갔다.」: 대화 `calledan_factions/osrel` 「이세른, 저 마법사들 중에 오스렐이 있어요? 주문부터 멈추게…」 / 대화 `calledan_factions/alone` 「어느 쪽 편도 안 들어요. 다들 비켜요.」<br>완료 `end_house` 「칼레단 광장에서 재망토 대신 저녁의 집 편에 섰다.」: 대화 `calledan_factions/house` 「(세레이에게) 원장님, 저 문 좀 열어 주시겠어요?」 / 대화 `calledan_factions/house_seized` 「(수사들에게) 이 집이 누구 말을 듣는지 잊었어? 문으로 가.」 / 대화 `calledan_factions/house_heir` 「(오렐 수사에게) 원장님 열쇠, 당신이 갖고 있죠. 문을 열…」<br>완료 `end_marok_dead` 「마로크 엘스가 쓰러졌다. 재망토는 단장 없이 남았다.」: 호박 평원의 재망토 단장 마로크(`marok`)(`marok` 죽음) / 왕도 칼레단의 재망토 단장 마로크(`marok_square`)(`marok_square` 죽음) |
| 대화 선택지 | 정확한 말은 [재 망토](../05_Quest_Database/mq_ashcloak.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `act3_with_ashcloak`, `act3_alone`, `act3_with_house`, `dead_marok` |
| 후속 콘텐츠 | 이어지는 퀘스트: [반해 낙인](../05_Quest_Database/mq_halfsun.md), [일곱 닻](../05_Quest_Database/mq_seven_anchors.md), [해시계탑](../05_Quest_Database/mq_gnomon.md), [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:74에서 본다 |
| 원본 | `data/content/quests.json:74` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [재 망토](../05_Quest_Database/mq_ashcloak.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## QA-006 저녁의 집: 끝나는 길 5가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-006 |
| 목적 | 저녁의 집: 끝나는 길 5가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 브루나 오스케 대화 `recruit_bruna/who` 「그럼 누가 고칠 수 있어요?」 / 브루나 오스케 대화 `recruit_bruna_camp/mark` 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 / 오렐 수사 대화 `house_outpost/cure` 「이 낙인을 고칠 수 있다던데요.」 / 원장 세레이 대화 `abbess_serei/called` 「왕께서 부르신다고요?」 |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=7 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `freed` 「저녁 등불이 꺼지고 쉼터의 사람들이 깨어났다.」: 원장 세레이 대화 `abbess_serei/freed_peace` 「이 사람들을 놓아주세요.」 / 원장 세레이 대화 `abbess_serei/freed_fight` 「(저녁 등불을 깬다)」 전투 뒤 / 원장 세레이 대화 `abbess_serei/lamp_broken` 전투 뒤<br>완료 `protected` 「쉼터를 그대로 두었다. 마지막 저녁에 해시계탑 문이 열린다.」: 원장 세레이 대화 `abbess_serei/protected` 「그대로 두세요. 대신 왕께 가는 길을 열어 주세요.」<br>완료 `seized` 「저녁의 집이 우리 말을 듣는다.」: 원장 세레이 대화 `abbess_serei/seized` 「이제 이 집은 우리 거야. 수사들부터 물려.」 / 원장 세레이 대화 `abbess_serei/seize_fight` 「이제 이 집은 우리 거야. 수사들부터 물려.」 전투 뒤<br>완료 `door` 「저녁의 집 사제들이 해시계탑 문을 열었다.」: 대화 `calledan_factions/house` 「(세레이에게) 원장님, 저 문 좀 열어 주시겠어요?」 / 대화 `calledan_factions/house_seized` 「(수사들에게) 이 집이 누구 말을 듣는지 잊었어? 문으로 가.」 / 대화 `calledan_factions/house_heir` 「(오렐 수사에게) 원장님 열쇠, 당신이 갖고 있죠. 문을 열…」<br>완료 `end_serei_dead` 「세레이 원장이 죽었다. 저녁의 집은 대답을 잃었다.」: 왕도 칼레단의 원장 세레이(`serei_square`)(`serei_square` 죽음) / 왕도 칼레단의 원장 세레이(`block_serei`)(`block_serei` 죽음) / 저녁의 집 본원의 원장 세레이(`serei`)(`serei` 죽음) / 그 밖의 2가지 |
| 대화 선택지 | 정확한 말은 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `house_kept_freed`, `house_protected`, `house_seized`, `act3_with_house`, `dead_serei` |
| 후속 콘텐츠 | 이어지는 퀘스트: [반해 낙인](../05_Quest_Database/mq_halfsun.md), [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md), [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md), [재 망토](../05_Quest_Database/mq_ashcloak.md), [해시계탑](../05_Quest_Database/mq_gnomon.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:94에서 본다 |
| 원본 | `data/content/quests.json:94` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [저녁의 집](../05_Quest_Database/mq_house_of_evening.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## QA-007 바르탄의 헌납: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-007 |
| 목적 | 바르탄의 헌납: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 맵 바르탄 영지(맵 방문) / 오렐 수사 대화 `house_outpost/convoy` 「경계 안으로 사람을 데려간다면서요.」 |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `saved` 「헌납을 막았다. 피난민들은 남았고, 경계는 언젠가 온다.」: 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」 / 오드릭 바르탄 대화 `tithe_night/fight` 「그 줄 풀어. 두 번 말 안 해.」 전투 뒤 / 그 밖의 1가지<br>완료 `given` 「우리는 헌납을 도왔다. 일흔 명이 이렌 경을 따라 경계로 걸어갔다.」: 오드릭 바르탄 대화 `tithe_night/given` 「좋아요. 이백에 하죠.」<br>완료 `blackmail` 「장부로 영주를 쥐었다. 올해 헌납은 없다. 일 년 동안은.」: 오드릭 바르탄 대화 `tithe_night/blackmail` 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」 |
| 대화 선택지 | 정확한 말은 [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `act1_refugees_saved`, `act1_refugees_given`, `act1_odric_blackmailed` |
| 후속 콘텐츠 | 이어지는 퀘스트: [저녁의 집](../05_Quest_Database/mq_house_of_evening.md), [경계를 넘어](../05_Quest_Database/mq_crossing.md), [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:114에서 본다 |
| 원본 | `data/content/quests.json:114` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## QA-008 경계를 넘어: 끝나는 길 1가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-008 |
| 목적 | 경계를 넘어: 끝나는 길 1가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 맵 바르탄 영지(맵 방문) / 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」 / 맵 바르탄 영지(맵 방문) |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `crossed` 「황혼 경계를 넘었다.」: 대화 `border_threshold/cross` 「넘는다. 남은 일은 여기 두고 간다.」 |
| 대화 선택지 | 정확한 말은 [경계를 넘어](../05_Quest_Database/mq_crossing.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `act2_started` |
| 후속 콘텐츠 | 이어지는 퀘스트: [반해 낙인](../05_Quest_Database/mq_halfsun.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:128에서 본다 |
| 원본 | `data/content/quests.json:128` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [경계를 넘어](../05_Quest_Database/mq_crossing.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## QA-009 남쪽 길의 고블린: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-009 |
| 목적 | 남쪽 길의 고블린: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 회색귀 두목 그루샥 대화 `goblin_toll/deal` 「상자를 열면 반은 너희 거야. 대신 길을 비켜.」 / 회색귀 두목 그루샥 대화 `goblin_toll/fed` 「내 식량 나눠 줄게. 지금, 여기서.」 / 죽은 마부 대화 `dead_caravan/a2` 「어디 숨겨 둔 게 있어요?」 / 쓰러진 상인 하몬 대화 `dying_merchant/wound` 「정신 차려요. 손 치워 봐요, 상처 좀 볼게요.」 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `peace` 「그루샥이 창을 내리게 했다. 휘파람을 불자 덤불에 숨어 있던 녀석까지 나왔다.」: 회색귀 두목 그루샥 대화 `goblin_toll/deal` 「상자를 열면 반은 너희 거야. 대신 길을 비켜.」 / 회색귀 두목 그루샥 대화 `goblin_toll/fed` 「내 식량 나눠 줄게. 지금, 여기서.」 / `dead_grushak`이(가) 꺼져 있을 때<br>완료 `clear` 「남쪽 길이 조용해졌다.」: 잿개울 골짜기 구역 south_road(구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) / `goblins_fed_watch`이(가) 꺼져 있을 때 |
| 대화 선택지 | 정확한 말은 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `goblins_fed_watch`, `zone_cleared:south_road` |
| 후속 콘텐츠 | 이어지는 퀘스트: [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:139에서 본다 |
| 원본 | `data/content/quests.json:139` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, king, leave, min, seat, side, solo, talk, x_rite, x_walk |
| 관련 문서 | [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## QA-010 떼어 간 석 줄: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-010 |
| 목적 | 떼어 간 석 줄: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 이세른 몰라스 대화 `recruit_isern/greet` / 이세른 몰라스 대화 `recruit_isern_wagon/stranger` / 잿개울 골짜기 살펴보기 국경 표석 `border_stone`(살펴보기 성공) |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `done` 「석 줄이 제자리를 찾았다. 순찰 수칙이 아니라 교대 순번이었다.」: 이세른 몰라스 대화 `recruit_isern/whole` 「세 줄이 다 모였어요. 이제 뭐라고 읽혀요?」 / 이세른 몰라스 대화 `recruit_isern/whole_cold` 「세 줄이 다 모였어요. 이제 뭐라고 읽혀요?」<br>완료 `wagon` 「돌은 그대로 두고, 이세른과는 불탄 마차에서 길을 함께하게 되었다.」: 이세른 몰라스 대화 `recruit_isern/whole` 「세 줄이 다 모였어요. 이제 뭐라고 읽혀요?」 / 이세른 몰라스 대화 `recruit_isern_wagon/join` 「같은 방향이네요. 우연히.」 / 이세른 몰라스 대화 `recruit_isern_wagon/join_cold` 「표석에서 지어낸 말, 미안했어요. 같이 가요.」 / `isern_lines_done`이(가) 꺼져 있을 때 |
| 대화 선택지 | 정확한 말은 [떼어 간 석 줄](../05_Quest_Database/watch_inscription.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `isern_lines_done`, `isern_recruited` |
| 후속 콘텐츠 | 이어지는 퀘스트: [부치지 못한 편지](../05_Quest_Database/cq_isern.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:154에서 본다 |
| 원본 | `data/content/quests.json:154` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [떼어 간 석 줄](../05_Quest_Database/watch_inscription.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## QA-011 열셋: 끝나는 길 1가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-011 |
| 목적 | 열셋: 끝나는 길 1가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 토르방 하르크 대화 `recruit_torvan/greet` / 토르방 하르크 대화 `recruit_torvan_march/stranger` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `joined` 「토르방이 왼쪽에 섰다.」: 토르방 하르크 대화 `recruit_torvan_march/join` 「밀가루가 아니라는 거, 우리 둘은 알죠. 같이 알아봐요.」 / 토르방 하르크 대화 `recruit_torvan_march/join_cold` 「그거면 돼요.」 / 토르방 하르크 대화 `torvan_graves/join` 「그럴게요. 몇 번을 물어도요.」 / 그 밖의 2가지 |
| 대화 선택지 | 정확한 말은 [열셋](../05_Quest_Database/torvan_thirteen.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `torvan_recruited` |
| 후속 콘텐츠 | 이어지는 퀘스트: [일곱째 관문](../05_Quest_Database/cq_torvan.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:171에서 본다 |
| 원본 | `data/content/quests.json:171` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [열셋](../05_Quest_Database/torvan_thirteen.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## QA-012 다리 통행소의 산적: 끝나는 길 1가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-012 |
| 목적 | 다리 통행소의 산적: 끝나는 길 1가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 맵 잿개울 골짜기(맵 방문) / 통행소 산적 대화 `bandit_toll/let_pass` 「물이 이렇게 얕은데 다리값을 내라고? 하류로 돌아가면 한 푼…」 / 통행소 산적 대화 `bandit_toll/scared_pass` 「탑의 두목이 우리를 불렀어. 늦으면 네 탓이라고 전할게.」 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `tower` 「감시탑 고원의 산적 두목을 처리했다.」: 잿개울 골짜기 구역 무너진 감시탑(구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) |
| 대화 선택지 | 정확한 말은 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `zone_cleared:tower` |
| 후속 콘텐츠 | 이어지는 퀘스트: [마지막 인사](../05_Quest_Database/cq_tis.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:185에서 본다 |
| 원본 | `data/content/quests.json:185` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: 없음 |
| 관련 문서 | [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## QA-013 움푹 땅의 회색귀: 끝나는 길 4가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-013 |
| 목적 | 움푹 땅의 회색귀: 끝나는 길 4가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 맵 잿개울 골짜기(맵 방문) / 회색귀 두목 그루샥 대화 `goblin_toll/deal` 「상자를 열면 반은 너희 거야. 대신 길을 비켜.」 / 회색귀 두목 그루샥 대화 `goblin_toll/fed` 「내 식량 나눠 줄게. 지금, 여기서.」 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `resettled` 「니브 할매의 무리가 남쪽 불탄 농가로 옮겨 갔다.」: 이야기꾼 니브 대화 `greyear_hollow/resettle` 「남쪽에 불탄 농가가 비어 있어요. 거기라면 살 수 있을 거예…」<br>완료 `sold` 「무리를 바르탄 광산에 넘겼다. 브렉이 머릿수를 세고 값을 치렀다.」: 이야기꾼 니브 대화 `greyear_hollow/sold` 「사슬은 없어요. 일하면 밥이 나오고요.」<br>완료 `scattered` 「무리를 골짜기 밖으로 쫓아냈다.」: 이야기꾼 니브 대화 `greyear_hollow/scatter` 「이 골짜기에서 나가. 지금 당장.」<br>완료 `cleared` 「움푹 땅이 조용해졌다.」: 잿개울 골짜기 구역 고블린 움푹 땅(구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) |
| 대화 선택지 | 정확한 말은 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `goblins_resettled`, `goblins_sold`, `goblins_scattered`, `zone_cleared:hollow` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:204에서 본다 |
| 원본 | `data/content/quests.json:204` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, king, leave, seat, solo, talk, x_rite, x_walk |
| 관련 문서 | [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## QA-014 잿개울 골짜기의 짐승들: 끝나는 길 1가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-014 |
| 목적 | 잿개울 골짜기의 짐승들: 끝나는 길 1가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 맵 잿개울 골짜기(맵 방문) |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `grove` 「숲길이 다시 열렸다.」: 잿개울 골짜기 구역 거미 숲(구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) |
| 대화 선택지 | 정확한 말은 [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `zone_cleared:grove` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:220에서 본다 |
| 원본 | `data/content/quests.json:220` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: 없음 |
| 관련 문서 | [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## QA-015 사당의 무덤: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-015 |
| 목적 | 사당의 무덤: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 브루나 오스케 대화 `recruit_bruna/mark` 「치유사를 찾고 있었어요. 이 손등의 낙인 때문에.」 / 브루나 오스케 대화 `recruit_bruna_camp/mark` 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 / 브루나 오스케 대화 `recruit_bruna/fight_prep` 「같이 막을게요.」 / 브루나 오스케 대화 `recruit_bruna/song_fail` 「(노래를 따라 부른다)」 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `song` 「브루나와 함께 장례 노래를 불렀다. 무덤이 조용히 가라앉았다.」: 브루나 오스케 대화 `recruit_bruna/song_success` 「(노래를 따라 부른다)」<br>완료 `laid` 「일어선 이들을 다시 눕혔다.」: 잿개울 골짜기 구역 길가 사당(구역의 적을 모두 처리) / 브루나 오스케 대화 `recruit_bruna/fight_prep` 「같이 막을게요.」 / 브루나 오스케 대화 `recruit_bruna/song_fail` 「(노래를 따라 부른다)」 / 브루나 오스케 대화 `recruit_bruna/join` 「이제 갈 수 있겠어요?」 / 브루나 오스케 대화 `recruit_bruna_camp/cold` 「맞아요. 내가 했어요. 변명은 안 할게요.」 / 브루나 오스케 대화 `recruit_bruna_camp/join` 「이제 같이 가요.」 / `bruna_song_sung`이(가) 꺼져 있을 때<br>완료 `moved` 「브루나는 사당을 떠나 피난민 캠프에서 죽은 이들을 돌보고 있었다. 그 일을 거들었다.」: 브루나 오스케 대화 `recruit_bruna_camp/sung` 「(끊기는 자리를 이어 부른다)」 |
| 대화 선택지 | 정확한 말은 [사당의 무덤](../05_Quest_Database/shrine_graves.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `bruna_song_sung`, `bruna_graves_laid`, `bruna_fight_together`, `bruna_recruited`, `bruna_camp_funeral` |
| 후속 콘텐츠 | 이어지는 퀘스트: [여섯 사람의 이름](../05_Quest_Database/bruna_six.md), [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:234에서 본다 |
| 원본 | `data/content/quests.json:234` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [사당의 무덤](../05_Quest_Database/shrine_graves.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## QA-016 여섯 사람의 이름: 끝나는 길 1가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-016 |
| 목적 | 여섯 사람의 이름: 끝나는 길 1가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 브루나 오스케 대화 `recruit_bruna/ask` 「여섯 맞아요. 이제 삽 내려놔도 돼요. 같이 가요.」 |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `joined` 「브루나가 삽을 메고 따라나섰다.」: 브루나 오스케 대화 `recruit_bruna/join` 「이제 갈 수 있겠어요?」 / 브루나 오스케 대화 `recruit_bruna_camp/cold` 「맞아요. 내가 했어요. 변명은 안 할게요.」 / 브루나 오스케 대화 `recruit_bruna_camp/join` 「이제 같이 가요.」 |
| 대화 선택지 | 정확한 말은 [여섯 사람의 이름](../05_Quest_Database/bruna_six.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `bruna_recruited` |
| 후속 콘텐츠 | 이어지는 퀘스트: [사당의 무덤](../05_Quest_Database/shrine_graves.md), [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:247에서 본다 |
| 원본 | `data/content/quests.json:247` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [여섯 사람의 이름](../05_Quest_Database/bruna_six.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## QA-017 점 찍힌 이름: 끝나는 길 1가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-017 |
| 목적 | 점 찍힌 이름: 끝나는 길 1가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 레오닉 바르탄 대화 `recruit_leonic/ask` 「같이 다닐래요? 손등 얘기할 사람도 필요하잖아요.」 |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `joined` 「레오닉이 영지를 나섰다.」: 레오닉 바르탄 대화 `recruit_leonic/join` 「직접 확인해 봐요. 아무한테도 말 안 할 테니까.」 / 레오닉 바르탄 대화 `recruit_leonic/join_ask` 「아버지한테 직접 물어봐요. 우리가 옆에 있을게요.」 / 레오닉 바르탄 대화 `recruit_leonic/join_after` 「그럼 우리랑 가요.」 / 그 밖의 1가지 |
| 대화 선택지 | 정확한 말은 [점 찍힌 이름](../05_Quest_Database/leonic_roll.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `leonic_recruited` |
| 후속 콘텐츠 | 이어지는 퀘스트: [등불 값](../05_Quest_Database/cq_leonic.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:261에서 본다 |
| 원본 | `data/content/quests.json:261` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [점 찍힌 이름](../05_Quest_Database/leonic_roll.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## QA-018 일곱 닻: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-018 |
| 목적 | 일곱 닻: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 재망토 단장 마로크 대화 `marok_camp/anchors` 「닻이 뭐예요?」 / 재망토 단장 마로크 대화 `marok_camp/son` 「일곱째 관문에도 닻이 있어요?」 / 이세른 몰라스 대화 `isern_letter/chose` 「당신이 당신한테 쓴 편지예요. 당신이 정해요.」 / 이세른 몰라스 대화 `isern_letter/restored` 「봉인을 깨요. 알아야 고칠 수 있어요.」 |
| 빠른 시작 | `godot --path . -- --map=seventh_gate --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `end_cut` 「카스를 끊었다. 닻 하나가 끝났고, 해넘이가 그만큼 다가왔다.」: 카스 엘스 대화 `seventh_anchor/cut` 「끊을게요. 전할 말 있어요?」 / 일곱째 관문의 카스 엘스(`kas`)(`kas` 죽음(death_flags))<br>완료 `end_left` 「남은 닻들을 그대로 두고 칼레단으로 들어섰다.」: 대화 `calledan_threshold/cross` 「넘는다. 저녁 들판에는 다시 못 온다.」 |
| 대화 선택지 | 정확한 말은 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `seventh_anchor_cut`, `act3_started` |
| 후속 콘텐츠 | 이어지는 퀘스트: [반해 낙인](../05_Quest_Database/mq_halfsun.md), [재 망토](../05_Quest_Database/mq_ashcloak.md), [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md), [부치지 못한 편지](../05_Quest_Database/cq_isern.md), [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md), [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:275에서 본다 |
| 원본 | `data/content/quests.json:275` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [일곱 닻](../05_Quest_Database/mq_seven_anchors.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |

## QA-019 일곱 번의 종: 끝나는 길 1가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-019 |
| 목적 | 일곱 번의 종: 끝나는 길 1가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 점등인 카일렌 모르 대화 `lamplighter_bells/greet` / 대화 `calledan_threshold/cross` 「넘는다. 저녁 들판에는 다시 못 온다.」 |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `end_gate` 「칼레단 성문을 넘었다. 종은 이제 해시계탑에서 운다.」: 대화 `calledan_threshold/cross` 「넘는다. 저녁 들판에는 다시 못 온다.」 |
| 대화 선택지 | 정확한 말은 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `act3_started` |
| 후속 콘텐츠 | 이어지는 퀘스트: [반해 낙인](../05_Quest_Database/mq_halfsun.md), [일곱 닻](../05_Quest_Database/mq_seven_anchors.md), [새벽 조각](../05_Quest_Database/sq_dawn_shard.md), [해시계탑](../05_Quest_Database/mq_gnomon.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:293에서 본다 |
| 원본 | `data/content/quests.json:293` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## QA-020 새벽 조각: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-020 |
| 목적 | 새벽 조각: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 재망토 단장 마로크 대화 `marok_camp/truce` 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 / 호박 평원 살펴보기 유리 흙 `fallen_sunshard`(살펴보기 성공) / 재망토 단장 마로크 대화 `marok_camp/truce` 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 / 호박 평원 살펴보기 유리 흙 `fallen_sunshard`(살펴보기 성공) |
| 빠른 시작 | `godot --path . -- --map=seventh_gate --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `used` 「새벽 조각으로 리네를 깨웠다.」: 토르방 하르크 대화 `torvan_rine/woken` 「(뒤따라 뛴다)」 / 토르방 하르크 대화 `torvan_rine_alone/woken` 「(숨을 죽인다)」<br>완료 `end_unused` 「새벽 조각은 끝내 쓰지 않았다.」: 대화 `calledan_threshold/cross` 「넘는다. 저녁 들판에는 다시 못 온다.」 |
| 대화 선택지 | 정확한 말은 [새벽 조각](../05_Quest_Database/sq_dawn_shard.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `torvan_daughter_woken`, `act3_started` |
| 후속 콘텐츠 | 이어지는 퀘스트: [일곱째 관문](../05_Quest_Database/cq_torvan.md), [반해 낙인](../05_Quest_Database/mq_halfsun.md), [일곱 닻](../05_Quest_Database/mq_seven_anchors.md), [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md), [해시계탑](../05_Quest_Database/mq_gnomon.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:307에서 본다 |
| 원본 | `data/content/quests.json:307` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [새벽 조각](../05_Quest_Database/sq_dawn_shard.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |

## QA-021 미뤄진 헌납: 끝나는 길 4가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-021 |
| 목적 | 미뤄진 헌납: 끝나는 길 4가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 오드릭 바르탄 대화 `tithe_night/blackmail` 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」 |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `odric` 「빚을 영주의 장부로 돌렸다. 영주는 다음 헌납을 서둘러야 한다.」: 수금 수사 페넬 대화 `debt_collector/odric` 「빚은 영주가 졌잖아요. 서명한 사람한테 가서 받아요.」<br>완료 `forged` 「위조 영수증이 통했다. 저녁의 집은 받은 셈 치고 돌아갔다.」: 수금 수사 페넬 대화 `debt_collector/forged` 「여기 영수증이에요. 영주가 벌써 치렀어요.」<br>완료 `orso` 「빚 대신 오르소를 내주었다.」: 수금 수사 페넬 대화 `debt_collector/give_orso` 「[오르소] 이 사람으로 하죠. 오르소요. 반쪽 해도 있어요.」<br>완료 `fought` 「수금 수사 일행을 쓰러뜨렸다.」: 호박 평원 구역 debt_ambush(구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) |
| 대화 선택지 | 정확한 말은 [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `debt_shifted_to_odric`, `debt_forged`, `orso_given_to_house`, `zone_cleared:debt_ambush` |
| 후속 콘텐츠 | 이어지는 퀘스트: [입장료](../05_Quest_Database/cq_orso.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:320에서 본다 |
| 원본 | `data/content/quests.json:320` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: black |
| 관련 문서 | [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## QA-022 해시계탑: 끝나는 길 6가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-022 |
| 목적 | 해시계탑: 끝나는 길 6가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 대화 `calledan_threshold/cross` 「넘는다. 저녁 들판에는 다시 못 온다.」 |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `end_free` 「마지막 종. 해가 졌다.」: 대화 `last_bell/free_fell` 「(해가 지게 둔다)」 / 대화 `last_bell/free_yielded` 「(해가 지게 둔다. 늙은 왕이 이름을 읽는다)」<br>완료 `end_shatter` 「마지막 종. 바늘이 부러졌다.」: 대화 `last_bell/shatter` 「(해시계 바늘을 부순다. 해를 붙든 것이 한꺼번에 풀리도록)」<br>완료 `end_player` 「마지막 종. 낙인이 있는 손이 해를 쥐었다.」: 대화 `last_bell/player` 「(해를 잡는다)」<br>완료 `end_king` 「마지막 종. 해가 멈췄다. 영원히.」: 대화 `last_bell/vesperon` 「(왕과 함께 당긴다)」<br>완료 `end_rewrite` 「마지막 종. 저녁 하나.」: 대화 `last_bell/rewritten` 「(이세른의 계산대로, 지는 해를 브루나에게 보낸다)」<br>완료 `end_away` 「마지막 종은 등 뒤에서 울렸다.」: 대화 `gnomon_threshold/away` 「(돌아선다. 해는 남의 손에 맡기고, 여기서 영영 떠난다)」 |
| 대화 선택지 | 정확한 말은 [해시계탑](../05_Quest_Database/mq_gnomon.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `act3_sun_set_free`, `act3_gnomon_shattered`, `act3_player_caught_sun`, `act3_vesperon_caught_sun`, `act3_rite_rewritten`, `act3_walked_away` |
| 후속 콘텐츠 | 이어지는 퀘스트: [재 망토](../05_Quest_Database/mq_ashcloak.md), [저녁의 집](../05_Quest_Database/mq_house_of_evening.md), [반해 낙인](../05_Quest_Database/mq_halfsun.md), [정원의 노인](../05_Quest_Database/mq_dream_garden.md), [입장료](../05_Quest_Database/cq_orso.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:333에서 본다 |
| 원본 | `data/content/quests.json:333` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [해시계탑](../05_Quest_Database/mq_gnomon.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## QA-023 서쪽 망루의 닻: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-023 |
| 목적 | 서쪽 망루의 닻: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 맵 왕도 칼레단(맵 방문) / 카스 엘스 대화 `seventh_anchor/kept` 「아직은 못 끊어요. 더 버텨 줘요.」 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `cut` 「테반을 끊었다. '왕한테 전하게. 울어도 된다고.'」: 테반 루크 대화 `first_anchor/cut` 「비슷해요. 당신을 끊으러 왔어요.」<br>완료 `end_kept` 「테반을 그대로 두었다. 그는 다시 별 없는 하늘을 본다.」: 테반 루크 대화 `first_anchor/keep` 「줄자는 다음에요. 조금만 더 붙들고 계세요.」<br>완료 `end_teven_dead` 「테반 루크가 죽었다. 첫째 닻이 무너졌다.」: 왕도 칼레단의 테반 루크(`teven`)(`teven` 죽음) |
| 대화 선택지 | 정확한 말은 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `first_anchor_cut`, `first_anchor_kept`, `dead_teven` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:360에서 본다 |
| 원본 | `data/content/quests.json:360` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: x_rite |
| 관련 문서 | [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## QA-024 일곱째 관문: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-024 |
| 목적 | 일곱째 관문: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 토르방 하르크 대화 `recruit_torvan_march/join` 「밀가루가 아니라는 거, 우리 둘은 알죠. 같이 알아봐요.」 / 토르방 하르크 대화 `recruit_torvan_march/join_cold` 「그거면 돼요.」 |
| 빠른 시작 | `godot --path . -- --map=tithe_cells --level=1 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `held` 「토르방은 열린 관문 앞에 섰다. 이번엔 문을 닫지 않았다.」: 토르방 하르크 대화 `torvan_gate/held` 「문은 맡길게요. 가요, 토르방.」 / 토르방 하르크 대화 `torvan_gate/held_sorry` 「문 앞에는 다른 사람도 설 수 있어요. 아이 곁에는 당신뿐이…」<br>완료 `stayed` 「토르방은 문이 아니라 아이 곁에 있기로 했다.」: 토르방 하르크 대화 `torvan_gate/stayed` 「문 앞에는 다른 사람도 설 수 있어요. 아이 곁에는 당신뿐이…」 / 토르방 하르크 대화 `torvan_gate/stayed_party` 「리네 곁에 있으려면 해를 잡는 손부터 막아야죠. 같이 올라가…」<br>완료 `end_torvan_left` 「토르방은 피난민을 넘긴 밤에 떠났다.」: 토르방 하르크 대화 `camp_torvan_act1/gone` 「경계 안에 당신 딸이 있어요. 혼자 가서 어떻게 찾을 건데요?」 / 토르방 하르크 대화 `camp_torvan_act2/leave_seized` 「짐을 쌌네요. 저녁의 집 때문이에요?」 |
| 대화 선택지 | 정확한 말은 [일곱째 관문](../05_Quest_Database/cq_torvan.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `torvan_held_gate`, `torvan_stayed_with_rine`, `torvan_left` |
| 후속 콘텐츠 | 이어지는 퀘스트: [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:373에서 본다 |
| 원본 | `data/content/quests.json:373` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [일곱째 관문](../05_Quest_Database/cq_torvan.md), [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |

## QA-025 마지막 인사: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-025 |
| 목적 | 마지막 인사: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 티스 마르로우 대화 `recruit_tis_camp/join` 「그 솥, 다 저으면 같이 가자.」 / 티스 마르로우 대화 `tis_road/join` 「그냥 '같이 가자' 하면 돼.」 |
| 빠른 시작 | `godot --path . -- --map=tithe_cells --level=1 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `curtain` 「티스가 커튼을 걷고 자기 목소리로 아버지와 작별했다.」: 티스 마르로우 대화 `tis_last_night/curtain` 「엄마 말고 네가 대답해, 티스. 네 목소리로.」 / 티스 마르로우 대화 `tis_last_night/mother` 「(밖에서 서성이는 로웨나를 들여보낸다)」<br>완료 `last_lie` 「티스는 마지막 밤에도 엄마 목소리로 아버지를 재웠다.」: 티스 마르로우 대화 `tis_last_night/lie` 「(말없이 곁에 선다)」<br>완료 `end_tis_left` 「티스는 우리 곁을 떠났다.」: 티스 마르로우 대화 `camp_tis_act2/expose` 「다들 모아 놓고 말할 거야. 네가 그동안 뭘 팔고 다녔는지.」 |
| 대화 선택지 | 정확한 말은 [마지막 인사](../05_Quest_Database/cq_tis.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `tis_curtain_opened`, `tis_last_lie`, `tis_left` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:397에서 본다 |
| 원본 | `data/content/quests.json:397` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [마지막 인사](../05_Quest_Database/cq_tis.md), [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |

## QA-026 부치지 못한 편지: 끝나는 길 5가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-026 |
| 목적 | 부치지 못한 편지: 끝나는 길 5가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 이세른 몰라스 대화 `recruit_isern/whole` 「세 줄이 다 모였어요. 이제 뭐라고 읽혀요?」 / 이세른 몰라스 대화 `recruit_isern_wagon/join` 「같은 방향이네요. 우연히.」 |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `reversed` 「이세른이 계산을 뒤집었다.」: 마렌 대화 `isern_maren/reversed` 「계산을 뒤집어요, 이세른.」<br>완료 `heir` 「이세른이 왕의 후계자 자리를 받아들였다.」: 마렌 대화 `isern_maren/heir` 「왕의 제안을 받아들여요.」<br>완료 `fled` 「이세른은 마렌을 데리고 다시 도망쳤다.」: 마렌 대화 `isern_maren/fled` 「계산은 두고, 마렌을 데리고 가요.」<br>완료 `end_isern_made_anchor` 「이세른은 자기가 계산한 일곱째 자리에 섰다.」: 베스페론 대화 `spare_anchor/isern` 「[이세른] 이세른. 저 자리를 맡아 줘요.」<br>완료 `end_isern_left` 「이세른은 우리 곁을 떠났다.」: 이세른 몰라스 대화 `camp_isern_act2/accuse` 「당신도 공범이에요. 아침이 되면 모두에게 말하겠어요.」 |
| 대화 선택지 | 정확한 말은 [부치지 못한 편지](../05_Quest_Database/cq_isern.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `isern_reversed_calc`, `isern_took_heir`, `isern_fled_with_maren`, `isern_made_anchor`, `isern_left` |
| 후속 콘텐츠 | 이어지는 퀘스트: [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:420에서 본다 |
| 원본 | `data/content/quests.json:420` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: fight, king, leave, seat, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [부치지 못한 편지](../05_Quest_Database/cq_isern.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## QA-027 하루를 닫는 노래: 끝나는 길 5가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-027 |
| 목적 | 하루를 닫는 노래: 끝나는 길 5가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 브루나 오스케 대화 `recruit_bruna/join` 「이제 갈 수 있겠어요?」 / 브루나 오스케 대화 `recruit_bruna_camp/cold` 「맞아요. 내가 했어요. 변명은 안 할게요.」 |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `rang` 「마지막 해넘이에 브루나가 종을 쳤다. 15년 만에.」: 브루나 오스케 대화 `bruna_bell/rang` 「쳐요, 브루나.」<br>완료 `silent` 「브루나는 종을 치지 않았다.」: 브루나 오스케 대화 `bruna_bell/silent` 「치지 말아요.」<br>완료 `end_bruna_put_down_bell` 「대사제 브루나가 종을 내려놓았다.」: 브루나 오스케 대화 `bruna_high_priest/brewery` 「양조장 이름이 뭐였죠?」<br>완료 `end_bruna_left` 「브루나는 피난민을 넘긴 밤에 떠났다.」: 브루나 오스케 대화 `camp_bruna_act1/leaving` 「브루나, 짐은 왜 싸요?」<br>완료 `end_hp_fought` 「4층 예배당에서 대사제 브루나와 싸웠다.」: 해시계탑의 브루나 오스케(`high_priest_bruna`)(`high_priest_bruna` 죽음) |
| 대화 선택지 | 정확한 말은 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `bruna_rang_bell`, `bruna_silenced_bell`, `bruna_put_down_bell`, `bruna_left`, `dead_bruna_foe` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:445에서 본다 |
| 원본 | `data/content/quests.json:445` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, x_rite, x_walk |
| 관련 문서 | [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## QA-028 등불 값: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-028 |
| 목적 | 등불 값: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 레오닉 바르탄 대화 `recruit_leonic/join` 「직접 확인해 봐요. 아무한테도 말 안 할 테니까.」 / 레오닉 바르탄 대화 `recruit_leonic/join_ask` 「아버지한테 직접 물어봐요. 우리가 옆에 있을게요.」 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `lord` 「레오닉이 영지를 맡아 피난민에게 땅을 열었다.」: 점등인 카일렌 모르 대화 `gnomon_gate/opened` 「(오드릭에게) 영지는 레오닉한테 맡기세요. 이천 명을 살릴 …」<br>완료 `son` 「레오닉이 헌납을 이어 간다. 아버지보다 능숙하게.」: 점등인 카일렌 모르 대화 `gnomon_gate/kept` 「레오닉, 아버지가 하던 대로 해요. 이번엔 당신이 고르고요.」<br>완료 `lamp_out` 「등불이 꺼졌다.」: 점등인 카일렌 모르 대화 `gnomon_gate/lamp_out` 「레오닉, 저 등이 당신을 묶은 불이죠. 꺼요. 당신 손으로.」 |
| 대화 선택지 | 정확한 말은 [등불 값](../05_Quest_Database/cq_leonic.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `leonic_opened_land`, `leonic_kept_tithe`, `leonic_lamp_out` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:467에서 본다 |
| 원본 | `data/content/quests.json:467` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt |
| 관련 문서 | [등불 값](../05_Quest_Database/cq_leonic.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## QA-029 멈춘 숨: 끝나는 길 4가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-029 |
| 목적 | 멈춘 숨: 끝나는 길 4가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 이렌 콜 대화 `recruit_iren_camp/join` 「그래요. 같이 가요.」 / 이렌 콜 대화 `iren_shelter_guard/stood_aside` 「당신이 데려온 사람들, 지금 닳고 있어요. 같이 보러 가요.」 / 이렌 콜 대화 `iren_tithe/withdrew` 「이 줄에서 몇 분이나 가고 싶어 했어요? 당신은 물어봤죠?」 / 이렌 콜 대화 `iren_tithe/why` 「다정한 사람이 왜 이런 줄 앞에 서 있어요?」 |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `end` 「이렌이 자기 끝을 골랐다.」: 이렌 콜 대화 `iren_last/end` 「별을 보고 싶다고 했잖아요. 밤이 와야 떠요.」<br>완료 `king` 「이렌은 왕의 기사로 남았다.」: 이렌 콜 대화 `iren_last/king` 「우리도 왕의 편이에요. 왕의 곁에 서요.」<br>완료 `begged` 「이렌이 우리에게 살려 달라고 했다.」: 이렌 콜 대화 `iren_last/begged` 「해는 내가 잡아요. 말해 봐요. 살고 싶어요?」<br>완료 `end_iren_made_anchor` 「이렌은 닻의 방에 남았다.」: 베스페론 대화 `spare_anchor/iren` 「[이렌] 이렌. 저 빛 속에 서 줘요.」 |
| 대화 선택지 | 정확한 말은 [멈춘 숨](../05_Quest_Database/cq_iren.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `iren_chose_end`, `iren_kept_by_king`, `iren_begged_player`, `iren_made_anchor` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:488에서 본다 |
| 원본 | `data/content/quests.json:488` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: 없음 |
| 관련 문서 | [멈춘 숨](../05_Quest_Database/cq_iren.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## QA-030 놓은 손: 끝나는 길 5가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-030 |
| 목적 | 놓은 손: 끝나는 길 5가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 사이라 벨 대화 `recruit_sayra/join` 「이제 같이 갈래?」 |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `cloak` 「사이라가 재 망토를 불에 던졌다.」: 사이라 벨 대화 `camp_sayra_act3/cast` 「태워 버려.」<br>완료 `lowered` 「꼭대기에서 사이라가 활을 놓았다. '오늘은 활을 놓네.'」: 사이라 벨 대화 `sayra_last/lower` 「사이라. 나는 끝을 남길 거야. 믿어 줘.」<br>완료 `fought` 「꼭대기에서 사이라가 시위를 놓았다.」: 사이라 벨 대화 `sayra_last/fight` 「사이라. 나는 끝을 남길 거야. 믿어 줘.」<br>완료 `end_oath_set` 「사이라는 끝내 시위를 당기지 않았다. 해가 졌다.」: 사이라 벨 대화 `camp_sayra_act3/oath` 「명령이잖아. 지켜도 돼.」 / 대화 `last_bell/free_fell` 「(해가 지게 둔다)」 / 대화 `last_bell/free_yielded` 「(해가 지게 둔다. 늙은 왕이 이름을 읽는다)」 / 대화 `last_bell/keep` 「(손가락을 편다. 끝을 남긴다)」 / 그 밖의 2가지<br>완료 `end_oath_endless` 「사이라는 명령을 품은 채 저녁 속에 남았다.」: 사이라 벨 대화 `camp_sayra_act3/oath` 「명령이잖아. 지켜도 돼.」 / 대화 `gnomon_threshold/away` 「(돌아선다. 해는 남의 손에 맡기고, 여기서 영영 떠난다)」 / 대화 `last_bell/erase` 「(손을 쥔다. 끝을 없앤다)」 / 대화 `last_bell/vesperon` 「(왕과 함께 당긴다)」 |
| 대화 선택지 | 정확한 말은 [놓은 손](../05_Quest_Database/cq_sayra.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `sayra_cast_cloak`, `sayra_lowered_bow`, `sayra_fought_last`, `sayra_took_oath`, `world_sun_set`, `world_endless` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:511에서 본다 |
| 원본 | `data/content/quests.json:511` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [놓은 손](../05_Quest_Database/cq_sayra.md), [해시계탑](../02_World_and_Maps/gnomon.md) |

## QA-031 입장료: 끝나는 길 4가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-031 |
| 목적 | 입장료: 끝나는 길 4가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 오르소 케인 대화 `recruit_orso_camp/join` 「그럼 같이 가는 거지?」 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `given` 「오르소를 저녁의 집에 넘겼다. 그는 류트를 남겼다.」: 수금 수사 페넬 대화 `debt_collector/give_orso` 「[오르소] 이 사람으로 하죠. 오르소요. 반쪽 해도 있어요.」<br>완료 `ring` 「오르소가 어머니의 반지를 가져갔다. 기념품이라고 했다.」: 오르소 케인 대화 `orso_mother/ring` 「반지, 네가 챙겨.」<br>완료 `sang` 「오르소가 어머니 앞에서 성가대 노래를 불렀다. 15년 늦게.」: 오르소 케인 대화 `orso_mother/sing` 「노래를 불러 드려.」<br>완료 `end_unvisited` 「오르소는 끝내 어머니의 거리에 닿지 못했다.」: 오르소 케인 대화 `recruit_orso_camp/join` 「그럼 같이 가는 거지?」 / 대화 `gnomon_threshold/away` 「(돌아선다. 해는 남의 손에 맡기고, 여기서 영영 떠난다)」 |
| 대화 선택지 | 정확한 말은 [입장료](../05_Quest_Database/cq_orso.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `orso_given_to_house`, `orso_took_ring`, `orso_sang_for_mother`, `orso_recruited`, `act3_walked_away` |
| 후속 콘텐츠 | 이어지는 퀘스트: [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md), [반해 낙인](../05_Quest_Database/mq_halfsun.md), [정원의 노인](../05_Quest_Database/mq_dream_garden.md), [해시계탑](../05_Quest_Database/mq_gnomon.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:538에서 본다 |
| 원본 | `data/content/quests.json:538` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: black, x_walk |
| 관련 문서 | [입장료](../05_Quest_Database/cq_orso.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## QA-032 등을 켜 둔 집: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-032 |
| 목적 | 등을 켜 둔 집: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 맵 바르탄, 먹힌 뒤(맵 방문) / 종 `bell_5`(종 5번째) / 맵 호박 평원(맵 방문) |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `returned` 「마지막 장을 오드릭에게 돌려주었다. 그는 뒷면에 사슬에 묶인 열 사람의 이름을 적었다.」: 오드릭 바르탄 대화 `calledan_odric/page` 「(장부의 마지막 장을 내민다)」<br>실패 `lost` 「오드릭이 죽었다. 장부의 마지막 장을 받을 사람이 없다.」: 왕도 칼레단의 오드릭 바르탄(`odric`)(`odric` 죽음) / 바르탄 영지의 오드릭 바르탄(`odric`)(`odric` 죽음) |
| 대화 선택지 | 정확한 말은 [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `odric_page_returned`, `dead_odric` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:559에서 본다 |
| 원본 | `data/content/quests.json:559` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: 없음 |
| 관련 문서 | [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## QA-033 집이 어느 쪽이야: 끝나는 길 4가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-033 |
| 목적 | 집이 어느 쪽이야: 끝나는 길 4가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 길 잃은 아이 대화 `sq_winny/greet` / 콩이 대화 `sq_bean/calm` 「(쪼그려 앉아 손등을 내민다)」 / 콩이 대화 `sq_bean/snap` 「(쪼그려 앉아 손등을 내민다)」 |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `done_all` 「위니와 어머니가 빨간 문 앞에서 만났다.」: 위니 대화 `sq_winny_home/latch` 「집 안에서 문 걸고 기다려. 콩이랑 같이.」 / 위니 대화 `sq_winny_home/shrine` 「언덕 너머 사당에 가 있자. 거기는 어른이 있어.」 / 위니 대화 `sq_winny_home/soon` 「엄마는 농가 지하실에 계셔. 곧 오실 거야.」 / 마리엘 대화 `sq_mariel/told` 「위니가 집에서 기다려요. 콩이랑 같이요.」<br>완료 `done_latch` 「위니는 콩이와 함께 문을 걸고 어머니를 기다린다.」: 위니 대화 `sq_winny_home/latch` 「집 안에서 문 걸고 기다려. 콩이랑 같이.」 / 위니 대화 `sq_winny_home/shrine` 「언덕 너머 사당에 가 있자. 거기는 어른이 있어.」 / 위니 대화 `sq_winny_home/soon` 「엄마는 농가 지하실에 계셔. 곧 오실 거야.」 / 위니 대화 `sq_winny_home/latch` 「집 안에서 문 걸고 기다려. 콩이랑 같이.」<br>완료 `done_shrine` 「위니와 콩이를 사당에 맡겼다. 문에 쪽지를 남겼다.」: 위니 대화 `sq_winny_home/latch` 「집 안에서 문 걸고 기다려. 콩이랑 같이.」 / 위니 대화 `sq_winny_home/shrine` 「언덕 너머 사당에 가 있자. 거기는 어른이 있어.」 / 위니 대화 `sq_winny_home/soon` 「엄마는 농가 지하실에 계셔. 곧 오실 거야.」 / 위니 대화 `sq_winny_home/shrine` 「언덕 너머 사당에 가 있자. 거기는 어른이 있어.」<br>실패 `alone` 「위니를 혼자 보냈다.」: 길 잃은 아이 대화 `sq_winny/alone` 「혼자서도 갈 수 있잖아. 가 봐.」 |
| 대화 선택지 | 정확한 말은 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `wn_done`, `wn_mother`, `wn_latched`, `wn_shrine`, `wn_alone` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:561에서 본다 |
| 원본 | `data/content/quests.json:561` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## QA-034 왼짝 장화: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-034 |
| 목적 | 왼짝 장화: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 맨발의 농부 대화 `sq_felik/ask` / 꼬마 고블린 모기 대화 `sq_midge/greet` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `buried` 「펠릭이 반지를 주인 곁에 묻어 주기로 했다.」: 맨발의 농부 대화 `sq_felik/names` 「애들 이름이 뭐였어요?」 / 맨발의 농부 대화 `sq_felik/bury` 「반지는 농가에 묻어 줘요. 장화는 가져가고.」<br>완료 `done` 「장화 일은 끝났다.」: 맨발의 농부 대화 `sq_felik/back` 「(장화를 돌려준다) 여기, 찾았어요.」 / 맨발의 농부 대화 `sq_felik/names` 「애들 이름이 뭐였어요?」 / 맨발의 농부 대화 `sq_felik/bury` 「반지는 농가에 묻어 줘요. 장화는 가져가고.」 / 그 밖의 3가지<br>실패 `lost` 「펠릭이 죽었다. 장화는 이제 임자가 없다.」: 잿개울 골짜기의 맨발의 농부(`felik`)(`felik` 죽음) |
| 대화 선택지 | 정확한 말은 [왼짝 장화](../05_Quest_Database/sq_left_boot.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `bt_buried`, `bt_done`, `dead_felik` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:562에서 본다 |
| 원본 | `data/content/quests.json:562` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [왼짝 장화](../05_Quest_Database/sq_left_boot.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## QA-035 열어 보지 마시오: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-035 |
| 목적 | 열어 보지 마시오: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 다친 전령 대화 `sq_rund/ask` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `done` 「페렌은 이제 문을 보지 않는다.」: 페렌 대화 `sq_feren/same` 「늦은 건 너래요.」 / 페렌 대화 `sq_feren/cost` 「오데트는 당신을 기다리면서 자기 하루를 다 팔았어요.」 / 페렌 대화 `sq_feren/watch` 「(문 쪽 의자에 앉는다) 내가 대신 볼게요. 좀 쉬어요.」 / 그 밖의 4가지<br>실패 `shut` 「오데트는 더 이야기하려 하지 않는다.」: 오데트 대화 `sq_odette/nothing` 「별거 없었어요.」 / 오데트 대화 `sq_odette/lost` 「상자는 길에서 잃어버렸어요.」 |
| 대화 선택지 | 정확한 말은 [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `lc_b`, `rw_shut` |
| 후속 콘텐츠 | 이어지는 퀘스트: [마지막 손님](../05_Quest_Database/sq_last_cup.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:564에서 본다 |
| 원본 | `data/content/quests.json:564` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## QA-036 받지 못한 품삯: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-036 |
| 목적 | 받지 못한 품삯: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 느린 일꾼 대화 `sq_duncan/what` 「하루치라뇨?」 / 느린 일꾼 대화 `sq_duncan/who` 「누가 안 줬어요?」 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `done` 「둔칸이 하루를 되찾았다. 이제 칼레단의 형 코빈에게 가겠다고 한다.」: 느린 일꾼 대화 `sq_duncan/paid` 「(모래병을 건넨다) 당신 하루예요.」 / 느린 일꾼 대화 `sq_duncan/morning` 「(봉한 상자를 건넨다) 당신 하루가 이 안에 섞여 있어요.」 / 느린 일꾼 대화 `sq_duncan/freed`<br>실패 `lost` 「둔칸이 죽었다. 그의 하루는 끝내 돌려주지 못했다.」: 하루장터의 느린 일꾼(`duncan`)(`duncan` 죽음) |
| 대화 선택지 | 정확한 말은 [받지 못한 품삯](../05_Quest_Database/sq_wages.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `dn_done`, `dead_duncan` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:565에서 본다 |
| 원본 | `data/content/quests.json:565` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [받지 못한 품삯](../05_Quest_Database/sq_wages.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## QA-037 마지막 손님: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-037 |
| 목적 | 마지막 손님: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 눈먼 셀마 대화 `sq_selma/greet` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `done` 「셀마가 열다섯 해 만에 마감 종을 울렸다.」: 눈먼 셀마 대화 `sq_selma/toast` 「(잔을 든다) 마지막 손님들을 위해.」<br>실패 `lost` 「셀마가 죽었다. 마감 종을 울릴 사람이 없다.」: 왕도 칼레단의 눈먼 셀마(`lc_selma`)(`lc_selma` 죽음) |
| 대화 선택지 | 정확한 말은 [마지막 손님](../05_Quest_Database/sq_last_cup.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `lc_done`, `dead_selma` |
| 후속 콘텐츠 | 이어지는 퀘스트: [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:567에서 본다 |
| 원본 | `data/content/quests.json:567` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: 없음 |
| 관련 문서 | [마지막 손님](../05_Quest_Database/sq_last_cup.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## QA-038 해 없는 시험: 끝나는 길 1가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-038 |
| 목적 | 해 없는 시험: 끝나는 길 1가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 대화 `trial_stair/read` 「(글자를 손으로 짚어 본다)」 / 맵 해 없는 시험(맵 방문) |
| 빠른 시작 | `godot --path . -- --map=sunless_trial --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `prize` 「제단에서 하나를 골랐다. 나머지는 다음 사람의 것이다.」: 대화 `trial_end/got_starsilver_greatsword` 「(대검을 든다)」 / 대화 `trial_end/got_devout_censer_mace` 「(철퇴를 든다)」 / 대화 `trial_end/got_gloves_of_the_spirit_fist` 「(장갑을 든다)」 / 그 밖의 1가지 |
| 대화 선택지 | 정확한 말은 [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `tl_prize` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:569에서 본다 |
| 원본 | `data/content/quests.json:569` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: 없음 |
| 관련 문서 | [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md), [해 없는 시험](../02_World_and_Maps/sunless_trial.md) |

## QA-039 할머니의 간장독: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-039 |
| 목적 | 할머니의 간장독: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 간장독 할머니 대화 `sq_denna/ask` 「제가 가져올게요.」 |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `done` 「간장독의 자리가 찼다.」: 간장독 할머니 대화 `sq_denna/whole` 「(독을 자리에 내려놓는다)」 / 간장독 할머니 대화 `sq_denna/seed` 「이 독이면 될까요?」 / 간장독 할머니 대화 `sq_denna/mended` 「(깨진 독을 이어 붙여 내놓는다) 한 번 깨졌었어요.」 / 그 밖의 2가지<br>실패 `lost` 「할머니가 죽었다. 예순 해 된 간장을 이을 사람이 없다.」: 호박 평원의 간장독 할머니(`denna_mill`)(`denna_mill` 죽음) / 바르탄 영지의 간장독 할머니(`denna`)(`denna` 죽음) |
| 대화 선택지 | 정확한 말은 [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `cr_done`, `dead_denna` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:570에서 본다 |
| 원본 | `data/content/quests.json:570` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |

## QA-040 우는 우물: 끝나는 길 1가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-040 |
| 목적 | 우는 우물: 끝나는 길 1가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 대화 `sq_well/greet` / 대화 `night_well/greet` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `done` 「우물은 이제 비었다.」: 간장독 할머니 대화 `sq_denna/boy` 「이 아이를 좀 맡아 주시겠어요?」 / 대화 `sq_well/out2` 「이제 나와. 캠프에 자리를 알아봐 줄게.」 / 대화 `sq_well/tracks` 「(발자국을 살핀다)」 |
| 대화 선택지 | 정확한 말은 [우는 우물](../05_Quest_Database/sq_weeping_well.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `wl_done` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:572에서 본다 |
| 원본 | `data/content/quests.json:572` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [우는 우물](../05_Quest_Database/sq_weeping_well.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## QA-041 고양이 회의: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-041 |
| 목적 | 고양이 회의: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 그릇 장수 밀라 대화 `sq_mila/ask` 「찾아볼게요.」 / 후추 대화 `sq_pepper/talk` 「네가 대장이야?」 / 후추 대화 `sq_pepper/circle` 「(고양이처럼 둥글게 앉는다)」 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `done` 「고양이들의 일이 정리되었다.」: 그릇 장수 밀라 대화 `sq_mila/buy` 「되사 와요. 돈은 내가 보탤게요.」 / 그릇 장수 밀라 대화 `sq_mila/void` 「체질꾼이 고양이한테서 산 거면, 계약서는 누가 썼죠?」 / 그릇 장수 밀라 대화 `sq_mila/sorry` 「고양이들한테 직접 사과해요.」 / 그 밖의 1가지<br>실패 `lost` 「밀라가 죽었다. 고양이들은 그릇 가게로 돌아오지 않는다.」: 하루장터의 그릇 장수 밀라(`mila`)(`mila` 죽음) |
| 대화 선택지 | 정확한 말은 [고양이 회의](../05_Quest_Database/sq_cat_council.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `ct_done`, `dead_mila` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:573에서 본다 |
| 원본 | `data/content/quests.json:573` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [고양이 회의](../05_Quest_Database/sq_cat_council.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## QA-042 별 줍는 사람: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-042 |
| 목적 | 별 줍는 사람: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 별 줍는 노인 대화 `sq_osk/ask` 「찾으면 가져올게요.」 |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `done` 「못 다섯 개의 일이 끝났다.」: 별 줍는 노인 대화 `sq_osk/truth` 「넷은 부러졌어요. 하나는… 빠졌고요.」 / 별 줍는 노인 대화 `sq_osk/proof` 「하나가 빠졌어요. 하지만 넷이 먼저 부러졌어요. 하나로는 못…」 / 별 줍는 노인 대화 `sq_osk/lie` 「다섯 다 부러졌어요. 하늘이 그런 거예요.」 / 그 밖의 1가지<br>실패 `lost` 「노인이 죽었다. 못이 부러졌는지 빠졌는지 물을 사람이 없다.」: 별배 무덤의 별 줍는 노인(`osk`)(`osk` 죽음) |
| 대화 선택지 | 정확한 말은 [별 줍는 사람](../05_Quest_Database/sq_star_picker.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `st_done`, `dead_osk` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:575에서 본다 |
| 원본 | `data/content/quests.json:575` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [별 줍는 사람](../05_Quest_Database/sq_star_picker.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## QA-043 조용한 종: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-043 |
| 목적 | 조용한 종: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 종지기 그렌 대화 `sq_gren/bowl` 「(종 앞의 물그릇을 가리킨다) 물결로 보면 되겠네요.」 / 종지기 그렌 대화 `sq_gren/ask` 「해 볼게요.」 |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `done` 「종지기는 이제 물결을 보며 종을 친다.」: 종지기 그렌 대화 `sq_gren/gift` 「다들 듣고 있어요.」<br>실패 `lost` 「그렌이 죽었다. 저녁 종은 울리지 않는다.」: 종골의 종지기 그렌(`gren`)(`gren` 죽음) |
| 대화 선택지 | 정확한 말은 [조용한 종](../05_Quest_Database/sq_quiet_bells.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `qb_done`, `dead_gren` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/quests.json:577에서 본다 |
| 원본 | `data/content/quests.json:577` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: 없음 |
| 관련 문서 | [조용한 종](../05_Quest_Database/sq_quiet_bells.md), [종골](../02_World_and_Maps/drowned_bells.md) |

## QA-044 검은손의 겨울: 끝나는 길 4가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-044 |
| 목적 | 검은손의 겨울: 끝나는 길 4가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 언덕길 살펴보기 숯 부스러기가 떨어진 길 `charcoal_track_sign`(살펴보기 성공) / 숯막 주인 마고 대화 `cw_mago/greet` / 마고의 남편 루드 대화 `cw_rud/greet` / 가마 속의 아이 토비 대화 `cw_tobi/greet` |
| 빠른 시작 | `godot --path . -- --map=charcoal_wood --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `done_deal` 「고블린은 값을 치르고, 마고는 값을 받는다. 북쪽으로 숯이 간다.」: 숯막 주인 마고 대화 `cw_mago/end_slain` 「다시는 못 오게 해 뒀어요.」 / 숯막 주인 마고 대화 `cw_mago/end_deal` 「값은 제대로 쳐 받으세요.」 / 카락 검은손 대화 `cw_captain/deal` 「팔 거야. 내가 가서 말할게.」<br>완료 `done_drove` 「부대는 숯을 반만 싣고 떠났다. 숯막은 다시 마고의 것이다.」: 숯막 주인 마고 대화 `cw_mago/end_slain` 「다시는 못 오게 해 뒀어요.」 / 숯막 주인 마고 대화 `cw_mago/end_deal` 「값은 제대로 쳐 받으세요.」 / 카락 검은손 대화 `cw_captain/drove` 「짐 싸. 숯은 반만 가져가고.」<br>완료 `done_slain` 「카락은 죽었고, 숯막은 다시 마고의 것이다.」: 숯막 주인 마고 대화 `cw_mago/end_slain` 「다시는 못 오게 해 뒀어요.」 / 숯막 주인 마고 대화 `cw_mago/end_deal` 「값은 제대로 쳐 받으세요.」 / 숯굽는 숲의 카락 검은손(`cw_captain`)(`cw_captain` 죽음) / 얼어붙은 여울의 카락 검은손(`karak_ford`)(`karak_ford` 죽음) / `cw_deal`이(가) 꺼져 있을 때 / `cw_drove`이(가) 꺼져 있을 때<br>실패 `lost` 「마고가 죽었다. 가마의 불이 꺼졌다.」: 숯굽는 숲의 숯막 주인 마고(`mago`)(`mago` 죽음) |
| 대화 선택지 | 정확한 말은 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `cw_done`, `cw_deal`, `cw_drove`, `dead_cw_captain`, `dead_cw_mago` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/charcoal_wood_quests.json:5에서 본다 |
| 원본 | `data/content/regions/charcoal_wood_quests.json:5` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [검은손의 겨울](../05_Quest_Database/sq_charcoal.md), [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |

## QA-045 물 밑의 종: 끝나는 길 4가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-045 |
| 목적 | 물 밑의 종: 끝나는 길 4가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 대화 `db_arrive/bell/0` 「(물 밑을 살펴보기로 한다)」 / 그물 깁는 사람 대화 `db_folk/a2/0` 「(물 쪽을 한 번 돌아본다)」 / 맵 종골(맵 방문) / 촌장 오다 벨름 대화 `db_oda/bye` 「다녀올게요.」 |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `right` 「종을 바로 세워 한 번 울렸다. 마을 사람들이 쉰둘의 이름을 불렀다.」: 뱃사공 핌 대화 `db_pim_bell/right/0` 「(이름을 듣는다)」<br>완료 `broken` 「종을 깨뜨렸다. 하겐이 떼려던 추를 가져왔다.」: 뱃사공 핌 대화 `db_pim_bell/broken/0` 「(종추를 집어 든다)」<br>완료 `sold` 「종을 인양꾼에게 넘겼다. 말뚝마을은 비었다.」: 뱃사공 핌 대화 `db_pim_bell/sell/0` 「(돈을 받는다)」<br>실패 `lost` 「핌이 죽었다. 물 밑의 종을 어떻게 할지 정할 사람이 없다.」: 종골의 뱃사공 핌(`pim`)(`pim` 죽음) / 종골의 뱃사공 핌(`pim_pit`)(`pim_pit` 죽음) / 종골의 뱃사공 핌(`pim_after`)(`pim_after` 죽음) / 그 밖의 1가지 |
| 대화 선택지 | 정확한 말은 [물 밑의 종](../05_Quest_Database/sq_bell_below.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `db_bell_right`, `db_bell_broken`, `db_bell_sold`, `dead_pim` |
| 후속 콘텐츠 | 이어지는 퀘스트: [건져 올린 몫](../05_Quest_Database/sq_salvage.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/drowned_bells_quests.json:5에서 본다 |
| 원본 | `data/content/regions/drowned_bells_quests.json:5` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [물 밑의 종](../05_Quest_Database/sq_bell_below.md), [종골](../02_World_and_Maps/drowned_bells.md) |

## QA-046 수문을 닫은 손: 끝나는 길 4가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-046 |
| 목적 | 수문을 닫은 손: 끝나는 길 4가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 종골 살펴보기 수문 장부 `sluice_ledger`(살펴보기 성공) / 종골 살펴보기 책상 위의 편지 `hagen_letter`(살펴보기 성공) / 종골 살펴보기 책상 위의 편지 `hagen_letter`(살펴보기 실패) / 베 짜는 레나 대화 `db_renna/night/1` 「들려줘서 고마워요.」 |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `confessed` 「오다가 제 손으로 공고문을 고쳐 썼다.」: 촌장 오다 벨름 대화 `db_oda/confess/0` 「하겐한테도 전할게요.」<br>완료 `exposed` 「마을에 알렸다. 오다는 보퉁이 하나를 들고 떠났다.」: 촌장 오다 벨름 대화 `db_oda/expose/0` 「(떠나는 뒷모습을 본다)」<br>완료 `covered` 「덮어 두었다. 종골은 여전히 도둑을 미워한다.」: 촌장 오다 벨름 대화 `db_oda/cover/0` 「(받는다)」<br>실패 `dead_oda` 「오다가 죽었다. 그날 밤 수문을 닫은 손이 누구였는지 제 입으로 말할 사람은 이제 없다.」: 종골의 촌장 오다 벨름(`oda`)(`oda` 죽음) |
| 대화 선택지 | 정확한 말은 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `db_oda_confessed`, `db_oda_exposed`, `db_oda_covered`, `dead_oda_belm` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/drowned_bells_quests.json:7에서 본다 |
| 원본 | `data/content/regions/drowned_bells_quests.json:7` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md), [종골](../02_World_and_Maps/drowned_bells.md) |

## QA-047 건져 올린 몫: 끝나는 길 4가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-047 |
| 목적 | 건져 올린 몫: 끝나는 길 4가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 촌장 오다 벨름 대화 `db_oda/ask/0` 「손잡이부터 찾아올게요.」 / 촌장 오다 벨름 대화 `db_oda/thief/0` 「그럼 라스코 둔의 아버지네요.」 / 종골 살펴보기 마을 공고문 `village_notice`(살펴보기 성공) / 인양꾼 라스코 둔 대화 `db_lasko/nodeal` 「건진 건 셋으로 나누자. 마을, 너희, 우리.」 |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `cleared` 「라스코 아버지의 누명을 벗겨 주었다. 인양꾼들은 이제 이웃이다.」: 인양꾼 라스코 둔 대화 `db_lasko/father/0` 「손잡이 줘. 같이 열자.」 / 인양꾼 라스코 둔 대화 `db_lasko/father2` 「당신 아버지 일이야. (글을 보여 준다)」<br>완료 `dealt` 「몫을 나누기로 했다. 인양꾼들이 아랫마을에서 짐을 끌어 올린다.」: 종골 물체·장치 `sluice_winch`(장치 작동) / 종골 물체·장치 `sluice_gear`(장치 작동) / 인양꾼 라스코 둔 대화 `db_lasko/deal/0` 「(악수한다)」 / 인양꾼 라스코 둔 대화 `db_lasko/father/0` 「손잡이 줘. 같이 열자.」<br>완료 `dead` 「라스코 둔이 죽었다. 깃발은 그대로 걸려 있다.」: 종골의 인양꾼 라스코 둔(`lasko`)(`lasko` 죽음(death_flags))<br>완료 `done` 「손잡이가 감개에 맞았다. 물이 빠졌다.」: 종골 물체·장치 `sluice_winch`(장치 작동) / 종골 물체·장치 `sluice_gear`(장치 작동) |
| 대화 선택지 | 정확한 말은 [건져 올린 몫](../05_Quest_Database/sq_salvage.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `db_lasko_cleared`, `db_lower_dry`, `db_salvage_deal`, `db_lasko_dead` |
| 후속 콘텐츠 | 이어지는 퀘스트: [물 밑의 종](../05_Quest_Database/sq_bell_below.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/drowned_bells_quests.json:8에서 본다 |
| 원본 | `data/content/regions/drowned_bells_quests.json:8` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [건져 올린 몫](../05_Quest_Database/sq_salvage.md), [종골](../02_World_and_Maps/drowned_bells.md) |

## QA-048 겨울의 한 시각: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-048 |
| 목적 | 겨울의 한 시각: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 나루터의 엘케 대화 `ff_elke/greet` / 서리 거인 흐루나 대화 `ff_hruna/greet` |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `thaw` 「강이 풀렸다. 겨울의 한 시각이 지나갔다.」: 나루터의 엘케 대화 `ff_elke/go2` 「(식은 빵을 손에 들려 준다)」<br>완료 `left` 「엘케는 얼음을 그대로 두기로 했다.」: 나루터의 엘케 대화 `ff_elke/stay` 「무서우면 이대로 두어도 돼요.」 / `ff_thaw`이(가) 꺼져 있을 때<br>실패 `lost` 「엘케가 죽었다. 배를 기다리는 사람이 없다.」: 얼어붙은 여울의 나루터의 엘케(`elke`)(`elke` 죽음) / `ff_thaw`이(가) 꺼져 있을 때 |
| 대화 선택지 | 정확한 말은 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `ff_thaw`, `ff_left`, `dead_ff_elke` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/frozen_ford_quests.json:5에서 본다 |
| 원본 | `data/content/regions/frozen_ford_quests.json:5` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: 없음 |
| 관련 문서 | [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## QA-049 마흔한 번째 아이: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-049 |
| 목적 | 마흔한 번째 아이: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 보모 할멈 뭅 대화 `ff_mup/missing` 「한 명이 없어요?」 / 얼어붙은 여울 살펴보기 눈 위의 작은 발자국 `small_boots`(살펴보기 성공) / 고블린 아이 모그 대화 `ff_mog/greet` |
| 빠른 시작 | `godot --path . -- --map=frozen_ford --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `home` 「모그가 천막으로 돌아갔다. 마흔한 명이다.」: 흰 이빨 이스킬 대화 `ff_iskil/thaw` 「얼음이 풀리면 너도 자랄 거야.」 / 흰 이빨 이스킬 대화 `ff_iskil/letgo` 「아이는 할머니한테 돌려보내자. 기다리고 있어.」 / 고블린 아이 모그 대화 `ff_mog/home` 「(함께 눈을 감겨 준다)」 / `dead_iskil`이(가) 꺼져 있을 때<br>완료 `home_quiet` 「모그가 천막으로 돌아갔다. 이야기는 이제 하지 않는다.」: 흰 이빨 이스킬 대화 `ff_iskil/thaw` 「얼음이 풀리면 너도 자랄 거야.」 / 흰 이빨 이스킬 대화 `ff_iskil/letgo` 「아이는 할머니한테 돌려보내자. 기다리고 있어.」 / 고블린 아이 모그 대화 `ff_mog/home` 「(함께 눈을 감겨 준다)」 / 얼어붙은 여울의 흰 이빨 이스킬(`iskil`)(`iskil` 죽음) |
| 대화 선택지 | 정확한 말은 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `ff_mog_home`, `dead_iskil` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/frozen_ford_quests.json:6에서 본다 |
| 원본 | `data/content/regions/frozen_ford_quests.json:6` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |

## QA-050 마지막 단: 끝나는 길 4가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-050 |
| 목적 | 마지막 단: 끝나는 길 4가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 보룬 대화 `gs_borun/greet` / 측량사 위다 대화 `gs_wida/greet` / 베스나 대화 `gs_vesna/greet` |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=9 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `met` 「보룬과 베스나가 마지막 단에 나란히 앉았다.」: 보룬 대화 `gs_borun/up` 「아무 말 말고, 옆에 앉아요.」 / 보룬 대화 `gs_borun/up_alone` / `dead_gs_vesna`이(가) 꺼져 있을 때<br>완료 `alone` 「보룬이 꼭대기에 올랐다. 거기에는 아무도 없었다.」: 보룬 대화 `gs_borun/up` 「아무 말 말고, 옆에 앉아요.」 / 보룬 대화 `gs_borun/up_alone` / 거인의 돌계단의 베스나(`vesna`)(`vesna` 죽음)<br>완료 `stopped` 「보룬이 끌을 내려놓았다. 계단은 여기까지다.」: 보룬 대화 `gs_borun/stop2` 「(함께 해를 본다)」<br>실패 `lost` 「보룬이 죽었다. 골렘은 아직 돌을 나른다.」: 거인의 돌계단의 보룬(`borun`)(`borun` 죽음) / 거인의 돌계단의 보룬(`borun_top`)(`borun_top` 죽음) |
| 대화 선택지 | 정확한 말은 [마지막 단](../05_Quest_Database/sq_last_step.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `gs_met`, `dead_gs_vesna`, `gs_stopped`, `dead_gs_borun` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/giant_stair_quests.json:5에서 본다 |
| 원본 | `data/content/regions/giant_stair_quests.json:5` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [마지막 단](../05_Quest_Database/sq_last_step.md), [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## QA-051 다수결: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-051 |
| 목적 | 다수결: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 측량사 위다 대화 `gs_wida/rope` 「꼭대기로 가는 다른 길은 없어요?」 / 세 입 대화 `gs_chimera/greet` |
| 빠른 시작 | `godot --path . -- --map=giant_stair --level=9 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `voted` 「표결이 끝났다. 둥지를 지나도 된다.」: 세 입 대화 `gs_chimera/pass` 「그럼 표결합시다.」 / `dead_gs_three`이(가) 꺼져 있을 때<br>완료 `dead` 「세 입이 죽었다. 둥지가 조용하다.」: 거인의 돌계단의 세 입(`three_mouths`)(`three_mouths` 죽음) |
| 대화 선택지 | 정확한 말은 [다수결](../05_Quest_Database/sq_three_mouths.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `gs_nest_ok`, `dead_gs_three` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/giant_stair_quests.json:6에서 본다 |
| 원본 | `data/content/regions/giant_stair_quests.json:6` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [다수결](../05_Quest_Database/sq_three_mouths.md), [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |

## QA-052 회색귀의 옛 굴: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-052 |
| 목적 | 회색귀의 옛 굴: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 맵 회색귀 옛 굴(맵 방문) / 호박 평원 살펴보기 작은 발자국 `small_prints`(살펴보기 성공) |
| 빠른 시작 | `godot --path . -- --map=greyear_warren --level=7 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `end_resettled` 「그루샥이 굳은 할배에게 할매의 말을 전했다.」: 회색귀 두목 그루샥 대화 `gw_grushak_well/words/0` 「들으셨을 거야.」<br>완료 `cleared` 「옛 굴이 조용해졌다.」: 회색귀 옛 굴 구역 버섯밭 계단(구역의 적을 모두 처리(쓰러뜨리거나 평화 해결))<br>완료 `end_sold` 「벽에 니브의 손톱 글씨가 있다. 「돌아온다. 다정하게 저주하러.」」: 회색귀 옛 굴 살펴보기 벽의 손톱 글씨 `niv_claw`(살펴보기 성공) |
| 대화 선택지 | 정확한 말은 [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `gw_brother_told`, `zone_cleared:warren`, `gw_claw_read` |
| 후속 콘텐츠 | 이어지는 퀘스트: [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/greyear_warren_quests.json:5에서 본다 |
| 원본 | `data/content/regions/greyear_warren_quests.json:5` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: 없음 |
| 관련 문서 | [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md), [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |

## QA-053 어미버섯: 끝나는 길 4가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-053 |
| 목적 | 어미버섯: 끝나는 길 4가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 회색귀 두목 그루샥 대화 `gw_grushak/home/0` 「그래서 온 거구나. 부르러.」 / 회색귀 두목 그루샥 대화 `gw_grushak/way/0` 「앞장서 줘.」 / 회색귀 두목 그루샥 대화 `gw_grushak/home/0` 「그래서 온 거구나. 부르러.」 / 회색귀 두목 그루샥 대화 `gw_grushak/way/0` 「앞장서 줘.」 |
| 빠른 시작 | `godot --path . -- --map=greyear_warren --level=7 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `asleep` 「어미버섯이 홀씨로 돌아가 잠들었다.」: 어미버섯 대화 `gw_mother/sleep/0` 「(심지를 거둔다)」<br>완료 `spared` 「꿈 하나를 주고 어미버섯에게 새끼들을 맡겼다.」: 어미버섯 대화 `gw_mother/spare/0` 「(갓을 집어 든다)」<br>완료 `burned_safe` 「새끼들을 옮긴 뒤 어미버섯을 쓰러뜨렸다.」: 회색귀 옛 굴의 어미버섯(`mother_cap`)(`mother_cap` 죽음(death_flags)) / 회색귀 두목 그루샥 대화 `gw_grushak_well/moved/0` 「(장갑을 받는다)」 / 잠든 채 걷는 핍 대화 `gw_pib/carry/0` 「(우물방에 줄을 세워 눕힌다)」<br>완료 `burned_lost` 「어미버섯을 쓰러뜨렸다. 뿌리가 마르고, 새끼들이 닳기 시작했다.」: 회색귀 옛 굴의 어미버섯(`mother_cap`)(`mother_cap` 죽음(death_flags)) / `gw_kids_moved`이(가) 꺼져 있을 때 |
| 대화 선택지 | 정확한 말은 [어미버섯](../05_Quest_Database/sq_mother_cap.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `gw_mother_asleep`, `gw_mother_spared`, `gw_mother_burned`, `gw_kids_moved` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/greyear_warren_quests.json:6에서 본다 |
| 원본 | `data/content/regions/greyear_warren_quests.json:6` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [어미버섯](../05_Quest_Database/sq_mother_cap.md), [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |

## QA-054 늦은 편지: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-054 |
| 목적 | 늦은 편지: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 우편지기 도린 대화 `hp_dorrin/promise` 「자루를 찾아올게요.」 |
| 빠른 시작 | `godot --path . -- --map=high_pass --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `done` 「도린이 편지를 열여섯째 칸에 꽂았다.」: 우편지기 도린 대화 `hp_dorrin/shelve` 「계속 쌓아 둬요. 찾으러 올 거예요.」<br>완료 `sent` 「도린이 편지를 부친 사람들에게 돌려보냈다. 봉투마다 「아직 기다리는 중」이라고 적어서.」: 우편지기 도린 대화 `hp_dorrin/send` 「돌려보내요. 부친 사람들도 알아야죠.」<br>실패 `lost` 「도린이 죽었다. 편지를 지킬 사람이 없다.」: 고갯길의 우편지기 도린(`dorrin`)(`dorrin` 죽음) / `hp_bag_back`이(가) 꺼져 있을 때 |
| 대화 선택지 | 정확한 말은 [늦은 편지](../05_Quest_Database/sq_late_mail.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `hp_kept`, `hp_sent`, `dead_hp_dorrin` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/high_pass_quests.json:5에서 본다 |
| 원본 | `data/content/regions/high_pass_quests.json:5` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| 관련 문서 | [늦은 편지](../05_Quest_Database/sq_late_mail.md), [고갯길](../02_World_and_Maps/high_pass.md) |

## QA-055 빌린 하루: 끝나는 길 7가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-055 |
| 목적 | 빌린 하루: 끝나는 길 7가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 다리야 대화 `lm_arrive/carry/0` 「(여인숙을 눈여겨봐 둔다)」 / 여인숙 주인 오르벤 대화 `lm_orven/news/0` 「제가 들여다볼게요.」 / 다리야 대화 `lm_dariya/debt` 「무슨 일이 있었어요?」 / 다리야 대화 `lm_dariya/bye` 「금방 올게요.」 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `paid` 「빚을 돈으로 갚았다.」: 조합장 살로메 바인 대화 `lm_salome/paid/0` 「(등을 받아 다리야에게 보낸다)」<br>완료 `loophole` 「조합장이 제 계약서를 두 번 읽고 빚을 지웠다.」: 조합장 살로메 바인 대화 `lm_salome/loophole/0` 「(받아들인다)」 / 조합장 살로메 바인 대화 `lm_salome/loophole/1` 「조용히 있겠다고는 안 했어요.」<br>완료 `stolen` 「장부는 여인숙 난로에서 탔다. 빚꾼들의 빚이 함께 탔다.」: 다리야 대화 `lm_dariya/burn` 「(빚 장부를 건넨다)」<br>완료 `won` 「투기장의 상품으로 삼천 하루를 받아 냈다.」: 투기장 주인 베르게 대화 `lm_berge/debt/0` 「관중석이 다 들었어요. 딴말하기 없기예요.」<br>완료 `voided` 「조합이 사라지자 빚도 사라졌다. 다리야는 하루만은 갚겠다고 한다.」: 다리야 대화 `lm_dariya/void`<br>완료 `lost` 「유스가 있는 방을 조합에 알려 주었다. 여인숙의 그 방은 비었다.」: 조합장 살로메 바인 대화 `lm_salome/sold/0` 「(금화를 챙긴다)」<br>실패 `dead_dariya` 「다리야가 죽었다. 빚은 동생 유스에게 넘어갔다.」: 왕도 칼레단의 다리야(`dariya_square`)(`dariya_square` 죽음) / 왕도 칼레단의 다리야(`dariya_gate`)(`dariya_gate` 죽음) / 하루장터의 다리야(`dariya`)(`dariya` 죽음) |
| 대화 선택지 | 정확한 말은 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `lm_dariya_paid`, `lm_dariya_loophole`, `lm_dariya_stolen`, `lm_dariya_won`, `lm_dariya_voided`, `lm_dariya_lost`, `dead_dariya` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/lent_market_quests.json:5에서 본다 |
| 원본 | `data/content/regions/lent_market_quests.json:5` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [빌린 하루](../05_Quest_Database/sq_borrowed_day.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## QA-056 시간 금고: 끝나는 길 4가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-056 |
| 목적 | 시간 금고: 끝나는 길 4가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 거간꾼 트릭 대화 `lm_trick/offer/0` 「할게요.」 / 거간꾼 트릭 대화 `lm_trick/filed/0` 「…금고 일, 할게요.」 / 하루장터 물체·장치 `glass_black`(장치 작동(순서 2.0/3.0번째)) / 하루장터 물체·장치 `glass_red`(장치 작동(순서 3.0/3.0번째)) |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `returned` 「반지를 트릭에게 건넸다. 골목 벽돌 뒤에 묻혔다.」: 거간꾼 트릭 대화 `lm_trick/given/0` 「(골목을 떠난다)」 / 거간꾼 트릭 대화 `lm_trick/gift/0` 「(받는다)」<br>완료 `kept` 「반지를 우리가 갖기로 했다.」: 하루장터 물체·장치 `first_hour_stand`(장치 작동) / 거간꾼 트릭 대화 `lm_trick/backed/0` 「(골목을 떠난다)」 / 거간꾼 트릭 대화 `lm_trick/fight` 「조합이 이 골목을 알면 곤란할 텐데. 칼 내려.」<br>완료 `sold` 「조합 편에 섰다. 트릭은 장터에서 사라졌다.」: 조합장 살로메 바인 대화 `lm_salome/inform/0` 「(받는다)」 / 조합장 살로메 바인 대화 `lm_salome/giveback/0` 「(받는다)」<br>완료 `gone` 「반지를 찾던 이도, 지키던 이도 이제 없다.」: 대화 `lm_rally_talk/peace/0` 「(보낸다)」 / 하루장터의 조합장 살로메 바인(`salome_plaza`)(`salome_plaza` 죽음(death_flags)) / 하루장터의 조합장 살로메 바인(`salome_plaza`)(`salome_plaza` 물러남(HP 20%)) / 그 밖의 2가지 / 하루장터 물체·장치 `first_hour_stand`(장치 작동) / 조합장 살로메 바인 대화 `lm_salome/inform/0` 「(받는다)」 / 조합장 살로메 바인 대화 `lm_salome/giveback/0` 「(받는다)」 / 하루장터의 거간꾼 트릭(`trick`)(`trick` 죽음(death_flags)) |
| 대화 선택지 | 정확한 말은 [시간 금고](../05_Quest_Database/sq_vault.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `lm_heist_returned`, `lm_first_hour`, `lm_heist_kept`, `lm_heist_sold`, `lm_market_freed`, `lm_trick_gone` |
| 후속 콘텐츠 | 이어지는 퀘스트: [모래의 출처](../05_Quest_Database/sq_sand_source.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/lent_market_quests.json:6에서 본다 |
| 원본 | `data/content/regions/lent_market_quests.json:6` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [시간 금고](../05_Quest_Database/sq_vault.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## QA-057 모래의 출처: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-057 |
| 목적 | 모래의 출처: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 하루장터 살펴보기 깨진 모래등 `broken_lamp`(살펴보기 성공) / 하루장터 살펴보기 체질하는 상 `sift_tables`(살펴보기 성공) / 하루장터 살펴보기 체질하는 상 `sift_tables`(살펴보기 실패) / 체질꾼 베른 대화 `lm_bern/told` 「(손톱을 보인다) 이런 걸 옮기시죠.」 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `exposed` 「조합이 물러났다. 남은 모래는 마흔 날 치. 빚꾼들이 스스로 장을 꾸린다.」: 대화 `lm_rally_talk/peace/0` 「(보낸다)」 / 하루장터의 조합장 살로메 바인(`salome_plaza`)(`salome_plaza` 죽음(death_flags)) / 하루장터의 조합장 살로메 바인(`salome_plaza`)(`salome_plaza` 물러남(HP 20%)) / 그 밖의 2가지 / `lm_sand_burned`이(가) 꺼져 있을 때<br>완료 `burned` 「모래를 모두 태웠다. 등이 꺼졌고, 사람들은 밧줄을 잡고 느리게 산다.」: 대화 `lm_rally_talk/peace/0` 「(보낸다)」 / 하루장터의 조합장 살로메 바인(`salome_plaza`)(`salome_plaza` 죽음(death_flags)) / 하루장터의 조합장 살로메 바인(`salome_plaza`)(`salome_plaza` 물러남(HP 20%)) / 그 밖의 2가지 / 하루장터 물체·장치 `sift_furnace`(장치 작동)<br>완료 `share` 「조합의 인장을 받았다. 이제 저 저울에는 우리 몫도 올라간다.」: 조합장 살로메 바인 대화 `lm_salome/share/0` 「(인장을 목에 건다)」 |
| 대화 선택지 | 정확한 말은 [모래의 출처](../05_Quest_Database/sq_sand_source.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `lm_market_freed`, `lm_sand_burned`, `lm_share` |
| 후속 콘텐츠 | 이어지는 퀘스트: [시간 금고](../05_Quest_Database/sq_vault.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/lent_market_quests.json:7에서 본다 |
| 원본 | `data/content/regions/lent_market_quests.json:7` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [모래의 출처](../05_Quest_Database/sq_sand_source.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## QA-058 팔아 버린 하루: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-058 |
| 목적 | 팔아 버린 하루: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 저울지기 벨로 대화 `lm_vello/sell_sure/0` 「(병을 본다)」 |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `kaya` 「병을 보미에게 주었다. 카야가 하루 동안 깨어 있다.」: 보미 대화 `sd_bomi/give` 「(병을 준다)」<br>완료 `harl_end` 「병을 하를에게 주었다. 카야는 아직 서 있다.」: 하를 대화 `sd_harl/kaya` 「(카야의 모래병을 준다)」<br>완료 `guild` 「병을 조합에 넘기고 금화 백을 받았다.」: 저울지기 벨로 대화 `lm_vello/sd_turnin` 「(카야의 모래병을 올려놓는다)」 |
| 대화 선택지 | 정확한 말은 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `sd_given_kaya`, `sd_given_harl`, `sd_given_guild` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/lent_market_quests.json:8에서 본다 |
| 원본 | `data/content/regions/lent_market_quests.json:8` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: 없음 |
| 관련 문서 | [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md), [하루장터](../02_World_and_Maps/lent_market.md) |

## QA-059 등불 없는 탈출: 끝나는 길 5가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-059 |
| 목적 | 등불 없는 탈출: 끝나는 길 5가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 대화 `lg_well/answer/0` 「(밧줄을 살핀다)」 / 대화 `lg_well/listen/0` 「(밧줄을 살핀다)」 / 대화 `lg_descend/watch/0` 「(불을 낮춘다)」 / 맵 빛 없는 옥(맵 방문) |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `home_six` 「여섯을 모두 데리고 나왔다. 칼레단 광장에 가면 만날 수 있다.」: 대화 `lg_after/six2/0` 「(받는다) 광장에서 봐요.」 / 대화 `lg_after/vera/0` 「(반지를 쥔다)」 / 대화 `lg_after/three/0` 「(받는다) 광장에서 봐요.」 / 그 밖의 2가지 / 빛 없는 옥 물체·장치 `shackle_havel`(장치 작동(lg_saved 6개 모두)) / 빛 없는 옥 물체·장치 `shackle_siena`(장치 작동(lg_saved 6개 모두)) / 빛 없는 옥 물체·장치 `shackle_pavel`(장치 작동(lg_saved 6개 모두)) / 그 밖의 3가지 / `lg_vera_stayed`이(가) 꺼져 있을 때<br>완료 `home_vera` 「우리는 달려서 나왔다. 베라가 수문 줄을 잡고 남았다.」: 대화 `lg_after/six2/0` 「(받는다) 광장에서 봐요.」 / 대화 `lg_after/vera/0` 「(반지를 쥔다)」 / 대화 `lg_after/three/0` 「(받는다) 광장에서 봐요.」 / 그 밖의 2가지 / 대화 `lg_after/vera/0` 「(반지를 쥔다)」<br>완료 `home_three` 「여럿을 데리고 나왔다. 모두는 아니다.」: 대화 `lg_after/six2/0` 「(받는다) 광장에서 봐요.」 / 대화 `lg_after/vera/0` 「(반지를 쥔다)」 / 대화 `lg_after/three/0` 「(받는다) 광장에서 봐요.」 / 그 밖의 2가지 / 빛 없는 옥 물체·장치 `shackle_havel`(장치 작동(lg_saved 3개 모두)) / 빛 없는 옥 물체·장치 `shackle_siena`(장치 작동(lg_saved 3개 모두)) / 빛 없는 옥 물체·장치 `shackle_pavel`(장치 작동(lg_saved 3개 모두)) / 그 밖의 3가지 / `lg_saved_6`이(가) 꺼져 있을 때 / `lg_vera_stayed`이(가) 꺼져 있을 때<br>완료 `home_one` 「한둘만 데리고 나왔다. 남은 이름은 나온 사람이 외우고 있다.」: 대화 `lg_after/six2/0` 「(받는다) 광장에서 봐요.」 / 대화 `lg_after/vera/0` 「(반지를 쥔다)」 / 대화 `lg_after/three/0` 「(받는다) 광장에서 봐요.」 / 그 밖의 2가지 / 빛 없는 옥 물체·장치 `shackle_havel`(장치 작동(lg_saved 1개 모두)) / 빛 없는 옥 물체·장치 `shackle_siena`(장치 작동(lg_saved 1개 모두)) / 빛 없는 옥 물체·장치 `shackle_pavel`(장치 작동(lg_saved 1개 모두)) / 그 밖의 3가지 / `lg_saved_3`이(가) 꺼져 있을 때<br>완료 `home_none` 「아무도 데려오지 못했다. 우물은 조용해졌다.」: 대화 `lg_after/six2/0` 「(받는다) 광장에서 봐요.」 / 대화 `lg_after/vera/0` 「(반지를 쥔다)」 / 대화 `lg_after/three/0` 「(받는다) 광장에서 봐요.」 / 그 밖의 2가지 / `lg_saved_1`이(가) 꺼져 있을 때 |
| 대화 선택지 | 정확한 말은 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `lg_home`, `lg_saved_6`, `lg_vera_stayed`, `lg_saved_3`, `lg_saved_1` |
| 후속 콘텐츠 | 이어지는 퀘스트: [왕을 재판한 사람](../05_Quest_Database/sq_judge.md), [마지막 형](../05_Quest_Database/sq_last_sentence.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/lightless_gaol_quests.json:5에서 본다 |
| 원본 | `data/content/regions/lightless_gaol_quests.json:5` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## QA-060 왕을 재판한 사람: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-060 |
| 목적 | 왕을 재판한 사람: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 빛 없는 옥 살펴보기 심문실 화로 `ash_brazier`(살펴보기 성공) / 빛 없는 옥 살펴보기 심문실 화로 `ash_brazier`(살펴보기 실패) / 서기 도르나 대화 `lg_dorna/greet/1` 「여덟 부요? 판결문 말이에요?」 / 서기 도르나 대화 `lg_dorna/free/0` 「그 판결문이 뭔데요?」 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `end_sold` 「판결문을 간수장에게 팔았다. 쫓아오는 사람은 없었다. 이제 그 글은 누구에게도 읽히지 않는다.」: 간수장 바스크 대화 `lg_bask/sell/0` 「(돈을 챙긴다)」 / 간수장 바스크 대화 `lg_bask/sell_full/0` 「(돈을 챙긴다)」<br>완료 `end_written` 「로엔의 판결문을 가지고 나왔다. 해시계탑 꼭대기에서 왕에게 읽을 수 있다.」: 대화 `lg_after/six2/0` 「(받는다) 광장에서 봐요.」 / 대화 `lg_after/vera/0` 「(반지를 쥔다)」 / 대화 `lg_after/three/0` 「(받는다) 광장에서 봐요.」 / 그 밖의 2가지 / 판사 로엔 하스트 대화 `lg_roen/stays/0` 「(고개를 숙인다)」 / `lg_sold`이(가) 꺼져 있을 때<br>완료 `end_walks` 「판사가 칼레단 광장에서 판결을 읽고 있다. 소리는 탑까지 간다.」: 대화 `lg_after/six2/0` 「(받는다) 광장에서 봐요.」 / 대화 `lg_after/vera/0` 「(반지를 쥔다)」 / 대화 `lg_after/three/0` 「(받는다) 광장에서 봐요.」 / 그 밖의 2가지 / 판사 로엔 하스트 대화 `lg_roen/come/0` 「배수로에서 봬요.」 |
| 대화 선택지 | 정확한 말은 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `lg_sold`, `lg_home`, `lg_verdict`, `lg_judge_free` |
| 후속 콘텐츠 | 이어지는 퀘스트: [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md), [마지막 형](../05_Quest_Database/sq_last_sentence.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/lightless_gaol_quests.json:6에서 본다 |
| 원본 | `data/content/regions/lightless_gaol_quests.json:6` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [왕을 재판한 사람](../05_Quest_Database/sq_judge.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## QA-061 마지막 형: 끝나는 길 5가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-061 |
| 목적 | 마지막 형: 끝나는 길 5가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 빛 없는 옥 살펴보기 문에 새긴 글 `last_door_words`(살펴보기 성공) / 빛 없는 옥 살펴보기 문에 새긴 글 `last_door_words`(살펴보기 실패) / 형리 타울 대화 `lg_taul/oath/0` 「거기서 봐요.」 / 형리 타울 대화 `lg_taul/wild/0` 「(빈 방을 본다)」 |
| 빠른 시작 | `godot --path . -- --map=calledan --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `end_done` 「우리 손으로 타울의 형을 집행했다. 서른두 번째 이름은 제 이름이었다.」: 형리 타울 대화 `lg_taul/ended/0` 「(두건을 챙긴다)」<br>완료 `end_wild` 「배수로에서 타울을 쓰러뜨렸다. 하던 일은 거기서 멈췄다.」: 형리 타울 대화 `lg_taul/wild/0` 「(빈 방을 본다)」 / 빛 없는 옥의 형리 타울(`taul_wild`)(`taul_wild` 죽음(death_flags))<br>완료 `end_loose` 「타울은 옥의 어둠 속에 아직 있다. 도끼도 함께.」: 형리 타울 대화 `lg_taul/wild/0` 「(빈 방을 본다)」 / 대화 `lg_after/six2/0` 「(받는다) 광장에서 봐요.」 / 대화 `lg_after/vera/0` 「(반지를 쥔다)」 / 대화 `lg_after/three/0` 「(받는다) 광장에서 봐요.」 / 그 밖의 2가지 / `lg_taul_down`이(가) 꺼져 있을 때<br>완료 `end_oath` 「타울이 배수로에서 우리와 함께 싸웠다.」: 형리 타울 대화 `lg_taul/oath/0` 「거기서 봐요.」 / 대화 `lg_after/six2/0` 「(받는다) 광장에서 봐요.」 / 대화 `lg_after/vera/0` 「(반지를 쥔다)」 / 대화 `lg_after/three/0` 「(받는다) 광장에서 봐요.」 / 그 밖의 2가지<br>완료 `end_left` 「타울을 남겨 두고 나왔다. 문은 닫혀 있고, 잠겨 있지 않다.」: 형리 타울 대화 `lg_taul/left/0` 「(문을 닫는다)」 / 대화 `lg_after/six2/0` 「(받는다) 광장에서 봐요.」 / 대화 `lg_after/vera/0` 「(반지를 쥔다)」 / 대화 `lg_after/three/0` 「(받는다) 광장에서 봐요.」 / 그 밖의 2가지 |
| 대화 선택지 | 정확한 말은 [마지막 형](../05_Quest_Database/sq_last_sentence.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `lg_taul_ended`, `lg_taul_wild`, `lg_taul_down`, `lg_home`, `lg_taul_oath`, `lg_taul_left` |
| 후속 콘텐츠 | 이어지는 퀘스트: [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md), [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/lightless_gaol_quests.json:7에서 본다 |
| 원본 | `data/content/regions/lightless_gaol_quests.json:7` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [마지막 형](../05_Quest_Database/sq_last_sentence.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## QA-062 왕이 이긴 싸움들: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-062 |
| 목적 | 왕이 이긴 싸움들: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 기록관 에벤 대화 `ma_eben/greet` |
| 빠른 시작 | `godot --path . -- --map=memory_arena --level=12 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `wrote` 「마지막 장에 진 싸움을 적었다. 책이 끝났다.」: 기록관 에벤 대화 `ma_eben/wrote` 「(적는다 — '그리고 날이 저물었다.')」<br>완료 `left` 「마지막 장을 비워 두기로 했다. 책은 펼쳐진 채로 남는다.」: 기록관 에벤 대화 `ma_eben/blank` 「비워 둬요. 아직 안 끝났으니까.」<br>실패 `lost` 「에벤이 죽었다. 마지막 장은 비어 있다.」: 기억의 투기장의 기록관 에벤(`ma_eben`)(`ma_eben` 죽음) |
| 대화 선택지 | 정확한 말은 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `ma_wrote`, `ma_left_blank`, `dead_ma_eben` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/memory_arena_quests.json:5에서 본다 |
| 원본 | `data/content/regions/memory_arena_quests.json:5` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: 없음 |
| 관련 문서 | [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md), [기억의 투기장](../02_World_and_Maps/memory_arena.md) |

## QA-063 이름 대부계: 끝나는 길 5가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-063 |
| 목적 | 이름 대부계: 끝나는 길 5가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 이름 없는 여자 대화 `nl_marthe/greet` / 이름 없는 여자 대화 `nl_marthe/named` / 채권관 벨리크 대화 `nl_belic/greet` / 채권관 벨리크 대화 `nl_belic/robbed` |
| 빠른 시작 | `godot --path . -- --map=name_library --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `free_void` 「약정이 모두 무효가 되고, 이름들이 돌아갔다.」: 이름의 서고 물체·장치 `nl_jars`(장치 작동) / 감사관 시세라 대화 `nl_sissera/void2` 「벨리크는요?」<br>완료 `free_evicted` 「벨리크는 책을 훼손한 죄로 쫓겨났고, 이름들이 돌아갔다.」: 이름의 서고 물체·장치 `nl_jars`(장치 작동) / 채권관 벨리크 대화 `nl_belic/flee` 「감사관한테 뭐라고 할 거예요?」 / 사서 대화 `nl_golem/evict` 「규칙 셋째 줄이요.」<br>완료 `free_dead` 「벨리크가 죽고, 이름들이 돌아갔다.」: 이름의 서고 물체·장치 `nl_jars`(장치 작동) / 이름의 서고의 채권관 벨리크(`nl_belic`)(`nl_belic` 죽음)<br>완료 `free_stolen` 「벨리크 몰래 이름병을 모두 열었다.」: 이름의 서고 물체·장치 `nl_jars`(장치 작동) / `nl_void`이(가) 꺼져 있을 때 / `nl_evicted`이(가) 꺼져 있을 때 / `dead_nl_belic`이(가) 꺼져 있을 때<br>완료 `bribed` 「벨리크의 돈을 받고 입을 다물기로 했다.」: 채권관 벨리크 대화 `nl_belic/bribe` 「(돈을 받는다)」 / `nl_names_free`이(가) 꺼져 있을 때 |
| 대화 선택지 | 정확한 말은 [이름 대부계](../05_Quest_Database/sq_name_loans.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `nl_names_free`, `nl_void`, `nl_evicted`, `dead_nl_belic`, `nl_bribed` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/name_library_quests.json:5에서 본다 |
| 원본 | `data/content/regions/name_library_quests.json:5` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [이름 대부계](../05_Quest_Database/sq_name_loans.md), [이름의 서고](../02_World_and_Maps/name_library.md) |

## QA-064 빈 이름표: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-064 |
| 목적 | 빈 이름표: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 이름 없는 남자 대화 `nl_cornel/greet` / 이름 없는 남자 대화 `nl_cornel/choose` |
| 빠른 시작 | `godot --path . -- --map=name_library --level=10 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `named` 「남자가 이름을 받아 들었다. 코넬이다.」: 이름 없는 남자 대화 `nl_cornel/take` 「그 이름으로 할 일이 남았어요.」<br>완료 `unnamed` 「남자는 이름 없이 떠나기로 했다.」: 이름 없는 남자 대화 `nl_cornel/free` 「두고 가도 돼요.」<br>실패 `lost` 「남자가 죽었다. 이름표는 빈 채로 남았다.」: 이름의 서고의 이름 없는 남자(`nl_cornel`)(`nl_cornel` 죽음) |
| 대화 선택지 | 정확한 말은 [빈 이름표](../05_Quest_Database/sq_two_blanks.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `nl_cornel_named`, `nl_cornel_free`, `dead_nl_cornel` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/name_library_quests.json:6에서 본다 |
| 원본 | `data/content/regions/name_library_quests.json:6` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [빈 이름표](../05_Quest_Database/sq_two_blanks.md), [이름의 서고](../02_World_and_Maps/name_library.md) |

## QA-065 사라진 순례자: 끝나는 길 4가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-065 |
| 목적 | 사라진 순례자: 끝나는 길 4가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 헤스타 하른 대화 `nh_hesta/greet/2` 「찾아볼게요.」 / 헤스타 하른 대화 `nh_hesta/down/0` 「안 되죠. 가서 볼게요.」 / 한낮 수도원 살펴보기 계단에 놓인 신발 `stair_shoes`(살펴보기 성공) / 한낮 수도원 살펴보기 계단에 놓인 신발 `stair_shoes`(살펴보기 실패) |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `reunited` 「헤스타가 욜의 손을 잡았다. 표식 있는 손을.」: 헤스타 하른 대화 `nh_hesta/home/0` 「(샌들을 받는다)」<br>완료 `told_truth` 「욜은 정오에 들었다. 헤스타에게 사실대로 말했다.」: 헤스타 하른 대화 `nh_hesta/truth/0` 「(곁에 앉아 있는다)」<br>완료 `lied` 「욜은 정오에 들었다. 헤스타에게는 나아서 동쪽으로 갔다고 했다.」: 헤스타 하른 대화 `nh_hesta/lie/0` 「(보낸다)」<br>실패 `dead_hesta` 「헤스타가 죽었다. 욜의 소식을 기다릴 사람이 없다.」: 한낮 수도원의 헤스타 하른(`hesta`)(`hesta` 죽음) |
| 대화 선택지 | 정확한 말은 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `nh_hesta_reunited`, `nh_hesta_truth`, `nh_hesta_lie`, `dead_hesta_harn` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/noonhold_quests.json:5에서 본다 |
| 원본 | `data/content/regions/noonhold_quests.json:5` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## QA-066 벼랑의 그림자: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-066 |
| 목적 | 벼랑의 그림자: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 사냥꾼 게르트 대화 `nh_gert/bye` 「다녀올게요.」 / 한낮 수도원 살펴보기 피 묻은 벼랑길 `blood_steps`(살펴보기 성공) / 한낮 수도원 살펴보기 피 묻은 벼랑길 `blood_steps`(살펴보기 실패) / 한낮 수도원 살펴보기 빈 둥지 `nest_scrape`(살펴보기 성공) |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `slain_nest` 「둥지에서 와이번을 쓰러뜨렸다.」: 한낮 수도원의 벼랑의 푸른 어미(`wyvern_mother`)(`wyvern_mother` 죽음(death_flags)) / 한낮 수도원의 벼랑의 푸른 어미(`wyvern_baited`)(`wyvern_baited` 죽음(death_flags)) / `nh_bait_set`이(가) 꺼져 있을 때<br>완료 `slain_bait` 「미끼 터에서 와이번을 쓰러뜨렸다.」: 한낮 수도원의 벼랑의 푸른 어미(`wyvern_mother`)(`wyvern_mother` 죽음(death_flags)) / 한낮 수도원의 벼랑의 푸른 어미(`wyvern_baited`)(`wyvern_baited` 죽음(death_flags)) / 한낮 수도원 물체·장치 `bait_stake`(장치 작동)<br>완료 `left` 「알을 돌려주었다. 어미는 알을 쥐고 능선을 넘어갔다.」: 벼랑의 푸른 어미 대화 `nh_wyvern/calm/0` 「(앞니를 집는다)」 |
| 대화 선택지 | 정확한 말은 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `nh_wyvern_slain`, `nh_bait_set`, `nh_wyvern_left` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/noonhold_quests.json:6에서 본다 |
| 원본 | `data/content/regions/noonhold_quests.json:6` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## QA-067 두 원장: 끝나는 길 3가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-067 |
| 목적 | 두 원장: 끝나는 길 3가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 한낮 수도원 살펴보기 강론대의 두루마리 `nave_sermon`(살펴보기 성공) / 옛 원장 에드빈 대화 `nh_edwin/free/0` 「정오의 방에서 봬요.」 / 원장 하룬 벨 대화 `nh_harun/yield/0` 「(일으켜 세워 데리고 나간다)」 / 한낮 수도원의 원장 하룬 벨(`abbot_harun`)(`abbot_harun` 죽음(death_flags)) |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `dark` 「거울을 덮었다. 수사들이 저녁을 처음 보았다.」: 옛 원장 에드빈 대화 `nh_edwin_noon/cover/0` 「(받아 든다)」<br>완료 `broken` 「거울을 깨뜨렸다. 수도원은 비었다.」: 옛 원장 에드빈 대화 `nh_edwin_noon/smash/0` 「(조각 하나를 집는다)」 / 한낮 수도원 물체·장치 `noon_great_mirror`(장치 작동)<br>완료 `bright` 「하룬과 손을 잡았다. 거울은 더 밝아지고, 처마의 샘은 말랐다.」: 원장 하룬 벨 대화 `nh_harun/deal_yol/0` 「(값을 받는다)」 / 원장 하룬 벨 대화 `nh_harun/deal/0` 「(서랍을 비운다)」 |
| 대화 선택지 | 정확한 말은 [두 원장](../05_Quest_Database/sq_two_abbots.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `nh_mirrors_dark`, `nh_mirror_broken`, `nh_harun_kept` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/noonhold_quests.json:7에서 본다 |
| 원본 | `data/content/regions/noonhold_quests.json:7` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [두 원장](../05_Quest_Database/sq_two_abbots.md), [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## QA-068 스무 해째 추락: 끝나는 길 2가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-068 |
| 목적 | 스무 해째 추락: 끝나는 길 2가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 맵 별배 무덤(맵 방문) / 호박 평원 살펴보기 북쪽의 불빛 `far_fall`(살펴보기 성공) / 별배 무덤 살펴보기 떨어지는 불빛 `falling_light`(살펴보기 성공) |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `landed` 「배가 끝까지 떨어졌다. 되풀이가 풀렸다.」: 별배 무덤 물체·장치 `starheart`(물체 부숨) / 별배 무덤 물체·장치 `hour_table`(장치 작동(순서 1.0/4.0번째)) / 별배 무덤 물체·장치 `hour_heart`(장치 작동(순서 4.0/4.0번째)) / 그 밖의 3가지 / `sw_heart_broken`이(가) 꺼져 있을 때<br>완료 `shattered` 「별심장을 깨뜨렸다. 비명은 멎었다. 신호를 보낼 힘도 함께 사라졌다.」: 별배 무덤 물체·장치 `starheart`(물체 부숨) |
| 대화 선택지 | 정확한 말은 [스무 해째 추락](../05_Quest_Database/sq_long_fall.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `sw_loop_broken`, `sw_heart_broken` |
| 후속 콘텐츠 | 이어지는 퀘스트: [마지막 항해사](../05_Quest_Database/sq_navigator.md) |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/starwreck_quests.json:5에서 본다 |
| 원본 | `data/content/regions/starwreck_quests.json:5` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [스무 해째 추락](../05_Quest_Database/sq_long_fall.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

## QA-069 마지막 항해사: 끝나는 길 4가지

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | QA-069 |
| 목적 | 마지막 항해사: 끝나는 길 4가지 |
| 시작 조건 | 퀘스트가 시작된 상태. 시작하는 곳: 별배 무덤 물체·장치 `starheart`(물체 부숨) / 별배 무덤 물체·장치 `hour_table`(장치 작동(순서 1.0/4.0번째)) |
| 빠른 시작 | `godot --path . -- --map=starwreck --level=7 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다 |
| 행동 | 완료 `line` 「아인이 하늘에 별빛 닻줄을 걸었다. 해를 쥔 손이 약해질 것이다.」: 항해사 아인 대화 `sw_ain/signal/0` 「(외투를 받아 든다)」<br>완료 `isern` 「별판의 기록을 이세른이 맡았다. 아인은 배에서 내려왔다.」: 항해사 아인 대화 `sw_ain/isern/0` 「(이세른이 두 손으로 받는다)」<br>완료 `ashore` 「아인이 키를 놓고 배에서 내려왔다.」: 항해사 아인 대화 `sw_ain/ashore/0` 「(같이 사다리를 내려간다)」 / 항해사 아인 대화 `sw_ain/isern/0` 「(이세른이 두 손으로 받는다)」 / `sw_to_isern`이(가) 꺼져 있을 때<br>실패 `dead_ain` 「아인이 죽었다. 별판을 읽을 수 있던 마지막 사람이었다.」: 별배 무덤의 항해사 아인(`ain`)(`ain` 죽음) / 별배 무덤의 항해사 아인(`ain_camp`)(`ain_camp` 죽음) |
| 대화 선택지 | 정확한 말은 [마지막 항해사](../05_Quest_Database/sq_navigator.md)의 단계 표와 흐름도에 있다 |
| 예상 결과 | 일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다<br>보상: 퀘스트 문서의 보상 표 |
| 확인할 월드 상태 | 다음 가운데 고른 길의 것만 켜진다: `sw_line_lit`, `sw_to_isern`, `sw_ain_ashore`, `dead_ain` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 단계 조건은 data/content/regions/starwreck_quests.json:6에서 본다 |
| 원본 | `data/content/regions/starwreck_quests.json:6` |
| 미리 돌려 본 결과 | 시뮬레이션에서 끝난 경로: side, side_fight |
| 관련 문서 | [마지막 항해사](../05_Quest_Database/sq_navigator.md), [별배 무덤](../02_World_and_Maps/starwreck.md) |

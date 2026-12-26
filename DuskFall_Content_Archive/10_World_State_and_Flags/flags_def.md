# 깃발 — DEF

170개

## db_bell_broken

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [db_pim_bell/broken](../04_Dialogue_Database/db_pim_bell.md#node-broken) 선택지 1 「(종추를 집어 든다)」 · `data/dialogues/db_pim_bell.json:12`
- 바꿈: 대화 [db_folk](../04_Dialogue_Database/db_folk.md) — 시작 노드 갈림(b)
- 바꿈: 대화 [db_renna](../04_Dialogue_Database/db_renna.md) — 시작 노드 갈림(calm)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 broken (완료)
- 바꿈: 종 `bell_6` — 종소식 조건

## db_bell_heard

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_arrive/bell](../04_Dialogue_Database/db_arrive.md#node-bell) 선택지 1 「(물 밑을 살펴보기로 한다)」 · `data/dialogues/db_arrive.json:12`
- 켬: 대화 [db_folk/a2](../04_Dialogue_Database/db_folk.md#node-a2) 선택지 1 「(물 쪽을 한 번 돌아본다)」 · `data/dialogues/db_folk.json:10`
- 켬: 대화 [db_oda/ask](../04_Dialogue_Database/db_oda.md#node-ask) 선택지 1 「손잡이부터 찾아올게요.」 (조건 꺼짐(`db_lower_dry`)) · `data/dialogues/db_oda.json:26`
- 켬: 대화 [db_pim/who](../04_Dialogue_Database/db_pim.md#node-who) 선택지 1 「아직도 하고 있다고… 그럴 수도 있겠다.」 · `data/dialogues/db_pim.json:10`
- 켬: 대화 [dead_wet_walker/a0](../04_Dialogue_Database/dead_wet_walker.md#node-a0) 「왜 물에서 걸어 나왔어요?」 (조건 꺼짐(`dead_wet_walker_q0`)) · `data/dialogues/dead_wet_walker.json:16`
- 바꿈: 대화 [db_pim/greet2](../04_Dialogue_Database/db_pim.md#node-greet2) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md) 맵 변화 `db_bell_heard` — 맵 변화: mark
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 시작
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 heard

## db_bell_right

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_pim_bell/right](../04_Dialogue_Database/db_pim_bell.md#node-right) 선택지 1 「(이름을 듣는다)」 · `data/dialogues/db_pim_bell.json:11`
- 바꿈: 대화 [db_folk](../04_Dialogue_Database/db_folk.md) — 시작 노드 갈림(b)
- 바꿈: 대화 [db_pim_bell](../04_Dialogue_Database/db_pim_bell.md) — 대화 뒤 한마디 조건(iren)
- 바꿈: 대화 [db_renna](../04_Dialogue_Database/db_renna.md) — 시작 노드 갈림(calm)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 right (완료)
- 바꿈: 에필로그 `byroads/db_bell` — 에필로그 장면
- 바꿈: 종 `bell_6` — 종소식 조건
- 바꿈: 상점 `shop_stilts` — 상점 특별 물건(tidecallers_robe)
- 바꿈: 조우 `gn_top_echoes` — 증원·도움 조건

## db_bell_sold

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [db_pim_bell/sell](../04_Dialogue_Database/db_pim_bell.md#node-sell) 선택지 1 「(돈을 받는다)」 (조건 (`db_salvage_deal` 또는 `db_salvage_bought` 또는 `db_salvage_cowed`)) · `data/dialogues/db_pim_bell.json:13`
- 바꿈: 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 시작 노드 갈림(sold)
- 바꿈: 대화 [db_pim_bell](../04_Dialogue_Database/db_pim_bell.md) — 대화 뒤 한마디 조건(orso)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [그물 깁는 사람](../03_NPC_Database/drowned_bells__folk_0.md)(`folk_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [늙은 어부](../03_NPC_Database/drowned_bells__folk_1.md)(`folk_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 sold (완료)
- 바꿈: 사건 장부 `d_db_bell_sold` — 사건 장부

## db_doorways

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_wet_walker/a1](../04_Dialogue_Database/dead_wet_walker.md#node-a1) 「수문은 누가 닫았어요?」 (조건 꺼짐(`dead_wet_walker_q1`)) · `data/dialogues/dead_wet_walker.json:19`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 문간의 사람들 `doorways` (살펴보기 성공) · `data/maps/drowned_bells.json:361`
- 바꿈: 대화 [db_hagen/greet](../04_Dialogue_Database/db_hagen.md#node-greet) 선택지 4 — 선택지 조건

## db_hagen_done

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_hagen/peace](../04_Dialogue_Database/db_hagen.md#node-peace) 선택지 1 「(눈을 감겨 준다)」 (조건 `db_oda_confessed`) · `data/dialogues/db_hagen.json:26`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md)(`hagen_rote`) (조건 꺼짐(`db_hagen_done`); `hagen_rote` 죽음(death_flags)) · `data/maps/drowned_bells.json:129`
- 바꿈: 대화 [db_arrive](../04_Dialogue_Database/db_arrive.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [db_hagen](../04_Dialogue_Database/db_hagen.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [db_oda](../04_Dialogue_Database/db_oda.md) — 시작 노드 갈림(quiet)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md)(`hagen_rote`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`pit_drowned_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`pit_drowned_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 종 울리는 망자(`pit_crier`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 fought
- 바꿈: 마을 사람 말 `gossip_drowned_bells_10` — 마을 사람 말(꺼져 있어야 함)
- 바꿈: 마을 사람 말 `gossip_drowned_bells_11` — 마을 사람 말

## db_hagen_rests

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side

- 켬: 대화 [db_hagen/peace](../04_Dialogue_Database/db_hagen.md#node-peace) 선택지 1 「(눈을 감겨 준다)」 (조건 `db_oda_confessed`) · `data/dialogues/db_hagen.json:26`
- 바꿈: 대화 [db_hagen](../04_Dialogue_Database/db_hagen.md) — 대화 뒤 한마디 조건(torvan)
- 바꿈: 대화 [db_hagen](../04_Dialogue_Database/db_hagen.md) — 대화 뒤 한마디 조건(bruna)
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 rests
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 fought(꺼져 있어야 함)
- 바꿈: 사건 장부 `d_db_hagen_rests` — 사건 장부

## db_handle

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_lasko/deal](../04_Dialogue_Database/db_lasko.md#node-deal) 선택지 1 「(악수한다)」 (설득(매력) DC 13 성공) · `data/dialogues/db_lasko.json:14`
- 켬: 대화 [db_lasko/father](../04_Dialogue_Database/db_lasko.md#node-father) 선택지 1 「손잡이 줘. 같이 열자.」 (조건 (`db_ledger` 또는 `db_letter`)) · `data/dialogues/db_lasko.json:16`
- 켬: 대화 [db_lasko/buy](../04_Dialogue_Database/db_lasko.md#node-buy) 선택지 1 「(손잡이를 받는다)」 (금화 60 지불) · `data/dialogues/db_lasko.json:17`
- 켬: 대화 [db_lasko/scared](../04_Dialogue_Database/db_lasko.md#node-scared) 선택지 1 「(손잡이를 챙긴다)」 (위협(매력) DC 14 성공) · `data/dialogues/db_lasko.json:18`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md)(`lasko`) (조건 꺼짐(`dead_lasko_dunn`); `lasko` 죽음(death_flags)) · `data/maps/drowned_bells.json:106`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 인양꾼 두목의 궤짝 `lasko_locker` (조건 꺼짐(`db_handle`); 살펴보기 성공) · `data/maps/drowned_bells.json:331`
- 바꿈: 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 시작 노드 갈림(after)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 인양꾼 두목의 궤짝 `lasko_locker` — 살펴보기 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch` — 장치 사용 조건
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 시작
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 handle

## db_heard_bell

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 길 위의 시체 `wet_walker` (살펴보기 성공) · `data/maps/drowned_bells.json:299`
- 바꾸는 것 없음

## db_heard_road

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 기울어진 이정표 `bellhollow_sign` (살펴보기 성공) · `data/maps/ashbrook_vale.json:1007`
- 바꾸는 것 없음

## db_lasko_cleared

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_lasko/father](../04_Dialogue_Database/db_lasko.md#node-father) 선택지 1 「손잡이 줘. 같이 열자.」 (조건 (`db_ledger` 또는 `db_letter`)) · `data/dialogues/db_lasko.json:16`
- 켬: 대화 [db_lasko/father2](../04_Dialogue_Database/db_lasko.md#node-father2) 「당신 아버지 일이야. (글을 보여 준다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_lasko_cleared`)) · `data/dialogues/db_lasko.json:23`
- 바꿈: 대화 [db_diver](../04_Dialogue_Database/db_diver.md) — 시작 노드 갈림(b)
- 바꿈: 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 시작 노드 갈림(friend)
- 바꿈: 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 대화 뒤 한마디 조건(sayra)
- 바꿈: 대화 [db_lasko/after](../04_Dialogue_Database/db_lasko.md#node-after) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 cleared (완료)

## db_lasko_dead

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md)(`lasko`) (조건 꺼짐(`dead_lasko_dunn`); `lasko` 죽음(death_flags)) · `data/maps/drowned_bells.json:106`
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 dead (완료)

## db_lasko_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [db_lasko/nodeal](../04_Dialogue_Database/db_lasko.md#node-nodeal) 「건진 건 셋으로 나누자. 마을, 너희, 우리.」 (설득(매력) DC 13 실패) · `data/dialogues/db_lasko.json:15`
- 켬: 대화 [db_lasko/bye](../04_Dialogue_Database/db_lasko.md#node-bye) 「(물러난다)」 · `data/dialogues/db_lasko.json:24`
- 바꿈: 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 시작 노드 갈림(again)
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 시작

## db_ledger

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 수문 장부 `sluice_ledger` (살펴보기 성공) · `data/maps/drowned_bells.json:283`
- 바꿈: 대화 [db_lasko/greet](../04_Dialogue_Database/db_lasko.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [db_lasko/again](../04_Dialogue_Database/db_lasko.md#node-again) 선택지 1 — 선택지 조건
- 바꿈: 대화 [db_lasko/when](../04_Dialogue_Database/db_lasko.md#node-when) 선택지 2 — 선택지 조건
- 바꿈: 대화 [db_lasko/after](../04_Dialogue_Database/db_lasko.md#node-after) 선택지 1 — 선택지 조건
- 바꿈: 대화 [db_oda/greet](../04_Dialogue_Database/db_oda.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [db_oda/again](../04_Dialogue_Database/db_oda.md#node-again) 선택지 2 — 선택지 조건
- 바꿈: 대화 [db_oda/quiet](../04_Dialogue_Database/db_oda.md#node-quiet) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 시작
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 ledger

## db_letter

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 책상 위의 편지 `hagen_letter` (살펴보기 성공) · `data/maps/drowned_bells.json:1151`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 책상 위의 편지 `hagen_letter` (살펴보기 실패) · `data/maps/drowned_bells.json:1151`
- 바꿈: 대화 [db_hagen/greet](../04_Dialogue_Database/db_hagen.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [db_lasko/greet](../04_Dialogue_Database/db_lasko.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [db_lasko/again](../04_Dialogue_Database/db_lasko.md#node-again) 선택지 1 — 선택지 조건
- 바꿈: 대화 [db_lasko/when](../04_Dialogue_Database/db_lasko.md#node-when) 선택지 2 — 선택지 조건
- 바꿈: 대화 [db_lasko/after](../04_Dialogue_Database/db_lasko.md#node-after) 선택지 1 — 선택지 조건
- 바꿈: 대화 [db_oda/greet](../04_Dialogue_Database/db_oda.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [db_oda/again](../04_Dialogue_Database/db_oda.md#node-again) 선택지 2 — 선택지 조건
- 바꿈: 대화 [db_oda/quiet](../04_Dialogue_Database/db_oda.md#node-quiet) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 시작
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 letter

## db_lower_dry

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch` (조건 `db_handle` 그리고 꺼짐(`db_lower_dry`); 장치 작동) · `data/maps/drowned_bells.json:163`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_gear` (조건 꺼짐(`db_lower_dry`); 장치 작동) · `data/maps/drowned_bells.json:181`
- 바꿈: 대화 [db_oda/again](../04_Dialogue_Database/db_oda.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_0`) — 인물·적 등장 조건
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_1`) — 인물·적 등장 조건
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_2`) — 인물·적 등장 조건
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_3`) — 인물·적 등장 조건
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 종 울리는 망자(`drowned_4`) — 인물·적 등장 조건
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_gear` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md) 물 `lower` — 물이 빠지는 조건
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md) 화면 `mood6` — 빛과 색이 바뀜
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 dry
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 dealt (완료)
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 done (완료)

## db_met_oda

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_oda/bye](../04_Dialogue_Database/db_oda.md#node-bye) 「다녀올게요.」 · `data/dialogues/db_oda.json:55`
- 바꿈: 대화 [db_oda](../04_Dialogue_Database/db_oda.md) — 시작 노드 갈림(again)
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 시작

## db_nameplates

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 문패 더미 `nameplates` (살펴보기 성공) · `data/maps/drowned_bells.json:1291`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 문패 더미 `nameplates` (살펴보기 실패) · `data/maps/drowned_bells.json:1291`
- 바꿈: 대화 [db_renna/greet](../04_Dialogue_Database/db_renna.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [db_renna/calm](../04_Dialogue_Database/db_renna.md#node-calm) 선택지 2 — 선택지 조건

## db_notice

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 마을 공고문 `village_notice` (살펴보기 성공) · `data/maps/drowned_bells.json:315`
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 시작
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 dunn

## db_oda_confessed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [db_oda/confess](../04_Dialogue_Database/db_oda.md#node-confess) 선택지 1 「하겐한테도 전할게요.」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`); 설득(매력) DC 13 성공) · `data/dialogues/db_oda.json:42`
- 바꿈: 대화 [db_hagen/greet](../04_Dialogue_Database/db_hagen.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [db_hagen/greet](../04_Dialogue_Database/db_hagen.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 confessed (완료)
- 바꿈: 사건 장부 `d_db_oda_confessed` — 사건 장부

## db_oda_covered

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [db_oda/cover](../04_Dialogue_Database/db_oda.md#node-cover) 선택지 1 「(받는다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)) · `data/dialogues/db_oda.json:49`
- 바꿈: 대화 [db_oda](../04_Dialogue_Database/db_oda.md) — 대화 뒤 한마디 조건(tis)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna_asks`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 covered (완료)
- 바꿈: 사건 장부 `d_db_oda_covered` — 사건 장부

## db_oda_done

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_oda/confess](../04_Dialogue_Database/db_oda.md#node-confess) 선택지 1 「하겐한테도 전할게요.」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`); 설득(매력) DC 13 성공) · `data/dialogues/db_oda.json:42`
- 켬: 대화 [db_oda/expose](../04_Dialogue_Database/db_oda.md#node-expose) 선택지 1 「(떠나는 뒷모습을 본다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)) · `data/dialogues/db_oda.json:46`
- 켬: 대화 [db_oda/cover](../04_Dialogue_Database/db_oda.md#node-cover) 선택지 1 「(받는다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)) · `data/dialogues/db_oda.json:49`
- 바꿈: 대화 [db_oda](../04_Dialogue_Database/db_oda.md) — 대화 뒤 한마디 조건(leonic)
- 바꿈: 대화 [db_oda/greet](../04_Dialogue_Database/db_oda.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [db_oda/again](../04_Dialogue_Database/db_oda.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [db_oda/quiet](../04_Dialogue_Database/db_oda.md#node-quiet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 시작

## db_oda_exposed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_oda/expose](../04_Dialogue_Database/db_oda.md#node-expose) 선택지 1 「(떠나는 뒷모습을 본다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)) · `data/dialogues/db_oda.json:46`
- 바꿈: 대화 [db_folk](../04_Dialogue_Database/db_folk.md) — 시작 노드 갈림(c)
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 exposed (완료)
- 바꿈: 사건 장부 `d_db_oda_exposed` — 사건 장부

## db_oda_left

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_oda/expose](../04_Dialogue_Database/db_oda.md#node-expose) 선택지 1 「(떠나는 뒷모습을 본다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)) · `data/dialogues/db_oda.json:46`
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [촌장 오다 벨름](../03_NPC_Database/oda_belm.md)(`oda`) — 인물·적 등장 조건(꺼져 있어야 함)

## db_oda_suspect

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [db_oda/hands](../04_Dialogue_Database/db_oda.md#node-hands) 선택지 1 「그 손, 뭘 돌리던 손이에요?」 (통찰(지혜) DC 13 성공) · `data/dialogues/db_oda.json:33`
- 켬: 대화 [dead_wet_walker/a1](../04_Dialogue_Database/dead_wet_walker.md#node-a1) 「수문은 누가 닫았어요?」 (조건 꺼짐(`dead_wet_walker_q1`)) · `data/dialogues/dead_wet_walker.json:19`
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 시작
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 hands

## db_pim_leaves

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_pim_after/b](../04_Dialogue_Database/db_pim_after.md#node-b) 선택지 1 「(손을 흔든다)」 · `data/dialogues/db_pim_after.json:10`
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_runner`) — 인물·적 등장 조건

## db_pim_rope

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_pim/way](../04_Dialogue_Database/db_pim.md#node-way) 선택지 1 「부두에서 공방으로 가는 밧줄도 네 솜씨구나.」 · `data/dialogues/db_pim.json:11`
- 켬: 대화 [db_pim/way](../04_Dialogue_Database/db_pim.md#node-way) 선택지 2 「너 거길 혼자 올라갔어? 다음엔 어른이랑 가.」 · `data/dialogues/db_pim.json:11`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 닳은 밧줄 고리 `quarry_marks` (살펴보기 성공) · `data/maps/drowned_bells.json:345`
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 rope

## db_pit_dry

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `pit_valve` (장치 작동) · `data/maps/drowned_bells.json:1231`
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md) 맵 변화 `db_pit_dry` — 맵 변화: mark
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md) 물 `pit` — 물이 빠지는 조건
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 pit

## db_plates_given

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_renna/plates](../04_Dialogue_Database/db_renna.md#node-plates) 선택지 1 「(받는다)」 (조건 `db_nameplates` 그리고 꺼짐(`db_plates_given`)) · `data/dialogues/db_renna.json:14`
- 바꿈: 대화 [db_renna/greet](../04_Dialogue_Database/db_renna.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [db_renna/calm](../04_Dialogue_Database/db_renna.md#node-calm) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## db_renna_witness

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_renna/night](../04_Dialogue_Database/db_renna.md#node-night) 선택지 2 「들려줘서 고마워요.」 · `data/dialogues/db_renna.json:12`
- 켬: 대화 [db_renna/why](../04_Dialogue_Database/db_renna.md#node-why) 선택지 1 「아무한테나 옮기진 않을게요.」 · `data/dialogues/db_renna.json:13`
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 시작
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 lantern

## db_salvage_bought

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [db_lasko/buy](../04_Dialogue_Database/db_lasko.md#node-buy) 선택지 1 「(손잡이를 받는다)」 (금화 60 지불) · `data/dialogues/db_lasko.json:17`
- 바꿈: 대화 [db_pim_bell/greet](../04_Dialogue_Database/db_pim_bell.md#node-greet) 선택지 3 — 선택지 조건

## db_salvage_cowed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [db_lasko/scared](../04_Dialogue_Database/db_lasko.md#node-scared) 선택지 1 「(손잡이를 챙긴다)」 (위협(매력) DC 14 성공) · `data/dialogues/db_lasko.json:18`
- 바꿈: 대화 [db_pim_bell/greet](../04_Dialogue_Database/db_pim_bell.md#node-greet) 선택지 3 — 선택지 조건

## db_salvage_deal

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_lasko/deal](../04_Dialogue_Database/db_lasko.md#node-deal) 선택지 1 「(악수한다)」 (설득(매력) DC 13 성공) · `data/dialogues/db_lasko.json:14`
- 켬: 대화 [db_lasko/father](../04_Dialogue_Database/db_lasko.md#node-father) 선택지 1 「손잡이 줘. 같이 열자.」 (조건 (`db_ledger` 또는 `db_letter`)) · `data/dialogues/db_lasko.json:16`
- 바꿈: 대화 [db_diver](../04_Dialogue_Database/db_diver.md) — 시작 노드 갈림(b)
- 바꿈: 대화 [db_pim_bell/greet](../04_Dialogue_Database/db_pim_bell.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 dealt (완료)

## db_salvage_fight

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [db_lasko/fight](../04_Dialogue_Database/db_lasko.md#node-fight) 「(칼을 뽑는다)」 · `data/dialogues/db_lasko.json:19`
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 시작
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 fought

## db_salvage_known

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_oda/ask](../04_Dialogue_Database/db_oda.md#node-ask) 선택지 1 「손잡이부터 찾아올게요.」 (조건 꺼짐(`db_lower_dry`)) · `data/dialogues/db_oda.json:26`
- 켬: 대화 [db_oda/thief](../04_Dialogue_Database/db_oda.md#node-thief) 선택지 1 「그럼 라스코 둔의 아버지네요.」 · `data/dialogues/db_oda.json:29`
- 켬: 대화 [db_pim/lasko](../04_Dialogue_Database/db_pim.md#node-lasko) 선택지 1 「고마워. 그물 밑이라 이거지.」 · `data/dialogues/db_pim.json:12`
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md) 맵 변화 `db_salvage_known` — 맵 변화: mark
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 시작

## db_tower_held

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 버티기 전투 `belfry` (4라운드 버팀 또는 전멸) · `data/maps/drowned_bells.json:499`
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 held

## db_tower_rung

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `belfry_rope` (장치 작동) · `data/maps/drowned_bells.json:1320`
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_0`) — 인물·적 등장 조건
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_1`) — 인물·적 등장 조건
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_2`) — 인물·적 등장 조건

## db_vault_open

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `tune_cracked` (장치 작동(순서 3.0/4.0번째)) · `data/maps/drowned_bells.json:1029`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `tune_small` (장치 작동(순서 1.0/4.0번째)) · `data/maps/drowned_bells.json:1054`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `tune_mute` (장치 작동(순서 4.0/4.0번째)) · `data/maps/drowned_bells.json:1079`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `tune_great` (장치 작동(순서 2.0/4.0번째)) · `data/maps/drowned_bells.json:1104`
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md) 맵 변화 `db_vault_open` — 맵 변화: unlock
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 order

## dead_ain

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain`) (조건 `sw_loop_broken` 그리고 꺼짐(`sw_ain_ashore`) 그리고 꺼짐(`dead_ain`); `ain` 죽음) · `data/maps/starwreck.json:71`
- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain_camp`) (조건 `sw_ain_ashore` 그리고 꺼짐(`dead_ain`); `ain_camp` 죽음) · `data/maps/starwreck.json:95`
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain_camp`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 dead_ain (실패)
- 바꿈: 이름의 책 `ain` — 이름의 책에 적힘

## dead_berge

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [투기장 주인 베르게](../03_NPC_Database/berge.md)(`berge`) (`berge` 죽음) · `data/maps/lent_market.json:93`
- 바꿈: 이름의 책 `berge` — 이름의 책에 적힘

## dead_bern_sifter

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [체질꾼 베른](../03_NPC_Database/bern_sifter.md)(`bern`) (조건 꺼짐(`dead_bern_sifter`); `bern` 죽음) · `data/maps/lent_market.json:81`
- 바꿈: 대화 [lm_rally_talk/start](../04_Dialogue_Database/lm_rally_talk.md#node-start) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [체질꾼 베른](../03_NPC_Database/bern_sifter.md)(`bern`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `bern_sifter` — 이름의 책에 적힘

## dead_bors

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) (조건 `act1_refugees_saved` 그리고 `torvan_captain_spared`; `bors` 죽음) · `data/maps/amber_fields.json:576`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) (조건 꺼짐(`torvan_captain_killed`); `bors` 죽음) · `data/maps/vartan_march.json:318`
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 bors_dead
- 바꿈: 이름의 책 `bors` — 이름의 책에 적힘

## dead_bruna

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`bruna`) (조건 꺼짐(`bruna_at_march`); `bruna` 죽음) · `data/maps/ashbrook_vale.json:102`
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`bruna`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_bruna_foe

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`high_priest_bruna`) (조건 `bruna_voice_embraced`; `high_priest_bruna` 죽음) · `data/maps/gnomon.json:621`
- 바꿈: 퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 단계 end_hp_fought (완료)
- 바꿈: 이름의 책 `bruna_foe` — 이름의 책에 적힘

## dead_caravan_done

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_caravan/rest](../04_Dialogue_Database/dead_caravan.md#node-rest) 「고마워요. 이제 쉬세요.」 · `data/dialogues/dead_caravan.json:25`
- 바꿈: 대화 [dead_caravan](../04_Dialogue_Database/dead_caravan.md) — 자리 대화 조건(꺼져 있어야 함)

## dead_caravan_q0

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_caravan/a0](../04_Dialogue_Database/dead_caravan.md#node-a0) 「그날 밤 무슨 일이 있었어요?」 (조건 꺼짐(`dead_caravan_q0`)) · `data/dialogues/dead_caravan.json:16`
- 바꿈: 대화 [dead_caravan/ask](../04_Dialogue_Database/dead_caravan.md#node-ask) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## dead_caravan_q1

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_caravan/a1](../04_Dialogue_Database/dead_caravan.md#node-a1) 「누가 당신을 죽였어요?」 (조건 꺼짐(`dead_caravan_q1`)) · `data/dialogues/dead_caravan.json:19`
- 바꿈: 대화 [dead_caravan/ask](../04_Dialogue_Database/dead_caravan.md#node-ask) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## dead_caravan_q2

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_caravan/a2](../04_Dialogue_Database/dead_caravan.md#node-a2) 「어디 숨겨 둔 게 있어요?」 (조건 꺼짐(`dead_caravan_q2`)) · `data/dialogues/dead_caravan.json:22`
- 바꿈: 대화 [dead_caravan/ask](../04_Dialogue_Database/dead_caravan.md#node-ask) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## dead_courier_talk_done

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_courier_talk/rest](../04_Dialogue_Database/dead_courier_talk.md#node-rest) 「다 받았어요. 이제 쉬세요.」 · `data/dialogues/dead_courier_talk.json:25`
- 바꿈: 대화 [dead_courier_talk](../04_Dialogue_Database/dead_courier_talk.md) — 자리 대화 조건(꺼져 있어야 함)

## dead_courier_talk_q0

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_courier_talk/a0](../04_Dialogue_Database/dead_courier_talk.md#node-a0) 「누구에게 가는 편지였어요?」 (조건 꺼짐(`dead_courier_talk_q0`)) · `data/dialogues/dead_courier_talk.json:16`
- 바꿈: 대화 [dead_courier_talk/ask](../04_Dialogue_Database/dead_courier_talk.md#node-ask) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## dead_courier_talk_q1

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_courier_talk/a1](../04_Dialogue_Database/dead_courier_talk.md#node-a1) 「불은 누가 질렀어요?」 (조건 꺼짐(`dead_courier_talk_q1`)) · `data/dialogues/dead_courier_talk.json:19`
- 바꿈: 대화 [dead_courier_talk/ask](../04_Dialogue_Database/dead_courier_talk.md#node-ask) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## dead_courier_talk_q2

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_courier_talk/a2](../04_Dialogue_Database/dead_courier_talk.md#node-a2) 「더 전할 말이 있어요?」 (조건 꺼짐(`dead_courier_talk_q2`)) · `data/dialogues/dead_courier_talk.json:22`
- 바꿈: 대화 [dead_courier_talk/ask](../04_Dialogue_Database/dead_courier_talk.md#node-ask) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## dead_dariya

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) (조건 `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`); `dariya_square` 죽음) · `data/maps/calledan.json:1481`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) (조건 `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`); `dariya_gate` 죽음) · `data/maps/calledan.json:1483`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya`) (조건 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`); `dariya` 죽음) · `data/maps/lent_market.json:31`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square` — 아군 참전 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `square` — 아군 참전 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 dead_dariya (실패)
- 바꿈: 이름의 책 `dariya` — 이름의 책에 적힘

## dead_edwin_sorel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin`) (조건 꺼짐(`nh_edwin_free`) 그리고 꺼짐(`dead_edwin_sorel`); `edwin` 죽음) · `data/maps/noonhold.json:143`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) (조건 `nh_edwin_free` 그리고 `nh_harun_down` 그리고 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`dead_edwin_sorel`); `edwin_noon` 죽음) · `data/maps/noonhold.json:156`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_court`) (조건 `nh_mirrors_dark` 그리고 꺼짐(`dead_edwin_sorel`); `edwin_court` 죽음) · `data/maps/noonhold.json:169`
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_court`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror` — 장치 사용 조건
- 바꿈: 이름의 책 `edwin_sorel` — 이름의 책에 적힘

## dead_fence_ruka

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [루카](../03_NPC_Database/fence_ruka.md)(`fence_ruka`) (`fence_ruka` 죽음) · `data/maps/calledan.json:1494`
- 바꿈: 이름의 책 `fence_ruka` — 이름의 책에 적힘

## dead_fenel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel`) (조건 `act1_odric_blackmailed`; `fenel` 죽음) · `data/maps/amber_fields.json:611`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) (조건 (`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)); `fenel_last` 죽음) · `data/maps/calledan.json:1496`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) (조건 꺼짐(`fenel_vault_done`) 그리고 꺼짐(`lg_gate_up`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)); `fenel_vault` 죽음) · `data/maps/lightless_gaol.json:406`
- 바꿈: 대화 [fenel_note](../04_Dialogue_Database/fenel_note.md) — 자리 대화 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `fenel` — 이름의 책에 적힘

## dead_feran

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [페란](../03_NPC_Database/feran.md)(`feran`) (`feran` 죽음) · `data/maps/amber_fields.json:628`
- 바꿈: 이름의 책 `feran` — 이름의 책에 적힘

## dead_gaol_eight_done

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_gaol_eight/rest](../04_Dialogue_Database/dead_gaol_eight.md#node-rest) 「이제 쉬세요. 여덟 분 다.」 · `data/dialogues/dead_gaol_eight.json:25`
- 바꿈: 대화 [dead_gaol_eight](../04_Dialogue_Database/dead_gaol_eight.md) — 자리 대화 조건(꺼져 있어야 함)

## dead_gaol_eight_q0

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_gaol_eight/a0](../04_Dialogue_Database/dead_gaol_eight.md#node-a0) 「왜 감개를 돌리지 않았어요?」 (조건 꺼짐(`dead_gaol_eight_q0`)) · `data/dialogues/dead_gaol_eight.json:16`
- 바꿈: 대화 [dead_gaol_eight/ask](../04_Dialogue_Database/dead_gaol_eight.md#node-ask) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## dead_gaol_eight_q1

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_gaol_eight/a1](../04_Dialogue_Database/dead_gaol_eight.md#node-a1) 「이 물길은 어디로 나가요?」 (조건 꺼짐(`dead_gaol_eight_q1`)) · `data/dialogues/dead_gaol_eight.json:19`
- 바꿈: 대화 [dead_gaol_eight/ask](../04_Dialogue_Database/dead_gaol_eight.md#node-ask) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## dead_gaol_eight_q2

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_gaol_eight/a2](../04_Dialogue_Database/dead_gaol_eight.md#node-a2) 「밖에 전할 말이 있어요?」 (조건 꺼짐(`dead_gaol_eight_q2`)) · `data/dialogues/dead_gaol_eight.json:22`
- 바꿈: 대화 [dead_gaol_eight/ask](../04_Dialogue_Database/dead_gaol_eight.md#node-ask) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## dead_gav

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [문지기 수사 가브](../03_NPC_Database/gav.md)(`gav`) (조건 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`); `gav` 죽음) · `data/maps/noonhold.json:181`
- 바꿈: 이름의 책 `gav` — 이름의 책에 적힘

## dead_grushak

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) (`grushak` 죽음) · `data/maps/ashbrook_vale.json:82`
- 켬: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) (조건 `goblins_resettled` 그리고 꺼짐(`gw_grushak_guides`) 그리고 꺼짐(`dead_grushak`); `grushak` 죽음) · `data/maps/greyear_warren.json:27`
- 켬: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) (조건 `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`); `grushak_well` 죽음) · `data/maps/greyear_warren.json:40`
- 바꿈: 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) — 시작 노드 갈림(standoff)(꺼져 있어야 함)
- 바꿈: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) — 퀘스트 시작
- 바꿈: 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) — 퀘스트 단계 peace (완료)(꺼져 있어야 함)
- 바꿈: 이름의 책 `grushak` — 이름의 책에 적힘

## dead_hagen_rote

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: side_fight

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md)(`hagen_rote`) (조건 꺼짐(`db_hagen_done`); `hagen_rote` 죽음) · `data/maps/drowned_bells.json:129`
- 바꿈: 이름의 책 `hagen_rote` — 이름의 책에 적힘

## dead_halda

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [할다](../03_NPC_Database/halda.md)(`halda`) (조건 `act1_refugees_saved` 그리고 꺼짐(`bell_5`); `halda` 죽음) · `data/maps/amber_fields.json:573`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`halda`) (조건 `bell_5` 그리고 `act1_refugees_saved` 그리고 꺼짐(`dead_halda`); `halda` 죽음) · `data/maps/calledan.json:1495`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`inn_halda`) (조건 `act1_refugees_saved`; `inn_halda` 죽음) · `data/maps/calledan.json:470`
- 바꿈: 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`halda`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `halda` — 이름의 책에 적힘

## dead_hamon

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [쓰러진 상인 하몬](../03_NPC_Database/hamon.md)(`hamon`) (`hamon` 죽음) · `data/maps/ashbrook_vale.json:86`
- 바꿈: 이름의 책 `hamon` — 이름의 책에 적힘

## dead_harun_vell

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: side_fight

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) (조건 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`); `abbot_harun` 죽음) · `data/maps/noonhold.json:259`
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `harun_vell` — 이름의 책에 적힘

## dead_heart_warden

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: side_fight

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [별심장 파수](../03_NPC_Database/heart_warden.md)(`heart_warden`) (`heart_warden` 죽음) · `data/maps/starwreck.json:130`
- 바꾸는 것 없음

## dead_hesta_harn

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [헤스타 하른](../03_NPC_Database/hesta_harn.md)(`hesta`) (조건 꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`); `hesta` 죽음) · `data/maps/noonhold.json:26`
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [헤스타 하른](../03_NPC_Database/hesta_harn.md)(`hesta`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 dead_hesta (실패)
- 바꿈: 이름의 책 `hesta_harn` — 이름의 책에 적힘

## dead_hollow_boss

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, x_erase

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [이야기꾼 니브](../03_NPC_Database/hollow_boss.md)(`hollow_boss`) (`hollow_boss` 죽음) · `data/maps/ashbrook_vale.json:93`
- 바꿈: 이름의 책 `hollow_boss` — 이름의 책에 적힘

## dead_ida

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [과부 이다](../03_NPC_Database/ida.md)(`ida`) (조건 `act1_refugees_saved`; `ida` 죽음) · `data/maps/amber_fields.json:575`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [과부 이다](../03_NPC_Database/ida.md)(`ida`) (`ida` 죽음) · `data/maps/vartan_march.json:308`
- 바꿈: 이름의 책 `ida` — 이름의 책에 적힘

## dead_iren

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: dead

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren_foe`) (조건 `iren_fought_last`; `iren_foe` 죽음) · `data/maps/gnomon.json:1232`
- 바꾸는 것 없음

## dead_isern

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) (조건 꺼짐(`isern_recruited`) 그리고 꺼짐(`isern_at_wagon`); `isern` 죽음) · `data/maps/ashbrook_vale.json:81`
- 바꿈: [언덕길](../02_World_and_Maps/ember_road.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_kas

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)(`kas`) (조건 꺼짐(`seventh_anchor_cut`); `kas` 죽음) · `data/maps/seventh_gate.json:392`
- 바꿈: 이름의 책 `kas` — 이름의 책에 적힘

## dead_keeper_first

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, x_erase

- 켬: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [첫째의 석상](../03_NPC_Database/keeper_first.md)(`keeper_first`) (조건 (`garden_awake` 또는 `dead_keeper_first`); `keeper_first` 죽음) · `data/maps/amber_garden.json:229`
- 바꿈: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [첫째의 석상](../03_NPC_Database/keeper_first.md)(`keeper_first`) — 인물·적 등장 조건
- 바꿈: [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_first` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)

## dead_keeper_grandson

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, x_erase

- 켬: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [손자의 석상](../03_NPC_Database/keeper_grandson.md)(`keeper_grandson`) (조건 (`garden_awake` 또는 `dead_keeper_grandson`); `keeper_grandson` 죽음) · `data/maps/amber_garden.json:307`
- 바꿈: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [손자의 석상](../03_NPC_Database/keeper_grandson.md)(`keeper_grandson`) — 인물·적 등장 조건
- 바꿈: [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_grandson` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)

## dead_keeper_lisea

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, x_erase

- 켬: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [왕비의 석상](../03_NPC_Database/keeper_lisea.md)(`keeper_lisea`) (조건 (`garden_awake` 또는 `dead_keeper_lisea`); `keeper_lisea` 죽음) · `data/maps/amber_garden.json:203`
- 바꿈: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [왕비의 석상](../03_NPC_Database/keeper_lisea.md)(`keeper_lisea`) — 인물·적 등장 조건
- 바꿈: [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_lisea` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)

## dead_keeper_second

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, x_erase

- 켬: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [둘째의 석상](../03_NPC_Database/keeper_second.md)(`keeper_second`) (조건 (`garden_awake` 또는 `dead_keeper_second`); `keeper_second` 죽음) · `data/maps/amber_garden.json:255`
- 바꿈: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [둘째의 석상](../03_NPC_Database/keeper_second.md)(`keeper_second`) — 인물·적 등장 조건
- 바꿈: [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_second` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)

## dead_keeper_teacher

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, x_erase

- 켬: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [스승의 석상](../03_NPC_Database/keeper_teacher.md)(`keeper_teacher`) (조건 (`garden_awake` 또는 `dead_keeper_teacher`); `keeper_teacher` 죽음) · `data/maps/amber_garden.json:333`
- 바꿈: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [스승의 석상](../03_NPC_Database/keeper_teacher.md)(`keeper_teacher`) — 인물·적 등장 조건
- 바꿈: [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_teacher` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)

## dead_keeper_third

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, x_erase

- 켬: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [셋째의 석상](../03_NPC_Database/keeper_third.md)(`keeper_third`) (조건 (`garden_awake` 또는 `dead_keeper_third`); `keeper_third` 죽음) · `data/maps/amber_garden.json:281`
- 바꿈: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [셋째의 석상](../03_NPC_Database/keeper_third.md)(`keeper_third`) — 인물·적 등장 조건
- 바꿈: [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_third` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)

## dead_lamplighter

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: alt, dead, fight, min_fight, side_fight, x_erase

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md)(`lamplighter`) (`lamplighter` 죽음) · `data/maps/calledan.json:1466`
- 바꿈: 이름의 책 `lamplighter` — 이름의 책에 적힘
- 바꿈: 코드 `brand` — 맡긴 눈을 돌려받는 조건

## dead_lasko_dunn

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md)(`lasko`) (조건 꺼짐(`dead_lasko_dunn`); `lasko` 죽음) · `data/maps/drowned_bells.json:106`
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md)(`lasko`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lasko_dunn` — 이름의 책에 적힘

## dead_lg_bask

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask`) (조건 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`); `bask` 죽음) · `data/maps/lightless_gaol.json:346`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`) (조건 `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_bask`); `bask_chase` 죽음) · `data/maps/lightless_gaol.json:367`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lg_bask` — 이름의 책에 적힘

## dead_lg_dorna

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`lg_face_dorna`) (조건 `lg_home` 그리고 `lg_free_dorna`; `lg_face_dorna` 죽음) · `data/maps/calledan.json:1490`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna`) (조건 꺼짐(`lg_free_dorna`) 그리고 꺼짐(`dead_lg_dorna`); `dorna` 죽음) · `data/maps/lightless_gaol.json:117`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna_wait`) (조건 `lg_free_dorna` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_dorna`); `dorna_wait` 죽음) · `data/maps/lightless_gaol.json:130`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lg_dorna` — 이름의 책에 적힘

## dead_lg_havel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) (조건 `lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`); `lg_face_havel` 죽음) · `data/maps/calledan.json:1487`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel`) (조건 꺼짐(`lg_free_havel`) 그리고 꺼짐(`dead_lg_havel`); `havel` 죽음) · `data/maps/lightless_gaol.json:26`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel_wait`) (조건 `lg_free_havel` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_havel`); `havel_wait` 죽음) · `data/maps/lightless_gaol.json:169`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lg_havel` — 이름의 책에 적힘

## dead_lg_miro

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`lg_face_miro`) (조건 `lg_home` 그리고 `lg_free_miro`; `lg_face_miro` 죽음) · `data/maps/calledan.json:1489`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro`) (조건 꺼짐(`lg_free_miro`) 그리고 꺼짐(`dead_lg_miro`); `miro` 죽음) · `data/maps/lightless_gaol.json:91`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro_wait`) (조건 `lg_free_miro` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_miro`); `miro_wait` 죽음) · `data/maps/lightless_gaol.json:104`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lg_miro` — 이름의 책에 적힘

## dead_lg_pavel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) (조건 `lg_home` 그리고 `lg_free_pavel` 그리고 `lg_pavel_turned`; `lg_face_pavel` 죽음) · `data/maps/calledan.json:1492`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel`) (조건 꺼짐(`lg_free_pavel`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_pavel`); `pavel` 죽음) · `data/maps/lightless_gaol.json:65`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel_wait`) (조건 `lg_free_pavel` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_pavel`); `pavel_wait` 죽음) · `data/maps/lightless_gaol.json:78`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lg_pavel` — 이름의 책에 적힘

## dead_lg_roen

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) (조건 `lg_home` 그리고 `lg_judge_free`; `lg_face_roen` 죽음) · `data/maps/calledan.json:1493`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen`) (조건 꺼짐(`lg_judge_free`) 그리고 꺼짐(`dead_lg_roen`); `roen` 죽음) · `data/maps/lightless_gaol.json:182`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`) (조건 `lg_judge_free` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_roen`); `roen_wait` 죽음) · `data/maps/lightless_gaol.json:195`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lg_roen` — 이름의 책에 적힘

## dead_lg_siena

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`lg_face_siena`) (조건 `lg_home` 그리고 `lg_free_siena`; `lg_face_siena` 죽음) · `data/maps/calledan.json:1488`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena`) (조건 꺼짐(`lg_free_siena`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_siena`); `siena` 죽음) · `data/maps/lightless_gaol.json:39`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena_wait`) (조건 `lg_free_siena` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_siena`); `siena_wait` 죽음) · `data/maps/lightless_gaol.json:52`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lg_siena` — 이름의 책에 적힘

## dead_lg_taul

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) (조건 꺼짐(`lg_taul_oath`) 그리고 꺼짐(`lg_taul_wild`) 그리고 꺼짐(`lg_taul_ended`) 그리고 꺼짐(`dead_lg_taul`); `taul` 죽음) · `data/maps/lightless_gaol.json:208`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`) (조건 `lg_taul_oath` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`); `taul_ally` 죽음) · `data/maps/lightless_gaol.json:220`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) (조건 `lg_taul_wild` 그리고 `lg_gate_up` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`); `taul_wild` 죽음) · `data/maps/lightless_gaol.json:232`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lg_taul` — 이름의 책에 적힘

## dead_lg_vera

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`) (조건 `lg_home` 그리고 `lg_free_vera` 그리고 꺼짐(`lg_fled`); `lg_face_vera` 죽음) · `data/maps/calledan.json:1491`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera`) (조건 꺼짐(`lg_free_vera`) 그리고 `lg_water_dry` 그리고 꺼짐(`dead_lg_vera`); `vera` 죽음) · `data/maps/lightless_gaol.json:143`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera_wait`) (조건 `lg_free_vera` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_vera`); `vera_wait` 죽음) · `data/maps/lightless_gaol.json:156`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lg_vera` — 이름의 책에 적힘

## dead_madi

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [유리 줍는 마디](../03_NPC_Database/madi.md)(`madi`) (조건 꺼짐(`dead_madi`); `madi` 죽음) · `data/maps/starwreck.json:48`
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [유리 줍는 마디](../03_NPC_Database/madi.md)(`madi`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `madi` — 이름의 책에 적힘

## dead_maren

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md)의 [마렌](../03_NPC_Database/maren.md)(`maren`) (조건 꺼짐(`maren_freed`); `maren` 죽음) · `data/maps/gnomon.json:837`
- 바꿈: 이름의 책 `maren` — 이름의 책에 적힘

## dead_marok

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok`) (`marok` 죽음) · `data/maps/amber_fields.json:583`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) (조건 `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`); `marok_square` 죽음) · `data/maps/calledan.json:1438`
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [camp_sayra_act3/spread](../04_Dialogue_Database/camp_sayra_act3.md#node-spread) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [camp_sayra_act3/spread](../04_Dialogue_Database/camp_sayra_act3.md#node-spread) 선택지 2 — 선택지 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 end_marok_dead (완료)
- 바꿈: 이름의 책 `marok` — 이름의 책에 적힘

## dead_mio

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오](../03_NPC_Database/mio.md)(`mio`) (조건 `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`); `mio` 죽음) · `data/maps/amber_fields.json:653`
- 바꿈: 이름의 책 `mio` — 이름의 책에 적힘

## dead_mio_mother

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)(`mio_mother`) (조건 `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`); `mio_mother` 죽음) · `data/maps/amber_fields.json:652`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)(`mio_mother`) (`mio_mother` 죽음) · `data/maps/vartan_march.json:319`
- 바꿈: 이름의 책 `mio_mother` — 이름의 책에 적힘

## dead_mother_cap

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [어미버섯](../03_NPC_Database/mother_cap.md)(`mother_cap`) (조건 꺼짐(`gw_mother_asleep`); `mother_cap` 죽음) · `data/maps/greyear_warren.json:15`
- 바꿈: 이름의 책 `mother_cap` — 이름의 책에 적힘

## dead_nh_gert

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert`) (조건 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_gert`); `gert` 죽음) · `data/maps/noonhold.json:39`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) (조건 `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_gert`); `gert_back` 죽음) · `data/maps/noonhold.json:52`
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `nh_gert` — 이름의 책에 적힘

## dead_nh_nona

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona`) (조건 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_nona`); `nona` 죽음) · `data/maps/noonhold.json:65`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) (조건 `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_nona`); `nona_back` 죽음) · `data/maps/noonhold.json:78`
- 바꿈: 대화 [nh_yuni/eaves](../04_Dialogue_Database/nh_yuni.md#node-eaves) 선택지 2 — 선택지 조건
- 바꿈: 대화 [nh_yuni/eaves2](../04_Dialogue_Database/nh_yuni.md#node-eaves2) 선택지 2 — 선택지 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `nh_nona` — 이름의 책에 적힘

## dead_nh_yuni

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_mill`) (조건 `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`); `yuni_mill` 죽음) · `data/maps/amber_fields.json:651`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_eaves`) (조건 `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`); `yuni_eaves` 죽음) · `data/maps/noonhold.json:104`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_cell`) (조건 꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`); `yuni_cell` 죽음) · `data/maps/noonhold.json:117`
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_mill`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_eaves`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_cell`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `nh_yuni` — 이름의 책에 적힘

## dead_oda_belm

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [촌장 오다 벨름](../03_NPC_Database/oda_belm.md)(`oda`) (조건 꺼짐(`db_oda_left`) 그리고 꺼짐(`dead_oda_belm`); `oda` 죽음) · `data/maps/drowned_bells.json:29`
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [촌장 오다 벨름](../03_NPC_Database/oda_belm.md)(`oda`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 dead_oda (실패)
- 바꿈: 이름의 책 `oda_belm` — 이름의 책에 적힘

## dead_odric

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) (조건 꺼짐(`dead_odric`); `odric` 죽음) · `data/maps/calledan.json:1471`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) (조건 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`); `odric` 죽음) · `data/maps/vartan_march.json:403`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `odric` — 이름의 책에 적힘

## dead_orel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`) (조건 `act1_refugees_given` 그리고 꺼짐(`dead_orel`); `orel` 죽음) · `data/maps/amber_fields.json:580`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`inn_orel`) (조건 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`dead_orel`); `inn_orel` 죽음) · `data/maps/calledan.json:481`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`) (`orel` 죽음) · `data/maps/vartan_march.json:347`
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`inn_orel`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md)(`inn_keeper_other`) — 인물·적 등장 조건
- 바꿈: 이름의 책 `orel` — 이름의 책에 적힘

## dead_orven

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [여인숙 주인 오르벤](../03_NPC_Database/orven.md)(`orven`) (`orven` 죽음) · `data/maps/lent_market.json:56`
- 바꿈: 이름의 책 `orven` — 이름의 책에 적힘

## dead_ose

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 오세](../03_NPC_Database/ose.md)(`ose`) (조건 `act1_refugees_saved`; `ose` 죽음) · `data/maps/amber_fields.json:574`
- 바꿈: 이름의 책 `ose` — 이름의 책에 적힘

## dead_osrel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, solo, x_erase

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [부원장 오스렐](../03_NPC_Database/osrel.md)(`osrel_square`) (조건 꺼짐(`dead_osrel`) 그리고 꺼짐(`square_blocked`); `osrel_square` 죽음) · `data/maps/calledan.json:1445`
- 켬: [옛 천문관](../02_World_and_Maps/old_observatory.md)의 [부원장 오스렐](../03_NPC_Database/osrel.md)(`osrel`) (`osrel` 죽음) · `data/maps/old_observatory.json:431`
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [osrel](../04_Dialogue_Database/osrel.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [부원장 오스렐](../03_NPC_Database/osrel.md)(`osrel_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `osrel` — 이름의 책에 적힘

## dead_per_neighbor

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [이웃 마타](../03_NPC_Database/per_neighbor.md)(`per_neighbor`) (조건 `met_rowena` 그리고 꺼짐(`per_in_camp`); `per_neighbor` 죽음) · `data/maps/amber_fields.json:579`
- 바꿈: 이름의 책 `per_neighbor` — 이름의 책에 적힘

## dead_pib

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib`) (조건 꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`); `pib` 죽음) · `data/maps/greyear_warren.json:53`
- 켬: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib_well`) (조건 `gw_kids_moved` 그리고 꺼짐(`dead_pib`); `pib_well` 죽음) · `data/maps/greyear_warren.json:66`
- 바꿈: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib_well`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `pib` — 이름의 책에 적힘

## dead_pim

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`) (조건 꺼짐(`db_hagen_done`) 그리고 꺼짐(`dead_pim`); `pim` 죽음) · `data/maps/drowned_bells.json:43`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) (조건 `db_hagen_done` 그리고 꺼짐(`db_bell_right`) 그리고 꺼짐(`db_bell_broken`) 그리고 꺼짐(`db_bell_sold`) 그리고 꺼짐(`dead_pim`); `pim_pit` 죽음) · `data/maps/drowned_bells.json:56`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`) (조건 (`db_bell_right` 또는 `db_bell_broken`) 그리고 꺼짐(`dead_pim`); `pim_after` 죽음) · `data/maps/drowned_bells.json:69`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_runner`) (조건 `db_pim_leaves` 그리고 꺼짐(`dead_pim`); `pim_runner` 죽음) · `data/maps/lent_market.json:95`
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_runner`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `pim` — 이름의 책에 적힘

## dead_renna

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna_asks`) (조건 `db_oda_covered` 그리고 꺼짐(`renna_answered`) 그리고 꺼짐(`dead_renna`); `renna_asks` 죽음) · `data/maps/calledan.json:1497`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna`) (조건 꺼짐(`db_bell_sold`); `renna` 죽음) · `data/maps/drowned_bells.json:41`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna`) (조건 꺼짐(`db_bell_sold`); `renna` 죽음(death_flags)) · `data/maps/drowned_bells.json:41`
- 바꿈: 대화 [db_pim/greet](../04_Dialogue_Database/db_pim.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna_asks`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `renna` — 이름의 책에 적힘

## dead_rowena

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [로웨나 마르로우](../03_NPC_Database/rowena.md)(`rowena`) (`rowena` 죽음) · `data/maps/amber_fields.json:604`
- 바꿈: 이름의 책 `rowena` — 이름의 책에 적힘

## dead_rr_ashcloak_0

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`) (조건 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`); `rr_ashcloak_0` 죽음) · `data/maps/amber_fields.json:634`
- 바꾸는 것 없음

## dead_rr_hound_0

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_0.md)(`rr_hound_0`) (조건 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`ashcloak_slain`); `rr_hound_0` 죽음) · `data/maps/amber_fields.json:640`
- 바꾸는 것 없음

## dead_rr_hound_late_0

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md)(`rr_hound_late_0`) (조건 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 `ashcloak_slain` 그리고 (`seen_ashcloak_hunt` 또는 `marok_forgave`); `rr_hound_late_0` 죽음) · `data/maps/amber_fields.json:643`
- 바꾸는 것 없음

## dead_rr_house_0

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 물든 마법사](../03_NPC_Database/rr_house_0.md)(`rr_house_0`) (조건 `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`); `rr_house_0` 죽음) · `data/maps/amber_fields.json:629`
- 바꾸는 것 없음

## dead_ruka

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [루카](../03_NPC_Database/fence_ruka.md)(`fence_ruka`) (`fence_ruka` 죽음(death_flags)) · `data/maps/calledan.json:1494`
- 바꾸는 것 없음

## dead_salome

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [조합장 살로메 바인](../03_NPC_Database/salome.md)(`salome`) (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`); `salome` 죽음) · `data/maps/lent_market.json:29`
- 바꿈: 이름의 책 `salome` — 이름의 책에 적힘

## dead_sayra

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra_foe`) (조건 `sayra_fought_last`; `sayra_foe` 죽음) · `data/maps/gnomon.json:1233`
- 바꾸는 것 없음

## dead_serei

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: black, dead, fight, leave, talk, x_erase

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) (조건 (`house_protected` 또는 `house_seized`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`); `serei_square` 죽음) · `data/maps/calledan.json:1442`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`block_serei`) (조건 `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` 그리고 꺼짐(`dead_serei`); `block_serei` 죽음) · `data/maps/calledan.json:1452`
- 켬: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei`) (조건 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`); `serei` 죽음) · `data/maps/house_of_evening.json:412`
- 켬: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_below`) (조건 `serei_went_down` 그리고 꺼짐(`dead_serei`); `serei_below` 죽음) · `data/maps/house_of_evening.json:423`
- 켬: [올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei`) (조건 `serei_met_bruna` 그리고 꺼짐(`dead_serei`); `serei` 죽음) · `data/maps/olune_sanctum.json:876`
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`block_serei`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_below`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 end_serei_dead (완료)
- 바꿈: 이름의 책 `serei` — 이름의 책에 적힘

## dead_tc_corin

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [들보에 깔린 남자](../03_NPC_Database/tc_corin.md)(`corin`) (조건 꺼짐(`tc_freed_corin`) 그리고 꺼짐(`dead_tc_corin`); `corin` 죽음) · `data/maps/tithe_cells.json:78`
- 바꿈: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [들보에 깔린 남자](../03_NPC_Database/tc_corin.md)(`corin`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_teven

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)(`teven`) (조건 꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`); `teven` 죽음) · `data/maps/calledan.json:810`
- 바꿈: 퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) — 퀘스트 단계 end_teven_dead (완료)
- 바꿈: 종 `bell_4` — 종소식 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `teven` — 이름의 책에 적힘

## dead_tis

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) (조건 꺼짐(`tis_fled_toll`) 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`tis_at_march`); `tis` 죽음) · `data/maps/ashbrook_vale.json:101`
- 켬: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) (`tis` 죽음) · `data/maps/tithe_cells.json:14`
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_torvan

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) (조건 꺼짐(`torvan_recruited`) 그리고 꺼짐(`torvan_at_march`); `torvan` 죽음) · `data/maps/ashbrook_vale.json:80`
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_tower_captain

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, x_erase

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [두목 하르트 벤](../03_NPC_Database/tower_captain.md)(`tower_captain`) (`tower_captain` 죽음) · `data/maps/ashbrook_vale.json:96`
- 바꿈: 이름의 책 `tower_captain` — 이름의 책에 적힘

## dead_trapper_done

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_trapper/rest](../04_Dialogue_Database/dead_trapper.md#node-rest) 「조심할게요. 이제 쉬세요.」 · `data/dialogues/dead_trapper.json:25`
- 바꿈: 대화 [dead_trapper](../04_Dialogue_Database/dead_trapper.md) — 자리 대화 조건(꺼져 있어야 함)

## dead_trapper_q0

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_trapper/a0](../04_Dialogue_Database/dead_trapper.md#node-a0) 「덫은 어디에 묻었어요?」 (조건 꺼짐(`dead_trapper_q0`)) · `data/dialogues/dead_trapper.json:16`
- 바꿈: 대화 [dead_trapper/ask](../04_Dialogue_Database/dead_trapper.md#node-ask) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## dead_trapper_q1

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_trapper/a1](../04_Dialogue_Database/dead_trapper.md#node-a1) 「짐은 어디 있어요?」 (조건 꺼짐(`dead_trapper_q1`)) · `data/dialogues/dead_trapper.json:19`
- 바꿈: 대화 [dead_trapper/ask](../04_Dialogue_Database/dead_trapper.md#node-ask) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## dead_trapper_q2

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_trapper/a2](../04_Dialogue_Database/dead_trapper.md#node-a2) 「거미가 왜 당신을 안 먹었어요?」 (조건 꺼짐(`dead_trapper_q2`)) · `data/dialogues/dead_trapper.json:22`
- 바꿈: 대화 [dead_trapper/ask](../04_Dialogue_Database/dead_trapper.md#node-ask) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## dead_trick

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)(`trick`) (조건 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`); `trick` 죽음) · `data/maps/lent_market.json:57`
- 바꿈: 이름의 책 `trick` — 이름의 책에 적힘

## dead_vello

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [저울지기 벨로](../03_NPC_Database/vello.md)(`vello`) (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`); `vello` 죽음) · `data/maps/lent_market.json:28`
- 바꿈: 이름의 책 `vello` — 이름의 책에 적힘

## dead_vesperon

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, leave, min_fight, side_fight

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md)의 [베스페론](../03_NPC_Database/vesperon.md)(`vesperon`) (`vesperon` 죽음) · `data/maps/gnomon.json:1221`
- 바꿈: 이름의 책 `vesperon` — 이름의 책에 적힘

## dead_wet_walker_done

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_wet_walker/rest](../04_Dialogue_Database/dead_wet_walker.md#node-rest) 「그만 올라와도 돼요. 이제 쉬세요.」 · `data/dialogues/dead_wet_walker.json:25`
- 바꿈: 대화 [dead_wet_walker](../04_Dialogue_Database/dead_wet_walker.md) — 자리 대화 조건(꺼져 있어야 함)

## dead_wet_walker_q0

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_wet_walker/a0](../04_Dialogue_Database/dead_wet_walker.md#node-a0) 「왜 물에서 걸어 나왔어요?」 (조건 꺼짐(`dead_wet_walker_q0`)) · `data/dialogues/dead_wet_walker.json:16`
- 바꿈: 대화 [dead_wet_walker/ask](../04_Dialogue_Database/dead_wet_walker.md#node-ask) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## dead_wet_walker_q1

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_wet_walker/a1](../04_Dialogue_Database/dead_wet_walker.md#node-a1) 「수문은 누가 닫았어요?」 (조건 꺼짐(`dead_wet_walker_q1`)) · `data/dialogues/dead_wet_walker.json:19`
- 바꿈: 대화 [dead_wet_walker/ask](../04_Dialogue_Database/dead_wet_walker.md#node-ask) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## dead_wet_walker_q2

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dead_wet_walker/a2](../04_Dialogue_Database/dead_wet_walker.md#node-a2) 「종은 어떻게 멈춰요?」 (조건 꺼짐(`dead_wet_walker_q2`)) · `data/dialogues/dead_wet_walker.json:22`
- 바꿈: 대화 [dead_wet_walker/ask](../04_Dialogue_Database/dead_wet_walker.md#node-ask) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## dead_yol_harn

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_eaves`) (조건 `nh_yol_free` 그리고 꺼짐(`dead_yol_harn`); `yol_eaves` 죽음) · `data/maps/noonhold.json:91`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_cell`) (조건 꺼짐(`nh_yol_free`) 그리고 꺼짐(`nh_yol_burned`) 그리고 꺼짐(`dead_yol_harn`); `yol_cell` 죽음) · `data/maps/noonhold.json:130`
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_eaves`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_cell`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `yol_harn` — 이름의 책에 적힘

## dead_yug

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [시계지기 유그](../03_NPC_Database/yug.md)(`yug`) (조건 꺼짐(`dead_yug`); `yug` 죽음) · `data/maps/starwreck.json:24`
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [시계지기 유그](../03_NPC_Database/yug.md)(`yug`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `yug` — 이름의 책에 적힘

## dead_yus

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) (조건 `lm_dariya_free` 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_yus`); `yus_well` 죽음) · `data/maps/lent_market.json:44`
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `yus` — 이름의 책에 적힘

## debt_forged

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [debt_collector/forged](../04_Dialogue_Database/debt_collector.md#node-forged) 「여기 영수증이에요. 영주가 벌써 치렀어요.」 (기만(매력) DC 15 성공) · `data/dialogues/debt_collector.json:105`
- 바꿈: 대화 [debt_collector](../04_Dialogue_Database/debt_collector.md) — 시작 노드 갈림(settled)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md) — 퀘스트 단계 forged (완료)

## debt_shifted_to_odric

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [debt_collector/odric](../04_Dialogue_Database/debt_collector.md#node-odric) 「빚은 영주가 졌잖아요. 서명한 사람한테 가서 받아요.」 (설득(매력) DC 16 성공) · `data/dialogues/debt_collector.json:88`
- 바꿈: 대화 [debt_collector](../04_Dialogue_Database/debt_collector.md) — 시작 노드 갈림(settled)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md) — 퀘스트 단계 odric (완료)

## den_pup_known

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [beast_farm_wolves/leave](../04_Dialogue_Database/beast_farm_wolves.md#node-leave) 「아니. 북쪽 강가에 빈 굴이 있어. 거긴 사람이 안 가.」 (조건 `animals`) · `data/dialogues/beast_farm_wolves.json:22`
- 바꿈: 대화 [beast_den_alpha/greet](../04_Dialogue_Database/beast_den_alpha.md#node-greet) 선택지 1 — 선택지 조건

## den_pup_promise

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [beast_den_alpha/heart](../04_Dialogue_Database/beast_den_alpha.md#node-heart) 「(새끼의 가슴에 손을 대 보게 해 달라고 한다)」 (의학(지혜) DC 13 성공) · `data/dialogues/beast_den_alpha.json:22`
- 켬: 대화 [beast_den_alpha/wait](../04_Dialogue_Database/beast_den_alpha.md#node-wait) 「해가 지면 깨어날지도 몰라. 우리가 그걸 하러 가는 길이야.」 (조건 `animals`) · `data/dialogues/beast_den_alpha.json:23`
- 바꿈: 에필로그 `regions/den_pup` — 에필로그 장면

## den_wolves_spared

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [beast_den_alpha/told](../04_Dialogue_Database/beast_den_alpha.md#node-told) 「골짜기의 늑대가 말했어. 여기 안 깬 아이가 있다고.」 (조건 `den_pup_known`) · `data/dialogues/beast_den_alpha.json:17`
- 켬: 대화 [beast_den_alpha/heart](../04_Dialogue_Database/beast_den_alpha.md#node-heart) 「(새끼의 가슴에 손을 대 보게 해 달라고 한다)」 (의학(지혜) DC 13 성공) · `data/dialogues/beast_den_alpha.json:22`
- 켬: 대화 [beast_den_alpha/wait](../04_Dialogue_Database/beast_den_alpha.md#node-wait) 「해가 지면 깨어날지도 몰라. 우리가 그걸 하러 가는 길이야.」 (조건 `animals`) · `data/dialogues/beast_den_alpha.json:23`
- 켬: 대화 [beast_den_alpha/let](../04_Dialogue_Database/beast_den_alpha.md#node-let) 「(천천히 뒤로 물러나 앉는다)」 (동물 조련(지혜) DC 14 성공) · `data/dialogues/beast_den_alpha.json:24`
- 바꾸는 것 없음

## disguised

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 코드 `disguised` (주문 효과) · `scripts/rules/effects/disguise.gd:19`
- 바꾸는 것 없음

## dream1_seen

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [dream_garden_1/accept](../04_Dialogue_Database/dream_garden_1.md#node-accept) 「(손을 잡는다) 어떻게 쓰는 건지 알려 주세요.」 · `data/dialogues/dream_garden_1.json:167`
- 켬: 대화 [dream_garden_1/refuse](../04_Dialogue_Database/dream_garden_1.md#node-refuse) 「(손을 뺀다) 내 것도 아닌 힘은 됐어요.」 · `data/dialogues/dream_garden_1.json:185`
- 바꿈: 대화 [dream_garden_1](../04_Dialogue_Database/dream_garden_1.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 dream
- 바꿈: 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 시작

## dream2_seen

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [eve_of_border/dream](../04_Dialogue_Database/eve_of_border.md#node-dream) 「(그냥 눈을 감는다)」 · `data/dialogues/eve_of_border.json:143`
- 바꿈: 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 seven

## dream3_seen

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [dream_garden_3/greet](../04_Dialogue_Database/dream_garden_3.md#node-greet) · `data/dialogues/dream_garden_3.json:21`
- 바꿈: 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md) 맵 이동 → 호박 정원 — 맵 이동 칸 조건
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md) 맵 변화 `dream3_seen` — 맵 변화: mark
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md) 화면 `story0` — 바닥 이야기 장면이 나타남
- 바꿈: 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 summon

## dream4_seen

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [dream_garden_4/gift](../04_Dialogue_Database/dream_garden_4.md#node-gift) 「이번엔 무슨 선물인데요?」 · `data/dialogues/dream_garden_4.json:44`
- 바꿈: 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [dream_garden_4](../04_Dialogue_Database/dream_garden_4.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 last

## dream_old_man_sad

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dream_garden_1/greet](../04_Dialogue_Database/dream_garden_1.md#node-greet) · `data/dialogues/dream_garden_1.json:26`
- 바꿈: 대화 [dream_garden_1/greet](../04_Dialogue_Database/dream_garden_1.md#node-greet) 선택지 4 — 선택지 조건

## ember_warned

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [kiln_couple/bowls](../04_Dialogue_Database/kiln_couple.md#node-bowls) 「사발이 일곱 개예요. 두 분인데.」 (통찰(지혜) DC 12 성공) · `data/dialogues/kiln_couple.json:95`
- 바꾸는 것 없음

## evening_lamp_broken

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight

- 켬: 대화 [abbess_serei/freed_fight](../04_Dialogue_Database/abbess_serei.md#node-freed_fight) 「(저녁 등불을 깬다)」 (조건 꺼짐(`evening_lamp_broken`)) · `data/dialogues/abbess_serei.json:54`
- 켬: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 물체·장치 `evening_lamp` (물체 부숨) · `data/maps/house_of_evening.json:1348`
- 바꿈: 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(lamp_broken)
- 바꿈: 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 6 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [늘어진 그림자](../03_NPC_Database/_groups.md#house_of_eveninglong_shadow_0)(`long_shadow_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [늘어진 그림자](../03_NPC_Database/_groups.md#house_of_eveninglong_shadow_0)(`long_shadow_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [늘어진 그림자](../03_NPC_Database/_groups.md#house_of_eveninglong_shadow_0)(`long_shadow_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 맵 변화 `evening_lamp_broken` — 맵 변화: break
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mood5` — 빛과 색이 바뀜(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `story5` — 바닥 이야기 장면이 나타남
- 바꿈: 컷신 `evening_shelter`([저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)) — 컷신 조건(꺼져 있어야 함)
- 바꿈: 사건 장부 `d_evening_lamp_broken` — 사건 장부

## eye_lent

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 코드 `brand` (대화 효과 brand/lend_player·lend_ally) · `scripts/rules/brand.gd:110`
- 끔: 코드 `brand` (눈을 돌려받음) · `scripts/rules/brand.gd:119`
- 바꿈: 대화 [camp_leonic_act2/greet](../04_Dialogue_Database/camp_leonic_act2.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [lamplighter_bells/deal](../04_Dialogue_Database/lamplighter_bells.md#node-deal) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lamplighter_bells/deal](../04_Dialogue_Database/lamplighter_bells.md#node-deal) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lamplighter_bells/deal](../04_Dialogue_Database/lamplighter_bells.md#node-deal) 선택지 3 — 선택지 조건

## eye_returned

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 코드 `brand` (대화 효과 brand/return 또는 점등인이 죽음) · `scripts/rules/brand.gd:118`
- 바꾸는 것 없음

## farm_cellar_known

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 농가 지하실 입구 `farm_cellar` (살펴보기 성공) · `data/maps/ashbrook_vale.json:996`
- 바꾸는 것 없음

## fears_captain

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [bandit_toll/greet](../04_Dialogue_Database/bandit_toll.md#node-greet) · `data/dialogues/bandit_toll.json:10`
- 바꿈: 대화 [bandit_toll/greet](../04_Dialogue_Database/bandit_toll.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [bandit_toll/greet](../04_Dialogue_Database/bandit_toll.md#node-greet) 선택지 3 — 선택지 조건

## fenel_beaten

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [fenel_vault/beaten](../04_Dialogue_Database/fenel_vault.md#node-beaten) 「(문을 먼저 막는다)」 (운동(근력) DC 13 성공) · `data/dialogues/fenel_vault.json:225`
- 바꿈: 대화 [fenel_last/king](../04_Dialogue_Database/fenel_last.md#node-king) 선택지 2 — 선택지 조건

## fenel_closed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [fenel_last/woke](../04_Dialogue_Database/fenel_last.md#node-woke) 「첫 줄 사람들, 깨어났어요. 장부엔 아직 안 적혔겠지만.」 (조건 `house_kept_freed`) · `data/dialogues/fenel_last.json:121`
- 켬: 대화 [fenel_last/named](../04_Dialogue_Database/fenel_last.md#node-named) 「그 줄에 이름을 적어요. 당신 손으로.」 · `data/dialogues/fenel_last.json:147`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건(꺼져 있어야 함)

## fenel_found_line

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [fenel_vault/found](../04_Dialogue_Database/fenel_vault.md#node-found) 「(어깨 너머로 읽는다) 남는 하나 옆에 글씨가 달라요. 나중에 끼워 넣은 줄이에요.」 (조건 `fenel_seeks_self`; 조사(지능) DC 13 성공) · `data/dialogues/fenel_vault.json:145`
- 바꾸는 것 없음

## fenel_ledger_given

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [fenel_last/woke](../04_Dialogue_Database/fenel_last.md#node-woke) 「첫 줄 사람들, 깨어났어요. 장부엔 아직 안 적혔겠지만.」 (조건 `house_kept_freed`) · `data/dialogues/fenel_last.json:117`
- 켬: 대화 [fenel_last/named](../04_Dialogue_Database/fenel_last.md#node-named) 「그 줄에 이름을 적어요. 당신 손으로.」 · `data/dialogues/fenel_last.json:143`
- 켬: 대화 [fenel_last/king_yes](../04_Dialogue_Database/fenel_last.md#node-king_yes) 「맞아요. 전부 맞아요. 그게 문제예요.」 · `data/dialogues/fenel_last.json:214`
- 바꿈: 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 5 — 선택지 조건

## fenel_left

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [fenel_vault/slip](../04_Dialogue_Database/fenel_vault.md#node-slip) 「(문을 먼저 막는다)」 (운동(근력) DC 13 실패) · `data/dialogues/fenel_vault.json:247`
- 바꾸는 것 없음

## fenel_mother_woke

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [fenel_last/woke](../04_Dialogue_Database/fenel_last.md#node-woke) 「첫 줄 사람들, 깨어났어요. 장부엔 아직 안 적혔겠지만.」 (조건 `house_kept_freed`) · `data/dialogues/fenel_last.json:113`
- 바꿈: 에필로그 `byroads/fenel_mother` — 에필로그 장면

## fenel_named

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [fenel_last/woke](../04_Dialogue_Database/fenel_last.md#node-woke) 「첫 줄 사람들, 깨어났어요. 장부엔 아직 안 적혔겠지만.」 (조건 `house_kept_freed`) · `data/dialogues/fenel_last.json:109`
- 켬: 대화 [fenel_last/named](../04_Dialogue_Database/fenel_last.md#node-named) 「그 줄에 이름을 적어요. 당신 손으로.」 · `data/dialogues/fenel_last.json:139`
- 바꿈: 에필로그 `byroads/fenel_name` — 에필로그 장면

## fenel_seeks_self

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [fenel_note/back](../04_Dialogue_Database/fenel_note.md#node-back) 「(뒷면을 본다)」 · `data/dialogues/fenel_note.json:49`
- 바꿈: 대화 [fenel_last/king](../04_Dialogue_Database/fenel_last.md#node-king) 선택지 2 — 선택지 조건
- 바꿈: 대화 [fenel_vault/greet](../04_Dialogue_Database/fenel_vault.md#node-greet) 선택지 2 — 선택지 조건

## fenel_shared

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [fenel_vault/share](../04_Dialogue_Database/fenel_vault.md#node-share) 「같이 찾아요. 우리가 본 이름을 다 불러 줄게요.」 (조건 `fenel_seeks_self`) · `data/dialogues/fenel_vault.json:119`
- 켬: 대화 [fenel_vault/found](../04_Dialogue_Database/fenel_vault.md#node-found) 「(어깨 너머로 읽는다) 남는 하나 옆에 글씨가 달라요. 나중에 끼워 넣은 줄이에요.」 (조건 `fenel_seeks_self`; 조사(지능) DC 13 성공) · `data/dialogues/fenel_vault.json:141`
- 바꿈: 대화 [fenel_last/king](../04_Dialogue_Database/fenel_last.md#node-king) 선택지 2 — 선택지 조건

## fenel_trail_1

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [fenel_note/greet](../04_Dialogue_Database/fenel_note.md#node-greet) · `data/dialogues/fenel_note.json:20`
- 바꿈: 대화 [fenel_note](../04_Dialogue_Database/fenel_note.md) — 자리 대화 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건

## fenel_vault_done

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [fenel_vault/share](../04_Dialogue_Database/fenel_vault.md#node-share) 「같이 찾아요. 우리가 본 이름을 다 불러 줄게요.」 (조건 `fenel_seeks_self`) · `data/dialogues/fenel_vault.json:123`
- 켬: 대화 [fenel_vault/found](../04_Dialogue_Database/fenel_vault.md#node-found) 「(어깨 너머로 읽는다) 남는 하나 옆에 글씨가 달라요. 나중에 끼워 넣은 줄이에요.」 (조건 `fenel_seeks_self`; 조사(지능) DC 13 성공) · `data/dialogues/fenel_vault.json:149`
- 켬: 대화 [fenel_vault/beaten](../04_Dialogue_Database/fenel_vault.md#node-beaten) 「(문을 먼저 막는다)」 (운동(근력) DC 13 성공) · `data/dialogues/fenel_vault.json:229`
- 켬: 대화 [fenel_vault/slip](../04_Dialogue_Database/fenel_vault.md#node-slip) 「(문을 먼저 막는다)」 (운동(근력) DC 13 실패) · `data/dialogues/fenel_vault.json:251`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) — 인물·적 등장 조건(꺼져 있어야 함)

## first_anchor_cut

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: x_rite

- 켬: 대화 [first_anchor/cut](../04_Dialogue_Database/first_anchor.md#node-cut) 「비슷해요. 당신을 끊으러 왔어요.」 · `data/dialogues/first_anchor.json:72`
- 바꿈: 대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 2 — 선택지 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)(`teven`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `teven_beam` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `teven_rest` — 굳은 사람·장면 인물 등장 조건
- 바꿈: 퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) — 퀘스트 단계 cut (완료)

## first_anchor_kept

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [first_anchor/keep](../04_Dialogue_Database/first_anchor.md#node-keep) 「줄자는 다음에요. 조금만 더 붙들고 계세요.」 · `data/dialogues/first_anchor.json:90`
- 바꿈: 퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) — 퀘스트 단계 end_kept (완료)

## found_greyears_frozen

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [abbess_serei/goblins_line](../04_Dialogue_Database/abbess_serei.md#node-goblins_line) 「(줄 끝의 작은 형체들을 본다)」 (조건 `goblins_sold`) · `data/dialogues/abbess_serei.json:47`
- 켬: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 살펴보기 줄 끝의 작은 형체들 `greyears_frozen` (조건 `goblins_sold`; 살펴보기 성공) · `data/maps/house_of_evening.json:1504`
- 바꿈: 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 greyears
- 바꿈: 퀘스트 [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) — 퀘스트 단계 frozen

## found_wooden_horse

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 행렬 짐 더미 `caravan_packs` (살펴보기 성공) · `data/maps/ashbrook_vale.json:988`
- 바꿈: 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 6 — 선택지 조건
- 바꿈: 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 7 — 선택지 조건

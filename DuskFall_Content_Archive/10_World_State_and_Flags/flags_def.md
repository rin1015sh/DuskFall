# 깃발 — DEF

270개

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
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 문간의 사람들 `doorways` (살펴보기 성공) · `data/maps/drowned_bells.json:524`
- 바꿈: 대화 [db_hagen/greet](../04_Dialogue_Database/db_hagen.md#node-greet) 선택지 4 — 선택지 조건

## db_hagen_done

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_hagen/peace](../04_Dialogue_Database/db_hagen.md#node-peace) 선택지 1 「(눈을 감겨 준다)」 (조건 `db_oda_confessed`) · `data/dialogues/db_hagen.json:26`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md)(`hagen_rote`) (조건 꺼짐(`db_hagen_done`); `hagen_rote` 죽음(death_flags)) · `data/maps/drowned_bells.json:162`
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
- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md)(`lasko`) (조건 꺼짐(`dead_lasko_dunn`); `lasko` 죽음(death_flags)) · `data/maps/drowned_bells.json:139`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 인양꾼 두목의 궤짝 `lasko_locker` (조건 꺼짐(`db_handle`); 살펴보기 성공) · `data/maps/drowned_bells.json:487`
- 바꿈: 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 시작 노드 갈림(after)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 인양꾼 두목의 궤짝 `lasko_locker` — 살펴보기 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch` — 장치 사용 조건
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 시작
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 handle

## db_heard_bell

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 길 위의 시체 `wet_walker` (살펴보기 성공) · `data/maps/drowned_bells.json:445`
- 바꾸는 것 없음

## db_heard_road

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 기울어진 이정표 `bellhollow_sign` (살펴보기 성공) · `data/maps/ashbrook_vale.json:1566`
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

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md)(`lasko`) (조건 꺼짐(`dead_lasko_dunn`); `lasko` 죽음(death_flags)) · `data/maps/drowned_bells.json:139`
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 dead (완료)

## db_lasko_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [db_lasko/nodeal](../04_Dialogue_Database/db_lasko.md#node-nodeal) 「건진 건 셋으로 나누자. 마을, 너희, 우리.」 (설득(매력) DC 13 실패) · `data/dialogues/db_lasko.json:15`
- 켬: 대화 [db_lasko/bye](../04_Dialogue_Database/db_lasko.md#node-bye) 「(물러난다)」 · `data/dialogues/db_lasko.json:24`
- 바꿈: 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 시작 노드 갈림(again)
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 시작

## db_ledger

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 수문 장부 `sluice_ledger` (살펴보기 성공) · `data/maps/drowned_bells.json:424`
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

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 책상 위의 편지 `hagen_letter` (살펴보기 성공) · `data/maps/drowned_bells.json:886`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 책상 위의 편지 `hagen_letter` (살펴보기 실패) · `data/maps/drowned_bells.json:886`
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

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch` (조건 `db_handle` 그리고 꺼짐(`db_lower_dry`); 장치 작동) · `data/maps/drowned_bells.json:262`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_gear` (조건 꺼짐(`db_lower_dry`); 장치 작동) · `data/maps/drowned_bells.json:280`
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

- 켬: 대화 [db_oda/bye](../04_Dialogue_Database/db_oda.md#node-bye) 「다녀올게요.」 · `data/dialogues/db_oda.json:56`
- 바꿈: 대화 [db_oda](../04_Dialogue_Database/db_oda.md) — 시작 노드 갈림(again)
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 시작

## db_nameplates

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 문패 더미 `nameplates` (살펴보기 성공) · `data/maps/drowned_bells.json:1026`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 문패 더미 `nameplates` (살펴보기 실패) · `data/maps/drowned_bells.json:1026`
- 바꿈: 대화 [db_renna/greet](../04_Dialogue_Database/db_renna.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [db_renna/calm](../04_Dialogue_Database/db_renna.md#node-calm) 선택지 2 — 선택지 조건

## db_notice

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 마을 공고문 `village_notice` (살펴보기 성공) · `data/maps/drowned_bells.json:466`
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 시작
- 바꿈: 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 dunn

## db_oda_confessed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [db_oda/confess](../04_Dialogue_Database/db_oda.md#node-confess) 선택지 1 「하겐한테도 전할게요.」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`); 설득(매력) DC 13 성공) · `data/dialogues/db_oda.json:43`
- 바꿈: 대화 [db_hagen/greet](../04_Dialogue_Database/db_hagen.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [db_hagen/greet](../04_Dialogue_Database/db_hagen.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 confessed (완료)
- 바꿈: 사건 장부 `d_db_oda_confessed` — 사건 장부

## db_oda_covered

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [db_oda/cover](../04_Dialogue_Database/db_oda.md#node-cover) 선택지 1 「(받는다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)) · `data/dialogues/db_oda.json:50`
- 바꿈: 대화 [db_oda](../04_Dialogue_Database/db_oda.md) — 대화 뒤 한마디 조건(tis)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna_asks`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 covered (완료)
- 바꿈: 사건 장부 `d_db_oda_covered` — 사건 장부

## db_oda_done

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_oda/confess](../04_Dialogue_Database/db_oda.md#node-confess) 선택지 1 「하겐한테도 전할게요.」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`); 설득(매력) DC 13 성공) · `data/dialogues/db_oda.json:43`
- 켬: 대화 [db_oda/expose](../04_Dialogue_Database/db_oda.md#node-expose) 선택지 1 「(떠나는 뒷모습을 본다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)) · `data/dialogues/db_oda.json:47`
- 켬: 대화 [db_oda/cover](../04_Dialogue_Database/db_oda.md#node-cover) 선택지 1 「(받는다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)) · `data/dialogues/db_oda.json:50`
- 바꿈: 대화 [db_oda](../04_Dialogue_Database/db_oda.md) — 대화 뒤 한마디 조건(leonic)
- 바꿈: 대화 [db_oda/greet](../04_Dialogue_Database/db_oda.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [db_oda/again](../04_Dialogue_Database/db_oda.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [db_oda/quiet](../04_Dialogue_Database/db_oda.md#node-quiet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 시작

## db_oda_exposed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_oda/expose](../04_Dialogue_Database/db_oda.md#node-expose) 선택지 1 「(떠나는 뒷모습을 본다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)) · `data/dialogues/db_oda.json:47`
- 바꿈: 대화 [db_folk](../04_Dialogue_Database/db_folk.md) — 시작 노드 갈림(c)
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 exposed (완료)
- 바꿈: 사건 장부 `d_db_oda_exposed` — 사건 장부

## db_oda_left

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_oda/expose](../04_Dialogue_Database/db_oda.md#node-expose) 선택지 1 「(떠나는 뒷모습을 본다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)) · `data/dialogues/db_oda.json:47`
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
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 닳은 밧줄 고리 `quarry_marks` (살펴보기 성공) · `data/maps/drowned_bells.json:506`
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 rope

## db_pit_dry

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `pit_valve` (장치 작동) · `data/maps/drowned_bells.json:966`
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

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 버티기 전투 `belfry` (4라운드 버팀 또는 전멸) · `data/maps/drowned_bells.json:662`
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 held

## db_tower_rung

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `belfry_rope` (장치 작동) · `data/maps/drowned_bells.json:1061`
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_0`) — 인물·적 등장 조건
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_1`) — 인물·적 등장 조건
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_2`) — 인물·적 등장 조건

## db_vault_open

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `tune_cracked` (장치 작동(순서 3.0/4.0번째)) · `data/maps/drowned_bells.json:764`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `tune_small` (장치 작동(순서 1.0/4.0번째)) · `data/maps/drowned_bells.json:789`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `tune_mute` (장치 작동(순서 4.0/4.0번째)) · `data/maps/drowned_bells.json:814`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `tune_great` (장치 작동(순서 2.0/4.0번째)) · `data/maps/drowned_bells.json:839`
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md) 맵 변화 `db_vault_open` — 맵 변화: unlock
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 order

## dead_ain

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain`) (조건 `sw_loop_broken` 그리고 꺼짐(`sw_ain_ashore`) 그리고 꺼짐(`dead_ain`); `ain` 죽음) · `data/maps/starwreck.json:83`
- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain_camp`) (조건 `sw_ain_ashore` 그리고 꺼짐(`dead_ain`); `ain_camp` 죽음) · `data/maps/starwreck.json:107`
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain_camp`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 dead_ain (실패)
- 바꿈: 이름의 책 `ain` — 이름의 책에 적힘

## dead_berge

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [투기장 주인 베르게](../03_NPC_Database/berge.md)(`berge`) (`berge` 죽음) · `data/maps/lent_market.json:338`
- 바꿈: 이름의 책 `berge` — 이름의 책에 적힘

## dead_bern_sifter

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [체질꾼 베른](../03_NPC_Database/bern_sifter.md)(`bern`) (조건 꺼짐(`dead_bern_sifter`); `bern` 죽음) · `data/maps/lent_market.json:325`
- 바꿈: 대화 [lm_rally_talk/start](../04_Dialogue_Database/lm_rally_talk.md#node-start) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [체질꾼 베른](../03_NPC_Database/bern_sifter.md)(`bern`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `bern_sifter` — 이름의 책에 적힘

## dead_bors

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) (조건 `act1_refugees_saved` 그리고 `torvan_captain_spared`; `bors` 죽음) · `data/maps/amber_fields.json:874`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) (조건 꺼짐(`torvan_captain_killed`); `bors` 죽음) · `data/maps/vartan_march.json:136`
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 bors_dead
- 바꿈: 이름의 책 `bors` — 이름의 책에 적힘

## dead_bruna

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`bruna`) (조건 꺼짐(`bruna_at_march`); `bruna` 죽음) · `data/maps/ashbrook_vale.json:762`
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`bruna`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_bruna_foe

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`high_priest_bruna`) (조건 `bruna_voice_embraced`; `high_priest_bruna` 죽음) · `data/maps/gnomon.json:639`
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

## dead_cw_captain

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: side_fight

- 켬: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`cw_captain`) (조건 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`); `cw_captain` 죽음) · `data/maps/charcoal_wood.json:123`
- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) (조건 (`cw_deal` 또는 `cw_drove`) 그리고 꺼짐(`dead_cw_captain`); `karak_ford` 죽음) · `data/maps/frozen_ford.json:190`
- 바꿈: 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(slain)
- 바꿈: 대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)
- 바꿈: 대화 [cw_tobi/greet](../04_Dialogue_Database/cw_tobi.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [ff_mup/coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) 선택지 2 — 선택지 조건
- 바꿈: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건
- 바꿈: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`cw_captain`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 시작
- 바꿈: 퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 slain
- 바꿈: 퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 done_slain (완료)
- 바꿈: 에필로그 `byroads/cw_cold` — 에필로그 장면

## dead_cw_mago

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯막 주인 마고](../03_NPC_Database/cw_mago.md)(`mago`) (조건 꺼짐(`dead_cw_mago`); `mago` 죽음) · `data/maps/charcoal_wood.json:30`
- 바꿈: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯막 주인 마고](../03_NPC_Database/cw_mago.md)(`mago`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 lost (실패)

## dead_dariya

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) (조건 `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`); `dariya_square` 죽음) · `data/maps/calledan.json:434`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) (조건 `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`); `dariya_gate` 죽음) · `data/maps/calledan.json:458`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya`) (조건 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`); `dariya` 죽음) · `data/maps/lent_market.json:251`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square` — 아군 참전 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `square` — 아군 참전 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 dead_dariya (실패)
- 바꿈: 이름의 책 `dariya` — 이름의 책에 적힘

## dead_denna

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [간장독 할머니](../03_NPC_Database/denna.md)(`denna_mill`) (조건 `act1_refugees_saved` 그리고 `cr_done`; `denna_mill` 죽음) · `data/maps/amber_fields.json:818`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [간장독 할머니](../03_NPC_Database/denna.md)(`denna`) (`denna` 죽음) · `data/maps/vartan_march.json:49`
- 바꿈: 퀘스트 [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md) — 퀘스트 단계 lost (실패)

## dead_duncan

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [느린 일꾼](../03_NPC_Database/duncan.md)(`duncan`) (`duncan` 죽음) · `data/maps/lent_market.json:198`
- 바꿈: 퀘스트 [받지 못한 품삯](../05_Quest_Database/sq_wages.md) — 퀘스트 단계 lost (실패)

## dead_edwin_sorel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin`) (조건 꺼짐(`nh_edwin_free`) 그리고 꺼짐(`dead_edwin_sorel`); `edwin` 죽음) · `data/maps/noonhold.json:44`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) (조건 `nh_edwin_free` 그리고 `nh_harun_down` 그리고 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`dead_edwin_sorel`); `edwin_noon` 죽음) · `data/maps/noonhold.json:45`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_court`) (조건 `nh_mirrors_dark` 그리고 꺼짐(`dead_edwin_sorel`); `edwin_court` 죽음) · `data/maps/noonhold.json:46`
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_court`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror` — 장치 사용 조건
- 바꿈: 이름의 책 `edwin_sorel` — 이름의 책에 적힘

## dead_felik

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [맨발의 농부](../03_NPC_Database/felik.md)(`felik`) (조건 꺼짐(`bt_done`); `felik` 죽음) · `data/maps/ashbrook_vale.json:586`
- 바꿈: 퀘스트 [왼짝 장화](../05_Quest_Database/sq_left_boot.md) — 퀘스트 단계 lost (실패)

## dead_fence_ruka

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [루카](../03_NPC_Database/fence_ruka.md)(`fence_ruka`) (`fence_ruka` 죽음) · `data/maps/calledan.json:575`
- 바꿈: 이름의 책 `fence_ruka` — 이름의 책에 적힘

## dead_fenel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel`) (조건 `act1_odric_blackmailed`; `fenel` 죽음) · `data/maps/amber_fields.json:1193`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) (조건 (`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)); `fenel_last` 죽음) · `data/maps/calledan.json:600`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) (조건 꺼짐(`fenel_vault_done`) 그리고 꺼짐(`lg_gate_up`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)); `fenel_vault` 죽음) · `data/maps/lightless_gaol.json:406`
- 바꿈: 대화 [fenel_note](../04_Dialogue_Database/fenel_note.md) — 자리 대화 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `fenel` — 이름의 책에 적힘

## dead_feran

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [페란](../03_NPC_Database/feran.md)(`feran`) (`feran` 죽음) · `data/maps/amber_fields.json:1261`
- 바꿈: 이름의 책 `feran` — 이름의 책에 적힘

## dead_ff_elke

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [나루터의 엘케](../03_NPC_Database/ff_elke.md)(`elke`) (조건 꺼짐(`dead_ff_elke`); `elke` 죽음) · `data/maps/frozen_ford.json:37`
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [나루터의 엘케](../03_NPC_Database/ff_elke.md)(`elke`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 lost (실패)

## dead_ff_hruna

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [서리 거인 흐루나](../03_NPC_Database/ff_hruna.md)(`ff_hruna`) (조건 꺼짐(`dead_ff_hruna`); `ff_hruna` 죽음) · `data/maps/frozen_ford.json:85`
- 바꿈: 대화 [ff_orm](../04_Dialogue_Database/ff_orm.md) — 시작 노드 갈림(lone2)
- 바꿈: 대화 [ff_orm](../04_Dialogue_Database/ff_orm.md) — 시작 노드 갈림(lone)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [서리 거인 흐루나](../03_NPC_Database/ff_hruna.md)(`ff_hruna`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_low` — 장치 사용 조건
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_mid` — 장치 사용 조건
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_up` — 장치 사용 조건
- 바꿈: 에필로그 `byroads/ff_ferry` — 에필로그 장면(꺼져 있어야 함)
- 바꿈: 에필로그 `byroads/ff_name` — 에필로그 장면

## dead_ff_jost

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [뱃사공 요스트](../03_NPC_Database/ff_jost.md)(`jost`) (조건 `ff_thaw` 그리고 꺼짐(`dead_ff_jost`); `jost` 죽음) · `data/maps/frozen_ford.json:62`
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [뱃사공 요스트](../03_NPC_Database/ff_jost.md)(`jost`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_ff_mup

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [보모 할멈 뭅](../03_NPC_Database/ff_mup.md)(`mup`) (조건 꺼짐(`dead_ff_mup`); `mup` 죽음) · `data/maps/frozen_ford.json:166`
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [보모 할멈 뭅](../03_NPC_Database/ff_mup.md)(`mup`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_ff_worm

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [레모라즈](../03_NPC_Database/ff_worm.md)(`ff_worm`) (조건 꺼짐(`ff_thaw`); `ff_worm` 죽음) · `data/maps/frozen_ford.json:204`
- 바꾸는 것 없음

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

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [문지기 수사 가브](../03_NPC_Database/gav.md)(`gav`) (조건 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`); `gav` 죽음) · `data/maps/noonhold.json:47`
- 바꿈: 이름의 책 `gav` — 이름의 책에 적힘

## dead_gren

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [종지기 그렌](../03_NPC_Database/gren.md)(`gren`) (`gren` 죽음) · `data/maps/drowned_bells.json:30`
- 바꿈: 퀘스트 [조용한 종](../05_Quest_Database/sq_quiet_bells.md) — 퀘스트 단계 lost (실패)

## dead_grushak

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) (`grushak` 죽음) · `data/maps/ashbrook_vale.json:723`
- 켬: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) (조건 `goblins_resettled` 그리고 꺼짐(`gw_grushak_guides`) 그리고 꺼짐(`dead_grushak`); `grushak` 죽음) · `data/maps/greyear_warren.json:29`
- 켬: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) (조건 `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`); `grushak_well` 죽음) · `data/maps/greyear_warren.json:42`
- 바꿈: 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) — 시작 노드 갈림(standoff)(꺼져 있어야 함)
- 바꿈: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) — 퀘스트 시작
- 바꿈: 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) — 퀘스트 단계 peace (완료)(꺼져 있어야 함)
- 바꿈: 에필로그 `byroads/grushak_home` — 에필로그 장면(꺼져 있어야 함)
- 바꿈: 이름의 책 `grushak` — 이름의 책에 적힘

## dead_gs_borun

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun`) (조건 꺼짐(`gs_met`) 그리고 꺼짐(`dead_gs_borun`); `borun` 죽음) · `data/maps/giant_stair.json:51`
- 켬: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun_top`) (조건 `gs_met` 그리고 꺼짐(`dead_gs_borun`); `borun_top` 죽음) · `data/maps/giant_stair.json:63`
- 바꿈: 대화 [gs_vesna](../04_Dialogue_Database/gs_vesna.md) — 시작 노드 갈림(dead)
- 바꿈: 대화 [gs_wida](../04_Dialogue_Database/gs_wida.md) — 시작 노드 갈림(dead)
- 바꿈: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun_top`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 lost (실패)
- 바꿈: 에필로그 `byroads/gs_sunrise` — 에필로그 장면(꺼져 있어야 함)
- 바꿈: 에필로그 `byroads/gs_empty_seat` — 에필로그 장면(꺼져 있어야 함)
- 바꿈: 에필로그 `byroads/gs_rested` — 에필로그 장면(꺼져 있어야 함)

## dead_gs_golem

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)(`one_more`) (조건 꺼짐(`gs_laid`) 그리고 꺼짐(`dead_gs_golem`); `one_more` 죽음) · `data/maps/giant_stair.json:98`
- 켬: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)(`one_more_top`) (조건 `gs_laid` 그리고 꺼짐(`dead_gs_golem`); `one_more_top` 죽음) · `data/maps/giant_stair.json:110`
- 바꿈: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)(`one_more`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)(`one_more_top`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_gs_three

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: side_fight

- 켬: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [세 입](../03_NPC_Database/gs_three.md)(`three_mouths`) (조건 꺼짐(`dead_gs_three`); `three_mouths` 죽음) · `data/maps/giant_stair.json:122`
- 바꿈: 대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 1 — 선택지 조건
- 바꿈: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [세 입](../03_NPC_Database/gs_three.md)(`three_mouths`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [다수결](../05_Quest_Database/sq_three_mouths.md) — 퀘스트 단계 voted (완료)(꺼져 있어야 함)
- 바꿈: 퀘스트 [다수결](../05_Quest_Database/sq_three_mouths.md) — 퀘스트 단계 dead (완료)
- 바꿈: 에필로그 `byroads/gs_vote` — 에필로그 장면(꺼져 있어야 함)

## dead_gs_vesna

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [베스나](../03_NPC_Database/gs_vesna.md)(`vesna`) (조건 꺼짐(`dead_gs_vesna`); `vesna` 죽음) · `data/maps/giant_stair.json:75`
- 바꿈: 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(top_alone)
- 바꿈: 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(up_alone)
- 바꿈: 대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 1 — 선택지 조건
- 바꿈: 대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [gs_wida](../04_Dialogue_Database/gs_wida.md) — 시작 노드 갈림(alone)
- 바꿈: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [베스나](../03_NPC_Database/gs_vesna.md)(`vesna`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 met (완료)(꺼져 있어야 함)
- 바꿈: 퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 alone (완료)
- 바꿈: 에필로그 `byroads/gs_sunrise` — 에필로그 장면(꺼져 있어야 함)
- 바꿈: 에필로그 `byroads/gs_empty_seat` — 에필로그 장면

## dead_gs_wida

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [측량사 위다](../03_NPC_Database/gs_wida.md)(`wida`) (조건 꺼짐(`dead_gs_wida`); `wida` 죽음) · `data/maps/giant_stair.json:28`
- 바꿈: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [측량사 위다](../03_NPC_Database/gs_wida.md)(`wida`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_hagen_rote

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: side_fight

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md)(`hagen_rote`) (조건 꺼짐(`db_hagen_done`); `hagen_rote` 죽음) · `data/maps/drowned_bells.json:162`
- 바꿈: 이름의 책 `hagen_rote` — 이름의 책에 적힘

## dead_halda

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [할다](../03_NPC_Database/halda.md)(`halda`) (조건 `act1_refugees_saved` 그리고 꺼짐(`bell_5`); `halda` 죽음) · `data/maps/amber_fields.json:838`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`halda`) (조건 `bell_5` 그리고 `act1_refugees_saved` 그리고 꺼짐(`dead_halda`); `halda` 죽음) · `data/maps/calledan.json:588`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`inn_halda`) (조건 `act1_refugees_saved`; `inn_halda` 죽음) · `data/maps/calledan.json:11`
- 바꿈: 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`halda`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `halda` — 이름의 책에 적힘

## dead_hamon

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [쓰러진 상인 하몬](../03_NPC_Database/hamon.md)(`hamon`) (`hamon` 죽음) · `data/maps/ashbrook_vale.json:735`
- 바꿈: 이름의 책 `hamon` — 이름의 책에 적힘

## dead_harun_vell

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: side_fight

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) (조건 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`); `abbot_harun` 죽음) · `data/maps/noonhold.json:55`
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `harun_vell` — 이름의 책에 적힘

## dead_heart_warden

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: side_fight

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [별심장 파수](../03_NPC_Database/heart_warden.md)(`heart_warden`) (`heart_warden` 죽음) · `data/maps/starwreck.json:142`
- 바꾸는 것 없음

## dead_hesta_harn

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [헤스타 하른](../03_NPC_Database/hesta_harn.md)(`hesta`) (조건 꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`); `hesta` 죽음) · `data/maps/noonhold.json:35`
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [헤스타 하른](../03_NPC_Database/hesta_harn.md)(`hesta`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 dead_hesta (실패)
- 바꿈: 이름의 책 `hesta_harn` — 이름의 책에 적힘

## dead_hollow_boss

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, x_erase

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [이야기꾼 니브](../03_NPC_Database/hollow_boss.md)(`hollow_boss`) (`hollow_boss` 죽음) · `data/maps/ashbrook_vale.json:742`
- 바꿈: 이름의 책 `hollow_boss` — 이름의 책에 적힘

## dead_hp_dorrin

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [고갯길](../02_World_and_Maps/high_pass.md)의 [우편지기 도린](../03_NPC_Database/hp_dorrin.md)(`dorrin`) (조건 꺼짐(`dead_hp_dorrin`); `dorrin` 죽음) · `data/maps/high_pass.json:31`
- 바꿈: [고갯길](../02_World_and_Maps/high_pass.md)의 [우편지기 도린](../03_NPC_Database/hp_dorrin.md)(`dorrin`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [늦은 편지](../05_Quest_Database/sq_late_mail.md) — 퀘스트 단계 lost (실패)

## dead_ida

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [과부 이다](../03_NPC_Database/ida.md)(`ida`) (조건 `act1_refugees_saved`; `ida` 죽음) · `data/maps/amber_fields.json:862`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [과부 이다](../03_NPC_Database/ida.md)(`ida`) (`ida` 죽음) · `data/maps/vartan_march.json:116`
- 바꿈: 이름의 책 `ida` — 이름의 책에 적힘

## dead_iren

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: dead

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren_foe`) (조건 `iren_fought_last`; `iren_foe` 죽음) · `data/maps/gnomon.json:1256`
- 바꾸는 것 없음

## dead_isern

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) (조건 꺼짐(`isern_recruited`) 그리고 꺼짐(`isern_at_wagon`); `isern` 죽음) · `data/maps/ashbrook_vale.json:713`
- 바꿈: [언덕길](../02_World_and_Maps/ember_road.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_iskil

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [흰 이빨 이스킬](../03_NPC_Database/iskil.md)(`iskil`) (조건 꺼짐(`dead_iskil`); `iskil` 죽음) · `data/maps/frozen_ford.json:108`
- 바꿈: 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent2)
- 바꿈: 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(dead)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [흰 이빨 이스킬](../03_NPC_Database/iskil.md)(`iskil`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 단계 home (완료)(꺼져 있어야 함)
- 바꿈: 퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 단계 home_quiet (완료)
- 바꿈: 에필로그 `byroads/ff_wings` — 에필로그 장면(꺼져 있어야 함)

## dead_kas

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)(`kas`) (조건 꺼짐(`seventh_anchor_cut`); `kas` 죽음) · `data/maps/seventh_gate.json:429`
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

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md)(`lamplighter`) (`lamplighter` 죽음) · `data/maps/calledan.json:305`
- 바꿈: 이름의 책 `lamplighter` — 이름의 책에 적힘
- 바꿈: 코드 `brand` — 맡긴 눈을 돌려받는 조건

## dead_lasko_dunn

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md)(`lasko`) (조건 꺼짐(`dead_lasko_dunn`); `lasko` 죽음) · `data/maps/drowned_bells.json:139`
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

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`lg_face_dorna`) (조건 `lg_home` 그리고 `lg_free_dorna`; `lg_face_dorna` 죽음) · `data/maps/calledan.json:523`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna`) (조건 꺼짐(`lg_free_dorna`) 그리고 꺼짐(`dead_lg_dorna`); `dorna` 죽음) · `data/maps/lightless_gaol.json:117`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna_wait`) (조건 `lg_free_dorna` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_dorna`); `dorna_wait` 죽음) · `data/maps/lightless_gaol.json:130`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lg_dorna` — 이름의 책에 적힘

## dead_lg_havel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) (조건 `lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`); `lg_face_havel` 죽음) · `data/maps/calledan.json:484`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel`) (조건 꺼짐(`lg_free_havel`) 그리고 꺼짐(`dead_lg_havel`); `havel` 죽음) · `data/maps/lightless_gaol.json:26`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel_wait`) (조건 `lg_free_havel` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_havel`); `havel_wait` 죽음) · `data/maps/lightless_gaol.json:169`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lg_havel` — 이름의 책에 적힘

## dead_lg_miro

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`lg_face_miro`) (조건 `lg_home` 그리고 `lg_free_miro`; `lg_face_miro` 죽음) · `data/maps/calledan.json:510`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro`) (조건 꺼짐(`lg_free_miro`) 그리고 꺼짐(`dead_lg_miro`); `miro` 죽음) · `data/maps/lightless_gaol.json:91`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro_wait`) (조건 `lg_free_miro` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_miro`); `miro_wait` 죽음) · `data/maps/lightless_gaol.json:104`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lg_miro` — 이름의 책에 적힘

## dead_lg_pavel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) (조건 `lg_home` 그리고 `lg_free_pavel` 그리고 `lg_pavel_turned`; `lg_face_pavel` 죽음) · `data/maps/calledan.json:549`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel`) (조건 꺼짐(`lg_free_pavel`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_pavel`); `pavel` 죽음) · `data/maps/lightless_gaol.json:65`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel_wait`) (조건 `lg_free_pavel` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_pavel`); `pavel_wait` 죽음) · `data/maps/lightless_gaol.json:78`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lg_pavel` — 이름의 책에 적힘

## dead_lg_roen

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) (조건 `lg_home` 그리고 `lg_judge_free`; `lg_face_roen` 죽음) · `data/maps/calledan.json:562`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen`) (조건 꺼짐(`lg_judge_free`) 그리고 꺼짐(`dead_lg_roen`); `roen` 죽음) · `data/maps/lightless_gaol.json:182`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`) (조건 `lg_judge_free` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_roen`); `roen_wait` 죽음) · `data/maps/lightless_gaol.json:195`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lg_roen` — 이름의 책에 적힘

## dead_lg_siena

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`lg_face_siena`) (조건 `lg_home` 그리고 `lg_free_siena`; `lg_face_siena` 죽음) · `data/maps/calledan.json:497`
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

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`) (조건 `lg_home` 그리고 `lg_free_vera` 그리고 꺼짐(`lg_fled`); `lg_face_vera` 죽음) · `data/maps/calledan.json:536`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera`) (조건 꺼짐(`lg_free_vera`) 그리고 `lg_water_dry` 그리고 꺼짐(`dead_lg_vera`); `vera` 죽음) · `data/maps/lightless_gaol.json:143`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera_wait`) (조건 `lg_free_vera` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_vera`); `vera_wait` 죽음) · `data/maps/lightless_gaol.json:156`
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `lg_vera` — 이름의 책에 적힘

## dead_ma_balor

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [재의 왕자](../03_NPC_Database/ma_balor.md)(`ma_balor`) (조건 `ma_call_balor` 그리고 꺼짐(`dead_ma_balor`); `ma_balor` 죽음) · `data/maps/memory_arena.json:28`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 8 — 선택지 조건
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 8 — 선택지 조건
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 8 — 선택지 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [재의 왕자](../03_NPC_Database/ma_balor.md)(`ma_balor`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_balor` — 맵 변화: link
- 바꿈: 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 balor

## dead_ma_black

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [늪의 어머니](../03_NPC_Database/ma_black.md)(`ma_black`) (조건 `ma_call_black` 그리고 꺼짐(`dead_ma_black`); `ma_black` 죽음) · `data/maps/memory_arena.json:24`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 4 — 선택지 조건
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 4 — 선택지 조건
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 4 — 선택지 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [늪의 어머니](../03_NPC_Database/ma_black.md)(`ma_black`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_black` — 맵 변화: link
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_0` — 물이 빠지는 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_1` — 물이 빠지는 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_2` — 물이 빠지는 조건
- 바꿈: 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 black

## dead_ma_blue

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [모래 위의 천둥](../03_NPC_Database/ma_blue.md)(`ma_blue`) (조건 `ma_call_blue` 그리고 꺼짐(`dead_ma_blue`); `ma_blue` 죽음) · `data/maps/memory_arena.json:26`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 6 — 선택지 조건
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 6 — 선택지 조건
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 6 — 선택지 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [모래 위의 천둥](../03_NPC_Database/ma_blue.md)(`ma_blue`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_blue` — 맵 변화: link
- 바꿈: 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 blue

## dead_ma_eben

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) (조건 (`dead_ma_fire_a` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_fire_b` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) 그리고 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) 그리고 (`dead_ma_green` 또는 꺼짐(`ma_call_green`)) 그리고 (`dead_ma_blue` 또는 꺼짐(`ma_call_blue`)) 그리고 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) 그리고 (`dead_ma_balor` 또는 꺼짐(`ma_call_balor`)) 그리고 (`dead_ma_pit` 또는 꺼짐(`ma_call_pit`)) 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`dead_ma_eben`); `ma_eben` 죽음) · `data/maps/memory_arena.json:30`
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 lost (실패)

## dead_ma_fire_a

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [형 카드룬](../03_NPC_Database/ma_fire_a.md)(`ma_fire_a`) (조건 `ma_call_fire` 그리고 꺼짐(`dead_ma_fire_a`); `ma_fire_a` 죽음) · `data/maps/memory_arena.json:21`
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [형 카드룬](../03_NPC_Database/ma_fire_a.md)(`ma_fire_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_fire_a` — 맵 변화: link

## dead_ma_fire_b

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [아우 카드렉](../03_NPC_Database/ma_fire_b.md)(`ma_fire_b`) (조건 `ma_call_fire` 그리고 꺼짐(`dead_ma_fire_b`); `ma_fire_b` 죽음) · `data/maps/memory_arena.json:22`
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [아우 카드렉](../03_NPC_Database/ma_fire_b.md)(`ma_fire_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_fire_b` — 맵 변화: link

## dead_ma_green

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [거짓말하는 숲](../03_NPC_Database/ma_green.md)(`ma_green`) (조건 `ma_call_green` 그리고 꺼짐(`dead_ma_green`); `ma_green` 죽음) · `data/maps/memory_arena.json:25`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 5 — 선택지 조건
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 5 — 선택지 조건
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 5 — 선택지 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [거짓말하는 숲](../03_NPC_Database/ma_green.md)(`ma_green`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_green` — 맵 변화: link
- 바꿈: 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 green

## dead_ma_pit

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [계약을 쓴 자](../03_NPC_Database/ma_pit.md)(`ma_pit`) (조건 `ma_call_pit` 그리고 꺼짐(`dead_ma_pit`); `ma_pit` 죽음) · `data/maps/memory_arena.json:29`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 9 — 선택지 조건
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 9 — 선택지 조건
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 9 — 선택지 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [계약을 쓴 자](../03_NPC_Database/ma_pit.md)(`ma_pit`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_pit` — 맵 변화: link
- 바꿈: 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 pit

## dead_ma_red

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [성을 먹은 불](../03_NPC_Database/ma_red.md)(`ma_red`) (조건 `ma_call_red` 그리고 꺼짐(`dead_ma_red`); `ma_red` 죽음) · `data/maps/memory_arena.json:27`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 7 — 선택지 조건
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 7 — 선택지 조건
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 7 — 선택지 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [성을 먹은 불](../03_NPC_Database/ma_red.md)(`ma_red`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_red` — 맵 변화: link
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_0` — 물이 빠지는 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_1` — 물이 빠지는 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_2` — 물이 빠지는 조건
- 바꿈: 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 red

## dead_ma_white

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [긴 겨울](../03_NPC_Database/ma_white.md)(`ma_white`) (조건 `ma_call_white` 그리고 꺼짐(`dead_ma_white`); `ma_white` 죽음) · `data/maps/memory_arena.json:23`
- 바꿈: 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 3 — 선택지 조건
- 바꿈: 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 3 — 선택지 조건
- 바꿈: 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 3 — 선택지 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [긴 겨울](../03_NPC_Database/ma_white.md)(`ma_white`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_white` — 맵 변화: link
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_0` — 물이 빠지는 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_1` — 물이 빠지는 조건
- 바꿈: [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_2` — 물이 빠지는 조건
- 바꿈: 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 white

## dead_madi

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [유리 줍는 마디](../03_NPC_Database/madi.md)(`madi`) (조건 꺼짐(`dead_madi`); `madi` 죽음) · `data/maps/starwreck.json:60`
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [유리 줍는 마디](../03_NPC_Database/madi.md)(`madi`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `madi` — 이름의 책에 적힘

## dead_maren

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md)의 [마렌](../03_NPC_Database/maren.md)(`maren`) (조건 꺼짐(`maren_freed`); `maren` 죽음) · `data/maps/gnomon.json:861`
- 바꿈: 이름의 책 `maren` — 이름의 책에 적힘

## dead_marok

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok`) (`marok` 죽음) · `data/maps/amber_fields.json:948`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) (조건 `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`); `marok_square` 죽음) · `data/maps/calledan.json:67`
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [camp_sayra_act3/spread](../04_Dialogue_Database/camp_sayra_act3.md#node-spread) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [camp_sayra_act3/spread](../04_Dialogue_Database/camp_sayra_act3.md#node-spread) 선택지 2 — 선택지 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 end_marok_dead (완료)
- 바꿈: 이름의 책 `marok` — 이름의 책에 적힘

## dead_mila

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [그릇 장수 밀라](../03_NPC_Database/mila.md)(`mila`) (`mila` 죽음) · `data/maps/lent_market.json:33`
- 바꿈: 퀘스트 [고양이 회의](../05_Quest_Database/sq_cat_council.md) — 퀘스트 단계 lost (실패)

## dead_mio

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오](../03_NPC_Database/mio.md)(`mio`) (조건 `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`); `mio` 죽음) · `data/maps/amber_fields.json:1463`
- 바꿈: 이름의 책 `mio` — 이름의 책에 적힘

## dead_mio_mother

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)(`mio_mother`) (조건 `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`); `mio_mother` 죽음) · `data/maps/amber_fields.json:1451`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)(`mio_mother`) (`mio_mother` 죽음) · `data/maps/vartan_march.json:148`
- 바꿈: 이름의 책 `mio_mother` — 이름의 책에 적힘

## dead_mother_cap

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [어미버섯](../03_NPC_Database/mother_cap.md)(`mother_cap`) (조건 꺼짐(`gw_mother_asleep`); `mother_cap` 죽음) · `data/maps/greyear_warren.json:16`
- 바꿈: 이름의 책 `mother_cap` — 이름의 책에 적힘

## dead_nh_gert

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert`) (조건 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_gert`); `gert` 죽음) · `data/maps/noonhold.json:36`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) (조건 `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_gert`); `gert_back` 죽음) · `data/maps/noonhold.json:37`
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `nh_gert` — 이름의 책에 적힘

## dead_nh_nona

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona`) (조건 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_nona`); `nona` 죽음) · `data/maps/noonhold.json:38`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) (조건 `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_nona`); `nona_back` 죽음) · `data/maps/noonhold.json:39`
- 바꿈: 대화 [nh_yuni/eaves](../04_Dialogue_Database/nh_yuni.md#node-eaves) 선택지 2 — 선택지 조건
- 바꿈: 대화 [nh_yuni/eaves2](../04_Dialogue_Database/nh_yuni.md#node-eaves2) 선택지 2 — 선택지 조건
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `nh_nona` — 이름의 책에 적힘

## dead_nh_yuni

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_mill`) (조건 `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`); `yuni_mill` 죽음) · `data/maps/amber_fields.json:1438`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_eaves`) (조건 `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`); `yuni_eaves` 죽음) · `data/maps/noonhold.json:41`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_cell`) (조건 꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`); `yuni_cell` 죽음) · `data/maps/noonhold.json:42`
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_mill`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_eaves`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_cell`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `nh_yuni` — 이름의 책에 적힘

## dead_nl_belic

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: side_fight

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) (조건 꺼짐(`nl_void`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`); `nl_belic` 죽음) · `data/maps/name_library.json:17`
- 바꿈: 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_golem/card](../04_Dialogue_Database/nl_golem.md#node-card) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_golem/again](../04_Dialogue_Database/nl_golem.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 gone
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_dead (완료)
- 바꿈: 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_stolen (완료)(꺼져 있어야 함)
- 바꿈: 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

## dead_nl_cornel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 남자](../03_NPC_Database/nl_cornel.md)(`nl_cornel`) (조건 꺼짐(`dead_nl_cornel`); `nl_cornel` 죽음) · `data/maps/name_library.json:21`
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 남자](../03_NPC_Database/nl_cornel.md)(`nl_cornel`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [빈 이름표](../05_Quest_Database/sq_two_blanks.md) — 퀘스트 단계 lost (실패)
- 바꿈: 에필로그 `byroads/nl_verdict` — 에필로그 장면(꺼져 있어야 함)

## dead_nl_golem

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md)의 [사서](../03_NPC_Database/nl_golem.md)(`nl_golem`) (조건 꺼짐(`dead_nl_golem`); `nl_golem` 죽음) · `data/maps/name_library.json:16`
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md)의 [사서](../03_NPC_Database/nl_golem.md)(`nl_golem`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 에필로그 `byroads/nl_patron` — 에필로그 장면(꺼져 있어야 함)

## dead_nl_marthe

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe`) (조건 꺼짐(`nl_names_free`) 그리고 꺼짐(`dead_nl_marthe`); `nl_marthe` 죽음) · `data/maps/name_library.json:19`
- 켬: [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe_named`) (조건 `nl_names_free` 그리고 꺼짐(`dead_nl_marthe`); `nl_marthe_named` 죽음) · `data/maps/name_library.json:20`
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe_named`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 에필로그 `byroads/nl_supper` — 에필로그 장면(꺼져 있어야 함)

## dead_nl_sissera

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md)의 [감사관 시세라](../03_NPC_Database/nl_sissera.md)(`nl_sissera`) (조건 꺼짐(`dead_nl_sissera`); `nl_sissera` 죽음) · `data/maps/name_library.json:18`
- 바꿈: [이름의 서고](../02_World_and_Maps/name_library.md)의 [감사관 시세라](../03_NPC_Database/nl_sissera.md)(`nl_sissera`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_oda_belm

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [촌장 오다 벨름](../03_NPC_Database/oda_belm.md)(`oda`) (조건 꺼짐(`db_oda_left`) 그리고 꺼짐(`dead_oda_belm`); `oda` 죽음) · `data/maps/drowned_bells.json:49`
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [촌장 오다 벨름](../03_NPC_Database/oda_belm.md)(`oda`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 dead_oda (실패)
- 바꿈: 이름의 책 `oda_belm` — 이름의 책에 적힘

## dead_odric

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) (조건 꺼짐(`dead_odric`); `odric` 죽음) · `data/maps/calledan.json:321`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) (조건 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`); `odric` 죽음) · `data/maps/vartan_march.json:254`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) — 퀘스트 단계 lost (실패)
- 바꿈: 이름의 책 `odric` — 이름의 책에 적힘

## dead_orel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`) (조건 `act1_refugees_given` 그리고 꺼짐(`dead_orel`); `orel` 죽음) · `data/maps/amber_fields.json:917`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`inn_orel`) (조건 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`dead_orel`); `inn_orel` 죽음) · `data/maps/calledan.json:11`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`) (`orel` 죽음) · `data/maps/vartan_march.json:185`
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`inn_orel`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md)(`inn_keeper_other`) — 인물·적 등장 조건
- 바꿈: 이름의 책 `orel` — 이름의 책에 적힘

## dead_orven

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [여인숙 주인 오르벤](../03_NPC_Database/orven.md)(`orven`) (`orven` 죽음) · `data/maps/lent_market.json:277`
- 바꿈: 이름의 책 `orven` — 이름의 책에 적힘

## dead_ose

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 오세](../03_NPC_Database/ose.md)(`ose`) (조건 `act1_refugees_saved`; `ose` 죽음) · `data/maps/amber_fields.json:850`
- 바꿈: 이름의 책 `ose` — 이름의 책에 적힘

## dead_osk

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [별 줍는 노인](../03_NPC_Database/osk.md)(`osk`) (`osk` 죽음) · `data/maps/starwreck.json:29`
- 바꿈: 퀘스트 [별 줍는 사람](../05_Quest_Database/sq_star_picker.md) — 퀘스트 단계 lost (실패)

## dead_osrel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, solo, x_erase

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [천문원장 오스렐](../03_NPC_Database/osrel.md)(`osrel_square`) (조건 꺼짐(`dead_osrel`) 그리고 꺼짐(`square_blocked`); `osrel_square` 죽음) · `data/maps/calledan.json:144`
- 켬: [옛 천문관](../02_World_and_Maps/old_observatory.md)의 [천문원장 오스렐](../03_NPC_Database/osrel.md)(`osrel`) (`osrel` 죽음) · `data/maps/old_observatory.json:11`
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [osrel](../04_Dialogue_Database/osrel.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [천문원장 오스렐](../03_NPC_Database/osrel.md)(`osrel_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `osrel` — 이름의 책에 적힘

## dead_per_neighbor

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [이웃 마타](../03_NPC_Database/per_neighbor.md)(`per_neighbor`) (조건 `met_rowena` 그리고 꺼짐(`per_in_camp`); `per_neighbor` 죽음) · `data/maps/amber_fields.json:906`
- 바꿈: 이름의 책 `per_neighbor` — 이름의 책에 적힘

## dead_pib

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib`) (조건 꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`); `pib` 죽음) · `data/maps/greyear_warren.json:55`
- 켬: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib_well`) (조건 `gw_kids_moved` 그리고 꺼짐(`dead_pib`); `pib_well` 죽음) · `data/maps/greyear_warren.json:68`
- 바꿈: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib_well`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `pib` — 이름의 책에 적힘

## dead_pim

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`) (조건 꺼짐(`db_hagen_done`) 그리고 꺼짐(`dead_pim`); `pim` 죽음) · `data/maps/drowned_bells.json:76`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) (조건 `db_hagen_done` 그리고 꺼짐(`db_bell_right`) 그리고 꺼짐(`db_bell_broken`) 그리고 꺼짐(`db_bell_sold`) 그리고 꺼짐(`dead_pim`); `pim_pit` 죽음) · `data/maps/drowned_bells.json:89`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`) (조건 (`db_bell_right` 또는 `db_bell_broken`) 그리고 꺼짐(`dead_pim`); `pim_after` 죽음) · `data/maps/drowned_bells.json:102`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_runner`) (조건 `db_pim_leaves` 그리고 꺼짐(`dead_pim`); `pim_runner` 죽음) · `data/maps/lent_market.json:350`
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_runner`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 lost (실패)
- 바꿈: 이름의 책 `pim` — 이름의 책에 적힘

## dead_renna

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna_asks`) (조건 `db_oda_covered` 그리고 꺼짐(`renna_answered`) 그리고 꺼짐(`dead_renna`); `renna_asks` 죽음) · `data/maps/calledan.json:612`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna`) (조건 꺼짐(`db_bell_sold`); `renna` 죽음) · `data/maps/drowned_bells.json:62`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna`) (조건 꺼짐(`db_bell_sold`); `renna` 죽음(death_flags)) · `data/maps/drowned_bells.json:62`
- 바꿈: 대화 [db_pim/greet](../04_Dialogue_Database/db_pim.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna_asks`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 에필로그 `byroads/renna_voice` — 에필로그 장면(꺼져 있어야 함)
- 바꿈: 이름의 책 `renna` — 이름의 책에 적힘

## dead_rine_child

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [숲속 캠프](../02_World_and_Maps/camp.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 죽음) · `data/maps/camp.json:314`
- 켬: [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 죽음) · `data/maps/camp_amber.json:319`
- 켬: [재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 죽음) · `data/maps/camp_ash.json:313`
- 켬: [바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 죽음) · `data/maps/camp_cave.json:305`
- 켬: [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 죽음) · `data/maps/camp_city.json:280`
- 켬: [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 죽음) · `data/maps/camp_crag.json:333`
- 켬: [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 죽음) · `data/maps/camp_march.json:333`
- 켬: [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 죽음) · `data/maps/camp_marsh.json:308`
- 켬: [눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 죽음) · `data/maps/camp_snow.json:314`
- 바꾸는 것 없음

## dead_rowena

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [로웨나 마르로우](../03_NPC_Database/rowena.md)(`rowena`) (`rowena` 죽음) · `data/maps/amber_fields.json:1122`
- 바꿈: 이름의 책 `rowena` — 이름의 책에 적힘

## dead_rr_ashcloak_0

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`) (조건 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`); `rr_ashcloak_0` 죽음) · `data/maps/amber_fields.json:1313`
- 바꾸는 것 없음

## dead_rr_hound_0

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_0.md)(`rr_hound_0`) (조건 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`ashcloak_slain`); `rr_hound_0` 죽음) · `data/maps/amber_fields.json:1375`
- 바꾸는 것 없음

## dead_rr_hound_late_0

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md)(`rr_hound_late_0`) (조건 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 `ashcloak_slain` 그리고 (`seen_ashcloak_hunt` 또는 `marok_forgave`); `rr_hound_late_0` 죽음) · `data/maps/amber_fields.json:1404`
- 바꾸는 것 없음

## dead_rr_house_0

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 물든 마법사](../03_NPC_Database/rr_house_0.md)(`rr_house_0`) (조건 `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`); `rr_house_0` 죽음) · `data/maps/amber_fields.json:1272`
- 바꾸는 것 없음

## dead_rud

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) (조건 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_rud`); `rud` 죽음) · `data/maps/charcoal_wood.json:73`
- 켬: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) (조건 (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) 그리고 꺼짐(`dead_rud`); `rud_yard` 죽음) · `data/maps/charcoal_wood.json:86`
- 바꿈: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_ruka

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [루카](../03_NPC_Database/fence_ruka.md)(`fence_ruka`) (`fence_ruka` 죽음(death_flags)) · `data/maps/calledan.json:575`
- 바꾸는 것 없음

## dead_salome

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [조합장 살로메 바인](../03_NPC_Database/salome.md)(`salome`) (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`); `salome` 죽음) · `data/maps/lent_market.json:238`
- 바꿈: 이름의 책 `salome` — 이름의 책에 적힘

## dead_sayra

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra_foe`) (조건 `sayra_fought_last`; `sayra_foe` 죽음) · `data/maps/gnomon.json:1257`
- 바꾸는 것 없음

## dead_selma

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [눈먼 셀마](../03_NPC_Database/selma.md)(`lc_selma`) (`lc_selma` 죽음) · `data/maps/calledan.json:11`
- 바꿈: 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 lost (실패)

## dead_serei

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, leave, solo, talk, x_erase

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_square`) (조건 (`house_protected` 또는 `house_seized`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`); `serei_square` 죽음) · `data/maps/calledan.json:111`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`block_serei`) (조건 `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` 그리고 꺼짐(`dead_serei`); `block_serei` 죽음) · `data/maps/calledan.json:213`
- 켬: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei`) (조건 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`); `serei` 죽음) · `data/maps/house_of_evening.json:23`
- 켬: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_below`) (조건 `serei_went_down` 그리고 꺼짐(`dead_serei`); `serei_below` 죽음) · `data/maps/house_of_evening.json:34`
- 켬: [올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei`) (조건 `serei_met_bruna` 그리고 꺼짐(`dead_serei`); `serei` 죽음) · `data/maps/olune_sanctum.json:69`
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`block_serei`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_below`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 end_serei_dead (완료)
- 바꿈: 이름의 책 `serei` — 이름의 책에 적힘

## dead_tc_corin

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [들보에 깔린 남자](../03_NPC_Database/tc_corin.md)(`corin`) (조건 꺼짐(`tc_freed_corin`) 그리고 꺼짐(`dead_tc_corin`); `corin` 죽음) · `data/maps/tithe_cells.json:156`
- 바꿈: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [들보에 깔린 남자](../03_NPC_Database/tc_corin.md)(`corin`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_teven

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)(`teven`) (조건 꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`); `teven` 죽음) · `data/maps/calledan.json:11`
- 바꿈: 퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) — 퀘스트 단계 end_teven_dead (완료)
- 바꿈: 종 `bell_4` — 종소식 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `teven` — 이름의 책에 적힘

## dead_tis

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) (조건 꺼짐(`tis_fled_toll`) 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`tis_at_march`); `tis` 죽음) · `data/maps/ashbrook_vale.json:751`
- 켬: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) (`tis` 죽음) · `data/maps/tithe_cells.json:14`
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_torvan

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) (조건 꺼짐(`torvan_recruited`) 그리고 꺼짐(`torvan_at_march`); `torvan` 죽음) · `data/maps/ashbrook_vale.json:701`
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 인물·적 등장 조건(꺼져 있어야 함)

## dead_tower_captain

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, x_erase

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [두목 하르트 벤](../03_NPC_Database/tower_captain.md)(`tower_captain`) (`tower_captain` 죽음) · `data/maps/ashbrook_vale.json:745`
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

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)(`trick`) (조건 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`); `trick` 죽음) · `data/maps/lent_market.json:289`
- 바꿈: 이름의 책 `trick` — 이름의 책에 적힘

## dead_vello

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [저울지기 벨로](../03_NPC_Database/vello.md)(`vello`) (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`); `vello` 죽음) · `data/maps/lent_market.json:225`
- 바꿈: 이름의 책 `vello` — 이름의 책에 적힘

## dead_vesperon

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, leave, min_fight, side_fight

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md)의 [베스페론](../03_NPC_Database/vesperon.md)(`vesperon`) (`vesperon` 죽음) · `data/maps/gnomon.json:1245`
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

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_eaves`) (조건 `nh_yol_free` 그리고 꺼짐(`dead_yol_harn`); `yol_eaves` 죽음) · `data/maps/noonhold.json:40`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_cell`) (조건 꺼짐(`nh_yol_free`) 그리고 꺼짐(`nh_yol_burned`) 그리고 꺼짐(`dead_yol_harn`); `yol_cell` 죽음) · `data/maps/noonhold.json:43`
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_eaves`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_cell`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `yol_harn` — 이름의 책에 적힘

## dead_yug

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [시계지기 유그](../03_NPC_Database/yug.md)(`yug`) (조건 꺼짐(`dead_yug`); `yug` 죽음) · `data/maps/starwreck.json:36`
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [시계지기 유그](../03_NPC_Database/yug.md)(`yug`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `yug` — 이름의 책에 적힘

## dead_yus

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) (조건 `lm_dariya_free` 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_yus`); `yus_well` 죽음) · `data/maps/lent_market.json:264`
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 이름의 책 `yus` — 이름의 책에 적힘

## debt_forged

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [debt_collector/forged](../04_Dialogue_Database/debt_collector.md#node-forged) 「여기 영수증이에요. 영주가 벌써 치렀어요.」 (기만(매력) DC 15 성공) · `data/dialogues/debt_collector.json:111`
- 바꿈: 대화 [debt_collector](../04_Dialogue_Database/debt_collector.md) — 시작 노드 갈림(settled)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md) — 퀘스트 단계 forged (완료)

## debt_shifted_to_odric

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [debt_collector/odric](../04_Dialogue_Database/debt_collector.md#node-odric) 「빚은 영주가 졌잖아요. 서명한 사람한테 가서 받아요.」 (설득(매력) DC 16 성공) · `data/dialogues/debt_collector.json:94`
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

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [beast_den_alpha/told](../04_Dialogue_Database/beast_den_alpha.md#node-told) 「골짜기의 늑대가 말했어. 여기 안 깬 아이가 있다고.」 (조건 `den_pup_known`) · `data/dialogues/beast_den_alpha.json:17`
- 켬: 대화 [beast_den_alpha/heart](../04_Dialogue_Database/beast_den_alpha.md#node-heart) 「(새끼의 가슴에 손을 대 보게 해 달라고 한다)」 (의학(지혜) DC 13 성공) · `data/dialogues/beast_den_alpha.json:22`
- 켬: 대화 [beast_den_alpha/wait](../04_Dialogue_Database/beast_den_alpha.md#node-wait) 「해가 지면 깨어날지도 몰라. 우리가 그걸 하러 가는 길이야.」 (조건 `animals`) · `data/dialogues/beast_den_alpha.json:23`
- 켬: 대화 [beast_den_alpha/let](../04_Dialogue_Database/beast_den_alpha.md#node-let) 「(천천히 뒤로 물러나 앉는다)」 (동물 조련(지혜) DC 14 성공) · `data/dialogues/beast_den_alpha.json:24`
- 바꿈: 동료끼리의 말 `banter_den_wolves` — 동료끼리의 말

## disguised

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 코드 `disguised` (주문 효과) · `scripts/rules/effects/disguise.gd:19`
- 바꿈: 대화 [bandit_toll/greet](../04_Dialogue_Database/bandit_toll.md#node-greet) 선택지 9 — 선택지 조건
- 바꿈: 대화 [cw_jailer/greet](../04_Dialogue_Database/cw_jailer.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 대화 [lg_turnkey/greet](../04_Dialogue_Database/lg_turnkey.md#node-greet) 선택지 6 — 선택지 조건
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 8 — 선택지 조건
- 바꿈: 대화 [nh_gav/greet](../04_Dialogue_Database/nh_gav.md#node-greet) 선택지 8 — 선택지 조건
- 바꿈: 대화 [tc_gaoler/greet](../04_Dialogue_Database/tc_gaoler.md#node-greet) 선택지 6 — 선택지 조건

## dn_all

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_vasco/all](../04_Dialogue_Database/sq_vasco.md#node-all) 「둔칸의 하루. 그리고 그동안 빼돌린 것도 전부.」 (조건 `dn_asked` 그리고 [소지품: foreman_ledger]) · `data/dialogues/sq_vasco.json:15`
- 바꾸는 것 없음

## dn_asked

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_duncan/what](../04_Dialogue_Database/sq_duncan.md#node-what) 「하루치라뇨?」 · `data/dialogues/sq_duncan.json:11`
- 켬: 대화 [sq_duncan/who](../04_Dialogue_Database/sq_duncan.md#node-who) 「누가 안 줬어요?」 · `data/dialogues/sq_duncan.json:12`
- 바꿈: 대화 [sq_odette/ask](../04_Dialogue_Database/sq_odette.md#node-ask) 선택지 3 — 선택지 조건
- 바꿈: 대화 [sq_vasco/greet](../04_Dialogue_Database/sq_vasco.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [받지 못한 품삯](../05_Quest_Database/sq_wages.md) — 퀘스트 시작
- 바꿈: 퀘스트 [받지 못한 품삯](../05_Quest_Database/sq_wages.md) — 퀘스트 단계 ask

## dn_box

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_duncan/morning](../04_Dialogue_Database/sq_duncan.md#node-morning) 「(봉한 상자를 건넨다) 당신 하루가 이 안에 섞여 있어요.」 (조건 [소지품: sealed_box] 그리고 `rw_choice`) · `data/dialogues/sq_duncan.json:17`
- 바꿈: 대화 [sq_odette/after](../04_Dialogue_Database/sq_odette.md#node-after) 선택지 1 — 선택지 조건

## dn_bro

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [sq_duncan/bro](../04_Dialogue_Database/sq_duncan.md#node-bro) 「형 이름이 뭐라고 했죠?」 (조건 꺼짐(`dn_bro`)) · `data/dialogues/sq_duncan.json:13`
- 켬: 대화 [sq_duncan/paid](../04_Dialogue_Database/sq_duncan.md#node-paid) 「(모래병을 건넨다) 당신 하루예요.」 (조건 [소지품: wage_day]) · `data/dialogues/sq_duncan.json:16`
- 켬: 대화 [sq_duncan/morning](../04_Dialogue_Database/sq_duncan.md#node-morning) 「(봉한 상자를 건넨다) 당신 하루가 이 안에 섞여 있어요.」 (조건 [소지품: sealed_box] 그리고 `rw_choice`) · `data/dialogues/sq_duncan.json:17`
- 켬: 대화 [sq_duncan/freed](../04_Dialogue_Database/sq_duncan.md#node-freed) · `data/dialogues/sq_duncan.json:19`
- 바꿈: 대화 [sq_corbin/greet](../04_Dialogue_Database/sq_corbin.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [sq_duncan/again](../04_Dialogue_Database/sq_duncan.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## dn_done

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [sq_duncan/paid](../04_Dialogue_Database/sq_duncan.md#node-paid) 「(모래병을 건넨다) 당신 하루예요.」 (조건 [소지품: wage_day]) · `data/dialogues/sq_duncan.json:16`
- 켬: 대화 [sq_duncan/morning](../04_Dialogue_Database/sq_duncan.md#node-morning) 「(봉한 상자를 건넨다) 당신 하루가 이 안에 섞여 있어요.」 (조건 [소지품: sealed_box] 그리고 `rw_choice`) · `data/dialogues/sq_duncan.json:17`
- 켬: 대화 [sq_duncan/freed](../04_Dialogue_Database/sq_duncan.md#node-freed) · `data/dialogues/sq_duncan.json:19`
- 바꿈: 대화 [sq_corbin/duncan](../04_Dialogue_Database/sq_corbin.md#node-duncan) 선택지 1 — 선택지 조건
- 바꿈: 대화 [sq_corbin/duncan](../04_Dialogue_Database/sq_corbin.md#node-duncan) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sq_corbin/duncan](../04_Dialogue_Database/sq_corbin.md#node-duncan) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sq_duncan](../04_Dialogue_Database/sq_duncan.md) — 시작 노드 갈림(done)
- 바꿈: 퀘스트 [받지 못한 품삯](../05_Quest_Database/sq_wages.md) — 퀘스트 단계 done (완료)

## dn_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_duncan/greet](../04_Dialogue_Database/sq_duncan.md#node-greet) · `data/dialogues/sq_duncan.json:10`
- 바꿈: 대화 [sq_duncan](../04_Dialogue_Database/sq_duncan.md) — 시작 노드 갈림(again)
- 바꿈: 대화 [sq_vasco/name](../04_Dialogue_Database/sq_vasco.md#node-name) 선택지 1 — 선택지 조건

## dn_paid

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [sq_duncan/paid](../04_Dialogue_Database/sq_duncan.md#node-paid) 「(모래병을 건넨다) 당신 하루예요.」 (조건 [소지품: wage_day]) · `data/dialogues/sq_duncan.json:16`
- 켬: 대화 [sq_duncan/freed](../04_Dialogue_Database/sq_duncan.md#node-freed) · `data/dialogues/sq_duncan.json:19`
- 바꾸는 것 없음

## dn_quest

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_duncan/ok](../04_Dialogue_Database/sq_duncan.md#node-ok) 「하루치, 받아다 줄게요.」 (조건 꺼짐(`dn_bro`)) · `data/dialogues/sq_duncan.json:14`
- 바꾸는 것 없음

## dn_won

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_vasco/give](../04_Dialogue_Database/sq_vasco.md#node-give) 「두 명이요? 열이 되면 조합이 물어볼 텐데요.」 (조건 `dn_asked`; 설득(매력) DC 14 성공) · `data/dialogues/sq_vasco.json:13`
- 켬: 대화 [sq_vasco/all](../04_Dialogue_Database/sq_vasco.md#node-all) 「둔칸의 하루. 그리고 그동안 빼돌린 것도 전부.」 (조건 `dn_asked` 그리고 [소지품: foreman_ledger]) · `data/dialogues/sq_vasco.json:15`
- 켬: 대화 [sq_vasco/bribe](../04_Dialogue_Database/sq_vasco.md#node-bribe) 「하루하고, 입 다무는 값으로 금화 마흔.」 (조건 `dn_asked` 그리고 [소지품: foreman_ledger]) · `data/dialogues/sq_vasco.json:16`
- 바꿈: 대화 [sq_vasco](../04_Dialogue_Database/sq_vasco.md) — 시작 노드 갈림(won)
- 바꿈: 대화 [sq_vasco/greet](../04_Dialogue_Database/sq_vasco.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sq_vasco/dun](../04_Dialogue_Database/sq_vasco.md#node-dun) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sq_vasco/name](../04_Dialogue_Database/sq_vasco.md#node-name) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sq_vasco/deny](../04_Dialogue_Database/sq_vasco.md#node-deny) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [받지 못한 품삯](../05_Quest_Database/sq_wages.md) — 퀘스트 단계 won

## dream1_seen

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [dream_garden_1/accept](../04_Dialogue_Database/dream_garden_1.md#node-accept) 「(손을 잡는다) 어떻게 쓰는 건지 알려 주세요.」 · `data/dialogues/dream_garden_1.json:168`
- 켬: 대화 [dream_garden_1/refuse](../04_Dialogue_Database/dream_garden_1.md#node-refuse) 「(손을 뺀다) 내 것도 아닌 힘은 됐어요.」 · `data/dialogues/dream_garden_1.json:186`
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

- 켬: 대화 [kiln_couple/bowls](../04_Dialogue_Database/kiln_couple.md#node-bowls) 「사발이 일곱 개예요. 두 분인데.」 (통찰(지혜) DC 12 성공) · `data/dialogues/kiln_couple.json:97`
- 바꾸는 것 없음

## ended_bruna

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk

- 켬: 대화 [bond_bruna_3/over](../04_Dialogue_Database/bond_bruna_3.md#node-over) 「그 약속은 못 하겠어요. 우리 여기까지 해요.」 · `data/dialogues/bond_bruna_3.json:17`
- 켬: 대화 [camp_bruna_act1/close_end](../04_Dialogue_Database/camp_bruna_act1.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: bruna]) · `data/dialogues/camp_bruna_act1.json:21`
- 켬: 대화 [camp_bruna_act2/close_end](../04_Dialogue_Database/camp_bruna_act2.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: bruna]) · `data/dialogues/camp_bruna_act2.json:21`
- 켬: 대화 [camp_bruna_act3/close_end](../04_Dialogue_Database/camp_bruna_act3.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: bruna]) · `data/dialogues/camp_bruna_act3.json:17`
- 바꿈: 에필로그 `love_bruna` — 에필로그 묶음 love_bruna(꺼져 있어야 함)

## ended_iren

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: dead, leave

- 켬: 대화 [bond_iren_3/over](../04_Dialogue_Database/bond_iren_3.md#node-over) 「나는 끝을 아는 사랑을 할 자신이 없어요.」 · `data/dialogues/bond_iren_3.json:17`
- 켬: 대화 [camp_iren_act1/close_end](../04_Dialogue_Database/camp_iren_act1.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: iren]) · `data/dialogues/camp_iren_act1.json:18`
- 켬: 대화 [camp_iren_act2/close_end](../04_Dialogue_Database/camp_iren_act2.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: iren]) · `data/dialogues/camp_iren_act2.json:19`
- 켬: 대화 [camp_iren_act3/close_end](../04_Dialogue_Database/camp_iren_act3.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: iren]) · `data/dialogues/camp_iren_act3.json:16`
- 바꿈: 에필로그 `love_iren` — 에필로그 묶음 love_iren(꺼져 있어야 함)

## ended_isern

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [bond_isern_3/over](../04_Dialogue_Database/bond_isern_3.md#node-over) 「그 사람 이야기를 먼저 끝내요. 나는 여기까지 할게요.」 · `data/dialogues/bond_isern_3.json:17`
- 켬: 대화 [camp_isern_act1/close_end](../04_Dialogue_Database/camp_isern_act1.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: isern]) · `data/dialogues/camp_isern_act1.json:20`
- 켬: 대화 [camp_isern_act2/close_end](../04_Dialogue_Database/camp_isern_act2.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: isern]) · `data/dialogues/camp_isern_act2.json:20`
- 켬: 대화 [camp_isern_act3/close_end](../04_Dialogue_Database/camp_isern_act3.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: isern]) · `data/dialogues/camp_isern_act3.json:16`
- 바꿈: 에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함)

## ended_leonic

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, x_rite

- 켬: 대화 [bond_leonic_3/over](../04_Dialogue_Database/bond_leonic_3.md#node-over) 「잃을 것을 세는 순간, 이미 답이 나온 것 같아요.」 · `data/dialogues/bond_leonic_3.json:17`
- 켬: 대화 [camp_leonic_act1/close_end](../04_Dialogue_Database/camp_leonic_act1.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: leonic]) · `data/dialogues/camp_leonic_act1.json:21`
- 켬: 대화 [camp_leonic_act2/close_end](../04_Dialogue_Database/camp_leonic_act2.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: leonic]) · `data/dialogues/camp_leonic_act2.json:19`
- 켬: 대화 [camp_leonic_act3/close_end](../04_Dialogue_Database/camp_leonic_act3.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: leonic]) · `data/dialogues/camp_leonic_act3.json:16`
- 바꿈: 에필로그 `love_leonic` — 에필로그 묶음 love_leonic(꺼져 있어야 함)

## ended_orso

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [bond_orso_3/over](../04_Dialogue_Database/bond_orso_3.md#node-over) 「아니요. 이건 나는 못 덮어요.」 · `data/dialogues/bond_orso_3.json:17`
- 켬: 대화 [camp_orso_act1/close_end](../04_Dialogue_Database/camp_orso_act1.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: orso]) · `data/dialogues/camp_orso_act1.json:19`
- 켬: 대화 [camp_orso_act2/close_end](../04_Dialogue_Database/camp_orso_act2.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: orso]) · `data/dialogues/camp_orso_act2.json:19`
- 켬: 대화 [camp_orso_act3/close_end](../04_Dialogue_Database/camp_orso_act3.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: orso]) · `data/dialogues/camp_orso_act3.json:17`
- 바꿈: 에필로그 `love_orso` — 에필로그 묶음 love_orso(꺼져 있어야 함)

## ended_sayra

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, king, seat, side, talk, x_rite, x_walk

- 켬: 대화 [bond_sayra_3/over](../04_Dialogue_Database/bond_sayra_3.md#node-over) 「당신은 먼저 자기 손부터 잡아야 할 것 같아요.」 · `data/dialogues/bond_sayra_3.json:17`
- 켬: 대화 [camp_sayra_act1/close_end](../04_Dialogue_Database/camp_sayra_act1.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: sayra]) · `data/dialogues/camp_sayra_act1.json:21`
- 켬: 대화 [camp_sayra_act2/close_end](../04_Dialogue_Database/camp_sayra_act2.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: sayra]) · `data/dialogues/camp_sayra_act2.json:20`
- 켬: 대화 [camp_sayra_act3/close_end](../04_Dialogue_Database/camp_sayra_act3.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: sayra]) · `data/dialogues/camp_sayra_act3.json:22`
- 바꿈: 에필로그 `love_sayra` — 에필로그 묶음 love_sayra(꺼져 있어야 함)

## ended_tis

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, side, side_fight, talk

- 켬: 대화 [bond_tis_3/over](../04_Dialogue_Database/bond_tis_3.md#node-over) 「…나도 모르겠어요. 모르는 채로는 못 하겠어요.」 · `data/dialogues/bond_tis_3.json:17`
- 켬: 대화 [camp_tis_act1/close_end](../04_Dialogue_Database/camp_tis_act1.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: tis]) · `data/dialogues/camp_tis_act1.json:21`
- 켬: 대화 [camp_tis_act2/close_end](../04_Dialogue_Database/camp_tis_act2.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: tis]) · `data/dialogues/camp_tis_act2.json:21`
- 바꿈: 에필로그 `love_tis` — 에필로그 묶음 love_tis(꺼져 있어야 함)

## ended_torvan

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk

- 켬: 대화 [bond_torvan_3/over](../04_Dialogue_Database/bond_torvan_3.md#node-over) 「나는 누구의 두 번째로는 못 살아요. 미안해요.」 · `data/dialogues/bond_torvan_3.json:17`
- 켬: 대화 [camp_torvan_act1/close_end](../04_Dialogue_Database/camp_torvan_act1.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: torvan]) · `data/dialogues/camp_torvan_act1.json:23`
- 켬: 대화 [camp_torvan_act2/close_end](../04_Dialogue_Database/camp_torvan_act2.md#node-close_end) 「…할 말이 있어요. 우리, 그만해요.」 (조건 [love: torvan]) · `data/dialogues/camp_torvan_act2.json:22`
- 바꿈: 에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함)

## evening_lamp_broken

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight

- 켬: 대화 [abbess_serei/freed_fight](../04_Dialogue_Database/abbess_serei.md#node-freed_fight) 「(저녁 등불을 깬다)」 (조건 꺼짐(`evening_lamp_broken`)) · `data/dialogues/abbess_serei.json:54`
- 켬: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 물체·장치 `evening_lamp` (물체 부숨) · `data/maps/house_of_evening.json:345`
- 바꿈: 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(lamp_broken)
- 바꿈: 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 6 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_0.md)(`long_shadow_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_0.md)(`long_shadow_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_2.md)(`long_shadow_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 맵 변화 `evening_lamp_broken` — 맵 변화: break
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mood5` — 빛과 색이 바뀜(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `story5` — 바닥 이야기 장면이 나타남
- 바꿈: 컷신 `evening_shelter`([저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)) — 컷신 조건(꺼져 있어야 함)
- 바꿈: 사건 장부 `d_evening_lamp_broken` — 사건 장부

## eye_lent

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 코드 `brand` (대화 효과 brand/lend_player·lend_ally) · `scripts/rules/brand.gd:110`
- 끔: 코드 `brand` (눈을 돌려받음) · `scripts/rules/brand.gd:119`
- 바꿈: 대화 [camp_leonic_act2/greet](../04_Dialogue_Database/camp_leonic_act2.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 대화 [lamplighter_bells/deal](../04_Dialogue_Database/lamplighter_bells.md#node-deal) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lamplighter_bells/deal](../04_Dialogue_Database/lamplighter_bells.md#node-deal) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [lamplighter_bells/deal](../04_Dialogue_Database/lamplighter_bells.md#node-deal) 선택지 3 — 선택지 조건

## eye_returned

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 코드 `brand` (대화 효과 brand/return 또는 점등인이 죽음) · `scripts/rules/brand.gd:118`
- 바꾸는 것 없음

## farm_cellar_known

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 농가 지하실 입구 `farm_cellar` (살펴보기 성공) · `data/maps/ashbrook_vale.json:1352`
- 바꿈: 대화 [st_settler_a](../04_Dialogue_Database/st_settler_a.md) — 시작 노드 갈림(cellar)

## favor_bruna_2

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_bruna](../04_Dialogue_Database/favor_bruna.md) — 시작 노드 갈림(second)

## favor_bruna_3

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_bruna](../04_Dialogue_Database/favor_bruna.md) — 시작 노드 갈림(last)

## favor_iren_2

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_iren](../04_Dialogue_Database/favor_iren.md) — 시작 노드 갈림(second)

## favor_iren_3

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_iren](../04_Dialogue_Database/favor_iren.md) — 시작 노드 갈림(last)

## favor_isern_2

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_isern](../04_Dialogue_Database/favor_isern.md) — 시작 노드 갈림(second)

## favor_isern_3

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_isern](../04_Dialogue_Database/favor_isern.md) — 시작 노드 갈림(last)

## favor_leonic_2

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_leonic](../04_Dialogue_Database/favor_leonic.md) — 시작 노드 갈림(second)

## favor_leonic_3

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_leonic](../04_Dialogue_Database/favor_leonic.md) — 시작 노드 갈림(last)

## favor_orso_2

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_orso](../04_Dialogue_Database/favor_orso.md) — 시작 노드 갈림(second)

## favor_orso_3

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_orso](../04_Dialogue_Database/favor_orso.md) — 시작 노드 갈림(last)

## favor_sayra_2

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_sayra](../04_Dialogue_Database/favor_sayra.md) — 시작 노드 갈림(second)

## favor_sayra_3

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_sayra](../04_Dialogue_Database/favor_sayra.md) — 시작 노드 갈림(last)

## favor_tis_2

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_tis](../04_Dialogue_Database/favor_tis.md) — 시작 노드 갈림(second)

## favor_tis_3

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_tis](../04_Dialogue_Database/favor_tis.md) — 시작 노드 갈림(last)

## favor_torvan_2

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_torvan](../04_Dialogue_Database/favor_torvan.md) — 시작 노드 갈림(second)

## favor_torvan_3

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [favor_torvan](../04_Dialogue_Database/favor_torvan.md) — 시작 노드 갈림(last)

## fears_captain

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [bandit_toll/greet](../04_Dialogue_Database/bandit_toll.md#node-greet) · `data/dialogues/bandit_toll.json:10`
- 바꿈: 대화 [bandit_toll/greet](../04_Dialogue_Database/bandit_toll.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [bandit_toll/greet](../04_Dialogue_Database/bandit_toll.md#node-greet) 선택지 3 — 선택지 조건

## fenel_beaten

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [fenel_vault/beaten](../04_Dialogue_Database/fenel_vault.md#node-beaten) 「(문을 먼저 막는다)」 (운동(근력) DC 13 성공) · `data/dialogues/fenel_vault.json:234`
- 바꿈: 대화 [fenel_last/king](../04_Dialogue_Database/fenel_last.md#node-king) 선택지 2 — 선택지 조건

## fenel_closed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [fenel_last/woke](../04_Dialogue_Database/fenel_last.md#node-woke) 「첫 줄 사람들, 깨어났어요. 장부엔 아직 안 적혔겠지만.」 (조건 `house_kept_freed`) · `data/dialogues/fenel_last.json:124`
- 켬: 대화 [fenel_last/named](../04_Dialogue_Database/fenel_last.md#node-named) 「그 줄에 이름을 적어요. 당신 손으로.」 · `data/dialogues/fenel_last.json:150`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건(꺼져 있어야 함)

## fenel_found_line

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [fenel_vault/found](../04_Dialogue_Database/fenel_vault.md#node-found) 「(어깨 너머로 읽는다) 남는 하나 옆에 글씨가 달라요. 나중에 끼워 넣은 줄이에요.」 (조건 `fenel_seeks_self`; 조사(지능) DC 13 성공) · `data/dialogues/fenel_vault.json:150`
- 바꾸는 것 없음

## fenel_ledger_given

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [fenel_last/woke](../04_Dialogue_Database/fenel_last.md#node-woke) 「첫 줄 사람들, 깨어났어요. 장부엔 아직 안 적혔겠지만.」 (조건 `house_kept_freed`) · `data/dialogues/fenel_last.json:120`
- 켬: 대화 [fenel_last/named](../04_Dialogue_Database/fenel_last.md#node-named) 「그 줄에 이름을 적어요. 당신 손으로.」 · `data/dialogues/fenel_last.json:146`
- 켬: 대화 [fenel_last/king_yes](../04_Dialogue_Database/fenel_last.md#node-king_yes) 「맞아요. 전부 맞아요. 그게 문제예요.」 · `data/dialogues/fenel_last.json:219`
- 바꿈: 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 5 — 선택지 조건

## fenel_left

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [fenel_vault/slip](../04_Dialogue_Database/fenel_vault.md#node-slip) 「(문을 먼저 막는다)」 (운동(근력) DC 13 실패) · `data/dialogues/fenel_vault.json:256`
- 바꾸는 것 없음

## fenel_mother_woke

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [fenel_last/woke](../04_Dialogue_Database/fenel_last.md#node-woke) 「첫 줄 사람들, 깨어났어요. 장부엔 아직 안 적혔겠지만.」 (조건 `house_kept_freed`) · `data/dialogues/fenel_last.json:116`
- 바꿈: 에필로그 `byroads/fenel_mother` — 에필로그 장면

## fenel_named

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [fenel_last/woke](../04_Dialogue_Database/fenel_last.md#node-woke) 「첫 줄 사람들, 깨어났어요. 장부엔 아직 안 적혔겠지만.」 (조건 `house_kept_freed`) · `data/dialogues/fenel_last.json:112`
- 켬: 대화 [fenel_last/named](../04_Dialogue_Database/fenel_last.md#node-named) 「그 줄에 이름을 적어요. 당신 손으로.」 · `data/dialogues/fenel_last.json:142`
- 바꿈: 에필로그 `byroads/fenel_name` — 에필로그 장면

## fenel_seeks_self

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [fenel_note/back](../04_Dialogue_Database/fenel_note.md#node-back) 「(뒷면을 본다)」 · `data/dialogues/fenel_note.json:49`
- 바꿈: 대화 [fenel_last/king](../04_Dialogue_Database/fenel_last.md#node-king) 선택지 2 — 선택지 조건
- 바꿈: 대화 [fenel_vault/greet](../04_Dialogue_Database/fenel_vault.md#node-greet) 선택지 2 — 선택지 조건

## fenel_shared

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [fenel_vault/share](../04_Dialogue_Database/fenel_vault.md#node-share) 「같이 찾아요. 우리가 본 이름을 다 불러 줄게요.」 (조건 `fenel_seeks_self`) · `data/dialogues/fenel_vault.json:124`
- 켬: 대화 [fenel_vault/found](../04_Dialogue_Database/fenel_vault.md#node-found) 「(어깨 너머로 읽는다) 남는 하나 옆에 글씨가 달라요. 나중에 끼워 넣은 줄이에요.」 (조건 `fenel_seeks_self`; 조사(지능) DC 13 성공) · `data/dialogues/fenel_vault.json:146`
- 바꿈: 대화 [fenel_last/king](../04_Dialogue_Database/fenel_last.md#node-king) 선택지 2 — 선택지 조건

## fenel_trail_1

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [fenel_note/greet](../04_Dialogue_Database/fenel_note.md#node-greet) · `data/dialogues/fenel_note.json:20`
- 바꿈: 대화 [fenel_note](../04_Dialogue_Database/fenel_note.md) — 자리 대화 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건

## fenel_vault_done

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [fenel_vault/share](../04_Dialogue_Database/fenel_vault.md#node-share) 「같이 찾아요. 우리가 본 이름을 다 불러 줄게요.」 (조건 `fenel_seeks_self`) · `data/dialogues/fenel_vault.json:128`
- 켬: 대화 [fenel_vault/found](../04_Dialogue_Database/fenel_vault.md#node-found) 「(어깨 너머로 읽는다) 남는 하나 옆에 글씨가 달라요. 나중에 끼워 넣은 줄이에요.」 (조건 `fenel_seeks_self`; 조사(지능) DC 13 성공) · `data/dialogues/fenel_vault.json:154`
- 켬: 대화 [fenel_vault/beaten](../04_Dialogue_Database/fenel_vault.md#node-beaten) 「(문을 먼저 막는다)」 (운동(근력) DC 13 성공) · `data/dialogues/fenel_vault.json:238`
- 켬: 대화 [fenel_vault/slip](../04_Dialogue_Database/fenel_vault.md#node-slip) 「(문을 먼저 막는다)」 (운동(근력) DC 13 실패) · `data/dialogues/fenel_vault.json:260`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) — 인물·적 등장 조건(꺼져 있어야 함)

## fest_march_done

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켜는 곳 없음
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등을 든 사람](../03_NPC_Database/calledan__march_0.md)(`march_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등을 든 사람](../03_NPC_Database/calledan__march_0.md)(`march_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등을 든 사람](../03_NPC_Database/calledan__march_0.md)(`march_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등을 든 사람](../03_NPC_Database/calledan__march_0.md)(`march_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등을 든 사람](../03_NPC_Database/calledan__march_0.md)(`march_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등을 든 사람](../03_NPC_Database/calledan__march_0.md)(`march_5`) — 인물·적 등장 조건(꺼져 있어야 함)

## ff_bed_burned

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ff_elke/bed](../04_Dialogue_Database/ff_elke.md#node-bed) 「그 침대를 쓸게요.」 (조건 꺼짐(`ff_fuel`)) · `data/dialogues/ff_elke.json:17`
- 바꾸는 것 없음

## ff_elke_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ff_elke/greet](../04_Dialogue_Database/ff_elke.md#node-greet) · `data/dialogues/ff_elke.json:10`
- 바꿈: 대화 [ff_elke](../04_Dialogue_Database/ff_elke.md) — 시작 노드 갈림(again)
- 바꿈: 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 시작
- 바꿈: 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 elke

## ff_fuel

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ff_elke/bed](../04_Dialogue_Database/ff_elke.md#node-bed) 「그 침대를 쓸게요.」 (조건 꺼짐(`ff_fuel`)) · `data/dialogues/ff_elke.json:17`
- 켬: 대화 [ff_mup/coal_yes](../04_Dialogue_Database/ff_mup.md#node-coal_yes) 「숯이 있으면 조금만 나눠 줘요.」 (조건 (`cw_deal` 또는 `cw_drove` 또는 `cw_sent_half`) 그리고 꺼짐(`ff_fuel`)) · `data/dialogues/ff_mup.json:13`
- 바꿈: 대화 [ff_elke/how](../04_Dialogue_Database/ff_elke.md#node-how) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ff_elke/giant](../04_Dialogue_Database/ff_elke.md#node-giant) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ff_elke/again](../04_Dialogue_Database/ff_elke.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_low` — 장치 사용 조건
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_mid` — 장치 사용 조건
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_up` — 장치 사용 조건
- 바꿈: 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 fuel

## ff_gave_coal

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ff_mup/gave](../04_Dialogue_Database/ff_mup.md#node-gave) 「(가진 숯을 불에 넣어 준다)」 (조건 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_sent_half`) 그리고 꺼짐(`ff_fuel`) 그리고 [소지품: lump_of_coal] 그리고 꺼짐(`ff_gave_coal`)) · `data/dialogues/ff_mup.json:15`
- 바꿈: 대화 [ff_mup/coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## ff_hruna_deal

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ff_hruna/notyet](../04_Dialogue_Database/ff_hruna.md#node-notyet) 「뱃사공들은 봄마다 이 강을 열었어요. 아무도 빠져 죽지 않게.」 (설득(매력) DC 20 실패) · `data/dialogues/ff_hruna.json:15`
- 켬: 대화 [ff_hruna/worm](../04_Dialogue_Database/ff_hruna.md#node-worm) 「왜 따뜻한지 알아냈어요. 벽 안쪽에 뜨거운 것이 자고 있어요.」 (조건 `ff_worm_seen`) · `data/dialogues/ff_hruna.json:16`
- 바꿈: 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md) — 시작 노드 갈림(deal)

## ff_hruna_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ff_hruna/greet](../04_Dialogue_Database/ff_hruna.md#node-greet) · `data/dialogues/ff_hruna.json:10`
- 바꿈: 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md) — 시작 노드 갈림(family)
- 바꿈: 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 시작
- 바꿈: 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 hruna

## ff_hruna_yes

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ff_hruna/yes](../04_Dialogue_Database/ff_hruna.md#node-yes) · `data/dialogues/ff_hruna.json:18`
- 켬: 대화 [ff_hruna/yes2](../04_Dialogue_Database/ff_hruna.md#node-yes2) 「뱃사공들은 봄마다 이 강을 열었어요. 아무도 빠져 죽지 않게.」 (설득(매력) DC 20 성공) · `data/dialogues/ff_hruna.json:19`
- 바꿈: 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md) — 시작 노드 갈림(wait)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_low` — 장치 사용 조건
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_mid` — 장치 사용 조건
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_up` — 장치 사용 조건

## ff_iskil_liked

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ff_iskil/wait](../04_Dialogue_Database/ff_iskil.md#node-wait) 「(이야기가 끝날 때까지 기다린다)」 · `data/dialogues/ff_iskil.json:11`
- 바꾸는 것 없음

## ff_iskil_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ff_iskil/greet](../04_Dialogue_Database/ff_iskil.md#node-greet) · `data/dialogues/ff_iskil.json:10`
- 바꿈: 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(again)

## ff_iskil_yes

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ff_iskil/thaw](../04_Dialogue_Database/ff_iskil.md#node-thaw) 「얼음이 풀리면 너도 자랄 거야.」 (조건 `ff_tally`) · `data/dialogues/ff_iskil.json:17`
- 바꿈: 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(grown)
- 바꿈: 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(friend)
- 바꿈: 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent)
- 바꿈: 에필로그 `byroads/ff_wings` — 에필로그 장면

## ff_jammed

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_low` (조건 `ff_fuel` 그리고 (`ff_hruna_yes` 또는 `dead_ff_hruna`); 장치 작동 — 순서 틀림) · `data/maps/frozen_ford.json:412`
- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_mid` (조건 `ff_fuel` 그리고 (`ff_hruna_yes` 또는 `dead_ff_hruna`); 장치 작동 — 순서 틀림) · `data/maps/frozen_ford.json:446`
- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_up` (조건 `ff_fuel` 그리고 (`ff_hruna_yes` 또는 `dead_ff_hruna`); 장치 작동 — 순서 틀림) · `data/maps/frozen_ford.json:480`
- 바꾸는 것 없음

## ff_left

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ff_elke/stay](../04_Dialogue_Database/ff_elke.md#node-stay) 「무서우면 이대로 두어도 돼요.」 · `data/dialogues/ff_elke.json:23`
- 바꿈: 대화 [ff_elke](../04_Dialogue_Database/ff_elke.md) — 시작 노드 갈림(lit)(꺼져 있어야 함)
- 바꿈: 대화 [ff_elke](../04_Dialogue_Database/ff_elke.md) — 시작 노드 갈림(left)
- 바꿈: 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 left (완료)
- 바꿈: 에필로그 `byroads/ff_still` — 에필로그 장면

## ff_lit

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_low` (조건 `ff_fuel` 그리고 (`ff_hruna_yes` 또는 `dead_ff_hruna`); 장치 작동(순서 1.0/3.0번째)) · `data/maps/frozen_ford.json:412`
- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_mid` (조건 `ff_fuel` 그리고 (`ff_hruna_yes` 또는 `dead_ff_hruna`); 장치 작동(순서 2.0/3.0번째)) · `data/maps/frozen_ford.json:446`
- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_up` (조건 `ff_fuel` 그리고 (`ff_hruna_yes` 또는 `dead_ff_hruna`); 장치 작동(순서 3.0/3.0번째)) · `data/maps/frozen_ford.json:480`
- 바꿈: 대화 [ff_elke](../04_Dialogue_Database/ff_elke.md) — 시작 노드 갈림(lit)
- 바꿈: 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 lit

## ff_mog_home

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ff_iskil/thaw](../04_Dialogue_Database/ff_iskil.md#node-thaw) 「얼음이 풀리면 너도 자랄 거야.」 (조건 `ff_tally`) · `data/dialogues/ff_iskil.json:17`
- 켬: 대화 [ff_iskil/letgo](../04_Dialogue_Database/ff_iskil.md#node-letgo) 「아이는 할머니한테 돌려보내자. 기다리고 있어.」 (조건 꺼짐(`ff_mog_home`); 설득(매력) DC 15 성공) · `data/dialogues/ff_iskil.json:19`
- 켬: 대화 [ff_mog/home](../04_Dialogue_Database/ff_mog.md#node-home) 「(함께 눈을 감겨 준다)」 · `data/dialogues/ff_mog.json:15`
- 바꿈: 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(alone)
- 바꿈: 대화 [ff_iskil/why](../04_Dialogue_Database/ff_iskil.md#node-why) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent2)
- 바꿈: 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent)
- 바꿈: 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent0)
- 바꿈: 대화 [ff_mup](../04_Dialogue_Database/ff_mup.md) — 시작 노드 갈림(found)
- 바꿈: 대화 [ff_mup/spring](../04_Dialogue_Database/ff_mup.md#node-spring) 선택지 1 — 선택지 조건
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [고블린 아이 모그](../03_NPC_Database/frozen_ford__mog_rock.md)(`mog_rock`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [모그](../03_NPC_Database/frozen_ford__mog_tent.md)(`mog_tent`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 단계 home (완료)
- 바꿈: 퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 단계 home_quiet (완료)

## ff_mog_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ff_mog/greet](../04_Dialogue_Database/ff_mog.md#node-greet) · `data/dialogues/ff_mog.json:10`
- 바꿈: 퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 시작
- 바꿈: 퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 단계 met

## ff_mog_trail

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 살펴보기 눈 위의 작은 발자국 `small_boots` (살펴보기 성공) · `data/maps/frozen_ford.json:601`
- 바꿈: 퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 시작
- 바꿈: 퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 단계 trail

## ff_mup_asked

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ff_mup/missing](../04_Dialogue_Database/ff_mup.md#node-missing) 「한 명이 없어요?」 · `data/dialogues/ff_mup.json:11`
- 바꿈: 대화 [ff_mog/greet](../04_Dialogue_Database/ff_mog.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [ff_mup](../04_Dialogue_Database/ff_mup.md) — 시작 노드 갈림(again)
- 바꿈: 대화 [ff_mup/why](../04_Dialogue_Database/ff_mup.md#node-why) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ff_mup/coal_yes](../04_Dialogue_Database/ff_mup.md#node-coal_yes) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ff_mup/coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 시작
- 바꿈: 퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 단계 asked

## ff_mup_paid

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) · `data/dialogues/ff_mup.json:20`
- 바꿈: 대화 [ff_mup](../04_Dialogue_Database/ff_mup.md) — 시작 노드 갈림(found)(꺼져 있어야 함)
- 바꿈: 대화 [ff_mup](../04_Dialogue_Database/ff_mup.md) — 시작 노드 갈림(found2)
- 바꿈: 대화 [ff_mup/spring](../04_Dialogue_Database/ff_mup.md#node-spring) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## ff_mup_told

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ff_mup/told](../04_Dialogue_Database/ff_mup.md#node-told) 「대장이라면… 카락이요?」 (조건 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_sent_half`) 그리고 꺼짐(`ff_fuel`) 그리고 `dead_cw_captain` 그리고 꺼짐(`ff_mup_told`)) · `data/dialogues/ff_mup.json:16`
- 바꿈: 대화 [ff_mup/coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## ff_order

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 살펴보기 나루터 말뚝의 눈금 `ford_notches` (살펴보기 성공) · `data/maps/frozen_ford.json:549`
- 바꿈: 대화 [ff_hruna/doubt](../04_Dialogue_Database/ff_hruna.md#node-doubt) 선택지 2 — 선택지 조건
- 바꿈: 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 order

## ff_orm_told

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ff_orm/told](../04_Dialogue_Database/ff_orm.md#node-told) 「내가 죽였습니다.」 · `data/dialogues/ff_orm.json:12`
- 켬: 대화 [ff_orm/lied](../04_Dialogue_Database/ff_orm.md#node-lied) 「모릅니다.」 · `data/dialogues/ff_orm.json:13`
- 켬: 대화 [ff_orm/quiet](../04_Dialogue_Database/ff_orm.md#node-quiet) 「(아무 말도 하지 못한다)」 · `data/dialogues/ff_orm.json:14`
- 바꿈: 대화 [ff_orm](../04_Dialogue_Database/ff_orm.md) — 시작 노드 갈림(lone2)

## ff_ring

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ff_jost/gift](../04_Dialogue_Database/ff_jost.md#node-gift) 「(웃는다)」 (조건 꺼짐(`ff_ring`)) · `data/dialogues/ff_jost.json:12`
- 바꿈: 대화 [ff_jost/ok](../04_Dialogue_Database/ff_jost.md#node-ok) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## ff_sword

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ff_hruna/sword](../04_Dialogue_Database/ff_hruna.md#node-sword) 「이제 주무세요.」 (조건 꺼짐(`ff_sword`)) · `data/dialogues/ff_hruna.json:24`
- 바꿈: 대화 [ff_hruna/after](../04_Dialogue_Database/ff_hruna.md#node-after) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ff_hruna/after](../04_Dialogue_Database/ff_hruna.md#node-after) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## ff_tally

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 살펴보기 발톱으로 그은 줄 `claw_tally` (살펴보기 성공) · `data/maps/frozen_ford.json:585`
- 바꿈: 대화 [ff_iskil/why](../04_Dialogue_Database/ff_iskil.md#node-why) 선택지 1 — 선택지 조건
- 바꿈: 대화 [ff_iskil/why](../04_Dialogue_Database/ff_iskil.md#node-why) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## ff_thaw

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ff_elke/go2](../04_Dialogue_Database/ff_elke.md#node-go2) 「(식은 빵을 손에 들려 준다)」 · `data/dialogues/ff_elke.json:22`
- 바꿈: 대화 [ff_elke](../04_Dialogue_Database/ff_elke.md) — 시작 노드 갈림(after)
- 바꿈: 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md) — 시작 노드 갈림(after)
- 바꿈: 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(grown)
- 바꿈: 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(sulk)
- 바꿈: 대화 [ff_karak](../04_Dialogue_Database/ff_karak.md) — 시작 노드 갈림(spring)
- 바꿈: 대화 [ff_mup](../04_Dialogue_Database/ff_mup.md) — 시작 노드 갈림(spring)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [뱃사공 요스트](../03_NPC_Database/ff_jost.md)(`jost`) — 인물·적 등장 조건
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [흐루나의 남편 오름](../03_NPC_Database/frozen_ford__ff_orm.md)(`ff_orm`) — 인물·적 등장 조건
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 서리 망령(`ff_shade_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 서리 망령(`ff_shade_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 서리 망령(`ff_shade_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [레모라즈](../03_NPC_Database/ff_worm.md)(`ff_worm`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `jost_ice` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `rider_a` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `orm_ice` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `giant_child_ice` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 장면 인물 `giant_child` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물 `river` — 물이 빠지는 조건(꺼져 있어야 함)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 화면 `mood2` — 빛과 색이 바뀜(꺼져 있어야 함)
- 바꿈: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 화면 `mood3` — 빛과 색이 바뀜
- 바꿈: 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 thaw (완료)
- 바꿈: 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 left (완료)(꺼져 있어야 함)
- 바꿈: 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 lost (실패)(꺼져 있어야 함)
- 바꿈: 에필로그 `byroads/ff_ferry` — 에필로그 장면
- 바꿈: 에필로그 `byroads/ff_name` — 에필로그 장면
- 바꿈: 에필로그 `byroads/ff_still` — 에필로그 장면(꺼져 있어야 함)

## ff_track_seen

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md) 살펴보기 녹지 않은 눈 `frozen_track` (살펴보기 성공) · `data/maps/amber_fields.json:2999`
- 바꾸는 것 없음

## ff_worm_dead

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [레모라즈](../03_NPC_Database/ff_worm.md)(`ff_worm`) (조건 꺼짐(`ff_thaw`); `ff_worm` 죽음(death_flags)) · `data/maps/frozen_ford.json:204`
- 바꿈: 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md) — 시작 노드 갈림(yes)
- 바꿈: 대화 [ff_hruna/family](../04_Dialogue_Database/ff_hruna.md#node-family) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [ff_hruna/family](../04_Dialogue_Database/ff_hruna.md#node-family) 선택지 4 — 선택지 조건
- 바꿈: 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 worm_dead

## ff_worm_seen

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 살펴보기 녹아내리는 벽 `worm_glow` (살펴보기 성공) · `data/maps/frozen_ford.json:617`
- 바꿈: 대화 [ff_hruna/family](../04_Dialogue_Database/ff_hruna.md#node-family) 선택지 3 — 선택지 조건
- 바꿈: 대화 [ff_hruna/deal](../04_Dialogue_Database/ff_hruna.md#node-deal) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 worm

## first_anchor_cut

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: x_rite

- 켬: 대화 [first_anchor/cut](../04_Dialogue_Database/first_anchor.md#node-cut) 「비슷해요. 당신을 끊으러 왔어요.」 · `data/dialogues/first_anchor.json:73`
- 바꿈: 대화 [night_anchor](../04_Dialogue_Database/night_anchor.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 2 — 선택지 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)(`teven`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `teven_beam` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `teven_rest` — 굳은 사람·장면 인물 등장 조건
- 바꿈: 퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) — 퀘스트 단계 cut (완료)

## first_anchor_kept

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [first_anchor/keep](../04_Dialogue_Database/first_anchor.md#node-keep) 「줄자는 다음에요. 조금만 더 붙들고 계세요.」 · `data/dialogues/first_anchor.json:91`
- 바꿈: 퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) — 퀘스트 단계 end_kept (완료)

## found_greyears_frozen

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [abbess_serei/goblins_line](../04_Dialogue_Database/abbess_serei.md#node-goblins_line) 「(줄 끝의 작은 형체들을 본다)」 (조건 `goblins_sold`) · `data/dialogues/abbess_serei.json:47`
- 켬: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 살펴보기 줄 끝의 작은 형체들 `greyears_frozen` (조건 `goblins_sold`; 살펴보기 성공) · `data/maps/house_of_evening.json:525`
- 바꿈: 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 greyears
- 바꿈: 퀘스트 [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) — 퀘스트 단계 frozen

## found_wooden_horse

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 행렬 짐 더미 `caravan_packs` (살펴보기 성공) · `data/maps/ashbrook_vale.json:1219`
- 바꿈: 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 6 — 선택지 조건
- 바꿈: 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 7 — 선택지 조건

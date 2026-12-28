# 도구

2개. 설명은 게임 카드에 실제로 보이는 줄(엔진 출력)이고, 「분위기 글」은 데이터의 flavor 원문이다. 얻는 곳의 시체·품 내용은 엔진이 굴린 실제 결과다(맵과 인물 이름으로 정해져 매번 같다).

### thieves_tools

**도둑 도구** / Thieves' Tools — 일반 · 구현 완료

- 값 25 gp · 무게 0.45 kg
- 얻는 곳: [왕도 칼레단](../02_World_and_Maps/calledan.md): 물체·상자 `ch_carpenter_box`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 거간꾼 트릭 `trick` — 조건: 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 트릭의 칼잡이 2명(총 ×2); [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 수금꾼 `collector_b` — 조건: `tc_tis_joined`; 대화 [tc_tis/tools](../04_Dialogue_Database/tc_tis.md#node-tools) ×2; 상점 「캠프 보급관」 재고 ×2; 상점 「느린 해 여관 물건」 재고 ×2; 상점 「이름 없는 가게」 재고 ×4; 상점 「레나의 베틀 가게」 재고; 상점 「조합 가게」 재고 ×2; 상점 「조합 가게(지분 가진 이)」 재고 ×2; 상점 「빚꾼들의 장」 재고 ×2; 상점 「마디의 유리 자루」 재고; [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 새 게임 시작 소지품(감방에서는 빼앗긴 짐 상자에 있다)
- 개발용 맵에만 있는 자리: test_arena
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#1072(x=768,y=1584,48px)` · 원본 `data/content/items.json:135`

### trap_disarm_kit

**함정 해체 도구** / Trap Disarm Kit — 일반 · 구현 완료

- 값 25 gp · 무게 0.45 kg
- 얻는 곳: 상점 「캠프 보급관」 재고 ×2; 상점 「이름 없는 가게」 재고 ×2; [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 새 게임 시작 소지품(감방에서는 빼앗긴 짐 상자에 있다)
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#1087(x=1488,y=1584,48px)` · 원본 `data/content/items.json:149`

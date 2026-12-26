# 이야기 물건

5개. 설명은 게임 카드에 실제로 보이는 줄(엔진 출력)이고, 「분위기 글」은 데이터의 flavor 원문이다. 얻는 곳의 시체·품 내용은 엔진이 굴린 실제 결과다(맵과 인물 이름으로 정해져 매번 같다).

### tc_ring

**간수의 열쇠 꾸러미** / Gaoler's Key Ring — 일반 · 구현 완료

- 데이터 메모: 초소 지하 감방(tithe_cells) — 플레이어 감방과 압수품 창고의 열쇠. 졸린 간수 등 뒤 열쇠판에 걸려 있다.
- 값 1 gp · 무게 0.1 kg
- 얻는 곳: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 물체·상자 `key_hook`
- 쓰는 곳: 자물쇠 `cell_a`의 열쇠 — [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 물체·장치 `cell_a`; 자물쇠 `belongings_door`의 열쇠 — [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 물체·장치 `belongings_door`
- 아이콘 `assets/icons/items.png#945(x=816,y=1392,48px)` · 원본 `data/content/items.json:25038`

### dawn_shard

**새벽 조각** / Dawn Shard — 희귀 · 구현 완료

- 데이터 메모: 황혼낙하 2막 이야기 물건. 셋째 닻이 끊어질 때 떨어진 해의 조각. 멈춘 사람 하나의 시간을 다시 흐르게 한다. 한 번만 — 쓰임은 대화 선택지로만(값 0이라 팔 수 없다).
- 값 0 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 살펴보기 「유리 흙」 성공; 대화 [marok_camp/truce](../04_Dialogue_Database/marok_camp.md#node-truce)
- 쓰는 곳: 대화에서 건넴(노드 `torvan_rine/shard`) — 대화 [torvan_rine/shard](../04_Dialogue_Database/torvan_rine.md#node-shard); 대화에서 건넴(노드 `torvan_rine_alone/shard`) — 대화 [torvan_rine_alone/shard](../04_Dialogue_Database/torvan_rine_alone.md#node-shard)
- 아이콘 `assets/icons/items.png#205(x=624,y=288,48px)` · 원본 `data/content/items.json:25053`

### lump_of_coal

**숯 한 덩이** / Lump of Coal — 일반 · 사용되지 않음

- 데이터 메모: 재수 없는 소매치기의 장갑이 훔칠 때마다 남기는 숯. 쓸모는 없다.
- 값 0 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 ⚠
- 쓰는 곳: ⚠ 데이터에서 쓰임을 찾지 못함
- 아이콘 `assets/icons/items.png#492(x=576,y=720,48px)` · 원본 `data/content/items.json:25107`

### lg_cell_keys

**감방 열쇠 뭉치** / The Cell Keys — 일반 · 구현 완료

- 데이터 메모: 빛 없는 옥의 감방·창고·쪽문 열쇠. 초소 열쇠판에 걸려 있다.
- 값 1 gp · 무게 0.5 kg
- 얻는 곳: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 물체·상자 `key_board`
- 쓰는 곳: 자물쇠 `drain_wicket`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `drain_wicket`; 자물쇠 `cell_havel`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `cell_havel`; 자물쇠 `cell_siena`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `cell_siena`; 자물쇠 `cell_empty`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `cell_empty`; 자물쇠 `cell_pavel`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `cell_pavel`; 자물쇠 `cell_miro`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `cell_miro`; 자물쇠 `store_door`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `store_door`; 자물쇠 `question_door`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `question_door`; 자물쇠 `deep_door`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `deep_door`
- 아이콘 `assets/icons/items.png#477(x=1392,y=672,48px)` · 원본 `data/content/regions/lightless_gaol_items.json:12`

### kols_letter

**이렌 콜의 쪽지** / Iren Kol's Note — 일반 · 구현 완료

- 데이터 메모: 「아인, 네가 배에 남아 있는 걸 안다. 못 데리러 가서 미안하다. 살아서 갚겠다. 이렌.」 스무 해 전 것이다.
- 값 0 gp · 무게 0.0 kg
- 얻는 곳: [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `camp_cache`(잠김 DC 15)
- 쓰는 곳: 선택하면 건넴 — 대화 [sw_ain_camp/greet](../04_Dialogue_Database/sw_ain_camp.md#node-greet) 선택지 2
- 아이콘 `assets/icons/items.png#463(x=720,y=672,48px)` · 원본 `data/content/regions/starwreck_items.json:12`

# 호박 정원 (amber_garden)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Amber Garden |
| 상태 | **구현 완료** |
| 위치 | 2막 |
| 크기 | 66×50칸(층·굴 자리 포함) |
| 권장 레벨 | 8(진행표 레벨 8, 경험치 배율 4.0) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk이(가) 지나감 |
| 원본 | `data/maps/amber_garden.json` |
| 기획 메모(원본 note_ko) | 황혼낙하 2막 8절 [2-15](40×40) — 호박 평원 동쪽 끝, 셋째 꿈(dream3_seen) 뒤에만 열린다. 남쪽 정원 문 → 가운데 돌 의자의 베스페론(figures, garden_vesperon) → 북쪽 덩굴 시렁 단(높이 +2). 석상 여섯 = 왕이 이름을 부르는 죽은 이들(왕비·첫째·둘째·셋째·손자·스승). 끝까지 듣기·소원 거래는 싸움 없음, 거부하면 석상(garden_keeper)이 깨어난다: 정면 / 시렁 단 위 / 꽃잎이 멈춘 자리(표면 slow_time) / 정원 문·무너진 담으로 빠져나가기(escapes — 석상은 정원을 떠나지 않는다). JSON이 원본. |

## 배치도

![호박 정원 배치도](images/amber_garden.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 호박 평원으로 [19, 38] | [호박 평원](../02_World_and_Maps/amber_fields.md) | `garden_entry` | 조건 없음(항상) | `data/maps/amber_garden.json:539` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 호박 정원으로 | `dream3_seen` |

## 안의 장소

### 호박 정원

`garden` · 구역 · `data/maps/amber_garden.json:188`

- 사람: [왕비의 석상](../03_NPC_Database/keeper_lisea.md) ((`garden_awake` 또는 `dead_keeper_lisea`)); [첫째의 석상](../03_NPC_Database/keeper_first.md) ((`garden_awake` 또는 `dead_keeper_first`)); [둘째의 석상](../03_NPC_Database/keeper_second.md) ((`garden_awake` 또는 `dead_keeper_second`)); [셋째의 석상](../03_NPC_Database/keeper_third.md) ((`garden_awake` 또는 `dead_keeper_third`)); [손자의 석상](../03_NPC_Database/keeper_grandson.md) ((`garden_awake` 또는 `dead_keeper_grandson`)); [스승의 석상](../03_NPC_Database/keeper_teacher.md) ((`garden_awake` 또는 `dead_keeper_teacher`))
- 살펴볼 것: 왕비의 석상(통찰 DC 5), 첫째의 석상(통찰 DC 5), 둘째의 석상(통찰 DC 5), 셋째의 석상(통찰 DC 5), 손자의 석상(통찰 DC 5), 스승의 석상(통찰 DC 5), 멈춘 꽃잎(감지 DC 8), 굳은 연못(조사 DC 10), 돌 의자(역사 DC 12), 무너진 담(조사 DC 10), 덩굴 시렁(자연 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`arbor_chest`)
- 사건: 조우 `ag_keepers`

### (이름 없는 구역 chair)

`chair` · 구역 · `data/maps/amber_garden.json:189`

- 살펴볼 것: 돌 의자(역사 DC 12)
- 사건: 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md)

### (이름 없는 구역 arbor)

`arbor` · 구역 · `data/maps/amber_garden.json:190`

- 살펴볼 것: 덩굴 시렁(자연 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`arbor_chest`)

### 멈춘 저녁상

`memory_table` · 구역 · `data/maps/amber_garden.json:191`

- 살펴볼 것: 식지 않은 저녁상(조사 DC 10), 금 간 디딤돌(생존 DC 10)

### 흔들리지 않는 요람

`memory_cradle` · 구역 · `data/maps/amber_garden.json:192`

- 살펴볼 것: 흔들리지 않는 요람(통찰 DC 10)
- 드나드는 길: 덩굴을 타고 아래 조각으로 🔒

### 이름을 읽던 자리

`memory_throne` · 구역 · `data/maps/amber_garden.json:193`

- 살펴볼 것: 이름이 적힌 두루마리(역사 DC 12)

### 그가 보여 주지 않은 방

`memory_last` · 구역 · `data/maps/amber_garden.json:194`

- 살펴볼 것: 그가 보여 주지 않은 방(통찰 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`last_room_box`)
- 드나드는 길: 덩굴을 타고 아래 조각으로 🔒

## 등장 인물

없다.

### 굳은 사람·장면 인물(그림만 있고 대화하지 않는 인물)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `vesperon` | — | (이름 없는 구역 `chair`) | 21,20 | 꺼짐(`vesperon_defied`) |
| `statue_lisea` | 왕비의 석상 | 호박 정원 | 12,17 | 꺼짐(`garden_awake`) 그리고 꺼짐(`dead_keeper_lisea`) |
| `statue_first` | 첫째의 석상 | 호박 정원 | 12,22 | 꺼짐(`garden_awake`) 그리고 꺼짐(`dead_keeper_first`) |
| `statue_second` | 둘째의 석상 | 호박 정원 | 12,27 | 꺼짐(`garden_awake`) 그리고 꺼짐(`dead_keeper_second`) |
| `statue_third` | 셋째의 석상 | 호박 정원 | 28,17 | 꺼짐(`garden_awake`) 그리고 꺼짐(`dead_keeper_third`) |
| `statue_grandson` | 손자의 석상 | 호박 정원 | 28,22 | 꺼짐(`garden_awake`) 그리고 꺼짐(`dead_keeper_grandson`) |
| `statue_teacher` | 스승의 석상 | 호박 정원 | 28,27 | 꺼짐(`garden_awake`) 그리고 꺼짐(`dead_keeper_teacher`) |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 호박 정원 | [왕비의 석상](../03_NPC_Database/keeper_lisea.md) (`garden_keeper`) | 1 | (`garden_awake` 또는 `dead_keeper_lisea`) | — | `203` |
| 호박 정원 | [첫째의 석상](../03_NPC_Database/keeper_first.md) (`garden_keeper`) | 1 | (`garden_awake` 또는 `dead_keeper_first`) | — | `229` |
| 호박 정원 | [둘째의 석상](../03_NPC_Database/keeper_second.md) (`garden_keeper`) | 1 | (`garden_awake` 또는 `dead_keeper_second`) | — | `255` |
| 호박 정원 | [셋째의 석상](../03_NPC_Database/keeper_third.md) (`garden_keeper`) | 1 | (`garden_awake` 또는 `dead_keeper_third`) | — | `281` |
| 호박 정원 | [손자의 석상](../03_NPC_Database/keeper_grandson.md) (`garden_keeper`) | 1 | (`garden_awake` 또는 `dead_keeper_grandson`) | — | `307` |
| 호박 정원 | [스승의 석상](../03_NPC_Database/keeper_teacher.md) (`garden_keeper`) | 1 | (`garden_awake` 또는 `dead_keeper_teacher`) | — | `333` |

### 조우 덧붙임(증원·정예·전리품)

**ag_keepers** 구역 「호박 정원」 `data/content/encounters.json:219`

- 어려운 난이도 정예 배율 {"hp": 1.2, "dmg": 1.4, "hit": 1}

전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 호박 정원(`garden`)

## 살펴보기

**왕비의 석상** `base_lisea` — 통찰 DC 5 · 칸 12,18 · 호박 정원 · 조건 꺼짐(`garden_awake`) · `data/maps/amber_garden.json:569`

- 성공: 받침돌에는 「리세아.」 하고 이름만 새겨져 있습니다. 다른 석상에는 다 한마디씩 붙어 있는데 여기만 없군요. 이름 아래로 꼭 한 줄이 들어갈 만큼 돌이 비어 있습니다.
- 실패: 받침돌에 새긴 글이 있지만, 볕이 정면으로 들어 홈이 보이지 않습니다. 다른 석상보다 글이 짧다는 것만 겨우 알겠습니다.

**첫째의 석상** `base_first` — 통찰 DC 5 · 칸 12,23 · 호박 정원 · 조건 꺼짐(`garden_awake`) · `data/maps/amber_garden.json:590`

- 성공: 받침에 「첫째. 걸음이 빨랐다.」라고 새겨져 있습니다. 석상은 한 발을 막 내디딘 모습인데, 발치의 풀이 눌려 있지 않습니다. 저 발은 끝내 땅을 디디지 못한 겁니다.
- 실패: 받침돌을 읽으려는데 석상의 그림자가 글자 위에 걸려 있습니다. 해가 움직이지 않으니 기다려도 비켜 주지 않겠지요.

**둘째의 석상** `base_second` — 통찰 DC 5 · 칸 12,28 · 호박 정원 · 조건 꺼짐(`garden_awake`) · `data/maps/amber_garden.json:611`

- 성공: 받침에 「둘째. 지는 것을 싫어했다.」라고 새겨져 있습니다. 끝 글자들이 다른 줄보다 깊이 파였습니다. 새긴 사람이 여기서 끌을 누른 채 손을 떼지 못한 모양입니다.
- 실패: 입을 꾹 다문 석상입니다. 받침의 글은 꽃가루에 반쯤 묻혔는데, 당신이 불어 보아도 날리지 않습니다.

**셋째의 석상** `base_third` — 통찰 DC 5 · 칸 28,18 · 호박 정원 · 조건 꺼짐(`garden_awake`) · `data/maps/amber_garden.json:632`

- 성공: 받침에 「셋째. 늘 늦었다. 그날만 빨랐다.」라고 새겨져 있습니다. 어느 날을 말하는 것인지는 적혀 있지 않습니다.
- 실패: 머리가 헝클어진 석상입니다. 받침의 글자는 다른 것보다 급하게 새긴 듯, 읽힐 듯 말 듯 하다가 끝내 읽히지 않습니다.

**손자의 석상** `base_grandson` — 통찰 DC 5 · 칸 28,23 · 호박 정원 · 조건 꺼짐(`garden_awake`) · `data/maps/amber_garden.json:643`

- 성공: 받침에 「손자. 열아홉.」이라고 새겨져 있습니다. 석상은 어깨만 반들반들합니다. 누군가 백 년이 넘도록 지나갈 때마다 거기에 손을 얹은 겁니다.
- 실패: 앳된 얼굴의 석상입니다. 받침의 글씨가 작아서 허리를 굽혀 보아도 흐릿합니다. 그런데 돌이 한 군데만 유난히 매끄럽네요.

**스승의 석상** `base_teacher` — 통찰 DC 5 · 칸 28,28 · 호박 정원 · 조건 꺼짐(`garden_awake`) · `data/maps/amber_garden.json:664`

- 성공: 받침에 「스승. 끝이 있어야 배운다고 하셨다.」라고 새겨져 있습니다. 누군가 그 줄을 끌로 긁어내려다가 반쯤에서 그만두었습니다.
- 실패: 늙은 학자의 석상인데, 받침의 글이 거칠게 일어나 있습니다. 돌이 저절로 상한 걸까요, 아니면 누가 그런 걸까요?

**멈춘 꽃잎** `still_petal` — 감지 DC 8 · 칸 16,14 · 호박 정원 · `data/maps/amber_garden.json:685`

- 성공: 꽃잎이 떨어지다 말고 멈춰 있습니다. 당신이 그 사이로 손을 넣으면 손까지 느려지고, 발을 들이면 한 걸음이 두 걸음만큼 걸립니다. 누구든, 돌로 된 것이라도 그럴 겁니다.
- 실패: 꽃잎이 떨어지다 말고 공중에 떠 있습니다. 가까이 다가갈수록 당신의 몸이 무거워집니다.

**굳은 연못** `still_pond` — 조사 DC 10 · 칸 27,30 · 호박 정원 · `data/maps/amber_garden.json:700`

- 성공: 둥근 물결이 굳어 있고 한가운데가 움푹합니다. 누가 돌을 던져 물에 빠진 바로 그 순간이군요. 던진 사람은 물결이 물가에 닿는 것을 보지 못했을 겁니다.
- 실패: 연못의 물결이 둥글게 굳어 있습니다. 당신이 손등으로 두드려 보니 돌처럼 단단합니다.

**돌 의자** `stone_chair` — 역사 DC 12 · 칸 19,19 · (이름 없는 구역 `chair`) · `data/maps/amber_garden.json:715`

- 성공: 돌 의자는 왼쪽 팔걸이만 닳았습니다. 앉았던 사람이 늘 왼손으로 짚고 일어난 겁니다. 등받이 뒤에는 잔금이 다섯 개씩 묶여 있는데, 세어 보니 모두 백마흔입니다.
- 실패: 돌 의자의 등받이 뒤에 잔금이 빼곡합니다. 누군가 여기 앉아 무언가를 센 모양인데, 무엇을 셌는지는 모르겠습니다.

**무너진 담** `fallen_wall` — 조사 DC 10 · 칸 7,21 · 호박 정원 · `data/maps/amber_garden.json:730`

- 성공: 돌이 바깥으로 밀려 나간 것을 보니, 누군가 문을 두고 안쪽에서 담을 뚫고 나갔습니다. 무너진 지 오래인데 먼지는 아직도 떠 있군요. 당신도 이 틈으로 담 밖에 나갈 수 있겠습니다.
- 실패: 담이 무너져서 틈 너머로 바깥 오솔길이 보입니다. 그런데 돌이 흩어진 모양이 어딘가 거꾸로 된 것 같습니다.

**덩굴 시렁** `arbor_vines` — 자연 DC 10 · 칸 20,7 · (이름 없는 구역 `arbor`) · `data/maps/amber_garden.json:745`

- 성공: 덩굴잎은 푸른데 새순이 하나도 없습니다. 여기서는 아무것도 자라지 않고, 시들지도 않는 모양입니다. 이 단 위에 서면 정원이 한눈에 내려다보입니다.
- 실패: 덩굴이 시렁을 푸르게 덮고 있는데, 어쩐지 여름 덩굴 같지가 않습니다. 단 아래로는 정원이 한눈에 들어옵니다.

**식지 않은 저녁상** `supper_table` — 조사 DC 10 · 칸 46,14 · 멈춘 저녁상 · `data/maps/amber_garden.json:760`

- 성공: 수프에서 오르던 김이 그대로 멈춰 있습니다. 의자 일곱 개 가운데 여섯은 바르게 놓였고 하나만 넘어져 있네요. 늘 늦던 셋째가 막 뛰어 들어온 저녁인 모양입니다.
- 실패: 저녁이 차려져 있고 김은 멎어 있습니다. 식구가 많은 집이었던 것 같습니다. 그런데 의자 하나에 자꾸 눈이 갑니다.

**흔들리지 않는 요람** `still_cradle` — 통찰 DC 10 · 칸 57,24 · 흔들리지 않는 요람 · `data/maps/amber_garden.json:775`

- 성공: 요람은 비어 있는데 이불이 아직 따뜻합니다. 옆에 놓인 의자는 왼쪽 팔걸이만 닳았습니다. 여기서도 그는 아기가 울 때마다 왼손으로 짚고 일어난 겁니다.
- 실패: 당신이 밀어 보아도 요람은 흔들리지 않습니다. 곁에 놓인 의자는 요람 쪽으로 바짝 당겨져 있습니다.

**이름이 적힌 두루마리** `name_rolls` — 역사 DC 12 · 칸 48,35 · 이름을 읽던 자리 · `data/maps/amber_garden.json:790`

- 성공: 해마다 한 두루마리씩, 그해 죽은 이들의 이름을 적어 둔 것입니다. 해가 갈수록 글씨가 작아집니다. 그런데 두루마리마다 끝에 빈 데가 넉넉하니, 종이가 모자랐던 것은 아닙니다.
- 실패: 펼치는 두루마리마다 이름만 가득한데, 모두 한 사람 글씨입니다. 첫 장과 끝 장을 나란히 놓으니 어딘가 다르긴 합니다.

**그가 보여 주지 않은 방** `last_bed` — 통찰 DC 12 · 칸 60,43 · 그가 보여 주지 않은 방 · `data/maps/amber_garden.json:805`

- 성공: 왕비 리세아의 방에는 베개에 눌린 자국이 하나, 침대 옆에 의자가 하나 있습니다. 다른 방에는 다 멈춘 순간이 있었는데 여기에는 없군요. 그는 [slow]이 저녁만은[/slow] 붙잡아 두지 않은 겁니다.
- 실패: 침대와 의자뿐인 방입니다. 앞서 본 방들과 뭔가 다른데, 당신은 문을 나설 때까지도 그게 무엇인지 짚어 내지 못합니다.

**금 간 디딤돌** `cracked_step` — 생존 DC 10 · 칸 50,15 · 멈춘 저녁상 · `data/maps/amber_garden.json:820`

- 성공: 가운데 돌들은 금이 가서 한 사람 무게도 못 버팁니다. 틈 아래로 다른 조각이 하나 보이고, 그 창에 불이 켜져 있습니다. 건너기 싫다면 왕좌 쪽으로 돌아가는 길도 있습니다.
- 실패: 디딤돌에 금이 가 있습니다. 밟으면 아무래도 버티지 못할 것 같습니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `arbor_chest` | 상자·담긴 물건 | (이름 없는 구역 `arbor`) | 28,6 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×90, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>정해진 전리품: [야생 덩굴 모자](../07_Item_and_Equipment_Database/magic_accessories.md#wildgrowth_hat)<br>내구 12 · AC 15 | `546` |
| `last_room_box` | 상자·담긴 물건 | 그가 보여 주지 않은 방 | 63,42 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×110, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>정해진 전리품: [위엄의 관](../07_Item_and_Equipment_Database/magic_accessories.md#diadem_of_majesty)<br>내구 12 · AC 15 | `557` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 덩굴을 타고 아래 조각으로 | 늘어진 덩굴을 타고 오르기 | 밧줄 | 흔들리지 않는 요람 54,24 | 그가 보여 주지 않은 방 58,45 | 이쪽 끝에서만 열 수 있음 → [`garden_vine_down`](../10_World_State_and_Flags/flags_ghij.md#garden_vine_down)<br>막힌 쪽 글: 「덩굴이 저 아래 떠 있는 조각의 난간에 단단히 감겨 있습니다. 여기서는 풀 수 없겠습니다.」<br>열릴 때: 「」 |

## 숨은 것과 함정

- 한쪽에서만 열리는 지름길: 덩굴을 타고 아래 조각으로

## 상태 변화

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| `garden_awake` | 맵 전체의 빛·색이 바뀜 |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`dead_keeper_first`](../10_World_State_and_Flags/flags_def.md#dead_keeper_first) | 나타남: 첫째의 석상; 사라짐: 장면 인물 첫째의 석상 |
| [`dead_keeper_grandson`](../10_World_State_and_Flags/flags_def.md#dead_keeper_grandson) | 나타남: 손자의 석상; 사라짐: 장면 인물 손자의 석상 |
| [`dead_keeper_lisea`](../10_World_State_and_Flags/flags_def.md#dead_keeper_lisea) | 나타남: 왕비의 석상; 사라짐: 장면 인물 왕비의 석상 |
| [`dead_keeper_second`](../10_World_State_and_Flags/flags_def.md#dead_keeper_second) | 나타남: 둘째의 석상; 사라짐: 장면 인물 둘째의 석상 |
| [`dead_keeper_teacher`](../10_World_State_and_Flags/flags_def.md#dead_keeper_teacher) | 나타남: 스승의 석상; 사라짐: 장면 인물 스승의 석상 |
| [`dead_keeper_third`](../10_World_State_and_Flags/flags_def.md#dead_keeper_third) | 나타남: 셋째의 석상; 사라짐: 장면 인물 셋째의 석상 |
| [`garden_awake`](../10_World_State_and_Flags/flags_ghij.md#garden_awake) | 나타남: 왕비의 석상; 나타남: 첫째의 석상; 나타남: 둘째의 석상; 나타남: 셋째의 석상; 나타남: 손자의 석상; 나타남: 스승의 석상; 사라짐: 장면 인물 왕비의 석상; 사라짐: 장면 인물 첫째의 석상; 사라짐: 장면 인물 둘째의 석상; 사라짐: 장면 인물 셋째의 석상; 사라짐: 장면 인물 손자의 석상; 사라짐: 장면 인물 스승의 석상 |
| [`vesperon_defied`](../10_World_State_and_Flags/flags_stuv.md#vesperon_defied) | 사라짐: 장면 인물 vesperon |

- 빠져나갈 수 있는 전투(구역 「호박 정원」, 세력 `garden_keepers`): 켜짐 없음 꺼짐 garden_awake
- 싸움터 장치 `garden_west`: {"break": {"collapse": "garden_edge_west", "flag": "garden_breaking", "now": true, "text": {"en": "The garden's western corner trembles", "ko": "정원 서쪽 귀퉁이가 떨린다"}}, "faction": "garden_keepers"}
- 싸움터 장치 `garden_east`: {"break": {"collapse": "garden_edge_east", "flag": "garden_breaking_east", "round": 3.0, "text": {"en": "The garden's eastern corner trembles", "ko": "정원 동쪽 귀퉁이가 떨린다"}}, "faction": "garden_keepers"}
- 무너지는 바닥 3곳: `garden_edge_west`, `garden_edge_east`, `memory_step`

처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) | 구역 진입:  구역 「chair」(`chair`) · 조건이 맞는 동안 되풀이 · 우선순위 5 — 꺼짐(`vesperon_heard_out`) 그리고 꺼짐(`vesperon_defied`) |
| 컷신 | [amber_arrive](../06_Event_Database/cutscenes.md#amber_arrive) | {"arrive": true} |
| 컷신 | [amber_defied](../06_Event_Database/cutscenes.md#amber_defied) | {"combat": true} — `garden_breaking` |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [정원의 노인](../05_Quest_Database/mq_dream_garden.md) | 퀘스트 단계 bargained, 퀘스트 단계 defied, 퀘스트 단계 heard, 퀘스트 단계 met |
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | 퀘스트 단계 goal |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `arbor_chest` ×90<br>물체·상자 `last_room_box` ×110 |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `arbor_chest` |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `arbor_chest` |
| [야생 덩굴 모자](../07_Item_and_Equipment_Database/magic_accessories.md#wildgrowth_hat) | 정해진 상자 `arbor_chest` |
| [위엄의 관](../07_Item_and_Equipment_Database/magic_accessories.md#diadem_of_majesty) | 정해진 상자 `last_room_box` |
| [인형의 쇳조각](../07_Item_and_Equipment_Database/item_material.md#construct_plate) | 시체 — 손자의 석상 `keeper_grandson` — 조건: (`garden_awake` 또는 `dead_keeper_grandson`)<br>시체 — 왕비의 석상 `keeper_lisea` — 조건: (`garden_awake` 또는 `dead_keeper_lisea`)<br>시체 — 둘째의 석상 `keeper_second` — 조건: (`garden_awake` 또는 `dead_keeper_second`)<br>시체 — 스승의 석상 `keeper_teacher` — 조건: (`garden_awake` 또는 `dead_keeper_teacher`)<br>시체 — 셋째의 석상 `keeper_third` — 조건: (`garden_awake` 또는 `dead_keeper_third`) |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 물체·상자 `last_room_box` |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 시체 — 손자의 석상 `keeper_grandson` — 조건: (`garden_awake` 또는 `dead_keeper_grandson`)<br>시체 — 왕비의 석상 `keeper_lisea` — 조건: (`garden_awake` 또는 `dead_keeper_lisea`)<br>시체 — 둘째의 석상 `keeper_second` — 조건: (`garden_awake` 또는 `dead_keeper_second`)<br>시체 — 스승의 석상 `keeper_teacher` — 조건: (`garden_awake` 또는 `dead_keeper_teacher`) |

## 지나가며 들리는 말

| 종류 | id | 조건 | 원문 |
|---|---|---|---|
| 동료끼리의 말 | banter_wheat | `act2_started` | 브루나 오스케: 15년째 같은 밀밭이에요. 질리지도 않나.<br>이세른 몰라스: 밀은 질리지 않아요.<br>브루나 오스케: 그건 증명했어요?<br>이세른 몰라스: …아니요. 가설이에요. |
